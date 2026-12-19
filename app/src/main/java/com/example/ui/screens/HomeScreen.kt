package com.example.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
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
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowForward
import androidx.compose.material.icons.filled.Android
import androidx.compose.material.icons.filled.Apps
import androidx.compose.material.icons.filled.AutoFixHigh
import androidx.compose.material.icons.filled.Build
import androidx.compose.material.icons.filled.CallMerge
import androidx.compose.material.icons.filled.Code
import androidx.compose.material.icons.filled.ColorLens
import androidx.compose.material.icons.filled.Description
import androidx.compose.material.icons.filled.FolderOpen
import androidx.compose.material.icons.filled.Memory
import androidx.compose.material.icons.filled.Palette
import androidx.compose.material.icons.filled.Storage
import androidx.compose.material.icons.filled.VerifiedUser
import androidx.compose.material.icons.filled.Workspaces
import androidx.compose.material3.AssistChip
import androidx.compose.material3.AssistChipDefaults
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import com.example.R
import com.example.data.EditorSettings
import com.example.ui.theme.ToolPalette

data class DashboardTool(
    val id: String,
    val title: String,
    val subtitle: String,
    val icon: ImageVector,
    val accent: Color,
    val route: String
)

object ToolIds {
    const val SELECT_APK = "select_apk"
    const val INSTALLED_APPS = "installed_apps"
    const val SAVED_PROJECTS = "saved_projects"
    const val SIGN_VERIFY = "sign_verify"
    const val ARSC_EDITOR = "arsc_editor"
    const val AXML_VIEWER = "axml_viewer"
    const val SPLIT_CONVERTER = "split_converter"
    const val SO_EDITOR = "so_editor"
    const val DEX_TOOLS = "dex_tools"
    const val SQLITE_EDITOR = "sqlite_editor"
    const val COLOR_CONVERTER = "color_converter"
    const val PATCH_TEMPLATES = "patch_templates"
}

