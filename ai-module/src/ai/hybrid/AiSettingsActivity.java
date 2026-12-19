package ai.hybrid;

import android.app.Activity;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.text.Editable;
import android.text.InputType;
import android.text.TextWatcher;
import android.view.View;
import android.widget.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Pengaturan API: tempel key -> Simpan Key / Tes Koneksi -> Sinkronkan API (daftar model diambil dari provider)
 * -> pilih model dengan pencarian + chip keluarga. Dua slot: primary dan backup. Berlaku untuk semua provider.
 */
public class AiSettingsActivity extends Activity {
    private static final int CARD = 0xFF1C1F2A, OK_BG = 0xFF14452F, ERR_BG = 0xFF4A1F24, SEL_BG = 0xFF3A2D5C, ACCENT = 0xFFB69CFF;
    private static final int PAGE = 40;

    private final String[] slots = {"primary", "backup"};
    private int slotIdx = 0;
    private ApiConfig cfg;
    private List<ModelCatalog.Model> models = new ArrayList<ModelCatalog.Model>();
    private String family = "";
    private int shown = PAGE;

    private Spinner slotSp, provSp;
    private EditText key, base, model, temp, maxTok, timeout, sys, search;
    private TextView status, activeName, activeId, moreBtn, count;
    private LinearLayout list, chips, advanced;
    private boolean busy, loading;

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        LinearLayout p = Ui.page(this, "Pengaturan API");
        p.addView(Ui.label(this, "Urutan failover: primary -> backup -> Mode Manual. Key disimpan terenkripsi di perangkat."));

        slotSp = Ui.spinner(this, new String[] {"API PRIMARY", "API BACKUP"});
        p.addView(slotSp);

        LinearLayout conn = card();
        p.addView(conn);
        conn.addView(title("Koneksi API"));
        provSp = Ui.spinner(this, Providers.names());
        conn.addView(provSp);

        key = Ui.edit(this, "Tempel API key di sini", "", false);
        key.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        LinearLayout krow = new LinearLayout(this);
        krow.addView(key, new LinearLayout.LayoutParams(0, -2, 1));
        final Button eye = Ui.button(this, "Lihat", null);
        eye.setOnClickListener(new View.OnClickListener() { public void onClick(View v) {
            boolean hidden = (key.getInputType() & InputType.TYPE_TEXT_VARIATION_PASSWORD) != 0;
            key.setInputType(InputType.TYPE_CLASS_TEXT | (hidden ? InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD : InputType.TYPE_TEXT_VARIATION_PASSWORD));
            eye.setText(hidden ? "Sembunyi" : "Lihat"); key.setSelection(key.getText().length()); }});
        krow.addView(eye);
        conn.addView(krow);
        conn.addView(Ui.button(this, "Tempel dari clipboard", new View.OnClickListener() { public void onClick(View v) { pasteKey(); }}));

        LinearLayout brow = new LinearLayout(this);
        brow.addView(Ui.button(this, "Simpan Key", new View.OnClickListener() { public void onClick(View v) { saveForm(); setStatus(true, "Tersimpan di perangkat."); }}),
            new LinearLayout.LayoutParams(0, -2, 1));
        brow.addView(Ui.button(this, "Tes Koneksi API", new View.OnClickListener() { public void onClick(View v) { testAndSync(); }}),
            new LinearLayout.LayoutParams(0, -2, 1));
        conn.addView(brow);
        status = Ui.text(this, "");
        status.setPadding(Ui.dp(this, 12), Ui.dp(this, 10), Ui.dp(this, 12), Ui.dp(this, 10));
        status.setVisibility(View.GONE);
        conn.addView(status);

        // ---- model ----
        LinearLayout mc = card();
        p.addView(mc);
        LinearLayout th = new LinearLayout(this);
        LinearLayout tcol = new LinearLayout(this);
        tcol.setOrientation(LinearLayout.VERTICAL);
        tcol.addView(title("Model AI"));
        count = Ui.label(this, "Belum disinkronkan");
        tcol.addView(count);
        th.addView(tcol, new LinearLayout.LayoutParams(0, -2, 1));
        th.addView(Ui.button(this, "Sinkronkan API", new View.OnClickListener() { public void onClick(View v) { syncOnly(); }}));
        mc.addView(th);

