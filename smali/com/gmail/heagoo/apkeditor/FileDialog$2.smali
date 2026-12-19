.class Lcom/gmail/heagoo/apkeditor/FileDialog$2;
.super Ljava/lang/Object;

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gmail/heagoo/apkeditor/FileDialog;->createFileDialog()Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.field final synthetic this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

.method constructor <init>(Lcom/gmail/heagoo/apkeditor/FileDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$2;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$2;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-static {v0}, Lcom/gmail/heagoo/apkeditor/FileDialog;->access$300(Lcom/gmail/heagoo/apkeditor/FileDialog;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, p2

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$2;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-static {v1, v0}, Lcom/gmail/heagoo/apkeditor/FileDialog;->access$400(Lcom/gmail/heagoo/apkeditor/FileDialog;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_25

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$2;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-static {v2, v1}, Lcom/gmail/heagoo/apkeditor/FileDialog;->access$500(Lcom/gmail/heagoo/apkeditor/FileDialog;Ljava/io/File;)V

    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$2;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-virtual {v2}, Lcom/gmail/heagoo/apkeditor/FileDialog;->showDialog()V

    goto :goto_2a

    :cond_25
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$2;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-static {v2, v1}, Lcom/gmail/heagoo/apkeditor/FileDialog;->access$600(Lcom/gmail/heagoo/apkeditor/FileDialog;Ljava/io/File;)V

    :goto_2a
    return-void
.end method
