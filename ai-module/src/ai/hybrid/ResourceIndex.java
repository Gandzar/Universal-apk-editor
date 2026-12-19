package ai.hybrid;

import java.io.File;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Indeks nama resource (type/name) dari res/values*, public.xml, ids, dan file res/<type>/. Dipakai cek konflik/referensi. */
public final class ResourceIndex {
    private final Map<String, Set<String>> byType = new TreeMap<String, Set<String>>();

    public static ResourceIndex build(File root) {
        ResourceIndex ri = new ResourceIndex();
        File res = new File(root, "res");
        File[] dirs = res.listFiles();
        if (dirs == null) return ri;
        Pattern tag = Pattern.compile("<(string|color|dimen|style|bool|integer|attr|array|string-array|integer-array|plurals|declare-styleable|drawable)\\s+[^>]*?name=\"([^\"]+)\"");
        Pattern item = Pattern.compile("<item\\s+[^>]*?type=\"(\\w+)\"[^>]*?name=\"([^\"]+)\"");
        Pattern pub = Pattern.compile("<public\\s+[^>]*?type=\"(\\w+)\"[^>]*?name=\"([^\"]+)\"");
        Pattern newId = Pattern.compile("@\\+id/([A-Za-z0-9_.]+)");
        for (File d : dirs) {
            if (!d.isDirectory()) continue;
            String dn = d.getName();
            String type = dn.indexOf('-') > 0 ? dn.substring(0, dn.indexOf('-')) : dn;
            File[] fs = d.listFiles();
            if (fs == null) continue;
            for (File f : fs) {
                String n = f.getName();
                if (type.equals("values")) {
                    if (!n.endsWith(".xml") || f.length() > 3000000) continue;
                    try {
                        String t = FileUtil.read(f, 3000000);
                        for (Pattern p : new Pattern[] {tag, item, pub}) {
                            Matcher m = p.matcher(t);
                            while (m.find()) ri.add(m.group(1).replace("string-array", "array").replace("integer-array", "array"), m.group(2));
                        }
                    } catch (Throwable e) { }
                } else {
                    int dot = n.indexOf('.');
                    ri.add(type, dot > 0 ? n.substring(0, dot) : n);
                    if (type.equals("layout") && n.endsWith(".xml") && f.length() < 400000) {
                        try { Matcher m = newId.matcher(FileUtil.read(f, 400000)); while (m.find()) ri.add("id", m.group(1)); } catch (Throwable e) { }
                    }
                }
            }
        }
        return ri;
    }

    public void add(String type, String name) {
        Set<String> s = byType.get(type);
        if (s == null) { s = new TreeSet<String>(); byType.put(type, s); }
        s.add(name.replace('.', '_'));
    }

    public boolean has(String type, String name) {
        Set<String> s = byType.get(type);
        return s != null && s.contains(name.replace('.', '_'));
    }

    public String summary() {
        StringBuilder sb = new StringBuilder();
        for (Map.Entry<String, Set<String>> e : byType.entrySet()) sb.append(e.getKey()).append('=').append(e.getValue().size()).append(' ');
        return sb.toString().trim();
    }

    /** Referensi @type/name di konten XML yang tidak ada di indeks (kecuali yang didefinisikan sendiri via @+id). */
    public List<String> missingRefs(String xml) {
        List<String> out = new ArrayList<String>();
        Set<String> local = new HashSet<String>();
        Matcher d = Pattern.compile("@\\+id/([A-Za-z0-9_.]+)").matcher(xml);
        while (d.find()) local.add(d.group(1));
        Matcher m = Pattern.compile("@(string|color|dimen|style|bool|integer|drawable|layout|id|mipmap|menu|anim|array)/([A-Za-z0-9_.]+)").matcher(xml);
        Set<String> seen = new HashSet<String>();
        while (m.find()) {
            String t = m.group(1), n = m.group(2);
            if (!seen.add(t + "/" + n)) continue;
            if (t.equals("id") && local.contains(n)) continue;
            if (!has(t, n) && !(t.equals("mipmap") && has("drawable", n))) out.add("@" + t + "/" + n);
        }
        return out;
    }
}
