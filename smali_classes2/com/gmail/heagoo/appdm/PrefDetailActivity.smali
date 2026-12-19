.class public Lcom/gmail/heagoo/appdm/PrefDetailActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;
.implements Lcom/gmail/heagoo/sqliteutil/a/c;

.field protected a:Ljava/lang/String;

.field protected b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Lcom/gmail/heagoo/appdm/m;

.field private e:Landroid/widget/ScrollView;

.field private f:Landroid/widget/ProgressBar;

.field private g:Landroid/widget/TableLayout;

.field private h:Ljava/util/LinkedHashMap;

.field private i:Ljava/util/LinkedHashMap;

.field private j:Ljava/util/ArrayList;

.field private l:Z

.field private m:Lcom/gmail/heagoo/sqliteutil/a/b;

.field private n:Lcom/gmail/heagoo/appdm/l;

.field private o:Landroid/widget/Button;

.field private p:I

.field private q:Z

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Lcom/gmail/heagoo/appdm/l;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/appdm/l;-><init>(Lcom/gmail/heagoo/appdm/PrefDetailActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->n:Lcom/gmail/heagoo/appdm/l;

    return-void
.end method

.method static synthetic a(Z)Lcom/gmail/heagoo/common/ccc;
    .registers 2

    if-eqz p0, :cond_8

    new-instance v0, Lcom/gmail/heagoo/sqliteutil/c;

    invoke-direct {v0}, Lcom/gmail/heagoo/sqliteutil/c;-><init>()V

    :goto_7
    return-object v0

    :cond_8
    new-instance v0, Lcom/gmail/heagoo/common/c;

    invoke-direct {v0}, Lcom/gmail/heagoo/common/c;-><init>()V

    goto :goto_7
.end method

.method static synthetic a(Lcom/gmail/heagoo/appdm/PrefDetailActivity;)V
    .registers 3

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->m:Lcom/gmail/heagoo/sqliteutil/a/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/sqliteutil/a/b;->b()V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->e:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->o:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->f:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/appdm/PrefDetailActivity;Ljava/util/LinkedHashMap;)V
    .registers 8

    if-eqz p1, :cond_6e

    iput-object p1, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->h:Ljava/util/LinkedHashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->j:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const-string v1, ""

    if-eqz v4, :cond_30

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_30
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_3c
    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->m:Lcom/gmail/heagoo/sqliteutil/a/b;

    if-nez v0, :cond_4e

    new-instance v0, Lcom/gmail/heagoo/sqliteutil/a/b;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->g:Landroid/widget/TableLayout;

    iget-boolean v5, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->q:Z

    move-object v1, p0

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Lcom/gmail/heagoo/sqliteutil/a/b;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/sqliteutil/a;Landroid/widget/TableLayout;Lcom/gmail/heagoo/sqliteutil/a/c;Z)V

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->m:Lcom/gmail/heagoo/sqliteutil/a/b;

    :cond_4e
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "Key"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "Value"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->m:Lcom/gmail/heagoo/sqliteutil/a/b;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/sqliteutil/a/b;->a(Ljava/util/ArrayList;)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->m:Lcom/gmail/heagoo/sqliteutil/a/b;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/sqliteutil/a/b;->a(Ljava/util/List;)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->m:Lcom/gmail/heagoo/sqliteutil/a/b;

    invoke-virtual {v0}, Lcom/gmail/heagoo/sqliteutil/a/b;->a()V

    :cond_6e
    return-void
.end method

