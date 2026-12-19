.class public Lcom/gmail/heagoo/pngeditor/PngEditActivity;
.super Landroid/support/v7/app/AppCompatActivity;

.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Lcom/c/a/i;

.field private a:I

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Landroid/widget/TextView;

.field private e:Landroid/view/View;

.field private f:Landroid/view/View;

.field private g:Lcom/c/a/f;

.field private h:Landroid/view/View;

.field private i:Landroid/view/View;

.field private j:Landroid/view/View;

.field private k:Landroid/view/View;

.field private l:Landroid/widget/TextView;

.field private m:Landroid/widget/SeekBar;

.field private n:Landroid/widget/TextView;

.field private o:Landroid/widget/SeekBar;

.field private p:Landroid/widget/TextView;

.field private q:Landroid/widget/TextView;

.field private r:Landroid/graphics/Bitmap;

.field private s:Landroid/graphics/Bitmap;

.field private t:Z

.field private u:Lcom/gmail/heagoo/pngeditor/a;

.field private v:Landroid/widget/PopupWindow;

.field private w:Landroid/widget/PopupWindow;

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->a:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->t:Z

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/pngeditor/PngEditActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->r:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic a(Lcom/gmail/heagoo/pngeditor/PngEditActivity;Lcom/c/a/f;)Lcom/c/a/f;
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->g:Lcom/c/a/f;

    return-object p1
.end method

