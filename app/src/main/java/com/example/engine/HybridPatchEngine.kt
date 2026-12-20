package com.example.engine

import org.json.JSONArray
import org.json.JSONObject
import org.xml.sax.ErrorHandler
import org.xml.sax.SAXParseException
import java.io.ByteArrayInputStream
import java.io.File
import java.nio.charset.StandardCharsets
import java.util.regex.Pattern
import javax.xml.XMLConstants
import javax.xml.parsers.DocumentBuilderFactory

/**
 * Prompts, JSON Patch Parser, Dry-Run Validated PatchPlanner (XXE-safe XML + Smali validation +
 * canonical path confinement), LCS Diff Engine, and Prompt Library (40+ templates).
 * Ports ai.hybrid.Prompts, PatchParser, PatchPlanner, PatchPlan, DiffUtil.
 */
object HybridPrompts {
    val DOMAINS = listOf(
        "Umum",
        "Manifest / AXML",
        "DEX / Smali",
        "Resource / XML / Layout",
        "Assets / Native .so / SQLite",
        "Build / Compile / Sign"
    )

    const val SCHEMA = """{
  "version": 1,
  "mode": "feature" | "fix" | "explain",
  "summary": "ringkasan 1-2 kalimat",
  "explanation": "penjelasan/akar masalah (opsional)",
  "changes": [
    {"op":"manifest_merge", "permissions":["android.permission.CAMERA"],
       "application_children":["<activity android:name=\"com.x.Foo\" android:exported=\"false\"/>"],
       "manifest_children":["<uses-feature android:name=\"android.hardware.camera\" android:required=\"false\"/>"]},
    {"op":"values_merge", "entries":[{"type":"string","name":"app_hello","value":"Halo"},
       {"type":"color","name":"brand","value":"#FF3D7EFF"}]},
    {"op":"add_file", "kind":"layout|menu|drawable|xml|anim|raw|asset", "name":"activity_foo", "content":"..."},
    {"op":"smali_class", "content":"<isi .smali lengkap>"},
    {"op":"replace", "path":"smali/a/B.smali", "find":"teks persis & unik", "replace":"teks baru"},
    {"op":"append", "path":"assets/x.txt", "content":"..."}
  ]
}"""

    val SYSTEM = """Kamu adalah insinyur reverse-engineering Android di dalam aplikasi APK Editor Master. Kamu bekerja pada proyek APK hasil decode (AndroidManifest.xml, res/, smali*/, assets/, lib/). Ada dua mode kerja:
A) FEATURE BUILDER: pengguna meminta fitur baru. Pelajari RINGKASAN PROYEK yang diberikan (package, komponen, resource yang ada, dex/smali dir). Hasilkan patch yang konsisten dengan proyek.
B) ERROR AUTO-FIXER: pengguna memberi log error/stack trace. Gunakan konteks file+baris yang diberikan, cari akar masalah (bukan sekadar gejala), lalu hasilkan patch minimal.

ATURAN KELUARAN: balas HANYA satu objek JSON (tanpa teks lain, boleh dibungkus ```json) dengan skema:
$SCHEMA

ATURAN PENEMPATAN:
- Manifest: HANYA lewat manifest_merge (tidak pernah menimpa penuh). Komponen harus bernama lengkap.
- String/warna/dimen/style: values_merge (jangan duplikasi nama yang sudah ada).
- Layout/menu/drawable/xml: add_file dengan kind+name; nama file huruf kecil [a-z0-9_]. Semua @string/@color/@drawable/@id yang dipakai harus sudah ada atau ditambahkan dalam patch yang sama. Gunakan @+id/ untuk id baru.
- Smali: smali_class (path dipilih otomatis ke smali/ atau smali_classesN). Perubahan di class yang sudah ada: replace dengan 'find' persis dan unik.
- Assets/web: add_file kind=asset.

ATURAN SMALI: setiap method non-abstract wajib .locals N atau .registers N yang cukup; p0 adalah this pada method instance; invoke-* memakai daftar/range register sesuai jumlah argumen; tipe descriptor tepat; setiap label (:goto_0, :cond_0) yang dirujuk harus didefinisikan; move-result tepat setelah invoke.
ATURAN MANIFEST/RESOURCE: jangan hapus komponen/permission yang ada; tidak ada operasi hapus file.
Jika informasi kurang atau berupa proyek biner tanpa smali teks, kembalikan mode "explain" dengan changes kosong dan jelaskan langkahnya. Jangan pernah menaruh API key/rahasia di file."""

