package ai.hybrid;

import org.json.JSONObject;

/** Mengambil objek JSON patch dari balasan AI (boleh dibungkus ```json ... ``` atau ada teks di sekitarnya). */
public final class PatchParser {
    public static JSONObject parse(String reply) throws Exception {
        String s = reply.trim();
        int fence = s.indexOf("```");
        if (fence >= 0) {
            int nl = s.indexOf('\n', fence), end = s.indexOf("```", nl < 0 ? fence + 3 : nl);
            if (nl > 0 && end > nl) s = s.substring(nl + 1, end);
        }
        int a = s.indexOf('{');
        if (a < 0) throw new Exception("balasan AI tidak berisi JSON");
        int depth = 0; boolean str = false, esc = false;
        for (int i = a; i < s.length(); i++) {
            char c = s.charAt(i);
            if (str) { if (esc) esc = false; else if (c == '\\') esc = true; else if (c == '"') str = false; continue; }
            if (c == '"') str = true;
            else if (c == '{') depth++;
            else if (c == '}' && --depth == 0) return new JSONObject(s.substring(a, i + 1));
        }
        throw new Exception("JSON tidak lengkap (kemungkinan terpotong; naikkan Max tokens)");
    }
}
