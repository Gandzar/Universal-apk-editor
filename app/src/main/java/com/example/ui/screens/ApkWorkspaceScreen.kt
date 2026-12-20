package com.example.ui.screens

import android.graphics.BitmapFactory
import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.Image
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.InsertDriveFile
import androidx.compose.material.icons.automirrored.filled.Redo
import androidx.compose.material.icons.automirrored.filled.Undo
import androidx.compose.material.icons.filled.AudioFile
import androidx.compose.material.icons.filled.AutoAwesome
import androidx.compose.material.icons.filled.AutoFixHigh
import androidx.compose.material.icons.filled.Build
import androidx.compose.material.icons.filled.Code
import androidx.compose.material.icons.filled.ContentCopy
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material.icons.filled.Edit
import androidx.compose.material.icons.filled.Folder
import androidx.compose.material.icons.filled.History
import androidx.compose.material.icons.filled.Image
import androidx.compose.material.icons.filled.Save
import androidx.compose.material.icons.filled.Share
import androidx.compose.material.icons.filled.SwapHoriz
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.Checkbox
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.Surface
import androidx.compose.material3.Tab
import androidx.compose.material3.TabRow
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateMapOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.R
import com.example.data.EditorSettings
import com.example.engine.ApkWorkspaceEngine
import com.example.engine.BuildErrorContext
import com.example.engine.BuildOperationType
import com.example.ui.WorkspaceUiState
import com.example.ui.components.AiCommandPromptCard
import com.example.ui.components.BuildErrorBannerCard
import com.example.ui.components.MonospaceCodePanel
import com.example.ui.components.SearchField
import com.example.ui.components.StatBadge
import com.example.ui.components.ToolTopAppBar
import com.example.ui.components.copyToClipboard
import com.example.ui.components.shareExportedFile
import com.example.ui.theme.JetBrainsMonoFamily
import java.io.File

