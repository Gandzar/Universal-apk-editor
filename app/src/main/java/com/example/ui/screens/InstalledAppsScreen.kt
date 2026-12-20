package com.example.ui.screens

import androidx.compose.foundation.Image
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
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Apps
import androidx.compose.material.icons.filled.Build
import androidx.compose.material.icons.filled.Code
import androidx.compose.material.icons.filled.Edit
import androidx.compose.material.icons.filled.Refresh
import androidx.compose.material.icons.filled.Share
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Surface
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
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.core.graphics.drawable.toBitmap
import com.example.engine.ApkWorkspaceEngine
import com.example.ui.InstalledAppItem
import com.example.ui.components.EmptyToolState
import com.example.ui.components.SearchField
import com.example.ui.components.ToolTopAppBar
import com.example.ui.components.shareExportedFile
import java.io.File

private enum class AppFilter { USER, ALL, SYSTEM }

@Composable
fun InstalledAppsScreen(
    apps: List<InstalledAppItem>,
    isLoading: Boolean,
    onLoadApps: () -> Unit,
    onOpenApkFile: (File, String) -> Unit,
    onOpenSimpleEdit: (File, String) -> Unit = { f, t -> onOpenApkFile(f, t) },
    onOpenCommonEdit: (File, String) -> Unit = { f, t -> onOpenApkFile(f, t) },
    onOpenResEncryption: (File, String) -> Unit = { f, t -> onOpenApkFile(f, t) },
    onOpenObfuscateString: (File, String) -> Unit = { f, t -> onOpenApkFile(f, t) },
    onOpenGetSignature: (File) -> Unit = {},
    onOpenXmlEdit: (File, String) -> Unit = { f, t -> onOpenApkFile(f, t) },
    onBack: () -> Unit
) {
    val context = LocalContext.current
    var query by remember { mutableStateOf("") }
    var filter by remember { mutableStateOf(AppFilter.ALL) }
    var selectedApp by remember { mutableStateOf<InstalledAppItem?>(null) }

    LaunchedEffect(Unit) {
        if (apps.isEmpty()) onLoadApps()
    }

    val filtered = remember(apps, query, filter) {
        apps.filter { app ->
            val matchesFilter = when (filter) {
                AppFilter.USER -> !app.isSystemApp
                AppFilter.SYSTEM -> app.isSystemApp
                AppFilter.ALL -> true
            }
            val matchesQuery = query.isBlank() ||
                app.appName.contains(query, ignoreCase = true) ||
                app.packageName.contains(query, ignoreCase = true)
            matchesFilter && matchesQuery
        }
    }

    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = "Installed Apps",
                subtitle = "${filtered.size} package(s)",
                onBack = onBack,
                actions = {
                    IconButton(onClick = onLoadApps, modifier = Modifier.testTag("refresh_apps_button")) {
                        Icon(Icons.Default.Refresh, contentDescription = "Refresh installed apps")
                    }
                }
            )
        }
    ) { innerPadding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
                .padding(horizontal = 16.dp)
        ) {
            SearchField(
                query = query,
                onQueryChange = { query = it },
                placeholder = "Search by app name or package ID",
                testTag = "apps_search_input"
            )
            Spacer(Modifier.height(10.dp))
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                FilterChip(
                    selected = filter == AppFilter.ALL,
                    onClick = { filter = AppFilter.ALL },
                    label = { Text("All (${apps.size})") }
                )
                FilterChip(
                    selected = filter == AppFilter.USER,
                    onClick = { filter = AppFilter.USER },
                    label = { Text("User (${apps.count { !it.isSystemApp }})") }
                )
                FilterChip(
                    selected = filter == AppFilter.SYSTEM,
                    onClick = { filter = AppFilter.SYSTEM },
                    label = { Text("System (${apps.count { it.isSystemApp }})") }
                )
            }
            Spacer(Modifier.height(8.dp))

            when {
                isLoading -> {
                    Box(Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
                        CircularProgressIndicator()
                    }
                }
                filtered.isEmpty() -> {
                    EmptyToolState(
                        icon = Icons.Default.Apps,
                        title = "No matching apps",
                        subtitle = "Try clearing your search filter or refreshing the list."
                    )
                }
                else -> {
                    LazyColumn(
                        verticalArrangement = Arrangement.spacedBy(10.dp),
                        contentPadding = PaddingValues(bottom = 24.dp)
                    ) {
                        items(filtered, key = { it.packageName }) { app ->
                            InstalledAppCard(app = app, onClick = { selectedApp = app })
                        }
                    }
                }
            }
        }
    }

    selectedApp?.let { app ->
        AlertDialog(
            onDismissRequest = { selectedApp = null },
            title = {
                Text(
                    text = "Edit Mode",
                    style = MaterialTheme.typography.titleLarge,
                    fontWeight = androidx.compose.ui.text.font.FontWeight.Bold,
                    color = MaterialTheme.colorScheme.primary
                )
            },
            text = {
                Column(
                    modifier = Modifier
                        .fillMaxWidth()
                        .verticalScroll(rememberScrollState()),
                    verticalArrangement = Arrangement.spacedBy(4.dp)
                ) {
                    Text(
                        text = app.appName,
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                        maxLines = 1,
                        overflow = TextOverflow.Ellipsis
                    )
                    androidx.compose.material3.HorizontalDivider(modifier = Modifier.padding(vertical = 4.dp))

                    val editModes = listOf(
                        Triple("Full Edit Mode", Icons.Default.Build, "Workspace lengkap: String, Files, Manifest, Smali/Java"),
                        Triple("Simple Edit", Icons.Default.Apps, "Ganti gambar, audio, dan aset tanpa dekompilasi penuh"),
                        Triple("Common Edit", Icons.Default.Edit, "Ubah nama app, ikon, versi, package ID, & target SDK"),
                        Triple("RES Encryption", Icons.Default.Code, "Enkripsi resource, string, & proteksi anti-repack"),
                        Triple("Obfuscate String", Icons.Default.Code, "Kaburkan string sensitif untuk keamanan DEX"),
                        Triple("Get Signature", Icons.Default.Share, "Inspeksi sertifikat V1/V2/V3 & fingerprint SHA-256"),
                        Triple("XML File Edit", Icons.Default.Edit, "Sunting langsung AndroidManifest.xml atau layout XML")
                    )

                    editModes.forEach { (modeTitle, icon, desc) ->
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clip(RoundedCornerShape(8.dp))
                                .clickable {
                                    val targetFile = File(app.apkPath)
                                    selectedApp = null
                                    when (modeTitle) {
                                        "Full Edit Mode" -> onOpenApkFile(targetFile, app.appName)
                                        "Simple Edit" -> onOpenSimpleEdit(targetFile, app.appName)
                                        "Common Edit" -> onOpenCommonEdit(targetFile, app.appName)
                                        "RES Encryption" -> onOpenResEncryption(targetFile, app.appName)
                                        "Obfuscate String" -> onOpenObfuscateString(targetFile, app.appName)
                                        "Get Signature" -> onOpenGetSignature(targetFile)
                                        "XML File Edit" -> onOpenXmlEdit(targetFile, app.appName)
                                        else -> onOpenApkFile(targetFile, app.appName)
                                    }
                                }
                                .padding(vertical = 12.dp, horizontal = 8.dp),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(16.dp)
                        ) {
                            Icon(
                                imageVector = icon,
                                contentDescription = null,
                                tint = MaterialTheme.colorScheme.primary,
                                modifier = Modifier.size(24.dp)
                            )
                            Column(modifier = Modifier.weight(1f)) {
                                Text(
                                    text = modeTitle,
                                    style = MaterialTheme.typography.bodyLarge,
                                    fontWeight = androidx.compose.ui.text.font.FontWeight.Medium
                                )
                                Text(
                                    text = desc,
                                    style = MaterialTheme.typography.bodySmall,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                                    maxLines = 1,
                                    overflow = TextOverflow.Ellipsis
                                )
                            }
                        }
                    }
                }
            },
            confirmButton = {},
            dismissButton = {
                TextButton(onClick = { selectedApp = null }) {
                    Text("Cancel")
                }
            }
        )
    }
}

