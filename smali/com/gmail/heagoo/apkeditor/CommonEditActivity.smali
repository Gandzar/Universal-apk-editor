.class public Lcom/gmail/heagoo/apkeditor/CommonEditActivity;
.super Landroid/app/Activity;

.implements Landroid/text/TextWatcher;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/AdapterView$OnItemSelectedListener;
.implements Lcom/gmail/heagoo/apkeditor/cu;

.field private A:Ljava/lang/String;

.field private B:Ljava/lang/String;

.field private C:I

.field private D:I

.field private E:Ljava/lang/String;

.field private a:Ljava/lang/String;

.field private b:Lcom/gmail/heagoo/common/b;

.field private c:Landroid/widget/ImageView;

.field private d:Landroid/widget/ImageView;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/widget/TextView;

.field private g:Landroid/widget/TextView;

.field private h:Landroid/widget/TextView;

.field private i:Landroid/widget/EditText;

.field private j:Landroid/widget/EditText;

.field private k:Landroid/widget/EditText;

.field private l:Landroid/widget/EditText;

.field private m:Landroid/widget/EditText;

.field private n:Landroid/widget/EditText;

.field private o:Landroid/widget/EditText;

.field private p:Landroid/widget/CheckBox;

.field private q:Landroid/widget/CheckBox;

.field private r:Landroid/view/View;

.field private s:Lcom/gmail/heagoo/apkeditor/a/i;

.field private t:Lcom/gmail/heagoo/apkeditor/a/g;

.field private u:Lcom/gmail/heagoo/apkeditor/by;

.field private v:Landroid/widget/Spinner;

.field private w:Landroid/widget/Spinner;

.field private x:Ljava/lang/String;

.field private y:Ljava/util/Map;

.field private z:Ljava/lang/String;

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/by;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/by;-><init>(Lcom/gmail/heagoo/apkeditor/CommonEditActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->u:Lcom/gmail/heagoo/apkeditor/by;

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/CommonEditActivity;Lcom/gmail/heagoo/apkeditor/a/i;)Lcom/gmail/heagoo/apkeditor/a/i;
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->s:Lcom/gmail/heagoo/apkeditor/a/i;

    return-object p1
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/CommonEditActivity;Lcom/gmail/heagoo/common/b;)Lcom/gmail/heagoo/common/b;
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->b:Lcom/gmail/heagoo/common/b;

    return-object p1
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/CommonEditActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->a:Ljava/lang/String;

    return-object v0
.end method

