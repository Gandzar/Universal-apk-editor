.class public Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;

.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/util/ArrayList;

.field private e:Ljava/util/ArrayList;

.field private f:Ljava/util/ArrayList;

.field private g:Ljava/util/ArrayList;

.field private h:Landroid/widget/ListView;

.field private i:Z

.field private j:I

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->i:Z

    return-void
.end method

.method private a(Ljava/util/List;)Ljava/lang/String;
    .registers 7

    const/4 v2, 0x0

    const-string v0, ""

    move v1, v2

    :goto_4
    iget-object v3, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->f:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_6f

    const-string v3, "1"

    iget-object v4, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->f:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_46

    iget-object v3, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->g:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v3, ""

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_49

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "=?"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_46
    :goto_46
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_49
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " AND "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "=?"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_46

    :cond_6f
    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d4

    :goto_77
    iget-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v2, v1, :cond_d4

    iget-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ae

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "=?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_ab
    add-int/lit8 v2, v2, 0x1

    goto :goto_77

    :cond_ae
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "=?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_ab

    :cond_d4
    return-object v0
.end method

.method private a()V
    .registers 6

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->b:Ljava/lang/String;

    iget-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    return-void

    :cond_b
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "HackAppData/tmp/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "tmp.db"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->b:Ljava/lang/String;

    new-instance v0, Lcom/gmail/heagoo/sqliteutil/c;

    invoke-direct {v0}, Lcom/gmail/heagoo/sqliteutil/c;-><init>()V

    const-string v1, "cat %s > %s"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->b:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->a:Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x7d0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/gmail/heagoo/sqliteutil/c;->b(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result v0

    if-nez v0, :cond_a

    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Can not write to DB file."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic a(Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;)V
    .registers 6

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->b:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    if-nez v1, :cond_12

    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Can not open database."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12
    :try_start_12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->c:Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v0, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {v1, v3, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_2c} :catch_37
    .catchall {:try_start_12 .. :try_end_2c} :catchall_39

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    invoke-direct {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->a()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->setResult(I)V

    return-void

    :catch_37
    move-exception v0

    :try_start_38
    throw v0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_39

    :catchall_39
    move-exception v0

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    throw v0
.end method

.method private b()Lcom/gmail/heagoo/sqliteutil/a/a;
    .registers 9

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v1, 0x0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move v0, v1

    :goto_9
    iget-object v3, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_32

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const-string v4, "NAME"

    iget-object v5, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "VALUE"

    iget-object v5, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->g:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_32
    new-instance v0, Lcom/gmail/heagoo/sqliteutil/a/a;

    const v3, 0x7f03011a

    new-array v4, v7, [Ljava/lang/String;

    const-string v5, "NAME"

    aput-object v5, v4, v1

    const-string v5, "VALUE"

    aput-object v5, v4, v6

    new-array v5, v7, [I

    fill-array-data v5, :array_52

    iget v7, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->j:I

    if-eqz v7, :cond_4f

    :goto_4a
    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/gmail/heagoo/sqliteutil/a/a;-><init>(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[IZ)V

    return-object v0

    :cond_4f
    move v6, v1

    goto :goto_4a

    nop

    :array_52
    .array-data 4
        0x1020014
        0x1020015
    .end array-data
.end method

.method public final a(ILjava/lang/Object;)V
    .registers 10

    iget-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->b:Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    if-nez v3, :cond_1a

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Can not open database."

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1a
    :try_start_1a
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    instance-of v2, p2, Ljava/lang/String;

    if-eqz v2, :cond_56

    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    move-object v2, v0

    invoke-virtual {v4, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v1}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->c:Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    new-array v6, v6, [Ljava/lang/String;

    invoke-interface {v1, v6}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-virtual {v3, v5, v4, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    if-gtz v1, :cond_b2

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Failed or no change detected!"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_4f} :catch_4f
    .catchall {:try_start_1a .. :try_end_4f} :catchall_51

    :catch_4f
    move-exception v1

    :try_start_50
    throw v1
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_51

    :catchall_51
    move-exception v1

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    throw v1

    :cond_56
    :try_start_56
    instance-of v2, p2, Ljava/lang/Boolean;

    if-eqz v2, :cond_62

    move-object v0, p2

    check-cast v0, Ljava/lang/Boolean;

    move-object v2, v0

    invoke-virtual {v4, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    goto :goto_2a

    :cond_62
    instance-of v2, p2, Ljava/lang/Integer;

    if-eqz v2, :cond_6e

    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    move-object v2, v0

    invoke-virtual {v4, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_2a

    :cond_6e
    instance-of v2, p2, Ljava/lang/Long;

    if-eqz v2, :cond_7a

    move-object v0, p2

    check-cast v0, Ljava/lang/Long;

    move-object v2, v0

    invoke-virtual {v4, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    goto :goto_2a

    :cond_7a
    instance-of v2, p2, Ljava/lang/Short;

    if-eqz v2, :cond_86

    move-object v0, p2

    check-cast v0, Ljava/lang/Short;

    move-object v2, v0

    invoke-virtual {v4, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Short;)V

    goto :goto_2a

    :cond_86
    instance-of v2, p2, Ljava/lang/Double;

    if-eqz v2, :cond_92

    move-object v0, p2

    check-cast v0, Ljava/lang/Double;

    move-object v2, v0

    invoke-virtual {v4, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    goto :goto_2a

    :cond_92
    instance-of v2, p2, Ljava/lang/Float;

    if-eqz v2, :cond_9e

    move-object v0, p2

    check-cast v0, Ljava/lang/Float;

    move-object v2, v0

    invoke-virtual {v4, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    goto :goto_2a

    :cond_9e
    instance-of v2, p2, Ljava/lang/Byte;

    if-eqz v2, :cond_aa

    move-object v0, p2

    check-cast v0, Ljava/lang/Byte;

    move-object v2, v0

    invoke-virtual {v4, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Byte;)V

    goto :goto_2a

    :cond_aa
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Unrecognized value type!"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_b2} :catch_4f
    .catchall {:try_start_56 .. :try_end_b2} :catchall_51

    :cond_b2
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    invoke-direct {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->a()V

    iget-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->g:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->b()Lcom/gmail/heagoo/sqliteutil/a/a;

    move-result-object v1

    iget-object v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->h:Landroid/widget/ListView;

    invoke-virtual {v2, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->setResult(I)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d014b

    if-ne v0, v1, :cond_35

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f07026c

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const v0, 0x7f0702e3

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    const v2, 0x7f0700b4

    const/4 v0, 0x0

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v0, 0x7f07013b

    new-instance v2, Lcom/gmail/heagoo/sqliteutil/f;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/sqliteutil/f;-><init>(Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_34
    :goto_34
    return-void

    :cond_35
    const v1, 0x7f0d008b

    if-ne v0, v1, :cond_34

    invoke-virtual {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->finish()V

    goto :goto_34
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    const/4 v2, 0x0

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "themeId"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/ax;->c_006(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->j:I

    const v1, 0x7f0300fc

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->setContentView(I)V

    const-string v1, "originDbFilePath"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/ax;->a_008(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->a:Ljava/lang/String;

    const-string v1, "dbFilePath"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/ax;->a_008(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->b:Ljava/lang/String;

    const-string v1, "tableName"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/ax;->a_008(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->c:Ljava/lang/String;

    const-string v1, "columnNames"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/ax;->d_013(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->d:Ljava/util/ArrayList;

    const-string v1, "columnTypes"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/ax;->d_013(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->e:Ljava/util/ArrayList;

    const-string v1, "columnIsPKs"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/ax;->d_013(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->f:Ljava/util/ArrayList;

    const-string v1, "rowData"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/ax;->d_013(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->g:Ljava/util/ArrayList;

    const v0, 0x7f0d023f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->h:Landroid/widget/ListView;

    invoke-direct {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->b()Lcom/gmail/heagoo/sqliteutil/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->h:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->h:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setCacheColorHint(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->h:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const v0, 0x7f0d014b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-boolean v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->i:Z

    if-nez v1, :cond_99

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_8b
    const v0, 0x7f0d008b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->setResult(I)V

    return-void

    :cond_99
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_8b
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 15

    new-instance v0, Lcom/gmail/heagoo/sqliteutil/k;

    iget-object v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->e:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->d:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->f:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->g:Ljava/util/ArrayList;

    iget-boolean v7, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->i:Z

    iget v8, p0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;->j:I

    move-object v1, p0

    move v6, p3

    invoke-direct/range {v0 .. v8}, Lcom/gmail/heagoo/sqliteutil/k;-><init>(Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;IZI)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/sqliteutil/k;->show()V

    return-void
.end method
