package com.example.engine

import org.json.JSONArray
import org.json.JSONObject
import java.io.BufferedReader
import java.io.InputStreamReader
import java.io.OutputStreamWriter
import java.net.HttpURLConnection
import java.net.URI
import java.net.URL
import java.nio.charset.StandardCharsets
import java.util.concurrent.CopyOnWriteArrayList
import java.util.concurrent.atomic.AtomicBoolean

data class AiChatMessage(
    val role: String, // "user" or "assistant"
    val content: String
)

data class AiRequest(
    val systemPrompt: String,
    val userPrompt: String,
    val jsonMode: Boolean = false,
    val jsonSchema: JSONObject? = null,
    val maxTokensOverride: Int? = null,
    val featureSlot: AiFeatureSlot = AiFeatureSlot.CHAT,
    val onStreamChunk: ((String) -> Unit)? = null
)

data class AiMessagesRequest(
    val systemPrompt: String,
    val messages: List<AiChatMessage>,
    val jsonMode: Boolean = false,
    val jsonSchema: JSONObject? = null,
    val maxTokensOverride: Int? = null,
    val featureSlot: AiFeatureSlot = AiFeatureSlot.CHAT,
    val onStreamChunk: ((String) -> Unit)? = null
)

data class AiResponse(
    val text: String,
    val providerId: String,
    val modelId: String,
    val usedBackupSlot: Boolean,
    val estimatedPromptTokens: Int,
    val estimatedCompletionTokens: Int
)

data class AiDebugEntry(
    val timestampMs: Long,
    val level: String,
    val providerId: String,
    val modelId: String,
    val message: String
)

class AiCancellationToken {
    private val cancelled = AtomicBoolean(false)
    fun cancel() { cancelled.set(true) }
    fun isCancelled(): Boolean = cancelled.get()
}

object AiCore {
    private val debugLog = CopyOnWriteArrayList<AiDebugEntry>()
    private const val MAX_DEBUG_ENTRIES = 80
    @Volatile
    private var activeToken: AiCancellationToken? = null

    fun cancelActive() {
        activeToken?.cancel()
    }

    fun getDebugLog(): List<AiDebugEntry> = debugLog.toList()

    fun clearDebugLog() {
        debugLog.clear()
    }

    private fun log(level: String, providerId: String, modelId: String, message: String) {
        // Strictly never log API keys, bearer tokens, or custom auth headers
        val sanitized = message
            .replace(Regex("AIza[0-9A-Za-z\\-_]{10,}"), "[REDACTED_KEY]")
            .replace(Regex("sk-[0-9A-Za-z\\-_]{10,}"), "[REDACTED_KEY]")
            .replace(Regex("Bearer\\s+[0-9A-Za-z\\-_.]+", RegexOption.IGNORE_CASE), "Bearer [REDACTED]")
        debugLog.add(0, AiDebugEntry(System.currentTimeMillis(), level, providerId, modelId, sanitized.take(280)))
        while (debugLog.size > MAX_DEBUG_ENTRIES) {
            debugLog.removeAt(debugLog.lastIndex)
        }
    }

    fun estimateTokens(text: String): Int = ((text.length + 3) / 4).coerceAtLeast(1)

    fun trimContext(text: String, maxChars: Int = 12_000): String {
        if (text.length <= maxChars) return text
        val half = maxChars / 2 - 40
        return text.take(half) + "\n\n... [dipangkas untuk batas konteks] ...\n\n" + text.takeLast(half)
    }

    fun validateBaseUrl(rawUrl: String): String {
        val clean = rawUrl.trim().trimEnd('/')
        require(clean.isNotEmpty()) { "Base URL belum diisi." }
        val uri = runCatching { URI(clean) }.getOrNull()
            ?: throw IllegalArgumentException("Format Base URL tidak valid.")
        val scheme = uri.scheme?.lowercase()
        require(scheme == "http" || scheme == "https") {
            "Base URL harus memakai http:// atau https://."
        }
        require(!uri.host.isNullOrBlank()) { "Host Base URL tidak valid." }
        return clean
    }

