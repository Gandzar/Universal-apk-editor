.class public Lcom/gmail/heagoo/apkeditor/SelectFileActivity;
.super Landroid/app/Activity;

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public onBackPressed()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/SelectFileActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/SelectFileActivity;->setTheme(I)V

    invoke-static {p0}, Lcom/rizal/via/RizalDialog;->rizalvia(Landroid/content/Context;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/gmail/heagoo/apkeditor/FileDialog;

    const-string v2, ".apk"

    invoke-direct {v1, p0, v0, v2}, Lcom/gmail/heagoo/apkeditor/FileDialog;-><init>(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Lcom/gmail/heagoo/apkeditor/SelectFileActivity$1;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/apkeditor/SelectFileActivity$1;-><init>(Lcom/gmail/heagoo/apkeditor/SelectFileActivity;)V

    invoke-virtual {v1, v2}, Lcom/gmail/heagoo/apkeditor/FileDialog;->addFileListener(Lcom/gmail/heagoo/apkeditor/FileDialog$FileSelectedListener;)V

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/FileDialog;->showDialog()V

    return-void
.end method
