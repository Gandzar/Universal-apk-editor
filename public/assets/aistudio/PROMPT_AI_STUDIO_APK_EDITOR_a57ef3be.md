# PROMPT UNTUK GOOGLE AI STUDIO — APK Editor Master "Serba AI"

> Cara pakai: lampirkan proyek Gradle yang sekarang (hapus dulu `paket*.txt` dan folder `.gradle`), lampirkan screenshot aplikasi asli kalau ada, lalu tempel seluruh isi file ini sebagai instruksi. Kerjakan PER FASE (lihat bagian 9). Setelah tiap fase selesai, balas "lanjut".

---

## 0. PERAN DAN TUJUAN

Kamu adalah insinyur Android senior (Kotlin, Jetpack Compose, tooling APK). Proyek yang terlampir adalah **APK Editor Master** (package `com.example`, Kotlin + Compose Material 3) yang sudah punya integrasi Gemini (`GeminiStudioEngine`, `GeminiRestClient`, `AiStudioAssistantComponents`, `AiAutoFixComponents`).

Tugasmu: **naikkan proyek ini** menjadi:
1. **Tiruan setia dari aplikasi aslinya** (APK Editor Pro mod "APK Editor Master" by Rizki Rizaldi): menu, tata letak, urutan, teks label, dialog, pengaturan, dan alur kerjanya mengikuti spesifikasi di bagian 2–5. JANGAN mendesain ulang gaya visualnya.
2. **Serba AI**: setiap layar, setiap editor, dan setiap operasi punya jalur AI yang terhubung ke satu mesin AI bersama.
3. **Lebih kuat dan lebih banyak AI provider** (bagian 7), dengan daftar referensi provider/model/prompt bawaan.
4. **Undo/Redo lengkap**: per editor, per file, dan **per proyek** (bagian 8).

## ATURAN KERAS (jangan dilanggar)
- Jangan menghapus fitur yang sudah ada di proyek sekarang (Sign & Verify, ARSC, AXML, AntiSplit, SO/ELF, DEX, SQLite, Smali Color, Patch Templates, Installed Apps, Projects, Workspace, AI Assistant, AI Auto-Fix). Perluas, jangan ganti.
- Jangan mengarang teks UI. Pakai label persis seperti di spesifikasi (bahasa Inggris, sama dengan aslinya). Teks fitur AI baru boleh Bahasa Indonesia atau Inggris, tapi konsisten.
- Jangan menulis `TODO`, stub kosong, atau fungsi palsu yang pura-pura bekerja. Kalau sesuatu tidak bisa dibuat nyata di Android tanpa library tertentu, tambahkan dependensi Gradle yang tepat (misalnya apksig, smali/baksmali/dexlib2, library ARSC/AXML) dan jelaskan di README. Jika ragu versi library, tulis catatan "verifikasi versi" alih-alih menebak.
- Setiap file yang berubah ditulis **lengkap** (bukan potongan "...kode lainnya tetap"). Proyek harus bisa di-build (`./gradlew assembleDebug`).
- Kunci API disimpan terenkripsi (Android Keystore, AES-GCM), tidak pernah di-log, tidak masuk ke riwayat chat atau berkas export.
- Semua operasi yang mengubah file wajib lewat **satu lapisan penulisan terpusat** (Journal, bagian 8) supaya Undo/Redo selalu konsisten. Dilarang menulis ke file proyek langsung dari UI.
- AI tidak boleh menulis ke disk tanpa melalui: rencana → dry-run/validasi → diff → persetujuan (kecuali mode Full Auto) → snapshot → tulis.
- Jika AI mati, offline, atau belum dikonfigurasi: tidak ada error, hanya pesan ramah; semua fitur manual tetap jalan penuh.

---

## 1. LANGKAH PERTAMA (tanpa kode): AUDIT DAN TABEL KESESUAIAN

Sebelum menulis kode, keluarkan:
1. Tabel **Layar asli → Layar Compose sekarang → Status (Ada / Beda / Belum) → Rencana**, untuk semua layar di bagian 3.
2. Daftar fitur AI yang sudah ada di proyek dan apa yang akan diperluas.
3. Rencana fase singkat (ikuti bagian 9) dan daftar dependensi Gradle baru.
Tunggu saya bilang "lanjut".

