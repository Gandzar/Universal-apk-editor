package ai.hybrid;

import android.content.Context;
import java.io.File;
import java.io.PrintWriter;
import java.io.StringWriter;

/**
 * AIDebuggerCatch: merekam crash yang tidak tertangkap ke file, lalu MENERUSKAN ke handler asli
 * sehingga perilaku crash aplikasi tidak berubah. Analisis AI dilakukan setelah restart (AiDebugActivity).
 */
public final class AiCrashHandler implements Thread.UncaughtExceptionHandler {
    private final Context ctx;
    private final Thread.UncaughtExceptionHandler prev;

    private AiCrashHandler(Context c, Thread.UncaughtExceptionHandler p) { ctx = c; prev = p; }

    public static void install(Context c) {
        Thread.UncaughtExceptionHandler cur = Thread.getDefaultUncaughtExceptionHandler();
        if (cur instanceof AiCrashHandler) return;
        Thread.setDefaultUncaughtExceptionHandler(new AiCrashHandler(c.getApplicationContext(), cur));
    }

    public static File lastCrash(Context c) { return new File(DebugLog.dir(c), "last_crash.txt"); }

    @Override public void uncaughtException(Thread t, Throwable e) {
        try {
            StringWriter sw = new StringWriter();
            e.printStackTrace(new PrintWriter(sw));
            FileUtil.write(lastCrash(ctx), new java.util.Date() + "\nThread: " + t.getName() + "\n\n" + sw);
        } catch (Throwable ignore) { }
        if (prev != null) prev.uncaughtException(t, e);
    }
}
