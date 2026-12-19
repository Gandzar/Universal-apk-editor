package ai.hybrid;

import android.content.Context;
import android.content.Intent;

/**
 * Titik masuk statis untuk hook ke UI APK Editor ("Fix with AI" di dialog error, "Edit with AI" di editor).
 * Dari smali cukup satu baris:
 *   invoke-static {p0, v0}, Lai/hybrid/AiHook;->fixWithAi(Landroid/content/Context;Ljava/lang/String;)V
 *   invoke-static {p0, v0, v1}, Lai/hybrid/AiHook;->editWithAi(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
 * Tidak pernah melempar exception.
 */
public final class AiHook {
    public static void fixWithAi(Context c, String log) {
        try {
            Intent i = new Intent(c, AiProjectActivity.class);
            i.putExtra("mode", 1).putExtra("text", log == null ? "" : log);
            if (!(c instanceof android.app.Activity)) i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
        } catch (Throwable t) { /* hook tidak boleh merusak aplikasi asli */ }
    }

    public static void editWithAi(Context c, String path, String selectedText) {
        try {
            Intent i = new Intent(c, AiProjectActivity.class);
            i.putExtra("mode", 2).putExtra("file", path == null ? "" : path).putExtra("text", selectedText == null ? "" : selectedText);
            if (!(c instanceof android.app.Activity)) i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
        } catch (Throwable t) { }
    }
}