    fun domainHint(domain: Int): String = when (domain) {
        1 -> "FOKUS: AndroidManifest/AXML — izin, activity/service/receiver, exported, intent-filter, error merge manifest."
        2 -> "FOKUS: DEX/Smali — analisis logika, tambah class/method, perbaiki register (.locals), invoke-*, tipe & label."
        3 -> "FOKUS: Resource (ARSC/XML/layout/values) — layout, string, warna, style; cek bentrok & referensi @id/@string."
        4 -> "FOKUS: Assets/Native .so/SQLite — analisis aset, string ELF .so, skema SQLite, berikan query SQL/penjelasan."
        5 -> "FOKUS: Build/Compile/Sign/merge split APK — baca log, cari akar masalah (resource linking, smali, multidex, signing, split)."
        else -> ""
    }
}

object HybridPatchParser {
    private val FENCE_JSON = Pattern.compile("```(?:json)?\\s*(\\{[\\s\\S]*?\\})\\s*```", Pattern.CASE_INSENSITIVE)
    private val FENCE_CODE = Pattern.compile("```[A-Za-z0-9_\\-]*\\n([\\s\\S]*?)\\n```")

    fun parseJson(rawReply: String): JSONObject {
        val m = FENCE_JSON.matcher(rawReply)
        if (m.find()) {
            m.group(1)?.let { return JSONObject(it) }
        }
        val first = rawReply.indexOf('{')
        val last = rawReply.lastIndexOf('}')
        if (first >= 0 && last > first) {
            return JSONObject(rawReply.substring(first, last + 1))
        }
        throw IllegalArgumentException("Respons AI tidak mengandung JSON patch yang valid.")
    }

    fun extractCodeBlock(rawReply: String): String {
        val m = FENCE_CODE.matcher(rawReply)
        return if (m.find()) (m.group(1) ?: rawReply).trim() else rawReply.trim()
    }
}

enum class DiffKind { CONTEXT, ADDED, REMOVED }

data class DiffLine(val kind: DiffKind, val text: String)

object LineDiffEngine {
    fun compute(before: String, after: String): List<DiffLine> {
        val x = before.split('\n')
        val y = after.split('\n')
        val n = x.size
        val m = y.size
        if (n.toLong() * m.toLong() > 3_500_000L) {
            return listOf(
                DiffLine(DiffKind.REMOVED, "- $n baris (file besar, diff ringkas)"),
                DiffLine(DiffKind.ADDED, "+ $m baris")
            )
        }
        val lcs = Array(n + 1) { IntArray(m + 1) }
        for (i in n - 1 downTo 0) {
            for (j in m - 1 downTo 0) {
                lcs[i][j] = if (x[i] == y[j]) lcs[i + 1][j + 1] + 1
                else maxOf(lcs[i + 1][j], lcs[i][j + 1])
            }
        }
        val out = mutableListOf<DiffLine>()
        var i = 0
        var j = 0
        while (i < n || j < m) {
            if (i < n && j < m && x[i] == y[j]) {
                i++
                j++
            } else if (j < m && (i == n || lcs[i][j + 1] >= lcs[i + 1][j])) {
                out.add(DiffLine(DiffKind.ADDED, "+ ${y[j]}"))
                j++
            } else {
                out.add(DiffLine(DiffKind.REMOVED, "- ${x[i]}"))
                i++
            }
        }
        if (out.isEmpty()) {
            out.add(DiffLine(DiffKind.CONTEXT, "(tidak ada perubahan baris)"))
        }
        return out
    }
}

data class HybridPatchChange(
    val relPath: String,
    val before: String,
    val after: String,
    val isNew: Boolean,
    val ops: String,
    val diffLines: List<DiffLine>
)

data class HybridPatchPlan(
    val mode: String,
    val summary: String,
    val explanation: String,
    val changes: List<HybridPatchChange>,
    val warnings: List<String>,
    val errors: List<String>
) {
    val isValid: Boolean get() = errors.isEmpty() && (changes.isNotEmpty() || mode == "explain")

    fun toFileMutations(): List<FileMutation> = changes.map {
        FileMutation.WriteBytes(it.relPath, it.after.toByteArray(StandardCharsets.UTF_8))
    }
}

class HybridPatchPlanner private constructor(private val root: File) {
    private val work = linkedMapOf<String, String>()
    private val orig = hashMapOf<String, String?>()
    private val opsMap = hashMapOf<String, StringBuilder>()
    private val warnings = mutableListOf<String>()
    private val errors = mutableListOf<String>()
    private lateinit var ri: ApkResourceIndex