@Composable
fun ApkWorkspaceScreen(
    state: WorkspaceUiState,
    settings: EditorSettings,
    buildFailure: BuildErrorContext? = null,
    onNavigatePath: (String) -> Unit,
    onNavigateUp: () -> Boolean,
    onOpenTextFile: (String) -> Unit,
    onCloseTextFile: () -> Unit,
    onSaveTextFile: (String, String) -> Unit,
    onReplaceFile: (String, android.net.Uri) -> Unit,
    onDeleteEntry: (String) -> Unit,
    onSaveArscStrings: (Map<Int, String>) -> Unit,
    onBuildApk: () -> Unit,
    onFixWithAi: () -> Unit = {},
    onDismissBuildFailure: () -> Unit = {},
    onRunAiCommand: (String) -> Unit = {},
    onOpenAiSettings: () -> Unit = {},
    onOpenFileAiAssistant: () -> Unit = {},
    onDecompileAllDexToSmali: () -> Unit = {},
    onCompileSmaliToDex: () -> Unit = {},
    onSelectDexForDecompile: (String) -> Unit = {},
    onInspectDecompileClass: (String) -> Unit = {},
    onEditClassSmali: (String) -> Unit = {},
    onCloseClassPreview: () -> Unit = {},
    onDecompileOpenSmaliToJava: (String) -> Unit = {},
    onClearOpenFileJavaPreview: () -> Unit = {},
    onUndoProject: () -> Unit = {},
    onRedoProject: () -> Unit = {},
    onOpenHistory: () -> Unit = {},
    onOpenProjectAiStudio: () -> Unit = {},
    onOpenCodeDoctorForFile: (String, String) -> Unit = { _, _ -> },
    onConsumeRequestedTab: () -> Unit = {},
    onClearStatus: () -> Unit,
    onBack: () -> Unit
) {
    val context = LocalContext.current
    val snackbarHostState = remember { SnackbarHostState() }
    var selectedTab by remember { mutableIntStateOf(0) }
    var smaliCurrentDir by remember(state.activeProject?.id, state.selectedDexForDecompile) { mutableStateOf("") }
    var replaceTargetRelPath by remember { mutableStateOf<String?>(null) }
    var showRebuildConfirm by remember { mutableStateOf(false) }

    LaunchedEffect(state.requestedTab) {
        val t = state.requestedTab
        if (t != null && t in 0..4) {
            selectedTab = t
            onConsumeRequestedTab()
        }
    }

    val replaceFileLauncher = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.OpenDocument()
    ) { uri ->
        val rel = replaceTargetRelPath
        if (uri != null && rel != null) {
            onReplaceFile(rel, uri)
        }
        replaceTargetRelPath = null
    }

    LaunchedEffect(state.statusMessage) {
        val msg = state.statusMessage
        if (!msg.isNullOrBlank()) {
            snackbarHostState.showSnackbar(msg)
            onClearStatus()
        }
    }

    // Handle back cleanly inside file editor, Java/Smali class preview, or nested directory
    BackHandler(
        enabled = state.openFilePath != null ||
            (selectedTab == 2 && (state.decompiledClassDescriptor != null || smaliCurrentDir.isNotEmpty())) ||
            (selectedTab == 1 && state.currentPath.isNotEmpty())
    ) {
        when {
            state.openFileJavaPreview != null -> onClearOpenFileJavaPreview()
            state.openFilePath != null -> onCloseTextFile()
            selectedTab == 2 && state.decompiledClassDescriptor != null -> onCloseClassPreview()
            selectedTab == 2 && smaliCurrentDir.isNotEmpty() -> {
                smaliCurrentDir = smaliCurrentDir.substringBeforeLast('/', "")
            }
            else -> onNavigateUp()
        }
    }

    val project = state.activeProject
    if (project == null) {
        Scaffold(
            topBar = { ToolTopAppBar(title = "APK Workspace", onBack = onBack) }
        ) { pad ->
            Box(Modifier.fillMaxSize().padding(pad), contentAlignment = Alignment.Center) {
                Text("No project selected.")
            }
        }
        return
    }

    // If a file is open in the built-in editor, render the full-screen code editor
    if (state.openFilePath != null) {
        var editableText by remember(state.openFilePath, state.openFileContent) {
            mutableStateOf(state.openFileContent)
        }
        var undoHistory by remember(state.openFilePath) { mutableStateOf(listOf<String>()) }
        var redoHistory by remember(state.openFilePath) { mutableStateOf(listOf<String>()) }
        var findQuery by remember { mutableStateOf("") }
        var replaceQuery by remember { mutableStateOf("") }
        var showFind by remember { mutableStateOf(false) }
        var showGoToLine by remember { mutableStateOf(false) }
        var goToLineInput by remember { mutableStateOf("") }

        val isSmaliFile = state.openFilePath.endsWith(".smali", ignoreCase = true)
        val showingJava = state.openFileJavaPreview != null

        fun commitTextChange(next: String) {
            if (next != editableText) {
                undoHistory = (undoHistory + editableText).takeLast(30)
                redoHistory = emptyList()
                editableText = next
            }
        }

        Scaffold(
            snackbarHost = { SnackbarHost(snackbarHostState) },
            topBar = {
                ToolTopAppBar(
                    title = state.openFilePath.substringAfterLast('/'),
                    subtitle = when {
                        showingJava -> "Decompiled Java Preview"
                        state.openFileIsLarge -> "Big File Mode (Read-Only Preview)"
                        else -> state.openFilePath
                    },
                    onBack = {
                        if (showingJava) onClearOpenFileJavaPreview() else onCloseTextFile()
                    },
                    actions = {
                        if (isSmaliFile) {
                            TextButton(
                                onClick = {
                                    if (showingJava) onClearOpenFileJavaPreview()
                                    else onDecompileOpenSmaliToJava(editableText)
                                },
                                modifier = Modifier.testTag("smali_toggle_java_button")
                            ) {
                                Text(if (showingJava) "Smali" else "Java")
                            }
                        }
                        IconButton(
                            onClick = onOpenFileAiAssistant,
                            modifier = Modifier.testTag("workspace_file_ai_button")
                        ) {
                            Icon(Icons.Default.AutoFixHigh, contentDescription = "AI Code Assistant")
                        }
                        IconButton(onClick = { showFind = !showFind }) {
                            Icon(Icons.Default.Code, contentDescription = "Find & Replace")
                        }
                        if (!state.openFileIsLarge && !showingJava) {
                            IconButton(
                                onClick = { onSaveTextFile(state.openFilePath, editableText) },
                                modifier = Modifier.testTag("save_file_button")
                            ) {
                                Icon(Icons.Default.Save, contentDescription = stringResource(R.string.cd_save))
                            }
                        }
                    }
                )
            }
        ) { pad ->
            Column(
                modifier = Modifier
                    .fillMaxSize()
                    .padding(pad)
                    .padding(12.dp),
                verticalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                if (state.isBusy) {
                    LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
                }
                if (!state.openFileIsLarge && !showingJava) {
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .horizontalScroll(rememberScrollState()),
                        horizontalArrangement = Arrangement.spacedBy(6.dp)
                    ) {
                        FilterChip(
                            selected = false,
                            onClick = {
                                val prev = undoHistory.lastOrNull() ?: return@FilterChip
                                redoHistory = redoHistory + editableText
                                undoHistory = undoHistory.dropLast(1)
                                editableText = prev
                            },
                            enabled = undoHistory.isNotEmpty(),
                            label = { Text("Undo") }
                        )
                        FilterChip(
                            selected = false,
                            onClick = {
                                val next = redoHistory.lastOrNull() ?: return@FilterChip
                                undoHistory = undoHistory + editableText
                                redoHistory = redoHistory.dropLast(1)
                                editableText = next
                            },
                            enabled = redoHistory.isNotEmpty(),
                            label = { Text("Redo") }
                        )
                        FilterChip(
                            selected = showGoToLine,
                            onClick = { showGoToLine = !showGoToLine },
                            label = { Text("Line #") }
                        )
                        FilterChip(
                            selected = false,
                            onClick = { onOpenCodeDoctorForFile(state.openFilePath, editableText) },
                            label = { Text("Edit AI + Diff") }
                        )
                        if (isSmaliFile) {
                            FilterChip(
                                selected = false,
                                onClick = {
                                    val probe = "\n    const-string v0, \"Probe\"\n    invoke-static {v0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I\n"
                                    commitTextChange(editableText + probe)
                                },
                                label = { Text("+Log.d") }
                            )
                        }
                    }
                }
                if (showGoToLine) {
                    val totalLines = remember(editableText) { editableText.count { it == '\n' } + 1 }
                    OutlinedTextField(
                        value = goToLineInput,
                        onValueChange = { goToLineInput = it.filter(Char::isDigit) },
                        label = { Text("Baris (1..$totalLines)") },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                }
                if (showFind) {
                    SearchField(
                        query = findQuery,
                        onQueryChange = { findQuery = it },
                        placeholder = "Cari teks (${if (findQuery.isNotBlank()) editableText.split(findQuery, ignoreCase = true).size - 1 else 0} cocok)"
                    )
                    if (!state.openFileIsLarge && !showingJava) {
                        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            OutlinedTextField(
                                value = replaceQuery,
                                onValueChange = { replaceQuery = it },
                                label = { Text("Ganti dengan...") },
                                singleLine = true,
                                modifier = Modifier.weight(1f)
                            )
                            Button(
                                onClick = {
                                    if (findQuery.isNotEmpty()) {
                                        commitTextChange(editableText.replace(findQuery, replaceQuery))
                                    }
                                },
                                enabled = findQuery.isNotEmpty()
                            ) {
                                Text("Replace All")
                            }
                        }
                    }
                }
                if (showingJava) {
                    MonospaceCodePanel(
                        code = state.openFileJavaPreview.orEmpty(),
                        fontSizeSp = settings.editorFontSizeSp,
                        lineWrap = settings.lineWrap,
                        modifier = Modifier
                            .fillMaxWidth()
                            .weight(1f)
                    )
                } else if (state.openFileIsLarge) {
                    MonospaceCodePanel(
                        code = editableText,
                        fontSizeSp = settings.editorFontSizeSp,
                        lineWrap = settings.lineWrap,
                        modifier = Modifier
                            .fillMaxWidth()
                            .weight(1f)
                    )
                } else {
                    OutlinedTextField(
                        value = editableText,
                        onValueChange = { commitTextChange(it) },
                        textStyle = TextStyle(
                            fontFamily = JetBrainsMonoFamily,
                            fontSize = settings.editorFontSizeSp.sp,
                            lineHeight = (settings.editorFontSizeSp + 5).sp
                        ),
                        modifier = Modifier
                            .fillMaxWidth()
                            .weight(1f)
                            .testTag("workspace_code_editor")
                    )
                }
            }
        }
        return
    }

    val tabs = listOf("Overview", "Files", "Smali / Java", "Resources", "Assets")

    Scaffold(
        snackbarHost = { SnackbarHost(snackbarHostState) },
        topBar = {
            ToolTopAppBar(
                title = project.name,
                subtitle = project.packageName.ifBlank { "${project.entryCount} entries" },
                onBack = onBack,
                    actions = {
                    if (state.canUndo) {
                        IconButton(onClick = onUndoProject, modifier = Modifier.testTag("workspace_undo_btn")) {
                            Icon(Icons.AutoMirrored.Filled.Undo, contentDescription = "Undo workspace change")
                        }
                    }
                    if (state.canRedo) {
                        IconButton(onClick = onRedoProject, modifier = Modifier.testTag("workspace_redo_btn")) {
                            Icon(Icons.AutoMirrored.Filled.Redo, contentDescription = "Redo workspace change")
                        }
                    }
                    IconButton(onClick = onOpenHistory, modifier = Modifier.testTag("workspace_history_btn")) {
                        Icon(Icons.Default.History, contentDescription = "Project Journal History")
                    }
                    IconButton(onClick = onOpenProjectAiStudio, modifier = Modifier.testTag("workspace_hybrid_ai_btn")) {
                        Icon(Icons.Default.AutoAwesome, contentDescription = "Project AI Studio")
                    }
                    if (state.lastBuiltApk != null) {
                        IconButton(
                            onClick = { shareExportedFile(context, state.lastBuiltApk) },
                            modifier = Modifier.testTag("share_built_apk_button")
                        ) {
                            Icon(Icons.Default.Share, contentDescription = stringResource(R.string.cd_share))
                        }
                    }
                    IconButton(
                        onClick = {
                            if (settings.rebuildConfirmation) showRebuildConfirm = true else onBuildApk()
                        },
                        modifier = Modifier.testTag("build_apk_button")
                    ) {
                        Icon(Icons.Default.Build, contentDescription = "Build APK")
                    }
                }
            )
        }
    ) { innerPadding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
        ) {
            if (state.isBusy) {
                LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
            }
            if (buildFailure != null && buildFailure.operation == BuildOperationType.WORKSPACE_BUILD) {
                BuildErrorBannerCard(
                    failure = buildFailure,
                    onFixWithAi = onFixWithAi,
                    onDismiss = onDismissBuildFailure,
                    modifier = Modifier.padding(horizontal = 12.dp, vertical = 8.dp)
                )
            }
            TabRow(selectedTabIndex = selectedTab) {
                tabs.forEachIndexed { idx, title ->
                    Tab(
                        selected = selectedTab == idx,
                        onClick = { selectedTab = idx },
                        text = { Text(title, maxLines = 1, overflow = TextOverflow.Ellipsis) },
                        modifier = Modifier.testTag("workspace_tab_$idx")
                    )
                }
            }

            when (selectedTab) {
                0 -> OverviewTab(
                    state = state,
                    settings = settings,
                    onRunAiCommand = onRunAiCommand,
                    onOpenAiSettings = onOpenAiSettings,
                    onOpenManifestXml = { onOpenTextFile("AndroidManifest.xml") },
                    onBuildApk = onBuildApk,
                    onShareBuiltApk = { state.lastBuiltApk?.let { shareExportedFile(context, it) } }
                )
                1 -> FilesTab(
                    state = state,
                    onNavigatePath = onNavigatePath,
                    onNavigateUp = { onNavigateUp() },
                    onOpenTextFile = onOpenTextFile,
                    onRequestReplace = { rel ->
                        replaceTargetRelPath = rel
                        replaceFileLauncher.launch(arrayOf("*/*"))
                    },
                    onDeleteEntry = onDeleteEntry
                )
                2 -> WorkspaceSmaliJavaTab(
                    state = state,
                    editorFontSizeSp = settings.editorFontSizeSp,
                    lineWrap = settings.lineWrap,
                    currentDir = smaliCurrentDir,
                    onNavigateDir = { smaliCurrentDir = it },
                    onDecompileAllDex = onDecompileAllDexToSmali,
                    onCompileSmaliToDex = onCompileSmaliToDex,
                    onSelectDex = onSelectDexForDecompile,
                    onInspectClass = onInspectDecompileClass,
                    onEditClassSmali = onEditClassSmali,
                    onOpenDiskFolder = { folderName ->
                        onNavigatePath(folderName)
                        selectedTab = 1
                    },
                    onCloseClassPreview = onCloseClassPreview
                )
                3 -> WorkspaceArscTab(
                    state = state,
                    onSaveStrings = onSaveArscStrings
                )
                4 -> AssetsMediaTab(
                    projectDir = File(project.rootDir, "files"),
                    imageEntries = state.imageEntries,
                    audioEntries = state.audioEntries,
                    onReplaceAsset = { rel ->
                        replaceTargetRelPath = rel
                        replaceFileLauncher.launch(arrayOf("*/*"))
                    }
                )
            }
        }
    }

    if (showRebuildConfirm) {
        var rebuildDex by remember { mutableStateOf(state.smaliFolders.isNotEmpty()) }
        var rebuildRes by remember { mutableStateOf(true) }
        var autoSign by remember { mutableStateOf(settings.autoSignOnBuild) }
        AlertDialog(
            onDismissRequest = { showRebuildConfirm = false },
            title = { Text("Konfirmasi Rebuild APK") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(4.dp)) {
                    Text("Periksa opsi perakitan ulang sebelum membangun APK:", style = MaterialTheme.typography.bodySmall)
                    Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.clickable { rebuildDex = !rebuildDex }) {
                        Checkbox(checked = rebuildDex, onCheckedChange = { rebuildDex = it })
                        Text("Kompilasi ulang DEX (${state.dexEntries.size} dex)", style = MaterialTheme.typography.bodyMedium)
                    }
                    Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.clickable { rebuildRes = !rebuildRes }) {
                        Checkbox(checked = rebuildRes, onCheckedChange = { rebuildRes = it })
                        Text("Kemas resource & manifest", style = MaterialTheme.typography.bodyMedium)
                    }
                    Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.clickable { autoSign = !autoSign }) {
                        Checkbox(checked = autoSign, onCheckedChange = { autoSign = it })
                        Text("Auto-Sign output APK", style = MaterialTheme.typography.bodyMedium)
                    }
                }
            },
            confirmButton = {
                Button(onClick = {
                    showRebuildConfirm = false
                    if (rebuildDex && state.smaliFolders.isNotEmpty()) onCompileSmaliToDex()
                    onBuildApk()
                }) { Text("Build Sekarang") }
            },
            dismissButton = {
                TextButton(onClick = { showRebuildConfirm = false }) { Text("Batal") }
            }
        )
    }
}

