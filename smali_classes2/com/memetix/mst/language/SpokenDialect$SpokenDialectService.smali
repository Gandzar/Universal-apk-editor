.class final Lcom/memetix/mst/language/SpokenDialect$SpokenDialectService;
.super Lcom/memetix/mst/MicrosoftTranslatorAPI;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/memetix/mst/language/SpokenDialect;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SpokenDialectService"
.end annotation

.field private static final SERVICE_URL:Ljava/lang/String; = "http://api.microsofttranslator.com/V2/Ajax.svc/GetLanguageNames?"

.method private constructor <init>()V
    .registers 3

    move-object v0, p0

    move-object v1, v0

    invoke-direct {v1}, Lcom/memetix/mst/MicrosoftTranslatorAPI;-><init>()V

    return-void
.end method

.method public static execute([Lcom/memetix/mst/language/SpokenDialect;Lcom/memetix/mst/language/Language;)[Ljava/lang/String;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    invoke-static {}, Lcom/memetix/mst/language/SpokenDialect$SpokenDialectService;->validateServiceState()V

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/String;

    move-object v2, v5

    move-object v5, v1

    sget-object v6, Lcom/memetix/mst/language/Language;->AUTO_DETECT:Lcom/memetix/mst/language/Language;

    if-ne v5, v6, :cond_11

    move-object v5, v2

    move-object v0, v5

    :goto_10
    return-object v0

    :cond_11
    invoke-static {}, Lcom/memetix/mst/language/SpokenDialect;->values()[Lcom/memetix/mst/language/SpokenDialect;

    move-result-object v5

    invoke-static {v5}, Lcom/memetix/mst/language/SpokenDialect$SpokenDialectService;->buildStringArrayParam([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    new-instance v5, Ljava/net/URL;

    move-object v11, v5

    move-object v5, v11

    move-object v6, v11

    new-instance v7, Ljava/lang/StringBuilder;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "http://api.microsofttranslator.com/V2/Ajax.svc/GetLanguageNames?"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lcom/memetix/mst/language/SpokenDialect$SpokenDialectService;->apiKey:Ljava/lang/String;

    if-eqz v8, :cond_8a

    new-instance v8, Ljava/lang/StringBuilder;

    move-object v11, v8

    move-object v8, v11

    move-object v9, v11

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "appId="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Lcom/memetix/mst/language/SpokenDialect$SpokenDialectService;->apiKey:Ljava/lang/String;

    const-string v10, "UTF-8"

    invoke-static {v9, v10}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_4f
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "&locale="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object v8, v1

    invoke-virtual {v8}, Lcom/memetix/mst/language/Language;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "UTF-8"

    invoke-static {v8, v9}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "&languageCodes="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object v8, v3

    const-string v9, "UTF-8"

    invoke-static {v8, v9}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    move-object v4, v5

    move-object v5, v4

    invoke-static {v5}, Lcom/memetix/mst/language/SpokenDialect$SpokenDialectService;->retrieveStringArr(Ljava/net/URL;)[Ljava/lang/String;

    move-result-object v5

    move-object v2, v5

    move-object v5, v2

    move-object v0, v5

    goto :goto_10

    :cond_8a
    const-string v8, ""

    goto :goto_4f
.end method