    private fun run(patch: JSONObject): HybridPatchPlan {
        val mode = patch.optString("mode", "feature")
        val summary = patch.optString("summary", "")
        val explanation = patch.optString("explanation", "")
        val ch = patch.optJSONArray("changes")

        if (mode == "explain" && (ch == null || ch.length() == 0)) {
            return HybridPatchPlan(mode, summary, explanation, emptyList(), warnings, errors)
        }
        if (ch == null || ch.length() == 0) {
            errors.add("Patch tidak berisi 'changes'.")
            return HybridPatchPlan(mode, summary, explanation, emptyList(), warnings, errors)
        }
        if (ch.length() > 40) {
            errors.add("Terlalu banyak perubahan (maks 40 per patch).")
            return HybridPatchPlan(mode, summary, explanation, emptyList(), warnings, errors)
        }

        ri = ApkResourceIndex.build(root)
        for (i in 0 until ch.length()) {
            val c = ch.optJSONObject(i) ?: continue
            val op = c.optString("op", "")
            val tag = "#${i + 1} $op: "
            try {
                when (op) {
                    "manifest_merge" -> manifestMerge(c)
                    "values_merge" -> valuesMerge(c)
                    "add_file", "create" -> addFile(c)
                    "smali_class" -> smaliClass(c)
                    "replace" -> replace(c)
                    "append" -> append(c)
                    else -> errors.add("${tag}op tidak dikenal atau hapus file tidak diizinkan oleh AI.")
                }
            } catch (e: Exception) {
                errors.add("$tag${e.message}")
            }
        }

        val finalChanges = mutableListOf<HybridPatchChange>()
        for ((rel, after) in work) {
            val before = orig[rel]
            if (after == before) continue
            val beforeStr = before.orEmpty()
            val diff = LineDiffEngine.compute(beforeStr, after)
            finalChanges.add(
                HybridPatchChange(
                    relPath = rel,
                    before = beforeStr,
                    after = after,
                    isNew = before == null,
                    ops = opsMap[rel]?.toString().orEmpty(),
                    diffLines = diff
                )
            )
            validate(rel, after)
        }
        if (finalChanges.isEmpty() && errors.isEmpty() && mode != "explain") {
            errors.add("Patch tidak mengubah apa pun.")
        }
        return HybridPatchPlan(mode, summary, explanation, finalChanges, warnings, errors)
    }

    private fun safe(rel: String): String {
        val raw = rel.trim()
        require(raw.isNotEmpty()) { "path kosong" }
        val r = raw.replace('\\', '/').trimStart('/')
        require(!r.split('/').any { it == ".." } && !r.startsWith("~")) { "path tidak aman: $rel" }
        val rootCanon = root.canonicalFile
        val f = File(rootCanon, r).canonicalFile
        val prefix = rootCanon.path + File.separator
        require(f.path.startsWith(prefix)) { "path di luar proyek: $rel" }
        require(!r.startsWith("unknown/") && !r.startsWith("original/") && !r.startsWith("apktool.yml")) {
            "path dilindungi: $rel"
        }
        return r
    }

    private fun read(rel: String): String? {
        work[rel]?.let { return it }
        val f = File(root, rel)
        val t = if (f.isFile) {
            if (rel == "AndroidManifest.xml" || rel.endsWith(".xml", true)) {
                val raw = f.readBytes()
                if (raw.size >= 2 && raw[0] == 0x03.toByte() && raw[1] == 0x00.toByte()) {
                    runCatching { AxmlEngine.decode(raw).xmlText }.getOrElse { String(raw, StandardCharsets.UTF_8) }
                } else {
                    String(raw, StandardCharsets.UTF_8)
                }
            } else {
                ApkResourceIndex.readBoundedText(f, 4_000_000)
            }
        } else null
        orig[rel] = t
        if (t != null) work[rel] = t
        return t
    }

    private fun put(rel: String, content: String, opName: String) {
        if (!orig.containsKey(rel)) {
            orig[rel] = if (File(root, rel).isFile) read(rel) else null
        }
        work[rel] = content
        val sb = opsMap.getOrPut(rel) { StringBuilder() }
        if (sb.isNotEmpty()) sb.append(", ")
        sb.append(opName)
    }

    private fun addFile(c: JSONObject) {
        val content = need(c, "content")
        var rel = c.optString("path", "")
        if (rel.isEmpty()) {
            val kind = c.optString("kind", "")
            val name = c.optString("name", "")
            require(name.isNotEmpty()) { "butuh 'path' atau 'kind'+'name'" }
            rel = placeByKind(kind, name)
        }
        rel = safe(rel)
        val before = read(rel)
        if (before != null && !c.optBoolean("overwrite", false)) {
            throw IllegalArgumentException("$rel sudah ada (pakai op 'replace' atau set overwrite=true)")
        }
        if (before != null) warnings.add("$rel: ditimpa penuh (overwrite).")
        checkPlacement(rel)
        put(rel, content, "add_file")
    }

