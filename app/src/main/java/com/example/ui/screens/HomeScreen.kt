package com.example.ui.screens

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.core.spring
import androidx.compose.animation.fadeIn
import androidx.compose.animation.slideInVertically
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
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
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ExitToApp
import androidx.compose.material.icons.automirrored.filled.Send
import androidx.compose.material.icons.filled.Android
import androidx.compose.material.icons.filled.Apps
import androidx.compose.material.icons.filled.AutoAwesome
import androidx.compose.material.icons.filled.Build
import androidx.compose.material.icons.filled.CallMerge
import androidx.compose.material.icons.filled.Code
import androidx.compose.material.icons.filled.ColorLens
import androidx.compose.material.icons.filled.EnhancedEncryption
import androidx.compose.material.icons.filled.FolderOpen
import androidx.compose.material.icons.filled.Lock
import androidx.compose.material.icons.filled.Memory
import androidx.compose.material.icons.filled.MoreVert
import androidx.compose.material.icons.filled.NotificationsActive
import androidx.compose.material.icons.filled.Palette
import androidx.compose.material.icons.filled.Security
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material.icons.filled.Storage
import androidx.compose.material.icons.filled.SystemUpdateAlt
import androidx.compose.material.icons.filled.VerifiedUser
import androidx.compose.material.icons.filled.Workspaces
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.Checkbox
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import com.example.data.DEFAULT_HOME_CREDIT
import com.example.data.EditorSettings
import com.example.data.HomeStyleDisplay
import com.example.ui.theme.OriginalPalette
import com.example.ui.theme.ToolPalette

data class DashboardTool(
    val id: String,
    val title: String,
    val subtitle: String,
    val icon: ImageVector,
    val accent: Color,
    val route: String
)

