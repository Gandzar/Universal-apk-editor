.class public Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;
.super Lcom/gmail/heagoo/apkeditor/gy;

.implements Landroid/view/View$OnClickListener;
.implements Lcom/gmail/heagoo/neweditor/ad;

.field private static n:I

.field private static o:I

.field private static p:I

.field private static q:I

.field private A:Landroid/widget/FrameLayout;

.field private B:Landroid/widget/EditText;

.field private C:Landroid/widget/HorizontalScrollView;

.field private D:Landroid/view/View;

.field private E:Lcom/gmail/heagoo/neweditor/ObScrollView;

.field private F:Landroid/widget/ViewAnimator;

.field private G:Landroid/widget/SlidingDrawer;

.field private H:Landroid/widget/EditText;

.field private I:Landroid/widget/EditText;

.field private J:Landroid/widget/ImageButton;

.field private K:Landroid/widget/ImageButton;

.field private L:Landroid/widget/ImageButton;

.field private M:Landroid/widget/ImageButton;

.field private N:Landroid/widget/EditText;

.field private O:Landroid/widget/ImageView;

.field private P:Landroid/widget/ImageView;

.field private Q:Landroid/widget/ImageView;

.field private R:Landroid/widget/ImageView;

.field private S:Landroid/widget/ImageView;

.field private T:Landroid/widget/ToggleButton;

.field private U:Landroid/widget/ToggleButton;

.field private V:Landroid/widget/LinearLayout;

.field private W:Landroid/widget/ImageView;

.field private X:Lcom/gmail/heagoo/apkeditor/io;

.field private Y:Z

.field private Z:I

.field private aa:Z

.field private ab:Z

.field private ac:Landroid/widget/TextView;

.field private ad:Landroid/view/View;

.field private ae:Landroid/view/View;

.field private af:Landroid/view/View;

.field private ag:I

.field private ah:Z

.field private ai:Z

.field k:Lcom/gmail/heagoo/apkeditor/iq;

.field protected l:Lcom/gmail/heagoo/neweditor/ObEditText;

.field public m:I

.field private r:Z

.field private s:Z

.field private t:I

.field private u:I

.field private v:I

.field private w:I

.field private x:Landroid/os/Handler;

.field private y:Lcom/gmail/heagoo/apkeditor/im;

.field private z:Landroid/widget/LinearLayout;

.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x12c

    sput v0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->n:I

    sput v0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->o:I

    const/16 v0, 0x190

    sput v0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->p:I

    const/16 v0, 0x64

    sput v0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->q:I

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    const/4 v0, -0x1

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v1, v2}, Lcom/gmail/heagoo/apkeditor/gy;-><init>(ZZ)V

    iput-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->r:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->s:Z

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->t:I

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->u:I

    const/16 v0, 0x14

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->w:I

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->x:Landroid/os/Handler;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/iq;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/iq;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->k:Lcom/gmail/heagoo/apkeditor/iq;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/im;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/im;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->y:Lcom/gmail/heagoo/apkeditor/im;

    iput-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Y:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->aa:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ab:Z

    iput-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ah:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ai:Z

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;I)I
    .registers 3

    const/4 v0, -0x1

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->u:I

    return v0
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

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;Lcom/gmail/heagoo/common/i;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(Lcom/gmail/heagoo/common/i;)V

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;ZI)V
    .registers 9

    const/16 v4, 0x8

    const/4 v5, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_a

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Z:I

    if-eq p2, v0, :cond_73

    :cond_a
    iput-boolean p1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Y:Z

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->D:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz p1, :cond_74

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingEditorActivity;->e(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_2e

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setVisibility(I)V

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->D:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_2e
    const-string v3, ""

    :goto_30
    if-ge v2, p2, :cond_48

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "9"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_30

    :cond_48
    iput p2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Z:I

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    float-to-int v2, v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    invoke-static {v5, v3, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    :goto_69
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestLayout()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->D:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_73
    return-void

    :cond_74
    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setVisibility(I)V

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->D:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Z:I

    goto :goto_69
.end method

.method private a(Lcom/gmail/heagoo/common/i;)V
    .registers 5

    new-instance v0, Lcom/gmail/heagoo/apkeditor/ey;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/ik;

    invoke-direct {v1, p0, p1}, Lcom/gmail/heagoo/apkeditor/ik;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;Lcom/gmail/heagoo/common/i;)V

    const v2, 0x7f070080

    invoke-direct {v0, p0, v1, v2}, Lcom/gmail/heagoo/apkeditor/ey;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ey;->show()V

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Y:Z

    return v0
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;Z)Z
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->s:Z

    return v0
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;I)I
    .registers 3

    const/4 v0, -0x1

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->t:I

    return v0
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)Landroid/widget/EditText;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;Z)Z
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ah:Z

    return v0