    private fun checkPlacement(rel: String) {
        if (rel.endsWith(".smali", true) && !rel.matches(Regex("smali(_classes\\d+)?/.+"))) {
            throw IllegalArgumentException(".smali harus di smali*/: $rel")
        }
        if (rel.startsWith("res/")) {
            val seg = rel.split('/')
            require(seg.size == 3) { "resource harus res/<tipe>/<file>: $rel" }
            val t = seg[1].substringBefore('-')
            require(t.matches(Regex("layout|menu|drawable|mipmap|values|xml|anim|animator|raw|color|font|interpolator|transition"))) {
                "folder resource tidak dikenal: ${seg[1]}"
            }
            if (t != "raw") {
                require(seg[2].matches(Regex("[a-z0-9_.]+"))) { "nama resource harus [a-z0-9_.]: ${seg[2]}" }
            }
        }
        require(rel != "AndroidManifest.xml") { "gunakan op 'manifest_merge' untuk manifest" }
    }

    private fun replace(c: JSONObject) {
        val rel = safe(c.optString("path", ""))
        val find = need(c, "find")
        val rep = c.optString("replace", "")
        val t = read(rel) ?: throw IllegalArgumentException("$rel tidak ada")
        val idx = t.indexOf(find)
        require(idx >= 0) { "teks 'find' tidak ditemukan di $rel" }
        require(t.indexOf(find, idx + 1) < 0) { "teks 'find' muncul lebih dari sekali di $rel (perpanjang konteksnya)" }
        put(rel, t.substring(0, idx) + rep + t.substring(idx + find.length), "replace")
    }

    private fun append(c: JSONObject) {
        val rel = safe(c.optString("path", ""))
        val t = read(rel) ?: throw IllegalArgumentException("$rel tidak ada")
        require(!rel.endsWith(".xml", true)) { "append tidak untuk XML; pakai replace/manifest_merge/values_merge" }
        put(rel, t + (if (t.endsWith("\n")) "" else "\n") + need(c, "content"), "append")
    }

    private fun smaliClass(c: JSONObject) {
        val content = need(c, "content")
        val m = Pattern.compile("^\\.class[^\\n]*?L([^;\\s]+);", Pattern.MULTILINE).matcher(content)
        require(m.find()) { "smali tanpa baris .class" }
        val cls = m.group(1)!!
        var dir = c.optString("dir", "")
        if (dir.isEmpty()) dir = smaliDirFor(cls)
        require(dir.matches(Regex("smali(_classes\\d+)?"))) { "dir smali tidak valid: $dir" }
        val rel = safe("$dir/$cls.smali")
        for (d in HybridProjectScanner.smaliDirs(root)) {
            if (File(d, "$cls.smali").isFile && d.name != dir) {
                throw IllegalArgumentException("class $cls sudah ada di ${d.name}")
            }
        }
        val before = read(rel)
        if (before != null && !c.optBoolean("overwrite", false)) {
            throw IllegalArgumentException("$rel sudah ada")
        }
        put(rel, content, "smali_class")
    }

    private fun smaliDirFor(cls: String): String {
        val pkg = cls.substringBeforeLast('/', "")
        val dirs = HybridProjectScanner.smaliDirs(root)
        if (pkg.isNotEmpty()) {
            dirs.firstOrNull { File(it, pkg).isDirectory }?.let { return it.name }
        }
        return dirs.minByOrNull { d -> d.walkTopDown().count { it.isFile } }?.name ?: "smali"
    }

    private fun manifestMerge(c: JSONObject) {
        val rel = "AndroidManifest.xml"
        var m = read(rel) ?: throw IllegalArgumentException("AndroidManifest.xml tidak ada di root proyek")
        val perms = c.optJSONArray("permissions")
        if (perms != null) {
            for (i in 0 until perms.length()) {
                val p = perms.getString(i).trim()
                require(p.matches(Regex("[A-Za-z0-9_.]+"))) { "nama permission tidak valid: $p" }
                if (m.contains("android:name=\"$p\"")) {
                    warnings.add("permission sudah ada: $p")
                    continue
                }
                val at = m.indexOf("<application")
                require(at >= 0) { "tag <application> tidak ditemukan" }
                val ls = m.lastIndexOf('\n', at) + 1
                m = m.substring(0, ls) + "    <uses-permission android:name=\"$p\"/>\n" + m.substring(ls)
            }
        }
        val comps = c.optJSONArray("application_children")
        if (comps != null) {
            for (i in 0 until comps.length()) {
                val snip = comps.getString(i).trim()
                val nm = Pattern.compile("^<(activity|activity-alias|service|receiver|provider|meta-data|uses-library)\\b[^>]*?android:name=\"([^\"]+)\"").matcher(snip)
                require(nm.find()) { "elemen komponen harus diawali <activity|service|receiver|provider|meta-data ... android:name=\"..\"" }
                val compName = nm.group(2)!!
                if (m.contains("android:name=\"$compName\"")) {
                    warnings.add("komponen sudah ada, dilewati: $compName")
                    continue
                }
                val end = m.lastIndexOf("</application>")
                require(end >= 0) { "tag </application> tidak ditemukan" }
                val ls = m.lastIndexOf('\n', end) + 1
                m = m.substring(0, ls) + "        $snip\n" + m.substring(ls)
            }
        }
        val top = c.optJSONArray("manifest_children")
        if (top != null) {
            for (i in 0 until top.length()) {
                val snip = top.getString(i).trim()
                if (m.contains(snip)) {
                    warnings.add("elemen manifest sudah ada: $snip")
                    continue
                }
                val at = m.indexOf("<application")
                require(at >= 0) { "tag <application> tidak ditemukan" }
                val ls = m.lastIndexOf('\n', at) + 1
                m = m.substring(0, ls) + "    $snip\n" + m.substring(ls)
            }
        }
        put(rel, m, "manifest_merge")
    }