@Composable
private fun InstalledAppCard(
    app: InstalledAppItem,
    onClick: () -> Unit
) {
    val bmp = remember(app.packageName) {
        app.icon?.let { runCatching { it.toBitmap(96, 96).asImageBitmap() }.getOrNull() }
    }
    Card(
        modifier = Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(16.dp))
            .clickable(onClick = onClick)
            .testTag("app_item_${app.packageName}"),
        shape = RoundedCornerShape(16.dp),
        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.7f)),
        border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
    ) {
        Row(
            modifier = Modifier.padding(14.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            if (bmp != null) {
                Image(
                    bitmap = bmp,
                    contentDescription = "${app.appName} icon",
                    modifier = Modifier
                        .size(44.dp)
                        .clip(RoundedCornerShape(12.dp))
                )
            } else {
                Surface(
                    modifier = Modifier.size(44.dp),
                    shape = RoundedCornerShape(12.dp),
                    color = MaterialTheme.colorScheme.primaryContainer
                ) {
                    Box(contentAlignment = Alignment.Center) {
                        Icon(Icons.Default.Apps, contentDescription = null)
                    }
                }
            }

            Column(modifier = Modifier.weight(1f)) {
                Text(
                    text = app.appName,
                    style = MaterialTheme.typography.titleMedium,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Text(
                    text = app.packageName,
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Spacer(Modifier.height(4.dp))
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    Text(
                        text = "v${app.versionName}",
                        style = MaterialTheme.typography.labelSmall,
                        color = MaterialTheme.colorScheme.primary
                    )
                    Text(
                        text = ApkWorkspaceEngine.formatBytes(app.apkSizeBytes),
                        style = MaterialTheme.typography.labelSmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                    if (app.splitCount > 0) {
                        Text(
                            text = "${app.splitCount} splits",
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.tertiary
                        )
                    }
                }
            }
        }
    }
}