.method static synthetic b(Lcom/gmail/heagoo/appdm/PrefDetailActivity;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->l:Z

    return v0
.end method

.method public final a()V
    .registers 2

    new-instance v0, Lcom/gmail/heagoo/appdm/m;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/appdm/m;-><init>(Lcom/gmail/heagoo/appdm/PrefDetailActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->d:Lcom/gmail/heagoo/appdm/m;

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->d:Lcom/gmail/heagoo/appdm/m;

    invoke-virtual {v0}, Lcom/gmail/heagoo/appdm/m;->start()V

    return-void
.end method

.method public final a(IZ)V
    .registers 9

    const/4 v4, 0x1

    if-nez p2, :cond_12

    new-instance v0, Lcom/gmail/heagoo/appdm/h;

    iget-object v2, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->i:Ljava/util/LinkedHashMap;

    iget v5, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->p:I

    move-object v1, p0

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/gmail/heagoo/appdm/h;-><init>(Lcom/gmail/heagoo/appdm/PrefDetailActivity;Ljava/util/Map;IZI)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :goto_11
    return-void

    :cond_12
    new-instance v0, Lcom/gmail/heagoo/appdm/h;

    iget-object v2, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->h:Ljava/util/LinkedHashMap;

    iget v5, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->p:I

    move-object v1, p0

    move v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/gmail/heagoo/appdm/h;-><init>(Lcom/gmail/heagoo/appdm/PrefDetailActivity;Ljava/util/Map;IZI)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_11
.end method

.method public final a(Ljava/lang/String;)V
    .registers 4

    if-nez p1, :cond_9

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->n:Lcom/gmail/heagoo/appdm/l;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/appdm/l;->sendEmptyMessage(I)Z

    :goto_8
    return-void

    :cond_9
    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->n:Lcom/gmail/heagoo/appdm/l;

    invoke-virtual {v0, p1}, Lcom/gmail/heagoo/appdm/l;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->n:Lcom/gmail/heagoo/appdm/l;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/appdm/l;->sendEmptyMessage(I)Z

    goto :goto_8
.end method

.method public final a(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->h:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->l:Z

    if-eqz v0, :cond_26

    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->b:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->h:Ljava/util/LinkedHashMap;

    invoke-static {v1, v0}, Lcom/gmail/heagoo/a/c/ax;->a_005(Ljava/util/Map;Ljava/io/OutputStream;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->b:Ljava/lang/String;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->a:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->l:Z

    invoke-static {p0, v0, v1, v2}, Lcom/gmail/heagoo/appdm/util/FileCopyUtil;->copyBack(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    :goto_21
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->setResult(I)V

    return-void

    :cond_26
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->a:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->h:Ljava/util/LinkedHashMap;

    invoke-static {v1, v0}, Lcom/gmail/heagoo/a/c/ax;->a_005(Ljava/util/Map;Ljava/io/OutputStream;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    goto :goto_21
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    packed-switch p1, :pswitch_data_e

    :cond_3
    :goto_3
    return-void

    :pswitch_4
    if-eqz p2, :cond_3

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->setResult(I)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->a()V

    goto :goto_3

    :pswitch_data_e
    .packed-switch 0x3e8
        :pswitch_4
    .end packed-switch
.end method

.method public onClick(Landroid/view/View;)V
    .registers 12

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d010a

    if-ne v0, v1, :cond_f

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->finish()V

    :cond_e
    :goto_e
    return-void

    :cond_f
    const v1, 0x7f0d0231

    if-ne v0, v1, :cond_be

    const v0, 0x7f0d0230

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v0, ""

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    const v0, 0x7f07013a

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_e

    :cond_3c
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->h:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_50
    :goto_50
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f9

    move v0, v2

    :goto_71
    if-nez v0, :cond_84

    if-eqz v8, :cond_84

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_84

    move v0, v2

    :cond_84
    if-eqz v0, :cond_50

    invoke-virtual {v5, v1, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v8, :cond_9e

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_9a
    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_50

    :cond_9e
    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9a

    :cond_a4
    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b3

    iput-object v5, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->i:Ljava/util/LinkedHashMap;

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->m:Lcom/gmail/heagoo/sqliteutil/a/b;

    invoke-virtual {v0, v6}, Lcom/gmail/heagoo/sqliteutil/a/b;->b(Ljava/util/List;)V

    goto/16 :goto_e

    :cond_b3
    const-string v0, "No record found."

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_e

    :cond_be
    const v1, 0x7f0d022d

    if-ne v0, v1, :cond_e

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/neweditor/EditorActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "filePath"

    iget-object v3, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->b:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "realFilePath"

    iget-object v3, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->a:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "isRootMode"

    iget-boolean v3, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->l:Z

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v2, "resourceIds"

    const/4 v3, 0x3

    new-array v3, v3, [I

    fill-array-data v3, :array_fc

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    const/16 v1, 0x3e8

    invoke-virtual {p0, v0, v1}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_e

    :cond_f9
    move v0, v3

    goto/16 :goto_71

    :array_fc
    .array-data 4
        0x7f07002a
        0x7f070029
        0x7f07002f
    .end array-data
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "themeId"

    invoke-static {v2, v3}, Lcom/gmail/heagoo/a/c/ax;->c_006(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->p:I

    iget v2, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->p:I

    if-eqz v2, :cond_e1

    :goto_18
    iput-boolean v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->q:Z

    const v0, 0x7f0300ea

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->setContentView(I)V

    :try_start_20
    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x80

    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v2, "com.gmail.heagoo.publish_channel"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "gplay"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_3b} :catch_e4

    :goto_3b
    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "isRootMode"

    invoke-static {v0, v2}, Lcom/gmail/heagoo/a/c/ax;->b_007(Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->l:Z

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "appName"

    invoke-static {v0, v2}, Lcom/gmail/heagoo/a/c/ax;->a_008(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->c:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "xmlFilePath"

    invoke-static {v0, v2}, Lcom/gmail/heagoo/a/c/ax;->a_008(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->a:Ljava/lang/String;

    const v0, 0x7f0d022e

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->e:Landroid/widget/ScrollView;

    const v0, 0x7f0d00bc

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->f:Landroid/widget/ProgressBar;

    const v0, 0x7f0d022f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->g:Landroid/widget/TableLayout;

    const v0, 0x7f0d022a

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0d022c

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->a:Ljava/lang/String;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x4

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0d010a

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0231

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->o:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->o:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->o:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d022d

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefDetailActivity;->a()V

    return-void

    :cond_e1
    move v0, v1

    goto/16 :goto_18

    :catch_e4
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_3b
.end method

.method public onDestroy()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method
