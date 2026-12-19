package ai.hybrid;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Mesin AI terpadu. Tidak pernah melempar exception ke pemanggil: bila AI mati,
 * offline, belum dikonfigurasi, atau semua API gagal, hasilnya AiResult.offline()
 * sehingga aplikasi tetap berjalan di Mode Manual.
 * Panggil dari thread latar belakang (lihat Bg).
 */
public final class AICoreEngine {
    private AICoreEngine() {}

    public static boolean online(Context c) {
        try {
            ConnectivityManager cm = (ConnectivityManager) c.getSystemService(Context.CONNECTIVITY_SERVICE);
            NetworkInfo ni = cm.getActiveNetworkInfo();
            return ni != null && ni.isConnected();
        } catch (Throwable t) { return true; }
    }

    /** Satu putaran chat dengan failover primary -> backup -> offline manual. */
    public static AiResult chat(Context c, List<Msg> history, boolean useTools) {
        return chat(c, history, useTools, "", 0);
    }

    /** extraSystem ditambahkan ke system prompt; maxTokens>0 menimpa batas token (patch besar butuh lebih banyak). */
    public static AiResult chat(Context c, List<Msg> history, boolean useTools, String extraSystem, int maxTokens) {
        try {
            if (!ModeManager.aiActive(c)) return AiResult.offline("AI nonaktif (Mode Manual atau Master OFF).");
            if (!online(c)) return AiResult.offline("Tidak ada koneksi internet. Tetap di Mode Manual.");
            List<Msg> msgs = new ArrayList<Msg>(history);
            String extra = (extraSystem == null ? "" : extraSystem) + (useTools ? "\n\n" + ToolRegistry.systemHint() : "");
            String lastErr = "";
            String[] slots = {"primary", "backup"};
            for (String slot : slots) {
                ApiConfig cfg = ApiConfig.load(c, slot);
                if (!cfg.isConfigured()) { lastErr += slot + ": belum dikonfigurasi. "; continue; }
                if (maxTokens > 0) cfg.maxTokens = Math.max(cfg.maxTokens, maxTokens);
                try {
                    String out = loop(cfg, msgs, extra, useTools);
                    return AiResult.ok(out, slot + " / " + cfg.providerId + " / " + cfg.model);
                } catch (Throwable t) {
                    lastErr += slot + ": " + t.getMessage() + ". ";
                    DebugLog.log(c, "API " + slot + " gagal: " + t);
                }
            }
            return AiResult.offline("Semua API gagal/tidak terkonfigurasi. " + lastErr);
        } catch (Throwable t) {
            return AiResult.offline("Kesalahan internal AI: " + t);
        }
    }

    private static String loop(ApiConfig cfg, List<Msg> base, String extra, boolean useTools) throws Exception {
        List<Msg> msgs = new ArrayList<Msg>(base);
        String reply = "";
        int rounds = useTools ? 4 : 1;
        for (int i = 0; i < rounds; i++) {
            reply = call(cfg, msgs, extra);
            String res = useTools ? ToolRegistry.tryRun(reply) : null;
            if (res == null) return reply;
            msgs.add(new Msg("assistant", reply));
            msgs.add(new Msg("user", "TOOL_RESULT: " + res));
        }
        return reply;
    }

    static String call(ApiConfig cfg, List<Msg> msgs, String extra) throws Exception {
        Providers.P p = Providers.byId(cfg.providerId);
        String sys = (cfg.systemPrompt == null ? "" : cfg.systemPrompt) + (extra.length() > 0 ? "\n\n" + extra : "");
        String base = cfg.baseUrl.trim();
        while (base.endsWith("/")) base = base.substring(0, base.length() - 1);
        String url;
        JSONObject body = new JSONObject();
        String[][] headers;
        if (p.type == Providers.T_ANTHROPIC) {
            url = base + (base.endsWith("/v1") ? "/messages" : "/v1/messages");
            body.put("model", cfg.model);
            body.put("max_tokens", cfg.maxTokens);
            body.put("temperature", cfg.temperature);
            if (sys.length() > 0) body.put("system", sys);
            JSONArray arr = new JSONArray();
            for (Msg m : msgs) arr.put(new JSONObject().put("role", m.role).put("content", m.content));
            body.put("messages", arr);
            headers = new String[][] {{"x-api-key", cfg.apiKey}, {"anthropic-version", "2023-06-01"}};
        } else if (p.type == Providers.T_GEMINI) {
            url = base + "/v1beta/models/" + cfg.model + ":generateContent?key=" + URLEncoder.encode(cfg.apiKey, "UTF-8");
            JSONArray arr = new JSONArray();
            for (Msg m : msgs) {
                JSONObject part = new JSONObject().put("text", m.content);
                arr.put(new JSONObject().put("role", m.role.equals("assistant") ? "model" : "user")
                        .put("parts", new JSONArray().put(part)));
            }
            body.put("contents", arr);
            if (sys.length() > 0) body.put("systemInstruction", new JSONObject()
                    .put("parts", new JSONArray().put(new JSONObject().put("text", sys))));
            body.put("generationConfig", new JSONObject().put("temperature", cfg.temperature)
                    .put("maxOutputTokens", cfg.maxTokens));
            headers = new String[][] {};
        } else {
            url = base + "/chat/completions";
            body.put("model", cfg.model);
            body.put("temperature", cfg.temperature);
            body.put("max_tokens", cfg.maxTokens);
            JSONArray arr = new JSONArray();
            if (sys.length() > 0) arr.put(new JSONObject().put("role", "system").put("content", sys));
            for (Msg m : msgs) arr.put(new JSONObject().put("role", m.role).put("content", m.content));
            body.put("messages", arr);
            headers = cfg.apiKey != null && cfg.apiKey.length() > 0
                ? new String[][] {{"Authorization", "Bearer " + cfg.apiKey}} : new String[][] {};
        }
        String resp = Http.post(url, body.toString(), headers, cfg.timeoutSec);
        JSONObject j = new JSONObject(resp);
        if (p.type == Providers.T_ANTHROPIC) {
            JSONArray ct = j.getJSONArray("content");
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < ct.length(); i++) {
                JSONObject b = ct.getJSONObject(i);
                if ("text".equals(b.optString("type"))) sb.append(b.optString("text"));
            }
            return sb.toString();
        } else if (p.type == Providers.T_GEMINI) {
            JSONArray parts = j.getJSONArray("candidates").getJSONObject(0)
                    .getJSONObject("content").getJSONArray("parts");
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < parts.length(); i++) sb.append(parts.getJSONObject(i).optString("text"));
            return sb.toString();
        }
        return j.getJSONArray("choices").getJSONObject(0).getJSONObject("message").getString("content");
    }

    /** Tes koneksi langsung dengan konfigurasi yang diberikan (tidak bergantung Master/Mode; hanya dipanggil dari tombol Tes). */
    public static String testRaw(ApiConfig cfg) throws Exception {
        List<Msg> l = new ArrayList<Msg>();
        l.add(new Msg("user", "Balas hanya dengan kata: OK"));
        String r = call(cfg, l, "").trim();
        return r.length() > 40 ? r.substring(0, 40) : r;
    }

    /** Ambil blok kode pertama dari balasan (```...```), atau seluruh balasan bila tak ada. */
    public static String extractCode(String reply) {
        int a = reply.indexOf("```");
        if (a < 0) return reply.trim();
        int nl = reply.indexOf('\n', a);
        if (nl < 0) return reply.trim();
        int b = reply.indexOf("```", nl);
        if (b < 0) return reply.substring(nl + 1).trim();
        return reply.substring(nl + 1, b);
    }
}
