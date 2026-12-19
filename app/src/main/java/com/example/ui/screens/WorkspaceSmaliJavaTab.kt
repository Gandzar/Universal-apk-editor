package com.example.ui.screens

import androidx.compose.foundation.BorderStroke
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
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.Build
import androidx.compose.material.icons.filled.ChevronRight
import androidx.compose.material.icons.filled.Code
import androidx.compose.material.icons.filled.ContentCopy
import androidx.compose.material.icons.filled.DriveFileMove
import androidx.compose.material.icons.filled.Edit
import androidx.compose.material.icons.filled.Folder
import androidx.compose.material.icons.filled.FolderOpen
import androidx.compose.material.icons.filled.FolderZip
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.engine.DexClassEntry
import com.example.engine.SmaliJavaEngine
import com.example.ui.WorkspaceUiState
import com.example.ui.components.MonospaceCodePanel
import com.example.ui.components.SearchField
import com.example.ui.components.copyToClipboard
import com.example.ui.theme.JetBrainsMonoFamily

@Composable
fun WorkspaceSmaliJavaTab(
    state: WorkspaceUiState,
    editorFontSizeSp: Int,
    lineWrap: Boolean,
    currentDir: String,
    onNavigateDir: (String) -> Unit,
    onDecompileAllDex: () -> Unit,
    onCompileSmaliToDex: () -> Unit,
    onSelectDex: (String) -> Unit,
    onInspectClass: (String) -> Unit,
    onEditClassSmali: (String) -> Unit,
    onOpenDiskFolder: (String) -> Unit,
    onCloseClassPreview: () -> Unit
) {
    val context = LocalContext.current
    var showJavaTree by remember { mutableStateOf(false) }

    val selectedDex = state.selectedDexForDecompile.ifBlank { "classes.dex" }
    val smaliFolderName = remember(selectedDex) { SmaliJavaEngine.smaliFolderNameForDex(selectedDex) }
    val matchingDiskFolder = remember(state.smaliFolders, smaliFolderName) {
        state.smaliFolders.firstOrNull { it.folderName == smaliFolderName }
    }

    if (state.decompiledClassDescriptor != null) {
        var viewJava by remember(state.decompiledClassDescriptor) { mutableStateOf(showJavaTree) }
        val classRelPath = state.decompiledClassDescriptor.removePrefix("L").removeSuffix(";")
        val classSimple = classRelPath.substringAfterLast('/')
        val ext = if (viewJava) ".java" else ".smali"
        val displayRoot = if (viewJava) "java" else smaliFolderName
        val shownCode = if (viewJava) state.decompiledJavaText else state.decompiledSmaliText

        Column(
            modifier = Modifier
                .fillMaxSize()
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
                    modifier = Modifier.weight(1f)
                ) {
                    IconButton(onClick = onCloseClassPreview) {
                        Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Back to folder")
                    }
                    Column {
                        Text(
                            text = "$classSimple$ext",
                            style = MaterialTheme.typography.titleMedium,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis
                        )
                        Text(
                            text = "$displayRoot/$classRelPath$ext",
                            fontFamily = JetBrainsMonoFamily,
                            fontSize = 10.sp,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis
                        )
                    }
                }
                IconButton(onClick = {
                    copyToClipboard(context, if (viewJava) "Java Source" else "Smali Code", shownCode)
                }) {
                    Icon(Icons.Default.ContentCopy, contentDescription = "Copy code", modifier = Modifier.size(18.dp))
                }
            }

            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                FilterChip(
                    selected = viewJava,
                    onClick = { viewJava = true },
                    label = { Text("Java (Decompiled)") },
                    modifier = Modifier.testTag("workspace_view_java_chip")
                )
                FilterChip(
                    selected = !viewJava,
                    onClick = { viewJava = false },
                    label = { Text("Smali") },
                    modifier = Modifier.testTag("workspace_view_smali_chip")
                )
                Spacer(Modifier.weight(1f))
                OutlinedButton(
                    onClick = { onEditClassSmali(state.decompiledClassDescriptor) },
                    modifier = Modifier.testTag("workspace_edit_smali_button")
                ) {
                    Icon(Icons.Default.Edit, contentDescription = null, modifier = Modifier.size(16.dp))
                    Spacer(Modifier.width(4.dp))
                    Text("Edit .smali")
                }
            }

            MonospaceCodePanel(
                code = shownCode.ifBlank { "Decompiling..." },
                fontSizeSp = editorFontSizeSp,
                lineWrap = lineWrap,
                modifier = Modifier
                    .fillMaxWidth()
                    .weight(1f)
            )
        }
        return
    }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .padding(12.dp),
        verticalArrangement = Arrangement.spacedBy(10.dp)
    ) {
        Card(
            shape = RoundedCornerShape(16.dp),
            colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.72f)),
            border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
        ) {
            Column(
                modifier = Modifier.fillMaxWidth().padding(12.dp),
                verticalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.SpaceBetween
                ) {
                    Text(
                        "Apktool Smali & Java Engine",
                        style = MaterialTheme.typography.titleMedium,
                        color = MaterialTheme.colorScheme.primary
                    )
                    if (matchingDiskFolder != null) {
                        TextButton(
                            onClick = { onOpenDiskFolder(matchingDiskFolder.folderName) },
                            modifier = Modifier.testTag("open_smali_disk_folder_button")
                        ) {
                            Icon(Icons.Default.FolderOpen, contentDescription = null, modifier = Modifier.size(16.dp))
                            Spacer(Modifier.width(4.dp))
                            Text("/${matchingDiskFolder.folderName}")
                        }
                    }
                }
                val smaliTotal = state.smaliFolders.sumOf { it.smaliFileCount }
                val pendingCount = state.smaliFolders.count { it.hasPendingChanges }
                Text(
                    text = if (state.smaliFolders.isEmpty()) {
                        "${state.dexEntries.size} DEX file(s). Browse folders below or decompile to editable smali/ directories on disk."
                    } else {
                        "${state.smaliFolders.size} folder(s) • $smaliTotal .smali file(s)" +
                            if (pendingCount > 0) " • $pendingCount modified (auto-compiles on Build)" else ""
                    },
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )

                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    Button(
                        onClick = onDecompileAllDex,
                        enabled = state.dexEntries.isNotEmpty() && !state.isBusy,
                        modifier = Modifier.weight(1f).testTag("decompile_dex_smali_button")
                    ) {
                        Icon(Icons.Default.FolderZip, contentDescription = null, modifier = Modifier.size(16.dp))
                        Spacer(Modifier.width(6.dp))
                        Text(if (state.smaliFolders.isEmpty()) "Decompile → smali/" else "Re-Decompile")
                    }
                    if (state.smaliFolders.isNotEmpty()) {
                        OutlinedButton(
                            onClick = onCompileSmaliToDex,
                            enabled = !state.isBusy,
                            modifier = Modifier.weight(1f).testTag("compile_smali_dex_button")
                        ) {
                            Icon(Icons.Default.Build, contentDescription = null, modifier = Modifier.size(16.dp))
                            Spacer(Modifier.width(6.dp))
                            Text("Compile → DEX")
                        }
                    }
                }
            }
        }

        if (state.dexEntries.size > 1) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .horizontalScroll(rememberScrollState()),
                horizontalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                state.dexEntries.forEach { dexName ->
                    val folderLabel = SmaliJavaEngine.smaliFolderNameForDex(dexName)
                    FilterChip(
                        selected = state.selectedDexForDecompile == dexName,
                        onClick = { onSelectDex(dexName) },
                        label = { Text("$folderLabel/ ($dexName)") }
                    )
                }
            }
        }

        SmaliJavaDirectoryBrowser(
            rootFolderLabel = if (showJavaTree) "java" else smaliFolderName,
            classes = state.dexClasses,
            currentDir = currentDir,
            showJavaExtension = showJavaTree,
            onToggleJavaExtension = { showJavaTree = it },
            onNavigateDir = onNavigateDir,
            onInspectClass = onInspectClass,
            onEditClassSmali = onEditClassSmali,
            emptyMessage = if (state.dexEntries.isEmpty()) {
                "No classes.dex found in this APK."
            } else {
                "No classes in this directory."
            },
            modifier = Modifier.weight(1f)
        )
    }
}