    private fun valuesMerge(c: JSONObject) {
        val es = c.optJSONArray("entries")
        require(es != null && es.length() > 0) { "'entries' kosong" }
        for (i in 0 until es.length()) {
            val e = es.getJSONObject(i)
            val type = e.optString("type", "string")
            val name = e.optString("name", "")
            require(name.matches(Regex("[A-Za-z0-9_.]+"))) { "nama resource tidak valid: $name" }
            val file = c.optString("path", "").ifEmpty { "res/values/${valuesFile(type)}" }
            val rel = safe(file)
            require(rel.matches(Regex("res/values[^/]*/[a-z0-9_.]+\\.xml"))) {
                "values_merge hanya untuk res/values*/: $rel"
            }
            var t = read(rel) ?: "<?xml version=\"1.0\" encoding=\"utf-8\"?>\n<resources>\n</resources>\n"
            val normType = if (type == "string-array") "array" else type
            if (ri.has(normType, name) && !e.has("raw")) {
                warnings.add("$type/$name sudah ada, dilewati (pakai 'replace' untuk mengubah)")
                continue
            }
            val line = if (e.has("raw")) {
                e.getString("raw")
            } else {
                "<$type name=\"$name\">${escapeValue(type, e.optString("value", ""))}</$type>"
            }
            val end = t.lastIndexOf("</resources>")
            require(end >= 0) { "$rel tidak punya </resources>" }
            val ls = t.lastIndexOf('\n', end) + 1
            t = t.substring(0, ls) + "    $line\n" + t.substring(ls)
            ri.add(normType, name)
            put(rel, t, "values_merge")
        }
    }

    private fun validate(rel: String, content: String) {
        runCatching {
            if (rel.endsWith(".xml", true)) {
                val dbf = DocumentBuilderFactory.newInstance().apply {
                    isNamespaceAware = false
                    setFeature(XMLConstants.FEATURE_SECURE_PROCESSING, true)
                    runCatching { setFeature("http://apache.org/xml/features/disallow-doctype-decl", true) }
                    runCatching { setFeature("http://xml.org/sax/features/external-general-entities", false) }
                    runCatching { setFeature("http://xml.org/sax/features/external-parameter-entities", false) }
                    isExpandEntityReferences = false
                }
                val db = dbf.newDocumentBuilder()
                db.setErrorHandler(object : ErrorHandler {
                    override fun warning(e: SAXParseException) {}
                    override fun error(e: SAXParseException) { throw e }
                    override fun fatalError(e: SAXParseException) { throw e }
                })
                val doc = db.parse(ByteArrayInputStream(content.toByteArray(StandardCharsets.UTF_8)))
                if (rel == "AndroidManifest.xml" && doc.documentElement.tagName != "manifest") {
                    errors.add("$rel: root bukan <manifest>")
                }
                if (rel.startsWith("res/") && !rel.startsWith("res/values")) {
                    ri.missingRefs(content).forEach { miss ->
                        warnings.add("$rel: referensi $miss belum ada di proyek")
                    }
                }
            } else if (rel.endsWith(".smali", true)) {
                validateSmali(rel, content)
            }
        }.onFailure { err ->
            errors.add("$rel: validasi gagal - ${err.message}")
        }
    }

