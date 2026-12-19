package ai.hybrid;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** Riwayat chat lokal (SQLite) dengan pemangkasan konteks berdasar perkiraan token (~4 karakter/token). */
public final class ChatDb extends SQLiteOpenHelper {
    public ChatDb(Context c) { super(c.getApplicationContext(), "ai_hybrid_chat.db", null, 1); }
    @Override public void onCreate(SQLiteDatabase db) {
        db.execSQL("CREATE TABLE msg(id INTEGER PRIMARY KEY AUTOINCREMENT, session TEXT, role TEXT, content TEXT, ts INTEGER)");
    }
    @Override public void onUpgrade(SQLiteDatabase db, int o, int n) {}

    public void add(String session, String role, String content) {
        ContentValues v = new ContentValues();
        v.put("session", session); v.put("role", role); v.put("content", content); v.put("ts", System.currentTimeMillis());
        getWritableDatabase().insert("msg", null, v);
    }

    /** Ambil pesan terbaru yang muat dalam batas token. Pesan pertama selalu 'user'. */
    public List<Msg> context(String session, int maxTokens) {
        Cursor c = getReadableDatabase().rawQuery(
            "SELECT role, content FROM msg WHERE session=? ORDER BY id DESC LIMIT 60", new String[] {session});
        List<Msg> out = new ArrayList<Msg>();
        int used = 0;
        while (c.moveToNext()) {
            String ct = c.getString(1);
            used += ct.length() / 4 + 4;
            if (used > maxTokens && !out.isEmpty()) break;
            out.add(new Msg(c.getString(0), ct));
        }
        c.close();
        Collections.reverse(out);
        while (!out.isEmpty() && !out.get(0).role.equals("user")) out.remove(0);
        return out;
    }

    public void clear(String session) { getWritableDatabase().delete("msg", "session=?", new String[] {session}); }
}
