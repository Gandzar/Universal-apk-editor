package ai.hybrid;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.speech.RecognizerIntent;
import android.speech.tts.TextToSpeech;
import android.view.View;
import android.widget.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** Chat AI dengan riwayat SQLite, STT (suara -> teks), TTS, perintah suara navigasi, dan tool read-only. */
public class AiChatActivity extends Activity {
    private static final int REQ_STT = 77;
    private static final String SESSION = "chat";
    private ChatDb db;
    private TextView log;
    private EditText input;
    private TextToSpeech tts;
    private boolean speak;
    private boolean ttsReady;

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        db = new ChatDb(this);
        LinearLayout p = Ui.page(this, "Chat AI");
        p.addView(Ui.label(this, ModeManager.aiActive(this) ? "AI aktif: " + ModeManager.label(ModeManager.getMode(this))
            : "AI nonaktif - nyalakan Master AI dan pilih mode di AI Studio."));
        log = Ui.text(this, "");
        log.setTextIsSelectable(true);
        p.addView(log);
        input = Ui.edit(this, "Tulis pesan atau perintah...", "", true);
        p.addView(input);
        LinearLayout row = new LinearLayout(this);
        row.addView(Ui.button(this, "Kirim", new View.OnClickListener() { public void onClick(View v) { send(input.getText().toString()); }}));
        row.addView(Ui.button(this, "Mic", new View.OnClickListener() { public void onClick(View v) { listen(); }}));
        row.addView(Ui.button(this, "Suara: OFF", new View.OnClickListener() { public void onClick(View v) {
            speak = !speak; ((Button) v).setText("Suara: " + (speak ? "ON" : "OFF")); if (speak) initTts(); }}));
        p.addView(row);
        LinearLayout row2 = new LinearLayout(this);
        row2.addView(Ui.button(this, "Saran lanjutan", new View.OnClickListener() { public void onClick(View v) { suggest(); }}));
        row2.addView(Ui.button(this, "Hapus riwayat", new View.OnClickListener() { public void onClick(View v) {
            db.clear(SESSION); log.setText(""); }}));
        p.addView(row2);
        for (Msg m : db.context(SESSION, 4000)) append(m.role.equals("user") ? "Anda" : "AI", m.content);
    }

    private void append(String who, String s) { log.append(who + ": " + s + "\n\n"); }

    private void send(final String text) {
        final String t = text.trim();
        if (t.length() == 0) return;
        input.setText("");
        append("Anda", t);
        if (VoiceCommands.route(this, t) && t.length() < 40) return; // perintah navigasi singkat
        db.add(SESSION, "user", t);
        Bg.run(new Bg.Work<AiResult>() { public AiResult run() {
            return AICoreEngine.chat(AiChatActivity.this, db.context(SESSION, 6000), true);
        }}, new Bg.Done<AiResult>() { public void done(AiResult r, Throwable e) {
            if (r == null) { append("Sistem", "Error: " + e); return; }
            if (!r.ok) { append("Sistem", r.info); return; }
            db.add(SESSION, "assistant", r.text);
            append("AI", r.text);
            if (speak && ttsReady) tts.speak(r.text, TextToSpeech.QUEUE_FLUSH, null);
        }});
    }

    private void suggest() {
        final String partial = input.getText().toString();
        Bg.run(new Bg.Work<AiResult>() { public AiResult run() {
            return AiAutoFill.suggest(AiChatActivity.this, "pesan chat", partial, "asisten pemrograman APK");
        }}, new Bg.Done<AiResult>() { public void done(AiResult r, Throwable e) {
            if (r != null && r.ok) input.setText(r.text.trim()); else Ui.toast(AiChatActivity.this, r == null ? "" + e : r.info);
        }});
    }

    private void listen() {
        try {
            Intent i = new Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH);
            i.putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL, RecognizerIntent.LANGUAGE_MODEL_FREE_FORM);
            startActivityForResult(i, REQ_STT);
        } catch (Throwable t) { Ui.toast(this, "Pengenal suara tidak tersedia di perangkat ini."); }
    }

    @Override protected void onActivityResult(int req, int res, Intent d) {
        super.onActivityResult(req, res, d);
        if (req == REQ_STT && res == RESULT_OK && d != null) {
            ArrayList<String> r = d.getStringArrayListExtra(RecognizerIntent.EXTRA_RESULTS);
            if (r != null && !r.isEmpty()) send(r.get(0));
        }
    }

    private void initTts() {
        if (tts != null) return;
        tts = new TextToSpeech(this, new TextToSpeech.OnInitListener() { public void onInit(int s) {
            ttsReady = s == TextToSpeech.SUCCESS;
            if (ttsReady) tts.setLanguage(new Locale("id", "ID"));
        }});
    }

    @Override protected void onDestroy() {
        if (tts != null) { tts.stop(); tts.shutdown(); }
        db.close();
        super.onDestroy();
    }
}
