package com.example.ui.screens

import android.app.Activity
import android.content.Intent
import android.speech.RecognizerIntent
import android.speech.tts.TextToSpeech
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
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
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.Chat
import androidx.compose.material.icons.automirrored.filled.Send
import androidx.compose.material.icons.automirrored.filled.Undo
import androidx.compose.material.icons.filled.AutoAwesome
import androidx.compose.material.icons.filled.BugReport
import androidx.compose.material.icons.filled.Build
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material.icons.filled.History
import androidx.compose.material.icons.filled.LibraryBooks
import androidx.compose.material.icons.filled.Mic
import androidx.compose.material.icons.filled.Psychology
import androidx.compose.material.icons.filled.Search
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material.icons.filled.Stop
import androidx.compose.material.icons.filled.VolumeOff
import androidx.compose.material.icons.filled.VolumeUp
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.FilterChip
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Surface
import androidx.compose.material3.Switch
import androidx.compose.material3.Tab
import androidx.compose.material3.TabRow
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.data.AiOperatingMode
import com.example.data.EditorSettings
import com.example.engine.AiCrashTracker
import com.example.engine.AiProviderCatalog
import com.example.engine.ApkProject
import com.example.engine.DiffKind
import com.example.engine.DiffLine
import com.example.engine.HybridPrompts
import com.example.engine.HybridVoiceCommands
import com.example.engine.VoiceNavTarget
import com.example.ui.AiChatUiState
import com.example.ui.HybridStudioUiState
import com.example.ui.components.ToolTopAppBar
import com.example.ui.theme.JetBrainsMonoFamily
import java.util.Locale

@Composable
fun DiffPreviewBlock(diffLines: List<DiffLine>, modifier: Modifier = Modifier) {
    Surface(
        shape = RoundedCornerShape(10.dp),
        color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.7f),
        border = BorderStroke(1.dp, MaterialTheme.colorScheme.outlineVariant),
        modifier = modifier.fillMaxWidth()
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .horizontalScroll(rememberScrollState())
                .padding(8.dp),
            verticalArrangement = Arrangement.spacedBy(2.dp)
        ) {
            diffLines.take(180).forEach { line ->
                val bg = when (line.kind) {
                    DiffKind.ADDED -> Color(0x3316A34A)
                    DiffKind.REMOVED -> Color(0x33DC2626)
                    DiffKind.CONTEXT -> Color.Transparent
                }
                val fg = when (line.kind) {
                    DiffKind.ADDED -> Color(0xFF4ADE80)
                    DiffKind.REMOVED -> Color(0xFFF87171)
                    DiffKind.CONTEXT -> MaterialTheme.colorScheme.onSurfaceVariant
                }
                Text(
                    text = line.text,
                    fontFamily = JetBrainsMonoFamily,
                    fontSize = 11.sp,
                    color = fg,
                    modifier = Modifier
                        .fillMaxWidth()
                        .background(bg)
                        .padding(horizontal = 4.dp, vertical = 1.dp)
                )
            }
            if (diffLines.size > 180) {
                Text(
                    text = "... (+${diffLines.size - 180} baris lainnya)",
                    style = MaterialTheme.typography.labelSmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
        }
    }
}

