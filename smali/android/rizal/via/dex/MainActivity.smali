.class public Landroid/rizal/via/dex/MainActivity;
.super Landroid/app/Activity;

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/rizal/via/dex/MainActivity$100000000;
    }
.end annotation

.field private static final short:[S

.field private ln_parent:Landroid/widget/LinearLayout;

.field private pathpk:Landroid/widget/EditText;

.field private stepLoading:Landroid/rizal/via/dex/ui/StepLoading;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x1c

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Landroid/rizal/via/dex/MainActivity;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x5eds
        0x3b9s
        0x3b6s
        0x3bcs
        0x3aas
        0x3b7s
        0x3b1s
        0x3bcs
        0x3f6s
        0x3aas
        0x3b1s
        0x3a2s
        0x3b9s
        0x3b4s
        0x3f6s
        0x3aes
        0x3b1s
        0x3b9s
        0x3f6s
        0x3bcs
        0x3bds
        0x3a0s
        0x3f6s
        0x3aas
        0x3b1s
        0x3a2s
        0x3b9s
        0x3b4s
    .end array-data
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

    invoke-virtual {v7}, Landroid/rizal/via/dex/MainActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {v7}, Landroid/rizal/via/dex/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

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

    const v4, 0x7f07004d

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {v1, v2, v3}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;Landroid/app/ActionBar$LayoutParams;)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    return-void
.end method

