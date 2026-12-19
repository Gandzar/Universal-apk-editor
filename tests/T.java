import ai.hybrid.*;
import java.io.File;
import org.json.JSONObject;

public class T {
    static final String W = System.getProperty("work", "/tmp/tp");
    static int fail = 0;
    static void check(String name, boolean ok) { System.out.println((ok ? "PASS " : "FAIL ") + name); if (!ok) fail++; }
    static PatchPlan plan(File r, String json) throws Exception { return PatchPlanner.plan(r, new JSONObject(json)); }

    public static void main(String[] a) throws Exception {
        File root = ProjectScanner.findRoot(new File(W + "/proj"));
        check("findRoot", root != null);
        String scan = ProjectScanner.scan(root);
        check("scan package", scan.contains("PACKAGE: com.gmail.heagoo.apkeditor.pro"));
        check("scan smali dirs", scan.contains("SMALI smali_classes4"));
        check("scan manifest activities", scan.contains("ai.hybrid.AiHubActivity"));
        System.out.println(scan.substring(0, Math.min(700, scan.length())) + "\n...");

        // --- ErrorAnalyzer
        String l1 = "smali/rizal/via/animation/main/ListViewAdapter.smali[346,0] missing EOF at '.class'\nCould not smali file: rizal/via/animation/main/ListViewAdapter.smali";
        java.util.List<ErrorAnalyzer.Loc> L = ErrorAnalyzer.locate(root, l1);
        check("locate smali[line,col]", !L.isEmpty() && L.get(0).line == 346 && L.get(0).file.getName().equals("ListViewAdapter.smali"));
        String l2 = "res/values/dimens.xml:8: error: Error: Fraction types not allowed (at 'abc_dialog_fixed_height_major' with value '80%').";
        L = ErrorAnalyzer.locate(root, l2);
        check("locate aapt res:line", !L.isEmpty() && L.get(0).line == 8 && L.get(0).file.getPath().endsWith("res/values/dimens.xml"));
        String l3 = "java.lang.RuntimeException\n\tat com.gmail.heagoo.apkeditor.SettingActivity.onCreate(SettingActivity.java:27)\nCaused by: java.lang.NullPointerException\n\tat com.gmail.heagoo.apkeditor.util.IconPickerPreference.<init>(IconPickerPreference.java:44)";
        L = ErrorAnalyzer.locate(root, l3);
        boolean frames = false; for (ErrorAnalyzer.Loc l : L) if (l.file.getName().equals("IconPickerPreference.smali")) frames = true;
        check("locate stack frame -> smali", frames);
        String l4 = "res/values/public.xml:1081: error: Public symbol layout/dummy_ae_3 declared here is not defined.";
        check("resourceNames Public symbol", ErrorAnalyzer.resourceNames(l4).contains("layout/dummy_ae_3"));
        String l5 = "java.lang.NoClassDefFoundError: Failed resolution of: Lai/hybrid/AiBootstrap;";
        L = ErrorAnalyzer.locate(root, l5);
        check("locate NoClassDef -> smali", !L.isEmpty() && L.get(0).file.getName().equals("AiBootstrap.smali"));
        String ctx = ErrorAnalyzer.buildContext(root, "smali/rizal/via/animation/main/ListViewAdapter.smali[40,0] error");
        check("context has numbered window", ctx.contains(">>   40|"));

        // --- Patch OK
        String good = "{\"summary\":\"tambah fitur halo\",\"changes\":[" +
          "{\"op\":\"manifest_merge\",\"permissions\":[\"android.permission.CAMERA\",\"android.permission.INTERNET\"],\"application_children\":[\"<activity android:name=\\\"com.example.hello.HelloActivity\\\" android:exported=\\\"false\\\"/>\"]}," +
          "{\"op\":\"values_merge\",\"entries\":[{\"type\":\"string\",\"name\":\"hello_title\",\"value\":\"Halo & selamat\"},{\"type\":\"color\",\"name\":\"hello_bg\",\"value\":\"#FF112233\"}]}," +
          "{\"op\":\"add_file\",\"kind\":\"layout\",\"name\":\"activity_hello\",\"content\":\"<?xml version=\\\"1.0\\\" encoding=\\\"utf-8\\\"?>\\n<LinearLayout xmlns:android=\\\"http://schemas.android.com/apk/res/android\\\" android:layout_width=\\\"match_parent\\\" android:layout_height=\\\"match_parent\\\" android:background=\\\"@color/hello_bg\\\">\\n<TextView android:id=\\\"@+id/hello_text\\\" android:layout_width=\\\"wrap_content\\\" android:layout_height=\\\"wrap_content\\\" android:text=\\\"@string/hello_title\\\"/>\\n</LinearLayout>\\n\"}," +
          "{\"op\":\"smali_class\",\"content\":\".class public Lcom/example/hello/HelloActivity;\\n.super Landroid/app/Activity;\\n\\n.method public constructor <init>()V\\n    .locals 0\\n\\n    invoke-direct {p0}, Landroid/app/Activity;-><init>()V\\n\\n    return-void\\n.end method\\n\"}" +
          "]}";
        File mf = new File(root, "AndroidManifest.xml");
        byte[] beforeManifest = java.nio.file.Files.readAllBytes(mf.toPath());
        PatchPlan p = plan(root, good);
        System.out.println("errors=" + p.errors + " warnings=" + p.warnings);
        check("good patch ok", p.ok());
        check("good patch 5 files", p.changes.size() == 5);
        boolean smaliPlaced = false; for (PatchPlan.Change c : p.changes) if (c.relPath.endsWith("com/example/hello/HelloActivity.smali")) { smaliPlaced = true; System.out.println("smali -> " + c.relPath); }
        check("smali auto-placed in smali*/", smaliPlaced);
        for (PatchPlan.Change c : p.changes) if (c.relPath.equals("AndroidManifest.xml")) {
            check("INTERNET already present -> not duplicated", c.after.split("android.permission.INTERNET").length == beforeManifest_count(new String(beforeManifest), "android.permission.INTERNET") + 1);
            check("manifest keeps original content", c.after.contains("com.gmail.heagoo.apkeditor.SettingActivity") && c.after.length() > c.before.length());
            check("CAMERA added once", c.after.split("android.permission.CAMERA").length - 1 == beforeManifest_count(c.before, "android.permission.CAMERA") + 1);
        }
        File tmpBatch = new File(W + "/batches");
        String id = PatchApplier.apply(p, tmpBatch, new PatchApplier.Backup() { public File backup(File f) throws Exception {
            File b = new File(W + "/bk/" + f.getName() + "." + System.nanoTime()); FileUtil.copy(f, b); return b; }});
        check("applied", new File(root, "res/layout/activity_hello.xml").isFile() && new File(root, "res/values/strings.xml").length() > 0);
        check("string escaped & present", FileUtil.read(new File(root, "res/values/strings.xml"), 9000000).contains("Halo &amp; selamat"));
        String undo = PatchApplier.undoLast(tmpBatch);
        System.out.println(undo);
        check("undo removes created files", !new File(root, "res/layout/activity_hello.xml").exists());
        check("undo restores manifest byte-exact", java.util.Arrays.equals(beforeManifest, java.nio.file.Files.readAllBytes(mf.toPath())));

        // --- Patch jahat / salah
        check("reject path traversal", !plan(root, "{\"changes\":[{\"op\":\"add_file\",\"path\":\"../../etc/x.txt\",\"content\":\"x\"}]}").ok());
        check("reject manifest overwrite via add_file", !plan(root, "{\"changes\":[{\"op\":\"add_file\",\"path\":\"AndroidManifest.xml\",\"content\":\"<manifest/>\",\"overwrite\":true}]}").ok());
        check("reject delete op", !plan(root, "{\"changes\":[{\"op\":\"delete\",\"path\":\"res/values/strings.xml\"}]}").ok());
        check("reject smali without .locals", !plan(root, "{\"changes\":[{\"op\":\"smali_class\",\"content\":\".class public Lx/Y;\\n.super Ljava/lang/Object;\\n.method public a()V\\n    return-void\\n.end method\\n\"}]}").ok());
        check("reject smali undefined label", !plan(root, "{\"changes\":[{\"op\":\"smali_class\",\"content\":\".class public Lx/Z;\\n.super Ljava/lang/Object;\\n.method public a()V\\n    .locals 0\\n    goto :nowhere\\n    return-void\\n.end method\\n\"}]}").ok());
        check("reject smali unclosed method", !plan(root, "{\"changes\":[{\"op\":\"smali_class\",\"content\":\".class public Lx/W;\\n.super Ljava/lang/Object;\\n.method public a()V\\n    .locals 0\\n    return-void\\n\"}]}").ok());
        check("reject invalid xml layout", !plan(root, "{\"changes\":[{\"op\":\"add_file\",\"kind\":\"layout\",\"name\":\"bad\",\"content\":\"<LinearLayout><x></LinearLayout>\"}]}").ok());
        check("reject uppercase res name", !plan(root, "{\"changes\":[{\"op\":\"add_file\",\"path\":\"res/layout/Bad.xml\",\"content\":\"<a/>\"}]}").ok());
        check("reject replace non-unique", !plan(root, "{\"changes\":[{\"op\":\"replace\",\"path\":\"AndroidManifest.xml\",\"find\":\"android:name\",\"replace\":\"x\"}]}").ok());
        check("reject existing smali class elsewhere", !plan(root, "{\"changes\":[{\"op\":\"smali_class\",\"content\":\".class public Lai/hybrid/AiBootstrap;\\n.super Ljava/lang/Object;\\n.method public a()V\\n    .locals 0\\n    return-void\\n.end method\\n\"}]}").ok());
        PatchPlan w = plan(root, "{\"changes\":[{\"op\":\"add_file\",\"kind\":\"layout\",\"name\":\"ref_missing\",\"content\":\"<TextView xmlns:android=\\\"http://schemas.android.com/apk/res/android\\\" android:text=\\\"@string/does_not_exist_zzz\\\"/>\"}]}");
        check("warn missing @string ref", w.ok() && w.warnings.toString().contains("@string/does_not_exist_zzz"));
        check("PatchParser fenced JSON", PatchParser.parse("Ini patch:\n```json\n{\"a\":{\"b\":\"}\"}}\n```\nselesai").has("a"));
        try { PatchParser.parse("{\"a\":"); check("PatchParser truncated", false); } catch (Exception e) { check("PatchParser truncated", true); }
        System.out.println(fail == 0 ? "ALL PASS" : fail + " FAIL");
        System.exit(fail == 0 ? 0 : 1);
    }
    static int beforeManifest_count(String s, String k) { return s.split(java.util.regex.Pattern.quote(k), -1).length - 1; }
}
