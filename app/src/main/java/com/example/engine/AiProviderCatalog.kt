package com.example.engine

import org.json.JSONArray
import org.json.JSONObject

enum class AiProtocol(val label: String) {
    GEMINI("Gemini (generateContent)"),
    OPENAI("OpenAI-compatible"),
    ANTHROPIC("Anthropic Messages")
}

enum class AiFeatureSlot(val label: String) {
    CHAT("Chat"),
    PATCH("Patch / Edit"),
    AUTO_FIX("Auto-Fix"),
    EXPLAIN("Explain"),
    TRANSLATE("Translate")
}

data class AiProviderPreset(
    val id: String,
    val displayName: String,
    val protocol: AiProtocol,
    val defaultBaseUrl: String,
    val defaultModel: String,
    val requiresApiKey: Boolean = true,
    val note: String = ""
)

data class AiSlotConfig(
    val providerId: String = "gemini",
    val baseUrl: String = "https://generativelanguage.googleapis.com",
    val modelId: String = "gemini-2.5-flash",
    val temperature: Float = 0.3f,
    val maxTokens: Int = 4096,
    val timeoutSec: Int = 45,
    val systemPrompt: String = "",
    val customHeadersJson: String = "",
    val streamingEnabled: Boolean = true
) {
    fun toSafeJson(): JSONObject = JSONObject().apply {
        put("providerId", providerId)
        put("baseUrl", baseUrl)
        put("modelId", modelId)
        put("temperature", temperature.toDouble())
        put("maxTokens", maxTokens)
        put("timeoutSec", timeoutSec)
        put("systemPrompt", systemPrompt)
        put("customHeadersJson", customHeadersJson)
        put("streamingEnabled", streamingEnabled)
    }

    companion object {
        fun fromJson(obj: JSONObject?): AiSlotConfig {
            if (obj == null) return AiSlotConfig()
            val pId = obj.optString("providerId", "gemini")
            val preset = AiProviderCatalog.byId(pId)
            return AiSlotConfig(
                providerId = pId,
                baseUrl = obj.optString("baseUrl", preset.defaultBaseUrl).ifBlank { preset.defaultBaseUrl },
                modelId = obj.optString("modelId", preset.defaultModel).ifBlank { preset.defaultModel },
                temperature = obj.optDouble("temperature", 0.3).toFloat().coerceIn(0f, 2f),
                maxTokens = obj.optInt("maxTokens", 4096).coerceIn(128, 32768),
                timeoutSec = obj.optInt("timeoutSec", 45).coerceIn(10, 180),
                systemPrompt = obj.optString("systemPrompt", ""),
                customHeadersJson = obj.optString("customHeadersJson", ""),
                streamingEnabled = obj.optBoolean("streamingEnabled", true)
            )
        }
    }
}

