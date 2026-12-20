package com.example.engine

import org.json.JSONArray
import org.json.JSONObject

enum class AiWorkspaceOpType {
    UPSERT_FILE,
    PATCH_ARSC_STRINGS,
    ADD_PATCH_TEMPLATE,
    DELETE_FILE,
    SET_BUILD_OPTIONS
}

data class AiArscPatch(
    val index: Int,
    val newValue: String,
    val oldValue: String = ""
)

data class AiWorkspaceOp(
    val type: AiWorkspaceOpType,
    val targetPath: String = "",
    val content: String = "",
    val arscPatches: List<AiArscPatch> = emptyList(),
    val templateTitle: String = "",
    val templateCategory: String = "AI Feature",
    val autoSign: Boolean? = null,
    val compressNativeLibs: Boolean? = null,
    val description: String = ""
)

data class AiFeaturePlan(
    val summary: String,
    val explanation: String,
    val buildAfterApply: Boolean,
    val operations: List<AiWorkspaceOp>
)

data class AiFeatureContext(
    val projectName: String,
    val packageName: String,
    val versionName: String,
    val manifestXml: String,
    val fileSample: List<String>,
    val dexEntries: List<String>,
    val arscSample: List<ArscStringEntry>,
    val autoSignEnabled: Boolean,
    val compressNativeLibs: Boolean
)

enum class AiToolTarget(
    val title: String,
    val subtitle: String,
    val quickPrompts: List<String>
) {
    DEX_TOOLS(
        title = "AI DEX & String Assistant",
        subtitle = "Analyze Dalvik classes, strings, obfuscation, or generate hook ideas",
        quickPrompts = listOf(
            "Audit classes & strings for interesting APIs, endpoints, or security risks",
            "Find potential licensing, ads, or feature-flag classes to inspect",
            "Explain obfuscation patterns & suggest XOR decryption helpers"
        )
    ),
    AXML_VIEWER(
        title = "AI Manifest Auditor",
        subtitle = "Inspect permissions, exported components, deep links, and hardening",
        quickPrompts = listOf(
            "Audit dangerous permissions and exported components for security risks",
            "Summarize entry points, activities, services, and deep links",
            "Suggest manifest tweaks for debugging or feature customization"
        )
    ),
    ARSC_EDITOR(
        title = "AI Resource & String Assistant",
        subtitle = "Translate UI strings, rebrand text, or batch-generate ARSC edits",
        quickPrompts = listOf(
            "Terjemahkan string UI utama yang aman ke Bahasa Indonesia",
            "Cari dan jelaskan string penting terkait menu, login, atau fitur premium",
            "Perbaiki atau rapikan label tombol dan pesan dialog agar lebih jelas"
        )
    ),
    SQLITE_EDITOR(
        title = "AI SQLite Assistant",
        subtitle = "Generate SQL queries from plain language or analyze table data",
        quickPrompts = listOf(
            "Buat query SQL untuk melihat ringkasan dan isi tabel aktif",
            "Analisa struktur tabel & jelaskan fungsi kolom yang tersedia",
            "Cari baris yang paling penting atau berpotensi konfigurasi fitur"
        )
    ),
    PATCH_STUDIO(
        title = "AI Smali & Feature Patch Generator",
        subtitle = "Generate ready-to-use Smali, Toast, or feature mod snippets",
        quickPrompts = listOf(
            "Buat Smali Toast sambutan saat Activity dibuka",
            "Buat template Smali hook log parameter & return value boolean true",
            "Buat patch konfigurasi fitur baru dengan dialog/snackbar"
        )
    ),
    SO_EDITOR(
        title = "AI Native ELF / .so Assistant",
        subtitle = "Analyze native symbols/strings and suggest safe same-length patches",
        quickPrompts = listOf(
            "Analisa string native (.rodata/.dynstr) dan temukan URL/flag penting",
            "Rekomendasikan string yang aman di-patch (panjang byte <= batas)",
            "Jelaskan arsitektur & struktur section ELF dari file .so ini"
        )
    ),
    SIGN_VERIFY(
        title = "AI Signature & Certificate Auditor",
        subtitle = "Verify v1/v2/v3 status, certificate trustworthiness, and signing advice",
        quickPrompts = listOf(
            "Audit status signature v1/v2/v3 dan keamanan sertifikat APK ini",
            "Jelaskan arti fingerprint SHA-256 / SHA-1 serta efek resign dengan test key"
        )
    ),
    COLOR_CONVERTER(
        title = "AI Theme & Smali Color Generator",
        subtitle = "Generate matching ARGB Hex & Smali signed const from a color vibe",
        quickPrompts = listOf(
            "Warna aksen Emerald Dark modern untuk tombol utama (#FF10B981)",
            "Warna Crimson Neon tegas untuk badge peringatan",
            "Warna Deep Midnight Surface gelap elegan untuk background UI"
        )
    ),
    WORKSPACE_FILE(
        title = "AI Code & Config Assistant",
        subtitle = "Explain, refactor, or add features to the currently open file",
        quickPrompts = listOf(
            "Jelaskan isi dan fungsi file ini secara ringkas",
            "Tambahkan konfigurasi/fitur baru yang rapi ke dalam file ini",
            "Periksa apakah ada error sintaks atau nilai yang salah"
        )
    )
}

