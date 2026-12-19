package ai.hybrid;

import java.io.ByteArrayInputStream;
import java.io.File;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.xml.parsers.DocumentBuilderFactory;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Mengubah JSON patch dari AI menjadi PatchPlan (dry-run) dengan penempatan otomatis sesuai konvensi Android
 * dan validasi (XML well-formed, smali dasar, referensi resource, keamanan path). Tidak menulis ke disk.
 * Skema: lihat Prompts.SCHEMA.
 */
public final class PatchPlanner {
    private final File root;
    private final PatchPlan plan = new PatchPlan();
    private final Map<String, String> work = new LinkedHashMap<String, String>(); // relPath -> isi kini
    private final Map<String, String> orig = new HashMap<String, String>();       // relPath -> isi asli (null = baru)
    private final Map<String, StringBuilder> ops = new HashMap<String, StringBuilder>();
    private ResourceIndex ri;

    private PatchPlanner(File root) { this.root = root; }

    public static PatchPlan plan(File root, JSONObject patch) {
        PatchPlanner p = new PatchPlanner(root);
        try { p.run(patch); } catch (Throwable t) { p.plan.errors.add("Patch tidak bisa diproses: " + t); }
        return p.plan;
    }

    private void run(JSONObject patch) throws Exception {
        plan.summary = patch.optString("summary", "");
        JSONArray ch = patch.optJSONArray("changes");
        if (ch == null || ch.length() == 0) { plan.errors.add("Patch tidak berisi 'changes'."); return; }
        if (ch.length() > 40) { plan.errors.add("Terlalu banyak perubahan (maks 40 per patch)."); return; }
        ri = ResourceIndex.build(root);
        for (int i = 0; i < ch.length(); i++) {
            JSONObject c = ch.getJSONObject(i);
            String op = c.optString("op", "");
            String tag = "#" + (i + 1) + " " + op + ": ";
            try {
                if (op.equals("manifest_merge")) manifestMerge(c);
                else if (op.equals("values_merge")) valuesMerge(c);
                else if (op.equals("add_file") || op.equals("create")) addFile(c);
                else if (op.equals("smali_class")) smaliClass(c);
                else if (op.equals("replace")) replace(c);
                else if (op.equals("append")) append(c);
                else plan.errors.add(tag + "op tidak dikenal (hapus file tidak diizinkan).");
            } catch (Exception e) {
                plan.errors.add(tag + e.getMessage());
            }
        }
        for (Map.Entry<String, String> e : work.entrySet()) {
            String rel = e.getKey(), after = e.getValue(), before = orig.get(rel);
            if (after.equals(before)) continue;
            PatchPlan.Change c = new PatchPlan.Change();
            c.relPath = rel; c.file = new File(root, rel); c.before = before == null ? "" : before; c.after = after; c.isNew = before == null;
            c.ops = ops.get(rel) == null ? "" : ops.get(rel).toString();
            plan.changes.add(c);
            validate(rel, after);
        }
        if (plan.changes.isEmpty() && plan.errors.isEmpty()) plan.errors.add("Patch tidak mengubah apa pun.");
    }

    // ---------- path & akses ----------
    private String safe(String rel) throws Exception {
        if (rel == null || rel.trim().length() == 0) throw new Exception("path kosong");
        String r = rel.replace('\\', '/').trim();
        while (r.startsWith("/")) r = r.substring(1);
        if (r.contains("..") || r.startsWith("~")) throw new Exception("path tidak aman: " + rel);
        File f = new File(root, r);
        String rc = root.getCanonicalPath(), fc = f.getCanonicalPath();
        if (!fc.startsWith(rc + File.separator)) throw new Exception("path di luar proyek: " + rel);
        if (r.startsWith("unknown/") || r.startsWith("original/") || r.startsWith("apktool.yml")) throw new Exception("path dilindungi: " + rel);
        return r;
    }