object ToolIds {
    const val SELECT_APK = "select_apk"
    const val INSTALLED_APPS = "installed_apps"
    const val SAVED_PROJECTS = "saved_projects"
    const val ODEX_PATCHER = "odex_patcher"
    const val SIGN_APK = "sign_apk"
    const val VERIFY_SIG = "verify_sig"
    const val SQLITE_EDITOR = "sqlite_editor"
    const val EXTRACT_APK = "extract_apk"
    const val PATCH_TOAST = "patch_toast"
    const val SPLIT_CONVERTER = "split_converter"
    const val ENC_STRING = "enc_string"
    const val ENC_RESOURCE = "enc_resource"
    const val ENC_DEX = "enc_dex"
    const val SO_EDITOR = "so_editor"
    const val COLOR_CONVERTER = "color_converter"
    const val ARSC_EDITOR = "arsc_editor"
    const val SIGN_VERIFY = "sign_verify"
    const val AXML_VIEWER = "axml_viewer"
    const val DEX_TOOLS = "dex_tools"
    const val PATCH_TEMPLATES = "patch_templates"
    const val SETTINGS = "settings"
    const val EXIT = "exit"
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun HomeScreen(
    settings: EditorSettings,
    projectCount: Int,
    onPickApk: () -> Unit,
    onInspectSelfApk: () -> Unit,
    onRunGlobalAiCommand: (String) -> Unit,
    onDismissHomeDialogForever: () -> Unit,
    onExitApp: () -> Unit,
    onNavigate: (String) -> Unit,
    modifier: Modifier = Modifier
) {
    var overflowExpanded by remember { mutableStateOf(false) }
    var aiPrompt by remember { mutableStateOf("") }
    var showExitConfirm by remember { mutableStateOf(false) }
    var showUpdateDialog by remember { mutableStateOf(false) }
    var showOdexNotice by remember { mutableStateOf(false) }
    var showHomeTipDialog by remember(settings.showHomeDialog) { mutableStateOf(false) }
    var dontShowAgainChecked by remember { mutableStateOf(false) }
    var itemsVisible by remember { mutableStateOf(!settings.listAnimation) }

    LaunchedEffect(settings.listAnimation) {
        itemsVisible = true
    }

    val topCards = listOf(
        DashboardTool(
            id = ToolIds.SELECT_APK,
            title = "Choose Apk From Storage",
            subtitle = "Select apk file to editing",
            icon = Icons.Default.FolderOpen,
            accent = OriginalPalette.ColorPrimary,
            route = "pick_apk"
        ),
        DashboardTool(
            id = ToolIds.INSTALLED_APPS,
            title = "Choose Apk From Installer",
            subtitle = "Select an installed app to editing",
            icon = Icons.Default.Apps,
            accent = OriginalPalette.UiAccent,
            route = Routes.INSTALLED_APPS
        ),
        DashboardTool(
            id = ToolIds.SAVED_PROJECTS,
            title = "Saved Projects",
            subtitle = if (projectCount > 0) "List of your projects ($projectCount saved)" else "List of your projects",
            icon = Icons.Default.Workspaces,
            accent = ToolPalette.AmberCard,
            route = Routes.PROJECTS
        )
    )

    val basicTools = listOf(
        DashboardTool(
            id = ToolIds.ODEX_PATCHER,
            title = "Odex Patcher",
            subtitle = "Apply patch for application",
            icon = Icons.Default.Build,
            accent = OriginalPalette.DeepBlue,
            route = "odex_dialog"
        ),
        DashboardTool(
            id = ToolIds.SIGN_APK,
            title = "Sign APK",
            subtitle = "Select and sign apk file",
            icon = Icons.Default.Security,
            accent = OriginalPalette.Green,
            route = Routes.SIGN_VERIFY
        ),
        DashboardTool(
            id = ToolIds.VERIFY_SIG,
            title = "Verify Signature",
            subtitle = "View Signature Information",
            icon = Icons.Default.VerifiedUser,
            accent = OriginalPalette.SkyBlue,
            route = Routes.SIGN_VERIFY
        ),
        DashboardTool(
            id = ToolIds.SQLITE_EDITOR,
            title = "Data Base Editor",
            subtitle = "View or Edit SQLite Databases",
            icon = Icons.Default.Storage,
            accent = ToolPalette.IndigoCard,
            route = Routes.SQLITE_EDITOR
        )
    ).filterNot { it.id in settings.hiddenToolIds }

    val advancedTools = listOf(
        DashboardTool(
            id = ToolIds.EXTRACT_APK,
            title = "Choose Extract Apk",
            subtitle = "Extract App Supports Split",
            icon = Icons.Default.SystemUpdateAlt,
            accent = OriginalPalette.LightBlue,
            route = Routes.INSTALLED_APPS
        ),
        DashboardTool(
            id = ToolIds.PATCH_TOAST,
            title = "Add Patch Toast",
            subtitle = "Added in-app toast",
            icon = Icons.Default.NotificationsActive,
            accent = OriginalPalette.ColorAccent,
            route = Routes.PATCH_TEMPLATES
        ),
        DashboardTool(
            id = ToolIds.SPLIT_CONVERTER,
            title = "Apk Conversion",
            subtitle = "Convert Apps Like Apks Apkm Xapk",
            icon = Icons.Default.CallMerge,
            accent = ToolPalette.OrangeCard,
            route = Routes.SPLIT_CONVERTER
        ),
        DashboardTool(
            id = ToolIds.ENC_STRING,
            title = "Encryption String",
            subtitle = "Your DEX String Encryption shrinks",
            icon = Icons.Default.EnhancedEncryption,
            accent = ToolPalette.VioletCard,
            route = Routes.DEX_TOOLS
        ),
        DashboardTool(
            id = ToolIds.ENC_RESOURCE,
            title = "Encryption Resource",
            subtitle = "Confuse some of your app resources",
            icon = Icons.Default.Lock,
            accent = OriginalPalette.ColorPrimaryDark,
            route = Routes.ARSC_EDITOR
        ),
        DashboardTool(
            id = ToolIds.ENC_DEX,
            title = "Encryption DEX",
            subtitle = "Your DEX encryption is secure now",
            icon = Icons.Default.Code,
            accent = ToolPalette.CyanCard,
            route = Routes.DEX_TOOLS
        ),
        DashboardTool(
            id = ToolIds.SO_EDITOR,
            title = "SO File Editor",
            subtitle = "Edit SO files in app",
            icon = Icons.Default.Memory,
            accent = ToolPalette.RoseCard,
            route = Routes.SO_EDITOR
        ),
        DashboardTool(
            id = ToolIds.COLOR_CONVERTER,
            title = "Smali to Color",
            subtitle = "Convert color to smali or vice versa",
            icon = Icons.Default.ColorLens,
            accent = OriginalPalette.ColorPrimary,
            route = Routes.COLOR_CONVERTER
        ),
        DashboardTool(
            id = ToolIds.ARSC_EDITOR,
            title = "Arsc Editor",
            subtitle = "Select file (.arsc) to edit it",
            icon = Icons.Default.Palette,
            accent = OriginalPalette.UiAccent,
            route = Routes.ARSC_EDITOR
        )
    ).filterNot { it.id in settings.hiddenToolIds }
        .filter { settings.showSmaliTools || (it.id != ToolIds.COLOR_CONVERTER && it.id != ToolIds.PATCH_TOAST) }

    val footerCards = listOf(
        DashboardTool(
            id = ToolIds.SETTINGS,
            title = "Settings",
            subtitle = "Appearance, decoding, assembly, etc",
            icon = Icons.Default.Settings,
            accent = OriginalPalette.LightBlack,
            route = Routes.SETTINGS
        ),
        DashboardTool(
            id = ToolIds.EXIT,
            title = "Exit",
            subtitle = "Quit the application",
            icon = Icons.AutoMirrored.Filled.ExitToApp,
            accent = OriginalPalette.Red,
            route = "exit_app"
        )
    )

    fun handleToolClick(tool: DashboardTool) {
        when (tool.route) {
            "pick_apk" -> onPickApk()
            "odex_dialog" -> showOdexNotice = true
            "exit_app" -> showExitConfirm = true
            else -> onNavigate(tool.route)
        }
    }

    Scaffold(
        modifier = modifier.fillMaxSize(),
        topBar = {
            TopAppBar(
                title = {
                    Column {
                        Text(
                            text = "APK Editor Master",
                            style = MaterialTheme.typography.titleLarge,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis
                        )
                        Text(
                            text = settings.customHomeText.ifBlank { DEFAULT_HOME_CREDIT },
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis
                        )
                    }
                },
                colors = TopAppBarDefaults.topAppBarColors(
                    containerColor = MaterialTheme.colorScheme.surface,
                    titleContentColor = MaterialTheme.colorScheme.onSurface
                ),
                actions = {
                    IconButton(
                        onClick = { onNavigate(Routes.SETTINGS) },
                        modifier = Modifier.testTag("home_settings_action")
                    ) {
                        Icon(Icons.Default.Settings, contentDescription = "Settings")
                    }
                    Box {
                        IconButton(
                            onClick = { overflowExpanded = true },
                            modifier = Modifier.testTag("home_overflow_button")
                        ) {
                            Icon(Icons.Default.MoreVert, contentDescription = "More options")
                        }
                        DropdownMenu(
                            expanded = overflowExpanded,
                            onDismissRequest = { overflowExpanded = false }
                        ) {
                            val menuItems = listOf(
                                "AI Studio Hub" to { onNavigate(Routes.AI_HUB) },
                                "Chat AI" to { onNavigate(Routes.AI_CHAT) },
                                "Smart Search" to { onNavigate(Routes.AI_SEARCH) },
                                "Prompt Library" to { onNavigate(Routes.PROMPT_LIBRARY) },
                                "Saved Projects" to { onNavigate(Routes.PROJECTS) },
                                "Odex Patcher" to { showOdexNotice = true },
                                "Editor" to { onNavigate(Routes.AXML_VIEWER) },
                                "Sign APK" to { onNavigate(Routes.SIGN_VERIFY) },
                                "Verify Signature" to { onNavigate(Routes.SIGN_VERIFY) },
                                "Data Base Editor" to { onNavigate(Routes.SQLITE_EDITOR) },
                                "Update Tools" to { showUpdateDialog = true },
                                "Help" to { onNavigate(Routes.HELP) },
                                "Changelogs" to { onNavigate(Routes.CHANGELOGS) },
                                "About Modification" to { onNavigate(Routes.ABOUT_MOD) },
                                "Exit" to { showExitConfirm = true }
                            )
                            menuItems.forEach { (label, action) ->
                                DropdownMenuItem(
                                    text = { Text(label) },
                                    onClick = {
                                        overflowExpanded = false
                                        action()
                                    }
                                )
                            }
                        }
                    }
                }
            )
        }
    ) { innerPadding ->
        LazyColumn(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding),
            contentPadding = PaddingValues(horizontal = 12.dp, vertical = 10.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            // Top AI Studio Card + Global AI Command Bar
            item(key = "ai_studio_top") {
                val activeProviderOk = settings.aiPrimaryApiKey.isNotBlank() ||
                    settings.aiBackupApiKey.isNotBlank() ||
                    settings.geminiApiKey.isNotBlank()
                AiStudioHomeCard(
                    hasApiKey = activeProviderOk,
                    aiEnabled = settings.aiEnabled,
                    prompt = aiPrompt,
                    onPromptChange = { aiPrompt = it },
                    onSendCommand = {
                        val trimmed = aiPrompt.trim()
                        if (trimmed.isNotEmpty()) {
                            onRunGlobalAiCommand(trimmed)
                            aiPrompt = ""
                        }
                    },
                    onOpenAiSettings = { onNavigate(Routes.SETTINGS) },
                    onOpenAiHub = { onNavigate(Routes.AI_HUB) },
                    onOpenAiChat = { onNavigate(Routes.AI_CHAT) },
                    onInspectSelfApk = onInspectSelfApk
                )
            }

            // Original Header Card Credit
            item(key = "header_credit") {
                Surface(
                    shape = RoundedCornerShape(10.dp),
                    color = MaterialTheme.colorScheme.surfaceVariant,
                    border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(horizontal = 12.dp, vertical = 10.dp),
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.SpaceBetween
                    ) {
                        Row(
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(10.dp),
                            modifier = Modifier.weight(1f)
                        ) {
                            Icon(
                                imageVector = Icons.Default.Android,
                                contentDescription = null,
                                tint = OriginalPalette.ColorPrimary,
                                modifier = Modifier.size(28.dp)
                            )
                            Column {
                                Text(
                                    text = "APK Editor Master",
                                    style = MaterialTheme.typography.titleMedium,
                                    color = MaterialTheme.colorScheme.onSurface
                                )
                                Text(
                                    text = settings.customHomeText.ifBlank { DEFAULT_HOME_CREDIT },
                                    style = MaterialTheme.typography.bodySmall,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                        }
                        if (settings.showHomeDialog) {
                            TextButton(onClick = { showHomeTipDialog = true }) {
                                Text("Info")
                            }
                        }
                    }
                }
            }

            if (settings.homeStyleDisplay == HomeStyleDisplay.CLASSIC) {
                // Single unified vertical classic list of cards in exact spec order
                val allClassic = topCards + basicTools + advancedTools + footerCards
                itemsIndexed(allClassic, key = { _, item -> "classic_${item.id}" }) { idx, tool ->
                    AnimatedVisibility(
                        visible = itemsVisible,
                        enter = fadeIn(spring()) + slideInVertically(initialOffsetY = { (idx.coerceAtMost(8) * 14) })
                    ) {
                        ClassicToolCard(tool = tool, onClick = { handleToolClick(tool) })
                    }
                }
            } else {
                // Cards mode with "Basic Tools" and "Advanced Tools" sections
                itemsIndexed(topCards, key = { _, item -> "top_${item.id}" }) { idx, tool ->
                    AnimatedVisibility(
                        visible = itemsVisible,
                        enter = fadeIn(spring()) + slideInVertically(initialOffsetY = { idx * 14 })
                    ) {
                        ClassicToolCard(tool = tool, onClick = { handleToolClick(tool) })
                    }
                }

                item(key = "section_basic") {
                    SectionLabel("Basic Tools")
                }

                itemsIndexed(basicTools, key = { _, item -> "basic_${item.id}" }) { _, tool ->
                    ClassicToolCard(tool = tool, onClick = { handleToolClick(tool) })
                }

                item(key = "section_advanced") {
                    SectionLabel("Advanced Tools")
                }

                itemsIndexed(advancedTools, key = { _, item -> "adv_${item.id}" }) { _, tool ->
                    ClassicToolCard(tool = tool, onClick = { handleToolClick(tool) })
                }

                item(key = "section_other_divider") {
                    HorizontalDivider(
                        modifier = Modifier.padding(vertical = 4.dp),
                        color = MaterialTheme.colorScheme.outlineVariant
                    )
                }

                itemsIndexed(footerCards, key = { _, item -> "footer_${item.id}" }) { _, tool ->
                    ClassicToolCard(tool = tool, onClick = { handleToolClick(tool) })
                }
            }

            item { Spacer(Modifier.height(12.dp)) }
        }
    }

    if (showExitConfirm) {
        AlertDialog(
            onDismissRequest = { showExitConfirm = false },
            title = { Text("Exit") },
            text = { Text("Quit APK Editor Master?") },
            confirmButton = {
                TextButton(onClick = {
                    showExitConfirm = false
                    onExitApp()
                }) { Text("OK") }
            },
            dismissButton = {
                TextButton(onClick = { showExitConfirm = false }) { Text("Cancel") }
            }
        )
    }

    if (showUpdateDialog) {
        AlertDialog(
            onDismissRequest = { showUpdateDialog = false },
            title = { Text("Update Tools") },
            text = {
                Text(
                    "All built-in engines (Smali/Baksmali 3.0.10, DEX→Java, AXML, ARSC, ELF/.so, SQLite, JAR v1 Signer, Gemini AI) are up to date for v1.0.0."
                )
            },
            confirmButton = {
                TextButton(onClick = { showUpdateDialog = false }) { Text("OK") }
            },
            dismissButton = {
                TextButton(onClick = { showUpdateDialog = false }) { Text("Cancel") }
            }
        )
    }

    if (showOdexNotice) {
        AlertDialog(
            onDismissRequest = { showOdexNotice = false },
            title = { Text("Odex Patcher") },
            text = {
                Text(
                    "Select an APK to inspect or apply Smali/Toast patches. Note: direct in-place system .odex patching requires ROOT access; full Odex Patcher UI arrives in Fase 5."
                )
            },
            confirmButton = {
                TextButton(onClick = {
                    showOdexNotice = false
                    onPickApk()
                }) { Text("Select APK") }
            },
            dismissButton = {
                TextButton(onClick = { showOdexNotice = false }) { Text("Close") }
            }
        )
    }

    if (showHomeTipDialog) {
        AlertDialog(
            onDismissRequest = { showHomeTipDialog = false },
            title = { Text("APK Editor Master") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    Text(
                        "Default toast patch: ${settings.changeWholeToast}. Switch between Cards and Classic list inside Settings → Appearance."
                    )
                    Row(
                        verticalAlignment = Alignment.CenterVertically,
                        modifier = Modifier.clickable { dontShowAgainChecked = !dontShowAgainChecked }
                    ) {
                        Checkbox(
                            checked = dontShowAgainChecked,
                            onCheckedChange = { dontShowAgainChecked = it }
                        )
                        Text("Do not show it again", style = MaterialTheme.typography.bodySmall)
                    }
                }
            },
            confirmButton = {
                TextButton(onClick = {
                    if (dontShowAgainChecked) onDismissHomeDialogForever()
                    showHomeTipDialog = false
                }) { Text("OK") }
            },
            dismissButton = {
                TextButton(onClick = { showHomeTipDialog = false }) { Text("Cancel") }
            }
        )
    }
}

@Composable
private fun AiStudioHomeCard(
    hasApiKey: Boolean,
    aiEnabled: Boolean,
    prompt: String,
    onPromptChange: (String) -> Unit,
    onSendCommand: () -> Unit,
    onOpenAiSettings: () -> Unit,
    onOpenAiHub: () -> Unit,
    onOpenAiChat: () -> Unit,
    onInspectSelfApk: () -> Unit
) {
    Card(
        shape = RoundedCornerShape(10.dp),
        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.primaryContainer),
        border = BorderStroke(1.dp, MaterialTheme.colorScheme.primary.copy(alpha = 0.35f)),
        modifier = Modifier
            .fillMaxWidth()
            .testTag("home_ai_studio_card")
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .padding(12.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.SpaceBetween
            ) {
                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                    modifier = Modifier.weight(1f)
                ) {
                    Icon(
                        imageVector = Icons.Default.AutoAwesome,
                        contentDescription = null,
                        tint = MaterialTheme.colorScheme.secondary,
                        modifier = Modifier.size(22.dp)
                    )
                    Column {
                        Text(
                            text = "AI Studio",
                            style = MaterialTheme.typography.titleMedium,
                            fontWeight = FontWeight.Bold,
                            color = MaterialTheme.colorScheme.onPrimaryContainer
                        )
                        Text(
                            text = when {
                                !aiEnabled -> "Mode Manual aktif (AI nonaktif di Settings)"
                                hasApiKey -> "AI siap • Buka AI Hub atau kirim perintah di bawah"
                                else -> "Belum dikonfigurasi • Ketuk Atur API di kanan"
                            },
                            style = MaterialTheme.typography.bodySmall,
                            color = MaterialTheme.colorScheme.onPrimaryContainer.copy(alpha = 0.85f),
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis
                        )
                    }
                }
                TextButton(
                    onClick = onOpenAiSettings,
                    modifier = Modifier.testTag("home_ai_settings_button")
                ) {
                    Text(if (hasApiKey) "API" else "Atur API")
                }
            }

