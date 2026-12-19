package ai.hybrid;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.util.Base64;
import java.security.SecureRandom;
import javax.crypto.Cipher;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/**
 * Enkripsi API key. API 23+: kunci AES-GCM di Android Keystore.
 * API lebih lama: kunci AES acak di penyimpanan privat aplikasi (lebih lemah, tapi tetap terenkripsi di disk).
 */
public final class SecureStore {
    private SecureStore() {}

    public static String encrypt(Context c, String plain) {
        if (plain == null || plain.length() == 0) return "";
        try {
            if (Build.VERSION.SDK_INT >= 23) return "k1:" + SecureStore23.encrypt(plain);
            return "f1:" + fallback(c, true, plain);
        } catch (Throwable t) {
            return "";
        }
    }

    public static String decrypt(Context c, String enc) {
        if (enc == null || enc.length() < 3) return "";
        try {
            if (enc.startsWith("k1:") && Build.VERSION.SDK_INT >= 23) return SecureStore23.decrypt(enc.substring(3));
            if (enc.startsWith("f1:")) return fallback(c, false, enc.substring(3));
        } catch (Throwable t) { /* key tidak bisa dibaca -> anggap belum dikonfigurasi */ }
        return "";
    }

    private static String fallback(Context c, boolean enc, String data) throws Exception {
        SharedPreferences sp = c.getApplicationContext().getSharedPreferences("ai_hybrid_fk", Context.MODE_PRIVATE);
        String k = sp.getString("k", null);
        if (k == null) {
            byte[] kb = new byte[16];
            new SecureRandom().nextBytes(kb);
            k = Base64.encodeToString(kb, Base64.NO_WRAP);
            sp.edit().putString("k", k).commit();
        }
        SecretKeySpec key = new SecretKeySpec(Base64.decode(k, Base64.NO_WRAP), "AES");
        if (enc) {
            byte[] iv = new byte[16];
            new SecureRandom().nextBytes(iv);
            Cipher ci = Cipher.getInstance("AES/CBC/PKCS5Padding");
            ci.init(Cipher.ENCRYPT_MODE, key, new javax.crypto.spec.IvParameterSpec(iv));
            byte[] ct = ci.doFinal(data.getBytes("UTF-8"));
            byte[] all = new byte[iv.length + ct.length];
            System.arraycopy(iv, 0, all, 0, iv.length);
            System.arraycopy(ct, 0, all, iv.length, ct.length);
            return Base64.encodeToString(all, Base64.NO_WRAP);
        }
        byte[] all = Base64.decode(data, Base64.NO_WRAP);
        Cipher ci = Cipher.getInstance("AES/CBC/PKCS5Padding");
        ci.init(Cipher.DECRYPT_MODE, key, new javax.crypto.spec.IvParameterSpec(all, 0, 16));
        return new String(ci.doFinal(all, 16, all.length - 16), "UTF-8");
    }
}
