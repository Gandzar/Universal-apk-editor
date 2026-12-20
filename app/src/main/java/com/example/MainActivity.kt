package com.example

import android.app.Activity
import android.content.Intent
import android.os.Bundle
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawing
import androidx.compose.foundation.layout.widthIn
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Build
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material.icons.filled.Workspaces
import androidx.compose.material.icons.outlined.Build
import androidx.compose.material.icons.outlined.Settings
import androidx.compose.material.icons.outlined.Workspaces
import androidx.compose.material3.Icon
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.NavigationRail
import androidx.compose.material3.NavigationRailItem
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.navigation.NavGraph.Companion.findStartDestination
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.navigation.compose.rememberNavController
import com.example.data.PatchTemplate
import com.example.engine.AiCrashTracker
import com.example.engine.AiToolTarget
import com.example.engine.VoiceNavTarget
import com.example.ui.ApkEditorViewModel
import com.example.ui.components.AiAutoFixDialog
import com.example.ui.components.AiFeaturePlanDialog
import com.example.ui.components.AiToolAssistantDialog
import com.example.ui.screens.AboutModScreen
import com.example.ui.screens.AiChatScreen
import com.example.ui.screens.AiCodeDoctorScreen
import com.example.ui.screens.AiHubScreen
import com.example.ui.screens.AiProjectStudioScreen
import com.example.ui.screens.AiSearchScreen
import com.example.ui.screens.ApkWorkspaceScreen
import com.example.ui.screens.ArscEditorScreen
import com.example.ui.screens.AxmlViewerScreen
import com.example.ui.screens.ChangelogsScreen
import com.example.ui.screens.ColorConverterScreen
import com.example.ui.screens.CommonEditScreen
import com.example.ui.screens.DexToolsScreen
import com.example.ui.screens.HelpScreen
import com.example.ui.screens.HomeScreen
import com.example.ui.screens.InstalledAppsScreen
import com.example.ui.screens.PatchTemplatesScreen
import com.example.ui.screens.PermissionsInfoScreen
import com.example.ui.screens.ProjectHistoryScreen
import com.example.ui.screens.ProjectsScreen
import com.example.ui.screens.PromptLibraryScreen
import com.example.ui.screens.Routes
import com.example.ui.screens.SettingsScreen
import com.example.ui.screens.SignVerifyScreen
import com.example.ui.screens.SoEditorScreen
import com.example.ui.screens.SplitConverterScreen
import com.example.ui.screens.SqliteEditorScreen
import com.example.ui.theme.ApkEditorTheme

class MainActivity : ComponentActivity() {
    private var incomingTextExtra by mutableStateOf<Pair<Int, String>?>(null)

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        AiCrashTracker.install(this)
        handleIncomingIntent(intent)
        setContent {
            ApkEditorApp(
                incomingAiTrigger = incomingTextExtra,
                onConsumeIncomingAiTrigger = { incomingTextExtra = null }
            )
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        handleIncomingIntent(intent)
    }

    private fun handleIncomingIntent(i: Intent?) {
        if (i == null) return
        when (i.action) {
            Intent.ACTION_SEND -> {
                val txt = i.getStringExtra(Intent.EXTRA_TEXT)?.trim().orEmpty()
                if (txt.isNotEmpty()) incomingTextExtra = 1 to txt
            }
            Intent.ACTION_PROCESS_TEXT -> {
                val txt = i.getCharSequenceExtra(Intent.EXTRA_PROCESS_TEXT)?.toString()?.trim().orEmpty()
                if (txt.isNotEmpty()) {
                    val low = txt.lowercase()
                    val isErr = low.contains("error") || low.contains("exception") || low.contains("failed") || low.contains("\tat ")
                    incomingTextExtra = (if (isErr) 1 else 2) to txt
                }
            }
        }
    }
}

private data class TopNavItem(
    val route: String,
    val labelRes: Int,
    val selectedIcon: ImageVector,
    val unselectedIcon: ImageVector
)

