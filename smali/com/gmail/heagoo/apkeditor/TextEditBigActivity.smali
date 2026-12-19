.class public Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;
.super Lcom/gmail/heagoo/apkeditor/gy;

.implements Landroid/text/TextWatcher;
.implements Landroid/view/View$OnClickListener;
.implements Lcom/gmail/heagoo/a;

.field private A:Landroid/widget/ToggleButton;

.field private B:Landroid/widget/ToggleButton;

.field private C:Landroid/widget/ImageView;

.field private D:Z

.field private E:Z

.field private F:Landroid/widget/TextView;

.field private G:Landroid/view/View;

.field private H:Landroid/view/View;

.field private I:Landroid/view/View;

.field private J:I

.field private K:Lcom/gmail/heagoo/apkeditor/hw;

.field private L:Ljava/lang/String;

.field private k:I

.field private l:Landroid/widget/FrameLayout;

.field private m:Landroid/widget/ViewAnimator;

.field private n:Landroid/widget/SlidingDrawer;

.field private o:Landroid/widget/EditText;

.field private p:Landroid/widget/EditText;

.field private q:Landroid/widget/ImageButton;

.field private r:Landroid/widget/ImageButton;

.field private s:Landroid/widget/ImageButton;

.field private t:Landroid/widget/ImageButton;

.field private u:Landroid/widget/EditText;

.field private v:Landroid/widget/ImageView;

.field private w:Landroid/widget/ImageView;

.field private x:Landroid/widget/ImageView;

.field private y:Landroid/widget/ImageView;

.field private z:Landroid/widget/ImageView;

.method public constructor <init>()V
    .registers 3

    const/4 v1, 0x0

    const/4 v0, 0x1

    invoke-direct {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/gy;-><init>(ZZ)V

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->D:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->E:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->L:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;I)I
    .registers 2

    iput p1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->J:I

    return p1
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->F:Landroid/widget/TextView;

    return-object v0
.end method

.method private a(III)V
    .registers 5

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v0, p1, p2, p3}, Lcom/gmail/heagoo/apkeditor/hw;->a(III)V

    return-void
.end method

.method private static a(Landroid/widget/ImageView;Z)V
    .registers 4

    if-eqz p1, :cond_10

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    :goto_f
    return-void

    :cond_10
    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    goto :goto_f
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;Lcom/gmail/heagoo/common/i;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(Lcom/gmail/heagoo/common/i;)V

    return-void
.end method

.method private a(Lcom/gmail/heagoo/common/i;)V
    .registers 5

    new-instance v0, Lcom/gmail/heagoo/apkeditor/ey;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/hm;

    invoke-direct {v1, p0, p1}, Lcom/gmail/heagoo/apkeditor/hm;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;Lcom/gmail/heagoo/common/i;)V

    const v2, 0x7f070080

    invoke-direct {v0, p0, v1, v2}, Lcom/gmail/heagoo/apkeditor/ey;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ey;->show()V

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;Z)Z
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(Z)Z

    move-result v0

    return v0
.end method

