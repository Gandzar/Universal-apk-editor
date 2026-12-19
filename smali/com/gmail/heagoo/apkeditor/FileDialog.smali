.class public Lcom/gmail/heagoo/apkeditor/FileDialog;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gmail/heagoo/apkeditor/FileDialog$DirectorySelectedListener;,
        Lcom/gmail/heagoo/apkeditor/FileDialog$FileSelectedListener;
    }
.end annotation

.field private static final PARENT_DIR:Ljava/lang/String; = ".."

.field private final TAG:Ljava/lang/String;

.field private final activity:Landroid/app/Activity;

.field private currentPath:Ljava/io/File;

.field private dirListenerList:Lcom/gmail/heagoo/apkeditor/ListenerList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/gmail/heagoo/apkeditor/ListenerList<",
            "Lcom/gmail/heagoo/apkeditor/FileDialog$DirectorySelectedListener;",
            ">;"
        }
    .end annotation
.end field

.field private fileEndsWith:Ljava/lang/String;

.field private fileList:[Ljava/lang/String;

.field private fileListenerList:Lcom/gmail/heagoo/apkeditor/ListenerList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/gmail/heagoo/apkeditor/ListenerList<",
            "Lcom/gmail/heagoo/apkeditor/FileDialog$FileSelectedListener;",
            ">;"
        }
    .end annotation
.end field

.field private selectDirectoryOption:Z

