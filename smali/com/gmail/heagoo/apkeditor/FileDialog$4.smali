.class Lcom/gmail/heagoo/apkeditor/FileDialog$4;
.super Ljava/lang/Object;

.implements Lcom/gmail/heagoo/apkeditor/ListenerList$FireHandler;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gmail/heagoo/apkeditor/FileDialog;->fireDirectorySelectedEvent(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/gmail/heagoo/apkeditor/ListenerList$FireHandler<",
        "Lcom/gmail/heagoo/apkeditor/FileDialog$DirectorySelectedListener;",
        ">;"
    }
.end annotation

.field final synthetic this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

.field final synthetic val$directory:Ljava/io/File;

.method constructor <init>(Lcom/gmail/heagoo/apkeditor/FileDialog;Ljava/io/File;)V
    .registers 3

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$4;->this$0:Lcom/gmail/heagoo/apkeditor/FileDialog;

    iput-object p2, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$4;->val$directory:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public fireEvent(Lcom/gmail/heagoo/apkeditor/FileDialog$DirectorySelectedListener;)V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog$4;->val$directory:Ljava/io/File;

    invoke-interface {p1, v0}, Lcom/gmail/heagoo/apkeditor/FileDialog$DirectorySelectedListener;->directorySelected(Ljava/io/File;)V

    return-void
.end method

.method public bridge synthetic fireEvent(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/gmail/heagoo/apkeditor/FileDialog$DirectorySelectedListener;

    invoke-virtual {p0, p1}, Lcom/gmail/heagoo/apkeditor/FileDialog$4;->fireEvent(Lcom/gmail/heagoo/apkeditor/FileDialog$DirectorySelectedListener;)V

    return-void
.end method