    private String read(String rel) throws Exception {
        if (work.containsKey(rel)) return work.get(rel);
        File f = new File(root, rel);
        String t = f.isFile() ? FileUtil.read(f, 4000000) : null;
        orig.put(rel, t);
        if (t != null) work.put(rel, t);
        return t;
    }

    private void put(String rel, String content, String opName) {
        if (!orig.containsKey(rel)) orig.put(rel, new File(root, rel).isFile() ? "?" : null);
        work.put(rel, content);
        StringBuilder sb = ops.get(rel);
        if (sb == null) { sb = new StringBuilder(); ops.put(rel, sb); }
        if (sb.length() > 0) sb.append(", ");
        sb.append(opName);
    }

    // ---------- ops ----------
    private void addFile(JSONObject c) throws Exception {
        String content = need(c, "content");
        String rel = c.optString("path", "");
        if (rel.length() == 0) {
            String kind = c.optString("kind", ""), name = c.optString("name", "");
            if (name.length() == 0) throw new Exception("butuh 'path' atau 'kind'+'name'");
            rel = placeByKind(kind, name);
        }
        rel = safe(rel);
        String before = read(rel);
        if (before != null && !c.optBoolean("overwrite", false))
            throw new Exception(rel + " sudah ada (pakai op 'replace', atau set overwrite=true)");
        if (before != null) plan.warnings.add(rel + ": ditimpa penuh (overwrite).");
        checkPlacement(rel);
        put(rel, content, "add_file");
    }

    static String placeByKind(String kind, String name) throws Exception {
        String n = name.replaceAll("[^A-Za-z0-9_.\\-]", "_");
        if (kind.equals("layout")) return "res/layout/" + ext(n, ".xml");
        if (kind.equals("menu")) return "res/menu/" + ext(n, ".xml");
        if (kind.equals("drawable")) return "res/drawable/" + ext(n, ".xml");
        if (kind.equals("xml")) return "res/xml/" + ext(n, ".xml");
        if (kind.equals("anim")) return "res/anim/" + ext(n, ".xml");
        if (kind.equals("raw")) return "res/raw/" + n;
        if (kind.equals("asset") || kind.equals("assets") || kind.equals("web")) return "assets/" + name.replace('\\', '/');
        throw new Exception("kind tidak dikenal: " + kind);
    }
    private static String ext(String n, String e) { return n.endsWith(e) ? n : n + e; }

    /** Konvensi: res/<type>/ hanya file XML valid untuk tipe itu; .smali hanya di smali*; dll. */
    private void checkPlacement(String rel) throws Exception {
        if (rel.endsWith(".smali") && !rel.matches("smali(_classes\\d+)?/.+")) throw new Exception(".smali harus di smali*/: " + rel);
        if (rel.startsWith("res/")) {
            String[] seg = rel.split("/");
            if (seg.length != 3) throw new Exception("resource harus res/<tipe>/<file>: " + rel);
            String t = seg[1].indexOf('-') > 0 ? seg[1].substring(0, seg[1].indexOf('-')) : seg[1];
            if (!t.matches("layout|menu|drawable|mipmap|values|xml|anim|animator|raw|color|font|interpolator|transition"))
                throw new Exception("folder resource tidak dikenal: " + seg[1]);
            if (!t.equals("raw") && !seg[2].matches("[a-z0-9_.]+")) throw new Exception("nama resource harus [a-z0-9_.]: " + seg[2]);
        }
        if (rel.equals("AndroidManifest.xml")) throw new Exception("gunakan op 'manifest_merge' untuk manifest");
    }

    private void replace(JSONObject c) throws Exception {
        String rel = safe(c.optString("path", ""));
        String find = need(c, "find"), rep = c.optString("replace", "");
        String t = read(rel);
        if (t == null) throw new Exception(rel + " tidak ada");
        int i = t.indexOf(find);
        if (i < 0) throw new Exception("teks 'find' tidak ditemukan di " + rel);
        if (t.indexOf(find, i + 1) >= 0) throw new Exception("teks 'find' muncul lebih dari sekali di " + rel + " (perpanjang konteksnya)");
        put(rel, t.substring(0, i) + rep + t.substring(i + find.length()), "replace");
    }

