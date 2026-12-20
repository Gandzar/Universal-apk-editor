package com.example.engine

import org.json.JSONArray
import org.json.JSONObject
import java.io.BufferedReader
import java.io.InputStreamReader
import java.io.OutputStreamWriter
import java.net.HttpURLConnection
import java.net.URL
import java.nio.charset.StandardCharsets

enum class BuildOperationType(val label: String) {
    WORKSPACE_BUILD("APK Workspace Build & Sign"),
    SIGN_APK("APK JAR v1 Signing"),
    MERGE_SPLITS("Split APK Merge")
}

data class BuildErrorContext(
    val operation: BuildOperationType,
    val errorLog: String,
    val projectName: String = "",
    val packageName: String = "",
    val autoSignEnabled: Boolean = true,
    val compressNativeLibs: Boolean = false,
    val fileSample: List<String> = emptyList(),
    val manifestSnippet: String = ""
)

enum class AutoFixActionType {
    CLEAN_META_INF,
    DELETE_FILE,
    REWRITE_FILE,
    SET_AUTO_SIGN,
    SET_COMPRESS_NATIVE_LIBS,
    RETRY_ONLY
}

data class AiFixAction(
    val type: AutoFixActionType,
    val targetPath: String = "",
    val newContent: String = "",
    val boolValue: Boolean = false,
    val description: String = ""
)

data class AiBuildFixProposal(
    val diagnosis: String,
    val fixSummary: String,
    val actions: List<AiFixAction>
)

object GeminiRestClient {
    val PRESET_MODELS = listOf(
        "gemini-2.5-flash",
        "gemini-2.5-pro",
        "gemini-2.5-flash-lite",
        "gemini-3-flash-preview"
    )

    fun testConnection(apiKey: String, modelId: String): Result<String> = runCatching {
        val key = apiKey.trim()
        require(key.isNotEmpty()) { "Gemini API Key is empty." }
        val model = modelId.trim().ifEmpty { "gemini-2.5-flash" }
        val reply = callGenerateContent(
            apiKey = key,
            modelId = model,
            systemPrompt = "You are a connectivity probe. Reply with exactly: OK",
            userPrompt = "Ping",
            jsonSchema = null,
            maxOutputTokens = 64
        )
        "Connected to $model (${reply.trim().take(40)})"
    }

    fun generateText(
        apiKey: String,
        modelId: String,
        systemPrompt: String,
        userPrompt: String
    ): Result<String> = runCatching {
        val key = apiKey.trim()
        require(key.isNotEmpty()) { "Gemini API Key is not configured in Settings." }
        val model = modelId.trim().ifEmpty { "gemini-2.5-flash" }
        callGenerateContent(
            apiKey = key,
            modelId = model,
            systemPrompt = systemPrompt,
            userPrompt = userPrompt,
            jsonSchema = null,
            maxOutputTokens = 2048
        )
    }