.method private a(Z)Z
    .registers 6

    const/4 v1, 0x1

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->o:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    :cond_14
    :goto_14
    return v0

    :cond_15
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v2}, Lcom/gmail/heagoo/apkeditor/hw;->a()I

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v3}, Lcom/gmail/heagoo/apkeditor/hw;->c()I

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->b(II)Z

    move-result v2

    if-eqz v2, :cond_29

    move v0, v1

    goto :goto_14

    :cond_29
    invoke-direct {p0, v0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->b(II)Z

    move-result v2

    if-eqz v2, :cond_31

    move v0, v1

    goto :goto_14

    :cond_31
    if-eqz p1, :cond_14

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0700b9

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_14
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->I:Landroid/view/View;

    return-object v0
.end method

.method private b(II)Z
    .registers 9

    const/4 v2, 0x1

    const/4 v1, 0x0

    if-gez p1, :cond_5

    move p1, v1

    :cond_5
    const/16 v0, 0x8

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->A:Landroid/widget/ToggleButton;

    invoke-virtual {v3}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_11

    const/16 v0, 0xa

    :cond_11
    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->B:Landroid/widget/ToggleButton;

    if-eqz v3, :cond_78

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->B:Landroid/widget/ToggleButton;

    invoke-virtual {v3}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v3

    if-nez v3, :cond_78

    or-int/lit8 v0, v0, 0x10

    move v3, v0

    :goto_20
    :try_start_20
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/hw;->e()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v5, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->o:Landroid/widget/EditText;

    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/regex/Matcher;->find(I)Z

    move-result v5

    if-eqz v5, :cond_51

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v3

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    invoke-direct {p0, p1, v3, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(III)V

    move v1, v2

    :cond_50
    :goto_50
    return v1

    :cond_51
    add-int/lit8 p1, p1, 0x1

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_50

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_51

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v3

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    invoke-direct {p0, p1, v3, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(III)V
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_74} :catch_76

    move v1, v2

    goto :goto_50

    :catch_76
    move-exception v0

    goto :goto_50

    :cond_78
    move v3, v0

    goto :goto_20
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->H:Landroid/view/View;

    return-object v0
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->G:Landroid/view/View;

    return-object v0
.end method

.method private d(I)V
    .registers 5

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/e;->b()Z

    move-result v0

    if-nez v0, :cond_19

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->e:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->e:I

    new-instance v0, Lcom/gmail/heagoo/apkeditor/hr;

    invoke-direct {v0, p0, v1}, Lcom/gmail/heagoo/apkeditor/hr;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;B)V

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/hr;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_18
    return-void

    :cond_19
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0701cd

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f0700f3

    new-instance v2, Lcom/gmail/heagoo/apkeditor/hk;

    invoke-direct {v2, p0, p1}, Lcom/gmail/heagoo/apkeditor/hk;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;I)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f070188

    new-instance v2, Lcom/gmail/heagoo/apkeditor/hj;

    invoke-direct {v2, p0, p1}, Lcom/gmail/heagoo/apkeditor/hj;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;I)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_18
.end method

.method static synthetic e(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)Lcom/gmail/heagoo/apkeditor/hw;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    return-object v0
.end method