.method public constructor <init>(Landroid/app/Activity;Ljava/io/File;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/gmail/heagoo/apkeditor/FileDialog;-><init>(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->TAG:Ljava/lang/String;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/ListenerList;

    invoke-direct {v0}, Lcom/gmail/heagoo/apkeditor/ListenerList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->fileListenerList:Lcom/gmail/heagoo/apkeditor/ListenerList;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/ListenerList;

    invoke-direct {v0}, Lcom/gmail/heagoo/apkeditor/ListenerList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->dirListenerList:Lcom/gmail/heagoo/apkeditor/ListenerList;

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->activity:Landroid/app/Activity;

    invoke-direct {p0, p3}, Lcom/gmail/heagoo/apkeditor/FileDialog;->setFileEndsWith(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p2

    :cond_2a
    invoke-direct {p0, p2}, Lcom/gmail/heagoo/apkeditor/FileDialog;->loadFileList(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$000(Lcom/gmail/heagoo/apkeditor/FileDialog;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/gmail/heagoo/apkeditor/FileDialog;)Ljava/io/File;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->currentPath:Ljava/io/File;

    return-object v0
.end method

.method static synthetic access$200(Lcom/gmail/heagoo/apkeditor/FileDialog;Ljava/io/File;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/gmail/heagoo/apkeditor/FileDialog;->fireDirectorySelectedEvent(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$300(Lcom/gmail/heagoo/apkeditor/FileDialog;)[Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->fileList:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lcom/gmail/heagoo/apkeditor/FileDialog;Ljava/lang/String;)Ljava/io/File;
    .registers 3

    invoke-direct {p0, p1}, Lcom/gmail/heagoo/apkeditor/FileDialog;->getChosenFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$500(Lcom/gmail/heagoo/apkeditor/FileDialog;Ljava/io/File;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/gmail/heagoo/apkeditor/FileDialog;->loadFileList(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$600(Lcom/gmail/heagoo/apkeditor/FileDialog;Ljava/io/File;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/gmail/heagoo/apkeditor/FileDialog;->fireFileSelectedEvent(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$700(Lcom/gmail/heagoo/apkeditor/FileDialog;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->selectDirectoryOption:Z

    return v0
.end method

.method static synthetic access$800(Lcom/gmail/heagoo/apkeditor/FileDialog;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->fileEndsWith:Ljava/lang/String;

    return-object v0
.end method

.method private fireDirectorySelectedEvent(Ljava/io/File;)V
    .registers 4

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->dirListenerList:Lcom/gmail/heagoo/apkeditor/ListenerList;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/FileDialog$4;

    invoke-direct {v1, p0, p1}, Lcom/gmail/heagoo/apkeditor/FileDialog$4;-><init>(Lcom/gmail/heagoo/apkeditor/FileDialog;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/ListenerList;->fireEvent(Lcom/gmail/heagoo/apkeditor/ListenerList$FireHandler;)V

    return-void
.end method

.method private fireFileSelectedEvent(Ljava/io/File;)V
    .registers 4

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->fileListenerList:Lcom/gmail/heagoo/apkeditor/ListenerList;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/FileDialog$3;

    invoke-direct {v1, p0, p1}, Lcom/gmail/heagoo/apkeditor/FileDialog$3;-><init>(Lcom/gmail/heagoo/apkeditor/FileDialog;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/ListenerList;->fireEvent(Lcom/gmail/heagoo/apkeditor/ListenerList$FireHandler;)V

    return-void
.end method

.method private getChosenFile(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->currentPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    return-object v0

    :cond_f
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->currentPath:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private loadFileList(Ljava/io/File;)V
    .registers 9

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->currentPath:Ljava/io/File;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_48

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2b

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b

    const-string v1, ".."

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2b
    new-instance v1, Lcom/gmail/heagoo/apkeditor/FileDialog$5;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/FileDialog$5;-><init>(Lcom/gmail/heagoo/apkeditor/FileDialog;)V

    invoke-virtual {p1, v1}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/gmail/heagoo/apkeditor/FileDialog$6;

    invoke-direct {v4, p0}, Lcom/gmail/heagoo/apkeditor/FileDialog$6;-><init>(Lcom/gmail/heagoo/apkeditor/FileDialog;)V

    invoke-static {v3, v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    array-length v4, v3

    const/4 v5, 0x0

    :goto_3e
    if-ge v5, v4, :cond_48

    aget-object v6, v3, v5

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_3e

    :cond_48
    new-array v1, v2, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    check-cast v1, [Ljava/lang/String;

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->fileList:[Ljava/lang/String;

    return-void
.end method

.method private setFileEndsWith(Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_7
    move-object v0, p1

    :goto_8
    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->fileEndsWith:Ljava/lang/String;

    return-void
.end method

.method public addDirectoryListener(Lcom/gmail/heagoo/apkeditor/FileDialog$DirectorySelectedListener;)V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->dirListenerList:Lcom/gmail/heagoo/apkeditor/ListenerList;

    invoke-virtual {v0, p1}, Lcom/gmail/heagoo/apkeditor/ListenerList;->add(Ljava/lang/Object;)V

    return-void
.end method

.method public addFileListener(Lcom/gmail/heagoo/apkeditor/FileDialog$FileSelectedListener;)V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->fileListenerList:Lcom/gmail/heagoo/apkeditor/ListenerList;

    invoke-virtual {v0, p1}, Lcom/gmail/heagoo/apkeditor/ListenerList;->add(Ljava/lang/Object;)V

    return-void
.end method

.method public createFileDialog()Landroid/app/Dialog;
    .registers 5

    const/4 v0, 0x0

    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->currentPath:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->selectDirectoryOption:Z

    if-eqz v2, :cond_1f

    new-instance v2, Lcom/gmail/heagoo/apkeditor/FileDialog$1;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/apkeditor/FileDialog$1;-><init>(Lcom/gmail/heagoo/apkeditor/FileDialog;)V

    const-string v3, "Select directory"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_1f
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->fileList:[Ljava/lang/String;

    new-instance v3, Lcom/gmail/heagoo/apkeditor/FileDialog$2;

    invoke-direct {v3, p0}, Lcom/gmail/heagoo/apkeditor/FileDialog$2;-><init>(Lcom/gmail/heagoo/apkeditor/FileDialog;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    return-object v0
.end method

.method public removeDirectoryListener(Lcom/gmail/heagoo/apkeditor/FileDialog$DirectorySelectedListener;)V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->dirListenerList:Lcom/gmail/heagoo/apkeditor/ListenerList;

    invoke-virtual {v0, p1}, Lcom/gmail/heagoo/apkeditor/ListenerList;->remove(Ljava/lang/Object;)V

    return-void
.end method

.method public removeFileListener(Lcom/gmail/heagoo/apkeditor/FileDialog$FileSelectedListener;)V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->fileListenerList:Lcom/gmail/heagoo/apkeditor/ListenerList;

    invoke-virtual {v0, p1}, Lcom/gmail/heagoo/apkeditor/ListenerList;->remove(Ljava/lang/Object;)V

    return-void
.end method

.method public setSelectDirectoryOption(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/gmail/heagoo/apkeditor/FileDialog;->selectDirectoryOption:Z

    return-void
.end method

.method public showDialog()V
    .registers 2

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/FileDialog;->createFileDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