@Composable
fun ApkEditorApp(
    viewModel: ApkEditorViewModel = viewModel(),
    incomingAiTrigger: Pair<Int, String>? = null,
    onConsumeIncomingAiTrigger: () -> Unit = {}
) {
    val settings by viewModel.settings.collectAsStateWithLifecycle()
    val installedApps by viewModel.installedApps.collectAsStateWithLifecycle()
    val isLoadingApps by viewModel.isLoadingApps.collectAsStateWithLifecycle()
    val projects by viewModel.projects.collectAsStateWithLifecycle()
    val workspace by viewModel.workspace.collectAsStateWithLifecycle()
    val tools by viewModel.tools.collectAsStateWithLifecycle()
    val cacheSize by viewModel.cacheSizeText.collectAsStateWithLifecycle()
    val lastBuildFailure by viewModel.lastBuildFailure.collectAsStateWithLifecycle()
    val aiAutoFixState by viewModel.aiAutoFixState.collectAsStateWithLifecycle()
    val geminiTestStatus by viewModel.geminiTestStatus.collectAsStateWithLifecycle()
    val aiSyncStatus by viewModel.aiSyncStatus.collectAsStateWithLifecycle()
    val aiFeaturePlanState by viewModel.aiFeaturePlanState.collectAsStateWithLifecycle()
    val aiToolAssistState by viewModel.aiToolAssistState.collectAsStateWithLifecycle()
    val aiChatState by viewModel.aiChatState.collectAsStateWithLifecycle()
    val hybridStudioState by viewModel.hybridStudioState.collectAsStateWithLifecycle()
    val aiSearchState by viewModel.aiSearchState.collectAsStateWithLifecycle()
    val codeDoctorState by viewModel.codeDoctorState.collectAsStateWithLifecycle()
    val projectHistoryState by viewModel.projectHistoryState.collectAsStateWithLifecycle()

    val navController = rememberNavController()
    val navBackStackEntry by navController.currentBackStackEntryAsState()
    val currentRoute = navBackStackEntry?.destination?.route ?: Routes.HOME
    val context = LocalContext.current

    LaunchedEffect(incomingAiTrigger) {
        if (incomingAiTrigger != null) {
            viewModel.hybrid.prefillHybridStudio(mode = incomingAiTrigger.first, prompt = incomingAiTrigger.second)
            navController.navigate(Routes.AI_PROJECT_STUDIO)
            onConsumeIncomingAiTrigger()
        }
    }

    val apkPickerLauncher = rememberLauncherForActivityResult(
        contract = ActivityResultContracts.OpenDocument()
    ) { uri ->
        if (uri != null) {
            viewModel.openApkFromUri(uri) {
                navController.navigate(Routes.WORKSPACE)
            }
        }
    }

    val topDestinations = listOf(
        TopNavItem(Routes.HOME, R.string.nav_tools, Icons.Filled.Build, Icons.Outlined.Build),
        TopNavItem(Routes.PROJECTS, R.string.nav_projects, Icons.Filled.Workspaces, Icons.Outlined.Workspaces),
        TopNavItem(Routes.SETTINGS, R.string.nav_settings, Icons.Filled.Settings, Icons.Outlined.Settings)
    )
    val showTopChrome = currentRoute in topDestinations.map { it.route }

    ApkEditorTheme(themeMode = settings.themeMode) {
        BoxWithConstraints(modifier = Modifier.fillMaxSize()) {
            val useRail = maxWidth >= 640.dp

            Scaffold(
                contentWindowInsets = WindowInsets.safeDrawing,
                bottomBar = {
                    if (showTopChrome && !useRail) {
                        NavigationBar {
                            topDestinations.forEach { dest ->
                                val selected = currentRoute == dest.route
                                NavigationBarItem(
                                    selected = selected,
                                    onClick = {
                                        navController.navigate(dest.route) {
                                            popUpTo(navController.graph.findStartDestination().id) {
                                                saveState = true
                                            }
                                            launchSingleTop = true
                                            restoreState = true
                                        }
                                    },
                                    icon = {
                                        Icon(
                                            imageVector = if (selected) dest.selectedIcon else dest.unselectedIcon,
                                            contentDescription = stringResource(dest.labelRes)
                                        )
                                    },
                                    label = { Text(stringResource(dest.labelRes)) },
                                    modifier = Modifier.testTag("bottom_nav_${dest.route}")
                                )
                            }
                        }
                    }
                }
            ) { innerPadding ->
                Row(
                    modifier = Modifier
                        .fillMaxSize()
                        .padding(innerPadding)
                ) {
                    if (showTopChrome && useRail) {
                        NavigationRail {
                            topDestinations.forEach { dest ->
                                val selected = currentRoute == dest.route
                                NavigationRailItem(
                                    selected = selected,
                                    onClick = {
                                        navController.navigate(dest.route) {
                                            popUpTo(navController.graph.findStartDestination().id) {
                                                saveState = true
                                            }
                                            launchSingleTop = true
                                            restoreState = true
                                        }
                                    },
                                    icon = {
                                        Icon(
                                            imageVector = if (selected) dest.selectedIcon else dest.unselectedIcon,
                                            contentDescription = stringResource(dest.labelRes)
                                        )
                                    },
                                    label = { Text(stringResource(dest.labelRes)) }
                                )
                            }
                        }
                    }

                    Box(
                        modifier = Modifier.fillMaxSize(),
                        contentAlignment = Alignment.TopCenter
                    ) {
                        NavHost(
                            navController = navController,
                            startDestination = Routes.HOME,
                            modifier = Modifier
                                .fillMaxSize()
                                .widthIn(max = 960.dp)
                        ) {
                            composable(Routes.HOME) {
                                HomeScreen(
                                    settings = settings,
                                    projectCount = projects.size,
                                    onPickApk = { apkPickerLauncher.launch(arrayOf("*/*")) },
                                    onInspectSelfApk = {
                                        viewModel.openSelfApk {
                                            navController.navigate(Routes.WORKSPACE)
                                        }
                                    },
                                    onRunGlobalAiCommand = { prompt ->
                                        if (workspace.activeProject != null) {
                                            viewModel.requestApkFeaturePlan(prompt)
                                            navController.navigate(Routes.WORKSPACE)
                                        } else {
                                            Toast.makeText(
                                                context,
                                                "Buka proyek APK terlebih dahulu agar AI dapat menjalankan: $prompt",
                                                Toast.LENGTH_LONG
                                            ).show()
                                            apkPickerLauncher.launch(arrayOf("*/*"))
                                        }
                                    },
                                    onDismissHomeDialogForever = { viewModel.setShowHomeDialog(false) },
                                    onExitApp = { (context as? Activity)?.finish() },
                                    onNavigate = { route ->
                                        if (route == Routes.PROJECTS || route == Routes.SETTINGS) {
                                            navController.navigate(route) {
                                                popUpTo(navController.graph.findStartDestination().id) {
                                                    saveState = true
                                                }
                                                launchSingleTop = true
                                                restoreState = true
                                            }
                                        } else {
                                            navController.navigate(route)
                                        }
                                    }
                                )
                            }

                            composable(Routes.INSTALLED_APPS) {
                                InstalledAppsScreen(
                                    apps = installedApps,
                                    isLoading = isLoadingApps,
                                    onLoadApps = viewModel::loadInstalledApps,
                                    onOpenApkFile = { file, title ->
                                        viewModel.openApkFromFile(file, title) {
                                            viewModel.requestWorkspaceTab(0)
                                            navController.navigate(Routes.WORKSPACE)
                                        }
                                    },
                                    onOpenSimpleEdit = { file, title ->
                                        viewModel.openApkFromFile(file, title) {
                                            viewModel.requestWorkspaceTab(4)
                                            navController.navigate(Routes.WORKSPACE)
                                        }
                                    },
                                    onOpenCommonEdit = { file, title ->
                                        viewModel.openApkFromFile(file, title) {
                                            navController.navigate(Routes.COMMON_EDIT)
                                        }
                                    },
                                    onOpenResEncryption = { file, title ->
                                        viewModel.openApkFromFile(file, title) {
                                            viewModel.requestWorkspaceTab(3)
                                            navController.navigate(Routes.WORKSPACE)
                                        }
                                    },
                                    onOpenObfuscateString = { file, _ ->
                                        viewModel.inspectDexFromApkFile(file) {
                                            navController.navigate(Routes.DEX_TOOLS)
                                        }
                                    },
                                    onOpenGetSignature = { file ->
                                        viewModel.inspectApkSignatureFile(file) {
                                            navController.navigate(Routes.SIGN_VERIFY)
                                        }
                                    },
                                    onOpenXmlEdit = { file, title ->
                                        viewModel.openApkFromFile(file, title) {
                                            viewModel.requestWorkspaceTab(1)
                                            viewModel.openWorkspaceTextFile("AndroidManifest.xml")
                                            navController.navigate(Routes.WORKSPACE)
                                        }
                                    },
                                    onBack = { navController.popBackStack() }
                                )
                            }

                            composable(Routes.PROJECTS) {
                                ProjectsScreen(
                                    projects = projects,
                                    onOpenProject = { prj ->
                                        viewModel.loadProjectIntoWorkspace(prj)
                                        navController.navigate(Routes.WORKSPACE)
                                    },
                                    onDeleteProject = viewModel::deleteProject,
                                    onPickNewApk = { apkPickerLauncher.launch(arrayOf("*/*")) }
                                )
                            }

                            composable(Routes.WORKSPACE) {
                                ApkWorkspaceScreen(
                                    state = workspace,
                                    settings = settings,
                                    buildFailure = lastBuildFailure,
                                    onNavigatePath = viewModel::navigateWorkspacePath,
                                    onNavigateUp = viewModel::navigateWorkspaceUp,
                                    onOpenTextFile = viewModel::openWorkspaceTextFile,
                                    onCloseTextFile = viewModel::closeWorkspaceEditor,
                                    onSaveTextFile = viewModel::saveWorkspaceTextFile,
                                    onReplaceFile = viewModel::replaceWorkspaceFileFromUri,
                                    onDeleteEntry = viewModel::deleteWorkspaceEntry,
                                    onSaveArscStrings = viewModel::updateProjectArscStrings,
                                    onBuildApk = viewModel::buildActiveProjectApk,
                                    onFixWithAi = viewModel::requestAiAutoFix,
                                    onDismissBuildFailure = viewModel::dismissBuildFailure,
                                    onRunAiCommand = viewModel::requestApkFeaturePlan,
                                    onOpenAiSettings = {
                                        navController.navigate(Routes.SETTINGS) {
                                            popUpTo(navController.graph.findStartDestination().id) {
                                                saveState = true
                                            }
                                            launchSingleTop = true
                                            restoreState = true
                                        }
                                    },
                                    onOpenFileAiAssistant = {
                                        viewModel.openToolAssistant(AiToolTarget.WORKSPACE_FILE)
                                    },
                                    onDecompileAllDexToSmali = viewModel::decompileWorkspaceAllDexToSmali,
                                    onCompileSmaliToDex = viewModel::compileWorkspaceSmaliToDex,
                                    onSelectDexForDecompile = viewModel::selectWorkspaceDexForDecompile,
                                    onInspectDecompileClass = viewModel::decompileWorkspaceClass,
                                    onEditClassSmali = viewModel::openOrCreateWorkspaceSmaliForClass,
                                    onCloseClassPreview = viewModel::closeWorkspaceClassPreview,
                                    onDecompileOpenSmaliToJava = viewModel::decompileOpenSmaliFileToJava,
                                    onClearOpenFileJavaPreview = viewModel::clearOpenFileJavaPreview,
                                    onUndoProject = viewModel::undoWorkspaceProject,
                                    onRedoProject = viewModel::redoWorkspaceProject,
                                    onOpenHistory = {
                                        viewModel.hybrid.refreshProjectHistory()
                                        navController.navigate(Routes.PROJECT_HISTORY)
                                    },
                                    onOpenProjectAiStudio = { navController.navigate(Routes.AI_PROJECT_STUDIO) },
                                    onOpenCodeDoctorForFile = { rel, txt ->
                                        viewModel.hybrid.loadCodeDoctorFile(rel, txt)
                                        navController.navigate(Routes.AI_CODE_DOCTOR)
                                    },
                                    onConsumeRequestedTab = { viewModel.requestWorkspaceTab(null) },
                                    onClearStatus = viewModel::clearWorkspaceStatus,
                                    onBack = { navController.popBackStack() }
                                )
                            }

                            composable(Routes.SIGN_VERIFY) {
                                SignVerifyScreen(
                                    state = tools,
                                    buildFailure = lastBuildFailure,
                                    onPickApkUri = viewModel::inspectApkSignatureUri,
                                    onSignApk = viewModel::signSelectedApk,
                                    onFixWithAi = viewModel::requestAiAutoFix,
                                    onDismissBuildFailure = viewModel::dismissBuildFailure,
                                    onOpenAiAssistant = {
                                        viewModel.openToolAssistant(AiToolTarget.SIGN_VERIFY)
                                    },
                                    onBack = {
                                        viewModel.clearToolsError()
                                        navController.popBackStack()
                                    }
                                )
                            }

                            composable(Routes.ARSC_EDITOR) {
                                ArscEditorScreen(
                                    state = tools,
                                    onLoadUri = viewModel::loadArscUri,
                                    onEditString = viewModel::updateArscStringEdit,
                                    onSaveArsc = viewModel::saveEditedArsc,
                                    onOpenAiAssistant = {
                                        viewModel.openToolAssistant(AiToolTarget.ARSC_EDITOR)
                                    },
                                    onBack = {
                                        viewModel.clearToolsError()
                                        navController.popBackStack()
                                    }
                                )
                            }

                            composable(Routes.AXML_VIEWER) {
                                AxmlViewerScreen(
                                    state = tools,
                                    onLoadUri = viewModel::loadAxmlUri,
                                    onOpenAiAssistant = {
                                        viewModel.openToolAssistant(AiToolTarget.AXML_VIEWER)
                                    },
                                    onBack = {
                                        viewModel.clearToolsError()
                                        navController.popBackStack()
                                    }
                                )
                            }

                            composable(Routes.SPLIT_CONVERTER) {
                                SplitConverterScreen(
                                    state = tools,
                                    buildFailure = lastBuildFailure,
                                    onLoadBundleUri = viewModel::loadSplitBundleUri,
                                    onTogglePart = viewModel::toggleSplitPart,
                                    onMerge = viewModel::mergeSplitBundle,
                                    onFixWithAi = viewModel::requestAiAutoFix,
                                    onDismissBuildFailure = viewModel::dismissBuildFailure,
                                    onBack = {
                                        viewModel.clearToolsError()
                                        navController.popBackStack()
                                    }
                                )
                            }

                            composable(Routes.SO_EDITOR) {
                                SoEditorScreen(
                                    state = tools,
                                    onLoadUri = viewModel::loadSoUri,
                                    onPatchString = viewModel::patchSoString,
                                    onOpenAiAssistant = {
                                        viewModel.openToolAssistant(AiToolTarget.SO_EDITOR)
                                    },
                                    onBack = {
                                        viewModel.clearToolsError()
                                        navController.popBackStack()
                                    }
                                )
                            }

                            composable(Routes.DEX_TOOLS) {
                                DexToolsScreen(
                                    state = tools,
                                    onLoadUri = viewModel::loadDexUri,
                                    onDecompileClass = viewModel::decompileToolsDexClass,
                                    onCloseClassPreview = viewModel::clearToolsDexClassSelection,
                                    onOpenAiAssistant = {
                                        viewModel.openToolAssistant(AiToolTarget.DEX_TOOLS)
                                    },
                                    onBack = {
                                        viewModel.clearToolsError()
                                        navController.popBackStack()
                                    }
                                )
                            }

                            composable(Routes.SQLITE_EDITOR) {
                                SqliteEditorScreen(
                                    state = tools,
                                    onLoadUri = viewModel::loadSqliteUri,
                                    onSelectTable = viewModel::selectSqliteTable,
                                    onRunSql = viewModel::runSqliteSql,
                                    onUpdateCell = viewModel::updateSqliteCell,
                                    onDeleteRow = viewModel::deleteSqliteRow,
                                    onOpenAiAssistant = {
                                        viewModel.openToolAssistant(AiToolTarget.SQLITE_EDITOR)
                                    },
                                    onBack = {
                                        viewModel.clearToolsError()
                                        navController.popBackStack()
                                    }
                                )
                            }

                            composable(Routes.COLOR_CONVERTER) {
                                ColorConverterScreen(
                                    aiSuggestedColorHex = tools.aiSuggestedColorHex,
                                    onConsumeAiColorHex = viewModel::consumeAiColorHex,
                                    onOpenAiAssistant = {
                                        viewModel.openToolAssistant(AiToolTarget.COLOR_CONVERTER)
                                    },
                                    onBack = { navController.popBackStack() }
                                )
                            }

                            composable(Routes.PATCH_TEMPLATES) {
                                PatchTemplatesScreen(
                                    templates = settings.templates,
                                    onSaveTemplate = viewModel::saveTemplate,
                                    onDeleteTemplate = viewModel::deleteTemplate,
                                    onOpenAiAssistant = {
                                        viewModel.openToolAssistant(AiToolTarget.PATCH_STUDIO)
                                    },
                                    onBack = { navController.popBackStack() }
                                )
                            }

                            composable(Routes.SETTINGS) {
                                SettingsScreen(
                                    settings = settings,
                                    cacheSizeText = cacheSize,
                                    geminiTestStatus = geminiTestStatus,
                                    aiSyncStatus = aiSyncStatus,
                                    onSetThemeMode = viewModel::setThemeMode,
                                    onSetHomeStyleDisplay = viewModel::setHomeStyleDisplay,
                                    onSetLauncherIconLabel = viewModel::setLauncherIconLabel,
                                    onSetPreferredLanguage = viewModel::setPreferredLanguage,
                                    onSetAppDisplay = viewModel::setAppDisplay,
                                    onSetListAnimation = viewModel::setListAnimation,
                                    onSetCustomHomeText = viewModel::setCustomHomeText,
                                    onSetAppListOrder = viewModel::setAppListOrder,
                                    onSetChangeWholeToast = viewModel::setChangeWholeToast,
                                    onSetShowEntireToast = viewModel::setShowEntireToast,
                                    onSetShowHomeDialog = viewModel::setShowHomeDialog,
                                    onSetShowUpdateDialog = viewModel::setShowUpdateDialog,
                                    onSetVibrationEnabled = viewModel::setVibrationEnabled,
                                    onSetAiEnabled = viewModel::setAiEnabled,
                                    onSetAiDefaultMode = viewModel::setAiDefaultMode,
                                    onSetAiResponseLanguage = viewModel::setAiResponseLanguage,
                                    onSetAiConfirmBeforeWrite = viewModel::setAiConfirmBeforeWrite,
                                    onSetUndoMaxSteps = viewModel::setUndoMaxSteps,
                                    onSetUndoMaxSizeMb = viewModel::setUndoMaxSizeMb,
                                    onSaveSlotConfig = viewModel::saveAiSlotConfig,
                                    onSaveSlotApiKey = viewModel::saveAiSlotApiKey,
                                    onTestSlotConnection = viewModel::testAiSlotConnection,
                                    onSyncSlotModels = viewModel::syncAiSlotModels,
                                    onSetFeatureModel = viewModel::setAiFeatureModel,
                                    onImportAiConfigJson = viewModel::importAiConfigJson,
                                    onSetExtractOnlySplits = viewModel::setExtractOnlySplits,
                                    onSetDexEncFlag = viewModel::setDexEncFlag,
                                    onToggleDexSkipSmali = viewModel::toggleDexSkipSmali,
                                    onSetDecodingMode = viewModel::setDecodingMode,
                                    onSetSmaliApiLevel = viewModel::setSmaliApiLevel,
                                    onSetDecodingDirectory = viewModel::setDecodingDirectory,
                                    onSetSignatureVersion = viewModel::setSignatureVersion,
                                    onSetSignApkWith = viewModel::setSignApkWith,
                                    onSetOutputApkName = viewModel::setOutputApkName,
                                    onSetCompressLibs = viewModel::setCompressNativeLibs,
                                    onSetAutoSign = viewModel::setAutoSignOnBuild,
                                    onSetRebuildConfirmation = viewModel::setRebuildConfirmation,
                                    onSetExternalEditor = viewModel::setExternalEditor,
                                    onSetFileRenameEnabled = viewModel::setFileRenameEnabled,
                                    onSetFontSize = viewModel::setEditorFontSize,
                                    onSetLineWrap = viewModel::setLineWrap,
                                    onSetShowLineNumbers = viewModel::setShowLineNumbers,
                                    onSetBigFileKb = viewModel::setBigFileThresholdKb,
                                    onSetShowSmali = viewModel::setShowSmaliTools,
                                    onSetConversionFlag = viewModel::setConversionFlag,
                                    onToggleToolHidden = viewModel::toggleToolHidden,
                                    onCleanCache = viewModel::cleanWorkspaceCache,
                                    onOpenPermissions = { navController.navigate(Routes.PERMISSIONS) },
                                    onOpenAbout = { navController.navigate(Routes.ABOUT_MOD) }
                                )
                            }

                            composable(Routes.HELP) {
                                HelpScreen(onBack = { navController.popBackStack() })
                            }

                            composable(Routes.CHANGELOGS) {
                                ChangelogsScreen(onBack = { navController.popBackStack() })
                            }

                            composable(Routes.ABOUT_MOD) {
                                AboutModScreen(onBack = { navController.popBackStack() })
                            }

                            composable(Routes.PERMISSIONS) {
                                PermissionsInfoScreen(onBack = { navController.popBackStack() })
                            }

                            composable(Routes.AI_HUB) {
                                AiHubScreen(
                                    settings = settings,
                                    activeProject = workspace.activeProject,
                                    isAiUsable = viewModel.hybrid.isAiUsable(settings),
                                    onSetAiEnabled = viewModel::setAiEnabled,
                                    onSetAiMode = viewModel::setAiDefaultMode,
                                    onAnalyzeCrash = {
                                        viewModel.hybrid.loadLastCrashIntoDoctor()
                                        navController.navigate(Routes.AI_CODE_DOCTOR)
                                    },
                                    onNavigate = { r -> navController.navigate(r) },
                                    onBack = { navController.popBackStack() }
                                )
                            }

                            composable(Routes.AI_CHAT) {
                                AiChatScreen(
                                    state = aiChatState,
                                    aiUsable = viewModel.hybrid.isAiUsable(settings),
                                    onSendMessage = viewModel.hybrid::sendChatMessage,
                                    onSuggestContinuation = viewModel.hybrid::suggestChatContinuation,
                                    onClearHistory = viewModel.hybrid::clearChatHistory,
                                    onStopActive = viewModel.hybrid::cancelActiveAi,
                                    onVoiceNav = { target ->
                                        val route = when (target) {
                                            VoiceNavTarget.AI_SETTINGS -> Routes.SETTINGS
                                            VoiceNavTarget.AI_CODE -> Routes.AI_CODE_DOCTOR
                                            VoiceNavTarget.AI_SEARCH -> Routes.AI_SEARCH
                                            VoiceNavTarget.AI_HUB -> Routes.AI_HUB
                                            VoiceNavTarget.HOME -> Routes.HOME
                                        }
                                        navController.navigate(route)
                                    },
                                    onBack = { navController.popBackStack() }
                                )
                            }

                            composable(Routes.AI_PROJECT_STUDIO) {
                                AiProjectStudioScreen(
                                    state = hybridStudioState,
                                    activeProject = workspace.activeProject,
                                    canUndo = workspace.canUndo,
                                    onScanProject = viewModel.hybrid::scanActiveProjectLocal,
                                    onRunAi = viewModel.hybrid::runHybridProjectAi,
                                    onApplyPlan = viewModel.hybrid::applyHybridPatchPlan,
                                    onRejectPlan = viewModel.hybrid::rejectHybridPatchPlan,
                                    onUndoLast = viewModel::undoWorkspaceProject,
                                    onBack = { navController.popBackStack() }
                                )
                            }

                            composable(Routes.AI_SEARCH) {
                                AiSearchScreen(
                                    state = aiSearchState,
                                    activeProject = workspace.activeProject,
                                    onSearch = viewModel.hybrid::searchProjectKeywords,
                                    onInsight = viewModel.hybrid::runProjectFolderInsight,
                                    onBack = { navController.popBackStack() }
                                )
                            }

                            composable(Routes.AI_CODE_DOCTOR) {
                                AiCodeDoctorScreen(
                                    state = codeDoctorState,
                                    canUndo = workspace.canUndo,
                                    onLoadFile = { path -> viewModel.hybrid.loadCodeDoctorFile(path) },
                                    onRunAi = viewModel.hybrid::runCodeDoctorAi,
                                    onAccept = viewModel.hybrid::acceptCodeDoctorChanges,
                                    onReject = viewModel.hybrid::rejectCodeDoctorChanges,
                                    onUndo = viewModel::undoWorkspaceProject,
                                    onBack = { navController.popBackStack() }
                                )
                            }

                            composable(Routes.PROJECT_HISTORY) {
                                ProjectHistoryScreen(
                                    state = projectHistoryState,
                                    canUndo = workspace.canUndo,
                                    canRedo = workspace.canRedo,
                                    onUndo = viewModel::undoWorkspaceProject,
                                    onRedo = viewModel::redoWorkspaceProject,
                                    onCreateCheckpoint = viewModel::createWorkspaceCheckpoint,
                                    onInspectEntry = viewModel.hybrid::inspectJournalEntry,
                                    onDismissEntry = viewModel.hybrid::clearSelectedJournalEntry,
                                    onRestoreEntry = viewModel.hybrid::restoreToJournalEntry,
                                    onRestoreFile = viewModel.hybrid::restoreFileFromJournal,
                                    onBack = { navController.popBackStack() }
                                )
                            }

                            composable(Routes.PROMPT_LIBRARY) {
                                PromptLibraryScreen(
                                    defaultPackage = workspace.activeProject?.packageName.orEmpty(),
                                    defaultFile = workspace.openFilePath.orEmpty(),
                                    onUsePromptInStudio = { tpl, resolved ->
                                        viewModel.hybrid.prefillHybridStudio(
                                            mode = tpl.targetMode,
                                            prompt = resolved,
                                            filePath = workspace.openFilePath
                                        )
                                        navController.navigate(Routes.AI_PROJECT_STUDIO)
                                    },
                                    onBack = { navController.popBackStack() }
                                )
                            }

                            composable(Routes.COMMON_EDIT) {
                                CommonEditScreen(
                                    activeProject = workspace.activeProject,
                                    manifest = workspace.manifestResult,
                                    onApplyCommonEdit = viewModel.hybrid::applyCommonEdit,
                                    onBack = { navController.popBackStack() }
                                )
                            }
                        }
                    }
                }
            }

            AiAutoFixDialog(
                state = aiAutoFixState,
                onDismiss = viewModel::dismissAiAutoFixDialog,
                onConfirmApplyAndRebuild = viewModel::confirmAndApplyAiFix,
                onOpenSettings = {
                    navController.navigate(Routes.SETTINGS) {
                        popUpTo(navController.graph.findStartDestination().id) {
                            saveState = true
                        }
                        launchSingleTop = true
                        restoreState = true
                    }
                }
            )

            AiFeaturePlanDialog(
                state = aiFeaturePlanState,
                onDismiss = viewModel::dismissAiFeaturePlan,
                onConfirmApply = viewModel::confirmAndApplyFeaturePlan,
                onOpenSettings = {
                    navController.navigate(Routes.SETTINGS) {
                        popUpTo(navController.graph.findStartDestination().id) {
                            saveState = true
                        }
                        launchSingleTop = true
                        restoreState = true
                    }
                }
            )

            AiToolAssistantDialog(
                state = aiToolAssistState,
                activeModel = settings.geminiModel,
                onDismiss = viewModel::dismissToolAssistant,
                onSubmitPrompt = viewModel::runToolAssistantPrompt,
                onOpenSettings = {
                    navController.navigate(Routes.SETTINGS) {
                        popUpTo(navController.graph.findStartDestination().id) {
                            saveState = true
                        }
                        launchSingleTop = true
                        restoreState = true
                    }
                },
                onApplySql = viewModel::applyAiSqlFromAssistant,
                onApplyArscPatches = viewModel::applyAiArscPatchesToTools,
                onSaveTemplate = { title, category, code ->
                    viewModel.saveTemplate(
                        PatchTemplate(
                            id = "ai_tpl_${System.currentTimeMillis()}",
                            label = title,
                            category = category,
                            content = code
                        )
                    )
                },
                onApplyFileRewrite = viewModel::applyAiFileRewriteToWorkspace,
                onApplyColorHex = viewModel::applyAiColorHex
            )
        }
    }
}
