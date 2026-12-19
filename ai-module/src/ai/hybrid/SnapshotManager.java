package ai.hybrid;

import android.content.Context;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/** Backup otomatis sebelum AI mengubah file pengguna + rollback. Disimpan di filesDir/ai_snapshots. */
public final class SnapshotManager {
    private static File dir(Context c) {
        File d = new File(c.getApplicationContext().getFilesDir(), "ai_snapshots");
        d.mkdirs();
        return d;
    }
    private static String key(File f) { return Integer.toHexString(f.getAbsolutePath().hashCode()) + "_" + f.getName(); }

    /** Simpan salinan file. Mengembalikan file snapshot atau null bila file belum ada. */
    public static File snapshot(Context c, File f) throws Exception {
        if (!f.exists()) return null;
        File s = new File(dir(c), key(f) + "." + System.currentTimeMillis() + ".bak");
        FileUtil.copy(f, s);
        return s;
    }

    public static List<File> list(Context c, File f) {
        final String k = key(f) + ".";
        File[] fs = dir(c).listFiles();
        List<File> out = new ArrayList<File>();
        if (fs == null) return out;
        Arrays.sort(fs);
        for (File x : fs) if (x.getName().startsWith(k)) out.add(x);
        return out;
    }

    /** Pulihkan snapshot terbaru, lalu hapus snapshot itu. */
    public static boolean rollback(Context c, File f) throws Exception {
        List<File> l = list(c, f);
        if (l.isEmpty()) return false;
        File last = l.get(l.size() - 1);
        FileUtil.copy(last, f);
        last.delete();
        return true;
    }
}