@Composable
fun AiHubScreen(
    settings: EditorSettings,
    activeProject: ApkProject?,
    isAiUsable: Boolean,
    onSetAiEnabled: (Boolean) -> Unit,
    onSetAiMode: (AiOperatingMode) -> Unit,
    onAnalyzeCrash: () -> Unit,
    onNavigate: (String) -> Unit,
    onBack: () -> Unit
) {
    val context = LocalContext.current
    val hasCrash = remember { AiCrashTracker.lastCrashFile(context).isFile }
    val providerName = AiProviderCatalog.byId(settings.aiPrimaryConfig.providerId).displayName

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = "AI Studio Hub",
                subtitle = if (isAiUsable) "$providerName • ${settings.aiPrimaryConfig.modelId}" else "Mode Manual / API belum siap",
                onBack = onBack,
                actions = {
                    IconButton(onClick = { onNavigate(Routes.SETTINGS) }, modifier = Modifier.testTag("ai_hub_settings_btn")) {
                        Icon(Icons.Default.Settings, contentDescription = "AI Provider Settings")
                    }
                }
            )
        }
    ) { pad ->
        LazyColumn(
            modifier = Modifier
                .fillMaxSize()
                .padding(pad)
                .padding(horizontal = 14.dp),
            contentPadding = PaddingValues(vertical = 12.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            item {
                Card(
                    shape = RoundedCornerShape(14.dp),
                    colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.primaryContainer),
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.SpaceBetween
                        ) {
                            Column(modifier = Modifier.weight(1f)) {
                                Text("Master AI Hybrid", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                                Text(
                                    text = if (settings.aiEnabled) "Semua fitur manual tetap utuh; AI siap membantu." else "AI nonaktif — berjalan 100% Manual offline.",
                                    style = MaterialTheme.typography.bodySmall
                                )
                            }
                            Switch(
                                checked = settings.aiEnabled,
                                onCheckedChange = onSetAiEnabled,
                                modifier = Modifier.testTag("ai_hub_master_switch")
                            )
                        }
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.spacedBy(8.dp)
                        ) {
                            AiOperatingMode.entries.forEach { m ->
                                FilterChip(
                                    selected = settings.aiDefaultMode == m,
                                    onClick = { onSetAiMode(m) },
                                    label = { Text(m.label, maxLines = 1) }
                                )
                            }
                        }
                        if (activeProject != null) {
                            Text(
                                text = "Proyek Aktif: ${activeProject.name} (${activeProject.packageName})",
                                style = MaterialTheme.typography.labelMedium,
                                color = MaterialTheme.colorScheme.primary
                            )
                        }
                    }
                }
            }

            if (hasCrash) {
                item {
                    Card(
                        shape = RoundedCornerShape(12.dp),
                        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.errorContainer),
                        modifier = Modifier.fillMaxWidth()
                    ) {
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .padding(12.dp),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.SpaceBetween
                        ) {
                            Row(
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(10.dp),
                                modifier = Modifier.weight(1f)
                            ) {
                                Icon(Icons.Default.BugReport, contentDescription = null, tint = MaterialTheme.colorScheme.error)
                                Column {
                                    Text("Crash Terakhir Tercatat", style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold)
                                    Text("Kirim ke Code Doctor untuk dianalisa AI", style = MaterialTheme.typography.bodySmall)
                                }
                            }
                            Button(onClick = onAnalyzeCrash) {
                                Text("Analisa")
                            }
                        }
                    }
                }
            }

            val items = listOf(
                HubFeature("Chat AI + Suara", "Riwayat SQLite, Mic STT, TTS, 15 tool proyek read-only", Icons.AutoMirrored.Filled.Chat, Routes.AI_CHAT),
                HubFeature("Project AI Studio", "Tambah Fitur, Universal Auto-Fix & PatchPlanner diff", Icons.Default.AutoAwesome, Routes.AI_PROJECT_STUDIO),
                HubFeature("Edit / Debug / Build Doctor", "Refactor kode, perbaiki stack trace, & buat unit test", Icons.Default.Build, Routes.AI_CODE_DOCTOR),
                HubFeature("Pencarian Pintar & Insight", "Cari kata kunci offline + Tanya AI + ringkas folder", Icons.Default.Search, Routes.AI_SEARCH),
                HubFeature("Pustaka Prompt APK (40+)", "Template prompt siap pakai untuk Smali, Manifest, ARSC, & Audit", Icons.Default.LibraryBooks, Routes.PROMPT_LIBRARY),
                HubFeature("Riwayat Proyek (Journal)", "Timeline snapshot SHA-256, inspeksi diff & pulihkan revisi", Icons.Default.History, Routes.PROJECT_HISTORY),
                HubFeature("Pengaturan Provider & API AI", "23 provider, Primary/Backup fallback, sync /models, model per-fitur", Icons.Default.Settings, Routes.SETTINGS)
            )
            items(items, key = { it.route + it.title }) { item ->
                Card(
                    shape = RoundedCornerShape(12.dp),
                    colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.7f)),
                    border = BorderStroke(1.dp, MaterialTheme.colorScheme.outlineVariant),
                    modifier = Modifier
                        .fillMaxWidth()
                        .clip(RoundedCornerShape(12.dp))
                        .clickable { onNavigate(item.route) }
                        .testTag("hub_item_${item.route}")
                ) {
                    Row(
                        modifier = Modifier.padding(14.dp),
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.spacedBy(12.dp)
                    ) {
                        Icon(item.icon, contentDescription = null, tint = MaterialTheme.colorScheme.primary, modifier = Modifier.size(26.dp))
                        Column(modifier = Modifier.weight(1f)) {
                            Text(item.title, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold)
                            Text(item.subtitle, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                }
            }
        }
    }
}

private data class HubFeature(val title: String, val subtitle: String, val icon: ImageVector, val route: String)