        LinearLayout act = new LinearLayout(this);
        act.setOrientation(LinearLayout.VERTICAL);
        act.setBackgroundDrawable(round(SEL_BG, 14));
        act.setPadding(Ui.dp(this, 12), Ui.dp(this, 8), Ui.dp(this, 12), Ui.dp(this, 8));
        act.addView(Ui.label(this, "Model aktif saat ini"));
        activeName = Ui.text(this, ""); activeName.setTextSize(16);
        activeId = Ui.text(this, ""); activeId.setTypeface(Typeface.MONOSPACE); activeId.setTextColor(ACCENT);
        act.addView(activeName); act.addView(activeId);
        mc.addView(act);

        search = Ui.edit(this, "Cari model (mis. gemini-4, flash, pro)...", "", false);
        search.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence s, int a, int b, int c) {}
            public void onTextChanged(CharSequence s, int a, int b, int c) {}
            public void afterTextChanged(Editable e) { if (!loading) { shown = PAGE; renderList(); } }});
        mc.addView(search);
        HorizontalScrollView hs = new HorizontalScrollView(this);
        chips = new LinearLayout(this);
        hs.addView(chips);
        mc.addView(hs);
        list = new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        mc.addView(list);
        moreBtn = Ui.text(this, "");
        moreBtn.setTextColor(ACCENT); moreBtn.setPadding(0, Ui.dp(this, 10), 0, Ui.dp(this, 10));
        moreBtn.setOnClickListener(new View.OnClickListener() { public void onClick(View v) { shown += PAGE; renderList(); }});
        mc.addView(moreBtn);

        // ---- lanjutan ----
        final Button advBtn = Ui.button(this, "Pengaturan lanjutan (Base URL, model manual, parameter)", null);
        p.addView(advBtn);
        advanced = new LinearLayout(this);
        advanced.setOrientation(LinearLayout.VERTICAL);
        advanced.setVisibility(View.GONE);
        base = Ui.edit(this, "Base URL", "", false);
        model = Ui.edit(this, "Model (ketik manual bila perlu)", "", false);
        temp = Ui.edit(this, "Temperature", "", false);
        maxTok = Ui.edit(this, "Max tokens", "", false);
        timeout = Ui.edit(this, "Timeout (detik)", "", false);
        sys = Ui.edit(this, "System prompt", "", true);
        advanced.addView(Ui.label(this, "Base URL (kosong = default resmi)")); advanced.addView(base);
        advanced.addView(Ui.label(this, "Model manual")); advanced.addView(model);
        advanced.addView(Ui.label(this, "Temperature / Max tokens / Timeout")); advanced.addView(temp); advanced.addView(maxTok); advanced.addView(timeout);
        advanced.addView(Ui.label(this, "System prompt")); advanced.addView(sys);
        p.addView(advanced);
        advBtn.setOnClickListener(new View.OnClickListener() { public void onClick(View v) {
            advanced.setVisibility(advanced.getVisibility() == View.VISIBLE ? View.GONE : View.VISIBLE); }});
        p.addView(Ui.button(this, "Simpan semua", new View.OnClickListener() { public void onClick(View v) { saveForm(); Ui.toast(AiSettingsActivity.this, "Tersimpan."); }}));

        loadSlot(0);
        slotSp.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            public void onItemSelected(AdapterView<?> a, View v, int pos, long id) { if (pos != slotIdx) { saveForm(); loadSlot(pos); } }
            public void onNothingSelected(AdapterView<?> a) {}});
        provSp.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            public void onItemSelected(AdapterView<?> a, View v, int pos, long id) {
                if (loading || Providers.ALL[pos].id.equals(cfg.providerId)) return;
                String saved = cfg.apiKey == null ? "" : cfg.apiKey, typed = ApiConfig.cleanKey(key.getText().toString());
                cfg.providerId = Providers.ALL[pos].id;
                cfg.baseUrl = Providers.ALL[pos].baseUrl; cfg.model = Providers.ALL[pos].model;
                // key milik provider lama tidak boleh ikut terkirim ke provider baru; key yang baru diketik dipertahankan
                cfg.apiKey = typed.equals(saved) ? "" : typed;
                cfg.save(AiSettingsActivity.this);
                fillForm();
                status.setVisibility(View.GONE);
            }
            public void onNothingSelected(AdapterView<?> a) {}});
    }

    // ---------- util tampilan ----------
    private LinearLayout card() {
        LinearLayout l = new LinearLayout(this);
        l.setOrientation(LinearLayout.VERTICAL);
        l.setBackgroundDrawable(round(CARD, 18));
        int pd = Ui.dp(this, 12);
        l.setPadding(pd, pd, pd, pd);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = Ui.dp(this, 12);
        l.setLayoutParams(lp);
        return l;
    }
    private TextView title(String s) { TextView t = Ui.text(this, s); t.setTextSize(17); t.setTypeface(Typeface.DEFAULT_BOLD); return t; }
    private GradientDrawable round(int color, int dp) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color); g.setCornerRadius(Ui.dp(this, dp));
        return g;
    }
    private void setStatus(boolean ok, String msg) {
        status.setText((ok ? "OK  " : "GAGAL  ") + msg);
        status.setBackgroundDrawable(round(ok ? OK_BG : ERR_BG, 12));
        status.setVisibility(View.VISIBLE);
    }

    // ---------- data ----------
    private void loadSlot(int idx) {
        slotIdx = idx;
        loading = true;
        slotSp.setSelection(idx);
        cfg = ApiConfig.load(this, slots[idx]);
        fillForm();
        status.setVisibility(View.GONE);
        loading = false;
    }

    private void fillForm() {
        loading = true;
        for (int i = 0; i < Providers.ALL.length; i++) if (Providers.ALL[i].id.equals(cfg.providerId)) provSp.setSelection(i);
        key.setText(cfg.apiKey); base.setText(cfg.baseUrl); model.setText(cfg.model);
        temp.setText(String.valueOf(cfg.temperature)); maxTok.setText(String.valueOf(cfg.maxTokens));
        timeout.setText(String.valueOf(cfg.timeoutSec)); sys.setText(cfg.systemPrompt);
        search.setText(""); family = ""; shown = PAGE;
        models = ModelCatalog.fromJson(modelPrefs().getString(cacheKey(), "[]"));
        loading = false;
        refreshModels();
    }

    private SharedPreferences modelPrefs() { return getSharedPreferences("ai_hybrid_models", MODE_PRIVATE); }
    private String cacheKey() { return slots[slotIdx] + ":" + cfg.providerId; }

    private void saveForm() {
        cfg.providerId = Providers.ALL[provSp.getSelectedItemPosition()].id;
        cfg.apiKey = key.getText().toString();
        cfg.baseUrl = base.getText().toString();
        cfg.model = model.getText().toString();
        cfg.systemPrompt = sys.getText().toString();
        try { cfg.temperature = Float.parseFloat(temp.getText().toString().trim()); } catch (Exception e) { cfg.temperature = 0.3f; }
        try { cfg.maxTokens = Integer.parseInt(maxTok.getText().toString().trim()); } catch (Exception e) { cfg.maxTokens = 2048; }
        try { cfg.timeoutSec = Integer.parseInt(timeout.getText().toString().trim()); } catch (Exception e) { cfg.timeoutSec = 60; }
        cfg.save(this);
        key.setText(cfg.apiKey); base.setText(cfg.baseUrl); // tampilkan versi yang sudah dibersihkan
    }

    private void pasteKey() {
        try {
            android.content.ClipboardManager cm = (android.content.ClipboardManager) getSystemService(CLIPBOARD_SERVICE);
            CharSequence t = cm.hasPrimaryClip() ? cm.getPrimaryClip().getItemAt(0).coerceToText(this) : null;
            if (t == null || t.length() == 0) { Ui.toast(this, "Clipboard kosong."); return; }
            key.setText(ApiConfig.cleanKey(t.toString()));
        } catch (Throwable e) { Ui.toast(this, "Tidak bisa membaca clipboard."); }
    }

    // ---------- aksi jaringan (hanya saat tombol ditekan) ----------
    private void testAndSync() { run(true); }
    private void syncOnly() { run(false); }

    private void run(final boolean alsoTest) {
        if (busy) return;
        saveForm();
        if (cfg.apiKey.length() == 0 && !cfg.providerId.equals("ollama")) { setStatus(false, "API key masih kosong."); return; }
        if (cfg.baseUrl.length() == 0) { setStatus(false, "Base URL kosong (wajib untuk provider Custom)."); return; }
        busy = true;
        status.setText("Menghubungi " + Providers.byId(cfg.providerId).name + "..."); status.setVisibility(View.VISIBLE);
        status.setBackgroundDrawable(round(CARD, 12));
        final ApiConfig c = cfg;
        Bg.run(new Bg.Work<String[]>() { public String[] run() throws Exception {
            Providers.P p = Providers.byId(c.providerId);
            List<ModelCatalog.Model> all;
            String syncErr = "";
            try { all = ModelCatalog.fetch(p.type, c.baseUrl, c.apiKey, c.timeoutSec); }
            catch (Throwable t) { all = new ArrayList<ModelCatalog.Model>(); syncErr = Http.explain(t); if (!alsoTest) throw new Exception(syncErr); }
            List<ModelCatalog.Model> chat = ModelCatalog.chatModels(all);
            String note = "";
            if (!chat.isEmpty() && (c.model.length() == 0 || !ModelCatalog.contains(chat, c.model))) {
                String pick = pickDefault(c.providerId, chat);
                note = c.model.length() == 0 ? "Model dipilih otomatis: " + pick + ". " : "Model '" + c.model + "' tidak ada di daftar, diganti otomatis ke " + pick + ". ";
                c.model = pick;
            }
            if (!all.isEmpty()) modelPrefs().edit().putString(slots[slotIdx] + ":" + c.providerId, ModelCatalog.toJson(all)).commit();
            c.save(AiSettingsActivity.this);
            String reply = "";
            if (alsoTest) {
                try { reply = AICoreEngine.testRaw(c); }
                catch (Throwable t) { return new String[] {"ERR", Http.explain(t) + (syncErr.length() > 0 ? " (sinkron: " + syncErr + ")" : ""), String.valueOf(all.size())}; }
            }
            String msg = alsoTest ? "Koneksi berhasil ke " + c.model + " (Respon: " + reply + ") - " : "";
            msg += all.isEmpty() ? "daftar model tidak tersedia dari provider ini (" + syncErr + "), ketik model manual di Pengaturan lanjutan." : all.size() + " model disinkronkan. ";
            return new String[] {"OK", note + msg, String.valueOf(all.size())};
        }}, new Bg.Done<String[]>() { public void done(String[] r, Throwable e) {
            busy = false;
            if (r == null) { setStatus(false, Http.explain(e)); return; }
            setStatus(r[0].equals("OK"), r[1]);
            cfg = ApiConfig.load(AiSettingsActivity.this, slots[slotIdx]);
            loading = true; model.setText(cfg.model); loading = false;
            models = ModelCatalog.fromJson(modelPrefs().getString(cacheKey(), "[]"));
            refreshModels();
        }});
    }

    /** Pilih default yang masuk akal: Gemini prefer 'flash' non-lite/preview, lainnya model teratas; hindari tts/image/embedding. */
    static String pickDefault(String provider, List<ModelCatalog.Model> chat) {
        String[] bad = {"tts", "image", "embed", "transcribe", "audio", "vision", "live", "moderation", "whisper", "dall", "imagen", "veo"};
        List<ModelCatalog.Model> ok = new ArrayList<ModelCatalog.Model>();
        for (ModelCatalog.Model m : chat) {
            boolean skip = false;
            for (String b : bad) if (m.id.toLowerCase().contains(b)) skip = true;
            if (!skip) ok.add(m);
        }
        if (ok.isEmpty()) ok = chat;
        if (provider.equals("gemini")) {
            for (ModelCatalog.Model m : ok) if (m.id.contains("flash") && !m.id.contains("lite") && !m.id.contains("preview") && !m.id.contains("customtools")) return m.id;
            for (ModelCatalog.Model m : ok) if (m.id.contains("flash")) return m.id;
        }
        return ok.get(0).id;
    }

    // ---------- daftar model ----------
    private void refreshModels() {
        List<ModelCatalog.Model> chat = ModelCatalog.chatModels(models);
        count.setText(chat.isEmpty() ? "Belum disinkronkan - tekan Sinkronkan API" : chat.size() + " model tersedia");
        String cur = cfg.model == null ? "" : cfg.model;
        activeName.setText(cur.length() == 0 ? "(belum dipilih)" : nameOf(cur));
        activeId.setText(cur);
        chips.removeAllViews();
        addChip("Semua", "");
        for (String f : ModelCatalog.families(chat, 8)) addChip(f, f);
        renderList();
    }

    private String nameOf(String id) {
        for (ModelCatalog.Model m : models) if (m.id.equals(id)) return m.name;
        return id;
    }

    private void addChip(final String label, final String fam) {
        TextView t = Ui.text(this, label);
        boolean on = fam.equals(family);
        t.setBackgroundDrawable(round(on ? SEL_BG : 0xFF262A38, 18));
        t.setPadding(Ui.dp(this, 14), Ui.dp(this, 8), Ui.dp(this, 14), Ui.dp(this, 8));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
        lp.rightMargin = Ui.dp(this, 8); lp.topMargin = Ui.dp(this, 8); lp.bottomMargin = Ui.dp(this, 4);
        t.setLayoutParams(lp);
        t.setOnClickListener(new View.OnClickListener() { public void onClick(View v) { family = fam; shown = PAGE; refreshChipsAndList(); }});
        chips.addView(t);
    }

    private void refreshChipsAndList() { refreshModels(); }

    private void renderList() {
        list.removeAllViews();
        List<ModelCatalog.Model> f = ModelCatalog.filter(ModelCatalog.chatModels(models), search.getText().toString(), family);
        for (int i = 0; i < f.size() && i < shown; i++) list.addView(row(f.get(i)));
        moreBtn.setText(f.size() > shown ? "Tampilkan lebih banyak (" + (f.size() - shown) + " lagi)" : (f.isEmpty() && !models.isEmpty() ? "Tidak ada model yang cocok" : ""));
        moreBtn.setVisibility(moreBtn.getText().length() == 0 ? View.GONE : View.VISIBLE);
    }

    private View row(final ModelCatalog.Model m) {
        LinearLayout r = new LinearLayout(this);
        r.setOrientation(LinearLayout.VERTICAL);
        boolean sel = m.id.equals(cfg.model);
        r.setBackgroundDrawable(round(sel ? SEL_BG : 0xFF20232F, 14));
        int pd = Ui.dp(this, 12);
        r.setPadding(pd, Ui.dp(this, 10), pd, Ui.dp(this, 10));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = Ui.dp(this, 8);
        r.setLayoutParams(lp);
        LinearLayout top = new LinearLayout(this);
        TextView n = Ui.text(this, m.name); n.setTextSize(15);
        top.addView(n, new LinearLayout.LayoutParams(0, -2, 1));
        if (m.ctxLabel().length() > 0) { TextView c = Ui.text(this, m.ctxLabel()); c.setTextColor(Ui.MUTED); c.setTextSize(12); top.addView(c); }
        r.addView(top);
        TextView id = Ui.text(this, m.id); id.setTypeface(Typeface.MONOSPACE); id.setTextColor(ACCENT); id.setTextSize(13);
        r.addView(id);
        if (m.desc.length() > 0) {
            TextView d = Ui.text(this, m.desc); d.setTextColor(Ui.MUTED); d.setTextSize(12); d.setMaxLines(2);
            d.setEllipsize(android.text.TextUtils.TruncateAt.END);
            r.addView(d);
        }
        r.setOnClickListener(new View.OnClickListener() { public void onClick(View v) {
            cfg.model = m.id; model.setText(m.id);
            cfg.apiKey = ApiConfig.cleanKey(key.getText().toString());
            cfg.save(AiSettingsActivity.this);
            refreshModels();
            setStatus(true, "Model aktif: " + m.id + " (tekan Tes Koneksi untuk memastikan).");
        }});
        return r;
    }
}
