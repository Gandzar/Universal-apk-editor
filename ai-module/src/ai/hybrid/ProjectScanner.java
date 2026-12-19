package ai.hybrid;

import java.io.File;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Memindai folder proyek APK (hasil decode APK Editor/apktool) menjadi ringkasan teks ringkas untuk AI. */
public final class ProjectScanner {
    private ProjectScanner() {}

    /** Cari root proyek: folder yang memuat AndroidManifest.xml (root itu sendiri atau satu tingkat di bawah). */
    public static File findRoot(File start) {
        if (start == null) return null;
        File f = start.isFile() ? start.getParentFile() : start;
        for (int up = 0; up < 6 && f != null; up++) {
            if (new File(f, "AndroidManifest.xml").isFile()) return f;
            f = f.getParentFile();
        }
        File[] kids = start.isDirectory() ? start.listFiles() : null;
        if (kids != null) for (File k : kids) if (k.isDirectory() && new File(k, "AndroidManifest.xml").isFile()) return k;
        return null;
    }

    public static List<File> smaliDirs(File root) {
        List<File> out = new ArrayList<File>();
        File[] fs = root.listFiles();
        if (fs == null) return out;
        Arrays.sort(fs);
        for (File f : fs) if (f.isDirectory() && f.getName().matches("smali(_classes\\d+)?")) out.add(f);
        return out;
    }

    public static String scan(File root) {
        StringBuilder sb = new StringBuilder();
        try {
            sb.append("ROOT: ").append(root.getAbsolutePath()).append('\n');
            File mf = new File(root, "AndroidManifest.xml");
            String m = mf.isFile() ? FileUtil.read(mf, 400000) : "";
            sb.append("PACKAGE: ").append(first(m, "package=\"([^\"]+)\"")).append('\n');
            sb.append("APPLICATION: ").append(first(m, "<application[^>]*android:name=\"([^\"]+)\"")).append('\n');
            sb.append("PERMISSIONS: ").append(all(m, "<uses-permission[^>]*android:name=\"([^\"]+)\"", 60)).append('\n');
            sb.append("ACTIVITIES: ").append(all(m, "<activity[^>]*android:name=\"([^\"]+)\"", 80)).append('\n');
            sb.append("SERVICES: ").append(all(m, "<service[^>]*android:name=\"([^\"]+)\"", 30)).append('\n');
            sb.append("RECEIVERS: ").append(all(m, "<receiver[^>]*android:name=\"([^\"]+)\"", 30)).append('\n');
            sb.append("PROVIDERS: ").append(all(m, "<provider[^>]*android:name=\"([^\"]+)\"", 20)).append('\n');

            for (File d : smaliDirs(root)) {
                Map<String, Integer> pk = new TreeMap<String, Integer>();
                int[] n = {0};
                countSmali(d, d, pk, n, 0);
                List<Map.Entry<String, Integer>> es = new ArrayList<Map.Entry<String, Integer>>(pk.entrySet());
                Collections.sort(es, new Comparator<Map.Entry<String, Integer>>() {
                    public int compare(Map.Entry<String, Integer> a, Map.Entry<String, Integer> b) { return b.getValue() - a.getValue(); }});
                sb.append("SMALI ").append(d.getName()).append(": ").append(n[0]).append(" file; paket teratas: ");
                for (int i = 0; i < es.size() && i < 12; i++) sb.append(es.get(i).getKey()).append('(').append(es.get(i).getValue()).append(") ");
                sb.append('\n');
            }

            File res = new File(root, "res");
            File[] rd = res.listFiles();
            if (rd != null) {
                Arrays.sort(rd);
                for (File d : rd) {
                    if (!d.isDirectory()) continue;
                    String[] names = d.list();
                    if (names == null) continue;
                    Arrays.sort(names);
                    sb.append("RES ").append(d.getName()).append(" (").append(names.length).append("): ");
                    boolean detail = d.getName().startsWith("layout") || d.getName().startsWith("values") || d.getName().startsWith("menu") || d.getName().startsWith("xml");
                    for (int i = 0; i < names.length && i < (detail ? 70 : 0); i++) sb.append(names[i]).append(' ');
                    sb.append('\n');
                }
            }
            ResourceIndex ri = ResourceIndex.build(root);
            sb.append("RESOURCE NAMES (dari values/): ").append(ri.summary()).append('\n');

            listDir(sb, new File(root, "assets"), "ASSETS", 60);
            File lib = new File(root, "lib");
            File[] abis = lib.listFiles();
            if (abis != null) for (File a : abis) { sb.append("NATIVE lib/").append(a.getName()).append(": "); String[] so = a.list();
                if (so != null) for (String s : so) sb.append(s).append(' '); sb.append('\n'); }
        } catch (Throwable t) {
            sb.append("(pemindaian sebagian gagal: ").append(t).append(")\n");
        }
        return sb.length() > 16000 ? sb.substring(0, 16000) + "\n...[dipotong]" : sb.toString();
    }

    private static void listDir(StringBuilder sb, File d, String label, int max) {
        File[] fs = d.listFiles();
        if (fs == null) return;
        Arrays.sort(fs);
        sb.append(label).append(": ");
        for (int i = 0; i < fs.length && i < max; i++) sb.append(fs[i].getName()).append(fs[i].isDirectory() ? "/" : "").append(' ');
        sb.append('\n');
    }

    private static void countSmali(File base, File d, Map<String, Integer> pk, int[] n, int depth) {
        File[] fs = d.listFiles();
        if (fs == null) return;
        for (File f : fs) {
            if (f.isDirectory()) { countSmali(base, f, pk, n, depth + 1); continue; }
            if (!f.getName().endsWith(".smali")) continue;
            n[0]++;
            String rel = d.getAbsolutePath().substring(base.getAbsolutePath().length());
            String[] seg = rel.split("[/\\\\]");
            StringBuilder key = new StringBuilder();
            int c = 0;
            for (String s : seg) { if (s.length() == 0) continue; if (c++ >= 3) break; if (key.length() > 0) key.append('.'); key.append(s); }
            String k = key.length() == 0 ? "(root)" : key.toString();
            Integer v = pk.get(k);
            pk.put(k, v == null ? 1 : v + 1);
        }
    }

    static String first(String s, String re) { Matcher m = Pattern.compile(re).matcher(s); return m.find() ? m.group(1) : "?"; }

    static String all(String s, String re, int max) {
        Matcher m = Pattern.compile(re).matcher(s);
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (m.find() && i++ < max) sb.append(m.group(1)).append(' ');
        return sb.length() == 0 ? "-" : sb.toString().trim();
    }
}
