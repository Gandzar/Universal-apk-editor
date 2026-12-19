.class Lcom/gmail/heagoo/apkeditor/VerifyActivity$1;
.super Ljava/lang/Object;

.implements Lcom/gmail/heagoo/apkeditor/FileDialog$FileSelectedListener;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gmail/heagoo/apkeditor/VerifyActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.field final synthetic this$0:Lcom/gmail/heagoo/apkeditor/VerifyActivity;

.field final synthetic val$result:Landroid/widget/TextView;

.method constructor <init>(Lcom/gmail/heagoo/apkeditor/VerifyActivity;Landroid/widget/TextView;)V
    .registers 3

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/VerifyActivity$1;->this$0:Lcom/gmail/heagoo/apkeditor/VerifyActivity;

    iput-object p2, p0, Lcom/gmail/heagoo/apkeditor/VerifyActivity$1;->val$result:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public fileSelected(Ljava/io/File;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/VerifyActivity$1;->this$0:Lcom/gmail/heagoo/apkeditor/VerifyActivity;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gmail/heagoo/a/c/Verify;->verify(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gmail/heagoo/apkeditor/VerifyActivity;->response:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/VerifyActivity$1;->val$result:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/VerifyActivity$1;->this$0:Lcom/gmail/heagoo/apkeditor/VerifyActivity;

    iget-object v1, v1, Lcom/gmail/heagoo/apkeditor/VerifyActivity;->response:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_16

    goto :goto_1a

    :catch_16
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1a
    return-void
.end method
