package com.example.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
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
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.AutoFixHigh
import androidx.compose.material.icons.filled.ContentCopy
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material.icons.filled.DeleteSweep
import androidx.compose.material.icons.filled.Visibility
import androidx.compose.material.icons.filled.VisibilityOff
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.FilterChip
import androidx.compose.material3.FloatingActionButton
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Slider
import androidx.compose.material3.Surface
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.text.input.VisualTransformation
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.R
import com.example.data.EditorSettings
import com.example.data.PatchTemplate
import com.example.engine.ColorSmaliUtils
import com.example.engine.GeminiRestClient
import com.example.ui.components.MonospaceCodePanel
import com.example.ui.components.ToolTopAppBar
import com.example.ui.components.copyToClipboard
import com.example.ui.theme.JetBrainsMonoFamily
import com.example.ui.theme.ThemeMode

@Composable
fun ColorConverterScreen(
    aiSuggestedColorHex: String? = null,
    onConsumeAiColorHex: () -> Unit = {},
    onOpenAiAssistant: () -> Unit = {},
    onBack: () -> Unit
) {
    val context = LocalContext.current
    var alpha by remember { mutableIntStateOf(255) }
    var red by remember { mutableIntStateOf(45) }
    var green by remember { mutableIntStateOf(212) }
    var blue by remember { mutableIntStateOf(191) }
    var hexInput by remember { mutableStateOf("#FF2DD4BF") }
    var smaliInput by remember { mutableStateOf("-0xd22b41") }

    val colorInt = ColorSmaliUtils.argbToInt(alpha, red, green, blue)
    val hexOut = ColorSmaliUtils.intToHex(colorInt)
    val smaliSigned = ColorSmaliUtils.intToSmaliConst(colorInt)
    val smaliUnsigned = ColorSmaliUtils.intToSmaliUnsigned(colorInt)

    fun syncFromInt(c: Int) {
        alpha = (c ushr 24) and 0xFF
        red = (c ushr 16) and 0xFF
        green = (c ushr 8) and 0xFF
        blue = c and 0xFF
        hexInput = ColorSmaliUtils.intToHex(c)
        smaliInput = ColorSmaliUtils.intToSmaliConst(c)
    }

    LaunchedEffect(aiSuggestedColorHex) {
        val hex = aiSuggestedColorHex
        if (!hex.isNullOrBlank()) {
            ColorSmaliUtils.parseHexColor(hex)?.let { syncFromInt(it) }
            onConsumeAiColorHex()
        }
    }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = stringResource(R.string.action_color_converter),
                subtitle = "ARGB ↔ Hex ↔ Smali const",
                onBack = onBack,
                actions = {
                    IconButton(
                        onClick = onOpenAiAssistant,
                        modifier = Modifier.testTag("color_ai_button")
                    ) {
                        Icon(Icons.Default.AutoFixHigh, contentDescription = "AI Color Generator")
                    }
                }
            )
        }
    ) { pad ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(pad)
                .padding(16.dp)
                .verticalScroll(rememberScrollState()),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(92.dp)
                    .clip(RoundedCornerShape(20.dp))
                    .background(Color(colorInt))
                    .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(20.dp)),
                contentAlignment = Alignment.Center
            ) {
                Surface(
                    color = Color.Black.copy(alpha = 0.55f),
                    shape = RoundedCornerShape(10.dp)
                ) {
                    Text(
                        text = "$hexOut  •  $smaliSigned",
                        fontFamily = JetBrainsMonoFamily,
                        color = Color.White,
                        modifier = Modifier.padding(horizontal = 12.dp, vertical = 6.dp)
                    )
                }
            }

            ArgbSlider("A", alpha) { alpha = it; syncFromInt(ColorSmaliUtils.argbToInt(it, red, green, blue)) }
            ArgbSlider("R", red) { red = it; syncFromInt(ColorSmaliUtils.argbToInt(alpha, it, green, blue)) }
            ArgbSlider("G", green) { green = it; syncFromInt(ColorSmaliUtils.argbToInt(alpha, red, it, blue)) }
            ArgbSlider("B", blue) { blue = it; syncFromInt(ColorSmaliUtils.argbToInt(alpha, red, green, it)) }

            OutlinedTextField(
                value = hexInput,
                onValueChange = {
                    hexInput = it
                    ColorSmaliUtils.parseHexColor(it)?.let { parsed -> syncFromInt(parsed) }
                },
                label = { Text("ARGB Hex (#AARRGGBB or #RRGGBB)") },
                trailingIcon = {
                    IconButton(onClick = { copyToClipboard(context, "Hex Color", hexOut) }) {
                        Icon(Icons.Default.ContentCopy, contentDescription = stringResource(R.string.cd_copy))
                    }
                },
                singleLine = true,
                modifier = Modifier.fillMaxWidth().testTag("color_hex_input")
            )

            OutlinedTextField(
                value = smaliInput,
                onValueChange = {
                    smaliInput = it
                    ColorSmaliUtils.parseSmaliLiteral(it)?.let { parsed -> syncFromInt(parsed) }
                },
                label = { Text("Smali Signed Const (e.g. -0xd22b41 or 0xFF2DD4BF)") },
                trailingIcon = {
                    IconButton(onClick = { copyToClipboard(context, "Smali Const", smaliSigned) }) {
                        Icon(Icons.Default.ContentCopy, contentDescription = stringResource(R.string.cd_copy))
                    }
                },
                singleLine = true,
                modifier = Modifier.fillMaxWidth().testTag("color_smali_input")
            )

            Card(
                shape = RoundedCornerShape(16.dp),
                colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.7f))
            ) {
                Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                    Text("Smali & Resource Outputs", style = MaterialTheme.typography.titleMedium)
                    Text("const v0, $smaliSigned", fontFamily = JetBrainsMonoFamily, fontSize = 12.sp)
                    Text("Unsigned Hex: $smaliUnsigned", fontFamily = JetBrainsMonoFamily, fontSize = 12.sp)
                    Text("Signed Decimal: $colorInt", fontFamily = JetBrainsMonoFamily, fontSize = 12.sp)
                }
            }
        }
    }
}