object AiProviderCatalog {
    val ALL: List<AiProviderPreset> = listOf(
        AiProviderPreset("gemini", "Google Gemini", AiProtocol.GEMINI, "https://generativelanguage.googleapis.com", "gemini-2.5-flash"),
        AiProviderPreset("anthropic", "Anthropic (Claude)", AiProtocol.ANTHROPIC, "https://api.anthropic.com", "claude-sonnet-4-20250514"),
        AiProviderPreset("openai", "OpenAI", AiProtocol.OPENAI, "https://api.openai.com/v1", "gpt-4o-mini"),
        AiProviderPreset("deepseek", "DeepSeek", AiProtocol.OPENAI, "https://api.deepseek.com/v1", "deepseek-chat"),
        AiProviderPreset("mistral", "Mistral", AiProtocol.OPENAI, "https://api.mistral.ai/v1", "mistral-small-latest"),
        AiProviderPreset("openrouter", "OpenRouter (ratusan model)", AiProtocol.OPENAI, "https://openrouter.ai/api/v1", "openrouter/auto"),
        AiProviderPreset("groq", "Groq", AiProtocol.OPENAI, "https://api.groq.com/openai/v1", "llama-3.3-70b-versatile"),
        AiProviderPreset("xai", "xAI (Grok)", AiProtocol.OPENAI, "https://api.x.ai/v1", "grok-2-latest"),
        AiProviderPreset("together", "Together AI", AiProtocol.OPENAI, "https://api.together.xyz/v1", "meta-llama/Llama-3.3-70B-Instruct-Turbo"),
        AiProviderPreset("fireworks", "Fireworks", AiProtocol.OPENAI, "https://api.fireworks.ai/inference/v1", "accounts/fireworks/models/llama-v3p3-70b-instruct"),
        AiProviderPreset("cerebras", "Cerebras", AiProtocol.OPENAI, "https://api.cerebras.ai/v1", "llama-3.3-70b"),
        AiProviderPreset("nvidia", "NVIDIA NIM", AiProtocol.OPENAI, "https://integrate.api.nvidia.com/v1", "meta/llama-3.3-70b-instruct"),
        AiProviderPreset("perplexity", "Perplexity", AiProtocol.OPENAI, "https://api.perplexity.ai", "sonar"),
        AiProviderPreset("qwen", "Qwen (DashScope Intl)", AiProtocol.OPENAI, "https://dashscope-intl.aliyuncs.com/compatible-mode/v1", "qwen-plus"),
        AiProviderPreset("moonshot", "Moonshot (Kimi)", AiProtocol.OPENAI, "https://api.moonshot.ai/v1", "moonshot-v1-8k"),
        AiProviderPreset("zhipu", "Zhipu (GLM)", AiProtocol.OPENAI, "https://open.bigmodel.cn/api/paas/v4", "glm-4-flash"),
        AiProviderPreset("siliconflow", "SiliconFlow", AiProtocol.OPENAI, "https://api.siliconflow.cn/v1", "deepseek-ai/DeepSeek-V3"),
        AiProviderPreset("huggingface", "Hugging Face Router", AiProtocol.OPENAI, "https://router.huggingface.co/v1", "Qwen/Qwen2.5-Coder-32B-Instruct"),
        AiProviderPreset("github_models", "GitHub Models", AiProtocol.OPENAI, "https://models.github.ai/inference", "openai/gpt-4o-mini"),
        AiProviderPreset("ollama", "Ollama (lokal)", AiProtocol.OPENAI, "http://127.0.0.1:11434/v1", "qwen2.5-coder", requiresApiKey = false, note = "Local server"),
        AiProviderPreset("lm_studio", "LM Studio (lokal)", AiProtocol.OPENAI, "http://127.0.0.1:1234/v1", "local-model", requiresApiKey = false, note = "Local server"),
        AiProviderPreset("custom_openai", "Custom OpenAI-compatible", AiProtocol.OPENAI, "", "", note = "Isi Base URL sendiri"),
        AiProviderPreset("custom_anthropic", "Custom Anthropic-compatible", AiProtocol.ANTHROPIC, "", "", note = "Isi Base URL sendiri")
    )

    fun byId(id: String): AiProviderPreset =
        ALL.firstOrNull { it.id == id } ?: ALL.first()

    fun exportConfigWithoutKeys(
        primary: AiSlotConfig,
        backup: AiSlotConfig,
        featureModels: Map<AiFeatureSlot, String>
    ): String {
        val root = JSONObject().apply {
            put("schema", "apk_editor_ai_config_v1")
            put("note", "API keys are intentionally excluded for security.")
            put("primary", primary.toSafeJson())
            put("backup", backup.toSafeJson())
            put("featureModels", JSONObject().apply {
                featureModels.forEach { (slot, model) ->
                    if (model.isNotBlank()) put(slot.name, model)
                }
            })
        }
        return root.toString(2)
    }

    fun importConfigWithoutKeys(rawJson: String): Triple<AiSlotConfig, AiSlotConfig, Map<AiFeatureSlot, String>> {
        val root = JSONObject(rawJson)
        val primary = AiSlotConfig.fromJson(root.optJSONObject("primary"))
        val backup = AiSlotConfig.fromJson(root.optJSONObject("backup"))
        val fmObj = root.optJSONObject("featureModels") ?: JSONObject()
        val fm = mutableMapOf<AiFeatureSlot, String>()
        AiFeatureSlot.entries.forEach { slot ->
            val v = fmObj.optString(slot.name, "").trim()
            if (v.isNotEmpty()) fm[slot] = v
        }
        return Triple(primary, backup, fm)
    }

    fun decodeModelsCache(raw: String): List<String> {
        if (raw.isBlank()) return emptyList()
        return runCatching {
            val arr = JSONArray(raw)
            buildList {
                for (i in 0 until arr.length()) {
                    val v = arr.optString(i).trim()
                    if (v.isNotEmpty()) add(v)
                }
            }
        }.getOrDefault(emptyList())
    }

    fun encodeModelsCache(models: List<String>): String =
        JSONArray(models.distinct().sorted()).toString()
}
