.class public Lcom/gmail/heagoo/httpserver/HttpService;
.super Landroid/app/Service;

.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Lcom/gmail/heagoo/httpserver/b;

.field private d:Lcom/gmail/heagoo/httpserver/d;

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->c:Lcom/gmail/heagoo/httpserver/b;

    new-instance v0, Lcom/gmail/heagoo/httpserver/d;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/httpserver/d;-><init>(Lcom/gmail/heagoo/httpserver/HttpService;)V

    iput-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->d:Lcom/gmail/heagoo/httpserver/d;

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/httpserver/HttpService;)Lcom/gmail/heagoo/httpserver/b;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->c:Lcom/gmail/heagoo/httpserver/b;

    return-object v0
.end method

.method static synthetic a(Lcom/gmail/heagoo/httpserver/HttpService;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/httpserver/HttpService;->b:Ljava/lang/String;

    return-object p1
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->d:Lcom/gmail/heagoo/httpserver/d;

    return-object v0
.end method

.method public onDestroy()V
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->c:Lcom/gmail/heagoo/httpserver/b;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->c:Lcom/gmail/heagoo/httpserver/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/httpserver/b;->d()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->c:Lcom/gmail/heagoo/httpserver/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/httpserver/b;->e()V

    :cond_11
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 7

    if-nez p1, :cond_7

    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result v0

    :goto_6
    return v0

    :cond_7
    const-string v0, "projectDirectory"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->b:Ljava/lang/String;

    const-string v0, "httpDirectory"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->a:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->c:Lcom/gmail/heagoo/httpserver/b;

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->a:Ljava/lang/String;

    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->b:Ljava/lang/String;

    if-eqz v0, :cond_40

    new-instance v0, Lcom/gmail/heagoo/httpserver/b;

    iget-object v1, p0, Lcom/gmail/heagoo/httpserver/HttpService;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/gmail/heagoo/httpserver/HttpService;->b:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/gmail/heagoo/httpserver/b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->c:Lcom/gmail/heagoo/httpserver/b;

    :cond_2e
    :try_start_2e
    iget-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->c:Lcom/gmail/heagoo/httpserver/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/httpserver/b;->d()Z
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_33} :catch_4a

    move-result v0

    if-nez v0, :cond_40

    const/4 v0, 0x0

    move v1, v0

    :goto_38
    const/4 v0, 0x5

    if-ge v1, v0, :cond_40

    :try_start_3b
    iget-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->c:Lcom/gmail/heagoo/httpserver/b;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/httpserver/b;->a(I)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_40} :catch_42

    :cond_40
    :goto_40
    const/4 v0, 0x1

    goto :goto_6

    :catch_42
    move-exception v0

    :try_start_43
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_46} :catch_4a

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_38

    :catch_4a
    move-exception v0

    iget-object v0, p0, Lcom/gmail/heagoo/httpserver/HttpService;->c:Lcom/gmail/heagoo/httpserver/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/httpserver/b;->e()V

    goto :goto_40
.end method