    private fun validateSmali(rel: String, s: String) {
        val m = Pattern.compile("^\\.class[^\\n]*?L([^;\\s]+);", Pattern.MULTILINE).matcher(s)
        if (!m.find()) {
            errors.add("$rel: tidak ada baris .class")
            return
        }
        val cls = m.group(1)!!
        if (!rel.endsWith("/$cls.smali")) {
            errors.add("$rel: nama class $cls tidak cocok dengan path")
        }
        if (!Pattern.compile("^\\.super ", Pattern.MULTILINE).matcher(s).find()) {
            errors.add("$rel: tidak ada .super")
        }
        val lines = s.split('\n')
        var inMethod = false
        var hasRegs = false
        var isAbs = false
        var mName = ""
        var startLine = 0
        for (i in lines.indices) {
            val l = lines[i].trim()
            if (l.startsWith(".method ")) {
                if (inMethod) {
                    errors.add("$rel:${i + 1} .method di dalam .method (kurang .end method)")
                    return
                }
                inMethod = true
                hasRegs = false
                isAbs = l.contains(" abstract ") || l.contains(" native ")
                mName = l
                startLine = i + 1
            } else if (l.startsWith(".end method")) {
                if (!inMethod) {
                    errors.add("$rel:${i + 1} .end method tanpa .method")
                    return
                }
                if (!isAbs && !hasRegs) {
                    errors.add("$rel:$startLine method tanpa .locals/.registers: $mName")
                }
                inMethod = false
            } else if (inMethod && (l.startsWith(".locals") || l.startsWith(".registers"))) {
                hasRegs = true
            }
        }
        if (inMethod) errors.add("$rel: .method terakhir tidak ditutup (.end method)")

        val defs = HashSet<String>()
        val refs = HashSet<String>()
        val d = Pattern.compile("^\\s*(:[A-Za-z0-9_]+)\\s*$", Pattern.MULTILINE).matcher(s)
        while (d.find()) d.group(1)?.let { defs.add(it) }
        val r = Pattern.compile("\\b(?:goto(?:/16|/32)?|if-[a-z]+)\\b[^\\n]*?(:[A-Za-z0-9_]+)\\s*$", Pattern.MULTILINE).matcher(s)
        while (r.find()) r.group(1)?.let { refs.add(it) }
        refs.filter { it !in defs }.forEach { miss ->
            errors.add("$rel: label $miss dirujuk tapi tidak didefinisikan")
        }
    }

    companion object {
        fun plan(root: File, patch: JSONObject): HybridPatchPlan {
            val planner = HybridPatchPlanner(root)
            return runCatching { planner.run(patch) }.getOrElse { t ->
                HybridPatchPlan(
                    mode = patch.optString("mode", "feature"),
                    summary = patch.optString("summary", ""),
                    explanation = "",
                    changes = emptyList(),
                    warnings = emptyList(),
                    errors = listOf("Patch tidak bisa diproses: ${t.message}")
                )
            }
        }

        private fun placeByKind(kind: String, name: String): String {
            val n = name.replace(Regex("[^A-Za-z0-9_.\\-]"), "_")
            fun ext(e: String) = if (n.endsWith(e)) n else "$n$e"
            return when (kind) {
                "layout" -> "res/layout/${ext(".xml")}"
                "menu" -> "res/menu/${ext(".xml")}"
                "drawable" -> "res/drawable/${ext(".xml")}"
                "xml" -> "res/xml/${ext(".xml")}"
                "anim" -> "res/anim/${ext(".xml")}"
                "raw" -> "res/raw/$n"
                "asset", "assets", "web" -> "assets/${name.replace('\\', '/')}"
                else -> throw IllegalArgumentException("kind tidak dikenal: $kind")
            }
        }

        private fun valuesFile(type: String): String = when (type) {
            "string", "plurals", "string-array" -> "strings.xml"
            "color" -> "colors.xml"
            "dimen" -> "dimens.xml"
            "style" -> "styles.xml"
            "bool" -> "bools.xml"
            "integer" -> "integers.xml"
            else -> "values.xml"
        }

        private fun escapeValue(type: String, v: String): String {
            var s = v.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
            if (type == "string") s = s.replace("'", "\\'").replace("\"", "\\\"")
            return s
        }

        private fun need(c: JSONObject, k: String): String {
            require(c.has(k)) { "field '$k' wajib ada" }
            return c.getString(k)
        }
    }
}

data class PromptTemplateItem(
    val id: String,
    val category: String,
    val title: String,
    val body: String,
    val targetMode: Int = 0 // 0=Project Feature, 1=Auto-Fix, 2=File AI
)

object PromptLibraryCatalog {
    val CATEGORIES = listOf(
        "Smali / DEX",
        "AndroidManifest / AXML",
        "Resources / ARSC",
        "Build & Signing Fix",
        "Native .so & SQLite",
        "Security Audit"
    )

