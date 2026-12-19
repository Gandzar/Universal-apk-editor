package ai.hybrid;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.net.UnknownHostException;

/** HTTP minimal (tanpa dependensi Android) + pesan error yang ramah. */
public final class Http {
    public static final class HttpException extends Exception {
        public final int code; public final String body;
        public HttpException(int code, String body) { super("HTTP " + code); this.code = code; this.body = body; }
    }

    private Http() {}

    public static String post(String url, String body, String[][] headers, int timeoutSec) throws Exception {
        return send("POST", url, body, headers, timeoutSec);
    }

    public static String get(String url, String[][] headers, int timeoutSec) throws Exception {
        return send("GET", url, null, headers, timeoutSec);
    }

    private static String send(String method, String url, String body, String[][] headers, int timeoutSec) throws Exception {
        HttpURLConnection con = (HttpURLConnection) new URL(url).openConnection();
        try {
            con.setRequestMethod(method);
            con.setConnectTimeout(timeoutSec * 1000);
            con.setReadTimeout(timeoutSec * 1000);
            for (String[] h : headers) con.setRequestProperty(h[0], h[1]);
            if (body != null) {
                con.setDoOutput(true);
                con.setRequestProperty("Content-Type", "application/json");
                OutputStream os = con.getOutputStream();
                os.write(body.getBytes("UTF-8"));
                os.close();
            }
            int code = con.getResponseCode();
            InputStream in = code >= 400 ? con.getErrorStream() : con.getInputStream();
            String txt = readAll(in);
            if (code >= 400) throw new HttpException(code, txt);
            return txt;
        } finally {
            con.disconnect();
        }
    }

    static String readAll(InputStream in) throws Exception {
        if (in == null) return "";
        BufferedReader r = new BufferedReader(new InputStreamReader(in, "UTF-8"));
        StringBuilder sb = new StringBuilder();
        char[] buf = new char[4096];
        int n;
        while ((n = r.read(buf)) > 0) sb.append(buf, 0, n);
        r.close();
        return sb.toString();
    }

    /** Terjemahkan error jaringan/HTTP menjadi pesan yang bisa ditindaklanjuti pengguna. */
    public static String explain(Throwable t) {
        if (t instanceof HttpException) {
            HttpException h = (HttpException) t;
            String b = h.body == null ? "" : h.body;
            String low = b.toLowerCase();
            String snippet = b.length() > 160 ? b.substring(0, 160) : b;
            if (h.code == 401 || (h.code == 400 && (low.contains("api key not valid") || low.contains("api_key_invalid"))))
                return "API key ditolak (" + h.code + "). Periksa key: salin ulang tanpa spasi/enter, dan pastikan provider-nya benar.";
            if (h.code == 403) return "Akses ditolak (403). Key belum punya izin untuk API/model ini, atau wilayah/billing belum aktif.";
            if (h.code == 404) return "Tidak ditemukan (404). Base URL atau nama model salah.";
            if (h.code == 429) return "Kuota/rate limit habis (429). Tunggu sebentar atau cek kuota akun.";
            if (h.code >= 500) return "Server provider bermasalah (" + h.code + "). Coba lagi nanti.";
            return "Error " + h.code + ": " + snippet;
        }
        if (t instanceof UnknownHostException) return "Host tidak ditemukan / tidak ada internet. Periksa koneksi dan Base URL.";
        if (t instanceof SocketTimeoutException) return "Waktu habis (timeout). Naikkan Timeout atau cek koneksi.";
        if (t instanceof java.net.ConnectException) return "Tidak bisa terhubung ke server. Periksa Base URL/port (untuk Ollama: alamat IP perangkat server).";
        if (t instanceof java.net.MalformedURLException) return "Base URL tidak valid (harus diawali http:// atau https://).";
        String m = t.getMessage();
        return m == null ? t.toString() : m;
    }
}
