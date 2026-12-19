package ai.hybrid;

import java.io.File;
import java.util.ArrayList;
import java.util.List;

/** Hasil dry-run patch: perubahan per file (sebelum/sesudah) + error & peringatan validasi. Belum menulis apa pun. */
public final class PatchPlan {
    public static final class Change {
        public File file;
        public String relPath, before, after;
        public boolean isNew;
        public String ops = "";
    }
    public String summary = "";
    public final List<Change> changes = new ArrayList<Change>();
    public final List<String> errors = new ArrayList<String>();
    public final List<String> warnings = new ArrayList<String>();

    public boolean ok() { return errors.isEmpty() && !changes.isEmpty(); }
}