.end method

.method private b(Z)Z
    .registers 7

    const/4 v1, 0x1

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->H:Landroid/widget/EditText;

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
    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->f()Z

    move-result v2

    if-eqz v2, :cond_22

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->requestFocus()Z

    move v0, v1

    goto :goto_14

    :cond_22
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v3}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v3

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v4, v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->setSelection(I)V

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->f()Z

    move-result v4

    if-eqz v4, :cond_40

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->requestFocus()Z

    move v0, v1

    goto :goto_14

    :cond_40
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1, v2, v3}, Lcom/gmail/heagoo/neweditor/ObEditText;->setSelection(II)V

    if-eqz p1, :cond_14

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0700b9

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_14
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;I)I
    .registers 2

    iput p1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ag:I

    return p1
.end method

.method private c(Z)V
    .registers 6

    if-eqz p1, :cond_23

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->z:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->D:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->W:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getWidth()I

    move-result v3

    sub-int/2addr v0, v1

    sub-int/2addr v0, v2

    sub-int/2addr v0, v3

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->setMaxWidth(I)V

    :goto_22
    return-void

    :cond_23
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->z:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->D:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    invoke-virtual {v1}, Landroid/widget/SlidingDrawer;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->setMaxWidth(I)V

    goto :goto_22
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ah:Z

    return v0
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;Z)Z
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ai:Z

    return v0
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->u:I

    return v0
.end method

.method private d(I)V
    .registers 5

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/e;->b()Z

    move-result v0

    if-nez v0, :cond_19

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->e:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->e:I

    new-instance v0, Lcom/gmail/heagoo/apkeditor/ip;

    invoke-direct {v0, p0, v1}, Lcom/gmail/heagoo/apkeditor/ip;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;B)V

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/ip;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_18
    return-void

    :cond_19
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0701cd

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f0700f3

    new-instance v2, Lcom/gmail/heagoo/apkeditor/ii;

    invoke-direct {v2, p0, p1}, Lcom/gmail/heagoo/apkeditor/ii;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;I)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f070188

    new-instance v2, Lcom/gmail/heagoo/apkeditor/ih;

    invoke-direct {v2, p0, p1}, Lcom/gmail/heagoo/apkeditor/ih;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;I)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_18
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;Z)Z
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->b(Z)Z

    move-result v0

    return v0
.end method

