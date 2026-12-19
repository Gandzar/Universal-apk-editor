package ai.hybrid;

import android.graphics.Color;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.style.BackgroundColorSpan;
import java.util.ArrayList;
import java.util.List;

/** Diff per baris (LCS). Hijau = ditambah, merah = dihapus. */
public final class DiffUtil {
    public static CharSequence diff(String a, String b) {
        String[] x = a.split("\n", -1), y = b.split("\n", -1);
        int n = x.length, m = y.length;
        SpannableStringBuilder sb = new SpannableStringBuilder();
        if ((long) n * m > 4000000L) { // terlalu besar untuk LCS: tampilkan ringkas
            sb.append("File besar: diff ringkas.\n-").append(String.valueOf(n)).append(" baris, +").append(String.valueOf(m)).append(" baris\n");
            return sb;
        }
        int[][] l = new int[n + 1][m + 1];
        for (int i = n - 1; i >= 0; i--)
            for (int j = m - 1; j >= 0; j--)
                l[i][j] = x[i].equals(y[j]) ? l[i + 1][j + 1] + 1 : Math.max(l[i + 1][j], l[i][j + 1]);
        int i = 0, j = 0, changes = 0;
        List<String> ctx = new ArrayList<String>();
        while (i < n || j < m) {
            if (i < n && j < m && x[i].equals(y[j])) { i++; j++; continue; }
            if (j < m && (i == n || l[i][j + 1] >= l[i + 1][j])) { add(sb, "+ " + y[j], 0x5500AA00); j++; changes++; }
            else { add(sb, "- " + x[i], 0x55CC0000); i++; changes++; }
        }
        if (changes == 0) sb.append("(tidak ada perubahan)");
        return sb;
    }
    private static void add(SpannableStringBuilder sb, String line, int color) {
        int s = sb.length();
        sb.append(line).append('\n');
        sb.setSpan(new BackgroundColorSpan(color), s, sb.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
    }
}
