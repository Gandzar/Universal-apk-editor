package ai.hybrid;

import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.text.SpannableStringBuilder;
import android.view.View;
import android.widget.*;
import java.io.File;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONObject;

/**
 * Project AI: (0) tambah fitur dengan Full-Project Analyzer, (1) Universal Auto-Fix dari log error, (2) Edit with AI untuk satu file.
 * Alur: pindai proyek -> AI -> JSON patch -> dry-run + validasi -> preview diff -> snapshot -> tulis -> Undo batch.
 * Menerima Share teks (log) dan menu seleksi teks "Fix with AI" dari editor mana pun di APK Editor.
 */
public class AiProjectActivity extends Activity {
    private static final String[] MODES = {"Tambah fitur (Full-Project Builder)", "Auto-Fix error (dari log)", "Edit with AI (satu file)"};

    private static final class Outcome { PatchPlan plan; String explanation = "", note = ""; }

    private EditText root, file, prompt;
    private Spinner mode, domain;
    private TextView out;
    private LinearLayout acceptRow;
    private PatchPlan pending;
    private SharedPreferences sp;

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        sp = getSharedPreferences("ai_hybrid_proj", MODE_PRIVATE);
        LinearLayout p = Ui.page(this, "Project AI");
        p.addView(Ui.label(this, ModeManager.aiActive(this) ? "AI aktif: " + ModeManager.label(ModeManager.getMode(this))
            : "AI nonaktif: pemindaian proyek lokal tetap bisa dipakai."));
        root = Ui.edit(this, "/sdcard/ApkEditor/<proyek>", sp.getString("root", "/sdcard/ApkEditor"), false);
        p.addView(Ui.label(this, "Folder proyek (berisi AndroidManifest.xml)")); p.addView(root);
        mode = Ui.spinner(this, MODES);
        p.addView(Ui.label(this, "Tugas")); p.addView(mode);
        domain = Ui.spinner(this, Prompts.DOMAINS);
        p.addView(Ui.label(this, "Fokus editor")); p.addView(domain);
        file = Ui.edit(this, "Path file (untuk Edit with AI)", "", false);
        p.addView(file);
        prompt = Ui.edit(this, "Perintah fitur / log error / instruksi...", "", true);
        prompt.setMinLines(6);
        p.addView(prompt);
        LinearLayout r1 = new LinearLayout(this);
        r1.addView(Ui.button(this, "Pindai proyek", new View.OnClickListener() { public void onClick(View v) { scanLocal(); }}));
        r1.addView(Ui.button(this, "Analisis & patch (AI)", new View.OnClickListener() { public void onClick(View v) { runAi(); }}));
        p.addView(r1);
        out = Ui.text(this, ""); out.setTypeface(android.graphics.Typeface.MONOSPACE); out.setTextIsSelectable(true);
        p.addView(out);
        acceptRow = new LinearLayout(this);
        acceptRow.addView(Ui.button(this, "Terapkan (backup otomatis)", new View.OnClickListener() { public void onClick(View v) { apply(); }}));
        acceptRow.addView(Ui.button(this, "Tolak", new View.OnClickListener() { public void onClick(View v) { pending = null; acceptRow.setVisibility(View.GONE); out.append("\nDitolak. Tidak ada file yang diubah.\n"); }}));
        acceptRow.setVisibility(View.GONE);
        p.addView(acceptRow);
        p.addView(Ui.button(this, "Undo patch terakhir", new View.OnClickListener() { public void onClick(View v) { undo(); }}));
        readIntent(getIntent());
    }

    private void readIntent(Intent i) {
        if (i == null) return;
        String text = null;
        if (Intent.ACTION_SEND.equals(i.getAction())) { text = i.getStringExtra(Intent.EXTRA_TEXT); mode.setSelection(1); }
        else if ("android.intent.action.PROCESS_TEXT".equals(i.getAction())) {
            CharSequence cs = i.getCharSequenceExtra("android.intent.extra.PROCESS_TEXT");
            text = cs == null ? null : cs.toString();
            mode.setSelection(looksLikeError(text) ? 1 : 2);
        } else {
            if (i.hasExtra("mode")) mode.setSelection(i.getIntExtra("mode", 0));
            text = i.getStringExtra("text");
            if (i.hasExtra("file")) file.setText(i.getStringExtra("file"));
            if (i.hasExtra("root")) root.setText(i.getStringExtra("root"));
        }
        if (text != null) prompt.setText(text);
    }

    private static boolean looksLikeError(String s) {
        if (s == null) return false;
        String l = s.toLowerCase();
        return l.contains("error") || l.contains("exception") || l.contains("failed") || l.contains("\tat ");
    }

    private File projectRoot() {
        String r = root.getText().toString().trim();
        sp.edit().putString("root", r).commit();
        return ProjectScanner.findRoot(new File(r));
    }

    private void scanLocal() {
        final File r = projectRoot();
        if (r == null) { out.setText("AndroidManifest.xml tidak ditemukan di folder itu."); return; }
        out.setText("Memindai...");
        Bg.run(new Bg.Work<String>() { public String run() { return ProjectScanner.scan(r); }},
            new Bg.Done<String>() { public void done(String s, Throwable e) { out.setText(s == null ? "Error: " + e : s); }});
    }

    private void runAi() {
        if (!ModeManager.aiActive(this)) { Ui.toast(this, "AI nonaktif. Aktifkan Master AI + mode di AI Studio."); return; }
        final File r = projectRoot();
        if (r == null) { out.setText("AndroidManifest.xml tidak ditemukan. Isi folder proyek yang benar."); return; }
        final int m = mode.getSelectedItemPosition(), dom = domain.getSelectedItemPosition();
        final String text = prompt.getText().toString().trim(), fpath = file.getText().toString().trim();
        if (text.length() == 0) { Ui.toast(this, "Isi perintah/log dulu."); return; }
        pending = null; acceptRow.setVisibility(View.GONE);
        out.setText("Memindai proyek lalu meminta AI...");
        Bg.run(new Bg.Work<Outcome>() { public Outcome run() throws Exception { return ask(r, m, dom, text, fpath); }},
            new Bg.Done<Outcome>() { public void done(Outcome o, Throwable e) { show(o, e); }});
    }

    /** Satu atau dua putaran: bila patch gagal parse/validasi, error dikirim balik ke AI untuk diperbaiki. */
    private Outcome ask(File r, int m, int dom, String text, String fpath) throws Exception {
        String scan = ProjectScanner.scan(r);
        StringBuilder u = new StringBuilder();
        if (m == 0) u.append("PERMINTAAN FITUR:\n").append(text).append("\n\nRINGKASAN PROYEK:\n").append(scan);
        else if (m == 1) u.append("PERBAIKI ERROR INI.\n").append(ErrorAnalyzer.buildContext(r, text))
            .append("\nCatatan pengguna/log tambahan di atas.\n\nRINGKASAN PROYEK:\n").append(scan.length() > 7000 ? scan.substring(0, 7000) : scan);
        else {
            u.append("EDIT FILE: ").append(fpath).append("\nINSTRUKSI/TEKS TERPILIH:\n").append(text).append("\n\n");
            File f = fpath.length() > 0 ? ErrorAnalyzer.resolve(r, fpath) : null;
            if (f != null) u.append("ISI FILE (bernomor):\n").append(ErrorAnalyzer.window(f, -1)).append('\n');
            u.append("RINGKASAN PROYEK:\n").append(scan.length() > 5000 ? scan.substring(0, 5000) : scan);
        }
        String sys = Prompts.SYSTEM + "\n" + Prompts.domainHint(dom);
        List<Msg> msgs = new ArrayList<Msg>();
        msgs.add(new Msg("user", u.toString()));
        Outcome o = new Outcome();
        for (int attempt = 0; attempt < 2; attempt++) {
            AiResult res = AICoreEngine.chat(this, msgs, true, sys, 6000);
            if (!res.ok) throw new Exception(res.info);
            String problem = null;
            try {
                JSONObject j = PatchParser.parse(res.text);
                o.explanation = j.optString("explanation", "");
                if ("explain".equals(j.optString("mode"))) { o.plan = new PatchPlan(); o.plan.summary = j.optString("summary", ""); return o; }
                o.plan = PatchPlanner.plan(r, j);
                if (o.plan.errors.isEmpty()) { o.note = "via " + res.info; return o; }
                problem = join(o.plan.errors);
            } catch (Throwable t) { problem = t.getMessage(); }
            if (attempt == 0) {
                msgs.add(new Msg("assistant", res.text));
                msgs.add(new Msg("user", "Patch ditolak validator:\n" + problem + "\nPerbaiki dan kirim ulang JSON patch LENGKAP (hanya JSON)."));
                o.note = "(percobaan ulang setelah validasi gagal)";
            } else if (o.plan == null) throw new Exception("Balasan AI bukan patch valid: " + problem);
        }
        return o;
    }

    private static String join(List<String> l) { StringBuilder sb = new StringBuilder(); for (String s : l) sb.append("- ").append(s).append('\n'); return sb.toString(); }

    private void show(Outcome o, Throwable e) {
        if (o == null) { out.setText("Gagal: " + (e == null ? "?" : e.getMessage()) + "\nAplikasi tetap bisa dipakai manual."); return; }
        PatchPlan p = o.plan;
        SpannableStringBuilder sb = new SpannableStringBuilder();
        sb.append("RINGKASAN: ").append(p.summary).append(' ').append(o.note).append('\n');
        if (o.explanation.length() > 0) sb.append("\nPENJELASAN:\n").append(o.explanation).append('\n');
        if (!p.warnings.isEmpty()) sb.append("\nPERINGATAN:\n").append(join(p.warnings));
        if (!p.errors.isEmpty()) sb.append("\nERROR VALIDASI (patch tidak bisa diterapkan):\n").append(join(p.errors));
        for (PatchPlan.Change c : p.changes) {
            sb.append("\n=== ").append(c.isNew ? "[BARU] " : "[UBAH] ").append(c.relPath).append("  (").append(c.ops).append(") ===\n");
            sb.append(DiffUtil.diff(c.before, c.after));
        }
        out.setText(sb);
        if (!p.ok()) return;
        pending = p;
        if (ModeManager.isAuto(this)) { out.append("\n[Full Auto] menerapkan otomatis...\n"); apply(); }
        else acceptRow.setVisibility(View.VISIBLE);
    }

    private void apply() {
        final PatchPlan p = pending;
        if (p == null) return;
        pending = null; acceptRow.setVisibility(View.GONE);
        Bg.run(new Bg.Work<String>() { public String run() throws Exception {
            return PatchApplier.apply(p, batchDir(), new PatchApplier.Backup() {
                public File backup(File f) throws Exception { return SnapshotManager.snapshot(AiProjectActivity.this, f); }});
        }}, new Bg.Done<String>() { public void done(String id, Throwable e) {
            out.append(e == null ? "\nDITERAPKAN (" + p.changes.size() + " file, backup dibuat, id " + id + "). Gunakan 'Undo patch terakhir' untuk membatalkan.\n"
                : "\nGAGAL: " + e.getMessage() + "\n");
        }});
    }

    private void undo() {
        Bg.run(new Bg.Work<String>() { public String run() throws Exception { return PatchApplier.undoLast(batchDir()); }},
            new Bg.Done<String>() { public void done(String s, Throwable e) {
                out.append(e != null ? "\nUndo gagal: " + e.getMessage() + "\n" : s == null ? "\nTidak ada patch untuk dibatalkan.\n" : "\n" + s + "\n"); }});
    }

    private File batchDir() { return new File(getFilesDir(), "ai_batches"); }

    @Override protected void onNewIntent(Intent i) { super.onNewIntent(i); readIntent(i); }
}
