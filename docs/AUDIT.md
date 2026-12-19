# Audit Arsitektur & Daftar Preservasi

## Apa isi ZIP asli
Hasil dekompilasi (jadx + smali) dari **APK Editor Master / APK Editor Pro** (package `com.gmail.heagoo.apkeditor.pro`, v1.14R, minSdk 14, targetSdk 27).
- 5656 file smali (9700 class setelah inner class dipisah), 5656 file Java hasil jadx (tidak lengkap: 16 method gagal didekompilasi, lihat `docs/ANDROID-RECONSTRUCTION.txt`).
- Bukan proyek Gradle/Kotlin; tidak ada MVVM/Clean Architecture yang bisa dipetakan. Sumber kebenaran adalah **smali**.
- Application class: `com.rizalvia.apkeditor.pro.App` (berisi hook PackageManager yang memalsukan tanda tangan).

## Perbaikan agar ZIP bisa di-build ulang (bukan perubahan fitur)
1. File smali berisi banyak class tergabung (`###### Class ...`) dipisah per class.
2. Satu dex melebihi batas 65.535 referensi, dipecah menjadi multidex (`smali`, `smali_classes2`, `smali_classes3`).
3. Resource decompile dirapikan: nama file huruf besar, `ids.xml` dibuat, entri placeholder `dummy_ae_*` tanpa file dibuang, nilai float/fraction/hex di `values/` dikonversi.
4. Build memakai `--no-crunch` karena 9-patch hasil dekompilasi sudah dalam bentuk terkompilasi.

## Perubahan terhadap aplikasi asli (seluruhnya)
| Berkas | Perubahan |
|---|---|
| `app/smali/com/rizalvia/apkeditor/pro/App.smali` | Ditambah `onCreate()` yang memanggil `AiBootstrap.init()` di dalam try/catch Throwable |
| `app/AndroidManifest.xml` | Ditambah 5 activity `ai.hybrid.*` (AI Studio memiliki ikon launcher sendiri) |
| `app/smali_classes4/` | Class modul AI (baru) |
Tidak ada permission yang ditambah/dihapus. Tidak ada komponen asli yang dihapus (53 -> 58 komponen, semuanya tambahan).
Semua 9700 class smali asli lain tidak disentuh.

## Daftar activity asli yang dipertahankan (49)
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

## Titik injeksi AI
- `App.onCreate` -> `AiBootstrap` (pasang AIDebuggerCatch hanya bila AI aktif)
- Launcher terpisah "AI Studio" -> semua fitur AI
- Aplikasi asli tidak dimodifikasi di level UI (lihat README, bagian Batasan)
