.class public Leditor/rizal/via/so/editor/MainActivity;
.super Landroid/app/Activity;

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leditor/rizal/via/so/editor/MainActivity$GetTask;,
        Leditor/rizal/via/so/editor/MainActivity$ParseTask;,
        Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;,
        Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;,
        Leditor/rizal/via/so/editor/MainActivity$100000011;,
        Leditor/rizal/via/so/editor/MainActivity$100000012;,
        Leditor/rizal/via/so/editor/MainActivity$100000013;,
        Leditor/rizal/via/so/editor/MainActivity$100000014;,
        Leditor/rizal/via/so/editor/MainActivity$100000015;,
        Leditor/rizal/via/so/editor/MainActivity$100000016;,
        Leditor/rizal/via/so/editor/MainActivity$100000017;,
        Leditor/rizal/via/so/editor/MainActivity$100000018;,
        Leditor/rizal/via/so/editor/MainActivity$100000019;,
        Leditor/rizal/via/so/editor/MainActivity$100000020;,
        Leditor/rizal/via/so/editor/MainActivity$100000021;,
        Leditor/rizal/via/so/editor/MainActivity$100000007;,
        Leditor/rizal/via/so/editor/MainActivity$100000008;,
        Leditor/rizal/via/so/editor/MainActivity$100000010;
    }
.end annotation

.field public static mTypes:Ljava/util/List;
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

.field private MyOnClickListener:Landroid/view/View$OnClickListener;

.field private RESOURCES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Leditor/rizal/via/so/editor/ResourceHelper;",
            ">;"
        }
    .end annotation
.end field

.field private final TVERY_LIGHT_BLUE:I

.field private final TVERY_LIGHT_GREY:I

.field private elfParser:Leditor/rizal/via/so/editor/Elf;

.field private filteredList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public isChanged:Z

.field private isOpened:Z

.field private lineNumbers:Z

.field public mAdapter:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

.field private openedFile:Ljava/lang/String;

.field private preferences:Landroid/content/SharedPreferences;

.field private searchField:Landroid/widget/EditText;

.field private searchPosition:I

.field private searchWatcher:Landroid/text/TextWatcher;

.field private searchWrap:Landroid/widget/LinearLayout;

.field public stringListView:Landroid/widget/ListView;

.field private textCategory:Landroid/widget/Button;

.field private textWatcher:Landroid/text/TextWatcher;

.field private toExit:Z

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

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x19f

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x610s
        0x631s
        0x622s
        0x631s
        0x638s
        0x63bs
        0x624s
        0x631s
        0x626s
        0x627s
        0x866s
        0x851s
        0x858s
        0x851s
        0x855s
        0x847s
        0x851s
        0x850s
        0x814s
        0x856s
        0x84ds
        0x814s
        0x866s
        0x85ds
        0x84es
        0x85fs
        0x85ds
        0x814s
        0x866s
        0x85ds
        0x84es
        0x855s
        0x858s
        0x850s
        0x85ds
        0x6cfs
        0x6ebs
        0x271s
        0x240s
        0x249s
        0x240s
        0x242s
        0x257s
        0x244s
        0x248s
        0x607s
        0x638s
        0x631s
        0x624s
        0x623s
        0x611s
        0x620s
        0x620s
        0x5cds
        0x5c2s
        0x5c8s
        0x5des
        0x5c3s
        0x5c5s
        0x5c8s
        0x582s
        0x5dfs
        0x5c9s
        0x5d8s
        0x5d8s
        0x5c5s
        0x5c2s
        0x5cbs
        0x5dfs
        0x582s
        0x5eds
        0x5fcs
        0x5fcs
        0x5e0s
        0x5e5s
        0x5efs
        0x5eds
        0x5f8s
        0x5e5s
        0x5e3s
        0x5e2s
        0x5f3s
        0x5e8s
        0x5e9s
        0x5f8s
        0x5eds
        0x5e5s
        0x5e0s
        0x5ffs
        0x5f3s
        0x5ffs
        0x5e9s
        0x5f8s
        0x5f8s
        0x5e5s
        0x5e2s
        0x5ebs
        0x5ffs
        0x643s
        0x652s
        0x650s
        0x658s
        0x652s
        0x654s
        0x656s
        0x609s
        0x68ds
        0x6a5s
        0x6ads
        0x6afs
        0x6b2s
        0x6b9s
        0x6e0s
        0x6afs
        0x6b6s
        0x6a5s
        0x6b2s
        0x6a6s
        0x6acs
        0x6afs
        0x6b7s
        0x6e1s
        0x4c7s
        0x49as
        0x486s
        0x5aas
        0x58es
        0xbbds
        0xb8as
        0xb8as
        0xb97s
        0xb8as
        0x1d5s
        0x1e6s
        0x1f1s
        0x1b4s
        0x1eds
        0x1fbs
        0x1e1s
        0x1b4s
        0x1e7s
        0x1e1s
        0x1e6s
        0x1f1s
        0x1b4s
        0x1eds
        0x1fbs
        0x1e1s
        0x1b4s
        0x1e3s
        0x1f5s
        0x1fas
        0x1e0s
        0x1b4s
        0x1e0s
        0x1fbs
        0x1b4s
        0x1e7s
        0x1f5s
        0x1e2s
        0x1f1s
        0x1abs
        0x353s
        0x377s
        0x3a6s
        0x387s
        0x3aes
        0x3a3s
        0x3aes
        0x2dds
        0x2f5s
        0x2bas
        0x2ees
        0x2f5s
        0x2bas
        0x2f6s
        0x2f3s
        0x2f4s
        0x2ffs
        0x2a4s
        0x280s
        0x2e5s
        0x2c7s
        0x2c8s
        0x2c5s
        0x2c3s
        0x2cas
        0x723s
        0x715s
        0x71cs
        0x715s
        0x713s
        0x704s
        0x750s
        0x736s
        0x719s
        0x71cs
        0x715s
        0x750s
        0x75es
        0x703s
        0x71fs
        0xa3cs
        0xa18s
        0x90es
        0x922s
        0x93ds
        0x934s
        0x96ds
        0x939s
        0x928s
        0x935s
        0x939s
        0x1cds
        0x1c2s
        0x1c8s
        0x1des
        0x1c3s
        0x1c5s
        0x1c8s
        0x182s
        0x1dcs
        0x1c9s
        0x1des
        0x1c1s
        0x1c5s
        0x1dfs
        0x1dfs
        0x1c5s
        0x1c3s
        0x1c2s
        0x182s
        0xcc6s
        0xcd1s
        0xcd5s
        0xcd0s
        0xccbs
        0xcd1s
        0xcccs
        0xcc0s
        0xcd1s
        0xcc6s
        0xcdas
        0xcd5s
        0xcd8s
        0xccbs
        0xcc7s
        0xcc0s
        0xcdbs
        0xcc6s
        0xcd5s
        0xcd3s
        0xcd1s
        0x299s
        0x29cs
        0x287s
        0x29as
        0x28bs
        0x291s
        0x28bs
        0x296s
        0x29as
        0x28bs
        0x29cs
        0x280s
        0x28fs
        0x282s
        0x291s
        0x29ds
        0x29as
        0x281s
        0x29cs
        0x28fs
        0x289s
        0x28bs
        0x261s
        0x27es
        0x26bs
        0x260s
        0x26bs
        0x26as
        0x251s
        0x268s
        0x267s
        0x262s
        0x26bs
        0x1f8s
        0x1e7s
        0x1f2s
        0x1f9s
        0x1f2s
        0x1f3s
        0x1c8s
        0x1f1s
        0x1fes
        0x1fbs
        0x1f2s
        0x5f6s
        0x5c3s
        0x5d4s
        0x5cbs
        0x5cfs
        0x5d5s
        0x5d5s
        0x5cfs
        0x5c9s
        0x5c8s
        0x482s
        0x495s
        0x491s
        0x494s
        0x48fs
        0x495s
        0x488s
        0x484s
        0x495s
        0x482s
        0x49es
        0x491s
        0x49cs
        0x48fs
        0x483s
        0x484s
        0x49fs
        0x482s
        0x491s
        0x497s
        0x495s
        0x905s
        0x900s
        0x91bs
        0x906s
        0x917s
        0x90ds
        0x917s
        0x90as
        0x906s
        0x917s
        0x900s
        0x91cs
        0x913s
        0x91es
        0x90ds
        0x901s
        0x906s
        0x91ds
        0x900s
        0x913s
        0x915s
        0x917s
        0x8a3s
        0x8bcs
        0x8a9s
        0x8a2s
        0x8a9s
        0x8a8s
        0x893s
        0x8aas
        0x8a5s
        0x8a0s
        0x8a9s
        0x1c3s
        0x1ccs
        0x1c9s
        0x1d0s
        0x1c2s
        0x1cfs
        0x1c1s
        0x1d2s
        0x1c4s
        0xae0s
        0xaccs
        0xad3s
        0xacas
        0xac6s
        0xac7s
        0xa83s
        0xaf7s
        0xac6s
        0xadbs
        0xad7s
        0xcd5s
        0xcdas
        0xcdfs
        0xcc6s
        0xcd4s
        0xcd9s
        0xcd7s
        0xcc4s
        0xcd2s
        0x9bds
        0x991s
        0x98es
        0x997s
        0x99bs
        0x99as
        0x9des
        0x9aas
        0x99bs
        0x986s
        0x98as
        0xc6ds
        0xc5cs
        0xc5es
        0xc56s
        0xc5cs
        0xc5as
        0xc58s
        0xc1ds
        0xc78s
        0xc59s
        0xc54s
        0xc49s
        0xc52s
        0xc4fs
    .end array-data