    fun execute(
        primary: AiSlotConfig,
        primaryApiKey: String,
        backup: AiSlotConfig? = null,
        backupApiKey: String = "",
        featureModelOverride: String = "",
        request: AiRequest,
        token: AiCancellationToken = AiCancellationToken()
    ): Result<AiResponse> {
        return executeMessages(
            primary = primary,
            primaryApiKey = primaryApiKey,
            backup = backup,
            backupApiKey = backupApiKey,
            featureModelOverride = featureModelOverride,
            request = AiMessagesRequest(
                systemPrompt = request.systemPrompt,
                messages = listOf(AiChatMessage("user", request.userPrompt)),
                jsonMode = request.jsonMode,
                jsonSchema = request.jsonSchema,
                maxTokensOverride = request.maxTokensOverride,
                featureSlot = request.featureSlot,
                onStreamChunk = request.onStreamChunk
            ),
            token = token
        )
    }

    fun executeMessages(
        primary: AiSlotConfig,
        primaryApiKey: String,
        backup: AiSlotConfig? = null,
        backupApiKey: String = "",
        featureModelOverride: String = "",
        request: AiMessagesRequest,
        token: AiCancellationToken = AiCancellationToken()
    ): Result<AiResponse> {
        activeToken = token
        val effectivePrimary = if (featureModelOverride.isNotBlank()) {
            primary.copy(modelId = featureModelOverride.trim())
        } else primary
        val promptChars = request.systemPrompt.length + request.messages.sumOf { it.content.length }

        val primaryResult = callSlotWithRetry(effectivePrimary, primaryApiKey, request, token)
        if (primaryResult.isSuccess) {
            val text = primaryResult.getOrThrow()
            return Result.success(
                AiResponse(
                    text = text,
                    providerId = effectivePrimary.providerId,
                    modelId = effectivePrimary.modelId,
                    usedBackupSlot = false,
                    estimatedPromptTokens = (promptChars / 4).coerceAtLeast(1),
                    estimatedCompletionTokens = estimateTokens(text)
                )
            )
        }

        val err = primaryResult.exceptionOrNull()
        if (token.isCancelled()) {
            return Result.failure(IllegalStateException("Permintaan AI dibatalkan."))
        }

        // Try Backup slot if configured and usable
        val canTryBackup = backup != null &&
            backup.baseUrl.isNotBlank() &&
            backup.modelId.isNotBlank() &&
            (!AiProviderCatalog.byId(backup.providerId).requiresApiKey || backupApiKey.isNotBlank())

        if (canTryBackup && backup != null) {
            log("WARN", primary.providerId, primary.modelId, "Fallback ke Backup (${backup.providerId}): ${err?.message}")
            val backupResult = callSlotWithRetry(backup, backupApiKey, request, token)
            if (backupResult.isSuccess) {
                val text = backupResult.getOrThrow()
                return Result.success(
                    AiResponse(
                        text = text,
                        providerId = backup.providerId,
                        modelId = backup.modelId,
                        usedBackupSlot = true,
                        estimatedPromptTokens = (promptChars / 4).coerceAtLeast(1),
                        estimatedCompletionTokens = estimateTokens(text)
                    )
                )
            }
            return Result.failure(
                IllegalStateException(
                    "Primary (${primary.providerId}) gagal: ${err?.message}. Backup (${backup.providerId}) juga gagal: ${backupResult.exceptionOrNull()?.message}. Mode manual tetap berjalan normal."
                )
            )
        }

        return Result.failure(err ?: IllegalStateException("Permintaan AI gagal."))
    }

    /**
     * Runs multi-turn tool loop (max 4 rounds) when model outputs `TOOL:{"name":...,"args":{...}}`.
     */
    fun executeWithTools(
        primary: AiSlotConfig,
        primaryApiKey: String,
        backup: AiSlotConfig? = null,
        backupApiKey: String = "",
        featureModelOverride: String = "",
        request: AiMessagesRequest,
        token: AiCancellationToken = AiCancellationToken(),
        toolRunner: (String) -> String?
    ): Result<AiResponse> {
        val conv = request.messages.toMutableList()
        var lastResp: AiResponse? = null
        for (round in 0 until 4) {
            if (token.isCancelled()) return Result.failure(IllegalStateException("Permintaan AI dibatalkan."))
            val res = executeMessages(
                primary = primary,
                primaryApiKey = primaryApiKey,
                backup = backup,
                backupApiKey = backupApiKey,
                featureModelOverride = featureModelOverride,
                request = request.copy(
                    messages = conv,
                    onStreamChunk = if (round == 0) request.onStreamChunk else null
                ),
                token = token
            )
            if (res.isFailure) return res
            val resp = res.getOrThrow()
            lastResp = resp
            val toolOut = toolRunner(resp.text) ?: return Result.success(resp)
            conv.add(AiChatMessage("assistant", resp.text))
            conv.add(AiChatMessage("user", "TOOL_RESULT:\n$toolOut\nLanjutkan jawabanmu."))
        }
        return lastResp?.let { Result.success(it) }
            ?: Result.failure(IllegalStateException("Loop tool AI melebihi batas."))
    }