.method static synthetic e(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->t:I

    return v0
.end method

.method private e(I)V
    .registers 6

    const/16 v1, 0x28

    const/4 v0, 0x4

    const/4 v3, 0x2

    if-le p1, v1, :cond_1a

    :goto_6
    if-ge v1, v0, :cond_18

    :goto_8
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    int-to-float v2, v0

    invoke-virtual {v1, v3, v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->setTextSize(IF)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    int-to-float v0, v0

    invoke-virtual {v1, v3, v0}, Landroid/widget/EditText;->setTextSize(IF)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Z:I

    return-void

    :cond_18
    move v0, v1

    goto :goto_8

    :cond_1a
    move v1, p1

    goto :goto_6
.end method

.method private f()Z
    .registers 5

    const/4 v1, 0x0

    const/16 v0, 0x8

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->T:Landroid/widget/ToggleButton;

    invoke-virtual {v2}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_d

    const/16 v0, 0xa

    :cond_d
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->U:Landroid/widget/ToggleButton;

    if-eqz v2, :cond_1b

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->U:Landroid/widget/ToggleButton;

    invoke-virtual {v2}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v2

    if-nez v2, :cond_1b

    or-int/lit8 v0, v0, 0x10

    :cond_1b
    :try_start_1b
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->H:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/e;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->find(I)Z

    move-result v2

    if-eqz v2, :cond_4e

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v3

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    invoke-virtual {v2, v3, v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->setSelection(II)V

    const/4 v0, 0x1

    :goto_4d
    return v0

    :cond_4e
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->setSelection(I)V
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_59} :catch_5b

    move v0, v1

    goto :goto_4d

    :catch_5b
    move-exception v0

    move v0, v1

    goto :goto_4d
.end method

.method static synthetic f(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->s:Z

    return v0
.end method

.method static synthetic g(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->w:I

    return v0
.end method

.method private g()V
    .registers 5

    const/4 v3, 0x0

    :try_start_1
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v1

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-eq v0, v1, :cond_66

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->H:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->T:Landroid/widget/ToggleButton;

    invoke-virtual {v2}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_60

    const/16 v2, 0xa

    invoke-static {v0, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    :goto_49
    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_66

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->K:Landroid/widget/ImageButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->L:Landroid/widget/ImageButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    :goto_5f
    return-void

    :cond_60
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_63} :catch_65

    move-result-object v0

    goto :goto_49

    :catch_65
    move-exception v0

    :cond_66
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->K:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setEnabled(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->L:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setEnabled(Z)V

    goto :goto_5f
.end method

.method public static g(Ljava/lang/String;)Z
    .registers 4

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x2

    if-le v1, v2, :cond_19

    array-length v1, v0

    add-int/lit8 v1, v1, -0x2

    aget-object v0, v0, v1

    const-string v1, "values"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x1

    :goto_18
    return v0

    :cond_19
    const/4 v0, 0x0

    goto :goto_18
.end method

.method static synthetic h(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ac:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic i(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->af:Landroid/view/View;

    return-object v0
.end method

.method static synthetic j(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ae:Landroid/view/View;

    return-object v0
.end method

.method static synthetic k(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ad:Landroid/view/View;

    return-object v0
.end method

.method static synthetic l(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)Lcom/gmail/heagoo/apkeditor/io;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->X:Lcom/gmail/heagoo/apkeditor/io;

    return-object v0
.end method

.method static synthetic m(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method static synthetic n(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V
    .registers 5

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->V:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    invoke-virtual {v1}, Landroid/widget/SlidingDrawer;->getWidth()I

    move-result v1

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->V:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestLayout()V

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->f:Z

    if-eqz v0, :cond_24

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->c(Z)V

    invoke-virtual {p0, v3}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(Z)V

    :cond_24
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->W:Landroid/widget/ImageView;

    const v1, 0x7f0200a4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method static synthetic o(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V
    .registers 4

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/SlidingDrawer;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->V:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->V:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestLayout()V

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->f:Z

    if-eqz v0, :cond_24

    invoke-direct {p0, v2}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->c(Z)V

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(Z)V

    :cond_24
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->W:Landroid/widget/ImageView;

    const v1, 0x7f0200a3

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->F:Landroid/widget/ViewAnimator;

    invoke-virtual {v0, v2}, Landroid/widget/ViewAnimator;->setDisplayedChild(I)V

    return-void
.end method

.method static synthetic p(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)Landroid/widget/SlidingDrawer;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    return-object v0
.end method

.method static synthetic q(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->g()V

    return-void
.end method

.method static synthetic r(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V
    .registers 4

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_12

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_12
    return-void
.end method

.method public final a(II)V
    .registers 13

    const/4 v1, 0x0

    const/4 v0, 0x1

    iget v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->i:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_7a

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    if-gtz p1, :cond_1a

    move p1, v0

    :cond_1a
    array-length v2, v5

    if-gt p2, v2, :cond_31

    :goto_1d
    if-gt p1, p2, :cond_6f

    move v2, v0

    move v4, v1

    :goto_21
    if-ge v2, p1, :cond_33

    add-int/lit8 v3, v2, -0x1

    aget-object v3, v5, v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v4, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    :cond_31
    array-length p2, v5

    goto :goto_1d

    :cond_33
    move v2, p1

    move v3, v4

    :goto_35
    if-gt v2, p2, :cond_45

    add-int/lit8 v6, v2, -0x1

    aget-object v6, v5, v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    add-int/2addr v3, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    :cond_45
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    const-string v5, ""

    invoke-interface {v2, v4, v3, v5}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    sub-int v2, p2, p1

    add-int/lit8 v2, v2, 0x1

    const v3, 0x7f070218

    invoke-virtual {p0, v3}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v1

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :goto_6e
    move v1, v0

    :cond_6f
    if-eqz v1, :cond_79

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/neweditor/e;->a(Z)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->d()V

    :cond_79
    return-void

    :cond_7a
    iget v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->i:I

    const/4 v3, 0x5

    if-ne v2, v3, :cond_6f

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    if-gtz p1, :cond_92

    move p1, v0

    :cond_92
    array-length v2, v5

    if-gt p2, v2, :cond_ae

    :goto_95
    if-gt p1, p2, :cond_6f

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move v2, v0

    move v4, v1

    :goto_9e
    if-ge v2, p1, :cond_b0

    add-int/lit8 v3, v2, -0x1

    aget-object v3, v5, v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v4, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_9e

    :cond_ae
    array-length p2, v5

    goto :goto_95

    :cond_b0
    move v2, p1

    move v3, v4

    :goto_b2
    if-gt v2, p2, :cond_c2

    add-int/lit8 v7, v2, -0x1

    aget-object v7, v5, v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    add-int/2addr v3, v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_b2

    :cond_c2
    const-string v2, "#"

    invoke-static {v5, p1, p2, v2}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a([Ljava/lang/String;IILjava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_f9

    move v2, p1

    :goto_cb
    if-gt v2, p2, :cond_110

    add-int/lit8 v8, v2, -0x1

    aget-object v8, v5, v8

    const/16 v9, 0x23

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-lez v8, :cond_e4

    add-int/lit8 v9, v2, -0x1

    aget-object v9, v5, v9

    invoke-virtual {v9, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_e4
    add-int/lit8 v9, v2, -0x1

    aget-object v9, v5, v9

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v9, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_cb

    :cond_f9
    move v2, p1

    :goto_fa
    if-gt v2, p2, :cond_110

    const-string v8, "#"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v2, -0x1

    aget-object v8, v5, v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_fa

    :cond_110
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v4, v3, v5}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    sub-int v2, p2, p1

    add-int/lit8 v3, v2, 0x1

    if-eqz v7, :cond_13f

    const v2, 0x7f070219

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    :goto_12a
    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v1

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto/16 :goto_6e

    :cond_13f
    const v2, 0x7f070217

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_12a
.end method

.method protected final a(IIZ)V
    .registers 8

    const/4 v1, -0x1

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->r:Z

    if-eqz v0, :cond_2e

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->u:I

    if-eq v0, v1, :cond_d

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->u:I

    if-ge p1, v0, :cond_f

    :cond_d
    iput p1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->u:I

    :cond_f
    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->t:I

    if-eq v0, v1, :cond_17

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->t:I

    if-le p2, v0, :cond_19

    :cond_17
    iput p2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->t:I

    :cond_19
    iput-boolean p3, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->s:Z

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->x:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->y:Lcom/gmail/heagoo/apkeditor/im;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p3, :cond_2f

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->x:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->y:Lcom/gmail/heagoo/apkeditor/im;

    sget v2, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->p:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2e
    :goto_2e
    return-void

    :cond_2f
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->x:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->y:Lcom/gmail/heagoo/apkeditor/im;

    sget v2, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->q:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2e
.end method

.method protected final a(Z)V
    .registers 8

    const/4 v2, 0x0

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ag:I

    if-lez v0, :cond_52

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ag:I

    array-length v1, v4

    if-le v0, v1, :cond_2d

    array-length v0, v4

    :goto_1b
    move v1, v2

    move v3, v2

    :goto_1d
    add-int/lit8 v5, v0, -0x1

    if-ge v1, v5, :cond_30

    aget-object v5, v4, v1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    add-int/2addr v3, v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    :cond_2d
    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ag:I

    goto :goto_1b

    :cond_30
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0, v3}, Lcom/gmail/heagoo/neweditor/ObEditText;->setSelection(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->requestFocus()Z

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_4f

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_4f
    const/4 v0, -0x1

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ag:I

    :cond_52
    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Y:Z

    if-eqz v0, :cond_74

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->x:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->k:Lcom/gmail/heagoo/apkeditor/iq;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_6a

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->x:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->k:Lcom/gmail/heagoo/apkeditor/iq;

    sget v2, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->o:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_69
    return-void

    :cond_6a
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->x:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->k:Lcom/gmail/heagoo/apkeditor/iq;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_69

    :cond_74
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->C:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_97

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->m:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getLineCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eq v0, v1, :cond_97

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->C:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->requestLayout()V

    :cond_97
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->getLineCount()I

    move-result v0

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->m:I

    goto :goto_69
.end method

.method public final b(I)V
    .registers 6

    const/4 v0, 0x0

    if-lez p1, :cond_39

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v1, v2

    if-le p1, v1, :cond_17

    array-length p1, v2

    :cond_17
    move v1, v0

    :goto_18
    add-int/lit8 v3, p1, -0x1

    if-ge v0, v3, :cond_28

    aget-object v3, v2, v0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    :cond_28
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->N:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->setSelection(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->requestFocus()Z

    :cond_39
    return-void
.end method

.method public final b(II)V
    .registers 5

    if-ne p1, p2, :cond_14

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Q:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(Landroid/widget/ImageView;Z)V

    :goto_8
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    invoke-virtual {v0}, Landroid/widget/SlidingDrawer;->isOpened()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->g()V

    :cond_13
    return-void

    :cond_14
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Q:Landroid/widget/ImageView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(Landroid/widget/ImageView;Z)V

    goto :goto_8
.end method

.method protected final c(I)V
    .registers 6

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    if-eqz v0, :cond_34

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v3}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v3

    invoke-interface {v1, v2, v3, v0}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->requestFocus()Z

    :cond_34
    return-void
.end method

.method protected final declared-synchronized d()V
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->j:Lcom/gmail/heagoo/neweditor/e;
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

    iget-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ab:Z

    if-eq v1, v0, :cond_5

    if-eqz v0, :cond_22

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->P:Landroid/widget/ImageView;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(Landroid/widget/ImageView;Z)V

    :goto_17
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->P:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->invalidate()V

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ab:Z
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_1f

    goto :goto_5

    :catchall_1f
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_22
    :try_start_22
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->P:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(Landroid/widget/ImageView;Z)V
    :try_end_28
    .catchall {:try_start_22 .. :try_end_28} :catchall_1f

    goto :goto_17
.end method

.method protected final declared-synchronized e()V
    .registers 1

    monitor-enter p0

    monitor-exit p0

    return-void
.end method

.method public onBackPressed()V
    .registers 4

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/e;->b()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->finish()V

    :goto_f
    return-void

    :cond_10
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0701cd

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f0700f3

    new-instance v2, Lcom/gmail/heagoo/apkeditor/ia;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/apkeditor/ia;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f070188

    new-instance v2, Lcom/gmail/heagoo/apkeditor/hz;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/apkeditor/hz;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_f
.end method

.method public onClick(Landroid/view/View;)V
    .registers 10

    const/16 v0, 0x8

    const/4 v4, 0x1

    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    const v3, 0x7f0d00eb

    if-ne v2, v3, :cond_11

    invoke-direct {p0, v4}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->d(I)V

    :cond_10
    :goto_10
    return-void

    :cond_11
    const v3, 0x7f0d00e9

    if-ne v2, v3, :cond_1b

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->d(I)V

    goto :goto_10

    :cond_1b
    const v3, 0x7f0d01ae

    if-ne v2, v3, :cond_24

    invoke-virtual {p0, p1}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(Landroid/view/View;)V

    goto :goto_10

    :cond_24
    const v3, 0x7f0d0195

    if-ne v2, v3, :cond_ac

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    invoke-virtual {v2}, Landroid/widget/SlidingDrawer;->getVisibility()I

    move-result v2

    if-ne v2, v0, :cond_7e

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    invoke-virtual {v0}, Landroid/widget/SlidingDrawer;->animateOpen()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    invoke-virtual {v0, v1}, Landroid/widget/SlidingDrawer;->setVisibility(I)V

    :goto_3b
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v1

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-ge v0, v1, :cond_8e

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Landroid/text/Editable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_78

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->H:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_78
    :goto_78
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->H:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    goto :goto_10

    :cond_7e
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    invoke-virtual {v1}, Landroid/widget/SlidingDrawer;->close()V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    invoke-virtual {v1, v0}, Landroid/widget/SlidingDrawer;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->requestFocus()Z

    goto :goto_3b

    :cond_8e
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a:Ljava/lang/String;

    if-eqz v0, :cond_78

    const-string v0, ""

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->H:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_78

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->H:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_78

    :cond_ac
    const v3, 0x7f0d01a3

    if-ne v2, v3, :cond_b6

    invoke-direct {p0, v4}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->b(Z)Z

    goto/16 :goto_10

    :cond_b6
    const v3, 0x7f0d01a4

    if-ne v2, v3, :cond_db

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->getEditableText()Landroid/text/Editable;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v1

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->I:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-interface {v0, v1, v2, v3}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    invoke-direct {p0, v4}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->b(Z)Z

    goto/16 :goto_10

    :cond_db
    const v3, 0x7f0d01b0

    if-ne v2, v3, :cond_1ab

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->T:Landroid/widget/ToggleButton;

    invoke-virtual {v2}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_ea

    const/16 v0, 0xa

    :cond_ea
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->U:Landroid/widget/ToggleButton;

    if-eqz v2, :cond_f8

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->U:Landroid/widget/ToggleButton;

    invoke-virtual {v2}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v2

    if-nez v2, :cond_f8

    or-int/lit8 v0, v0, 0x10

    :cond_f8
    :try_start_f8
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->H:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/e;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move v0, v1

    :goto_116
    invoke-virtual {v2, v0}, Ljava/util/regex/Matcher;->find(I)Z

    move-result v0

    if-eqz v0, :cond_131

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->start()I

    move-result v4

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    new-instance v5, Lcom/gmail/heagoo/apkeditor/il;

    const/4 v6, 0x0

    invoke-direct {v5, v4, v0, v6}, Lcom/gmail/heagoo/apkeditor/il;-><init>(IIB)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_116

    :catch_12e
    move-exception v0

    goto/16 :goto_10

    :cond_131
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_196

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->I:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    move v2, v1

    :goto_142
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_16f

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/apkeditor/il;

    iget-object v5, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v5}, Lcom/gmail/heagoo/neweditor/ObEditText;->getEditableText()Landroid/text/Editable;

    move-result-object v5

    iget v6, v0, Lcom/gmail/heagoo/apkeditor/il;->a:I

    add-int/2addr v6, v1

    iget v7, v0, Lcom/gmail/heagoo/apkeditor/il;->b:I

    add-int/2addr v7, v1

    invoke-interface {v5, v6, v7, v4}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    iget v6, v0, Lcom/gmail/heagoo/apkeditor/il;->b:I

    iget v0, v0, Lcom/gmail/heagoo/apkeditor/il;->a:I

    sub-int v0, v6, v0

    sub-int v0, v5, v0

    add-int/2addr v0, v1

    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move v1, v0

    goto :goto_142

    :cond_16f
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0700ed

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_10

    :cond_196
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0700b9

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_1a9
    .catch Ljava/lang/Exception; {:try_start_f8 .. :try_end_1a9} :catch_12e

    goto/16 :goto_10

    :cond_1ab
    const v0, 0x7f0d01b2

    if-ne v2, v0, :cond_1eb

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->N:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1de

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v1

    const-string v2, "\n"

    invoke-interface {v0, v1, v2}, Landroid/text/Editable;->insert(ILjava/lang/CharSequence;)Landroid/text/Editable;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->requestFocus()Z

    goto/16 :goto_10

    :cond_1de
    :try_start_1de
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_1e5
    .catch Ljava/lang/Exception; {:try_start_1de .. :try_end_1e5} :catch_28b

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->b(I)V

    goto/16 :goto_10

    :cond_1eb
    const v0, 0x7f0d0194

    if-ne v2, v0, :cond_1f6

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(Lcom/gmail/heagoo/common/i;)V

    goto/16 :goto_10

    :cond_1f6
    const v0, 0x7f0d01ac

    if-ne v2, v0, :cond_24e

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v0

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v3}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    invoke-static {p0, v0}, Lcom/gmail/heagoo/a/c/a;->c(Landroid/content/Context;Ljava/lang/String;)V

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_236

    const v0, 0x7f070224

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_10

    :cond_236
    const v2, 0x7f07005c

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    aput-object v0, v3, v1

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_10

    :cond_24e
    const v0, 0x7f0d01ad

    if-ne v2, v0, :cond_281

    invoke-static {p0}, Lcom/gmail/heagoo/a/c/a;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_265

    const v0, 0x7f0701f7

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_10

    :cond_265
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionStart()I

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v3}, Lcom/gmail/heagoo/neweditor/ObEditText;->getSelectionEnd()I

    move-result v3

    invoke-interface {v1, v2, v3, v0}, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;)Landroid/text/Editable;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/ObEditText;->requestFocus()Z

    goto/16 :goto_10

    :cond_281
    const v0, 0x7f0d00ea

    if-ne v2, v0, :cond_10

    invoke-virtual {p0, p1}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->b(Landroid/view/View;)V

    goto/16 :goto_10

    :catch_28b
    move-exception v0

    goto/16 :goto_10
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 8
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    invoke-static {p0}, Lcom/rizal/via/RizalDialog;->rizalvia(Landroid/content/Context;)V

    const/4 v5, 0x0

    invoke-super {p0, p1}, Lcom/gmail/heagoo/apkeditor/gy;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0d00d1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ac:Landroid/widget/TextView;

    const v0, 0x7f0d00e9

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ad:Landroid/view/View;

    const v0, 0x7f0d00eb

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ae:Landroid/view/View;

    const v0, 0x7f0d00ea

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->af:Landroid/view/View;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ad:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ae:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->af:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0190

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->z:Landroid/widget/LinearLayout;

    const v0, 0x7f0d00ec

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->A:Landroid/widget/FrameLayout;

    const v0, 0x7f0d0191

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    new-array v1, v5, [Landroid/text/InputFilter;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    const v0, 0x7f0d0192

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/neweditor/ObEditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    new-array v1, v5, [Landroid/text/InputFilter;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->setFilters([Landroid/text/InputFilter;)V

    const v0, 0x7f0d014d

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->D:Landroid/view/View;

    const v0, 0x7f0d018f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/neweditor/ObScrollView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->E:Lcom/gmail/heagoo/neweditor/ObScrollView;

    const v0, 0x7f0d01af

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->C:Landroid/widget/HorizontalScrollView;

    const v0, 0x7f0d019a

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ViewAnimator;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->F:Landroid/widget/ViewAnimator;

    const v0, 0x7f0d0197

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SlidingDrawer;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    const v0, 0x7f0d019d

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->H:Landroid/widget/EditText;

    const v0, 0x7f0d019e

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->I:Landroid/widget/EditText;

    const v0, 0x7f0d01a3

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->J:Landroid/widget/ImageButton;

    const v0, 0x7f0d01a4

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->K:Landroid/widget/ImageButton;

    const v0, 0x7f0d01b0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->L:Landroid/widget/ImageButton;

    const v0, 0x7f0d0195

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->O:Landroid/widget/ImageView;

    const v0, 0x7f0d01a1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->T:Landroid/widget/ToggleButton;

    const v0, 0x7f0d01a0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->U:Landroid/widget/ToggleButton;

    const v0, 0x7f0d0194

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->P:Landroid/widget/ImageView;

    const v0, 0x7f0d01ac

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Q:Landroid/widget/ImageView;

    const v0, 0x7f0d01ad

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->R:Landroid/widget/ImageView;

    const v0, 0x7f0d01ae

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->S:Landroid/widget/ImageView;

    const v0, 0x7f0d01b2

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->M:Landroid/widget/ImageButton;

    const v0, 0x7f0d01b1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->N:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->z:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->V:Landroid/widget/LinearLayout;

    const v0, 0x7f0d0199

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->W:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Q:Landroid/widget/ImageView;

    invoke-static {v0, v5}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(Landroid/widget/ImageView;Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    iget-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->f:Z

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->b(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    const v1, 0xb0001

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->setInputType(I)V

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingEditorActivity;->b(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->v:I

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->v:I

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->e(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->O:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->J:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->K:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->L:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->P:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->M:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->Q:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->R:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->S:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->P:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->P:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setClickable(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->K:Landroid/widget/ImageButton;

    invoke-virtual {v0, v5}, Landroid/widget/ImageButton;->setEnabled(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->L:Landroid/widget/ImageButton;

    invoke-virtual {v0, v5}, Landroid/widget/ImageButton;->setEnabled(Z)V

    new-instance v0, Lcom/gmail/heagoo/neweditor/c;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/neweditor/c;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->z:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->A:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/gmail/heagoo/neweditor/ObEditText;->setTextColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->D:Landroid/view/View;

    invoke-virtual {v0}, Lcom/gmail/heagoo/neweditor/c;->b()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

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

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/hy;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/hy;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SlidingDrawer;->setOnDrawerOpenListener(Landroid/widget/SlidingDrawer$OnDrawerOpenListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->G:Landroid/widget/SlidingDrawer;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/ic;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/ic;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SlidingDrawer;->setOnDrawerCloseListener(Landroid/widget/SlidingDrawer$OnDrawerCloseListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-virtual {v0, p0}, Lcom/gmail/heagoo/neweditor/ObEditText;->a(Lcom/gmail/heagoo/neweditor/ad;)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/io;

    invoke-direct {v0, p0, v5}, Lcom/gmail/heagoo/apkeditor/io;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;B)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->X:Lcom/gmail/heagoo/apkeditor/io;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->X:Lcom/gmail/heagoo/apkeditor/io;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->E:Lcom/gmail/heagoo/neweditor/ObScrollView;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/id;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/id;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObScrollView;->a(Lcom/gmail/heagoo/neweditor/y;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->H:Landroid/widget/EditText;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/ie;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/ie;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->I:Landroid/widget/EditText;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/if;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/if;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/ig;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/ig;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;)V

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/neweditor/ObEditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->l:Lcom/gmail/heagoo/neweditor/ObEditText;

    invoke-super {p0, v0}, Lcom/gmail/heagoo/apkeditor/gy;->a(Lcom/gmail/heagoo/neweditor/s;)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/ip;

    invoke-direct {v0, p0, v5}, Lcom/gmail/heagoo/apkeditor/ip;-><init>(Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;B)V

    new-array v1, v5, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/ip;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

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
    .registers 6

    const/16 v4, 0x8

    const/4 v3, -0x1

    const/4 v2, 0x0

    invoke-super {p0}, Lcom/gmail/heagoo/apkeditor/gy;->onResume()V

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingEditorActivity;->b(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->v:I

    if-eq v1, v0, :cond_1e

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->v:I

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->e(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(Z)V

    invoke-virtual {p0, v3, v3, v2}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(IIZ)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->d()V

    :cond_1e
    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingEditorActivity;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->D:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->ai:Z

    if-eqz v0, :cond_35

    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a(Z)V

    :cond_35
    :goto_35
    return-void

    :cond_36
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->B:Landroid/widget/EditText;

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->D:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_35
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Lcom/gmail/heagoo/apkeditor/gy;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "curFileIndex"

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->e:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "modifySaved"

    iget-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->g:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->j:Lcom/gmail/heagoo/neweditor/e;

    if-eqz v0, :cond_52

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->j:Lcom/gmail/heagoo/neweditor/e;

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

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a()Ljava/lang/String;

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
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->j:Lcom/gmail/heagoo/neweditor/e;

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

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TextEditNormalActivity;->a()Ljava/lang/String;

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
