package ai.hybrid;

import android.content.Context;
import android.content.SharedPreferences;

/** Konfigurasi satu slot API ("primary" atau "backup"). API key disimpan terenkripsi. */
public final class ApiConfig {
    public String slot, providerId, baseUrl, model, apiKey, systemPrompt;
    public float temperature = 0.3f;
    public int maxTokens = 2048, timeoutSec = 60;

    public static ApiConfig load(Context c, String slot) {
        SharedPreferences sp = c.getApplicationContext().getSharedPreferences("ai_hybrid_api_" + slot, Context.MODE_PRIVATE);
        ApiConfig a = new ApiConfig();
        a.slot = slot;
        a.providerId = sp.getString("provider", slot.equals("primary") ? "anthropic" : "openai");
        Providers.P p = Providers.byId(a.providerId);
        a.baseUrl = sp.getString("base", p.baseUrl);
        a.model = sp.getString("model", p.model);
        a.apiKey = SecureStore.decrypt(c, sp.getString("key", ""));
        a.systemPrompt = sp.getString("system",
            "Kamu adalah asisten pemrograman Android/APK yang ringkas dan akurat. Jawab dalam bahasa pengguna.");
        a.temperature = sp.getFloat("temp", 0.3f);
        a.maxTokens = sp.getInt("maxtok", 2048);
        a.timeoutSec = sp.getInt("timeout", 60);
        return a;
    }

    /** Bersihkan key hasil tempel: spasi/enter/zero-width, tanda kutip, awalan "Bearer " atau "key=". */
    public static String cleanKey(String k) {
        if (k == null) return "";
        k = k.replaceAll("[\\s\\u200B\\u200C\\u200D\\uFEFF\\u00A0]", "");
        k = k.replaceAll("^[\"'`]+|[\"'`]+$", "");
        if (k.regionMatches(true, 0, "Bearer", 0, 6)) k = k.substring(6);
        if (k.regionMatches(true, 0, "key=", 0, 4)) k = k.substring(4);
        if (k.regionMatches(true, 0, "x-api-key:", 0, 10)) k = k.substring(10);
        return k;
    }

    /** Base URL: trim, buang garis miring akhir, tambahkan skema bila lupa (http untuk alamat lokal, selain itu https). */
    public static String cleanBase(String b) {
        if (b == null) return "";
        b = b.trim();
        while (b.endsWith("/")) b = b.substring(0, b.length() - 1);
        if (b.length() > 0 && !b.matches("(?i)^https?://.*")) {
            boolean local = b.startsWith("127.") || b.startsWith("localhost") || b.startsWith("192.168.") || b.startsWith("10.") || b.startsWith("172.");
            b = (local ? "http://" : "https://") + b;
        }
        return b;
    }

    public void save(Context c) {
        apiKey = cleanKey(apiKey);
        baseUrl = cleanBase(baseUrl);
        if (model != null) model = model.trim();
        SharedPreferences.Editor e = c.getApplicationContext()
            .getSharedPreferences("ai_hybrid_api_" + slot, Context.MODE_PRIVATE).edit();
        e.putString("provider", providerId).putString("base", baseUrl).putString("model", model)
         .putString("key", SecureStore.encrypt(c, apiKey)).putString("system", systemPrompt)
         .putFloat("temp", temperature).putInt("maxtok", maxTokens).putInt("timeout", timeoutSec);
        e.commit();
    }

    /** Provider lokal (Ollama) tidak butuh key. */
    public boolean isConfigured() {
        if (baseUrl == null || baseUrl.trim().length() == 0 || model == null || model.trim().length() == 0) return false;
        if (providerId.equals("ollama")) return true;
        return apiKey != null && apiKey.trim().length() > 0;
    }
}
