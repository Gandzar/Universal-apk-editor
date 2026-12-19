package ai.hybrid;

import android.content.Context;
import java.io.File;
import java.io.FileWriter;

public final class DebugLog {
    public static File dir(Context c) {
        File d = new File(c.getApplicationContext().getFilesDir(), "ai_logs");
        d.mkdirs();
        return d;
    }
    public static synchronized void log(Context c, String line) {
        try {
            File f = new File(dir(c), "ai.log");
            if (f.length() > 200000) f.delete();
            FileWriter w = new FileWriter(f, true);
            w.write(new java.util.Date() + " " + line + "\n");
            w.close();
        } catch (Throwable t) { /* log tidak boleh membuat aplikasi crash */ }
    }
}
