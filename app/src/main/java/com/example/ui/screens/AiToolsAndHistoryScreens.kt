package com.example.ui.screens

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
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
import androidx.compose.material.icons.automirrored.filled.Redo
import androidx.compose.material.icons.automirrored.filled.Undo
import androidx.compose.material.icons.filled.BookmarkAdd
import androidx.compose.material.icons.filled.ContentCopy
import androidx.compose.material.icons.filled.Restore
import androidx.compose.material.icons.filled.Save
import androidx.compose.material.icons.filled.Search
import androidx.compose.material3.AlertDialog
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
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.engine.ApkProject
import com.example.engine.AxmlDecodeResult
import com.example.engine.JournalEntry
import com.example.engine.PromptLibraryCatalog
import com.example.engine.PromptTemplateItem
import com.example.ui.AiCodeDoctorUiState
import com.example.ui.AiSearchUiState
import com.example.ui.ProjectHistoryUiState
import com.example.ui.components.ToolTopAppBar
import com.example.ui.components.copyToClipboard
import com.example.ui.theme.JetBrainsMonoFamily
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

@Composable
fun AiSearchScreen(
    state: AiSearchUiState,
    activeProject: ApkProject?,
    onSearch: (String, Boolean) -> Unit,
    onInsight: () -> Unit,
    onBack: () -> Unit
) {
    var query by remember(state.query) { mutableStateOf(state.query) }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = "Pencarian Pintar & Insight",
                subtitle = activeProject?.name ?: "Buka proyek APK dahulu",
                onBack = onBack
            )
        }
    ) { pad ->
        LazyColumn(
            modifier = Modifier
                .fillMaxSize()
                .padding(pad)
                .padding(14.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp),
            contentPadding = PaddingValues(bottom = 24.dp)
        ) {
            item {
                if (state.isBusy) LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
                OutlinedTextField(
                    value = query,
                    onValueChange = { query = it },
                    label = { Text("Kata kunci kode / pertanyaan natural") },
                    leadingIcon = { Icon(Icons.Default.Search, contentDescription = null) },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                Spacer(Modifier.height(8.dp))
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp), modifier = Modifier.fillMaxWidth()) {
                    OutlinedButton(onClick = { onSearch(query, false) }, enabled = !state.isBusy, modifier = Modifier.weight(1f)) {
                        Text("Cari Lokal")
                    }
                    Button(onClick = { onSearch(query, true) }, enabled = !state.isBusy, modifier = Modifier.weight(1f)) {
                        Text("Tanya AI")
                    }
                    OutlinedButton(onClick = onInsight, enabled = !state.isBusy) {
                        Text("Insight")
                    }
                }
            }

            if (!state.error.isNullOrBlank()) {
                item { Text(state.error, color = MaterialTheme.colorScheme.error) }
            }
            if (state.aiAnswer.isNotBlank()) {
                item {
                    Card(
                        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.primaryContainer),
                        modifier = Modifier.fillMaxWidth()
                    ) {
                        Column(modifier = Modifier.padding(12.dp)) {
                            Text("Jawaban AI", style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold)
                            Spacer(Modifier.height(4.dp))
                            Text(state.aiAnswer, style = MaterialTheme.typography.bodySmall)
                        }
                    }
                }
            }
            if (state.insightText.isNotBlank()) {
                item {
                    Card(
                        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.secondaryContainer),
                        modifier = Modifier.fillMaxWidth()
                    ) {
                        Column(modifier = Modifier.padding(12.dp)) {
                            Text("Insight Proyek", style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold)
                            Spacer(Modifier.height(4.dp))
                            Text(state.insightText, style = MaterialTheme.typography.bodySmall)
                        }
                    }
                }
            }
            items(state.hits, key = { it.first + it.second.take(20) }) { (title, snippet) ->
                Surface(
                    shape = RoundedCornerShape(10.dp),
                    color = MaterialTheme.colorScheme.surfaceVariant,
                    border = BorderStroke(1.dp, MaterialTheme.colorScheme.outlineVariant),
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Column(modifier = Modifier.padding(10.dp)) {
                        Text(title, style = MaterialTheme.typography.labelMedium, fontWeight = FontWeight.Bold, color = MaterialTheme.colorScheme.primary)
                        Spacer(Modifier.height(4.dp))
                        Text(snippet, fontFamily = JetBrainsMonoFamily, fontSize = 11.sp, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
            }
        }
    }
}

