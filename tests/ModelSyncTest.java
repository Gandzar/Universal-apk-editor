import ai.hybrid.*;
import com.sun.net.httpserver.*;
import java.net.InetSocketAddress;
import java.util.*;

public class ModelSyncTest {
    static int fail = 0;
    static void check(String n, boolean ok) { System.out.println((ok ? "PASS " : "FAIL ") + n); if (!ok) fail++; }
    static void reply(HttpExchange x, int code, String body) throws Exception {
        byte[] b = body.getBytes("UTF-8"); x.sendResponseHeaders(code, b.length); x.getResponseBody().write(b); x.close();
    }
    public static void main(String[] a) throws Exception {
        HttpServer s = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
        s.createContext("/v1beta/models", new HttpHandler() { public void handle(HttpExchange x) throws java.io.IOException { try { h(x); } catch (java.io.IOException e) { throw e; } catch (Exception e) { throw new RuntimeException(e); } }
  void h(HttpExchange x) throws Exception {
            String q = x.getRequestURI().getQuery();
            if (!q.contains("key=GOODKEY")) { reply(x, 400, "{\"error\":{\"message\":\"API key not valid. Please pass a valid API key.\",\"status\":\"INVALID_ARGUMENT\"}}"); return; }
            if (q.contains("pageToken=p2")) reply(x, 200, "{\"models\":[{\"name\":\"models/gemini-3.5-flash-lite\",\"displayName\":\"Gemini 3.5 Flash Lite\",\"inputTokenLimit\":1048576,\"supportedGenerationMethods\":[\"generateContent\"]},{\"name\":\"models/text-embedding-9\",\"supportedGenerationMethods\":[\"embedContent\"]}]}");
            else reply(x, 200, "{\"models\":[{\"name\":\"models/gemini-3.8-flash\",\"displayName\":\"Gemini 3.8 Flash\",\"description\":\"Cepat\",\"inputTokenLimit\":1048576,\"supportedGenerationMethods\":[\"generateContent\",\"countTokens\"]},{\"name\":\"models/gemini-4-neon\",\"displayName\":\"Gemini 4 Neon\",\"inputTokenLimit\":1048576,\"supportedGenerationMethods\":[\"generateContent\"]}],\"nextPageToken\":\"p2\"}");
        }});
        s.createContext("/oa/models", new HttpHandler() { public void handle(HttpExchange x) throws java.io.IOException { try { h(x); } catch (java.io.IOException e) { throw e; } catch (Exception e) { throw new RuntimeException(e); } }
  void h(HttpExchange x) throws Exception {
            if (!"Bearer sk-ok".equals(x.getRequestHeaders().getFirst("Authorization"))) { reply(x, 401, "{\"error\":\"bad\"}"); return; }
            reply(x, 200, "{\"data\":[{\"id\":\"gpt-4o\"},{\"id\":\"gpt-4o-mini\"},{\"id\":\"deepseek-chat\"},{\"id\":\"openai/gpt-4o\",\"name\":\"GPT-4o\",\"context_length\":128000,\"description\":\"d\"}]}");
        }});
        s.createContext("/an/v1/models", new HttpHandler() { public void handle(HttpExchange x) throws java.io.IOException { try { h(x); } catch (java.io.IOException e) { throw e; } catch (Exception e) { throw new RuntimeException(e); } }
  void h(HttpExchange x) throws Exception {
            if (!"ant-ok".equals(x.getRequestHeaders().getFirst("x-api-key")) || x.getRequestHeaders().getFirst("anthropic-version") == null) { reply(x, 401, "{}"); return; }
            reply(x, 200, "{\"data\":[{\"id\":\"claude-sonnet-5-5\",\"display_name\":\"Claude Sonnet 5.5\"},{\"id\":\"claude-haiku-5-5\",\"display_name\":\"Claude Haiku 5.5\"}]}");
        }});
        s.createContext("/oa/chat/completions", new HttpHandler() { public void handle(HttpExchange x) throws java.io.IOException { try { h(x); } catch (java.io.IOException e) { throw e; } catch (Exception e) { throw new RuntimeException(e); } }
  void h(HttpExchange x) throws Exception {
            reply(x, 200, "{\"choices\":[{\"message\":{\"content\":\"OK\"}}]}");
        }});
        s.createContext("/slow429", new HttpHandler() { public void handle(HttpExchange x) throws java.io.IOException { try { h(x); } catch (java.io.IOException e) { throw e; } catch (Exception e) { throw new RuntimeException(e); } }
  void h(HttpExchange x) throws Exception { reply(x, 429, "{}"); }});
        s.start();
        String base = "http://127.0.0.1:" + s.getAddress().getPort();

        List<ModelCatalog.Model> g = ModelCatalog.fetch(Providers.T_GEMINI, base, "GOODKEY", 5);
        check("gemini pagination merges pages (4 models)", g.size() == 4);
        check("gemini strips models/ prefix", ModelCatalog.contains(g, "gemini-3.5-flash-lite"));
        check("gemini embed excluded from chat list", ModelCatalog.chatModels(g).size() == 3);
        check("gemini ctx label 1M", g.get(0).ctxLabel().equals("1M ctx") || ModelCatalog.chatModels(g).get(0).ctxLabel().equals("1M ctx"));
        check("sorted newest first", g.get(0).id.compareTo(g.get(1).id) >= 0);
        try { ModelCatalog.fetch(Providers.T_GEMINI, base, "BADKEY", 5); check("bad gemini key throws", false); }
        catch (Throwable t) { check("bad gemini key -> friendly message", Http.explain(t).contains("API key ditolak")); }
        List<ModelCatalog.Model> o = ModelCatalog.fetch(Providers.T_OPENAI, base + "/oa", "sk-ok", 5);
        check("openai-compatible list (4)", o.size() == 4);
        check("openrouter fields", o.get(0).id != null && ModelCatalog.contains(o, "openai/gpt-4o"));
        try { ModelCatalog.fetch(Providers.T_OPENAI, base + "/oa", "wrong", 5); check("401 throws", false); }
        catch (Throwable t) { check("401 -> ditolak message", Http.explain(t).contains("401")); }
        List<ModelCatalog.Model> an = ModelCatalog.fetch(Providers.T_ANTHROPIC, base + "/an", "ant-ok", 5);
        check("anthropic list + headers", an.size() == 2 && an.get(0).name.startsWith("Claude"));
        check("filter search 'flash lite'", ModelCatalog.filter(g, "flash lite", "").size() == 1);
        check("filter family gemini-3.8", ModelCatalog.filter(g, "", "gemini-3.8").size() == 1);
        check("families includes gemini-3.5", ModelCatalog.families(ModelCatalog.chatModels(g), 8).contains("gemini-3.5"));
        check("json cache roundtrip", ModelCatalog.fromJson(ModelCatalog.toJson(g)).size() == 4);
        ApiConfig c = new ApiConfig(); c.slot = "primary"; c.providerId = "openai"; c.baseUrl = base + "/oa"; c.model = "gpt-4o"; c.apiKey = "sk-ok"; c.systemPrompt = ""; c.timeoutSec = 5; c.maxTokens = 50; c.temperature = 0.1f;
        check("testRaw returns OK", AICoreEngine.testRaw(c).equals("OK"));
        try { Http.get(base + "/slow429", new String[][] {}, 5); } catch (Throwable t) { check("429 message", Http.explain(t).contains("429")); }
        check("explain UnknownHost", Http.explain(new java.net.UnknownHostException("x")).contains("Host"));
        check("explain Timeout", Http.explain(new java.net.SocketTimeoutException()).contains("timeout"));
        check("cleanKey strips whitespace/newline/quotes/Bearer", ApiConfig.cleanKey("  \"Bearer sk-abc\n def \u200B\"  ").equals("sk-abcdef"));
        check("cleanKey key= prefix", ApiConfig.cleanKey("key=AIzaXYZ").equals("AIzaXYZ"));
        check("cleanBase adds https", ApiConfig.cleanBase("api.deepseek.com/v1/ ").equals("https://api.deepseek.com/v1"));
        check("cleanBase local http", ApiConfig.cleanBase("192.168.1.5:11434/v1").equals("http://192.168.1.5:11434/v1"));
        check("cleanBase keeps scheme", ApiConfig.cleanBase("http://127.0.0.1:11434/v1").equals("http://127.0.0.1:11434/v1"));
        s.stop(0);
        System.out.println(fail == 0 ? "ALL PASS" : fail + " FAIL");
        System.exit(fail == 0 ? 0 : 1);
    }
}
