package com.example.ui.screens

import android.net.Uri
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.clickable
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
import androidx.compose.material.icons.filled.AutoFixHigh
import androidx.compose.material.icons.filled.CallMerge
import androidx.compose.material.icons.filled.ContentCopy
import androidx.compose.material.icons.filled.Description
import androidx.compose.material.icons.filled.Edit
import androidx.compose.material.icons.filled.FolderOpen
import androidx.compose.material.icons.filled.Palette
import androidx.compose.material.icons.filled.Save
import androidx.compose.material.icons.filled.Share
import androidx.compose.material.icons.filled.VerifiedUser
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.Checkbox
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
import com.example.engine.ApkWorkspaceEngine
import com.example.engine.BuildErrorContext
import com.example.engine.BuildOperationType
import com.example.ui.ToolsUiState
import com.example.ui.components.BuildErrorBannerCard
import com.example.ui.components.EmptyToolState
import com.example.ui.components.MonospaceCodePanel
import com.example.ui.components.SearchField
import com.example.ui.components.StatBadge
import com.example.ui.components.ToolTopAppBar
import com.example.ui.components.copyToClipboard
import com.example.ui.components.shareExportedFile
import com.example.ui.theme.JetBrainsMonoFamily

@Composable
fun SignVerifyScreen(
    state: ToolsUiState,
    buildFailure: BuildErrorContext? = null,
    onPickApkUri: (Uri) -> Unit,
    onSignApk: () -> Unit,
    onFixWithAi: () -> Unit = {},
    onDismissBuildFailure: () -> Unit = {},
    onOpenAiAssistant: () -> Unit = {},
    onBack: () -> Unit
) {
    val context = LocalContext.current
    val picker = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) onPickApkUri(uri)
    }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = stringResource(R.string.action_sign_verify),
                subtitle = state.signatureReport?.fileName,
                onBack = onBack,
                actions = {
                    IconButton(
                        onClick = onOpenAiAssistant,
                        modifier = Modifier.testTag("sign_ai_button")
                    ) {
                        Icon(Icons.Default.AutoFixHigh, contentDescription = "AI Signature Auditor")
                    }
                    IconButton(
                        onClick = { picker.launch(arrayOf("*/*")) },
                        modifier = Modifier.testTag("sign_pick_apk_button")
                    ) {
                        Icon(Icons.Default.FolderOpen, contentDescription = "Pick APK")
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
            if (state.isBusy) LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
            if (buildFailure != null && buildFailure.operation == BuildOperationType.SIGN_APK) {
                BuildErrorBannerCard(
                    failure = buildFailure,
                    onFixWithAi = onFixWithAi,
                    onDismiss = onDismissBuildFailure
                )
            } else {
                state.error?.let { err ->
                    Text(err, color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodyMedium)
                }
            }

            val report = state.signatureReport
            if (report == null) {
                EmptyToolState(
                    icon = Icons.Default.VerifiedUser,
                    title = "Verify or Sign an APK",
                    subtitle = "Select an APK file to inspect v1/v2/v3 signatures, certificate fingerprints, or apply a test RSA-2048 JAR signature.",
                    actionButton = {
                        Button(onClick = { picker.launch(arrayOf("*/*")) }) {
                            Text("Select APK File")
                        }
                    }
                )
            } else {
                Row(horizontalArrangement = Arrangement.spacedBy(10.dp), modifier = Modifier.fillMaxWidth()) {
                    StatBadge(
                        label = "JAR v1",
                        value = if (report.hasV1Signature) "Present" else "Absent",
                        accent = if (report.hasV1Signature) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.error,
                        modifier = Modifier.weight(1f)
                    )
                    StatBadge(
                        label = "APK v2/v3 Block",
                        value = if (report.hasV2OrV3Block) "Present" else "Absent",
                        accent = MaterialTheme.colorScheme.secondary,
                        modifier = Modifier.weight(1f)
                    )
                }

                Row(horizontalArrangement = Arrangement.spacedBy(10.dp), modifier = Modifier.fillMaxWidth()) {
                    Button(
                        onClick = onSignApk,
                        modifier = Modifier.weight(1f).testTag("sign_execute_button")
                    ) {
                        Text("Sign with Test Key")
                    }
                    if (state.signedOutputApk != null) {
                        OutlinedButton(
                            onClick = { shareExportedFile(context, state.signedOutputApk) },
                            modifier = Modifier.weight(1f)
                        ) {
                            Icon(Icons.Default.Share, contentDescription = null, modifier = Modifier.size(16.dp))
                            Spacer(Modifier.width(6.dp))
                            Text("Export Signed")
                        }
                    }
                }

                report.notes.forEach { note ->
                    Text(note, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.tertiary)
                }

                report.certificates.forEach { cert ->
                    Card(
                        shape = RoundedCornerShape(16.dp),
                        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.7f)),
                        border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
                    ) {
                        Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                horizontalArrangement = Arrangement.SpaceBetween,
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Text(cert.entryName, style = MaterialTheme.typography.titleMedium)
                                IconButton(onClick = { copyToClipboard(context, "SHA-256", cert.sha256) }) {
                                    Icon(Icons.Default.ContentCopy, contentDescription = stringResource(R.string.cd_copy), modifier = Modifier.size(18.dp))
                                }
                            }
                            Text("Subject: ${cert.subject}", style = MaterialTheme.typography.bodySmall)
                            Text("Issuer: ${cert.issuer}", style = MaterialTheme.typography.bodySmall)
                            Text("Algorithm: ${cert.sigAlgName} • Serial: ${cert.serialHex}", style = MaterialTheme.typography.labelMedium)
                            Text("Valid: ${cert.validFrom} → ${cert.validTo}", style = MaterialTheme.typography.labelSmall)
                            Text("SHA-256: ${cert.sha256}", fontFamily = JetBrainsMonoFamily, fontSize = 11.sp)
                            Text("SHA-1: ${cert.sha1}", fontFamily = JetBrainsMonoFamily, fontSize = 11.sp)
                            Text("MD5: ${cert.md5}", fontFamily = JetBrainsMonoFamily, fontSize = 11.sp)
                        }
                    }
                }
            }
        }
    }
}

