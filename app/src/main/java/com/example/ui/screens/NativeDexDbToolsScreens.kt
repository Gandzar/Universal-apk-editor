package com.example.ui.screens

import android.net.Uri
import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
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
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.AutoFixHigh
import androidx.compose.material.icons.filled.Code
import androidx.compose.material.icons.filled.ContentCopy
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material.icons.filled.Edit
import androidx.compose.material.icons.filled.FolderOpen
import androidx.compose.material.icons.filled.Memory
import androidx.compose.material.icons.filled.PlayArrow
import androidx.compose.material.icons.filled.Share
import androidx.compose.material.icons.filled.Storage
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Surface
import androidx.compose.material3.Tab
import androidx.compose.material3.TabRow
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
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.R
import com.example.engine.DexEngine
import com.example.engine.ElfStringEntry
import com.example.ui.ToolsUiState
import com.example.ui.components.EmptyToolState
import com.example.ui.components.MonospaceCodePanel
import com.example.ui.components.SearchField
import com.example.ui.components.StatBadge
import com.example.ui.components.ToolTopAppBar
import com.example.ui.components.copyToClipboard
import com.example.ui.components.shareExportedFile
import com.example.ui.theme.JetBrainsMonoFamily

@Composable
fun SoEditorScreen(
    state: ToolsUiState,
    onLoadUri: (Uri) -> Unit,
    onPatchString: (ElfStringEntry, String) -> Unit,
    onOpenAiAssistant: () -> Unit = {},
    onBack: () -> Unit
) {
    val context = LocalContext.current
    val picker = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) onLoadUri(uri)
    }
    var search by remember { mutableStateOf("") }
    var tab by remember { mutableIntStateOf(0) }
    var editing by remember { mutableStateOf<ElfStringEntry?>(null) }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = stringResource(R.string.action_so_editor),
                subtitle = state.soFile?.name,
                onBack = onBack,
                actions = {
                    IconButton(
                        onClick = onOpenAiAssistant,
                        modifier = Modifier.testTag("so_ai_button")
                    ) {
                        Icon(Icons.Default.AutoFixHigh, contentDescription = "AI Native Assistant")
                    }
                    state.soPatchedFile?.let { out ->
                        IconButton(onClick = { shareExportedFile(context, out, "application/octet-stream") }) {
                            Icon(Icons.Default.Share, contentDescription = stringResource(R.string.cd_share))
                        }
                    }
                    IconButton(onClick = { picker.launch(arrayOf("*/*")) }) {
                        Icon(Icons.Default.FolderOpen, contentDescription = "Open .so")
                    }
                }
            )
        }
    ) { pad ->
        Column(modifier = Modifier.fillMaxSize().padding(pad)) {
            if (state.isBusy) LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
            state.error?.let { Text(it, color = MaterialTheme.colorScheme.error, modifier = Modifier.padding(16.dp)) }

            val elf = state.soData
            if (elf == null) {
                EmptyToolState(
                    icon = Icons.Default.Memory,
                    title = "ELF / .so Native Editor",
                    subtitle = "Inspect ELF32/ELF64 headers, sections (.rodata, .dynstr, .strtab), and safely patch native strings in place.",
                    actionButton = {
                        Button(onClick = { picker.launch(arrayOf("*/*")) }) { Text("Select .so File") }
                    },
                    modifier = Modifier.fillMaxSize()
                )
            } else {
                Row(
                    modifier = Modifier.fillMaxWidth().padding(horizontal = 12.dp, vertical = 6.dp),
                    horizontalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    StatBadge("Arch", elf.machine, modifier = Modifier.weight(1f))
                    StatBadge(
                        "Format",
                        if (elf.is64Bit) "ELF64" else "ELF32",
                        accent = MaterialTheme.colorScheme.secondary,
                        modifier = Modifier.weight(0.7f)
                    )
                }
                TabRow(selectedTabIndex = tab) {
                    Tab(selected = tab == 0, onClick = { tab = 0 }, text = { Text("Strings (${elf.strings.size})") })
                    Tab(selected = tab == 1, onClick = { tab = 1 }, text = { Text("Sections (${elf.sections.size})") })
                }
                Column(modifier = Modifier.padding(12.dp)) {
                    SearchField(
                        query = search,
                        onQueryChange = { search = it },
                        placeholder = "Filter strings or section names"
                    )
                    Spacer(Modifier.height(8.dp))
                    if (tab == 0) {
                        val filtered = remember(elf, search) {
                            (if (search.isBlank()) elf.strings
                            else elf.strings.filter { it.value.contains(search, true) || it.sectionName.contains(search, true) }).take(400)
                        }
                        LazyColumn(
                            verticalArrangement = Arrangement.spacedBy(8.dp),
                            contentPadding = PaddingValues(bottom = 24.dp)
                        ) {
                            items(filtered, key = { it.fileOffset }) { entry ->
                                Surface(
                                    shape = RoundedCornerShape(12.dp),
                                    color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f),
                                    border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .clip(RoundedCornerShape(12.dp))
                                        .clickable { editing = entry }
                                ) {
                                    Row(modifier = Modifier.padding(12.dp), verticalAlignment = Alignment.CenterVertically) {
                                        Column(modifier = Modifier.weight(1f)) {
                                            Text(
                                                text = "${entry.sectionName} @ 0x${entry.fileOffset.toString(16)} (max ${entry.maxByteLength}B)",
                                                fontFamily = JetBrainsMonoFamily,
                                                fontSize = 10.sp,
                                                color = MaterialTheme.colorScheme.primary
                                            )
                                            Text(entry.value, maxLines = 2, overflow = TextOverflow.Ellipsis)
                                        }
                                        Icon(Icons.Default.Edit, contentDescription = "Patch", modifier = Modifier.size(18.dp))
                                    }
                                }
                            }
                        }
                    } else {
                        val filtered = remember(elf, search) {
                            if (search.isBlank()) elf.sections
                            else elf.sections.filter { it.name.contains(search, true) }
                        }
                        LazyColumn(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                            items(filtered, key = { "${it.name}_${it.offset}" }) { sec ->
                                Surface(
                                    shape = RoundedCornerShape(12.dp),
                                    color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f),
                                    border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
                                ) {
                                    Row(
                                        modifier = Modifier.fillMaxWidth().padding(12.dp),
                                        horizontalArrangement = Arrangement.SpaceBetween
                                    ) {
                                        Column {
                                            Text(sec.name, fontFamily = JetBrainsMonoFamily, fontSize = 13.sp)
                                            Text(sec.type, style = MaterialTheme.typography.labelSmall)
                                        }
                                        Text(
                                            text = "off=0x${sec.offset.toString(16)} size=${sec.size}B",
                                            fontFamily = JetBrainsMonoFamily,
                                            fontSize = 11.sp,
                                            color = MaterialTheme.colorScheme.onSurfaceVariant
                                        )
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    editing?.let { entry ->
        var text by remember(entry.fileOffset) { mutableStateOf(entry.value) }
        val byteCount = text.toByteArray(Charsets.UTF_8).size
        val fits = byteCount <= entry.maxByteLength
        AlertDialog(
            onDismissRequest = { editing = null },
            title = { Text("Patch Native String") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    Text(
                        text = "Offset 0x${entry.fileOffset.toString(16)} • $byteCount / ${entry.maxByteLength} bytes",
                        style = MaterialTheme.typography.labelMedium,
                        color = if (fits) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.error
                    )
                    OutlinedTextField(
                        value = text,
                        onValueChange = { text = it },
                        isError = !fits,
                        modifier = Modifier.fillMaxWidth()
                    )
                }
            },
            confirmButton = {
                Button(
                    enabled = fits,
                    onClick = {
                        onPatchString(entry, text)
                        editing = null
                    }
                ) { Text("Patch & Save") }
            },
            dismissButton = { TextButton(onClick = { editing = null }) { Text("Cancel") } }
        )
    }
}

@Composable
fun DexToolsScreen(
    state: ToolsUiState,
    onLoadUri: (Uri) -> Unit,
    onDecompileClass: (String) -> Unit = {},
    onCloseClassPreview: () -> Unit = {},
    onOpenAiAssistant: () -> Unit = {},
    onBack: () -> Unit
) {
    val context = LocalContext.current
    val picker = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) onLoadUri(uri)
    }
    var tab by remember { mutableIntStateOf(0) }
    var search by remember { mutableStateOf("") }
    var smaliDir by remember(state.dexFileName) { mutableStateOf("") }
    var showJavaTree by remember { mutableStateOf(false) }

    BackHandler(
        enabled = tab == 1 && (state.dexSelectedClass != null || smaliDir.isNotEmpty())
    ) {
        if (state.dexSelectedClass != null) {
            onCloseClassPreview()
        } else {
            smaliDir = smaliDir.substringBeforeLast('/', "")
        }
    }

    // XOR String Encryption Workbench state
    var plainText by remember { mutableStateOf("https://api.example.com/v1/config") }
    var xorKey by remember { mutableStateOf("ApkEditorKey") }
    var encodedResult by remember { mutableStateOf(DexEngine.obfuscateStringXorBase64("https://api.example.com/v1/config", "ApkEditorKey")) }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = stringResource(R.string.action_dex_tools),
                subtitle = state.dexFileName.ifBlank { null },
                onBack = onBack,
                actions = {
                    IconButton(
                        onClick = onOpenAiAssistant,
                        modifier = Modifier.testTag("dex_ai_button")
                    ) {
                        Icon(Icons.Default.AutoFixHigh, contentDescription = "AI DEX Assistant")
                    }
                    IconButton(onClick = { picker.launch(arrayOf("*/*")) }) {
                        Icon(Icons.Default.FolderOpen, contentDescription = "Open DEX or APK")
                    }
                }
            )
        }
    ) { pad ->
        Column(modifier = Modifier.fillMaxSize().padding(pad)) {
            if (state.isBusy) LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
            state.error?.let { Text(it, color = MaterialTheme.colorScheme.error, modifier = Modifier.padding(16.dp)) }

            TabRow(selectedTabIndex = tab) {
                Tab(selected = tab == 0, onClick = { tab = 0 }, text = { Text("DEX Analyzer", maxLines = 1) })
                Tab(selected = tab == 1, onClick = { tab = 1 }, text = { Text("Smali & Java", maxLines = 1) })
                Tab(selected = tab == 2, onClick = { tab = 2 }, text = { Text("Encryptor", maxLines = 1) })
            }

            if (tab == 2) {
                Column(
                    modifier = Modifier.fillMaxSize().padding(16.dp).verticalScroll(rememberScrollState()),
                    verticalArrangement = Arrangement.spacedBy(12.dp)
                ) {
                    Text("XOR + Base64 String Obfuscator", style = MaterialTheme.typography.titleMedium)
                    OutlinedTextField(
                        value = plainText,
                        onValueChange = { plainText = it },
                        label = { Text("Plain String") },
                        modifier = Modifier.fillMaxWidth()
                    )
                    OutlinedTextField(
                        value = xorKey,
                        onValueChange = { xorKey = it },
                        label = { Text("XOR Key") },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        Button(onClick = {
                            encodedResult = DexEngine.obfuscateStringXorBase64(plainText, xorKey)
                        }) { Text("Encrypt") }
                        Button(onClick = {
                            plainText = runCatching {
                                DexEngine.deobfuscateStringXorBase64(encodedResult, xorKey)
                            }.getOrElse { "Decode error: ${it.message}" }
                        }) { Text("Decrypt") }
                    }
                    OutlinedTextField(
                        value = encodedResult,
                        onValueChange = { encodedResult = it },
                        label = { Text("Obfuscated Payload") },
                        trailingIcon = {
                            IconButton(onClick = { copyToClipboard(context, "Obfuscated String", encodedResult) }) {
                                Icon(Icons.Default.ContentCopy, contentDescription = stringResource(R.string.cd_copy))
                            }
                        },
                        modifier = Modifier.fillMaxWidth()
                    )
                }
            } else if (tab == 1) {
                val dex = state.dexData
                if (dex == null || state.dexClasses.isEmpty()) {
                    EmptyToolState(
                        icon = Icons.Default.Code,
                        title = "Smali & Java Decompiler",
                        subtitle = "Open a .dex or .apk file to decompile Dalvik classes into authentic Smali bytecode and readable Java source.",
                        actionButton = {
                            Button(onClick = { picker.launch(arrayOf("*/*")) }) { Text("Select DEX or APK") }
                        },
                        modifier = Modifier.fillMaxSize()
                    )
                } else {
                    var viewJava by remember(state.dexSelectedClass) { mutableStateOf(showJavaTree) }
                    val selectedDesc = state.dexSelectedClass
                    if (selectedDesc == null) {
                        SmaliJavaDirectoryBrowser(
                            rootFolderLabel = if (showJavaTree) "java" else "smali",
                            classes = state.dexClasses,
                            currentDir = smaliDir,
                            showJavaExtension = showJavaTree,
                            onToggleJavaExtension = { showJavaTree = it },
                            onNavigateDir = { smaliDir = it },
                            onInspectClass = onDecompileClass,
                            onEditClassSmali = null,
                            modifier = Modifier.fillMaxSize().padding(12.dp)
                        )
                    } else {
                        val relPath = selectedDesc.removePrefix("L").removeSuffix(";")
                        val ext = if (viewJava) ".java" else ".smali"
                        val rootLabel = if (viewJava) "java" else "smali"
                        val codeShown = if (viewJava) state.dexDecompiledJava else state.dexDecompiledSmali
                        Column(modifier = Modifier.padding(12.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                horizontalArrangement = Arrangement.spacedBy(8.dp),
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                IconButton(onClick = onCloseClassPreview) {
                                    Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Back to folder")
                                }
                                FilterChip(
                                    selected = viewJava,
                                    onClick = { viewJava = true },
                                    label = { Text("Java") },
                                    modifier = Modifier.testTag("dex_view_java_chip")
                                )
                                FilterChip(
                                    selected = !viewJava,
                                    onClick = { viewJava = false },
                                    label = { Text("Smali") },
                                    modifier = Modifier.testTag("dex_view_smali_chip")
                                )
                                Spacer(Modifier.weight(1f))
                                IconButton(onClick = {
                                    copyToClipboard(context, if (viewJava) "Java" else "Smali", codeShown)
                                }) {
                                    Icon(Icons.Default.ContentCopy, contentDescription = stringResource(R.string.cd_copy))
                                }
                            }
                            Text(
                                text = "$rootLabel/$relPath$ext",
                                fontFamily = JetBrainsMonoFamily,
                                fontSize = 11.sp,
                                color = MaterialTheme.colorScheme.primary,
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis
                            )
                            MonospaceCodePanel(
                                code = codeShown.ifBlank { "Decompiling..." },
                                fontSizeSp = 12,
                                lineWrap = false,
                                modifier = Modifier.fillMaxWidth().weight(1f)
                            )
                        }
                    }
                }
            } else {
                val dex = state.dexData
                if (dex == null) {
                    EmptyToolState(
                        icon = Icons.Default.Code,
                        title = "Analyze classes.dex",
                        subtitle = "Select a .dex or .apk file to inspect Dalvik headers, Adler32/SHA-1 integrity, class descriptors, and MUTF-8 strings.",
                        actionButton = {
                            Button(onClick = { picker.launch(arrayOf("*/*")) }) { Text("Select DEX or APK") }
                        },
                        modifier = Modifier.fillMaxSize()
                    )
                } else {
                    var showClasses by remember { mutableStateOf(true) }
                    Column(modifier = Modifier.padding(12.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp), modifier = Modifier.fillMaxWidth()) {
                            StatBadge("DEX v${dex.header.version}", "${dex.header.classDefsSize} classes", modifier = Modifier.weight(1f))
                            StatBadge(
                                "Methods",
                                dex.header.methodIdsSize.toString(),
                                accent = MaterialTheme.colorScheme.secondary,
                                modifier = Modifier.weight(1f)
                            )
                        }
                        Text(
                            text = "Adler32: ${dex.header.checksumHex} (Computed: ${dex.header.computedChecksumHex})",
                            fontFamily = JetBrainsMonoFamily,
                            fontSize = 11.sp,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            FilterChip(
                                selected = showClasses,
                                onClick = { showClasses = true },
                                label = { Text("Classes (${dex.classDescriptors.size})") }
                            )
                            FilterChip(
                                selected = !showClasses,
                                onClick = { showClasses = false },
                                label = { Text("Strings (${dex.strings.size})") }
                            )
                        }
                        SearchField(query = search, onQueryChange = { search = it }, placeholder = "Filter classes or strings")
                        val list = remember(dex, showClasses, search) {
                            val src = if (showClasses) dex.classDescriptors else dex.strings
                            (if (search.isBlank()) src else src.filter { it.contains(search, true) }).take(500)
                        }
                        LazyColumn(verticalArrangement = Arrangement.spacedBy(6.dp), modifier = Modifier.weight(1f)) {
                            items(list) { entry ->
                                Surface(
                                    shape = RoundedCornerShape(10.dp),
                                    color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.55f),
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .clip(RoundedCornerShape(10.dp))
                                        .clickable(enabled = showClasses) {
                                            onDecompileClass(entry)
                                            tab = 1
                                        }
                                ) {
                                    Text(
                                        text = entry,
                                        fontFamily = JetBrainsMonoFamily,
                                        fontSize = 11.sp,
                                        modifier = Modifier.padding(10.dp),
                                        maxLines = 2,
                                        overflow = TextOverflow.Ellipsis
                                    )
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

@Composable
fun SqliteEditorScreen(
    state: ToolsUiState,
    onLoadUri: (Uri) -> Unit,
    onSelectTable: (String) -> Unit,
    onRunSql: (String) -> Unit,
    onUpdateCell: (Long, String, String) -> Unit,
    onDeleteRow: (Long) -> Unit,
    onOpenAiAssistant: () -> Unit = {},
    onBack: () -> Unit
) {
    val context = LocalContext.current
    val picker = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) onLoadUri(uri)
    }
    var sqlText by remember { mutableStateOf("SELECT name, sql FROM sqlite_master;") }
    var editingCell by remember { mutableStateOf<Triple<Long, String, String>?>(null) }

    LaunchedEffect(state.sqliteLastSql) {
        val last = state.sqliteLastSql
        if (!last.isNullOrBlank()) {
            sqlText = last
        }
    }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = stringResource(R.string.action_sqlite_editor),
                subtitle = state.sqliteFile?.name,
                onBack = onBack,
                actions = {
                    IconButton(
                        onClick = onOpenAiAssistant,
                        modifier = Modifier.testTag("sqlite_ai_button")
                    ) {
                        Icon(Icons.Default.AutoFixHigh, contentDescription = "AI SQLite Assistant")
                    }
                    state.sqliteFile?.let { file ->
                        IconButton(onClick = { shareExportedFile(context, file, "application/octet-stream") }) {
                            Icon(Icons.Default.Share, contentDescription = stringResource(R.string.cd_share))
                        }
                    }
                    IconButton(onClick = { picker.launch(arrayOf("*/*")) }) {
                        Icon(Icons.Default.FolderOpen, contentDescription = "Open .db")
                    }
                }
            )
        }
    ) { pad ->
        Column(modifier = Modifier.fillMaxSize().padding(pad).padding(12.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            if (state.isBusy) LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
            state.error?.let { Text(it, color = MaterialTheme.colorScheme.error) }

            if (state.sqliteFile == null) {
                EmptyToolState(
                    icon = Icons.Default.Storage,
                    title = "SQLite Database Editor",
                    subtitle = "Open any .db or .sqlite file to browse tables, inspect rows, edit cells, or execute custom SQL queries.",
                    actionButton = {
                        Button(onClick = { picker.launch(arrayOf("*/*")) }) { Text("Select .db File") }
                    },
                    modifier = Modifier.weight(1f)
                )
            } else {
                Row(
                    modifier = Modifier.horizontalScroll(rememberScrollState()),
                    horizontalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    state.sqliteTables.forEach { tbl ->
                        FilterChip(
                            selected = tbl.name == state.sqliteSelectedTable,
                            onClick = { onSelectTable(tbl.name) },
                            label = { Text("${tbl.name} (${tbl.rowCount})") }
                        )
                    }
                }

                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedTextField(
                        value = sqlText,
                        onValueChange = { sqlText = it },
                        label = { Text("SQL Query") },
                        singleLine = true,
                        modifier = Modifier.weight(1f)
                    )
                    IconButton(onClick = { onRunSql(sqlText) }, modifier = Modifier.testTag("run_sql_button")) {
                        Icon(Icons.Default.PlayArrow, contentDescription = "Run SQL")
                    }
                }

                val res = state.sqliteQueryResult
                if (res != null) {
                    LazyColumn(verticalArrangement = Arrangement.spacedBy(8.dp), modifier = Modifier.weight(1f)) {
                        items(res.rows) { row ->
                            val rowId = if (res.columns.firstOrNull() == "_rowid_") row.firstOrNull()?.toLongOrNull() else null
                            Card(
                                shape = RoundedCornerShape(12.dp),
                                colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f)),
                                border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
                            ) {
                                Column(modifier = Modifier.fillMaxWidth().padding(12.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                                    Row(
                                        modifier = Modifier.fillMaxWidth(),
                                        horizontalArrangement = Arrangement.SpaceBetween,
                                        verticalAlignment = Alignment.CenterVertically
                                    ) {
                                        Text(
                                            text = if (rowId != null) "Row #$rowId" else "Result Row",
                                            style = MaterialTheme.typography.labelMedium,
                                            color = MaterialTheme.colorScheme.primary
                                        )
                                        if (rowId != null) {
                                            IconButton(onClick = { onDeleteRow(rowId) }) {
                                                Icon(Icons.Default.Delete, contentDescription = stringResource(R.string.cd_delete), tint = MaterialTheme.colorScheme.error, modifier = Modifier.size(18.dp))
                                            }
                                        }
                                    }
                                    res.columns.forEachIndexed { colIdx, colName ->
                                        if (colName == "_rowid_") return@forEachIndexed
                                        val valStr = row.getOrElse(colIdx) { "" }
                                        Row(
                                            modifier = Modifier
                                                .fillMaxWidth()
                                                .clip(RoundedCornerShape(6.dp))
                                                .clickable(enabled = rowId != null) {
                                                    if (rowId != null) editingCell = Triple(rowId, colName, valStr)
                                                }
                                                .padding(vertical = 3.dp),
                                            horizontalArrangement = Arrangement.SpaceBetween
                                        ) {
                                            Text(colName, fontFamily = JetBrainsMonoFamily, fontSize = 11.sp, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                            Spacer(Modifier.width(12.dp))
                                            Text(valStr, fontFamily = JetBrainsMonoFamily, fontSize = 12.sp, maxLines = 2, overflow = TextOverflow.Ellipsis)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    editingCell?.let { (rowid, col, initial) ->
        var txt by remember(rowid, col) { mutableStateOf(initial) }
        AlertDialog(
            onDismissRequest = { editingCell = null },
            title = { Text("Edit $col (row #$rowid)") },
            text = { OutlinedTextField(value = txt, onValueChange = { txt = it }, modifier = Modifier.fillMaxWidth()) },
            confirmButton = {
                Button(onClick = {
                    onUpdateCell(rowid, col, txt)
                    editingCell = null
                }) { Text("Update") }
            },
            dismissButton = { TextButton(onClick = { editingCell = null }) { Text("Cancel") } }
        )
    }
}