@Composable
private fun ArgbSlider(label: String, value: Int, onChange: (Int) -> Unit) {
    Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
        Text(label, fontFamily = JetBrainsMonoFamily, modifier = Modifier.width(24.dp))
        Slider(
            value = value.toFloat(),
            onValueChange = { onChange(it.toInt()) },
            valueRange = 0f..255f,
            modifier = Modifier.weight(1f)
        )
        Text(value.toString().padStart(3), fontFamily = JetBrainsMonoFamily, modifier = Modifier.width(36.dp))
    }
}

@Composable
fun PatchTemplatesScreen(
    templates: List<PatchTemplate>,
    onSaveTemplate: (PatchTemplate) -> Unit,
    onDeleteTemplate: (String) -> Unit,
    onOpenAiAssistant: () -> Unit = {},
    onBack: () -> Unit
) {
    val context = LocalContext.current
    var showCreate by remember { mutableStateOf(false) }
    var toastMessage by remember { mutableStateOf("Modified by APK Editor Master") }

    val generatedToastSmali = remember(toastMessage) {
        val safe = toastMessage.replace("\"", "\\\"")
        """const-string v0, "$safe"
const/4 v1, 0x1
invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
move-result-object v0
invoke-virtual {v0}, Landroid/widget/Toast;->show()V"""
    }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = stringResource(R.string.action_patch_templates),
                subtitle = "${templates.size} snippet(s)",
                onBack = onBack,
                actions = {
                    IconButton(
                        onClick = onOpenAiAssistant,
                        modifier = Modifier.testTag("patch_ai_button")
                    ) {
                        Icon(Icons.Default.AutoFixHigh, contentDescription = "AI Patch Generator")
                    }
                }
            )
        },
        floatingActionButton = {
            FloatingActionButton(
                onClick = { showCreate = true },
                modifier = Modifier.testTag("add_template_fab")
            ) {
                Icon(Icons.Default.Add, contentDescription = stringResource(R.string.cd_add))
            }
        }
    ) { pad ->
        LazyColumn(
            modifier = Modifier.fillMaxSize().padding(pad).padding(horizontal = 16.dp),
            contentPadding = PaddingValues(top = 12.dp, bottom = 88.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            item {
                Card(
                    shape = RoundedCornerShape(16.dp),
                    colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.75f)),
                    border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
                ) {
                    Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Text("Add Patch Toast Generator", style = MaterialTheme.typography.titleMedium)
                        OutlinedTextField(
                            value = toastMessage,
                            onValueChange = { toastMessage = it },
                            label = { Text("In-App Toast Message") },
                            singleLine = true,
                            modifier = Modifier.fillMaxWidth()
                        )
                        MonospaceCodePanel(code = generatedToastSmali, fontSizeSp = 11, lineWrap = true)
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            Button(onClick = { copyToClipboard(context, "Toast Smali", generatedToastSmali) }) {
                                Text("Copy Smali")
                            }
                            OutlinedButton(onClick = {
                                onSaveTemplate(
                                    PatchTemplate(
                                        id = "tpl_${System.currentTimeMillis()}",
                                        label = "Toast: ${toastMessage.take(24)}",
                                        category = "Patch Toast",
                                        content = generatedToastSmali
                                    )
                                )
                            }) { Text("Save as Template") }
                        }
                    }
                }
            }

            items(templates, key = { it.id }) { tpl ->
                Card(
                    shape = RoundedCornerShape(16.dp),
                    colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f)),
                    border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
                ) {
                    Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Column(modifier = Modifier.weight(1f)) {
                                Text(tpl.label, style = MaterialTheme.typography.titleMedium)
                                Text(tpl.category, style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.primary)
                            }
                            Row {
                                IconButton(onClick = { copyToClipboard(context, tpl.label, tpl.content) }) {
                                    Icon(Icons.Default.ContentCopy, contentDescription = stringResource(R.string.cd_copy), modifier = Modifier.size(18.dp))
                                }
                                IconButton(onClick = { onDeleteTemplate(tpl.id) }) {
                                    Icon(Icons.Default.Delete, contentDescription = stringResource(R.string.cd_delete), tint = MaterialTheme.colorScheme.error, modifier = Modifier.size(18.dp))
                                }
                            }
                        }
                        MonospaceCodePanel(code = tpl.content, fontSizeSp = 11, lineWrap = true)
                    }
                }
            }
        }
    }

    if (showCreate) {
        var label by remember { mutableStateOf("") }
        var category by remember { mutableStateOf("Smali") }
        var body by remember { mutableStateOf("") }
        AlertDialog(
            onDismissRequest = { showCreate = false },
            title = { Text("New Patch Template") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedTextField(value = label, onValueChange = { label = it }, label = { Text("Label") }, singleLine = true)
                    OutlinedTextField(value = category, onValueChange = { category = it }, label = { Text("Category") }, singleLine = true)
                    OutlinedTextField(value = body, onValueChange = { body = it }, label = { Text("Content") }, minLines = 3)
                }
            },
            confirmButton = {
                Button(
                    enabled = label.isNotBlank() && body.isNotBlank(),
                    onClick = {
                        onSaveTemplate(PatchTemplate("tpl_${System.currentTimeMillis()}", label.trim(), category.trim(), body))
                        showCreate = false
                    }
                ) { Text("Save") }
            },
            dismissButton = { TextButton(onClick = { showCreate = false }) { Text("Cancel") } }
        )
    }
}