    private void append(JSONObject c) throws Exception {
        String rel = safe(c.optString("path", ""));
        String t = read(rel);
        if (t == null) throw new Exception(rel + " tidak ada");
        if (rel.endsWith(".xml")) throw new Exception("append tidak untuk XML; pakai replace/manifest_merge/values_merge");
        put(rel, t + (t.endsWith("\n") ? "" : "\n") + need(c, "content"), "append");
    }

    private void smaliClass(JSONObject c) throws Exception {
        String content = need(c, "content");
        Matcher m = Pattern.compile("^\\.class[^\\n]*?L([^;\\s]+);", Pattern.MULTILINE).matcher(content);
        if (!m.find()) throw new Exception("smali tanpa baris .class");
        String cls = m.group(1);
        String dir = c.optString("dir", "");
        if (dir.length() == 0) dir = smaliDirFor(cls);
        if (!dir.matches("smali(_classes\\d+)?")) throw new Exception("dir smali tidak valid: " + dir);
        String rel = safe(dir + "/" + cls + ".smali");
        for (File d : ProjectScanner.smaliDirs(root))
            if (new File(d, cls + ".smali").isFile() && !d.getName().equals(dir)) throw new Exception("class " + cls + " sudah ada di " + d.getName());
        String before = read(rel);
        if (before != null && !c.optBoolean("overwrite", false)) throw new Exception(rel + " sudah ada");
        put(rel, content, "smali_class");
    }

    /** Dex tujuan: dir yang sudah memuat package yang sama; kalau tidak ada, dex dengan class paling sedikit. */
    static String smaliDirFor(String cls, File root) {
        String pkg = cls.contains("/") ? cls.substring(0, cls.lastIndexOf('/')) : "";
        List<File> dirs = ProjectScanner.smaliDirs(root);
        for (File d : dirs) if (pkg.length() > 0 && new File(d, pkg).isDirectory()) return d.getName();
        File best = null; int bestN = Integer.MAX_VALUE;
        for (File d : dirs) { int n = count(d, 0); if (n < bestN) { bestN = n; best = d; } }
        return best == null ? "smali" : best.getName();
    }
    private String smaliDirFor(String cls) { return smaliDirFor(cls, root); }
    private static int count(File d, int depth) {
        if (depth > 12) return 0;
        File[] fs = d.listFiles(); int n = 0;
        if (fs == null) return 0;
        for (File f : fs) n += f.isDirectory() ? count(f, depth + 1) : 1;
        return n;
    }

