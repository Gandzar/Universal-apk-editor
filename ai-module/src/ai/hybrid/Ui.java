package ai.hybrid;

import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.*;

/** UI programatik (tanpa resource XML) agar modul tidak menyentuh resource aplikasi asli. */
public final class Ui {
    public static final int BG = 0xFF121212, FG = 0xFFEEEEEE, ACC = 0xFF3D7EFF, MUTED = 0xFF9AA0A6;

    public static int dp(Context c, int v) { return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f); }

    public static LinearLayout page(Activity a, String title) {
        ScrollView sv = new ScrollView(a);
        sv.setBackgroundColor(BG);
        LinearLayout root = new LinearLayout(a);
        root.setOrientation(LinearLayout.VERTICAL);
        int p = dp(a, 14);
        root.setPadding(p, p, p, p);
        sv.addView(root, new ViewGroup.LayoutParams(-1, -2));
        TextView t = new TextView(a);
        t.setText(title); t.setTextSize(22); t.setTextColor(FG); t.setTypeface(Typeface.DEFAULT_BOLD);
        root.addView(t);
        a.setContentView(sv);
        return root;
    }

    public static TextView label(Context c, String s) {
        TextView t = new TextView(c);
        t.setText(s); t.setTextColor(MUTED); t.setTextSize(13);
        t.setPadding(0, dp(c, 10), 0, dp(c, 2));
        return t;
    }

    public static TextView text(Context c, String s) {
        TextView t = new TextView(c);
        t.setText(s); t.setTextColor(FG); t.setTextSize(14);
        return t;
    }

    public static EditText edit(Context c, String hint, String val, boolean multi) {
        EditText e = new EditText(c);
        e.setHint(hint); e.setText(val == null ? "" : val);
        e.setTextColor(FG); e.setHintTextColor(0xFF666666); e.setTextSize(14);
        if (multi) {
            e.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
            e.setGravity(Gravity.TOP); e.setMinLines(4); e.setTypeface(Typeface.MONOSPACE);
        } else {
            e.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
            e.setSingleLine(true);
        }
        return e;
    }

    public static Button button(Context c, String s, View.OnClickListener l) {
        Button b = new Button(c);
        b.setText(s); b.setAllCaps(false); b.setOnClickListener(l);
        return b;
    }

    public static Spinner spinner(Context c, String[] items) {
        Spinner s = new Spinner(c);
        ArrayAdapter<String> ad = new ArrayAdapter<String>(c, android.R.layout.simple_spinner_item, items);
        ad.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        s.setAdapter(ad);
        return s;
    }

    public static void toast(Context c, String s) { Toast.makeText(c, s, Toast.LENGTH_LONG).show(); }
}
