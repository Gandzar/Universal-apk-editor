.class public Landroid/rizal/via/MainActivity;
.super Landroid/app/Activity;

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/rizal/via/MainActivity$100000000;
    }
.end annotation

.field private static final short:[S

.field private edittext:Landroid/widget/TextView;

.field listener:Landroid/rizal/via/task/RunTask$Listener;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x17

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Landroid/rizal/via/MainActivity;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x81as
        0x801s
        0x812s
        0x809s
        0x804s
        0x838s
        0x809s
        0x81cs
        0x800s
        0x33bs
        0x314s
        0x311s
        0x318s
        0x35ds
        0x334s
        0x30es
        0x35ds
        0x318s
        0x310s
        0x30ds
        0x309s
        0x304s
        0x35cs
    .end array-data
.end method

.method public constructor <init>()V
    .registers 59

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v2, v0

    invoke-direct {v2}, Landroid/app/Activity;-><init>()V

    move-object v2, v0

    new-instance v3, Landroid/rizal/via/MainActivity$100000000;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    move-object v5, v0

    invoke-direct {v4, v5}, Landroid/rizal/via/MainActivity$100000000;-><init>(Landroid/rizal/via/MainActivity;)V

    iput-object v3, v2, Landroid/rizal/via/MainActivity;->listener:Landroid/rizal/via/task/RunTask$Listener;

    return-void
.end method

.method private AB()V
    .registers 59

    move-object/from16 v7, p0

    const/4 v6, 0x1

    invoke-virtual {v7}, Landroid/rizal/via/MainActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {v7}, Landroid/rizal/via/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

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

    const v4, 0x7f07001d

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

    invoke-virtual {v6, v0}, Landroid/rizal/via/MainActivity;->setTheme(I)V

    move-object v0, v6

    move-object v1, v7

    move-object v3, v0

    move-object v4, v1

    invoke-super {v3, v4}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {v6}, Lcom/rizal/via/RizalDialog;->rizalvia(Landroid/content/Context;)V

    invoke-direct {v6}, Landroid/rizal/via/MainActivity;->AB()V

    move-object v3, v0

    const v4, 0x7f03011c

    invoke-virtual {v3, v4}, Landroid/rizal/via/MainActivity;->setContentView(I)V

    move-object v3, v0

    move-object v4, v0

    const v5, 0x7f0d0275

    invoke-virtual {v4, v5}, Landroid/rizal/via/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Landroid/rizal/via/MainActivity;->edittext:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/rizal/via/MainActivity;->rizal()V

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
    invoke-virtual {v1}, Landroid/rizal/via/MainActivity;->finish()V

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

    invoke-virtual {v5}, Landroid/rizal/via/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    move-object v2, v5

    move-object v5, v2

    invoke-virtual {v5}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    move-object v3, v5

    move-object v5, v3

    if-eqz v5, :cond_4a

    move-object v5, v0

    iget-object v5, v5, Landroid/rizal/via/MainActivity;->edittext:Landroid/widget/TextView;

    move-object v6, v3

    sget-object v47, Landroid/rizal/via/MainActivity;->short:[S

    const v50, 0x1aa312

    const-string v46, "\u06e0\u06e5\u06df"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v50, v50, v46

    const v48, 0x1abac4

    const-string v46, "\u06e4\u06e7\u06e7"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v48, v48, v46

    const v49, 0x6ea

    const-string v46, "\u06e3"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v49, v49, v46

    invoke-static/range {v47 .. v50}, Landroid/support/coreui/ۤ۟ۥ۠;->۟ۡۦ([SIII)Ljava/lang/String;

    move-result-object v47

    move-object/from16 v7, v47

    invoke-virtual {v6, v7}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4a
    return-void
.end method

.method public rizalll(Landroid/view/View;)V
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

    move-object v3, v0

    iget-object v3, v3, Landroid/rizal/via/MainActivity;->edittext:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2b

    move-object v3, v0

    new-instance v4, Ljava/io/File;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    move-object v6, v0

    iget-object v6, v6, Landroid/rizal/via/MainActivity;->edittext:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/rizal/via/MainActivity;->start(Ljava/io/File;)V

    :goto_2a
    return-void

    :cond_2b
    move-object v3, v0

    sget-object v47, Landroid/rizal/via/MainActivity;->short:[S

    const v50, 0x1acaba

    const-string v46, "\u06e8\u06e7\u06e6"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v50, v50, v46

    const v48, 0x1abdea

    const-string v46, "\u06e5\u06e2\u06e0"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v48, v48, v46

    const v49, 0x1abe6b

    const-string v46, "\u06e5\u06e6\u06e6"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v49, v49, v46

    invoke-static/range {v47 .. v50}, Lnet/lingala/zip4j/unzip/ۣ۟۠ۢ۟;->۟ۢۤ۟ۢ([SIII)Ljava/lang/String;

    move-result-object v47

    move-object/from16 v4, v47

    invoke-virtual {v3, v4}, Landroid/rizal/via/MainActivity;->showMessage(Ljava/lang/String;)V

    goto :goto_2a
.end method

.method showMessage(Ljava/lang/String;)V
    .registers 59
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move-object v1, v7

    move-object v3, v0

    invoke-virtual {v3}, Landroid/rizal/via/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    move-object v4, v1

    const/4 v5, 0x1

    invoke-static {v3, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public start(Ljava/io/File;)V
    .registers 64
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    move-object/from16 v12, p1

    move-object/from16 v11, p0

    move-object v0, v11

    move-object v1, v12

    :try_start_6
    new-instance v5, Landroid/rizal/via/task/RunTask;

    move-object v10, v5

    move-object v5, v10

    move-object v6, v10

    move-object v7, v0

    iget-object v7, v7, Landroid/rizal/via/MainActivity;->listener:Landroid/rizal/via/task/RunTask$Listener;

    move-object v8, v0

    invoke-direct {v6, v7, v8}, Landroid/rizal/via/task/RunTask;-><init>(Landroid/rizal/via/task/RunTask$Listener;Landroid/content/Context;)V

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    const/4 v8, 0x0

    move-object v9, v1

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-virtual {v5, v6}, Landroid/rizal/via/task/RunTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_23} :catch_25

    move-result-object v5

    :goto_24
    return-void

    :catch_25
    move-exception v5

    move-object v3, v5

    move-object v5, v0

    move-object v6, v3

    invoke-virtual {v6}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/rizal/via/MainActivity;->showMessage(Ljava/lang/String;)V

    goto :goto_24
.end method