@Composable
fun SmaliJavaDirectoryBrowser(
    rootFolderLabel: String,
    classes: List<DexClassEntry>,
    currentDir: String,
    showJavaExtension: Boolean,
    onToggleJavaExtension: (Boolean) -> Unit,
    onNavigateDir: (String) -> Unit,
    onInspectClass: (String) -> Unit,
    onEditClassSmali: ((String) -> Unit)? = null,
    emptyMessage: String = "No classes found.",
    modifier: Modifier = Modifier
) {
    var search by remember { mutableStateOf("") }
    val ext = if (showJavaExtension) ".java" else ".smali"

    val dirEntries = remember(classes, currentDir) {
        SmaliJavaEngine.listVirtualDirectory(classes, currentDir)
    }

    val searchResults = remember(classes, search) {
        if (search.isBlank()) emptyList()
        else classes.filter {
            it.dotName.contains(search, ignoreCase = true) ||
                it.descriptor.contains(search, ignoreCase = true)
        }.take(300)
    }

    val segments = remember(currentDir) {
        currentDir.split('/').filter { it.isNotBlank() }
    }

    Column(
        modifier = modifier.fillMaxWidth(),
        verticalArrangement = Arrangement.spacedBy(8.dp)
    ) {
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            FilterChip(
                selected = !showJavaExtension,
                onClick = { onToggleJavaExtension(false) },
                label = { Text("smali/") },
                modifier = Modifier.testTag("tree_mode_smali_chip")
            )
            FilterChip(
                selected = showJavaExtension,
                onClick = { onToggleJavaExtension(true) },
                label = { Text("java/") },
                modifier = Modifier.testTag("tree_mode_java_chip")
            )
            Spacer(Modifier.weight(1f))
            Text(
                text = "${classes.size} classes",
                style = MaterialTheme.typography.labelSmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant
            )
        }

        // Breadcrumb directory navigation bar
        Surface(
            shape = RoundedCornerShape(12.dp),
            color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.45f),
            border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline.copy(alpha = 0.6f)),
            modifier = Modifier.fillMaxWidth()
        ) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .horizontalScroll(rememberScrollState())
                    .padding(horizontal = 8.dp, vertical = 4.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Surface(
                    shape = RoundedCornerShape(8.dp),
                    color = if (segments.isEmpty()) MaterialTheme.colorScheme.primaryContainer
                    else MaterialTheme.colorScheme.surface,
                    modifier = Modifier
                        .clip(RoundedCornerShape(8.dp))
                        .clickable { onNavigateDir("") }
                        .testTag("smali_breadcrumb_root")
                ) {
                    Row(
                        modifier = Modifier.padding(horizontal = 10.dp, vertical = 6.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Icon(
                            Icons.Default.Folder,
                            contentDescription = "Root folder",
                            tint = MaterialTheme.colorScheme.primary,
                            modifier = Modifier.size(15.dp)
                        )
                        Spacer(Modifier.width(4.dp))
                        Text(
                            text = rootFolderLabel,
                            fontFamily = JetBrainsMonoFamily,
                            fontSize = 11.sp,
                            fontWeight = FontWeight.SemiBold,
                            color = MaterialTheme.colorScheme.onSurface
                        )
                    }
                }

                segments.forEachIndexed { idx, segment ->
                    Icon(
                        Icons.Default.ChevronRight,
                        contentDescription = null,
                        tint = MaterialTheme.colorScheme.onSurfaceVariant,
                        modifier = Modifier.size(16.dp)
                    )
                    val targetPath = segments.take(idx + 1).joinToString("/")
                    val isLast = idx == segments.lastIndex
                    Surface(
                        shape = RoundedCornerShape(8.dp),
                        color = if (isLast) MaterialTheme.colorScheme.primaryContainer
                        else MaterialTheme.colorScheme.surface,
                        modifier = Modifier
                            .clip(RoundedCornerShape(8.dp))
                            .clickable { onNavigateDir(targetPath) }
                    ) {
                        Text(
                            text = segment,
                            fontFamily = JetBrainsMonoFamily,
                            fontSize = 11.sp,
                            fontWeight = if (isLast) FontWeight.SemiBold else FontWeight.Normal,
                            color = MaterialTheme.colorScheme.onSurface,
                            modifier = Modifier.padding(horizontal = 10.dp, vertical = 6.dp)
                        )
                    }
                }
            }
        }

        SearchField(
            query = search,
            onQueryChange = { search = it },
            placeholder = "Search all classes ($ext)"
        )

        if (search.isNotBlank()) {
            if (searchResults.isEmpty()) {
                Box(Modifier.fillMaxWidth().weight(1f), contentAlignment = Alignment.Center) {
                    Text("No matching classes.", color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            } else {
                LazyColumn(
                    modifier = Modifier.weight(1f),
                    verticalArrangement = Arrangement.spacedBy(8.dp),
                    contentPadding = PaddingValues(bottom = 24.dp)
                ) {
                    items(searchResults, key = { it.descriptor }) { cls ->
                        val relPath = cls.descriptor.removePrefix("L").removeSuffix(";")
                        ClassFileRow(
                            fileName = "${cls.simpleName}$ext",
                            subtitle = "$rootFolderLabel/$relPath$ext • ${cls.methodCount} methods",
                            showJavaExtension = showJavaExtension,
                            onOpen = { onInspectClass(cls.descriptor) },
                            onEditSmali = onEditClassSmali?.let { cb -> { cb(cls.descriptor) } }
                        )
                    }
                }
            }
        } else if (dirEntries.isEmpty() && segments.isEmpty()) {
            Box(Modifier.fillMaxWidth().weight(1f), contentAlignment = Alignment.Center) {
                Text(emptyMessage, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        } else {
            LazyColumn(
                modifier = Modifier.weight(1f),
                verticalArrangement = Arrangement.spacedBy(8.dp),
                contentPadding = PaddingValues(bottom = 24.dp)
            ) {
                if (segments.isNotEmpty()) {
                    item(key = ".._parent") {
                        val parent = segments.dropLast(1).joinToString("/")
                        Surface(
                            shape = RoundedCornerShape(14.dp),
                            color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.35f),
                            border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline.copy(alpha = 0.6f)),
                            modifier = Modifier
                                .fillMaxWidth()
                                .clip(RoundedCornerShape(14.dp))
                                .clickable { onNavigateDir(parent) }
                                .testTag("smali_dir_parent_row")
                        ) {
                            Row(
                                modifier = Modifier.padding(horizontal = 12.dp, vertical = 12.dp),
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Icon(
                                    imageVector = Icons.Default.DriveFileMove,
                                    contentDescription = "Parent folder",
                                    tint = MaterialTheme.colorScheme.secondary,
                                    modifier = Modifier.size(20.dp)
                                )
                                Spacer(Modifier.width(10.dp))
                                Column(modifier = Modifier.weight(1f)) {
                                    Text(
                                        text = "..",
                                        fontFamily = JetBrainsMonoFamily,
                                        style = MaterialTheme.typography.titleSmall
                                    )
                                    Text(
                                        text = "Up to ${if (parent.isBlank()) "$rootFolderLabel/" else "$rootFolderLabel/$parent/"}",
                                        style = MaterialTheme.typography.labelSmall,
                                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                                        maxLines = 1,
                                        overflow = TextOverflow.Ellipsis
                                    )
                                }
                            }
                        }
                    }
                }

                items(dirEntries, key = { (if (it.isDirectory) "d:" else "f:") + it.fullPath }) { entry ->
                    if (entry.isDirectory) {
                        Surface(
                            shape = RoundedCornerShape(14.dp),
                            color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f),
                            border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                            modifier = Modifier
                                .fillMaxWidth()
                                .clip(RoundedCornerShape(14.dp))
                                .clickable { onNavigateDir(entry.fullPath) }
                                .testTag("smali_folder_${entry.name}")
                        ) {
                            Row(
                                modifier = Modifier.padding(horizontal = 12.dp, vertical = 12.dp),
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Icon(
                                    imageVector = Icons.Default.Folder,
                                    contentDescription = "Folder ${entry.name}",
                                    tint = MaterialTheme.colorScheme.tertiary,
                                    modifier = Modifier.size(24.dp)
                                )
                                Spacer(Modifier.width(10.dp))
                                Column(modifier = Modifier.weight(1f)) {
                                    Text(
                                        text = entry.name,
                                        style = MaterialTheme.typography.titleSmall,
                                        maxLines = 1,
                                        overflow = TextOverflow.Ellipsis
                                    )
                                    val meta = buildString {
                                        if (entry.childDirCount > 0) append("${entry.childDirCount} folder(s) • ")
                                        append("${entry.childFileCount} file(s)")
                                    }
                                    Text(
                                        text = meta,
                                        style = MaterialTheme.typography.labelSmall,
                                        color = MaterialTheme.colorScheme.onSurfaceVariant
                                    )
                                }
                                Icon(
                                    imageVector = Icons.Default.ChevronRight,
                                    contentDescription = null,
                                    tint = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                        }
                    } else {
                        val cls = entry.classEntry ?: return@items
                        ClassFileRow(
                            fileName = "${entry.name}$ext",
                            subtitle = "${cls.methodCount} methods • ${cls.fieldCount} fields",
                            showJavaExtension = showJavaExtension,
                            onOpen = { onInspectClass(cls.descriptor) },
                            onEditSmali = onEditClassSmali?.let { cb -> { cb(cls.descriptor) } }
                        )
                    }
                }
            }
        }
    }
}

@Composable
private fun ClassFileRow(
    fileName: String,
    subtitle: String,
    showJavaExtension: Boolean,
    onOpen: () -> Unit,
    onEditSmali: (() -> Unit)?
) {
    Surface(
        shape = RoundedCornerShape(14.dp),
        color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f),
        border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
        modifier = Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(14.dp))
            .clickable(onClick = onOpen)
    ) {
        Row(
            modifier = Modifier.padding(horizontal = 12.dp, vertical = 10.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            Icon(
                imageVector = Icons.Default.Code,
                contentDescription = null,
                tint = if (showJavaExtension) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.secondary,
                modifier = Modifier.size(20.dp)
            )
            Spacer(Modifier.width(10.dp))
            Column(modifier = Modifier.weight(1f)) {
                Text(
                    text = fileName,
                    fontFamily = JetBrainsMonoFamily,
                    fontSize = 12.sp,
                    fontWeight = FontWeight.Medium,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Text(
                    text = subtitle,
                    style = MaterialTheme.typography.labelSmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
            }
            if (onEditSmali != null) {
                IconButton(onClick = onEditSmali) {
                    Icon(Icons.Default.Edit, contentDescription = "Edit Smali", modifier = Modifier.size(18.dp))
                }
            }
        }
    }
}
