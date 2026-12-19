package ai.hybrid;

import java.io.File;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Menganalisis log error (apktool/smali/aapt/manifest/stack trace/sign) -> lokasi file+baris, lalu
 * mengumpulkan konteks (jendela baris + file relasi + definisi resource) untuk dikirim ke AI.
 */
public final class ErrorAnalyzer {
    public static final class Loc {
        public File file; public int line; public String note;
        Loc(File f, int l, String n) { file = f; line = l; note = n; }
    }

    private static final Pattern P_SMALI = Pattern.compile("([\\w./\\\\$@+\\-]+\\.(?:smali|xml|java|kt))\\[(\\d+),(\\d+)\\]");
    private static final Pattern P_COLON = Pattern.compile("([\\w./\\\\$@+\\-]+\\.(?:xml|smali|java|kt|gradle|json|yml)):(\\d+)(?::\\d+)?");
    private static final Pattern P_FRAME = Pattern.compile("at\\s+([\\w.$]+)\\.([\\w<>$]+)\\(([\\w$]+\\.(?:java|kt)):(\\d+)\\)");
    private static final Pattern P_COULD = Pattern.compile("Could not smali file:\\s*(\\S+)");
    private static final Pattern P_RES = Pattern.compile("(?:@|'@|\\b)(string|color|dimen|style|bool|integer|drawable|layout|id|attr|menu|array|mipmap|xml)/([A-Za-z0-9_.]+)");
    private static final Pattern P_PUBLIC = Pattern.compile("Public symbol (\\w+)/([\\w.]+)");
    private static final Pattern P_NOCLASS = Pattern.compile("(?:NoClassDefFoundError|ClassNotFoundException)[^L\\n]*L?([\\w/.$]+)");

    public static List<Loc> locate(File root, String log) {
        List<Loc> out = new ArrayList<Loc>();
        Set<String> seen = new HashSet<String>();
        Matcher m = P_SMALI.matcher(log);
        while (m.find()) add(root, out, seen, m.group(1), Integer.parseInt(m.group(2)), "error pada posisi [" + m.group(2) + "," + m.group(3) + "]");
        m = P_COLON.matcher(log);
        while (m.find()) add(root, out, seen, m.group(1), Integer.parseInt(m.group(2)), "error di baris " + m.group(2));
        m = P_COULD.matcher(log);
        while (m.find()) add(root, out, seen, m.group(1), -1, "smali gagal dirakit");
        m = P_FRAME.matcher(log);
        int frames = 0;
        while (m.find() && frames < 6) {
            String cls = m.group(1);
            int dollar = cls.indexOf('$');
            if (dollar > 0) cls = cls.substring(0, dollar);
            if (add(root, out, seen, cls.replace('.', '/') + ".smali", -1, "frame stack: " + m.group(2) + "() baris Java " + m.group(4))) frames++;
        }
        m = P_NOCLASS.matcher(log);
        while (m.find()) add(root, out, seen, m.group(1).replace('.', '/') + ".smali", -1, "class tidak ditemukan saat runtime (cek apakah file smali ada & masuk dex)");
        if (log.contains("AndroidManifest") && !seen.contains("manifest"))
            add(root, out, seen, "AndroidManifest.xml", -1, "log menyebut manifest");
        return out;
    }

    private static boolean add(File root, List<Loc> out, Set<String> seen, String path, int line, String note) {
        File f = resolve(root, path.replace('\\', '/'));
        if (f == null) return false;
        String key = f.getAbsolutePath() + ":" + line;
        if (!seen.add(key)) return false;
        if (f.getName().equals("AndroidManifest.xml")) seen.add("manifest");
        out.add(new Loc(f, line, note));
        return true;
    }

    /** Resolusi path dari log ke file nyata di proyek. */
    public static File resolve(File root, String p) {
        File f = new File(p);
        if (f.isAbsolute() && f.isFile()) return f;
        f = new File(root, p);
        if (f.isFile()) return f;
        // log apktool menulis "smali/..." padahal class bisa ada di smali_classesN: buang prefix lalu coba semua dex dir
        String noPrefix = p.replaceFirst("^smali(_classes\\d+)?/", "");
        for (File d : ProjectScanner.smaliDirs(root)) {
            f = new File(d, p); if (f.isFile()) return f;
            f = new File(d, noPrefix); if (f.isFile()) return f;
        }
        String base = p.substring(p.lastIndexOf('/') + 1);
        // path relatif sebagian, mis. "rizal/via/Foo.smali" atau "layout/x.xml"
        String[] tops = {"res", "res/layout", "res/values", "assets"};
        for (String t : tops) { f = new File(root, t + "/" + p); if (f.isFile()) return f; }
        return search(root, p, base, 0);
    }