    // ---------- manifest merge (tidak pernah menimpa) ----------
    private void manifestMerge(JSONObject c) throws Exception {
        String rel = "AndroidManifest.xml";
        String m = read(rel);
        if (m == null) throw new Exception("AndroidManifest.xml tidak ada di root proyek");
        JSONArray perms = c.optJSONArray("permissions");
        if (perms != null) for (int i = 0; i < perms.length(); i++) {
            String p = perms.getString(i).trim();
            if (!p.matches("[A-Za-z0-9_.]+")) throw new Exception("nama permission tidak valid: " + p);
            if (m.contains("android:name=\"" + p + "\"")) { plan.warnings.add("permission sudah ada: " + p); continue; }
            int at = m.indexOf("<application");
            if (at < 0) throw new Exception("tag <application> tidak ditemukan");
            int ls = m.lastIndexOf('\n', at) + 1;
            m = m.substring(0, ls) + "    <uses-permission android:name=\"" + p + "\"/>\n" + m.substring(ls);
        }
        JSONArray comps = c.optJSONArray("application_children");
        if (comps != null) for (int i = 0; i < comps.length(); i++) {
            String snip = comps.getString(i).trim();
            Matcher nm = Pattern.compile("^<(activity|activity-alias|service|receiver|provider|meta-data|uses-library)\\b[^>]*?android:name=\"([^\"]+)\"").matcher(snip);
            if (!nm.find()) throw new Exception("elemen komponen harus diawali <activity|service|receiver|provider|meta-data|uses-library ... android:name=\"..\"");
            if (m.contains("android:name=\"" + nm.group(2) + "\"")) { plan.warnings.add("komponen sudah ada, dilewati: " + nm.group(2)); continue; }
            int end = m.lastIndexOf("</application>");
            if (end < 0) throw new Exception("tag </application> tidak ditemukan");
            int ls = m.lastIndexOf('\n', end) + 1;
            m = m.substring(0, ls) + "        " + snip + "\n" + m.substring(ls);
        }
        JSONArray top = c.optJSONArray("manifest_children");
        if (top != null) for (int i = 0; i < top.length(); i++) {
            String snip = top.getString(i).trim();
            if (m.contains(snip)) { plan.warnings.add("elemen manifest sudah ada: " + snip); continue; }
            int at = m.indexOf("<application");
            int ls = m.lastIndexOf('\n', at) + 1;
            m = m.substring(0, ls) + "    " + snip + "\n" + m.substring(ls);
        }
        put(rel, m, "manifest_merge");
    }

    // ---------- values merge ----------
    private void valuesMerge(JSONObject c) throws Exception {
        JSONArray es = c.optJSONArray("entries");
        if (es == null || es.length() == 0) throw new Exception("'entries' kosong");
        for (int i = 0; i < es.length(); i++) {
            JSONObject e = es.getJSONObject(i);
            String type = e.optString("type", "string"), name = e.optString("name", "");
            if (!name.matches("[A-Za-z0-9_.]+")) throw new Exception("nama resource tidak valid: " + name);
            String file = c.optString("path", "");
            if (file.length() == 0) file = "res/values/" + valuesFile(type);
            String rel = safe(file);
            if (!rel.matches("res/values[^/]*/[a-z0-9_.]+\\.xml")) throw new Exception("values_merge hanya untuk res/values*/: " + rel);
            String t = read(rel);
            if (t == null) t = "<?xml version=\"1.0\" encoding=\"utf-8\"?>\n<resources>\n</resources>\n";
            if (ri.has(type.equals("string-array") ? "array" : type, name) && !e.has("raw")) {
                plan.warnings.add(type + "/" + name + " sudah ada, dilewati (pakai 'replace' untuk mengubah nilainya)");
                continue;
            }
            String line = e.has("raw") ? e.getString("raw") : "<" + type + " name=\"" + name + "\">" + escapeValue(type, e.optString("value", "")) + "</" + type + ">";
            int end = t.lastIndexOf("</resources>");
            if (end < 0) throw new Exception(rel + " tidak punya </resources>");
            int ls = t.lastIndexOf('\n', end) + 1;
            t = t.substring(0, ls) + "    " + line + "\n" + t.substring(ls);
            ri.add(type.equals("string-array") ? "array" : type, name);
            put(rel, t, "values_merge");
        }
    }
    private static String valuesFile(String type) {
        if (type.equals("string") || type.equals("plurals") || type.equals("string-array")) return "strings.xml";
        if (type.equals("color")) return "colors.xml";
        if (type.equals("dimen")) return "dimens.xml";
        if (type.equals("style")) return "styles.xml";
        if (type.equals("bool")) return "bools.xml";
        if (type.equals("integer")) return "integers.xml";
        return "values.xml";
    }
    private static String escapeValue(String type, String v) {
        v = v.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;");
        if (type.equals("string")) v = v.replace("'", "\\'").replace("\"", "\\\"");
        return v;
    }

