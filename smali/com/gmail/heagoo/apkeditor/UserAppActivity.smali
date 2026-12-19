.class public Lcom/gmail/heagoo/apkeditor/UserAppActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Lcom/gmail/heagoo/apkeditor/cd;

.field private a:I

.field private b:I

.field private c:Landroid/widget/ListView;

.field private d:Lcom/gmail/heagoo/apkeditor/iw;

.field private e:Ljava/util/List;

.field private final f:Ljava/util/List;

.field private g:Landroid/widget/PopupWindow;

.field private h:Lcom/gmail/heagoo/apkeditor/cw;

.field private j:Landroid/widget/EditText;

.field private k:Landroid/view/View;

.field private l:Landroid/widget/ProgressBar;

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a:I

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->b:I

    new-instance v0, Lcom/gmail/heagoo/apkeditor/iw;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/iw;-><init>(Lcom/gmail/heagoo/apkeditor/UserAppActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->d:Lcom/gmail/heagoo/apkeditor/iw;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->e:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->f:Ljava/util/List;

    return-void
.end method

.method private a(I)Lcom/gmail/heagoo/apkeditor/bk;
    .registers 5

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->f:Ljava/util/List;

    monitor-enter v2

    :try_start_4
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->f:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/apkeditor/bk;
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_c} :catch_e
    .catchall {:try_start_4 .. :try_end_c} :catchall_11

    :goto_c
    :try_start_c
    monitor-exit v2

    return-object v0

    :catch_e
    move-exception v0

    move-object v0, v1

    goto :goto_c

    :catchall_11
    move-exception v0

    monitor-exit v2
    :try_end_13
    .catchall {:try_start_c .. :try_end_13} :catchall_11

    throw v0
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/UserAppActivity;)Ljava/util/List;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->e:Ljava/util/List;

    return-object v0
.end method

