package ai.hybrid;

import java.io.File;
import java.lang.reflect.Method;
import java.util.LinkedHashMap;
import java.util.Map;
import org.json.JSONObject;

/** Protokol tool agnostik-provider: model membalas satu baris `TOOL:{"name":"..","args":{..}}`. */
public final class ToolRegistry {
    private static final Map<String, Object[]> TOOLS = new LinkedHashMap<String, Object[]>();
    private static boolean inited;

    private ToolRegistry() {}

    public static synchronized void register(Object o) {
        for (Method m : o.getClass().getDeclaredMethods()) {
            AiTool a = m.getAnnotation(AiTool.class);
            if (a != null) TOOLS.put(a.name(), new Object[] {o, m, a.description()});
        }
    }

    private static synchronized void init() {
        if (inited) return;
        inited = true;
        register(new Builtin());
    }

    public static String systemHint() {
        init();
        StringBuilder sb = new StringBuilder("Tool yang tersedia (hanya baca). Untuk memakai, balas HANYA satu baris: " +
            "TOOL:{\"name\":\"<nama>\",\"args\":{...}}\nDaftar:\n");
        for (Map.Entry<String, Object[]> e : TOOLS.entrySet())
            sb.append("- ").append(e.getKey()).append(": ").append(e.getValue()[2]).append('\n');
        return sb.toString();
    }

    /** Jika balasan berupa pemanggilan tool, jalankan dan kembalikan hasilnya; selain itu null. */
    public static String tryRun(String reply) {
        init();
        try {
            String t = reply.trim();
            if (!t.startsWith("TOOL:")) return null;
            JSONObject j = new JSONObject(t.substring(5).trim());
            Object[] tool = TOOLS.get(j.getString("name"));
            if (tool == null) return "tool tidak dikenal";
            Object r = ((Method) tool[1]).invoke(tool[0], j.optJSONObject("args") == null ? new JSONObject() : j.optJSONObject("args"));
            String s = String.valueOf(r);
            return s.length() > 6000 ? s.substring(0, 6000) + "...[dipotong]" : s;
        } catch (Throwable e) {
            return "error tool: " + e;
        }
    }

    public static final class Builtin {
        @AiTool(name = "list_dir", description = "args {path}: daftar isi folder")
        public String listDir(JSONObject a) {
            File[] fs = new File(a.optString("path", "/sdcard")).listFiles();
            if (fs == null) return "tidak bisa dibaca";
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < fs.length && i < 200; i++) sb.append(fs[i].isDirectory() ? "[D] " : "[F] ").append(fs[i].getName()).append('\n');
            return sb.toString();
        }

