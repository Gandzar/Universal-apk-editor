package ai.hybrid;

import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import java.lang.annotation.ElementType;

/** Tandai method `String nama(JSONObject args)` sebagai tool LLM. Daftarkan lewat ToolRegistry.register(obj). */
@Retention(RetentionPolicy.RUNTIME)
@Target(ElementType.METHOD)
public @interface AiTool {
    String name();
    String description();
}