data class AiToolRequestContext(
    val target: AiToolTarget,
    val prompt: String,
    val summaryHeader: String,
    val detailSnippet: String,
    val arscEntries: List<ArscStringEntry> = emptyList(),
    val currentFilePath: String = "",
    val currentFileContent: String = ""
)

data class AiToolAssistResult(
    val answerText: String,
    val sqlQuery: String = "",
    val arscPatches: List<AiArscPatch> = emptyList(),
    val templateTitle: String = "",
    val templateCategory: String = "",
    val templateCode: String = "",
    val rewrittenFileContent: String = "",
    val suggestedHexColor: String = ""
)

object GeminiStudioEngine {

    fun generateFeaturePlan(
        apiKey: String,
        modelId: String,
        userCommand: String,
        context: AiFeatureContext
    ): Result<AiFeaturePlan> = runCatching {
        val key = apiKey.trim()
        require(key.isNotEmpty()) { "Gemini API Key is not configured in Settings." }
        val cmd = userCommand.trim()
        require(cmd.isNotEmpty()) { "Please enter an instruction or feature command." }
        val model = modelId.trim().ifEmpty { "gemini-2.5-flash" }

        val systemPrompt = """
            You are an AI Studio Build Agent inside APK Editor Master.
            The user wants to modify or add new features/resources/patches to an unpacked Android APK project.
            Inspect the APK project context and respond with a practical, concrete execution plan.
            IMPORTANT BINARY SAFETY RULES:
            - Compiled binary files (`AndroidManifest.xml`, `resources.arsc`, `classes*.dex`, `lib/*.so`, PNGs) CANNOT be overwritten with plain text via UPSERT_FILE.
            - However, editable Smali source files under `smali/.../*.smali` (or `smali_classes2/.../*.smali`) ARE automatically compiled into `classes*.dex` by the built-in Smali assembler during APK build! You can inspect, create, or update `.smali` files under `smali/` when adding code features (like Toasts, hooks, or helper classes).
            - To modify compiled Android strings in `resources.arsc`, ALWAYS use PATCH_ARSC_STRINGS referencing exact numeric `index` values from the ARSC String Pool list provided.
            - To add config/web/feature assets into the APK project, use UPSERT_FILE under `assets/...` or `smali/...`, AND/OR use ADD_PATCH_TEMPLATE to save snippets into Patch Studio.
            - Respond in the same language as the user's command (e.g. Indonesian if prompted in Indonesian).
        """.trimIndent()

        val userPrompt = buildString {
            appendLine("USER COMMAND: $cmd")
            appendLine("APK Project: ${context.projectName} | Package: ${context.packageName} | Version: ${context.versionName}")
            appendLine("Build settings: autoSign=${context.autoSignEnabled}, compressNativeLibs=${context.compressNativeLibs}")
            if (context.dexEntries.isNotEmpty()) {
                appendLine("DEX files: ${context.dexEntries.joinToString(", ")}")
            }
            if (context.fileSample.isNotEmpty()) {
                appendLine("Workspace files sample:")
                appendLine(context.fileSample.take(50).joinToString("\n"))
            }
            if (context.manifestXml.isNotBlank()) {
                appendLine("Decoded AndroidManifest.xml (read-only reference unless plain text):")
                appendLine(context.manifestXml.take(3000))
            }
            if (context.arscSample.isNotEmpty()) {
                appendLine("resources.arsc Global String Pool sample (index: value):")
                context.arscSample.take(80).forEach { entry ->
                    if (entry.value.isNotBlank()) {
                        appendLine("${entry.index}: ${entry.value.replace("\n", "\\n").take(140)}")
                    }
                }
            }
        }

        val schema = JSONObject().apply {
            put("type", "OBJECT")
            put("properties", JSONObject().apply {
                put("summary", JSONObject().apply { put("type", "STRING") })
                put("explanation", JSONObject().apply { put("type", "STRING") })
                put("buildAfterApply", JSONObject().apply { put("type", "BOOLEAN") })
                put("operations", JSONObject().apply {
                    put("type", "ARRAY")
                    put("items", JSONObject().apply {
                        put("type", "OBJECT")
                        put("properties", JSONObject().apply {
                            put("type", JSONObject().apply {
                                put("type", "STRING")
                                put("enum", JSONArray(AiWorkspaceOpType.entries.map { it.name }))
                            })
                            put("targetPath", JSONObject().apply { put("type", "STRING") })
                            put("content", JSONObject().apply { put("type", "STRING") })
                            put("templateTitle", JSONObject().apply { put("type", "STRING") })
                            put("templateCategory", JSONObject().apply { put("type", "STRING") })
                            put("autoSign", JSONObject().apply { put("type", "BOOLEAN") })
                            put("compressNativeLibs", JSONObject().apply { put("type", "BOOLEAN") })
                            put("description", JSONObject().apply { put("type", "STRING") })
                            put("arscPatches", JSONObject().apply {
                                put("type", "ARRAY")
                                put("items", JSONObject().apply {
                                    put("type", "OBJECT")
                                    put("properties", JSONObject().apply {
                                        put("index", JSONObject().apply { put("type", "INTEGER") })
                                        put("newValue", JSONObject().apply { put("type", "STRING") })
                                    })
                                    put("required", JSONArray(listOf("index", "newValue")))
                                })
                            })
                        })
                        put("required", JSONArray(listOf("type", "description")))
                    })
                })
            })
            put("required", JSONArray(listOf("summary", "explanation", "buildAfterApply", "operations")))
        }

        val rawJson = GeminiRestClient.callGenerateContent(
            apiKey = key,
            modelId = model,
            systemPrompt = systemPrompt,
            userPrompt = userPrompt,
            jsonSchema = schema,
            maxOutputTokens = 4096
        )

        parseFeaturePlanJson(rawJson, context.arscSample)
    }

