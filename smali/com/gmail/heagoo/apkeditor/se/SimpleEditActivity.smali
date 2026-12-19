.class public Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;
.implements Lcom/gmail/heagoo/apkeditor/se/h;

.field private A:Z

.field private B:Lcom/gmail/heagoo/apkeditor/se/z;

.field private b:Ljava/lang/String;

.field private c:Lcom/gmail/heagoo/common/b;

.field private d:I

.field private e:Lcom/gmail/heagoo/apkeditor/se/u;

.field private f:Lcom/gmail/heagoo/apkeditor/se/i;

.field private g:Lcom/gmail/heagoo/apkeditor/se/c;

.field private h:Lcom/gmail/heagoo/apkeditor/se/p;

.field private i:Lcom/gmail/heagoo/apkeditor/se/r;

.field private j:Landroid/widget/ListView;

.field private k:Lcom/gmail/heagoo/common/DynamicExpandListView;

.field private l:Landroid/widget/ListView;

.field private m:Landroid/widget/LinearLayout;

.field private n:I

.field private o:I

.field private q:Landroid/support/v4/view/ViewPager;

.field private r:Ljava/util/List;

.field private s:Landroid/view/View;

.field private t:Landroid/view/View;

.field private u:Landroid/view/View;

.field private v:Landroid/widget/TextView;

.field private w:Landroid/widget/TextView;

.field private x:Landroid/widget/TextView;

.field private y:Landroid/widget/Button;

.field private z:Landroid/widget/TextView;

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->n:I

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->A:Z

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;I)I
    .registers 2

    iput p1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->n:I

    return p1
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;)V
    .registers 3

    const-string v0, "tmp"

    invoke-static {p0, v0}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/se/z;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->b:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/gmail/heagoo/apkeditor/se/z;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->B:Lcom/gmail/heagoo/apkeditor/se/z;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->B:Lcom/gmail/heagoo/apkeditor/se/z;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/se/z;->a()V

    return-void
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;)Lcom/gmail/heagoo/apkeditor/se/p;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->h:Lcom/gmail/heagoo/apkeditor/se/p;

    return-object v0
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->o:I

    return v0
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;)I
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->n:I

    return v0
.end method