@Composable
fun HomeScreen(
    settings: EditorSettings,
    projectCount: Int,
    onPickApk: () -> Unit,
    onInspectSelfApk: () -> Unit,
    onNavigate: (String) -> Unit,
    modifier: Modifier = Modifier
) {
    val basicTools = listOf(
        DashboardTool(
            id = ToolIds.SELECT_APK,
            title = stringResource(R.string.action_select_apk),
            subtitle = stringResource(R.string.action_select_apk_desc),
            icon = Icons.Default.FolderOpen,
            accent = ToolPalette.TealCard,
            route = "pick_apk"
        ),
        DashboardTool(
            id = ToolIds.INSTALLED_APPS,
            title = stringResource(R.string.action_installed_apps),
            subtitle = stringResource(R.string.action_installed_apps_desc),
            icon = Icons.Default.Apps,
            accent = ToolPalette.IndigoCard,
            route = Routes.INSTALLED_APPS
        ),
        DashboardTool(
            id = ToolIds.SAVED_PROJECTS,
            title = stringResource(R.string.action_saved_projects),
            subtitle = "$projectCount workspace(s) ready to edit or rebuild",
            icon = Icons.Default.Workspaces,
            accent = ToolPalette.AmberCard,
            route = Routes.PROJECTS
        )
    )

    val suiteTools = listOf(
        DashboardTool(
            id = ToolIds.SIGN_VERIFY,
            title = stringResource(R.string.action_sign_verify),
            subtitle = stringResource(R.string.action_sign_verify_desc),
            icon = Icons.Default.VerifiedUser,
            accent = ToolPalette.EmeraldCard,
            route = Routes.SIGN_VERIFY
        ),
        DashboardTool(
            id = ToolIds.ARSC_EDITOR,
            title = stringResource(R.string.action_arsc_editor),
            subtitle = stringResource(R.string.action_arsc_editor_desc),
            icon = Icons.Default.Palette,
            accent = ToolPalette.SkyCard,
            route = Routes.ARSC_EDITOR
        ),
        DashboardTool(
            id = ToolIds.AXML_VIEWER,
            title = stringResource(R.string.action_axml_viewer),
            subtitle = stringResource(R.string.action_axml_viewer_desc),
            icon = Icons.Default.Description,
            accent = ToolPalette.VioletCard,
            route = Routes.AXML_VIEWER
        ),
        DashboardTool(
            id = ToolIds.SPLIT_CONVERTER,
            title = stringResource(R.string.action_split_converter),
            subtitle = stringResource(R.string.action_split_converter_desc),
            icon = Icons.Default.CallMerge,
            accent = ToolPalette.OrangeCard,
            route = Routes.SPLIT_CONVERTER
        ),
        DashboardTool(
            id = ToolIds.SO_EDITOR,
            title = stringResource(R.string.action_so_editor),
            subtitle = stringResource(R.string.action_so_editor_desc),
            icon = Icons.Default.Memory,
            accent = ToolPalette.RoseCard,
            route = Routes.SO_EDITOR
        ),
        DashboardTool(
            id = ToolIds.DEX_TOOLS,
            title = stringResource(R.string.action_dex_tools),
            subtitle = stringResource(R.string.action_dex_tools_desc),
            icon = Icons.Default.Code,
            accent = ToolPalette.CyanCard,
            route = Routes.DEX_TOOLS
        ),
        DashboardTool(
            id = ToolIds.SQLITE_EDITOR,
            title = stringResource(R.string.action_sqlite_editor),
            subtitle = stringResource(R.string.action_sqlite_editor_desc),
            icon = Icons.Default.Storage,
            accent = ToolPalette.IndigoCard,
            route = Routes.SQLITE_EDITOR
        ),
        DashboardTool(
            id = ToolIds.COLOR_CONVERTER,
            title = stringResource(R.string.action_color_converter),
            subtitle = stringResource(R.string.action_color_converter_desc),
            icon = Icons.Default.ColorLens,
            accent = ToolPalette.TealCard,
            route = Routes.COLOR_CONVERTER
        ),
        DashboardTool(
            id = ToolIds.PATCH_TEMPLATES,
            title = stringResource(R.string.action_patch_templates),
            subtitle = stringResource(R.string.action_patch_templates_desc),
            icon = Icons.Default.Build,
            accent = ToolPalette.AmberCard,
            route = Routes.PATCH_TEMPLATES
        )
    ).filterNot { it.id in settings.hiddenToolIds }
        .filter { settings.showSmaliTools || (it.id != ToolIds.COLOR_CONVERTER && it.id != ToolIds.PATCH_TEMPLATES) }

    BoxWithConstraints(modifier = modifier.fillMaxSize()) {
        val columns = when {
            maxWidth >= 840.dp -> 3
            maxWidth >= 560.dp -> 2
            else -> 1
        }
        val rows = suiteTools.chunked(columns)

        LazyColumn(
            modifier = Modifier.fillMaxSize(),
            contentPadding = PaddingValues(bottom = 24.dp),
            verticalArrangement = Arrangement.spacedBy(16.dp)
        ) {
            item {
                DashboardHeaderBanner(
                    projectCount = projectCount,
                    hasAiKey = settings.geminiApiKey.isNotBlank(),
                    onInspectSelfApk = onInspectSelfApk,
                    onPickApk = onPickApk,
                    onOpenAiSettings = { onNavigate(Routes.SETTINGS) }
                )
            }

            item {
                Column(modifier = Modifier.padding(horizontal = 16.dp)) {
                    Text(
                        text = stringResource(R.string.basic_tools_title),
                        style = MaterialTheme.typography.headlineSmall
                    )
                    Text(
                        text = stringResource(R.string.basic_tools_subtitle),
                        style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
            }

            item {
                LazyRow(
                    contentPadding = PaddingValues(horizontal = 16.dp),
                    horizontalArrangement = Arrangement.spacedBy(12.dp)
                ) {
                    items(basicTools, key = { it.id }) { tool ->
                        FeaturedBasicCard(
                            tool = tool,
                            onClick = {
                                if (tool.route == "pick_apk") onPickApk()
                                else onNavigate(tool.route)
                            }
                        )
                    }
                }
            }

            item {
                Column(modifier = Modifier.padding(horizontal = 16.dp, vertical = 4.dp)) {
                    Text(
                        text = stringResource(R.string.binary_tools_title),
                        style = MaterialTheme.typography.headlineSmall
                    )
                    Text(
                        text = stringResource(R.string.binary_tools_subtitle),
                        style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
            }

            items(rows) { rowTools ->
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(horizontal = 16.dp),
                    horizontalArrangement = Arrangement.spacedBy(12.dp)
                ) {
                    for (tool in rowTools) {
                        SuiteToolCard(
                            tool = tool,
                            onClick = { onNavigate(tool.route) },
                            modifier = Modifier.weight(1f)
                        )
                    }
                    repeat(columns - rowTools.size) {
                        Spacer(modifier = Modifier.weight(1f))
                    }
                }
            }
        }
    }
}

@Composable
private fun DashboardHeaderBanner(
    projectCount: Int,
    hasAiKey: Boolean,
    onInspectSelfApk: () -> Unit,
    onPickApk: () -> Unit,
    onOpenAiSettings: () -> Unit
) {
    Surface(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 16.dp, vertical = 8.dp),
        shape = RoundedCornerShape(24.dp),
        color = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.7f),
        border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
    ) {
        Box(
            modifier = Modifier
                .background(
                    Brush.linearGradient(
                        listOf(
                            MaterialTheme.colorScheme.primary.copy(alpha = 0.16f),
                            MaterialTheme.colorScheme.secondary.copy(alpha = 0.12f),
                            Color.Transparent
                        )
                    )
                )
                .padding(18.dp)
        ) {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Row(
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.SpaceBetween,
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Column(modifier = Modifier.weight(1f)) {
                        Text(
                            text = stringResource(R.string.app_name),
                            style = MaterialTheme.typography.headlineMedium
                        )
                        Text(
                            text = "Universal APK & Binary Workbench",
                            style = MaterialTheme.typography.bodyMedium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                    Box(
                        modifier = Modifier
                            .size(44.dp)
                            .clip(RoundedCornerShape(14.dp))
                            .background(MaterialTheme.colorScheme.primary.copy(alpha = 0.18f)),
                        contentAlignment = Alignment.Center
                    ) {
                        Icon(
                            imageVector = Icons.Default.Android,
                            contentDescription = null,
                            tint = MaterialTheme.colorScheme.primary
                        )
                    }
                }
                Row(
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                    modifier = Modifier.fillMaxWidth()
                ) {
                    AssistChip(
                        onClick = onPickApk,
                        label = { Text("Open APK") },
                        leadingIcon = {
                            Icon(Icons.Default.FolderOpen, contentDescription = null, modifier = Modifier.size(16.dp))
                        },
                        colors = AssistChipDefaults.assistChipColors(
                            containerColor = MaterialTheme.colorScheme.primaryContainer,
                            labelColor = MaterialTheme.colorScheme.onPrimaryContainer
                        ),
                        modifier = Modifier.testTag("quick_open_apk_chip")
                    )
                    AssistChip(
                        onClick = onInspectSelfApk,
                        label = { Text("Inspect Self APK") },
                        leadingIcon = {
                            Icon(Icons.Default.Build, contentDescription = null, modifier = Modifier.size(16.dp))
                        },
                        modifier = Modifier.testTag("quick_inspect_self_chip")
                    )
                    AssistChip(
                        onClick = onOpenAiSettings,
                        label = { Text(if (hasAiKey) "Gemini AI Aktif" else "Atur Gemini AI") },
                        leadingIcon = {
                            Icon(Icons.Default.AutoFixHigh, contentDescription = null, modifier = Modifier.size(16.dp))
                        },
                        modifier = Modifier.testTag("quick_ai_settings_chip")
                    )
                }
                Text(
                    text = "$projectCount active workspace(s) • Real-time AXML / ARSC / DEX / ELF / JAR v1",
                    style = MaterialTheme.typography.labelMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
        }
    }
}

@Composable
private fun FeaturedBasicCard(
    tool: DashboardTool,
    onClick: () -> Unit
) {
    Card(
        modifier = Modifier
            .width(196.dp)
            .height(210.dp)
            .clip(RoundedCornerShape(22.dp))
            .clickable(onClick = onClick)
            .testTag("card_${tool.id}"),
        shape = RoundedCornerShape(22.dp),
        colors = CardDefaults.cardColors(containerColor = tool.accent),
        elevation = CardDefaults.cardElevation(defaultElevation = 4.dp)
    ) {
        Column(
            modifier = Modifier
                .fillMaxSize()
                .background(
                    Brush.verticalGradient(
                        listOf(
                            Color.White.copy(alpha = 0.14f),
                            Color.Black.copy(alpha = 0.18f)
                        )
                    )
                )
                .padding(18.dp),
            verticalArrangement = Arrangement.SpaceBetween
        ) {
            Box(
                modifier = Modifier
                    .size(44.dp)
                    .clip(CircleShape)
                    .background(Color.White.copy(alpha = 0.22f)),
                contentAlignment = Alignment.Center
            ) {
                Icon(
                    imageVector = tool.icon,
                    contentDescription = null,
                    tint = Color.White,
                    modifier = Modifier.size(24.dp)
                )
            }
            Column(verticalArrangement = Arrangement.spacedBy(6.dp)) {
                Text(
                    text = tool.title,
                    style = MaterialTheme.typography.titleLarge,
                    fontWeight = FontWeight.Bold,
                    color = Color.White,
                    maxLines = 2,
                    overflow = TextOverflow.Ellipsis
                )
                Text(
                    text = tool.subtitle,
                    style = MaterialTheme.typography.bodySmall,
                    color = Color.White.copy(alpha = 0.88f),
                    maxLines = 3,
                    overflow = TextOverflow.Ellipsis
                )
            }
        }
    }
}

@Composable
private fun SuiteToolCard(
    tool: DashboardTool,
    onClick: () -> Unit,
    modifier: Modifier = Modifier
) {
    Card(
        modifier = modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(18.dp))
            .clickable(onClick = onClick)
            .testTag("card_${tool.id}"),
        shape = RoundedCornerShape(18.dp),
        colors = CardDefaults.cardColors(
            containerColor = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.85f)
        ),
        border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(14.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(14.dp)
        ) {
            Box(
                modifier = Modifier
                    .size(46.dp)
                    .clip(RoundedCornerShape(14.dp))
                    .background(tool.accent.copy(alpha = 0.20f)),
                contentAlignment = Alignment.Center
            ) {
                Icon(
                    imageVector = tool.icon,
                    contentDescription = null,
                    tint = tool.accent,
                    modifier = Modifier.size(24.dp)
                )
            }
            Column(modifier = Modifier.weight(1f)) {
                Text(
                    text = tool.title,
                    style = MaterialTheme.typography.titleMedium,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Spacer(Modifier.height(2.dp))
                Text(
                    text = tool.subtitle,
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    maxLines = 2,
                    overflow = TextOverflow.Ellipsis
                )
            }
            Icon(
                imageVector = Icons.AutoMirrored.Filled.ArrowForward,
                contentDescription = null,
                tint = MaterialTheme.colorScheme.onSurfaceVariant,
                modifier = Modifier.size(18.dp)
            )
        }
    }
}