    val ITEMS: List<PromptTemplateItem> = listOf(
        // Smali / DEX (8)
        PromptTemplateItem("sm_1", "Smali / DEX", "Inject Custom Toast", "Tambahkan Toast '${"{selection}"}' pada method onCreate di {file} tanpa mengganggu logika asli.", 2),
        PromptTemplateItem("sm_2", "Smali / DEX", "Jelaskan Logika Smali", "Jelaskan alur eksekusi, parameter register, dan efek samping dari class di {file}.", 2),
        PromptTemplateItem("sm_3", "Smali / DEX", "Konversi ke Pseudocode Kotlin", "Terjemahkan method pada {file} menjadi pseudocode Kotlin yang mudah dibaca.", 2),
        PromptTemplateItem("sm_4", "Smali / DEX", "Perbaiki Register .locals", "Audit jumlah .locals dan invoke-* pada {file}, pastikan register vX/pX tidak out-of-range.", 1),
        PromptTemplateItem("sm_5", "Smali / DEX", "Tambah Helper Logcat", "Tambahkan static helper method untuk Log.d dengan tag package {package} pada patch smali_class baru.", 0),
        PromptTemplateItem("sm_6", "Smali / DEX", "Bypass / Ubah Return Boolean", "Pada {file}, ubah method pengecekan agar selalu mengembalikan const/4 v0, 0x1 secara bersih dan valid.", 2),
        PromptTemplateItem("sm_7", "Smali / DEX", "Cari Root NoClassDefFoundError", "Analisis mengapa class pada {package} mengalami NoClassDefFoundError di multidex smali/smali_classesN.", 1),
        PromptTemplateItem("sm_8", "Smali / DEX", "Buat Unit Test Perilaku", "Buatkan unit test JUnit untuk menguji logika yang direpresentasikan di {file}.", 2),

        // AndroidManifest / AXML (7)
        PromptTemplateItem("mf_1", "AndroidManifest / AXML", "Audit Izin Berbahaya", "Audit semua <uses-permission> di {package} dan jelaskan mana yang berisiko atau tidak perlu.", 2),
        PromptTemplateItem("mf_2", "AndroidManifest / AXML", "Perbaiki Missing android:exported", "Cari semua activity/service/receiver dengan intent-filter yang belum memiliki android:exported untuk Android 12+.", 1),
        PromptTemplateItem("mf_3", "AndroidManifest / AXML", "Tambah Network Security Config", "Tambahkan network_security_config.xml via add_file dan daftarkan di manifest_merge agar debug trafik teratur.", 0),
        PromptTemplateItem("mf_4", "AndroidManifest / AXML", "Tambah Activity Baru", "Buatkan activity baru lengkap dengan layout XML, string title, dan registrasi manifest_merge.", 0),
        PromptTemplateItem("mf_5", "AndroidManifest / AXML", "Deteksi Komponen Exported Berisiko", "Periksa komponen AndroidManifest.xml di {package} yang exported=true tanpa permission.", 2),
        PromptTemplateItem("mf_6", "AndroidManifest / AXML", "Atasi Konflik Merge Manifest", "Periksa log error manifest dan perbaiki tag duplikat atau atribut tidak valid di AndroidManifest.xml.", 1),
        PromptTemplateItem("mf_7", "AndroidManifest / AXML", "Set Debuggable Flag", "Berikan instruksi atau patch untuk memeriksa status android:debuggable pada aplikasi {package}.", 2),

        // Resources / ARSC (7)
        PromptTemplateItem("rs_1", "Resources / ARSC", "Terjemahkan Strings ke Bahasa Indonesia", "Terjemahkan daftar resource string pada {file} / ARSC menjadi Bahasa Indonesia alami dengan mempertahankan placeholder %s/%d.", 2),
        PromptTemplateItem("rs_2", "Resources / ARSC", "Cari Referensi @string/@id Hilang", "Audit file XML pada res/ untuk menemukan referensi resource yang belum didefinisikan.", 1),
        PromptTemplateItem("rs_3", "Resources / ARSC", "Ubah Tema Warna Material", "Tambahkan palet warna Material 3 baru via values_merge di res/values/colors.xml.", 0),
        PromptTemplateItem("rs_4", "Resources / ARSC", "Buat Layout Material Card", "Buat layout XML baru di res/layout/ dengan ConstraintLayout/LinearLayout rapi untuk paket {package}.", 0),
        PromptTemplateItem("rs_5", "Resources / ARSC", "Hapus String Placeholder Iklan/Banner", "Identifikasi entri ARSC yang terkait banner/promosi pada {file} agar aman disunting.", 2),
        PromptTemplateItem("rs_6", "Resources / ARSC", "Validasi Format Escape XML", "Periksa apostrof (') dan ampersand (&) tidak valid pada res/values/strings.xml yang menyebabkan error compile.", 1),
        PromptTemplateItem("rs_7", "Resources / ARSC", "Samakan Nama Aplikasi", "Ubah string app_name untuk paket {package} melalui values_merge atau replace.", 0),

        // Build & Signing Fix (7)
        PromptTemplateItem("bd_1", "Build & Signing Fix", "Diagnosa Error Baksmali/Smali", "Baca log compile smali dan temukan tepat baris, register, atau label yang bermasalah.", 1),
        PromptTemplateItem("bd_2", "Build & Signing Fix", "Atasi Error Signing V1/V2/V3", "Analisis kegagalan penandatanganan APK (META-INF ganda atau alignment) dan sarankan perbaikan aman.", 1),
        PromptTemplateItem("bd_3", "Build & Signing Fix", "Fix Native Lib ExtractNativeLibs", "Periksa kegagalan instalasi .so (compressNativeLibs / PAGE_SIZE 16KB) pada proyek {package}.", 1),
        PromptTemplateItem("bd_4", "Build & Signing Fix", "Atasi Split APK Class/Res Hilang", "Analisis error saat merge .apks/.xapk (missing split density/ABI atau mismatch package).", 1),
        PromptTemplateItem("bd_5", "Build & Signing Fix", "Perbaiki Multidex Overflow", "Analisis error >65K method references dan rekomendasikan pembagian class ke smali_classes2.", 1),
        PromptTemplateItem("bd_6", "Build & Signing Fix", "Ringkas Checklist Pra-Release", "Buat checklist pemeriksaan akhir sebelum rebuild & sign APK {package}.", 2),
        PromptTemplateItem("bd_7", "Build & Signing Fix", "Analisa Crash Terakhir App", "Analisa stack trace crash terakhir aplikasi dan cari file serta baris penyebabnya.", 1),

        // Native .so & SQLite (6)
        PromptTemplateItem("ns_1", "Native .so & SQLite", "Audit String ELF .so", "Gunakan tool so_strings / daftar string untuk menganalisis URL endpoint dan versi SDK pada library native.", 2),
        PromptTemplateItem("ns_2", "Native .so & SQLite", "Buat Patch String Aman (.so)", "Bantu ganti URL string di .so dengan panjang byte <= kapasitas slot asli agar tidak merusak offset ELF.", 2),
        PromptTemplateItem("ns_3", "Native .so & SQLite", "Optimasi Query SQLite", "Buatkan query SQLite SELECT/UPDATE yang aman sesuai skema tabel yang terbuka.", 2),
        PromptTemplateItem("ns_4", "Native .so & SQLite", "Deteksi Tabel Konfigurasi/Lisensi DB", "Identifikasi tabel SQLite yang menyimpan konfigurasi user atau cache lokal di {file}.", 2),
        PromptTemplateItem("ns_5", "Native .so & SQLite", "Cari Penggunaan JNI LoadLibrary", "Grep System.loadLibrary di seluruh smali proyek {package} untuk memetakan pemanggil library .so.", 2),
        PromptTemplateItem("ns_6", "Native .so & SQLite", "Tambah File Config JSON di Assets", "Tambahkan file konfigurasi default JSON baru di assets/ via add_file.", 0),

        // Security Audit (6)
        PromptTemplateItem("sc_1", "Security Audit", "Scan Hardcoded Secret & URL", "Cari potensi hardcoded token, endpoint HTTP tidak aman, atau kunci statis di smali/assets.", 2),
        PromptTemplateItem("sc_2", "Security Audit", "Evaluasi Cleartext Traffic", "Periksa apakah usesCleartextTraffic atau URL http:// aktif pada {package} dan rekomendasikan mitigasi.", 2),
        PromptTemplateItem("sc_3", "Security Audit", "Deteksi WebView JavaScriptInterface", "Audit penggunaan addJavascriptInterface & setJavaScriptEnabled di smali {package}.", 2),
        PromptTemplateItem("sc_4", "Security Audit", "Audit Exported ContentProvider", "Periksa semua <provider> di manifest untuk risiko path traversal atau permission terbuka.", 2),
        PromptTemplateItem("sc_5", "Security Audit", "Cek Integritas Signature Check", "Identifikasi class smali pada {package} yang memanggil PackageManager.GET_SIGNATURES / SigningInfo.", 2),
        PromptTemplateItem("sc_6", "Security Audit", "Ringkas Profil Keamanan APK", "Buat laporan singkat posture keamanan (izin, komponen exported, SDK target, sertifikat) proyek {package}.", 2)
    )

    fun format(template: PromptTemplateItem, file: String, pkg: String, selection: String): String {
        return template.body
            .replace("{file}", file.ifBlank { "<pilih file>" })
            .replace("{package}", pkg.ifBlank { "com.example.app" })
            .replace("{selection}", selection.ifBlank { "Halo!" })
    }
}