.method static synthetic access$L1000002(Landroid/rizal/via/dex/MainActivity;)Landroid/rizal/via/dex/ui/StepLoading;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Landroid/rizal/via/dex/MainActivity;->stepLoading:Landroid/rizal/via/dex/ui/StepLoading;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$S1000002(Landroid/rizal/via/dex/MainActivity;Landroid/rizal/via/dex/ui/StepLoading;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Landroid/rizal/via/dex/MainActivity;->stepLoading:Landroid/rizal/via/dex/ui/StepLoading;

    return-void
.end method

.method public static getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 62

    move-object/from16 v10, p0

    move-object v0, v10

    const-string v5, ""

    move-object v2, v5

    new-instance v5, Ljava/io/File;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    move-object v7, v0

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_19

    const-string v5, ""

    move-object v0, v5

    :goto_18
    return-object v0

    :cond_19
    new-instance v5, Ljava/io/File;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    move-object v7, v0

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    move-object v5, v3

    const/4 v6, 0x0

    move-object v7, v3

    sget-object v28, Landroid/rizal/via/dex/MainActivity;->short:[S

    const v31, 0x1ac7a7

    const-string v27, "\u06e6\u06e8\u06e6"

    invoke-static/range {v27 .. v27}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v27

    xor-int v31, v31, v27

    const v29, 0x1ab605

    const-string v27, "\u06e3\u06df\u06e1"

    invoke-static/range {v27 .. v27}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v27

    xor-int v29, v29, v27

    const v30, 0x1aba09

    const-string v27, "\u06e4\u06e1\u06e5"

    invoke-static/range {v27 .. v27}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v27

    xor-int v30, v30, v27

    invoke-static/range {v28 .. v31}, Lcom/a/b/c/b/ۥۣۡۤ;->۠ۦۨۦ([SIII)Ljava/lang/String;

    move-result-object v28

    move-object/from16 v8, v28

    invoke-virtual {v7, v8}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v2, v5

    move-object v5, v2

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    move-object v0, v5

    goto :goto_18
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

    invoke-virtual {v6, v0}, Landroid/rizal/via/dex/MainActivity;->setTheme(I)V

    move-object v0, v6

    move-object v1, v7

    move-object v3, v0

    move-object v4, v1

    invoke-super {v3, v4}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {v6}, Lcom/rizal/via/RizalDialog;->rizalvia(Landroid/content/Context;)V

    invoke-direct {v6}, Landroid/rizal/via/dex/MainActivity;->AB()V

    move-object v3, v0

    const v4, 0x7f03011e

    invoke-virtual {v3, v4}, Landroid/rizal/via/dex/MainActivity;->setContentView(I)V

    move-object v3, v0

    move-object v4, v0

    const v5, 0x7f0d0279

    invoke-virtual {v4, v5}, Landroid/rizal/via/dex/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    iput-object v4, v3, Landroid/rizal/via/dex/MainActivity;->ln_parent:Landroid/widget/LinearLayout;

    move-object v3, v0

    move-object v4, v0

    const v5, 0x7f0d027a

    invoke-virtual {v4, v5}, Landroid/rizal/via/dex/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/rizal/via/dex/ui/StepLoading;

    iput-object v4, v3, Landroid/rizal/via/dex/MainActivity;->stepLoading:Landroid/rizal/via/dex/ui/StepLoading;

    move-object v3, v0

    move-object v4, v0

    const v5, 0x7f0d027b

    invoke-virtual {v4, v5}, Landroid/rizal/via/dex/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    iput-object v4, v3, Landroid/rizal/via/dex/MainActivity;->pathpk:Landroid/widget/EditText;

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
    invoke-virtual {v1}, Landroid/rizal/via/dex/MainActivity;->finish()V

    const/4 v0, 0x1

    goto :goto_c

    :pswitch_data_12
    .packed-switch 0x102002c
        :pswitch_d
    .end packed-switch
.end method

.method public processFile(Landroid/view/View;)V
    .registers 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    move-object v4, v0

    iget-object v4, v4, Landroid/rizal/via/dex/MainActivity;->pathpk:Landroid/widget/EditText;

    invoke-static {v3, v4}, Lcom/RizalSelectApk;->RizalApk(Landroid/app/Activity;Landroid/widget/EditText;)V

    return-void
.end method

.method public rizal1(Landroid/view/View;)V
    .registers 60
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v1, v8

    move-object v5, v0

    iget-object v5, v5, Landroid/rizal/via/dex/MainActivity;->ln_parent:Landroid/widget/LinearLayout;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    move-object v5, v0

    move-object v6, v0

    :try_start_f
    iget-object v6, v6, Landroid/rizal/via/dex/MainActivity;->pathpk:Landroid/widget/EditText;

    invoke-virtual {v6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-interface {v6}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/rizal/via/dex/MainActivity;->start(Ljava/lang/String;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1c} :catch_1d

    :goto_1c
    return-void

    :catch_1d
    move-exception v5

    move-object v3, v5

    move-object v5, v3

    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1c
.end method

.method public rizal2(Landroid/view/View;)V
    .registers 67
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v15, p1

    move-object/from16 v14, p0

    move-object v0, v14

    move-object v1, v15

    new-instance v6, Landroid/content/Intent;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    move-object v8, v0

    :try_start_c
    sget-object v25, Landroid/rizal/via/dex/MainActivity;->short:[S

    const v28, 0x1aa485

    const-string v24, "\u06df\u06e2\u06e0"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v28, v28, v24

    const v26, 0x1aaf81

    const-string v24, "\u06e1\u06e7\u06e6"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v26, v26, v24

    const v27, 0xdcc5

    const-string v24, "\u06e7\u06e5"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v27, v27, v24

    invoke-static/range {v25 .. v28}, Landroid/conver/rizall/a/b/a/e/a/۟ۧۦۧ;->۟ۤۥۡۤ([SIII)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v9, v25

    invoke-static {v9}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_38
    .catch Ljava/lang/ClassNotFoundException; {:try_start_c .. :try_end_38} :catch_43

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    move-object v3, v6

    move-object v6, v0

    move-object v7, v3

    invoke-virtual {v6, v7}, Landroid/rizal/via/dex/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :catch_43
    move-exception v6

    move-object v4, v6

    new-instance v6, Ljava/lang/NoClassDefFoundError;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    move-object v8, v4

    invoke-virtual {v8}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v6
.end method

.method public start(Ljava/lang/String;)V
    .registers 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V^",
            "Ljava/lang/Exception;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v1, v9

    new-instance v3, Landroid/rizal/via/dex/MainActivity$100000000;

    move-object v7, v3

    move-object v3, v7

    move-object v4, v7

    move-object v5, v0

    move-object v6, v1

    invoke-direct {v4, v5, v6}, Landroid/rizal/via/dex/MainActivity$100000000;-><init>(Landroid/rizal/via/dex/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/rizal/via/dex/MainActivity$100000000;->start()V

    return-void
.end method
