package ai.hybrid;

import java.net.URLEncoder;
import java.util.*;
import org.json.JSONArray;
import org.json.JSONObject;

/** Mengambil daftar model langsung dari API provider ("Sinkronkan API") sehingga pengguna tinggal memilih. */
public final class ModelCatalog {
    public static final class Model {
        public String id, name, desc; public long ctx; public boolean chat = true;
        public String ctxLabel() {
            if (ctx <= 0) return "";
            if (ctx >= 1000000) return (ctx / 1000000) + "M ctx";
            return (ctx / 1000) + "K ctx";
        }
    }

    private ModelCatalog() {}

    private static String base(String b) {
        b = b.trim();
        while (b.endsWith("/")) b = b.substring(0, b.length() - 1);
        return b;
    }

    public static List<Model> fetch(int type, String baseUrl, String key, int timeoutSec) throws Exception {
        String base = base(baseUrl);
        List<Model> out = new ArrayList<Model>();
        if (type == Providers.T_GEMINI) {
            String token = "";
            for (int page = 0; page < 10; page++) {
                String url = base + "/v1beta/models?pageSize=1000&key=" + URLEncoder.encode(key, "UTF-8")
                    + (token.length() > 0 ? "&pageToken=" + URLEncoder.encode(token, "UTF-8") : "");
                JSONObject j = new JSONObject(Http.get(url, new String[][] {}, timeoutSec));
                out.addAll(parseGemini(j));
                token = j.optString("nextPageToken", "");
                if (token.length() == 0) break;
            }
        } else if (type == Providers.T_ANTHROPIC) {
            String url = base + (base.endsWith("/v1") ? "/models" : "/v1/models") + "?limit=1000";
            out.addAll(parseData(new JSONObject(Http.get(url, new String[][] {{"x-api-key", key}, {"anthropic-version", "2023-06-01"}}, timeoutSec))));
        } else {
            String[][] h = key != null && key.length() > 0 ? new String[][] {{"Authorization", "Bearer " + key}} : new String[][] {};
            out.addAll(parseData(new JSONObject(Http.get(base + "/models", h, timeoutSec))));
        }
        Collections.sort(out, new Comparator<Model>() {
            public int compare(Model a, Model b) { return b.id.compareTo(a.id); } // id terbaru (versi lebih besar) di atas
        });
        return out;
    }

    /** Format OpenAI-compatible, Anthropic, OpenRouter, Ollama: {"data":[{id,...}]}. */
    static List<Model> parseData(JSONObject j) throws Exception {
        List<Model> out = new ArrayList<Model>();
        JSONArray a = j.optJSONArray("data");
        if (a == null) a = j.optJSONArray("models");
        if (a == null) throw new Exception("Format daftar model tidak dikenali");
        for (int i = 0; i < a.length(); i++) {
            JSONObject o = a.optJSONObject(i);
            if (o == null) continue;
            Model m = new Model();
            m.id = o.optString("id", o.optString("name", ""));
            if (m.id.length() == 0) continue;
            m.name = o.optString("display_name", o.optString("name", m.id));
            m.desc = o.optString("description", "");
            m.ctx = o.optLong("context_length", o.optLong("context_window", 0));
            out.add(m);
        }
        return out;
    }

    static List<Model> parseGemini(JSONObject j) {
        List<Model> out = new ArrayList<Model>();
        JSONArray a = j.optJSONArray("models");
        if (a == null) return out;
        for (int i = 0; i < a.length(); i++) {
            JSONObject o = a.optJSONObject(i);
            if (o == null) continue;
            Model m = new Model();
            m.id = o.optString("name", "").replaceFirst("^models/", "");
            if (m.id.length() == 0) continue;
            m.name = o.optString("displayName", m.id);
            m.desc = o.optString("description", "");
            m.ctx = o.optLong("inputTokenLimit", 0);
            JSONArray meth = o.optJSONArray("supportedGenerationMethods");
            m.chat = false;
            if (meth != null) for (int k = 0; k < meth.length(); k++) if ("generateContent".equals(meth.optString(k))) m.chat = true;
            out.add(m);
        }
        return out;
    }

    /** Hanya model yang bisa dipakai chat (Gemini: generateContent). */
    public static List<Model> chatModels(List<Model> all) {
        List<Model> l = new ArrayList<Model>();
        for (Model m : all) if (m.chat) l.add(m);
        return l;
    }

    /** Filter pencarian (semua kata harus cocok di id/nama) + filter keluarga (prefix id). */
    public static List<Model> filter(List<Model> all, String query, String family) {
        List<Model> l = new ArrayList<Model>();
        String[] terms = query.trim().toLowerCase().split("\\s+");
        for (Model m : all) {
            String hay = (m.id + " " + m.name).toLowerCase();
            boolean ok = family.length() == 0 || m.id.toLowerCase().startsWith(family);
            for (String t : terms) if (t.length() > 0 && !hay.contains(t)) ok = false;
            if (ok) l.add(m);
        }
        return l;
    }

    /** Keluarga model untuk chip filter, mis. gemini-3.5, gpt-4o, claude-sonnet. Urut dari yang terbanyak. */
    public static List<String> families(List<Model> all, int max) {
        final Map<String, Integer> c = new HashMap<String, Integer>();
        for (Model m : all) {
            String[] p = m.id.toLowerCase().split("[-/:]");
            String f = p.length >= 2 ? p[0] + "-" + p[1] : p[0];
            if (p.length >= 3 && m.id.contains("/")) f = p[0] + "/" + p[1];
            Integer v = c.get(f);
            c.put(f, v == null ? 1 : v + 1);
        }
        List<String> keys = new ArrayList<String>(c.keySet());
        Collections.sort(keys, new Comparator<String>() { public int compare(String a, String b) { return c.get(b) - c.get(a); }});
        return keys.size() > max ? keys.subList(0, max) : keys;
    }

    public static boolean contains(List<Model> all, String id) {
        for (Model m : all) if (m.id.equals(id)) return true;
        return false;
    }

    // ---- cache sederhana (JSON) ----
    public static String toJson(List<Model> l) throws Exception {
        JSONArray a = new JSONArray();
        for (Model m : l) a.put(new JSONObject().put("id", m.id).put("name", m.name).put("desc", m.desc).put("ctx", m.ctx).put("chat", m.chat));
        return a.toString();
    }

    public static List<Model> fromJson(String s) {
        List<Model> l = new ArrayList<Model>();
        try {
            JSONArray a = new JSONArray(s);
            for (int i = 0; i < a.length(); i++) {
                JSONObject o = a.getJSONObject(i);
                Model m = new Model(); m.id = o.getString("id"); m.name = o.optString("name", m.id); m.desc = o.optString("desc", "");
                m.ctx = o.optLong("ctx", 0); m.chat = o.optBoolean("chat", true); l.add(m);
            }
        } catch (Throwable t) { }
        return l;
    }
}
