package com.example.engine

import java.io.File
import java.nio.charset.StandardCharsets
import java.util.TreeMap
import java.util.TreeSet
import java.util.regex.Pattern

/**
 * Full-project APK resource indexer (ports ai.hybrid.ResourceIndex).
 * Tracks XML/values symbols & layout @+id definitions and validates missing @type/name references.
 */
class ApkResourceIndex {
    private val byType = TreeMap<String, TreeSet<String>>()

    fun add(type: String, name: String) {
        val set = byType.getOrPut(type) { TreeSet() }
        set.add(name.replace('.', '_'))
    }

    fun has(type: String, name: String): Boolean {
        return byType[type]?.contains(name.replace('.', '_')) == true
    }

    fun summary(): String {
        return byType.entries.joinToString(" ") { "${it.key}=${it.value.size}" }.trim()
    }

    fun missingRefs(xml: String): List<String> {
        val out = mutableListOf<String>()
        val local = HashSet<String>()
        val newIdMatcher = P_NEW_ID.matcher(xml)
        while (newIdMatcher.find()) {
            newIdMatcher.group(1)?.let { local.add(it) }
        }
        val refMatcher = P_REF.matcher(xml)
        val seen = HashSet<String>()
        while (refMatcher.find()) {
            val type = refMatcher.group(1) ?: continue
            val name = refMatcher.group(2) ?: continue
            if (!seen.add("$type/$name")) continue
            if (type == "id" && local.contains(name)) continue
            if (!has(type, name) && !(type == "mipmap" && has("drawable", name))) {
                out.add("@$type/$name")
            }
        }
        return out
    }

    companion object {
        private val P_TAG = Pattern.compile("<(string|color|dimen|style|bool|integer|attr|array|string-array|integer-array|plurals|declare-styleable|drawable)\\s+[^>]*?name=\"([^\"]+)\"")
        private val P_ITEM = Pattern.compile("<item\\s+[^>]*?type=\"(\\w+)\"[^>]*?name=\"([^\"]+)\"")
        private val P_PUB = Pattern.compile("<public\\s+[^>]*?type=\"(\\w+)\"[^>]*?name=\"([^\"]+)\"")
        private val P_NEW_ID = Pattern.compile("@\\+id/([A-Za-z0-9_.]+)")
        private val P_REF = Pattern.compile("@(string|color|dimen|style|bool|integer|drawable|layout|id|mipmap|menu|anim|array)/([A-Za-z0-9_.]+)")

        fun build(root: File): ApkResourceIndex {
            val ri = ApkResourceIndex()
            val resDir = File(root, "res")
            val dirs = resDir.listFiles() ?: return ri
            for (d in dirs) {
                if (!d.isDirectory) continue
                val dn = d.name
                val type = dn.substringBefore('-')
                val files = d.listFiles() ?: continue
                for (f in files) {
                    if (!f.isFile) continue
                    val n = f.name
                    if (type == "values") {
                        if (!n.endsWith(".xml", true) || f.length() > 3_000_000L) continue
                        runCatching {
                            val t = readBoundedText(f, 3_000_000)
                            for (p in arrayOf(P_TAG, P_ITEM, P_PUB)) {
                                val m = p.matcher(t)
                                while (m.find()) {
                                    val tName = m.group(1)?.replace("string-array", "array")?.replace("integer-array", "array") ?: continue
                                    val sym = m.group(2) ?: continue
                                    ri.add(tName, sym)
                                }
                            }
                        }
                    } else {
                        val baseName = n.substringBefore('.')
                        ri.add(type, baseName)
                        if (type == "layout" && n.endsWith(".xml", true) && f.length() < 400_000L) {
                            runCatching {
                                val t = readBoundedText(f, 400_000)
                                val m = P_NEW_ID.matcher(t)
                                while (m.find()) m.group(1)?.let { ri.add("id", it) }
                            }
                        }
                    }
                }
            }
            return ri
        }

        fun readBoundedText(file: File, maxBytes: Int): String {
            if (!file.isFile) return ""
            val bytes = file.inputStream().use { ins ->
                val buf = ByteArray(maxBytes.coerceAtMost(file.length().toInt().coerceAtLeast(0)))
                var off = 0
                while (off < buf.size) {
                    val r = ins.read(buf, off, buf.size - off)
                    if (r <= 0) break
                    off += r
                }
                if (off == buf.size) buf else buf.copyOf(off)
            }
            return String(bytes, StandardCharsets.UTF_8)
        }
    }
}

/**
 * Full-Project Scanner (ports ai.hybrid.ProjectScanner).
 * Scans decoded APK workspace (text or binary AXML/ARSC fallback) into concise AI summary.
 */
