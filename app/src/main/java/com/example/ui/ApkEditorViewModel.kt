package com.example.ui

import android.app.Application
import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
import android.graphics.drawable.Drawable
import android.net.Uri
import android.os.Build
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.example.data.AiOperatingMode
import com.example.data.AppPreferencesRepository
import com.example.data.AppSortOrder
import com.example.data.DecodingModeSetting
import com.example.data.EditorSettings
import com.example.data.HomeStyleDisplay
import com.example.data.PatchTemplate
import com.example.data.SignatureVersionSetting
import com.example.engine.AiArscPatch
import com.example.engine.AiBuildFixProposal
import com.example.engine.AiCore
import com.example.engine.AiFeatureContext
import com.example.engine.AiFeaturePlan
import com.example.engine.AiFeatureSlot
import com.example.engine.AiProviderCatalog
import com.example.engine.AiSlotConfig
import com.example.engine.ApkErrorAnalyzer
import com.example.engine.AiToolRequestContext
import com.example.engine.AiToolTarget
import com.example.engine.AiWorkspaceOpType
import com.example.engine.ApkEntryItem
import com.example.engine.ApkProject
import com.example.engine.ApkSignatureReport
import com.example.engine.ApkSignerEngine
import com.example.engine.ApkWorkspaceEngine
import com.example.engine.ArscEngine
import com.example.engine.ArscParseResult
import com.example.engine.AutoFixActionType
import com.example.engine.AxmlDecodeResult
import com.example.engine.AxmlEngine
import com.example.engine.BuildErrorContext
import com.example.engine.BuildOperationType
import com.example.engine.DexClassEntry
import com.example.engine.DexEngine
import com.example.engine.DexParseResult
import com.example.engine.ElfEngine
import com.example.engine.ElfParseResult
import com.example.engine.ElfStringEntry
import com.example.engine.FileMutation
import com.example.engine.GeminiRestClient
import com.example.engine.GeminiStudioEngine
import com.example.engine.ProjectJournalFactory
import com.example.engine.SmaliFolderSummary
import com.example.engine.SmaliJavaEngine
import com.example.engine.SplitPartInfo
import com.example.engine.SqliteEngine
import com.example.engine.SqliteQueryResult
import com.example.engine.SqliteTableSummary
import com.example.ui.components.AiAutoFixUiState
import com.example.ui.components.AiFeaturePlanUiState
import com.example.ui.components.AiToolAssistUiState
import com.example.ui.theme.ThemeMode
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.stateIn
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File
import java.nio.charset.StandardCharsets

data class InstalledAppItem(
    val appName: String,
    val packageName: String,
    val versionName: String,
    val versionCode: Long,
    val apkPath: String,
    val apkSizeBytes: Long,
    val isSystemApp: Boolean,
    val splitCount: Int,
    val icon: Drawable?
)

data class WorkspaceUiState(
    val activeProject: ApkProject? = null,
    val currentPath: String = "",
    val entries: List<ApkEntryItem> = emptyList(),
    val manifestResult: AxmlDecodeResult? = null,
    val arscResult: ArscParseResult? = null,
    val imageEntries: List<String> = emptyList(),
    val audioEntries: List<String> = emptyList(),
    val dexEntries: List<String> = emptyList(),
    val smaliFolders: List<SmaliFolderSummary> = emptyList(),
    val selectedDexForDecompile: String = "classes.dex",
    val dexClasses: List<DexClassEntry> = emptyList(),
    val decompiledClassDescriptor: String? = null,
    val decompiledSmaliText: String = "",
    val decompiledJavaText: String = "",
    val openFilePath: String? = null,
    val openFileContent: String = "",
    val openFileIsLarge: Boolean = false,
    val openFileJavaPreview: String? = null,
    val isBusy: Boolean = false,
    val statusMessage: String? = null,
    val lastBuiltApk: File? = null,
    val canUndo: Boolean = false,
    val canRedo: Boolean = false,
    val requestedTab: Int? = null
)

data class ToolsUiState(
    val isBusy: Boolean = false,
    val error: String? = null,
    val statusMessage: String? = null,
    // Sign & Verify
    val selectedApkForSign: File? = null,
    val signatureReport: ApkSignatureReport? = null,
    val signedOutputApk: File? = null,
    // ARSC Editor
    val arscFileName: String = "",
    val arscFile: File? = null,
    val arscData: ArscParseResult? = null,
    val arscModifiedStrings: MutableMap<Int, String> = mutableMapOf(),
    val arscExportedFile: File? = null,
    // AXML Viewer
    val axmlFileName: String = "",
    val axmlResult: AxmlDecodeResult? = null,
    // Split Converter
    val splitBundleFile: File? = null,
    val splitParts: List<SplitPartInfo> = emptyList(),
    val splitMergedApk: File? = null,
    // SO / ELF Editor
    val soFile: File? = null,
    val soData: ElfParseResult? = null,
    val soPatchedFile: File? = null,
    // DEX Tools
    val dexFileName: String = "",
    val dexRawBytes: ByteArray? = null,
    val dexData: DexParseResult? = null,
    val dexClasses: List<DexClassEntry> = emptyList(),
    val dexSelectedClass: String? = null,
    val dexDecompiledSmali: String = "",
    val dexDecompiledJava: String = "",
    // SQLite Editor
    val sqliteFile: File? = null,
    val sqliteTables: List<SqliteTableSummary> = emptyList(),
    val sqliteSelectedTable: String = "",
    val sqliteQueryResult: SqliteQueryResult? = null,
    val sqliteLastSql: String? = null,
    // AI tool bridge helpers
    val aiSuggestedColorHex: String? = null
)

class ApkEditorViewModel(application: Application) : AndroidViewModel(application) {
    private val prefsRepo = AppPreferencesRepository(application)

