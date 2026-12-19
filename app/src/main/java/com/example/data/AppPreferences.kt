package com.example.data

import android.content.Context
import androidx.datastore.preferences.core.booleanPreferencesKey
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.intPreferencesKey
import androidx.datastore.preferences.core.stringPreferencesKey
import androidx.datastore.preferences.core.stringSetPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import com.example.engine.AiFeatureSlot
import com.example.engine.AiProviderCatalog
import com.example.engine.AiSlotConfig
import com.example.engine.SecureKeyVault
import com.example.ui.theme.ThemeMode
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.map
import org.json.JSONObject

private val Context.dataStore by preferencesDataStore(name = "apk_editor_settings")

const val DEFAULT_TOAST_SIGNATURE = "BY GANDZAR-KRUZENLAB"
const val DEFAULT_HOME_CREDIT = "Released by Gandzar Kruzenlab"

enum class HomeStyleDisplay(val label: String) {
    CARDS("Cards"),
    CLASSIC("Classic list")
}

enum class AiOperatingMode(val label: String) {
    MANUAL("Manual"),
    AI_ASSISTED("AI-Assisted"),
    FULL_AUTO("Full Auto")
}

enum class DecodingModeSetting(val label: String) {
    ASK("Always Ask"),
    PARTIAL("Decode Partial Files"),
    ALL("Decode All Files")
}

enum class AppSortOrder(val label: String) {
    NAME("Name"),
    PACKAGE("Package"),
    SIZE("Size"),
    INSTALL_DATE("Install Date")
}

enum class SignatureVersionSetting(val label: String) {
    V1("V1"),
    V1_V2("V1 + V2"),
    V1_V2_V3("V1 + V2 + V3"),
    V1_V2_V3_V4("V1 + V2 + V3 + V4")
}

data class PatchTemplate(
    val id: String,
    val label: String,
    val category: String,
    val content: String
)

data class EditorSettings(
    // Appearance & Home
    val themeMode: ThemeMode = ThemeMode.DARK,
    val homeStyleDisplay: HomeStyleDisplay = HomeStyleDisplay.CARDS,
    val launcherIconLabel: String = "Default",
    val preferredLanguage: String = "System",
    val appDisplay: String = "Compact",
    val listAnimation: Boolean = true,
    val customHomeText: String = DEFAULT_HOME_CREDIT,
    val appListOrderBy: AppSortOrder = AppSortOrder.NAME,
    val changeWholeToast: String = DEFAULT_TOAST_SIGNATURE,
    val showEntireToast: Boolean = true,
    val showHomeDialog: Boolean = true,

    // Update & General
    val showUpdateDialog: Boolean = true,
    val vibrationEnabled: Boolean = true,

    // AI (Group 2)
    val aiEnabled: Boolean = true,
    val aiDefaultMode: AiOperatingMode = AiOperatingMode.AI_ASSISTED,
    val aiResponseLanguage: String = "Bahasa Indonesia",
    val aiConfirmBeforeWrite: Boolean = true,
    val undoMaxSteps: Int = 200,
    val undoMaxSizeMb: Int = 500,
    val aiPrimaryConfig: AiSlotConfig = AiSlotConfig(),
    val aiPrimaryApiKey: String = "",
    val aiPrimaryModelsCache: List<String> = emptyList(),
    val aiBackupConfig: AiSlotConfig = AiSlotConfig(providerId = "openrouter", baseUrl = "https://openrouter.ai/api/v1", modelId = "openrouter/auto"),
    val aiBackupApiKey: String = "",
    val aiBackupModelsCache: List<String> = emptyList(),
    val aiFeatureModels: Map<AiFeatureSlot, String> = emptyMap(),
    val geminiApiKey: String = "",
    val geminiModel: String = "gemini-2.5-flash",

    // Choose Extract Apk
    val extractOnlySplits: Boolean = false,
    val extractStoragePath: String = "SAF (Selected on Export)",

    // Dex Encryption
    val dexEncNonActiveMultiDex: Boolean = false,
    val dexEncDetectVirtual: Boolean = false,
    val dexEncDetectXposed: Boolean = false,
    val dexEncDetectRoot: Boolean = false,
    val dexEncDetectVpn: Boolean = false,
    val dexEncStringEnabled: Boolean = false,
    val dexEncStoragePath: String = "Project internal storage",
    val dexEncSkipSmaliFlags: Set<String> = emptySet(),

    // APK Decoding
    val decodingMode: DecodingModeSetting = DecodingModeSetting.ASK,
    val smaliApiLevel: Int = 0, // 0 = Not Set (Default level is 15)
    val decodingDirectory: String = "App internal projects/",

    // APK Building
    val signatureVersion: SignatureVersionSetting = SignatureVersionSetting.V1_V2,
    val signApkWith: String = "Test Key (RSA-2048)",
    val outputApkName: String = "{name}_edited.apk",
    val compressNativeLibs: Boolean = false,
    val autoSignOnBuild: Boolean = true,

    // Smali Editing
    val rebuildConfirmation: Boolean = true,
    val externalEditor: Boolean = false,
    val fileRenameEnabled: Boolean = true,
    val editorFontSizeSp: Int = 13,
    val lineWrap: Boolean = true,
    val showLineNumbers: Boolean = true,
    val bigFileThresholdKb: Int = 512,
    val showSmaliTools: Boolean = true,

    // Others / Apk Conversion
    val convSignWithTest: Boolean = true,
    val convModule: Boolean = false,
    val convCompression: Boolean = true,
    val convAllowDifferentPackages: Boolean = false,

    // Dashboard & Templates
    val hiddenToolIds: Set<String> = emptySet(),
    val templates: List<PatchTemplate> = defaultTemplates()
)

