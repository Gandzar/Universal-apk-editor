package ai.hybrid;

import android.content.Context;
import java.util.ArrayList;
import java.util.List;

/** Auto-complete/form filler: minta AI melengkapi teks yang sedang diketik. Aman dipanggil kapan saja. */
public final class AiAutoFill {
    public static AiResult suggest(Context c, String fieldName, String partial, String appContext) {
        List<Msg> l = new ArrayList<Msg>();
        l.add(new Msg("user", "Lengkapi isian formulir '" + fieldName + "'. Teks sejauh ini: \"" + partial
            + "\". Konteks: " + appContext + "\nBalas HANYA dengan teks lengkap yang disarankan, tanpa penjelasan."));
        return AICoreEngine.chat(c, l, false);
    }
}
