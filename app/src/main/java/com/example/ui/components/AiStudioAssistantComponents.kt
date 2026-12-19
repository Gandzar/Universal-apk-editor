package com.example.ui.components

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.Send
import androidx.compose.material.icons.filled.AutoFixHigh
import androidx.compose.material.icons.filled.Build
import androidx.compose.material.icons.filled.Check
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.ContentCopy
import androidx.compose.material.icons.filled.ErrorOutline
import androidx.compose.material.icons.filled.Key
import androidx.compose.material.icons.filled.PlayArrow
import androidx.compose.material.icons.filled.Save
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.AssistChip
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Surface
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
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
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.engine.AiArscPatch
import com.example.engine.AiFeaturePlan
import com.example.engine.AiToolAssistResult
import com.example.engine.AiToolTarget
import com.example.engine.AiWorkspaceOpType
import com.example.engine.ColorSmaliUtils
import com.example.ui.theme.JetBrainsMonoFamily

sealed interface AiFeaturePlanUiState {
    data object Idle : AiFeaturePlanUiState
    data object MissingApiKey : AiFeaturePlanUiState
    data object Planning : AiFeaturePlanUiState
    data class PlanReady(val plan: AiFeaturePlan) : AiFeaturePlanUiState
    data object Applying : AiFeaturePlanUiState
    data class Error(val message: String) : AiFeaturePlanUiState
}

sealed interface AiToolAssistUiState {
    data object Closed : AiToolAssistUiState
    data class Open(
        val target: AiToolTarget,
        val prompt: String = "",
        val isLoading: Boolean = false,
        val missingApiKey: Boolean = false,
        val result: AiToolAssistResult? = null,
        val error: String? = null
    ) : AiToolAssistUiState
}

@Composable
fun AiCommandPromptCard(
    activeModel: String,
    hasApiKey: Boolean,
    onRunCommand: (String) -> Unit,
    onOpenSettings: () -> Unit,
    modifier: Modifier = Modifier
) {
    var commandText by remember { mutableStateOf("") }
    val presets = listOf(
        "Tambah Toast Sambutan" to "Tambahkan patch Toast sambutan saat aplikasi dibuka dan simpan juga ke Patch Studio",
        "Terjemahkan String ARSC" to "Terjemahkan string UI utama pada resources.arsc ke Bahasa Indonesia yang natural",
        "Tambah Config Fitur" to "Tambahkan file assets/ai_features/feature_config.json dengan fitur tema gelap, debug overlay, dan mode pro aktif",
        "Buat Patch Smali Mod" to "Buat file smali_patches/ai_feature_hook.smali dan simpan template untuk log aktivitas & toast custom"
    )

    Card(
        modifier = modifier
            .fillMaxWidth()
            .testTag("ai_studio_command_card"),
        shape = RoundedCornerShape(20.dp),
        colors = CardDefaults.cardColors(
            containerColor = MaterialTheme.colorScheme.primaryContainer.copy(alpha = 0.36f)
        ),
        border = BorderStroke(1.dp, MaterialTheme.colorScheme.primary.copy(alpha = 0.45f))
    ) {
        Column(
            modifier = Modifier.padding(14.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                    modifier = Modifier.weight(1f)
                ) {
                    Icon(
                        imageVector = Icons.Default.AutoFixHigh,
                        contentDescription = null,
                        tint = MaterialTheme.colorScheme.primary
                    )
                    Column {
                        Text(
                            text = "AI Studio Feature Prompt",
                            style = MaterialTheme.typography.titleMedium,
                            color = MaterialTheme.colorScheme.primary
                        )
                        Text(
                            text = "Model: ${activeModel.ifBlank { "gemini-2.5-flash" }}",
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                }
                if (!hasApiKey) {
                    TextButton(
                        onClick = onOpenSettings,
                        modifier = Modifier.testTag("ai_prompt_setup_key_button")
                    ) {
                        Icon(Icons.Default.Key, contentDescription = null, modifier = Modifier.size(16.dp))
                        Spacer(Modifier.width(4.dp))
                        Text("Set API Key")
                    }
                }
            }

            OutlinedTextField(
                value = commandText,
                onValueChange = { commandText = it },
                label = { Text("Perintah AI untuk APK ini") },
                placeholder = { Text("Cth: Tambahkan fitur baru, terjemahkan string ARSC, atau buat patch Smali...") },
                minLines = 2,
                maxLines = 4,
                modifier = Modifier
                    .fillMaxWidth()
                    .testTag("ai_studio_command_input")
            )

            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .horizontalScroll(rememberScrollState()),
                horizontalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                presets.forEach { (label, fullPrompt) ->
                    AssistChip(
                        onClick = { commandText = fullPrompt },
                        label = { Text(label, maxLines = 1) }
                    )
                }
            }

            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.End
            ) {
                Button(
                    onClick = { onRunCommand(commandText) },
                    enabled = commandText.isNotBlank(),
                    modifier = Modifier.testTag("ai_studio_run_button")
                ) {
                    Icon(Icons.AutoMirrored.Filled.Send, contentDescription = null, modifier = Modifier.size(16.dp))
                    Spacer(Modifier.width(6.dp))
                    Text("Buat & Terapkan dengan AI")
                }
            }
        }
    }
}

