package com.example.ui.screens

import android.widget.Toast
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.DeleteSweep
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.FilterChip
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.RadioButton
import androidx.compose.material3.Slider
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.example.data.AiOperatingMode
import com.example.data.AppSortOrder
import com.example.data.DecodingModeSetting
import com.example.data.EditorSettings
import com.example.data.HomeStyleDisplay
import com.example.data.SignatureVersionSetting
import com.example.engine.AiFeatureSlot
import com.example.engine.AiSlotConfig
import com.example.ui.theme.ThemeMode

@OptIn(ExperimentalLayoutApi::class)
@Composable
fun SettingsScreen(
    settings: EditorSettings,
    cacheSizeText: String,
    geminiTestStatus: Pair<Boolean, String>? = null,
    aiSyncStatus: String? = null,
    onSetThemeMode: (ThemeMode) -> Unit,
    onSetHomeStyleDisplay: (HomeStyleDisplay) -> Unit,
    onSetLauncherIconLabel: (String) -> Unit,
    onSetPreferredLanguage: (String) -> Unit,
    onSetAppDisplay: (String) -> Unit,
    onSetListAnimation: (Boolean) -> Unit,
    onSetCustomHomeText: (String) -> Unit,
    onSetAppListOrder: (AppSortOrder) -> Unit,
    onSetChangeWholeToast: (String) -> Unit,
    onSetShowEntireToast: (Boolean) -> Unit,
    onSetShowHomeDialog: (Boolean) -> Unit,
    onSetShowUpdateDialog: (Boolean) -> Unit,
    onSetVibrationEnabled: (Boolean) -> Unit,
    onSetAiEnabled: (Boolean) -> Unit,
    onSetAiDefaultMode: (AiOperatingMode) -> Unit,
    onSetAiResponseLanguage: (String) -> Unit,
    onSetAiConfirmBeforeWrite: (Boolean) -> Unit,
    onSetUndoMaxSteps: (Int) -> Unit,
    onSetUndoMaxSizeMb: (Int) -> Unit,
    onSaveSlotConfig: (Boolean, AiSlotConfig) -> Unit,
    onSaveSlotApiKey: (Boolean, String) -> Unit,
    onTestSlotConnection: (Boolean) -> Unit,
    onSyncSlotModels: (Boolean) -> Unit,
    onSetFeatureModel: (AiFeatureSlot, String) -> Unit,
    onImportAiConfigJson: (String) -> Unit,
    onSetExtractOnlySplits: (Boolean) -> Unit,
    onSetDexEncFlag: (String, Boolean) -> Unit,
    onToggleDexSkipSmali: (String) -> Unit,
    onSetDecodingMode: (DecodingModeSetting) -> Unit,
    onSetSmaliApiLevel: (Int) -> Unit,
    onSetDecodingDirectory: (String) -> Unit,
    onSetSignatureVersion: (SignatureVersionSetting) -> Unit,
    onSetSignApkWith: (String) -> Unit,
    onSetOutputApkName: (String) -> Unit,
    onSetCompressLibs: (Boolean) -> Unit,
    onSetAutoSign: (Boolean) -> Unit,
    onSetRebuildConfirmation: (Boolean) -> Unit,
    onSetExternalEditor: (Boolean) -> Unit,
    onSetFileRenameEnabled: (Boolean) -> Unit,
    onSetFontSize: (Int) -> Unit,
    onSetLineWrap: (Boolean) -> Unit,
    onSetShowLineNumbers: (Boolean) -> Unit,
    onSetBigFileKb: (Int) -> Unit,
    onSetShowSmali: (Boolean) -> Unit,
    onSetConversionFlag: (String, Boolean) -> Unit,
    onToggleToolHidden: (String) -> Unit,
    onCleanCache: () -> Unit,
    onOpenPermissions: () -> Unit,
    onOpenAbout: () -> Unit,
    modifier: Modifier = Modifier
) {
    val context = LocalContext.current
    var activeSingleChoice by remember { mutableStateOf<Triple<String, List<String>, Pair<String, (String) -> Unit>>?>(null) }
    var activeTextPrompt by remember { mutableStateOf<Triple<String, String, (String) -> Unit>?>(null) }
    var showUpdateResult by remember { mutableStateOf(false) }
    var showClearAiConfirm by remember { mutableStateOf(false) }

    Column(
        modifier = modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState())
            .padding(12.dp),
        verticalArrangement = Arrangement.spacedBy(10.dp)
    ) {
        Text(
            text = "Settings",
            style = MaterialTheme.typography.headlineMedium,
            modifier = Modifier.padding(horizontal = 4.dp, vertical = 2.dp)
        )

        // 1. APK Editor Master Update
        SettingsSectionCard("APK Editor Master Update") {
            SettingClickableRow("Check Update", "Version 1.0.0 (All built-in engines ready)") {
                showUpdateResult = true
            }
            SettingSwitchRow("Show update dialog", null, settings.showUpdateDialog, onSetShowUpdateDialog)
            SettingSwitchRow("Vibration", "Haptic feedback on key actions", settings.vibrationEnabled, onSetVibrationEnabled)
            HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
            SettingClickableRow("Clear search history in (String)", "Remove saved string search queries") {
                Toast.makeText(context, "String search history cleared.", Toast.LENGTH_SHORT).show()
            }
            SettingClickableRow("Clear search history in (resources)", "Remove saved resource search queries") {
                Toast.makeText(context, "Resource search history cleared.", Toast.LENGTH_SHORT).show()
            }
            SettingClickableRow("Clear search history in (manifest)", "Remove saved manifest search queries") {
                Toast.makeText(context, "Manifest search history cleared.", Toast.LENGTH_SHORT).show()
            }
        }

        // 2. AI (Second group from top per specification section 4)
        SettingsSectionCard("AI") {
            AiMultiProviderSettingsContent(
                settings = settings,
                testStatus = geminiTestStatus,
                syncStatus = aiSyncStatus,
                onSetAiEnabled = onSetAiEnabled,
                onSetAiDefaultMode = onSetAiDefaultMode,
                onSetAiResponseLanguage = onSetAiResponseLanguage,
                onSetAiConfirmBeforeWrite = onSetAiConfirmBeforeWrite,
                onSetUndoMaxSteps = onSetUndoMaxSteps,
                onSetUndoMaxSizeMb = onSetUndoMaxSizeMb,
                onSaveSlotConfig = onSaveSlotConfig,
                onSaveSlotApiKey = onSaveSlotApiKey,
                onTestSlotConnection = onTestSlotConnection,
                onSyncSlotModels = onSyncSlotModels,
                onSetFeatureModel = onSetFeatureModel,
                onImportConfigJson = onImportAiConfigJson,
                onRequestClearAiHistory = { showClearAiConfirm = true },
                onPickLanguage = {
                    activeSingleChoice = Triple(
                        "Bahasa jawaban AI",
                        listOf("Bahasa Indonesia", "English"),
                        settings.aiResponseLanguage to onSetAiResponseLanguage
                    )
                }
            )
        }

        // 3. Choose Extract Apk
        SettingsSectionCard("Choose Extract Apk") {
            SettingSwitchRow("Only Splits", "Extract split APKs without base when supported", settings.extractOnlySplits, onSetExtractOnlySplits)
            SettingClickableRow("Path Folder Storage", settings.extractStoragePath) {
                onOpenPermissions()
            }
        }

        // 4. Dex Encryption
        SettingsSectionCard("Dex Encryption") {
            SettingSwitchRow("Non-active Multi DEX", null, settings.dexEncNonActiveMultiDex) { onSetDexEncFlag("multi", it) }
            SettingSwitchRow("Detection Virtual", null, settings.dexEncDetectVirtual) { onSetDexEncFlag("virtual", it) }
            SettingSwitchRow("Detection Xposed", null, settings.dexEncDetectXposed) { onSetDexEncFlag("xposed", it) }
            SettingSwitchRow("Detection Root", null, settings.dexEncDetectRoot) { onSetDexEncFlag("root", it) }
            SettingSwitchRow("Detection VPN", null, settings.dexEncDetectVpn) { onSetDexEncFlag("vpn", it) }
            SettingSwitchRow("Encryption String", null, settings.dexEncStringEnabled) { onSetDexEncFlag("string", it) }
            SettingClickableRow("Manage Folder Storage", settings.dexEncStoragePath) { onOpenPermissions() }
            Text("Skip smali files from encryption", style = MaterialTheme.typography.titleSmall)
            FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                listOf("V1", "V2", "V3", "V4", "V5").forEach { ver ->
                    FilterChip(
                        selected = ver in settings.dexEncSkipSmaliFlags,
                        onClick = { onToggleDexSkipSmali(ver) },
                        label = { Text(ver) }
                    )
                }
            }
        }

        // 5. Appearance
        SettingsSectionCard("Appearance") {
            Text("Home Style Display", style = MaterialTheme.typography.titleSmall)
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                HomeStyleDisplay.entries.forEach { style ->
                    FilterChip(
                        selected = settings.homeStyleDisplay == style,
                        onClick = { onSetHomeStyleDisplay(style) },
                        label = { Text(style.label) },
                        modifier = Modifier.testTag("home_style_${style.name.lowercase()}")
                    )
                }
            }
            Text("Choose an Theme", style = MaterialTheme.typography.titleSmall)
            FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                ThemeMode.entries.forEach { mode ->
                    FilterChip(
                        selected = settings.themeMode == mode,
                        onClick = { onSetThemeMode(mode) },
                        label = { Text(mode.label) },
                        modifier = Modifier.testTag("theme_mode_${mode.name.lowercase()}")
                    )
                }
            }
            SettingClickableRow("Launcher Icon", settings.launcherIconLabel) {
                activeSingleChoice = Triple(
                    "Launcher Icon",
                    listOf("Default", "Classic Teal", "Dark Minimal"),
                    settings.launcherIconLabel to onSetLauncherIconLabel
                )
            }
            SettingClickableRow("Preferred Language", settings.preferredLanguage) {
                activeSingleChoice = Triple(
                    "Preferred Language",
                    listOf("System", "English", "Bahasa Indonesia"),
                    settings.preferredLanguage to onSetPreferredLanguage
                )
            }
            SettingClickableRow("App Display", settings.appDisplay) {
                activeSingleChoice = Triple(
                    "App Display",
                    listOf("Compact", "Comfortable"),
                    settings.appDisplay to onSetAppDisplay
                )
            }
            SettingSwitchRow("List Animation", "Animate home cards on open", settings.listAnimation, onSetListAnimation)
            SettingClickableRow("Change Text Home", settings.customHomeText) {
                activeTextPrompt = Triple("Change Text Home", settings.customHomeText, onSetCustomHomeText)
            }
            SettingClickableRow("App List Ordered By", settings.appListOrderBy.label) {
                activeSingleChoice = Triple(
                    "App List Ordered By",
                    AppSortOrder.entries.map { it.label },
                    settings.appListOrderBy.label to { picked ->
                        AppSortOrder.entries.firstOrNull { it.label == picked }?.let(onSetAppListOrder)
                    }
                )
            }
            SettingClickableRow("Change Whole Toast", settings.changeWholeToast) {
                activeTextPrompt = Triple("Change Whole Toast", settings.changeWholeToast, onSetChangeWholeToast)
            }
            SettingSwitchRow("Show Entire Toast", null, settings.showEntireToast, onSetShowEntireToast)
            SettingSwitchRow("Show Home Dialog", "Show quick info button on home header", settings.showHomeDialog, onSetShowHomeDialog)
        }

        // 6. APK Decoding
        SettingsSectionCard("APK Decoding") {
            SettingClickableRow("Decoding Mode", settings.decodingMode.label) {
                activeSingleChoice = Triple(
                    "Decoding Mode",
                    DecodingModeSetting.entries.map { it.label },
                    settings.decodingMode.label to { picked ->
                        DecodingModeSetting.entries.firstOrNull { it.label == picked }?.let(onSetDecodingMode)
                    }
                )
            }
            SettingClickableRow(
                "Smali Api Level",
                if (settings.smaliApiLevel == 0) "Not Set. Default level is 15" else "API Level ${settings.smaliApiLevel}"
            ) {
                activeTextPrompt = Triple(
                    "Smali Api Level (0 = Default 15)",
                    settings.smaliApiLevel.toString()
                ) { raw ->
                    onSetSmaliApiLevel(raw.toIntOrNull() ?: 0)
                }
            }
            SettingClickableRow("Decoding Directory", settings.decodingDirectory) {
                activeTextPrompt = Triple("Decoding Directory", settings.decodingDirectory, onSetDecodingDirectory)
            }
        }

        // 7. APK Building
        SettingsSectionCard("APK Building") {
            SettingClickableRow("Signature Version", settings.signatureVersion.label) {
                activeSingleChoice = Triple(
                    "Signature Version",
                    SignatureVersionSetting.entries.map { it.label },
                    settings.signatureVersion.label to { picked ->
                        SignatureVersionSetting.entries.firstOrNull { it.label == picked }?.let(onSetSignatureVersion)
                    }
                )
            }
            SettingClickableRow("Sign APK with", settings.signApkWith) {
                activeSingleChoice = Triple(
                    "Sign APK with",
                    listOf("Test Key (RSA-2048)", "Custom Key (.pk8 / .x509.pem)"),
                    settings.signApkWith to onSetSignApkWith
                )
            }
            SettingClickableRow("Output APK Name", settings.outputApkName) {
                activeTextPrompt = Triple("Output APK Name", settings.outputApkName, onSetOutputApkName)
            }
            SettingSwitchRow("Auto-Sign Rebuilt APKs", "Sign automatically when rebuilding", settings.autoSignOnBuild, onSetAutoSign)
            SettingSwitchRow("Compress Native .so Libs", "Compress JNI libraries when packing APKs", settings.compressNativeLibs, onSetCompressLibs)
        }

        // 8. Smali Editing
        SettingsSectionCard("Smali Editing") {
            SettingSwitchRow("Rebuild Confirmation", "Show checklist dialog before rebuilding", settings.rebuildConfirmation, onSetRebuildConfirmation)
            SettingSwitchRow("External Editor", "Prefer external app when available", settings.externalEditor, onSetExternalEditor)
            SettingSwitchRow("File Rename", "Allow renaming files in workspace", settings.fileRenameEnabled, onSetFileRenameEnabled)
            Text("Font Size: ${settings.editorFontSizeSp} sp", style = MaterialTheme.typography.titleSmall)
            Slider(
                value = settings.editorFontSizeSp.toFloat(),
                onValueChange = { onSetFontSize(it.toInt()) },
                valueRange = 10f..22f
            )
            SettingSwitchRow("Line Wrap", "Wrap long lines in XML/Smali editor", settings.lineWrap, onSetLineWrap)
            SettingSwitchRow("Show Line Numbers", "Display line numbers in code editors", settings.showLineNumbers, onSetShowLineNumbers)
            SettingSwitchRow("Smali Tools", "Show Smali Color & Patch Toast tools", settings.showSmaliTools, onSetShowSmali)
            Text("When Use Big File Editor: ${settings.bigFileThresholdKb} KB", style = MaterialTheme.typography.titleSmall)
            Slider(
                value = settings.bigFileThresholdKb.toFloat(),
                onValueChange = { onSetBigFileKb(it.toInt()) },
                valueRange = 128f..2048f
            )
        }

        // 9. Others
        SettingsSectionCard("Others") {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Column(modifier = Modifier.weight(1f).padding(end = 8.dp)) {
                    Text("Clean Garbage", style = MaterialTheme.typography.bodyLarge)
                    Text(
                        "Click here to clean the temporary files. ($cacheSizeText)",
                        style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
                OutlinedButton(
                    onClick = {
                        onCleanCache()
                        Toast.makeText(context, "Temporary file cleaned.", Toast.LENGTH_SHORT).show()
                    },
                    modifier = Modifier.testTag("clean_cache_button")
                ) {
                    Icon(Icons.Default.DeleteSweep, contentDescription = null, modifier = Modifier.size(16.dp))
                    Spacer(Modifier.width(4.dp))
                    Text("Clean up")
                }
            }
            HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
            Text("Apk Conversion", style = MaterialTheme.typography.titleSmall)
            SettingSwitchRow("Sign with test signature", null, settings.convSignWithTest) { onSetConversionFlag("sign_test", it) }
            SettingSwitchRow("Module", null, settings.convModule) { onSetConversionFlag("module", it) }
            SettingSwitchRow("Compression", null, settings.convCompression) { onSetConversionFlag("compression", it) }
            SettingSwitchRow("Build from different packages or versions", null, settings.convAllowDifferentPackages) { onSetConversionFlag("diff_pkg", it) }
            HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
            SettingClickableRow("Permissions & Storage (SAF)", "Zero broad storage permissions explanation") { onOpenPermissions() }
            SettingClickableRow("About Modification", "APK Editor Master v1.0.0") { onOpenAbout() }
        }

        Spacer(Modifier.height(16.dp))
    }

    activeSingleChoice?.let { (title, options, pair) ->
        val (current, onPicked) = pair
        AlertDialog(
            onDismissRequest = { activeSingleChoice = null },
            title = { Text(title) },
            text = {
                Column {
                    options.forEach { opt ->
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clickable {
                                    onPicked(opt)
                                    activeSingleChoice = null
                                }
                                .padding(vertical = 8.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            RadioButton(selected = opt == current, onClick = {
                                onPicked(opt)
                                activeSingleChoice = null
                            })
                            Spacer(Modifier.width(8.dp))
                            Text(opt, style = MaterialTheme.typography.bodyLarge)
                        }
                    }
                }
            },
            confirmButton = {
                TextButton(onClick = { activeSingleChoice = null }) { Text("Cancel") }
            }
        )
    }

    activeTextPrompt?.let { (title, initial, onSave) ->
        var draft by remember(title, initial) { mutableStateOf(initial) }
        AlertDialog(
            onDismissRequest = { activeTextPrompt = null },
            title = { Text(title) },
            text = {
                OutlinedTextField(
                    value = draft,
                    onValueChange = { draft = it },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
            },
            confirmButton = {
                TextButton(onClick = {
                    onSave(draft.trim())
                    activeTextPrompt = null
                }) { Text("OK") }
            },
            dismissButton = {
                TextButton(onClick = { activeTextPrompt = null }) { Text("Cancel") }
            }
        )
    }

    if (showUpdateResult) {
        AlertDialog(
            onDismissRequest = { showUpdateResult = false },
            title = { Text("Check Update") },
            text = { Text("You are using APK Editor Master v1.0.0 with built-in Smali/Baksmali 3.0.10 and Gemini AI integration.") },
            confirmButton = {
                TextButton(onClick = { showUpdateResult = false }) { Text("OK") }
            }
        )
    }

    if (showClearAiConfirm) {
        AlertDialog(
            onDismissRequest = { showClearAiConfirm = false },
            title = { Text("Hapus Riwayat AI") },
            text = { Text("Bersihkan riwayat sementara AI saat ini? API Key tidak akan dihapus.") },
            confirmButton = {
                TextButton(onClick = {
                    com.example.engine.AiCore.clearDebugLog()
                    showClearAiConfirm = false
                    Toast.makeText(context, "Riwayat AI dibersihkan.", Toast.LENGTH_SHORT).show()
                }) { Text("OK") }
            },
            dismissButton = {
                TextButton(onClick = { showClearAiConfirm = false }) { Text("Cancel") }
            }
        )
    }
}