    fun testConnection(config: AiSlotConfig, apiKey: String): Result<String> = runCatching {
        val req = AiMessagesRequest(
            systemPrompt = "You are a connectivity probe. Reply with exactly: OK",
            messages = listOf(AiChatMessage("user", "Ping")),
            maxTokensOverride = 64
        )
        val res = callSlotOnce(config, apiKey, req, AiCancellationToken())
        "Terhubung ke ${AiProviderCatalog.byId(config.providerId).displayName} (${config.modelId}): ${res.trim().take(40)}"
    }

    fun syncModels(config: AiSlotConfig, apiKey: String): Result<List<String>> = runCatching {
        val preset = AiProviderCatalog.byId(config.providerId)
        val baseUrl = validateBaseUrl(config.baseUrl.ifBlank { preset.defaultBaseUrl })
        if (preset.requiresApiKey && apiKey.isBlank()) {
            throw IllegalStateException("API Key untuk ${preset.displayName} masih kosong.")
        }

        val modelsUrl = when (preset.protocol) {
            AiProtocol.GEMINI -> "$baseUrl/v1beta/models"
            AiProtocol.OPENAI -> "$baseUrl/models"
            AiProtocol.ANTHROPIC -> "$baseUrl/v1/models"
        }

        val conn = openConnection(modelsUrl, "GET", config.timeoutSec).apply {
            setRequestProperty("Accept", "application/json")
            applyAuthHeader(this, preset.protocol, apiKey)
            applyCustomHeaders(this, config.customHeadersJson)
        }

        val code = conn.responseCode
        val body = readBody(conn, code)
        if (code !in 200..299) {
            throw IllegalStateException(friendlyHttpError(code, body))
        }

        val root = JSONObject(body)
        val list = mutableListOf<String>()
        when (preset.protocol) {
            AiProtocol.GEMINI -> {
                val arr = root.optJSONArray("models") ?: JSONArray()
                for (i in 0 until arr.length()) {
                    val item = arr.optJSONObject(i) ?: continue
                    val name = item.optString("name", "").removePrefix("models/")
                    if (name.isNotBlank()) list.add(name)
                }
            }
            AiProtocol.OPENAI, AiProtocol.ANTHROPIC -> {
                val arr = root.optJSONArray("data") ?: JSONArray()
                for (i in 0 until arr.length()) {
                    val item = arr.optJSONObject(i) ?: continue
                    val id = item.optString("id", "").trim()
                    if (id.isNotBlank()) list.add(id)
                }
            }
        }
        val sorted = list.distinct().sorted()
        log("INFO", config.providerId, config.modelId, "Sinkronisasi /models berhasil: ${sorted.size} model.")
        if (sorted.isEmpty()) throw IllegalStateException("Endpoint tidak mengembalikan daftar model.")
        sorted
    }

    private fun callSlotWithRetry(
        config: AiSlotConfig,
        apiKey: String,
        request: AiMessagesRequest,
        token: AiCancellationToken
    ): Result<String> {
        var lastError: Throwable? = null
        val delays = longArrayOf(0L, 650L)
        for ((attempt, delayMs) in delays.withIndex()) {
            if (token.isCancelled()) {
                return Result.failure(IllegalStateException("Permintaan dibatalkan."))
            }
            if (delayMs > 0L) {
                runCatching { Thread.sleep(delayMs) }
            }
            val res = runCatching { callSlotOnce(config, apiKey, request, token) }
            if (res.isSuccess) return res
            val err = res.exceptionOrNull()
            lastError = err
            val msg = err?.message.orEmpty()
            val retryable = msg.contains("429") || msg.contains("500") || msg.contains("502") ||
                msg.contains("503") || msg.contains("504") || msg.contains("timeout", ignoreCase = true)
            if (!retryable || attempt == delays.lastIndex) break
            log("WARN", config.providerId, config.modelId, "Retry setelah error sementara: $msg")
        }
        return Result.failure(lastError ?: IllegalStateException("Permintaan AI gagal."))
    }

