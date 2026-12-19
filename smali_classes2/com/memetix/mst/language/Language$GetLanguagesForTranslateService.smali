.class final Lcom/memetix/mst/language/Language$GetLanguagesForTranslateService;
.super Lcom/memetix/mst/MicrosoftTranslatorAPI;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/memetix/mst/language/Language;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GetLanguagesForTranslateService"
.end annotation

.field private static final SERVICE_URL:Ljava/lang/String; = "http://api.microsofttranslator.com/V2/Ajax.svc/GetLanguagesForTranslate?"

.method private constructor <init>()V
    .registers 3

    move-object v0, p0

    move-object v1, v0

    invoke-direct {v1}, Lcom/memetix/mst/MicrosoftTranslatorAPI;-><init>()V

    return-void
.end method

.method public static execute()[Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {}, Lcom/memetix/mst/language/Language$GetLanguagesForTranslateService;->validateServiceState()V

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    move-object v0, v2

    new-instance v2, Ljava/net/URL;

    move-object v8, v2

    move-object v2, v8

    move-object v3, v8

    new-instance v4, Ljava/lang/StringBuilder;

    move-object v8, v4

    move-object v4, v8

    move-object v5, v8

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "http://api.microsofttranslator.com/V2/Ajax.svc/GetLanguagesForTranslate?"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/memetix/mst/language/Language$GetLanguagesForTranslateService;->apiKey:Ljava/lang/String;

    if-eqz v5, :cond_51

    new-instance v5, Ljava/lang/StringBuilder;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "appId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/memetix/mst/language/Language$GetLanguagesForTranslateService;->apiKey:Ljava/lang/String;

    const-string v7, "UTF-8"

    invoke-static {v6, v7}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_3c
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    move-object v1, v2

    move-object v2, v1

    invoke-static {v2}, Lcom/memetix/mst/language/Language$GetLanguagesForTranslateService;->retrieveStringArr(Ljava/net/URL;)[Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    move-object v2, v0

    move-object v0, v2

    return-object v0

    :cond_51
    const-string v5, ""

    goto :goto_3c
.end method
