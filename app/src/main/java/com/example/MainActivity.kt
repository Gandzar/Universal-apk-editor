package com.example

import android.os.Bundle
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
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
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
import com.example.engine.AiToolTarget
import com.example.ui.ApkEditorViewModel
import com.example.ui.components.AiAutoFixDialog
import com.example.ui.components.AiFeaturePlanDialog
import com.example.ui.components.AiToolAssistantDialog
import com.example.ui.screens.ApkWorkspaceScreen
import com.example.ui.screens.ArscEditorScreen
import com.example.ui.screens.AxmlViewerScreen
import com.example.ui.screens.ColorConverterScreen
import com.example.ui.screens.DexToolsScreen
import com.example.ui.screens.HomeScreen
import com.example.ui.screens.InstalledAppsScreen
import com.example.ui.screens.PatchTemplatesScreen
import com.example.ui.screens.ProjectsScreen
import com.example.ui.screens.Routes
import com.example.ui.screens.SettingsScreen
import com.example.ui.screens.SignVerifyScreen
import com.example.ui.screens.SoEditorScreen
import com.example.ui.screens.SplitConverterScreen
import com.example.ui.screens.SqliteEditorScreen
import com.example.ui.theme.ApkEditorTheme

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            ApkEditorApp()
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
fun ApkEditorApp(viewModel: ApkEditorViewModel = viewModel()) {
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
    val aiFeaturePlanState by viewModel.aiFeaturePlanState.collectAsStateWithLifecycle()
    val aiToolAssistState by viewModel.aiToolAssistState.collectAsStateWithLifecycle()

    val navController = rememberNavController()
    val navBackStackEntry by navController.currentBackStackEntryAsState()
    val currentRoute = navBackStackEntry?.destination?.route ?: Routes.HOME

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
                                    onSetThemeMode = viewModel::setThemeMode,
                                    onSetFontSize = viewModel::setEditorFontSize,
                                    onSetLineWrap = viewModel::setLineWrap,
                                    onSetBigFileKb = viewModel::setBigFileThresholdKb,
                                    onSetShowSmali = viewModel::setShowSmaliTools,
                                    onSetCompressLibs = viewModel::setCompressNativeLibs,
                                    onSetAutoSign = viewModel::setAutoSignOnBuild,
                                    onToggleToolHidden = viewModel::toggleToolHidden,
                                    onCleanCache = viewModel::cleanWorkspaceCache,
                                    onSetGeminiApiKey = viewModel::setGeminiApiKey,
                                    onSetGeminiModel = viewModel::setGeminiModel,
                                    onTestGeminiConnection = viewModel::testGeminiConnection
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
