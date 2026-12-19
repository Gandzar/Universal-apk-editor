package ai.hybrid;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.widget.*;
import java.io.File;
import java.util.*;

/** Pencarian pintar: pencarian kata kunci lokal (offline, selalu jalan) + jawaban/insight AI opsional. */
public class AiSearchActivity extends Activity {
    private static final Set<String> EXT = new HashSet<String>(Arrays.asList(
        "txt", "xml", "smali", "java", "kt", "gradle", "json", "md", "html", "js", "css", "properties", "yml", "yaml", "log"));
    private EditText root, query;
    private TextView out;
    private String lastSnippets = "";

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        LinearLayout p = Ui.page(this, "Pencarian Pintar & Insight");
        root = Ui.edit(this, "Folder", "/sdcard/ApkEditor", false);
        query = Ui.edit(this, "Kata kunci atau pertanyaan bahasa natural", "", false);
        p.addView(Ui.label(this, "Folder")); p.addView(root);
        p.addView(Ui.label(this, "Pencarian")); p.addView(query);
        LinearLayout r = new LinearLayout(this);
        r.addView(Ui.button(this, "Cari (lokal)", new View.OnClickListener() { public void onClick(View v) { search(false); }}));
        r.addView(Ui.button(this, "Tanya AI", new View.OnClickListener() { public void onClick(View v) { search(true); }}));
        r.addView(Ui.button(this, "Insight", new View.OnClickListener() { public void onClick(View v) { insight(); }}));
        p.addView(r);
        out = Ui.text(this, ""); out.setTextIsSelectable(true);
        p.addView(out);
    }

    private void search(final boolean ai) {
        final String q = query.getText().toString().trim().toLowerCase();
        final File dir = new File(root.getText().toString().trim());
        if (q.length() == 0) return;
        out.setText("Mencari...");
        Bg.run(new Bg.Work<String>() { public String run() throws Exception {
            List<String> hits = new ArrayList<String>();
            String[] terms = q.split("\\s+");
            scan(dir, terms, hits, new int[] {0});
            StringBuilder sb = new StringBuilder(), snip = new StringBuilder();
            for (int i = 0; i < hits.size() && i < 20; i++) {
                sb.append(hits.get(i).split("\u0001")[0]).append('\n');
                if (i < 5) snip.append(hits.get(i).split("\u0001")[1]).append("\n---\n");
            }
            lastSnippets = snip.toString();
            return hits.isEmpty() ? "Tidak ada hasil." : sb.toString();
        }}, new Bg.Done<String>() { public void done(String r, Throwable e) {
            out.setText(r == null ? "Error: " + e : r);
            if (ai && r != null) askAi("Pertanyaan: " + q + "\n\nCuplikan file relevan:\n" + lastSnippets
                + "\nJawab berdasarkan cuplikan, sebut nama file bila relevan.");
        }});
    }

    private void scan(File f, String[] terms, List<String> hits, int[] count) throws Exception {
        if (count[0] > 3000 || hits.size() > 200) return;
        File[] fs = f.listFiles();
        if (fs == null) return;
        for (File x : fs) {
            if (x.isDirectory()) { scan(x, terms, hits, count); continue; }
            String n = x.getName(); int d = n.lastIndexOf('.');
            if (d < 0 || !EXT.contains(n.substring(d + 1).toLowerCase()) || x.length() > 512 * 1024) continue;
            count[0]++;
            String t = FileUtil.read(x, 512 * 1024), lt = t.toLowerCase();
            int score = 0, first = -1;
            for (String term : terms) { int i = lt.indexOf(term); if (i >= 0) { score++; if (first < 0) first = i; } }
            if (score > 0) {
                int s = Math.max(0, first - 150), e = Math.min(t.length(), first + 350);
                hits.add(x.getAbsolutePath() + "  (skor " + score + ")\u0001" + x.getName() + ":\n" + t.substring(s, e));
            }
        }
    }

    private void insight() {
        final File dir = new File(root.getText().toString().trim());
        File[] fs = dir.listFiles();
        if (fs == null) { out.setText("Folder tidak bisa dibaca."); return; }
        Arrays.sort(fs, new Comparator<File>() { public int compare(File a, File b) { return Long.valueOf(b.lastModified()).compareTo(a.lastModified()); }});
        StringBuilder sb = new StringBuilder("Folder " + dir + ": " + fs.length + " item. Terbaru:\n");
        for (int i = 0; i < fs.length && i < 30; i++) sb.append(fs[i].getName()).append(" (").append(fs[i].length()).append(" B, ")
            .append(new Date(fs[i].lastModified())).append(")\n");
        out.setText(sb.toString());
        askAi("Buat ringkasan singkat aktivitas dan insight dari daftar file berikut:\n" + sb);
    }

    private void askAi(final String q) {
        if (!ModeManager.aiActive(this)) { out.append("\n(AI nonaktif - hasil lokal saja)"); return; }
        out.append("\n\nAI sedang menjawab...");
        Bg.run(new Bg.Work<AiResult>() { public AiResult run() {
            List<Msg> l = new ArrayList<Msg>(); l.add(new Msg("user", q));
            return AICoreEngine.chat(AiSearchActivity.this, l, false);
        }}, new Bg.Done<AiResult>() { public void done(AiResult r, Throwable e) {
            out.append("\n\n" + (r == null ? "Error: " + e : r.ok ? "AI: " + r.text : r.info));
        }});
    }
}
