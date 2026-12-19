.class public Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;
.implements Lcom/gmail/heagoo/apkeditor/a/f;

.field a:Lcom/gmail/heagoo/apkeditor/se/b;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/util/Map;

.field private e:Ljava/util/Map;

.field private f:Ljava/util/Map;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Landroid/widget/LinearLayout;

.field private k:Landroid/widget/LinearLayout;

.field private l:Landroid/widget/ImageView;

.field private m:Landroid/widget/TextView;

.field private n:Landroid/widget/Button;

.field private o:Landroid/widget/Button;

.field private p:Landroid/widget/TextView;

.field private q:Lcom/gmail/heagoo/apkeditor/se/a;

.field private r:Ljava/lang/String;

.field private s:Ljava/lang/String;

.field private t:Z

.field private u:Z

.field private v:Lcom/gmail/heagoo/common/b;

.field private w:Ljava/lang/String;

.field private x:Lcom/a/b/a/e/j;

.field private y:J

.field private z:Ljava/util/ArrayList;

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->t:Z

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)Ljava/util/ArrayList;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->z:Ljava/util/ArrayList;

    return-object v0
.end method

.method private a()Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Lcom/gmail/heagoo/common/a;

    invoke-direct {v1}, Lcom/gmail/heagoo/common/a;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->r:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/gmail/heagoo/common/a;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/gmail/heagoo/common/b;

    move-result-object v1

    if-eqz v1, :cond_19

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v1, v1, Lcom/gmail/heagoo/common/b;->b:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_18} :catch_1a

    const/4 v0, 0x1

    :cond_19
    :goto_19
    return v0

    :catch_1a
    move-exception v1

    goto :goto_19
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->b:Ljava/lang/String;

    return-object v0
.end method

