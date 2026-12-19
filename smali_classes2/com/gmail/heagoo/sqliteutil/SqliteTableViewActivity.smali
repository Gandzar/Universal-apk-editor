.class public Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;
.super Landroid/app/Activity;

.implements Lcom/gmail/heagoo/sqliteutil/a/c;

.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/util/ArrayList;

.field private e:Ljava/util/ArrayList;

.field private f:Ljava/util/ArrayList;

.field private g:Ljava/util/List;

.field private h:Landroid/widget/TableLayout;

.field private i:Lcom/gmail/heagoo/sqliteutil/a/b;

.field private j:I

.field private k:I

.field private l:Landroid/widget/Button;

.field private m:Landroid/widget/Button;

.field private n:I

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    return-void
.end method

.method private a(Landroid/database/Cursor;I)Ljava/lang/String;
    .registers 7

    const/16 v3, 0x40

    const/4 v1, 0x0

    :try_start_3
    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->f(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_15
    return-object v0

    :cond_16
    invoke-static {v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->c(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    :cond_2e
    const-string v2, "DATE"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3e

    const-string v2, "DATETIME"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3f

    :cond_3e
    const/4 v1, 0x1

    :cond_3f
    if-eqz v1, :cond_46

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    :cond_46
    invoke-static {v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->b(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getFloat(I)F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    :cond_5e
    invoke-static {v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_76

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    :cond_76
    const-string v1, "BLOB"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a5

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v0

    array-length v1, v0

    if-le v1, v3, :cond_9d

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "(Too big, first 64 byte): \n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    const/16 v3, 0x40

    invoke-static {v0, v2, v3}, Lcom/gmail/heagoo/a/c/ax;->a_014([BII)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_15

    :cond_9d
    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {v0, v1, v2}, Lcom/gmail/heagoo/a/c/ax;->a_014([BII)Ljava/lang/String;
    :try_end_a2
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_a2} :catch_b0

    move-result-object v0

    goto/16 :goto_15

    :cond_a5
    :try_start_a5
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_a8
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_a8} :catch_ab

    move-result-object v0

    goto/16 :goto_15

    :catch_ab
    move-exception v0

    const-string v0, "(un-supported type)"

    goto/16 :goto_15

    :catch_b0
    move-exception v0

    const-string v0, "(error to parse)"

    goto/16 :goto_15
.end method

.method private a(Landroid/database/sqlite/SQLiteDatabase;II)Ljava/util/List;
    .registers 9

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/16 v0, 0x1e

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SELECT * FROM "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " limit "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " offset "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    :goto_31
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_53

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_3d
    iget-object v4, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v0, v4, :cond_4f

    invoke-direct {p0, v2, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->a(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_3d

    :cond_4f
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_31

    :cond_53
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    return-object v1
.end method

.method private a()V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->i:Lcom/gmail/heagoo/sqliteutil/a/b;

    iget-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->g:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/sqliteutil/a/b;->a(Ljava/util/List;)V

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->i:Lcom/gmail/heagoo/sqliteutil/a/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/sqliteutil/a/b;->a()V

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->i:Lcom/gmail/heagoo/sqliteutil/a/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/sqliteutil/a/b;->b()V

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;)V
    .registers 5

    const/16 v3, 0x8

    const/4 v2, 0x0

    iget v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    add-int/lit8 v0, v0, -0x1e

    iput v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    iget v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    if-gez v0, :cond_f

    iput v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    :cond_f
    invoke-direct {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->b()V

    iget v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    if-lez v0, :cond_31

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->l:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    :goto_1b
    iget v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    iget-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->g:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->k:I

    if-ge v0, v1, :cond_37

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->m:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    :goto_2d
    invoke-direct {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->a()V

    return-void

    :cond_31
    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->l:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1b

    :cond_37
    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->m:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_2d
.end method

.method protected static a(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "DOUBLE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "DOUBLE PRECISION"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    :cond_10
    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method private b()V
    .registers 4

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->b:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iget v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    const/16 v2, 0x1e

    invoke-direct {p0, v0, v1, v2}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->a(Landroid/database/sqlite/SQLiteDatabase;II)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->g:Ljava/util/List;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return-void
.end method

.method static synthetic b(Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;)V
    .registers 5

    const/16 v3, 0x8

    const/4 v2, 0x0

    iget v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    add-int/lit8 v0, v0, 0x1e

    iput v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    invoke-direct {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->b()V

    iget v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    if-lez v0, :cond_2b

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->l:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    :goto_15
    iget v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    iget-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->g:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->k:I

    if-ge v0, v1, :cond_31

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->m:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    :goto_27
    invoke-direct {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->a()V

    return-void

    :cond_2b
    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->l:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_15

    :cond_31
    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->m:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_27
.end method

.method protected static b(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "REAL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "FLOAT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    :cond_10
    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method protected static c(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "INTEGER"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "LONG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "TINYINT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "SMALLINT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "MEDIUMINT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "BIGINT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "UNSIGNED BIG INT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "INT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "BOOL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4a

    :cond_48
    const/4 v0, 0x1

    :goto_49
    return v0

    :cond_4a
    const/4 v0, 0x0

    goto :goto_49
.end method

.method protected static d(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "BOOL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method protected static e(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "BLOB"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method protected static f(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "TEXT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_38

    const-string v0, "NCHAR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_38

    const-string v0, "CLOB"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_38

    const-string v0, "VARCHAR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_38

    const-string v0, "CHARACTER"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_38

    const-string v0, "NUMERIC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_38

    const-string v0, "DECIMAL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3a

    :cond_38
    const/4 v0, 0x1

    :goto_39
    return v0

    :cond_3a
    const/4 v0, 0x0

    goto :goto_39
.end method

.method public final a(IZ)V
    .registers 6

    new-instance v1, Landroid/content/Intent;

    const-class v0, Lcom/gmail/heagoo/sqliteutil/SqliteRowViewActivity;

    invoke-direct {v1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "originDbFilePath"

    iget-object v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->a:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Lcom/gmail/heagoo/a/c/ax;->a_001(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v0, "dbFilePath"

    iget-object v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->b:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Lcom/gmail/heagoo/a/c/ax;->a_001(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v0, "tableName"

    iget-object v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->c:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Lcom/gmail/heagoo/a/c/ax;->a_001(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v0, "columnNames"

    iget-object v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->d:Ljava/util/ArrayList;

    invoke-static {v1, v0, v2}, Lcom/gmail/heagoo/a/c/ax;->a_015(Landroid/content/Intent;Ljava/lang/String;Ljava/util/ArrayList;)Landroid/os/Bundle;

    const-string v0, "columnTypes"

    iget-object v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->e:Ljava/util/ArrayList;

    invoke-static {v1, v0, v2}, Lcom/gmail/heagoo/a/c/ax;->a_015(Landroid/content/Intent;Ljava/lang/String;Ljava/util/ArrayList;)Landroid/os/Bundle;

    const-string v0, "columnIsPKs"

    iget-object v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->f:Ljava/util/ArrayList;

    invoke-static {v1, v0, v2}, Lcom/gmail/heagoo/a/c/ax;->a_015(Landroid/content/Intent;Ljava/lang/String;Ljava/util/ArrayList;)Landroid/os/Bundle;

    const-string v2, "rowData"

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->g:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-static {v1, v2, v0}, Lcom/gmail/heagoo/a/c/ax;->a_015(Landroid/content/Intent;Ljava/lang/String;Ljava/util/ArrayList;)Landroid/os/Bundle;

    const-string v0, "themeId"

    iget v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->n:I

    invoke-static {v1, v0, v2}, Lcom/gmail/heagoo/a/c/ax;->a_002(Landroid/content/Intent;Ljava/lang/String;I)Landroid/os/Bundle;

    const/4 v0, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    if-nez p1, :cond_8

    const/4 v0, 0x1

    if-ne p2, v0, :cond_8

    invoke-direct {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->b()V

    :cond_8
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 12

    const/4 v9, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x1

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0, v7}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "themeId"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/ax;->c_006(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->n:I

    const v0, 0x7f030102

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->setContentView(I)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "originDbFilePath"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/ax;->a_008(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->a:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "dbFilePath"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/ax;->a_008(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->b:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "tableName"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/ax;->a_008(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->c:Ljava/lang/String;

    iput v9, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->b:Ljava/lang/String;

    invoke-static {v0, v8, v7}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->d:Ljava/util/ArrayList;

    if-nez v0, :cond_ca

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->d:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->e:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->f:Ljava/util/ArrayList;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "PRAGMA table_info("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v8}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_c7

    const-string v0, "pk"

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    :cond_92
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v0, 0x2

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    iget-object v6, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_aa

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    :cond_aa
    iget-object v4, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->e:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->f:Ljava/util/ArrayList;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-nez v0, :cond_92

    :cond_c7
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_ca
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "SELECT COUNT(*) FROM "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v8}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_eb

    invoke-interface {v0, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->k:I

    :cond_eb
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    iget v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->j:I

    const/16 v2, 0x1e

    invoke-direct {p0, v1, v0, v2}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->a(Landroid/database/sqlite/SQLiteDatabase;II)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->g:Ljava/util/List;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method protected onResume()V
    .registers 7

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const v0, 0x7f0d022f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->h:Landroid/widget/TableLayout;

    new-instance v0, Lcom/gmail/heagoo/sqliteutil/a/b;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->h:Landroid/widget/TableLayout;

    iget v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->n:I

    if-eqz v1, :cond_5b

    const/4 v5, 0x1

    :goto_18
    move-object v1, p0

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Lcom/gmail/heagoo/sqliteutil/a/b;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/sqliteutil/a;Landroid/widget/TableLayout;Lcom/gmail/heagoo/sqliteutil/a/c;Z)V

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->i:Lcom/gmail/heagoo/sqliteutil/a/b;

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->i:Lcom/gmail/heagoo/sqliteutil/a/b;

    iget-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/sqliteutil/a/b;->a(Ljava/util/ArrayList;)V

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->i:Lcom/gmail/heagoo/sqliteutil/a/b;

    iget-object v1, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->g:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/sqliteutil/a/b;->a(Ljava/util/List;)V

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->i:Lcom/gmail/heagoo/sqliteutil/a/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/sqliteutil/a/b;->a()V

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->i:Lcom/gmail/heagoo/sqliteutil/a/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/sqliteutil/a/b;->b()V

    const v0, 0x7f0d0243

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->l:Landroid/widget/Button;

    const v0, 0x7f0d0244

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->m:Landroid/widget/Button;

    iget v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->k:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_5d

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->m:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    :goto_5a
    return-void

    :cond_5b
    const/4 v5, 0x0

    goto :goto_18

    :cond_5d
    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->l:Landroid/widget/Button;

    new-instance v1, Lcom/gmail/heagoo/sqliteutil/i;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/sqliteutil/i;-><init>(Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;->m:Landroid/widget/Button;

    new-instance v1, Lcom/gmail/heagoo/sqliteutil/j;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/sqliteutil/j;-><init>(Lcom/gmail/heagoo/sqliteutil/SqliteTableViewActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_5a
.end method
