.class public Lcom/rizal/via/MainActivity;
.super Landroid/app/Activity;

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rizal/via/MainActivity$100000001;,
        Lcom/rizal/via/MainActivity$100000000;
    }
.end annotation

.field public static final DismissProgress:I = 0x2

.field public static final Show:I = 0x5

.field public static final ShowMsg:I = 0x4

.field public static final ShowProgress:I = 0x1

.field public static final ShowToast:I = 0x3

.field private static final short:[S

.field public handler:Landroid/os/Handler;

.field textO:Landroid/widget/TextView;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x9

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/MainActivity;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0xb2cs
        0xb37s
        0xb24s
        0xb3fs
        0xb32s
        0xb0es
        0xb3fs
        0xb2as
        0xb36s
    .end array-data
.end method

.method public constructor <init>()V
    .registers 59

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v2, v0

    invoke-direct {v2}, Landroid/app/Activity;-><init>()V

    move-object v2, v0

    new-instance v3, Lcom/rizal/via/MainActivity$100000000;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    move-object v5, v0

    invoke-direct {v4, v5}, Lcom/rizal/via/MainActivity$100000000;-><init>(Lcom/rizal/via/MainActivity;)V

    iput-object v3, v2, Lcom/rizal/via/MainActivity;->handler:Landroid/os/Handler;

    return-void
.end method

.method private AB()V
    .registers 59

    move-object/from16 v7, p0

    const/4 v6, 0x1

    invoke-virtual {v7}, Lcom/rizal/via/MainActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {v7}, Lcom/rizal/via/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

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

    const v4, 0x7f0702cb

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

    invoke-virtual {v6, v0}, Lcom/rizal/via/MainActivity;->setTheme(I)V

    move-object v0, v6

    move-object v1, v7

    move-object v3, v0

    move-object v4, v1

    invoke-super {v3, v4}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {v6}, Lcom/rizal/via/RizalDialog;->rizalvia(Landroid/content/Context;)V

    invoke-direct {v6}, Lcom/rizal/via/MainActivity;->AB()V

    move-object v3, v0

    const v4, 0x7f030120

    invoke-virtual {v3, v4}, Lcom/rizal/via/MainActivity;->setContentView(I)V

    move-object v3, v0

    move-object v4, v0

    const v5, 0x7f0d027f

    invoke-virtual {v4, v5}, Lcom/rizal/via/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lcom/rizal/via/MainActivity;->textO:Landroid/widget/TextView;

    invoke-virtual {v6}, Lcom/rizal/via/MainActivity;->rizal()V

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
    invoke-virtual {v1}, Lcom/rizal/via/MainActivity;->finish()V

    const/4 v0, 0x1

    goto :goto_c

    :pswitch_data_12
    .packed-switch 0x102002c
        :pswitch_d
    .end packed-switch
.end method

.method public rizal()V
    .registers 60
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v5, v0

    invoke-virtual {v5}, Lcom/rizal/via/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    move-object v2, v5

    move-object v5, v2

    invoke-virtual {v5}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    move-object v3, v5

    move-object v5, v3

    if-eqz v5, :cond_4a

    move-object v5, v0

    iget-object v5, v5, Lcom/rizal/via/MainActivity;->textO:Landroid/widget/TextView;

    move-object v6, v3

    sget-object v46, Lcom/rizal/via/MainActivity;->short:[S

    const v49, 0x1ab1fa

    const-string v45, "\u06e4\u06e6\u06e6"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v49, v49, v45

    const v47, 0x1ab321

    const-string v45, "\u06e2\u06e6\u06e5"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v47, v47, v45

    const v48, 0x1ab2ed

    const-string v45, "\u06e2\u06e4\u06e6"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v48, v48, v45

    invoke-static/range {v46 .. v49}, Lcom/gmail/heagoo/apkeditor/b/۟ۤۨ۠ۤ;->ۣ۠ۧۡ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v7, v46

    invoke-virtual {v6, v7}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4a
    return-void
.end method

.method public showMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 68
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v16, p3

    move-object/from16 v15, p2

    move-object/from16 v14, p1

    move-object/from16 v13, p0

    move-object v0, v13

    move-object v1, v14

    move-object v2, v15

    move-object/from16 v3, v16

    move-object v5, v0

    new-instance v6, Lcom/rizal/via/MainActivity$100000001;

    move-object v12, v6

    move-object v6, v12

    move-object v7, v12

    move-object v8, v0

    move-object v9, v1

    move-object v10, v2

    move-object v11, v3

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/rizal/via/MainActivity$100000001;-><init>(Lcom/rizal/via/MainActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Lcom/rizal/via/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public zall(Landroid/view/View;)V
    .registers 62
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    move-object v0, v9

    move-object v1, v10

    new-instance v5, Lcom/rizal/via/EncryptStrng;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    move-object v7, v0

    invoke-direct {v6, v7}, Lcom/rizal/via/EncryptStrng;-><init>(Lcom/rizal/via/MainActivity;)V

    move-object v3, v5

    move-object v5, v3

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/MainActivity;->textO:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/rizal/via/EncryptStrng;->main(Ljava/lang/String;)V

    return-void
.end method