    fun generateBuildFixProposal(
        apiKey: String,
        modelId: String,
        context: BuildErrorContext
    ): Result<AiBuildFixProposal> = runCatching {
        val key = apiKey.trim()
        require(key.isNotEmpty()) { "Gemini API Key is not configured in Settings." }
        val model = modelId.trim().ifEmpty { "gemini-2.5-flash" }

        val systemPrompt = """
            You are an Android APK build & packaging diagnostic expert inside APK Editor Master.
            Analyze the failed APK build/sign/merge error log and propose safe, concrete auto-fix actions.
            Allowed action types:
            - CLEAN_META_INF: remove stale META-INF signature files in workspace
            - DELETE_FILE: delete a corrupt/conflicting file at targetPath (relative path inside APK)
            - REWRITE_FILE: overwrite a text/XML file at targetPath with corrected newContent
            - SET_AUTO_SIGN: set autoSignOnBuild setting to boolValue
            - SET_COMPRESS_NATIVE_LIBS: set compressNativeLibs setting to boolValue
            - RETRY_ONLY: retry the build without modifying files
            Keep actions minimal, safe, and directly targeted at the error.
        """.trimIndent()

        val userPrompt = buildString {
            appendLine("Operation: ${context.operation.label}")
            if (context.projectName.isNotBlank()) appendLine("Project: ${context.projectName}")
            if (context.packageName.isNotBlank()) appendLine("Package: ${context.packageName}")
            appendLine("Settings: autoSignOnBuild=${context.autoSignEnabled}, compressNativeLibs=${context.compressNativeLibs}")
            appendLine("Error Log:")
            appendLine(context.errorLog.take(3500))
            if (context.fileSample.isNotEmpty()) {
                appendLine("Workspace files sample:")
                appendLine(context.fileSample.take(40).joinToString("\n"))
            }
            if (context.manifestSnippet.isNotBlank()) {
                appendLine("Manifest snippet:")
                appendLine(context.manifestSnippet.take(2500))
            }
        }

        val schema = JSONObject().apply {
            put("type", "OBJECT")
            put("properties", JSONObject().apply {
                put("diagnosis", JSONObject().apply {
                    put("type", "STRING")
                    put("description", "Clear explanation of why the APK build/sign/merge failed.")
                })
                put("fixSummary", JSONObject().apply {
                    put("type", "STRING")
                    put("description", "Short summary of the fix that will be applied.")
                })
                put("actions", JSONObject().apply {
                    put("type", "ARRAY")
                    put("items", JSONObject().apply {
                        put("type", "OBJECT")
                        put("properties", JSONObject().apply {
                            put("type", JSONObject().apply {
                                put("type", "STRING")
                                put("enum", JSONArray(AutoFixActionType.entries.map { it.name }))
                            })
                            put("targetPath", JSONObject().apply { put("type", "STRING") })
                            put("newContent", JSONObject().apply { put("type", "STRING") })
                            put("boolValue", JSONObject().apply { put("type", "BOOLEAN") })
                            put("description", JSONObject().apply { put("type", "STRING") })
                        })
                        put("required", JSONArray(listOf("type", "description")))
                    })
                })
            })
            put("required", JSONArray(listOf("diagnosis", "fixSummary", "actions")))
        }

        val rawJson = callGenerateContent(
            apiKey = key,
            modelId = model,
            systemPrompt = systemPrompt,
            userPrompt = userPrompt,
            jsonSchema = schema,
            maxOutputTokens = 4096
        )

        parseProposalJson(rawJson)
    }

    fun generateBuildFixProposalWithAiCore(
        primary: AiSlotConfig,
        primaryKey: String,
        backup: AiSlotConfig,
        backupKey: String,
        featureModelOverride: String,
        context: BuildErrorContext,
        analyzedContext: String = ""
    ): Result<AiBuildFixProposal> = runCatching {
        val systemPrompt = """
            You are an Android APK build & packaging diagnostic expert inside APK Editor Master.
            Analyze the failed APK build/sign/merge error log and reply ONLY with a valid JSON object:
            {
              "diagnosis": "...",
              "fixSummary": "...",
              "actions": [
                {"type": "CLEAN_META_INF|DELETE_FILE|REWRITE_FILE|SET_AUTO_SIGN|SET_COMPRESS_NATIVE_LIBS|RETRY_ONLY", "targetPath": "", "newContent": "", "boolValue": false, "description": "..."}
              ]
            }
            Keep actions minimal, safe, and directly targeted at the root cause.
        """.trimIndent()

        val userPrompt = buildString {
            appendLine("Operation: ${context.operation.label}")
            if (context.projectName.isNotBlank()) appendLine("Project: ${context.projectName}")
            if (context.packageName.isNotBlank()) appendLine("Package: ${context.packageName}")
            appendLine("Settings: autoSignOnBuild=${context.autoSignEnabled}, compressNativeLibs=${context.compressNativeLibs}")
            if (analyzedContext.isNotBlank()) {
                appendLine(analyzedContext)
            } else {
                appendLine("Error Log:")
                appendLine(context.errorLog.take(3500))
            }
            if (context.fileSample.isNotEmpty()) {
                appendLine("Workspace files sample:")
                appendLine(context.fileSample.take(40).joinToString("\n"))
            }
            if (context.manifestSnippet.isNotBlank()) {
                appendLine("Manifest snippet:")
                appendLine(context.manifestSnippet.take(2500))
            }
        }

        val resp = AiCore.execute(
            primary = primary,
            primaryApiKey = primaryKey,
            backup = backup,
            backupApiKey = backupKey,
            featureModelOverride = featureModelOverride,
            request = AiRequest(
                systemPrompt = systemPrompt,
                userPrompt = userPrompt,
                jsonMode = true,
                maxTokensOverride = 3072,
                featureSlot = AiFeatureSlot.AUTO_FIX
            )
        ).getOrThrow()

        parseProposalJson(HybridPatchParser.parseJson(resp.text).toString())
    }