@Composable
fun ArscEditorScreen(
    state: ToolsUiState,
    onLoadUri: (Uri) -> Unit,
    onEditString: (Int, String) -> Unit,
    onSaveArsc: () -> Unit,
    onOpenAiAssistant: () -> Unit = {},
    onBack: () -> Unit
) {
    val context = LocalContext.current
    val picker = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) onLoadUri(uri)
    }
    var selectedTab by remember { mutableIntStateOf(0) }
    var search by remember { mutableStateOf("") }
    var editingDialog by remember { mutableStateOf<Pair<Int, String>?>(null) }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = stringResource(R.string.action_arsc_editor),
                subtitle = state.arscFileName.ifBlank { null },
                onBack = onBack,
                actions = {
                    IconButton(
                        onClick = onOpenAiAssistant,
                        modifier = Modifier.testTag("arsc_ai_button")
                    ) {
                        Icon(Icons.Default.AutoFixHigh, contentDescription = "AI Resource Assistant")
                    }
                    if (state.arscExportedFile != null) {
                        IconButton(onClick = { shareExportedFile(context, state.arscExportedFile, "application/octet-stream") }) {
                            Icon(Icons.Default.Share, contentDescription = stringResource(R.string.cd_share))
                        }
                    }
                    if (state.arscData != null && state.arscModifiedStrings.isNotEmpty()) {
                        IconButton(onClick = onSaveArsc, modifier = Modifier.testTag("arsc_save_button")) {
                            Icon(Icons.Default.Save, contentDescription = stringResource(R.string.cd_save))
                        }
                    }
                    IconButton(onClick = { picker.launch(arrayOf("*/*")) }) {
                        Icon(Icons.Default.FolderOpen, contentDescription = "Open ARSC or APK")
                    }
                }
            )
        }
    ) { pad ->
        Column(modifier = Modifier.fillMaxSize().padding(pad)) {
            if (state.isBusy) LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
            state.error?.let {
                Text(it, color = MaterialTheme.colorScheme.error, modifier = Modifier.padding(16.dp))
            }

            val data = state.arscData
            if (data == null) {
                EmptyToolState(
                    icon = Icons.Default.Palette,
                    title = "Open resources.arsc or APK",
                    subtitle = "Browse compiled Android resource IDs and edit global string pool entries in place.",
                    actionButton = {
                        Button(onClick = { picker.launch(arrayOf("*/*")) }) {
                            Text("Select .arsc or .apk")
                        }
                    },
                    modifier = Modifier.fillMaxSize()
                )
            } else {
                TabRow(selectedTabIndex = selectedTab) {
                    Tab(selected = selectedTab == 0, onClick = { selectedTab = 0 }, text = {
                        Text("String Pool (${data.globalStrings.size})")
                    })
                    Tab(selected = selectedTab == 1, onClick = { selectedTab = 1 }, text = {
                        Text("Resources (${data.resources.size})")
                    })
                }
                Column(modifier = Modifier.padding(12.dp)) {
                    SearchField(
                        query = search,
                        onQueryChange = { search = it },
                        placeholder = "Filter strings or resource keys"
                    )
                    Spacer(Modifier.height(8.dp))
                    if (selectedTab == 0) {
                        val filtered = remember(data, search) {
                            (if (search.isBlank()) data.globalStrings
                            else data.globalStrings.filter { it.value.contains(search, ignoreCase = true) }).take(400)
                        }
                        LazyColumn(
                            verticalArrangement = Arrangement.spacedBy(8.dp),
                            contentPadding = PaddingValues(bottom = 24.dp)
                        ) {
                            items(filtered, key = { it.index }) { item ->
                                val cur = state.arscModifiedStrings[item.index] ?: item.value
                                Surface(
                                    shape = RoundedCornerShape(12.dp),
                                    color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f),
                                    border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .clip(RoundedCornerShape(12.dp))
                                        .clickable { editingDialog = item.index to cur }
                                ) {
                                    Row(modifier = Modifier.padding(12.dp), verticalAlignment = Alignment.CenterVertically) {
                                        Text(
                                            text = "#${item.index}",
                                            fontFamily = JetBrainsMonoFamily,
                                            fontSize = 11.sp,
                                            color = MaterialTheme.colorScheme.primary,
                                            modifier = Modifier.width(56.dp)
                                        )
                                        Text(
                                            text = cur.ifEmpty { "<empty>" },
                                            modifier = Modifier.weight(1f),
                                            maxLines = 2,
                                            overflow = TextOverflow.Ellipsis
                                        )
                                        Icon(Icons.Default.Edit, contentDescription = "Edit", modifier = Modifier.size(18.dp))
                                    }
                                }
                            }
                        }
                    } else {
                        val filtered = remember(data, search) {
                            (if (search.isBlank()) data.resources
                            else data.resources.filter {
                                it.keyName.contains(search, true) ||
                                    it.typeName.contains(search, true) ||
                                    it.valuePreview.contains(search, true)
                            }).take(400)
                        }
                        LazyColumn(
                            verticalArrangement = Arrangement.spacedBy(8.dp),
                            contentPadding = PaddingValues(bottom = 24.dp)
                        ) {
                            items(filtered, key = { "${it.resourceId}_${it.config}" }) { res ->
                                Surface(
                                    shape = RoundedCornerShape(12.dp),
                                    color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f),
                                    border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
                                ) {
                                    Column(modifier = Modifier.fillMaxWidth().padding(12.dp)) {
                                        Text(
                                            text = "0x${Integer.toHexString(res.resourceId)}  •  ${res.typeName}/${res.keyName}",
                                            fontFamily = JetBrainsMonoFamily,
                                            fontSize = 11.sp,
                                            color = MaterialTheme.colorScheme.primary
                                        )
                                        Text(
                                            text = "${res.config}: ${res.valuePreview}",
                                            style = MaterialTheme.typography.bodySmall,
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

    editingDialog?.let { (idx, initial) ->
        var txt by remember(idx) { mutableStateOf(initial) }
        AlertDialog(
            onDismissRequest = { editingDialog = null },
            title = { Text("Edit String #$idx") },
            text = {
                OutlinedTextField(value = txt, onValueChange = { txt = it }, modifier = Modifier.fillMaxWidth())
            },
            confirmButton = {
                Button(onClick = {
                    onEditString(idx, txt)
                    editingDialog = null
                }) { Text("Apply") }
            },
            dismissButton = {
                TextButton(onClick = { editingDialog = null }) { Text("Cancel") }
            }
        )
    }
}

@Composable
fun AxmlViewerScreen(
    state: ToolsUiState,
    onLoadUri: (Uri) -> Unit,
    onOpenAiAssistant: () -> Unit = {},
    onBack: () -> Unit
) {
    val context = LocalContext.current
    val picker = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) onLoadUri(uri)
    }
    var search by remember { mutableStateOf("") }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = stringResource(R.string.action_axml_viewer),
                subtitle = state.axmlFileName.ifBlank { null },
                onBack = onBack,
                actions = {
                    IconButton(
                        onClick = onOpenAiAssistant,
                        modifier = Modifier.testTag("axml_ai_button")
                    ) {
                        Icon(Icons.Default.AutoFixHigh, contentDescription = "AI Manifest Auditor")
                    }
                    state.axmlResult?.let { res ->
                        IconButton(onClick = { copyToClipboard(context, "Decoded XML", res.xmlText) }) {
                            Icon(Icons.Default.ContentCopy, contentDescription = stringResource(R.string.cd_copy))
                        }
                    }
                    IconButton(onClick = { picker.launch(arrayOf("*/*")) }) {
                        Icon(Icons.Default.FolderOpen, contentDescription = "Open AXML or APK")
                    }
                }
            )
        }
    ) { pad ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(pad)
                .padding(12.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            if (state.isBusy) LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
            state.error?.let { Text(it, color = MaterialTheme.colorScheme.error) }

            val res = state.axmlResult
            if (res == null) {
                EmptyToolState(
                    icon = Icons.Default.Description,
                    title = "Decode Binary XML",
                    subtitle = "Select AndroidManifest.xml, a compiled res/layout/*.xml file, or an .apk to decode binary AXML into readable XML.",
                    actionButton = {
                        Button(onClick = { picker.launch(arrayOf("*/*")) }) {
                            Text("Select XML or APK")
                        }
                    },
                    modifier = Modifier.weight(1f)
                )
            } else {
                if (res.summary.packageName.isNotBlank()) {
                    Row(horizontalArrangement = Arrangement.spacedBy(8.dp), modifier = Modifier.fillMaxWidth()) {
                        StatBadge("Package", res.summary.packageName, modifier = Modifier.weight(1f))
                        StatBadge(
                            "Elements",
                            "${res.elementCount} tags",
                            accent = MaterialTheme.colorScheme.secondary,
                            modifier = Modifier.weight(0.6f)
                        )
                    }
                }
                SearchField(
                    query = search,
                    onQueryChange = { search = it },
                    placeholder = "Filter lines in decoded XML"
                )
                val shownXml = remember(res.xmlText, search) {
                    if (search.isBlank()) res.xmlText
                    else res.xmlText.lines().filter { it.contains(search, ignoreCase = true) }.joinToString("\n")
                }
                MonospaceCodePanel(
                    code = shownXml.ifBlank { "No matching lines." },
                    fontSizeSp = 12,
                    lineWrap = false,
                    modifier = Modifier.fillMaxWidth().weight(1f)
                )
            }
        }
    }
}

@Composable
fun SplitConverterScreen(
    state: ToolsUiState,
    buildFailure: BuildErrorContext? = null,
    onLoadBundleUri: (Uri) -> Unit,
    onTogglePart: (String) -> Unit,
    onMerge: (Boolean, Boolean) -> Unit,
    onFixWithAi: () -> Unit = {},
    onDismissBuildFailure: () -> Unit = {},
    onBack: () -> Unit
) {
    val context = LocalContext.current
    val picker = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) onLoadBundleUri(uri)
    }
    var signOutput by remember { mutableStateOf(true) }
    var compressLibs by remember { mutableStateOf(false) }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = stringResource(R.string.action_split_converter),
                subtitle = state.splitBundleFile?.name,
                onBack = onBack,
                actions = {
                    IconButton(onClick = { picker.launch(arrayOf("*/*")) }) {
                        Icon(Icons.Default.FolderOpen, contentDescription = "Select bundle")
                    }
                }
            )
        }
    ) { pad ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(pad)
                .padding(16.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            if (state.isBusy) LinearProgressIndicator(modifier = Modifier.fillMaxWidth())
            if (buildFailure != null && buildFailure.operation == BuildOperationType.MERGE_SPLITS) {
                BuildErrorBannerCard(
                    failure = buildFailure,
                    onFixWithAi = onFixWithAi,
                    onDismiss = onDismissBuildFailure
                )
            } else {
                state.error?.let { Text(it, color = MaterialTheme.colorScheme.error) }
            }

            if (state.splitParts.isEmpty()) {
                EmptyToolState(
                    icon = Icons.Default.CallMerge,
                    title = "AntiSplit APK Merger",
                    subtitle = "Select an .apks, .apkm, or .xapk bundle to inspect split APKs and merge them into a single universal .apk.",
                    actionButton = {
                        Button(onClick = { picker.launch(arrayOf("*/*")) }) {
                            Text("Select .apks / .apkm / .xapk")
                        }
                    },
                    modifier = Modifier.weight(1f)
                )
            } else {
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text("Sign merged APK", style = MaterialTheme.typography.bodyMedium)
                    Switch(checked = signOutput, onCheckedChange = { signOutput = it })
                }
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text("Compress native .so libs", style = MaterialTheme.typography.bodyMedium)
                    Switch(checked = compressLibs, onCheckedChange = { compressLibs = it })
                }

                LazyColumn(
                    verticalArrangement = Arrangement.spacedBy(8.dp),
                    modifier = Modifier.weight(1f)
                ) {
                    items(state.splitParts, key = { it.entryName }) { part ->
                        Surface(
                            shape = RoundedCornerShape(12.dp),
                            color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f),
                            border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
                        ) {
                            Row(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .clickable { onTogglePart(part.entryName) }
                                    .padding(10.dp),
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Checkbox(checked = part.selected, onCheckedChange = { onTogglePart(part.entryName) })
                                Column(modifier = Modifier.weight(1f)) {
                                    Text(part.entryName, style = MaterialTheme.typography.titleSmall)
                                    Text(
                                        text = "${if (part.isBase) "Base APK" else "Split"} • ${ApkWorkspaceEngine.formatBytes(part.sizeBytes)}",
                                        style = MaterialTheme.typography.labelSmall,
                                        color = MaterialTheme.colorScheme.onSurfaceVariant
                                    )
                                }
                            }
                        }
                    }
                }

                Row(horizontalArrangement = Arrangement.spacedBy(10.dp), modifier = Modifier.fillMaxWidth()) {
                    Button(
                        onClick = { onMerge(signOutput, compressLibs) },
                        modifier = Modifier.weight(1f).testTag("merge_splits_button")
                    ) {
                        Text("Convert to Universal APK")
                    }
                    state.splitMergedApk?.let { out ->
                        OutlinedButton(onClick = { shareExportedFile(context, out) }) {
                            Icon(Icons.Default.Share, contentDescription = null, modifier = Modifier.size(16.dp))
                            Spacer(Modifier.width(4.dp))
                            Text("Export")
                        }
                    }
                }
            }
        }
    }
}
