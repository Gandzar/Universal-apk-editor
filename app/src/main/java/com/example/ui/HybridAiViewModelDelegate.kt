package com.example.ui

import android.app.Application
import com.example.data.AiOperatingMode
import com.example.data.EditorSettings
import com.example.engine.AiChatMessage
import com.example.engine.AiCore
import com.example.engine.AiCrashTracker
import com.example.engine.AiFeatureSlot
import com.example.engine.AiMessagesRequest
import com.example.engine.AiProviderCatalog
import com.example.engine.AiRequest
import com.example.engine.ApkErrorAnalyzer
import com.example.engine.ApkProject
import com.example.engine.ApkResourceIndex
import com.example.engine.ApkWorkspaceEngine
import com.example.engine.ArscEngine
import com.example.engine.ChatDbHelper
import com.example.engine.ChatHistoryRow
import com.example.engine.DiffLine
import com.example.engine.FileMutation
import com.example.engine.HybridPatchParser
import com.example.engine.HybridPatchPlan
import com.example.engine.HybridPatchPlanner
import com.example.engine.HybridProjectScanner
import com.example.engine.HybridPrompts
import com.example.engine.HybridToolRegistry
import com.example.engine.JournalEntry
import com.example.engine.LineDiffEngine
import com.example.engine.ProjectJournalFactory
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File
import java.nio.charset.StandardCharsets

data class AiChatUiState(
    val messages: List<ChatHistoryRow> = emptyList(),
    val isBusy: Boolean = false,
    val streamingText: String = "",
    val error: String? = null
)

data class HybridStudioUiState(
    val mode: Int = 0, // 0=Feature Builder, 1=Auto-Fix, 2=Edit File
    val domainIdx: Int = 0,
    val filePath: String = "",
    val promptText: String = "",
    val scanSummary: String = "",
    val plan: HybridPatchPlan? = null,
    val attemptNote: String = "",
    val isBusy: Boolean = false,
    val statusMessage: String? = null
)

data class AiSearchUiState(
    val query: String = "",
    val hits: List<Pair<String, String>> = emptyList(),
    val aiAnswer: String = "",
    val insightText: String = "",
    val isBusy: Boolean = false,
    val error: String? = null
)

data class AiCodeDoctorUiState(
    val filePath: String = "",
    val codeText: String = "",
    val taskIdx: Int = 0,
    val instruction: String = "",
    val proposedCode: String? = null,
    val diffLines: List<DiffLine> = emptyList(),
    val explanation: String = "",
    val isBusy: Boolean = false,
    val statusMessage: String? = null
)

data class ProjectHistoryUiState(
    val entries: List<JournalEntry> = emptyList(),
    val headId: String? = null,
    val selectedEntry: JournalEntry? = null,
    val selectedDiffs: Map<String, List<DiffLine>> = emptyMap(),
    val statusMessage: String? = null
)

/**
 * Modular controller encapsulating Hybrid AI Hub/Chat/Studio/Search/CodeDoctor & Journal History
 * so ApkEditorViewModel stays concise and maintainable.
 */