    private fun callSlotOnce(
        config: AiSlotConfig,
        apiKey: String,
        request: AiMessagesRequest,
        token: AiCancellationToken
    ): String {
        val preset = AiProviderCatalog.byId(config.providerId)
        val baseUrl = validateBaseUrl(config.baseUrl.ifBlank { preset.defaultBaseUrl })
        if (preset.requiresApiKey && apiKey.isBlank()) {
            throw IllegalStateException("API Key ${preset.displayName} belum diisi di Settings → AI.")
        }
        val model = config.modelId.trim().ifBlank { preset.defaultModel }
        require(model.isNotBlank()) { "Model ID belum dipilih untuk ${preset.displayName}." }

        val effectiveSys = buildString {
            if (config.systemPrompt.isNotBlank()) appendLine(config.systemPrompt.trim())
            if (request.systemPrompt.isNotBlank()) append(request.systemPrompt.trim())
        }
        val maxTok = request.maxTokensOverride ?: config.maxTokens
        val start = System.currentTimeMillis()
        val result = when (preset.protocol) {
            AiProtocol.GEMINI -> callGemini(baseUrl, model, apiKey, config, effectiveSys, request, maxTok)
            AiProtocol.OPENAI -> callOpenAiCompatible(baseUrl, model, apiKey, config, effectiveSys, request, maxTok, token)
            AiProtocol.ANTHROPIC -> callAnthropic(baseUrl, model, apiKey, config, effectiveSys, request, maxTok, token)
        }
        log("INFO", config.providerId, model, "OK dalam ${System.currentTimeMillis() - start} ms (~${estimateTokens(result)} tok)")
        return result
    }

    private fun callGemini(
        baseUrl: String,
        model: String,
        apiKey: String,
        config: AiSlotConfig,
        systemPrompt: String,
        request: AiMessagesRequest,
        maxTokens: Int
    ): String {
        val safeModel = model.removePrefix("models/")
        val endpoint = "$baseUrl/v1beta/models/$safeModel:generateContent"
        val conn = openConnection(endpoint, "POST", config.timeoutSec).apply {
            doOutput = true
            setRequestProperty("Content-Type", "application/json; charset=UTF-8")
            applyAuthHeader(this, AiProtocol.GEMINI, apiKey)
            applyCustomHeaders(this, config.customHeadersJson)
        }
        val contentsArr = JSONArray().apply {
            request.messages.forEach { m ->
                put(JSONObject().apply {
                    put("role", if (m.role == "assistant" || m.role == "model") "model" else "user")
                    put("parts", JSONArray().put(JSONObject().put("text", m.content)))
                })
            }
        }
        val body = JSONObject().apply {
            if (systemPrompt.isNotBlank()) {
                put("systemInstruction", JSONObject().apply {
                    put("parts", JSONArray().put(JSONObject().put("text", systemPrompt)))
                })
            }
            put("contents", contentsArr)
            put("generationConfig", JSONObject().apply {
                put("maxOutputTokens", maxTokens)
                put("temperature", config.temperature.toDouble())
                if (request.jsonSchema != null) {
                    put("responseMimeType", "application/json")
                    put("responseSchema", request.jsonSchema)
                } else if (request.jsonMode) {
                    put("responseMimeType", "application/json")
                }
            })
        }
        OutputStreamWriter(conn.outputStream, StandardCharsets.UTF_8).use { it.write(body.toString()) }
        val code = conn.responseCode
        val resp = readBody(conn, code)
        if (code !in 200..299) {
            log("ERR", config.providerId, model, friendlyHttpError(code, resp))
            throw IllegalStateException(friendlyHttpError(code, resp))
        }
        val root = JSONObject(resp)
        val parts = root.optJSONArray("candidates")
            ?.optJSONObject(0)
            ?.optJSONObject("content")
            ?.optJSONArray("parts")
            ?: throw IllegalStateException("Respons Gemini tidak berisi konten.")
        val sb = StringBuilder()
        for (i in 0 until parts.length()) {
            sb.append(parts.optJSONObject(i)?.optString("text").orEmpty())
        }
        val out = sb.toString()
        if (out.isBlank()) throw IllegalStateException("Respons Gemini kosong.")
        return out
    }