    private static File search(File d, String rel, String base, int depth) {
        if (depth > 9) return null;
        File[] fs = d.listFiles();
        if (fs == null) return null;
        for (File f : fs) {
            if (f.isFile() && f.getName().equals(base)) {
                String ap = f.getAbsolutePath().replace('\\', '/');
                if (ap.endsWith("/" + rel) || rel.equals(base)) return f;
            }
        }
        for (File f : fs) if (f.isDirectory()) { File r = search(f, rel, base, depth + 1); if (r != null) return r; }
        return null;
    }

    public static Set<String> resourceNames(String log) {
        Set<String> out = new LinkedHashSet<String>();
        Matcher m = P_PUBLIC.matcher(log);
        while (m.find()) out.add(m.group(1) + "/" + m.group(2));
        m = P_RES.matcher(log);
        while (m.find() && out.size() < 12) out.add(m.group(1) + "/" + m.group(2));
        return out;
    }

    /** Konteks siap kirim: log, file bermasalah (jendela baris), definisi resource terkait. Dibatasi ukuran. */
    public static String buildContext(File root, String log) {
        StringBuilder sb = new StringBuilder();
        String trimmedLog = log.length() > 6000 ? log.substring(0, 2500) + "\n...[dipotong]...\n" + log.substring(log.length() - 3000) : log;
        sb.append("=== LOG ERROR ===\n").append(trimmedLog).append("\n\n");
        List<Loc> locs = locate(root, log);
        int files = 0;
        for (Loc l : locs) {
            if (files++ >= 5) break;
            sb.append("=== FILE BERMASALAH: ").append(rel(root, l.file)).append(" (").append(l.note).append(") ===\n");
            sb.append(window(l.file, l.line)).append('\n');
        }
        Set<String> names = resourceNames(log);
        if (!names.isEmpty()) {
            sb.append("=== RESOURCE TERKAIT ===\n");
            for (String n : names) sb.append(describeResource(root, n)).append('\n');
        }
        if (locs.isEmpty()) sb.append("(tidak ada path file yang bisa dipetakan dari log; gunakan tool grep/read_file)\n");
        return sb.toString();
    }

    static String rel(File root, File f) {
        String r = root.getAbsolutePath(), a = f.getAbsolutePath();
        return a.startsWith(r) ? a.substring(r.length()).replaceFirst("^[/\\\\]", "") : a;
    }

    /** Baris bernomor di sekitar `line` (atau seluruh file bila kecil / line tidak diketahui dan file kecil). */
    public static String window(File f, int line) {
        try {
            String t = FileUtil.read(f, 400000);
            String[] ls = t.split("\n", -1);
            int from = 0, to = ls.length;
            if (ls.length > 160 || t.length() > 12000) {
                if (line > 0) { from = Math.max(0, line - 40); to = Math.min(ls.length, line + 40); }
                else { to = Math.min(ls.length, 120); }
            }
            StringBuilder sb = new StringBuilder();
            for (int i = from; i < to; i++) sb.append(i + 1 == line ? ">>" : "  ").append(String.format("%5d| ", i + 1)).append(ls[i]).append('\n');
            if (from > 0 || to < ls.length) sb.append("(menampilkan baris ").append(from + 1).append('-').append(to).append(" dari ").append(ls.length).append(")\n");
            return sb.toString();
        } catch (Throwable e) { return "(tidak bisa dibaca: " + e + ")"; }
    }

    private static String describeResource(File root, String tn) {
        String[] p = tn.split("/");
        StringBuilder sb = new StringBuilder("- " + tn + ": ");
        ResourceIndex ri = ResourceIndex.build(root);
        sb.append(ri.has(p[0], p[1]) ? "ADA di indeks resource" : "TIDAK ADA di indeks resource");
        int hits = 0;
        File[] dirs = new File(root, "res").listFiles();
        if (dirs != null) for (File d : dirs) {
            File[] fs = d.listFiles();
            if (fs == null || !d.isDirectory()) continue;
            for (File f : fs) {
                if (hits >= 4 || f.length() > 800000 || !f.getName().endsWith(".xml")) continue;
                try {
                    String t = FileUtil.read(f, 800000);
                    int i = t.indexOf("name=\"" + p[1] + "\"");
                    if (i < 0) i = t.indexOf("@" + p[0] + "/" + p[1]);
                    if (i >= 0) { int s = t.lastIndexOf('\n', i) + 1, e = t.indexOf('\n', i); sb.append("\n    ").append(d.getName()).append('/').append(f.getName()).append(": ")
                        .append(t.substring(s, e < 0 ? t.length() : Math.min(e, s + 200)).trim()); hits++; }
                } catch (Throwable e) { }
            }
        }
        return sb.toString();
    }
}