        @AiTool(name = "scan_project", description = "args {root}: ringkasan proyek (package, komponen manifest, smali dirs, res, assets, lib)")
        public String scanProject(JSONObject a) {
            File r = ProjectScanner.findRoot(new File(a.optString("root", "")));
            return r == null ? "root proyek tidak ditemukan (butuh AndroidManifest.xml)" : ProjectScanner.scan(r);
        }
        @AiTool(name = "read_lines", description = "args {path, from, to}: baca baris from..to (bernomor) dari file teks")
        public String readLines(JSONObject a) throws Exception {
            String t = FileUtil.read(new File(a.getString("path")), 1000000);
            String[] ls = t.split("\n", -1);
            int f = Math.max(1, a.optInt("from", 1)), e = Math.min(ls.length, a.optInt("to", f + 80));
            StringBuilder sb = new StringBuilder();
            for (int i = f; i <= e && i - f < 300; i++) sb.append(i).append("| ").append(ls[i - 1]).append('\n');
            return sb.toString();
        }
        @AiTool(name = "grep", description = "args {root, pattern, ext?}: cari teks (literal, tidak case-sensitive) di file teks proyek; maks 40 hasil")
        public String grep(JSONObject a) throws Exception {
            StringBuilder sb = new StringBuilder();
            grepDir(new File(a.getString("root")), a.getString("pattern").toLowerCase(), a.optString("ext", ""), sb, new int[] {0}, 0);
            return sb.length() == 0 ? "tidak ada hasil" : sb.toString();
        }
        private void grepDir(File d, String pat, String ext, StringBuilder sb, int[] n, int depth) throws Exception {
            File[] fs = d.listFiles();
            if (fs == null || depth > 12 || n[0] >= 40) return;
            for (File f : fs) {
                if (n[0] >= 40) return;
                if (f.isDirectory()) { grepDir(f, pat, ext, sb, n, depth + 1); continue; }
                String nm = f.getName();
                if (f.length() > 600000 || !(nm.endsWith(".xml") || nm.endsWith(".smali") || nm.endsWith(".json") || nm.endsWith(".txt") || nm.endsWith(".html") || nm.endsWith(".js") || nm.endsWith(".properties"))) continue;
                if (ext.length() > 0 && !nm.endsWith(ext)) continue;
                String[] ls = FileUtil.read(f, 600000).split("\n", -1);
                for (int i = 0; i < ls.length && n[0] < 40; i++)
                    if (ls[i].toLowerCase().contains(pat)) { sb.append(f.getAbsolutePath()).append(':').append(i + 1).append(": ").append(ls[i].trim().length() > 160 ? ls[i].trim().substring(0, 160) : ls[i].trim()).append('\n'); n[0]++; }
            }
        }
        @AiTool(name = "sqlite_schema", description = "args {path}: skema tabel SQLite (read-only) + jumlah baris")
        public String sqliteSchema(JSONObject a) {
            android.database.sqlite.SQLiteDatabase db = null;
            try {
                db = android.database.sqlite.SQLiteDatabase.openDatabase(a.getString("path"), null, android.database.sqlite.SQLiteDatabase.OPEN_READONLY);
                android.database.Cursor c = db.rawQuery("SELECT name, sql FROM sqlite_master WHERE sql NOT NULL", null);
                StringBuilder sb = new StringBuilder();
                while (c.moveToNext()) sb.append(c.getString(1)).append(";\n");
                c.close();
                return sb.toString();
            } catch (Throwable e) { return "bukan SQLite / tidak bisa dibuka: " + e.getMessage(); }
            finally { if (db != null) db.close(); }
        }
        @AiTool(name = "so_strings", description = "args {path, min?}: header ELF + string yang terbaca dari library native .so (maks 150)")
        public String soStrings(JSONObject a) throws Exception {
            java.io.InputStream in = new java.io.FileInputStream(a.getString("path"));
            try {
                java.io.ByteArrayOutputStream o = new java.io.ByteArrayOutputStream();
                byte[] b = new byte[8192]; int n;
                while ((n = in.read(b)) > 0 && o.size() < 3000000) o.write(b, 0, n);
                byte[] d = o.toByteArray();
                StringBuilder sb = new StringBuilder();
                boolean elf = d.length > 4 && d[0] == 0x7f && d[1] == 'E' && d[2] == 'L' && d[3] == 'F';
                sb.append(elf ? "ELF " + (d[4] == 2 ? "64-bit" : "32-bit") + "\n" : "bukan ELF\n");
                int min = Math.max(4, a.optInt("min", 6)), found = 0; StringBuilder cur = new StringBuilder();
                for (int i = 0; i <= d.length && found < 150; i++) {
                    int ch = i < d.length ? d[i] & 0xff : 0;
                    if (ch >= 32 && ch < 127) cur.append((char) ch);
                    else { if (cur.length() >= min) { sb.append(cur).append('\n'); found++; } cur.setLength(0); }
                }
                return sb.toString();
            } finally { in.close(); }
        }
        @AiTool(name = "read_file", description = "args {path}: baca file teks (maks 20KB)")
        public String readFile(JSONObject a) throws Exception {
            return FileUtil.read(new File(a.getString("path")), 20000);
        }
    }
}
