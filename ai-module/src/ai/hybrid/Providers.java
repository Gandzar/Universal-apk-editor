package ai.hybrid;

/** Preset provider. type: 0=OpenAI-compatible, 1=Anthropic, 2=Gemini. */
public final class Providers {
    public static final int T_OPENAI = 0, T_ANTHROPIC = 1, T_GEMINI = 2;

    public static final class P {
        public final String id, name, baseUrl, model;
        public final int type;
        P(String id, String name, int type, String baseUrl, String model) {
            this.id = id; this.name = name; this.type = type; this.baseUrl = baseUrl; this.model = model;
        }
    }

    public static final P[] ALL = new P[] {
        new P("anthropic", "Anthropic (Claude)", T_ANTHROPIC, "https://api.anthropic.com", "claude-sonnet-5-5"),
        new P("openai", "OpenAI (GPT)", T_OPENAI, "https://api.openai.com/v1", "gpt-4o"),
        new P("gemini", "Google (Gemini)", T_GEMINI, "https://generativelanguage.googleapis.com", "gemini-2.0-flash"),
        new P("deepseek", "DeepSeek", T_OPENAI, "https://api.deepseek.com/v1", "deepseek-chat"),
        new P("mistral", "Mistral", T_OPENAI, "https://api.mistral.ai/v1", "mistral-large-latest"),
        new P("openrouter", "OpenRouter", T_OPENAI, "https://openrouter.ai/api/v1", "openai/gpt-4o"),
        new P("ollama", "Ollama / Lokal", T_OPENAI, "http://127.0.0.1:11434/v1", "qwen2.5-coder"),
        new P("custom", "Custom (OpenAI-compatible)", T_OPENAI, "", ""),
    };

    public static P byId(String id) {
        for (P p : ALL) if (p.id.equals(id)) return p;
        return ALL[0];
    }

    public static String[] names() {
        String[] n = new String[ALL.length];
        for (int i = 0; i < ALL.length; i++) n[i] = ALL[i].name;
        return n;
    }
}