.method private a()V
    .registers 13

    const/4 v11, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/bin/_wrapper.apk"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/bin"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_4b

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_4b

    const-string v0, "Cannot create bin directory"

    invoke-static {p0, v0, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_4a
    return-void

    :cond_4b
    const/4 v1, 0x4

    invoke-static {v1}, Lcom/gmail/heagoo/common/s;->a(I)Ljava/lang/String;

    move-result-object v3

    :try_start_50
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tmp"

    invoke-static {p0, v4}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ".xml"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->x:Ljava/lang/String;
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_6b} :catch_156

    const/4 v1, 0x0

    :try_start_6c
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    iget-object v1, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_7b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_6c .. :try_end_7b} :catch_1d4
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_7b} :catch_156

    :goto_7b
    :try_start_7b
    const-string v4, "info"

    const/4 v5, 0x0

    invoke-virtual {p0, v4, v5}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "wrapper_ver"

    const-string v6, ""

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_9b

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_98
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_98} :catch_156

    move-result v5

    if-nez v5, :cond_c2

    :cond_9b
    :try_start_9b
    const-string v5, "_wrapper"

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    invoke-static {v5, v6}, Lcom/gmail/heagoo/a/c/a;->b(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    invoke-static {v2}, Lcom/gmail/heagoo/a/c/a;->i(Ljava/lang/String;)V

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "wrapper_ver"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_9b .. :try_end_c2} :catch_1d1

    :cond_c2
    :goto_c2
    :try_start_c2
    new-instance v4, Ljava/util/zip/ZipFile;

    invoke-direct {v4, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    const-string v1, "AndroidManifest.xml"

    invoke-virtual {v4, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v5

    new-instance v6, Lcom/gmail/heagoo/apkeditor/a/a/o;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->x:Ljava/lang/String;

    invoke-direct {v6, v5, v1}, Lcom/gmail/heagoo/apkeditor/a/a/o;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const-string v1, "com.example.droidpluginwrapper"

    iget-object v7, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    invoke-virtual {v6, v1, v7}, Lcom/gmail/heagoo/apkeditor/a/a/o;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "DroidPluginWrapper"

    iget-object v7, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->A:Ljava/lang/String;

    invoke-virtual {v6, v1, v7}, Lcom/gmail/heagoo/apkeditor/a/a/o;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "1.x.y"

    iget-object v7, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->B:Ljava/lang/String;

    invoke-virtual {v6, v1, v7}, Lcom/gmail/heagoo/apkeditor/a/a/o;->a(Ljava/lang/String;Ljava/lang/String;)V

    move v1, v0

    :goto_ee
    const/16 v7, 0x9

    if-ge v1, v7, :cond_123

    add-int/lit8 v7, v1, 0x30

    int-to-char v7, v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "com.morgoo.droidplugin_stub_P0"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "com.morgoo.droidplugin_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "_P0"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v8, v7}, Lcom/gmail/heagoo/apkeditor/a/a/o;->a(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_ee

    :cond_123
    iget v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->C:I

    invoke-virtual {v6, v1}, Lcom/gmail/heagoo/apkeditor/a/a/o;->b(I)V

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->D:I

    if-gez v1, :cond_167

    :goto_12c
    invoke-virtual {v6, v0}, Lcom/gmail/heagoo/apkeditor/a/a/o;->a(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/a/g;->v:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16d

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/a/g;->v:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_146
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_155
    .catch Ljava/lang/Exception; {:try_start_c2 .. :try_end_155} :catch_156

    goto :goto_146

    :catch_156
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_4a

    :cond_167
    :try_start_167
    iget v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->D:I

    goto :goto_12c

    :cond_16a
    invoke-virtual {v6, v1}, Lcom/gmail/heagoo/apkeditor/a/a/o;->a(Ljava/util/List;)V

    :cond_16d
    invoke-virtual {v6}, Lcom/gmail/heagoo/apkeditor/a/a/o;->a()V

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_176
    .catch Ljava/lang/Exception; {:try_start_167 .. :try_end_176} :catch_156

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "AndroidManifest.xml"

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->x:Ljava/lang/String;

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "assets/1.apk"

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->a:Ljava/lang/String;

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->E:Ljava/lang/String;

    if-eqz v1, :cond_1c5

    const-string v1, "res/drawable/ic_launcher.png"

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->E:Ljava/lang/String;

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_194
    :goto_194
    new-instance v1, Landroid/content/Intent;

    const-class v4, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;

    invoke-direct {v1, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "apkPath"

    invoke-static {v1, v4, v2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v2, "packageName"

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v4, v4, Lcom/gmail/heagoo/apkeditor/a/g;->e:Ljava/lang/String;

    invoke-static {v1, v2, v4}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v2, "otherReplaces"

    invoke-static {v1, v2, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lcom/gmail/heagoo/apkeditor/a/a/n;

    invoke-direct {v2, v3}, Lcom/gmail/heagoo/apkeditor/a/a/n;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v2, "interfaces"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_4a

    :cond_1c5
    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->b()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_194

    const-string v4, "res/drawable/ic_launcher.png"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_194

    :catch_1d1
    move-exception v1

    goto/16 :goto_c2

    :catch_1d4
    move-exception v4

    goto/16 :goto_7b
.end method

.method private static a(Landroid/widget/TextView;Landroid/widget/EditText;I)V
    .registers 6

    const/16 v2, 0x8

    const/4 v1, 0x0

    const/4 v0, -0x1

    if-eq p2, v0, :cond_14

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setVisibility(I)V

    :goto_13
    return-void

    :cond_14
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setVisibility(I)V

    goto :goto_13
.end method

.method private a(ZZ)V
    .registers 10

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "AndroidManifest.xml"

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->x:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;

    invoke-direct {v2, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "apkPath"

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->a:Ljava/lang/String;

    invoke-static {v2, v1, v3}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v1, "packageName"

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v3, v3, Lcom/gmail/heagoo/apkeditor/a/g;->e:Ljava/lang/String;

    invoke-static {v2, v1, v3}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v1, "otherReplaces"

    invoke-static {v2, v1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/a/g;->e:Ljava/lang/String;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->p:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_43

    const-string v0, "newPackageNameInArsc"

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    :cond_43
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v0, v0, Lcom/gmail/heagoo/apkeditor/a/g;->j:I

    if-gez v0, :cond_65

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->A:Ljava/lang/String;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v1, v1, Lcom/gmail/heagoo/apkeditor/a/g;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "oldAppNameInArsc"

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v1, v1, Lcom/gmail/heagoo/apkeditor/a/g;->c:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v0, "newAppNameInArsc"

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->A:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    :cond_65
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->y:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_cb

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->y:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_7c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v5, "\\."

    const-string v6, "/"

    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "L"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v5, "\\."

    const-string v6, "/"

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "L"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7c

    :cond_c6
    const-string v0, "classRenames"

    invoke-static {v2, v0, v3}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/util/Map;)V

    :cond_cb
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v1, v1, Lcom/gmail/heagoo/apkeditor/a/g;->m:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_e9

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->E:Ljava/lang/String;

    if-eqz v1, :cond_e9

    new-instance v1, Lcom/gmail/heagoo/apkeditor/a/j;

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v3, v3, Lcom/gmail/heagoo/apkeditor/a/g;->m:I

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->E:Ljava/lang/String;

    invoke-direct {v1, v3, v4}, Lcom/gmail/heagoo/apkeditor/a/j;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e9
    if-eqz p2, :cond_107

    new-instance v1, Lcom/gmail/heagoo/apkeditor/a/a/p;

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v3, v3, Lcom/gmail/heagoo/apkeditor/a/g;->e:Ljava/lang/String;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    invoke-direct {v1, v3, v4}, Lcom/gmail/heagoo/apkeditor/a/a/p;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/gmail/heagoo/apkeditor/a/a/q;

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v3, v3, Lcom/gmail/heagoo/apkeditor/a/g;->e:Ljava/lang/String;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    invoke-direct {v1, v3, v4}, Lcom/gmail/heagoo/apkeditor/a/a/q;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_107
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_112

    const-string v1, "interfaces"

    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    :cond_112
    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/CommonEditActivity;)Lcom/gmail/heagoo/apkeditor/a/i;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->s:Lcom/gmail/heagoo/apkeditor/a/i;

    return-object v0
.end method

.method private b()Ljava/lang/String;
    .registers 10

    :try_start_0
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->b:Lcom/gmail/heagoo/common/b;

    iget-object v1, v1, Lcom/gmail/heagoo/common/b;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_77

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tmp"

    invoke-static {p0, v2}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_launcher"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->b:Lcom/gmail/heagoo/common/b;

    iget-object v2, v1, Lcom/gmail/heagoo/common/b;->c:Landroid/graphics/drawable/Drawable;

    instance-of v1, v2, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v1, :cond_49

    move-object v0, v2

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    move-object v1, v0

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_49

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    :goto_35
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    move-object v1, v3

    :goto_48
    return-object v1

    :cond_49
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    if-lez v1, :cond_55

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    if-gtz v1, :cond_79

    :cond_55
    const/4 v1, 0x1

    const/4 v4, 0x1

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    :goto_5d
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v4}, Landroid/graphics/Canvas;->getWidth()I

    move-result v7

    invoke-virtual {v4}, Landroid/graphics/Canvas;->getHeight()I

    move-result v8

    invoke-virtual {v2, v5, v6, v7, v8}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_72} :catch_73

    goto :goto_35

    :catch_73
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_77
    const/4 v1, 0x0

    goto :goto_48

    :cond_79
    :try_start_79
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_86} :catch_73

    move-result-object v1

    goto :goto_5d
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/CommonEditActivity;)Lcom/gmail/heagoo/common/b;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->b:Lcom/gmail/heagoo/common/b;

    return-object v0
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/CommonEditActivity;)Lcom/gmail/heagoo/apkeditor/by;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->u:Lcom/gmail/heagoo/apkeditor/by;

    return-object v0
.end method

.method public final a(Ljava/lang/String;)V
    .registers 6

    const/16 v3, 0x8

    const/4 v2, -0x1

    if-nez p1, :cond_ab

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->s:Lcom/gmail/heagoo/apkeditor/a/i;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/a/i;->a()Lcom/gmail/heagoo/apkeditor/a/g;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->b:Lcom/gmail/heagoo/common/b;

    iget-object v1, v1, Lcom/gmail/heagoo/common/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lcom/gmail/heagoo/apkeditor/a/g;->c:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->c:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->b:Lcom/gmail/heagoo/common/b;

    iget-object v1, v1, Lcom/gmail/heagoo/common/b;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->e:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->b:Lcom/gmail/heagoo/common/b;

    iget-object v1, v1, Lcom/gmail/heagoo/common/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->i:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->b:Lcom/gmail/heagoo/common/b;

    iget-object v1, v1, Lcom/gmail/heagoo/common/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->j:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v1, v1, Lcom/gmail/heagoo/apkeditor/a/g;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v0, v0, Lcom/gmail/heagoo/apkeditor/a/g;->k:I

    if-ne v0, v2, :cond_a1

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->l:Landroid/widget/EditText;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setVisibility(I)V

    const v0, 0x7f0d00df

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_4e
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->k:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v1, v1, Lcom/gmail/heagoo/apkeditor/a/g;->a:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v0, v0, Lcom/gmail/heagoo/apkeditor/a/g;->b:I

    if-lt v0, v2, :cond_6b

    const/4 v1, 0x3

    if-ge v0, v1, :cond_6b

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->v:Landroid/widget/Spinner;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_6b
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->d:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->b:Lcom/gmail/heagoo/common/b;

    iget-object v1, v1, Lcom/gmail/heagoo/common/b;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v0, v0, Lcom/gmail/heagoo/apkeditor/a/g;->m:I

    if-eq v0, v2, :cond_7f

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->d:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_7f
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->f:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->m:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v2, v2, Lcom/gmail/heagoo/apkeditor/a/g;->g:I

    invoke-static {v0, v1, v2}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->a(Landroid/widget/TextView;Landroid/widget/EditText;I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->g:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->n:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v2, v2, Lcom/gmail/heagoo/apkeditor/a/g;->h:I

    invoke-static {v0, v1, v2}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->a(Landroid/widget/TextView;Landroid/widget/EditText;I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->h:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->o:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v2, v2, Lcom/gmail/heagoo/apkeditor/a/g;->i:I

    invoke-static {v0, v1, v2}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->a(Landroid/widget/TextView;Landroid/widget/EditText;I)V

    :goto_a0
    return-void

    :cond_a1
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->l:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v1, v1, Lcom/gmail/heagoo/apkeditor/a/g;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4e

    :cond_ab
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070049

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->finish()V

    goto :goto_a0
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 6

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->E:Ljava/lang/String;

    :try_start_2
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->E:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->d:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_d} :catch_e

    :goto_d
    return-void

    :catch_e
    move-exception v0

    goto :goto_d
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    const-string v0, ".png"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 4

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v1, v1, Lcom/gmail/heagoo/apkeditor/a/g;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->r:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_19
    return-void

    :cond_1a
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->r:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_19
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    return-object v0
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 12

    const/4 v1, -0x1

    const/4 v6, 0x1

    const/4 v5, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v2, 0x7f0d008b

    if-ne v0, v2, :cond_10

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->finish()V

    :cond_f
    :goto_f
    return-void

    :cond_10
    const v2, 0x7f0d00d0

    if-ne v0, v2, :cond_23a

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->k:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput v5, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->C:I

    :try_start_21
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->C:I
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_2b} :catch_130

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->i:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->A:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->j:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->l:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->B:Ljava/lang/String;

    :try_start_57
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->m:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_263

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_70} :catch_13d

    move-result v3

    :goto_71
    :try_start_71
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->n:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_260

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_8a} :catch_250

    move-result v2

    :goto_8b
    :try_start_8b
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->o:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, ""

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_25d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_a4
    .catch Ljava/lang/Exception; {:try_start_8b .. :try_end_a4} :catch_255

    move-result v0

    :goto_a5
    const-string v7, "Invalid Package Name"

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    const-string v8, ""

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    invoke-static {p0, v7, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    move v4, v5

    :goto_b9
    if-eqz v4, :cond_f

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->v:Landroid/widget/Spinner;

    invoke-virtual {v4}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->D:I

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->E:Ljava/lang/String;

    if-nez v4, :cond_17e

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v4, v4, Lcom/gmail/heagoo/apkeditor/a/g;->c:Ljava/lang/String;

    iget-object v7, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->A:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17e

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v4, v4, Lcom/gmail/heagoo/apkeditor/a/g;->e:Ljava/lang/String;

    iget-object v7, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17e

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v4, v4, Lcom/gmail/heagoo/apkeditor/a/g;->a:I

    iget v7, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->C:I

    if-ne v4, v7, :cond_17e

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v4, v4, Lcom/gmail/heagoo/apkeditor/a/g;->b:I

    iget v7, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->D:I

    if-ne v4, v7, :cond_17e

    move v4, v6

    :goto_f2
    iget-object v7, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v7, v7, Lcom/gmail/heagoo/apkeditor/a/g;->k:I

    if-eq v7, v1, :cond_25a

    if-eqz v4, :cond_181

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v1, v1, Lcom/gmail/heagoo/apkeditor/a/g;->d:Ljava/lang/String;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->B:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_181

    move v1, v6

    :goto_107
    if-eqz v1, :cond_183

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v1, v1, Lcom/gmail/heagoo/apkeditor/a/g;->g:I

    if-ne v1, v3, :cond_183

    move v1, v6

    :goto_110
    if-eqz v1, :cond_185

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v1, v1, Lcom/gmail/heagoo/apkeditor/a/g;->h:I

    if-ne v1, v2, :cond_185

    move v1, v6

    :goto_119
    if-eqz v1, :cond_187

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget v1, v1, Lcom/gmail/heagoo/apkeditor/a/g;->i:I

    if-ne v1, v0, :cond_187

    move v1, v6

    :goto_122
    if-eqz v1, :cond_189

    const v0, 0x7f0700b5

    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_f

    :catch_130
    move-exception v0

    const v0, 0x7f070098

    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_f

    :catch_13d
    move-exception v0

    move v0, v1

    move v2, v1

    :goto_140
    move v3, v2

    move v2, v0

    move v0, v1

    goto/16 :goto_a5

    :cond_145
    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v8, 0x80

    if-lt v4, v8, :cond_15b

    const-string v4, "Package name is too long"

    invoke-static {p0, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    move v4, v5

    goto/16 :goto_b9

    :cond_15b
    move v4, v5

    :goto_15c
    iget-object v8, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v4, v8, :cond_17b

    iget-object v8, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    invoke-virtual {v8, v4}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x7f

    if-le v8, v9, :cond_178

    invoke-static {p0, v7, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    move v4, v5

    goto/16 :goto_b9

    :cond_178
    add-int/lit8 v4, v4, 0x1

    goto :goto_15c

    :cond_17b
    move v4, v6

    goto/16 :goto_b9

    :cond_17e
    move v4, v5

    goto/16 :goto_f2

    :cond_181
    move v1, v5

    goto :goto_107

    :cond_183
    move v1, v5

    goto :goto_110

    :cond_185
    move v1, v5

    goto :goto_119

    :cond_187
    move v1, v5

    goto :goto_122

    :cond_189
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->w:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v4, v4, Lcom/gmail/heagoo/apkeditor/a/g;->e:Ljava/lang/String;

    iget-object v7, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1a2

    if-ne v1, v6, :cond_1a2

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->a()V

    goto/16 :goto_f

    :cond_1a2
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->q:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_227

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    iget-object v1, v1, Lcom/gmail/heagoo/apkeditor/a/g;->e:Ljava/lang/String;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_227

    move v1, v6

    :goto_1b7
    :try_start_1b7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "tmp"

    invoke-static {p0, v7}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ".xml"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->x:Ljava/lang/String;

    new-instance v4, Ljava/util/zip/ZipFile;

    iget-object v7, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->a:Ljava/lang/String;

    invoke-direct {v4, v7}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    const-string v7, "AndroidManifest.xml"

    invoke-virtual {v4, v7}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v7

    new-instance v8, Lcom/gmail/heagoo/apkeditor/a/g;

    invoke-direct {v8}, Lcom/gmail/heagoo/apkeditor/a/g;-><init>()V

    iget-object v9, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->A:Ljava/lang/String;

    iput-object v9, v8, Lcom/gmail/heagoo/apkeditor/a/g;->c:Ljava/lang/String;

    iget-object v9, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->z:Ljava/lang/String;

    iput-object v9, v8, Lcom/gmail/heagoo/apkeditor/a/g;->e:Ljava/lang/String;

    iget v9, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->C:I

    iput v9, v8, Lcom/gmail/heagoo/apkeditor/a/g;->a:I

    iget-object v9, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->B:Ljava/lang/String;

    iput-object v9, v8, Lcom/gmail/heagoo/apkeditor/a/g;->d:Ljava/lang/String;

    iget v9, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->D:I

    iput v9, v8, Lcom/gmail/heagoo/apkeditor/a/g;->b:I

    iput v3, v8, Lcom/gmail/heagoo/apkeditor/a/g;->g:I

    iput v2, v8, Lcom/gmail/heagoo/apkeditor/a/g;->h:I

    iput v0, v8, Lcom/gmail/heagoo/apkeditor/a/g;->i:I

    new-instance v0, Lcom/gmail/heagoo/apkeditor/a/a/e;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->x:Ljava/lang/String;

    invoke-direct {v0, v7, v2, v1}, Lcom/gmail/heagoo/apkeditor/a/a/e;-><init>(Ljava/io/InputStream;Ljava/lang/String;Z)V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->t:Lcom/gmail/heagoo/apkeditor/a/g;

    invoke-virtual {v0, v2, v8}, Lcom/gmail/heagoo/apkeditor/a/a/e;->a(Lcom/gmail/heagoo/apkeditor/a/g;Lcom/gmail/heagoo/apkeditor/a/g;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/a/a/e;->a()V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/a/a/e;->b()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->y:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_222
    .catch Ljava/lang/Exception; {:try_start_1b7 .. :try_end_222} :catch_229

    invoke-direct {p0, v5, v1}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->a(ZZ)V

    goto/16 :goto_f

    :cond_227
    move v1, v5

    goto :goto_1b7

    :catch_229
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_f

    :cond_23a
    const v1, 0x7f0d00d4

    if-ne v0, v1, :cond_f

    new-instance v0, Lcom/gmail/heagoo/apkeditor/cn;

    const-string v3, ".png"

    const-string v4, "launcher.png"

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p0

    invoke-direct/range {v0 .. v5}, Lcom/gmail/heagoo/apkeditor/cn;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/apkeditor/cu;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/cn;->show()V

    goto/16 :goto_f

    :catch_250
    move-exception v0

    move v0, v1

    move v2, v3

    goto/16 :goto_140

    :catch_255
    move-exception v0

    move v0, v2

    move v2, v3

    goto/16 :goto_140

    :cond_25a
    move v1, v4

    goto/16 :goto_107

    :cond_25d
    move v0, v1

    goto/16 :goto_a5

    :cond_260
    move v2, v1

    goto/16 :goto_8b

    :cond_263
    move v3, v1

    goto/16 :goto_71
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 9

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->setTheme(I)V

    invoke-static {p0}, Lcom/rizal/via/RizalDialog;->rizalvia(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/rizal/via/update/apkeditor/RizalViaMain;->RizalShow(Landroid/content/Context;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f03002f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->setContentView(I)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "apkPath"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->a:Ljava/lang/String;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/bx;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/bx;-><init>(Lcom/gmail/heagoo/apkeditor/CommonEditActivity;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/bx;->start()V

    const v0, 0x7f0d00cb

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->c:Landroid/widget/ImageView;

    const v0, 0x7f0d00d4

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->d:Landroid/widget/ImageView;

    const v0, 0x7f0d00cc

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->e:Landroid/widget/TextView;

    const v0, 0x7f0d00e1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->f:Landroid/widget/TextView;

    const v0, 0x7f0d00e3

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->g:Landroid/widget/TextView;

    const v0, 0x7f0d00e5

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->h:Landroid/widget/TextView;

    const v0, 0x7f0d00d5

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->i:Landroid/widget/EditText;

    const v0, 0x7f0d00d6

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->j:Landroid/widget/EditText;

    const v0, 0x7f0d00de

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->k:Landroid/widget/EditText;

    const v0, 0x7f0d00e0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->l:Landroid/widget/EditText;

    const v0, 0x7f0d00e2

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->m:Landroid/widget/EditText;

    const v0, 0x7f0d00e4

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->n:Landroid/widget/EditText;

    const v0, 0x7f0d00e6

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->o:Landroid/widget/EditText;

    const v0, 0x7f0d00db

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->p:Landroid/widget/CheckBox;

    const v0, 0x7f0d00dc

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->q:Landroid/widget/CheckBox;

    const v0, 0x7f0d00d7

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->r:Landroid/view/View;

    const v0, 0x7f0d00da

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->w:Landroid/widget/Spinner;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pro"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_195

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->j:Landroid/widget/EditText;

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setEnabled(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->w:Landroid/widget/Spinner;

    invoke-virtual {v0, v4}, Landroid/widget/Spinner;->setEnabled(Z)V

    const v0, 0x7f0d00db

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setEnabled(Z)V

    :goto_10a
    const v0, 0x7f0d00dd

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->v:Landroid/widget/Spinner;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const v2, 0x7f0700a5

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    const v2, 0x7f0700a6

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v5

    const v2, 0x7f0700a7

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v6

    const/4 v2, 0x3

    const v3, 0x7f0700a8

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    new-instance v2, Landroid/widget/ArrayAdapter;

    const v3, 0x1090008

    invoke-direct {v2, p0, v3, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v1, 0x1090009

    invoke-virtual {v2, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->v:Landroid/widget/Spinner;

    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    new-array v1, v6, [Ljava/lang/String;

    const v2, 0x7f0700d6

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    const v2, 0x7f0700d4

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v5

    new-instance v0, Landroid/widget/ArrayAdapter;

    const v2, 0x1090008

    invoke-direct {v0, p0, v2, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v1, 0x1090009

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->w:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->w:Landroid/widget/Spinner;

    invoke-virtual {v0, p0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    const v0, 0x7f0d008b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d00d0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_195
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->j:Landroid/widget/EditText;

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    goto/16 :goto_10a
.end method

.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 9

    const/16 v2, 0x8

    const/4 v1, 0x0

    const/4 v0, 0x1

    if-ne p3, v0, :cond_11

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->p:Landroid/widget/CheckBox;

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->q:Landroid/widget/CheckBox;

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    :goto_10
    return-void

    :cond_11
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->p:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/CommonEditActivity;->q:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    goto :goto_10
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method