    private fun parseProposalJson(rawJson: String): AiBuildFixProposal {
        val cleaned = rawJson.trim()
            .removePrefix("```json")
            .removePrefix("```")
            .removeSuffix("```")
            .trim()
        val obj = JSONObject(cleaned)
        val diagnosis = obj.optString("diagnosis", "Unable to determine root cause.")
        val fixSummary = obj.optString("fixSummary", "Apply recommended adjustments and retry.")
        val arr = obj.optJSONArray("actions") ?: JSONArray()
        val actions = buildList {
            for (i in 0 until arr.length()) {
                val item = arr.optJSONObject(i) ?: continue
                val typeStr = item.optString("type", AutoFixActionType.RETRY_ONLY.name)
                val type = runCatching { AutoFixActionType.valueOf(typeStr) }
                    .getOrDefault(AutoFixActionType.RETRY_ONLY)
                add(
                    AiFixAction(
                        type = type,
                        targetPath = item.optString("targetPath", ""),
                        newContent = item.optString("newContent", ""),
                        boolValue = item.optBoolean("boolValue", false),
                        description = item.optString("description", type.name)
                    )
                )
            }
        }
        return AiBuildFixProposal(
            diagnosis = diagnosis,
            fixSummary = fixSummary,
            actions = actions.ifEmpty {
                listOf(
                    AiFixAction(
                        type = AutoFixActionType.RETRY_ONLY,
                        description = "Retry build with current configuration"
                    )
                )
            }
        )
    }

    internal fun callGenerateContent(
        apiKey: String,
        modelId: String,
        systemPrompt: String,
        userPrompt: String,
        jsonSchema: JSONObject?,
        maxOutputTokens: Int
    ): String {
        val safeModel = modelId.removePrefix("models/")
        val endpoint = "https://generativelanguage.googleapis.com/v1beta/models/$safeModel:generateContent"
        val url = URL(endpoint)
        val conn = (url.openConnection() as HttpURLConnection).apply {
            requestMethod = "POST"
            connectTimeout = 20_000
            readTimeout = 45_000
            doOutput = true
            setRequestProperty("Content-Type", "application/json; charset=UTF-8")
            setRequestProperty("x-goog-api-key", apiKey)
        }

        val body = JSONObject().apply {
            put("systemInstruction", JSONObject().apply {
                put("parts", JSONArray().put(JSONObject().put("text", systemPrompt)))
            })
            put("contents", JSONArray().put(JSONObject().apply {
                put("role", "user")
                put("parts", JSONArray().put(JSONObject().put("text", userPrompt)))
            }))
            put("generationConfig", JSONObject().apply {
                put("maxOutputTokens", maxOutputTokens)
                if (jsonSchema != null) {
                    put("responseMimeType", "application/json")
                    put("responseSchema", jsonSchema)
                }
            })
        }

        OutputStreamWriter(conn.outputStream, StandardCharsets.UTF_8).use { writer ->
            writer.write(body.toString())
        }

        val code = conn.responseCode
        val stream = if (code in 200..299) conn.inputStream else conn.errorStream
        val responseText = stream?.let {
            BufferedReader(InputStreamReader(it, StandardCharsets.UTF_8)).use { br -> br.readText() }
        }.orEmpty()

        if (code !in 200..299) {
            val apiMsg = runCatching {
                JSONObject(responseText).optJSONObject("error")?.optString("message")
            }.getOrNull()
            throw IllegalStateException("Gemini API HTTP $code: ${apiMsg ?: responseText.take(300)}")
        }

        val root = JSONObject(responseText)
        val candidates = root.optJSONArray("candidates")
            ?: throw IllegalStateException("Gemini returned no candidates.")
        val first = candidates.optJSONObject(0)
            ?: throw IllegalStateException("Empty Gemini candidate.")
        val parts = first.optJSONObject("content")?.optJSONArray("parts")
            ?: throw IllegalStateException("Gemini response had no content parts.")
        val textSb = StringBuilder()
        for (i in 0 until parts.length()) {
            textSb.append(parts.optJSONObject(i)?.optString("text").orEmpty())
        }
        val result = textSb.toString()
        if (result.isBlank()) throw IllegalStateException("Gemini returned empty text.")
        return result
    }
}