            if (aiEnabled) {
                OutlinedTextField(
                    value = prompt,
                    onValueChange = onPromptChange,
                    placeholder = {
                        Text(
                            "Ketik perintah: mis. 'ganti nama app jadi X dan rebuild'",
                            style = MaterialTheme.typography.bodySmall,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis
                        )
                    },
                    singleLine = true,
                    trailingIcon = {
                        IconButton(
                            onClick = onSendCommand,
                            enabled = prompt.isNotBlank(),
                            modifier = Modifier.testTag("home_ai_send_button")
                        ) {
                            Icon(
                                Icons.AutoMirrored.Filled.Send,
                                contentDescription = "Kirim perintah AI"
                            )
                        }
                    },
                    modifier = Modifier
                        .fillMaxWidth()
                        .testTag("home_ai_command_input")
                )
            }

            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(6.dp)
            ) {
                TextButton(
                    onClick = onOpenAiHub,
                    modifier = Modifier.testTag("quick_open_ai_hub")
                ) {
                    Text("AI Hub")
                }
                TextButton(
                    onClick = onOpenAiChat,
                    modifier = Modifier.testTag("quick_open_ai_chat")
                ) {
                    Text("Chat AI")
                }
                TextButton(
                    onClick = onInspectSelfApk,
                    modifier = Modifier.testTag("quick_inspect_self_chip")
                ) {
                    Text("Self APK")
                }
            }
        }
    }
}

