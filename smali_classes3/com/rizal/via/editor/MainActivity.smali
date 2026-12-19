.class public Lcom/rizal/via/editor/MainActivity;
.super Landroid/app/Activity;

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rizal/via/editor/MainActivity$stringListAdapter;,
        Lcom/rizal/via/editor/MainActivity$100000000;,
        Lcom/rizal/via/editor/MainActivity$SaveFileTask;,
        Lcom/rizal/via/editor/MainActivity$100000001;,
        Lcom/rizal/via/editor/MainActivity$100000002;,
        Lcom/rizal/via/editor/MainActivity$ParseTask;,
        Lcom/rizal/via/editor/MainActivity$GetTask;,
        Lcom/rizal/via/editor/MainActivity$MyObj;,
        Lcom/rizal/via/editor/MainActivity$100000003;
    }
.end annotation

.annotation runtime Ljava/lang/SuppressWarnings;
    value = "deprecation"
.end annotation

.field public static final ARSC:I = 0x0

.field public static final AXML:I = 0x1

.field public static Configs:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final DEX:I = 0x2

.field public static Types:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final short:[S

.field private RESOURCES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private ResType:I

.field private info:Landroid/widget/TextView;

.field public isChanged:Z

.field public mAdapter:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

.field private mAndRes:Lcom/rizal/via/editor/AndrolibResources;

.field public stringListView:Landroid/widget/ListView;

.field private textCategory:Landroid/widget/Button;

.field private textConfig:Landroid/widget/Button;

.field private textWatcher:Landroid/text/TextWatcher;

.field public txtOriginal:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public txtTranslated:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public txtTranslated_Key:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x61

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x328s
        0x312s
        0x313s
        0x347s
        0x308s
        0x301s
        0x347s
        0x32as
        0x302s
        0x30as
        0x308s
        0x315s
        0x31es
        0x9f6s
        0x9b9s
        0x9aas
        0x9abs
        0x9bbs
        0x9b7s
        0x9e1s
        0x9f4s
        0x9f5s
        0x731s
        0x77bs
        0x77as
        0x767s
        0xb31s
        0xb0as
        0xb17s
        0xb11s
        0xb14s
        0xb14s
        0xb0bs
        0xb16s
        0xb10s
        0xb01s
        0xb00s
        0xb44s
        0xb22s
        0xb0ds
        0xb08s
        0xb01s
        0xb30s
        0xb1ds
        0xb14s
        0xb01s
        0x4e0s
        0x4afs
        0x4bcs
        0x4bds
        0x4ads
        0x973s
        0x957s
        0xc24s
        0xc13s
        0xc13s
        0xc0es
        0xc13s
        0x90cs
        0x950s
        0x957s
        0x94cs
        0x951s
        0x942s
        0x944s
        0x946s
        0x90cs
        0x946s
        0x94es
        0x956s
        0x94fs
        0x942s
        0x957s
        0x946s
        0x947s
        0x90cs
        0x913s
        0x90cs
        0x951s
        0x946s
        0x950s
        0x94cs
        0x956s
        0x951s
        0x940s
        0x946s
        0x950s
        0x97cs
        0x950s
        0x942s
        0x955s
        0x946s
        0x90ds
        0x942s
        0x951s
        0x950s
        0x940s
    .end array-data
.end method

.method public constructor <init>()V
    .registers 59

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v2, v0

    invoke-direct {v2}, Landroid/app/Activity;-><init>()V

    move-object v2, v0

    new-instance v3, Ljava/util/ArrayList;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object v2, v0

    new-instance v3, Ljava/util/ArrayList;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object v2, v0

    new-instance v3, Ljava/util/ArrayList;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lcom/rizal/via/editor/MainActivity;->txtTranslated_Key:Ljava/util/List;

    move-object v2, v0

    new-instance v3, Ljava/util/ArrayList;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lcom/rizal/via/editor/MainActivity;->RESOURCES:Ljava/util/List;

    move-object v2, v0

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/rizal/via/editor/MainActivity;->isChanged:Z

    move-object v2, v0

    new-instance v3, Lcom/rizal/via/editor/MainActivity$100000003;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    move-object v5, v0

    invoke-direct {v4, v5}, Lcom/rizal/via/editor/MainActivity$100000003;-><init>(Lcom/rizal/via/editor/MainActivity;)V

    iput-object v3, v2, Lcom/rizal/via/editor/MainActivity;->textWatcher:Landroid/text/TextWatcher;

    return-void
.end method

.method private AB()V
    .registers 59

    move-object/from16 v7, p0

    const/4 v6, 0x1

    invoke-virtual {v7}, Lcom/rizal/via/editor/MainActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {v7}, Lcom/rizal/via/editor/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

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

    const v4, 0x7f070200

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {v1, v2, v3}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;Landroid/app/ActionBar$LayoutParams;)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    return-void
.end method