class HybridAiController(
    private val app: Application,
    private val scope: CoroutineScope,
    private val getSettings: () -> EditorSettings,
    private val getActiveProject: () -> ApkProject?,
    private val onReloadProject: (ApkProject) -> Unit
) {
    private val chatDb = ChatDbHelper(app)

    private val _chat = MutableStateFlow(AiChatUiState())
    val chat: StateFlow<AiChatUiState> = _chat.asStateFlow()

    private val _studio = MutableStateFlow(HybridStudioUiState())
    val studio: StateFlow<HybridStudioUiState> = _studio.asStateFlow()

    private val _search = MutableStateFlow(AiSearchUiState())
    val search: StateFlow<AiSearchUiState> = _search.asStateFlow()

    private val _codeDoctor = MutableStateFlow(AiCodeDoctorUiState())
    val codeDoctor: StateFlow<AiCodeDoctorUiState> = _codeDoctor.asStateFlow()

    private val _history = MutableStateFlow(ProjectHistoryUiState())
    val history: StateFlow<ProjectHistoryUiState> = _history.asStateFlow()

    fun isAiUsable(cfg: EditorSettings): Boolean {
        if (!cfg.aiEnabled || cfg.aiDefaultMode == AiOperatingMode.MANUAL) return false
        val pPreset = AiProviderCatalog.byId(cfg.aiPrimaryConfig.providerId)
        val pOk = !pPreset.requiresApiKey || cfg.aiPrimaryApiKey.isNotBlank()
        val bPreset = AiProviderCatalog.byId(cfg.aiBackupConfig.providerId)
        val bOk = cfg.aiBackupConfig.modelId.isNotBlank() &&
            (!bPreset.requiresApiKey || cfg.aiBackupApiKey.isNotBlank())
        return pOk || bOk
    }

    // ---- AI Chat ----

    fun loadChatHistory() {
        scope.launch(Dispatchers.IO) {
            val rows = chatDb.recentMessages()
            _chat.update { it.copy(messages = rows) }
        }
    }

    fun sendChatMessage(rawText: String) {
        val text = rawText.trim()
        if (text.isEmpty() || _chat.value.isBusy) return
        val cfg = getSettings()
        if (!isAiUsable(cfg)) {
            _chat.update { it.copy(error = "AI nonaktif atau API Key belum diisi. Atur di Settings → AI Hub.") }
            return
        }
        scope.launch {
            withContext(Dispatchers.IO) { chatDb.addMessage(role = "user", content = text) }
            val rowsAfterUser = withContext(Dispatchers.IO) { chatDb.recentMessages() }
            _chat.update { it.copy(messages = rowsAfterUser, isBusy = true, streamingText = "", error = null) }

            val project = getActiveProject()
            val filesRoot = project?.let { File(it.rootDir, "files") }
            val journal = project?.let {
                ProjectJournalFactory.forProject(app, it, cfg.undoMaxSteps, cfg.undoMaxSizeMb)
            }
            val toolReg = HybridToolRegistry(filesRoot, journal, AiCrashTracker.lastCrashFile(app))
            val sysPrompt = buildString {
                appendLine("Kamu adalah asisten ahli Android & reverse engineering APK di APK Editor Master.")
                appendLine("Jawab ringkas & akurat dalam ${cfg.aiResponseLanguage}.")
                if (project != null) {
                    appendLine("Proyek aktif saat ini: ${project.name} (${project.packageName}).")
                }
                appendLine()
                append(toolReg.systemHint())
            }

            val result = withContext(Dispatchers.IO) {
                val ctxMsgs = chatDb.contextWindow(maxTokens = 6000)
                AiCore.executeWithTools(
                    primary = cfg.aiPrimaryConfig,
                    primaryApiKey = cfg.aiPrimaryApiKey,
                    backup = cfg.aiBackupConfig,
                    backupApiKey = cfg.aiBackupApiKey,
                    featureModelOverride = cfg.aiFeatureModels[AiFeatureSlot.CHAT].orEmpty(),
                    request = AiMessagesRequest(
                        systemPrompt = sysPrompt,
                        messages = ctxMsgs,
                        featureSlot = AiFeatureSlot.CHAT,
                        onStreamChunk = { chunk ->
                            _chat.update { st -> st.copy(streamingText = st.streamingText + chunk) }
                        }
                    ),
                    toolRunner = { reply -> toolReg.tryRun(reply) }
                )
            }

            result.onSuccess { resp ->
                withContext(Dispatchers.IO) { chatDb.addMessage(role = "assistant", content = resp.text) }
                val updated = withContext(Dispatchers.IO) { chatDb.recentMessages() }
                _chat.update { it.copy(messages = updated, isBusy = false, streamingText = "") }
            }.onFailure { err ->
                _chat.update { it.copy(isBusy = false, streamingText = "", error = err.message ?: "Gagal mengirim pesan.") }
            }
        }
    }

    fun suggestChatContinuation(partial: String, onSuggestion: (String) -> Unit) {
        val cfg = getSettings()
        if (!isAiUsable(cfg)) return
        scope.launch {
            val res = withContext(Dispatchers.IO) {
                AiCore.execute(
                    primary = cfg.aiPrimaryConfig,
                    primaryApiKey = cfg.aiPrimaryApiKey,
                    backup = cfg.aiBackupConfig,
                    backupApiKey = cfg.aiBackupApiKey,
                    featureModelOverride = cfg.aiFeatureModels[AiFeatureSlot.CHAT].orEmpty(),
                    request = AiRequest(
                        systemPrompt = "Lengkapi teks isian pengguna secara ringkas. Balas HANYA dengan teks saran tanpa penjelasan.",
                        userPrompt = "Field: pesan chat asisten APK Editor.\nTeks sejauh ini: \"$partial\"\nBerikan saran lanjutan yang relevan:",
                        maxTokensOverride = 128,
                        featureSlot = AiFeatureSlot.CHAT
                    )
                )
            }
            res.onSuccess { onSuggestion(it.text.trim()) }
        }
    }

    fun clearChatHistory() {
        scope.launch(Dispatchers.IO) {
            chatDb.clearSession()
            _chat.update { it.copy(messages = emptyList(), error = null, streamingText = "") }
        }
    }

    fun cancelActiveAi() {
        AiCore.cancelActive()
    }

    // ---- Hybrid Project Studio (2-attempt self-correcting Dry-Run PatchPlanner + LCS Diff) ----

    fun prefillHybridStudio(mode: Int? = null, domainIdx: Int? = null, prompt: String? = null, filePath: String? = null) {
        _studio.update {
            it.copy(
                mode = mode ?: it.mode,
                domainIdx = domainIdx ?: it.domainIdx,
                promptText = prompt ?: it.promptText,
                filePath = filePath ?: it.filePath
            )
        }
    }

    fun scanActiveProjectLocal() {
        val project = getActiveProject()
        if (project == null) {
            _studio.update { it.copy(statusMessage = "Buka proyek APK terlebih dahulu.") }
            return
        }
        scope.launch {
            _studio.update { it.copy(isBusy = true, statusMessage = null) }
            val summary = withContext(Dispatchers.IO) {
                val filesRoot = File(project.rootDir, "files")
                HybridProjectScanner.scan(filesRoot)
            }
            _studio.update { it.copy(isBusy = false, scanSummary = summary) }
        }
    }

    fun runHybridProjectAi(mode: Int, domainIdx: Int, promptText: String, filePath: String) {
        val project = getActiveProject()
        if (project == null) {
            _studio.update { it.copy(statusMessage = "Pilih/buka proyek APK terlebih dahulu.") }
            return
        }
        val cfg = getSettings()
        if (!isAiUsable(cfg)) {
            _studio.update { it.copy(statusMessage = "AI tidak aktif atau API Key kosong. Atur di Settings → AI Hub.") }
            return
        }
        val cmd = promptText.trim()
        if (cmd.isEmpty()) {
            _studio.update { it.copy(statusMessage = "Masukkan perintah fitur atau log error terlebih dahulu.") }
            return
        }

        scope.launch {
            _studio.update {
                it.copy(
                    mode = mode,
                    domainIdx = domainIdx,
                    promptText = cmd,
                    filePath = filePath,
                    isBusy = true,
                    plan = null,
                    attemptNote = "",
                    statusMessage = null
                )
            }

            val outcome = withContext(Dispatchers.IO) {
                runCatching {
                    val filesRoot = File(project.rootDir, "files")
                    val scan = HybridProjectScanner.scan(filesRoot)
                    val userPrompt = when (mode) {
                        0 -> "PERMINTAAN FITUR:\n$cmd\n\nRINGKASAN PROYEK:\n$scan"
                        1 -> "PERBAIKI ERROR INI.\n${ApkErrorAnalyzer.buildContext(filesRoot, cmd)}\n\nRINGKASAN PROYEK:\n${scan.take(7000)}"
                        else -> {
                            val targetFile = if (filePath.isNotBlank()) ApkErrorAnalyzer.resolve(filesRoot, filePath) else null
                            buildString {
                                appendLine("EDIT FILE: $filePath")
                                appendLine("INSTRUKSI/TEKS TERPILIH:\n$cmd\n")
                                if (targetFile != null) {
                                    appendLine("ISI FILE (bernomor):\n${ApkErrorAnalyzer.window(targetFile, -1)}\n")
                                }
                                appendLine("RINGKASAN PROYEK:\n${scan.take(5000)}")
                            }
                        }
                    }

                    val sys = HybridPrompts.SYSTEM + "\n" + HybridPrompts.domainHint(domainIdx)
                    val msgs = mutableListOf(AiChatMessage("user", userPrompt))
                    var finalPlan: HybridPatchPlan? = null
                    var note = ""
                    val slot = if (mode == 1) AiFeatureSlot.AUTO_FIX else AiFeatureSlot.PATCH
                    val modelOverride = cfg.aiFeatureModels[slot].orEmpty()

                    for (attempt in 0 until 2) {
                        val resp = AiCore.executeMessages(
                            primary = cfg.aiPrimaryConfig,
                            primaryApiKey = cfg.aiPrimaryApiKey,
                            backup = cfg.aiBackupConfig,
                            backupApiKey = cfg.aiBackupApiKey,
                            featureModelOverride = modelOverride,
                            request = AiMessagesRequest(
                                systemPrompt = sys,
                                messages = msgs,
                                jsonMode = true,
                                maxTokensOverride = 6000,
                                featureSlot = slot
                            )
                        ).getOrThrow()

                        val problem: String
                        val parsedPlanResult = runCatching {
                            val json = HybridPatchParser.parseJson(resp.text)
                            HybridPatchPlanner.plan(filesRoot, json)
                        }
                        if (parsedPlanResult.isSuccess) {
                            val plan = parsedPlanResult.getOrThrow()
                            finalPlan = plan
                            if (plan.errors.isEmpty()) {
                                note = "via ${resp.providerId} (${resp.modelId})" +
                                    if (resp.usedBackupSlot) " [Backup]" else ""
                                return@runCatching Triple(plan, scan, note)
                            }
                            problem = plan.errors.joinToString("\n- ", prefix = "- ")
                        } else {
                            problem = parsedPlanResult.exceptionOrNull()?.message ?: "Format JSON tidak valid."
                        }

                        if (attempt == 0) {
                            msgs.add(AiChatMessage("assistant", resp.text))
                            msgs.add(
                                AiChatMessage(
                                    "user",
                                    "Patch ditolak validator:\n$problem\nPerbaiki dan kirim ulang JSON patch LENGKAP (hanya JSON)."
                                )
                            )
                            note = "(percobaan ulang otomatis setelah validasi)"
                        } else if (finalPlan == null) {
                            error("Balasan AI bukan patch valid: $problem")
                        }
                    }
                    Triple(finalPlan!!, scan, note)
                }
            }

            outcome.onSuccess { (plan, scan, note) ->
                _studio.update {
                    it.copy(
                        isBusy = false,
                        scanSummary = scan,
                        plan = plan,
                        attemptNote = note
                    )
                }
                if (cfg.aiDefaultMode == AiOperatingMode.FULL_AUTO && !cfg.aiConfirmBeforeWrite && plan.isValid && plan.changes.isNotEmpty()) {
                    applyHybridPatchPlan()
                }
            }.onFailure { err ->
                _studio.update {
                    it.copy(
                        isBusy = false,
                        statusMessage = "Gagal: ${err.message}. Fitur manual tetap berjalan."
                    )
                }
            }
        }
    }

    fun applyHybridPatchPlan() {
        val project = getActiveProject() ?: return
        val plan = _studio.value.plan ?: return
        if (!plan.isValid || plan.changes.isEmpty()) return
        val cfg = getSettings()
        scope.launch {
            _studio.update { it.copy(isBusy = true) }
            val res = withContext(Dispatchers.IO) {
                val journal = ProjectJournalFactory.forProject(app, project, cfg.undoMaxSteps, cfg.undoMaxSizeMb)
                journal.recordAndApply(
                    actor = "AI",
                    label = "Hybrid AI: ${plan.summary.take(48)}",
                    mutations = plan.toFileMutations()
                )
            }
            res.onSuccess { entry ->
                onReloadProject(project)
                refreshProjectHistory()
                _studio.update {
                    it.copy(
                        isBusy = false,
                        plan = null,
                        statusMessage = "Diterapkan (${entry.changes.size} file, snapshot disimpan). Gunakan Undo jika ingin membatalkan."
                    )
                }
            }.onFailure { err ->
                _studio.update {
                    it.copy(isBusy = false, statusMessage = "Gagal menerapkan patch: ${err.message}")
                }
            }
        }
    }

    fun rejectHybridPatchPlan() {
        _studio.update { it.copy(plan = null, statusMessage = "Patch ditolak. Tidak ada file yang diubah.") }
    }

    // ---- Smart Search & Insight ----

    fun searchProjectKeywords(query: String, askAi: Boolean) {
        val project = getActiveProject()
        if (project == null) {
            _search.update { it.copy(error = "Buka proyek APK terlebih dahulu.") }
            return
        }
        val q = query.trim()
        if (q.isEmpty()) return
        val cfg = getSettings()

        scope.launch {
            _search.update { it.copy(query = q, isBusy = true, error = null, aiAnswer = "", insightText = "") }
            val textExts = setOf("txt", "xml", "smali", "java", "kt", "gradle", "json", "md", "html", "js", "css", "properties", "yml", "yaml", "log")
            val hits = withContext(Dispatchers.IO) {
                val filesRoot = File(project.rootDir, "files")
                val terms = q.lowercase().split(Regex("\\s+")).filter { it.isNotEmpty() }
                val found = mutableListOf<Triple<Int, String, String>>()
                var scanned = 0
                filesRoot.walkTopDown().maxDepth(12).forEach { f ->
                    if (scanned > 3000 || found.size > 150) return@forEach
                    if (!f.isFile || f.length() > 512 * 1024L) return@forEach
                    if (f.extension.lowercase() !in textExts) return@forEach
                    scanned++
                    val txt = ApkResourceIndex.readBoundedText(f, 512 * 1024)
                    val low = txt.lowercase()
                    var score = 0
                    var firstIdx = -1
                    for (t in terms) {
                        val i = low.indexOf(t)
                        if (i >= 0) {
                            score++
                            if (firstIdx < 0) firstIdx = i
                        }
                    }
                    if (score > 0 && firstIdx >= 0) {
                        val s = (firstIdx - 120).coerceAtLeast(0)
                        val e = (firstIdx + 320).coerceAtMost(txt.length)
                        val rel = f.relativeTo(filesRoot).invariantSeparatorsPath
                        found.add(Triple(score, "$rel (skor $score)", txt.substring(s, e)))
                    }
                }
                found.sortedByDescending { it.first }.take(25).map { it.second to it.third }
            }

            if (!askAi) {
                _search.update { it.copy(isBusy = false, hits = hits) }
                return@launch
            }

            if (!isAiUsable(cfg)) {
                _search.update {
                    it.copy(
                        isBusy = false,
                        hits = hits,
                        aiAnswer = "(AI nonaktif / API Key kosong — menampilkan hasil pencarian lokal offline saja)"
                    )
                }
                return@launch
            }

            val snippets = hits.take(6).joinToString("\n---\n") { "${it.first}:\n${it.second}" }
            val aiRes = withContext(Dispatchers.IO) {
                AiCore.execute(
                    primary = cfg.aiPrimaryConfig,
                    primaryApiKey = cfg.aiPrimaryApiKey,
                    backup = cfg.aiBackupConfig,
                    backupApiKey = cfg.aiBackupApiKey,
                    featureModelOverride = cfg.aiFeatureModels[AiFeatureSlot.EXPLAIN].orEmpty(),
                    request = AiRequest(
                        systemPrompt = "Jawab pertanyaan pengguna berdasarkan cuplikan kode/resource proyek APK dalam ${cfg.aiResponseLanguage}.",
                        userPrompt = "Pertanyaan: $q\n\nCuplikan file relevan:\n$snippets\n\nSebutkan nama file bila relevan.",
                        featureSlot = AiFeatureSlot.EXPLAIN
                    )
                )
            }
            _search.update {
                it.copy(
                    isBusy = false,
                    hits = hits,
                    aiAnswer = aiRes.fold(
                        onSuccess = { r -> r.text },
                        onFailure = { e -> "Error AI: ${e.message}" }
                    )
                )
            }
        }
    }

    fun runProjectFolderInsight() {
        val project = getActiveProject()
        if (project == null) {
            _search.update { it.copy(error = "Buka proyek APK terlebih dahulu.") }
            return
        }
        val cfg = getSettings()
        scope.launch {
            _search.update { it.copy(isBusy = true, error = null) }
            val localSummary = withContext(Dispatchers.IO) {
                HybridProjectScanner.scan(File(project.rootDir, "files"))
            }
            if (!isAiUsable(cfg)) {
                _search.update { it.copy(isBusy = false, insightText = localSummary) }
                return@launch
            }
            val aiRes = withContext(Dispatchers.IO) {
                AiCore.execute(
                    primary = cfg.aiPrimaryConfig,
                    primaryApiKey = cfg.aiPrimaryApiKey,
                    backup = cfg.aiBackupConfig,
                    backupApiKey = cfg.aiBackupApiKey,
                    featureModelOverride = cfg.aiFeatureModels[AiFeatureSlot.EXPLAIN].orEmpty(),
                    request = AiRequest(
                        systemPrompt = "Berikan insight arsitektur, izin utama, library native, dan area modifikasi paling menarik dari ringkasan APK ini dalam ${cfg.aiResponseLanguage}.",
                        userPrompt = localSummary,
                        featureSlot = AiFeatureSlot.EXPLAIN
                    )
                )
            }
            _search.update {
                it.copy(
                    isBusy = false,
                    insightText = aiRes.fold(
                        onSuccess = { r -> "${r.text}\n\n---\n$localSummary" },
                        onFailure = { e -> "Ringkasan Lokal (AI error: ${e.message}):\n\n$localSummary" }
                    )
                )
            }
        }
    }

    // ---- Code & Build Doctor ----

    fun loadCodeDoctorFile(relPath: String, initialContent: String? = null) {
        if (initialContent != null) {
            _codeDoctor.update {
                it.copy(
                    filePath = relPath,
                    codeText = initialContent,
                    proposedCode = null,
                    diffLines = emptyList(),
                    statusMessage = "Dimuat dari editor: $relPath"
                )
            }
            return
        }
        val project = getActiveProject() ?: return
        scope.launch {
            val content = withContext(Dispatchers.IO) {
                val f = ApkErrorAnalyzer.resolve(File(project.rootDir, "files"), relPath)
                if (f != null && f.isFile) ApkResourceIndex.readBoundedText(f, 400_000) else ""
            }
            _codeDoctor.update {
                it.copy(
                    filePath = relPath,
                    codeText = content,
                    proposedCode = null,
                    diffLines = emptyList(),
                    statusMessage = if (content.isEmpty()) "File tidak ditemukan atau kosong." else "Dimuat: $relPath"
                )
            }
        }
    }

    fun loadLastCrashIntoDoctor() {
        val crash = AiCrashTracker.readLastCrash(app)
        _codeDoctor.update {
            it.copy(
                taskIdx = 1,
                instruction = crash ?: "(Belum ada crash aplikasi yang tercatat)",
                statusMessage = if (crash != null) "Log crash terakhir dimuat." else null
            )
        }
    }

    fun runCodeDoctorAi(taskIdx: Int, instruction: String, codeText: String, filePath: String) {
        val cfg = getSettings()
        if (!isAiUsable(cfg)) {
            _codeDoctor.update { it.copy(statusMessage = "AI nonaktif atau API Key belum diisi.") }
            return
        }
        val taskPrompts = listOf(
            "Ubah/refactor kode berikut sesuai instruksi.",
            "Perbaiki bug pada kode berikut berdasarkan error/stack trace yang diberikan.",
            "Perbaiki konfigurasi/kode smali/XML berikut agar build/compile berhasil.",
            "Buat unit test untuk kode berikut.",
            "Jelaskan kode berikut secara ringkas dalam ${cfg.aiResponseLanguage}."
        )
        val promptHeader = taskPrompts.getOrElse(taskIdx) { taskPrompts[0] }
        val isExplain = taskIdx == 4

        scope.launch {
            _codeDoctor.update {
                it.copy(
                    taskIdx = taskIdx,
                    instruction = instruction,
                    codeText = codeText,
                    filePath = filePath,
                    isBusy = true,
                    proposedCode = null,
                    diffLines = emptyList(),
                    explanation = "",
                    statusMessage = null
                )
            }
            val fullPrompt = buildString {
                appendLine(promptHeader)
                appendLine("\nInstruksi/Error:\n$instruction")
                if (filePath.isNotBlank()) appendLine("\nFile: $filePath")
                appendLine("\nKode:\n```\n${codeText.take(14000)}\n```")
                if (!isExplain) {
                    appendLine("\nKembalikan HASIL LENGKAP dalam satu blok kode ``` tanpa penjelasan di luar blok.")
                }
            }
            val slot = when (taskIdx) {
                1, 2 -> AiFeatureSlot.AUTO_FIX
                4 -> AiFeatureSlot.EXPLAIN
                else -> AiFeatureSlot.PATCH
            }
            val res = withContext(Dispatchers.IO) {
                AiCore.execute(
                    primary = cfg.aiPrimaryConfig,
                    primaryApiKey = cfg.aiPrimaryApiKey,
                    backup = cfg.aiBackupConfig,
                    backupApiKey = cfg.aiBackupApiKey,
                    featureModelOverride = cfg.aiFeatureModels[slot].orEmpty(),
                    request = AiRequest(
                        systemPrompt = "Anda adalah Code & Build Doctor untuk Smali, XML, Java/Kotlin, dan konfigurasi Android.",
                        userPrompt = fullPrompt,
                        maxTokensOverride = 4096,
                        featureSlot = slot
                    )
                )
            }
            res.onSuccess { resp ->
                if (isExplain) {
                    _codeDoctor.update { it.copy(isBusy = false, explanation = resp.text) }
                } else {
                    val proposed = HybridPatchParser.extractCodeBlock(resp.text)
                    val diff = LineDiffEngine.compute(codeText, proposed)
                    _codeDoctor.update {
                        it.copy(
                            isBusy = false,
                            proposedCode = proposed,
                            diffLines = diff
                        )
                    }
                    if (cfg.aiDefaultMode == AiOperatingMode.FULL_AUTO && !cfg.aiConfirmBeforeWrite) {
                        acceptCodeDoctorChanges()
                    }
                }
            }.onFailure { err ->
                _codeDoctor.update { it.copy(isBusy = false, statusMessage = "Error AI: ${err.message}") }
            }
        }
    }

    fun acceptCodeDoctorChanges() {
        val proposed = _codeDoctor.value.proposedCode ?: return
        val relPath = _codeDoctor.value.filePath.trim()
        val project = getActiveProject()
        if (project != null && relPath.isNotEmpty()) {
            val cfg = getSettings()
            scope.launch {
                val res = withContext(Dispatchers.IO) {
                    val journal = ProjectJournalFactory.forProject(app, project, cfg.undoMaxSteps, cfg.undoMaxSizeMb)
                    journal.recordAndApply(
                        actor = "AI",
                        label = "Code Doctor: ${relPath.substringAfterLast('/')}",
                        mutations = listOf(FileMutation.WriteBytes(relPath, proposed.toByteArray(StandardCharsets.UTF_8)))
                    )
                }
                res.onSuccess {
                    onReloadProject(project)
                    refreshProjectHistory()
                    _codeDoctor.update {
                        it.copy(
                            codeText = proposed,
                            proposedCode = null,
                            diffLines = emptyList(),
                            statusMessage = "Perubahan disimpan ke $relPath (snapshot Journal dibuat)."
                        )
                    }
                }.onFailure { err ->
                    _codeDoctor.update { it.copy(statusMessage = "Gagal menyimpan: ${err.message}") }
                }
            }
        } else {
            _codeDoctor.update {
                it.copy(
                    codeText = proposed,
                    proposedCode = null,
                    diffLines = emptyList(),
                    statusMessage = "Kode diperbarui di editor (buka proyek & isi path untuk menyimpan ke disk)."
                )
            }
        }
    }

    fun rejectCodeDoctorChanges() {
        _codeDoctor.update {
            it.copy(proposedCode = null, diffLines = emptyList(), statusMessage = "Perubahan ditolak.")
        }
    }

    // ---- Project History Timeline & Common Edit ----

    fun refreshProjectHistory() {
        val project = getActiveProject() ?: run {
            _history.update { ProjectHistoryUiState() }
            return
        }
        val cfg = getSettings()
        scope.launch(Dispatchers.IO) {
            val journal = ProjectJournalFactory.forProject(app, project, cfg.undoMaxSteps, cfg.undoMaxSizeMb)
            _history.update {
                it.copy(
                    entries = journal.timeline(),
                    headId = journal.currentHeadId()
                )
            }
        }
    }

    fun inspectJournalEntry(entry: JournalEntry) {
        val project = getActiveProject() ?: return
        val cfg = getSettings()
        scope.launch(Dispatchers.IO) {
            val journal = ProjectJournalFactory.forProject(app, project, cfg.undoMaxSteps, cfg.undoMaxSizeMb)
            val diffs = linkedMapOf<String, List<DiffLine>>()
            entry.changes.take(10).forEach { ch ->
                val beforeBytes = ch.beforeHash?.let { journal.readBlob(it) }
                val afterBytes = ch.afterHash?.let { journal.readBlob(it) }
                val isText = ch.relPath.endsWith(".xml", true) || ch.relPath.endsWith(".smali", true) ||
                    ch.relPath.endsWith(".txt", true) || ch.relPath.endsWith(".json", true)
                if (isText && (beforeBytes?.size ?: 0) < 250_000 && (afterBytes?.size ?: 0) < 250_000) {
                    val bStr = beforeBytes?.let { String(it, StandardCharsets.UTF_8) }.orEmpty()
                    val aStr = afterBytes?.let { String(it, StandardCharsets.UTF_8) }.orEmpty()
                    diffs[ch.relPath] = LineDiffEngine.compute(bStr, aStr)
                } else {
                    diffs[ch.relPath] = listOf(
                        DiffLine(
                            com.example.engine.DiffKind.CONTEXT,
                            "Binary / Large file (${ch.byteSize} bytes)"
                        )
                    )
                }
            }
            _history.update { it.copy(selectedEntry = entry, selectedDiffs = diffs) }
        }
    }

    fun clearSelectedJournalEntry() {
        _history.update { it.copy(selectedEntry = null, selectedDiffs = emptyMap()) }
    }

    fun restoreToJournalEntry(entryId: String) {
        val project = getActiveProject() ?: return
        val cfg = getSettings()
        scope.launch {
            val res = withContext(Dispatchers.IO) {
                val journal = ProjectJournalFactory.forProject(app, project, cfg.undoMaxSteps, cfg.undoMaxSizeMb)
                journal.restoreToEntry(entryId)
            }
            res.onSuccess { steps ->
                onReloadProject(project)
                refreshProjectHistory()
                _history.update { it.copy(selectedEntry = null, statusMessage = "Proyek dipulihkan ($steps langkah).") }
            }.onFailure { err ->
                _history.update { it.copy(statusMessage = "Gagal memulihkan revisi: ${err.message}") }
            }
        }
    }

    fun restoreFileFromJournal(entryId: String, relPath: String) {
        val project = getActiveProject() ?: return
        val cfg = getSettings()
        scope.launch {
            val res = withContext(Dispatchers.IO) {
                val journal = ProjectJournalFactory.forProject(app, project, cfg.undoMaxSteps, cfg.undoMaxSizeMb)
                journal.restoreFileVersion(entryId, relPath, "MANUAL")
            }
            res.onSuccess {
                onReloadProject(project)
                refreshProjectHistory()
                _history.update { it.copy(statusMessage = "File $relPath dipulihkan ke versi revisi ini.") }
            }.onFailure { err ->
                _history.update { it.copy(statusMessage = "Gagal memulihkan file: ${err.message}") }
            }
        }
    }

    fun applyCommonEdit(
        newAppName: String,
        newPackage: String,
        newVersionName: String,
        newVersionCode: String,
        newMinSdk: String,
        newTargetSdk: String,
        onDone: (String) -> Unit
    ) {
        val project = getActiveProject() ?: run {
            onDone("Tidak ada proyek aktif.")
            return
        }
        val cfg = getSettings()
        scope.launch {
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val filesRoot = File(project.rootDir, "files")
                    val mutations = mutableListOf<FileMutation>()

                    // 1. Update app_name in resources.arsc if appName changed & present
                    val arscFile = File(filesRoot, "resources.arsc")
                    if (arscFile.isFile && newAppName.isNotBlank()) {
                        val arsc = ArscEngine.parse(arscFile.readBytes())
                        val resAppName = arsc.resources.firstOrNull {
                            it.typeName == "string" && it.keyName == "app_name"
                        }?.valuePreview
                        val oldLabel = resAppName?.takeIf { it.isNotBlank() }
                            ?: arsc.globalStrings.firstOrNull { it.value.equals(project.name, ignoreCase = true) }?.value
                        if (oldLabel != null && oldLabel != newAppName) {
                            val updatedList = arsc.globalStrings.map { entry ->
                                if (entry.value == oldLabel) newAppName else entry.value
                            }
                            mutations.add(
                                FileMutation.WriteBytes(
                                    "resources.arsc",
                                    ArscEngine.rebuildWithEditedStrings(arsc.rawBytes, updatedList)
                                )
                            )
                        }
                    }

                    // 2. Update plain-text AndroidManifest.xml metadata if decoded/text
                    val mfFile = File(filesRoot, "AndroidManifest.xml")
                    if (mfFile.isFile) {
                        val raw = mfFile.readBytes()
                        val isBinary = raw.size >= 2 && raw[0] == 0x03.toByte() && raw[1] == 0x00.toByte()
                        if (!isBinary) {
                            var xml = String(raw, StandardCharsets.UTF_8)
                            if (newPackage.isNotBlank()) {
                                xml = xml.replaceFirst(Regex("package=\"[^\"]+\""), "package=\"${newPackage.trim()}\"")
                            }
                            if (newVersionName.isNotBlank()) {
                                xml = xml.replaceFirst(Regex("android:versionName=\"[^\"]+\""), "android:versionName=\"${newVersionName.trim()}\"")
                            }
                            if (newVersionCode.isNotBlank()) {
                                xml = xml.replaceFirst(Regex("android:versionCode=\"[^\"]+\""), "android:versionCode=\"${newVersionCode.trim()}\"")
                            }
                            if (newMinSdk.isNotBlank()) {
                                xml = xml.replaceFirst(Regex("android:minSdkVersion=\"[^\"]+\""), "android:minSdkVersion=\"${newMinSdk.trim()}\"")
                            }
                            if (newTargetSdk.isNotBlank()) {
                                xml = xml.replaceFirst(Regex("android:targetSdkVersion=\"[^\"]+\""), "android:targetSdkVersion=\"${newTargetSdk.trim()}\"")
                            }
                            mutations.add(FileMutation.WriteBytes("AndroidManifest.xml", xml.toByteArray(StandardCharsets.UTF_8)))
                        }
                    }

                    if (mutations.isEmpty()) {
                        error("Tidak ada perubahan ARSC/Manifest yang perlu diterapkan (binary AXML memerlukan decode teks).")
                    }
                    val journal = ProjectJournalFactory.forProject(app, project, cfg.undoMaxSteps, cfg.undoMaxSizeMb)
                    journal.recordAndApply("MANUAL", "Common Edit: ${newAppName.ifBlank { project.name }}", mutations).getOrThrow()
                }
            }
            res.onSuccess { entry ->
                onReloadProject(project)
                refreshProjectHistory()
                onDone("Common Edit tersimpan (${entry.changes.size} file).")
            }.onFailure { err ->
                onDone("Common Edit info: ${err.message}")
            }
        }
    }
}