@Composable
fun AiChatScreen(
    state: AiChatUiState,
    aiUsable: Boolean,
    onSendMessage: (String) -> Unit,
    onSuggestContinuation: (String, (String) -> Unit) -> Unit,
    onClearHistory: () -> Unit,
    onStopActive: () -> Unit,
    onVoiceNav: (VoiceNavTarget) -> Unit,
    onBack: () -> Unit
) {
    val context = LocalContext.current
    var inputText by remember { mutableStateOf("") }
    var speakEnabled by remember { mutableStateOf(false) }
    var ttsReady by remember { mutableStateOf(false) }
    var tts by remember { mutableStateOf<TextToSpeech?>(null) }
    var lastSpokenId by remember { mutableStateOf(-1L) }

    DisposableEffect(Unit) {
        onDispose {
            tts?.stop()
            tts?.shutdown()
        }
    }

    val sttLauncher = rememberLauncherForActivityResult(ActivityResultContracts.StartActivityForResult()) { res ->
        if (res.resultCode == Activity.RESULT_OK) {
            val spoken = res.data?.getStringArrayListExtra(RecognizerIntent.EXTRA_RESULTS)?.firstOrNull().orEmpty().trim()
            if (spoken.isNotEmpty()) {
                val nav = HybridVoiceCommands.matchNavigation(spoken)
                if (nav != null) onVoiceNav(nav) else onSendMessage(spoken)
            }
        }
    }

    // Speak newest assistant message when Voice toggle is ON
    val lastMsg = state.messages.lastOrNull()
    if (speakEnabled && ttsReady && lastMsg != null && lastMsg.role == "assistant" && lastMsg.id != lastSpokenId && !state.isBusy) {
        lastSpokenId = lastMsg.id
        tts?.speak(lastMsg.content.take(800), TextToSpeech.QUEUE_FLUSH, null, "msg_${lastMsg.id}")
    }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = "Chat AI + Suara",
                subtitle = if (aiUsable) "Riwayat SQLite • 15 Tool Inspeksi" else "AI nonaktif",
                onBack = onBack,
                actions = {
                    IconButton(onClick = {
                        speakEnabled = !speakEnabled
                        if (speakEnabled && tts == null) {
                            tts = TextToSpeech(context) { status ->
                                ttsReady = status == TextToSpeech.SUCCESS
                                if (ttsReady) tts?.language = Locale("id", "ID")
                            }
                        } else if (!speakEnabled) {
                            tts?.stop()
                        }
                    }) {
                        Icon(
                            imageVector = if (speakEnabled) Icons.Default.VolumeUp else Icons.Default.VolumeOff,
                            contentDescription = if (speakEnabled) "Matikan suara" else "Nyalakan suara"
                        )
                    }
                    IconButton(onClick = onClearHistory) {
                        Icon(Icons.Default.Delete, contentDescription = "Hapus riwayat")
                    }
                }
            )
        }
    ) { pad ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(pad)
                .padding(12.dp)
        ) {
            if (state.isBusy) {
                LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
                Spacer(Modifier.height(6.dp))
            }
            if (!state.error.isNullOrBlank()) {
                Text(state.error, color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall)
                Spacer(Modifier.height(6.dp))
            }
            LazyColumn(
                modifier = Modifier
                    .weight(1f)
                    .fillMaxWidth(),
                verticalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                if (state.messages.isEmpty()) {
                    item {
                        Card(
                            colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant),
                            modifier = Modifier.fillMaxWidth()
                        ) {
                            Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                                Text("Asisten Reverse Engineering APK", style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold)
                                Text(
                                    "Tanyakan tentang proyek APK yang terbuka (AndroidManifest, Smali, ARSC, SQLite, .so) atau ucapkan perintah navigasi seperti 'buka pengaturan' / 'buka cari'.",
                                    style = MaterialTheme.typography.bodySmall
                                )
                            }
                        }
                    }
                }
                items(state.messages, key = { it.id }) { msg ->
                    val isUser = msg.role == "user"
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = if (isUser) Arrangement.End else Arrangement.Start
                    ) {
                        Surface(
                            shape = RoundedCornerShape(14.dp),
                            color = if (isUser) MaterialTheme.colorScheme.primaryContainer else MaterialTheme.colorScheme.surfaceVariant,
                            modifier = Modifier.fillMaxWidth(0.92f)
                        ) {
                            Column(modifier = Modifier.padding(10.dp)) {
                                Text(
                                    text = if (isUser) "Anda" else "AI",
                                    style = MaterialTheme.typography.labelSmall,
                                    fontWeight = FontWeight.Bold,
                                    color = MaterialTheme.colorScheme.primary
                                )
                                Text(msg.content, style = MaterialTheme.typography.bodySmall)
                            }
                        }
                    }
                }
                if (state.streamingText.isNotBlank()) {
                    item {
                        Surface(
                            shape = RoundedCornerShape(14.dp),
                            color = MaterialTheme.colorScheme.surfaceVariant,
                            modifier = Modifier.fillMaxWidth(0.92f)
                        ) {
                            Column(modifier = Modifier.padding(10.dp)) {
                                Text("AI (mengetik...)", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.primary)
                                Text(state.streamingText, style = MaterialTheme.typography.bodySmall)
                            }
                        }
                    }
                }
            }

            Spacer(Modifier.height(8.dp))
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.CenterVertically) {
                OutlinedButton(
                    onClick = { onSuggestContinuation(inputText) { sug -> inputText = sug } },
                    enabled = !state.isBusy
                ) {
                    Icon(Icons.Default.Psychology, contentDescription = null, modifier = Modifier.size(16.dp))
                    Spacer(Modifier.width(4.dp))
                    Text("Saran")
                }
                IconButton(
                    onClick = {
                        runCatching {
                            val i = Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH).apply {
                                putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL, RecognizerIntent.LANGUAGE_MODEL_FREE_FORM)
                            }
                            sttLauncher.launch(i)
                        }
                    }
                ) {
                    Icon(Icons.Default.Mic, contentDescription = "Input Suara")
                }
                if (state.isBusy) {
                    OutlinedButton(onClick = onStopActive) {
                        Icon(Icons.Default.Stop, contentDescription = null, modifier = Modifier.size(16.dp))
                        Spacer(Modifier.width(4.dp))
                        Text("Stop")
                    }
                }
            }
            Spacer(Modifier.height(4.dp))
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                OutlinedTextField(
                    value = inputText,
                    onValueChange = { inputText = it },
                    placeholder = { Text("Tulis pesan atau perintah...") },
                    maxLines = 3,
                    modifier = Modifier
                        .weight(1f)
                        .testTag("ai_chat_input")
                )
                IconButton(
                    onClick = {
                        val t = inputText.trim()
                        if (t.isNotEmpty()) {
                            inputText = ""
                            val nav = HybridVoiceCommands.matchNavigation(t)
                            if (nav != null) onVoiceNav(nav) else onSendMessage(t)
                        }
                    },
                    enabled = inputText.isNotBlank() && !state.isBusy,
                    modifier = Modifier.testTag("ai_chat_send_btn")
                ) {
                    Icon(Icons.AutoMirrored.Filled.Send, contentDescription = "Kirim")
                }
            }
        }
    }
}

