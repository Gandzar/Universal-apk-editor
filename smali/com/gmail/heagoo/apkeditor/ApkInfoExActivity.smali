.class public Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;
.super Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;

.field private A:Lcom/gmail/heagoo/apkeditor/av;

.field private B:Z

.field private n:Landroid/widget/LinearLayout;

.field private o:Landroid/view/View;

.field private p:Landroid/view/View;

.field private q:Landroid/view/View;

.field private r:Landroid/view/View;

.field private s:Landroid/view/View;

.field private t:Landroid/view/View;

.field private u:Landroid/view/View;

.field private v:Landroid/view/View;

.field private w:Landroid/view/View;

.field private x:Landroid/view/View;

.field private y:Landroid/view/View;

.field private z:Landroid/view/View;

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;-><init>()V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/av;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/av;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->A:Lcom/gmail/heagoo/apkeditor/av;

    return-void
.end method

.method private a(II)Landroid/view/View;
    .registers 6

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0300b3

    const/4 v0, 0x0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v0, 0x7f0d01c2

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    const v0, 0x7f0d01c3

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setId(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->A:Lcom/gmail/heagoo/apkeditor/av;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private static a(Landroid/view/View;Z)V
    .registers 5

    const v0, 0x7f0d01c2

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const v1, 0x7f0d01c3

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz p1, :cond_28

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v2, 0xff

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    :goto_21
    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    return-void

    :cond_28
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v2, 0x7f

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    goto :goto_21
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->B:Z

    return v0
.end method

.method public final b(Ljava/util/Set;)V
    .registers 5

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-super {p0, p1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Ljava/util/Set;)V

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    if-ne v0, v1, :cond_16

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->y:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->a(Landroid/view/View;Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->z:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->a(Landroid/view/View;Z)V

    :goto_15
    return-void

    :cond_16
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->y:Landroid/view/View;

    invoke-static {v0, v2}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->a(Landroid/view/View;Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->z:Landroid/view/View;

    invoke-static {v0, v2}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->a(Landroid/view/View;Z)V

    goto :goto_15
.end method

.method public final n()V
    .registers 3

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->i:Z

    if-nez v0, :cond_18

    const/4 v0, 0x1

    :goto_5
    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->i:Z

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->B:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->i:Z

    if-eqz v0, :cond_1a

    const v0, 0x7f020122

    :goto_12
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->g:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void

    :cond_18
    const/4 v0, 0x0

    goto :goto_5

    :cond_1a
    const v0, 0x7f020124

    goto :goto_12

    :cond_1e
    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->i:Z

    if-eqz v0, :cond_26

    const v0, 0x7f020121

    goto :goto_12

    :cond_26
    const v0, 0x7f020123

    goto :goto_12
.end method

.method public final o()V
    .registers 3

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->j:Z

    if-nez v0, :cond_18

    const/4 v0, 0x1

    :goto_5
    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->j:Z

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->B:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->j:Z

    if-eqz v0, :cond_1a

    const v0, 0x7f0200c4

    :goto_12
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->h:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void

    :cond_18
    const/4 v0, 0x0

    goto :goto_5

    :cond_1a
    const v0, 0x7f0200c2

    goto :goto_12

    :cond_1e
    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->j:Z

    if-eqz v0, :cond_26

    const v0, 0x7f0200c3

    goto :goto_12

    :cond_26
    const v0, 0x7f0200c1

    goto :goto_12
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    invoke-super {p0, p1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->onCreate(Landroid/os/Bundle;)V

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->l:I

    if-eqz v0, :cond_ee

    const/4 v0, 0x1

    :goto_8
    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->B:Z

    const v0, 0x7f0d00a2

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->o:Landroid/view/View;

    const v0, 0x7f0d009d

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->p:Landroid/view/View;

    const v0, 0x7f0d009f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->q:Landroid/view/View;

    const v0, 0x7f0d00ad

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->r:Landroid/view/View;

    const v0, 0x7f0d00ae

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->s:Landroid/view/View;

    const v0, 0x7f0d00b2

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->t:Landroid/view/View;

    const v0, 0x7f0d00b0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->u:Landroid/view/View;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->o:Landroid/view/View;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->A:Lcom/gmail/heagoo/apkeditor/av;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->p:Landroid/view/View;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->A:Lcom/gmail/heagoo/apkeditor/av;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->q:Landroid/view/View;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->A:Lcom/gmail/heagoo/apkeditor/av;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->r:Landroid/view/View;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->A:Lcom/gmail/heagoo/apkeditor/av;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->s:Landroid/view/View;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->A:Lcom/gmail/heagoo/apkeditor/av;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->t:Landroid/view/View;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->A:Lcom/gmail/heagoo/apkeditor/av;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->u:Landroid/view/View;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->A:Lcom/gmail/heagoo/apkeditor/av;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d00ab

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->n:Landroid/widget/LinearLayout;

    const v0, 0x7f02018a

    const v1, 0x7f070078

    invoke-direct {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->a(II)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->v:Landroid/view/View;

    const v0, 0x7f02018b

    const v1, 0x7f0700ec

    invoke-direct {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->a(II)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->y:Landroid/view/View;

    const v0, 0x7f02018c

    const v1, 0x7f0700fa

    invoke-direct {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->a(II)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->x:Landroid/view/View;

    const v0, 0x7f02018d

    const v1, 0x7f070064

    invoke-direct {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->a(II)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->w:Landroid/view/View;

    const v0, 0x7f02018e

    const v1, 0x7f070067

    invoke-direct {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->a(II)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->z:Landroid/view/View;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->n:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->v:Landroid/view/View;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->n:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->y:Landroid/view/View;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->n:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->x:Landroid/view/View;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->n:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->w:Landroid/view/View;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->n:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoExActivity;->z:Landroid/view/View;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_ee
    const/4 v0, 0x0

    goto/16 :goto_8
.end method

.method public onDestroy()V
    .registers 1

    invoke-super {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .registers 1

    invoke-super {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->onPause()V

    return-void
.end method

.method public onResume()V
    .registers 1

    invoke-super {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->onResume()V

    return-void
.end method
