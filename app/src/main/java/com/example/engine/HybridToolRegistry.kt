package com.example.engine

import android.database.sqlite.SQLiteDatabase
import org.json.JSONObject
import java.io.File
import java.nio.charset.StandardCharsets

/**
 * Provider-agnostic read-only tool registry (ports ai.hybrid.ToolRegistry + expanded to 15 tools).
 * Model replies `TOOL:{"name":"...","args":{...}}` and receives bounded output strictly confined
 * inside the active project root.
 */
class HybridToolRegistry(
    private val projectRoot: File?,
    private val journal: ProjectJournalCore? = null,
    private val crashLogFile: File? = null
) {
    data class ToolDef(val name: String, val description: String, val handler: (JSONObject) -> String)

    private val tools: List<ToolDef> = listOf(
        ToolDef("list_dir", "args {relPath?}: daftar isi folder dalam proyek") { a ->
            val dir = resolveSafeDir(a.optString("relPath", "")) ?: return@ToolDef "folder tidak valid / di luar proyek"
            val fs = dir.listFiles()?.sortedBy { it.name } ?: return@ToolDef "tidak bisa dibaca"
            fs.take(150).joinToString("\n") { (if (it.isDirectory) "[D] " else "[F] ") + it.name }
                .ifEmpty { "(folder kosong)" }
        },
        ToolDef("scan_project", "args {}: ringkasan proyek (package, manifest, smali dirs, res, assets, lib)") {
            val root = projectRoot ?: return@ToolDef "tidak ada proyek aktif terbuka"
            HybridProjectScanner.scan(root)
        },
        ToolDef("read_file", "args {path}: baca isi file teks dalam proyek (maks 20KB)") { a ->
            val f = resolveSafeFile(a.optString("path", "")) ?: return@ToolDef "file tidak ditemukan / di luar proyek"
            if (f.name == "AndroidManifest.xml" || f.extension.equals("xml", true)) {
                val raw = f.readBytes()
                if (raw.size >= 2 && raw[0] == 0x03.toByte() && raw[1] == 0x00.toByte()) {
                    return@ToolDef runCatching { AxmlEngine.decode(raw).xmlText }.getOrDefault("(binary xml)")
                }
            }
            ApkResourceIndex.readBoundedText(f, 20_000)
        },
        ToolDef("read_lines", "args {path, from?, to?}: baca baris from..to bernomor dari file teks") { a ->
            val f = resolveSafeFile(a.optString("path", "")) ?: return@ToolDef "file tidak ditemukan / di luar proyek"
            val ls = ApkResourceIndex.readBoundedText(f, 600_000).split('\n')
            val from = a.optInt("from", 1).coerceAtLeast(1)
            val to = a.optInt("to", from + 80).coerceAtMost(ls.size)
            val sb = StringBuilder()
            for (i in from..to) {
                if (i - from >= 250) break
                sb.append(i).append("| ").append(ls[i - 1]).append('\n')
            }
            sb.toString().ifEmpty { "(baris kosong)" }
        },
        ToolDef("grep", "args {pattern, ext?}: cari literal (case-insensitive) di file teks proyek, maks 40 hasil") { a ->
            val root = projectRoot ?: return@ToolDef "tidak ada proyek aktif"
            val pat = a.optString("pattern", "").lowercase()
            if (pat.isBlank()) return@ToolDef "pattern kosong"
            val ext = a.optString("ext", "").lowercase()
            val hits = mutableListOf<String>()
            val textExts = setOf("xml", "smali", "json", "txt", "html", "js", "properties", "yml", "yaml", "md", "kt", "java")
            root.walkTopDown().maxDepth(12).forEach { f ->
                if (hits.size >= 40) return@forEach
                if (!f.isFile || f.length() > 600_000L) return@forEach
                val fExt = f.extension.lowercase()
                if (fExt !in textExts) return@forEach
                if (ext.isNotEmpty() && !f.name.endsWith(ext, true)) return@forEach
                val rel = f.relativeTo(root).invariantSeparatorsPath
                val lines = ApkResourceIndex.readBoundedText(f, 600_000).split('\n')
                for (idx in lines.indices) {
                    if (hits.size >= 40) break
                    if (lines[idx].lowercase().contains(pat)) {
                        hits.add("$rel:${idx + 1}: ${lines[idx].trim().take(160)}")
                    }
                }
            }
            if (hits.isEmpty()) "tidak ada hasil untuk '$pat'" else hits.joinToString("\n")
        },
        ToolDef("sqlite_schema", "args {path}: skema tabel SQLite (read-only) dalam proyek") { a ->
            val f = resolveSafeFile(a.optString("path", "")) ?: return@ToolDef "file db tidak ditemukan"
            runCatching {
                SQLiteDatabase.openDatabase(f.absolutePath, null, SQLiteDatabase.OPEN_READONLY).use { db ->
                    db.rawQuery("SELECT name, sql FROM sqlite_master WHERE sql NOT NULL", null).use { c ->
                        val sb = StringBuilder()
                        while (c.moveToNext()) sb.append(c.getString(1)).append(";\n")
                        sb.toString().ifEmpty { "(tidak ada tabel)" }
                    }
                }
            }.getOrElse { "bukan SQLite / gagal dibuka: ${it.message}" }
        },
        ToolDef("so_strings", "args {path, min?}: header ELF + string ASCII terbaca dari .so (maks 120)") { a ->
            val f = resolveSafeFile(a.optString("path", "")) ?: return@ToolDef "file .so tidak ditemukan"
            val d = f.inputStream().use { ins ->
                val max = f.length().coerceAtMost(3_000_000L).toInt()
                val buf = ByteArray(max)
                var off = 0
                while (off < max) {
                    val r = ins.read(buf, off, max - off)
                    if (r <= 0) break
                    off += r
                }
                if (off == max) buf else buf.copyOf(off)
            }
            val sb = StringBuilder()
            val isElf = d.size > 4 && d[0] == 0x7f.toByte() && d[1] == 'E'.code.toByte() &&
                d[2] == 'L'.code.toByte() && d[3] == 'F'.code.toByte()
            sb.append(if (isElf) "ELF ${if (d[4].toInt() == 2) "64-bit" else "32-bit"}\n" else "bukan ELF\n")
            val minLen = a.optInt("min", 6).coerceAtLeast(4)
            var found = 0
            val cur = StringBuilder()
            for (i in 0..d.size) {
                if (found >= 120) break
                val ch = if (i < d.size) d[i].toInt() and 0xff else 0
                if (ch in 32..126) cur.append(ch.toChar())
                else {
                    if (cur.length >= minLen) {
                        sb.append(cur).append('\n')
                        found++
                    }
                    cur.setLength(0)
                }
            }
            sb.toString()
        },
        ToolDef("arsc_search", "args {query}: cari string di resources.arsc proyek") { a ->
            val root = projectRoot ?: return@ToolDef "tidak ada proyek aktif"
            val arscFile = File(root, "resources.arsc")
            if (!arscFile.isFile) return@ToolDef "resources.arsc tidak ditemukan"
            val q = a.optString("query", "").trim()
            val parsed = runCatching { ArscEngine.parse(arscFile.readBytes()) }.getOrElse {
                return@ToolDef "gagal parse ARSC: ${it.message}"
            }
            val matches = parsed.globalStrings.filter { q.isEmpty() || it.value.contains(q, true) }.take(60)
            if (matches.isEmpty()) "tidak ditemukan di ARSC"
            else matches.joinToString("\n") { "#${it.index}: ${it.value.take(120)}" }
        },
        ToolDef("axml_summary", "args {path?}: dekode ringkas AndroidManifest.xml / layout XML biner") { a ->
            val f = resolveSafeFile(a.optString("path", "AndroidManifest.xml"))
                ?: return@ToolDef "file XML tidak ditemukan"
            val bytes = f.readBytes()
            if (bytes.size >= 2 && bytes[0] == 0x03.toByte() && bytes[1] == 0x00.toByte()) {
                runCatching { AxmlEngine.decode(bytes).xmlText.take(6000) }.getOrElse { "gagal decode AXML: ${it.message}" }
            } else {
                String(bytes, StandardCharsets.UTF_8).take(6000)
            }
        },
        ToolDef("smali_list", "args {filter?}: daftar folder smali* & file .smali di proyek (maks 80)") { a ->
            val root = projectRoot ?: return@ToolDef "tidak ada proyek aktif"
            val filter = a.optString("filter", "").lowercase()
            val dirs = HybridProjectScanner.smaliDirs(root)
            if (dirs.isEmpty()) return@ToolDef "belum ada folder smali (buka tab Smali/Java dan klik Decompile All DEX dulu)"
            val out = mutableListOf<String>()
            for (d in dirs) {
                d.walkTopDown().filter { it.isFile && it.name.endsWith(".smali", true) }.forEach { f ->
                    if (out.size >= 80) return@forEach
                    val rel = f.relativeTo(root).invariantSeparatorsPath
                    if (filter.isEmpty() || rel.lowercase().contains(filter)) out.add(rel)
                }
            }
            out.joinToString("\n").ifEmpty { "tidak ada file smali cocok" }
        },
        ToolDef("manifest_components", "args {}: daftar permission, activity, service, receiver, provider dari manifest") {
            val f = resolveSafeFile("AndroidManifest.xml") ?: return@ToolDef "AndroidManifest.xml tidak ada"
            val bytes = f.readBytes()
            val decoded = if (bytes.size >= 2 && bytes[0] == 0x03.toByte() && bytes[1] == 0x00.toByte()) {
                runCatching { AxmlEngine.decode(bytes) }.getOrNull()
            } else null
            if (decoded != null) {
                val s = decoded.summary
                buildString {
                    appendLine("Package: ${s.packageName} v${s.versionName} (${s.versionCode}) min=${s.minSdkVersion} target=${s.targetSdkVersion}")
                    appendLine("Permissions (${s.permissions.size}): ${s.permissions.joinToString(", ")}")
                    appendLine("Activities (${s.activities.size}): ${s.activities.joinToString(", ")}")
                    appendLine("Services (${s.services.size}): ${s.services.joinToString(", ")}")
                    appendLine("Receivers (${s.receivers.size}): ${s.receivers.joinToString(", ")}")
                    appendLine("Providers (${s.providers.size}): ${s.providers.joinToString(", ")}")
                }
            } else {
                String(bytes, StandardCharsets.UTF_8).take(4000)
            }
        },
        ToolDef("resource_refs", "args {}: indeks jumlah resource values/ & file res/") {
            val root = projectRoot ?: return@ToolDef "tidak ada proyek aktif"
            ApkResourceIndex.build(root).summary().ifEmpty { "(tidak ada resource values/ teks)" }
        },
        ToolDef("recent_journal", "args {}: 10 entri riwayat edit & snapshot proyek terbaru") {
            val j = journal ?: return@ToolDef "journal proyek belum tersedia"
            val entries = j.timeline().take(10)
            if (entries.isEmpty()) "(belum ada riwayat edit di proyek)"
            else entries.joinToString("\n") { "[${it.actor}] ${it.label} (${it.changes.size} file)" }
        },
        ToolDef("search_classes", "args {dex?, filter?}: daftar class dari classes*.dex (maks 80)") { a ->
            val root = projectRoot ?: return@ToolDef "tidak ada proyek aktif"
            val dexName = a.optString("dex", "classes.dex")
            val filter = a.optString("filter", "").lowercase()
            val dexFile = resolveSafeFile(dexName) ?: return@ToolDef "$dexName tidak ada"
            val classes = runCatching { SmaliJavaEngine.loadDexClasses(dexFile.readBytes()) }.getOrElse {
                return@ToolDef "gagal baca DEX: ${it.message}"
            }
            classes.filter { filter.isEmpty() || it.descriptor.lowercase().contains(filter) }
                .take(80)
                .joinToString("\n") { it.descriptor }
                .ifEmpty { "tidak ada class cocok" }
        },
        ToolDef("crash_log", "args {}: baca log crash terakhir aplikasi jika ada") {
            val f = crashLogFile
            if (f != null && f.isFile) ApkResourceIndex.readBoundedText(f, 8000)
            else "(belum ada log crash tersimpan)"
        }
    )

    private val toolMap = tools.associateBy { it.name }

    fun systemHint(): String = buildString {
        appendLine("Tool proyek tersedia (hanya baca). Jika butuh inspeksi sebelum menjawab, balas HANYA satu baris:")
        appendLine("TOOL:{\"name\":\"<nama>\",\"args\":{...}}")
        tools.forEach { appendLine("- ${it.name}: ${it.description}") }
    }

    fun tryRun(reply: String): String? {
        val t = reply.trim()
        if (!t.startsWith("TOOL:")) return null
        return runCatching {
            val json = JSONObject(t.removePrefix("TOOL:").trim())
            val name = json.getString("name")
            val def = toolMap[name] ?: return "tool tidak dikenal: $name"
            val args = json.optJSONObject("args") ?: JSONObject()
            val out = def.handler(args)
            if (out.length > 6000) out.take(6000) + "...[dipotong]" else out
        }.getOrElse { e ->
            "error tool: ${e.message}"
        }
    }

    private fun resolveSafeDir(rel: String): File? {
        val root = projectRoot ?: return null
        val rootCanon = runCatching { root.canonicalFile }.getOrNull() ?: return null
        val clean = rel.replace('\\', '/').trim().trimStart('/')
        if (clean.split('/').any { it == ".." }) return null
        val target = if (clean.isEmpty()) rootCanon else File(rootCanon, clean).canonicalFile
        val prefix = rootCanon.path + File.separator
        if (target.path != rootCanon.path && !target.path.startsWith(prefix)) return null
        return target.takeIf { it.isDirectory }
    }

    private fun resolveSafeFile(rel: String): File? {
        val root = projectRoot ?: return null
        val rootCanon = runCatching { root.canonicalFile }.getOrNull() ?: return null
        val clean = rel.replace('\\', '/').trim().trimStart('/')
        if (clean.isEmpty() || clean.split('/').any { it == ".." }) return null
        val target = File(rootCanon, clean).canonicalFile
        val prefix = rootCanon.path + File.separator
        if (!target.path.startsWith(prefix)) return null
        return target.takeIf { it.isFile }
    }
}