@Composable
fun AiFeaturePlanDialog(
    state: AiFeaturePlanUiState,
    onDismiss: () -> Unit,
    onConfirmApply: (AiFeaturePlan, Boolean) -> Unit,
    onOpenSettings: () -> Unit
) {
    when (state) {
        AiFeaturePlanUiState.Idle -> Unit
        AiFeaturePlanUiState.MissingApiKey -> {
            AlertDialog(
                onDismissRequest = onDismiss,
                icon = { Icon(Icons.Default.Key, contentDescription = null, tint = MaterialTheme.colorScheme.primary) },
                title = { Text("Gemini API Key Belum Diatur") },
                text = {
                    Text("Masukkan Gemini API Key di tab Settings untuk menjalankan perintah AI Feature Builder pada APK ini. Semua editor manual tetap dapat digunakan.")
                },
                confirmButton = {
                    Button(
                        onClick = {
                            onDismiss()
                            onOpenSettings()
                        },
                        modifier = Modifier.testTag("ai_feature_go_settings_button")
                    ) {
                        Text("Buka Settings")
                    }
                },
                dismissButton = {
                    TextButton(onClick = onDismiss) { Text("Batal") }
                }
            )
        }
        AiFeaturePlanUiState.Planning -> {
            AlertDialog(
                onDismissRequest = {},
                title = { Text("AI Sedang Merancang Fitur APK...") },
                text = {
                    Row(
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.spacedBy(14.dp)
                    ) {
                        CircularProgressIndicator(modifier = Modifier.size(28.dp))
                        Text("Menganalisis manifest, file APK, dan string ARSC untuk menyusun rencana perubahan.")
                    }
                },
                confirmButton = {}
            )
        }
        AiFeaturePlanUiState.Applying -> {
            AlertDialog(
                onDismissRequest = {},
                title = { Text("Menerapkan Perubahan ke APK...") },
                text = {
                    Row(
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.spacedBy(14.dp)
                    ) {
                        CircularProgressIndicator(modifier = Modifier.size(28.dp))
                        Text("Menulis file fitur, memodifikasi resources.arsc, dan memperbarui workspace.")
                    }
                },
                confirmButton = {}
            )
        }
        is AiFeaturePlanUiState.PlanReady -> {
            val plan = state.plan
            var rebuildAfter by remember(plan) { mutableStateOf(plan.buildAfterApply) }

            AlertDialog(
                onDismissRequest = onDismiss,
                icon = { Icon(Icons.Default.AutoFixHigh, contentDescription = null, tint = MaterialTheme.colorScheme.primary) },
                title = { Text("Rencana Modifikasi APK (AI)") },
                text = {
                    Column(
                        modifier = Modifier
                            .heightIn(max = 420.dp)
                            .verticalScroll(rememberScrollState()),
                        verticalArrangement = Arrangement.spacedBy(10.dp)
                    ) {
                        Text("Ringkasan", style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.primary)
                        Text(plan.summary, style = MaterialTheme.typography.bodyMedium)

                        if (plan.explanation.isNotBlank()) {
                            Text("Penjelasan Teknis", style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.primary)
                            Text(plan.explanation, style = MaterialTheme.typography.bodySmall)
                        }

                        Text("Daftar Perubahan (${plan.operations.size})", style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.primary)
                        plan.operations.forEachIndexed { idx, op ->
                            Surface(
                                shape = RoundedCornerShape(12.dp),
                                color = MaterialTheme.colorScheme.surfaceVariant,
                                border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
                            ) {
                                Column(
                                    modifier = Modifier.fillMaxWidth().padding(10.dp),
                                    verticalArrangement = Arrangement.spacedBy(4.dp)
                                ) {
                                    Text(
                                        text = "${idx + 1}. ${op.type.name}",
                                        fontFamily = JetBrainsMonoFamily,
                                        fontSize = 11.sp,
                                        fontWeight = FontWeight.Bold,
                                        color = MaterialTheme.colorScheme.primary
                                    )
                                    if (op.targetPath.isNotBlank()) {
                                        Text(
                                            text = "Path: ${op.targetPath}",
                                            fontFamily = JetBrainsMonoFamily,
                                            fontSize = 11.sp
                                        )
                                    }
                                    if (op.templateTitle.isNotBlank()) {
                                        Text(
                                            text = "Template: ${op.templateTitle} (${op.templateCategory})",
                                            style = MaterialTheme.typography.labelMedium
                                        )
                                    }
                                    if (op.description.isNotBlank()) {
                                        Text(op.description, style = MaterialTheme.typography.bodySmall)
                                    }
                                    if (op.type == AiWorkspaceOpType.PATCH_ARSC_STRINGS && op.arscPatches.isNotEmpty()) {
                                        op.arscPatches.take(6).forEach { patch ->
                                            Text(
                                                text = "#${patch.index}: \"${patch.oldValue}\" → \"${patch.newValue}\"",
                                                fontFamily = JetBrainsMonoFamily,
                                                fontSize = 10.sp,
                                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                                                maxLines = 2,
                                                overflow = TextOverflow.Ellipsis
                                            )
                                        }
                                        if (op.arscPatches.size > 6) {
                                            Text(
                                                text = "+ ${op.arscPatches.size - 6} string lainnya",
                                                style = MaterialTheme.typography.labelSmall
                                            )
                                        }
                                    }
                                    if (op.content.isNotBlank()) {
                                        Text(
                                            text = op.content.take(220) + if (op.content.length > 220) "\n..." else "",
                                            fontFamily = JetBrainsMonoFamily,
                                            fontSize = 10.sp,
                                            color = MaterialTheme.colorScheme.onSurfaceVariant
                                        )
                                    }
                                }
                            }
                        }

                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Column(modifier = Modifier.weight(1f).padding(end = 8.dp)) {
                                Text("Rebuild & Sign APK setelah diterapkan", style = MaterialTheme.typography.bodyMedium)
                                Text("Otomatis kemas ulang menjadi .apk siap pasang", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                            Switch(checked = rebuildAfter, onCheckedChange = { rebuildAfter = it })
                        }
                    }
                },
                confirmButton = {
                    Button(
                        onClick = { onConfirmApply(plan, rebuildAfter) },
                        modifier = Modifier.testTag("confirm_ai_feature_plan_button")
                    ) {
                        Icon(
                            imageVector = if (rebuildAfter) Icons.Default.Build else Icons.Default.Check,
                            contentDescription = null,
                            modifier = Modifier.size(16.dp)
                        )
                        Spacer(Modifier.width(6.dp))
                        Text(if (rebuildAfter) "Terapkan & Build APK" else "Terapkan ke Workspace")
                    }
                },
                dismissButton = {
                    TextButton(onClick = onDismiss) { Text("Batal") }
                }
            )
        }
        is AiFeaturePlanUiState.Error -> {
            AlertDialog(
                onDismissRequest = onDismiss,
                icon = { Icon(Icons.Default.ErrorOutline, contentDescription = null, tint = MaterialTheme.colorScheme.error) },
                title = { Text("Perintah AI Gagal") },
                text = { Text(state.message, style = MaterialTheme.typography.bodyMedium) },
                confirmButton = {
                    TextButton(onClick = onDismiss) { Text("Tutup") }
                }
            )
        }
    }
}

@Composable
fun AiToolAssistantDialog(
    state: AiToolAssistUiState,
    activeModel: String,
    onDismiss: () -> Unit,
    onSubmitPrompt: (AiToolTarget, String) -> Unit,
    onOpenSettings: () -> Unit,
    onApplySql: (String) -> Unit = {},
    onApplyArscPatches: (List<AiArscPatch>) -> Unit = {},
    onSaveTemplate: (title: String, category: String, code: String) -> Unit = { _, _, _ -> },
    onApplyFileRewrite: (String) -> Unit = {},
    onApplyColorHex: (String) -> Unit = {}
) {
    if (state !is AiToolAssistUiState.Open) return
    val context = LocalContext.current
    var promptDraft by remember(state.target) { mutableStateOf(state.prompt) }

    LaunchedEffect(state.prompt) {
        if (state.prompt.isNotBlank() && state.prompt != promptDraft) {
            promptDraft = state.prompt
        }
    }

    AlertDialog(
        onDismissRequest = onDismiss,
        title = {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                    modifier = Modifier.weight(1f)
                ) {
                    Icon(Icons.Default.AutoFixHigh, contentDescription = null, tint = MaterialTheme.colorScheme.primary)
                    Column {
                        Text(state.target.title, style = MaterialTheme.typography.titleMedium)
                        Text(
                            text = "Model: ${activeModel.ifBlank { "gemini-2.5-flash" }}",
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                }
                IconButton(onClick = onDismiss) {
                    Icon(Icons.Default.Close, contentDescription = "Tutup AI Assistant")
                }
            }
        },
        text = {
            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .heightIn(max = 460.dp)
                    .verticalScroll(rememberScrollState()),
                verticalArrangement = Arrangement.spacedBy(10.dp)
            ) {
                Text(
                    text = state.target.subtitle,
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )

                if (state.missingApiKey) {
                    Card(
                        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.errorContainer)
                    ) {
                        Column(
                            modifier = Modifier.padding(12.dp),
                            verticalArrangement = Arrangement.spacedBy(8.dp)
                        ) {
                            Text(
                                text = "Gemini API Key belum dikonfigurasi di Settings.",
                                style = MaterialTheme.typography.bodySmall,
                                color = MaterialTheme.colorScheme.onErrorContainer
                            )
                            Button(
                                onClick = {
                                    onDismiss()
                                    onOpenSettings()
                                },
                                modifier = Modifier.testTag("tool_ai_open_settings_button")
                            ) {
                                Icon(Icons.Default.Key, contentDescription = null, modifier = Modifier.size(16.dp))
                                Spacer(Modifier.width(6.dp))
                                Text("Buka Settings")
                            }
                        }
                    }
                }

                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .horizontalScroll(rememberScrollState()),
                    horizontalArrangement = Arrangement.spacedBy(6.dp)
                ) {
                    state.target.quickPrompts.forEach { preset ->
                        AssistChip(
                            onClick = { promptDraft = preset },
                            label = { Text(preset, maxLines = 1, overflow = TextOverflow.Ellipsis) }
                        )
                    }
                }

                OutlinedTextField(
                    value = promptDraft,
                    onValueChange = { promptDraft = it },
                    label = { Text("Perintah / Pertanyaan AI") },
                    placeholder = { Text("Tulis perintah untuk asisten tool ini...") },
                    minLines = 2,
                    maxLines = 4,
                    modifier = Modifier
                        .fillMaxWidth()
                        .testTag("tool_ai_prompt_input")
                )

                Button(
                    onClick = { onSubmitPrompt(state.target, promptDraft) },
                    enabled = promptDraft.isNotBlank() && !state.isLoading,
                    modifier = Modifier
                        .fillMaxWidth()
                        .testTag("tool_ai_submit_button")
                ) {
                    if (state.isLoading) {
                        CircularProgressIndicator(modifier = Modifier.size(16.dp), strokeWidth = 2.dp)
                        Spacer(Modifier.width(8.dp))
                        Text("Memproses dengan Gemini...")
                    } else {
                        Icon(Icons.AutoMirrored.Filled.Send, contentDescription = null, modifier = Modifier.size(16.dp))
                        Spacer(Modifier.width(6.dp))
                        Text("Jalankan Asisten AI")
                    }
                }

                state.error?.let { err ->
                    Text(err, color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall)
                }

                state.result?.let { res ->
                    Surface(
                        shape = RoundedCornerShape(12.dp),
                        color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.7f),
                        border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
                    ) {
                        Column(
                            modifier = Modifier.fillMaxWidth().padding(12.dp),
                            verticalArrangement = Arrangement.spacedBy(8.dp)
                        ) {
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                horizontalArrangement = Arrangement.SpaceBetween,
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Text("Hasil Analisis AI", style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.primary)
                                IconButton(onClick = { copyToClipboard(context, "AI Output", res.answerText) }) {
                                    Icon(Icons.Default.ContentCopy, contentDescription = "Copy output", modifier = Modifier.size(18.dp))
                                }
                            }
                            Text(res.answerText, style = MaterialTheme.typography.bodySmall)
                        }
                    }

                    if (res.sqlQuery.isNotBlank()) {
                        Text("Query SQL Dihasilkan", style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.primary)
                        MonospaceCodePanel(code = res.sqlQuery, fontSizeSp = 11, lineWrap = true)
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            Button(
                                onClick = {
                                    onApplySql(res.sqlQuery)
                                    onDismiss()
                                },
                                modifier = Modifier.testTag("tool_ai_apply_sql_button")
                            ) {
                                Icon(Icons.Default.PlayArrow, contentDescription = null, modifier = Modifier.size(16.dp))
                                Spacer(Modifier.width(4.dp))
                                Text("Jalankan SQL")
                            }
                            OutlinedButton(onClick = { copyToClipboard(context, "SQL", res.sqlQuery) }) {
                                Text("Copy")
                            }
                        }
                    }

                    if (res.arscPatches.isNotEmpty()) {
                        Text("Usulan Edit String ARSC (${res.arscPatches.size})", style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.primary)
                        res.arscPatches.take(10).forEach { patch ->
                            Text(
                                text = "#${patch.index}: \"${patch.oldValue}\" → \"${patch.newValue}\"",
                                fontFamily = JetBrainsMonoFamily,
                                fontSize = 11.sp
                            )
                        }
                        Button(
                            onClick = {
                                onApplyArscPatches(res.arscPatches)
                                onDismiss()
                            },
                            modifier = Modifier.testTag("tool_ai_apply_arsc_button")
                        ) {
                            Icon(Icons.Default.Check, contentDescription = null, modifier = Modifier.size(16.dp))
                            Spacer(Modifier.width(4.dp))
                            Text("Stage ${res.arscPatches.size} Edit ke ARSC")
                        }
                    }

                    if (res.templateCode.isNotBlank()) {
                        Text(
                            text = res.templateTitle.ifBlank { "Snippet Smali / Patch" },
                            style = MaterialTheme.typography.titleSmall,
                            color = MaterialTheme.colorScheme.primary
                        )
                        MonospaceCodePanel(code = res.templateCode, fontSizeSp = 11, lineWrap = true)
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            Button(
                                onClick = {
                                    onSaveTemplate(
                                        res.templateTitle.ifBlank { "AI Patch Snippet" },
                                        res.templateCategory.ifBlank { "AI Smali" },
                                        res.templateCode
                                    )
                                    onDismiss()
                                },
                                modifier = Modifier.testTag("tool_ai_save_template_button")
                            ) {
                                Icon(Icons.Default.Save, contentDescription = null, modifier = Modifier.size(16.dp))
                                Spacer(Modifier.width(4.dp))
                                Text("Simpan ke Patch Studio")
                            }
                            OutlinedButton(onClick = { copyToClipboard(context, "Patch Snippet", res.templateCode) }) {
                                Text("Copy")
                            }
                        }
                    }

                    if (res.rewrittenFileContent.isNotBlank()) {
                        Text("Konten File Hasil AI", style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.primary)
                        MonospaceCodePanel(
                            code = res.rewrittenFileContent.take(1500),
                            fontSizeSp = 11,
                            lineWrap = true
                        )
                        Button(
                            onClick = {
                                onApplyFileRewrite(res.rewrittenFileContent)
                                onDismiss()
                            },
                            modifier = Modifier.testTag("tool_ai_apply_file_button")
                        ) {
                            Icon(Icons.Default.Check, contentDescription = null, modifier = Modifier.size(16.dp))
                            Spacer(Modifier.width(4.dp))
                            Text("Terapkan ke Editor")
                        }
                    }

                    val parsedHex = ColorSmaliUtils.parseHexColor(res.suggestedHexColor)
                    if (parsedHex != null) {
                        Row(
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(10.dp)
                        ) {
                            Box(
                                modifier = Modifier
                                    .size(36.dp)
                                    .clip(RoundedCornerShape(8.dp))
                                    .background(Color(parsedHex))
                                    .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(8.dp))
                            )
                            Text(
                                text = "${ColorSmaliUtils.intToHex(parsedHex)} • ${ColorSmaliUtils.intToSmaliConst(parsedHex)}",
                                fontFamily = JetBrainsMonoFamily,
                                fontSize = 11.sp,
                                modifier = Modifier.weight(1f)
                            )
                            Button(
                                onClick = {
                                    onApplyColorHex(ColorSmaliUtils.intToHex(parsedHex))
                                    onDismiss()
                                },
                                modifier = Modifier.testTag("tool_ai_apply_color_button")
                            ) {
                                Text("Pakai Warna")
                            }
                        }
                    }
                }
            }
        },
        confirmButton = {},
        dismissButton = {
            TextButton(onClick = onDismiss) { Text("Tutup") }
        }
    )
}