.method static synthetic access$1000010(Lcom/rizal/via/editor/MainActivity;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    invoke-direct {v4, v5}, Lcom/rizal/via/editor/MainActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$L1000000(Lcom/rizal/via/editor/MainActivity;)Ljava/util/List;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity;->RESOURCES:Ljava/util/List;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$L1000001(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/Button;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity;->textCategory:Landroid/widget/Button;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$L1000002(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/Button;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity;->textConfig:Landroid/widget/Button;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$L1000003(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/TextView;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity;->info:Landroid/widget/TextView;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$L1000004(Lcom/rizal/via/editor/MainActivity;)Lcom/rizal/via/editor/AndrolibResources;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity;->mAndRes:Lcom/rizal/via/editor/AndrolibResources;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$L1000005(Lcom/rizal/via/editor/MainActivity;)I
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget v3, v3, Lcom/rizal/via/editor/MainActivity;->ResType:I

    move v0, v3

    return v0
.end method

.method static synthetic access$S1000000(Lcom/rizal/via/editor/MainActivity;Ljava/util/List;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/rizal/via/editor/MainActivity;->RESOURCES:Ljava/util/List;

    return-void
.end method

.method static synthetic access$S1000001(Lcom/rizal/via/editor/MainActivity;Landroid/widget/Button;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/rizal/via/editor/MainActivity;->textCategory:Landroid/widget/Button;

    return-void
.end method

.method static synthetic access$S1000002(Lcom/rizal/via/editor/MainActivity;Landroid/widget/Button;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/rizal/via/editor/MainActivity;->textConfig:Landroid/widget/Button;

    return-void
.end method

.method static synthetic access$S1000003(Lcom/rizal/via/editor/MainActivity;Landroid/widget/TextView;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/rizal/via/editor/MainActivity;->info:Landroid/widget/TextView;

    return-void
.end method

.method static synthetic access$S1000004(Lcom/rizal/via/editor/MainActivity;Lcom/rizal/via/editor/AndrolibResources;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/rizal/via/editor/MainActivity;->mAndRes:Lcom/rizal/via/editor/AndrolibResources;

    return-void
.end method

.method static synthetic access$S1000005(Lcom/rizal/via/editor/MainActivity;I)V
    .registers 8

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    iput v5, v4, Lcom/rizal/via/editor/MainActivity;->ResType:I

    return-void
.end method

.method private open(Ljava/io/InputStream;I)V
    .registers 67
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "I)V"
        }
    .end annotation

    move/from16 v15, p2

    move-object/from16 v14, p1

    move-object/from16 v13, p0

    move-object v0, v13

    move-object v1, v14

    move v2, v15

    new-instance v7, Lcom/rizal/via/editor/MainActivity$ParseTask;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    move-object v9, v0

    invoke-direct {v8, v9}, Lcom/rizal/via/editor/MainActivity$ParseTask;-><init>(Lcom/rizal/via/editor/MainActivity;)V

    move-object v4, v7

    move-object v7, v4

    const/4 v8, 0x1

    :try_start_15
    new-array v8, v8, [Ljava/io/InputStream;

    move-object v12, v8

    move-object v8, v12

    move-object v9, v12

    const/4 v10, 0x0

    move-object v11, v1

    aput-object v11, v9, v10

    invoke-virtual {v7, v8}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v7

    move-object v7, v0

    move v8, v2

    iput v8, v7, Lcom/rizal/via/editor/MainActivity;->ResType:I
    :try_end_26
    .catch Ljava/lang/OutOfMemoryError; {:try_start_15 .. :try_end_26} :catch_5b

    :goto_26
    new-instance v7, Lcom/rizal/via/editor/MainActivity$GetTask;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    move-object v9, v0

    invoke-direct {v8, v9}, Lcom/rizal/via/editor/MainActivity$GetTask;-><init>(Lcom/rizal/via/editor/MainActivity;)V

    move-object v5, v7

    move-object v7, v5

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/String;

    move-object v12, v8

    move-object v8, v12

    move-object v9, v12

    const/4 v10, 0x0

    move-object v11, v0

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity;->textCategory:Landroid/widget/Button;

    invoke-virtual {v11}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v11

    invoke-interface {v11}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v9, v10

    move-object v12, v8

    move-object v8, v12

    move-object v9, v12

    const/4 v10, 0x1

    move-object v11, v0

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity;->textConfig:Landroid/widget/Button;

    invoke-virtual {v11}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v11

    invoke-interface {v11}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v9, v10

    invoke-virtual {v7, v8}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v7

    return-void

    :catch_5b
    move-exception v7

    move-object v5, v7

    move-object v7, v0

    sget-object v27, Lcom/rizal/via/editor/MainActivity;->short:[S

    const v30, 0x1ab56d

    const-string v26, "\u06e3\u06df\u06e6"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0x1ab6df

    const-string v26, "\u06e3\u06e6\u06e2"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x1aabd3

    const-string v26, "\u06e0\u06e8\u06e6"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Ljadx/core/deobf/ۣۤ۠۟;->ۡۨۧ۠([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v8, v27

    invoke-static {v7, v8}, Lcom/rizal/via/editor/MainActivity;->showMessage(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    invoke-virtual {v7}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v7

    goto :goto_26
.end method

.method private open(Ljava/lang/String;)V
    .registers 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V^",
            "Ljava/io/IOException;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v1, v9

    move-object v3, v1

    sget-object v46, Lcom/rizal/via/editor/MainActivity;->short:[S

    const v49, 0x1ab014

    const-string v45, "\u06e4\u06df\u06e7"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v49, v49, v45

    const v47, 0x1ab2f3

    const-string v45, "\u06e2\u06e5\u06e1"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v47, v47, v45

    const v48, 0x1abe45

    const-string v45, "\u06e5\u06e5\u06e0"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v48, v48, v45

    invoke-static/range {v46 .. v49}, Leditor/rizal/via/so/editor/util/ۣۦۤۤ;->ۣ۟ۤۧۨ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v4, v46

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_45

    move-object v3, v0

    new-instance v4, Ljava/io/FileInputStream;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    move-object v6, v1

    invoke-direct {v5, v6}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Lcom/rizal/via/editor/MainActivity;->open(Ljava/io/InputStream;I)V

    :goto_44
    return-void

    :cond_45
    move-object v3, v1

    sget-object v39, Lcom/rizal/via/editor/MainActivity;->short:[S

    const v42, 0x1ab326

    const-string v38, "\u06e4\u06e7\u06e2"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v42, v42, v38

    const v40, 0xdc88

    const-string v38, "\u06e5\u06df"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v40, v40, v38

    const v41, 0x1abad9

    const-string v38, "\u06e4\u06e8\u06e1"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v41, v41, v38

    invoke-static/range {v39 .. v42}, Landroid/support/documentfile/ۤۡۡۨ;->ۣۡ۠۟([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v4, v39

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_84

    move-object v3, v0

    new-instance v4, Ljava/io/FileInputStream;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    move-object v6, v1

    invoke-direct {v5, v6}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x1

    invoke-direct {v3, v4, v5}, Lcom/rizal/via/editor/MainActivity;->open(Ljava/io/InputStream;I)V

    goto :goto_44

    :cond_84
    move-object v3, v1

    sget-object v29, Lcom/rizal/via/editor/MainActivity;->short:[S

    const v32, 0x1aa0e4

    const-string v28, "\u06df\u06e7\u06e3"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v32, v32, v28

    const v30, 0x1ab6b5

    const-string v28, "\u06e3\u06e4\u06e4"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v30, v30, v28

    const v31, 0x1aaafb

    const-string v28, "\u06e0\u06e1\u06e0"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v31, v31, v28

    invoke-static/range {v29 .. v32}, Ljadx/core/utils/files/ۨۢۨۡ;->ۣۣۨۢ([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v4, v29

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c3

    move-object v3, v0

    new-instance v4, Ljava/io/FileInputStream;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    move-object v6, v1

    invoke-direct {v5, v6}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x2

    invoke-direct {v3, v4, v5}, Lcom/rizal/via/editor/MainActivity;->open(Ljava/io/InputStream;I)V

    goto :goto_44

    :cond_c3
    new-instance v3, Ljava/io/IOException;

    move-object v7, v3

    move-object v3, v7

    move-object v4, v7

    sget-object v30, Lcom/rizal/via/editor/MainActivity;->short:[S

    const v33, 0x1aa5c6

    const-string v29, "\u06e1\u06e0\u06e1"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v33, v33, v29

    const v31, 0x1aa7e6

    const-string v29, "\u06df\u06e7\u06e4"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v31, v31, v29

    const v32, 0x1ab6d5

    const-string v29, "\u06e3\u06e5\u06e3"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v32, v32, v29

    invoke-static/range {v30 .. v33}, Lcom/rizal/via/editor/ResDecoder/IO/ۣۨۤ;->۟ۢۨ۟۠([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v5, v30

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private processFile()V
    .registers 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object v0, v9

    new-instance v4, Lcom/rizal/via/editor/FileChooser;

    move-object v8, v4

    move-object v4, v8

    move-object v5, v8

    move-object v6, v0

    invoke-direct {v5, v6}, Lcom/rizal/via/editor/FileChooser;-><init>(Landroid/app/Activity;)V

    move-object v2, v4

    move-object v4, v2

    new-instance v5, Lcom/rizal/via/editor/MainActivity$100000000;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    move-object v7, v0

    invoke-direct {v6, v7}, Lcom/rizal/via/editor/MainActivity$100000000;-><init>(Lcom/rizal/via/editor/MainActivity;)V

    invoke-virtual {v4, v5}, Lcom/rizal/via/editor/FileChooser;->setFileListener(Lcom/rizal/via/editor/FileChooser$FileSelectedListener;)Lcom/rizal/via/editor/FileChooser;

    move-result-object v4

    move-object v4, v2

    sget-object v39, Lcom/rizal/via/editor/MainActivity;->short:[S

    const v42, 0x1abd24

    const-string v38, "\u06e4\u06e0\u06e6"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v42, v42, v38

    const v40, 0x1aaed1

    const-string v38, "\u06e1\u06e3\u06e1"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v40, v40, v38

    const v41, 0x1ac16b

    const-string v38, "\u06e6\u06e0\u06e8"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v41, v41, v38

    invoke-static/range {v39 .. v42}, Lorg/jf/dexlib2/iface/reference/۟ۢۤۨ۠;->ۣۣ۟۟۟([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v5, v39

    invoke-virtual {v4, v5}, Lcom/rizal/via/editor/FileChooser;->setExtension(Ljava/lang/String;)V

    move-object v4, v2

    invoke-virtual {v4}, Lcom/rizal/via/editor/FileChooser;->showDialog()V

    return-void
.end method

.method public static showMessage(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;
    .registers 61

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v1, v9

    new-instance v4, Landroid/app/AlertDialog$Builder;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    move-object v6, v0

    invoke-direct {v5, v6}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    move-object v5, v1

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    sget-object v41, Lcom/rizal/via/editor/MainActivity;->short:[S

    const v44, 0x1ac8f5

    const-string v40, "\u06e6\u06e3\u06e6"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v44, v44, v40

    const v42, 0x1abad1

    const-string v40, "\u06e4\u06e8\u06e6"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v42, v42, v40

    const v43, 0x1aaac3

    const-string v40, "\u06e0\u06df\u06e0"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v43, v43, v40

    invoke-static/range {v41 .. v44}, Lcom/rizal/arsceditor/ResDecoder/data/value/۠۠ۨۢ;->۟ۥۣ۟ۤ([SIII)Ljava/lang/String;

    move-result-object v41

    move-object/from16 v5, v41

    const/4 v6, 0x0

    check-cast v6, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v4, v5, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    sget-object v32, Lcom/rizal/via/editor/MainActivity;->short:[S

    const v35, 0x1aa7df

    const-string v31, "\u06e0\u06e7\u06e5"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v35, v35, v31

    const v33, 0x1ac23c

    const-string v31, "\u06e6\u06e5\u06e8"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v33, v33, v31

    const v34, 0x1aaae7

    const-string v31, "\u06e0\u06e0\u06e2"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v34, v34, v31

    invoke-static/range {v32 .. v35}, Lcom/gmail/heagoo/b/۟ۦۤۦۦ;->ۥۨۥ([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v5, v32

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    move-object v0, v4

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 62
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    invoke-static {v9}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->md(I)I

    move-result v0

    invoke-virtual {v9, v0}, Lcom/rizal/via/editor/MainActivity;->setTheme(I)V

    move-object v0, v9

    move-object v1, v10

    move-object v3, v0

    move-object v4, v1

    invoke-super {v3, v4}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {v9}, Lcom/rizal/via/editor/MainActivity;->AB()V

    move-object v3, v0

    const v4, 0x7f03012d

    invoke-virtual {v3, v4}, Lcom/rizal/via/editor/MainActivity;->setContentView(I)V

    move-object v3, v0

    move-object v4, v0

    const v5, 0x7f0d02b8

    invoke-virtual {v4, v5}, Lcom/rizal/via/editor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity;->textCategory:Landroid/widget/Button;

    move-object v3, v0

    move-object v4, v0

    const v5, 0x7f0d02b9

    invoke-virtual {v4, v5}, Lcom/rizal/via/editor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity;->textConfig:Landroid/widget/Button;

    move-object v3, v0

    move-object v4, v0

    const v5, 0x7f0d02b7

    invoke-virtual {v4, v5}, Lcom/rizal/via/editor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ListView;

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity;->stringListView:Landroid/widget/ListView;

    move-object v3, v0

    move-object v4, v0

    const v5, 0x7f0d02b6

    invoke-virtual {v4, v5}, Lcom/rizal/via/editor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity;->info:Landroid/widget/TextView;

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity;->textCategory:Landroid/widget/Button;

    move-object v4, v0

    iget-object v4, v4, Lcom/rizal/via/editor/MainActivity;->textWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v3, v4}, Landroid/widget/Button;->addTextChangedListener(Landroid/text/TextWatcher;)V

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity;->textConfig:Landroid/widget/Button;

    move-object v4, v0

    iget-object v4, v4, Lcom/rizal/via/editor/MainActivity;->textWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v3, v4}, Landroid/widget/Button;->addTextChangedListener(Landroid/text/TextWatcher;)V

    move-object v3, v0

    new-instance v4, Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    move-object v8, v4

    move-object v4, v8

    move-object v5, v8

    move-object v6, v0

    move-object v7, v0

    invoke-direct {v5, v6, v7}, Lcom/rizal/via/editor/MainActivity$stringListAdapter;-><init>(Lcom/rizal/via/editor/MainActivity;Landroid/content/Context;)V

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity;->mAdapter:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity;->stringListView:Landroid/widget/ListView;

    move-object v4, v0

    iget-object v4, v4, Lcom/rizal/via/editor/MainActivity;->mAdapter:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    invoke-virtual {v3, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    move-object v3, v0

    invoke-direct {v3}, Lcom/rizal/via/editor/MainActivity;->processFile()V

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
    invoke-virtual {v1}, Lcom/rizal/via/editor/MainActivity;->finish()V

    const/4 v0, 0x1

    goto :goto_c

    :pswitch_data_12
    .packed-switch 0x102002c
        :pswitch_d
    .end packed-switch
.end method

.method public rizalCari(Landroid/view/View;)V
    .registers 63
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    move-object v0, v10

    move-object v1, v11

    new-instance v5, Lcom/rizal/via/editor/SearchString;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    move-object v7, v0

    move-object v8, v0

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-direct {v6, v7, v8}, Lcom/rizal/via/editor/SearchString;-><init>(Landroid/content/Context;Ljava/util/List;)V

    move-object v3, v5

    move-object v5, v3

    invoke-virtual {v5}, Lcom/rizal/via/editor/SearchString;->search()V

    return-void
.end method

.method public rizalDevault(Landroid/view/View;)V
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

    new-instance v3, Landroid/app/AlertDialog$Builder;

    move-object v8, v3

    move-object v3, v8

    move-object v4, v8

    move-object v5, v0

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, ""

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    sget-object v4, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    sget-object v5, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    check-cast v4, [Ljava/lang/String;

    new-instance v5, Lcom/rizal/via/editor/MainActivity$100000002;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    move-object v7, v0

    invoke-direct {v6, v7}, Lcom/rizal/via/editor/MainActivity$100000002;-><init>(Lcom/rizal/via/editor/MainActivity;)V

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public rizalSave(Landroid/view/View;)V
    .registers 64
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v12, p1

    move-object/from16 v11, p0

    move-object v0, v11

    move-object v1, v12

    new-instance v5, Lcom/rizal/via/editor/MainActivity$SaveFileTask;

    move-object v10, v5

    move-object v5, v10

    move-object v6, v10

    move-object v7, v0

    invoke-direct {v6, v7}, Lcom/rizal/via/editor/MainActivity$SaveFileTask;-><init>(Lcom/rizal/via/editor/MainActivity;)V

    move-object v3, v5

    move-object v5, v3

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    const/4 v8, 0x0

    sget-object v44, Lcom/rizal/via/editor/MainActivity;->short:[S

    const v47, 0x1abfe0

    const-string v43, "\u06e3\u06e5\u06e5"

    invoke-static/range {v43 .. v43}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v43

    xor-int v47, v47, v43

    const v45, 0x1abdf6

    const-string v43, "\u06e5\u06e1\u06e8"

    invoke-static/range {v43 .. v43}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v43

    xor-int v45, v45, v43

    const v46, 0x1abafb

    const-string v43, "\u06e4\u06e8\u06e0"

    invoke-static/range {v43 .. v43}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v43

    xor-int v46, v46, v43

    invoke-static/range {v44 .. v47}, Landroid/arch/core/ۣ۟۟۠ۡ;->ۨۨۥۧ([SIII)Ljava/lang/String;

    move-result-object v44

    move-object/from16 v9, v44

    aput-object v9, v7, v8

    invoke-virtual {v5, v6}, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v5

    return-void
.end method

.method public rizalStr(Landroid/view/View;)V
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

    new-instance v3, Landroid/app/AlertDialog$Builder;

    move-object v8, v3

    move-object v3, v8

    move-object v4, v8

    move-object v5, v0

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, ""

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    sget-object v4, Lcom/rizal/via/editor/MainActivity;->Types:Ljava/util/List;

    sget-object v5, Lcom/rizal/via/editor/MainActivity;->Types:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    check-cast v4, [Ljava/lang/String;

    new-instance v5, Lcom/rizal/via/editor/MainActivity$100000001;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    move-object v7, v0

    invoke-direct {v6, v7}, Lcom/rizal/via/editor/MainActivity$100000001;-><init>(Lcom/rizal/via/editor/MainActivity;)V

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