object HybridProjectScanner {
    fun findProjectRoot(start: File?): File? {
        if (start == null) return null
        var f: File? = if (start.isFile) start.parentFile else start
        repeat(6) {
            if (f != null && File(f, "AndroidManifest.xml").isFile) return f
            f = f?.parentFile
        }
        start.takeIf { it.isDirectory }?.listFiles()?.forEach { child ->
            if (child.isDirectory && File(child, "AndroidManifest.xml").isFile) return child
        }
        return null
    }

    fun smaliDirs(root: File): List<File> {
        val fs = root.listFiles() ?: return emptyList()
        return fs.filter { it.isDirectory && it.name.matches(Regex("smali(_classes\\d+)?")) }
            .sortedBy { it.name }
    }

    fun scan(root: File): String {
        val sb = StringBuilder()
        runCatching {
            sb.append("ROOT: ").append(root.name).append('\n')
            val mfFile = File(root, "AndroidManifest.xml")
            val mfText = if (mfFile.isFile) {
                val raw = mfFile.readBytes()
                if (raw.size >= 2 && raw[0] == 0x03.toByte() && raw[1] == 0x00.toByte()) {
                    runCatching { AxmlEngine.decode(raw).xmlText }.getOrDefault("")
                } else {
                    String(raw, StandardCharsets.UTF_8)
                }
            } else ""

            sb.append("PACKAGE: ").append(firstMatch(mfText, "package=\"([^\"]+)\"")).append('\n')
            sb.append("APPLICATION: ").append(firstMatch(mfText, "<application[^>]*android:name=\"([^\"]+)\"")).append('\n')
            sb.append("PERMISSIONS: ").append(allMatches(mfText, "<uses-permission[^>]*android:name=\"([^\"]+)\"", 60)).append('\n')
            sb.append("ACTIVITIES: ").append(allMatches(mfText, "<activity[^>]*android:name=\"([^\"]+)\"", 80)).append('\n')
            sb.append("SERVICES: ").append(allMatches(mfText, "<service[^>]*android:name=\"([^\"]+)\"", 30)).append('\n')
            sb.append("RECEIVERS: ").append(allMatches(mfText, "<receiver[^>]*android:name=\"([^\"]+)\"", 30)).append('\n')
            sb.append("PROVIDERS: ").append(allMatches(mfText, "<provider[^>]*android:name=\"([^\"]+)\"", 20)).append('\n')

            for (d in smaliDirs(root)) {
                val pkgCounts = TreeMap<String, Int>()
                var total = 0
                d.walkTopDown().forEach { f ->
                    if (f.isFile && f.name.endsWith(".smali", true)) {
                        total++
                        val relDir = f.parentFile?.relativeToOrNull(d)?.invariantSeparatorsPath.orEmpty()
                        val pkg = relDir.split('/').filter { it.isNotEmpty() }.take(3).joinToString(".").ifEmpty { "(root)" }
                        pkgCounts[pkg] = (pkgCounts[pkg] ?: 0) + 1
                    }
                }
                val top = pkgCounts.entries.sortedByDescending { it.value }.take(12)
                sb.append("SMALI ").append(d.name).append(": ").append(total).append(" file; paket teratas: ")
                top.forEach { sb.append(it.key).append('(').append(it.value).append(") ") }
                sb.append('\n')
            }

            val dexFiles = root.listFiles()?.filter { it.isFile && it.extension.equals("dex", true) }?.sortedBy { it.name }.orEmpty()
            if (dexFiles.isNotEmpty()) {
                sb.append("DEX FILES: ").append(dexFiles.joinToString(" ") { "${it.name}(${it.length() / 1024}KB)" }).append('\n')
            }

            val resDir = File(root, "res")
            resDir.listFiles()?.filter { it.isDirectory }?.sortedBy { it.name }?.forEach { d ->
                val names = d.list()?.sorted().orEmpty()
                sb.append("RES ").append(d.name).append(" (").append(names.size).append("): ")
                val detail = d.name.startsWith("layout") || d.name.startsWith("values") ||
                    d.name.startsWith("menu") || d.name.startsWith("xml")
                if (detail) names.take(70).forEach { sb.append(it).append(' ') }
                sb.append('\n')
            }

            val ri = ApkResourceIndex.build(root)
            val riSummary = ri.summary()
            if (riSummary.isNotBlank()) {
                sb.append("RESOURCE NAMES (values/): ").append(riSummary).append('\n')
            }

            val assetsDir = File(root, "assets")
            if (assetsDir.isDirectory) {
                val items = assetsDir.listFiles()?.sortedBy { it.name }?.take(60).orEmpty()
                sb.append("ASSETS: ").append(items.joinToString(" ") { if (it.isDirectory) "${it.name}/" else it.name }).append('\n')
            }

            val libDir = File(root, "lib")
            libDir.listFiles()?.filter { it.isDirectory }?.sortedBy { it.name }?.forEach { abi ->
                val sos = abi.list()?.sorted().orEmpty()
                sb.append("NATIVE lib/").append(abi.name).append(": ").append(sos.joinToString(" ")).append('\n')
            }
        }.onFailure { err ->
            sb.append("(pemindaian sebagian gagal: ").append(err.message).append(")\n")
        }
        val out = sb.toString()
        return if (out.length > 16_000) out.take(16_000) + "\n...[dipotong]" else out
    }

