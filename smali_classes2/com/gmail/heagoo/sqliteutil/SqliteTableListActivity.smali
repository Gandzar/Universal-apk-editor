.class public Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;

.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/util/ArrayList;

.field private d:Z

.field private e:I

.field private f:I

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->e:I

    const v0, -0xcccccd

    iput v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->f:I

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->f:I

    return v0
.end method

.method private a()V
    .registers 5

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->b:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {v0, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->c:Ljava/util/ArrayList;

    const-string v1, "SELECT name FROM sqlite_master WHERE type=\'table\'"

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_34

    :goto_1b
    invoke-interface {v1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v2

    if-nez v2, :cond_34

    iget-object v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->c:Ljava/util/ArrayList;

    const-string v3, "name"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_1b

    :cond_34
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return-void
.end method

.method static synthetic b(Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;)Ljava/util/ArrayList;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->c:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic c(Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic d(Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->b:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic e(Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->e:I

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_c

    :goto_7
    return-void

    :pswitch_8
    invoke-virtual {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->finish()V

    goto :goto_7

    :pswitch_data_c
    .packed-switch 0x7f0d008b
        :pswitch_8
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->requestWindowFeature(I)Z

    const v0, 0x7f0300ff

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->setContentView(I)V

    const v0, 0x7f0d008b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "dbFilePath"

    invoke-static {v0, v3}, Lcom/gmail/heagoo/a/c/ax;->a_008(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->a:Ljava/lang/String;

    const-string v3, "isRootMode"

    invoke-static {v0, v3}, Lcom/gmail/heagoo/a/c/ax;->a_008(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "false"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a5

    iput-boolean v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->d:Z

    :goto_3f
    :try_start_3f
    iget-boolean v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->d:Z

    if-nez v0, :cond_a8

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->a:Ljava/lang/String;

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->b:Ljava/lang/String;

    :cond_47
    :goto_47
    invoke-direct {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->a()V

    const v0, 0x7f0d000f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070128

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->a:Ljava/lang/String;

    const/16 v4, 0x2f

    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0d0241

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    new-instance v1, Lcom/gmail/heagoo/sqliteutil/g;

    const v3, 0x7f030115

    iget-object v4, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->c:Ljava/util/ArrayList;

    invoke-direct {v1, p0, p0, v3, v4}, Lcom/gmail/heagoo/sqliteutil/g;-><init>(Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    new-instance v1, Lcom/gmail/heagoo/sqliteutil/h;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/sqliteutil/h;-><init>(Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    :try_end_a4
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_a4} :catch_bf

    :goto_a4
    return-void

    :cond_a5
    iput-boolean v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->d:Z

    goto :goto_3f

    :cond_a8
    :try_start_a8
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v3, "mounted"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cf

    move v0, v1

    :goto_b5
    if-nez v0, :cond_d1

    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Can not find SD Card!"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_bf
    .catch Ljava/lang/Exception; {:try_start_a8 .. :try_end_bf} :catch_bf

    :catch_bf
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->finish()V

    goto :goto_a4

    :cond_cf
    move v0, v2

    goto :goto_b5

    :cond_d1
    :try_start_d1
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_ef

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_ef
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v3, "work.db"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->b:Ljava/lang/String;

    new-instance v1, Lcom/gmail/heagoo/sqliteutil/c;

    invoke-direct {v1}, Lcom/gmail/heagoo/sqliteutil/c;-><init>()V

    const-string v0, "cp"

    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "mycp"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_11c

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    :cond_11c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \"%s\" %s"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->a:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->b:Ljava/lang/String;

    aput-object v5, v3, v4

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    const/16 v4, 0x1388

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v0, v3, v4}, Lcom/gmail/heagoo/sqliteutil/c;->b(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result v0

    if-nez v0, :cond_47

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->a:Ljava/lang/String;

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableListActivity;->b:Ljava/lang/String;
    :try_end_151
    .catch Ljava/lang/Exception; {:try_start_d1 .. :try_end_151} :catch_bf

    goto/16 :goto_47
.end method
