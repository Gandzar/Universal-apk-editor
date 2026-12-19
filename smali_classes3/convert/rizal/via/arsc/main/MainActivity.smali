.class public Lconvert/rizal/via/arsc/main/MainActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;

.field private static l:Ljava/lang/String; = ""

.field private static m:Ljava/lang/String; = ""

.field private static n:Ljava/lang/String; = ""

.field private static final short:[S

.field private a:Landroid/widget/TextView;

.field private b:Ljava/lang/String;

.field private c:Landroid/widget/ProgressBar;

.field private d:Landroid/widget/TextView;

.field private e:Z

.field private f:Z

.field private g:Z

.field private h:Z

.field private i:Z

.field private j:Z

.field private k:Ljava/lang/String;

.method static constructor <clinit>()V
    .registers 53

    const v0, 0x223

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x57es
        0x56fs
        0x574s
        0x56cs
        0x10fs
        0x11es
        0x105s
        0x103s
        0x3b1s
        0x3a8s
        0x3b9s
        0x3a2s
        0x70ds
        0x71cs
        0x70as
        0x70ds
        0x712s
        0x71cs
        0x700s
        0x757s
        0x709s
        0x718s
        0x70as
        0x70ds
        0x3fas
        0x3ebs
        0x3fds
        0x3fas
        0x3e5s
        0x3ebs
        0x3f7s
        0x3a0s
        0x3fes
        0x3e5s
        0x3b6s
        0x5bas
        0x5a0s
        0x5aes
        0x5a7s
        0x5a0s
        0x5a7s
        0x5aes
        0xcf1s
        0xcebs
        0xce5s
        0xcecs
        0xcc7s
        0xcecs
        0xce3s
        0xce0s
        0xcees
        0xce7s
        0xb0fs
        0xb0ds
        0xb06s
        0xb17s
        0xb0es
        0xb07s
        0xb27s
        0xb0cs
        0xb03s
        0xb00s
        0xb0es
        0xb07s
        0x7c0s
        0x7cds
        0x7c2s
        0x7cbs
        0x7d9s
        0x7cds
        0x7cbs
        0x7c9s
        0x7e9s
        0x7c2s
        0x7cds
        0x7ces
        0x7c0s
        0x7c9s
        0x333s
        0x32es
        0x322s
        0x324s
        0x337s
        0x335s
        0x322s
        0x318s
        0x337s
        0x322s
        0x33fs
        0x320s
        0x333s
        0x31as
        0x33fs
        0x334s
        0x325s
        0x313s
        0x338s
        0x337s
        0x334s
        0x33as
        0x333s
        0x23cs
        0x238s
        0x222s
        0x23cs
        0x230s
        0x225s
        0x232s
        0x239s
        0x238s
        0x23fs
        0x236s
        0x201s
        0x230s
        0x232s
        0x23as
        0x230s
        0x236s
        0x234s
        0x222s
        0x214s
        0x23fs
        0x230s
        0x233s
        0x23ds
        0x234s
        0x474s
        0x479s
        0x476s
        0x47fs
        0x46ds
        0x479s
        0x47fs
        0x47ds
        0x45bs
        0x477s
        0x47cs
        0x47ds
        0x7das
        0x7dds
        0x70as
        0x727s
        0x728s
        0x721s
        0x733s
        0x727s
        0x721s
        0x723s
        0x766s
        0xc4es
        0xc61s
        0xc7bs
        0xc66s
        0xc5cs
        0xc7fs
        0xc63s
        0xc66s
        0xc7bs
        0x59as
        0x595s
        0x59fs
        0x589s
        0x594s
        0x592s
        0x59fs
        0x5d5s
        0x58bs
        0x59es
        0x589s
        0x596s
        0x592s
        0x588s
        0x588s
        0x592s
        0x594s
        0x595s
        0x5d5s
        0x5a9s
        0x5bes
        0x5bas
        0x5bfs
        0x5a4s
        0x5bes
        0x5a3s
        0x5afs
        0x5bes
        0x5a9s
        0x5b5s
        0x5bas
        0x5b7s
        0x5a4s
        0x5a8s
        0x5afs
        0x5b4s
        0x5a9s
        0x5bas
        0x5bcs
        0x5bes
        0xcc3s
        0xcccs
        0xcc6s
        0xcd0s
        0xccds
        0xccbs
        0xcc6s
        0xc8cs
        0xcd2s
        0xcc7s
        0xcd0s
        0xccfs
        0xccbs
        0xcd1s
        0xcd1s
        0xccbs
        0xccds
        0xcccs
        0xc8cs
        0xcf5s
        0xcf0s
        0xcebs
        0xcf6s
        0xce7s
        0xcfds
        0xce7s
        0xcfas
        0xcf6s
        0xce7s
        0xcf0s
        0xcecs
        0xce3s
        0xcees
        0xcfds
        0xcf1s
        0xcf6s
        0xceds
        0xcf0s
        0xce3s
        0xce5s
        0xce7s
        0x12bs
        0x10cs
        0x104s
        0x10ds
        0x677s
        0x641s
        0x652s
        0x64es
        0x649s
        0x64es
        0x647s
        0x3bfs
        0x383s
        0x38as
        0x38es
        0x39cs
        0x38as
        0x3cfs
        0x39fs
        0x39ds
        0x380s
        0x399s
        0x386s
        0x38bs
        0x38as
        0x3cfs
        0x39cs
        0x39bs
        0x380s
        0x39ds
        0x38es
        0x388s
        0x38as
        0x3cfs
        0x39fs
        0x38as
        0x39ds
        0x382s
        0x386s
        0x39cs
        0x39cs
        0x386s
        0x380s
        0x381s
        0x3cfs
        0x39cs
        0x380s
        0x3cfs
        0x39bs
        0x387s
        0x38es
        0x39bs
        0x3cfs
        0x396s
        0x380s
        0x39as
        0x3cfs
        0x38cs
        0x38es
        0x381s
        0x3cfs
        0x3c1s
        0x3c1s
        0x3c1s
        0x32cs
        0x33bs
        0x32ds
        0x32bs
        0x332s
        0x32as
        0x360s
        0x34ds
        0x342s
        0x34bs
        0x359s
        0x34ds
        0x34bs
        0x349s
        0x30cs
        0x72ds
        0x71as
        0x713s
        0x71as
        0x71es
        0x70cs
        0x71as
        0x71bs
        0x75fs
        0x71ds
        0x706s
        0x75fs
        0x72ds
        0x716s
        0x705s
        0x714s
        0x716s
        0x75fs
        0x72ds
        0x716s
        0x705s
        0x71es
        0x713s
        0x71bs
        0x716s
        0x11fs
        0x111s
        0x10ds
        0x124s
        0x115s
        0x107s
        0x100s
        0x8d1s
        0x8dfs
        0x8c3s
        0x8f1s
        0x8dfs
        0x8c3s
        0x997s
        0x984s
        0x99ds
        0x999s
        0x983s
        0x98ds
        0x984s
        0x9afs
        0x984s
        0x98bs
        0x988s
        0x986s
        0x98fs
        0x8a6s
        0x8a4s
        0x8afs
        0x8bes
        0x8a7s
        0x8aes
        0x88es
        0x8a5s
        0x8aas
        0x8a9s
        0x8a7s
        0x8aes
        0xb0as
        0xb07s
        0xb08s
        0xb01s
        0xb13s
        0xb07s
        0xb01s
        0xb03s
        0xb23s
        0xb08s
        0xb07s
        0xb04s
        0xb0as
        0xb03s
        0x1c5s
        0x1d8s
        0x1d4s
        0x1d2s
        0x1c1s
        0x1c3s
        0x1d4s
        0x1ees
        0x1c1s
        0x1d4s
        0x1c9s
        0x1d6s
        0x1c5s
        0x1ecs
        0x1c9s
        0x1c2s
        0x1d3s
        0x1e5s
        0x1ces
        0x1c1s
        0x1c2s
        0x1ccs
        0x1c5s
        0xb6cs
        0xb68s
        0xb72s
        0xb6cs
        0xb60s
        0xb75s
        0xb62s
        0xb69s
        0xb68s
        0xb6fs
        0xb66s
        0xb51s
        0xb60s
        0xb62s
        0xb6as
        0xb60s
        0xb66s
        0xb64s
        0xb72s
        0xb44s
        0xb6fs
        0xb60s
        0xb63s
        0xb6ds
        0xb64s
        0x6c7s
        0x6cas
        0x6c5s
        0x6ccs
        0x6des
        0x6cas
        0x6ccs
        0x6ces
        0x6e8s
        0x6c4s
        0x6cfs
        0x6ces
        0x654s
        0x641s
        0x64as
        0x640s
        0x64ds
        0x64as
        0x643s
        0x66ds
        0x64as
        0x650s
        0x641s
        0x64as
        0x650s
        0x269s
        0x266s
        0x26cs
        0x27as
        0x267s
        0x261s
        0x26cs
        0x226s
        0x278s
        0x26ds
        0x27as
        0x265s
        0x261s
        0x27bs
        0x27bs
        0x261s
        0x267s
        0x266s
        0x226s
        0x25fs
        0x25as
        0x241s
        0x25cs
        0x24ds
        0x257s
        0x24ds
        0x250s
        0x25cs
        0x24ds
        0x25as
        0x246s
        0x249s
        0x244s
        0x257s
        0x25bs
        0x25cs
        0x247s
        0x25as
        0x249s
        0x24fs
        0x24ds
        0x1b2s
        0x1a1s
        0x1b8s
        0x1f9s
        0x7abs
        0x7bcs
        0x7aas
        0x7acs
        0x7b5s
        0x7ads
        0x1afs
        0x1b5s
        0x194s
        0x1b3s
        0x1a8s
        0x1a8s
        0x1afs
        0x1a8s
        0x1a1s
        0x4abs
        0x4b8s
        0x4a1s
        0x4e0s
        0xa67s
        0xa70s
        0xa66s
        0xa60s
        0xa79s
        0xa61s
        0x6acs
        0x6b6s
        0x697s
        0x6b0s
        0x6abs
        0x6abs
        0x6acs
        0x6abs
        0x6a2s
    .end array-data
.end method

.method public constructor <init>()V
    .registers 53

    move-object/from16 v1, p0

    invoke-direct {v1}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, v1, Lconvert/rizal/via/arsc/main/MainActivity;->f:Z

    const/4 v0, 0x0

    iput-boolean v0, v1, Lconvert/rizal/via/arsc/main/MainActivity;->g:Z

    iput-boolean v0, v1, Lconvert/rizal/via/arsc/main/MainActivity;->h:Z

    iput-boolean v0, v1, Lconvert/rizal/via/arsc/main/MainActivity;->i:Z

    iput-boolean v0, v1, Lconvert/rizal/via/arsc/main/MainActivity;->j:Z

    return-void
.end method

.method private AB()V
    .registers 59

    move-object/from16 v7, p0

    const/4 v6, 0x1

    invoke-virtual {v7}, Lconvert/rizal/via/arsc/main/MainActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {v7}, Lconvert/rizal/via/arsc/main/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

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

    const v4, 0x7f070305

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {v1, v2, v3}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;Landroid/app/ActionBar$LayoutParams;)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    return-void
.end method