    private fun firstMatch(s: String, re: String): String {
        val m = Pattern.compile(re).matcher(s)
        return if (m.find()) m.group(1) ?: "?" else "?"
    }

    private fun allMatches(s: String, re: String, max: Int): String {
        val m = Pattern.compile(re).matcher(s)
        val out = mutableListOf<String>()
        while (m.find() && out.size < max) {
            m.group(1)?.let { out.add(it) }
        }
        return if (out.isEmpty()) "-" else out.joinToString(" ")
    }
}

/**
 * Error Log & Stack Trace Analyzer (ports ai.hybrid.ErrorAnalyzer).
 * Maps smali [line,col], file:line, "Could not smali file:", Java stack frames,
 * NoClassDefFoundError, and @type/name resource references to project files + line windows.
 */
object ApkErrorAnalyzer {
    data class ErrorLocation(val file: File, val line: Int, val note: String)

    private val P_SMALI = Pattern.compile("([\\w./\\\\$@+\\-]+\\.(?:smali|xml|java|kt))\\[(\\d+),(\\d+)\\]")
    private val P_COLON = Pattern.compile("([\\w./\\\\$@+\\-]+\\.(?:xml|smali|java|kt|gradle|json|yml)):(\\d+)(?::\\d+)?")
    private val P_FRAME = Pattern.compile("at\\s+([\\w.$]+)\\.([\\w<>$]+)\\(([\\w$]+\\.(?:java|kt)):(\\d+)\\)")
    private val P_COULD = Pattern.compile("Could not smali file:\\s*(\\S+)")
    private val P_RES = Pattern.compile("(?:@|'@|\\b)(string|color|dimen|style|bool|integer|drawable|layout|id|attr|menu|array|mipmap|xml)/([A-Za-z0-9_.]+)")
    private val P_PUBLIC = Pattern.compile("Public symbol (\\w+)/([\\w.]+)")
    private val P_NOCLASS = Pattern.compile("(?:NoClassDefFoundError|ClassNotFoundException)[^L\\n]*L?([\\w/.$]+)")

    fun locate(root: File, log: String): List<ErrorLocation> {
        val out = mutableListOf<ErrorLocation>()
        val seen = HashSet<String>()

        fun add(path: String, line: Int, note: String): Boolean {
            val f = resolve(root, path.replace('\\', '/')) ?: return false
            val key = "${f.absolutePath}:$line"
            if (!seen.add(key)) return false
            if (f.name == "AndroidManifest.xml") seen.add("manifest")
            out.add(ErrorLocation(f, line, note))
            return true
        }

        val mSmali = P_SMALI.matcher(log)
        while (mSmali.find()) {
            val p = mSmali.group(1) ?: continue
            val l = mSmali.group(2)?.toIntOrNull() ?: -1
            val c = mSmali.group(3) ?: "?"
            add(p, l, "error pada posisi [$l,$c]")
        }
        val mColon = P_COLON.matcher(log)
        while (mColon.find()) {
            val p = mColon.group(1) ?: continue
            val l = mColon.group(2)?.toIntOrNull() ?: -1
            add(p, l, "error di baris $l")
        }
        val mCould = P_COULD.matcher(log)
        while (mCould.find()) {
            val p = mCould.group(1) ?: continue
            add(p, -1, "smali gagal dirakit")
        }
        val mFrame = P_FRAME.matcher(log)
        var frames = 0
        while (mFrame.find() && frames < 6) {
            var cls = mFrame.group(1) ?: continue
            val dollar = cls.indexOf('$')
            if (dollar > 0) cls = cls.substring(0, dollar)
            val methodName = mFrame.group(2).orEmpty()
            val javaLine = mFrame.group(4).orEmpty()
            if (add(cls.replace('.', '/') + ".smali", -1, "frame stack: $methodName() baris Java $javaLine")) {
                frames++
            }
        }
        val mNoClass = P_NOCLASS.matcher(log)
        while (mNoClass.find()) {
            val cls = mNoClass.group(1) ?: continue
            add(cls.replace('.', '/') + ".smali", -1, "class tidak ditemukan saat runtime")
        }
        if (log.contains("AndroidManifest") && !seen.contains("manifest")) {
            add("AndroidManifest.xml", -1, "log menyebut manifest")
        }
        return out
    }

