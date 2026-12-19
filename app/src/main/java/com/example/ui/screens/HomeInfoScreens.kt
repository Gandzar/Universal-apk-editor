package com.example.ui.screens

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.example.data.DEFAULT_HOME_CREDIT
import com.example.data.DEFAULT_TOAST_SIGNATURE
import com.example.ui.components.ToolTopAppBar

@Composable
fun SimpleInfoScreen(
    title: String,
    subtitle: String? = null,
    sections: List<Pair<String, String>>,
    onBack: () -> Unit
) {
    Scaffold(
        topBar = {
            ToolTopAppBar(
                title = title,
                subtitle = subtitle,
                onBack = onBack
            )
        }
    ) { innerPadding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
                .verticalScroll(rememberScrollState())
                .padding(14.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            sections.forEach { (heading, body) ->
                Card(
                    shape = RoundedCornerShape(8.dp),
                    colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceVariant),
                    border = BorderStroke(1.dp, MaterialTheme.colorScheme.outlineVariant),
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Column(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(14.dp),
                        verticalArrangement = Arrangement.spacedBy(6.dp)
                    ) {
                        Text(
                            text = heading,
                            style = MaterialTheme.typography.titleMedium,
                            color = MaterialTheme.colorScheme.primary
                        )
                        Text(
                            text = body,
                            style = MaterialTheme.typography.bodyMedium,
                            color = MaterialTheme.colorScheme.onSurface
                        )
                    }
                }
            }
        }
    }
}

@Composable
fun HelpScreen(onBack: () -> Unit) {
    SimpleInfoScreen(
        title = "Help",
        subtitle = "Workflow & Tips",
        sections = listOf(
            "Editing APKs" to "Choose an APK from Storage or Installer, inspect or edit resources/Smali/Java, then rebuild and sign inside APK Workspace.",
            "Smali & Java Engine" to "Built-in Baksmali/Smali 3.0.10 disassembles classes*.dex into editable smali/ folders and recompiles them automatically on Build APK.",
            "AI Features" to "Fitur AI bersifat opsional dan memakai API key Anda sendiri di Settings → AI. Semua fitur manual tetap bekerja penuh tanpa koneksi internet.",
            "Default Toast Signature" to "Template patch toast bawaan menggunakan teks: $DEFAULT_TOAST_SIGNATURE."
        ),
        onBack = onBack
    )
}

@Composable
fun ChangelogsScreen(onBack: () -> Unit) {
    SimpleInfoScreen(
        title = "Changelogs",
        subtitle = "APK Editor Master",
        sections = listOf(
            "Fase 1 — Classic Fidelity & Themes" to "• Exact Light, Dark, and Black (AMOLED) themes with #008577 & #0077FF accents.\n• Dual Home Style Display: Cards (Basic / Advanced Tools) and Classic list.\n• Exact home menu order, overflow menu, and full 9-group Settings structure.\n• Default toast patch updated to: $DEFAULT_TOAST_SIGNATURE.",
            "Smali & Java Decompiler" to "• Real Baksmali/Smali 3.0.10 directory disassembly & DEX reassembly.\n• Hierarchical smali/ and java/ folder tree navigation with breadcrumbs.",
            "AI Integration Foundation" to "• AI Studio prompt bar, Auto-Fix Build Error dialog, and optional AI assistant across every binary tool."
        ),
        onBack = onBack
    )
}

@Composable
fun AboutModScreen(onBack: () -> Unit) {
    SimpleInfoScreen(
        title = "About Modification",
        subtitle = "v1.0.0",
        sections = listOf(
            "APK Editor Master" to "$DEFAULT_HOME_CREDIT\nDefault Toast Signature: $DEFAULT_TOAST_SIGNATURE",
            "Built-in Engines" to "• AXML Binary Manifest Decoder\n• ARSC Resource String Pool Editor\n• Smali / Baksmali 3.0.10 & DEX → Java Decompiler\n• JAR v1 Signer & Certificate Inspector\n• Split APK Converter (.apks/.apkm/.xapk)\n• ELF / .so Native String Patcher\n• SQLite Database Editor\n• Multi-Phase AI Assistant Integration"
        ),
        onBack = onBack
    )
}

@Composable
fun PermissionsInfoScreen(onBack: () -> Unit) {
    SimpleInfoScreen(
        title = "Permissions & Storage",
        subtitle = "Storage Access Framework (SAF)",
        sections = listOf(
            "Zero Broad Storage Permissions" to "APK Editor Master uses Android's Storage Access Framework (SAF) document pickers so you can open, replace, and export APK/DEX/ARSC/DB/.so files safely without requesting MANAGE_EXTERNAL_STORAGE.",
            "Local Workspace Storage" to "Unpacked APK projects, Smali trees, and exported APKs live inside the app's private storage and can be cleaned anytime under Settings → Others → Clean Garbage."
        ),
        onBack = onBack
    )
}
