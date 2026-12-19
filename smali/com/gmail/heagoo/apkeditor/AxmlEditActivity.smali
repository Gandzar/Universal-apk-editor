.class public Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;
.implements Lcom/gmail/heagoo/apkeditor/se/h;

.field private b:Ljava/lang/String;

.field private c:Lcom/gmail/heagoo/common/b;

.field private e:Lcom/gmail/heagoo/apkeditor/se/u;

.field private f:Lcom/gmail/heagoo/apkeditor/bs;

.field private g:Lcom/gmail/heagoo/apkeditor/bt;

.field private h:Landroid/widget/ListView;

.field private i:Landroid/widget/Button;

.field private j:Landroid/widget/TextView;

.field private k:Lcom/gmail/heagoo/apkeditor/se/z;

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private a()Ljava/lang/String;
    .registers 4

    const-string v0, "com.gmail.heagoo.apkeditor.pro"

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    :try_start_7
    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_d} :catch_e

    :goto_d
    return-object v0

    :catch_e
    move-exception v0

    const/4 v0, 0x0

    goto :goto_d
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;)V
    .registers 3

    new-instance v0, Lcom/gmail/heagoo/apkeditor/se/z;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->b:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/gmail/heagoo/apkeditor/se/z;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->k:Lcom/gmail/heagoo/apkeditor/se/z;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->k:Lcom/gmail/heagoo/apkeditor/se/z;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/se/z;->a()V

    return-void
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;)Lcom/gmail/heagoo/apkeditor/bs;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->f:Lcom/gmail/heagoo/apkeditor/bs;

    return-object v0
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;)Ljava/lang/String;
    .registers 3

    const/4 v1, 0x0

    new-instance v0, Lcom/gmail/heagoo/apkeditor/m;

    invoke-direct {v0, p0, v1, v1, v1}, Lcom/gmail/heagoo/apkeditor/m;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/m;->a()Z

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/bin/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic e(Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;)Lcom/gmail/heagoo/apkeditor/se/u;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    return-object v0
.end method

.method static synthetic f(Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;)Landroid/widget/Button;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->i:Landroid/widget/Button;

    return-object v0
.end method

.method public final a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->j:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final a(Z)V
    .registers 5

    const/4 v2, 0x0

    const v0, 0x7f0d00bc

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_34

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->h:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/se/u;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->k:Lcom/gmail/heagoo/apkeditor/se/z;

    const/4 v2, 0x1

    invoke-direct {v0, p0, p0, v1, v2}, Lcom/gmail/heagoo/apkeditor/se/u;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/se/h;Lcom/gmail/heagoo/apkeditor/se/z;Z)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->h:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->h:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->h:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    :goto_33
    return-void

    :cond_34
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->g:Lcom/gmail/heagoo/apkeditor/bt;

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/bt;->a:Ljava/lang/String;

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->finish()V

    goto :goto_33
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 8

    if-nez p1, :cond_1f

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1f

    const-string v0, "xmlPath"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "extraString"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/gmail/heagoo/apkeditor/ey;

    new-instance v3, Lcom/gmail/heagoo/apkeditor/bu;

    invoke-direct {v3, p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/bu;-><init>(Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    invoke-direct {v2, p0, v3, v0}, Lcom/gmail/heagoo/apkeditor/ey;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v2}, Lcom/gmail/heagoo/apkeditor/ey;->show()V

    :cond_1f
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 6

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d008b

    if-ne v0, v1, :cond_d

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->finish()V

    :cond_c
    :goto_c
    return-void

    :cond_d
    const v1, 0x7f0d00d0

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/se/u;->d()Ljava/util/Map;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "apkPath"

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->b:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v2, "packageName"

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v3, v3, Lcom/gmail/heagoo/common/b;->b:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3a

    const-string v2, "otherReplaces"

    invoke-static {v1, v2, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/util/Map;)V

    :cond_3a
    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->finish()V

    goto :goto_c
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    const/4 v3, 0x1

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->setTheme(I)V

    invoke-static {p0}, Lcom/rizal/via/update/apkeditor/RizalViaMain;->RizalShow(Landroid/content/Context;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f03002a

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->setContentView(I)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "apkPath"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->b:Ljava/lang/String;

    :try_start_24
    new-instance v0, Lcom/gmail/heagoo/common/a;

    invoke-direct {v0}, Lcom/gmail/heagoo/common/a;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->b:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/gmail/heagoo/common/a;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/gmail/heagoo/common/b;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->c:Lcom/gmail/heagoo/common/b;
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_31} :catch_a5

    :goto_31
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->c:Lcom/gmail/heagoo/common/b;

    if-eqz v0, :cond_d5

    new-instance v0, Lcom/gmail/heagoo/apkeditor/bs;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/bs;-><init>(Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->f:Lcom/gmail/heagoo/apkeditor/bs;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/bt;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/bt;-><init>(Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->g:Lcom/gmail/heagoo/apkeditor/bt;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->g:Lcom/gmail/heagoo/apkeditor/bt;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/bt;->start()V

    const v0, 0x7f0d00ce

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->h:Landroid/widget/ListView;

    const v0, 0x7f0d00cd

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->j:Landroid/widget/TextView;

    const v0, 0x7f0d00d0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->i:Landroid/widget/Button;

    const v0, 0x7f0d008b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->h:Landroid/widget/ListView;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->i:Landroid/widget/Button;

    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->c:Lcom/gmail/heagoo/common/b;

    if-eqz v0, :cond_a4

    const v0, 0x7f0d00cb

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v1, v1, Lcom/gmail/heagoo/common/b;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f0d00cc

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v1, v1, Lcom/gmail/heagoo/common/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_a4
    :goto_a4
    return-void

    :catch_a5
    move-exception v0

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070049

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_31

    :cond_d5
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->finish()V

    goto :goto_a4
.end method

.method public onDestroy()V
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/se/u;->e()V

    :cond_9
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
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

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    const-string v0, "apkPath"

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/AxmlEditActivity;->b:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
