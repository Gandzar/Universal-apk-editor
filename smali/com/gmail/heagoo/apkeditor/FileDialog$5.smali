.class Lcom/gmail/heagoo/apkeditor/FileDialog$5;
.super Ljava/lang/Object;

.implements Ljava/io/FilenameFilter;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gmail/heagoo/apkeditor/FileDialog;->loadFileList(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.field final synthetic this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

.method constructor <init>(Lcom/gmail/heagoo/apkeditor/FileDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$5;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 8

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_d

    return v2

    :cond_d
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$5;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-static {v1}, Lcom/gmail/heagoo/apkeditor/FileDialog;->access$700(Lcom/gmail/heagoo/apkeditor/FileDialog;)Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    return v1

    :cond_1a
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$5;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-static {v1}, Lcom/gmail/heagoo/apkeditor/FileDialog;->access$800(Lcom/gmail/heagoo/apkeditor/FileDialog;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    if-eqz v1, :cond_32

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$5;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-static {v4}, Lcom/gmail/heagoo/apkeditor/FileDialog;->access$800(Lcom/gmail/heagoo/apkeditor/FileDialog;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    goto :goto_33

    :cond_32
    const/4 v1, 0x1

    :goto_33
    if-nez v1, :cond_3b

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_3c

    :cond_3b
    const/4 v2, 0x1

    :cond_3c
    return v2
.end method
