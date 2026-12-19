package ai.hybrid;

public final class AiResult {
    public final boolean ok;
    public final String text;
    public final String info; // provider/slot yang dipakai atau alasan offline
    private AiResult(boolean ok, String text, String info) { this.ok = ok; this.text = text; this.info = info; }
    public static AiResult ok(String t, String info) { return new AiResult(true, t, info); }
    /** Fallback ke mode manual: bukan error, hanya pesan. */
    public static AiResult offline(String why) { return new AiResult(false, "", why); }
}
