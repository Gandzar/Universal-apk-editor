package ai.hybrid;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.widget.*;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

/**
 * Edit / Debug / Build-Compile Doctor.
 * Manual: edit & simpan sendiri (dengan snapshot). Assisted: AI usul perubahan -> preview diff -> Terima/Tolak.
 * Full Auto: AI langsung menerapkan setelah snapshot, bisa di-Undo.
 */
public class AiCodeActivity extends Activity {
    private static final String[] TASKS = {
        "Edit / refactor sesuai instruksi", "Debug: perbaiki error / stack trace",
        "Build-Compile Doctor: perbaiki error build/Gradle/smali", "Buat unit test", "Jelaskan kode"};
    private static final String[] PROMPTS = {
        "Ubah kode berikut sesuai instruksi.",
        "Perbaiki bug pada kode berikut berdasarkan error/stack trace yang diberikan.",
        "Perbaiki file konfigurasi/kode berikut agar build/compile berhasil berdasarkan output error yang diberikan.",
        "Buat unit test untuk kode berikut dan kembalikan kode tesnya.",
        "Jelaskan kode berikut secara ringkas."};

    private EditText path, content, prompt;
    private Spinner task;
    private TextView diffView, info;
    private LinearLayout acceptRow;
    private String proposed;

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        LinearLayout p = Ui.page(this, "Edit - Debug - Build (AI)");
        boolean ai = ModeManager.aiActive(this);
        info = Ui.label(this, ai ? "Mode: " + ModeManager.label(ModeManager.getMode(this))
            : "AI nonaktif: editor ini tetap berfungsi manual (muat/edit/simpan + undo).");
        p.addView(info);
        path = Ui.edit(this, "/sdcard/ApkEditor/file.txt", "", false);
        p.addView(Ui.label(this, "Path file")); p.addView(path);
        LinearLayout r1 = new LinearLayout(this);
        r1.addView(Ui.button(this, "Muat", new View.OnClickListener() { public void onClick(View v) { load(); }}));
        r1.addView(Ui.button(this, "Simpan (manual)", new View.OnClickListener() { public void onClick(View v) { saveManual(); }}));
        r1.addView(Ui.button(this, "Undo", new View.OnClickListener() { public void onClick(View v) { undo(); }}));
        p.addView(r1);
        content = Ui.edit(this, "Isi file / kode...", "", true);
        content.setMinLines(10);
        p.addView(content);
        task = Ui.spinner(this, TASKS);
        p.addView(Ui.label(this, "Tugas AI")); p.addView(task);
        prompt = Ui.edit(this, "Instruksi / error / stack trace...", "", true);
        p.addView(prompt);
        p.addView(Ui.button(this, "Jalankan AI", new View.OnClickListener() { public void onClick(View v) { runAi(); }}));
        diffView = Ui.text(this, "");
        diffView.setTypeface(android.graphics.Typeface.MONOSPACE);
        p.addView(diffView);
        acceptRow = new LinearLayout(this);
        acceptRow.addView(Ui.button(this, "Terima perubahan", new View.OnClickListener() { public void onClick(View v) { accept(); }}));
        acceptRow.addView(Ui.button(this, "Tolak", new View.OnClickListener() { public void onClick(View v) { reject(); }}));
        acceptRow.setVisibility(View.GONE);
        p.addView(acceptRow);

        int t = getIntent().getIntExtra("task", 0);
        task.setSelection(t);
        if (getIntent().getBooleanExtra("crash", false)) {
            try {
                File c = AiCrashHandler.lastCrash(this);
                prompt.setText(c.exists() ? FileUtil.read(c, 20000) : "(belum ada crash tercatat)");
            } catch (Throwable e) { prompt.setText("" + e); }
        }
    }

    private File file() { return new File(path.getText().toString().trim()); }

    private void load() {
        try { content.setText(FileUtil.read(file(), 400000)); }
        catch (Throwable e) { Ui.toast(this, "Gagal memuat: " + e.getMessage()); }
    }

    private void writeWithSnapshot(String text) throws Exception {
        File f = file();
        SnapshotManager.snapshot(this, f);
        FileUtil.write(f, text);
    }

    private void saveManual() {
        try { writeWithSnapshot(content.getText().toString()); Ui.toast(this, "Tersimpan (snapshot dibuat)."); }
        catch (Throwable e) { Ui.toast(this, "Gagal menyimpan: " + e.getMessage()); }
    }

    private void undo() {
        try {
            if (SnapshotManager.rollback(this, file())) { load(); Ui.toast(this, "Dipulihkan dari snapshot."); }
            else Ui.toast(this, "Tidak ada snapshot.");
        } catch (Throwable e) { Ui.toast(this, "Gagal undo: " + e.getMessage()); }
    }

    private void runAi() {
        if (!ModeManager.aiActive(this)) { Ui.toast(this, "AI nonaktif. Aktifkan di AI Studio (Master ON + mode)."); return; }
        final int ti = task.getSelectedItemPosition();
        final String code = content.getText().toString();
        final String instr = prompt.getText().toString();
        final String q = PROMPTS[ti] + "\n\nInstruksi/error:\n" + instr + "\n\nKode:\n```\n" + code + "\n```\n"
            + (ti == 4 ? "" : "Kembalikan HASIL LENGKAP dalam satu blok kode ``` tanpa penjelasan di luar blok.");
        diffView.setText("Memproses...");
        Bg.run(new Bg.Work<AiResult>() { public AiResult run() {
            List<Msg> l = new ArrayList<Msg>(); l.add(new Msg("user", q));
            return AICoreEngine.chat(AiCodeActivity.this, l, false);
        }}, new Bg.Done<AiResult>() { public void done(AiResult r, Throwable e) {
            if (r == null) { diffView.setText("Error: " + e); return; }
            if (!r.ok) { diffView.setText(r.info + "\nTetap gunakan mode manual."); return; }
            if (ti == 4) { diffView.setText(r.text); return; } // penjelasan: tanpa diff
            proposed = AICoreEngine.extractCode(r.text);
            if (ModeManager.isAuto(AiCodeActivity.this)) { accept(); return; }
            diffView.setText(DiffUtil.diff(code, proposed));
            acceptRow.setVisibility(View.VISIBLE);
        }});
    }

    private void accept() {
        if (proposed == null) return;
        try {
            content.setText(proposed);
            if (file().getName().length() > 0 && path.getText().length() > 0) writeWithSnapshot(proposed);
            diffView.setText("Perubahan diterapkan" + (path.getText().length() > 0 ? " (snapshot dibuat, gunakan Undo untuk membatalkan)." : "."));
        } catch (Throwable e) { diffView.setText("Gagal menerapkan: " + e.getMessage()); }
        proposed = null;
        acceptRow.setVisibility(View.GONE);
    }

    private void reject() { proposed = null; diffView.setText("Perubahan ditolak. Kode manual tidak diubah."); acceptRow.setVisibility(View.GONE); }
}