    fun generateFeaturePlanWithAiCore(
        primary: AiSlotConfig,
        primaryKey: String,
        backup: AiSlotConfig,
        backupKey: String,
        featureModelOverride: String,
        userCommand: String,
        context: AiFeatureContext
    ): Result<AiFeaturePlan> = runCatching {
        val cmd = userCommand.trim()
        require(cmd.isNotEmpty()) { "Masukkan perintah atau fitur yang ingin dibuat." }

        val systemPrompt = """
            You are an AI Studio Build Agent inside APK Editor Master.
            Return ONLY a valid JSON object (no surrounding markdown prose) with fields:
            {
              "summary": "ringkasan 1-2 kalimat",
              "explanation": "penjelasan teknis",
              "buildAfterApply": false,
              "operations": [
                {
                  "type": "UPSERT_FILE|PATCH_ARSC_STRINGS|ADD_PATCH_TEMPLATE|DELETE_FILE|SET_BUILD_OPTIONS",
                  "targetPath": "smali/... or assets/...",
                  "content": "...",
                  "templateTitle": "...",
                  "templateCategory": "...",
                  "autoSign": true,
                  "compressNativeLibs": false,
                  "arscPatches": [{"index": 0, "newValue": "..."}],
                  "description": "..."
                }
              ]
            }
            RULES: Binary AndroidManifest.xml / resources.arsc / .dex / .so CANNOT be overwritten via UPSERT_FILE. Use PATCH_ARSC_STRINGS for ARSC string pool edits, and smali/*.smali for Smali classes compiled into classes.dex. Respond in Indonesian if prompted in Indonesian.
        """.trimIndent()

        val userPrompt = buildString {
            appendLine("USER COMMAND: $cmd")
            appendLine("APK Project: ${context.projectName} | Package: ${context.packageName} | Version: ${context.versionName}")
            appendLine("Build settings: autoSign=${context.autoSignEnabled}, compressNativeLibs=${context.compressNativeLibs}")
            if (context.dexEntries.isNotEmpty()) appendLine("DEX files: ${context.dexEntries.joinToString(", ")}")
            if (context.fileSample.isNotEmpty()) {
                appendLine("Workspace files sample:")
                appendLine(context.fileSample.take(50).joinToString("\n"))
            }
            if (context.manifestXml.isNotBlank()) {
                appendLine("Decoded AndroidManifest.xml:")
                appendLine(context.manifestXml.take(3000))
            }
            if (context.arscSample.isNotEmpty()) {
                appendLine("resources.arsc Global String Pool sample (index: value):")
                context.arscSample.take(80).forEach { entry ->
                    if (entry.value.isNotBlank()) {
                        appendLine("${entry.index}: ${entry.value.replace("\n", "\\n").take(140)}")
                    }
                }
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
                maxTokensOverride = 4096,
                featureSlot = AiFeatureSlot.PATCH
            )
        ).getOrThrow()

        parseFeaturePlanJson(HybridPatchParser.parseJson(resp.text).toString(), context.arscSample)
    }