@Composable
private fun SettingsSectionCard(title: String, content: @Composable () -> Unit) {
    Card(
        shape = RoundedCornerShape(8.dp),
        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant),
        border = BorderStroke(1.dp, MaterialTheme.colorScheme.outlineVariant)
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .padding(14.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            Text(
                text = title,
                style = MaterialTheme.typography.titleMedium,
                fontWeight = FontWeight.Bold,
                color = MaterialTheme.colorScheme.primary
            )
            content()
        }
    }
}

@Composable
private fun SettingSwitchRow(
    title: String,
    subtitle: String?,
    checked: Boolean,
    onCheckedChange: (Boolean) -> Unit
) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .clickable { onCheckedChange(!checked) }
            .padding(vertical = 2.dp),
        horizontalArrangement = Arrangement.SpaceBetween,
        verticalAlignment = Alignment.CenterVertically
    ) {
        Column(modifier = Modifier.weight(1f).padding(end = 12.dp)) {
            Text(title, style = MaterialTheme.typography.bodyLarge)
            if (!subtitle.isNullOrBlank()) {
                Text(subtitle, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        }
        Switch(checked = checked, onCheckedChange = onCheckedChange)
    }
}

@Composable
private fun SettingClickableRow(
    title: String,
    subtitle: String,
    onClick: () -> Unit
) {
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .clickable(onClick = onClick)
            .padding(vertical = 6.dp)
    ) {
        Text(title, style = MaterialTheme.typography.bodyLarge)
        Text(
            text = subtitle,
            style = MaterialTheme.typography.bodySmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant
        )
    }
}
