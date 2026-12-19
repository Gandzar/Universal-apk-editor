.class public Lcom/gmail/heagoo/neweditor/EditorActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;

.field private static d:I

.field private static e:I

.field private static f:I

.field private static g:I

.field private A:Landroid/widget/EditText;

.field private B:Landroid/widget/ImageButton;

.field private C:Landroid/widget/ImageButton;

.field private D:Landroid/widget/ImageView;

.field private E:Landroid/widget/ImageView;

.field private F:Landroid/widget/ImageView;

.field private G:Landroid/widget/ToggleButton;

.field private H:Landroid/widget/ToggleButton;

.field private I:Landroid/widget/LinearLayout;

.field private J:Landroid/widget/ImageView;

.field private K:Landroid/widget/ScrollView;

.field private L:Ljava/lang/String;

.field private M:Ljava/lang/String;

.field private N:Ljava/lang/String;

.field private O:Z

.field private P:Lcom/gmail/heagoo/neweditor/e;

.field private Q:Z

.field private R:I

.field private S:Z

.field private T:Z

.field private U:I

.field private V:I

.field private W:I

.field protected a:Lcom/gmail/heagoo/neweditor/ObEditText;

.field public b:I

.field protected c:Z

.field private h:Z

.field private i:Z

.field private j:I

.field private k:I

.field private l:Z

.field private m:I

.field private n:I

.field private o:Landroid/os/Handler;

.field private p:Lcom/gmail/heagoo/neweditor/r;

.field private q:Lcom/gmail/heagoo/neweditor/p;

.field private r:Z

.field private s:Landroid/widget/LinearLayout;

.field private t:Landroid/widget/FrameLayout;

.field private u:Landroid/widget/EditText;

.field private v:Landroid/view/View;

.field private w:Lcom/gmail/heagoo/neweditor/ObScrollView;

.field private x:Landroid/widget/ViewAnimator;

.field private y:Landroid/widget/SlidingDrawer;

.field private z:Landroid/widget/EditText;