    // ---------- validasi akhir ----------
    private void validate(String rel, String content) {
        try {
            if (rel.endsWith(".xml")) {
                DocumentBuilderFactory f = DocumentBuilderFactory.newInstance();
                f.setNamespaceAware(false);
                javax.xml.parsers.DocumentBuilder db = f.newDocumentBuilder();
                db.setErrorHandler(new org.xml.sax.ErrorHandler() {
                    public void warning(org.xml.sax.SAXParseException e) { }
                    public void error(org.xml.sax.SAXParseException e) throws org.xml.sax.SAXException { throw e; }
                    public void fatalError(org.xml.sax.SAXParseException e) throws org.xml.sax.SAXException { throw e; }
                });
                org.w3c.dom.Document d = db.parse(new ByteArrayInputStream(content.getBytes("UTF-8")));
                if (rel.equals("AndroidManifest.xml") && !"manifest".equals(d.getDocumentElement().getTagName()))
                    plan.errors.add(rel + ": root bukan <manifest>");
                if (rel.startsWith("res/") && !rel.startsWith("res/values")) {
                    for (String miss : ri.missingRefs(content)) plan.warnings.add(rel + ": referensi " + miss + " belum ada di proyek (pastikan didefinisikan di patch ini atau tambahkan values_merge)");
                }
            } else if (rel.endsWith(".smali")) validateSmali(rel, content);
        } catch (Throwable t) {
            plan.errors.add(rel + ": validasi gagal - " + t.getMessage());
        }
    }

    private void validateSmali(String rel, String s) {
        Matcher m = Pattern.compile("^\\.class[^\\n]*?L([^;\\s]+);", Pattern.MULTILINE).matcher(s);
        if (!m.find()) { plan.errors.add(rel + ": tidak ada baris .class"); return; }
        if (!rel.endsWith("/" + m.group(1) + ".smali")) plan.errors.add(rel + ": nama class " + m.group(1) + " tidak cocok dengan path");
        if (!Pattern.compile("^\\.super ", Pattern.MULTILINE).matcher(s).find()) plan.errors.add(rel + ": tidak ada .super");
        String[] lines = s.split("\n");
        boolean in = false, hasRegs = false, abs = false; String name = ""; int start = 0;
        for (int i = 0; i < lines.length; i++) {
            String l = lines[i].trim();
            if (l.startsWith(".method ")) {
                if (in) { plan.errors.add(rel + ":" + (i + 1) + " .method di dalam .method (kurang .end method)"); return; }
                in = true; hasRegs = false; abs = l.contains(" abstract ") || l.contains(" native "); name = l; start = i + 1;
            } else if (l.startsWith(".end method")) {
                if (!in) { plan.errors.add(rel + ":" + (i + 1) + " .end method tanpa .method"); return; }
                if (!abs && !hasRegs) plan.errors.add(rel + ":" + start + " method tanpa .locals/.registers: " + name);
                in = false;
            } else if (in && (l.startsWith(".locals") || l.startsWith(".registers"))) hasRegs = true;
        }
        if (in) plan.errors.add(rel + ": .method terakhir tidak ditutup (.end method)");
        // label yang dirujuk harus ada
        Set<String> defs = new HashSet<String>(), refs = new HashSet<String>();
        Matcher d = Pattern.compile("^\\s*(:[A-Za-z0-9_]+)\\s*$", Pattern.MULTILINE).matcher(s);
        while (d.find()) defs.add(d.group(1));
        Matcher r = Pattern.compile("\\b(?:goto(?:/16|/32)?|if-[a-z]+)\\b[^\\n]*?(:[A-Za-z0-9_]+)\\s*$", Pattern.MULTILINE).matcher(s);
        while (r.find()) refs.add(r.group(1));
        for (String x : refs) if (!defs.contains(x)) plan.errors.add(rel + ": label " + x + " dirujuk tapi tidak didefinisikan");
    }

    private static String need(JSONObject c, String k) throws Exception {
        if (!c.has(k)) throw new Exception("field '" + k + "' wajib ada");
        return c.getString(k);
    }
}