---

## 2. TEMA DAN GAYA VISUAL ASLI

- Nama aplikasi: **APK Editor Master**. Kredit di header kartu beranda: **"Released by Rizki Rizaldi"**.
- Tiga tema (pengaturan "Choose an Theme"): **Light, Dark, Black (AMOLED)**.
  - Warna dasar: `colorPrimary #008577`, `colorPrimaryDark #00574B`, `colorAccent #D81B60`.
  - Aksen UI: Light/Dark/Black accent `#0077FF`.
  - Action bar: Light `#FFFFFF`, Dark `#202124`, Black `#000000`.
  - Status bar: Light `#000000`, Dark `#202124`, Black `#000000`. Navbar: Light `#000000`, Dark `#202124`, Black `#000000`.
  - Warna pendukung: `lightblue #5997C4`, `skyblue #1CA1D4`, `deepblue #28649C`, `littleblue #E9F2FC`, `green #4CB648`, `red #EE0000`, `lightblack #303030`, `grey #B4CAE9`.
  - Dark: kartu `#424242`; Light: kartu `#FFFFFF`.
- Komponen khas: **kartu (CardView) dengan ikon kiri, judul tebal, subjudul kecil**, daftar vertikal; dialog ala AlertDialog (bukan bottom sheet) dengan tombol Cancel/OK; toolbar editor dengan ikon-ikon horizontal yang bisa di-scroll; panel Find/Replace di bawah editor.
- Material 3 boleh dipakai sebagai mesin Compose, tetapi **bentuk, warna, kepadatan, dan susunan harus meniru yang di atas**, bukan tema teal-indigo gelap yang sekarang. Sediakan pemilih tema Light/Dark/Black dan "Launcher Icon", "Preferred Language", "List Animation", "Home Style Display" (lihat 5).

---

## 3. DAFTAR LAYAR ASLI (55 Activity) → padankan ke Compose

Setiap layar harus ada di navigasi, dengan alur dan teks yang sama. Nama Activity asli tertulis agar kamu bisa memetakan.

### 3.1 Beranda
- `MainActivity` — dua gaya (pengaturan **Home Style Display**): (a) **Cards** (dua bagian: "Basic Tools", "Advanced Tools") dan (b) **Classic list** satu daftar kartu. Kedua gaya wajib ada.
- Kartu beranda, urutan dan teks PERSIS (judul / subjudul):
  1. Choose Apk From Storage / Select apk file to editing
  2. Choose Apk From Installer / Select an installed app to editing
  3. Saved Projects / List of your projects
  4. **Basic Tools:** Odex Patcher / Apply patch for application · Sign APK / Select and sign apk file · Verify Signature / View Signature Information · Data Base Editor / View or Edit SQLite Databases
  5. **Advanced Tools:** Choose Extract Apk / Extract App Supports Split · Add Patch Toast / Added in-app toast · Apk Conversion / Convert Apps Like Apks Apkm Xapk · Encryption String / Your DEX String Encryption shrinks · Encryption Resource / Confuse some of your app resources · Encryption DEX / Your DEX encryption is secure now · SO File Editor / Edit SO files in app · Smali to Color / Convert color to smali or vice versa · Arsc Editor / Select file (.arsc) to edit it
  6. Settings / Appearance, decoding, assembly, etc
  7. Exit / Quit the application
- Menu overflow beranda: **Saved Projects, Odex Patcher, Editor, Sign APK, Verify Signature, Data Base Editor, Update Tools, Help, Changelogs, About Modification, Exit**.
- Tambahan baru (AI): kartu paling atas **"AI Studio"** (ikon bintang/AI) yang membuka Hub AI (bagian 6), dan **bilah perintah AI global** ("Ketik perintah: mis. 'ganti nama app jadi X dan rebuild'").

### 3.2 Alur memilih APK
1. Choose Apk From Storage → pemilih file (`SelectFileActivity`, dialog "Select a file"). Choose Apk From Installer → `UserAppActivity` (daftar aplikasi terpasang, kolom pencarian dengan hint "Please Input a Keyword to Search", urutan sesuai "App List Ordered By").
2. Dialog **"Decode…"**: pilihan **Decode Partial Files** / **Decode All Files** / Cancel (mengikuti pengaturan **Decoding Mode**; ada opsi "Remember and don't show the dialog").
3. Layar **Loading …** (progress), lalu `ApkInfoActivity`.
4. Dialog **"Edit Mode"** dengan pilihan: **Full Edit Mode, Simple Edit, Common Edit, RES Encryption, Obfuscate String, Get Signature, XML File Edit**.

