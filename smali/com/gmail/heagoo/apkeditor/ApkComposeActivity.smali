.class public Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;
.implements Lcom/gmail/heagoo/common/j;

.field private A:Lcom/gmail/heagoo/apkeditor/k;

.field private B:Lcom/gmail/heagoo/apkeditor/util/d;

.field private C:Z

.field private D:Landroid/content/ServiceConnection;

.field private E:Ljava/lang/String;

.field protected a:Ljava/lang/String;

.field private b:Landroid/widget/LinearLayout;

.field private c:Landroid/widget/LinearLayout;

.field private d:Landroid/widget/TextView;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/widget/ListView;

.field private g:Landroid/widget/ImageView;

.field private h:Landroid/widget/Button;

.field private i:Landroid/widget/Button;

.field private j:Landroid/widget/LinearLayout;

.field private k:Landroid/widget/TextView;

.field private l:Landroid/widget/TextView;

.field private m:Landroid/widget/Button;

.field private n:Landroid/widget/Button;

.field private o:Landroid/widget/Button;

.field private p:Landroid/widget/Button;

.field private q:Z

.field private r:Lcom/gmail/heagoo/apkeditor/f;

.field private s:Lcom/gmail/heagoo/common/k;

.field private t:Ljava/lang/String;

.field private u:J

.field private v:Ljava/lang/String;

.field private w:Ljava/lang/String;

.field private x:Ljava/lang/String;

.field private y:Z

.field private z:Z

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->q:Z

    new-instance v0, Lcom/gmail/heagoo/apkeditor/c;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/c;-><init>(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->D:Landroid/content/ServiceConnection;

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;Lcom/gmail/heagoo/apkeditor/k;)Lcom/gmail/heagoo/apkeditor/k;
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    return-object p1
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;Lcom/gmail/heagoo/apkeditor/util/d;)Lcom/gmail/heagoo/apkeditor/util/d;
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->B:Lcom/gmail/heagoo/apkeditor/util/d;

    return-object p1
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->E:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->v:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->y:Z

    return p1
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)Lcom/gmail/heagoo/apkeditor/k;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    return-object v0
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->x:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->z:Z

    return p1
.end method

.method private b(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    :try_start_6
    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_9} :catch_b

    const/4 v0, 0x1

    :goto_a
    return v0

    :catch_b
    move-exception v1

    goto :goto_a
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)Landroid/widget/Button;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->p:Landroid/widget/Button;

    return-object v0
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;Z)Z
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->q:Z

    return v0
.end method

.method private d()Ljava/lang/String;
    .registers 2

    :try_start_0
    new-instance v0, Lcom/gmail/heagoo/common/a;

    invoke-direct {v0}, Lcom/gmail/heagoo/common/a;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->v:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/gmail/heagoo/common/a;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/gmail/heagoo/common/b;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, v0, Lcom/gmail/heagoo/common/b;->b:Ljava/lang/String;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    :goto_f
    return-object v0

    :catch_10
    move-exception v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_f
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->x:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic e(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)Lcom/a/b/a/e/j;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic f(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)J
    .registers 3

    iget-wide v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->u:J

    return-wide v0
.end method

