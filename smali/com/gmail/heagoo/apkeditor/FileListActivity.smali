.class public Lcom/gmail/heagoo/apkeditor/FileListActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;
.implements Lcom/gmail/heagoo/apkeditor/cd;
.implements Lcom/gmail/heagoo/b/n;
.implements Lcom/gmail/heagoo/b/o;

.field private a:Landroid/widget/TextView;

.field private b:Landroid/widget/ListView;

.field private d:Lcom/gmail/heagoo/b/e;

.field private e:Landroid/widget/ImageView;

.field private g:Z

.field private i:Lcom/gmail/heagoo/apkeditor/cm;

.field private k:Landroid/util/LruCache;

.field private l:I

.field private m:Landroid/os/Handler;

.method public constructor <init>()V
    .registers 3

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->g:Z

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->i:Lcom/gmail/heagoo/apkeditor/cm;

    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->k:Landroid/util/LruCache;

    const/4 v0, 0x1

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->l:I

    new-instance v0, Lcom/gmail/heagoo/apkeditor/cl;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/cl;-><init>(Lcom/gmail/heagoo/apkeditor/FileListActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->m:Landroid/os/Handler;

    return-void
.end method

.method private a()V
    .registers 8

    const-string v4, "/"

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "config"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "apkDirectory"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_23

    move-object v3, v0

    :cond_23
    const v0, 0x7f0d00ef

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->a:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0d00f2

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->b:Landroid/widget/ListView;

    new-instance v0, Lcom/gmail/heagoo/b/e;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->b:Landroid/widget/ListView;

    move-object v1, p0

    move-object v5, p0

    move-object v6, p0

    invoke-direct/range {v0 .. v6}, Lcom/gmail/heagoo/b/e;-><init>(Landroid/content/Context;Landroid/widget/ListView;Ljava/lang/String;Ljava/lang/String;Lcom/gmail/heagoo/b/n;Lcom/gmail/heagoo/b/o;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->d:Lcom/gmail/heagoo/b/e;

    const v0, 0x7f0d00f1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->e:Landroid/widget/ImageView;

    const v0, 0x7f0d00f0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/gmail/heagoo/apkeditor/ci;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/ci;-><init>(Lcom/gmail/heagoo/apkeditor/FileListActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d006d

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d00a2

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/gmail/heagoo/apkeditor/ne;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/ne;-><init>(Lcom/gmail/heagoo/apkeditor/FileListActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d00ce

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/gmail/heagoo/apkeditor/nf;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/nf;-><init>(Lcom/gmail/heagoo/apkeditor/FileListActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d008b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/gmail/heagoo/apkeditor/ng;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/ng;-><init>(Lcom/gmail/heagoo/apkeditor/FileListActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/FileListActivity;)V
    .registers 5

    const/4 v2, 0x0

    const/4 v1, 0x1

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->g:Z

    if-eqz v0, :cond_1c

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->c()V

    const v0, 0x7f0200ab

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->e:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    move v0, v1

    :goto_12
    if-eqz v0, :cond_1b

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->g:Z

    if-nez v0, :cond_2c

    move v0, v1

    :goto_19
    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->g:Z

    :cond_1b
    return-void

    :cond_1c
    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->b()Z

    move-result v0

    if-eqz v0, :cond_2e

    const v0, 0x7f020120

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->e:Landroid/widget/ImageView;

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    move v0, v1

    goto :goto_12

    :cond_2c
    move v0, v2

    goto :goto_19

    :cond_2e
    move v0, v2

    goto :goto_12
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/FileListActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->c()V

    return-void
.end method

.method private b()Z
    .registers 10

    const/4 v2, 0x0

    const/4 v1, 0x0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x13

    if-lt v0, v3, :cond_64

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v2}, Landroid/content/Context;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_64

    array-length v3, v5

    move v0, v1

    :goto_18
    if-ge v0, v3, :cond_90

    aget-object v6, v5, v0

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5e

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v0, v3

    :goto_2f
    array-length v6, v5

    move v3, v1

    :goto_31
    if-ge v3, v6, :cond_64

    aget-object v7, v5, v3

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_61

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v2

    sub-int v0, v2, v0

    invoke-virtual {v7, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_49
    if-eqz v0, :cond_83

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_83

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->d:Lcom/gmail/heagoo/b/e;

    if-eqz v2, :cond_5d

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->d:Lcom/gmail/heagoo/b/e;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/b/e;->a(Ljava/lang/String;)V

    const/4 v1, 0x1

    :cond_5d
    :goto_5d
    return v1

    :cond_5e
    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    :cond_61
    add-int/lit8 v3, v3, 0x1

    goto :goto_31

    :cond_64
    invoke-static {}, Lcom/gmail/heagoo/common/a;->b()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/common/v;

    iget-boolean v4, v0, Lcom/gmail/heagoo/common/v;->b:Z

    if-nez v4, :cond_6c

    iget-boolean v4, v0, Lcom/gmail/heagoo/common/v;->c:Z

    if-nez v4, :cond_6c

    iget-object v0, v0, Lcom/gmail/heagoo/common/v;->a:Ljava/lang/String;

    goto :goto_49

    :cond_83
    const v0, 0x7f070048

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_5d

    :cond_8e
    move-object v0, v2

    goto :goto_49

    :cond_90
    move v0, v1

    goto :goto_2f
.end method

.method private c()V
    .registers 3

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1b

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->d:Lcom/gmail/heagoo/b/e;

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->d:Lcom/gmail/heagoo/b/e;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/b/e;->a(Ljava/lang/String;)V

    :cond_1b
    return-void
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/FileListActivity;)Z
    .registers 2

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->b()Z

    move-result v0

    return v0
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/FileListActivity;)Z
    .registers 3

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->d:Lcom/gmail/heagoo/b/e;

    if-eqz v1, :cond_13

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->d:Lcom/gmail/heagoo/b/e;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/b/e;->a(Ljava/lang/String;)V

    const/4 v0, 0x1

    :goto_12
    return v0

    :cond_13
    const/4 v0, 0x0

    goto :goto_12
.end method

.method static synthetic f(Lcom/gmail/heagoo/apkeditor/FileListActivity;)Landroid/util/LruCache;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->k:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic g(Lcom/gmail/heagoo/apkeditor/FileListActivity;)V
    .registers 5

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->m:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->m:Landroid/os/Handler;

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method static synthetic h(Lcom/gmail/heagoo/apkeditor/FileListActivity;)Lcom/gmail/heagoo/b/e;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->d:Lcom/gmail/heagoo/b/e;

    return-object v0
.end method

.method public final a(Ljava/lang/String;Lcom/gmail/heagoo/b/a;)Landroid/graphics/drawable/Drawable;
    .registers 6

    const/4 v0, 0x0

    if-nez p2, :cond_4

    :cond_3
    :goto_3
    return-object v0

    :cond_4
    iget-boolean v1, p2, Lcom/gmail/heagoo/b/a;->b:Z

    if-nez v1, :cond_3

    iget-object v1, p2, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    const-string v2, ".apk"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p2, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->k:Landroid/util/LruCache;

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/common/b;

    if-eqz v0, :cond_38

    iget-object v0, v0, Lcom/gmail/heagoo/common/b;->c:Landroid/graphics/drawable/Drawable;

    goto :goto_3

    :cond_38
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->i:Lcom/gmail/heagoo/apkeditor/cm;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/cm;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020055

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_3
.end method

.method public final a(ILjava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_38

    :goto_4
    :pswitch_4
    if-eqz v0, :cond_e

    const-string v1, "apkPath"

    invoke-static {v0, v1, p2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->startActivity(Landroid/content/Intent;)V

    :cond_e
    :goto_e
    return-void

    :pswitch_f
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_4

    :pswitch_17
    invoke-static {p0, p2}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a(Landroid/content/Context;Ljava/lang/String;)Z

    goto :goto_e

    :pswitch_1b
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_4

    :pswitch_23
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_4

    :pswitch_2b
    invoke-virtual {p0, p2}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->halaman2(Ljava/lang/String;)V

    goto :goto_4

    :pswitch_2f
    invoke-virtual {p0, p2}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->halaman(Ljava/lang/String;)V

    goto :goto_4

    :pswitch_33
    invoke-virtual {p0, p2}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->halaman3(Ljava/lang/String;)V

    goto :goto_4

    nop

    :pswitch_data_38
    .packed-switch 0x0
        :pswitch_17
        :pswitch_f
        :pswitch_1b
        :pswitch_4
        :pswitch_23
        :pswitch_2b
        :pswitch_2f
        :pswitch_33
    .end packed-switch
.end method

.method public final a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->a:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->a:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_9
    return-void
.end method

.method public final b(Ljava/lang/String;Lcom/gmail/heagoo/b/a;)Ljava/lang/String;
    .registers 5

    iget-boolean v0, p2, Lcom/gmail/heagoo/b/a;->b:Z

    if-nez v0, :cond_37

    iget-object v0, p2, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    const-string v1, ".apk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p2, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->k:Landroid/util/LruCache;

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/common/b;

    if-eqz v0, :cond_34

    iget-object v0, v0, Lcom/gmail/heagoo/common/b;->a:Ljava/lang/String;

    :goto_33
    return-object v0

    :cond_34
    const-string v0, ""

    goto :goto_33

    :cond_37
    const/4 v0, 0x0

    goto :goto_33
.end method

.method public final b(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    const-string v1, ".apk"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    const/16 v1, 0x2f

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const-string v2, "config"

    invoke-virtual {p0, v2, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "apkDirectory"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_30

    invoke-static {p0, p1}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->a(Landroid/content/Context;Ljava/lang/String;)Z

    :goto_2e
    const/4 v0, 0x1

    :cond_2f
    return v0

    :cond_30
    new-instance v0, Lcom/gmail/heagoo/apkeditor/cc;

    invoke-direct {v0, p0, p0, p1}, Lcom/gmail/heagoo/apkeditor/cc;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/apkeditor/cd;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/cc;->show()V

    goto :goto_2e
.end method

.method public halaman(Ljava/lang/String;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    new-instance v6, Landroid/content/Intent;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    move-object v8, v0

    :try_start_8
    const-string v9, "android.rizal.via.MainActivity"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_8 .. :try_end_d} :catch_20

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    move-object v3, v6

    move-object v6, v3

    const-string v7, "rizalPath"

    move-object v8, v1

    invoke-virtual {v6, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    move-object v6, v0

    move-object v7, v3

    invoke-virtual {v6, v7}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :catch_20
    move-exception v6

    move-object v4, v6

    new-instance v6, Ljava/lang/NoClassDefFoundError;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    move-object v8, v4

    invoke-virtual {v8}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v6
.end method

.method public halaman2(Ljava/lang/String;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    new-instance v6, Landroid/content/Intent;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    move-object v8, v0

    :try_start_8
    const-string v9, "com.rizal.via.MainActivity"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_8 .. :try_end_d} :catch_20

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    move-object v3, v6

    move-object v6, v3

    const-string v7, "rizalPath"

    move-object v8, v1

    invoke-virtual {v6, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    move-object v6, v0

    move-object v7, v3

    invoke-virtual {v6, v7}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :catch_20
    move-exception v6

    move-object v4, v6

    new-instance v6, Ljava/lang/NoClassDefFoundError;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    move-object v8, v4

    invoke-virtual {v8}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v6
.end method

.method public halaman3(Ljava/lang/String;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    new-instance v6, Landroid/content/Intent;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    move-object v8, v0

    :try_start_8
    const-string v9, "androidx.rizal.apksignature.MainActivity"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_8 .. :try_end_d} :catch_20

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    move-object v3, v6

    move-object v6, v3

    const-string v7, "rizalPath"

    move-object v8, v1

    invoke-virtual {v6, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    move-object v6, v0

    move-object v7, v3

    invoke-virtual {v6, v7}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :catch_20
    move-exception v6

    move-object v4, v6

    new-instance v6, Ljava/lang/NoClassDefFoundError;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    move-object v8, v4

    invoke-virtual {v8}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v6
.end method

.method public onClick(Landroid/view/View;)V
    .registers 6

    invoke-static {p0}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d006d

    if-ne v0, v1, :cond_40

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->d:Lcom/gmail/heagoo/b/e;

    if-eqz v0, :cond_40

    const v0, 0x7f0d009a

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->d:Lcom/gmail/heagoo/b/e;

    invoke-virtual {v1}, Lcom/gmail/heagoo/b/e;->a()Lcom/gmail/heagoo/b/c;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/gmail/heagoo/b/c;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "Keyword"

    invoke-static {v2, v3, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v0, "Path"

    invoke-static {v2, v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->startActivity(Landroid/content/Intent;)V

    :cond_40
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->setTheme(I)V

    const/4 v1, 0x1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f030039

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->setContentView(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->i:Lcom/gmail/heagoo/apkeditor/cm;

    if-nez v0, :cond_25

    new-instance v0, Lcom/gmail/heagoo/apkeditor/cm;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/cm;-><init>(Lcom/gmail/heagoo/apkeditor/FileListActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->i:Lcom/gmail/heagoo/apkeditor/cm;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->i:Lcom/gmail/heagoo/apkeditor/cm;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/cm;->start()V

    :cond_25
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_3a

    new-array v0, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v2, v0, v1

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->l:I

    invoke-static {p0, v0, v1}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    :goto_39
    return-void

    :cond_3a
    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->a()V

    goto :goto_39
.end method

.method public onDestroy()V
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/FileListActivity;->i:Lcom/gmail/heagoo/apkeditor/cm;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/cm;->a()V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 5

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    array-length v0, p3

    if-lez v0, :cond_e

    const/4 v0, 0x0

    aget v0, p3, v0

    if-nez v0, :cond_e

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/FileListActivity;->a()V

    :cond_e
    return-void
.end method

.method public onResume()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method
