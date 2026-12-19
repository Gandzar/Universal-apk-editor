.class public Lcom/gmail/heagoo/appdm/PrefOverallActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;

.field private A:Landroid/graphics/drawable/Drawable;

.field private B:Landroid/graphics/drawable/Drawable;

.field private C:Landroid/graphics/drawable/Drawable;

.field private D:Landroid/graphics/drawable/Drawable;

.field private E:I

.field private G:Z

.field private H:Z

.field private J:Z

.field private K:J

.field private L:J

.field private M:J

.field private N:I

.field private O:I

.field private P:Z

.field a:Ljava/lang/String;

.field b:I

.field private c:Ljava/lang/String;

.field private d:Lcom/gmail/heagoo/appdm/ac;

.field private e:Landroid/widget/ListView;

.field private f:Landroid/widget/ListView;

.field private g:Landroid/widget/ListView;

.field private h:Landroid/widget/ListView;

.field private i:Landroid/widget/LinearLayout;

.field private j:Landroid/widget/ProgressBar;

.field private k:Landroid/widget/TextView;

.field private l:Landroid/content/pm/PackageManager;

.field private m:Landroid/content/pm/ApplicationInfo;

.field private n:Landroid/content/pm/PackageInfo;

.field private o:Ljava/lang/String;

.field private p:Lcom/gmail/heagoo/appdm/ad;

.field private q:Ljava/util/List;

.field private r:Ljava/util/List;

.field private s:Landroid/widget/RadioButton;

.field private t:Landroid/widget/RadioButton;

.field private u:Landroid/widget/RadioButton;

.field private v:Landroid/widget/RadioButton;

.field private w:Landroid/graphics/drawable/Drawable;

.field private x:Landroid/graphics/drawable/Drawable;

.field private y:Landroid/graphics/drawable/Drawable;

.field private z:Landroid/graphics/drawable/Drawable;

.method public constructor <init>()V
    .registers 3

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->q:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->r:Ljava/util/List;

    const/4 v0, -0x1

    iput v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->E:I

    iput v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->b:I

    iput-boolean v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->J:Z

    iput v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->N:I

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/appdm/PrefOverallActivity;I)I
    .registers 2

    iput p1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->N:I

    return p1
.end method

.method static synthetic a(Lcom/gmail/heagoo/appdm/PrefOverallActivity;J)J
    .registers 4

    iput-wide p1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->K:J

    return-wide p1
.end method