    fun runToolAssistantWithAiCore(
        primary: AiSlotConfig,
        primaryKey: String,
        backup: AiSlotConfig,
        backupKey: String,
        featureModelOverride: String,
        req: AiToolRequestContext
    ): Result<AiToolAssistResult> = runCatching {
        val systemPrompt = """
            You are the AI Feature Assistant inside APK Editor Master (${req.target.title}).
            Reply with ONLY a single JSON object:
            {
              "answerText": "...",
              "sqlQuery": "",
              "templateTitle": "",
              "templateCategory": "",
              "templateCode": "",
              "rewrittenFileContent": "",
              "suggestedHexColor": "",
              "arscPatches": [{"index": 0, "newValue": "..."}]
            }
            Rules:
            - SQLITE_EDITOR: put SQLite statement in sqlQuery when relevant.
            - ARSC_EDITOR: put string edits in arscPatches referencing exact integer index.
            - PATCH_STUDIO: put Smali/code body in templateCode, plus templateTitle & templateCategory.
            - WORKSPACE_FILE: if modifying the open file, put full updated text in rewrittenFileContent.
            - COLOR_CONVERTER: put #AARRGGBB hex in suggestedHexColor.
            Respond in user's language.
        """.trimIndent()

        val userPrompt = buildString {
            appendLine("Tool: ${req.target.title}")
            appendLine("User Request: ${req.prompt}")
            if (req.summaryHeader.isNotBlank()) appendLine("Summary: ${req.summaryHeader}")
            if (req.currentFilePath.isNotBlank()) appendLine("Open File: ${req.currentFilePath}")
            if (req.currentFileContent.isNotBlank()) {
                appendLine("Open File Content:")
                appendLine(req.currentFileContent.take(5000))
            }
            if (req.detailSnippet.isNotBlank()) {
                appendLine("Tool Data Context:")
                appendLine(req.detailSnippet.take(5000))
            }
            if (req.arscEntries.isNotEmpty()) {
                appendLine("ARSC String Entries (index: value):")
                req.arscEntries.take(100).forEach { e ->
                    appendLine("${e.index}: ${e.value.replace("\n", "\\n").take(140)}")
                }
            }
        }

        val slot = when (req.target) {
            AiToolTarget.WORKSPACE_FILE, AiToolTarget.PATCH_STUDIO, AiToolTarget.SQLITE_EDITOR, AiToolTarget.ARSC_EDITOR -> AiFeatureSlot.PATCH
            AiToolTarget.COLOR_CONVERTER -> AiFeatureSlot.TRANSLATE
            else -> AiFeatureSlot.EXPLAIN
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
                maxTokensOverride = 4096,
                featureSlot = slot
            )
        ).getOrThrow()