@Composable
private fun SectionLabel(title: String) {
    Text(
        text = title,
        style = MaterialTheme.typography.titleSmall,
        fontWeight = FontWeight.Bold,
        color = MaterialTheme.colorScheme.primary,
        modifier = Modifier.padding(start = 4.dp, top = 6.dp, bottom = 2.dp)
    )
}

@Composable
private fun ClassicToolCard(
    tool: DashboardTool,
    onClick: () -> Unit
) {
    Card(
        modifier = Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(8.dp))
            .clickable(onClick = onClick)
            .testTag("card_${tool.id}"),
        shape = RoundedCornerShape(8.dp),
        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant),
        elevation = CardDefaults.cardElevation(defaultElevation = 1.dp),
        border = BorderStroke(1.dp, MaterialTheme.colorScheme.outlineVariant)
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 14.dp, vertical = 12.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(14.dp)
        ) {
            Box(
                modifier = Modifier
                    .size(40.dp)
                    .clip(RoundedCornerShape(8.dp))
                    .background(tool.accent.copy(alpha = 0.16f)),
                contentAlignment = Alignment.Center
            ) {
                Icon(
                    imageVector = tool.icon,
                    contentDescription = null,
                    tint = tool.accent,
                    modifier = Modifier.size(22.dp)
                )
            }
            Column(modifier = Modifier.weight(1f)) {
                Text(
                    text = tool.title,
                    style = MaterialTheme.typography.titleMedium,
                    fontWeight = FontWeight.Bold,
                    color = MaterialTheme.colorScheme.onSurface,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Spacer(Modifier.height(1.dp))
                Text(
                    text = tool.subtitle,
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
            }
        }
    }
}