.method private e()V
    .registers 5

    const/4 v3, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->L:Ljava/lang/String;

    if-eqz v1, :cond_42

    const-string v0, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->o:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->A:Landroid/widget/ToggleButton;

    invoke-virtual {v2}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_3c

    const/16 v2, 0xa

    invoke-static {v0, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    :goto_25
    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->r:Landroid/widget/ImageButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->s:Landroid/widget/ImageButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    :goto_3b
    return-void

    :cond_3c
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_3f} :catch_41

    move-result-object v0

    goto :goto_25

    :catch_41
    move-exception v0

    :cond_42
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->r:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setEnabled(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->s:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setEnabled(Z)V

    goto :goto_3b
.end method

.method private e(I)V
    .registers 5

    const/16 v1, 0x28

    const/4 v0, 0x4

    if-le p1, v1, :cond_11

    :goto_5
    if-ge v1, v0, :cond_f

    :goto_7
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    const/4 v2, 0x2

    int-to-float v0, v0

    invoke-virtual {v1, v2, v0}, Lcom/gmail/heagoo/apkeditor/hw;->a(IF)V

    return-void

    :cond_f
    move v0, v1

    goto :goto_7

    :cond_11
    move v1, p1

    goto :goto_5
.end method

.method static synthetic f(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)V
    .registers 3

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->J:I

    if-lez v0, :cond_d

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->J:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/hw;->c(I)V

    :cond_d
    return-void
.end method

.method static synthetic g(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)V
    .registers 5

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/hw;->h()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->n:Landroid/widget/SlidingDrawer;

    invoke-virtual {v1}, Landroid/widget/SlidingDrawer;->getWidth()I

    move-result v1

    iget v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/hw;->g()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->C:Landroid/widget/ImageView;

    const v1, 0x7f0200a4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method static synthetic h(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)V
    .registers 4

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->n:Landroid/widget/SlidingDrawer;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/SlidingDrawer;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/hw;->h()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iget v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/hw;->g()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->C:Landroid/widget/ImageView;

    const v1, 0x7f0200a3

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->m:Landroid/widget/ViewAnimator;

    invoke-virtual {v0, v2}, Landroid/widget/ViewAnimator;->setDisplayedChild(I)V

    return-void
.end method

.method static synthetic i(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)Landroid/widget/SlidingDrawer;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->n:Landroid/widget/SlidingDrawer;

    return-object v0
.end method

.method static synthetic j(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->e()V

    return-void
.end method

.method public final a(II)V
    .registers 12

    const/4 v2, 0x0

    const/4 v0, 0x1

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->i:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_72

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/hw;->d()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    if-gtz p1, :cond_1a

    move p1, v0

    :cond_1a
    array-length v1, v3

    if-gt p2, v1, :cond_31

    :goto_1d
    if-gt p1, p2, :cond_14c

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v1, v0

    :goto_25
    if-ge v1, p1, :cond_33

    add-int/lit8 v5, v1, -0x1

    aget-object v5, v3, v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    :cond_31
    array-length p2, v3

    goto :goto_1d

    :cond_33
    add-int/lit8 v1, p2, 0x1

    :goto_35
    array-length v5, v3

    if-gt v1, v5, :cond_42

    add-int/lit8 v5, v1, -0x1

    aget-object v5, v3, v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_35

    :cond_42
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v1, v4}, Lcom/gmail/heagoo/apkeditor/hw;->a(Ljava/util/List;)V

    sub-int v1, p2, p1

    add-int/lit8 v1, v1, 0x1

    const v3, 0x7f070218

    invoke-virtual {p0, v3}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v2

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    move v1, v0

    :goto_66
    move v2, v1

    :cond_67
    :goto_67
    if-eqz v2, :cond_71

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/neweditor/e;->a(Z)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->d()V

    :cond_71
    return-void

    :cond_72
    iget v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->i:I

    const/4 v3, 0x5

    if-ne v1, v3, :cond_67

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/hw;->d()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    if-gtz p1, :cond_8a

    move p1, v0

    :cond_8a
    array-length v1, v3

    if-gt p2, v1, :cond_a1

    :goto_8d
    if-gt p1, p2, :cond_67

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v1, v0

    :goto_95
    if-ge v1, p1, :cond_a3

    add-int/lit8 v5, v1, -0x1

    aget-object v5, v3, v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_95

    :cond_a1
    array-length p2, v3

    goto :goto_8d

    :cond_a3
    const-string v1, "#"

    invoke-static {v3, p1, p2, v1}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a([Ljava/lang/String;IILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_f1

    move v1, p1

    :goto_ac
    if-gt v1, p2, :cond_10d

    add-int/lit8 v6, v1, -0x1

    aget-object v6, v3, v6

    const/16 v7, 0x23

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-lez v6, :cond_e3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v8, v1, -0x1

    aget-object v8, v3, v8

    invoke-virtual {v8, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v8, v1, -0x1

    aget-object v8, v3, v8

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v8, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_e0
    add-int/lit8 v1, v1, 0x1

    goto :goto_ac

    :cond_e3
    add-int/lit8 v7, v1, -0x1

    aget-object v7, v3, v7

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v7, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e0

    :cond_f1
    move v1, p1

    :goto_f2
    if-gt v1, p2, :cond_10d

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "#"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v7, v1, -0x1

    aget-object v7, v3, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_f2

    :cond_10d
    add-int/lit8 v1, p2, 0x1

    :goto_10f
    array-length v6, v3

    if-gt v1, v6, :cond_11c

    add-int/lit8 v6, v1, -0x1

    aget-object v6, v3, v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_10f

    :cond_11c
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v1, v4}, Lcom/gmail/heagoo/apkeditor/hw;->a(Ljava/util/List;)V

    sub-int v1, p2, p1

    add-int/lit8 v3, v1, 0x1

    if-eqz v5, :cond_144

    const v1, 0x7f070219

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_12e
    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v2

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    move v2, v0

    goto/16 :goto_67

    :cond_144
    const v1, 0x7f070217

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_12e

    :cond_14c
    move v1, v2

    goto/16 :goto_66
.end method

.method public final a(IILjava/lang/String;)V
    .registers 6

    iput-object p3, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->L:Ljava/lang/String;

    if-ne p1, p2, :cond_16

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->x:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(Landroid/widget/ImageView;Z)V

    :goto_a
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->n:Landroid/widget/SlidingDrawer;

    invoke-virtual {v0}, Landroid/widget/SlidingDrawer;->isOpened()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->e()V

    :cond_15
    return-void

    :cond_16
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->x:Landroid/widget/ImageView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(Landroid/widget/ImageView;Z)V

    goto :goto_a
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 4

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/e;->a(Z)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->d()V

    return-void
.end method

.method public final b(I)V
    .registers 4

    if-lez p1, :cond_10

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->u:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    add-int/lit8 v1, p1, -0x1

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/hw;->c(I)V

    :cond_10
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method protected final c(I)V
    .registers 6

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    if-nez v0, :cond_5

    :cond_4
    :goto_4
    return-void

    :cond_5
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/hw;->f()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v2}, Lcom/gmail/heagoo/apkeditor/hw;->b()I

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v3}, Lcom/gmail/heagoo/apkeditor/hw;->c()I

    move-result v3

    invoke-interface {v0, v2, v3, v1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    goto :goto_4
.end method

.method protected final declared-synchronized d()V
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->j:Lcom/gmail/heagoo/neweditor/e;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_1f

    if-nez v0, :cond_7

    :cond_5
    :goto_5
    monitor-exit p0

    return-void

    :cond_7
    :try_start_7
    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/e;->b()Z

    move-result v0

    iget-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->E:Z

    if-eq v1, v0, :cond_5

    if-eqz v0, :cond_22

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->w:Landroid/widget/ImageView;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(Landroid/widget/ImageView;Z)V

    :goto_17
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->w:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->invalidate()V

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->E:Z
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_1f

    goto :goto_5

    :catchall_1f
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_22
    :try_start_22
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->w:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(Landroid/widget/ImageView;Z)V
    :try_end_28
    .catchall {:try_start_22 .. :try_end_28} :catchall_1f

    goto :goto_17
.end method

.method public onBackPressed()V
    .registers 4

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/e;->b()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->finish()V

    :goto_b
    return-void

    :cond_c
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0701cd

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f0700f3

    new-instance v2, Lcom/gmail/heagoo/apkeditor/ho;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/apkeditor/ho;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f070188

    new-instance v2, Lcom/gmail/heagoo/apkeditor/hn;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/apkeditor/hn;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_b
.end method

.method public onClick(Landroid/view/View;)V
    .registers 15

    const/16 v0, 0x8

    const/4 v5, 0x1

    const/4 v4, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f0d00eb

    if-ne v1, v2, :cond_11

    invoke-direct {p0, v5}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->d(I)V

    :cond_10
    :goto_10
    return-void

    :cond_11
    const v2, 0x7f0d00e9

    if-ne v1, v2, :cond_1b

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->d(I)V

    goto :goto_10

    :cond_1b
    const v2, 0x7f0d01ae

    if-ne v1, v2, :cond_24

    invoke-virtual {p0, p1}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(Landroid/view/View;)V

    goto :goto_10

    :cond_24
    const v2, 0x7f0d0195

    if-ne v1, v2, :cond_83

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->n:Landroid/widget/SlidingDrawer;

    invoke-virtual {v1}, Landroid/widget/SlidingDrawer;->getVisibility()I

    move-result v1

    if-ne v1, v0, :cond_5a

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->n:Landroid/widget/SlidingDrawer;

    invoke-virtual {v0}, Landroid/widget/SlidingDrawer;->animateOpen()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->n:Landroid/widget/SlidingDrawer;

    invoke-virtual {v0, v4}, Landroid/widget/SlidingDrawer;->setVisibility(I)V

    :goto_3b
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->L:Ljava/lang/String;

    if-eqz v0, :cond_65

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_65

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_54

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->o:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_54
    :goto_54
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->o:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    goto :goto_10

    :cond_5a
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->n:Landroid/widget/SlidingDrawer;

    invoke-virtual {v1}, Landroid/widget/SlidingDrawer;->close()V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->n:Landroid/widget/SlidingDrawer;

    invoke-virtual {v1, v0}, Landroid/widget/SlidingDrawer;->setVisibility(I)V

    goto :goto_3b

    :cond_65
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a:Ljava/lang/String;

    if-eqz v0, :cond_54

    const-string v0, ""

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->o:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->o:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_54

    :cond_83
    const v2, 0x7f0d01a3

    if-ne v1, v2, :cond_8c

    invoke-direct {p0, v5}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(Z)Z

    goto :goto_10

    :cond_8c
    const v2, 0x7f0d01a4

    if-ne v1, v2, :cond_bf

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->p:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/hw;->a()I

    move-result v2

    if-ltz v2, :cond_ba

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/hw;->b()I

    move-result v3

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/hw;->c()I

    move-result v4

    if-eq v3, v4, :cond_ba

    invoke-virtual {v0, v2}, Lcom/gmail/heagoo/apkeditor/hw;->d(I)Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_ba

    invoke-virtual {v0}, Landroid/widget/EditText;->getEditableText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0, v3, v4, v1}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    :cond_ba
    invoke-direct {p0, v5}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(Z)Z

    goto/16 :goto_10

    :cond_bf
    const v2, 0x7f0d01b0

    if-ne v1, v2, :cond_1b3

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->A:Landroid/widget/ToggleButton;

    invoke-virtual {v1}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_ce

    const/16 v0, 0xa

    :cond_ce
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->B:Landroid/widget/ToggleButton;

    if-eqz v1, :cond_dc

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->B:Landroid/widget/ToggleButton;

    invoke-virtual {v1}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v1

    if-nez v1, :cond_dc

    or-int/lit8 v0, v0, 0x10

    :cond_dc
    :try_start_dc
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->p:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/hw;->e()Ljava/util/List;

    move-result-object v7

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->o:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v8

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    move v5, v4

    move v2, v4

    :goto_101
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_174

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    move v1, v4

    :goto_112
    invoke-virtual {v3, v1}, Ljava/util/regex/Matcher;->find(I)Z

    move-result v1

    if-eqz v1, :cond_12d

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->start()I

    move-result v10

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->end()I

    move-result v1

    new-instance v11, Lcom/gmail/heagoo/apkeditor/hq;

    const/4 v12, 0x0

    invoke-direct {v11, v10, v1, v12}, Lcom/gmail/heagoo/apkeditor/hq;-><init>(IIB)V

    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_112

    :catch_12a
    move-exception v0

    goto/16 :goto_10

    :cond_12d
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_27e

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move v3, v4

    :goto_13d
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_159

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gmail/heagoo/apkeditor/hq;

    iget v12, v1, Lcom/gmail/heagoo/apkeditor/hq;->a:I

    invoke-virtual {v0, v3, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v1, Lcom/gmail/heagoo/apkeditor/hq;->b:I

    move v3, v1

    goto :goto_13d

    :cond_159
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v5, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v0, v2

    invoke-interface {v9}, Ljava/util/List;->clear()V

    :goto_16f
    add-int/lit8 v1, v5, 0x1

    move v5, v1

    move v2, v0

    goto :goto_101

    :cond_174
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/hw;->i()V

    if-lez v2, :cond_19e

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0700ed

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v4

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_10

    :cond_19e
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0700b9

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_1b1
    .catch Ljava/lang/Exception; {:try_start_dc .. :try_end_1b1} :catch_12a

    goto/16 :goto_10

    :cond_1b3
    const v0, 0x7f0d01b2

    if-ne v1, v0, :cond_1f6

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->u:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e9

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    const-string v1, "\n"

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/hw;->a()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/gmail/heagoo/apkeditor/hw;->d(I)Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v0

    invoke-interface {v2, v0, v1}, Landroid/text/Editable;->insert(ILjava/lang/CharSequence;)Landroid/text/Editable;

    goto/16 :goto_10

    :cond_1e9
    :try_start_1e9
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_1f0
    .catch Ljava/lang/Exception; {:try_start_1e9 .. :try_end_1f0} :catch_27b

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->b(I)V

    goto/16 :goto_10

    :cond_1f6
    const v0, 0x7f0d0194

    if-ne v1, v0, :cond_201

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(Lcom/gmail/heagoo/common/i;)V

    goto/16 :goto_10

    :cond_201
    const v0, 0x7f0d01ac

    if-ne v1, v0, :cond_241

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->L:Ljava/lang/String;

    if-eqz v0, :cond_10

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    invoke-static {p0, v0}, Lcom/gmail/heagoo/a/c/a;->c(Landroid/content/Context;Ljava/lang/String;)V

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_229

    const v0, 0x7f070224

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_10

    :cond_229
    const v1, 0x7f07005c

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v5, [Ljava/lang/Object;

    aput-object v0, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_10

    :cond_241
    const v0, 0x7f0d01ad

    if-ne v1, v0, :cond_271

    invoke-static {p0}, Lcom/gmail/heagoo/a/c/a;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_258

    const v0, 0x7f0701f7

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_10

    :cond_258
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/hw;->f()Landroid/text/Editable;

    move-result-object v1

    if-eqz v1, :cond_10

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v2}, Lcom/gmail/heagoo/apkeditor/hw;->b()I

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v3}, Lcom/gmail/heagoo/apkeditor/hw;->c()I

    move-result v3

    invoke-interface {v1, v2, v3, v0}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    goto/16 :goto_10

    :cond_271
    const v0, 0x7f0d00ea

    if-ne v1, v0, :cond_10

    invoke-virtual {p0, p1}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->b(Landroid/view/View;)V

    goto/16 :goto_10

    :catch_27b
    move-exception v0

    goto/16 :goto_10

    :cond_27e
    move v0, v2

    goto/16 :goto_16f
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 8
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    const v5, 0x7f0d00ed

    const/4 v4, 0x0

    invoke-super {p0, p1}, Lcom/gmail/heagoo/apkeditor/gy;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0d00d1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->F:Landroid/widget/TextView;

    const v0, 0x7f0d00e9

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->G:Landroid/view/View;

    const v0, 0x7f0d00eb

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->H:Landroid/view/View;

    const v0, 0x7f0d00ea

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->I:Landroid/view/View;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->G:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->H:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->I:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d00ec

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->l:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {p0, v5}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/apkeditor/ui/LayoutObListView;

    invoke-direct {v1, p0, v0}, Lcom/gmail/heagoo/apkeditor/hw;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/apkeditor/ui/LayoutObListView;)V

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    const v0, 0x7f0d019a

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ViewAnimator;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->m:Landroid/widget/ViewAnimator;

    const v0, 0x7f0d0197

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SlidingDrawer;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->n:Landroid/widget/SlidingDrawer;

    const v0, 0x7f0d019d

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->o:Landroid/widget/EditText;

    const v0, 0x7f0d019e

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->p:Landroid/widget/EditText;

    const v0, 0x7f0d01a3

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->q:Landroid/widget/ImageButton;

    const v0, 0x7f0d01a4

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->r:Landroid/widget/ImageButton;

    const v0, 0x7f0d01b0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->s:Landroid/widget/ImageButton;

    const v0, 0x7f0d0195

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->v:Landroid/widget/ImageView;

    const v0, 0x7f0d01a1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->A:Landroid/widget/ToggleButton;

    const v0, 0x7f0d01a0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->B:Landroid/widget/ToggleButton;

    const v0, 0x7f0d0194

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->w:Landroid/widget/ImageView;

    const v0, 0x7f0d01ac

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->x:Landroid/widget/ImageView;

    const v0, 0x7f0d01ad

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->y:Landroid/widget/ImageView;

    const v0, 0x7f0d01ae

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->z:Landroid/widget/ImageView;

    const v0, 0x7f0d01b2

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->t:Landroid/widget/ImageButton;

    const v0, 0x7f0d01b1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->u:Landroid/widget/EditText;

    const v0, 0x7f0d0199

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->C:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->x:Landroid/widget/ImageView;

    invoke-static {v0, v4}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a(Landroid/widget/ImageView;Z)V

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingEditorActivity;->b(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->k:I

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->k:I

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->e(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->v:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->q:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->r:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->s:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->w:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->t:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->x:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->y:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->z:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->w:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->w:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setClickable(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->r:Landroid/widget/ImageButton;

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setEnabled(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->s:Landroid/widget/ImageButton;

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setEnabled(Z)V

    new-instance v0, Lcom/gmail/heagoo/neweditor/c;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/neweditor/c;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->l:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/gmail/heagoo/apkeditor/hw;->a(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/gmail/heagoo/apkeditor/hw;->b(I)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->a()I

    move-result v0

    const/16 v1, 0x80

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    rsub-int v2, v2, 0xff

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    rsub-int v3, v3, 0xff

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    rsub-int v0, v0, 0xff

    invoke-static {v1, v2, v3, v0}, Landroid/graphics/Color;->argb(IIII)I

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v0, p0}, Lcom/gmail/heagoo/apkeditor/hw;->a(Landroid/text/TextWatcher;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->n:Landroid/widget/SlidingDrawer;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/hf;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/hf;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SlidingDrawer;->setOnDrawerOpenListener(Landroid/widget/SlidingDrawer$OnDrawerOpenListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->n:Landroid/widget/SlidingDrawer;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/hg;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/hg;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SlidingDrawer;->setOnDrawerCloseListener(Landroid/widget/SlidingDrawer$OnDrawerCloseListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    invoke-virtual {v0, p0}, Lcom/gmail/heagoo/apkeditor/hw;->a(Lcom/gmail/heagoo/a;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->o:Landroid/widget/EditText;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/hh;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/hh;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->p:Landroid/widget/EditText;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/hi;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/hi;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    invoke-virtual {p0, v5}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/apkeditor/ui/LayoutObListView;

    invoke-super {p0, v0}, Lcom/gmail/heagoo/apkeditor/gy;->a(Lcom/gmail/heagoo/neweditor/s;)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/hr;

    invoke-direct {v0, p0, v4}, Lcom/gmail/heagoo/apkeditor/hr;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;B)V

    new-array v1, v4, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/hr;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .registers 3

    const/4 v0, 0x1

    return v0
.end method

.method public onRestoreInstanceState(Landroid/os/Bundle;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/gmail/heagoo/apkeditor/gy;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .registers 3

    invoke-super {p0}, Lcom/gmail/heagoo/apkeditor/gy;->onResume()V

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingEditorActivity;->b(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->k:I

    if-eq v1, v0, :cond_13

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->k:I

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->e(I)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->d()V

    :cond_13
    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingEditorActivity;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/hw;->a(Z)V

    :goto_1f
    return-void

    :cond_20
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->K:Lcom/gmail/heagoo/apkeditor/hw;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/hw;->a(Z)V

    goto :goto_1f
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Lcom/gmail/heagoo/apkeditor/gy;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "curFileIndex"

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->e:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "modifySaved"

    iget-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->g:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    if-eqz v0, :cond_52

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/e;->b()Z

    move-result v0

    if-eqz v0, :cond_52

    const-string v0, "docChanged"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :try_start_23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tmp"

    invoke-static {p0, v1}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gmail/heagoo/a/c/a;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".tmp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_47} :catch_53

    move-result-object v0

    :goto_48
    :try_start_48
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/neweditor/e;->a(Ljava/lang/String;)V

    const-string v1, "unsavedFilePath"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_52
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_52} :catch_6c

    :cond_52
    :goto_52
    return-void

    :catch_53
    move-exception v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditBigActivity;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".tmp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_48

    :catch_6c
    move-exception v0

    goto :goto_52
.end method

.method public onStop()V
    .registers 1

    invoke-super {p0}, Lcom/gmail/heagoo/apkeditor/gy;->onStop()V

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method