    fun resolve(root: File, rawPath: String): File? {
        val p = rawPath.replace('\\', '/').trim().trimStart('/')
        if (p.isEmpty() || p.split('/').any { it == ".." }) return null
        val rootCanonical = runCatching { root.canonicalFile }.getOrNull() ?: return null

        fun checkInside(candidate: File): File? {
            val canon = runCatching { candidate.canonicalFile }.getOrNull() ?: return null
            val prefix = rootCanonical.path + File.separator
            return if ((canon.path == rootCanonical.path || canon.path.startsWith(prefix)) && canon.isFile) canon else null
        }

        checkInside(File(rootCanonical, p))?.let { return it }

        val noPrefix = p.replaceFirst(Regex("^smali(_classes\\d+)?/"), "")
        for (d in HybridProjectScanner.smaliDirs(rootCanonical)) {
            checkInside(File(d, p))?.let { return it }
            checkInside(File(d, noPrefix))?.let { return it }
        }
        for (top in listOf("res", "res/layout", "res/values", "assets")) {
            checkInside(File(rootCanonical, "$top/$p"))?.let { return it }
        }
        val base = p.substringAfterLast('/')
        return rootCanonical.walkTopDown().maxDepth(9).firstOrNull { f ->
            f.isFile && f.name == base && (f.invariantSeparatorsPath.endsWith("/$p") || p == base)
        }
    }

    fun resourceNames(log: String): Set<String> {
        val out = LinkedHashSet<String>()
        val mPub = P_PUBLIC.matcher(log)
        while (mPub.find()) out.add("${mPub.group(1)}/${mPub.group(2)}")
        val mRes = P_RES.matcher(log)
        while (mRes.find() && out.size < 12) out.add("${mRes.group(1)}/${mRes.group(2)}")
        return out
    }

    fun window(file: File, line: Int): String {
        return runCatching {
            val t = ApkResourceIndex.readBoundedText(file, 400_000)
            val ls = t.split('\n')
            var from = 0
            var to = ls.size
            if (ls.size > 160 || t.length > 12_000) {
                if (line > 0) {
                    from = (line - 40).coerceAtLeast(0)
                    to = (line + 40).coerceAtMost(ls.size)
                } else {
                    to = ls.size.coerceAtMost(120)
                }
            }
            val sb = StringBuilder()
            for (i in from until to) {
                sb.append(if (i + 1 == line) ">>" else "  ")
                sb.append("%5d| ".format(i + 1)).append(ls[i]).append('\n')
            }
            if (from > 0 || to < ls.size) {
                sb.append("(menampilkan baris ${from + 1}-$to dari ${ls.size})\n")
            }
            sb.toString()
        }.getOrElse { "(tidak bisa dibaca: ${it.message})" }
    }

    fun buildContext(root: File, log: String): String {
        val sb = StringBuilder()
        val trimmedLog = if (log.length > 6000) {
            log.take(2500) + "\n...[dipotong]...\n" + log.takeLast(3000)
        } else log
        sb.append("=== LOG ERROR ===\n").append(trimmedLog).append("\n\n")
        val locs = locate(root, log)
        locs.take(5).forEach { l ->
            val rel = l.file.relativeToOrNull(root)?.invariantSeparatorsPath ?: l.file.name
            sb.append("=== FILE BERMASALAH: ").append(rel).append(" (").append(l.note).append(") ===\n")
            sb.append(window(l.file, l.line)).append('\n')
        }
        val names = resourceNames(log)
        if (names.isNotEmpty()) {
            val ri = ApkResourceIndex.build(root)
            sb.append("=== RESOURCE TERKAIT ===\n")
            names.forEach { tn ->
                val parts = tn.split('/')
                if (parts.size == 2) {
                    sb.append("- ").append(tn).append(": ")
                        .append(if (ri.has(parts[0], parts[1])) "ADA di indeks resource" else "TIDAK ADA di indeks resource")
                        .append('\n')
                }
            }
        }
        if (locs.isEmpty()) {
            sb.append("(tidak ada path file yang dipetakan dari log; gunakan tool grep/read_file jika tersedia)\n")
        }
        return sb.toString()
    }
}