.method static synthetic g(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->w:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic h(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->v:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic i(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->l:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic j(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)Landroid/widget/Button;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->m:Landroid/widget/Button;

    return-object v0
.end method

.method public final a()V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->r:Lcom/gmail/heagoo/apkeditor/f;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/f;->sendEmptyMessage(I)Z

    return-void
.end method

.method public final a(Lcom/gmail/heagoo/common/k;)V
    .registers 4

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->s:Lcom/gmail/heagoo/common/k;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->r:Lcom/gmail/heagoo/apkeditor/f;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/f;->sendEmptyMessage(I)Z

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->t:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->r:Lcom/gmail/heagoo/apkeditor/f;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/f;->sendEmptyMessage(I)Z

    return-void
.end method

.method public final a(Z)V
    .registers 17

    const/4 v14, 0x1

    const/16 v11, 0x12

    const/4 v2, 0x1

    const/4 v1, -0x1

    const/16 v10, 0x8

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->b:Landroid/widget/LinearLayout;

    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->c:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    if-eqz v0, :cond_20

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->C:Z

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/k;->a()V

    :cond_20
    const v0, 0x7f0d008a

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    if-eqz p1, :cond_1ac

    const/16 v1, 0x2715

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->setResult(I)V

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0d0080

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    const v1, 0x7f0d007f

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v10}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->g:Landroid/widget/ImageView;

    const v4, 0x7f0200e5

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f070025

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v4, v2, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->v:Ljava/lang/String;

    aput-object v5, v4, v3

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f070069

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\n\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-boolean v4, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->z:Z

    if-eqz v4, :cond_142

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->d()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->w:Ljava/lang/String;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->w:Ljava/lang/String;

    invoke-direct {p0, v4}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->b(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_137

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0700e9

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Landroid/text/SpannableStringBuilder;

    invoke-direct {v5, v4}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    new-instance v6, Landroid/text/style/AbsoluteSizeSpan;

    const v7, 0xc

    invoke-direct {v6, v7, v14}, Landroid/text/style/AbsoluteSizeSpan;-><init>(IZ)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v7, 0x21

    invoke-virtual {v5, v6, v1, v4, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    new-instance v12, Landroid/text/style/ForegroundColorSpan;

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v13

    invoke-static {v13}, La/a/b/a/k;->mdTextSmall(I)I

    move-result v13

    invoke-static {p0, v13}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v13

    invoke-direct {v12, v13}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v5, v12, v1, v4, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->e:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->i:Landroid/widget/Button;

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setVisibility(I)V

    :goto_f2
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->o:Landroid/widget/Button;

    invoke-virtual {v1, v10}, Landroid/widget/Button;->setVisibility(I)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    :goto_fa
    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->y:Z

    if-eqz v0, :cond_1a1

    const-string v0, "java.vm.version"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_19e

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x31

    if-le v0, v1, :cond_19e

    move v0, v2

    :goto_10f
    if-eqz v0, :cond_1a1

    const v0, 0x7f0d0086

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->l:Landroid/widget/TextView;

    const v0, 0x7f0d0085

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0d0087

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->m:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->m:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_136
    return-void

    :cond_137
    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->e:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->i:Landroid/widget/Button;

    invoke-virtual {v1, v10}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_f2

    :cond_142
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f07021b

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Landroid/text/SpannableStringBuilder;

    invoke-direct {v5, v4}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    new-instance v6, Landroid/text/style/AbsoluteSizeSpan;

    const v7, 0xc

    invoke-direct {v6, v7, v14}, Landroid/text/style/AbsoluteSizeSpan;-><init>(IZ)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v5, v6, v7, v8, v11}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    new-instance v6, Landroid/text/style/ForegroundColorSpan;

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v13

    invoke-static {v13}, La/a/b/a/k;->mdProgress(I)I

    move-result v13

    invoke-static {p0, v13}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v13

    invoke-direct {v6, v13}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v5, v6, v7, v8, v11}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->e:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->o:Landroid/widget/Button;

    invoke-virtual {v1, v10}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->i:Landroid/widget/Button;

    invoke-virtual {v1, v10}, Landroid/widget/Button;->setVisibility(I)V

    invoke-virtual {v0, v10}, Landroid/widget/Button;->setVisibility(I)V

    goto/16 :goto_fa

    :cond_19e
    move v0, v3

    goto/16 :goto_10f

    :cond_1a1
    const v0, 0x7f0d0085

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    goto :goto_136

    :cond_1ac
    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->setResult(I)V

    const v2, 0x7f0d0080

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/view/View;->setVisibility(I)V

    const v2, 0x7f0d007f

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->f:Landroid/widget/ListView;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->f:Landroid/widget/ListView;

    new-instance v4, Lcom/gmail/heagoo/apkeditor/g;

    iget-object v5, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->t:Ljava/lang/String;

    invoke-direct {v4, p0, v5}, Lcom/gmail/heagoo/apkeditor/g;-><init>(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->g:Landroid/widget/ImageView;

    const v4, 0x7f0200ce

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->t:Ljava/lang/String;

    const-string v4, "warning:"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_21d

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->h:Landroid/widget/Button;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setVisibility(I)V

    :goto_1ec
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->B:Lcom/gmail/heagoo/apkeditor/util/d;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->t:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lcom/gmail/heagoo/apkeditor/util/d;->a(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->B:Lcom/gmail/heagoo/apkeditor/util/d;

    invoke-virtual {v2}, Lcom/gmail/heagoo/apkeditor/util/d;->a()Z

    move-result v2

    if-eqz v2, :cond_20e

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->B:Lcom/gmail/heagoo/apkeditor/util/d;

    invoke-virtual {v2}, Lcom/gmail/heagoo/apkeditor/util/d;->b()I

    move-result v2

    packed-switch v2, :pswitch_data_238

    :goto_204
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->k:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->j:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_20e
    invoke-virtual {v0, v10}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->i:Landroid/widget/Button;

    invoke-virtual {v0, v10}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->o:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    goto/16 :goto_136

    :cond_21d
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->h:Landroid/widget/Button;

    invoke-virtual {v2, v10}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1ec

    :pswitch_223
    const v1, 0x7f070196

    goto :goto_204

    :pswitch_227
    const v1, 0x7f070198

    goto :goto_204

    :pswitch_22b
    const v1, 0x7f070195

    goto :goto_204

    :pswitch_22f
    const v1, 0x7f070197

    goto :goto_204

    :pswitch_233
    const v1, 0x7f070194

    goto :goto_204

    nop

    :pswitch_data_238
    .packed-switch 0x0
        :pswitch_223
        :pswitch_227
        :pswitch_22b
        :pswitch_22f
        :pswitch_233
    .end packed-switch
.end method

.method public final b()V
    .registers 6

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->d:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070118

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " %d/%d: %s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->s:Lcom/gmail/heagoo/common/k;

    iget v4, v4, Lcom/gmail/heagoo/common/k;->a:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->s:Lcom/gmail/heagoo/common/k;

    iget v4, v4, Lcom/gmail/heagoo/common/k;->b:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->s:Lcom/gmail/heagoo/common/k;

    iget-object v4, v4, Lcom/gmail/heagoo/common/k;->c:Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final c()V
    .registers 5

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    if-eqz v0, :cond_47

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->B:Lcom/gmail/heagoo/apkeditor/util/d;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/util/d;->c()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_22

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    new-instance v2, Lcom/gmail/heagoo/apkeditor/util/c;

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->x:Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Lcom/gmail/heagoo/apkeditor/util/c;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    iget-object v0, v1, Lcom/gmail/heagoo/apkeditor/k;->a:Lcom/gmail/heagoo/apkeditor/ApkComposeService;

    invoke-static {v0, v2}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->a(Lcom/gmail/heagoo/apkeditor/ApkComposeService;Lcom/gmail/heagoo/apkeditor/a/d;)Lcom/gmail/heagoo/apkeditor/a/d;

    :cond_22
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->d:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->b:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->c:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    iget-object v1, v0, Lcom/gmail/heagoo/apkeditor/k;->a:Lcom/gmail/heagoo/apkeditor/ApkComposeService;

    invoke-static {v1}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->e(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)V

    iget-object v1, v0, Lcom/gmail/heagoo/apkeditor/k;->a:Lcom/gmail/heagoo/apkeditor/ApkComposeService;

    invoke-static {v1}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)V

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/k;->a:Lcom/gmail/heagoo/apkeditor/ApkComposeService;

    invoke-static {v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->f(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)V

    :cond_47
    return-void
.end method

.method public onBackPressed()V
    .registers 6

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/k;->b()Z

    move-result v0

    if-eqz v0, :cond_5c

    const-string v0, "donot_show_compose_tip"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_58

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f030079

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v0, 0x7f0d017d

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v2, 0x7f0701f3

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    const v0, 0x7f0d0176

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v3, 0x7f07022d

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const v3, 0x104000a

    new-instance v4, Lcom/gmail/heagoo/apkeditor/e;

    invoke-direct {v4, p0, v0}, Lcom/gmail/heagoo/apkeditor/e;-><init>(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;Landroid/widget/CheckBox;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :goto_57
    return-void

    :cond_58
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->finish()V

    goto :goto_57

    :cond_5c
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->finish()V

    goto :goto_57
.end method

.method public onClick(Landroid/view/View;)V
    .registers 9

    invoke-static {p0}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    const/16 v6, 0x8

    const/4 v3, -0x1

    const/4 v0, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f0d008b

    if-ne v1, v2, :cond_14

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->finish()V

    :cond_13
    :goto_13
    return-void

    :cond_14
    const v2, 0x7f0d008a

    if-ne v1, v2, :cond_1f

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->v:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_13

    :cond_1f
    const v2, 0x7f0d0088

    if-ne v1, v2, :cond_48

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->w:Ljava/lang/String;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->w:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.DELETE"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_13

    :cond_48
    const v2, 0x7f0d0089

    if-ne v1, v2, :cond_5d

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->t:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/gmail/heagoo/a/c/a;->c(Landroid/content/Context;Ljava/lang/String;)V

    const v1, 0x7f070071

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_13

    :cond_5d
    const v2, 0x7f0d0084

    if-ne v1, v2, :cond_71

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->B:Lcom/gmail/heagoo/apkeditor/util/d;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->j:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->B:Lcom/gmail/heagoo/apkeditor/util/d;

    invoke-virtual {v0, p0}, Lcom/gmail/heagoo/apkeditor/util/d;->a(Landroid/app/Activity;)V

    goto :goto_13

    :cond_71
    const v2, 0x7f0d0087

    if-ne v1, v2, :cond_9c

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->q:Z

    if-nez v0, :cond_88

    new-instance v0, Lcom/gmail/heagoo/apkeditor/ey;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/d;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/d;-><init>(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)V

    invoke-direct {v0, p0, v1, v3}, Lcom/gmail/heagoo/apkeditor/ey;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ey;->show()V

    goto :goto_13

    :cond_88
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    :try_start_8c
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->w:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_97
    .catch Landroid/content/ActivityNotFoundException; {:try_start_8c .. :try_end_97} :catch_99

    goto/16 :goto_13

    :catch_99
    move-exception v0

    goto/16 :goto_13

    :cond_9c
    const v2, 0x7f0d007e

    if-ne v1, v2, :cond_df

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->t:Ljava/lang/String;

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    :goto_af
    if-ge v0, v3, :cond_c6

    aget-object v4, v2, v0

    const-string v5, "warning:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_c3

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c3
    add-int/lit8 v0, v0, 0x1

    goto :goto_af

    :cond_c6
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->f:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/apkeditor/g;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/g;->a(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/g;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->h:Landroid/widget/Button;

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setVisibility(I)V

    goto/16 :goto_13

    :cond_df
    const v2, 0x7f0d007b

    if-ne v1, v2, :cond_e9

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->finish()V

    goto/16 :goto_13

    :cond_e9
    const v2, 0x7f0d0081

    if-ne v1, v2, :cond_13

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->v:Ljava/lang/String;

    if-eqz v1, :cond_13

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->v:Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_13

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_13

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_13

    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "text/csv"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    :try_start_134
    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_137
    .catch Landroid/content/ActivityNotFoundException; {:try_start_134 .. :try_end_137} :catch_139

    goto/16 :goto_13

    :catch_139
    move-exception v0

    invoke-virtual {v0}, Landroid/content/ActivityNotFoundException;->printStackTrace()V

    goto/16 :goto_13
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 11

    const/16 v8, 0x80

    const/4 v7, 0x1

    const/4 v6, 0x0

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->setTheme(I)V

    invoke-static {p0}, Lcom/rizal/via/RizalDialog;->rizalvia(Landroid/content/Context;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/rizal/via/RizalDialog;->rizalviaimut(Landroid/content/Context;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_45

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "default"

    const-string v3, "default"

    const/4 v4, 0x3

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v1, v6}, Landroid/app/NotificationChannel;->setLightColor(I)V

    invoke-virtual {v1, v6}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    new-array v2, v7, [J

    const-wide/16 v4, 0x0

    aput-wide v4, v2, v6

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setVibrationPattern([J)V

    invoke-virtual {v1, v7}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_45
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->E:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v8, v8}, Landroid/view/Window;->setFlags(II)V

    const v0, 0x7f03001d

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->setContentView(I)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/f;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/f;-><init>(Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->r:Lcom/gmail/heagoo/apkeditor/f;

    const v0, 0x7f0d0078

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->b:Landroid/widget/LinearLayout;

    const v0, 0x7f0d007c

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->c:Landroid/widget/LinearLayout;

    const v0, 0x7f0d007a

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->d:Landroid/widget/TextView;

    const v0, 0x7f0d0081

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->e:Landroid/widget/TextView;

    const v0, 0x7f0d007f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->f:Landroid/widget/ListView;

    const v0, 0x7f0d007d

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->g:Landroid/widget/ImageView;

    const v0, 0x7f0d0082

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->j:Landroid/widget/LinearLayout;

    const v0, 0x7f0d0083

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->k:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->e:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->c:Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v0, 0x7f0d008b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0088

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->i:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->i:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0084

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->n:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->n:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0089

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->o:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->o:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d007e

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->h:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->h:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d007b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->p:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->p:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/ApkComposeService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->D:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0, v1, v7}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->u:J

    return-void
.end method

.method protected onDestroy()V
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->D:Landroid/content/ServiceConnection;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->D:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->D:Landroid/content/ServiceConnection;

    :cond_c
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .registers 4

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->E:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->E:Ljava/lang/String;

    if-eqz v0, :cond_25

    const-string v0, "com.gmail.heagoo.action.apkcompose"

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->E:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/k;->b()Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->A:Lcom/gmail/heagoo/apkeditor/k;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/k;->a()V

    :cond_25
    return-void
.end method

.method public onPause()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->C:Z

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;->C:Z

    return-void
.end method
