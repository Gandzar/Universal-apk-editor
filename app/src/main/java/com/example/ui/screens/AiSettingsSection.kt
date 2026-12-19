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
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.AutoFixHigh
import androidx.compose.material.icons.filled.BugReport
import androidx.compose.material.icons.filled.FileDownload
import androidx.compose.material.icons.filled.FileUpload
import androidx.compose.material.icons.filled.Sync
import androidx.compose.material.icons.filled.Visibility
import androidx.compose.material.icons.filled.VisibilityOff
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.FilterChip
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.RadioButton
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
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.text.input.VisualTransformation
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.data.AiOperatingMode
import com.example.data.EditorSettings
import com.example.engine.AiCore
import com.example.engine.AiFeatureSlot
import com.example.engine.AiProviderCatalog
import com.example.engine.AiSlotConfig
import com.example.ui.components.SearchField
import com.example.ui.components.copyToClipboard
import com.example.ui.theme.JetBrainsMonoFamily

@OptIn(ExperimentalLayoutApi::class)
@Composable
fun AiMultiProviderSettingsContent(
    settings: EditorSettings,
    testStatus: Pair<Boolean, String>?,
    syncStatus: String?,
    onSetAiEnabled: (Boolean) -> Unit,
    onSetAiDefaultMode: (AiOperatingMode) -> Unit,
    onSetAiResponseLanguage: (String) -> Unit,
    onSetAiConfirmBeforeWrite: (Boolean) -> Unit,
    onSetUndoMaxSteps: (Int) -> Unit,
    onSetUndoMaxSizeMb: (Int) -> Unit,
    onSaveSlotConfig: (isBackup: Boolean, AiSlotConfig) -> Unit,
    onSaveSlotApiKey: (isBackup: Boolean, String) -> Unit,
    onTestSlotConnection: (isBackup: Boolean) -> Unit,
    onSyncSlotModels: (isBackup: Boolean) -> Unit,
    onSetFeatureModel: (AiFeatureSlot, String) -> Unit,
    onImportConfigJson: (String) -> Unit,
    onRequestClearAiHistory: () -> Unit,
    onPickLanguage: () -> Unit
) {
    val context = LocalContext.current
    var editingBackup by remember { mutableIntStateOf(0) } // 0 = Primary, 1 = Backup
    val isBackup = editingBackup == 1
    val activeConfig = if (isBackup) settings.aiBackupConfig else settings.aiPrimaryConfig
    val activeApiKey = if (isBackup) settings.aiBackupApiKey else settings.aiPrimaryApiKey
    val cachedModels = if (isBackup) settings.aiBackupModelsCache else settings.aiPrimaryModelsCache
    val preset = AiProviderCatalog.byId(activeConfig.providerId)

    var keyDraft by remember(editingBackup) { mutableStateOf(activeApiKey) }
    var baseUrlDraft by remember(editingBackup, activeConfig.baseUrl) { mutableStateOf(activeConfig.baseUrl) }
    var modelDraft by remember(editingBackup, activeConfig.modelId) { mutableStateOf(activeConfig.modelId) }
    var sysPromptDraft by remember(editingBackup, activeConfig.systemPrompt) { mutableStateOf(activeConfig.systemPrompt) }
    var headersDraft by remember(editingBackup, activeConfig.customHeadersJson) { mutableStateOf(activeConfig.customHeadersJson) }
    var showKey by remember { mutableStateOf(false) }

    var showProviderPicker by remember { mutableStateOf(false) }
    var showModelPicker by remember { mutableStateOf(false) }
    var showAdvancedParams by remember { mutableStateOf(false) }
    var showFeatureModels by remember { mutableStateOf(false) }
    var showImportDialog by remember { mutableStateOf(false) }
    var showDebugLog by remember { mutableStateOf(false) }

    LaunchedEffect(activeApiKey, editingBackup) {
        if (keyDraft != activeApiKey) keyDraft = activeApiKey
    }

    Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
        // Master toggle
        Row(
            modifier = Modifier.fillMaxWidth().clickable { onSetAiEnabled(!settings.aiEnabled) },
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically
        ) {
            Column(modifier = Modifier.weight(1f).padding(end = 12.dp)) {
                Text("AI Master ON/OFF", style = MaterialTheme.typography.bodyLarge)
                Text(
                    "Nonaktifkan untuk mode manual murni tanpa panggilan jaringan AI",
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
            Switch(checked = settings.aiEnabled, onCheckedChange = onSetAiEnabled)
        }

        Text("Mode default", style = MaterialTheme.typography.titleSmall)
        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            AiOperatingMode.entries.forEach { mode ->
                FilterChip(
                    selected = settings.aiDefaultMode == mode,
                    onClick = { onSetAiDefaultMode(mode) },
                    label = { Text(mode.label) }
                )
            }
        }

        Column(
            modifier = Modifier.fillMaxWidth().clickable { onPickLanguage() }.padding(vertical = 4.dp)
        ) {
            Text("Bahasa jawaban AI", style = MaterialTheme.typography.bodyLarge)
            Text(settings.aiResponseLanguage, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }

        Row(
            modifier = Modifier.fillMaxWidth().clickable { onSetAiConfirmBeforeWrite(!settings.aiConfirmBeforeWrite) },
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically
        ) {
            Column(modifier = Modifier.weight(1f).padding(end = 12.dp)) {
                Text("Konfirmasi sebelum menulis", style = MaterialTheme.typography.bodyLarge)
                Text("Tampilkan diff & persetujuan sebelum AI mengubah berkas", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            Switch(checked = settings.aiConfirmBeforeWrite, onCheckedChange = onSetAiConfirmBeforeWrite)
        }

        Text(
            "Batas snapshot Undo: ${settings.undoMaxSteps} langkah / ${settings.undoMaxSizeMb} MB",
            style = MaterialTheme.typography.titleSmall
        )
        Slider(value = settings.undoMaxSteps.toFloat(), onValueChange = { onSetUndoMaxSteps(it.toInt()) }, valueRange = 20f..500f)
        Slider(value = settings.undoMaxSizeMb.toFloat(), onValueChange = { onSetUndoMaxSizeMb(it.toInt()) }, valueRange = 50f..1000f)

        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)

        // Slot switcher: Primary -> Backup -> Manual
        Text("Provider & API (Primary → Backup → Manual)", style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold)
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            FilterChip(
                selected = !isBackup,
                onClick = { editingBackup = 0 },
                label = { Text("Primary (${AiProviderCatalog.byId(settings.aiPrimaryConfig.providerId).displayName.substringBefore(" ")})") },
                modifier = Modifier.testTag("ai_slot_primary_chip")
            )
            FilterChip(
                selected = isBackup,
                onClick = { editingBackup = 1 },
                label = { Text("Backup") },
                modifier = Modifier.testTag("ai_slot_backup_chip")
            )
        }

        Surface(
            shape = RoundedCornerShape(8.dp),
            color = MaterialTheme.colorScheme.surface,
            border = BorderStroke(1.dp, MaterialTheme.colorScheme.outlineVariant),
            modifier = Modifier
                .fillMaxWidth()
                .clickable { showProviderPicker = true }
                .testTag("ai_provider_picker_button")
        ) {
            Column(modifier = Modifier.padding(12.dp)) {
                Text(preset.displayName, style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold)
                Text(
                    "${preset.protocol.label} • ${activeConfig.baseUrl.ifBlank { "Isi Base URL" }}",
                    style = MaterialTheme.typography.labelSmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
            }
        }

        OutlinedTextField(
            value = keyDraft,
            onValueChange = {
                keyDraft = it
                onSaveSlotApiKey(isBackup, it)
            },
            label = { Text(if (preset.requiresApiKey) "API Key (terenkripsi Keystore AES-GCM)" else "API Key (opsional untuk server lokal)") },
            placeholder = { Text(if (preset.requiresApiKey) "Tempel API key..." else "Kosongkan jika tanpa auth") },
            singleLine = true,
            visualTransformation = if (showKey) VisualTransformation.None else PasswordVisualTransformation(),
            keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Password),
            trailingIcon = {
                IconButton(onClick = { showKey = !showKey }) {
                    Icon(
                        imageVector = if (showKey) Icons.Default.VisibilityOff else Icons.Default.Visibility,
                        contentDescription = if (showKey) "Sembunyikan key" else "Tampilkan key"
                    )
                }
            },
            modifier = Modifier.fillMaxWidth().testTag("gemini_api_key_input")
        )

        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            Button(
                onClick = {
                    onSaveSlotApiKey(isBackup, keyDraft)
                    onTestSlotConnection(isBackup)
                },
                modifier = Modifier.weight(1f).testTag("gemini_test_connection_button")
            ) {
                Icon(Icons.Default.AutoFixHigh, contentDescription = null, modifier = Modifier.size(16.dp))
                Spacer(Modifier.width(4.dp))
                Text("Tes Koneksi", maxLines = 1)
            }
            OutlinedButton(
                onClick = {
                    onSaveSlotApiKey(isBackup, keyDraft)
                    onSyncSlotModels(isBackup)
                },
                modifier = Modifier.weight(1f).testTag("ai_sync_models_button")
            ) {
                Icon(Icons.Default.Sync, contentDescription = null, modifier = Modifier.size(16.dp))
                Spacer(Modifier.width(4.dp))
                Text("Sinkronkan API", maxLines = 1)
            }
        }

        testStatus?.let { (ok, msg) ->
            Text(
                text = msg,
                style = MaterialTheme.typography.bodySmall,
                color = if (ok) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.error,
                modifier = Modifier.testTag("gemini_test_status_text")
            )
        }
        syncStatus?.let { msg ->
            Text(
                text = msg,
                style = MaterialTheme.typography.bodySmall,
                color = MaterialTheme.colorScheme.secondary
            )
        }

        // Model selection row (searchable picker + manual override)
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(8.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            OutlinedTextField(
                value = modelDraft,
                onValueChange = {
                    modelDraft = it
                    onSaveSlotConfig(isBackup, activeConfig.copy(modelId = it.trim()))
                },
                label = { Text("Model aktif") },
                singleLine = true,
                modifier = Modifier.weight(1f).testTag("gemini_custom_model_input")
            )
            OutlinedButton(
                onClick = { showModelPicker = true },
                modifier = Modifier.testTag("ai_open_model_picker")
            ) {
                Text(if (cachedModels.isNotEmpty()) "Pilih (${cachedModels.size})" else "Daftar")
            }
        }

        // Expandable advanced parameters
        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            FilterChip(
                selected = showAdvancedParams,
                onClick = { showAdvancedParams = !showAdvancedParams },
                label = { Text("Parameter Lanjut") }
            )
            FilterChip(
                selected = showFeatureModels,
                onClick = { showFeatureModels = !showFeatureModels },
                label = { Text("Model per Fitur") }
            )
        }

        if (showAdvancedParams) {
            OutlinedTextField(
                value = baseUrlDraft,
                onValueChange = {
                    baseUrlDraft = it
                    onSaveSlotConfig(isBackup, activeConfig.copy(baseUrl = it.trim()))
                },
                label = { Text("Base URL") },
                singleLine = true,
                modifier = Modifier.fillMaxWidth()
            )
            Text("Temperature: ${"%.2f".format(activeConfig.temperature)}", style = MaterialTheme.typography.bodySmall)
            Slider(
                value = activeConfig.temperature,
                onValueChange = { onSaveSlotConfig(isBackup, activeConfig.copy(temperature = it)) },
                valueRange = 0f..1.5f
            )
            Text("Max Tokens: ${activeConfig.maxTokens} • Timeout: ${activeConfig.timeoutSec} dtk", style = MaterialTheme.typography.bodySmall)
            Slider(
                value = activeConfig.maxTokens.toFloat(),
                onValueChange = { onSaveSlotConfig(isBackup, activeConfig.copy(maxTokens = it.toInt())) },
                valueRange = 256f..16384f
            )
            Slider(
                value = activeConfig.timeoutSec.toFloat(),
                onValueChange = { onSaveSlotConfig(isBackup, activeConfig.copy(timeoutSec = it.toInt())) },
                valueRange = 15f..120f
            )
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Text("Streaming SSE", style = MaterialTheme.typography.bodyMedium)
                Switch(
                    checked = activeConfig.streamingEnabled,
                    onCheckedChange = { onSaveSlotConfig(isBackup, activeConfig.copy(streamingEnabled = it)) }
                )
            }
            OutlinedTextField(
                value = sysPromptDraft,
                onValueChange = {
                    sysPromptDraft = it
                    onSaveSlotConfig(isBackup, activeConfig.copy(systemPrompt = it))
                },
                label = { Text("System Prompt tambahan") },
                minLines = 2,
                modifier = Modifier.fillMaxWidth()
            )
            OutlinedTextField(
                value = headersDraft,
                onValueChange = {
                    headersDraft = it
                    onSaveSlotConfig(isBackup, activeConfig.copy(customHeadersJson = it))
                },
                label = { Text("Header kustom JSON (opsional)") },
                placeholder = { Text("{\"X-Custom-Header\":\"value\"}") },
                singleLine = true,
                modifier = Modifier.fillMaxWidth()
            )
        }

        if (showFeatureModels) {
            AiFeatureSlot.entries.forEach { slot ->
                var fDraft by remember(slot, settings.aiFeatureModels[slot]) {
                    mutableStateOf(settings.aiFeatureModels[slot].orEmpty())
                }
                OutlinedTextField(
                    value = fDraft,
                    onValueChange = {
                        fDraft = it
                        onSetFeatureModel(slot, it)
                    },
                    label = { Text("Model untuk ${slot.label} (kosong = Primary)") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
            }
        }

        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)

        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            OutlinedButton(onClick = {
                val json = AiProviderCatalog.exportConfigWithoutKeys(
                    primary = settings.aiPrimaryConfig,
                    backup = settings.aiBackupConfig,
                    featureModels = settings.aiFeatureModels
                )
                copyToClipboard(context, "Konfigurasi AI (tanpa API key)", json)
                Toast.makeText(context, "JSON konfigurasi AI disalin (tanpa API key).", Toast.LENGTH_SHORT).show()
            }) {
                Icon(Icons.Default.FileUpload, contentDescription = null, modifier = Modifier.size(16.dp))
                Spacer(Modifier.width(4.dp))
                Text("Export JSON")
            }
            OutlinedButton(onClick = { showImportDialog = true }) {
                Icon(Icons.Default.FileDownload, contentDescription = null, modifier = Modifier.size(16.dp))
                Spacer(Modifier.width(4.dp))
                Text("Import JSON")
            }
            OutlinedButton(onClick = { showDebugLog = true }) {
                Icon(Icons.Default.BugReport, contentDescription = null, modifier = Modifier.size(16.dp))
                Spacer(Modifier.width(4.dp))
                Text("Log Debug")
            }
        }

        Column(
            modifier = Modifier.fillMaxWidth().clickable { onRequestClearAiHistory() }.padding(vertical = 4.dp)
        ) {
            Text("Riwayat AI (hapus)", style = MaterialTheme.typography.bodyLarge)
            Text("Hapus cache log debug AI lokal (API Key tetap aman)", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        Text(
            "Prompt Library (40+ prompt bawaan) & AI Hub Chat hadir di Fase 5.",
            style = MaterialTheme.typography.labelSmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant
        )
    }

    if (showProviderPicker) {
        var q by remember { mutableStateOf("") }
        val filtered = remember(q) {
            if (q.isBlank()) AiProviderCatalog.ALL
            else AiProviderCatalog.ALL.filter {
                it.displayName.contains(q, true) || it.protocol.label.contains(q, true)
            }
        }
        AlertDialog(
            onDismissRequest = { showProviderPicker = false },
            title = { Text("Pilih AI Provider (23)") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    SearchField(query = q, onQueryChange = { q = it }, placeholder = "Cari provider...")
                    LazyColumn(modifier = Modifier.heightIn(max = 360.dp)) {
                        items(filtered, key = { it.id }) { p ->
                            Row(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .clickable {
                                        val next = activeConfig.copy(
                                            providerId = p.id,
                                            baseUrl = p.defaultBaseUrl,
                                            modelId = p.defaultModel
                                        )
                                        baseUrlDraft = next.baseUrl
                                        modelDraft = next.modelId
                                        onSaveSlotConfig(isBackup, next)
                                        showProviderPicker = false
                                    }
                                    .padding(vertical = 8.dp),
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                RadioButton(selected = p.id == activeConfig.providerId, onClick = null)
                                Spacer(Modifier.width(8.dp))
                                Column(modifier = Modifier.weight(1f)) {
                                    Text(p.displayName, style = MaterialTheme.typography.bodyMedium, fontWeight = FontWeight.SemiBold)
                                    Text(p.protocol.label, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                }
                            }
                        }
                    }
                }
            },
            confirmButton = { TextButton(onClick = { showProviderPicker = false }) { Text("Cancel") } }
        )
    }

    if (showModelPicker) {
        var q by remember { mutableStateOf("") }
        val sourceList = remember(cachedModels, preset) {
            if (cachedModels.isNotEmpty()) cachedModels
            else listOfNotNull(preset.defaultModel.takeIf { it.isNotBlank() })
        }
        val filtered = remember(q, sourceList) {
            if (q.isBlank()) sourceList else sourceList.filter { it.contains(q, true) }
        }
        AlertDialog(
            onDismissRequest = { showModelPicker = false },
            title = { Text("Pilih Model (${sourceList.size})") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    SearchField(query = q, onQueryChange = { q = it }, placeholder = "Cari model hasil sinkronisasi...")
                    if (cachedModels.isEmpty()) {
                        Text(
                            "Tekan \"Sinkronkan API\" untuk memuat daftar lengkap model dari endpoint /models.",
                            style = MaterialTheme.typography.bodySmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                    LazyColumn(modifier = Modifier.heightIn(max = 320.dp)) {
                        items(filtered) { m ->
                            Row(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .clickable {
                                        modelDraft = m
                                        onSaveSlotConfig(isBackup, activeConfig.copy(modelId = m))
                                        showModelPicker = false
                                    }
                                    .padding(vertical = 8.dp),
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                RadioButton(selected = m == activeConfig.modelId, onClick = null)
                                Spacer(Modifier.width(8.dp))
                                Text(m, fontFamily = JetBrainsMonoFamily, fontSize = 12.sp)
                            }
                        }
                    }
                }
            },
            confirmButton = { TextButton(onClick = { showModelPicker = false }) { Text("Cancel") } }
        )
    }

    if (showImportDialog) {
        var jsonInput by remember { mutableStateOf("") }
        AlertDialog(
            onDismissRequest = { showImportDialog = false },
            title = { Text("Import Konfigurasi AI (tanpa key)") },
            text = {
                OutlinedTextField(
                    value = jsonInput,
                    onValueChange = { jsonInput = it },
                    label = { Text("Tempel JSON konfigurasi") },
                    minLines = 5,
                    modifier = Modifier.fillMaxWidth()
                )
            },
            confirmButton = {
                TextButton(onClick = {
                    onImportConfigJson(jsonInput)
                    showImportDialog = false
                }) { Text("OK") }
            },
            dismissButton = {
                TextButton(onClick = { showImportDialog = false }) { Text("Cancel") }
            }
        )
    }

    if (showDebugLog) {
        val entries = remember { AiCore.getDebugLog() }
        AlertDialog(
            onDismissRequest = { showDebugLog = false },
            title = { Text("Log Debug AI (tanpa API key)") },
            text = {
                if (entries.isEmpty()) {
                    Text("Belum ada aktivitas AI.")
                } else {
                    LazyColumn(modifier = Modifier.heightIn(max = 320.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                        items(entries) { e ->
                            Text(
                                text = "[${e.level}] ${e.providerId}/${e.modelId}: ${e.message}",
                                fontFamily = JetBrainsMonoFamily,
                                fontSize = 10.sp
                            )
                        }
                    }
                }
            },
            confirmButton = { TextButton(onClick = { showDebugLog = false }) { Text("Close") } },
            dismissButton = {
                TextButton(onClick = {
                    AiCore.clearDebugLog()
                    showDebugLog = false
                }) { Text("Clear") }
            }
        )
    }
}