fun defaultTemplates(): List<PatchTemplate> = listOf(
    PatchTemplate(
        id = "tpl_toast",
        label = "Smali Toast Injection",
        category = "Patch Toast",
        content = """const-string v0, "$DEFAULT_TOAST_SIGNATURE"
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
        val HOME_STYLE = stringPreferencesKey("home_style_display")
        val LAUNCHER_ICON = stringPreferencesKey("launcher_icon_label")
        val PREFERRED_LANG = stringPreferencesKey("preferred_language")
        val APP_DISPLAY = stringPreferencesKey("app_display")
        val LIST_ANIMATION = booleanPreferencesKey("list_animation")
        val CUSTOM_HOME_TEXT = stringPreferencesKey("custom_home_text")
        val APP_LIST_ORDER = stringPreferencesKey("app_list_order")
        val CHANGE_WHOLE_TOAST = stringPreferencesKey("change_whole_toast")
        val SHOW_ENTIRE_TOAST = booleanPreferencesKey("show_entire_toast")
        val SHOW_HOME_DIALOG = booleanPreferencesKey("show_home_dialog")

        val SHOW_UPDATE_DIALOG = booleanPreferencesKey("show_update_dialog")
        val VIBRATION = booleanPreferencesKey("vibration_enabled")

        val AI_ENABLED = booleanPreferencesKey("ai_enabled")
        val AI_DEFAULT_MODE = stringPreferencesKey("ai_default_mode")
        val AI_LANG = stringPreferencesKey("ai_response_language")
        val AI_CONFIRM_WRITE = booleanPreferencesKey("ai_confirm_before_write")
        val UNDO_MAX_STEPS = intPreferencesKey("undo_max_steps")
        val UNDO_MAX_SIZE_MB = intPreferencesKey("undo_max_size_mb")
        val AI_PRIMARY_CONFIG = stringPreferencesKey("ai_primary_config_json")
        val AI_PRIMARY_KEY_ENC = stringPreferencesKey("ai_primary_key_enc")
        val AI_PRIMARY_MODELS = stringPreferencesKey("ai_primary_models_cache")
        val AI_BACKUP_CONFIG = stringPreferencesKey("ai_backup_config_json")
        val AI_BACKUP_KEY_ENC = stringPreferencesKey("ai_backup_key_enc")
        val AI_BACKUP_MODELS = stringPreferencesKey("ai_backup_models_cache")
        val AI_FEATURE_MODELS = stringPreferencesKey("ai_feature_models_json")
        val GEMINI_API_KEY = stringPreferencesKey("gemini_api_key")
        val GEMINI_MODEL = stringPreferencesKey("gemini_model")

        val EXTRACT_ONLY_SPLITS = booleanPreferencesKey("extract_only_splits")
        val EXTRACT_STORAGE_PATH = stringPreferencesKey("extract_storage_path")

        val DEX_NON_ACTIVE_MULTI = booleanPreferencesKey("dex_non_active_multi")
        val DEX_DETECT_VIRTUAL = booleanPreferencesKey("dex_detect_virtual")
        val DEX_DETECT_XPOSED = booleanPreferencesKey("dex_detect_xposed")
        val DEX_DETECT_ROOT = booleanPreferencesKey("dex_detect_root")
        val DEX_DETECT_VPN = booleanPreferencesKey("dex_detect_vpn")
        val DEX_ENC_STRING = booleanPreferencesKey("dex_enc_string")
        val DEX_ENC_PATH = stringPreferencesKey("dex_enc_path")
        val DEX_SKIP_SMALI_FLAGS = stringSetPreferencesKey("dex_skip_smali_flags")

        val DECODING_MODE = stringPreferencesKey("decoding_mode")
        val SMALI_API_LEVEL = intPreferencesKey("smali_api_level")
        val DECODING_DIR = stringPreferencesKey("decoding_dir")

        val SIG_VERSION = stringPreferencesKey("signature_version")
        val SIGN_APK_WITH = stringPreferencesKey("sign_apk_with")
        val OUTPUT_APK_NAME = stringPreferencesKey("output_apk_name")
        val COMPRESS_LIBS = booleanPreferencesKey("compress_native_libs")
        val AUTO_SIGN = booleanPreferencesKey("auto_sign")

        val REBUILD_CONFIRM = booleanPreferencesKey("rebuild_confirmation")
        val EXTERNAL_EDITOR = booleanPreferencesKey("external_editor")
        val FILE_RENAME = booleanPreferencesKey("file_rename_enabled")
        val FONT_SIZE = intPreferencesKey("editor_font_size")
        val LINE_WRAP = booleanPreferencesKey("line_wrap")
        val SHOW_LINE_NUMBERS = booleanPreferencesKey("show_line_numbers")
        val BIG_FILE_KB = intPreferencesKey("big_file_kb")
        val SHOW_SMALI = booleanPreferencesKey("show_smali")

        val CONV_SIGN_TEST = booleanPreferencesKey("conv_sign_test")
        val CONV_MODULE = booleanPreferencesKey("conv_module")
        val CONV_COMPRESSION = booleanPreferencesKey("conv_compression")
        val CONV_DIFF_PACKAGES = booleanPreferencesKey("conv_diff_packages")

        val HIDDEN_TOOLS = stringSetPreferencesKey("hidden_tools")
        val TEMPLATES_RAW = stringPreferencesKey("patch_templates_v1")
    }

    val settingsFlow: Flow<EditorSettings> = context.dataStore.data.map { prefs ->
        val modeName = prefs[Keys.THEME_MODE] ?: ThemeMode.DARK.name
        val mode = when (modeName) {
            "LIGHT" -> ThemeMode.LIGHT
            "BLACK" -> ThemeMode.BLACK
            else -> ThemeMode.DARK
        }
        val homeStyle = runCatching {
            HomeStyleDisplay.valueOf(prefs[Keys.HOME_STYLE] ?: HomeStyleDisplay.CARDS.name)
        }.getOrDefault(HomeStyleDisplay.CARDS)

        val aiMode = runCatching {
            AiOperatingMode.valueOf(prefs[Keys.AI_DEFAULT_MODE] ?: AiOperatingMode.AI_ASSISTED.name)
        }.getOrDefault(AiOperatingMode.AI_ASSISTED)

        val decodeMode = runCatching {
            DecodingModeSetting.valueOf(prefs[Keys.DECODING_MODE] ?: DecodingModeSetting.ASK.name)
        }.getOrDefault(DecodingModeSetting.ASK)

        val sortOrder = runCatching {
            AppSortOrder.valueOf(prefs[Keys.APP_LIST_ORDER] ?: AppSortOrder.NAME.name)
        }.getOrDefault(AppSortOrder.NAME)

        val sigVer = runCatching {
            SignatureVersionSetting.valueOf(prefs[Keys.SIG_VERSION] ?: SignatureVersionSetting.V1_V2.name)
        }.getOrDefault(SignatureVersionSetting.V1_V2)

        val rawTemplates = prefs[Keys.TEMPLATES_RAW]
        val templates = if (rawTemplates.isNullOrBlank()) {
            defaultTemplates()
        } else {
            decodeTemplates(rawTemplates)
        }

        val rawToast = prefs[Keys.CHANGE_WHOLE_TOAST]
        val safeToast = if (rawToast.isNullOrBlank() || rawToast.contains("rizal", ignoreCase = true)) {
            DEFAULT_TOAST_SIGNATURE
        } else {
            rawToast
        }

        val rawPrimaryJson = prefs[Keys.AI_PRIMARY_CONFIG]
        val legacyGeminiKey = prefs[Keys.GEMINI_API_KEY].orEmpty()
        val legacyGeminiModel = prefs[Keys.GEMINI_MODEL]?.takeIf { it.isNotBlank() } ?: "gemini-2.5-flash"

        val primaryConfig = if (rawPrimaryJson.isNullOrBlank()) {
            AiSlotConfig(providerId = "gemini", baseUrl = "https://generativelanguage.googleapis.com", modelId = legacyGeminiModel)
        } else {
            runCatching { AiSlotConfig.fromJson(JSONObject(rawPrimaryJson)) }.getOrDefault(AiSlotConfig())
        }
        val primaryKeyPlain = prefs[Keys.AI_PRIMARY_KEY_ENC]?.takeIf { it.isNotBlank() }
            ?.let { SecureKeyVault.decrypt(it) }
            ?: SecureKeyVault.decrypt(legacyGeminiKey)

        val rawBackupJson = prefs[Keys.AI_BACKUP_CONFIG]
        val backupConfig = if (rawBackupJson.isNullOrBlank()) {
            AiSlotConfig(providerId = "openrouter", baseUrl = "https://openrouter.ai/api/v1", modelId = "openrouter/auto")
        } else {
            runCatching { AiSlotConfig.fromJson(JSONObject(rawBackupJson)) }.getOrDefault(AiSlotConfig())
        }
        val backupKeyPlain = prefs[Keys.AI_BACKUP_KEY_ENC]?.takeIf { it.isNotBlank() }
            ?.let { SecureKeyVault.decrypt(it) }
            .orEmpty()

        val featureModels = runCatching {
            val raw = prefs[Keys.AI_FEATURE_MODELS] ?: "{}"
            val obj = JSONObject(raw)
            buildMap {
                AiFeatureSlot.entries.forEach { slot ->
                    val v = obj.optString(slot.name, "").trim()
                    if (v.isNotEmpty()) put(slot, v)
                }
            }
        }.getOrDefault(emptyMap())

        EditorSettings(
            themeMode = mode,
            homeStyleDisplay = homeStyle,
            launcherIconLabel = prefs[Keys.LAUNCHER_ICON] ?: "Default",
            preferredLanguage = prefs[Keys.PREFERRED_LANG] ?: "System",
            appDisplay = prefs[Keys.APP_DISPLAY] ?: "Compact",
            listAnimation = prefs[Keys.LIST_ANIMATION] ?: true,
            customHomeText = prefs[Keys.CUSTOM_HOME_TEXT]?.ifBlank { DEFAULT_HOME_CREDIT } ?: DEFAULT_HOME_CREDIT,
            appListOrderBy = sortOrder,
            changeWholeToast = safeToast,
            showEntireToast = prefs[Keys.SHOW_ENTIRE_TOAST] ?: true,
            showHomeDialog = prefs[Keys.SHOW_HOME_DIALOG] ?: true,
            showUpdateDialog = prefs[Keys.SHOW_UPDATE_DIALOG] ?: true,
            vibrationEnabled = prefs[Keys.VIBRATION] ?: true,
            aiEnabled = prefs[Keys.AI_ENABLED] ?: true,
            aiDefaultMode = aiMode,
            aiResponseLanguage = prefs[Keys.AI_LANG] ?: "Bahasa Indonesia",
            aiConfirmBeforeWrite = prefs[Keys.AI_CONFIRM_WRITE] ?: true,
            undoMaxSteps = prefs[Keys.UNDO_MAX_STEPS] ?: 200,
            undoMaxSizeMb = prefs[Keys.UNDO_MAX_SIZE_MB] ?: 500,
            aiPrimaryConfig = primaryConfig,
            aiPrimaryApiKey = primaryKeyPlain,
            aiPrimaryModelsCache = AiProviderCatalog.decodeModelsCache(prefs[Keys.AI_PRIMARY_MODELS].orEmpty()),
            aiBackupConfig = backupConfig,
            aiBackupApiKey = backupKeyPlain,
            aiBackupModelsCache = AiProviderCatalog.decodeModelsCache(prefs[Keys.AI_BACKUP_MODELS].orEmpty()),
            aiFeatureModels = featureModels,
            geminiApiKey = primaryKeyPlain,
            geminiModel = primaryConfig.modelId,
            extractOnlySplits = prefs[Keys.EXTRACT_ONLY_SPLITS] ?: false,
            extractStoragePath = prefs[Keys.EXTRACT_STORAGE_PATH] ?: "SAF (Selected on Export)",
            dexEncNonActiveMultiDex = prefs[Keys.DEX_NON_ACTIVE_MULTI] ?: false,
            dexEncDetectVirtual = prefs[Keys.DEX_DETECT_VIRTUAL] ?: false,
            dexEncDetectXposed = prefs[Keys.DEX_DETECT_XPOSED] ?: false,
            dexEncDetectRoot = prefs[Keys.DEX_DETECT_ROOT] ?: false,
            dexEncDetectVpn = prefs[Keys.DEX_DETECT_VPN] ?: false,
            dexEncStringEnabled = prefs[Keys.DEX_ENC_STRING] ?: false,
            dexEncStoragePath = prefs[Keys.DEX_ENC_PATH] ?: "Project internal storage",
            dexEncSkipSmaliFlags = prefs[Keys.DEX_SKIP_SMALI_FLAGS] ?: emptySet(),
            decodingMode = decodeMode,
            smaliApiLevel = prefs[Keys.SMALI_API_LEVEL] ?: 0,
            decodingDirectory = prefs[Keys.DECODING_DIR] ?: "App internal projects/",
            signatureVersion = sigVer,
            signApkWith = prefs[Keys.SIGN_APK_WITH] ?: "Test Key (RSA-2048)",
            outputApkName = prefs[Keys.OUTPUT_APK_NAME] ?: "{name}_edited.apk",
            compressNativeLibs = prefs[Keys.COMPRESS_LIBS] ?: false,
            autoSignOnBuild = prefs[Keys.AUTO_SIGN] ?: true,
            rebuildConfirmation = prefs[Keys.REBUILD_CONFIRM] ?: true,
            externalEditor = prefs[Keys.EXTERNAL_EDITOR] ?: false,
            fileRenameEnabled = prefs[Keys.FILE_RENAME] ?: true,
            editorFontSizeSp = prefs[Keys.FONT_SIZE] ?: 13,
            lineWrap = prefs[Keys.LINE_WRAP] ?: true,
            showLineNumbers = prefs[Keys.SHOW_LINE_NUMBERS] ?: true,
            bigFileThresholdKb = prefs[Keys.BIG_FILE_KB] ?: 512,
            showSmaliTools = prefs[Keys.SHOW_SMALI] ?: true,
            convSignWithTest = prefs[Keys.CONV_SIGN_TEST] ?: true,
            convModule = prefs[Keys.CONV_MODULE] ?: false,
            convCompression = prefs[Keys.CONV_COMPRESSION] ?: true,
            convAllowDifferentPackages = prefs[Keys.CONV_DIFF_PACKAGES] ?: false,
            hiddenToolIds = prefs[Keys.HIDDEN_TOOLS] ?: emptySet(),
            templates = templates
        )
    }

    suspend fun setThemeMode(mode: ThemeMode) { context.dataStore.edit { it[Keys.THEME_MODE] = mode.name } }
    suspend fun setHomeStyleDisplay(style: HomeStyleDisplay) { context.dataStore.edit { it[Keys.HOME_STYLE] = style.name } }
    suspend fun setLauncherIconLabel(label: String) { context.dataStore.edit { it[Keys.LAUNCHER_ICON] = label } }
    suspend fun setPreferredLanguage(lang: String) { context.dataStore.edit { it[Keys.PREFERRED_LANG] = lang } }
    suspend fun setAppDisplay(display: String) { context.dataStore.edit { it[Keys.APP_DISPLAY] = display } }
    suspend fun setListAnimation(enabled: Boolean) { context.dataStore.edit { it[Keys.LIST_ANIMATION] = enabled } }
    suspend fun setCustomHomeText(text: String) { context.dataStore.edit { it[Keys.CUSTOM_HOME_TEXT] = text.ifBlank { DEFAULT_HOME_CREDIT } } }
    suspend fun setAppListOrder(order: AppSortOrder) { context.dataStore.edit { it[Keys.APP_LIST_ORDER] = order.name } }
    suspend fun setChangeWholeToast(toast: String) { context.dataStore.edit { it[Keys.CHANGE_WHOLE_TOAST] = toast.ifBlank { DEFAULT_TOAST_SIGNATURE } } }
    suspend fun setShowEntireToast(show: Boolean) { context.dataStore.edit { it[Keys.SHOW_ENTIRE_TOAST] = show } }
    suspend fun setShowHomeDialog(show: Boolean) { context.dataStore.edit { it[Keys.SHOW_HOME_DIALOG] = show } }

    suspend fun setShowUpdateDialog(show: Boolean) { context.dataStore.edit { it[Keys.SHOW_UPDATE_DIALOG] = show } }
    suspend fun setVibrationEnabled(enabled: Boolean) { context.dataStore.edit { it[Keys.VIBRATION] = enabled } }

    suspend fun setAiEnabled(enabled: Boolean) { context.dataStore.edit { it[Keys.AI_ENABLED] = enabled } }
    suspend fun setAiDefaultMode(mode: AiOperatingMode) { context.dataStore.edit { it[Keys.AI_DEFAULT_MODE] = mode.name } }
    suspend fun setAiResponseLanguage(lang: String) { context.dataStore.edit { it[Keys.AI_LANG] = lang } }
    suspend fun setAiConfirmBeforeWrite(confirm: Boolean) { context.dataStore.edit { it[Keys.AI_CONFIRM_WRITE] = confirm } }
    suspend fun setUndoMaxSteps(steps: Int) { context.dataStore.edit { it[Keys.UNDO_MAX_STEPS] = steps.coerceIn(20, 1000) } }
    suspend fun setUndoMaxSizeMb(mb: Int) { context.dataStore.edit { it[Keys.UNDO_MAX_SIZE_MB] = mb.coerceIn(50, 2048) } }
    suspend fun setAiPrimaryConfig(config: AiSlotConfig) {
        context.dataStore.edit {
            it[Keys.AI_PRIMARY_CONFIG] = config.toSafeJson().toString()
            it[Keys.GEMINI_MODEL] = config.modelId
        }
    }
    suspend fun setAiPrimaryApiKey(plainKey: String) {
        val enc = if (plainKey.isBlank()) "" else SecureKeyVault.encrypt(plainKey)
        context.dataStore.edit {
            it[Keys.AI_PRIMARY_KEY_ENC] = enc
            it[Keys.GEMINI_API_KEY] = enc
        }
    }
    suspend fun setAiPrimaryModelsCache(models: List<String>) {
        context.dataStore.edit { it[Keys.AI_PRIMARY_MODELS] = AiProviderCatalog.encodeModelsCache(models) }
    }
    suspend fun setAiBackupConfig(config: AiSlotConfig) {
        context.dataStore.edit { it[Keys.AI_BACKUP_CONFIG] = config.toSafeJson().toString() }
    }
    suspend fun setAiBackupApiKey(plainKey: String) {
        val enc = if (plainKey.isBlank()) "" else SecureKeyVault.encrypt(plainKey)
        context.dataStore.edit { it[Keys.AI_BACKUP_KEY_ENC] = enc }
    }
    suspend fun setAiBackupModelsCache(models: List<String>) {
        context.dataStore.edit { it[Keys.AI_BACKUP_MODELS] = AiProviderCatalog.encodeModelsCache(models) }
    }
    suspend fun setAiFeatureModel(slot: AiFeatureSlot, modelId: String) {
        context.dataStore.edit { prefs ->
            val obj = runCatching { JSONObject(prefs[Keys.AI_FEATURE_MODELS] ?: "{}") }.getOrDefault(JSONObject())
            if (modelId.isBlank()) obj.remove(slot.name) else obj.put(slot.name, modelId.trim())
            prefs[Keys.AI_FEATURE_MODELS] = obj.toString()
        }
    }
    suspend fun setAiFeatureModelsMap(map: Map<AiFeatureSlot, String>) {
        val obj = JSONObject()
        map.forEach { (k, v) -> if (v.isNotBlank()) obj.put(k.name, v.trim()) }
        context.dataStore.edit { it[Keys.AI_FEATURE_MODELS] = obj.toString() }
    }
    suspend fun setGeminiApiKey(apiKey: String) { setAiPrimaryApiKey(apiKey) }
    suspend fun setGeminiModel(model: String) {
        context.dataStore.edit { prefs ->
            val raw = prefs[Keys.AI_PRIMARY_CONFIG]
            val current = if (raw.isNullOrBlank()) AiSlotConfig() else runCatching { AiSlotConfig.fromJson(JSONObject(raw)) }.getOrDefault(AiSlotConfig())
            val updated = current.copy(modelId = model.trim().ifEmpty { "gemini-2.5-flash" })
            prefs[Keys.AI_PRIMARY_CONFIG] = updated.toSafeJson().toString()
            prefs[Keys.GEMINI_MODEL] = updated.modelId
        }
    }

    suspend fun setExtractOnlySplits(onlySplits: Boolean) { context.dataStore.edit { it[Keys.EXTRACT_ONLY_SPLITS] = onlySplits } }
    suspend fun setDexEncFlag(flag: String, enabled: Boolean) {
        context.dataStore.edit { prefs ->
            when (flag) {
                "multi" -> prefs[Keys.DEX_NON_ACTIVE_MULTI] = enabled
                "virtual" -> prefs[Keys.DEX_DETECT_VIRTUAL] = enabled
                "xposed" -> prefs[Keys.DEX_DETECT_XPOSED] = enabled
                "root" -> prefs[Keys.DEX_DETECT_ROOT] = enabled
                "vpn" -> prefs[Keys.DEX_DETECT_VPN] = enabled
                "string" -> prefs[Keys.DEX_ENC_STRING] = enabled
            }
        }
    }
    suspend fun toggleDexSkipSmali(versionKey: String) {
        context.dataStore.edit { prefs ->
            val cur = prefs[Keys.DEX_SKIP_SMALI_FLAGS]?.toMutableSet() ?: mutableSetOf()
            if (versionKey in cur) cur.remove(versionKey) else cur.add(versionKey)
            prefs[Keys.DEX_SKIP_SMALI_FLAGS] = cur
        }
    }

    suspend fun setDecodingMode(mode: DecodingModeSetting) { context.dataStore.edit { it[Keys.DECODING_MODE] = mode.name } }
    suspend fun setSmaliApiLevel(level: Int) { context.dataStore.edit { it[Keys.SMALI_API_LEVEL] = level.coerceIn(0, 36) } }
    suspend fun setDecodingDirectory(dir: String) { context.dataStore.edit { it[Keys.DECODING_DIR] = dir } }

    suspend fun setSignatureVersion(ver: SignatureVersionSetting) { context.dataStore.edit { it[Keys.SIG_VERSION] = ver.name } }
    suspend fun setSignApkWith(label: String) { context.dataStore.edit { it[Keys.SIGN_APK_WITH] = label } }
    suspend fun setOutputApkName(name: String) { context.dataStore.edit { it[Keys.OUTPUT_APK_NAME] = name.ifBlank { "{name}_edited.apk" } } }
    suspend fun setCompressNativeLibs(compress: Boolean) { context.dataStore.edit { it[Keys.COMPRESS_LIBS] = compress } }
    suspend fun setAutoSign(autoSign: Boolean) { context.dataStore.edit { it[Keys.AUTO_SIGN] = autoSign } }

    suspend fun setRebuildConfirmation(enabled: Boolean) { context.dataStore.edit { it[Keys.REBUILD_CONFIRM] = enabled } }
    suspend fun setExternalEditor(enabled: Boolean) { context.dataStore.edit { it[Keys.EXTERNAL_EDITOR] = enabled } }
    suspend fun setFileRenameEnabled(enabled: Boolean) { context.dataStore.edit { it[Keys.FILE_RENAME] = enabled } }
    suspend fun setEditorFontSize(sizeSp: Int) { context.dataStore.edit { it[Keys.FONT_SIZE] = sizeSp.coerceIn(10, 24) } }
    suspend fun setLineWrap(enabled: Boolean) { context.dataStore.edit { it[Keys.LINE_WRAP] = enabled } }
    suspend fun setShowLineNumbers(enabled: Boolean) { context.dataStore.edit { it[Keys.SHOW_LINE_NUMBERS] = enabled } }
    suspend fun setBigFileThresholdKb(kb: Int) { context.dataStore.edit { it[Keys.BIG_FILE_KB] = kb.coerceIn(64, 4096) } }
    suspend fun setShowSmaliTools(show: Boolean) { context.dataStore.edit { it[Keys.SHOW_SMALI] = show } }

    suspend fun setConversionFlag(flag: String, enabled: Boolean) {
        context.dataStore.edit { prefs ->
            when (flag) {
                "sign_test" -> prefs[Keys.CONV_SIGN_TEST] = enabled
                "module" -> prefs[Keys.CONV_MODULE] = enabled
                "compression" -> prefs[Keys.CONV_COMPRESSION] = enabled
                "diff_pkg" -> prefs[Keys.CONV_DIFF_PACKAGES] = enabled
            }
        }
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
            else PatchTemplate(
                parts[0],
                parts[1],
                parts[2],
                parts[3].replace(Regex("(?i)rizal\\s*mod\\s*toast|patched by apk editor master|modified by apk editor master"), DEFAULT_TOAST_SIGNATURE)
            )
        }.ifEmpty { defaultTemplates() }
    }
}