@Composable
fun AiCodeDoctorScreen(
    state: AiCodeDoctorUiState,
    canUndo: Boolean,
    onLoadFile: (String) -> Unit,
    onRunAi: (taskIdx: Int, instr: String, code: String, relPath: String) -> Unit,
    onAccept: () -> Unit,
    onReject: () -> Unit,
    onUndo: () -> Unit,
    onBack: () -> Unit
) {
    val tasks = listOf("Edit / Refactor", "Debug Error", "Build Doctor", "Unit Test", "Jelaskan Kode")
    var path by remember(state.filePath) { mutableStateOf(state.filePath) }
    var code by remember(state.codeText) { mutableStateOf(state.codeText) }
    var taskIdx by remember(state.taskIdx) { mutableIntStateOf(state.taskIdx) }
    var instr by remember(state.instruction) { mutableStateOf(state.instruction) }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = "Edit • Debug • Build Doctor",
                subtitle = "Diff preview & Snapshot Journal",
                onBack = onBack,
                actions = {
                    if (canUndo) {
                        IconButton(onClick = onUndo) {
                            Icon(Icons.AutoMirrored.Filled.Undo, contentDescription = "Undo")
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
            if (state.isBusy) LinearProgressIndicator(modifier = Modifier.fillMaxWidth())

            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                OutlinedTextField(
                    value = path,
                    onValueChange = { path = it },
                    label = { Text("Path file relatif (opsional)") },
                    singleLine = true,
                    modifier = Modifier.weight(1f)
                )
                OutlinedButton(onClick = { onLoadFile(path) }, enabled = path.isNotBlank()) {
                    Text("Muat")
                }
            }

            OutlinedTextField(
                value = code,
                onValueChange = { code = it },
                label = { Text("Kode / XML / Smali") },
                textStyle = TextStyle(fontFamily = JetBrainsMonoFamily, fontSize = 12.sp),
                minLines = 6,
                maxLines = 12,
                modifier = Modifier.fillMaxWidth()
            )

            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .horizontalScroll(rememberScrollState()),
                horizontalArrangement = Arrangement.spacedBy(6.dp)
            ) {
                tasks.forEachIndexed { idx, label ->
                    FilterChip(selected = taskIdx == idx, onClick = { taskIdx = idx }, label = { Text(label) })
                }
            }

            OutlinedTextField(
                value = instr,
                onValueChange = { instr = it },
                label = { Text("Instruksi / Stack trace / Error log") },
                minLines = 3,
                maxLines = 6,
                modifier = Modifier.fillMaxWidth()
            )

            Button(
                onClick = { onRunAi(taskIdx, instr, code, path) },
                enabled = !state.isBusy && (code.isNotBlank() || instr.isNotBlank()),
                modifier = Modifier.fillMaxWidth()
            ) {
                Text("Jalankan AI (${tasks[taskIdx]})")
            }

            if (!state.statusMessage.isNullOrBlank()) {
                Text(state.statusMessage, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.primary)
            }

            if (state.explanation.isNotBlank()) {
                Card(
                    colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.secondaryContainer),
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Text(state.explanation, modifier = Modifier.padding(12.dp), style = MaterialTheme.typography.bodySmall)
                }
            }

            if (state.proposedCode != null) {
                Text("Preview Diff:", style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold)
                DiffPreviewBlock(diffLines = state.diffLines)
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp), modifier = Modifier.fillMaxWidth()) {
                    Button(onClick = onAccept, modifier = Modifier.weight(1f)) {
                        Text("Terima & Simpan")
                    }
                    OutlinedButton(onClick = onReject, modifier = Modifier.weight(1f)) {
                        Text("Tolak")
                    }
                }
            }
        }
    }
}