@Composable
private fun OverviewTab(
    state: WorkspaceUiState,
    settings: EditorSettings,
    onRunAiCommand: (String) -> Unit,
    onOpenAiSettings: () -> Unit,
    onOpenManifestXml: () -> Unit,
    onBuildApk: () -> Unit,
    onShareBuiltApk: () -> Unit
) {
    val summary = state.manifestResult?.summary
    val scroll = rememberScrollState()
    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(scroll)
            .padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp)
    ) {
        AiCommandPromptCard(
            activeModel = settings.geminiModel,
            hasApiKey = settings.geminiApiKey.isNotBlank(),
            onRunCommand = onRunAiCommand,
            onOpenSettings = onOpenAiSettings
        )

        Row(horizontalArrangement = Arrangement.spacedBy(10.dp), modifier = Modifier.fillMaxWidth()) {
            StatBadge(
                label = "Version",
                value = "${summary?.versionName?.ifBlank { "-" } ?: "-"} (${summary?.versionCode?.ifBlank { "-" } ?: "-"})",
                modifier = Modifier.weight(1f)
            )
            StatBadge(
                label = "SDK",
                value = "min ${summary?.minSdkVersion?.ifBlank { "?" } ?: "?"} / target ${summary?.targetSdkVersion?.ifBlank { "?" } ?: "?"}",
                accent = MaterialTheme.colorScheme.secondary,
                modifier = Modifier.weight(1f)
            )
        }

        Row(horizontalArrangement = Arrangement.spacedBy(10.dp), modifier = Modifier.fillMaxWidth()) {
            StatBadge(
                label = "DEX Files",
                value = state.dexEntries.size.toString(),
                accent = MaterialTheme.colorScheme.tertiary,
                modifier = Modifier.weight(1f)
            )
            StatBadge(
                label = "Images / Audio",
                value = "${state.imageEntries.size} / ${state.audioEntries.size}",
                modifier = Modifier.weight(1f)
            )
        }

        Row(horizontalArrangement = Arrangement.spacedBy(10.dp), modifier = Modifier.fillMaxWidth()) {
            Button(
                onClick = onBuildApk,
                modifier = Modifier.weight(1f).testTag("overview_build_button")
            ) {
                Icon(Icons.Default.Build, contentDescription = null, modifier = Modifier.size(18.dp))
                Spacer(Modifier.width(6.dp))
                Text("Build & Sign APK")
            }
            OutlinedButton(
                onClick = onOpenManifestXml,
                modifier = Modifier.weight(1f).testTag("overview_manifest_button")
            ) {
                Icon(Icons.Default.Code, contentDescription = null, modifier = Modifier.size(18.dp))
                Spacer(Modifier.width(6.dp))
                Text("Manifest XML")
            }
        }

        if (state.lastBuiltApk != null) {
            Card(
                colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.primaryContainer),
                shape = RoundedCornerShape(16.dp)
            ) {
                Row(
                    modifier = Modifier.fillMaxWidth().padding(14.dp),
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.SpaceBetween
                ) {
                    Column(modifier = Modifier.weight(1f)) {
                        Text("Built APK Ready", style = MaterialTheme.typography.titleMedium)
                        Text(
                            text = "${state.lastBuiltApk.name} (${ApkWorkspaceEngine.formatBytes(state.lastBuiltApk.length())})",
                            style = MaterialTheme.typography.bodySmall
                        )
                    }
                    Button(onClick = onShareBuiltApk) {
                        Icon(Icons.Default.Share, contentDescription = null, modifier = Modifier.size(16.dp))
                        Spacer(Modifier.width(4.dp))
                        Text("Export")
                    }
                }
            }
        }

        if (summary != null) {
            ComponentSectionCard("Permissions (${summary.permissions.size})", summary.permissions)
            ComponentSectionCard("Activities (${summary.activities.size})", summary.activities)
            ComponentSectionCard("Services (${summary.services.size})", summary.services)
            ComponentSectionCard("Receivers (${summary.receivers.size})", summary.receivers)
        }
    }
}

