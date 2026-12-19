package ai.hybrid;

import android.app.Activity;
import android.content.Intent;

/** Perintah suara lokal (tanpa jaringan): hasil STT dipetakan ke navigasi aplikasi. */
public final class VoiceCommands {
    /** @return true bila ucapan ditangani sebagai perintah navigasi. */
    public static boolean route(Activity a, String said) {
        String s = said.toLowerCase();
        Class<?> target = null;
        if (s.contains("pengaturan") || s.contains("setting")) target = AiSettingsActivity.class;
        else if (s.contains("kode") || s.contains("edit") || s.contains("debug") || s.contains("build")) target = AiCodeActivity.class;
        else if (s.contains("cari") || s.contains("search")) target = AiSearchActivity.class;
        else if (s.contains("hub") || s.contains("beranda")) target = AiHubActivity.class;
        else if (s.contains("manual") || s.contains("apk editor")) {
            try {
                a.startActivity(new Intent().setClassName(a, "com.gmail.heagoo.apkeditor.MainActivity"));
                return true;
            } catch (Throwable t) { return false; }
        }
        if (target == null) return false;
        a.startActivity(new Intent(a, target));
        return true;
    }
}
