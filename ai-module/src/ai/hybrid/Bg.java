package ai.hybrid;

import android.os.Handler;
import android.os.Looper;

/** Helper sederhana: jalankan kerja di thread latar, kirim hasil ke UI thread. */
public final class Bg {
    public interface Work<T> { T run() throws Exception; }
    public interface Done<T> { void done(T r, Throwable err); }
    private static final Handler H = new Handler(Looper.getMainLooper());

    public static <T> void run(final Work<T> w, final Done<T> d) {
        new Thread(new Runnable() { public void run() {
            T r = null; Throwable e = null;
            try { r = w.run(); } catch (Throwable t) { e = t; }
            final T fr = r; final Throwable fe = e;
            H.post(new Runnable() { public void run() { d.done(fr, fe); } });
        }}).start();
    }
}