    private fun callOpenAiCompatible(
        baseUrl: String,
        model: String,
        apiKey: String,
        config: AiSlotConfig,
        systemPrompt: String,
        request: AiMessagesRequest,
        maxTokens: Int,
        token: AiCancellationToken
    ): String {
        val wantStream = config.streamingEnabled && request.onStreamChunk != null && !request.jsonMode
        val endpoint = "$baseUrl/chat/completions"
        val conn = openConnection(endpoint, "POST", config.timeoutSec).apply {
            doOutput = true
            setRequestProperty("Content-Type", "application/json; charset=UTF-8")
            applyAuthHeader(this, AiProtocol.OPENAI, apiKey)
            applyCustomHeaders(this, config.customHeadersJson)
        }
        val messages = JSONArray().apply {
            if (systemPrompt.isNotBlank()) {
                put(JSONObject().put("role", "system").put("content", systemPrompt))
            }
            request.messages.forEach { m ->
                put(JSONObject().put("role", if (m.role == "model") "assistant" else m.role).put("content", m.content))
            }
        }
        val body = JSONObject().apply {
            put("model", model)
            put("messages", messages)
            put("max_tokens", maxTokens)
            put("temperature", config.temperature.toDouble())
            if (wantStream) put("stream", true)
            if (request.jsonMode || request.jsonSchema != null) {
                put("response_format", JSONObject().put("type", "json_object"))
            }
        }
        OutputStreamWriter(conn.outputStream, StandardCharsets.UTF_8).use { it.write(body.toString()) }
        val code = conn.responseCode
        if (code !in 200..299) {
            val errBody = readBody(conn, code)
            log("ERR", config.providerId, model, friendlyHttpError(code, errBody))
            throw IllegalStateException(friendlyHttpError(code, errBody))
        }

        if (wantStream) {
            val sb = StringBuilder()
            BufferedReader(InputStreamReader(conn.inputStream, StandardCharsets.UTF_8)).use { br ->
                var line: String?
                while (br.readLine().also { line = it } != null) {
                    if (token.isCancelled()) break
                    val raw = line?.trim().orEmpty()
                    if (!raw.startsWith("data:")) continue
                    val payload = raw.removePrefix("data:").trim()
                    if (payload == "[DONE]") break
                    runCatching {
                        val delta = JSONObject(payload)
                            .optJSONArray("choices")
                            ?.optJSONObject(0)
                            ?.optJSONObject("delta")
                            ?.optString("content")
                            .orEmpty()
                        if (delta.isNotEmpty()) {
                            sb.append(delta)
                            request.onStreamChunk?.invoke(delta)
                        }
                    }
                }
            }
            if (sb.isEmpty()) throw IllegalStateException("Respons streaming kosong.")
            return sb.toString()
        }

        val resp = readBody(conn, code)
        val content = JSONObject(resp)
            .optJSONArray("choices")
            ?.optJSONObject(0)
            ?.optJSONObject("message")
            ?.optString("content")
            .orEmpty()
        if (content.isBlank()) throw IllegalStateException("Respons provider kosong.")
        return content
    }

