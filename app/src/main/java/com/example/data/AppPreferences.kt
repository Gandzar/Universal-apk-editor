package com.example.data

import android.content.Context
import androidx.datastore.preferences.core.booleanPreferencesKey
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.intPreferencesKey
import androidx.datastore.preferences.core.stringPreferencesKey
import androidx.datastore.preferences.core.stringSetPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import com.example.ui.theme.ThemeMode
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.map

private val Context.dataStore by preferencesDataStore(name = "apk_editor_settings")

data class PatchTemplate(
    val id: String,
    val label: String,
    val category: String,
    val content: String
)

data class EditorSettings(
    val themeMode: ThemeMode = ThemeMode.DARK,
    val editorFontSizeSp: Int = 13,
    val lineWrap: Boolean = true,
    val bigFileThresholdKb: Int = 512,
    val showSmaliTools: Boolean = true,
    val compressNativeLibs: Boolean = false,
    val autoSignOnBuild: Boolean = true,
    val hiddenToolIds: Set<String> = emptySet(),
    val templates: List<PatchTemplate> = defaultTemplates(),
    val geminiApiKey: String = "",
    val geminiModel: String = "gemini-2.5-flash"
)

fun defaultTemplates(): List<PatchTemplate> = listOf(
    PatchTemplate(
        id = "tpl_toast",
        label = "Smali Toast Injection",
        category = "Patch Toast",
        content = """const-string v0, "Patched by APK Editor Master"
const/4 v1, 0x1
invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
move-result-object v0
invoke-virtual {v0}, Landroid/widget/Toast;->show()V"""
    ),
    PatchTemplate(
        id = "tpl_log",
        label = "Log.d Debug Probe",
        category = "Smali",
        content = """const-string v0, "ApkEditorProbe"
const-string v1, "Checkpoint reached"
invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I"""
    ),
    PatchTemplate(
        id = "tpl_return_true",
        label = "Force Boolean True",
        category = "Smali",
        content = """.locals 1
const/4 v0, 0x1
return v0"""
    ),
    PatchTemplate(
        id = "tpl_cleartext",
        label = "Network Security Config XML",
        category = "Manifest / XML",
        content = """<network-security-config>
    <base-config cleartextTrafficPermitted="true" />
</network-security-config>"""
    )
)

class AppPreferencesRepository(private val context: Context) {
    private object Keys {
        val THEME_MODE = stringPreferencesKey("theme_mode")
        val FONT_SIZE = intPreferencesKey("editor_font_size")
        val LINE_WRAP = booleanPreferencesKey("line_wrap")
        val BIG_FILE_KB = intPreferencesKey("big_file_kb")
        val SHOW_SMALI = booleanPreferencesKey("show_smali")
        val COMPRESS_LIBS = booleanPreferencesKey("compress_native_libs")
        val AUTO_SIGN = booleanPreferencesKey("auto_sign")
        val HIDDEN_TOOLS = stringSetPreferencesKey("hidden_tools")
        val TEMPLATES_RAW = stringPreferencesKey("patch_templates_v1")
        val GEMINI_API_KEY = stringPreferencesKey("gemini_api_key")
        val GEMINI_MODEL = stringPreferencesKey("gemini_model")
    }

    val settingsFlow: Flow<EditorSettings> = context.dataStore.data.map { prefs ->
        val modeName = prefs[Keys.THEME_MODE] ?: ThemeMode.DARK.name
        val mode = runCatching { ThemeMode.valueOf(modeName) }.getOrDefault(ThemeMode.DARK)
        val rawTemplates = prefs[Keys.TEMPLATES_RAW]
        val templates = if (rawTemplates.isNullOrBlank()) {
            defaultTemplates()
        } else {
            decodeTemplates(rawTemplates)
        }
        EditorSettings(
            themeMode = mode,
            editorFontSizeSp = prefs[Keys.FONT_SIZE] ?: 13,
            lineWrap = prefs[Keys.LINE_WRAP] ?: true,
            bigFileThresholdKb = prefs[Keys.BIG_FILE_KB] ?: 512,
            showSmaliTools = prefs[Keys.SHOW_SMALI] ?: true,
            compressNativeLibs = prefs[Keys.COMPRESS_LIBS] ?: false,
            autoSignOnBuild = prefs[Keys.AUTO_SIGN] ?: true,
            hiddenToolIds = prefs[Keys.HIDDEN_TOOLS] ?: emptySet(),
            templates = templates,
            geminiApiKey = prefs[Keys.GEMINI_API_KEY] ?: "",
            geminiModel = prefs[Keys.GEMINI_MODEL]?.takeIf { it.isNotBlank() } ?: "gemini-2.5-flash"
        )
    }

    suspend fun setThemeMode(mode: ThemeMode) {
        context.dataStore.edit { it[Keys.THEME_MODE] = mode.name }
    }

    suspend fun setEditorFontSize(sizeSp: Int) {
        context.dataStore.edit { it[Keys.FONT_SIZE] = sizeSp.coerceIn(10, 24) }
    }

    suspend fun setLineWrap(enabled: Boolean) {
        context.dataStore.edit { it[Keys.LINE_WRAP] = enabled }
    }

    suspend fun setBigFileThresholdKb(kb: Int) {
        context.dataStore.edit { it[Keys.BIG_FILE_KB] = kb.coerceIn(64, 4096) }
    }

    suspend fun setShowSmaliTools(show: Boolean) {
        context.dataStore.edit { it[Keys.SHOW_SMALI] = show }
    }

    suspend fun setCompressNativeLibs(compress: Boolean) {
        context.dataStore.edit { it[Keys.COMPRESS_LIBS] = compress }
    }

    suspend fun setAutoSign(autoSign: Boolean) {
        context.dataStore.edit { it[Keys.AUTO_SIGN] = autoSign }
    }

    suspend fun toggleToolHidden(toolId: String) {
        context.dataStore.edit { prefs ->
            val current = prefs[Keys.HIDDEN_TOOLS]?.toMutableSet() ?: mutableSetOf()
            if (toolId in current) current.remove(toolId) else current.add(toolId)
            prefs[Keys.HIDDEN_TOOLS] = current
        }
    }

    suspend fun saveTemplates(templates: List<PatchTemplate>) {
        context.dataStore.edit { it[Keys.TEMPLATES_RAW] = encodeTemplates(templates) }
    }

    suspend fun setGeminiApiKey(apiKey: String) {
        context.dataStore.edit { it[Keys.GEMINI_API_KEY] = apiKey.trim() }
    }

    suspend fun setGeminiModel(model: String) {
        context.dataStore.edit { it[Keys.GEMINI_MODEL] = model.trim().ifEmpty { "gemini-2.5-flash" } }
    }

    private fun encodeTemplates(list: List<PatchTemplate>): String {
        return list.joinToString("\n<<<TPL_END>>>\n") { t ->
            listOf(
                t.id.replace("|", "_"),
                t.label.replace("|", " "),
                t.category.replace("|", " "),
                t.content
            ).joinToString("<<<FLD>>>")
        }
    }

    private fun decodeTemplates(raw: String): List<PatchTemplate> {
        return raw.split("\n<<<TPL_END>>>\n").mapNotNull { chunk ->
            val parts = chunk.split("<<<FLD>>>")
            if (parts.size < 4) null
            else PatchTemplate(parts[0], parts[1], parts[2], parts[3])
        }.ifEmpty { defaultTemplates() }
    }
}