.method private a()V
    .registers 4

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    if-nez v0, :cond_5

    :goto_4
    return-void

    :cond_5
    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    invoke-interface {v0}, Lcom/gmail/heagoo/pngeditor/a;->a()Z

    move-result v0

    if-eqz v0, :cond_31

    new-instance v0, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f070254

    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x1040013

    new-instance v2, Lcom/gmail/heagoo/pngeditor/d;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/pngeditor/d;-><init>(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x1040009

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    goto :goto_4

    :cond_31
    invoke-direct {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->c()V

    goto :goto_4
.end method

.method private a(I)V
    .registers 8

    const/4 v5, 0x0

    const v0, 0x7f0300db

    invoke-static {p0, v0, v5}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v0, 0x7f0d020c

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    const v1, 0x7f0d020d

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iget-object v3, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->p:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->q:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    packed-switch p1, :pswitch_data_5e

    :goto_2f
    new-instance v3, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v4, 0x7f070258

    invoke-virtual {v3, v4}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v2

    const v3, 0x104000a

    new-instance v4, Lcom/gmail/heagoo/pngeditor/g;

    invoke-direct {v4, p0, v0, v1}, Lcom/gmail/heagoo/pngeditor/g;-><init>(Lcom/gmail/heagoo/pngeditor/PngEditActivity;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v2, v3, v4}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    invoke-virtual {v0, v1, v5}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    return-void

    :pswitch_55
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    goto :goto_2f

    :pswitch_59
    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    goto :goto_2f

    nop

    :pswitch_data_5e
    .packed-switch 0x0
        :pswitch_55
        :pswitch_59
    .end packed-switch
.end method

.method private static a(Landroid/view/View;IIII)V
    .registers 7

    const/4 v1, 0x0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {v0, p1, v1, v1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_15
    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->b()V

    return-void
.end method

.method private a(Lcom/gmail/heagoo/pngeditor/a;Landroid/view/View;)V
    .registers 6

    const/4 v2, 0x4

    const/4 v1, 0x0

    iput-object p1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->h:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->f:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->e:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->p:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->r:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->q:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->r:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic b(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)Landroid/graphics/Bitmap;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->r:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private b()V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->r:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/gmail/heagoo/common/l;->a(Landroid/graphics/Bitmap;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    const v0, 0x7f070257

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_15
    return-void

    :cond_16
    const v0, 0x7f070255

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_15
.end method

.method static synthetic c(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)Lcom/c/a/f;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->g:Lcom/c/a/f;

    return-object v0
.end method

.method private c()V
    .registers 4

    const/4 v2, 0x0

    const/4 v1, 0x4

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->i:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->j:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->k:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->h:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->f:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->e:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic d(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->c()V

    return-void
.end method

.method static synthetic e(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)Landroid/widget/PopupWindow;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->v:Landroid/widget/PopupWindow;

    return-object v0
.end method

.method static synthetic f(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)Landroid/widget/PopupWindow;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->w:Landroid/widget/PopupWindow;

    return-object v0
.end method

.method static synthetic g(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->p:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic h(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->q:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic i(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final a(F)V
    .registers 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "DefaultLocale"
        }
    .end annotation

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->d:Landroid/widget/TextView;

    const-string v1, "%d%%"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v4, p1

    float-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onBackPressed()V
    .registers 4

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->h:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    :goto_9
    if-eqz v0, :cond_11

    invoke-direct {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->a()V

    :goto_e
    return-void

    :cond_f
    const/4 v0, 0x0

    goto :goto_9

    :cond_11
    iget-boolean v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->t:Z

    if-eqz v0, :cond_44

    new-instance v0, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f070256

    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f0700f3

    new-instance v2, Lcom/gmail/heagoo/pngeditor/c;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/pngeditor/c;-><init>(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f070251

    new-instance v2, Lcom/gmail/heagoo/pngeditor/b;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/pngeditor/b;-><init>(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    goto :goto_e

    :cond_44
    invoke-virtual {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->finish()V

    goto :goto_e
.end method

.method public onClick(Landroid/view/View;)V
    .registers 9

    const v5, 0x7f0d01f2

    const v4, 0x7f07025b

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, v5, :cond_19

    new-instance v0, Lcom/gmail/heagoo/pngeditor/a/a;

    invoke-direct {v0}, Lcom/gmail/heagoo/pngeditor/a/a;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->i:Landroid/view/View;

    invoke-direct {p0, v0, v1}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->a(Lcom/gmail/heagoo/pngeditor/a;Landroid/view/View;)V

    :cond_18
    :goto_18
    return-void

    :cond_19
    const v3, 0x7f0d01fa

    if-ne v0, v3, :cond_49

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->m:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    const-string v2, "tolerance"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Lcom/gmail/heagoo/pngeditor/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->r:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1}, Lcom/gmail/heagoo/pngeditor/a;->a(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->s:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->g:Lcom/c/a/f;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->s:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->g:Lcom/c/a/f;

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->s:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Lcom/c/a/f;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_18

    :cond_49
    const v3, 0x7f0d0128

    if-ne v0, v3, :cond_68

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    invoke-interface {v0}, Lcom/gmail/heagoo/pngeditor/a;->a()Z

    move-result v0

    if-eqz v0, :cond_60

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->s:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->r:Landroid/graphics/Bitmap;

    iput-boolean v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->t:Z

    invoke-direct {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->c()V

    goto :goto_18

    :cond_60
    invoke-static {p0, v4, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_18

    :cond_68
    const v3, 0x7f0d00d0

    if-ne v0, v3, :cond_7d

    iget-boolean v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->t:Z

    if-eqz v0, :cond_75

    invoke-direct {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->b()V

    goto :goto_18

    :cond_75
    invoke-static {p0, v4, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_18

    :cond_7d
    const v3, 0x7f0d0127

    if-ne v0, v3, :cond_86

    invoke-direct {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->a()V

    goto :goto_18

    :cond_86
    const v3, 0x7f0d01f4

    if-ne v0, v3, :cond_96

    new-instance v0, Lcom/gmail/heagoo/pngeditor/a/b;

    invoke-direct {v0}, Lcom/gmail/heagoo/pngeditor/a/b;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->j:Landroid/view/View;

    invoke-direct {p0, v0, v1}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->a(Lcom/gmail/heagoo/pngeditor/a;Landroid/view/View;)V

    goto :goto_18

    :cond_96
    const v3, 0x7f0d0204

    if-ne v0, v3, :cond_10d

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->p:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->q:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    const v0, 0x7f0d0203

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    :try_start_bc
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I
    :try_end_c3
    .catch Ljava/lang/Exception; {:try_start_bc .. :try_end_c3} :catch_1d1

    move-result v3

    :try_start_c4
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I
    :try_end_cb
    .catch Ljava/lang/Exception; {:try_start_c4 .. :try_end_cb} :catch_1ce

    move-result v4

    iget-object v5, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    const-string v6, "width"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v5, v6, v3}, Lcom/gmail/heagoo/pngeditor/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    const-string v5, "height"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v5, v4}, Lcom/gmail/heagoo/pngeditor/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    const-string v4, "zooming"

    if-nez v0, :cond_10b

    move v0, v1

    :goto_e9
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v3, v4, v0}, Lcom/gmail/heagoo/pngeditor/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->r:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1}, Lcom/gmail/heagoo/pngeditor/a;->a(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->s:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->g:Lcom/c/a/f;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->s:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->g:Lcom/c/a/f;

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->s:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Lcom/c/a/f;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_18

    :cond_10b
    move v0, v2

    goto :goto_e9

    :cond_10d
    const v3, 0x7f0d01f5

    if-ne v0, v3, :cond_11e

    new-instance v0, Lcom/gmail/heagoo/pngeditor/a/c;

    invoke-direct {v0}, Lcom/gmail/heagoo/pngeditor/a/c;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->k:Landroid/view/View;

    invoke-direct {p0, v0, v1}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->a(Lcom/gmail/heagoo/pngeditor/a;Landroid/view/View;)V

    goto/16 :goto_18

    :cond_11e
    const v3, 0x7f0d0208

    if-ne v0, v3, :cond_158

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->o:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    mul-int/lit16 v0, v0, 0xff

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->o:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getMax()I

    move-result v1

    div-int/2addr v0, v1

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    const-string v2, "transparency"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Lcom/gmail/heagoo/pngeditor/a;->a(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->u:Lcom/gmail/heagoo/pngeditor/a;

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->r:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1}, Lcom/gmail/heagoo/pngeditor/a;->a(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->s:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->g:Lcom/c/a/f;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->s:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->g:Lcom/c/a/f;

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->s:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Lcom/c/a/f;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_18

    :cond_158
    const v3, 0x7f0d01fd

    if-ne v0, v3, :cond_162

    invoke-direct {p0, v2}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->a(I)V

    goto/16 :goto_18

    :cond_162
    const v2, 0x7f0d0200

    if-ne v0, v2, :cond_16c

    invoke-direct {p0, v1}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->a(I)V

    goto/16 :goto_18

    :cond_16c
    const v2, 0x7f0d01ee

    if-ne v0, v2, :cond_18

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->v:Landroid/widget/PopupWindow;

    if-nez v0, :cond_1bd

    const v0, 0x7f0300dd

    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcom/gmail/heagoo/pngeditor/e;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/pngeditor/e;-><init>(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)V

    const v3, 0x7f0d020f

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f0d0210

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f0d0211

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f0d0212

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, v5}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    new-instance v3, Landroid/widget/PopupWindow;

    invoke-static {p0}, Lcom/gmail/heagoo/common/f;->a(Landroid/app/Activity;)I

    move-result v4

    invoke-direct {v3, v0, v4, v2}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    iput-object v3, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->v:Landroid/widget/PopupWindow;

    :cond_1bd
    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->v:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->v:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->v:Landroid/widget/PopupWindow;

    invoke-virtual {v0, p1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;)V

    goto/16 :goto_18

    :catch_1ce
    move-exception v0

    goto/16 :goto_18

    :catch_1d1
    move-exception v0

    goto/16 :goto_18
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8

    const v5, 0x7f0d00d0

    const/4 v4, 0x1

    const/4 v3, 0x0

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->md(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0300d9

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->setContentView(I)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "filePath"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->b:Ljava/lang/String;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->b:Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->c:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0300d8

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->getSupportActionBar()Landroid/support/v7/app/ActionBar;

    move-result-object v1

    if-eqz v1, :cond_5e

    invoke-virtual {v1, v4}, Landroid/support/v7/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    invoke-virtual {v1, v3}, Landroid/support/v7/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    invoke-virtual {v1, v4}, Landroid/support/v7/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    invoke-virtual {v1, v0}, Landroid/support/v7/app/ActionBar;->setCustomView(Landroid/view/View;)V

    :cond_5e
    const v0, 0x7f0d01ee

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->d:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->d:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->d:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v1

    or-int/lit8 v1, v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPaintFlags(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->d:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, v5}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    const v0, 0x7f0d01eb

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->e:Landroid/view/View;

    const v0, 0x7f0d01ec

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->f:Landroid/view/View;

    invoke-virtual {p0, v5}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0128

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0127

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d01f1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->h:Landroid/view/View;

    const v0, 0x7f0d01f6

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->i:Landroid/view/View;

    const v0, 0x7f0d01fb

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->j:Landroid/view/View;

    const v0, 0x7f0d0205

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->k:Landroid/view/View;

    const v0, 0x7f0d01f9

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->l:Landroid/widget/TextView;

    const v0, 0x7f0d01f8

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->m:Landroid/widget/SeekBar;

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->m:Landroid/widget/SeekBar;

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f0d0207

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->n:Landroid/widget/TextView;

    const v0, 0x7f0d0206

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->o:Landroid/widget/SeekBar;

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->o:Landroid/widget/SeekBar;

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f0d01ff

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->p:Landroid/widget/TextView;

    const v0, 0x7f0d0202

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->q:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->p:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->p:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v1

    or-int/lit8 v1, v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPaintFlags(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->q:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->q:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v1

    or-int/lit8 v1, v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPaintFlags(I)V

    const v0, 0x7f0d01fd

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0200

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d01f2

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d01fa

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d01f4

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0204

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d01f5

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0208

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_198

    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v1, v0, v3

    iget v1, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->a:I

    invoke-static {p0, v0, v1}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    :cond_198
    new-instance v0, Lcom/gmail/heagoo/pngeditor/h;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/pngeditor/h;-><init>(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)V

    new-array v1, v3, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/pngeditor/h;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 4

    invoke-virtual {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0f0002

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 v0, 0x1

    return v0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 7

    const/4 v4, 0x0

    const/4 v1, 0x1

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v2, 0x102002c

    if-ne v0, v2, :cond_10

    invoke-virtual {p0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->onBackPressed()V

    move v0, v1

    :goto_f
    return v0

    :cond_10
    const v2, 0x7f0d021c

    if-ne v0, v2, :cond_61

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->w:Landroid/widget/PopupWindow;

    if-nez v0, :cond_4e

    const v0, 0x7f0300da

    const/4 v2, 0x0

    invoke-static {p0, v0, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    new-instance v0, Lcom/gmail/heagoo/pngeditor/f;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/pngeditor/f;-><init>(Lcom/gmail/heagoo/pngeditor/PngEditActivity;)V

    const v3, 0x7f0d008b

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d020b

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    invoke-virtual {v2, v4, v4}, Landroid/view/View;->measure(II)V

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    new-instance v3, Landroid/widget/PopupWindow;

    invoke-static {p0}, Lcom/gmail/heagoo/common/f;->a(Landroid/app/Activity;)I

    move-result v4

    invoke-direct {v3, v2, v4, v0}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    iput-object v3, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->w:Landroid/widget/PopupWindow;

    :cond_4e
    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->w:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->w:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->w:Landroid/widget/PopupWindow;

    iget-object v2, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->d:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;)V

    move v0, v1

    goto :goto_f

    :cond_61
    const v2, 0x7f0d021d

    if-ne v0, v2, :cond_72

    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/gmail/heagoo/apkeditor/AboutModActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->startActivity(Landroid/content/Intent;)V

    move v0, v1

    goto :goto_f

    :cond_72
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    goto :goto_f
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 10

    const/16 v0, 0xff

    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getId()I

    move-result v2

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getPaddingLeft()I

    move-result v3

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getPaddingRight()I

    move-result v4

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getWidth()I

    move-result v5

    sub-int/2addr v5, v3

    sub-int v4, v5, v4

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v5

    mul-int/2addr v4, v5

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getMax()I

    move-result v5

    div-int/2addr v4, v5

    add-int/2addr v3, v4

    const v4, 0x7f0d01f8

    if-ne v2, v4, :cond_44

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->l:Landroid/widget/TextView;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->l:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v1}, Landroid/widget/TextView;->measure(II)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->l:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->l:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int v2, v3, v2

    invoke-static {v0, v2, v1, v1, v1}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->a(Landroid/view/View;IIII)V

    :cond_43
    :goto_43
    return-void

    :cond_44
    const v4, 0x7f0d0206

    if-ne v2, v4, :cond_67

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->n:Landroid/widget/TextView;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->n:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v1}, Landroid/widget/TextView;->measure(II)V

    iget-object v0, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->n:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->n:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int v2, v3, v2

    invoke-static {v0, v2, v1, v1, v1}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->a(Landroid/view/View;IIII)V

    goto :goto_43

    :cond_67
    const v3, 0x7f0d020b

    if-ne v2, v3, :cond_43

    if-gez p2, :cond_88

    :goto_6e
    if-le v1, v0, :cond_86

    :goto_70
    rsub-int v0, v0, 0xff

    const/high16 v1, -0x1000000

    shl-int/lit8 v2, v0, 0x10

    or-int/2addr v1, v2

    shl-int/lit8 v2, v0, 0x8

    or-int/2addr v1, v2

    or-int/2addr v0, v1

    const v1, 0x7f0d01ef

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/pngeditor/PngEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_43

    :cond_86
    move v0, v1

    goto :goto_70

    :cond_88
    move v1, p2

    goto :goto_6e
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method