    private fun callAnthropic(
        baseUrl: String,
        model: String,
        apiKey: String,
        config: AiSlotConfig,
        systemPrompt: String,
        request: AiMessagesRequest,
        maxTokens: Int,
        token: AiCancellationToken
    ): String {
        val wantStream = config.streamingEnabled && request.onStreamChunk != null && !request.jsonMode
        val endpoint = "$baseUrl/v1/messages"
        val conn = openConnection(endpoint, "POST", config.timeoutSec).apply {
            doOutput = true
            setRequestProperty("Content-Type", "application/json; charset=UTF-8")
            applyAuthHeader(this, AiProtocol.ANTHROPIC, apiKey)
            applyCustomHeaders(this, config.customHeadersJson)
        }
        val messagesArr = JSONArray().apply {
            request.messages.forEach { m ->
                put(JSONObject().put("role", if (m.role == "model") "assistant" else m.role).put("content", m.content))
            }
        }
        val body = JSONObject().apply {
            put("model", model)
            put("max_tokens", maxTokens)
            put("temperature", config.temperature.toDouble())
            if (systemPrompt.isNotBlank()) put("system", systemPrompt)
            if (wantStream) put("stream", true)
            put("messages", messagesArr)
        }
        OutputStreamWriter(conn.outputStream, StandardCharsets.UTF_8).use { it.write(body.toString()) }
        val code = conn.responseCode
        if (code !in 200..299) {
            val errBody = readBody(conn, code)
            log("ERR", config.providerId, model, friendlyHttpError(code, errBody))
            throw IllegalStateException(friendlyHttpError(code, errBody))
        }

        if (wantStream) {
            val sb = StringBuilder()
            BufferedReader(InputStreamReader(conn.inputStream, StandardCharsets.UTF_8)).use { br ->
                var line: String?
                while (br.readLine().also { line = it } != null) {
                    if (token.isCancelled()) break
                    val raw = line?.trim().orEmpty()
                    if (!raw.startsWith("data:")) continue
                    val payload = raw.removePrefix("data:").trim()
                    runCatching {
                        val evt = JSONObject(payload)
                        if (evt.optString("type") == "content_block_delta") {
                            val txt = evt.optJSONObject("delta")?.optString("text").orEmpty()
                            if (txt.isNotEmpty()) {
                                sb.append(txt)
                                request.onStreamChunk?.invoke(txt)
                            }
                        }
                    }
                }
            }
            if (sb.isEmpty()) throw IllegalStateException("Respons streaming Anthropic kosong.")
            return sb.toString()
        }

        val resp = readBody(conn, code)
        val contentArr = JSONObject(resp).optJSONArray("content")
            ?: throw IllegalStateException("Respons Anthropic tidak berisi content.")
        val sb = StringBuilder()
        for (i in 0 until contentArr.length()) {
            val part = contentArr.optJSONObject(i) ?: continue
            if (part.optString("type") == "text") {
                sb.append(part.optString("text"))
            }
        }
        val out = sb.toString()
        if (out.isBlank()) throw IllegalStateException("Respons Anthropic kosong.")
        return out
    }

    private fun openConnection(endpoint: String, method: String, timeoutSec: Int): HttpURLConnection {
        val url = URL(endpoint)
        return (url.openConnection() as HttpURLConnection).apply {
            requestMethod = method
            connectTimeout = (timeoutSec.coerceIn(10, 120) * 1000) / 2
            readTimeout = timeoutSec.coerceIn(10, 180) * 1000
        }
    }

    private fun applyAuthHeader(conn: HttpURLConnection, protocol: AiProtocol, apiKey: String) {
        if (apiKey.isBlank()) return
        when (protocol) {
            AiProtocol.GEMINI -> conn.setRequestProperty("x-goog-api-key", apiKey)
            AiProtocol.OPENAI -> conn.setRequestProperty("Authorization", "Bearer $apiKey")
            AiProtocol.ANTHROPIC -> {
                conn.setRequestProperty("x-api-key", apiKey)
                conn.setRequestProperty("anthropic-version", "2023-06-01")
            }
        }
    }

    private fun applyCustomHeaders(conn: HttpURLConnection, rawJson: String) {
        if (rawJson.isBlank()) return
        runCatching {
            val obj = JSONObject(rawJson)
            val keys = obj.keys()
            while (keys.hasNext()) {
                val k = keys.next().trim()
                if (k.isNotEmpty()) {
                    conn.setRequestProperty(k, obj.optString(k, ""))
                }
            }
        }
    }

    private fun readBody(conn: HttpURLConnection, code: Int): String {
        val stream = if (code in 200..299) conn.inputStream else conn.errorStream
        return stream?.let {
            BufferedReader(InputStreamReader(it, StandardCharsets.UTF_8)).use { br -> br.readText() }
        }.orEmpty()
    }

    private fun friendlyHttpError(code: Int, body: String): String {
        val apiMsg = runCatching {
            val obj = JSONObject(body)
            obj.optJSONObject("error")?.optString("message")
                ?: obj.optString("message").takeIf { it.isNotBlank() }
        }.getOrNull()
        val shortDetail = (apiMsg ?: body.take(220)).replace(Regex("\\s+"), " ").trim()
        return when (code) {
            401, 403 -> "HTTP $code — API Key tidak valid atau akses ditolak. Cek Settings → AI."
            404 -> "HTTP 404 — Endpoint atau model tidak ditemukan. Sinkronkan daftar model terlebih dahulu."
            429 -> "HTTP 429 — Batas laju (rate limit) tercapai. Tunggu sebentar atau pakai Backup provider."
            in 500..599 -> "HTTP $code — Server provider sedang bermasalah. ($shortDetail)"
            else -> "HTTP $code: $shortDetail"
        }
    }
}
