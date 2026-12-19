# APK Editor + AI Hybrid (Dual-Mode)

Proyek apktool dari ZIP dekompilasi `anjay_apk`, ditambah modul AI **opsional**. Aplikasi asli tetap utuh dan berjalan tanpa internet/API key.

## Build di GitHub
1. Buat repo baru, upload isi folder ini (atau `git push`).
2. Tab **Actions** -> workflow **Build APK (AI Hybrid)** jalan otomatis (atau *Run workflow*).
3. Unduh artifact **app-release-ai-integrated** -> `app-release-ai-integrated.apk`.

Tanda tangan: tanpa secret, APK ditandatangani keystore debug sementara (tiap build beda tanda tangan, jadi update-over-install antar build bisa ditolak). Untuk tanda tangan tetap, isi secrets `KEYSTORE_B64` (base64 file .jks), `KEYSTORE_PASS`, `KEY_ALIAS`, `KEY_PASS`.

Build lokal (Ubuntu/Debian): `sudo apt install apktool aapt apksigner zipalign openjdk-17-jdk-headless && bash scripts/build.sh`

> **Catatan penting build:** nama banyak class berisi karakter Unicode (Arab). Skrip `scripts/build.sh` memaksa locale UTF-8 dan **gagal bila jumlah class di dex tidak sama dengan jumlah file smali**. Tanpa UTF-8, apktool membuang 466 class dan aplikasi crash saat dibuka (`NoClassDefFoundError`). Jangan hapus baris `export LC_ALL`.

## Fitur AI (ikon launcher baru: **AI Studio**)
- **Switcher**: Manual | AI-Assisted (preview diff, Terima/Tolak) | Full Auto AI (terapkan otomatis setelah snapshot) + **Master AI ON/OFF**. Default: OFF + Manual.
- **API** (tempel key -> *Tes Koneksi* -> *Sinkronkan API* -> pilih model dari daftar yang bisa dicari; tanpa mengetik nama model): Anthropic, OpenAI, Gemini, DeepSeek, Mistral, OpenRouter, Ollama/lokal, Custom (OpenAI-compatible). Base URL, model, temperature, max tokens, timeout, system prompt bisa diubah. Dua slot (primary -> backup -> Mode Manual). Key disimpan terenkripsi (Android Keystore AES-GCM di API 23+).
- **Chat AI** dengan riwayat SQLite, pemangkasan konteks, suara (STT/TTS), perintah suara navigasi, tool baca-file (`@AiTool`).
- **Edit / Debug / Build-Compile Doctor**: muat file, minta AI mengubah/memperbaiki error, lihat diff, terima/tolak, **snapshot + Undo** otomatis.
- **Project AI** (tambah fitur dengan pemindaian seluruh proyek, Auto-Fix dari log error, Edit with AI): menghasilkan patch JSON, dry-run + validasi, preview diff, backup, Undo. Juga muncul sebagai **Fix with AI** di menu Share dan menu seleksi teks. Detail: `docs/AI-PROJECT.md`.
- **Pencarian Pintar & Insight**: pencarian kata kunci lokal (offline) + "Tanya AI" + ringkasan folder.
- **AIDebuggerCatch**: crash tak tertangkap direkam ke file (lalu diteruskan ke handler asli); analisis AI lewat tombol "Lihat crash terakhir".
- Jika AI mati/offline/belum dikonfigurasi: tidak ada error, hanya pesan, aplikasi tetap manual.

## Batasan (jujur)
- **Belum diuji di perangkat/emulator.** Yang terverifikasi: smali dikompilasi, resource ter-link, APK ter-align dan lolos `apksigner verify` (v1/v2/v3), manifest memuat activity AI. Uji coba install tetap perlu Anda lakukan.
- Ini proyek smali/apktool, **bukan Gradle**. Task `aiOptimizeAndBuild` tidak ada; padanannya: workflow GitHub Actions + "Build-Compile Doctor" di aplikasi (AI menyarankan perbaikan, Anda terima/tolak).
- AI **tidak menambal aplikasi itu sendiri saat runtime**; auto-patch berlaku untuk file pengguna yang Anda buka (dengan snapshot). Deteksi ANR/HTTP-failure otomatis belum ada; kegagalan API dicatat di log internal.
- Tombol AI belum ditanam langsung di dialog/editor bawaan APK Editor (butuh patch smali per layar dan uji perangkat; resep ada di `docs/AI-PROJECT.md`). Pengganti yang sudah aktif: menu Share dan seleksi teks -> *Fix with AI*, plus ikon AI Studio.
- Project AI memvalidasi struktur patch, bukan kebenaran semantik smali (jumlah register/tipe); kesalahan seperti itu baru terlihat saat apktool merakit, lalu kirim log-nya lagi lewat Auto-Fix.
- Multidex: perangkat Android < 5.0 tidak didukung.
- Tanda tangan aplikasi dipalsukan oleh `App.hook()` (bawaan build asli), sehingga ganti tanda tangan aman bagi pengecekan itu.
- Aplikasi dasarnya adalah APK Editor milik pihak ketiga (heagoo) yang sudah dimodifikasi; pastikan Anda berhak memodifikasi/mendistribusikannya.
- Folder `sources/` (Java jadx, tidak lengkap) tidak disertakan agar repo ringan; ZIP asli Anda tetap acuan.
- Tes logika modul (JVM): `bash scripts/test.sh` (juga jalan di CI).
- Mengubah modul AI: edit `ai-module/src`, jalankan `scripts/rebuild-ai-module.sh`, lalu commit `app/smali_classes4`.

Detail: `docs/AUDIT.md`