.method static synthetic a(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Lcom/gmail/heagoo/appdm/ac;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->d:Lcom/gmail/heagoo/appdm/ac;

    return-object v0
.end method

.method static synthetic a(Lcom/gmail/heagoo/appdm/PrefOverallActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    const/4 v7, 0x0

    const/4 v1, 0x0

    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_80

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_18

    move-object v0, v1

    :cond_18
    :goto_18
    invoke-static {p0}, Lcom/gmail/heagoo/appdm/util/i;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/_work"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v0, :cond_7d

    :goto_2d
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->g()Lcom/gmail/heagoo/common/ccc;

    move-result-object v3

    const-string v0, "cp"

    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->getFilesDir()Ljava/io/File;

    move-result-object v5

    const-string v6, "mycp"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_50

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    :cond_50
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \"%s\" %s"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v7

    const/4 v5, 0x1

    aput-object v2, v4, v5

    invoke-static {v0, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x1388

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v0, v1, v4, v7}, Lcom/gmail/heagoo/common/ccc;->a(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Integer;Z)Z

    move-result v0

    if-eqz v0, :cond_7c

    move-object v1, v2

    :cond_7c
    return-object v1

    :cond_7d
    const-string v0, ""

    goto :goto_2d

    :cond_80
    move-object v0, v1

    goto :goto_18
.end method

.method static synthetic a(Lcom/gmail/heagoo/appdm/PrefOverallActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Lcom/gmail/heagoo/common/p;

    new-instance v1, Lcom/gmail/heagoo/appdm/s;

    invoke-direct {v1, p0, p1, p2}, Lcom/gmail/heagoo/appdm/s;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, -0x1

    invoke-direct {v0, p0, v1, v2}, Lcom/gmail/heagoo/common/p;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/common/p;->show()V

    return-void
.end method

.method private a(Ljava/util/List;)V
    .registers 14

    const-wide/high16 v4, -0x8000000000000000L

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->l:Landroid/content/pm/PackageManager;

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->o:Ljava/lang/String;

    new-instance v0, Lcom/gmail/heagoo/appdm/g;

    const v1, 0x7f07002b

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->o:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/gmail/heagoo/appdm/g;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/gmail/heagoo/appdm/g;

    const v1, 0x7f070038

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->c:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/gmail/heagoo/appdm/g;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v7, Ljava/io/File;

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v7, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v0, ""

    const-wide/16 v2, 0x0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x15

    if-lt v1, v8, :cond_86

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-eqz v1, :cond_86

    array-length v8, v1

    if-lez v8, :cond_86

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    :goto_58
    array-length v9, v1

    if-ge v0, v9, :cond_82

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    aget-object v10, v1, v0

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v9, Ljava/io/File;

    aget-object v10, v1, v0

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v10

    add-long/2addr v2, v10

    add-int/lit8 v0, v0, 0x1

    goto :goto_58

    :cond_82
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_86
    new-instance v1, Lcom/gmail/heagoo/appdm/g;

    const v8, 0x7f07002c

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v10

    add-long/2addr v2, v10

    invoke-static {v2, v3}, Lcom/gmail/heagoo/appdm/util/i;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v8, v2}, Lcom/gmail/heagoo/appdm/g;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/gmail/heagoo/appdm/g;

    const v2, 0x7f07003e

    invoke-virtual {v6, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const v8, 0x7f07003f

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ": "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v8, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->n:Landroid/content/pm/PackageInfo;

    iget v8, v8, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "\n"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const v8, 0x7f070040

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ": "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v8, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->n:Landroid/content/pm/PackageInfo;

    iget-object v8, v8, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/gmail/heagoo/appdm/g;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/gmail/heagoo/appdm/g;

    const v2, 0x7f07002a

    invoke-virtual {v6, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    iget-object v8, v8, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v3, 0x7f0700f3

    invoke-virtual {v6, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v8, Lcom/gmail/heagoo/appdm/n;

    invoke-direct {v8, p0}, Lcom/gmail/heagoo/appdm/n;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)V

    invoke-direct {v1, v2, v0, v3, v8}, Lcom/gmail/heagoo/appdm/g;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :try_start_11e
    new-instance v8, Ljava/util/zip/ZipFile;

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v8, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    const-string v0, "AndroidManifest.xml"

    invoke-virtual {v8, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0

    const-string v1, "classes.dex"

    invoke-virtual {v8, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    if-eqz v0, :cond_19e

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getTime()J

    move-result-wide v2

    :goto_139
    if-eqz v1, :cond_1a0

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getTime()J

    move-result-wide v0

    :goto_13f
    cmp-long v4, v0, v2

    if-ltz v4, :cond_1a4

    :goto_143
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    new-instance v0, Lcom/gmail/heagoo/appdm/g;

    const v1, 0x7f070029

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/gmail/heagoo/appdm/g;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->close()V
    :try_end_164
    .catch Ljava/io/IOException; {:try_start_11e .. :try_end_164} :catch_1a2

    :goto_164
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    new-instance v1, Lcom/gmail/heagoo/appdm/g;

    const v2, 0x7f070033

    invoke-virtual {v6, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/gmail/heagoo/appdm/g;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/gmail/heagoo/appdm/g;

    const v1, 0x7f07003d

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-static {v2}, Lcom/gmail/heagoo/a/c/ax;->i_009(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/gmail/heagoo/appdm/g;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_19e
    move-wide v2, v4

    goto :goto_139

    :cond_1a0
    move-wide v0, v4

    goto :goto_13f

    :catch_1a2
    move-exception v0

    goto :goto_164

    :cond_1a4
    move-wide v0, v2

    goto :goto_143
.end method

.method static synthetic b(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Ljava/util/List;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->q:Ljava/util/List;

    return-object v0
.end method

.method static synthetic c(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Ljava/util/List;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->r:Ljava/util/List;

    return-object v0
.end method

.method static synthetic d(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)V
    .registers 7

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->e:Landroid/widget/ListView;

    new-instance v1, Lcom/gmail/heagoo/appdm/j;

    iget-object v2, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->q:Ljava/util/List;

    iget-boolean v3, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->P:Z

    invoke-direct {v1, p0, v2, v3}, Lcom/gmail/heagoo/appdm/j;-><init>(Landroid/app/Activity;Ljava/util/List;Z)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->e:Landroid/widget/ListView;

    new-instance v1, Lcom/gmail/heagoo/appdm/z;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/appdm/z;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method static synthetic e(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)V
    .registers 5

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->f:Landroid/widget/ListView;

    new-instance v1, Lcom/gmail/heagoo/appdm/j;

    iget-object v2, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->r:Ljava/util/List;

    iget-boolean v3, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->P:Z

    invoke-direct {v1, p0, v2, v3}, Lcom/gmail/heagoo/appdm/j;-><init>(Landroid/app/Activity;Ljava/util/List;Z)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->f:Landroid/widget/ListView;

    new-instance v1, Lcom/gmail/heagoo/appdm/aa;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/appdm/aa;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method static synthetic f(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->x:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method static synthetic g(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/widget/RadioButton;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->s:Landroid/widget/RadioButton;

    return-object v0
.end method

.method static synthetic h(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->y:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method static synthetic i(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/widget/RadioButton;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->t:Landroid/widget/RadioButton;

    return-object v0
.end method

.method static synthetic j(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->A:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method static synthetic k(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/widget/RadioButton;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->u:Landroid/widget/RadioButton;

    return-object v0
.end method

.method static synthetic l(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->C:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method static synthetic m(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/widget/RadioButton;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->v:Landroid/widget/RadioButton;

    return-object v0
.end method

.method static synthetic n(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->w:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method static synthetic o(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->z:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method static synthetic p(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->B:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method static synthetic q(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->D:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method static synthetic r(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->N:I

    return v0
.end method

.method static synthetic s(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/content/pm/PackageManager;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->l:Landroid/content/pm/PackageManager;

    return-object v0
.end method

.method static synthetic t(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Landroid/content/pm/ApplicationInfo;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    return-object v0
.end method

.method static synthetic u(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->c:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic v(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->G:Z

    return v0
.end method

.method static synthetic w(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->O:I

    return v0
.end method

.method static synthetic x(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)Lcom/gmail/heagoo/appdm/ad;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->p:Lcom/gmail/heagoo/appdm/ad;

    return-object v0
.end method

.method protected final a()V
    .registers 9

    const/4 v1, 0x0

    new-instance v0, Lcom/gmail/heagoo/appdm/a;

    iget-object v2, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    iget-object v3, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->o:Ljava/lang/String;

    invoke-direct {v0, p0, v2, v3}, Lcom/gmail/heagoo/appdm/a;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/appdm/a;->a()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v0, v2, :cond_5d

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v0, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-eqz v2, :cond_5d

    array-length v0, v2

    if-lez v0, :cond_5d

    move v0, v1

    :goto_1f
    array-length v3, v2

    if-ge v0, v3, :cond_5d

    new-instance v3, Ljava/io/File;

    aget-object v4, v2, v0

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/gmail/heagoo/appdm/a;

    aget-object v5, v2, v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->o:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".apk"

    invoke-virtual {v3, v7}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v3, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, p0, v5, v3}, Lcom/gmail/heagoo/appdm/a;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/gmail/heagoo/appdm/a;->a()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    :cond_5d
    return-void
.end method

.method protected final a(I)V
    .registers 6

    const/4 v3, -0x1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->p:Lcom/gmail/heagoo/appdm/ad;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/appdm/ad;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge p1, v2, :cond_40

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/appdm/util/e;

    iget-boolean v2, v0, Lcom/gmail/heagoo/appdm/util/e;->c:Z

    if-eqz v2, :cond_5b

    iget-object v0, v0, Lcom/gmail/heagoo/appdm/util/e;->a:Ljava/lang/String;

    const-string v2, ".."

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_43

    const/16 v0, 0x2f

    invoke-virtual {v1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-eq v0, v3, :cond_41

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_33
    new-instance v1, Lcom/gmail/heagoo/common/p;

    new-instance v2, Lcom/gmail/heagoo/appdm/r;

    invoke-direct {v2, p0, v0}, Lcom/gmail/heagoo/appdm/r;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;Ljava/lang/String;)V

    invoke-direct {v1, p0, v2, v3}, Lcom/gmail/heagoo/common/p;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v1}, Lcom/gmail/heagoo/common/p;->show()V

    :cond_40
    :goto_40
    return-void

    :cond_41
    move-object v0, v1

    goto :goto_33

    :cond_43
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    :cond_5b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/gmail/heagoo/appdm/util/e;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lcom/gmail/heagoo/appdm/util/e;->a:Ljava/lang/String;

    const-string v2, ".xml"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_86

    const-string v0, "xml.xml"

    :goto_80
    if-eqz v0, :cond_d2

    invoke-direct {p0, v1, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_40

    :cond_86
    const-string v2, ".html"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_96

    const-string v2, ".htm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_99

    :cond_96
    const-string v0, "html.xml"

    goto :goto_80

    :cond_99
    const-string v2, ".css"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a4

    const-string v0, "css.xml"

    goto :goto_80

    :cond_a4
    const-string v2, ".java"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_af

    const-string v0, "java.xml"

    goto :goto_80

    :cond_af
    const-string v2, ".json"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_ba

    const-string v0, "json.xml"

    goto :goto_80

    :cond_ba
    const-string v2, ".txt"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c5

    const-string v0, "txt.xml"

    goto :goto_80

    :cond_c5
    const-string v2, ".js"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d0

    const-string v0, "js.xml"

    goto :goto_80

    :cond_d0
    const/4 v0, 0x0

    goto :goto_80

    :cond_d2
    new-instance v0, Lcom/gmail/heagoo/common/p;

    new-instance v2, Lcom/gmail/heagoo/appdm/t;

    invoke-direct {v2, p0, v1}, Lcom/gmail/heagoo/appdm/t;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;Ljava/lang/String;)V

    invoke-direct {v0, p0, v2, v3}, Lcom/gmail/heagoo/common/p;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/common/p;->show()V

    goto/16 :goto_40
.end method

.method public final a(Z)V
    .registers 3

    monitor-enter p0

    if-eqz p1, :cond_18

    const/4 v0, 0x1

    :goto_4
    :try_start_4
    iput v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->E:I

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->d:Lcom/gmail/heagoo/appdm/ac;

    invoke-virtual {v0}, Lcom/gmail/heagoo/appdm/ac;->c()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->a:Ljava/lang/String;

    monitor-exit p0
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_1a

    new-instance v0, Lcom/gmail/heagoo/appdm/u;

    invoke-direct {v0, p0, p1}, Lcom/gmail/heagoo/appdm/u;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;Z)V

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_18
    const/4 v0, 0x0

    goto :goto_4

    :catchall_1a
    move-exception v0

    :try_start_1b
    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw v0
.end method

.method protected final b()V
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->b:I

    packed-switch v0, :pswitch_data_12

    :goto_5
    return-void

    :pswitch_6
    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->c()V

    goto :goto_5

    :pswitch_a
    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->d()V

    goto :goto_5

    :pswitch_e
    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->e()V

    goto :goto_5

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_6
        :pswitch_a
        :pswitch_e
    .end packed-switch
.end method

.method protected final c()V
    .registers 4

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->g:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->e:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->f:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->h:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method protected final d()V
    .registers 4

    const/4 v2, 0x4

    monitor-enter p0

    :try_start_2
    iget v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->E:I

    packed-switch v0, :pswitch_data_50

    :goto_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_25

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->g:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->f:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->h:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    return-void

    :pswitch_18
    :try_start_18
    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->e:Landroid/widget/ListView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->i:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_7

    :catchall_25
    move-exception v0

    monitor-exit p0
    :try_end_27
    .catchall {:try_start_18 .. :try_end_27} :catchall_25

    throw v0

    :pswitch_28
    :try_start_28
    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->e:Landroid/widget/ListView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->i:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->j:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->k:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    :pswitch_43
    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->i:Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->e:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V
    :try_end_4f
    .catchall {:try_start_28 .. :try_end_4f} :catchall_25

    goto :goto_7

    :pswitch_data_50
    .packed-switch -0x1
        :pswitch_18
        :pswitch_28
        :pswitch_43
    .end packed-switch
.end method

.method protected final e()V
    .registers 4

    const/4 v2, 0x4

    monitor-enter p0

    :try_start_2
    iget v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->E:I

    packed-switch v0, :pswitch_data_50

    :goto_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_25

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->g:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->e:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->h:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    return-void

    :pswitch_18
    :try_start_18
    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->f:Landroid/widget/ListView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->i:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_7

    :catchall_25
    move-exception v0

    monitor-exit p0
    :try_end_27
    .catchall {:try_start_18 .. :try_end_27} :catchall_25

    throw v0

    :pswitch_28
    :try_start_28
    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->f:Landroid/widget/ListView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->i:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->j:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->k:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    :pswitch_43
    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->i:Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->f:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V
    :try_end_4f
    .catchall {:try_start_28 .. :try_end_4f} :catchall_25

    goto :goto_7

    :pswitch_data_50
    .packed-switch -0x1
        :pswitch_18
        :pswitch_28
        :pswitch_43
    .end packed-switch
.end method

.method protected final f()V
    .registers 3

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->g:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->e:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->f:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->h:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    return-void
.end method

.method protected final g()Lcom/gmail/heagoo/common/ccc;
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->G:Z

    if-eqz v0, :cond_a

    new-instance v0, Lcom/gmail/heagoo/sqliteutil/c;

    invoke-direct {v0}, Lcom/gmail/heagoo/sqliteutil/c;-><init>()V

    :goto_9
    return-object v0

    :cond_a
    new-instance v0, Lcom/gmail/heagoo/common/c;

    invoke-direct {v0}, Lcom/gmail/heagoo/common/c;-><init>()V

    goto :goto_9
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 7

    const/4 v2, 0x1

    const/16 v0, 0x3e9

    if-ne p1, v0, :cond_f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->L:J

    if-ne p2, v2, :cond_f

    iput-boolean v2, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->J:Z

    :cond_f
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 10

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d0220

    if-ne v0, v1, :cond_2b

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->l:Landroid/content/pm/PackageManager;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    invoke-static {v0, v1}, Lcom/gmail/heagoo/b/a;->a(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;)Lcom/gmail/heagoo/b/a;

    move-result-object v0

    const-string v1, "com.gmail.heagoo.appdm.free.a"

    const-string v2, "s"

    new-array v3, v7, [Ljava/lang/Class;

    const-class v4, Landroid/app/Activity;

    aput-object v4, v3, v5

    const-class v4, Lcom/gmail/heagoo/b/a;

    aput-object v4, v3, v6

    new-array v4, v7, [Ljava/lang/Object;

    aput-object p0, v4, v5

    aput-object v0, v4, v6

    invoke-static {v1, v2, v3, v4}, Lcom/gmail/heagoo/a/c/ax;->a_010(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2b
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v0, "themeId"

    invoke-static {v3, v0}, Lcom/gmail/heagoo/a/c/ax;->c_006(Landroid/content/Intent;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->O:I

    iget v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->O:I

    if-eqz v0, :cond_21e

    move v0, v1

    :goto_19
    iput-boolean v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->P:Z

    const v0, 0x7f0300e7

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->setContentView(I)V

    const-string v0, "packagePath"

    invoke-static {v3, v0}, Lcom/gmail/heagoo/a/c/ax;->a_008(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->c:Ljava/lang/String;

    const-string v0, "backup"

    invoke-static {v3, v0}, Lcom/gmail/heagoo/a/c/ax;->b_007(Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->H:Z

    :try_start_31
    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->l:Landroid/content/pm/PackageManager;

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->l:Landroid/content/pm/PackageManager;

    iget-object v3, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->c:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->l:Landroid/content/pm/PackageManager;

    iget-object v3, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->c:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->n:Landroid/content/pm/PackageInfo;
    :try_end_4d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_31 .. :try_end_4d} :catch_221

    :goto_4d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->M:J

    iput-boolean v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->G:Z

    :try_start_55
    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->n:Landroid/content/pm/PackageInfo;

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->sharedUserId:Ljava/lang/String;

    if-eqz v0, :cond_75

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->n:Landroid/content/pm/PackageInfo;

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->sharedUserId:Ljava/lang/String;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->l:Landroid/content/pm/PackageManager;

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->sharedUserId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_75

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->G:Z
    :try_end_75
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_55 .. :try_end_75} :catch_22e

    :cond_75
    :goto_75
    const v0, 0x7f0d008e

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    iget-object v3, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->l:Landroid/content/pm/PackageManager;

    invoke-virtual {v1, v3}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f0d008f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    iget-object v3, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->l:Landroid/content/pm/PackageManager;

    invoke-virtual {v1, v3}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0d0090

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->m:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0d0220

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iget-boolean v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->H:Z

    if-eqz v1, :cond_227

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_bd
    const v0, 0x7f0d0221

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->g:Landroid/widget/ListView;

    const v0, 0x7f0d0223

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->e:Landroid/widget/ListView;

    const v0, 0x7f0d0222

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->f:Landroid/widget/ListView;

    const v0, 0x7f0d00ce

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->h:Landroid/widget/ListView;

    const v0, 0x7f0d0224

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->i:Landroid/widget/LinearLayout;

    const v0, 0x7f0d00bc

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->j:Landroid/widget/ProgressBar;

    const v0, 0x7f0d00bd

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->k:Landroid/widget/TextView;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->a(Ljava/util/List;)V

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->g:Landroid/widget/ListView;

    new-instance v3, Lcom/gmail/heagoo/appdm/e;

    iget-boolean v4, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->P:Z

    invoke-direct {v3, p0, v0, v4}, Lcom/gmail/heagoo/appdm/e;-><init>(Landroid/app/Activity;Ljava/util/List;Z)V

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/gmail/heagoo/appdm/ad;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/files"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v2, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->G:Z

    iget-boolean v3, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->P:Z

    invoke-direct {v1, p0, v0, v2, v3}, Lcom/gmail/heagoo/appdm/ad;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;Ljava/lang/String;ZZ)V

    iput-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->p:Lcom/gmail/heagoo/appdm/ad;

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->h:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->p:Lcom/gmail/heagoo/appdm/ad;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->h:Landroid/widget/ListView;

    new-instance v1, Lcom/gmail/heagoo/appdm/ab;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/appdm/ab;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->h:Landroid/widget/ListView;

    new-instance v1, Lcom/gmail/heagoo/appdm/o;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/appdm/o;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020157

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->w:Landroid/graphics/drawable/Drawable;

    const v1, 0x7f020158

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->x:Landroid/graphics/drawable/Drawable;

    const v1, 0x7f020151

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->y:Landroid/graphics/drawable/Drawable;

    const v1, 0x7f020152

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->z:Landroid/graphics/drawable/Drawable;

    const v1, 0x7f020153

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->A:Landroid/graphics/drawable/Drawable;

    const v1, 0x7f020154

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->B:Landroid/graphics/drawable/Drawable;

    const v1, 0x7f020155

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->C:Landroid/graphics/drawable/Drawable;

    const v1, 0x7f020156

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->D:Landroid/graphics/drawable/Drawable;

    const v0, 0x7f0d0225

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->s:Landroid/widget/RadioButton;

    const v0, 0x7f0d0226

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->t:Landroid/widget/RadioButton;

    const v0, 0x7f0d0227

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->u:Landroid/widget/RadioButton;

    const v0, 0x7f0d0228

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->v:Landroid/widget/RadioButton;

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->s:Landroid/widget/RadioButton;

    new-instance v1, Lcom/gmail/heagoo/appdm/v;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/appdm/v;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->t:Landroid/widget/RadioButton;

    new-instance v1, Lcom/gmail/heagoo/appdm/w;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/appdm/w;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->u:Landroid/widget/RadioButton;

    new-instance v1, Lcom/gmail/heagoo/appdm/x;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/appdm/x;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->v:Landroid/widget/RadioButton;

    new-instance v1, Lcom/gmail/heagoo/appdm/y;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/appdm/y;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/gmail/heagoo/appdm/ac;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/appdm/ac;-><init>(Lcom/gmail/heagoo/appdm/PrefOverallActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->d:Lcom/gmail/heagoo/appdm/ac;

    iget-object v0, p0, Lcom/gmail/heagoo/appdm/PrefOverallActivity;->d:Lcom/gmail/heagoo/appdm/ac;

    invoke-virtual {v0}, Lcom/gmail/heagoo/appdm/ac;->start()V

    return-void

    :cond_21e
    move v0, v2

    goto/16 :goto_19

    :catch_221
    move-exception v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    goto/16 :goto_4d

    :cond_227
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto/16 :goto_bd

    :catch_22e
    move-exception v0

    goto/16 :goto_75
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
    .registers 5

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method