@Composable
private fun ComponentSectionCard(title: String, items: List<String>) {
    Card(
        shape = RoundedCornerShape(16.dp),
        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.65f)),
        border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
    ) {
        Column(modifier = Modifier.fillMaxWidth().padding(14.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
            Text(title, style = MaterialTheme.typography.titleMedium)
            if (items.isEmpty()) {
                Text("None declared", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            } else {
                items.take(25).forEach { item ->
                    Text(
                        text = item,
                        fontFamily = JetBrainsMonoFamily,
                        fontSize = 11.sp,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                        maxLines = 1,
                        overflow = TextOverflow.Ellipsis
                    )
                }
                if (items.size > 25) {
                    Text("+ ${items.size - 25} more...", style = MaterialTheme.typography.labelMedium)
                }
            }
        }
    }
}

@Composable
private fun FilesTab(
    state: WorkspaceUiState,
    onNavigatePath: (String) -> Unit,
    onNavigateUp: () -> Unit,
    onOpenTextFile: (String) -> Unit,
    onRequestReplace: (String) -> Unit,
    onDeleteEntry: (String) -> Unit
) {
    var search by remember { mutableStateOf("") }
    val filtered = remember(state.entries, search) {
        if (search.isBlank()) state.entries
        else state.entries.filter { it.name.contains(search, ignoreCase = true) }
    }

    Column(modifier = Modifier.fillMaxSize().padding(12.dp)) {
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            if (state.currentPath.isNotEmpty()) {
                OutlinedButton(onClick = onNavigateUp) {
                    Text("Up")
                }
            }
            Text(
                text = "/${state.currentPath}",
                fontFamily = JetBrainsMonoFamily,
                fontSize = 12.sp,
                color = MaterialTheme.colorScheme.primary,
                maxLines = 1,
                overflow = TextOverflow.Ellipsis,
                modifier = Modifier.weight(1f)
            )
        }
        Spacer(Modifier.height(8.dp))
        SearchField(
            query = search,
            onQueryChange = { search = it },
            placeholder = "Filter current directory"
        )
        Spacer(Modifier.height(8.dp))

        LazyColumn(
            verticalArrangement = Arrangement.spacedBy(8.dp),
            contentPadding = PaddingValues(bottom = 24.dp)
        ) {
            items(filtered, key = { it.path }) { item ->
                Surface(
                    shape = RoundedCornerShape(14.dp),
                    color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f),
                    border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                    modifier = Modifier
                        .fillMaxWidth()
                        .clip(RoundedCornerShape(14.dp))
                        .clickable {
                            if (item.isDirectory) onNavigatePath(item.path)
                            else onOpenTextFile(item.path)
                        }
                ) {
                    Row(
                        modifier = Modifier.padding(horizontal = 12.dp, vertical = 10.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Icon(
                            imageVector = if (item.isDirectory) Icons.Default.Folder else Icons.AutoMirrored.Filled.InsertDriveFile,
                            contentDescription = null,
                            tint = if (item.isDirectory) MaterialTheme.colorScheme.tertiary else MaterialTheme.colorScheme.primary,
                            modifier = Modifier.size(22.dp)
                        )
                        Spacer(Modifier.width(10.dp))
                        Column(modifier = Modifier.weight(1f)) {
                            Text(item.name, style = MaterialTheme.typography.titleSmall, maxLines = 1, overflow = TextOverflow.Ellipsis)
                            Text(
                                text = if (item.isDirectory) "${item.sizeBytes} item(s)" else ApkWorkspaceEngine.formatBytes(item.sizeBytes),
                                style = MaterialTheme.typography.labelMedium,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                        if (!item.isDirectory) {
                            IconButton(onClick = { onRequestReplace(item.path) }) {
                                Icon(Icons.Default.SwapHoriz, contentDescription = "Replace file", modifier = Modifier.size(20.dp))
                            }
                        }
                        IconButton(onClick = { onDeleteEntry(item.path) }) {
                            Icon(
                                Icons.Default.Delete,
                                contentDescription = stringResource(R.string.cd_delete),
                                tint = MaterialTheme.colorScheme.error,
                                modifier = Modifier.size(20.dp)
                            )
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun WorkspaceArscTab(
    state: WorkspaceUiState,
    onSaveStrings: (Map<Int, String>) -> Unit
) {
    val arsc = state.arscResult
    if (arsc == null) {
        Box(Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
            Text("No resources.arsc table parsed in this APK.")
        }
        return
    }
    var query by remember { mutableStateOf("") }
    val pendingEdits = remember(arsc) { mutableStateMapOf<Int, String>() }
    var editingEntry by remember { mutableStateOf<Pair<Int, String>?>(null) }

    val filtered = remember(arsc, query) {
        val list = if (query.isBlank()) arsc.globalStrings
        else arsc.globalStrings.filter { it.value.contains(query, ignoreCase = true) }
        list.take(300)
    }

    Column(modifier = Modifier.fillMaxSize().padding(12.dp)) {
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(8.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            SearchField(
                query = query,
                onQueryChange = { query = it },
                placeholder = "Search ${arsc.globalStrings.size} ARSC strings",
                modifier = Modifier.weight(1f)
            )
            if (pendingEdits.isNotEmpty()) {
                Button(onClick = {
                    onSaveStrings(pendingEdits.toMap())
                    pendingEdits.clear()
                }) {
                    Text("Apply (${pendingEdits.size})")
                }
            }
        }
        Spacer(Modifier.height(8.dp))

        LazyColumn(
            verticalArrangement = Arrangement.spacedBy(8.dp),
            contentPadding = PaddingValues(bottom = 24.dp)
        ) {
            items(filtered, key = { it.index }) { entry ->
                val currentVal = pendingEdits[entry.index] ?: entry.value
                val modified = pendingEdits.containsKey(entry.index)
                Surface(
                    shape = RoundedCornerShape(12.dp),
                    color = if (modified) MaterialTheme.colorScheme.primaryContainer.copy(alpha = 0.45f)
                    else MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.55f),
                    border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                    modifier = Modifier
                        .fillMaxWidth()
                        .clip(RoundedCornerShape(12.dp))
                        .clickable { editingEntry = entry.index to currentVal }
                ) {
                    Row(
                        modifier = Modifier.padding(12.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Text(
                            text = "#${entry.index}",
                            fontFamily = JetBrainsMonoFamily,
                            fontSize = 11.sp,
                            color = MaterialTheme.colorScheme.primary,
                            modifier = Modifier.width(56.dp)
                        )
                        Text(
                            text = currentVal.ifEmpty { "<empty>" },
                            style = MaterialTheme.typography.bodyMedium,
                            maxLines = 2,
                            overflow = TextOverflow.Ellipsis,
                            modifier = Modifier.weight(1f)
                        )
                        Icon(Icons.Default.Edit, contentDescription = "Edit string", modifier = Modifier.size(18.dp))
                    }
                }
            }
        }
    }

    editingEntry?.let { (idx, initial) ->
        var text by remember(idx) { mutableStateOf(initial) }
        AlertDialog(
            onDismissRequest = { editingEntry = null },
            title = { Text("Edit String #$idx") },
            text = {
                OutlinedTextField(
                    value = text,
                    onValueChange = { text = it },
                    modifier = Modifier.fillMaxWidth()
                )
            },
            confirmButton = {
                Button(onClick = {
                    pendingEdits[idx] = text
                    editingEntry = null
                }) {
                    Text("Stage Edit")
                }
            },
            dismissButton = {
                TextButton(onClick = { editingEntry = null }) { Text("Cancel") }
            }
        )
    }
}

@Composable
private fun AssetsMediaTab(
    projectDir: File,
    imageEntries: List<String>,
    audioEntries: List<String>,
    onReplaceAsset: (String) -> Unit
) {
    val context = LocalContext.current
    var showAudio by remember { mutableStateOf(false) }
    val itemsList = if (showAudio) audioEntries else imageEntries

    Column(modifier = Modifier.fillMaxSize().padding(12.dp)) {
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            OutlinedButton(onClick = { showAudio = false }) {
                Icon(Icons.Default.Image, contentDescription = null, modifier = Modifier.size(16.dp))
                Spacer(Modifier.width(6.dp))
                Text("Images (${imageEntries.size})")
            }
            OutlinedButton(onClick = { showAudio = true }) {
                Icon(Icons.Default.AudioFile, contentDescription = null, modifier = Modifier.size(16.dp))
                Spacer(Modifier.width(6.dp))
                Text("Audio (${audioEntries.size})")
            }
        }
        Spacer(Modifier.height(10.dp))

        LazyColumn(
            verticalArrangement = Arrangement.spacedBy(8.dp),
            contentPadding = PaddingValues(bottom = 24.dp)
        ) {
            items(itemsList.take(250), key = { it }) { rel ->
                val file = File(projectDir, rel)
                val bmp = remember(rel) {
                    if (!showAudio) runCatching { BitmapFactory.decodeFile(file.absolutePath)?.asImageBitmap() }.getOrNull()
                    else null
                }
                Surface(
                    shape = RoundedCornerShape(14.dp),
                    color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f),
                    border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
                ) {
                    Row(
                        modifier = Modifier.fillMaxWidth().padding(10.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        if (bmp != null) {
                            Image(
                                bitmap = bmp,
                                contentDescription = rel,
                                modifier = Modifier.size(44.dp).clip(RoundedCornerShape(8.dp))
                            )
                        } else {
                            Icon(
                                imageVector = if (showAudio) Icons.Default.AudioFile else Icons.Default.Image,
                                contentDescription = null,
                                modifier = Modifier.size(36.dp)
                            )
                        }
                        Spacer(Modifier.width(12.dp))
                        Column(modifier = Modifier.weight(1f)) {
                            Text(rel.substringAfterLast('/'), style = MaterialTheme.typography.titleSmall, maxLines = 1, overflow = TextOverflow.Ellipsis)
                            Text(
                                text = "$rel • ${ApkWorkspaceEngine.formatBytes(file.length())}",
                                style = MaterialTheme.typography.labelSmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis
                            )
                        }
                        IconButton(onClick = { copyToClipboard(context, "asset path", rel) }) {
                            Icon(Icons.Default.ContentCopy, contentDescription = stringResource(R.string.cd_copy), modifier = Modifier.size(18.dp))
                        }
                        IconButton(onClick = { onReplaceAsset(rel) }) {
                            Icon(Icons.Default.SwapHoriz, contentDescription = "Replace asset", modifier = Modifier.size(20.dp))
                        }
                    }
                }
            }
        }
    }
}