@Composable
fun ProjectHistoryScreen(
    state: ProjectHistoryUiState,
    canUndo: Boolean,
    canRedo: Boolean,
    onUndo: () -> Unit,
    onRedo: () -> Unit,
    onCreateCheckpoint: (String) -> Unit,
    onInspectEntry: (JournalEntry) -> Unit,
    onDismissEntry: () -> Unit,
    onRestoreEntry: (String) -> Unit,
    onRestoreFile: (String, String) -> Unit,
    onBack: () -> Unit
) {
    var showCheckpointDialog by remember { mutableStateOf(false) }
    var checkpointLabel by remember { mutableStateOf("") }
    val fmt = remember { SimpleDateFormat("dd MMM HH:mm:ss", Locale.getDefault()) }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = "Project Journal Timeline",
                subtitle = "${state.entries.size} revision(s)",
                onBack = onBack,
                actions = {
                    IconButton(onClick = onUndo, enabled = canUndo) {
                        Icon(Icons.AutoMirrored.Filled.Undo, contentDescription = "Undo")
                    }
                    IconButton(onClick = onRedo, enabled = canRedo) {
                        Icon(Icons.AutoMirrored.Filled.Redo, contentDescription = "Redo")
                    }
                    IconButton(onClick = { showCheckpointDialog = true }) {
                        Icon(Icons.Default.BookmarkAdd, contentDescription = "Save Checkpoint")
                    }
                }
            )
        }
    ) { pad ->
        LazyColumn(
            modifier = Modifier
                .fillMaxSize()
                .padding(pad)
                .padding(14.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp),
            contentPadding = PaddingValues(bottom = 24.dp)
        ) {
            if (!state.statusMessage.isNullOrBlank()) {
                item {
                    Surface(color = MaterialTheme.colorScheme.secondaryContainer, shape = RoundedCornerShape(10.dp), modifier = Modifier.fillMaxWidth()) {
                        Text(state.statusMessage, modifier = Modifier.padding(10.dp), style = MaterialTheme.typography.bodySmall)
                    }
                }
            }
            if (state.entries.isEmpty()) {
                item {
                    Text("Belum ada riwayat perubahan pada proyek ini.", color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
            items(state.entries, key = { it.id }) { entry ->
                val isHead = entry.id == state.headId
                Card(
                    shape = RoundedCornerShape(12.dp),
                    colors = CardDefaults.cardColors(
                        containerColor = if (isHead) MaterialTheme.colorScheme.primaryContainer
                        else MaterialTheme.colorScheme.surfaceVariant
                    ),
                    modifier = Modifier
                        .fillMaxWidth()
                        .clip(RoundedCornerShape(12.dp))
                        .clickable { onInspectEntry(entry) }
                ) {
                    Row(
                        modifier = Modifier.padding(12.dp),
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.SpaceBetween
                    ) {
                        Column(modifier = Modifier.weight(1f)) {
                            Row(horizontalArrangement = Arrangement.spacedBy(6.dp), verticalAlignment = Alignment.CenterVertically) {
                                Surface(
                                    shape = RoundedCornerShape(6.dp),
                                    color = if (entry.actor == "AI") MaterialTheme.colorScheme.tertiaryContainer else MaterialTheme.colorScheme.secondaryContainer
                                ) {
                                    Text(
                                        text = if (entry.isCheckpoint) "CHECKPOINT" else entry.actor,
                                        style = MaterialTheme.typography.labelSmall,
                                        modifier = Modifier.padding(horizontal = 6.dp, vertical = 2.dp)
                                    )
                                }
                                if (isHead) {
                                    Text("HEAD", style = MaterialTheme.typography.labelSmall, fontWeight = FontWeight.Bold, color = MaterialTheme.colorScheme.primary)
                                }
                                Text(fmt.format(Date(entry.timestamp)), style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                            Spacer(Modifier.height(4.dp))
                            Text(entry.label, style = MaterialTheme.typography.titleSmall, maxLines = 1, overflow = TextOverflow.Ellipsis)
                            Text("${entry.changes.size} file • ${entry.totalBytes} B", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        if (!entry.isExternalNote) {
                            IconButton(onClick = { onRestoreEntry(entry.id) }) {
                                Icon(Icons.Default.Restore, contentDescription = "Restore to this revision")
                            }
                        }
                    }
                }
            }
        }
    }

    if (showCheckpointDialog) {
        AlertDialog(
            onDismissRequest = { showCheckpointDialog = false },
            title = { Text("Simpan Checkpoint Manual") },
            text = {
                OutlinedTextField(
                    value = checkpointLabel,
                    onValueChange = { checkpointLabel = it },
                    label = { Text("Label checkpoint") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
            },
            confirmButton = {
                Button(onClick = {
                    onCreateCheckpoint(checkpointLabel)
                    checkpointLabel = ""
                    showCheckpointDialog = false
                }) { Text("Simpan") }
            },
            dismissButton = {
                TextButton(onClick = { showCheckpointDialog = false }) { Text("Batal") }
            }
        )
    }

    state.selectedEntry?.let { entry ->
        AlertDialog(
            onDismissRequest = onDismissEntry,
            title = { Text(entry.label, maxLines = 2, overflow = TextOverflow.Ellipsis) },
            text = {
                Column(modifier = Modifier.verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    Text("Actor: ${entry.actor} • ${entry.changes.size} file", style = MaterialTheme.typography.labelMedium)
                    entry.changes.forEach { ch ->
                        HorizontalDivider()
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.SpaceBetween
                        ) {
                            Text(ch.relPath, style = MaterialTheme.typography.labelSmall, fontWeight = FontWeight.Bold, modifier = Modifier.weight(1f))
                            TextButton(onClick = { onRestoreFile(entry.id, ch.relPath) }) {
                                Text("Pulihkan File")
                            }
                        }
                        state.selectedDiffs[ch.relPath]?.let { lines ->
                            DiffPreviewBlock(diffLines = lines)
                        }
                    }
                }
            },
            confirmButton = {
                Button(onClick = { onRestoreEntry(entry.id) }) {
                    Text("Pulihkan Revisi Ini")
                }
            },
            dismissButton = {
                TextButton(onClick = onDismissEntry) { Text("Tutup") }
            }
        )
    }
}

@Composable
fun PromptLibraryScreen(
    defaultPackage: String,
    defaultFile: String,
    onUsePromptInStudio: (PromptTemplateItem, String) -> Unit,
    onBack: () -> Unit
) {
    val context = LocalContext.current
    var selectedCategory by remember { mutableStateOf("Semua") }
    var fileVar by remember(defaultFile) { mutableStateOf(defaultFile) }
    var pkgVar by remember(defaultPackage) { mutableStateOf(defaultPackage) }
    var selVar by remember { mutableStateOf("") }

    val list = remember(selectedCategory) {
        if (selectedCategory == "Semua") PromptLibraryCatalog.ITEMS
        else PromptLibraryCatalog.ITEMS.filter { it.category == selectedCategory }
    }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = "Pustaka Prompt AI (${PromptLibraryCatalog.ITEMS.size})",
                subtitle = "Variabel otomatis: {file}, {package}, {selection}",
                onBack = onBack
            )
        }
    ) { pad ->
        LazyColumn(
            modifier = Modifier
                .fillMaxSize()
                .padding(pad)
                .padding(14.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp),
            contentPadding = PaddingValues(bottom = 24.dp)
        ) {
            item {
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp), modifier = Modifier.fillMaxWidth()) {
                    OutlinedTextField(
                        value = pkgVar,
                        onValueChange = { pkgVar = it },
                        label = { Text("{package}") },
                        singleLine = true,
                        modifier = Modifier.weight(1f)
                    )
                    OutlinedTextField(
                        value = fileVar,
                        onValueChange = { fileVar = it },
                        label = { Text("{file}") },
                        singleLine = true,
                        modifier = Modifier.weight(1f)
                    )
                }
                Spacer(Modifier.height(6.dp))
                OutlinedTextField(
                    value = selVar,
                    onValueChange = { selVar = it },
                    label = { Text("{selection} / teks kustom") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                Spacer(Modifier.height(8.dp))
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .horizontalScroll(rememberScrollState()),
                    horizontalArrangement = Arrangement.spacedBy(6.dp)
                ) {
                    (listOf("Semua") + PromptLibraryCatalog.CATEGORIES).forEach { cat ->
                        FilterChip(
                            selected = selectedCategory == cat,
                            onClick = { selectedCategory = cat },
                            label = { Text(cat) }
                        )
                    }
                }
            }

            items(list, key = { it.id }) { tpl ->
                val resolved = PromptLibraryCatalog.format(tpl, fileVar, pkgVar, selVar)
                Card(
                    shape = RoundedCornerShape(12.dp),
                    colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant),
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Column(modifier = Modifier.padding(12.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                        Text("${tpl.category} • ${tpl.title}", style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold)
                        Text(resolved, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            OutlinedButton(onClick = { copyToClipboard(context, tpl.title, resolved) }) {
                                Icon(Icons.Default.ContentCopy, contentDescription = null, modifier = Modifier.size(16.dp))
                                Spacer(Modifier.width(4.dp))
                                Text("Salin")
                            }
                            Button(onClick = { onUsePromptInStudio(tpl, resolved) }) {
                                Text("Pakai di AI Studio")
                            }
                        }
                    }
                }
            }
        }
    }
}

@Composable
fun CommonEditScreen(
    activeProject: ApkProject?,
    manifest: AxmlDecodeResult?,
    onApplyCommonEdit: (appName: String, pkg: String, vName: String, vCode: String, minSdk: String, targetSdk: String, (String) -> Unit) -> Unit,
    onBack: () -> Unit
) {
    val summary = manifest?.summary
    var appName by remember(activeProject?.id) { mutableStateOf(activeProject?.name.orEmpty()) }
    var packageName by remember(activeProject?.id, summary) { mutableStateOf(summary?.packageName ?: activeProject?.packageName.orEmpty()) }
    var versionName by remember(activeProject?.id, summary) { mutableStateOf(summary?.versionName ?: activeProject?.versionName.orEmpty()) }
    var versionCode by remember(activeProject?.id, summary) { mutableStateOf(summary?.versionCode ?: activeProject?.versionCode.orEmpty()) }
    var minSdk by remember(activeProject?.id, summary) { mutableStateOf(summary?.minSdkVersion.orEmpty()) }
    var targetSdk by remember(activeProject?.id, summary) { mutableStateOf(summary?.targetSdkVersion.orEmpty()) }
    var feedback by remember { mutableStateOf<String?>(null) }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = "Common Edit",
                subtitle = activeProject?.name ?: "Metadata APK",
                onBack = onBack
            )
        }
    ) { pad ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(pad)
                .verticalScroll(rememberScrollState())
                .padding(16.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            if (activeProject == null) {
                Text("Pilih atau buka proyek APK terlebih dahulu.")
                return@Column
            }
            OutlinedTextField(value = appName, onValueChange = { appName = it }, label = { Text("App Name") }, singleLine = true, modifier = Modifier.fillMaxWidth())
            OutlinedTextField(value = packageName, onValueChange = { packageName = it }, label = { Text("Package Name") }, singleLine = true, modifier = Modifier.fillMaxWidth())
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                OutlinedTextField(value = versionName, onValueChange = { versionName = it }, label = { Text("Version Name") }, singleLine = true, modifier = Modifier.weight(1f))
                OutlinedTextField(value = versionCode, onValueChange = { versionCode = it }, label = { Text("Version Code") }, singleLine = true, modifier = Modifier.weight(1f))
            }
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                OutlinedTextField(value = minSdk, onValueChange = { minSdk = it }, label = { Text("Min SDK") }, singleLine = true, modifier = Modifier.weight(1f))
                OutlinedTextField(value = targetSdk, onValueChange = { targetSdk = it }, label = { Text("Target SDK") }, singleLine = true, modifier = Modifier.weight(1f))
            }
            if (!feedback.isNullOrBlank()) {
                Surface(color = MaterialTheme.colorScheme.secondaryContainer, shape = RoundedCornerShape(10.dp), modifier = Modifier.fillMaxWidth()) {
                    Text(feedback.orEmpty(), modifier = Modifier.padding(10.dp), style = MaterialTheme.typography.bodySmall)
                }
            }
            Button(
                onClick = {
                    onApplyCommonEdit(appName, packageName, versionName, versionCode, minSdk, targetSdk) { msg ->
                        feedback = msg
                    }
                },
                modifier = Modifier
                    .fillMaxWidth()
                    .testTag("common_edit_save_btn")
            ) {
                Icon(Icons.Default.Save, contentDescription = null, modifier = Modifier.size(18.dp))
                Spacer(Modifier.width(6.dp))
                Text("Save Common Edits (Journal)")
            }
        }
    }
}