### 3.3 Workspace APK (`ApkInfoActivity` + `ApkInfoExActivity`)
- Kepala (`apk_head`): ikon app, nama, package, versi.
- Navigasi tiga tab radio: **String**, **Files**, **Manifest**.
  - **String**: daftar string resources, kolom "Input Keyword to Search", edit nilai via dialog **"Edit the Value"** (Key + Value, Cancel/OK). Ada **Add a Language** (dialog: Language, Code), riwayat pencarian.
  - **Files**: pohon folder/berkas hasil decode, tombol **Smali** (tekan lama = sembunyikan), pencarian "Search in file name" / "Search in file content", aksi berkas: **Open in Editor, Open in a new window, Rename, Delete, Replace, Extract, Copy Path, Copy String Name, New Folder / Import** (dialog: "Input the Folder Name", "Folder Path"). Penggantian folder → dialog "Confirm Directory Replace" ("Select a folder to replace it"). Info berkas: dialog Name / Path / Entry in APK.
  - **Manifest**: tampilan dan edit baris XML (dialog "XML Line" dengan Add dan "Delete this Line"). Catatan asli "Editing is not supported in free version!" TIDAK dipakai; di versi ini manifest bisa diedit.
- `ApkInfoExActivity` (exported): menerima intent buka APK dari aplikasi lain.
- Di atas layar: tombol **Save**, **Find/Replace**, **Settings**, serta **Undo / Redo proyek** (bagian 8).
- Rebuild: dialog **Rebuild confirmation** berisi tiga kotak centang **Rebuild DEX file, Rebuild resource file, Sign the APK**.
- `ApkComposeActivity` (hasil rebuild): status "Working…", progress "%d/%d files assembled", "Assemble DEX file", panel peringatan ("Hide Warnings"), hasil **Succeed**, tawaran **"Try to fix issue(s) about invalid name?" → Fix**, **"Try to patch the odex file without installation? (need ROOT access)" → Patch**, tombol **Delete, Install, Copy Error Message, Close**. Tambahan AI: tombol **"Fix with AI"** pada error rebuild (Auto-Fix dari log).

### 3.4 Mode edit
- **Simple Edit** (`SimpleEditActivity`): tab **Files / Images / Audios**, ganti berkas dengan memilih file ("Choose an image to replace"), hitungan "Images: %d" / "%d audios", tombol Close.
- **Common Edit** (`CommonEditActivity`): kolom **Launcher Icon, App Name, Package Name, Package Rename Method** (pilihan: **Direct Rename**, **Make it as a plugin**, **Cheat the package name**; deskripsi "Rename the package name in resources.arsc"), **Install Location, Version Code, Version Name, Minimum SDK Version, Target SDK Version, Maximum SDK Version**; tombol Close dan Save.
- **RES Encryption**, **Obfuscate String**, **Get Signature**, **XML File Edit** → layar masing-masing (XML File Edit = `AxmlEditActivity`: "Path:", hasil pencarian, Close/Save).
- **Full Edit Mode** = Workspace penuh (3.3).

