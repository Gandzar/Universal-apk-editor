package ai.hybrid;

import android.content.Context;

/** Dipanggil dari Application.onCreate. Tidak pernah melempar; bila master OFF tidak melakukan apa pun. */
public final class AiBootstrap {
    public static void init(Context c) {
        try {
            if (ModeManager.aiActive(c)) AiCrashHandler.install(c);
        } catch (Throwable t) { /* jangan pernah mengganggu startup aplikasi asli */ }
    }
}