.method static synthetic f(Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;)V
    .registers 8

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v4, -0x1

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->d:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1d

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->v:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->w:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->x:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_17
    iget v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->n:I

    packed-switch v0, :pswitch_data_132

    :cond_1c
    :goto_1c
    return-void

    :cond_1d
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->v:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v3

    invoke-static {v3}, La/a/b/a/k;->mdNavNormal(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->v:Landroid/widget/TextView;

    const v3, 0x7f02017a

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->w:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v3

    invoke-static {v3}, La/a/b/a/k;->mdNavNormal(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->w:Landroid/widget/TextView;

    const v3, 0x7f02017a

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->x:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v3

    invoke-static {v3}, La/a/b/a/k;->mdNavNormal(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->x:Landroid/widget/TextView;

    const v3, 0x7f02017a

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_17

    :pswitch_75
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->v:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v2

    invoke-static {v2}, La/a/b/a/k;->mdNavActivated(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->v:Landroid/widget/TextView;

    const v2, 0x7f020179

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/se/u;->c()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->z:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1c

    :pswitch_9f
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->w:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v2

    invoke-static {v2}, La/a/b/a/k;->mdNavActivated(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->w:Landroid/widget/TextView;

    const v2, 0x7f020179

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->B:Lcom/gmail/heagoo/apkeditor/se/z;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->B:Lcom/gmail/heagoo/apkeditor/se/z;

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/se/z;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070092

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-array v2, v6, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v5

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->z:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1c

    :pswitch_e8
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->x:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v2

    invoke-static {v2}, La/a/b/a/k;->mdNavActivated(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->x:Landroid/widget/TextView;

    const v2, 0x7f020179

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->B:Lcom/gmail/heagoo/apkeditor/se/z;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->B:Lcom/gmail/heagoo/apkeditor/se/z;

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/se/z;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070045

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-array v2, v6, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v5

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->z:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1c

    nop

    :pswitch_data_132
    .packed-switch 0x0
        :pswitch_75
        :pswitch_9f
        :pswitch_e8
    .end packed-switch
.end method

.method public final a()V
    .registers 4

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->A:Z

    if-nez v0, :cond_2c

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->y:Landroid/widget/Button;

    const v1, 0x7f0700f3

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->y:Landroid/widget/Button;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v2

    invoke-static {v2}, La/a/b/a/k;->mdGoogleBtnText(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->y:Landroid/widget/Button;

    const v1, 0x7f02017b

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->A:Z

    :cond_2c
    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->z:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final a(Z)V
    .registers 5

    const/4 v2, 0x0

    const v0, 0x7f0d00bc

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_98

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->m:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->s:Landroid/view/View;

    const v1, 0x7f0d00ce

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->j:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->t:Landroid/view/View;

    const v1, 0x7f0d01e9

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/common/DynamicExpandListView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->k:Lcom/gmail/heagoo/common/DynamicExpandListView;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->u:Landroid/view/View;

    const v1, 0x7f0d01e7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->l:Landroid/widget/ListView;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/se/u;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->B:Lcom/gmail/heagoo/apkeditor/se/z;

    invoke-direct {v0, p0, p0, v1}, Lcom/gmail/heagoo/apkeditor/se/u;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/se/h;Lcom/gmail/heagoo/apkeditor/se/z;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->j:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->j:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->j:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/se/i;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->k:Lcom/gmail/heagoo/common/DynamicExpandListView;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->B:Lcom/gmail/heagoo/apkeditor/se/z;

    invoke-direct {v0, v1, p0, v2}, Lcom/gmail/heagoo/apkeditor/se/i;-><init>(Lcom/gmail/heagoo/common/DynamicExpandListView;Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/se/z;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->f:Lcom/gmail/heagoo/apkeditor/se/i;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->k:Lcom/gmail/heagoo/common/DynamicExpandListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->f:Lcom/gmail/heagoo/apkeditor/se/i;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/common/DynamicExpandListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->k:Lcom/gmail/heagoo/common/DynamicExpandListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->f:Lcom/gmail/heagoo/apkeditor/se/i;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/common/DynamicExpandListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->k:Lcom/gmail/heagoo/common/DynamicExpandListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->f:Lcom/gmail/heagoo/apkeditor/se/i;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/common/DynamicExpandListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/se/c;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->B:Lcom/gmail/heagoo/apkeditor/se/z;

    invoke-direct {v0, p0, v1}, Lcom/gmail/heagoo/apkeditor/se/c;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/se/z;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->g:Lcom/gmail/heagoo/apkeditor/se/c;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->l:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->g:Lcom/gmail/heagoo/apkeditor/se/c;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->l:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->g:Lcom/gmail/heagoo/apkeditor/se/c;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->l:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->g:Lcom/gmail/heagoo/apkeditor/se/c;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    :goto_97
    return-void

    :cond_98
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->i:Lcom/gmail/heagoo/apkeditor/se/r;

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/se/r;->a:Ljava/lang/String;

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->finish()V

    goto :goto_97
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 4

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 8

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d0100

    if-ne v0, v1, :cond_14

    const/4 v0, 0x0

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->n:I

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->q:Landroid/support/v4/view/ViewPager;

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->n:I

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    :cond_13
    :goto_13
    return-void

    :cond_14
    const v1, 0x7f0d0102

    if-ne v0, v1, :cond_24

    const/4 v0, 0x2

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->n:I

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->q:Landroid/support/v4/view/ViewPager;

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->n:I

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    goto :goto_13

    :cond_24
    const v1, 0x7f0d0101

    if-ne v0, v1, :cond_34

    const/4 v0, 0x1

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->n:I

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->q:Landroid/support/v4/view/ViewPager;

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->n:I

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    goto :goto_13

    :cond_34
    const v1, 0x7f0d008b

    if-ne v0, v1, :cond_13

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->A:Z

    if-eqz v0, :cond_82

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->f:Lcom/gmail/heagoo/apkeditor/se/i;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/se/i;->a()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/se/u;->d()Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->g:Lcom/gmail/heagoo/apkeditor/se/c;

    invoke-virtual {v2}, Lcom/gmail/heagoo/apkeditor/se/c;->b()Ljava/util/Map;

    move-result-object v2

    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/gmail/heagoo/apkeditor/se/ApkCreateActivity;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "apkPath"

    iget-object v5, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->b:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v4, "packageName"

    iget-object v5, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v5, v5, Lcom/gmail/heagoo/common/b;->b:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v4, "imageReplaces"

    invoke-static {v3, v4, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/util/Map;)V

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_77

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7f

    :cond_77
    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    const-string v0, "otherReplaces"

    invoke-static {v3, v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/util/Map;)V

    :cond_7f
    invoke-virtual {p0, v3}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->startActivity(Landroid/content/Intent;)V

    :cond_82
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->finish()V

    goto :goto_13
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->setTheme(I)V

    const/4 v4, 0x1

    const/4 v3, 0x0

    invoke-static {p0}, Lcom/rizal/via/update/apkeditor/RizalViaMain;->RizalShow(Landroid/content/Context;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f030045

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->setContentView(I)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "apkPath"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->b:Ljava/lang/String;

    :try_start_25
    new-instance v0, Lcom/gmail/heagoo/common/a;

    invoke-direct {v0}, Lcom/gmail/heagoo/common/a;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->b:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/gmail/heagoo/common/a;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/gmail/heagoo/common/b;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->c:Lcom/gmail/heagoo/common/b;
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_32} :catch_161

    :goto_32
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->c:Lcom/gmail/heagoo/common/b;

    if-eqz v0, :cond_191

    new-instance v0, Lcom/gmail/heagoo/apkeditor/se/p;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/se/p;-><init>(Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->h:Lcom/gmail/heagoo/apkeditor/se/p;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/se/r;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/se/r;-><init>(Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->i:Lcom/gmail/heagoo/apkeditor/se/r;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->i:Lcom/gmail/heagoo/apkeditor/se/r;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/se/r;->start()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f02010a

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->o:I

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->o:I

    div-int/lit8 v1, v1, 0x3

    sub-int v0, v1, v0

    div-int/lit8 v0, v0, 0x2

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    int-to-float v0, v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    const v0, 0x7f0d00ec

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->m:Landroid/widget/LinearLayout;

    const v0, 0x7f0d00cd

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->z:Landroid/widget/TextView;

    const v0, 0x7f0d0100

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->v:Landroid/widget/TextView;

    const v0, 0x7f0d0101

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->w:Landroid/widget/TextView;

    const v0, 0x7f0d0102

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->x:Landroid/widget/TextView;

    const v0, 0x7f0d008b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->y:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->m:Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->v:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->w:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->x:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->y:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->c:Lcom/gmail/heagoo/common/b;

    if-eqz v0, :cond_fe

    const v0, 0x7f0d00cb

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v1, v1, Lcom/gmail/heagoo/common/b;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f0d00cc

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v1, v1, Lcom/gmail/heagoo/common/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_fe
    const v0, 0x7f0d0104

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->q:Landroid/support/v4/view/ViewPager;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->r:Ljava/util/List;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0300d2

    invoke-virtual {v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->s:Landroid/view/View;

    const v1, 0x7f0300d5

    invoke-virtual {v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->t:Landroid/view/View;

    const v1, 0x7f0300cf

    invoke-virtual {v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->u:Landroid/view/View;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->r:Ljava/util/List;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->s:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->r:Ljava/util/List;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->t:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->r:Ljava/util/List;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->u:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->q:Landroid/support/v4/view/ViewPager;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/se/s;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->r:Ljava/util/List;

    invoke-direct {v1, p0, v2}, Lcom/gmail/heagoo/apkeditor/se/s;-><init>(Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->q:Landroid/support/v4/view/ViewPager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->q:Landroid/support/v4/view/ViewPager;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/se/q;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/se/q;-><init>(Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    :goto_160
    return-void

    :catch_161
    move-exception v0

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->getResources()Landroid/content/res/Resources;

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

    goto/16 :goto_32

    :cond_191
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->finish()V

    goto/16 :goto_160
.end method

.method public onDestroy()V
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->e:Lcom/gmail/heagoo/apkeditor/se/u;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/se/u;->e()V

    :cond_9
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->g:Lcom/gmail/heagoo/apkeditor/se/c;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->g:Lcom/gmail/heagoo/apkeditor/se/c;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/se/c;->a()V

    :cond_12
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onResume()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    const-string v0, "apkPath"

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/se/SimpleEditActivity;->b:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