@Composable
fun AiProjectStudioScreen(
    state: HybridStudioUiState,
    activeProject: ApkProject?,
    canUndo: Boolean,
    onScanProject: () -> Unit,
    onRunAi: (mode: Int, domainIdx: Int, prompt: String, filePath: String) -> Unit,
    onApplyPlan: () -> Unit,
    onRejectPlan: () -> Unit,
    onUndoLast: () -> Unit,
    onBack: () -> Unit
) {
    var mode by remember(state.mode) { mutableIntStateOf(state.mode) }
    var domainIdx by remember(state.domainIdx) { mutableIntStateOf(state.domainIdx) }
    var filePath by remember(state.filePath) { mutableStateOf(state.filePath) }
    var promptText by remember(state.promptText) { mutableStateOf(state.promptText) }
    val modeTitles = listOf("Tambah Fitur", "Auto-Fix Error", "Edit File")

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = "Project AI Studio",
                subtitle = activeProject?.name ?: "Belum ada proyek terbuka",
                onBack = onBack,
                actions = {
                    if (canUndo) {
                        IconButton(onClick = onUndoLast, modifier = Modifier.testTag("studio_undo_button")) {
                            Icon(Icons.AutoMirrored.Filled.Undo, contentDescription = "Undo patch terakhir")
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
                .verticalScroll(rememberScrollState())
                .padding(14.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            if (state.isBusy) {
                LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
            }
            TabRow(selectedTabIndex = mode) {
                modeTitles.forEachIndexed { idx, label ->
                    Tab(selected = mode == idx, onClick = { mode = idx }, text = { Text(label, maxLines = 1) })
                }
            }

            Text("Fokus Domain:", style = MaterialTheme.typography.labelMedium, fontWeight = FontWeight.Bold)
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .horizontalScroll(rememberScrollState()),
                horizontalArrangement = Arrangement.spacedBy(6.dp)
            ) {
                HybridPrompts.DOMAINS.forEachIndexed { idx, dName ->
                    FilterChip(
                        selected = domainIdx == idx,
                        onClick = { domainIdx = idx },
                        label = { Text(dName, maxLines = 1) }
                    )
                }
            }

            if (mode == 2) {
                OutlinedTextField(
                    value = filePath,
                    onValueChange = { filePath = it },
                    label = { Text("Path File Relatif (mis. smali/.../Main.smali)") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
            }

            OutlinedTextField(
                value = promptText,
                onValueChange = { promptText = it },
                label = {
                    Text(
                        when (mode) {
                            0 -> "Perintah fitur baru..."
                            1 -> "Tempel log error build/smali/stack trace..."
                            else -> "Instruksi atau potongan kode terpilih..."
                        }
                    )
                },
                minLines = 4,
                maxLines = 8,
                modifier = Modifier
                    .fillMaxWidth()
                    .testTag("studio_prompt_input")
            )

            Row(horizontalArrangement = Arrangement.spacedBy(8.dp), modifier = Modifier.fillMaxWidth()) {
                OutlinedButton(
                    onClick = onScanProject,
                    enabled = !state.isBusy,
                    modifier = Modifier.weight(1f)
                ) {
                    Text("Pindai Proyek")
                }
                Button(
                    onClick = { onRunAi(mode, domainIdx, promptText, filePath) },
                    enabled = !state.isBusy && activeProject != null,
                    modifier = Modifier
                        .weight(1f)
                        .testTag("studio_run_ai_btn")
                ) {
                    Text("Analisis & Patch")
                }
            }

            if (!state.statusMessage.isNullOrBlank()) {
                Surface(
                    shape = RoundedCornerShape(10.dp),
                    color = MaterialTheme.colorScheme.secondaryContainer,
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Text(state.statusMessage, modifier = Modifier.padding(10.dp), style = MaterialTheme.typography.bodySmall)
                }
            }

            state.plan?.let { plan ->
                Card(
                    shape = RoundedCornerShape(12.dp),
                    colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant),
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Column(modifier = Modifier.padding(12.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Text(
                            text = "RINGKASAN ${state.attemptNote}",
                            style = MaterialTheme.typography.labelMedium,
                            fontWeight = FontWeight.Bold,
                            color = MaterialTheme.colorScheme.primary
                        )
                        Text(plan.summary.ifBlank { "(Tanpa ringkasan)" }, style = MaterialTheme.typography.bodyMedium)
                        if (plan.explanation.isNotBlank()) {
                            Text(plan.explanation, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        if (plan.warnings.isNotEmpty()) {
                            Text("Peringatan Validasi:", style = MaterialTheme.typography.labelSmall, color = Color(0xFFF59E0B), fontWeight = FontWeight.Bold)
                            plan.warnings.forEach { Text("• $it", style = MaterialTheme.typography.bodySmall) }
                        }
                        if (plan.errors.isNotEmpty()) {
                            Text("Error Validasi (tidak dapat diterapkan):", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.error, fontWeight = FontWeight.Bold)
                            plan.errors.forEach { Text("• $it", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.error) }
                        }
                        plan.changes.forEach { ch ->
                            HorizontalDivider()
                            Text(
                                text = "${if (ch.isNew) "[BARU]" else "[UBAH]"} ${ch.relPath} (${ch.ops})",
                                style = MaterialTheme.typography.labelMedium,
                                fontWeight = FontWeight.Bold
                            )
                            DiffPreviewBlock(diffLines = ch.diffLines)
                        }
                        if (plan.isValid && plan.changes.isNotEmpty()) {
                            Row(horizontalArrangement = Arrangement.spacedBy(8.dp), modifier = Modifier.fillMaxWidth()) {
                                Button(
                                    onClick = onApplyPlan,
                                    modifier = Modifier
                                        .weight(1f)
                                        .testTag("studio_apply_patch_btn")
                                ) {
                                    Text("Terapkan (Journal)")
                                }
                                OutlinedButton(onClick = onRejectPlan, modifier = Modifier.weight(1f)) {
                                    Text("Tolak")
                                }
                            }
                        }
                    }
                }
            }

            if (state.scanSummary.isNotBlank() && state.plan == null) {
                Surface(
                    shape = RoundedCornerShape(10.dp),
                    color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f),
                    modifier = Modifier
                        .fillMaxWidth()
                        .heightIn(max = 320.dp)
                ) {
                    Text(
                        text = state.scanSummary,
                        fontFamily = JetBrainsMonoFamily,
                        fontSize = 11.sp,
                        modifier = Modifier
                            .verticalScroll(rememberScrollState())
                            .padding(10.dp)
                    )
                }
            }
        }
    }
}
