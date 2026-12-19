package ai.hybrid;

import java.io.File;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/** Menulis PatchPlan ke disk: backup dulu, tulis, catat batch agar bisa di-undo sekaligus. */
public final class PatchApplier {
    public interface Backup { File backup(File f) throws Exception; }

    private PatchApplier() {}

    /** @return id batch. Bila gagal di tengah jalan, semua yang sudah ditulis dikembalikan. */
    public static String apply(PatchPlan plan, File batchDir, Backup backup) throws Exception {
        if (!plan.ok()) throw new Exception("Patch tidak valid; tidak diterapkan.");
        batchDir.mkdirs();
        String id = String.valueOf(System.currentTimeMillis());
        JSONArray entries = new JSONArray();
        List<JSONObject> done = new ArrayList<JSONObject>();
        try {
            for (PatchPlan.Change c : plan.changes) {
                JSONObject e = new JSONObject();
                e.put("path", c.file.getAbsolutePath());
                if (c.isNew) e.put("created", true);
                else e.put("backup", backup.backup(c.file).getAbsolutePath());
                entries.put(e);
                done.add(e);
                FileUtil.write(c.file, c.after);
            }
            JSONObject b = new JSONObject();
            b.put("id", id); b.put("summary", plan.summary); b.put("entries", entries);
            FileUtil.write(new File(batchDir, id + ".json"), b.toString());
            return id;
        } catch (Throwable t) {
            restore(entries);
            throw new Exception("Gagal menerapkan, semua perubahan dibatalkan: " + t.getMessage());
        }
    }

    /** Batalkan batch terakhir. @return ringkasan atau null bila tidak ada batch. */
    public static String undoLast(File batchDir) throws Exception {
        File[] fs = batchDir.listFiles();
        if (fs == null || fs.length == 0) return null;
        File last = null;
        for (File f : fs) if (f.getName().endsWith(".json") && (last == null || f.getName().compareTo(last.getName()) > 0)) last = f;
        if (last == null) return null;
        JSONObject b = new JSONObject(FileUtil.read(last, 2000000));
        int n = restore(b.getJSONArray("entries"));
        last.delete();
        return "Dibatalkan: " + b.optString("summary", "(tanpa ringkasan)") + " (" + n + " file)";
    }

    private static int restore(JSONArray entries) throws Exception {
        int n = 0;
        for (int i = entries.length() - 1; i >= 0; i--) {
            JSONObject e = entries.getJSONObject(i);
            File f = new File(e.getString("path"));
            if (e.optBoolean("created", false)) { f.delete(); n++; }
            else if (e.has("backup")) { FileUtil.copy(new File(e.getString("backup")), f); n++; }
        }
        return n;
    }
}
