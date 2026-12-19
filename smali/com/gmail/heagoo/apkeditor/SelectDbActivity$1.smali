.class Lcom/gmail/heagoo/apkeditor/SelectDbActivity$1;
.super Ljava/lang/Object;

.implements Lcom/gmail/heagoo/apkeditor/FileDialog$FileSelectedListener;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gmail/heagoo/apkeditor/SelectDbActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.field final synthetic this$0:Lcom/gmail/heagoo/apkeditor/SelectDbActivity;

.method constructor <init>(Lcom/gmail/heagoo/apkeditor/SelectDbActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/SelectDbActivity$1;->this$0:Lcom/gmail/heagoo/apkeditor/SelectDbActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public fileSelected(Ljava/io/File;)V
    .registers 5

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/SelectDbActivity$1;->this$0:Lcom/gmail/heagoo/apkeditor/SelectDbActivity;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/SelectDbActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dbFilePath"

    invoke-static {v0, v2, v1}, Lcom/gmail/heagoo/a/c/ax;->a_001(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v1, "isRootMode"

    const-string v2, "false"

    invoke-static {v0, v1, v2}, Lcom/gmail/heagoo/a/c/ax;->a_001(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/SelectDbActivity$1;->this$0:Lcom/gmail/heagoo/apkeditor/SelectDbActivity;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/SelectDbActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/SelectDbActivity$1;->this$0:Lcom/gmail/heagoo/apkeditor/SelectDbActivity;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/SelectDbActivity;->finish()V

    return-void
.end method
