# Project AI: Full-Project Builder + Universal Auto-Fix

## Alur
```
Prompt fitur / log error / teks terpilih
  -> ProjectScanner (manifest, smali*, res, assets, lib) + ResourceIndex (nama resource/ID)
  -> [fix] ErrorAnalyzer: log -> file:baris -> jendela baris bernomor + resource terkait
  -> AICoreEngine.chat(systemPrompt=Prompts.SYSTEM, tools read-only, maxTokens>=6000)
  -> PatchParser (ambil JSON) -> PatchPlanner (DRY-RUN + validasi + penempatan otomatis)
        gagal validasi? -> error dikirim balik ke AI, 1x percobaan ulang
  -> Preview DiffUtil per file
  -> Assisted: tombol Terapkan/Tolak | Full Auto: langsung terapkan
  -> PatchApplier: SnapshotManager backup tiap file -> tulis -> catat batch (Undo patch terakhir)
```
Manual Mode / Master OFF: hanya "Pindai proyek" (lokal) yang aktif; tidak ada panggilan jaringan.

## Skema JSON patch
```json
{
  "version": 1,
  "mode": "feature | fix | explain",
  "summary": "ringkasan",
  "explanation": "akar masalah / penjelasan (opsional)",
  "changes": [
    {"op":"manifest_merge",
     "permissions":["android.permission.CAMERA"],
     "application_children":["<activity android:name=\"com.x.Foo\" android:exported=\"false\"/>"],
     "manifest_children":["<uses-feature android:name=\"android.hardware.camera\" android:required=\"false\"/>"]},
    {"op":"values_merge",
     "entries":[{"type":"string","name":"hello","value":"Halo"},{"type":"color","name":"bg","value":"#FF112233"}]},
    {"op":"add_file","kind":"layout|menu|drawable|xml|anim|raw|asset","name":"activity_foo","content":"..."},
    {"op":"smali_class","content":".class public Lcom/x/Foo; ..."},
    {"op":"replace","path":"smali/a/B.smali","find":"teks persis & unik","replace":"teks baru"},
    {"op":"append","path":"assets/x.txt","content":"..."}
  ]
}
```
Penempatan otomatis:
| op | tujuan |
|---|---|
| manifest_merge | sisip ke `AndroidManifest.xml` (permission sebelum `<application`, komponen sebelum `</application>`), duplikat dilewati, tidak pernah menimpa |
| values_merge | `res/values/{strings,colors,dimens,styles,bools,integers}.xml` sesuai type; nama yang sudah ada dilewati |
| add_file kind=layout/menu/drawable/xml/anim/raw | `res/<kind>/<name>.xml` |
| add_file kind=asset | `assets/<name>` |
| smali_class | `smali*/<package>/<Class>.smali`; dex dipilih yang sudah memuat package tsb, jika tidak yang paling sedikit class |
| replace / append | path eksplisit; `find` harus muncul tepat 1 kali |

Validasi (patch ditolak bila gagal): path aman (tanpa `..`, di dalam proyek), tanpa operasi hapus, XML well-formed, root manifest, nama resource `[a-z0-9_.]`, smali: `.class` cocok path, `.super`, `.method`/`.end method` seimbang, `.locals/.registers` ada, label yang dirujuk terdefinisi, class belum ada di dex lain. Peringatan (tidak memblokir): referensi `@string/@color/@id/...` yang belum ada, permission/komponen sudah ada.
Tidak divalidasi: kecukupan jumlah register, tipe descriptor, dan semantik smali. Itu baru ketahuan saat apktool/smali merakit.

## Tool untuk AI (read-only)
`list_dir`, `read_file`, `read_lines`, `grep`, `scan_project`, `sqlite_schema` (SQLite read-only), `so_strings` (ELF + string .so). Penulisan file hanya lewat jalur patch di atas (selalu ada preview + backup).

## Titik hook ke UI APK Editor
Sudah aktif (tanpa mengubah smali asli):
- **Share teks** dari layar mana pun (mis. log error) -> pilih **Fix with AI** (`ACTION_SEND text/plain`).
- **Seleksi teks** di kolom teks editor mana pun (Android 6+) -> menu **Fix with AI** (`ACTION_PROCESS_TEXT`). Teks yang mirip error dianggap Auto-Fix, selain itu Edit with AI.

Opsional (butuh patch smali + uji di perangkat), memakai `AiHook` yang sudah ada:
```smali
# "Fix with AI" di dialog error: v0 = String log/pesan error, p0/p1 = Context (Activity)
invoke-static {p1, v0}, Lai/hybrid/AiHook;->fixWithAi(Landroid/content/Context;Ljava/lang/String;)V
# "Edit with AI" di editor: v0 = path file, v1 = teks terpilih (boleh "")
invoke-static {p0, v0, v1}, Lai/hybrid/AiHook;->editWithAi(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
```
Langkah: temukan class dialog/editor terkait di `app/smali*`, tambahkan tombol atau menu item yang memanggil baris di atas dari `onClick`. Nama class di APK ini diobfuscate, jadi cari lewat string resource atau teks yang tampil di dialog.

## System prompt
Lihat `ai-module/src/ai/hybrid/Prompts.java` (`SYSTEM`, `SCHEMA`, `domainHint`). Ia menggabungkan mode Feature Builder dan Error Auto-Fixer, memaksa keluaran JSON tunggal, mengatur penempatan, aturan smali, dan melarang hapus file/ubah package.
