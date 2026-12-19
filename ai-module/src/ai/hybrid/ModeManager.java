package ai.hybrid;

import android.content.Context;
import android.content.SharedPreferences;

/** Mode global: MANUAL (aplikasi asli), ASSISTED (AI + preview diff), AUTO (AI otomatis + snapshot). */
public final class ModeManager {
    public static final int MANUAL = 0, ASSISTED = 1, AUTO = 2;
    private static final String P = "ai_hybrid_mode";

    private ModeManager() {}

    private static SharedPreferences sp(Context c) {
        return c.getApplicationContext().getSharedPreferences(P, Context.MODE_PRIVATE);
    }

    public static boolean isMasterOn(Context c) { return sp(c).getBoolean("master", false); }
    public static void setMasterOn(Context c, boolean on) { sp(c).edit().putBoolean("master", on).commit(); }
    public static int getMode(Context c) { return sp(c).getInt("mode", MANUAL); }
    public static void setMode(Context c, int m) { sp(c).edit().putInt("mode", m).commit(); }

    /** AI aktif hanya jika master ON dan mode bukan MANUAL. */
    public static boolean aiActive(Context c) { return isMasterOn(c) && getMode(c) != MANUAL; }
    public static boolean isAuto(Context c) { return aiActive(c) && getMode(c) == AUTO; }

    public static String label(int m) {
        return m == ASSISTED ? "AI-Assisted" : m == AUTO ? "Full Auto AI" : "Manual";
    }
}
