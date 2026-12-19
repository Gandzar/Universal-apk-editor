# PETA FITUR — Anjay APK Editor + AI Hybrid

Paket: `com.gmail.heagoo.apkeditor.pro` (proyek apktool/smali, BUKAN Gradle). Aplikasi dasar = APK Editor (heagoo) yang dimodifikasi; AI = modul opsional `ai.hybrid` (sumber Java di `ai-module/src`).

## Cara membaca zip ini
- `README.md`, `docs/` : penjelasan fitur AI, audit, resep integrasi.
- `ai-module/src/ai/hybrid/` : seluruh kode AI (Java, mudah dibaca).
- `app/AndroidManifest.xml` : semua Activity/Service terdaftar.
- `app/res/` : tampilan (layout, menu, values, xml, anim) — varian `-v21` dst. dan gambar dibuang agar ringan.
- `CLASS_INDEX.txt` : daftar 1153 kelas milik app (tanpa library) untuk tahu apa saja yang ada.
- Smali layar (Activity/Dialog/Fragment/Service) ada di zip terpisah `anjay-screens-smali.zip` (opsional).
- Library (smali/baksmali, dexlib2, dx, guava, support, apksig, jadx, dll.) sengaja TIDAK disertakan.

## Fitur AI (modul ai.hybrid)
- `ai.hybrid.AiHubActivity`
- `ai.hybrid.AiChatActivity`
- `ai.hybrid.AiCodeActivity`
- `ai.hybrid.AiSearchActivity`
- `ai.hybrid.AiSettingsActivity`
- `ai.hybrid.AiProjectActivity`

## Layar/Activity bawaan APK Editor (49)
- `com.gmail.heagoo.apkeditor.MainActivity`
- `com.gmail.heagoo.apkeditor.MainActivity-New1`
- `com.gmail.heagoo.apkeditor.MainActivity-New2`
- `com.gmail.heagoo.apkeditor.MainActivity-New3`
- `com.gmail.heagoo.apkeditor.ApkInfoActivity`
- `com.gmail.heagoo.apkeditor.ApkInfoExActivity`
- `com.gmail.heagoo.apkeditor.se.SimpleEditActivity`
- `com.gmail.heagoo.apkeditor.CommonEditActivity`
- `com.gmail.heagoo.apkeditor.se.ApkCreateActivity`
- `com.gmail.heagoo.imageviewlib.ViewZipImageActivity`
- `com.gmail.heagoo.apkeditor.ApkComposeActivity`
- `com.gmail.heagoo.apkeditor.FileListActivity`
- `com.gmail.heagoo.apkeditor.UserAppActivity`
- `com.gmail.heagoo.apkeditor.SettingActivity`
- `com.gmail.heagoo.apkeditor.SettingEditorActivity`
- `com.gmail.heagoo.apkeditor.SettingHideActivity`
- `com.gmail.heagoo.apkeditor.TextEditNormalActivity`
- `com.gmail.heagoo.apkeditor.TextEditBigActivity`
- `com.gmail.heagoo.apkeditor.MfSearchRetActivity`
- `com.gmail.heagoo.apkeditor.ApkSearchActivity`
- `com.gmail.heagoo.apkeditor.ColorXmlActivity`
- `com.gmail.heagoo.apkeditor.prj.ProjectListActivity`
- `com.gmail.heagoo.apkeditor.AxmlEditActivity`
- `com.gmail.heagoo.apkeditor.OdexPatchActivity`
- `com.gmail.heagoo.pngeditor.PngEditActivity`
- `com.gmail.heagoo.apkeditor.InfoActivity`
- `com.gmail.heagoo.apkeditor.AboutModActivity`
- `com.gmail.heagoo.apkeditor.TemplatesActivity`
- `com.gmail.heagoo.appdm.PrefOverallActivity`
- `com.gmail.heagoo.appdm.PrefDetailActivity`
- `com.gmail.heagoo.neweditor.EditorActivity`
- `com.gmail.heagoo.sqliteutil.SqliteTableListActivity`
- `com.gmail.heagoo.sqliteutil.SqliteTableViewActivity`
- `com.gmail.heagoo.sqliteutil.SqliteRowViewActivity`
- `com.gmail.heagoo.apkeditor.SelectDbActivity`
- `com.gmail.heagoo.apkeditor.VerifyActivity`
- `com.gmail.heagoo.apkeditor.SelectFileActivity`
- `android.rizal.via.MainActivity`
- `com.mycompany.myapp2.MainActivity`
- `androidx.rizal.apksignature.MainActivity`
- `android.rizal.via.dex.MainActivity`
- `com.rizal.via.MainActivity`
- `apkeditor.rizal.via.splits.c`
- `convert.rizal.via.arsc.main.MainActivity`
- `convert.rizal.via.arsc.main.SettingsActivity`
- `android.permissions.rizalvia.PermissionsActivity`
- `editor.rizal.via.so.editor.MainActivity`
- `com.via.rizal`
- `com.rizal.via.editor.MainActivity`

## Service
- `com.gmail.heagoo.apkeditor.ApkComposeService`
- `com.gmail.heagoo.httpserver.HttpService`
- `convert.rizal.via.arsc.main.MergeService`

## Layout utama (res/layout)
activity_main, activity_main_cards, activity_apkinfo, activity_apkcompose, activity_apksearch, activity_applist, activity_axmledit, activity_colors_xml, activity_commonedit, activity_editor*, activity_listfile, activity_projectlist, activity_templates, activity_verify, dlg_* (dialog), appdm_* (data manager), item_* (list item).

## Fitur pokok aplikasi (dari struktur kelas)
Edit APK (info, manifest/AXML, resources.arsc, string/warna, smali, dex, PNG, ELF .so), compose/rebuild + sign + install, pencarian dalam APK, editor teks (normal/big file), app data manager (appdm), terjemah plugin, patch odex.