.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x12c

    sput v0, Lcom/gmail/heagoo/neweditor/EditorActivity;->d:I

    sput v0, Lcom/gmail/heagoo/neweditor/EditorActivity;->e:I

    const/16 v0, 0x190

    sput v0, Lcom/gmail/heagoo/neweditor/EditorActivity;->f:I

    const/16 v0, 0x64

    sput v0, Lcom/gmail/heagoo/neweditor/EditorActivity;->g:I

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    const/4 v0, -0x1

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    iput-boolean v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->h:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->i:Z

    iput v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->j:I

    iput v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->k:I

    iput-boolean v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->l:Z

    const/16 v0, 0x32

    iput v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->n:I

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->o:Landroid/os/Handler;

    new-instance v0, Lcom/gmail/heagoo/neweditor/r;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/neweditor/r;-><init>(Lcom/gmail/heagoo/neweditor/EditorActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->p:Lcom/gmail/heagoo/neweditor/r;

    new-instance v0, Lcom/gmail/heagoo/neweditor/p;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/neweditor/p;-><init>(Lcom/gmail/heagoo/neweditor/EditorActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->q:Lcom/gmail/heagoo/neweditor/p;

    iput-boolean v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->Q:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->S:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->T:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->c:Z

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/neweditor/EditorActivity;I)I
    .registers 3

    const/4 v0, -0x1

    iput v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->k:I

    return v0
.end method

.method private a(I)V
    .registers 6

    const/16 v1, 0x28

    const/4 v0, 0x4

    const/4 v3, 0x2

    if-le p1, v1, :cond_1a

    :goto_6
    if-ge v1, v0, :cond_18

    :goto_8
    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    int-to-float v2, v0

    invoke-virtual {v1, v3, v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->setTextSize(IF)V

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->u:Landroid/widget/EditText;

    int-to-float v0, v0

    invoke-virtual {v1, v3, v0}, Landroid/widget/EditText;->setTextSize(IF)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->R:I

    return-void

    :cond_18
    move v0, v1

    goto :goto_8

    :cond_1a
    move v1, p1

    goto :goto_6
.end method

.method static synthetic a(Lcom/gmail/heagoo/neweditor/EditorActivity;ZI)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/gmail/heagoo/neweditor/EditorActivity;->a(ZI)V

    return-void
.end method

.method private a(ZI)V
    .registers 9

    const/16 v4, 0x8

    const/4 v5, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_a

    iget v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->R:I

    if-eq p2, v0, :cond_6d

    :cond_a
    iput-boolean p1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->Q:Z

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->u:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->v:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz p1, :cond_6e

    iget-object v3, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->u:Landroid/widget/EditText;

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setVisibility(I)V

    iget-object v3, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->v:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    const-string v3, ""

    :goto_2a
    if-ge v2, p2, :cond_42

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "9"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_2a

    :cond_42
    iput p2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->R:I

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    float-to-int v2, v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {p0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    invoke-static {v5, v3, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    :goto_63
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->u:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestLayout()V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_6d
    return-void

    :cond_6e
    iget-object v3, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->u:Landroid/widget/EditText;

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setVisibility(I)V

    iget-object v3, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->v:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->R:I

    goto :goto_63
.end method

.method static synthetic a(Lcom/gmail/heagoo/neweditor/EditorActivity;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->l:Z

    return v0
.end method

.method static synthetic a(Lcom/gmail/heagoo/neweditor/EditorActivity;Z)Z
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->i:Z

    return v0
.end method

.method static synthetic b(Lcom/gmail/heagoo/neweditor/EditorActivity;I)I
    .registers 3

    const/4 v0, -0x1

    iput v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->j:I

    return v0
.end method

.method static synthetic b(Lcom/gmail/heagoo/neweditor/EditorActivity;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->Q:Z

    return v0
.end method

.method static synthetic b(Lcom/gmail/heagoo/neweditor/EditorActivity;Z)Z
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->c(Z)Z

    move-result v0

    return v0
.end method

.method static synthetic c(Lcom/gmail/heagoo/neweditor/EditorActivity;)Landroid/widget/EditText;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->u:Landroid/widget/EditText;

    return-object v0
.end method

.method private c(Z)Z
    .registers 7

    const/4 v1, 0x1

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->z:Landroid/widget/EditText;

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
    invoke-direct {p0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->e()Z

    move-result v2

    if-eqz v2, :cond_22

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->requestFocus()Z

    move v0, v1

    goto :goto_14

    :cond_22
    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v3}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v3

    iget-object v4, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v4, v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->setSelection(I)V

    invoke-direct {p0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->e()Z

    move-result v4

    if-eqz v4, :cond_40

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->requestFocus()Z

    move v0, v1

    goto :goto_14

    :cond_40
    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1, v2, v3}, Lcom/gmail/heagoo/neweditor/ObEditText;->setSelection(II)V

    if-eqz p1, :cond_14

    invoke-virtual {p0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->W:I

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/neweditor/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_14
.end method

.method static synthetic d(Lcom/gmail/heagoo/neweditor/EditorActivity;)Lcom/gmail/heagoo/neweditor/e;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->P:Lcom/gmail/heagoo/neweditor/e;

    return-object v0
.end method

.method private d(Z)V
    .registers 7

    if-eqz p1, :cond_23

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->s:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->u:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->J:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    sub-int/2addr v0, v1

    sub-int/2addr v0, v2

    sub-int/2addr v0, v3

    invoke-virtual {v4, v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->setMaxWidth(I)V

    :goto_22
    return-void

    :cond_23
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->s:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->u:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->y:Landroid/widget/SlidingDrawer;

    invoke-virtual {v2}, Landroid/widget/SlidingDrawer;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->setMaxWidth(I)V

    goto :goto_22
.end method

.method static synthetic e(Lcom/gmail/heagoo/neweditor/EditorActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->k:I

    return v0
.end method

.method private e()Z
    .registers 5

    const/4 v1, 0x0

    const/16 v0, 0x8

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->G:Landroid/widget/ToggleButton;

    invoke-virtual {v2}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_d

    const/16 v0, 0xa

    :cond_d
    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->H:Landroid/widget/ToggleButton;

    if-eqz v2, :cond_1b

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->H:Landroid/widget/ToggleButton;

    invoke-virtual {v2}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v2

    if-nez v2, :cond_1b

    or-int/lit8 v0, v0, 0x10

    :cond_1b
    :try_start_1b
    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->z:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->P:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/e;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->find(I)Z

    move-result v2

    if-eqz v2, :cond_52

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v3

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    invoke-virtual {v2, v3, v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->setSelection(II)V

    const/4 v0, 0x1

    :goto_51
    return v0

    :cond_52
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->setSelection(I)V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_5d} :catch_5f

    move v0, v1

    goto :goto_51

    :catch_5f
    move-exception v0

    move v0, v1

    goto :goto_51
.end method

.method static synthetic f(Lcom/gmail/heagoo/neweditor/EditorActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->j:I

    return v0
.end method

.method static synthetic g(Lcom/gmail/heagoo/neweditor/EditorActivity;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->i:Z

    return v0
.end method

.method static synthetic h(Lcom/gmail/heagoo/neweditor/EditorActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->n:I

    return v0
.end method

.method static synthetic i(Lcom/gmail/heagoo/neweditor/EditorActivity;)V
    .registers 5

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->I:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->y:Landroid/widget/SlidingDrawer;

    invoke-virtual {v1}, Landroid/widget/SlidingDrawer;->getWidth()I

    move-result v1

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->I:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestLayout()V

    iget-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->l:Z

    if-eqz v0, :cond_24

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->d(Z)V

    invoke-virtual {p0, v3}, Lcom/gmail/heagoo/neweditor/EditorActivity;->a(Z)V

    :cond_24
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->J:Landroid/widget/ImageView;

    const v1, 0x7f0200a4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method static synthetic j(Lcom/gmail/heagoo/neweditor/EditorActivity;)V
    .registers 4

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->y:Landroid/widget/SlidingDrawer;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/SlidingDrawer;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->I:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->I:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestLayout()V

    iget-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->l:Z

    if-eqz v0, :cond_24

    invoke-direct {p0, v2}, Lcom/gmail/heagoo/neweditor/EditorActivity;->d(Z)V

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/neweditor/EditorActivity;->a(Z)V

    :cond_24
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->J:Landroid/widget/ImageView;

    const v1, 0x7f0200a3

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->x:Landroid/widget/ViewAnimator;

    invoke-virtual {v0, v2}, Landroid/widget/ViewAnimator;->setDisplayedChild(I)V

    return-void
.end method

.method static synthetic k(Lcom/gmail/heagoo/neweditor/EditorActivity;)Landroid/widget/SlidingDrawer;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->y:Landroid/widget/SlidingDrawer;

    return-object v0
.end method

.method static synthetic l(Lcom/gmail/heagoo/neweditor/EditorActivity;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v1

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-eq v0, v1, :cond_5f

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->z:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->G:Landroid/widget/ToggleButton;

    invoke-virtual {v2}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_59

    const/16 v2, 0xa

    invoke-static {v0, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    :goto_48
    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_5f

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->C:Landroid/widget/ImageButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    :goto_58
    return-void

    :cond_59
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5c} :catch_5e

    move-result-object v0

    goto :goto_48

    :catch_5e
    move-exception v0

    :cond_5f
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->C:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    goto :goto_58
.end method

.method static synthetic m(Lcom/gmail/heagoo/neweditor/EditorActivity;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->r:Z

    return v0
.end method

.method static synthetic n(Lcom/gmail/heagoo/neweditor/EditorActivity;)Lcom/gmail/heagoo/neweditor/e;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->P:Lcom/gmail/heagoo/neweditor/e;

    return-object v0
.end method

.method static synthetic o(Lcom/gmail/heagoo/neweditor/EditorActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->M:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic p(Lcom/gmail/heagoo/neweditor/EditorActivity;)Landroid/widget/ScrollView;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->K:Landroid/widget/ScrollView;

    return-object v0
.end method

.method protected final declared-synchronized a()V
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->P:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/e;->b()Z

    move-result v0

    iget-boolean v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->T:Z

    if-eq v1, v0, :cond_25

    if-eqz v0, :cond_27

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->E:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->E:Landroid/widget/ImageView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setClickable(Z)V

    :goto_1e
    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->E:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->invalidate()V

    iput-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->T:Z
    :try_end_25
    .catchall {:try_start_1 .. :try_end_25} :catchall_39

    :cond_25
    monitor-exit p0

    return-void

    :cond_27
    :try_start_27
    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->E:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/16 v2, 0x50

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->E:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setClickable(Z)V
    :try_end_38
    .catchall {:try_start_27 .. :try_end_38} :catchall_39

    goto :goto_1e

    :catchall_39
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected final a(IIZ)V
    .registers 8

    const/4 v1, -0x1

    iget-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->h:Z

    if-eqz v0, :cond_30

    iget v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->k:I

    if-eq v0, v1, :cond_d

    iget v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->k:I

    if-ge p1, v0, :cond_f

    :cond_d
    iput p1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->k:I

    :cond_f
    iget v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->j:I

    if-eq v0, v1, :cond_17

    iget v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->j:I

    if-le p2, v0, :cond_19

    :cond_17
    iput p2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->j:I

    :cond_19
    iput-boolean p3, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->i:Z

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->o:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->q:Lcom/gmail/heagoo/neweditor/p;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->r:Z

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->o:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->q:Lcom/gmail/heagoo/neweditor/p;

    sget v2, Lcom/gmail/heagoo/neweditor/EditorActivity;->d:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_30
    :goto_30
    return-void

    :cond_31
    if-eqz p3, :cond_3e

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->o:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->q:Lcom/gmail/heagoo/neweditor/p;

    sget v2, Lcom/gmail/heagoo/neweditor/EditorActivity;->f:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_30

    :cond_3e
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->o:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->q:Lcom/gmail/heagoo/neweditor/p;

    sget v2, Lcom/gmail/heagoo/neweditor/EditorActivity;->g:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_30
.end method

.method protected final a(Z)V
    .registers 6

    iget-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->Q:Z

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->o:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->p:Lcom/gmail/heagoo/neweditor/r;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_18

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->o:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->p:Lcom/gmail/heagoo/neweditor/r;

    sget v2, Lcom/gmail/heagoo/neweditor/EditorActivity;->e:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_17
    return-void

    :cond_18
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->o:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->p:Lcom/gmail/heagoo/neweditor/r;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_17

    :cond_22
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->getLineCount()I

    move-result v0

    iput v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->b:I

    goto :goto_17
.end method

.method protected final declared-synchronized b()V
    .registers 1

    monitor-enter p0

    monitor-exit p0

    return-void
.end method

.method protected final b(Z)V
    .registers 9

    const/4 v6, 0x1

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->P:Lcom/gmail/heagoo/neweditor/e;

    iput-boolean v6, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->r:Z

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/e;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->setText(Ljava/lang/CharSequence;)V

    iput-boolean v3, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->r:Z

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2, v3, v3}, Lcom/gmail/heagoo/neweditor/ObEditText;->a(II)V

    new-instance v2, Lcom/gmail/heagoo/neweditor/g;

    invoke-direct {v2, p0, v0}, Lcom/gmail/heagoo/neweditor/g;-><init>(Lcom/gmail/heagoo/neweditor/EditorActivity;Lcom/gmail/heagoo/neweditor/e;)V

    const-wide/16 v4, 0x190

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-virtual {p0, v6}, Lcom/gmail/heagoo/neweditor/EditorActivity;->a(Z)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->b()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->a()V

    return-void
.end method

.method protected final c()V
    .registers 10

    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    const-string v0, "com.gmail.heagoo.appdm.util.FileCopyUtil"

    const-string v1, "copyBack"

    new-array v2, v8, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v5

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v6

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v7

    new-array v3, v8, [Ljava/lang/Object;

    aput-object p0, v3, v4

    iget-object v4, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->L:Ljava/lang/String;

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->M:Ljava/lang/String;

    aput-object v4, v3, v6

    iget-boolean v4, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->O:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v3, v7

    invoke-static {v0, v1, v2, v3}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected final d()V
    .registers 4

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "xmlPath"

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->L:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->setResult(ILandroid/content/Intent;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 8

    const/16 v5, 0x8

    const/4 v4, 0x1

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d0195

    if-ne v0, v1, :cond_85

    invoke-virtual {p0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xb

    if-lt v1, v2, :cond_20

    const-string v1, "hideDocumentList"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    :cond_20
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->y:Landroid/widget/SlidingDrawer;

    invoke-virtual {v0}, Landroid/widget/SlidingDrawer;->getVisibility()I

    move-result v0

    if-ne v0, v5, :cond_75

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->y:Landroid/widget/SlidingDrawer;

    invoke-virtual {v0}, Landroid/widget/SlidingDrawer;->animateOpen()V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->y:Landroid/widget/SlidingDrawer;

    invoke-virtual {v0, v3}, Landroid/widget/SlidingDrawer;->setVisibility(I)V

    :goto_32
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v1

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-ge v0, v1, :cond_6f

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6f

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->z:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_6f
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->z:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    :cond_74
    :goto_74
    return-void

    :cond_75
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->y:Landroid/widget/SlidingDrawer;

    invoke-virtual {v0}, Landroid/widget/SlidingDrawer;->close()V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->y:Landroid/widget/SlidingDrawer;

    invoke-virtual {v0, v5}, Landroid/widget/SlidingDrawer;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->requestFocus()Z

    goto :goto_32

    :cond_85
    const v1, 0x7f0d01a3

    if-ne v0, v1, :cond_8e

    invoke-direct {p0, v4}, Lcom/gmail/heagoo/neweditor/EditorActivity;->c(Z)Z

    goto :goto_74

    :cond_8e
    const v1, 0x7f0d01a4

    if-ne v0, v1, :cond_b2

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->getEditableText()Landroid/text/Editable;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v1

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->A:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-interface {v0, v1, v2, v3}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    invoke-direct {p0, v4}, Lcom/gmail/heagoo/neweditor/EditorActivity;->c(Z)Z

    goto :goto_74

    :cond_b2
    const v1, 0x7f0d0194

    if-ne v0, v1, :cond_74

    new-instance v0, Lcom/gmail/heagoo/common/p;

    new-instance v1, Lcom/gmail/heagoo/neweditor/o;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/neweditor/o;-><init>(Lcom/gmail/heagoo/neweditor/EditorActivity;)V

    iget v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->V:I

    invoke-direct {v0, p0, v1, v2}, Lcom/gmail/heagoo/common/p;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/common/p;->show()V

    goto :goto_74
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 9
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    const v1, 0x7f03007f

    const/16 v6, 0x2f

    const/4 v5, -0x1

    const/4 v4, 0x1

    const/4 v3, 0x0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/Window;->requestFeature(I)Z

    iput-boolean v4, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->l:Z

    iget-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->l:Z

    if-eqz v0, :cond_245

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/neweditor/EditorActivity;->setContentView(I)V

    :goto_1b
    :try_start_1b
    invoke-virtual {p0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "filePath"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->L:Ljava/lang/String;

    const-string v1, "realFilePath"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->M:Ljava/lang/String;

    const-string v1, "syntaxFileName"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->N:Ljava/lang/String;

    const-string v1, "isRootMode"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->O:Z

    const-string v1, "resourceIds"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    const/4 v1, 0x0

    aget v1, v0, v1

    iput v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->U:I

    const/4 v1, 0x1

    aget v1, v0, v1

    iput v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->V:I

    const/4 v1, 0x2

    aget v0, v0, v1

    iput v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->W:I
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_58} :catch_24a

    if-eqz p1, :cond_69

    const-string v0, "modifySaved"

    invoke-virtual {p1, v0, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->c:Z

    iget-boolean v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->c:Z

    if-eqz v0, :cond_69

    invoke-virtual {p0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->d()V

    :cond_69
    new-instance v0, Lcom/gmail/heagoo/neweditor/e;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->L:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->N:Ljava/lang/String;

    invoke-direct {v0, p0, v1, v2}, Lcom/gmail/heagoo/neweditor/e;-><init>(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->P:Lcom/gmail/heagoo/neweditor/e;

    :try_start_79
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->P:Lcom/gmail/heagoo/neweditor/e;

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->L:Ljava/lang/String;

    iget v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->U:I

    invoke-virtual {v0, p0, v1, v2}, Lcom/gmail/heagoo/neweditor/e;->a(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end_82
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_82} :catch_258

    :goto_82
    const v0, 0x7f0d00d1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->M:Ljava/lang/String;

    if-eqz v1, :cond_276

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->M:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-eq v1, v5, :cond_276

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->M:Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :goto_9f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0d018e

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    const v0, 0x7f0d0190

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->s:Landroid/widget/LinearLayout;

    const v0, 0x7f0d00ec

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->t:Landroid/widget/FrameLayout;

    const v0, 0x7f0d0191

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->u:Landroid/widget/EditText;

    const v0, 0x7f0d0192

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/neweditor/ObEditText;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    const v0, 0x7f0d014d

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->v:Landroid/view/View;

    const v0, 0x7f0d018f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/neweditor/ObScrollView;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->w:Lcom/gmail/heagoo/neweditor/ObScrollView;

    const v0, 0x7f0d019a

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ViewAnimator;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->x:Landroid/widget/ViewAnimator;

    const v0, 0x7f0d0197

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SlidingDrawer;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->y:Landroid/widget/SlidingDrawer;

    const v0, 0x7f0d019d

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->z:Landroid/widget/EditText;

    const v0, 0x7f0d019e

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->A:Landroid/widget/EditText;

    const v0, 0x7f0d01a3

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->B:Landroid/widget/ImageButton;

    const v0, 0x7f0d01a4

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->C:Landroid/widget/ImageButton;

    const v0, 0x7f0d0195

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->D:Landroid/widget/ImageView;

    const v0, 0x7f0d01a1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->G:Landroid/widget/ToggleButton;

    const v0, 0x7f0d01a0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->H:Landroid/widget/ToggleButton;

    const v0, 0x7f0d0194

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->E:Landroid/widget/ImageView;

    const v0, 0x7f0d0196

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->F:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->s:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->I:Landroid/widget/LinearLayout;

    const v0, 0x7f0d0199

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->J:Landroid/widget/ImageView;

    const v0, 0x7f0d01a4

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->C:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->w:Lcom/gmail/heagoo/neweditor/ObScrollView;

    iput-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->K:Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    iget-boolean v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->l:Z

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->b(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    const v1, 0xb0091

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->setInputType(I)V

    const/16 v0, 0xc

    iput v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->m:I

    iget v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->m:I

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->a(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->P:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/e;->a()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1ab

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v3, v0, v4}, Lcom/gmail/heagoo/neweditor/EditorActivity;->a(IIZ)V

    :cond_1ab
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->D:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->B:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->C:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->E:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->F:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->E:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->E:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setClickable(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->C:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setEnabled(Z)V

    new-instance v0, Lcom/gmail/heagoo/neweditor/c;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/neweditor/c;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->s:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->t:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->u:Landroid/widget/EditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->setTextColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->u:Landroid/widget/EditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->v:Landroid/view/View;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->a()I

    move-result v0

    const/16 v2, 0x80

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v3

    rsub-int v3, v3, 0xff

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    rsub-int v4, v4, 0xff

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    rsub-int v0, v0, 0xff

    invoke-static {v2, v3, v4, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->a(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->u:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :goto_244
    return-void

    :cond_245
    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/neweditor/EditorActivity;->setContentView(I)V

    goto/16 :goto_1b

    :catch_24a
    move-exception v0

    const-string v0, "failed"

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->finish()V

    goto :goto_244

    :catch_258
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to open "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->L:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_82

    :cond_276
    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->L:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-eq v1, v5, :cond_288

    iget-object v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->L:Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_9f

    :cond_288
    iget-object v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->L:Ljava/lang/String;

    goto/16 :goto_9f
.end method

.method protected onResume()V
    .registers 5

    const/16 v2, 0xc

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->y:Landroid/widget/SlidingDrawer;

    new-instance v1, Lcom/gmail/heagoo/neweditor/h;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/neweditor/h;-><init>(Lcom/gmail/heagoo/neweditor/EditorActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SlidingDrawer;->setOnDrawerOpenListener(Landroid/widget/SlidingDrawer$OnDrawerOpenListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->y:Landroid/widget/SlidingDrawer;

    new-instance v1, Lcom/gmail/heagoo/neweditor/i;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/neweditor/i;-><init>(Lcom/gmail/heagoo/neweditor/EditorActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SlidingDrawer;->setOnDrawerCloseListener(Landroid/widget/SlidingDrawer$OnDrawerCloseListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    new-instance v1, Lcom/gmail/heagoo/neweditor/j;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/neweditor/j;-><init>(Lcom/gmail/heagoo/neweditor/EditorActivity;)V

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->a(Lcom/gmail/heagoo/neweditor/ad;)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->a:Lcom/gmail/heagoo/neweditor/ObEditText;

    new-instance v1, Lcom/gmail/heagoo/neweditor/k;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/neweditor/k;-><init>(Lcom/gmail/heagoo/neweditor/EditorActivity;)V

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->w:Lcom/gmail/heagoo/neweditor/ObScrollView;

    new-instance v1, Lcom/gmail/heagoo/neweditor/l;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/neweditor/l;-><init>(Lcom/gmail/heagoo/neweditor/EditorActivity;)V

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObScrollView;->a(Lcom/gmail/heagoo/neweditor/y;)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->z:Landroid/widget/EditText;

    new-instance v1, Lcom/gmail/heagoo/neweditor/m;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/neweditor/m;-><init>(Lcom/gmail/heagoo/neweditor/EditorActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->A:Landroid/widget/EditText;

    new-instance v1, Lcom/gmail/heagoo/neweditor/n;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/neweditor/n;-><init>(Lcom/gmail/heagoo/neweditor/EditorActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->m:I

    if-eq v0, v2, :cond_54

    iput v2, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->m:I

    invoke-direct {p0, v2}, Lcom/gmail/heagoo/neweditor/EditorActivity;->a(I)V

    :cond_54
    iget-object v0, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->P:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/e;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/gmail/heagoo/neweditor/r;->a(I)I

    move-result v0

    const/4 v1, 0x1

    invoke-direct {p0, v1, v0}, Lcom/gmail/heagoo/neweditor/EditorActivity;->a(ZI)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/gmail/heagoo/neweditor/f;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/neweditor/f;-><init>(Lcom/gmail/heagoo/neweditor/EditorActivity;)V

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "modifySaved"

    iget-boolean v1, p0, Lcom/gmail/heagoo/neweditor/EditorActivity;->c:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method protected onStart()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method
