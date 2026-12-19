.class public Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;

.field private a:Lcom/gmail/heagoo/apkeditor/prj/d;

.field private b:Ljava/lang/String;

.field private c:Ljava/util/List;

.field private d:Lcom/gmail/heagoo/apkeditor/prj/b;

.field private e:Lcom/gmail/heagoo/apkeditor/prj/c;

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/prj/c;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/prj/c;-><init>(Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->e:Lcom/gmail/heagoo/apkeditor/prj/c;

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;)Lcom/gmail/heagoo/apkeditor/prj/d;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->a:Lcom/gmail/heagoo/apkeditor/prj/d;

    return-object v0
.end method

.method private static a([Ljava/io/File;)Ljava/io/File;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    :cond_3
    :goto_3
    return-object v0

    :cond_4
    array-length v3, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    if-ge v2, v3, :cond_3

    aget-object v1, p0, v2

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1f

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ae.prj"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1f

    move-object v0, v1

    goto :goto_3

    :cond_1f
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_7
.end method

.method private a(Ljava/lang/String;)Ljava/util/List;
    .registers 12

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_49

    array-length v9, v8

    const/4 v0, 0x0

    move v6, v0

    :goto_13
    if-ge v6, v9, :cond_49

    aget-object v1, v8, v6

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_45

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->a([Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_45

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;)Lcommon/types/ProjectInfo_V1;

    move-result-object v3

    if-eqz v3, :cond_45

    new-instance v0, Lcom/gmail/heagoo/apkeditor/prj/f;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v3, Lcommon/types/ProjectInfo_V1;->apkPath:Ljava/lang/String;

    iget-object v3, v3, Lcommon/types/ProjectInfo_V1;->decodeRootPath:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-direct/range {v0 .. v5}, Lcom/gmail/heagoo/apkeditor/prj/f;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_45
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_13

    :cond_49
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_57

    new-instance v0, Lcom/gmail/heagoo/apkeditor/prj/a;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/prj/a;-><init>(Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;)V

    invoke-static {v7, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_57
    return-object v7
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;)Ljava/util/List;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->c:Ljava/util/List;

    return-object v0
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;)Lcom/gmail/heagoo/apkeditor/prj/c;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->e:Lcom/gmail/heagoo/apkeditor/prj/c;

    return-object v0
.end method

.method final a()V
    .registers 6

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->b:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->c:Ljava/util/List;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->a:Lcom/gmail/heagoo/apkeditor/prj/d;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->c:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/prj/d;->a(Ljava/util/List;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->a:Lcom/gmail/heagoo/apkeditor/prj/d;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/prj/d;->notifyDataSetChanged()V

    const v0, 0x7f0d00fe

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0701c7

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->a:Lcom/gmail/heagoo/apkeditor/prj/d;

    invoke-virtual {v4}, Lcom/gmail/heagoo/apkeditor/prj/d;->a()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    invoke-static {p0}, Lcom/rizal/via/RizalDialog;->rizalviaimut(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d008b

    if-ne v0, v1, :cond_10

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->finish()V

    :cond_f
    :goto_f
    return-void

    :cond_10
    const v1, 0x7f0d01b5

    if-ne v0, v1, :cond_f

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->c:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/apkeditor/prj/f;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/ey;

    new-instance v2, Lcom/gmail/heagoo/apkeditor/prj/g;

    invoke-direct {v2, p0, v0}, Lcom/gmail/heagoo/apkeditor/prj/g;-><init>(Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;Lcom/gmail/heagoo/apkeditor/prj/f;)V

    const/4 v0, -0x1

    invoke-direct {v1, p0, v2, v0}, Lcom/gmail/heagoo/apkeditor/ey;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/ey;->show()V

    goto :goto_f
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 7

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->setTheme(I)V

    const/4 v3, 0x1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f030043

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->setContentView(I)V

    const v0, 0x7f0d00ff

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    :try_start_1e
    const-string v1, ".projects"

    invoke-static {p0, v1}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->b:Ljava/lang/String;
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_26} :catch_7e

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->b:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->c:Ljava/util/List;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/prj/d;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->c:Ljava/util/List;

    invoke-direct {v1, p0, v2}, Lcom/gmail/heagoo/apkeditor/prj/d;-><init>(Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;Ljava/util/List;)V

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->a:Lcom/gmail/heagoo/apkeditor/prj/d;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->a:Lcom/gmail/heagoo/apkeditor/prj/d;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->a:Lcom/gmail/heagoo/apkeditor/prj/d;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/prj/b;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/prj/b;-><init>(Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->d:Lcom/gmail/heagoo/apkeditor/prj/b;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->d:Lcom/gmail/heagoo/apkeditor/prj/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/prj/b;->start()V

    const v0, 0x7f0d00fe

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0701c7

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->a:Lcom/gmail/heagoo/apkeditor/prj/d;

    invoke-virtual {v4}, Lcom/gmail/heagoo/apkeditor/prj/d;->a()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0d008b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_7d
    return-void

    :catch_7e
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_7d
.end method

.method public onDestroy()V
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->d:Lcom/gmail/heagoo/apkeditor/prj/b;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->d:Lcom/gmail/heagoo/apkeditor/prj/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/prj/b;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;->d:Lcom/gmail/heagoo/apkeditor/prj/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/prj/b;->a()V

    :cond_11
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
