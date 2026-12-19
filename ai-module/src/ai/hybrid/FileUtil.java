package ai.hybrid;

import java.io.*;

public final class FileUtil {
    public static String read(File f, int max) throws IOException {
        InputStream in = new FileInputStream(f);
        try {
            ByteArrayOutputStream o = new ByteArrayOutputStream();
            byte[] b = new byte[8192]; int n;
            while ((n = in.read(b)) > 0 && o.size() < max) o.write(b, 0, n);
            return new String(o.toByteArray(), "UTF-8");
        } finally { in.close(); }
    }
    public static void write(File f, String s) throws IOException {
        File p = f.getParentFile();
        if (p != null) p.mkdirs();
        OutputStream o = new FileOutputStream(f);
        try { o.write(s.getBytes("UTF-8")); } finally { o.close(); }
    }
    public static void copy(File a, File b) throws IOException {
        b.getParentFile().mkdirs();
        InputStream in = new FileInputStream(a);
        OutputStream o = new FileOutputStream(b);
        try { byte[] buf = new byte[8192]; int n; while ((n = in.read(buf)) > 0) o.write(buf, 0, n); }
        finally { in.close(); o.close(); }
    }
}
