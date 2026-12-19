.class public Lcom/mycompany/myapp2/MainActivity;
.super Landroid/app/Activity;

.field path:Landroid/widget/EditText;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method public constructor <init>()V
    .registers 55

    move-object/from16 v3, p0

    move-object v0, v3

    move-object v2, v0

    invoke-direct {v2}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private AB()V
    .registers 59

    move-object/from16 v7, p0

    const/4 v6, 0x1

    invoke-virtual {v7}, Lcom/mycompany/myapp2/MainActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {v7}, Lcom/mycompany/myapp2/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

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

    const v4, 0x7f0700dc

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {v1, v2, v3}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;Landroid/app/ActionBar$LayoutParams;)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 59
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    invoke-static {v6}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->md(I)I

    move-result v0

    invoke-virtual {v6, v0}, Lcom/mycompany/myapp2/MainActivity;->setTheme(I)V

    move-object v0, v6

    move-object v1, v7

    move-object v3, v0

    move-object v4, v1

    invoke-super {v3, v4}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {v6}, Lcom/mycompany/myapp2/MainActivity;->AB()V

    move-object v3, v0

    const v4, 0x7f03012e

    invoke-virtual {v3, v4}, Lcom/mycompany/myapp2/MainActivity;->setContentView(I)V

    move-object v3, v0

    move-object v4, v0

    const v5, 0x7f070000

    invoke-virtual {v4, v5}, Lcom/mycompany/myapp2/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    iput-object v4, v3, Lcom/mycompany/myapp2/MainActivity;->path:Landroid/widget/EditText;

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 54

    move-object/from16 v2, p1

    move-object/from16 v1, p0

    invoke-interface {v2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_12

    const/4 v0, 0x0

    :goto_c
    return v0

    :pswitch_d
    invoke-virtual {v1}, Lcom/mycompany/myapp2/MainActivity;->finish()V

    const/4 v0, 0x1

    goto :goto_c

    :pswitch_data_12
    .packed-switch 0x102002c
        :pswitch_d
    .end packed-switch
.end method

.method public rizaladd(Landroid/view/View;)V
    .registers 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v1, v9

    new-instance v3, Lcom/mycompany/myapp2/RizalToast;

    move-object v7, v3

    move-object v3, v7

    move-object v4, v7

    move-object v5, v0

    move-object v6, v0

    iget-object v6, v6, Lcom/mycompany/myapp2/MainActivity;->path:Landroid/widget/EditText;

    invoke-virtual {v6}, Landroid/widget/EditText;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/mycompany/myapp2/RizalToast;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/mycompany/myapp2/RizalToast;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v3

    return-void
.end method
