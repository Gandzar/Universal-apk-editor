.class public Lcom/gmail/heagoo/apkeditor/VerifyActivity;
.super Landroid/app/Activity;

.field response:Ljava/lang/String;

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, "response"

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/VerifyActivity;->response:Ljava/lang/String;

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/VerifyActivity;->setTheme(I)V

    invoke-static {p0}, Lcom/rizal/via/RizalDialog;->rizalvia(Landroid/content/Context;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f030116

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/VerifyActivity;->setContentView(I)V

    const v0, 0x7f0d026b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/VerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-nez p1, :cond_41

    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/gmail/heagoo/apkeditor/FileDialog;

    const-string v3, ".apk"

    invoke-direct {v2, p0, v1, v3}, Lcom/gmail/heagoo/apkeditor/FileDialog;-><init>(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Lcom/gmail/heagoo/apkeditor/VerifyActivity$1;

    invoke-direct {v3, p0, v0}, Lcom/gmail/heagoo/apkeditor/VerifyActivity$1;-><init>(Lcom/gmail/heagoo/apkeditor/VerifyActivity;Landroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Lcom/gmail/heagoo/apkeditor/FileDialog;->addFileListener(Lcom/gmail/heagoo/apkeditor/FileDialog$FileSelectedListener;)V

    invoke-virtual {v2}, Lcom/gmail/heagoo/apkeditor/FileDialog;->showDialog()V

    :cond_41
    return-void
.end method