.method private a()V
    .registers 2

    new-instance v0, Lcom/gmail/heagoo/apkeditor/is;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/is;-><init>(Lcom/gmail/heagoo/apkeditor/UserAppActivity;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/is;->start()V

    return-void
.end method

.method static synthetic a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/UserAppActivity;II)V
    .registers 3

    iput p1, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a:I

    iput p2, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->b:I

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingActivity;->i(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    new-instance v0, Lcom/gmail/heagoo/apkeditor/ca;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/it;

    invoke-direct {v1, p0, p1}, Lcom/gmail/heagoo/apkeditor/it;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {v0, p0, v1, p1}, Lcom/gmail/heagoo/apkeditor/ca;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/apkeditor/cb;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ca;->show()V

    const/4 v0, 0x0

    :goto_1a
    return v0

    :cond_1b
    invoke-static {p0, p1, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    goto :goto_1a
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/UserAppActivity;)Lcom/gmail/heagoo/apkeditor/iw;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->d:Lcom/gmail/heagoo/apkeditor/iw;

    return-object v0
.end method

.method private b()V
    .registers 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "DefaultLocale"
        }
    .end annotation

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->j:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_19
    :goto_19
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/apkeditor/bk;

    iget-object v4, v0, Lcom/gmail/heagoo/apkeditor/bk;->c:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_35
    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a(Ljava/util/List;)V

    return-void
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "apkPath"

    invoke-static {v0, v1, p1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v1, "0"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "isFullDecoding"

    invoke-static {v0, v2, v1}, Lcom/gmail/heagoo/a/c/a;->b(Landroid/content/Intent;Ljava/lang/String;Z)Landroid/os/Bundle;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    :try_start_5
    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-nez v1, :cond_c

    :goto_b
    return v0

    :cond_c
    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_14
    .catch Landroid/content/ActivityNotFoundException; {:try_start_5 .. :try_end_14} :catch_16

    const/4 v0, 0x1

    goto :goto_b

    :catch_16
    move-exception v1

    goto :goto_b
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/UserAppActivity;)Landroid/widget/ListView;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->c:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/UserAppActivity;)Landroid/widget/ProgressBar;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->l:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic e(Lcom/gmail/heagoo/apkeditor/UserAppActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->b:I

    return v0
.end method

.method static synthetic f(Lcom/gmail/heagoo/apkeditor/UserAppActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a:I

    return v0
.end method

.method static synthetic g(Lcom/gmail/heagoo/apkeditor/UserAppActivity;)Landroid/widget/PopupWindow;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->g:Landroid/widget/PopupWindow;

    return-object v0
.end method

.method public final a(ILjava/lang/String;)V
    .registers 9

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_46

    :goto_4
    if-eqz v0, :cond_11

    const-string v1, "apkPath"

    invoke-static {v0, v1, p2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->finish()V

    :cond_11
    :goto_11
    return-void

    :pswitch_12
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_4

    :pswitch_1a
    invoke-static {p0, p2}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->finish()V

    goto :goto_11

    :pswitch_24
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_4

    :pswitch_2c
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_4

    :pswitch_34
    invoke-virtual {p0, p2}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->halaman2(Ljava/lang/String;)V

    goto :goto_4

    :pswitch_38
    invoke-virtual {p0, p2}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->halaman(Ljava/lang/String;)V

    goto :goto_4

    :pswitch_3c
    invoke-virtual {p0, p2}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->halaman(Ljava/lang/String;)V

    goto :goto_4

    :pswitch_40
    invoke-virtual {p0, p2}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->halaman3(Ljava/lang/String;)V

    goto :goto_4

    move-exception v1

    goto :goto_4

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_12
        :pswitch_24
        :pswitch_38
        :pswitch_2c
        :pswitch_34
        :pswitch_3c
        :pswitch_40
    .end packed-switch
.end method

.method public final a(Ljava/util/List;)V
    .registers 7

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->l:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->c:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->c:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/apkeditor/bl;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080006

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->b:I

    array-length v3, v1

    if-ge v2, v3, :cond_4a

    iget v2, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->b:I

    aget-object v1, v1, v2

    :goto_2a
    invoke-virtual {v0, p1, v1}, Lcom/gmail/heagoo/apkeditor/bl;->a(Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/bl;->notifyDataSetChanged()V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->f:Ljava/util/List;

    monitor-enter v1

    :try_start_33
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->f:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_33 .. :try_end_3e} :catchall_4d

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->j:Landroid/widget/EditText;

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setEnabled(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->k:Landroid/view/View;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_4a
    const-string v1, ""

    goto :goto_2a

    :catchall_4d
    move-exception v0

    :try_start_4e
    monitor-exit v1
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_4d

    throw v0
.end method

.method protected final b(Ljava/util/List;)V
    .registers 6

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v0

    iget v2, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a:I

    if-nez v2, :cond_2b

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_11
    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    iget v3, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v3, v3, 0x1

    if-nez v3, :cond_11

    invoke-static {v1, v0}, Lcom/gmail/heagoo/apkeditor/bk;->a(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;)Lcom/gmail/heagoo/apkeditor/bk;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_2b
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2f
    :goto_2f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    iget v3, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_2f

    invoke-static {v1, v0}, Lcom/gmail/heagoo/apkeditor/bk;->a(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;)Lcom/gmail/heagoo/apkeditor/bk;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2f

    :cond_49
    return-void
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

    invoke-virtual {v6, v7}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->startActivity(Landroid/content/Intent;)V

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

    invoke-virtual {v6, v7}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->startActivity(Landroid/content/Intent;)V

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

    invoke-virtual {v6, v7}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->startActivity(Landroid/content/Intent;)V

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
    .registers 11

    const/4 v8, 0x1

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d00c5

    if-ne v0, v1, :cond_d2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->g:Landroid/widget/PopupWindow;

    if-nez v0, :cond_7f

    const-string v0, "layout_inflater"

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const v1, 0x7f0300e0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    const v0, 0x7f0d0215

    invoke-virtual {v3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v5, 0x7f070132

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v5, 0x7f070126

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v5, 0x7f080006

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move v1, v2

    :goto_4e
    if-ge v1, v6, :cond_58

    aget-object v7, v5, v1

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_4e

    :cond_58
    new-instance v1, Lcom/gmail/heagoo/apkeditor/cw;

    invoke-direct {v1, p0, v4}, Lcom/gmail/heagoo/apkeditor/cw;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->h:Lcom/gmail/heagoo/apkeditor/cw;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->h:Lcom/gmail/heagoo/apkeditor/cw;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const/high16 v1, 0x43600000    # 224.0f

    invoke-static {p0, v1}, Lcom/gmail/heagoo/common/f;->a(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0}, Lcom/gmail/heagoo/common/f;->a(Landroid/app/Activity;)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    new-instance v5, Landroid/widget/PopupWindow;

    invoke-direct {v5, v3, v4, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    iput-object v5, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->g:Landroid/widget/PopupWindow;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/iu;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/iu;-><init>(Lcom/gmail/heagoo/apkeditor/UserAppActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :cond_7f
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->b:I

    add-int/lit8 v1, v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->h:Lcom/gmail/heagoo/apkeditor/cw;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/cw;->a(Ljava/util/List;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->g:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v8}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->g:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v8}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->g:Landroid/widget/PopupWindow;

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->g:Landroid/widget/PopupWindow;

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->g:Landroid/widget/PopupWindow;

    invoke-virtual {v1, p1, v0, v2}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    :cond_d1
    :goto_d1
    return-void

    :cond_d2
    const v1, 0x7f0d008b

    if-ne v0, v1, :cond_db

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->finish()V

    goto :goto_d1

    :cond_db
    const v1, 0x7f0d00c9

    if-ne v0, v1, :cond_d1

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->b()V

    goto :goto_d1
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .registers 7

    const/4 v1, 0x1

    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v0

    check-cast v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    iget v0, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v2

    packed-switch v2, :pswitch_data_a4

    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    :goto_14
    return v0

    :pswitch_15
    :try_start_15
    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a(I)Lcom/gmail/heagoo/apkeditor/bk;

    move-result-object v0

    if-nez v0, :cond_1d

    :goto_1b
    move v0, v1

    goto :goto_14

    :cond_1d
    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/bk;->b:Ljava/lang/String;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_1f} :catch_4c

    :try_start_1f
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "package:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_3f
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1f .. :try_end_3f} :catch_40
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_3f} :catch_4c

    goto :goto_1b

    :catch_40
    move-exception v0

    :try_start_41
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_APPLICATIONS_SETTINGS"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_4b} :catch_4c

    goto :goto_1b

    :catch_4c
    move-exception v0

    goto :goto_1b

    :pswitch_4e
    :try_start_4e
    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a(I)Lcom/gmail/heagoo/apkeditor/bk;

    move-result-object v0

    if-nez v0, :cond_56

    :goto_54
    move v0, v1

    goto :goto_14

    :cond_56
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, v0, Lcom/gmail/heagoo/apkeditor/bk;->b:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/bk;->c:Ljava/lang/String;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;

    new-instance v3, Lcom/gmail/heagoo/apkeditor/ey;

    new-instance v4, Lcom/gmail/heagoo/apkeditor/iv;

    invoke-direct {v4, p0, v0, v2}, Lcom/gmail/heagoo/apkeditor/iv;-><init>(Lcom/gmail/heagoo/apkeditor/UserAppActivity;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    invoke-direct {v3, p0, v4, v0}, Lcom/gmail/heagoo/apkeditor/ey;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v3}, Lcom/gmail/heagoo/apkeditor/ey;->show()V
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_73} :catch_74

    goto :goto_54

    :catch_74
    move-exception v0

    goto :goto_54

    :pswitch_76
    :try_start_76
    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a(I)Lcom/gmail/heagoo/apkeditor/bk;

    move-result-object v0

    if-nez v0, :cond_7e

    :cond_7c
    :goto_7c
    move v0, v1

    goto :goto_14

    :cond_7e
    iget-object v2, v0, Lcom/gmail/heagoo/apkeditor/bk;->b:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->b(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7c

    const v2, 0x7f0701f5

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/bk;->c:Ljava/lang/String;

    aput-object v0, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_76 .. :try_end_a1} :catch_a2

    goto :goto_7c

    :catch_a2
    move-exception v0

    goto :goto_7c

    :pswitch_data_a4
    .packed-switch 0x2
        :pswitch_15
        :pswitch_4e
        :pswitch_76
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 7

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->setTheme(I)V

    const/4 v1, 0x0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f030027

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->setContentView(I)V

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingActivity;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f080006

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    move v0, v1

    :goto_25
    array-length v4, v3

    if-ge v0, v4, :cond_a8

    aget-object v4, v3, v0

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a4

    :goto_30
    iput v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->b:I

    const v0, 0x7f0d00bc

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->l:Landroid/widget/ProgressBar;

    const v0, 0x7f0d00c4

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f070100

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    const v0, 0x7f0d00c5

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d00c6

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->c:Landroid/widget/ListView;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/bl;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/bl;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->f:Ljava/util/List;

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingActivity;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gmail/heagoo/apkeditor/bl;->a(Ljava/util/List;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->c:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->c:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->c:Landroid/widget/ListView;

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->registerForContextMenu(Landroid/view/View;)V

    const v0, 0x7f0d00c8

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->j:Landroid/widget/EditText;

    const v0, 0x7f0d00c9

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->k:Landroid/view/View;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->k:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d008b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_a4
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_25

    :cond_a8
    move v0, v1

    goto/16 :goto_30
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .registers 7

    const/4 v2, 0x0

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    check-cast p3, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    if-nez p3, :cond_9

    :cond_8
    :goto_8
    return-void

    :cond_9
    iget v0, p3, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a(I)Lcom/gmail/heagoo/apkeditor/bk;

    move-result-object v0

    if-eqz v0, :cond_8

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/bk;->c:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/view/ContextMenu;->setHeaderTitle(Ljava/lang/CharSequence;)Landroid/view/ContextMenu;

    const/4 v0, 0x2

    const v1, 0x7f0701e4

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    const/4 v0, 0x3

    const v1, 0x7f0701ee

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    const/4 v0, 0x4

    const v1, 0x7f07019d

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    goto :goto_8
.end method

.method public onDestroy()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 9

    invoke-static {p0}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    invoke-direct {p0, p3}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a(I)Lcom/gmail/heagoo/apkeditor/bk;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    :try_start_d
    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/bk;->b:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v1, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->a(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_20

    invoke-static {p0, v1}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a(Landroid/content/Context;Ljava/lang/String;)Z

    :cond_1f
    :goto_1f
    return-void

    :cond_20
    new-instance v2, Lcom/gmail/heagoo/apkeditor/cc;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {v2, p0, p0, v1, v0}, Lcom/gmail/heagoo/apkeditor/cc;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/apkeditor/cd;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/gmail/heagoo/apkeditor/cc;->show()V
    :try_end_2a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_d .. :try_end_2a} :catch_2b

    goto :goto_1f

    :catch_2b
    move-exception v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    goto :goto_1f
.end method

.method public onPause()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onResume()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a()V

    return-void
.end method
