.class Lcom/gmail/heagoo/apkeditor/FileDialog$1;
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

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$1;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$1;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-static {v0}, Lcom/gmail/heagoo/apkeditor/FileDialog;->access$000(Lcom/gmail/heagoo/apkeditor/FileDialog;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$1;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-static {v1}, Lcom/gmail/heagoo/apkeditor/FileDialog;->access$100(Lcom/gmail/heagoo/apkeditor/FileDialog;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$1;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    invoke-static {v0}, Lcom/gmail/heagoo/apkeditor/FileDialog;->access$100(Lcom/gmail/heagoo/apkeditor/FileDialog;)Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gmail/heagoo/apkeditor/FileDialog;->access$200(Lcom/gmail/heagoo/apkeditor/FileDialog;Ljava/io/File;)V

    return-void
.end method