    val settings: StateFlow<EditorSettings> = prefsRepo.settingsFlow
        .stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), EditorSettings())

    private val _installedApps = MutableStateFlow<List<InstalledAppItem>>(emptyList())
    val installedApps: StateFlow<List<InstalledAppItem>> = _installedApps.asStateFlow()

    private val _isLoadingApps = MutableStateFlow(false)
    val isLoadingApps: StateFlow<Boolean> = _isLoadingApps.asStateFlow()

    private val _projects = MutableStateFlow<List<ApkProject>>(emptyList())
    val projects: StateFlow<List<ApkProject>> = _projects.asStateFlow()

    private val _workspace = MutableStateFlow(WorkspaceUiState())
    val workspace: StateFlow<WorkspaceUiState> = _workspace.asStateFlow()

    private val _tools = MutableStateFlow(ToolsUiState())
    val tools: StateFlow<ToolsUiState> = _tools.asStateFlow()

    private val _cacheSizeText = MutableStateFlow("0 B")
    val cacheSizeText: StateFlow<String> = _cacheSizeText.asStateFlow()

    private val _lastBuildFailure = MutableStateFlow<BuildErrorContext?>(null)
    val lastBuildFailure: StateFlow<BuildErrorContext?> = _lastBuildFailure.asStateFlow()

    private val _aiAutoFixState = MutableStateFlow<AiAutoFixUiState>(AiAutoFixUiState.Idle)
    val aiAutoFixState: StateFlow<AiAutoFixUiState> = _aiAutoFixState.asStateFlow()

    private val _geminiTestStatus = MutableStateFlow<Pair<Boolean, String>?>(null)
    val geminiTestStatus: StateFlow<Pair<Boolean, String>?> = _geminiTestStatus.asStateFlow()

    private val _aiSyncStatus = MutableStateFlow<String?>(null)
    val aiSyncStatus: StateFlow<String?> = _aiSyncStatus.asStateFlow()

    private val _aiFeaturePlanState = MutableStateFlow<AiFeaturePlanUiState>(AiFeaturePlanUiState.Idle)
    val aiFeaturePlanState: StateFlow<AiFeaturePlanUiState> = _aiFeaturePlanState.asStateFlow()

    private val _aiToolAssistState = MutableStateFlow<AiToolAssistUiState>(AiToolAssistUiState.Closed)
    val aiToolAssistState: StateFlow<AiToolAssistUiState> = _aiToolAssistState.asStateFlow()

    private var lastSplitSignOutput: Boolean = true
    private var lastSplitCompressLibs: Boolean = false

    val hybrid = HybridAiController(
        app = application,
        scope = viewModelScope,
        getSettings = { settings.value },
        getActiveProject = { _workspace.value.activeProject },
        onReloadProject = { prj -> loadProjectIntoWorkspace(prj) }
    )

    val aiChatState = hybrid.chat
    val hybridStudioState = hybrid.studio
    val aiSearchState = hybrid.search
    val codeDoctorState = hybrid.codeDoctor
    val projectHistoryState = hybrid.history

    init {
        refreshProjects()
        refreshCacheSize()
        hybrid.loadChatHistory()
    }

    fun requestWorkspaceTab(tabIndex: Int?) {
        _workspace.update { it.copy(requestedTab = tabIndex) }
    }

    fun inspectApkSignatureFile(file: File, onReady: () -> Unit) {
        viewModelScope.launch {
            _tools.update { it.copy(isBusy = true, error = null, signedOutputApk = null) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val temp = File(getApplication<Application>().cacheDir, "sig_${System.currentTimeMillis()}.apk")
                    file.copyTo(temp, overwrite = true)
                    temp to ApkSignerEngine.verifyApk(temp)
                }
            }
            res.onSuccess { (tmp, report) ->
                _tools.update { it.copy(isBusy = false, selectedApkForSign = tmp, signatureReport = report) }
                onReady()
            }.onFailure { e ->
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun inspectDexFromApkFile(file: File, onReady: () -> Unit) {
        viewModelScope.launch {
            _tools.update { it.copy(isBusy = true, error = null, dexSelectedClass = null, dexDecompiledSmali = "", dexDecompiledJava = "") }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val bytes = java.util.zip.ZipFile(file).use { zip ->
                        zip.getInputStream(zip.getEntry("classes.dex") ?: error("APK tidak punya classes.dex")).readBytes()
                    }
                    val parsed = DexEngine.parse(bytes)
                    val classes = SmaliJavaEngine.loadDexClasses(bytes)
                    Triple("classes.dex (${file.name})", bytes, parsed to classes)
                }
            }
            res.onSuccess { (name, bytes, pair) ->
                _tools.update {
                    it.copy(
                        isBusy = false,
                        dexFileName = name,
                        dexRawBytes = bytes,
                        dexData = pair.first,
                        dexClasses = pair.second
                    )
                }
                onReady()
            }.onFailure { e ->
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun refreshProjects() {
        viewModelScope.launch(Dispatchers.IO) {
            val list = ApkWorkspaceEngine.listProjects(getApplication())
            _projects.value = list
        }
    }

    fun refreshCacheSize() {
        viewModelScope.launch(Dispatchers.IO) {
            val ctx = getApplication<Application>()
            val total = ApkWorkspaceEngine.calculateFolderSize(ctx.cacheDir) +
                ApkWorkspaceEngine.calculateFolderSize(ApkWorkspaceEngine.exportsRoot(ctx))
            _cacheSizeText.value = ApkWorkspaceEngine.formatBytes(total)
        }
    }

    fun cleanWorkspaceCache() {
        viewModelScope.launch(Dispatchers.IO) {
            val ctx = getApplication<Application>()
            ctx.cacheDir.listFiles()?.forEach { it.deleteRecursively() }
            ApkWorkspaceEngine.exportsRoot(ctx).listFiles()?.forEach { it.deleteRecursively() }
            refreshCacheSize()
        }
    }

    fun loadInstalledApps() {
        if (_isLoadingApps.value) return
        _isLoadingApps.value = true
        viewModelScope.launch(Dispatchers.IO) {
            val pm = getApplication<Application>().packageManager
            val flags = PackageManager.GET_META_DATA
            val apps = pm.getInstalledApplications(flags).mapNotNull { ai ->
                val src = ai.publicSourceDir ?: return@mapNotNull null
                val file = File(src)
                val pkgInfo = runCatching { pm.getPackageInfo(ai.packageName, 0) }.getOrNull()
                val vCode = if (pkgInfo != null) {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) pkgInfo.longVersionCode
                    else @Suppress("DEPRECATION") pkgInfo.versionCode.toLong()
                } else 0L
                val isSystem = (ai.flags and ApplicationInfo.FLAG_SYSTEM) != 0
                InstalledAppItem(
                    appName = ai.loadLabel(pm).toString(),
                    packageName = ai.packageName,
                    versionName = pkgInfo?.versionName ?: "1.0",
                    versionCode = vCode,
                    apkPath = src,
                    apkSizeBytes = if (file.exists()) file.length() else 0L,
                    isSystemApp = isSystem,
                    splitCount = ai.splitPublicSourceDirs?.size ?: 0,
                    icon = runCatching { ai.loadIcon(pm) }.getOrNull()
                )
            }.sortedWith(compareBy<InstalledAppItem> { it.isSystemApp }.thenBy { it.appName.lowercase() })
            _installedApps.value = apps
            _isLoadingApps.value = false
        }
    }

    // ---- APK Workspace Operations ----

    fun openApkFromUri(uri: Uri, onReady: () -> Unit) {
        viewModelScope.launch {
            _workspace.update { it.copy(isBusy = true, statusMessage = "Unpacking APK...") }
            val result = withContext(Dispatchers.IO) {
                runCatching {
                    val temp = ApkWorkspaceEngine.copyUriToTempFile(getApplication(), uri, "selected.apk")
                    val project = ApkWorkspaceEngine.createProjectFromApk(getApplication(), temp)
                    temp.delete()
                    project
                }
            }
            result.onSuccess { project ->
                refreshProjects()
                loadProjectIntoWorkspace(project)
                onReady()
            }.onFailure { err ->
                _workspace.update { it.copy(isBusy = false, statusMessage = "Error: ${err.message}") }
            }
        }
    }

    fun openApkFromFile(file: File, title: String? = null, onReady: () -> Unit) {
        viewModelScope.launch {
            _workspace.update { it.copy(isBusy = true, statusMessage = "Extracting ${file.name}...") }
            val result = withContext(Dispatchers.IO) {
                runCatching { ApkWorkspaceEngine.createProjectFromApk(getApplication(), file, title) }
            }
            result.onSuccess { project ->
                refreshProjects()
                loadProjectIntoWorkspace(project)
                onReady()
            }.onFailure { err ->
                _workspace.update { it.copy(isBusy = false, statusMessage = "Error: ${err.message}") }
            }
        }
    }

    fun openSelfApk(onReady: () -> Unit) {
        val selfPath = getApplication<Application>().applicationInfo.publicSourceDir ?: return
        openApkFromFile(File(selfPath), "APK Editor Master (Self)", onReady)
    }

    fun loadProjectIntoWorkspace(project: ApkProject) {
        viewModelScope.launch {
            _workspace.update { it.copy(isBusy = true, activeProject = project, lastBuiltApk = null) }
            val loaded = withContext(Dispatchers.IO) {
                val filesRoot = File(project.rootDir, "files")
                val entries = ApkWorkspaceEngine.listDirectory(filesRoot, "")
                val mfFile = File(filesRoot, "AndroidManifest.xml")
                val manifest = if (mfFile.exists()) {
                    runCatching { AxmlEngine.decode(mfFile.readBytes()) }.getOrNull()
                } else null
                val arscFile = File(filesRoot, "resources.arsc")
                val arsc = if (arscFile.exists()) {
                    runCatching { ArscEngine.parse(arscFile.readBytes()) }.getOrNull()
                } else null

                val allFiles = filesRoot.walkTopDown().filter { it.isFile }.toList()
                val images = allFiles.filter {
                    val e = it.extension.lowercase()
                    e in listOf("png", "jpg", "jpeg", "webp")
                }.map { it.relativeTo(filesRoot).invariantSeparatorsPath }.sorted()
                val audios = allFiles.filter {
                    val e = it.extension.lowercase()
                    e in listOf("ogg", "mp3", "wav", "m4a", "aac")
                }.map { it.relativeTo(filesRoot).invariantSeparatorsPath }.sorted()
                val dexes = allFiles.filter { it.extension.equals("dex", true) }
                    .map { it.relativeTo(filesRoot).invariantSeparatorsPath }.sorted()

                val smaliFolders = SmaliJavaEngine.listSmaliFolders(filesRoot)
                val primaryDex = dexes.firstOrNull { it == "classes.dex" } ?: dexes.firstOrNull().orEmpty()
                val classes = if (primaryDex.isNotBlank()) {
                    val f = File(filesRoot, primaryDex)
                    if (f.exists()) runCatching { SmaliJavaEngine.loadDexClasses(f.readBytes()) }.getOrDefault(emptyList())
                    else emptyList()
                } else emptyList()

                Triple(
                    Quad(entries, manifest, arsc, Triple(images, audios, dexes)),
                    smaliFolders,
                    primaryDex to classes
                )
            }
            val q = loaded.first
            val journal = ProjectJournalFactory.forProject(
                getApplication(),
                project,
                settings.value.undoMaxSteps,
                settings.value.undoMaxSizeMb
            )
            _workspace.update {
                it.copy(
                    activeProject = project,
                    currentPath = "",
                    entries = q.a,
                    manifestResult = q.b,
                    arscResult = q.c,
                    imageEntries = q.d.first,
                    audioEntries = q.d.second,
                    dexEntries = q.d.third,
                    smaliFolders = loaded.second,
                    selectedDexForDecompile = loaded.third.first,
                    dexClasses = loaded.third.second,
                    isBusy = false,
                    statusMessage = null,
                    canUndo = journal.canUndo(),
                    canRedo = journal.canRedo()
                )
            }
            hybrid.refreshProjectHistory()
        }
    }

    fun navigateWorkspacePath(relPath: String) {
        val project = _workspace.value.activeProject ?: return
        viewModelScope.launch(Dispatchers.IO) {
            val filesRoot = File(project.rootDir, "files")
            val entries = ApkWorkspaceEngine.listDirectory(filesRoot, relPath)
            _workspace.update { it.copy(currentPath = relPath, entries = entries) }
        }
    }

    fun navigateWorkspaceUp(): Boolean {
        val cur = _workspace.value.currentPath
        if (cur.isBlank()) return false
        val parent = cur.substringBeforeLast('/', "")
        navigateWorkspacePath(parent)
        return true
    }

    fun openWorkspaceTextFile(relPath: String) {
        val project = _workspace.value.activeProject ?: return
        viewModelScope.launch(Dispatchers.IO) {
            val file = File(File(project.rootDir, "files"), relPath)
            if (!file.exists() || !file.isFile) return@launch
            val thresholdBytes = settings.value.bigFileThresholdKb * 1024L
            val isLarge = file.length() > thresholdBytes
            val content = when {
                file.name == "AndroidManifest.xml" || (file.extension.equals("xml", true) && file.readBytes().let { it.size >= 2 && it[0] == 0x03.toByte() }) -> {
                    runCatching { AxmlEngine.decode(file.readBytes()).xmlText }
                        .getOrElse { file.readText(StandardCharsets.UTF_8) }
                }
                isLarge -> {
                    file.inputStream().bufferedReader().use { reader ->
                        val sb = StringBuilder()
                        repeat(600) {
                            val line = reader.readLine() ?: return@use sb.toString()
                            sb.append(line).append('\n')
                        }
                        sb.append("\n... [Truncated by Big File Editor threshold (${settings.value.bigFileThresholdKb} KB)]")
                        sb.toString()
                    }
                }
                else -> file.readText(StandardCharsets.UTF_8)
            }
            _workspace.update {
                it.copy(
                    openFilePath = relPath,
                    openFileContent = content,
                    openFileIsLarge = isLarge,
                    openFileJavaPreview = null
                )
            }
        }
    }

    fun closeWorkspaceEditor() {
        _workspace.update {
            it.copy(
                openFilePath = null,
                openFileContent = "",
                openFileIsLarge = false,
                openFileJavaPreview = null
            )
        }
    }

    private fun journalFor(project: ApkProject) = ProjectJournalFactory.forProject(
        getApplication(),
        project,
        settings.value.undoMaxSteps,
        settings.value.undoMaxSizeMb
    )

    fun saveWorkspaceTextFile(relPath: String, newContent: String) {
        val project = _workspace.value.activeProject ?: return
        viewModelScope.launch(Dispatchers.IO) {
            val journal = journalFor(project)
            val res = journal.recordAndApply(
                actor = "MANUAL",
                label = "Edit $relPath",
                mutations = listOf(FileMutation.WriteBytes(relPath, newContent.toByteArray(StandardCharsets.UTF_8)))
            )
            res.onSuccess {
                _workspace.update {
                    it.copy(
                        openFileContent = newContent,
                        statusMessage = "Saved $relPath",
                        canUndo = journal.canUndo(),
                        canRedo = journal.canRedo()
                    )
                }
            }.onFailure { err ->
                _workspace.update { it.copy(statusMessage = "Save failed: ${err.message}") }
            }
        }
    }

    fun replaceWorkspaceFileFromUri(relPath: String, uri: Uri) {
        val project = _workspace.value.activeProject ?: return
        viewModelScope.launch(Dispatchers.IO) {
            val bytes = getApplication<Application>().contentResolver.openInputStream(uri)?.use { it.readBytes() }
                ?: return@launch
            val journal = journalFor(project)
            val res = journal.recordAndApply(
                actor = "MANUAL",
                label = "Replace $relPath",
                mutations = listOf(FileMutation.WriteBytes(relPath, bytes))
            )
            res.onSuccess {
                loadProjectIntoWorkspace(project)
                _workspace.update { it.copy(statusMessage = "Replaced $relPath") }
            }.onFailure { err ->
                _workspace.update { it.copy(statusMessage = "Replace failed: ${err.message}") }
            }
        }
    }

    fun deleteWorkspaceEntry(relPath: String) {
        val project = _workspace.value.activeProject ?: return
        viewModelScope.launch(Dispatchers.IO) {
            val journal = journalFor(project)
            val res = journal.recordAndApply(
                actor = "MANUAL",
                label = "Delete $relPath",
                mutations = listOf(FileMutation.Delete(relPath))
            )
            res.onSuccess {
                navigateWorkspacePath(_workspace.value.currentPath)
                _workspace.update {
                    it.copy(
                        statusMessage = "Deleted $relPath",
                        canUndo = journal.canUndo(),
                        canRedo = journal.canRedo()
                    )
                }
            }.onFailure { err ->
                _workspace.update { it.copy(statusMessage = "Delete failed: ${err.message}") }
            }
        }
    }

    fun updateProjectArscStrings(edits: Map<Int, String>) {
        val project = _workspace.value.activeProject ?: return
        val arsc = _workspace.value.arscResult ?: return
        viewModelScope.launch(Dispatchers.IO) {
            val updatedList = arsc.globalStrings.map { entry ->
                edits[entry.index] ?: entry.value
            }
            val newBytes = ArscEngine.rebuildWithEditedStrings(arsc.rawBytes, updatedList)
            val journal = journalFor(project)
            val res = journal.recordAndApply(
                actor = "MANUAL",
                label = "Edit resources.arsc (${edits.size} strings)",
                mutations = listOf(FileMutation.WriteBytes("resources.arsc", newBytes))
            )
            res.onSuccess {
                val reparsed = ArscEngine.parse(newBytes)
                _workspace.update {
                    it.copy(
                        arscResult = reparsed,
                        statusMessage = "Updated ${edits.size} resource string(s)",
                        canUndo = journal.canUndo(),
                        canRedo = journal.canRedo()
                    )
                }
            }.onFailure { err ->
                _workspace.update { it.copy(statusMessage = "ARSC save failed: ${err.message}") }
            }
        }
    }

    fun undoWorkspaceProject() {
        val project = _workspace.value.activeProject ?: return
        viewModelScope.launch(Dispatchers.IO) {
            val journal = journalFor(project)
            val res = journal.undo()
            res.onSuccess { entry ->
                loadProjectIntoWorkspace(project)
                _workspace.update { it.copy(statusMessage = "Undo: ${entry.label}") }
            }.onFailure { err ->
                _workspace.update { it.copy(statusMessage = err.message ?: "Nothing to undo.") }
            }
        }
    }

    fun redoWorkspaceProject() {
        val project = _workspace.value.activeProject ?: return
        viewModelScope.launch(Dispatchers.IO) {
            val journal = journalFor(project)
            val res = journal.redo()
            res.onSuccess { entry ->
                loadProjectIntoWorkspace(project)
                _workspace.update { it.copy(statusMessage = "Redo: ${entry.label}") }
            }.onFailure { err ->
                _workspace.update { it.copy(statusMessage = err.message ?: "Nothing to redo.") }
            }
        }
    }

    fun createWorkspaceCheckpoint(label: String) {
        val project = _workspace.value.activeProject ?: return
        viewModelScope.launch(Dispatchers.IO) {
            val journal = journalFor(project)
            val entry = journal.recordCheckpoint("MANUAL", label.ifBlank { "Manual Checkpoint" })
            _workspace.update {
                it.copy(
                    statusMessage = "Checkpoint saved: ${entry.label}",
                    canUndo = journal.canUndo(),
                    canRedo = journal.canRedo()
                )
            }
        }
    }

    fun buildActiveProjectApk() {
        val project = _workspace.value.activeProject ?: return
        val cfg = settings.value
        viewModelScope.launch {
            _lastBuildFailure.value = null
            _workspace.update { it.copy(isBusy = true, statusMessage = "Building & signing APK...") }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val safeName = project.name.replace(Regex("[^a-zA-Z0-9._-]"), "_")
                    ApkWorkspaceEngine.buildAndSignProject(
                        context = getApplication(),
                        project = project,
                        signApk = cfg.autoSignOnBuild,
                        compressNativeLibs = cfg.compressNativeLibs,
                        outFileName = "${safeName}_edited.apk"
                    )
                }
            }
            res.onSuccess { outFile ->
                refreshCacheSize()
                _lastBuildFailure.value = null
                _workspace.update {
                    it.copy(
                        isBusy = false,
                        lastBuiltApk = outFile,
                        statusMessage = "Built ${outFile.name} (${ApkWorkspaceEngine.formatBytes(outFile.length())})"
                    )
                }
            }.onFailure { err ->
                val sample = withContext(Dispatchers.IO) {
                    val filesRoot = File(project.rootDir, "files")
                    filesRoot.walkTopDown().filter { it.isFile }
                        .map { it.relativeTo(filesRoot).invariantSeparatorsPath }
                        .take(40).toList()
                }
                _lastBuildFailure.value = BuildErrorContext(
                    operation = BuildOperationType.WORKSPACE_BUILD,
                    errorLog = err.stackTraceToString().take(3500),
                    projectName = project.name,
                    packageName = project.packageName,
                    autoSignEnabled = cfg.autoSignOnBuild,
                    compressNativeLibs = cfg.compressNativeLibs,
                    fileSample = sample,
                    manifestSnippet = _workspace.value.manifestResult?.xmlText?.take(2500).orEmpty()
                )
                _workspace.update { it.copy(isBusy = false, statusMessage = "Build failed: ${err.message}") }
            }
        }
    }

    fun deleteProject(project: ApkProject) {
        viewModelScope.launch(Dispatchers.IO) {
            ApkWorkspaceEngine.deleteProject(project)
            refreshProjects()
        }
    }

    fun clearWorkspaceStatus() {
        _workspace.update { it.copy(statusMessage = null) }
    }

    // ---- Specialized Binary Tools ----

    fun inspectApkSignatureUri(uri: Uri) {
        viewModelScope.launch {
            _tools.update { it.copy(isBusy = true, error = null, signedOutputApk = null) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val temp = ApkWorkspaceEngine.copyUriToTempFile(getApplication(), uri, "target.apk")
                    temp to ApkSignerEngine.verifyApk(temp)
                }
            }
            res.onSuccess { (file, report) ->
                _tools.update {
                    it.copy(isBusy = false, selectedApkForSign = file, signatureReport = report)
                }
            }.onFailure { e ->
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun signSelectedApk() {
        val src = _tools.value.selectedApkForSign ?: return
        val compressLibs = settings.value.compressNativeLibs
        viewModelScope.launch {
            _lastBuildFailure.value = null
            _tools.update { it.copy(isBusy = true, error = null) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val ctx = getApplication<Application>()
                    val out = File(ApkWorkspaceEngine.exportsRoot(ctx), "${src.nameWithoutExtension}_signed.apk")
                    ApkSignerEngine.signApk(src, out, ApkWorkspaceEngine.keystoreRoot(ctx), compressLibs)
                    out to ApkSignerEngine.verifyApk(out)
                }
            }
            res.onSuccess { (outFile, report) ->
                refreshCacheSize()
                _lastBuildFailure.value = null
                _tools.update {
                    it.copy(
                        isBusy = false,
                        signedOutputApk = outFile,
                        signatureReport = report,
                        statusMessage = "Signed successfully: ${outFile.name}"
                    )
                }
            }.onFailure { e ->
                _lastBuildFailure.value = BuildErrorContext(
                    operation = BuildOperationType.SIGN_APK,
                    errorLog = e.stackTraceToString().take(3500),
                    projectName = src.name,
                    autoSignEnabled = true,
                    compressNativeLibs = compressLibs
                )
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun loadArscUri(uri: Uri) {
        viewModelScope.launch {
            _tools.update { it.copy(isBusy = true, error = null, arscExportedFile = null) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val temp = ApkWorkspaceEngine.copyUriToTempFile(getApplication(), uri, "resources.arsc")
                    val bytes = if (temp.extension.equals("apk", true)) {
                        java.util.zip.ZipFile(temp).use { zip ->
                            zip.getInputStream(zip.getEntry("resources.arsc")
                                ?: error("APK has no resources.arsc")).readBytes()
                        }
                    } else temp.readBytes()
                    Triple(temp, temp.name, ArscEngine.parse(bytes))
                }
            }
            res.onSuccess { (file, name, data) ->
                _tools.update {
                    it.copy(
                        isBusy = false,
                        arscFile = file,
                        arscFileName = name,
                        arscData = data,
                        arscModifiedStrings = mutableMapOf()
                    )
                }
            }.onFailure { e ->
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun updateArscStringEdit(index: Int, newValue: String) {
        _tools.update { state ->
            val map = state.arscModifiedStrings.toMutableMap()
            map[index] = newValue
            state.copy(arscModifiedStrings = map)
        }
    }

    fun saveEditedArsc() {
        val data = _tools.value.arscData ?: return
        val edits = _tools.value.arscModifiedStrings
        viewModelScope.launch {
            _tools.update { it.copy(isBusy = true, error = null) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val updated = data.globalStrings.map { edits[it.index] ?: it.value }
                    val newBytes = ArscEngine.rebuildWithEditedStrings(data.rawBytes, updated)
                    val out = File(ApkWorkspaceEngine.exportsRoot(getApplication()), "resources_edited.arsc")
                    out.writeBytes(newBytes)
                    out to ArscEngine.parse(newBytes)
                }
            }
            res.onSuccess { (outFile, reparsed) ->
                refreshCacheSize()
                _tools.update {
                    it.copy(
                        isBusy = false,
                        arscData = reparsed,
                        arscExportedFile = outFile,
                        arscModifiedStrings = mutableMapOf(),
                        statusMessage = "Saved ${outFile.name}"
                    )
                }
            }.onFailure { e ->
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun loadAxmlUri(uri: Uri) {
        viewModelScope.launch {
            _tools.update { it.copy(isBusy = true, error = null) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val temp = ApkWorkspaceEngine.copyUriToTempFile(getApplication(), uri, "AndroidManifest.xml")
                    val bytes = if (temp.extension.equals("apk", true)) {
                        java.util.zip.ZipFile(temp).use { zip ->
                            zip.getInputStream(zip.getEntry("AndroidManifest.xml")
                                ?: error("APK has no AndroidManifest.xml")).readBytes()
                        }
                    } else temp.readBytes()
                    temp.name to AxmlEngine.decode(bytes)
                }
            }
            res.onSuccess { (name, decoded) ->
                _tools.update { it.copy(isBusy = false, axmlFileName = name, axmlResult = decoded) }
            }.onFailure { e ->
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun loadSplitBundleUri(uri: Uri) {
        viewModelScope.launch {
            _tools.update { it.copy(isBusy = true, error = null, splitMergedApk = null) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val temp = ApkWorkspaceEngine.copyUriToTempFile(getApplication(), uri, "bundle.apks")
                    temp to ApkWorkspaceEngine.inspectSplitArchive(temp)
                }
            }
            res.onSuccess { (file, parts) ->
                _tools.update { it.copy(isBusy = false, splitBundleFile = file, splitParts = parts) }
            }.onFailure { e ->
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun toggleSplitPart(entryName: String) {
        _tools.update { state ->
            state.copy(
                splitParts = state.splitParts.map {
                    if (it.entryName == entryName) it.copy(selected = !it.selected) else it
                }
            )
        }
    }

    fun mergeSplitBundle(signOutput: Boolean, compressLibs: Boolean) {
        val bundle = _tools.value.splitBundleFile ?: return
        val selected = _tools.value.splitParts.filter { it.selected }.map { it.entryName }.toSet()
        if (selected.isEmpty()) return
        lastSplitSignOutput = signOutput
        lastSplitCompressLibs = compressLibs
        viewModelScope.launch {
            _lastBuildFailure.value = null
            _tools.update { it.copy(isBusy = true, error = null) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    ApkWorkspaceEngine.mergeSplitBundle(
                        context = getApplication(),
                        bundleFile = bundle,
                        selectedEntries = selected,
                        compressNativeLibs = compressLibs,
                        signOutput = signOutput
                    )
                }
            }
            res.onSuccess { out ->
                refreshCacheSize()
                _lastBuildFailure.value = null
                _tools.update {
                    it.copy(
                        isBusy = false,
                        splitMergedApk = out,
                        statusMessage = "Merged to ${out.name}"
                    )
                }
            }.onFailure { e ->
                _lastBuildFailure.value = BuildErrorContext(
                    operation = BuildOperationType.MERGE_SPLITS,
                    errorLog = e.stackTraceToString().take(3500),
                    projectName = bundle.name,
                    autoSignEnabled = signOutput,
                    compressNativeLibs = compressLibs,
                    fileSample = selected.toList()
                )
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun loadSoUri(uri: Uri) {
        viewModelScope.launch {
            _tools.update { it.copy(isBusy = true, error = null, soPatchedFile = null) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val temp = ApkWorkspaceEngine.copyUriToTempFile(getApplication(), uri, "libnative.so")
                    temp to ElfEngine.parse(temp.readBytes())
                }
            }
            res.onSuccess { (file, parsed) ->
                _tools.update { it.copy(isBusy = false, soFile = file, soData = parsed) }
            }.onFailure { e ->
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun patchSoString(entry: ElfStringEntry, replacement: String) {
        val data = _tools.value.soData ?: return
        val src = _tools.value.soFile ?: return
        viewModelScope.launch {
            _tools.update { it.copy(isBusy = true, error = null) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val patchedBytes = ElfEngine.patchStringInPlace(data.rawBytes, entry, replacement)
                    val out = File(ApkWorkspaceEngine.exportsRoot(getApplication()), "${src.nameWithoutExtension}_patched.so")
                    out.writeBytes(patchedBytes)
                    out to ElfEngine.parse(patchedBytes)
                }
            }
            res.onSuccess { (outFile, reparsed) ->
                refreshCacheSize()
                _tools.update {
                    it.copy(
                        isBusy = false,
                        soFile = outFile,
                        soData = reparsed,
                        soPatchedFile = outFile,
                        statusMessage = "Patched string at 0x${entry.fileOffset.toString(16)}"
                    )
                }
            }.onFailure { e ->
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun loadDexUri(uri: Uri) {
        viewModelScope.launch {
            _tools.update {
                it.copy(
                    isBusy = true,
                    error = null,
                    dexSelectedClass = null,
                    dexDecompiledSmali = "",
                    dexDecompiledJava = ""
                )
            }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val temp = ApkWorkspaceEngine.copyUriToTempFile(getApplication(), uri, "classes.dex")
                    val bytes = if (temp.extension.equals("apk", true)) {
                        java.util.zip.ZipFile(temp).use { zip ->
                            zip.getInputStream(zip.getEntry("classes.dex")
                                ?: error("APK has no classes.dex")).readBytes()
                        }
                    } else temp.readBytes()
                    val parsed = DexEngine.parse(bytes)
                    val classes = SmaliJavaEngine.loadDexClasses(bytes)
                    Triple(temp.name, bytes, parsed to classes)
                }
            }
            res.onSuccess { (name, bytes, pair) ->
                _tools.update {
                    it.copy(
                        isBusy = false,
                        dexFileName = name,
                        dexRawBytes = bytes,
                        dexData = pair.first,
                        dexClasses = pair.second
                    )
                }
            }.onFailure { e ->
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun decompileToolsDexClass(descriptor: String) {
        val bytes = _tools.value.dexRawBytes ?: return
        viewModelScope.launch {
            _tools.update { it.copy(isBusy = true, error = null, dexSelectedClass = descriptor) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val smali = SmaliJavaEngine.decompileDexClassToSmali(bytes, descriptor)
                    val javaCode = SmaliJavaEngine.decompileDexClassToJava(bytes, descriptor)
                    smali to javaCode
                }
            }
            res.onSuccess { (smali, javaCode) ->
                _tools.update {
                    it.copy(
                        isBusy = false,
                        dexSelectedClass = descriptor,
                        dexDecompiledSmali = smali,
                        dexDecompiledJava = javaCode
                    )
                }
            }.onFailure { e ->
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun clearToolsDexClassSelection() {
        _tools.update {
            it.copy(
                dexSelectedClass = null,
                dexDecompiledSmali = "",
                dexDecompiledJava = ""
            )
        }
    }

    // ---- Apktool-Style Smali & Java Decompiler in Workspace ----

    fun decompileWorkspaceAllDexToSmali() {
        val project = _workspace.value.activeProject ?: return
        viewModelScope.launch {
            _workspace.update { it.copy(isBusy = true, statusMessage = "Baksmali: Decompiling DEX to Smali...") }
            val res = withContext(Dispatchers.IO) {
                runCatching { ApkWorkspaceEngine.decompileAllDexToSmali(project) }
            }
            res.onSuccess { counts ->
                val total = counts.values.sum()
                loadProjectIntoWorkspace(project)
                _workspace.update {
                    it.copy(statusMessage = "Decompiled $total .smali file(s) across ${counts.size} folder(s)")
                }
            }.onFailure { err ->
                _workspace.update { it.copy(isBusy = false, statusMessage = "Baksmali error: ${err.message}") }
            }
        }
    }

    fun compileWorkspaceSmaliToDex() {
        val project = _workspace.value.activeProject ?: return
        val cfg = settings.value
        viewModelScope.launch {
            _lastBuildFailure.value = null
            _workspace.update { it.copy(isBusy = true, statusMessage = "Smali: Recompiling to DEX...") }
            val res = withContext(Dispatchers.IO) {
                runCatching { ApkWorkspaceEngine.compileAllSmaliToDex(project) }
            }
            res.onSuccess { builtDexes ->
                loadProjectIntoWorkspace(project)
                _workspace.update {
                    it.copy(statusMessage = "Compiled ${builtDexes.joinToString(", ")} from Smali")
                }
            }.onFailure { err ->
                _lastBuildFailure.value = BuildErrorContext(
                    operation = BuildOperationType.WORKSPACE_BUILD,
                    errorLog = err.stackTraceToString().take(3500),
                    projectName = project.name,
                    packageName = project.packageName,
                    autoSignEnabled = cfg.autoSignOnBuild,
                    compressNativeLibs = cfg.compressNativeLibs
                )
                _workspace.update { it.copy(isBusy = false, statusMessage = "Smali compile error: ${err.message}") }
            }
        }
    }

    fun selectWorkspaceDexForDecompile(dexRelPath: String) {
        val project = _workspace.value.activeProject ?: return
        viewModelScope.launch {
            _workspace.update {
                it.copy(
                    isBusy = true,
                    selectedDexForDecompile = dexRelPath,
                    decompiledClassDescriptor = null,
                    decompiledSmaliText = "",
                    decompiledJavaText = ""
                )
            }
            val classes = withContext(Dispatchers.IO) {
                val f = File(File(project.rootDir, "files"), dexRelPath)
                if (f.exists()) runCatching { SmaliJavaEngine.loadDexClasses(f.readBytes()) }.getOrDefault(emptyList())
                else emptyList()
            }
            _workspace.update { it.copy(isBusy = false, dexClasses = classes) }
        }
    }

    fun decompileWorkspaceClass(descriptor: String) {
        val project = _workspace.value.activeProject ?: return
        val dexName = _workspace.value.selectedDexForDecompile.ifBlank { "classes.dex" }
        viewModelScope.launch {
            _workspace.update { it.copy(isBusy = true, decompiledClassDescriptor = descriptor) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val filesRoot = File(project.rootDir, "files")
                    val smaliRel = SmaliJavaEngine.classDescriptorToSmaliRelPath(dexName, descriptor)
                    val smaliFile = File(filesRoot, smaliRel)
                    val dexBytes = File(filesRoot, dexName).readBytes()
                    val smali = if (smaliFile.exists()) {
                        smaliFile.readText(StandardCharsets.UTF_8)
                    } else {
                        SmaliJavaEngine.decompileDexClassToSmali(dexBytes, descriptor)
                    }
                    val javaCode = if (smaliFile.exists()) {
                        runCatching {
                            SmaliJavaEngine.decompileSmaliTextToJava(smali, getApplication<Application>().cacheDir)
                        }.getOrElse {
                            SmaliJavaEngine.decompileDexClassToJava(dexBytes, descriptor)
                        }
                    } else {
                        SmaliJavaEngine.decompileDexClassToJava(dexBytes, descriptor)
                    }
                    smali to javaCode
                }
            }
            res.onSuccess { (smali, javaCode) ->
                _workspace.update {
                    it.copy(
                        isBusy = false,
                        decompiledClassDescriptor = descriptor,
                        decompiledSmaliText = smali,
                        decompiledJavaText = javaCode
                    )
                }
            }.onFailure { err ->
                _workspace.update { it.copy(isBusy = false, statusMessage = "Decompile error: ${err.message}") }
            }
        }
    }

    fun openOrCreateWorkspaceSmaliForClass(descriptor: String) {
        val project = _workspace.value.activeProject ?: return
        val dexName = _workspace.value.selectedDexForDecompile.ifBlank { "classes.dex" }
        viewModelScope.launch(Dispatchers.IO) {
            val filesRoot = File(project.rootDir, "files")
            val smaliRel = SmaliJavaEngine.classDescriptorToSmaliRelPath(dexName, descriptor)
            val smaliFile = File(filesRoot, smaliRel)
            if (!smaliFile.exists()) {
                val dexFile = File(filesRoot, dexName)
                if (dexFile.exists()) {
                    val smaliText = SmaliJavaEngine.decompileDexClassToSmali(dexFile.readBytes(), descriptor)
                    smaliFile.parentFile?.mkdirs()
                    smaliFile.writeText(smaliText, StandardCharsets.UTF_8)
                }
            }
            if (smaliFile.exists()) {
                val folders = SmaliJavaEngine.listSmaliFolders(filesRoot)
                _workspace.update { it.copy(smaliFolders = folders) }
                openWorkspaceTextFile(smaliRel)
            }
        }
    }

    fun closeWorkspaceClassPreview() {
        _workspace.update {
            it.copy(
                decompiledClassDescriptor = null,
                decompiledSmaliText = "",
                decompiledJavaText = ""
            )
        }
    }

    fun decompileOpenSmaliFileToJava(smaliText: String) {
        viewModelScope.launch {
            _workspace.update { it.copy(isBusy = true) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    SmaliJavaEngine.decompileSmaliTextToJava(smaliText, getApplication<Application>().cacheDir)
                }
            }
            res.onSuccess { javaCode ->
                _workspace.update { it.copy(isBusy = false, openFileJavaPreview = javaCode) }
            }.onFailure { err ->
                _workspace.update {
                    it.copy(isBusy = false, statusMessage = "Java decompile error: ${err.message}")
                }
            }
        }
    }

    fun clearOpenFileJavaPreview() {
        _workspace.update { it.copy(openFileJavaPreview = null) }
    }

    fun loadSqliteUri(uri: Uri) {
        viewModelScope.launch {
            _tools.update { it.copy(isBusy = true, error = null) }
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val temp = ApkWorkspaceEngine.copyUriToTempFile(getApplication(), uri, "database.db")
                    val tables = SqliteEngine.listTables(temp)
                    val first = tables.firstOrNull()?.name.orEmpty()
                    val query = if (first.isNotEmpty()) SqliteEngine.queryTable(temp, first) else null
                    Triple(temp, tables, first to query)
                }
            }
            res.onSuccess { (file, tables, pair) ->
                _tools.update {
                    it.copy(
                        isBusy = false,
                        sqliteFile = file,
                        sqliteTables = tables,
                        sqliteSelectedTable = pair.first,
                        sqliteQueryResult = pair.second
                    )
                }
            }.onFailure { e ->
                _tools.update { it.copy(isBusy = false, error = e.message) }
            }
        }
    }

    fun selectSqliteTable(tableName: String) {
        val dbFile = _tools.value.sqliteFile ?: return
        viewModelScope.launch(Dispatchers.IO) {
            runCatching { SqliteEngine.queryTable(dbFile, tableName) }
                .onSuccess { res ->
                    _tools.update { it.copy(sqliteSelectedTable = tableName, sqliteQueryResult = res, error = null) }
                }
                .onFailure { e -> _tools.update { it.copy(error = e.message) } }
        }
    }

    fun runSqliteSql(sql: String) {
        val dbFile = _tools.value.sqliteFile ?: return
        viewModelScope.launch(Dispatchers.IO) {
            runCatching {
                val res = SqliteEngine.runSql(dbFile, sql)
                val tables = SqliteEngine.listTables(dbFile)
                res to tables
            }.onSuccess { (res, tables) ->
                _tools.update { it.copy(sqliteQueryResult = res, sqliteTables = tables, error = null) }
            }.onFailure { e ->
                _tools.update { it.copy(error = e.message) }
            }
        }
    }

    fun updateSqliteCell(rowid: Long, column: String, value: String) {
        val dbFile = _tools.value.sqliteFile ?: return
        val table = _tools.value.sqliteSelectedTable
        if (table.isEmpty()) return
        viewModelScope.launch(Dispatchers.IO) {
            runCatching {
                SqliteEngine.updateCell(dbFile, table, rowid, column, value)
                SqliteEngine.queryTable(dbFile, table)
            }.onSuccess { res ->
                _tools.update { it.copy(sqliteQueryResult = res, statusMessage = "Updated row #$rowid") }
            }.onFailure { e ->
                _tools.update { it.copy(error = e.message) }
            }
        }
    }

    fun deleteSqliteRow(rowid: Long) {
        val dbFile = _tools.value.sqliteFile ?: return
        val table = _tools.value.sqliteSelectedTable
        if (table.isEmpty()) return
        viewModelScope.launch(Dispatchers.IO) {
            runCatching {
                SqliteEngine.deleteRow(dbFile, table, rowid)
                val tables = SqliteEngine.listTables(dbFile)
                val res = SqliteEngine.queryTable(dbFile, table)
                tables to res
            }.onSuccess { (tables, res) ->
                _tools.update { it.copy(sqliteTables = tables, sqliteQueryResult = res, statusMessage = "Deleted row #$rowid") }
            }.onFailure { e ->
                _tools.update { it.copy(error = e.message) }
            }
        }
    }

    fun clearToolsError() {
        _tools.update { it.copy(error = null, statusMessage = null) }
    }

    // ---- Settings Updates ----

    fun setThemeMode(mode: ThemeMode) = viewModelScope.launch { prefsRepo.setThemeMode(mode) }
    fun setHomeStyleDisplay(style: HomeStyleDisplay) = viewModelScope.launch { prefsRepo.setHomeStyleDisplay(style) }
    fun setLauncherIconLabel(label: String) = viewModelScope.launch { prefsRepo.setLauncherIconLabel(label) }
    fun setPreferredLanguage(lang: String) = viewModelScope.launch { prefsRepo.setPreferredLanguage(lang) }
    fun setAppDisplay(display: String) = viewModelScope.launch { prefsRepo.setAppDisplay(display) }
    fun setListAnimation(enabled: Boolean) = viewModelScope.launch { prefsRepo.setListAnimation(enabled) }
    fun setCustomHomeText(text: String) = viewModelScope.launch { prefsRepo.setCustomHomeText(text) }
    fun setAppListOrder(order: AppSortOrder) = viewModelScope.launch { prefsRepo.setAppListOrder(order) }
    fun setChangeWholeToast(toast: String) = viewModelScope.launch { prefsRepo.setChangeWholeToast(toast) }
    fun setShowEntireToast(show: Boolean) = viewModelScope.launch { prefsRepo.setShowEntireToast(show) }
    fun setShowHomeDialog(show: Boolean) = viewModelScope.launch { prefsRepo.setShowHomeDialog(show) }
    fun setShowUpdateDialog(show: Boolean) = viewModelScope.launch { prefsRepo.setShowUpdateDialog(show) }
    fun setVibrationEnabled(enabled: Boolean) = viewModelScope.launch { prefsRepo.setVibrationEnabled(enabled) }
    fun setAiEnabled(enabled: Boolean) = viewModelScope.launch { prefsRepo.setAiEnabled(enabled) }
    fun setAiDefaultMode(mode: AiOperatingMode) = viewModelScope.launch { prefsRepo.setAiDefaultMode(mode) }
    fun setAiResponseLanguage(lang: String) = viewModelScope.launch { prefsRepo.setAiResponseLanguage(lang) }
    fun setAiConfirmBeforeWrite(confirm: Boolean) = viewModelScope.launch { prefsRepo.setAiConfirmBeforeWrite(confirm) }
    fun setUndoMaxSteps(steps: Int) = viewModelScope.launch { prefsRepo.setUndoMaxSteps(steps) }
    fun setUndoMaxSizeMb(mb: Int) = viewModelScope.launch { prefsRepo.setUndoMaxSizeMb(mb) }
    fun setExtractOnlySplits(onlySplits: Boolean) = viewModelScope.launch { prefsRepo.setExtractOnlySplits(onlySplits) }
    fun setDexEncFlag(flag: String, enabled: Boolean) = viewModelScope.launch { prefsRepo.setDexEncFlag(flag, enabled) }
    fun toggleDexSkipSmali(ver: String) = viewModelScope.launch { prefsRepo.toggleDexSkipSmali(ver) }
    fun setDecodingMode(mode: DecodingModeSetting) = viewModelScope.launch { prefsRepo.setDecodingMode(mode) }
    fun setSmaliApiLevel(level: Int) = viewModelScope.launch { prefsRepo.setSmaliApiLevel(level) }
    fun setDecodingDirectory(dir: String) = viewModelScope.launch { prefsRepo.setDecodingDirectory(dir) }
    fun setSignatureVersion(ver: SignatureVersionSetting) = viewModelScope.launch { prefsRepo.setSignatureVersion(ver) }
    fun setSignApkWith(label: String) = viewModelScope.launch { prefsRepo.setSignApkWith(label) }
    fun setOutputApkName(name: String) = viewModelScope.launch { prefsRepo.setOutputApkName(name) }
    fun setRebuildConfirmation(enabled: Boolean) = viewModelScope.launch { prefsRepo.setRebuildConfirmation(enabled) }
    fun setExternalEditor(enabled: Boolean) = viewModelScope.launch { prefsRepo.setExternalEditor(enabled) }
    fun setFileRenameEnabled(enabled: Boolean) = viewModelScope.launch { prefsRepo.setFileRenameEnabled(enabled) }
    fun setEditorFontSize(sizeSp: Int) = viewModelScope.launch { prefsRepo.setEditorFontSize(sizeSp) }
    fun setLineWrap(enabled: Boolean) = viewModelScope.launch { prefsRepo.setLineWrap(enabled) }
    fun setShowLineNumbers(enabled: Boolean) = viewModelScope.launch { prefsRepo.setShowLineNumbers(enabled) }
    fun setBigFileThresholdKb(kb: Int) = viewModelScope.launch { prefsRepo.setBigFileThresholdKb(kb) }
    fun setShowSmaliTools(show: Boolean) = viewModelScope.launch { prefsRepo.setShowSmaliTools(show) }
    fun setCompressNativeLibs(c: Boolean) = viewModelScope.launch { prefsRepo.setCompressNativeLibs(c) }
    fun setAutoSignOnBuild(a: Boolean) = viewModelScope.launch { prefsRepo.setAutoSign(a) }
    fun setConversionFlag(flag: String, enabled: Boolean) = viewModelScope.launch { prefsRepo.setConversionFlag(flag, enabled) }
    fun toggleToolHidden(id: String) = viewModelScope.launch { prefsRepo.toggleToolHidden(id) }

    fun saveTemplate(template: PatchTemplate) {
        viewModelScope.launch {
            val cur = settings.value.templates.toMutableList()
            val idx = cur.indexOfFirst { it.id == template.id }
            if (idx >= 0) cur[idx] = template else cur.add(0, template)
            prefsRepo.saveTemplates(cur)
        }
    }

    fun deleteTemplate(id: String) {
        viewModelScope.launch {
            prefsRepo.saveTemplates(settings.value.templates.filterNot { it.id == id })
        }
    }

    fun saveAiSlotConfig(isBackup: Boolean, config: AiSlotConfig) {
        _geminiTestStatus.value = null
        viewModelScope.launch {
            if (isBackup) prefsRepo.setAiBackupConfig(config)
            else prefsRepo.setAiPrimaryConfig(config)
        }
    }

    fun saveAiSlotApiKey(isBackup: Boolean, plainKey: String) {
        _geminiTestStatus.value = null
        viewModelScope.launch {
            runCatching {
                if (isBackup) prefsRepo.setAiBackupApiKey(plainKey)
                else prefsRepo.setAiPrimaryApiKey(plainKey)
            }.onFailure { err ->
                _geminiTestStatus.value = false to "Gagal mengenkripsi API key: ${err.message}"
            }
        }
    }

    fun testAiSlotConnection(isBackup: Boolean) {
        val cfg = settings.value
        val slot = if (isBackup) cfg.aiBackupConfig else cfg.aiPrimaryConfig
        val key = if (isBackup) cfg.aiBackupApiKey else cfg.aiPrimaryApiKey
        viewModelScope.launch {
            _geminiTestStatus.value = true to "Menguji koneksi ke ${AiProviderCatalog.byId(slot.providerId).displayName} (${slot.modelId})..."
            val res = withContext(Dispatchers.IO) { AiCore.testConnection(slot, key) }
            _geminiTestStatus.value = res.fold(
                onSuccess = { msg -> true to msg },
                onFailure = { err -> false to (err.message ?: "Koneksi gagal") }
            )
        }
    }

    fun syncAiSlotModels(isBackup: Boolean) {
        val cfg = settings.value
        val slot = if (isBackup) cfg.aiBackupConfig else cfg.aiPrimaryConfig
        val key = if (isBackup) cfg.aiBackupApiKey else cfg.aiPrimaryApiKey
        viewModelScope.launch {
            _aiSyncStatus.value = "Menyinkronkan daftar model dari /models..."
            val res = withContext(Dispatchers.IO) { AiCore.syncModels(slot, key) }
            res.onSuccess { models ->
                if (isBackup) prefsRepo.setAiBackupModelsCache(models)
                else prefsRepo.setAiPrimaryModelsCache(models)
                _aiSyncStatus.value = "Sinkronisasi berhasil: ${models.size} model disimpan."
            }.onFailure { err ->
                _aiSyncStatus.value = "Gagal sinkronisasi: ${err.message}"
            }
        }
    }

    fun setAiFeatureModel(slot: AiFeatureSlot, modelId: String) {
        viewModelScope.launch { prefsRepo.setAiFeatureModel(slot, modelId) }
    }

    fun importAiConfigJson(raw: String) {
        viewModelScope.launch {
            runCatching {
                val (primary, backup, featureModels) = AiProviderCatalog.importConfigWithoutKeys(raw)
                prefsRepo.setAiPrimaryConfig(primary)
                prefsRepo.setAiBackupConfig(backup)
                prefsRepo.setAiFeatureModelsMap(featureModels)
            }.onSuccess {
                _aiSyncStatus.value = "Konfigurasi AI diimpor (API Key tetap terpisah)."
            }.onFailure { err ->
                _aiSyncStatus.value = "Gagal impor konfigurasi: ${err.message}"
            }
        }
    }

    fun setGeminiApiKey(apiKey: String) {
        saveAiSlotApiKey(isBackup = false, plainKey = apiKey)
    }

    fun setGeminiModel(model: String) {
        _geminiTestStatus.value = null
        viewModelScope.launch { prefsRepo.setGeminiModel(model) }
    }

    fun testGeminiConnection() {
        testAiSlotConnection(isBackup = false)
    }

    fun dismissBuildFailure() {
        _lastBuildFailure.value = null
    }

    fun dismissAiAutoFixDialog() {
        _aiAutoFixState.value = AiAutoFixUiState.Idle
    }

    fun requestAiAutoFix() {
        val failure = _lastBuildFailure.value ?: return
        val cfg = settings.value
        if (!hybrid.isAiUsable(cfg)) {
            _aiAutoFixState.value = AiAutoFixUiState.MissingApiKey
            return
        }
        viewModelScope.launch {
            _aiAutoFixState.value = AiAutoFixUiState.Analyzing
            val result = withContext(Dispatchers.IO) {
                val activeRoot = _workspace.value.activeProject?.let { File(it.rootDir, "files") }
                val analyzed = if (activeRoot != null && activeRoot.isDirectory) {
                    ApkErrorAnalyzer.buildContext(activeRoot, failure.errorLog)
                } else ""
                GeminiRestClient.generateBuildFixProposalWithAiCore(
                    primary = cfg.aiPrimaryConfig,
                    primaryKey = cfg.aiPrimaryApiKey,
                    backup = cfg.aiBackupConfig,
                    backupKey = cfg.aiBackupApiKey,
                    featureModelOverride = cfg.aiFeatureModels[AiFeatureSlot.AUTO_FIX].orEmpty(),
                    context = failure,
                    analyzedContext = analyzed
                )
            }
            _aiAutoFixState.value = result.fold(
                onSuccess = { proposal -> AiAutoFixUiState.ProposalReady(proposal) },
                onFailure = { err -> AiAutoFixUiState.Error(err.message ?: "AI analysis failed.") }
            )
        }
    }

    fun confirmAndApplyAiFix(proposal: AiBuildFixProposal) {
        val failure = _lastBuildFailure.value ?: return
        viewModelScope.launch {
            _aiAutoFixState.value = AiAutoFixUiState.Applying
            val applyResult = withContext(Dispatchers.IO) {
                runCatching {
                    val activeProject = _workspace.value.activeProject
                    val filesRoot = activeProject?.let { File(it.rootDir, "files") }
                    val fileMutations = mutableListOf<FileMutation>()
                    for (action in proposal.actions) {
                        when (action.type) {
                            AutoFixActionType.CLEAN_META_INF -> {
                                if (filesRoot != null) fileMutations.add(FileMutation.Delete("META-INF"))
                            }
                            AutoFixActionType.DELETE_FILE -> {
                                if (filesRoot != null && action.targetPath.isNotBlank()) {
                                    fileMutations.add(FileMutation.Delete(action.targetPath))
                                }
                            }
                            AutoFixActionType.REWRITE_FILE -> {
                                if (filesRoot != null && action.targetPath.isNotBlank()) {
                                    fileMutations.add(
                                        FileMutation.WriteBytes(
                                            action.targetPath,
                                            action.newContent.toByteArray(StandardCharsets.UTF_8)
                                        )
                                    )
                                }
                            }
                            AutoFixActionType.SET_AUTO_SIGN -> {
                                prefsRepo.setAutoSign(action.boolValue)
                                if (failure.operation == BuildOperationType.MERGE_SPLITS) {
                                    lastSplitSignOutput = action.boolValue
                                }
                            }
                            AutoFixActionType.SET_COMPRESS_NATIVE_LIBS -> {
                                prefsRepo.setCompressNativeLibs(action.boolValue)
                                if (failure.operation == BuildOperationType.MERGE_SPLITS) {
                                    lastSplitCompressLibs = action.boolValue
                                }
                            }
                            AutoFixActionType.RETRY_ONLY -> Unit
                        }
                    }
                    if (activeProject != null && fileMutations.isNotEmpty()) {
                        journalFor(activeProject).recordAndApply(
                            actor = "AI",
                            label = "Auto-Fix: ${proposal.fixSummary.take(48)}",
                            mutations = fileMutations
                        ).getOrThrow()
                    }
                }
            }

            if (applyResult.isFailure) {
                _aiAutoFixState.value = AiAutoFixUiState.Error(
                    "Failed to apply fix: ${applyResult.exceptionOrNull()?.message}"
                )
                return@launch
            }

            _aiAutoFixState.value = AiAutoFixUiState.Idle
            _lastBuildFailure.value = null

            when (failure.operation) {
                BuildOperationType.WORKSPACE_BUILD -> {
                    _workspace.value.activeProject?.let { loadProjectIntoWorkspace(it) }
                    buildActiveProjectApk()
                }
                BuildOperationType.SIGN_APK -> signSelectedApk()
                BuildOperationType.MERGE_SPLITS -> mergeSplitBundle(lastSplitSignOutput, lastSplitCompressLibs)
            }
        }
    }

    // ---- Stage 2: AI Studio APK Feature Builder & Per-Tool AI Assistants ----

    fun dismissAiFeaturePlan() {
        _aiFeaturePlanState.value = AiFeaturePlanUiState.Idle
    }

    fun requestApkFeaturePlan(command: String) {
        val project = _workspace.value.activeProject ?: return
        val cfg = settings.value
        if (!hybrid.isAiUsable(cfg)) {
            _aiFeaturePlanState.value = AiFeaturePlanUiState.MissingApiKey
            return
        }
        viewModelScope.launch {
            _aiFeaturePlanState.value = AiFeaturePlanUiState.Planning
            val ctx = withContext(Dispatchers.IO) {
                val filesRoot = File(project.rootDir, "files")
                val sample = filesRoot.walkTopDown()
                    .filter { it.isFile }
                    .map { it.relativeTo(filesRoot).invariantSeparatorsPath }
                    .take(50)
                    .toList()
                val ws = _workspace.value
                AiFeatureContext(
                    projectName = project.name,
                    packageName = project.packageName.ifBlank { ws.manifestResult?.summary?.packageName.orEmpty() },
                    versionName = ws.manifestResult?.summary?.versionName.orEmpty(),
                    manifestXml = ws.manifestResult?.xmlText.orEmpty(),
                    fileSample = sample,
                    dexEntries = ws.dexEntries,
                    arscSample = ws.arscResult?.globalStrings.orEmpty().take(80),
                    autoSignEnabled = cfg.autoSignOnBuild,
                    compressNativeLibs = cfg.compressNativeLibs
                )
            }
            val result = withContext(Dispatchers.IO) {
                GeminiStudioEngine.generateFeaturePlanWithAiCore(
                    primary = cfg.aiPrimaryConfig,
                    primaryKey = cfg.aiPrimaryApiKey,
                    backup = cfg.aiBackupConfig,
                    backupKey = cfg.aiBackupApiKey,
                    featureModelOverride = cfg.aiFeatureModels[AiFeatureSlot.PATCH].orEmpty(),
                    userCommand = command,
                    context = ctx
                )
            }
            _aiFeaturePlanState.value = result.fold(
                onSuccess = { plan -> AiFeaturePlanUiState.PlanReady(plan) },
                onFailure = { err -> AiFeaturePlanUiState.Error(err.message ?: "Gagal menyusun rencana AI.") }
            )
        }
    }

    fun confirmAndApplyFeaturePlan(plan: AiFeaturePlan, rebuildAfterApply: Boolean) {
        val project = _workspace.value.activeProject ?: return
        viewModelScope.launch {
            _aiFeaturePlanState.value = AiFeaturePlanUiState.Applying
            val res = withContext(Dispatchers.IO) {
                runCatching {
                    val filesRoot = File(project.rootDir, "files")
                    val rootCanonical = filesRoot.canonicalPath
                    var changedFiles = 0
                    val fileMutations = mutableListOf<FileMutation>()

                    for (op in plan.operations) {
                        when (op.type) {
                            AiWorkspaceOpType.UPSERT_FILE -> {
                                val cleanRel = op.targetPath.trimStart('/')
                                if (cleanRel.isNotBlank()) {
                                    val target = File(filesRoot, cleanRel)
                                    val isBinaryProtected = cleanRel.equals("resources.arsc", true) ||
                                        cleanRel.endsWith(".dex", true) ||
                                        cleanRel.endsWith(".so", true) ||
                                        (cleanRel.equals("AndroidManifest.xml", true) && target.exists() &&
                                            runCatching {
                                                val b = target.readBytes()
                                                b.size >= 2 && b[0] == 0x03.toByte() && b[1] == 0x00.toByte()
                                            }.getOrDefault(true))
                                    if (!isBinaryProtected && target.canonicalPath.startsWith(rootCanonical)) {
                                        fileMutations.add(FileMutation.WriteBytes(cleanRel, op.content.toByteArray(StandardCharsets.UTF_8)))
                                        changedFiles++
                                    }
                                }
                            }
                            AiWorkspaceOpType.PATCH_ARSC_STRINGS -> {
                                val arscFile = File(filesRoot, "resources.arsc")
                                val currentArsc = _workspace.value.arscResult ?: if (arscFile.exists()) {
                                    runCatching { ArscEngine.parse(arscFile.readBytes()) }.getOrNull()
                                } else null
                                if (currentArsc != null && op.arscPatches.isNotEmpty()) {
                                    val patchMap = op.arscPatches.associate { it.index to it.newValue }
                                    val updatedList = currentArsc.globalStrings.map { entry ->
                                        patchMap[entry.index] ?: entry.value
                                    }
                                    val newBytes = ArscEngine.rebuildWithEditedStrings(currentArsc.rawBytes, updatedList)
                                    fileMutations.add(FileMutation.WriteBytes("resources.arsc", newBytes))
                                    changedFiles++
                                }
                            }
                            AiWorkspaceOpType.ADD_PATCH_TEMPLATE -> {
                                val tpl = PatchTemplate(
                                    id = "ai_${System.currentTimeMillis()}_${changedFiles}",
                                    label = op.templateTitle.ifBlank { "AI Feature Snippet" },
                                    category = op.templateCategory.ifBlank { "AI Feature" },
                                    content = op.content
                                )
                                val cur = settings.value.templates.toMutableList()
                                cur.add(0, tpl)
                                prefsRepo.saveTemplates(cur)
                                if (op.targetPath.isNotBlank()) {
                                    val cleanRel = op.targetPath.trimStart('/')
                                    val target = File(filesRoot, cleanRel)
                                    if (target.canonicalPath.startsWith(rootCanonical) &&
                                        !cleanRel.endsWith(".dex", true) &&
                                        !cleanRel.equals("AndroidManifest.xml", true)
                                    ) {
                                        fileMutations.add(FileMutation.WriteBytes(cleanRel, op.content.toByteArray(StandardCharsets.UTF_8)))
                                    }
                                }
                                changedFiles++
                            }
                            AiWorkspaceOpType.DELETE_FILE -> {
                                val cleanRel = op.targetPath.trimStart('/')
                                if (cleanRel.isNotBlank()) {
                                    val target = File(filesRoot, cleanRel)
                                    if (target.canonicalPath.startsWith(rootCanonical) && target.exists()) {
                                        fileMutations.add(FileMutation.Delete(cleanRel))
                                        changedFiles++
                                    }
                                }
                            }
                            AiWorkspaceOpType.SET_BUILD_OPTIONS -> {
                                op.autoSign?.let { prefsRepo.setAutoSign(it) }
                                op.compressNativeLibs?.let { prefsRepo.setCompressNativeLibs(it) }
                                changedFiles++
                            }
                        }
                    }
                    if (fileMutations.isNotEmpty()) {
                        journalFor(project).recordAndApply(
                            actor = "AI",
                            label = "AI Plan: ${plan.summary.take(48)}",
                            mutations = fileMutations
                        ).getOrThrow()
                    }
                    changedFiles
                }
            }

            res.onSuccess { count ->
                _aiFeaturePlanState.value = AiFeaturePlanUiState.Idle
                loadProjectIntoWorkspace(project)
                _workspace.update {
                    it.copy(statusMessage = "AI menerapkan $count perubahan ke workspace.")
                }
                if (rebuildAfterApply) {
                    buildActiveProjectApk()
                }
            }.onFailure { err ->
                _aiFeaturePlanState.value = AiFeaturePlanUiState.Error(
                    err.message ?: "Gagal menerapkan rencana modifikasi APK."
                )
            }
        }
    }

    fun openToolAssistant(target: AiToolTarget, initialPrompt: String = "") {
        val missingKey = !hybrid.isAiUsable(settings.value)
        _aiToolAssistState.value = AiToolAssistUiState.Open(
            target = target,
            prompt = initialPrompt,
            missingApiKey = missingKey
        )
    }

    fun dismissToolAssistant() {
        _aiToolAssistState.value = AiToolAssistUiState.Closed
    }

    fun runToolAssistantPrompt(target: AiToolTarget, prompt: String) {
        val cfg = settings.value
        if (!hybrid.isAiUsable(cfg)) {
            _aiToolAssistState.value = AiToolAssistUiState.Open(
                target = target,
                prompt = prompt,
                missingApiKey = true
            )
            return
        }
        _aiToolAssistState.value = AiToolAssistUiState.Open(
            target = target,
            prompt = prompt,
            isLoading = true
        )

        viewModelScope.launch {
            val req = withContext(Dispatchers.IO) { buildToolRequestContext(target, prompt) }
            val slot = when (target) {
                AiToolTarget.WORKSPACE_FILE, AiToolTarget.PATCH_STUDIO, AiToolTarget.SQLITE_EDITOR, AiToolTarget.ARSC_EDITOR -> AiFeatureSlot.PATCH
                AiToolTarget.COLOR_CONVERTER -> AiFeatureSlot.TRANSLATE
                else -> AiFeatureSlot.EXPLAIN
            }
            val result = withContext(Dispatchers.IO) {
                GeminiStudioEngine.runToolAssistantWithAiCore(
                    primary = cfg.aiPrimaryConfig,
                    primaryKey = cfg.aiPrimaryApiKey,
                    backup = cfg.aiBackupConfig,
                    backupKey = cfg.aiBackupApiKey,
                    featureModelOverride = cfg.aiFeatureModels[slot].orEmpty(),
                    req = req
                )
            }
            _aiToolAssistState.value = result.fold(
                onSuccess = { out ->
                    AiToolAssistUiState.Open(
                        target = target,
                        prompt = prompt,
                        isLoading = false,
                        result = out
                    )
                },
                onFailure = { err ->
                    AiToolAssistUiState.Open(
                        target = target,
                        prompt = prompt,
                        isLoading = false,
                        error = err.message ?: "AI assistant request failed."
                    )
                }
            )
        }
    }

    private fun buildToolRequestContext(target: AiToolTarget, prompt: String): AiToolRequestContext {
        val t = _tools.value
        val ws = _workspace.value
        return when (target) {
            AiToolTarget.DEX_TOOLS -> {
                val dex = t.dexData
                val summary = if (dex != null) {
                    "DEX ${t.dexFileName} v${dex.header.version}, classes=${dex.header.classDefsSize}, methods=${dex.header.methodIdsSize}, strings=${dex.header.stringIdsSize}"
                } else {
                    "No DEX file loaded (String Encryptor mode active)"
                }
                val snippet = if (dex != null) {
                    buildString {
                        appendLine("Classes sample:")
                        appendLine(dex.classDescriptors.take(60).joinToString("\n"))
                        appendLine("Strings sample:")
                        appendLine(dex.strings.filter { it.length in 3..120 }.take(80).joinToString("\n"))
                    }
                } else {
                    "User can encrypt/decrypt strings using XOR + Base64 in DEX String Encryptor."
                }
                AiToolRequestContext(target, prompt, summary, snippet)
            }
            AiToolTarget.AXML_VIEWER -> {
                val axml = t.axmlResult
                AiToolRequestContext(
                    target = target,
                    prompt = prompt,
                    summaryHeader = "File=${t.axmlFileName}, package=${axml?.summary?.packageName.orEmpty()}",
                    detailSnippet = axml?.xmlText.orEmpty().ifBlank { "No AXML file decoded yet." }
                )
            }
            AiToolTarget.ARSC_EDITOR -> {
                val arsc = t.arscData
                val entries = arsc?.globalStrings?.take(100)?.map { entry ->
                    entry.copy(value = t.arscModifiedStrings[entry.index] ?: entry.value)
                }.orEmpty()
                AiToolRequestContext(
                    target = target,
                    prompt = prompt,
                    summaryHeader = "ARSC=${t.arscFileName}, pkg=${arsc?.packageName.orEmpty()}, totalStrings=${arsc?.globalStrings?.size ?: 0}",
                    detailSnippet = "Resources count=${arsc?.resources?.size ?: 0}",
                    arscEntries = entries
                )
            }
            AiToolTarget.SQLITE_EDITOR -> {
                val tablesDesc = t.sqliteTables.joinToString("\n") { "${it.name} (${it.rowCount} rows)" }
                val res = t.sqliteQueryResult
                val rowsPreview = if (res != null) {
                    buildString {
                        appendLine("Columns: ${res.columns.joinToString(", ")}")
                        res.rows.take(15).forEach { r -> appendLine(r.joinToString(" | ")) }
                    }
                } else ""
                AiToolRequestContext(
                    target = target,
                    prompt = prompt,
                    summaryHeader = "DB=${t.sqliteFile?.name.orEmpty()}, selectedTable=${t.sqliteSelectedTable}",
                    detailSnippet = "Tables:\n$tablesDesc\n\n$rowsPreview"
                )
            }
            AiToolTarget.PATCH_STUDIO -> {
                val tplList = settings.value.templates.joinToString("\n") { "- [${it.category}] ${it.label}" }
                AiToolRequestContext(
                    target = target,
                    prompt = prompt,
                    summaryHeader = "${settings.value.templates.size} saved patch templates",
                    detailSnippet = tplList
                )
            }
            AiToolTarget.SO_EDITOR -> {
                val elf = t.soData
                val snippet = if (elf != null) {
                    buildString {
                        appendLine("Sections:")
                        elf.sections.take(30).forEach { appendLine("${it.name} (${it.type}, ${it.size}B)") }
                        appendLine("Native Strings sample (offset / maxBytes / value):")
                        elf.strings.take(80).forEach {
                            appendLine("0x${it.fileOffset.toString(16)} [${it.sectionName}] max=${it.maxByteLength}B: ${it.value.take(100)}")
                        }
                    }
                } else "No .so ELF binary loaded yet."
                AiToolRequestContext(
                    target = target,
                    prompt = prompt,
                    summaryHeader = if (elf != null) "${t.soFile?.name}: ${elf.machine}, ${if (elf.is64Bit) "ELF64" else "ELF32"}" else "No .so loaded",
                    detailSnippet = snippet
                )
            }
            AiToolTarget.SIGN_VERIFY -> {
                val rep = t.signatureReport
                val snippet = if (rep != null) {
                    buildString {
                        appendLine("File=${rep.fileName}, v1=${rep.hasV1Signature}, v2/v3=${rep.hasV2OrV3Block}")
                        appendLine("Notes: ${rep.notes.joinToString("; ")}")
                        rep.certificates.forEach { c ->
                            appendLine("Cert ${c.entryName}: subject=${c.subject}, issuer=${c.issuer}, alg=${c.sigAlgName}, valid=${c.validFrom}..${c.validTo}, sha256=${c.sha256}")
                        }
                    }
                } else "No APK selected for signature inspection."
                AiToolRequestContext(target, prompt, "APK=${rep?.fileName.orEmpty()}", snippet)
            }
            AiToolTarget.COLOR_CONVERTER -> {
                AiToolRequestContext(
                    target = target,
                    prompt = prompt,
                    summaryHeader = "ARGB Hex <-> Smali Signed Const Converter",
                    detailSnippet = "Return suggestedHexColor in #AARRGGBB format."
                )
            }
            AiToolTarget.WORKSPACE_FILE -> {
                AiToolRequestContext(
                    target = target,
                    prompt = prompt,
                    summaryHeader = "Project=${ws.activeProject?.name.orEmpty()}",
                    detailSnippet = "",
                    currentFilePath = ws.openFilePath.orEmpty(),
                    currentFileContent = ws.openFileContent
                )
            }
        }
    }

    fun applyAiArscPatchesToTools(patches: List<AiArscPatch>) {
        if (patches.isEmpty()) return
        _tools.update { state ->
            val map = state.arscModifiedStrings.toMutableMap()
            patches.forEach { map[it.index] = it.newValue }
            state.copy(
                arscModifiedStrings = map,
                statusMessage = "Staged ${patches.size} AI edit(s) to ARSC string pool"
            )
        }
    }

    fun applyAiFileRewriteToWorkspace(newContent: String) {
        val relPath = _workspace.value.openFilePath ?: return
        saveWorkspaceTextFile(relPath, newContent)
    }

    fun applyAiSqlFromAssistant(sql: String) {
        _tools.update { it.copy(sqliteLastSql = sql) }
        runSqliteSql(sql)
    }

    fun applyAiColorHex(hex: String) {
        _tools.update { it.copy(aiSuggestedColorHex = hex) }
    }

    fun consumeAiColorHex() {
        _tools.update { it.copy(aiSuggestedColorHex = null) }
    }

    private data class Quad<A, B, C, D>(val a: A, val b: B, val c: C, val d: D)
}