.end method

.method public constructor <init>()V
    .registers 60

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v2, v0

    invoke-direct {v2}, Landroid/app/Activity;-><init>()V

    move-object v2, v0

    const/16 v3, 0x64

    const/16 v4, 0x33

    const/16 v5, 0xcc

    const/16 v6, 0xff

    invoke-static {v3, v4, v5, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    iput v3, v2, Leditor/rizal/via/so/editor/MainActivity;->TVERY_LIGHT_BLUE:I

    move-object v2, v0

    const/16 v3, 0x32

    const/16 v4, 0xcc

    const/16 v5, 0xcc

    const/16 v6, 0xcc

    invoke-static {v3, v4, v5, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    iput v3, v2, Leditor/rizal/via/so/editor/MainActivity;->TVERY_LIGHT_GREY:I

    move-object v2, v0

    new-instance v3, Ljava/util/ArrayList;

    move-object v7, v3

    move-object v3, v7

    move-object v4, v7

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object v2, v0

    new-instance v3, Ljava/util/ArrayList;

    move-object v7, v3

    move-object v3, v7

    move-object v4, v7

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Leditor/rizal/via/so/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object v2, v0

    new-instance v3, Ljava/util/ArrayList;

    move-object v7, v3

    move-object v3, v7

    move-object v4, v7

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Leditor/rizal/via/so/editor/MainActivity;->filteredList:Ljava/util/List;

    move-object v2, v0

    const/4 v3, 0x0

    iput v3, v2, Leditor/rizal/via/so/editor/MainActivity;->searchPosition:I

    move-object v2, v0

    const/4 v3, 0x0

    iput-boolean v3, v2, Leditor/rizal/via/so/editor/MainActivity;->isOpened:Z

    move-object v2, v0

    new-instance v3, Leditor/rizal/via/so/editor/MainActivity$100000007;

    move-object v7, v3

    move-object v3, v7

    move-object v4, v7

    move-object v5, v0

    invoke-direct {v4, v5}, Leditor/rizal/via/so/editor/MainActivity$100000007;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    iput-object v3, v2, Leditor/rizal/via/so/editor/MainActivity;->textWatcher:Landroid/text/TextWatcher;

    move-object v2, v0

    new-instance v3, Leditor/rizal/via/so/editor/MainActivity$100000008;

    move-object v7, v3

    move-object v3, v7

    move-object v4, v7

    move-object v5, v0

    invoke-direct {v4, v5}, Leditor/rizal/via/so/editor/MainActivity$100000008;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    iput-object v3, v2, Leditor/rizal/via/so/editor/MainActivity;->searchWatcher:Landroid/text/TextWatcher;

    move-object v2, v0

    new-instance v3, Leditor/rizal/via/so/editor/MainActivity$100000010;

    move-object v7, v3

    move-object v3, v7

    move-object v4, v7

    move-object v5, v0

    invoke-direct {v4, v5}, Leditor/rizal/via/so/editor/MainActivity$100000010;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    iput-object v3, v2, Leditor/rizal/via/so/editor/MainActivity;->MyOnClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method private AB()V
    .registers 59

    move-object/from16 v7, p0

    const/4 v6, 0x1

    invoke-virtual {v7}, Leditor/rizal/via/so/editor/MainActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {v7}, Leditor/rizal/via/so/editor/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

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

    const v4, 0x7f070304

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {v1, v2, v3}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;Landroid/app/ActionBar$LayoutParams;)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    return-void
.end method

.method public static InputStream2ByteArray(Ljava/io/InputStream;)[B
    .registers 63
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v11, p0

    move-object v0, v11

    const/16 v6, 0x800

    new-array v6, v6, [B

    move-object v3, v6

    new-instance v6, Ljava/io/ByteArrayOutputStream;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object v4, v6

    :goto_11
    move-object v6, v0

    move-object v7, v3

    invoke-virtual {v6, v7}, Ljava/io/InputStream;->read([B)I

    move-result v6

    move v10, v6

    move v6, v10

    move v7, v10

    move v2, v7

    const/4 v7, -0x1

    if-ne v6, v7, :cond_29

    move-object v6, v4

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->close()V

    move-object v6, v4

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    move-object v0, v6

    return-object v0

    :cond_29
    move-object v6, v4

    move-object v7, v3

    const/4 v8, 0x0

    move v9, v2

    invoke-virtual {v6, v7, v8, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_11
.end method

.method private RizalMM()V
    .registers 60
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v8, p0

    move-object v0, v8

    new-instance v2, Landroid/app/AlertDialog$Builder;

    move-object v7, v2

    move-object v2, v7

    move-object v3, v7

    move-object v4, v0

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, ""

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    sget-object v3, Leditor/rizal/via/so/editor/MainActivity;->mTypes:Ljava/util/List;

    sget-object v4, Leditor/rizal/via/so/editor/MainActivity;->mTypes:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    new-instance v4, Leditor/rizal/via/so/editor/MainActivity$100000021;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    move-object v6, v0

    invoke-direct {v5, v6}, Leditor/rizal/via/so/editor/MainActivity$100000021;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private aboutDialog()V
    .registers 60
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v8, p0

    move-object v0, v8

    new-instance v2, Landroid/app/AlertDialog$Builder;

    move-object v7, v2

    move-object v2, v7

    move-object v3, v7

    move-object v4, v0

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    sget-object v40, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v43, 0x1aadcb

    const-string v39, "\u06e0\u06e6\u06e5"

    invoke-static/range {v39 .. v39}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v39

    xor-int v43, v43, v39

    const v41, 0x1ac96c

    const-string v39, "\u06e8\u06e4\u06e8"

    invoke-static/range {v39 .. v39}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v39

    xor-int v41, v41, v39

    const v42, 0x1ac222

    const-string v39, "\u06e6\u06e6\u06e8"

    invoke-static/range {v39 .. v39}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v39

    xor-int v42, v42, v39

    invoke-static/range {v40 .. v43}, Lcom/google/common/collect/ۨۥۥ;->ۧۢۡۤ([SIII)Ljava/lang/String;

    move-result-object v40

    move-object/from16 v3, v40

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    sget-object v27, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v30, 0x1acdf1

    const-string v26, "\u06e7\u06e5\u06e3"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0x1aba6b

    const-string v26, "\u06e4\u06e4\u06e1"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x1ac27c

    const-string v26, "\u06e6\u06e8\u06e7"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Lcom/gmail/heagoo/apkeditor/util/ۦۤ۟۠;->۟۟ۨۥۤ([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v3, v27

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    sget-object v22, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v25, 0x1ac742

    const-string v21, "\u06e6\u06e3\u06df"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v25, v25, v21

    const v23, 0x1aaea2

    const-string v21, "\u06e1\u06df\u06df"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v23, v23, v21

    const v24, 0x1ababf

    const-string v21, "\u06e4\u06e7\u06e0"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v24, v24, v21

    invoke-static/range {v22 .. v25}, Landroid/support/print/۟ۥ۟ۧ۟;->ۨۡ۠ۨ([SIII)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v3, v22

    const/4 v4, 0x0

    check-cast v4, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    sget-object v38, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v41, 0x1aa907

    const-string v37, "\u06e0\u06e2\u06e4"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v41, v41, v37

    const v39, 0x1ac8ea

    const-string v37, "\u06e8\u06df\u06e6"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v39, v39, v37

    const v40, 0x1ac5ce

    const-string v37, "\u06e7\u06e5\u06e4"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v40, v40, v37

    invoke-static/range {v38 .. v41}, Landroid/support/v4/view/accessibility/ۣۨ۠۠;->۟۠۟ۢۢ([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v3, v38

    new-instance v4, Leditor/rizal/via/so/editor/MainActivity$100000015;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    move-object v6, v0

    invoke-direct {v5, v6}, Leditor/rizal/via/so/editor/MainActivity$100000015;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    sget-object v23, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v26, 0x1aa929

    const-string v22, "\u06e1\u06e7\u06df"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v26, v26, v22

    const v24, 0x1abaaf

    const-string v22, "\u06e4\u06e5\u06e3"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v24, v24, v22

    const v25, 0x1ab32a

    const-string v22, "\u06e2\u06e6\u06e6"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v25, v25, v22

    invoke-static/range {v23 .. v26}, Lnet/lingala/zip4j/exception/ۥ۠ۧۢ;->۟ۦ۠ۥۢ([SIII)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v3, v23

    new-instance v4, Leditor/rizal/via/so/editor/MainActivity$100000016;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    move-object v6, v0

    invoke-direct {v5, v6}, Leditor/rizal/via/so/editor/MainActivity$100000016;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method static synthetic access$1000040(Leditor/rizal/via/so/editor/MainActivity;)Z
    .registers 5

    move-object v0, p0

    move-object v3, v0

    invoke-direct {v3}, Leditor/rizal/via/so/editor/MainActivity;->checkChanged()Z

    move-result v3

    move v0, v3

    return v0
.end method

.method static synthetic access$1000041(Leditor/rizal/via/so/editor/MainActivity;)V
    .registers 5

    move-object v0, p0

    move-object v3, v0

    invoke-direct {v3}, Leditor/rizal/via/so/editor/MainActivity;->initList()V

    return-void
.end method

.method static synthetic access$1000044(Leditor/rizal/via/so/editor/MainActivity;I)V
    .registers 8

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    invoke-direct {v4, v5}, Leditor/rizal/via/so/editor/MainActivity;->scroll(I)V

    return-void
.end method

.method static synthetic access$1000046(Leditor/rizal/via/so/editor/MainActivity;IZ)V
    .registers 11

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v5, v0

    move v6, v1

    move v7, v2

    invoke-direct {v5, v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->scroll(IZ)V

    return-void
.end method

.method static synthetic access$1000048(Leditor/rizal/via/so/editor/MainActivity;Ljava/io/InputStream;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    invoke-direct {v4, v5}, Leditor/rizal/via/so/editor/MainActivity;->open(Ljava/io/InputStream;)V

    return-void
.end method

.method static synthetic access$L1000000(Leditor/rizal/via/so/editor/MainActivity;)I
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget v3, v3, Leditor/rizal/via/so/editor/MainActivity;->TVERY_LIGHT_BLUE:I

    move v0, v3

    return v0
.end method

.method static synthetic access$L1000001(Leditor/rizal/via/so/editor/MainActivity;)I
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget v3, v3, Leditor/rizal/via/so/editor/MainActivity;->TVERY_LIGHT_GREY:I

    move v0, v3

    return v0
.end method

.method static synthetic access$L1000018(Leditor/rizal/via/so/editor/MainActivity;)Leditor/rizal/via/so/editor/Elf;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->elfParser:Leditor/rizal/via/so/editor/Elf;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$L1000019(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/Map;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->RESOURCES:Ljava/util/Map;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$L1000020(Leditor/rizal/via/so/editor/MainActivity;)Landroid/widget/Button;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->textCategory:Landroid/widget/Button;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$L1000022(Leditor/rizal/via/so/editor/MainActivity;)Landroid/widget/EditText;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->searchField:Landroid/widget/EditText;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$L1000023(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/List;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->filteredList:Ljava/util/List;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$L1000024(Leditor/rizal/via/so/editor/MainActivity;)I
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget v3, v3, Leditor/rizal/via/so/editor/MainActivity;->searchPosition:I

    move v0, v3

    return v0
.end method

.method static synthetic access$L1000025(Leditor/rizal/via/so/editor/MainActivity;)Z
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-boolean v3, v3, Leditor/rizal/via/so/editor/MainActivity;->isOpened:Z

    move v0, v3

    return v0
.end method

.method static synthetic access$L1000027(Leditor/rizal/via/so/editor/MainActivity;)Z
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-boolean v3, v3, Leditor/rizal/via/so/editor/MainActivity;->lineNumbers:Z

    move v0, v3

    return v0
.end method

.method static synthetic access$L1000028(Leditor/rizal/via/so/editor/MainActivity;)Ljava/lang/String;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->openedFile:Ljava/lang/String;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$S1000000(Leditor/rizal/via/so/editor/MainActivity;I)V
    .registers 8

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    iput v5, v4, Leditor/rizal/via/so/editor/MainActivity;->TVERY_LIGHT_BLUE:I

    return-void
.end method

.method static synthetic access$S1000001(Leditor/rizal/via/so/editor/MainActivity;I)V
    .registers 8

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    iput v5, v4, Leditor/rizal/via/so/editor/MainActivity;->TVERY_LIGHT_GREY:I

    return-void
.end method

.method static synthetic access$S1000018(Leditor/rizal/via/so/editor/MainActivity;Leditor/rizal/via/so/editor/Elf;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity;->elfParser:Leditor/rizal/via/so/editor/Elf;

    return-void
.end method

.method static synthetic access$S1000019(Leditor/rizal/via/so/editor/MainActivity;Ljava/util/Map;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity;->RESOURCES:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$S1000020(Leditor/rizal/via/so/editor/MainActivity;Landroid/widget/Button;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity;->textCategory:Landroid/widget/Button;

    return-void
.end method

.method static synthetic access$S1000022(Leditor/rizal/via/so/editor/MainActivity;Landroid/widget/EditText;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity;->searchField:Landroid/widget/EditText;

    return-void
.end method

.method static synthetic access$S1000023(Leditor/rizal/via/so/editor/MainActivity;Ljava/util/List;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity;->filteredList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$S1000024(Leditor/rizal/via/so/editor/MainActivity;I)V
    .registers 8

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    iput v5, v4, Leditor/rizal/via/so/editor/MainActivity;->searchPosition:I

    return-void
.end method

.method static synthetic access$S1000025(Leditor/rizal/via/so/editor/MainActivity;Z)V
    .registers 8

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    iput-boolean v5, v4, Leditor/rizal/via/so/editor/MainActivity;->isOpened:Z

    return-void
.end method

.method static synthetic access$S1000027(Leditor/rizal/via/so/editor/MainActivity;Z)V
    .registers 8

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    iput-boolean v5, v4, Leditor/rizal/via/so/editor/MainActivity;->lineNumbers:Z

    return-void
.end method

.method static synthetic access$S1000028(Leditor/rizal/via/so/editor/MainActivity;Ljava/lang/String;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity;->openedFile:Ljava/lang/String;

    return-void
.end method

.method public static base64decode(Ljava/lang/String;)Ljava/lang/String;
    .registers 60

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v4, v0

    :try_start_4
    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {v4, v5}, Landroid/util/Base64;->decode([BI)[B

    move-result-object v4

    move-object v2, v4

    new-instance v4, Ljava/lang/String;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    move-object v6, v2

    invoke-direct {v5, v6}, Ljava/lang/String;-><init>([B)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_17} :catch_19

    move-object v0, v4

    :goto_18
    return-object v0

    :catch_19
    move-exception v4

    move-object v2, v4

    const/4 v4, 0x0

    check-cast v4, Ljava/lang/String;

    move-object v0, v4

    goto :goto_18
.end method

.method private checkChanged()Z
    .registers 60

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity;->txtTranslated:Ljava/util/List;

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v2, v6

    :cond_d
    move-object v6, v2

    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_17

    const/4 v6, 0x0

    move v0, v6

    :goto_16
    return v0

    :cond_17
    move-object v6, v2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object v4, v6

    move-object v6, v4

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d

    const/4 v6, 0x1

    move v0, v6

    goto :goto_16
.end method

.method private goToSettings()V
    .registers 62
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v10, p0

    move-object v0, v10

    new-instance v4, Landroid/content/Intent;

    move-object v9, v4

    move-object v4, v9

    move-object v5, v9

    sget-object v30, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v33, 0x1aab64

    const-string v29, "\u06e1\u06e1\u06e8"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v33, v33, v29

    const v31, 0xdbd7

    const-string v29, "\u06df\u06e1"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v31, v31, v29

    const v32, 0x1ab6f0

    const-string v29, "\u06e3\u06e6\u06e0"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v32, v32, v29

    invoke-static/range {v30 .. v33}, Lorg2/jf/baksmali/Adaptors/Debug/۠ۦۣۨ;->ۦۧۦۣ([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v6, v30

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v9, v7

    move-object v7, v9

    move-object v8, v9

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v39, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v42, 0x1ac452

    const-string v38, "\u06e6\u06e8\u06e3"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v42, v42, v38

    const v40, 0x1ac1cb

    const-string v38, "\u06e6\u06e2\u06e5"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v40, v40, v38

    const v41, 0x1aaf73

    const-string v38, "\u06e1\u06e7\u06e1"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v41, v41, v38

    invoke-static/range {v39 .. v42}, Lcom/google2/common/base/۟ۡۤ۠ۨ;->ۨۧۢ۟([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v8, v39

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    move-object v8, v0

    invoke-virtual {v8}, Leditor/rizal/via/so/editor/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    move-object v2, v4

    move-object v4, v0

    move-object v5, v2

    invoke-virtual {v4, v5}, Leditor/rizal/via/so/editor/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private initList()V
    .registers 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object v0, v6

    const/4 v4, 0x0

    move v2, v4

    :goto_5
    move v4, v2

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lt v4, v5, :cond_10

    return-void

    :cond_10
    move-object v4, v0

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity;->txtTranslated:Ljava/util/List;

    const-string v5, ""

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_5
.end method

.method private open(Ljava/io/InputStream;)V
    .registers 65
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")V"
        }
    .end annotation

    move-object/from16 v13, p1

    move-object/from16 v12, p0

    move-object v0, v12

    move-object v1, v13

    new-instance v6, Leditor/rizal/via/so/editor/MainActivity$ParseTask;

    move-object v11, v6

    move-object v6, v11

    move-object v7, v11

    move-object v8, v0

    invoke-direct {v7, v8}, Leditor/rizal/via/so/editor/MainActivity$ParseTask;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    move-object v3, v6

    move-object v6, v3

    const/4 v7, 0x1

    :try_start_12
    new-array v7, v7, [Ljava/io/InputStream;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    const/4 v9, 0x0

    move-object v10, v1

    aput-object v10, v8, v9

    invoke-virtual {v6, v7}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_1e
    .catch Ljava/lang/OutOfMemoryError; {:try_start_12 .. :try_end_1e} :catch_43
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_1e} :catch_78

    move-result-object v6

    new-instance v6, Leditor/rizal/via/so/editor/MainActivity$GetTask;

    move-object v11, v6

    move-object v6, v11

    move-object v7, v11

    move-object v8, v0

    invoke-direct {v7, v8}, Leditor/rizal/via/so/editor/MainActivity$GetTask;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    move-object v4, v6

    move-object v6, v4

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/String;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    const/4 v9, 0x0

    move-object v10, v0

    iget-object v10, v10, Leditor/rizal/via/so/editor/MainActivity;->textCategory:Landroid/widget/Button;

    invoke-virtual {v10}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-virtual {v6, v7}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v6

    :goto_42
    return-void

    :catch_43
    move-exception v6

    move-object v4, v6

    move-object v6, v0

    sget-object v22, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v25, 0x1ac389

    const-string v21, "\u06e7\u06e1\u06e3"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v25, v25, v21

    const v23, 0x1ac234

    const-string v21, "\u06e6\u06e8\u06e0"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v23, v23, v21

    const v24, 0x1abdf2

    const-string v21, "\u06e5\u06e2\u06df"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v24, v24, v21

    invoke-static/range {v22 .. v25}, Lorg2/jf/baksmali/Adaptors/Format/ۥ۟ۧۢ;->ۤۡۡۢ([SIII)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v7, v22

    invoke-static {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->showMessage(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v6

    goto :goto_42

    :catch_78
    move-exception v6

    move-object v4, v6

    move-object v6, v0

    move-object v7, v4

    invoke-static {v7}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->showMessage(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v6

    goto :goto_42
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

    new-instance v4, Leditor/rizal/via/so/editor/util/FileChooser;

    move-object v8, v4

    move-object v4, v8

    move-object v5, v8

    move-object v6, v0

    invoke-direct {v5, v6}, Leditor/rizal/via/so/editor/util/FileChooser;-><init>(Landroid/app/Activity;)V

    move-object v2, v4

    move-object v4, v2

    new-instance v5, Leditor/rizal/via/so/editor/MainActivity$100000020;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    move-object v7, v0

    invoke-direct {v6, v7}, Leditor/rizal/via/so/editor/MainActivity$100000020;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    invoke-virtual {v4, v5}, Leditor/rizal/via/so/editor/util/FileChooser;->setFileListener(Leditor/rizal/via/so/editor/util/FileChooser$FileSelectedListener;)Leditor/rizal/via/so/editor/util/FileChooser;

    move-result-object v4

    move-object v4, v2

    sget-object v21, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v24, 0x1ab66d

    const-string v20, "\u06e2\u06e1\u06e3"

    invoke-static/range {v20 .. v20}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v20

    xor-int v24, v24, v20

    const v22, 0x1ac516

    const-string v20, "\u06e7\u06e2\u06e7"

    invoke-static/range {v20 .. v20}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v20

    xor-int v22, v22, v20

    const v23, 0x1ab340

    const-string v20, "\u06e2\u06e7\u06e8"

    invoke-static/range {v20 .. v20}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v20

    xor-int v23, v23, v20

    invoke-static/range {v21 .. v24}, Lorg/jf/baksmali/Adaptors/Format/ۥۨ۟ۢ;->۟ۦۨۥۢ([SIII)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v5, v21

    invoke-virtual {v4, v5}, Leditor/rizal/via/so/editor/util/FileChooser;->setExtension(Ljava/lang/String;)V

    move-object v4, v2

    invoke-virtual {v4}, Leditor/rizal/via/so/editor/util/FileChooser;->showDialog()V

    return-void
.end method

.method private scroll(I)V
    .registers 59
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    move/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move v1, v7

    move-object v3, v0

    move v4, v1

    const/4 v5, 0x1

    invoke-direct {v3, v4, v5}, Leditor/rizal/via/so/editor/MainActivity;->scroll(IZ)V

    return-void
.end method

.method private scroll(IZ)V
    .registers 65
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)V"
        }
    .end annotation

    move/from16 v13, p2

    move/from16 v12, p1

    move-object/from16 v11, p0

    move-object v0, v11

    move v1, v12

    move v2, v13

    new-instance v4, Landroid/os/Handler;

    move-object v10, v4

    move-object v4, v10

    move-object v5, v10

    invoke-direct {v5}, Landroid/os/Handler;-><init>()V

    new-instance v5, Leditor/rizal/via/so/editor/MainActivity$100000012;

    move-object v10, v5

    move-object v5, v10

    move-object v6, v10

    move-object v7, v0

    move v8, v1

    move v9, v2

    invoke-direct {v6, v7, v8, v9}, Leditor/rizal/via/so/editor/MainActivity$100000012;-><init>(Leditor/rizal/via/so/editor/MainActivity;IZ)V

    const/16 v6, 0x64

    int-to-long v6, v6

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v4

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

    sget-object v24, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v27, 0x1ac0ec

    const-string v23, "\u06e7\u06df\u06e1"

    invoke-static/range {v23 .. v23}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v23

    xor-int v27, v27, v23

    const v25, 0x1aaf01

    const-string v23, "\u06e1\u06e7\u06e2"

    invoke-static/range {v23 .. v23}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v23

    xor-int v25, v25, v23

    const v26, 0xdc83

    const-string v23, "\u06e4\u06e5"

    invoke-static/range {v23 .. v23}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v23

    xor-int v26, v26, v23

    invoke-static/range {v24 .. v27}, Landroid/widget/ۡۢۤۢ;->ۣ۟ۤۥۧ([SIII)Ljava/lang/String;

    move-result-object v24

    move-object/from16 v5, v24

    const/4 v6, 0x0

    check-cast v6, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v4, v5, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    sget-object v23, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v26, 0x1ace94

    const-string v22, "\u06e7\u06e2\u06e7"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v26, v26, v22

    const v24, 0x1aa71e

    const-string v22, "\u06df\u06e2\u06e4"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v24, v24, v22

    const v25, 0xdcfe

    const-string v22, "\u06e8\u06e3"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v25, v25, v22

    invoke-static/range {v23 .. v26}, Lorg/apache/commons/io/comparator/۟۠ۨۡ۟;->ۤۡۥۨ([SIII)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v5, v23

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    move-object v0, v4

    return-object v0
.end method

.method private showSaveDialog(Z)V
    .registers 63
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)V"
        }
    .end annotation

    move/from16 v11, p1

    move-object/from16 v10, p0

    move-object v0, v10

    move v1, v11

    new-instance v3, Landroid/app/AlertDialog$Builder;

    move-object v9, v3

    move-object v3, v9

    move-object v4, v9

    move-object v5, v0

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget-object v33, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v36, 0x1ac477

    const-string v32, "\u06e7\u06e6\u06e2"

    invoke-static/range {v32 .. v32}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v32

    xor-int v36, v36, v32

    const v34, 0x1ac142

    const-string v32, "\u06e6\u06e3\u06e3"

    invoke-static/range {v32 .. v32}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v32

    xor-int v34, v34, v32

    const v35, 0x1ac5b6

    const-string v32, "\u06e7\u06e4\u06e5"

    invoke-static/range {v32 .. v32}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v32

    xor-int v35, v35, v32

    invoke-static/range {v33 .. v36}, Lorg2/jf/dexlib2/dexbacked/value/ۣ۟ۦ;->۟ۢۦۨۧ([SIII)Ljava/lang/String;

    move-result-object v33

    move-object/from16 v4, v33

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    sget-object v18, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v21, 0x1aac3c

    const-string v17, "\u06e1\u06e4\u06e3"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v21, v21, v17

    const v19, 0x1aab63

    const-string v17, "\u06e0\u06e7\u06e8"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v19, v19, v17

    const v20, 0x1ab241

    const-string v17, "\u06e2\u06df\u06e0"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v20, v20, v17

    invoke-static/range {v18 .. v21}, Lcom/android/dx/cf/direct/۟ۧۧۤۥ;->۟۠ۢ۟ۡ([SIII)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v4, v18

    new-instance v5, Leditor/rizal/via/so/editor/MainActivity$100000013;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    move-object v7, v0

    move v8, v1

    invoke-direct {v6, v7, v8}, Leditor/rizal/via/so/editor/MainActivity$100000013;-><init>(Leditor/rizal/via/so/editor/MainActivity;Z)V

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    sget-object v23, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v26, 0x1aacaa

    const-string v22, "\u06e1\u06e5\u06e6"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v26, v26, v22

    const v24, 0x1ab3ba

    const-string v22, "\u06e2\u06e6\u06e2"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v24, v24, v22

    const v25, 0xdbe2

    const-string v22, "\u06df\u06df"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v25, v25, v22

    invoke-static/range {v23 .. v26}, Landroid/support/v4/view/animation/۟ۤۧۡۡ;->۟ۧ۠ۧۨ([SIII)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v4, v23

    new-instance v5, Leditor/rizal/via/so/editor/MainActivity$100000014;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    move-object v7, v0

    move v8, v1

    invoke-direct {v6, v7, v8}, Leditor/rizal/via/so/editor/MainActivity$100000014;-><init>(Leditor/rizal/via/so/editor/MainActivity;Z)V

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public RizalAbout(Landroid/view/View;)V
    .registers 57
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v5, p1

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v1, v5

    move-object v3, v0

    invoke-direct {v3}, Leditor/rizal/via/so/editor/MainActivity;->aboutDialog()V

    return-void
.end method

.method public RizalExit(Landroid/view/View;)V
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

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->searchWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    const/4 v4, 0x0

    if-ne v3, v4, :cond_18

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->searchWrap:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_18
    move-object v3, v0

    const/4 v4, 0x1

    iput-boolean v4, v3, Leditor/rizal/via/so/editor/MainActivity;->toExit:Z

    move-object v3, v0

    invoke-virtual {v3}, Leditor/rizal/via/so/editor/MainActivity;->finish()V

    return-void
.end method

.method public RizalGoto(Landroid/view/View;)V
    .registers 65
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v13, p1

    move-object/from16 v12, p0

    move-object v0, v12

    move-object v1, v13

    new-instance v5, Landroid/widget/EditText;

    move-object v11, v5

    move-object v5, v11

    move-object v6, v11

    move-object v7, v0

    invoke-direct {v6, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    move-object v3, v5

    move-object v5, v3

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setSingleLine(Z)V

    move-object v5, v3

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setInputType(I)V

    move-object v5, v3

    new-instance v6, Ljava/lang/StringBuffer;

    move-object v11, v6

    move-object v6, v11

    move-object v7, v11

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    sget-object v20, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v23, 0x1ab5ec

    const-string v19, "\u06e3\u06e2\u06e1"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v23, v23, v19

    const v21, 0x1ab787

    const-string v19, "\u06e3\u06e8\u06e6"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v21, v21, v19

    const v22, 0x1abe4b

    const-string v19, "\u06e5\u06e5\u06e8"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v22, v22, v19

    invoke-static/range {v20 .. v23}, Lcom/google2/common/collect/۟ۦۣۨۨ;->۟ۢۥۡۧ([SIII)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v8, v20

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    new-instance v5, Landroid/app/AlertDialog$Builder;

    move-object v11, v5

    move-object v5, v11

    move-object v6, v11

    move-object v7, v0

    invoke-direct {v6, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    move-object v6, v3

    invoke-virtual {v5, v6}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    sget-object v40, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v43, 0xdefa

    const-string v39, "\u06e3\u06e3"

    invoke-static/range {v39 .. v39}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v39

    xor-int v43, v43, v39

    const v41, 0x1aba83

    const-string v39, "\u06e4\u06e2\u06e8"

    invoke-static/range {v39 .. v39}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v39

    xor-int v41, v41, v39

    const v42, 0x1ac145

    const-string v39, "\u06e6\u06df\u06e8"

    invoke-static/range {v39 .. v39}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v39

    xor-int v42, v42, v39

    invoke-static/range {v40 .. v43}, Lorg/jf/dexlib2/immutable/util/ۣۡۢۦ;->۟۟ۢۥ([SIII)Ljava/lang/String;

    move-result-object v40

    move-object/from16 v6, v40

    invoke-virtual {v5, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    sget-object v29, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v32, 0x1ac0ef

    const-string v28, "\u06e6\u06e5\u06e3"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v32, v32, v28

    const v30, 0x1aba36

    const-string v28, "\u06e4\u06e5\u06e6"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v30, v30, v28

    const v31, 0x1aaedd

    const-string v28, "\u06e1\u06e2\u06e0"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v31, v31, v28

    invoke-static/range {v29 .. v32}, Lcom/android/apksig/apk/ۦۢۡۦ;->ۣ۠ۥۣ([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v6, v29

    new-instance v7, Leditor/rizal/via/so/editor/MainActivity$100000018;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    move-object v9, v0

    move-object v10, v3

    invoke-direct {v8, v9, v10}, Leditor/rizal/via/so/editor/MainActivity$100000018;-><init>(Leditor/rizal/via/so/editor/MainActivity;Landroid/widget/EditText;)V

    invoke-virtual {v5, v6, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    sget-object v27, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v30, 0xde38

    const-string v26, "\u06e5\u06e3"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0x1aba90

    const-string v26, "\u06e4\u06e2\u06e3"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x1aaeaf

    const-string v26, "\u06e1\u06e0\u06e8"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Landroid/support/v4/text/util/ۢۦۤۡ;->ۦ۠ۨ([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v6, v27

    const/4 v7, 0x0

    check-cast v7, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v5, v6, v7}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public RizalOpen(Landroid/view/View;)V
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

    invoke-direct {v3}, Leditor/rizal/via/so/editor/MainActivity;->processFile()V

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->textCategory:Landroid/widget/Button;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method public RizalOpened(Landroid/view/View;)V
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

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->openedFile:Ljava/lang/String;

    if-eqz v3, :cond_b5

    new-instance v3, Landroid/app/AlertDialog$Builder;

    move-object v8, v3

    move-object v3, v8

    move-object v4, v8

    move-object v5, v0

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget-object v19, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v22, 0x1aa9f3

    const-string v18, "\u06e1\u06df\u06e1"

    invoke-static/range {v18 .. v18}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v18

    xor-int v22, v22, v18

    const v20, 0x1ab957

    const-string v18, "\u06e4\u06e0\u06e8"

    invoke-static/range {v18 .. v18}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v18

    xor-int v20, v20, v18

    const v21, 0x1ac968

    const-string v18, "\u06e8\u06e4\u06e3"

    invoke-static/range {v18 .. v18}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v18

    xor-int v21, v21, v18

    invoke-static/range {v19 .. v22}, Lcom/gmail/heagoo/pngeditor/a/ۦۨۢۦ;->۟ۤۢۧ([SIII)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v4, v19

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    move-object v4, v0

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity;->openedFile:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    sget-object v48, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v51, 0x1acf3b

    const-string v47, "\u06e7\u06e1\u06e2"

    invoke-static/range {v47 .. v47}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v47

    xor-int v51, v51, v47

    const v49, 0x1aab96

    const-string v47, "\u06e0\u06e4\u06e0"

    invoke-static/range {v47 .. v47}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v47

    xor-int v49, v49, v47

    const v50, 0x1aba7c

    const-string v47, "\u06e4\u06e5\u06df"

    invoke-static/range {v47 .. v47}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v47

    xor-int v50, v50, v47

    invoke-static/range {v48 .. v51}, Lcom/rizalvia/apkeditor/pro/ۥۦ۟ۤ;->ۣ۟ۤۨۢ([SIII)Ljava/lang/String;

    move-result-object v48

    move-object/from16 v4, v48

    const/4 v5, 0x0

    check-cast v5, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    sget-object v29, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v32, 0x1ac060

    const-string v28, "\u06e8\u06e2\u06e7"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v32, v32, v28

    const v30, 0x1ab20a

    const-string v28, "\u06e2\u06e3\u06e7"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v30, v30, v28

    const v31, 0x1abe4d

    const-string v28, "\u06e5\u06e5\u06e4"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v31, v31, v28

    invoke-static/range {v29 .. v32}, Lcom/android/builder/png/۟ۡۦۦۣ;->۟ۡۧۦ۟([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v4, v29

    new-instance v5, Leditor/rizal/via/so/editor/MainActivity$100000019;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    move-object v7, v0

    invoke-direct {v6, v7}, Leditor/rizal/via/so/editor/MainActivity$100000019;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    :cond_b5
    return-void
.end method

.method public RizalSave(Landroid/view/View;)V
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

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Leditor/rizal/via/so/editor/MainActivity;->showSaveDialog(Z)V

    return-void
.end method

.method public RizalSearch(Landroid/view/View;)V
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

    move-object v1, v9

    move-object v2, v10

    move-object v4, v1

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity;->searchWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v4

    const/16 v5, 0x8

    if-ne v4, v5, :cond_31

    move-object v4, v1

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity;->searchWrap:Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v4, Landroid/os/Handler;

    move-object v8, v4

    move-object v4, v8

    move-object v5, v8

    invoke-direct {v5}, Landroid/os/Handler;-><init>()V

    new-instance v5, Leditor/rizal/via/so/editor/MainActivity$100000017;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    move-object v7, v1

    invoke-direct {v6, v7}, Leditor/rizal/via/so/editor/MainActivity$100000017;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    const/16 v6, 0x64

    int-to-long v6, v6

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v4

    :goto_30
    return-void

    :cond_31
    move-object v4, v1

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity;->searchWrap:Landroid/widget/LinearLayout;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    move-object v4, v1

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity;->searchField:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->clearFocus()V

    move-object v4, v1

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity;->filteredList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    move-object v4, v1

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity;->mAdapter:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    invoke-virtual {v4}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->notifyDataSetChanged()V

    goto :goto_30
.end method

.method public checkPerm(Landroid/app/Activity;[Ljava/lang/String;)V
    .registers 67
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v15, p2

    move-object/from16 v14, p1

    move-object/from16 v13, p0

    move-object v0, v13

    move-object v1, v14

    move-object v2, v15

    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x17

    if-lt v9, v10, :cond_96

    new-instance v9, Ljava/util/ArrayList;

    move-object v12, v9

    move-object v9, v12

    move-object v10, v12

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    move-object v4, v9

    move-object v9, v2

    move-object v5, v9

    const/4 v9, 0x0

    move v6, v9

    :goto_1c
    move v9, v6

    move-object v10, v5

    array-length v10, v10

    if-lt v9, v10, :cond_29

    move-object v9, v4

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_7f

    :goto_28
    return-void

    :cond_29
    move-object v9, v5

    move v10, v6

    aget-object v9, v9, v10

    move-object v7, v9

    new-instance v9, Ljava/lang/StringBuffer;

    move-object v12, v9

    move-object v9, v12

    move-object v10, v12

    invoke-direct {v10}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v38, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v41, 0x1aa633

    const-string v37, "\u06df\u06e4\u06e4"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v41, v41, v37

    const v39, 0x1aa790

    const-string v37, "\u06df\u06e1\u06e7"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v39, v39, v37

    const v40, 0x1aa7ae

    const-string v37, "\u06df\u06e5\u06e3"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v40, v40, v37

    invoke-static/range {v38 .. v41}, Landroid/support/mediacompat/ۡ۟ۧۦ;->۟ۢۢۥۦ([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v10, v38

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    move-object v10, v7

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    move-object v7, v9

    move-object v9, v1

    move-object v10, v7

    invoke-virtual {v9, v10}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v9

    const/4 v10, 0x0

    if-eq v9, v10, :cond_7c

    move-object v9, v4

    move-object v10, v7

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v9

    :cond_7c
    add-int/lit8 v6, v6, 0x1

    goto :goto_1c

    :cond_7f
    move-object v9, v4

    move-object v10, v4

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    new-array v10, v10, [Ljava/lang/String;

    invoke-interface {v9, v10}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Ljava/lang/String;

    move-object v7, v9

    move-object v9, v1

    move-object v10, v7

    const/16 v11, 0x65

    invoke-virtual {v9, v10, v11}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_28

    :cond_96
    goto :goto_28
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 65
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v13, p1

    move-object/from16 v12, p0

    invoke-static {v12}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->md(I)I

    move-result v0

    invoke-virtual {v12, v0}, Leditor/rizal/via/so/editor/MainActivity;->setTheme(I)V

    move-object v0, v12

    move-object v1, v13

    move-object v5, v0

    move-object v6, v0

    invoke-static {v6}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    iput-object v6, v5, Leditor/rizal/via/so/editor/MainActivity;->preferences:Landroid/content/SharedPreferences;

    move-object v5, v0

    move-object v6, v1

    invoke-super {v5, v6}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {v12}, Leditor/rizal/via/so/editor/MainActivity;->AB()V

    move-object v5, v0

    const v6, 0x7f030126

    invoke-virtual {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->setContentView(I)V

    move-object v5, v0

    move-object v6, v0

    const v7, 0x7f0d029b

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ListView;

    iput-object v6, v5, Leditor/rizal/via/so/editor/MainActivity;->stringListView:Landroid/widget/ListView;

    move-object v5, v0

    move-object v6, v0

    const v7, 0x7f0d029d

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Button;

    iput-object v6, v5, Leditor/rizal/via/so/editor/MainActivity;->textCategory:Landroid/widget/Button;

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity;->textCategory:Landroid/widget/Button;

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setVisibility(I)V

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity;->textCategory:Landroid/widget/Button;

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity;->MyOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity;->textCategory:Landroid/widget/Button;

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity;->textWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v5, v6}, Landroid/widget/Button;->addTextChangedListener(Landroid/text/TextWatcher;)V

    move-object v5, v0

    new-instance v6, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    move-object v11, v6

    move-object v6, v11

    move-object v7, v11

    move-object v8, v0

    move-object v9, v0

    invoke-direct {v7, v8, v9}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;-><init>(Leditor/rizal/via/so/editor/MainActivity;Landroid/content/Context;)V

    iput-object v6, v5, Leditor/rizal/via/so/editor/MainActivity;->mAdapter:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity;->stringListView:Landroid/widget/ListView;

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity;->mAdapter:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    invoke-virtual {v5, v6}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    new-instance v5, Ljava/util/ArrayList;

    move-object v11, v5

    move-object v5, v11

    move-object v6, v11

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    sput-object v5, Leditor/rizal/via/so/editor/MainActivity;->mTypes:Ljava/util/List;

    move-object v5, v0

    move-object v6, v0

    const v7, 0x7f0d0299

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout;

    iput-object v6, v5, Leditor/rizal/via/so/editor/MainActivity;->searchWrap:Landroid/widget/LinearLayout;

    move-object v5, v0

    move-object v6, v0

    const v7, 0x7f0d029a

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/EditText;

    iput-object v6, v5, Leditor/rizal/via/so/editor/MainActivity;->searchField:Landroid/widget/EditText;

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity;->searchField:Landroid/widget/EditText;

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity;->searchWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity;->searchField:Landroid/widget/EditText;

    new-instance v6, Leditor/rizal/via/so/editor/MainActivity$100000011;

    move-object v11, v6

    move-object v6, v11

    move-object v7, v11

    move-object v8, v0

    invoke-direct {v7, v8}, Leditor/rizal/via/so/editor/MainActivity$100000011;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    move-object v5, v0

    move-object v6, v0

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/String;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    const/4 v9, 0x0

    sget-object v49, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v52, 0x1aa70e

    const-string v48, "\u06e0\u06e6\u06e0"

    invoke-static/range {v48 .. v48}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v48

    xor-int v52, v52, v48

    const v50, 0x1ac140

    const-string v48, "\u06e6\u06e2\u06e4"

    invoke-static/range {v48 .. v48}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v48

    xor-int v50, v50, v48

    const v51, 0x1aaf13

    const-string v48, "\u06e1\u06e3\u06e8"

    invoke-static/range {v48 .. v48}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v48

    xor-int v51, v51, v48

    invoke-static/range {v49 .. v52}, Lnet/lingala/zip4j/util/ۣۨۨۧ;->۟ۢۧۨ۠([SIII)Ljava/lang/String;

    move-result-object v49

    move-object/from16 v10, v49

    aput-object v10, v8, v9

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    const/4 v9, 0x1

    sget-object v51, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v54, 0x1ac7e0

    const-string v50, "\u06e7\u06e0\u06e7"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v54, v54, v50

    const v52, 0x1ab3e1

    const-string v50, "\u06e2\u06e6\u06e0"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v52, v52, v50

    const v53, 0x1aa76b

    const-string v50, "\u06df\u06e3\u06e1"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v53, v53, v50

    invoke-static/range {v51 .. v54}, Lorg2/jf/smali/ۣ۟۟ۨ;->ۣ۟ۧۥ۟([SIII)Ljava/lang/String;

    move-result-object v51

    move-object/from16 v10, v51

    aput-object v10, v8, v9

    invoke-virtual {v5, v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->checkPerm(Landroid/app/Activity;[Ljava/lang/String;)V

    move-object v5, v1

    if-eqz v5, :cond_187

    move-object v5, v1

    sget-object v35, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v38, 0x1abbc4

    const-string v34, "\u06e4\u06df\u06e5"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v38, v38, v34

    const v36, 0x1ab790

    const-string v34, "\u06e3\u06e3\u06e3"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v36, v36, v34

    const v37, 0x1ab288

    const-string v34, "\u06e2\u06e1\u06e2"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v37, v37, v34

    invoke-static/range {v35 .. v38}, Lorg/jf/dexlib2/iface/debug/ۣۦۥ۠;->ۨۢۨۥ([SIII)Ljava/lang/String;

    move-result-object v35

    move-object/from16 v6, v35

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_187

    move-object v5, v0

    move-object v6, v1

    sget-object v43, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v46, 0x1ab728

    const-string v42, "\u06e3\u06e5\u06e1"

    invoke-static/range {v42 .. v42}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v42

    xor-int v46, v46, v42

    const v44, 0x1ab3c1

    const-string v42, "\u06e2\u06e4\u06e1"

    invoke-static/range {v42 .. v42}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v42

    xor-int v44, v44, v42

    const v45, 0xdc0d

    const-string v42, "\u06e0\u06e6"

    invoke-static/range {v42 .. v42}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v42

    xor-int v45, v45, v42

    invoke-static/range {v43 .. v46}, Landroid/support/v7/viewpager/ۤۧۨۢ;->ۤۤۥۢ([SIII)Ljava/lang/String;

    move-result-object v43

    move-object/from16 v7, v43

    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Leditor/rizal/via/so/editor/MainActivity;->openedFile:Ljava/lang/String;

    move-object v5, v0

    :try_start_179
    new-instance v6, Ljava/io/FileInputStream;

    move-object v11, v6

    move-object v6, v11

    move-object v7, v11

    move-object v8, v0

    iget-object v8, v8, Leditor/rizal/via/so/editor/MainActivity;->openedFile:Ljava/lang/String;

    invoke-direct {v7, v8}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->open(Ljava/io/InputStream;)V
    :try_end_187
    .catch Ljava/lang/Exception; {:try_start_179 .. :try_end_187} :catch_188

    :cond_187
    :goto_187
    return-void

    :catch_188
    move-exception v5

    move-object v3, v5

    goto :goto_187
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
    invoke-virtual {v1}, Leditor/rizal/via/so/editor/MainActivity;->finish()V

    const/4 v0, 0x1

    goto :goto_c

    :pswitch_data_12
    .packed-switch 0x102002c
        :pswitch_d
    .end packed-switch
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 67
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Ljava/lang/String;",
            "[I)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v15, p3

    move-object/from16 v14, p2

    move/from16 v13, p1

    move-object/from16 v12, p0

    move-object v0, v12

    move v1, v13

    move-object v2, v14

    move-object v3, v15

    move v5, v1

    packed-switch v5, :pswitch_data_ce

    move-object v5, v0

    move v6, v1

    move-object v7, v2

    move-object v8, v3

    invoke-super {v5, v6, v7, v8}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    :goto_17
    return-void

    :pswitch_18
    move-object v5, v3

    array-length v5, v5

    const/4 v6, 0x0

    if-le v5, v6, :cond_25

    move-object v5, v3

    const/4 v6, 0x0

    aget v5, v5, v6

    const/4 v6, 0x0

    if-ne v5, v6, :cond_25

    :goto_24
    goto :goto_17

    :cond_25
    move-object v5, v0

    move-object v6, v2

    const/4 v7, 0x0

    aget-object v6, v6, v7

    invoke-virtual {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_66

    move-object v5, v0

    sget-object v49, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v52, 0x1acd6a

    const-string v48, "\u06e8\u06df\u06e3"

    invoke-static/range {v48 .. v48}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v48

    xor-int v52, v52, v48

    const v50, 0x1ab763

    const-string v48, "\u06e3\u06e1\u06e8"

    invoke-static/range {v48 .. v48}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v48

    xor-int v50, v50, v48

    const v51, 0xdc4a

    const-string v48, "\u06e2\u06e2"

    invoke-static/range {v48 .. v48}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v48

    xor-int v51, v51, v48

    invoke-static/range {v49 .. v52}, Landroid/arch/core/executor/۟ۦۧۦ;->۟ۢ۟ۨۤ([SIII)Ljava/lang/String;

    move-result-object v49

    move-object/from16 v6, v49

    invoke-virtual {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->st(Ljava/lang/String;)V

    move-object v5, v0

    invoke-direct {v5}, Leditor/rizal/via/so/editor/MainActivity;->goToSettings()V

    move-object v5, v0

    invoke-virtual {v5}, Leditor/rizal/via/so/editor/MainActivity;->finish()V

    goto :goto_24

    :cond_66
    move-object v5, v0

    move-object v6, v0

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/String;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    const/4 v9, 0x0

    sget-object v39, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v42, 0x1aa369

    const-string v38, "\u06df\u06e5\u06df"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v42, v42, v38

    const v40, 0x1abcf8

    const-string v38, "\u06e5\u06e1\u06e7"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v40, v40, v38

    const v41, 0x1abdb1

    const-string v38, "\u06e5\u06e0\u06df"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v41, v41, v38

    invoke-static/range {v39 .. v42}, Landroid/conver/rizall/c/a/f/ۣۣۨۥ;->ۢۢ۠ۢ([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v10, v39

    aput-object v10, v8, v9

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    const/4 v9, 0x1

    sget-object v31, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v34, 0x1acc97

    const-string v30, "\u06e7\u06e5\u06e3"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v34, v34, v30

    const v32, 0x1ac4ad

    const-string v30, "\u06e7\u06e6\u06e4"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v32, v32, v30

    const v33, 0xdc17

    const-string v30, "\u06e0\u06e1"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v33, v33, v30

    invoke-static/range {v31 .. v34}, Lcom/google2/common/reflect/ۣ۟ۧۨ۟;->۠۠ۥۦ([SIII)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v10, v31

    aput-object v10, v8, v9

    invoke-virtual {v5, v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->checkPerm(Landroid/app/Activity;[Ljava/lang/String;)V

    goto/16 :goto_24

    :pswitch_data_ce
    .packed-switch 0x65
        :pswitch_18
    .end packed-switch
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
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

    move-object v0, v6

    move-object v1, v7

    move-object v3, v0

    move-object v4, v1

    invoke-super {v3, v4}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->openedFile:Ljava/lang/String;

    if-eqz v3, :cond_40

    move-object v3, v1

    sget-object v13, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v16, 0x1abee6

    const-string v12, "\u06e3\u06e0\u06e7"

    invoke-static {v12}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v12

    xor-int v16, v16, v12

    const v14, 0x1abb5b

    const-string v12, "\u06e4\u06e1\u06e2"

    invoke-static {v12}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v12

    xor-int v14, v14, v12

    const v15, 0x1abdc0

    const-string v12, "\u06e5\u06e1\u06e7"

    invoke-static {v12}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v12

    xor-int v15, v15, v12

    invoke-static/range {v13 .. v16}, Lorg/jf/dexlib2/iface/instruction/formats/۟۟ۡۦ۠;->۟ۦۢۧۤ([SIII)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v4, v13

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity;->openedFile:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_40
    return-void
.end method

.method public parseELF(Leditor/rizal/via/so/editor/ResourceCallBack;Ljava/io/InputStream;)V
    .registers 65
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Leditor/rizal/via/so/editor/ResourceCallBack;",
            "Ljava/io/InputStream;",
            ")V^",
            "Ljava/util/UnknownFormatConversionException;",
            "^",
            "Ljava/io/IOException;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v13, p2

    move-object/from16 v12, p1

    move-object/from16 v11, p0

    move-object v0, v11

    move-object v1, v12

    move-object v2, v13

    move-object v4, v0

    new-instance v5, Leditor/rizal/via/so/editor/Elf;

    move-object v10, v5

    move-object v5, v10

    move-object v6, v10

    new-instance v7, Ljava/io/ByteArrayInputStream;

    move-object v10, v7

    move-object v7, v10

    move-object v8, v10

    move-object v9, v2

    invoke-static {v9}, Leditor/rizal/via/so/editor/MainActivity;->InputStream2ByteArray(Ljava/io/InputStream;)[B

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v8, v1

    invoke-direct {v6, v7, v8}, Leditor/rizal/via/so/editor/Elf;-><init>(Ljava/io/ByteArrayInputStream;Leditor/rizal/via/so/editor/ResourceCallBack;)V

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity;->elfParser:Leditor/rizal/via/so/editor/Elf;

    return-void
.end method

.method public setClipboard(Ljava/lang/String;)V
    .registers 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v1, v9

    move-object v6, v1

    if-eqz v6, :cond_12

    move-object v6, v1

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    :cond_12
    :goto_12
    return-void

    :cond_13
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0xb

    if-ge v6, v7, :cond_7d

    move-object v6, v0

    sget-object v34, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v37, 0x1aaa85

    const-string v33, "\u06e0\u06e2\u06e7"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v37, v37, v33

    const v35, 0x1abff4

    const-string v33, "\u06e5\u06e8\u06e0"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v35, v35, v33

    const v36, 0x1aaf4d

    const-string v33, "\u06e1\u06e5\u06e8"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v36, v36, v33

    invoke-static/range {v34 .. v37}, Landroid/conver/rizall/b/a/a/a/b/۟۠ۦۢ;->۟ۢۥۡ۟([SIII)Ljava/lang/String;

    move-result-object v34

    move-object/from16 v7, v34

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/text/ClipboardManager;

    move-object v3, v6

    move-object v6, v3

    move-object v7, v1

    invoke-virtual {v6, v7}, Landroid/text/ClipboardManager;->setText(Ljava/lang/CharSequence;)V

    :goto_4f
    move-object v6, v0

    sget-object v34, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v37, 0x1ab980

    const-string v33, "\u06e2\u06e6\u06e7"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v37, v37, v33

    const v35, 0x1ab734

    const-string v33, "\u06e3\u06e1\u06e4"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v35, v35, v33

    const v36, 0xdbe2

    const-string v33, "\u06df\u06e8"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v36, v36, v33

    invoke-static/range {v34 .. v37}, Landroid/rizal/via/dex/shell/util/ۣ۟ۢۡۢ;->ۣۡۢۤ([SIII)Ljava/lang/String;

    move-result-object v34

    move-object/from16 v7, v34

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->st(Ljava/lang/String;)V

    goto :goto_12

    :cond_7d
    move-object v6, v0

    sget-object v30, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v33, 0x1aa3d5

    const-string v29, "\u06e1\u06e6\u06e8"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v33, v33, v29

    const v31, 0x1aaac4

    const-string v29, "\u06e0\u06e7\u06e0"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v31, v31, v29

    const v32, 0x1aba0a

    const-string v29, "\u06e4\u06e1\u06e0"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v32, v32, v29

    invoke-static/range {v30 .. v33}, Lorg2/jf/dexlib2/immutable/util/۟ۧۧۢ;->۟ۤۥۣۢ([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v7, v30

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/ClipboardManager;

    move-object v3, v6

    sget-object v23, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v26, 0x1aaefe

    const-string v22, "\u06df\u06df\u06e0"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v26, v26, v22

    const v24, 0x1ac00d

    const-string v22, "\u06e6\u06e1\u06e6"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v24, v24, v22

    const v25, 0x1ab9ed

    const-string v22, "\u06e4\u06e0\u06e2"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v25, v25, v22

    invoke-static/range {v23 .. v26}, Ljadx/core/dex/visitors/typeinference/۟ۡۦۧۦ;->۟ۥۢۢ۟([SIII)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v6, v23

    move-object v7, v1

    invoke-static {v6, v7}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v6

    move-object v4, v6

    move-object v6, v3

    move-object v7, v4

    invoke-virtual {v6, v7}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    goto/16 :goto_4f
.end method

.method public st(I)V
    .registers 59
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    move/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move v1, v7

    move-object v3, v0

    move v4, v1

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public st(Ljava/lang/String;)V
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

    move-object v4, v1

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public writeELFString(Ljava/lang/String;)V
    .registers 63
    .annotation runtime Landroid/annotation/SuppressLint;
        value = "DefaultLocale"
    .end annotation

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

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    move-object v0, v10

    move-object v1, v11

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity;->textCategory:Landroid/widget/Button;

    invoke-virtual {v5}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v31, Leditor/rizal/via/so/editor/MainActivity;->short:[S

    const v34, 0x1aa39c

    const-string v30, "\u06e1\u06e8\u06e8"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v34, v34, v30

    const v32, 0x1aab50

    const-string v30, "\u06e0\u06df\u06e0"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v32, v32, v30

    const v33, 0x1aa709

    const-string v30, "\u06df\u06df\u06e7"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v33, v33, v30

    invoke-static/range {v31 .. v34}, Landroid/support/v4/database/ۨۥۢۥ;->ۣ۟ۡ۠ۤ([SIII)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v6, v31

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_67

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity;->elfParser:Leditor/rizal/via/so/editor/Elf;

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object v8, v0

    iget-object v8, v8, Leditor/rizal/via/so/editor/MainActivity;->elfParser:Leditor/rizal/via/so/editor/Elf;

    iget-object v8, v8, Leditor/rizal/via/so/editor/Elf;->ro_items:Ljava/util/List;

    invoke-virtual {v5, v6, v7, v8}, Leditor/rizal/via/so/editor/Elf;->sortStrData(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    :goto_51
    new-instance v5, Ljava/io/FileOutputStream;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    move-object v7, v1

    invoke-direct {v6, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    move-object v3, v5

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity;->elfParser:Leditor/rizal/via/so/editor/Elf;

    move-object v6, v3

    invoke-virtual {v5, v6}, Leditor/rizal/via/so/editor/Elf;->writeELF(Ljava/io/OutputStream;)V

    move-object v5, v3

    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    return-void

    :cond_67
    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity;->elfParser:Leditor/rizal/via/so/editor/Elf;

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object v8, v0

    iget-object v8, v8, Leditor/rizal/via/so/editor/MainActivity;->elfParser:Leditor/rizal/via/so/editor/Elf;

    iget-object v8, v8, Leditor/rizal/via/so/editor/Elf;->dy_items:Ljava/util/List;

    invoke-virtual {v5, v6, v7, v8}, Leditor/rizal/via/so/editor/Elf;->sortStrData(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    goto :goto_51
.end method
