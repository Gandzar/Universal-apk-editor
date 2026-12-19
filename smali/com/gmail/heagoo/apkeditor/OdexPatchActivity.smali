.class public Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;
.implements Lcom/gmail/heagoo/apkeditor/cu;

.field private a:Landroid/widget/EditText;

.field private b:Ljava/lang/String;

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private AB()V
    .registers 8

    const/4 v6, 0x1

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const/high16 v3, 0x7f030000

    const/4 v0, 0x0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v2, v3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/app/ActionBar$LayoutParams;

    const/4 v0, -0x2

    const/4 v4, -0x1

    const/16 v5, 0x11

    invoke-direct {v3, v0, v4, v5}, Landroid/app/ActionBar$LayoutParams;-><init>(III)V

    const v0, 0x1020016

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v4, 0x7f070284

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {v1, v2, v3}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;Landroid/app/ActionBar$LayoutParams;)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 5

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->a:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    const-string v0, ".apk"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 8

    invoke-static {p0}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d00fc

    if-ne v0, v1, :cond_1c

    new-instance v0, Lcom/gmail/heagoo/apkeditor/cn;

    const-string v3, ".apk"

    const-string v4, ""

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p0

    invoke-direct/range {v0 .. v5}, Lcom/gmail/heagoo/apkeditor/cn;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/apkeditor/cu;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/cn;->show()V

    :cond_1b
    :goto_1b
    return-void

    :cond_1c
    const v1, 0x7f0d00fd

    if-ne v0, v1, :cond_1b

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->a:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->b:Ljava/lang/String;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/ey;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/et;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/et;-><init>(Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;)V

    const/4 v2, -0x1

    invoke-direct {v0, p0, v1, v2}, Lcom/gmail/heagoo/apkeditor/ey;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ey;->show()V

    goto :goto_1b
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->md(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->setTheme(I)V

    invoke-static {p0}, Lcom/rizal/via/RizalDialog;->rizalvia(Landroid/content/Context;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->AB()V

    const v0, 0x7f030042

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->setContentView(I)V

    const v0, 0x7f0d00fb

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->a:Landroid/widget/EditText;

    const v0, 0x7f0d00fc

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d00fd

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 3

    invoke-static {p0}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_12

    const/4 v0, 0x0

    :goto_b
    return v0

    :pswitch_c
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;->finish()V

    const/4 v0, 0x1

    goto :goto_b

    nop

    :pswitch_data_12
    .packed-switch 0x102002c
        :pswitch_c
    .end packed-switch
.end method
