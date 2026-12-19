.class public Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;
.super Landroid/app/Activity;

.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Lcom/gmail/heagoo/apkeditor/cd;
.implements Landroid/view/View$OnClickListener;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/util/List;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/view/View;

.field private g:Lcom/gmail/heagoo/apkeditor/bc;

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->d:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->b:Ljava/lang/String;

    return-object v0
.end method

.method private a(I)V
    .registers 7

    const/4 v4, 0x0

    const v0, 0x7f07011b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->b:Ljava/lang/String;

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_2e
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->e:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->a(I)V

    return-void
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->c:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;)Ljava/util/List;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->d:Ljava/util/List;

    return-object v0
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;)Lcom/gmail/heagoo/apkeditor/bc;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->g:Lcom/gmail/heagoo/apkeditor/bc;

    return-object v0
.end method

.method static synthetic e(Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;)Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->f:Landroid/view/View;

    return-object v0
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

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->startActivity(Landroid/content/Intent;)V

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
    invoke-virtual {p0, p2}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->halaman2(Ljava/lang/String;)V

    goto :goto_4

    :pswitch_2f
    invoke-virtual {p0, p2}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->halaman(Ljava/lang/String;)V

    goto :goto_4

    :pswitch_33
    invoke-virtual {p0, p2}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->halaman3(Ljava/lang/String;)V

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

    invoke-virtual {v6, v7}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->startActivity(Landroid/content/Intent;)V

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

    invoke-virtual {v6, v7}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->startActivity(Landroid/content/Intent;)V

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

    invoke-virtual {v6, v7}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->startActivity(Landroid/content/Intent;)V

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
    .registers 3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_c

    :goto_7
    return-void

    :pswitch_8
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->finish()V

    goto :goto_7

    :pswitch_data_c
    .packed-switch 0x7f0d008b
        :pswitch_8
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f030024

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->setContentView(I)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "Keyword"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->b:Ljava/lang/String;

    const-string v1, "Path"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->c:Ljava/lang/String;

    const v0, 0x7f0d000f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->e:Landroid/widget/TextView;

    const v0, 0x7f0d008b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d00c3

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->f:Landroid/view/View;

    const v0, 0x7f0d00c2

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/bc;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/bc;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->g:Lcom/gmail/heagoo/apkeditor/bc;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->g:Lcom/gmail/heagoo/apkeditor/bc;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->a(I)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/bj;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/bj;-><init>(Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/bj;->start()V

    return-void
.end method

.method public onDestroy()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 8

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_19

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkSearchActivity;->d:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->a(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1a

    invoke-static {p0, v0}, Lcom/gmail/heagoo/apkeditor/UserAppActivity;->a(Landroid/content/Context;Ljava/lang/String;)Z

    :cond_19
    :goto_19
    return-void

    :cond_1a
    new-instance v1, Lcom/gmail/heagoo/apkeditor/cc;

    invoke-direct {v1, p0, p0, v0}, Lcom/gmail/heagoo/apkeditor/cc;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/apkeditor/cd;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/cc;->show()V

    goto :goto_19
.end method

.method public onPause()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onResume()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method