@OptIn(ExperimentalLayoutApi::class)
@Composable
fun SettingsScreen(
    settings: EditorSettings,
    cacheSizeText: String,
    geminiTestStatus: Pair<Boolean, String>? = null,
    onSetThemeMode: (ThemeMode) -> Unit,
    onSetFontSize: (Int) -> Unit,
    onSetLineWrap: (Boolean) -> Unit,
    onSetBigFileKb: (Int) -> Unit,
    onSetShowSmali: (Boolean) -> Unit,
    onSetCompressLibs: (Boolean) -> Unit,
    onSetAutoSign: (Boolean) -> Unit,
    onToggleToolHidden: (String) -> Unit,
    onCleanCache: () -> Unit,
    onSetGeminiApiKey: (String) -> Unit = {},
    onSetGeminiModel: (String) -> Unit = {},
    onTestGeminiConnection: () -> Unit = {},
    modifier: Modifier = Modifier
) {
    var apiKeyDraft by remember { mutableStateOf(settings.geminiApiKey) }
    var modelDraft by remember { mutableStateOf(settings.geminiModel) }
    var showApiKey by remember { mutableStateOf(false) }

    LaunchedEffect(settings.geminiApiKey) {
        if (apiKeyDraft != settings.geminiApiKey) {
            apiKeyDraft = settings.geminiApiKey
        }
    }
    LaunchedEffect(settings.geminiModel) {
        if (modelDraft != settings.geminiModel) {
            modelDraft = settings.geminiModel
        }
    }

    val toggleableTools = listOf(
        ToolIds.SIGN_VERIFY to "Sign & Verify APK",
        ToolIds.ARSC_EDITOR to "ARSC Resource Editor",
        ToolIds.AXML_VIEWER to "AXML Manifest Viewer",
        ToolIds.SPLIT_CONVERTER to "Split APK Converter",
        ToolIds.SO_EDITOR to "SO / ELF Editor",
        ToolIds.DEX_TOOLS to "DEX & String Tools",
        ToolIds.SQLITE_EDITOR to "SQLite DB Editor",
        ToolIds.COLOR_CONVERTER to "Smali Color Converter",
        ToolIds.PATCH_TEMPLATES to "Patch & Toast Studio"
    )

    Column(
        modifier = modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState())
            .padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(14.dp)
    ) {
        Text("Settings", style = MaterialTheme.typography.headlineMedium)

        SettingsSection("Appearance") {
            Text("Theme Mode", style = MaterialTheme.typography.titleSmall)
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                ThemeMode.entries.forEach { mode ->
                    FilterChip(
                        selected = settings.themeMode == mode,
                        onClick = { onSetThemeMode(mode) },
                        label = { Text(mode.name.lowercase().replaceFirstChar { it.uppercase() }) }
                    )
                }
            }
        }

        SettingsSection("AI Assistant (Gemini API)") {
            Text(
                text = "Optional Gemini configuration for AI Studio Feature Prompt, Per-Tool AI Assistants, and Auto-Fix Build Error. All manual APK editing features work offline without an API key.",
                style = MaterialTheme.typography.bodySmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant
            )
            OutlinedTextField(
                value = apiKeyDraft,
                onValueChange = {
                    apiKeyDraft = it
                    onSetGeminiApiKey(it)
                },
                label = { Text("Gemini API Key") },
                placeholder = { Text("AIza...") },
                singleLine = true,
                visualTransformation = if (showApiKey) VisualTransformation.None else PasswordVisualTransformation(),
                keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Password),
                trailingIcon = {
                    IconButton(onClick = { showApiKey = !showApiKey }) {
                        Icon(
                            imageVector = if (showApiKey) Icons.Default.VisibilityOff else Icons.Default.Visibility,
                            contentDescription = if (showApiKey) "Hide API key" else "Show API key"
                        )
                    }
                },
                modifier = Modifier
                    .fillMaxWidth()
                    .testTag("gemini_api_key_input")
            )
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Button(
                    onClick = {
                        onSetGeminiApiKey(apiKeyDraft)
                        onTestGeminiConnection()
                    },
                    enabled = apiKeyDraft.isNotBlank(),
                    modifier = Modifier.testTag("gemini_test_connection_button")
                ) {
                    Icon(Icons.Default.AutoFixHigh, contentDescription = null, modifier = Modifier.size(16.dp))
                    Spacer(Modifier.width(6.dp))
                    Text("Test Connection")
                }
                if (apiKeyDraft.isNotBlank()) {
                    OutlinedButton(
                        onClick = {
                            apiKeyDraft = ""
                            onSetGeminiApiKey("")
                        },
                        modifier = Modifier.testTag("gemini_clear_key_button")
                    ) {
                        Text("Clear Key")
                    }
                }
            }
            geminiTestStatus?.let { (ok, message) ->
                Text(
                    text = message,
                    style = MaterialTheme.typography.bodySmall,
                    color = if (ok) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.error,
                    modifier = Modifier.testTag("gemini_test_status_text")
                )
            }

            Text("Gemini Model", style = MaterialTheme.typography.titleSmall)
            FlowRow(
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                verticalArrangement = Arrangement.spacedBy(4.dp)
            ) {
                GeminiRestClient.PRESET_MODELS.forEach { preset ->
                    FilterChip(
                        selected = modelDraft == preset,
                        onClick = {
                            modelDraft = preset
                            onSetGeminiModel(preset)
                        },
                        label = { Text(preset) },
                        modifier = Modifier.testTag("gemini_model_chip_$preset")
                    )
                }
            }
            OutlinedTextField(
                value = modelDraft,
                onValueChange = {
                    modelDraft = it
                    onSetGeminiModel(it)
                },
                label = { Text("Active Model ID (preset or custom)") },
                singleLine = true,
                modifier = Modifier
                    .fillMaxWidth()
                    .testTag("gemini_custom_model_input")
            )
        }

        SettingsSection("Code Editor") {
            Text("Font Size: ${settings.editorFontSizeSp} sp", style = MaterialTheme.typography.titleSmall)
            Slider(
                value = settings.editorFontSizeSp.toFloat(),
                onValueChange = { onSetFontSize(it.toInt()) },
                valueRange = 10f..22f
            )
            SettingSwitchRow("Line Wrap", "Wrap long lines in XML/Smali editor", settings.lineWrap, onSetLineWrap)
            SettingSwitchRow("Smali Tools", "Show Smali Color & Patch Studio tools", settings.showSmaliTools, onSetShowSmali)
            Text("Big File Threshold: ${settings.bigFileThresholdKb} KB", style = MaterialTheme.typography.titleSmall)
            Slider(
                value = settings.bigFileThresholdKb.toFloat(),
                onValueChange = { onSetBigFileKb(it.toInt()) },
                valueRange = 128f..2048f
            )
        }

        SettingsSection("Build & Signing") {
            SettingSwitchRow("Auto-Sign Rebuilt APKs", "Sign with RSA-2048 JAR v1 test key on build", settings.autoSignOnBuild, onSetAutoSign)
            SettingSwitchRow("Compress Native .so Libs", "Compress JNI libraries when packing APKs", settings.compressNativeLibs, onSetCompressLibs)
        }

        SettingsSection("Dashboard Tool Visibility") {
            toggleableTools.forEach { (id, title) ->
                SettingSwitchRow(
                    title = title,
                    subtitle = null,
                    checked = id !in settings.hiddenToolIds,
                    onCheckedChange = { onToggleToolHidden(id) }
                )
            }
        }

        SettingsSection("Storage & Maintenance") {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Column {
                    Text("Temporary Cache & Exports", style = MaterialTheme.typography.titleSmall)
                    Text("Currently using $cacheSizeText", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
                OutlinedButton(onClick = onCleanCache, modifier = Modifier.testTag("clean_cache_button")) {
                    Icon(Icons.Default.DeleteSweep, contentDescription = null, modifier = Modifier.size(16.dp))
                    Spacer(Modifier.width(6.dp))
                    Text("Clean")
                }
            }
        }

        SettingsSection("About") {
            Text("APK Editor Master v1.0.0", style = MaterialTheme.typography.titleSmall)
            Text(
                text = "Built with Jetpack Compose & pure Kotlin binary engines for AXML, ARSC, DEX, ELF, JAR v1 signing, Split APK merging, and SQLite editing.",
                style = MaterialTheme.typography.bodySmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant
            )
        }
        Spacer(Modifier.height(16.dp))
    }
}

@Composable
private fun SettingsSection(title: String, content: @Composable () -> Unit) {
    Card(
        shape = RoundedCornerShape(18.dp),
        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.65f)),
        border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
    ) {
        Column(modifier = Modifier.fillMaxWidth().padding(14.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Text(title, style = MaterialTheme.typography.titleMedium, color = MaterialTheme.colorScheme.primary)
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
        modifier = Modifier.fillMaxWidth(),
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