.method private b()V
    .registers 10

    const/4 v0, 0x1

    const/4 v8, 0x1

    const/16 v5, 0x8

    const/4 v1, 0x0

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->u:Z

    if-eqz v2, :cond_b6

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070025

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->r:Ljava/lang/String;

    aput-object v4, v3, v1

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070069

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->a()Z

    move-result v3

    if-eqz v3, :cond_d0

    :goto_4c
    if-eqz v0, :cond_ab

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0700e9

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Landroid/text/SpannableStringBuilder;

    invoke-direct {v3, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    new-instance v4, Landroid/text/style/AbsoluteSizeSpan;

    const v5, 0xc

    invoke-direct {v4, v5, v8}, Landroid/text/style/AbsoluteSizeSpan;-><init>(IZ)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v5, 0x21

    invoke-virtual {v3, v4, v2, v0, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    new-instance v6, Landroid/text/style/ForegroundColorSpan;

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v7

    invoke-static {v7}, La/a/b/a/k;->mdTextSmall(I)I

    move-result v7

    invoke-static {p0, v7}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v7

    invoke-direct {v6, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3, v6, v2, v0, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->m:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->n:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    :goto_a2
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->l:Landroid/widget/ImageView;

    const v1, 0x7f0200e5

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_aa
    return-void

    :cond_ab
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->m:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->n:Landroid/widget/Button;

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_a2

    :cond_b6
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->l:Landroid/widget/ImageView;

    const v1, 0x7f0200ce

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->m:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->n:Landroid/widget/Button;

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->o:Landroid/widget/Button;

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_aa

    :cond_d0
    move v0, v1

    goto/16 :goto_4c
.end method

.method private b(Z)V
    .registers 6

    const/4 v3, 0x4

    const/4 v2, 0x0

    const v0, 0x7f0d007d

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->l:Landroid/widget/ImageView;

    const v0, 0x7f0d0081

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->m:Landroid/widget/TextView;

    const v0, 0x7f0d0106

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->p:Landroid/widget/TextView;

    const v0, 0x7f0d0108

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->n:Landroid/widget/Button;

    const v0, 0x7f0d0109

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->o:Landroid/widget/Button;

    const v0, 0x7f0d010a

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->n:Landroid/widget/Button;

    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->o:Landroid/widget/Button;

    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0105

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->j:Landroid/widget/LinearLayout;

    const v0, 0x7f0d0107

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->k:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_79

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->j:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->k:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_71
    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->t:Z

    if-eqz v0, :cond_78

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->b()V

    :cond_78
    return-void

    :cond_79
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->j:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->k:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_71
.end method

.method private c()J
    .registers 7

    const-wide/16 v2, 0x0

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "LastPopAdTime"

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v4, v0, v4

    if-gez v4, :cond_15

    :goto_14
    return-wide v0

    :cond_15
    move-wide v0, v2

    goto :goto_14
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)Ljava/util/Map;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->e:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)Ljava/util/Map;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->f:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic e(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->w:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic f(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->g:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic g(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)V
    .registers 16

    const/16 v14, 0x50

    const/4 v6, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->d:Ljava/util/Map;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->d:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    :cond_10
    :goto_10
    return-void

    :cond_11
    new-instance v8, Ljava/util/zip/ZipFile;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->b:Ljava/lang/String;

    invoke-direct {v8, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->d:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_27
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v9, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-nez v3, :cond_4f

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v9, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4f
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    :cond_53
    invoke-interface {v9}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_5b
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f0

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v9, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_75
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v8, v7}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2

    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v6, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v2, v3, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v12, v3, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    int-to-float v2, v2

    int-to-float v13, v3

    div-float/2addr v2, v13

    int-to-float v12, v12

    int-to-float v13, v4

    div-float/2addr v12, v13

    invoke-virtual {v5, v2, v12}, Landroid/graphics/Matrix;->postScale(FF)Z

    move v2, v1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->w:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    const-string v5, "_"

    invoke-virtual {v7, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    const-string v5, ".png"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_ea

    sget-object v5, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v2, v5, v14, v4}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    :goto_e1
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->e:Ljava/util/Map;

    invoke-interface {v2, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_75

    :cond_ea
    sget-object v5, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v2, v5, v14, v4}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    goto :goto_e1

    :cond_f0
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->close()V

    goto/16 :goto_10
.end method

.method static synthetic h(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->c:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic i(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)Lcom/gmail/heagoo/common/b;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->v:Lcom/gmail/heagoo/common/b;

    return-object v0
.end method

.method static synthetic j(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->h:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic k(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->i:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic l(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->p:Landroid/widget/TextView;

    return-object v0
.end method

.method public final a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->a:Lcom/gmail/heagoo/apkeditor/se/b;

    invoke-virtual {v0, p1}, Lcom/gmail/heagoo/apkeditor/se/b;->a(Ljava/lang/String;)V

    return-void
.end method

.method public final a(Z)V
    .registers 6

    const/4 v1, 0x1

    const/4 v2, 0x0

    iput-boolean p1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->u:Z

    if-eqz p1, :cond_38

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->q:Lcom/gmail/heagoo/apkeditor/se/a;

    invoke-static {v0}, Lcom/gmail/heagoo/apkeditor/se/a;->a(Lcom/gmail/heagoo/apkeditor/se/a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->r:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->x:Lcom/a/b/a/e/j;

    if-eqz v0, :cond_47

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->x:Lcom/a/b/a/e/j;

    invoke-interface {v0}, Lcom/a/b/a/e/j;->b()Z

    move-result v0

    if-eqz v0, :cond_47

    move v0, v1

    :goto_1b
    if-eqz v0, :cond_27

    const v0, 0x7f07010c

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_27
    :goto_27
    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->b()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->j:Landroid/widget/LinearLayout;

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->k:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->t:Z

    return-void

    :cond_38
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->q:Lcom/gmail/heagoo/apkeditor/se/a;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/se/a;->a()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->s:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->c()J

    goto :goto_27

    :cond_47
    move v0, v2

    goto :goto_1b
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d0108

    if-ne v0, v1, :cond_2f

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->v:Lcom/gmail/heagoo/common/b;

    if-eqz v0, :cond_2e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "package:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->v:Lcom/gmail/heagoo/common/b;

    iget-object v1, v1, Lcom/gmail/heagoo/common/b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.DELETE"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->startActivity(Landroid/content/Intent;)V

    :cond_2e
    :goto_2e
    return-void

    :cond_2f
    const v1, 0x7f0d0109

    if-ne v0, v1, :cond_3a

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->r:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2e

    :cond_3a
    const v1, 0x7f0d010a

    if-ne v0, v1, :cond_2e

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->finish()V

    goto :goto_2e
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8

    const/16 v1, 0x80

    const/4 v5, 0x0

    const/4 v4, 0x1

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    const v0, 0x7f030048

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->setContentView(I)V

    if-eqz p1, :cond_6d

    const-string v0, "apkPath"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->b:Ljava/lang/String;

    const-string v0, "packageName"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->c:Ljava/lang/String;

    const-string v0, "modifyFinished"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->t:Z

    const-string v0, "succeed"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->u:Z

    const-string v0, "outApkPath"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->r:Ljava/lang/String;

    const-string v0, "errorMessage"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->s:Ljava/lang/String;

    :goto_51
    :try_start_51
    new-instance v0, Lcom/gmail/heagoo/common/a;

    invoke-direct {v0}, Lcom/gmail/heagoo/common/a;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->b:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/gmail/heagoo/common/a;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/gmail/heagoo/common/b;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->v:Lcom/gmail/heagoo/common/b;
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_5e} :catch_d5

    :goto_5e
    new-instance v0, Lcom/gmail/heagoo/apkeditor/se/b;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/se/b;-><init>(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->a:Lcom/gmail/heagoo/apkeditor/se/b;

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->t:Z

    if-eqz v0, :cond_105

    invoke-direct {p0, v4}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->b(Z)V

    :goto_6c
    return-void

    :cond_6d
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v0, "apkPath"

    invoke-static {v1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->b:Ljava/lang/String;

    const-string v0, "packageName"

    invoke-static {v1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->c:Ljava/lang/String;

    const-string v0, "imageReplaces"

    invoke-static {v1, v0}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->d:Ljava/util/Map;

    const-string v0, "otherReplaces"

    invoke-static {v1, v0}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v3, "interfaces"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->z:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->e:Ljava/util/Map;

    if-eqz v2, :cond_ab

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->e:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_ab
    :try_start_ab
    const-string v0, "tmp"

    invoke-static {p0, v0}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->w:Ljava/lang/String;
    :try_end_b3
    .catch Ljava/lang/Exception; {:try_start_ab .. :try_end_b3} :catch_116

    :goto_b3
    const-string v0, "oldAppNameInArsc"

    invoke-static {v1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->h:Ljava/lang/String;

    const-string v0, "newAppNameInArsc"

    invoke-static {v1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->i:Ljava/lang/String;

    const-string v0, "newPackageNameInArsc"

    invoke-static {v1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->g:Ljava/lang/String;

    const-string v0, "classRenames"

    invoke-static {v1, v0}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->f:Ljava/util/Map;

    goto/16 :goto_51

    :catch_d5
    move-exception v0

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->getResources()Landroid/content/res/Resources;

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

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_5e

    :cond_105
    new-instance v0, Lcom/gmail/heagoo/apkeditor/se/a;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/se/a;-><init>(Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->q:Lcom/gmail/heagoo/apkeditor/se/a;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->q:Lcom/gmail/heagoo/apkeditor/se/a;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/se/a;->start()V

    invoke-direct {p0, v5}, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->b(Z)V

    goto/16 :goto_6c

    :catch_116
    move-exception v0

    goto :goto_b3
.end method

.method protected onDestroy()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    const-string v0, "apkPath"

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->b:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "packageName"

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->c:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "outApkPath"

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->r:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "errorMessage"

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->s:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "modifyFinished"

    iget-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->t:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "succeed"

    iget-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;->u:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
