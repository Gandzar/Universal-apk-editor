package ai.hybrid;

public final class Msg {
    public final String role, content; // role: "user" | "assistant"
    public Msg(String role, String content) { this.role = role; this.content = content; }
}
