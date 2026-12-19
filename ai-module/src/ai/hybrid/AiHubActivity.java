package ai.hybrid;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.*;
import java.io.File;

/** Pintu masuk AI: switcher mode, master ON/OFF, dan akses ke seluruh fitur. Aplikasi asli tetap utuh. */
public class AiHubActivity extends Activity {
    private TextView status;
    private Switch master;
    private RadioGroup modes;

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        LinearLayout p = Ui.page(this, "AI Studio");
        p.addView(Ui.label(this, "Aplikasi asli (semua fitur manual) tidak diubah. AI hanya tambahan."));

        p.addView(Ui.button(this, "Buka APK Editor (Mode Manual asli)", new View.OnClickListener() {
            public void onClick(View v) {
                try { startActivity(new Intent().setClassName(AiHubActivity.this, "com.gmail.heagoo.apkeditor.MainActivity")); }
                catch (Throwable t) { Ui.toast(AiHubActivity.this, "Tidak bisa membuka: " + t); }
            }}));

        master = new Switch(this);
        master.setText("Master AI ON/OFF");
        master.setTextColor(Ui.FG);
        master.setChecked(ModeManager.isMasterOn(this));
        p.addView(master);

        modes = new RadioGroup(this);
        String[] names = {"Manual", "AI-Assisted (preview diff)", "Full Auto AI (snapshot otomatis)"};
        for (int i = 0; i < 3; i++) {
            RadioButton r = new RadioButton(this);
            r.setId(100 + i); r.setText(names[i]); r.setTextColor(Ui.FG);
            modes.addView(r);
        }
        modes.check(100 + ModeManager.getMode(this));
        p.addView(modes);
        status = Ui.text(this, "");
        p.addView(status);

        master.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(CompoundButton c, boolean on) {
                ModeManager.setMasterOn(AiHubActivity.this, on);
                if (on) AiBootstrap.init(AiHubActivity.this);
                refresh();
            }});
        modes.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
            public void onCheckedChanged(RadioGroup g, int id) {
                ModeManager.setMode(AiHubActivity.this, id - 100);
                if (ModeManager.aiActive(AiHubActivity.this)) AiBootstrap.init(AiHubActivity.this);
                refresh();
            }});

        p.addView(Ui.label(this, "Fitur AI"));
        add(p, "Chat AI + Suara", AiChatActivity.class);
        add(p, "Edit / Debug / Build-Compile Doctor (kode)", AiCodeActivity.class);
        add(p, "Project AI: Tambah Fitur & Auto-Fix Error (seluruh proyek)", AiProjectActivity.class);
        add(p, "Pencarian Pintar & Insight", AiSearchActivity.class);
        add(p, "Pengaturan API (provider, model, key, backup)", AiSettingsActivity.class);

        p.addView(Ui.label(this, "Debug"));
        p.addView(Ui.button(this, "Lihat crash terakhir + analisis AI", new View.OnClickListener() {
            public void onClick(View v) { Intent i = new Intent(AiHubActivity.this, AiCodeActivity.class);
                i.putExtra("task", 1); i.putExtra("crash", true); startActivity(i); }}));
        refresh();
    }

    private void add(LinearLayout p, String t, final Class<?> c) {
        p.addView(Ui.button(this, t, new View.OnClickListener() {
            public void onClick(View v) { startActivity(new Intent(AiHubActivity.this, c)); }}));
    }

    private void refresh() {
        boolean act = ModeManager.aiActive(this);
        File crash = AiCrashHandler.lastCrash(this);
        status.setText("Status: " + (act ? "AI AKTIF - " + ModeManager.label(ModeManager.getMode(this))
            : "AI nonaktif (aplikasi berjalan sebagai Manual)")
            + (crash.exists() ? "\nAda laporan crash tersimpan." : ""));
    }
}