### 3.5 Editor teks/kode
- `TextEditNormalActivity` dan `TextEditBigActivity` (berkas besar; pengaturan "When Use Big File Editor"), `EditorActivity` (editor baru), `ColorXmlActivity` (editor colors.xml dengan pratinjau warna dan dialog **Color Pad**: R, G, B, A, Color, #).
- Toolbar editor (ikon horizontal, bisa di-scroll): Undo, Redo, Find/Replace, Go to line ("Line NO."), Delete Lines (dialog "From Line NO." / "To Line NO."), Save, Symbol Input (bilah simbol `< > / " = { } ( ) ;` dll.), Smali Templates (dialog **Templates**: Name, Sample Code, Copy, Close).
- Panel **Find/Replace**: kolom Find, Replace, tombol berikut/sebelumnya, toggle huruf besar-kecil dan regex, **Replace All** ("%d match(es) replaced.", konfirmasi "Are you sure to replace all “%s” with “%s”?").
- Pengaturan editor: **Line Wrap, Show Line Numbers, Font Size, When Use Big File Editor, Symbol Input**. Penyorotan sintaks Smali, XML, Java, JSON, HTML, properties, txt.

### 3.6 Alat lain (masing-masing satu layar)
- `OdexPatchActivity` — "Select an Apk File" + tombol **Patch**; dialog **PATCH** ("No patch selected", "Select a Patch", Close).
- **Sign APK** — pilih APK, pilihan kunci (dialog **Private Key (.pk8)** dan **Public Key (.x509.pem)**), versi tanda tangan (V1/V2/V3/V4 sesuai pengaturan), **Sign with test signature**.
- `VerifyActivity` — informasi tanda tangan (Subject, Issuer, hash SHA-256/SHA-1/MD5, deteksi v2/v3).
- **Data Base Editor**: `SelectDbActivity` → `SqliteTableListActivity` → `SqliteTableViewActivity` → `SqliteRowViewActivity`.
- **Apk Conversion / AntiSplit** (`.apks`, `.apkm`, `.xapk` → `.apk`; **Choose Extract Apk**: "Only Splits"; **Module**, **Compression**, "Build from different packages or versions").
- **Add Patch Toast** (patch smali toast; `rizal`/`RizalModToast`).
- **Encryption String / Encryption Resource / Encryption DEX** (opsi: "Dex Encryption", "Non-active Multi DEX", "Detection Virtual / Xposed / Root / VPN", "Skip smali files from encryption (V1–V5)").
- **SO File Editor** (`rizal_apks` menu: "SO File Editor").
- **Smali to Color** (konversi ARGB/Hex ⇄ konstanta smali) dan **Arsc Editor** (pilih berkas `.arsc`).
- `PngEditActivity` — menu **Background**, **Color Converter**; aksi **Put to Background, Remove BG, Replace Color**, "Image saved." / "Failed to save the image."
- `TemplatesActivity` — **Label, Content, Delete All, Add** (daftar templat patch/smali).
- `ProjectListActivity` — daftar proyek tersimpan ("Project "%s" removed.").
- `PrefOverallActivity` / `PrefDetailActivity` (**App Data Manager**): tab **Backup, Basic Info, Preference, Data Base Editor, Files**; dialog key/value ("Add a key/value:", Attribute, Value); dialog **Save APK**.
- `ApkSearchActivity`, `MfSearchRetActivity` (hasil pencarian: "Searching…", "Searching Results", "%d Lines Found").
- `InfoActivity`, `AboutModActivity`, `PermissionsActivity`, `SettingsActivity`.
- `ViewZipImageActivity` (pratinjau gambar dari zip), `ApkCreateActivity`.

---

## 4. PENGATURAN ASLI (layar Settings, kelompok dan urutan persis)

- **APK Editor Master Update**: Check Update, Show update dialog, Vibration, Clear search history in (String) / (resources) / (manifest).
- **Choose Extract Apk**: Only Splits, Path Folder Storage.
- **Dex Encryption**: Non-active Multi DEX, Detection Virtual, Detection Xposed, Detection Root, Detection VPN, Encryption String, Manage Folder Storage, Skip smali files from encryption (V1) … (V5).
- **Appearance**: Home Style Display, Launcher Icon, Preferred Language, Choose an Theme, App Display, List Animation, Change Text Home, App List Ordered By, Change Whole Toast, Show Entire Toast, Show Home Dialog.
- **APK Decoding**: Decoding Mode, Smali Api Level ("Not Set. Default level is 15"), Decoding Directory.
- **APK Building**: Signature Version, Sign APK with, Output APK Name.
- **Smali Editing**: Rebuild Confirmation, External Editor, File Rename.
- **Others**: Clean Garbage ("Click here to clean the temporary files." → Clean up), Apk Conversion (Sign with test signature, Module, Compression, Build from different packages or versions).
- **BARU — AI** (kelompok kedua dari atas): AI Master ON/OFF, Mode default (Manual / AI-Assisted / Full Auto), Provider & API (bagian 7), Model per fitur, Bahasa jawaban AI, Konfirmasi sebelum menulis, Batas snapshot Undo, Riwayat AI (hapus), Prompt Library.

---

## 5. ALUR KERJA YANG HARUS SAMA DENGAN ASLINYA

```
Home → Choose Apk (Storage / Installer)
     → dialog Decode… (Partial / All)  → Loading …
     → ApkInfo (String | Files | Manifest)
         ├─ Edit Mode dialog (Full / Simple / Common / RES Enc / Obfuscate / Get Signature / XML Edit)
         ├─ buka berkas → editor (Smali / XML / Text / Big) → Save
         └─ Rebuild confirm (DEX / Resource / Sign) → Compose result (Succeed / Fix / Patch / Install / Copy Error / Close)
Home → Saved Projects → pilih proyek → ApkInfo (lanjut dari hasil decode)
Home → Sign / Verify / Odex / DB / SO / Color / Arsc / AntiSplit / Encrypt* → layar masing-masing
```
Aturan perilaku: pencarian menyimpan riwayat; dialog "Do not show it again" tersedia di tip/lisensi; tekan lama punya makna (mis. tombol Smali); toast pesan sama dengan string asli ("File replaced.", "Resource replaced.", "Folder Replaced", "%d file(s) removed", "File renamed", "Temporary file cleaned.", "Smali code copied to clipboard.").

---

## 6. SERBA AI — ARSITEKTUR DAN ATURAN

### 6.1 Satu mesin, banyak pintu
Buat satu **`AiCore`** (sudah ada fondasinya di `GeminiStudioEngine`; refactor jadi provider-agnostic) dengan: antrian permintaan, streaming, pembatalan, retry, fallback provider (primary → backup → Manual), pemangkasan konteks, penghitung token/biaya perkiraan, log debug (tanpa kunci), dan registry **tool** (bagian 6.4). Semua layar memanggil `AiCore`, tidak ada panggilan jaringan AI di UI.

### 6.2 Panel AI universal (`AiEditorPanel`) — WAJIB di semua editor
Setiap editor (Smali, XML/AXML, Manifest, strings/ARSC value, colors.xml, TXT/JSON/HTML/properties/berkas biasa, SQL query, nilai Preference, label/content Template, XML Line) punya **kolom AI** yang bisa dibuka dari toolbar (ikon AI) atau bottom panel:
- Kolom prompt + riwayat percakapan per berkas + tombol kirim/stop.
- **Aksi cepat** (chip): Jelaskan kode · Perbaiki error · Ubah sesuai perintah · Optimalkan · Terjemahkan teks · Tambah fitur · Buat patch Toast · Rename aman (ikut referensi) · Obfuscate string · Konversi warna ↔ smali · Tulis ulang ke Java/Kotlin (lihat saja) · Cari bug · Buat komentar.
- **Edit with AI pada seleksi**: seleksi teks → menu "Edit with AI" (hanya bagian terpilih yang diubah).
- Konteks otomatis: isi berkas aktif, path, tipe berkas, berkas terkait (mis. smali kelas induk, `public.xml`, `strings.xml`), hasil pencarian, log error terakhir.
- Hasil AI selalu tampil sebagai **diff** (side-by-side atau inline) dengan **Terima / Tolak / Terima sebagian (per hunk)**, lalu masuk Journal sebagai SATU langkah Undo.
- Tiga mode (switcher di panel, juga default di Settings): **Manual** (panel hanya menjawab), **AI-Assisted** (diff + persetujuan), **Full Auto AI** (terapkan otomatis setelah snapshot, tetap bisa Undo).

### 6.3 AI di setiap layar (bukan hanya editor)
- **Beranda**: bilah perintah AI global yang menjalankan rencana lintas fitur ("ganti nama app, ubah ikon, rebuild, tanda tangani").
- **ApkInfo/Files/String/Manifest**: pencarian semantik ("cari kode yang mengecek root"), ringkas folder/APK, jelaskan izin berbahaya, audit manifest, saran terjemahan string untuk bahasa baru (dialog Add a Language → "Terjemahkan semua dengan AI").
- **Common Edit**: isi otomatis dari perintah ("jadikan clone dengan package baru").
- **Rebuild/Compose**: **Auto-Fix dari log error** (tempel log otomatis, AI membuat patch, validasi, rebuild ulang sampai N percobaan, semuanya bisa di-Undo).
- **Sign/Verify**: jelaskan hasil sertifikat, peringatan keamanan.
- **Odex/Patch/Templates/Toast**: AI membuat templat dan patch dari deskripsi.
- **DB Editor**: bahasa alami → SQL (dengan pratinjau dan konfirmasi sebelum `UPDATE/DELETE`).
- **SO/ELF, DEX tools, ARSC, AXML**: jelaskan struktur, temukan string, usulkan patch.
- **Warna/PNG**: "ubah tema warna app jadi ungu" → patch `colors.xml`/smali.
- **Settings**: AI menjelaskan tiap opsi dan merekomendasikan konfigurasi.
- **Chat AI** (Hub): chat umum dengan konteks proyek yang sedang dibuka, riwayat SQLite, suara (STT/TTS) bila tersedia.

### 6.4 Agent dan tool (otonom tapi aman)
Registry tool: `list_dir`, `read_file`, `search_text`, `search_files`, `write_patch`, `rename_symbol`, `edit_manifest`, `edit_string`, `edit_arsc`, `replace_file`, `rebuild`, `sign`, `verify_signature`, `run_sql`, `explain`. Aturan:
1. Agent membuat **rencana JSON** (daftar operasi). Format patch: daftar `{op, path, match/anchor, replacement}`; validasi struktur (path ada, anchor unik, smali: `.locals`/register, tipe) sebelum diterapkan.
2. **Dry-run** → tampilkan diff semua berkas → persetujuan (atau otomatis di Full Auto) → **snapshot Journal** → tulis → (opsional) rebuild → jika gagal, kembalikan log ke AI untuk perbaikan.
3. Batas iterasi, batas ukuran konteks, tombol **Stop** yang selalu aktif, dan label jelas operasi mana milik AI.

### 6.5 Perpustakaan prompt (referensi bawaan)
Sediakan **Prompt Library** terstruktur per kategori (bisa dicari, bisa tambah/edit/hapus/ekspor-impor JSON): Smali (patch toast, bypass pengecekan, ganti string, tambah log), Manifest (izin, export, rename package), Resources (terjemahan, tema warna, ikon), Native/SO, Database, Build/Debug (analisis log apktool/aapt/dex), Keamanan (audit), Penjelasan. Minimal 40 prompt bawaan dengan variabel `{file}`, `{selection}`, `{package}`.

---

## 7. MULTI-PROVIDER AI (banyak pilihan, bisa custom)

Dua slot konfigurasi (**Primary → Backup → Mode Manual**) plus pemilihan model **per fitur** (mis. model murah untuk chat, model kuat untuk patch). Alur UI: tempel API key → **Tes Koneksi** → **Sinkronkan API** (ambil daftar model dari endpoint `/models`) → pilih model dari daftar yang **bisa dicari** (tanpa mengetik nama model). Jangan hardcode banyak nama model; nama di bawah hanyalah default awal yang bisa diganti, dan daftar sebenarnya diambil lewat sinkronisasi. Parameter yang bisa diubah: Base URL, model, temperature, max tokens, timeout, system prompt, header tambahan, streaming on/off.

Tiga tipe protokol: **OpenAI-compatible**, **Anthropic Messages**, **Gemini (generateContent)**.

| Provider | Tipe | Base URL awal |
|---|---|---|
| Google Gemini | Gemini | `https://generativelanguage.googleapis.com` |
| Anthropic (Claude) | Anthropic | `https://api.anthropic.com` |
| OpenAI | OpenAI | `https://api.openai.com/v1` |
| DeepSeek | OpenAI | `https://api.deepseek.com/v1` |
| Mistral | OpenAI | `https://api.mistral.ai/v1` |
| OpenRouter (ratusan model) | OpenAI | `https://openrouter.ai/api/v1` |
| Groq | OpenAI | `https://api.groq.com/openai/v1` |
| xAI (Grok) | OpenAI | `https://api.x.ai/v1` |
| Together AI | OpenAI | `https://api.together.xyz/v1` |
| Fireworks | OpenAI | `https://api.fireworks.ai/inference/v1` |
| Cerebras | OpenAI | `https://api.cerebras.ai/v1` |
| NVIDIA NIM | OpenAI | `https://integrate.api.nvidia.com/v1` |
| Perplexity | OpenAI | `https://api.perplexity.ai` |
| Qwen (DashScope Intl) | OpenAI | `https://dashscope-intl.aliyuncs.com/compatible-mode/v1` |
| Moonshot (Kimi) | OpenAI | `https://api.moonshot.ai/v1` |
| Zhipu (GLM) | OpenAI | `https://open.bigmodel.cn/api/paas/v4` |
| SiliconFlow | OpenAI | `https://api.siliconflow.cn/v1` |
| Hugging Face Router | OpenAI | `https://router.huggingface.co/v1` |
| GitHub Models | OpenAI | `https://models.github.ai/inference` |
| Ollama (lokal) | OpenAI | `http://127.0.0.1:11434/v1` |
| LM Studio (lokal) | OpenAI | `http://127.0.0.1:1234/v1` |
| Custom OpenAI-compatible | OpenAI | (isi sendiri) |
| Custom Anthropic-compatible | Anthropic | (isi sendiri) |

Wajib: validasi URL, dukungan proxy/header kustom, penanganan 401/429/5xx yang ramah (pesan jelas + fallback), pembatasan laju, ekspor/impor konfigurasi **tanpa key**. Beri catatan di README bahwa base URL provider dapat berubah dan perlu dicek di dokumentasi masing-masing.

---

## 8. UNDO / REDO — SPESIFIKASI LENGKAP

### 8.1 Tiga tingkat
1. **Undo/Redo editor (per teks)**: di toolbar SEMUA editor (ikon Undo/Redo). Stack per sesi editor, mengelompokkan ketikan beruntun (debounce ±500 ms) menjadi satu langkah; perubahan oleh AI = satu langkah. Pintasan keyboard Ctrl+Z / Ctrl+Y / Ctrl+Shift+Z bila ada keyboard.
2. **Undo/Redo per berkas**: tombol "Riwayat berkas" membuka daftar versi berkas itu (waktu, sumber: Manual/AI/Find-Replace, ukuran diff); pratinjau diff; **Pulihkan versi ini**.
3. **Undo/Redo PROYEK**: tombol **Undo Proyek / Redo Proyek** permanen di top bar Workspace (dan di ApkInfo). Membatalkan **seluruh operasi** terakhir pada proyek, lintas berkas.

### 8.2 Mesin Journal (satu-satunya jalur tulis)
- Pola **command + snapshot copy-on-write**: setiap operasi (`EditFile`, `ReplaceFile`, `RenameFile`, `DeleteFile`, `CreateFile/Folder`, `ReplaceFolder`, `EditStringValue`, `AddLanguage`, `EditManifestLine`, `EditArsc`, `CommonEditChange`, `FindReplaceAll`, `AiPatchBatch`, `FixInvalidName`, dll.) mencatat **before/after** (hash isi + blob terkompresi di folder `.journal/` per proyek). Operasi gabungan (batch AI, Replace All, Common Edit) = **satu entri**.
- Entri: `id, timestamp, actor (MANUAL|AI:provider/model), label, files[], bytes, parentId`.
- **Persisten**: disimpan di database lokal (Room/SQLite) + blob di disk, bertahan setelah aplikasi ditutup; dibuka kembali saat proyek dibuka dari Saved Projects.
- Aturan redo: operasi baru setelah Undo **menghapus cabang Redo** (atau, opsional di Settings, menyimpannya sebagai cabang yang bisa dilihat).
- **Atomik dan aman**: tulis ke file sementara lalu rename; gagal di tengah → rollback otomatis; Undo/Redo gagal tidak boleh merusak proyek (tampilkan error dan jaga konsistensi).
- **Batas dan pembersihan**: batas jumlah langkah dan ukuran (default 200 langkah / 500 MB, bisa diubah di Settings → AI/Undo), pembersihan blob yatim, deduplikasi berdasarkan hash.
- **Checkpoint manual**: tombol "Buat titik pulih" dengan nama; dan otomatis sebelum Rebuild, sebelum Full Auto AI, dan sebelum Auto-Fix.

### 8.3 Layar "Riwayat Proyek" (timeline)
Daftar kronologis: ikon sumber (tangan / AI), label, jam, jumlah berkas. Ketuk = lihat diff; tombol **Pulihkan ke titik ini** (menjalankan Undo berurutan secara aman); filter Manual/AI; pencarian; tombol "Hapus riwayat".

### 8.4 Cakupan: operasi yang HARUS bisa di-Undo
Semua edit teks/smali/XML, string value, nama package/versi/SDK (Common Edit), manifest line, Replace/Rename/Delete berkas atau folder, import/impor folder, ganti gambar/audio, patch ARSC, patch SO/ELF (byte), edit DB (baris), Find/Replace All, Delete Lines, semua perubahan AI (termasuk batch dan Auto-Fix), Add Patch Toast, Encryption String/Resource/DEX pada proyek. Operasi yang menghasilkan berkas baru di luar proyek (APK hasil rebuild, hasil sign) dicatat di riwayat tetapi tidak ikut dibatalkan (tampilkan keterangan).

### 8.5 Kriteria penerimaan (buat juga tes unit untuk inti Journal)
1. Edit 3 berkas → Undo Proyek 3× kembali persis ke awal (hash sama) → Redo 3× kembali ke akhir.
2. Satu batch AI yang mengubah 12 berkas = 1 langkah Undo.
3. Undo → edit baru → Redo tidak tersedia (atau muncul cabang, sesuai pengaturan).
4. Matikan paksa aplikasi di tengah penulisan → buka lagi → proyek konsisten, riwayat utuh.
5. Undo editor (per teks) tidak mengganggu Undo proyek dan sebaliknya; setelah Save, perubahan editor masuk Journal sebagai satu langkah.
6. Pemulihan ke titik lama menghasilkan isi identik byte-per-byte.

---

## 9. FASE PENGERJAAN (satu fase per balasan)

- **Fase 0**: Audit + tabel kesesuaian (bagian 1). Tanpa kode.
- **Fase 1**: Tema Light/Dark/Black meniru asli, navigasi, Beranda (Cards dan Classic), Settings lengkap (bagian 4), dialog dasar.
- **Fase 2**: **Journal + Undo/Redo** (bagian 8) dan **`AiCore` provider-agnostic** + Settings AI + daftar provider (bagian 7). Tes unit Journal.
- **Fase 3**: Alur APK asli (bagian 3.2–3.4): pemilih, Decode dialog, ApkInfo (String/Files/Manifest), Common/Simple Edit, Rebuild confirm + Compose result. Semua tulis lewat Journal.
- **Fase 4**: Editor (bagian 3.5): Smali/XML/Text/Big, Find/Replace, toolbar, **`AiEditorPanel`** di semua editor, diff Terima/Tolak.
- **Fase 5**: Alat lain (bagian 3.6) dengan jalur AI masing-masing, Prompt Library, Chat AI, Hub AI.
- **Fase 6**: Agent + tool (6.4), Auto-Fix rebuild, polesan, performa (daftar besar lazy, berkas besar streaming), README, tes, daftar batasan yang jujur.

Di akhir **setiap fase** keluarkan: (a) semua berkas yang berubah secara lengkap, (b) daftar centang kesesuaian untuk fase itu, (c) hal yang belum bisa dan alasannya, (d) apa yang akan dikerjakan fase berikutnya.

---

## 10. STANDAR KUALITAS

- Kotlin idiomatik, Compose stabil (state hoisting, `ViewModel` + `StateFlow`), korutin untuk I/O dan jaringan, tidak ada I/O di main thread.
- Izin penyimpanan: gunakan SAF dan/atau `MANAGE_EXTERNAL_STORAGE` dengan penjelasan di layar **PermissionsActivity**-equivalent.
- Daftar besar (file tree, string, hasil pencarian) harus lancar (LazyColumn, paging/pencarian di background).
- Aksesibilitas dasar (contentDescription, ukuran sentuh ≥ 48dp), rotasi/layar lebar aman.
- Tulis `README.md` yang jujur: apa yang nyata berfungsi, library yang dipakai, batasan, cara build, cara kerja Undo/Redo dan AI.
- Jangan menyatakan sesuatu "sudah diuji di perangkat" jika tidak; tulis "dikompilasi dan diperiksa secara logika; uji di perangkat diperlukan".

Mulai dengan **Fase 0** sekarang.