        val obj = HybridPatchParser.parseJson(resp.text)
        val arscMap = req.arscEntries.associateBy { it.index }
        val arscArr = obj.optJSONArray("arscPatches") ?: JSONArray()
        val patches = buildList {
            for (i in 0 until arscArr.length()) {
                val item = arscArr.optJSONObject(i) ?: continue
                val idx = item.optInt("index", -1)
                if (idx >= 0) {
                    add(AiArscPatch(idx, item.optString("newValue", ""), arscMap[idx]?.value.orEmpty()))
                }
            }
        }

        AiToolAssistResult(
            answerText = obj.optString("answerText", resp.text),
            sqlQuery = obj.optString("sqlQuery", ""),
            arscPatches = patches,
            templateTitle = obj.optString("templateTitle", ""),
            templateCategory = obj.optString("templateCategory", "AI Smali"),
            templateCode = obj.optString("templateCode", ""),
            rewrittenFileContent = obj.optString("rewrittenFileContent", ""),
            suggestedHexColor = obj.optString("suggestedHexColor", "")
        )
    }

    fun runToolAssistant(
        apiKey: String,
        modelId: String,
        req: AiToolRequestContext
    ): Result<AiToolAssistResult> = runCatching {
        val key = apiKey.trim()
        require(key.isNotEmpty()) { "Gemini API Key is not configured in Settings." }
        val model = modelId.trim().ifEmpty { "gemini-2.5-flash" }

        val systemPrompt = """
            You are the AI Feature Assistant inside APK Editor Master (${req.target.title}).
            Analyze the user's request and the provided binary/file tool data, then return helpful insights and optional directly-applicable outputs.
            Field usage by tool:
            - SQLITE_EDITOR: put executable SQLite statement in `sqlQuery` when user asks to query/filter/update data.
            - ARSC_EDITOR: put proposed string replacements in `arscPatches` referencing exact `index` integers from the list.
            - PATCH_STUDIO: put snippet title in `templateTitle`, category in `templateCategory`, and Smali/code body in `templateCode`.
            - WORKSPACE_FILE: if user requests modifying the open file, put the full updated file content in `rewrittenFileContent` (otherwise leave empty).
            - COLOR_CONVERTER: put an 8-digit ARGB hex string `#AARRGGBB` in `suggestedHexColor` when suggesting a color.
            Respond in the user's language (Indonesian if prompted in Indonesian).
        """.trimIndent()

        val userPrompt = buildString {
            appendLine("Tool: ${req.target.title}")
            appendLine("User Request: ${req.prompt}")
            if (req.summaryHeader.isNotBlank()) {
                appendLine("Summary: ${req.summaryHeader}")
            }
            if (req.currentFilePath.isNotBlank()) {
                appendLine("Open File: ${req.currentFilePath}")
            }
            if (req.currentFileContent.isNotBlank()) {
                appendLine("Open File Content:")
                appendLine(req.currentFileContent.take(5000))
            }
            if (req.detailSnippet.isNotBlank()) {
                appendLine("Tool Data Context:")
                appendLine(req.detailSnippet.take(5000))
            }
            if (req.arscEntries.isNotEmpty()) {
                appendLine("ARSC String Entries (index: value):")
                req.arscEntries.take(100).forEach { e ->
                    appendLine("${e.index}: ${e.value.replace("\n", "\\n").take(140)}")
                }
            }
        }

        val schema = JSONObject().apply {
            put("type", "OBJECT")
            put("properties", JSONObject().apply {
                put("answerText", JSONObject().apply { put("type", "STRING") })
                put("sqlQuery", JSONObject().apply { put("type", "STRING") })
                put("templateTitle", JSONObject().apply { put("type", "STRING") })
                put("templateCategory", JSONObject().apply { put("type", "STRING") })
                put("templateCode", JSONObject().apply { put("type", "STRING") })
                put("rewrittenFileContent", JSONObject().apply { put("type", "STRING") })
                put("suggestedHexColor", JSONObject().apply { put("type", "STRING") })
                put("arscPatches", JSONObject().apply {
                    put("type", "ARRAY")
                    put("items", JSONObject().apply {
                        put("type", "OBJECT")
                        put("properties", JSONObject().apply {
                            put("index", JSONObject().apply { put("type", "INTEGER") })
                            put("newValue", JSONObject().apply { put("type", "STRING") })
                        })
                        put("required", JSONArray(listOf("index", "newValue")))
                    })
                })
            })
            put("required", JSONArray(listOf("answerText")))
        }

        val rawJson = GeminiRestClient.callGenerateContent(
            apiKey = key,
            modelId = model,
            systemPrompt = systemPrompt,
            userPrompt = userPrompt,
            jsonSchema = schema,
            maxOutputTokens = 4096
        )

        val obj = JSONObject(stripCodeFence(rawJson))
        val arscMap = req.arscEntries.associateBy { it.index }
        val arscArr = obj.optJSONArray("arscPatches") ?: JSONArray()
        val patches = buildList {
            for (i in 0 until arscArr.length()) {
                val item = arscArr.optJSONObject(i) ?: continue
                val idx = item.optInt("index", -1)
                if (idx >= 0) {
                    add(
                        AiArscPatch(
                            index = idx,
                            newValue = item.optString("newValue", ""),
                            oldValue = arscMap[idx]?.value.orEmpty()
                        )
                    )
                }
            }
        }

        AiToolAssistResult(
            answerText = obj.optString("answerText", ""),
            sqlQuery = obj.optString("sqlQuery", ""),
            arscPatches = patches,
            templateTitle = obj.optString("templateTitle", ""),
            templateCategory = obj.optString("templateCategory", "AI Smali"),
            templateCode = obj.optString("templateCode", ""),
            rewrittenFileContent = obj.optString("rewrittenFileContent", ""),
            suggestedHexColor = obj.optString("suggestedHexColor", "")
        )
    }

    private fun parseFeaturePlanJson(
        rawJson: String,
        arscSample: List<ArscStringEntry>
    ): AiFeaturePlan {
        val obj = JSONObject(stripCodeFence(rawJson))
        val arscById = arscSample.associateBy { it.index }
        val arr = obj.optJSONArray("operations") ?: JSONArray()
        val ops = buildList {
            for (i in 0 until arr.length()) {
                val item = arr.optJSONObject(i) ?: continue
                val type = runCatching {
                    AiWorkspaceOpType.valueOf(item.optString("type", AiWorkspaceOpType.ADD_PATCH_TEMPLATE.name))
                }.getOrDefault(AiWorkspaceOpType.ADD_PATCH_TEMPLATE)

                val patchArr = item.optJSONArray("arscPatches") ?: JSONArray()
                val patches = buildList {
                    for (j in 0 until patchArr.length()) {
                        val pObj = patchArr.optJSONObject(j) ?: continue
                        val idx = pObj.optInt("index", -1)
                        if (idx >= 0) {
                            add(
                                AiArscPatch(
                                    index = idx,
                                    newValue = pObj.optString("newValue", ""),
                                    oldValue = arscById[idx]?.value.orEmpty()
                                )
                            )
                        }
                    }
                }

                add(
                    AiWorkspaceOp(
                        type = type,
                        targetPath = item.optString("targetPath", ""),
                        content = item.optString("content", ""),
                        arscPatches = patches,
                        templateTitle = item.optString("templateTitle", ""),
                        templateCategory = item.optString("templateCategory", "AI Feature"),
                        autoSign = if (item.has("autoSign")) item.optBoolean("autoSign") else null,
                        compressNativeLibs = if (item.has("compressNativeLibs")) item.optBoolean("compressNativeLibs") else null,
                        description = item.optString("description", type.name)
                    )
                )
            }
        }

        return AiFeaturePlan(
            summary = obj.optString("summary", "Rencana Modifikasi Fitur APK"),
            explanation = obj.optString("explanation", ""),
            buildAfterApply = obj.optBoolean("buildAfterApply", false),
            operations = ops
        )
    }

    private fun stripCodeFence(raw: String): String =
        raw.trim()
            .removePrefix("```json")
            .removePrefix("```")
            .removeSuffix("```")
            .trim()
}