.method static synthetic a(Lconvert/rizal/via/arsc/main/MainActivity;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lconvert/rizal/via/arsc/main/MainActivity;->a:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic a(Lconvert/rizal/via/arsc/main/MainActivity;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lconvert/rizal/via/arsc/main/MainActivity;->b:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic a(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    sput-object p0, Lconvert/rizal/via/arsc/main/MainActivity;->n:Ljava/lang/String;

    return-object p0
.end method

.method private a(Landroid/view/View;)V
    .registers 57

    move-object/from16 v5, p1

    move-object/from16 v4, p0

    new-instance v0, Landroid/conver/rizall/b/a/a/a/a;

    invoke-direct {v0}, Landroid/conver/rizall/b/a/a/a/a;-><init>()V

    invoke-virtual {v0, v4}, Landroid/conver/rizall/b/a/a/a/a;->a(Landroid/content/Context;)Landroid/conver/rizall/b/a/a/a/a;

    sget-object v26, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v29, 0x1abbbb

    const-string v25, "\u06e5\u06e8\u06e7"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v29, v29, v25

    const v27, 0x1ac50f

    const-string v25, "\u06e7\u06df\u06e7"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v27, v27, v25

    const v28, 0x1ac8cf

    const-string v25, "\u06e8\u06df\u06e2"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v28, v28, v25

    invoke-static/range {v26 .. v29}, Leditor/rizal/via/so/editor/util/ۣۦۤۤ;->ۣ۟ۤۧۨ([SIII)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v1, v26

    sget-object v38, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v41, 0x1aaab6

    const-string v37, "\u06e0\u06e8\u06e0"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v41, v41, v37

    const v39, 0x1aae81

    const-string v37, "\u06e1\u06df\u06e3"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v39, v39, v37

    const v40, 0x1aa7c4

    const-string v37, "\u06df\u06e5\u06e6"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v40, v40, v37

    invoke-static/range {v38 .. v41}, Lcom/a/b/c/b/۟ۡۥۢ;->ۣ۟ۤۦ۟([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v2, v38

    sget-object v43, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v46, 0xd82a

    const-string v42, "\u06df\u06e2"

    invoke-static/range {v42 .. v42}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v42

    xor-int v46, v46, v42

    const v44, 0x1aa70b

    const-string v42, "\u06df\u06df\u06e3"

    invoke-static/range {v42 .. v42}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v42

    xor-int v44, v44, v42

    const v45, 0x1ab6f8

    const-string v42, "\u06e3\u06e7\u06e0"

    invoke-static/range {v42 .. v42}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v42

    xor-int v45, v45, v42

    invoke-static/range {v43 .. v46}, Lcom/gmail/heagoo/a/۟ۧۥ۟ۧ;->ۤۥۥۦ([SIII)Ljava/lang/String;

    move-result-object v43

    move-object/from16 v3, v43

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1}, Landroid/conver/rizall/b/a/a/a/a;->a(ZZ[Ljava/lang/String;)Landroid/conver/rizall/b/a/a/a/a;

    iget-object v1, v4, Lconvert/rizal/via/arsc/main/MainActivity;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/conver/rizall/b/a/a/a/a;->a(Ljava/lang/String;)Landroid/conver/rizall/b/a/a/a/a;

    new-instance v1, Lconvert/rizal/via/arsc/main/a;

    invoke-direct {v1, v4, v5}, Lconvert/rizal/via/arsc/main/a;-><init>(Lconvert/rizal/via/arsc/main/MainActivity;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/conver/rizall/b/a/a/a/a;->a(Landroid/conver/rizall/b/a/a/a/a$k;)Landroid/conver/rizall/b/a/a/a/a;

    invoke-virtual {v0}, Landroid/conver/rizall/b/a/a/a/a;->a()Landroid/conver/rizall/b/a/a/a/a;

    invoke-virtual {v0}, Landroid/conver/rizall/b/a/a/a/a;->b()Landroid/conver/rizall/b/a/a/a/a;

    return-void
.end method

.method private b()V
    .registers 58

    move-object/from16 v6, p0

    invoke-direct {v6}, Lconvert/rizal/via/arsc/main/MainActivity;->c()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    sget-object v14, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v17, 0x1ab151

    const-string v13, "\u06e3\u06e0\u06e5"

    invoke-static {v13}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v13

    xor-int v17, v17, v13

    const v15, 0xdc4a

    const-string v13, "\u06e2\u06e8"

    invoke-static {v13}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v13

    xor-int v15, v15, v13

    const v16, 0x1ac9cc

    const-string v13, "\u06e8\u06e7\u06df"

    invoke-static {v13}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v13

    xor-int v16, v16, v13

    invoke-static/range {v14 .. v17}, Lcom/rizal/via/editor/ResDecoder/IO/۟ۤۡۡۧ;->۟ۥۢۤ۟([SIII)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v2, v14

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    sget-object v41, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v44, 0x1ab0d4

    const-string v40, "\u06e2\u06e8\u06e0"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v44, v44, v40

    const v42, 0x1aab62

    const-string v40, "\u06e0\u06e5\u06df"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v42, v42, v40

    const v43, 0x1ac960

    const-string v40, "\u06e8\u06e4\u06e7"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v43, v43, v40

    invoke-static/range {v41 .. v44}, Lorg/d/۠ۥۡۦ;->۟ۦۣۣۦ([SIII)Ljava/lang/String;

    move-result-object v41

    move-object/from16 v4, v41

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_7b

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_7b

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lconvert/rizal/via/arsc/main/MainActivity;->l:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lconvert/rizal/via/arsc/main/MainActivity;->m:Ljava/lang/String;

    return-void

    :cond_7b
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    :try_start_7e
    invoke-static {v6, v2, v1}, Landroid/conver/rizall/a/b/b/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V

    invoke-static {v6, v4, v3}, Landroid/conver/rizall/a/b/b/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)V
    :try_end_84
    .catch Ljava/io/IOException; {:try_start_7e .. :try_end_84} :catch_85

    goto :goto_89

    :catch_85
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_89
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_a1

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_a1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lconvert/rizal/via/arsc/main/MainActivity;->l:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lconvert/rizal/via/arsc/main/MainActivity;->m:Ljava/lang/String;

    :cond_a1
    return-void
.end method

.method private c()Ljava/io/File;
    .registers 55

    move-object/from16 v3, p0

    new-instance v0, Ljava/io/File;

    invoke-virtual {v3}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    sget-object v10, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v13, 0x1abbca

    const-string v9, "\u06e5\u06e3\u06e1"

    invoke-static {v9}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v9

    xor-int v13, v13, v9

    const v11, 0x1ac987

    const-string v9, "\u06e8\u06e6\u06e2"

    invoke-static {v9}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v9

    xor-int v11, v11, v9

    const v12, 0x1abdad

    const-string v9, "\u06e5\u06e0\u06e5"

    invoke-static {v9}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v9

    xor-int v12, v12, v9

    invoke-static/range {v10 .. v13}, Lcom/gmail/heagoo/apkeditor/ۨۢۦۤ;->ۣ۟ۦ۠ۦ([SIII)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v2, v10

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private d()V
    .registers 58

    move-object/from16 v6, p0

    return-void
.end method

.method private e()Ljava/lang/String;
    .registers 55

    move-object/from16 v3, p0

    invoke-static {v3}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sget-object v34, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v37, 0xd0dc

    const-string v33, "\u06e3\u06e1"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v37, v37, v33

    const v35, 0x1ac9c9

    const-string v33, "\u06e8\u06e8\u06e3"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v35, v35, v33

    const v36, 0x1ab2d5

    const-string v33, "\u06e2\u06e4\u06e1"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v36, v36, v33

    invoke-static/range {v34 .. v37}, Lmaobyte/zip/extrafield/ۧۡۨ;->ۥۣۢ۠([SIII)Ljava/lang/String;

    move-result-object v34

    move-object/from16 v1, v34

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v3, Lconvert/rizal/via/arsc/main/MainActivity;->f:Z

    const/4 v1, 0x0

    sget-object v38, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v41, 0x1ace29

    const-string v37, "\u06e7\u06e1\u06e5"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v41, v41, v37

    const v39, 0x1abe13

    const-string v37, "\u06e5\u06e4\u06e6"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v39, v39, v37

    const v40, 0x1ac1c4

    const-string v37, "\u06e6\u06e3\u06e5"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v40, v40, v37

    invoke-static/range {v38 .. v41}, Landroid/support/v4/view/accessibility/ۣۨ۠۠;->۟۠۟ۢۢ([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v2, v38

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v3, Lconvert/rizal/via/arsc/main/MainActivity;->g:Z

    sget-object v12, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v15, 0x1aacd3

    const-string v11, "\u06e0\u06e5\u06e4"

    invoke-static {v11}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v11

    xor-int v15, v15, v11

    const v13, 0x1aaf63

    const-string v11, "\u06e1\u06e4\u06e6"

    invoke-static {v11}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v11

    xor-int v13, v13, v11

    const v14, 0xdc91

    const-string v11, "\u06e5\u06e4"

    invoke-static {v11}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v11

    xor-int v14, v14, v11

    invoke-static/range {v12 .. v15}, Lcom/android/apksig/apk/۟ۥۦۨۥ;->۟ۥۦۢۥ([SIII)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v2, v12

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v3, Lconvert/rizal/via/arsc/main/MainActivity;->h:Z

    sget-object v11, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v14, 0x1abd57

    const-string v10, "\u06e5\u06e3\u06df"

    invoke-static {v10}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v10

    xor-int v14, v14, v10

    const v12, 0x1ab36d

    const-string v10, "\u06e2\u06e6\u06e7"

    invoke-static {v10}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v10

    xor-int v12, v12, v10

    const v13, 0x1ac8fa

    const-string v10, "\u06e8\u06e0\u06e5"

    invoke-static {v10}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v10

    xor-int v13, v13, v10

    invoke-static/range {v11 .. v14}, Lorg/c/ۣ۟ۤۤ;->۟ۢۦ۟ۦ([SIII)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v2, v11

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v3, Lconvert/rizal/via/arsc/main/MainActivity;->i:Z

    sget-object v37, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v40, 0x1aa892

    const-string v36, "\u06e0\u06df\u06e2"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v40, v40, v36

    const v38, 0x1aa865

    const-string v36, "\u06df\u06e7\u06e8"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v38, v38, v36

    const v39, 0x1aaf46

    const-string v36, "\u06e1\u06e6\u06e4"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v39, v39, v36

    invoke-static/range {v37 .. v40}, Lorg/json/simple/parser/ۨۧۡۨ;->ۣ۟ۡۧۢ([SIII)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v2, v37

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v3, Lconvert/rizal/via/arsc/main/MainActivity;->j:Z

    sget-object v39, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v42, 0x1aab1d

    const-string v38, "\u06e1\u06e3\u06e7"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v42, v42, v38

    const v40, 0x1abac1

    const-string v38, "\u06e4\u06e7\u06e2"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v40, v40, v38

    const v41, 0xdc04

    const-string v38, "\u06e0\u06e8"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v41, v41, v38

    invoke-static/range {v39 .. v42}, Landroid/support/swiperefreshlayout/ۡۢۧۤ;->ۡۦۤۡ([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v1, v39

    sget-object v39, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v42, 0x1aa0f7

    const-string v38, "\u06df\u06e2\u06e2"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v42, v42, v38

    const v40, 0x1aabf5

    const-string v38, "\u06e0\u06e5\u06e4"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v40, v40, v38

    const v41, 0x1aab82

    const-string v38, "\u06e0\u06e5\u06e5"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v41, v41, v38

    invoke-static/range {v39 .. v42}, Lcom/android/apksig/internal/apk/v1/ۧۢۢ۠;->ۣۢۨ([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v2, v39

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lconvert/rizal/via/arsc/main/MainActivity;->k:Ljava/lang/String;

    iget-boolean v0, v3, Lconvert/rizal/via/arsc/main/MainActivity;->h:Z

    if-eqz v0, :cond_18a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v26, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v29, 0x1ac2a0

    const-string v25, "\u06e7\u06e6\u06e5"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v29, v29, v25

    const v27, 0x1ab252

    const-string v25, "\u06e2\u06e4\u06e0"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v27, v27, v25

    const v28, 0x1ac165

    const-string v25, "\u06e6\u06e0\u06e6"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v28, v28, v25

    invoke-static/range {v26 .. v29}, Lorg2/jf/dexlib2/analysis/reflection/util/۟ۡ۠ۥۢ;->۟ۧ۟ۥۢ([SIII)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v1, v26

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v3, Lconvert/rizal/via/arsc/main/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_18a
    sget-object v22, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v25, 0x1aa330

    const-string v21, "\u06e1\u06e5\u06e3"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v25, v25, v21

    const v23, 0x1abe92

    const-string v21, "\u06e5\u06e3\u06e5"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v23, v23, v21

    const v24, 0x1aa749

    const-string v21, "\u06df\u06e1\u06e2"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v24, v24, v21

    invoke-static/range {v22 .. v25}, Lorg2/jf/dexlib2/analysis/reflection/۟ۨۡۤ;->۟ۢۦۥۡ([SIII)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v0, v22

    return-object v0
.end method

.method public a()V
    .registers 56

    move-object/from16 v4, p0

    sget-object v27, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v30, 0x1ac0b1

    const-string v26, "\u06e7\u06e1\u06e4"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0xdc1d

    const-string v26, "\u06e4\u06e7"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x6ca

    const-string v26, "\u06e2"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Ljadx/core/dex/attributes/nodes/ۣۧۤۨ;->ۥۧۤۧ([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v0, v27

    sget-object v41, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v44, 0x1acdc7

    const-string v40, "\u06e6\u06e0\u06df"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v44, v44, v40

    const v42, 0x1ac901

    const-string v40, "\u06e8\u06e7\u06e6"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v42, v42, v40

    const v43, 0x1aa792

    const-string v40, "\u06df\u06e5\u06e1"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v43, v43, v40

    invoke-static/range {v41 .. v44}, Leditor/rizal/via/color/warnasmaliconverter/۟ۡ۠ۦ۠;->ۣۡۧۦ([SIII)Ljava/lang/String;

    move-result-object v41

    move-object/from16 v1, v41

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/permissions/rizalvia/b$a;

    invoke-direct {v1}, Landroid/permissions/rizalvia/b$a;-><init>()V

    sget-object v14, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v17, 0x1ac325

    const-string v13, "\u06e6\u06e7\u06e8"

    invoke-static {v13}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v13

    xor-int v17, v17, v13

    const v15, 0x1ac56a

    const-string v13, "\u06e7\u06e3\u06e1"

    invoke-static {v13}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v13

    xor-int v15, v15, v13

    const v16, 0x1aa761

    const-string v13, "\u06df\u06e2\u06e8"

    invoke-static {v13}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v13

    xor-int v16, v16, v13

    invoke-static/range {v14 .. v17}, Lorg2/jf/dexlib2/iface/ۣ۟ۤ۟;->ۥۣۣۤ([SIII)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v2, v14

    invoke-virtual {v1, v2}, Landroid/permissions/rizalvia/b$a;->a(Ljava/lang/String;)Landroid/permissions/rizalvia/b$a;

    sget-object v27, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v30, 0x1ac422

    const-string v26, "\u06e6\u06e5\u06e1"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0x1ab6db

    const-string v26, "\u06e3\u06e0\u06e5"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x1ac9a5

    const-string v26, "\u06e8\u06e6\u06e0"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Lorg2/jf/baksmali/Adaptors/Format/ۥ۟ۧۢ;->ۤۡۡۢ([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v2, v27

    invoke-virtual {v1, v2}, Landroid/permissions/rizalvia/b$a;->b(Ljava/lang/String;)Landroid/permissions/rizalvia/b$a;

    new-instance v2, Lconvert/rizal/via/arsc/main/MainActivity$b;

    invoke-direct {v2, v4}, Lconvert/rizal/via/arsc/main/MainActivity$b;-><init>(Lconvert/rizal/via/arsc/main/MainActivity;)V

    sget-object v17, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v20, 0x1acaa5

    const-string v16, "\u06e8\u06e3\u06e5"

    invoke-static/range {v16 .. v16}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v16

    xor-int v20, v20, v16

    const v18, 0x1aaa38

    const-string v16, "\u06e0\u06df\u06e1"

    invoke-static/range {v16 .. v16}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v16

    xor-int v18, v18, v16

    const v19, 0x1aab94

    const-string v16, "\u06e0\u06e6\u06e7"

    invoke-static/range {v16 .. v16}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v16

    xor-int v19, v19, v16

    invoke-static/range {v17 .. v20}, Lapkeditor/rizal/via/splits/۟ۡۤ۟ۢ;->ۧۦۦۤ([SIII)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v3, v17

    invoke-static {v4, v0, v3, v1, v2}, Landroid/permissions/rizalvia/b;->a(Landroid/content/Context;[Ljava/lang/String;Ljava/lang/String;Landroid/permissions/rizalvia/b$a;Landroid/permissions/rizalvia/a;)V

    return-void
.end method

.method public synthetic a(Landroid/view/View;Ljava/lang/String;Ljava/io/File;)V
    .registers 5

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "FILE: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x0

    invoke-static {p0, p3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p3

    invoke-virtual {p3}, Landroid/widget/Toast;->show()V

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const p3, 0x7f0d028b

    if-eq p1, p3, :cond_28

    const p3, 0x7f0d028f

    if-eq p1, p3, :cond_28

    goto :goto_2f

    :cond_28
    sput-object p2, Lconvert/rizal/via/arsc/main/MainActivity;->n:Ljava/lang/String;

    iget-object p1, p0, Lconvert/rizal/via/arsc/main/MainActivity;->a:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2f
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 57

    move-object/from16 v5, p3

    move/from16 v4, p2

    move/from16 v3, p1

    move-object/from16 v2, p0

    invoke-super {v2, v3, v4, v5}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x0

    const/16 v1, 0x64

    if-ne v4, v1, :cond_16

    iget-object v4, v2, Lconvert/rizal/via/arsc/main/MainActivity;->c:Landroid/widget/ProgressBar;

    invoke-virtual {v4, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_5a

    :cond_16
    const/16 v1, 0xc8

    if-ne v4, v1, :cond_4d

    sget-object v38, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v41, 0x1ac657

    const-string v37, "\u06e7\u06df\u06e1"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v41, v41, v37

    const v39, 0x1aa628

    const-string v37, "\u06df\u06df\u06e7"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v39, v39, v37

    const v40, 0x1abe39

    const-string v37, "\u06e5\u06e5\u06df"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v40, v40, v37

    invoke-static/range {v38 .. v41}, Lmaobyte/xml/decode/۠ۦۡۥ;->ۦۣۣۣ([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v4, v38

    invoke-virtual {v5, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v2, Lconvert/rizal/via/arsc/main/MainActivity;->d:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    goto :goto_5a

    :cond_4d
    const/16 v5, 0x12c

    if-ne v4, v5, :cond_5a

    iget-object v4, v2, Lconvert/rizal/via/arsc/main/MainActivity;->c:Landroid/widget/ProgressBar;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iput-boolean v0, v2, Lconvert/rizal/via/arsc/main/MainActivity;->e:Z

    :cond_5a
    :goto_5a
    const/16 v4, 0x3e8

    if-ne v3, v4, :cond_6d

    invoke-virtual {v2}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2}, Lconvert/rizal/via/arsc/main/MainActivity;->e()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    :cond_6d
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 57

    move-object/from16 v5, p1

    move-object/from16 v4, p0

    invoke-virtual {v5}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d0289

    if-ne v0, v1, :cond_265

    iget-boolean v5, v4, Lconvert/rizal/via/arsc/main/MainActivity;->h:Z

    if-eqz v5, :cond_4c

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v12, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v15, 0x1aca6b

    const-string v11, "\u06e8\u06e3\u06e2"

    invoke-static {v11}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v11

    xor-int v15, v15, v11

    const v13, 0x1abf33

    const-string v11, "\u06e5\u06e3\u06e4"

    invoke-static {v11}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v11

    xor-int v13, v13, v11

    const v14, 0x1aa7a8

    const-string v11, "\u06df\u06e4\u06e6"

    invoke-static {v11}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v11

    xor-int v14, v14, v11

    invoke-static/range {v12 .. v15}, La/a/b/a/۟ۧۡۡۢ;->ۨۨ۟ۢ([SIII)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v0, v12

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v4, Lconvert/rizal/via/arsc/main/MainActivity;->k:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_75

    :cond_4c
    sget-object v30, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v33, 0xdbbd

    const-string v29, "\u06e6\u06e8"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v33, v33, v29

    const v31, 0x7e1

    const-string v29, "\u06df"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v31, v31, v29

    const v32, 0x1aaaff

    const-string v29, "\u06e0\u06e0\u06e6"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v32, v32, v29

    invoke-static/range {v30 .. v33}, Landroid/arch/lifecycle/livedata/core/۟ۦۥۣۢ;->ۦ۠ۥ۠([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v5, v30

    :goto_75
    const/4 v0, 0x0

    invoke-static {v4, v5, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    iget-object v5, v4, Lconvert/rizal/via/arsc/main/MainActivity;->d:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v4, v1, v5, v0}, Landroid/app/Activity;->createPendingResult(ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    new-instance v0, Landroid/content/Intent;

    const-class v2, Lconvert/rizal/via/arsc/main/MergeService;

    invoke-direct {v0, v4, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget-object v2, Lconvert/rizal/via/arsc/main/MainActivity;->l:Ljava/lang/String;

    sget-object v15, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v18, 0x1aa96f

    const-string v14, "\u06df\u06e8\u06e4"

    invoke-static {v14}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v14

    xor-int v18, v18, v14

    const v16, 0x1aa6a0

    const-string v14, "\u06df\u06e7\u06df"

    invoke-static {v14}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v14

    xor-int v16, v16, v14

    const v17, 0x1abe02

    const-string v14, "\u06e5\u06e3\u06e3"

    invoke-static {v14}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v14

    xor-int v17, v17, v14

    invoke-static/range {v15 .. v18}, Lorg/jf/dexlib2/immutable/debug/۠ۨ۠ۥ;->۟۟ۨۧۦ([SIII)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v3, v15

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object v2, Lconvert/rizal/via/arsc/main/MainActivity;->m:Ljava/lang/String;

    sget-object v31, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v34, 0x1aa7fa

    const-string v30, "\u06e1\u06e5\u06e4"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v34, v34, v30

    const v32, 0x1aae04

    const-string v30, "\u06e1\u06e6\u06df"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v32, v32, v30

    const v33, 0x1ab2d8

    const-string v30, "\u06e2\u06e4\u06e0"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v33, v33, v30

    invoke-static/range {v31 .. v34}, Landroid/conver/rizalvia/b/ۣ۟ۤۦۡ;->ۥۡ۠۠([SIII)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v3, v31

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object v2, Lconvert/rizal/via/arsc/main/MainActivity;->n:Ljava/lang/String;

    sget-object v27, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v30, 0x1aa32f

    const-string v26, "\u06e0\u06df\u06e1"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0x1abba5

    const-string v26, "\u06e4\u06e7\u06e4"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x1ac9a0

    const-string v26, "\u06e8\u06e6\u06e1"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Landroid/rizal/via/dex/shell/util/ۣ۟ۢۡۢ;->ۣۡۢۤ([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v3, v27

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-boolean v2, v4, Lconvert/rizal/via/arsc/main/MainActivity;->f:Z

    sget-object v24, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v27, 0x1aae15

    const-string v23, "\u06df\u06e7\u06e7"

    invoke-static/range {v23 .. v23}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v23

    xor-int v27, v27, v23

    const v25, 0x1abbf8

    const-string v23, "\u06e4\u06e6\u06e1"

    invoke-static/range {v23 .. v23}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v23

    xor-int v25, v25, v23

    const v26, 0xdc0b

    const-string v23, "\u06e0\u06e1"

    invoke-static/range {v23 .. v23}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v23

    xor-int v26, v26, v23

    invoke-static/range {v24 .. v27}, Lcom/google/common/collect/۟۟۠ۡۡ;->ۣ۟ۡ۟ۥ([SIII)Ljava/lang/String;

    move-result-object v24

    move-object/from16 v3, v24

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-boolean v2, v4, Lconvert/rizal/via/arsc/main/MainActivity;->g:Z

    sget-object v42, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v45, 0x1ab2c8

    const-string v41, "\u06e4\u06e1\u06e0"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v45, v45, v41

    const v43, 0x1abb30

    const-string v41, "\u06e4\u06e3\u06e0"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v43, v43, v41

    const v44, 0x1aa7cc

    const-string v41, "\u06df\u06e5\u06e6"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v44, v44, v41

    invoke-static/range {v42 .. v45}, Lorg/c/a/a/۟ۦ۟ۢ۠;->۟۠۟ۤ۠([SIII)Ljava/lang/String;

    move-result-object v42

    move-object/from16 v3, v42

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-boolean v2, v4, Lconvert/rizal/via/arsc/main/MainActivity;->h:Z

    sget-object v38, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v41, 0x1ab83b

    const-string v37, "\u06e2\u06e8\u06e3"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v41, v41, v37

    const v39, 0x1ac037

    const-string v37, "\u06e6\u06df\u06e3"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v39, v39, v37

    const v40, 0x1aaeaf

    const-string v37, "\u06e1\u06e0\u06e0"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v40, v40, v37

    invoke-static/range {v38 .. v41}, Lcom/a/b/c/۟ۡ۟۟ۨ;->ۧۢۤ۟([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v3, v38

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-boolean v2, v4, Lconvert/rizal/via/arsc/main/MainActivity;->i:Z

    sget-object v21, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v24, 0x1abc42

    const-string v20, "\u06e5\u06e2\u06df"

    invoke-static/range {v20 .. v20}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v20

    xor-int v24, v24, v20

    const v22, 0x1ab691

    const-string v20, "\u06e3\u06e8\u06df"

    invoke-static/range {v20 .. v20}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v20

    xor-int v22, v22, v20

    const v23, 0xdce9

    const-string v20, "\u06e8\u06e6"

    invoke-static/range {v20 .. v20}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v20

    xor-int v23, v23, v20

    invoke-static/range {v21 .. v24}, Lcom/a/b/c/۟ۡ۟۟ۨ;->ۧۢۤ۟([SIII)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v3, v21

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-boolean v2, v4, Lconvert/rizal/via/arsc/main/MainActivity;->j:Z

    sget-object v11, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v14, 0x1ac2e5

    const-string v10, "\u06e8\u06e8\u06e4"

    invoke-static {v10}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v10

    xor-int v14, v14, v10

    const v12, 0x1aa6de

    const-string v10, "\u06df\u06e3\u06e0"

    invoke-static {v10}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v10

    xor-int v12, v12, v10

    const v13, 0x1aa798

    const-string v10, "\u06df\u06e3\u06e5"

    invoke-static {v10}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v10

    xor-int v13, v13, v10

    invoke-static/range {v11 .. v14}, Landroid/conver/rizall/a/b/a/e/a/۟۟ۦ۟ۧ;->ۣۤۡ([SIII)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v3, v11

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object v2, v4, Lconvert/rizal/via/arsc/main/MainActivity;->k:Ljava/lang/String;

    sget-object v18, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v21, 0x1ab069

    const-string v17, "\u06e3\u06e5\u06e4"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v21, v21, v17

    const v19, 0x1aa602

    const-string v17, "\u06df\u06e5\u06df"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v19, v19, v17

    const v20, 0x1ab72d

    const-string v17, "\u06e3\u06e8\u06e6"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v20, v20, v17

    invoke-static/range {v18 .. v21}, Lorg/jf/baksmali/Adaptors/ۣۢ۠;->۟ۤۡ۟ۡ([SIII)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v3, v18

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object v17, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v20, 0x1abbaf

    const-string v16, "\u06e5\u06df\u06e5"

    invoke-static/range {v16 .. v16}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v16

    xor-int v20, v20, v16

    const v18, 0x1ac04d

    const-string v16, "\u06e6\u06e1\u06e5"

    invoke-static/range {v16 .. v16}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v16

    xor-int v18, v18, v16

    const v19, 0x1aab6d

    const-string v16, "\u06e0\u06e4\u06e4"

    invoke-static/range {v16 .. v16}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v16

    xor-int v19, v19, v16

    invoke-static/range {v17 .. v20}, Lcom/rizaldex/۟۠ۦۣ۠;->ۢۨۡۢ([SIII)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v2, v17

    invoke-virtual {v0, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    iput-boolean v1, v4, Lconvert/rizal/via/arsc/main/MainActivity;->e:Z

    invoke-virtual {v4, v0}, Landroid/app/Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_268

    :cond_265
    invoke-direct {v4, v5}, Lconvert/rizal/via/arsc/main/MainActivity;->a(Landroid/view/View;)V

    :goto_268
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 56

    move-object/from16 v4, p1

    move-object/from16 v3, p0

    invoke-static {v3}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->md(I)I

    move-result v0

    invoke-virtual {v3, v0}, Lconvert/rizal/via/arsc/main/MainActivity;->setTheme(I)V

    invoke-super {v3, v4}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {v3}, Lconvert/rizal/via/arsc/main/MainActivity;->AB()V

    const v0, 0x7f030123

    invoke-virtual {v3, v0}, Landroid/app/Activity;->setContentView(I)V

    const v0, 0x7f0d028e

    invoke-virtual {v3, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, v3, Lconvert/rizal/via/arsc/main/MainActivity;->c:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v0, v2, :cond_63

    sget-object v18, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v21, 0x1ac743

    const-string v17, "\u06e7\u06e1\u06e5"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v21, v21, v17

    const v19, 0x1abf52

    const-string v17, "\u06e5\u06e7\u06e8"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v19, v19, v17

    const v20, 0x1aa834

    const-string v17, "\u06df\u06e8\u06e6"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v20, v20, v17

    invoke-static/range {v18 .. v21}, Lorg2/jf/dexlib2/iface/reference/ۣۣ۟۠۠;->ۣۣ۟ۤ([SIII)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v3, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_63

    invoke-virtual {v3}, Lconvert/rizal/via/arsc/main/MainActivity;->a()V

    :cond_63
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lconvert/rizal/via/arsc/main/MainActivity;->b:Ljava/lang/String;

    const v0, 0x7f0d0292

    invoke-virtual {v3, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v3, Lconvert/rizal/via/arsc/main/MainActivity;->d:Landroid/widget/TextView;

    const v0, 0x7f0d028b

    invoke-virtual {v3, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v3, Lconvert/rizal/via/arsc/main/MainActivity;->a:Landroid/widget/TextView;

    const v2, 0x7f0702e8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setHint(I)V

    iget-object v0, v3, Lconvert/rizal/via/arsc/main/MainActivity;->a:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v3, Lconvert/rizal/via/arsc/main/MainActivity;->a:Landroid/widget/TextView;

    new-instance v2, Lconvert/rizal/via/arsc/main/MainActivity$a;

    invoke-direct {v2, v3}, Lconvert/rizal/via/arsc/main/MainActivity$a;-><init>(Lconvert/rizal/via/arsc/main/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const v0, 0x7f0d0289

    invoke-virtual {v3, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const v2, 0x7f0702ea

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(I)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d028f

    invoke-virtual {v3, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v4, :cond_14b

    iget-object v0, v3, Lconvert/rizal/via/arsc/main/MainActivity;->a:Landroid/widget/TextView;

    sget-object v30, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v33, 0x1aaf08

    const-string v29, "\u06e1\u06e1\u06e0"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v33, v33, v29

    const v31, 0x1aab1e

    const-string v29, "\u06e0\u06e0\u06e3"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v31, v31, v29

    const v32, 0x1abde6

    const-string v29, "\u06e5\u06e2\u06df"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v32, v32, v29

    invoke-static/range {v30 .. v33}, Landroid/conver/rizall/b/a/a/a/c/۟ۡ۟ۡۧ;->ۨۨۡۦ([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v2, v30

    invoke-virtual {v4, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v3, Lconvert/rizal/via/arsc/main/MainActivity;->d:Landroid/widget/TextView;

    sget-object v23, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v26, 0xdb07

    const-string v22, "\u06e7\u06e5"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v26, v26, v22

    const v24, 0x1ab13a

    const-string v22, "\u06e2\u06e7\u06e0"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v24, v24, v22

    const v25, 0x1ac1e2

    const-string v22, "\u06e6\u06e4\u06e2"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v25, v25, v22

    invoke-static/range {v23 .. v26}, Lorg/json/simple/parser/ۨۧۡۨ;->ۣ۟ۡۧۢ([SIII)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v2, v23

    invoke-virtual {v4, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v28, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v31, 0x1aaaba

    const-string v27, "\u06e0\u06e5\u06e1"

    invoke-static/range {v27 .. v27}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v27

    xor-int v31, v31, v27

    const v29, 0x1abfac

    const-string v27, "\u06e5\u06e0\u06e6"

    invoke-static/range {v27 .. v27}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v27

    xor-int v29, v29, v27

    const v30, 0x1ac941

    const-string v27, "\u06e8\u06e3\u06e3"

    invoke-static/range {v27 .. v27}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v27

    xor-int v30, v30, v27

    invoke-static/range {v28 .. v31}, Lcom/memetix/mst/sentence/ۨۢۧۦ;->ۦۧۡ۠([SIII)Ljava/lang/String;

    move-result-object v28

    move-object/from16 v0, v28

    invoke-virtual {v4, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v3, Lconvert/rizal/via/arsc/main/MainActivity;->e:Z

    :cond_14b
    invoke-direct {v3}, Lconvert/rizal/via/arsc/main/MainActivity;->b()V

    iget-boolean v4, v3, Lconvert/rizal/via/arsc/main/MainActivity;->e:Z

    if-eqz v4, :cond_159

    iget-object v4, v3, Lconvert/rizal/via/arsc/main/MainActivity;->c:Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_15e

    :cond_159
    iget-object v4, v3, Lconvert/rizal/via/arsc/main/MainActivity;->c:Landroid/widget/ProgressBar;

    invoke-virtual {v4, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :goto_15e
    invoke-direct {v3}, Lconvert/rizal/via/arsc/main/MainActivity;->e()Ljava/lang/String;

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
    invoke-virtual {v1}, Lconvert/rizal/via/arsc/main/MainActivity;->finish()V

    const/4 v0, 0x1

    goto :goto_c

    :pswitch_data_12
    .packed-switch 0x102002c
        :pswitch_d
    .end packed-switch
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 55

    move-object/from16 v3, p1

    move-object/from16 v2, p0

    iget-object v0, v2, Lconvert/rizal/via/arsc/main/MainActivity;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    sget-object v37, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v40, 0x1ab655

    const-string v36, "\u06e2\u06e1\u06e3"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v40, v40, v36

    const v38, 0x1abc75

    const-string v36, "\u06e5\u06e6\u06e6"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v38, v38, v36

    const v39, 0x1ac928

    const-string v36, "\u06e8\u06e2\u06e6"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v39, v39, v36

    invoke-static/range {v37 .. v40}, Lcom/۠ۡۥ;->۟ۢۤۦ([SIII)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v1, v37

    invoke-virtual {v3, v1, v0}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    iget-object v0, v2, Lconvert/rizal/via/arsc/main/MainActivity;->d:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    sget-object v17, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v20, 0x1ab475

    const-string v16, "\u06e5\u06e6\u06e1"

    invoke-static/range {v16 .. v16}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v16

    xor-int v20, v20, v16

    const v18, 0x1ac71e

    const-string v16, "\u06e7\u06df\u06e2"

    invoke-static/range {v16 .. v16}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v16

    xor-int v18, v18, v16

    const v19, 0xdc58

    const-string v16, "\u06e3\u06e1"

    invoke-static/range {v16 .. v16}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v16

    xor-int v19, v19, v16

    invoke-static/range {v17 .. v20}, Lcom/gmail/heagoo/apkeditor/translate/۟ۤ۟ۧۨ;->۟ۤۢۧۡ([SIII)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v1, v17

    invoke-virtual {v3, v1, v0}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    iget-boolean v0, v2, Lconvert/rizal/via/arsc/main/MainActivity;->e:Z

    sget-object v25, Lconvert/rizal/via/arsc/main/MainActivity;->short:[S

    const v28, 0x1aa83b

    const-string v24, "\u06e1\u06e3\u06e0"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v28, v28, v24

    const v26, 0xdee4

    const-string v24, "\u06e8\u06e6"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v26, v26, v24

    const v27, 0x1aba4b

    const-string v24, "\u06e4\u06e3\u06e1"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v27, v27, v24

    invoke-static/range {v25 .. v28}, Lcom/gmail/heagoo/neweditor/۟ۦۥۤۢ;->ۦۣۧۡ([SIII)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v1, v25

    invoke-virtual {v3, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-super {v2, v3}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
