.class public Lcom/gmail/heagoo/apkeditor/MainActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Lcom/gmail/heagoo/apkeditor/fa;

.field private static a:I

.field private static b:I

.field private static final short:[S

.field private c:Lcom/gmail/heagoo/apkeditor/MainActivity;

.field d:Landroid/content/SharedPreferences;

.field e:Landroid/view/View;

.field f:Landroid/view/View;

.field g:Landroid/view/View;

.field h:Landroid/view/View;

.field private i:I

.field j:Landroid/view/View;

.field k:Landroid/view/View;

.field l:Landroid/view/View;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x199

    new-array v0, v0, [S

    fill-array-data v0, :array_38

    sput-object v0, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    sget-object v27, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v30, 0x1ab6b0

    const-string v26, "\u06e2\u06e8\u06e5"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0x1abe25

    const-string v26, "\u06e5\u06e4\u06e4"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x1abe0c

    const-string v26, "\u06e5\u06e3\u06e2"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Lcom/android/dx/cf/cst/ۨۡۢ۠;->۟ۢۡۦۢ([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v0, v27

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void

    nop

    :array_38
    .array-data 2
        0x59cs
        0x596s
        0x59cs
        0x58cs
        0x587s
        0x58as
        0x58cs
        0x584s
        0x28fs
        0x297s
        0x28as
        0x293s
        0x2d6s
        0x280s
        0x295s
        0x294s
        0x9fes
        0x9e6s
        0x9fbs
        0x9e2s
        0x9a7s
        0x9eds
        0x9ebs
        0xc3as
        0xc2es
        0xc34s
        0xc27s
        0xb87s
        0xb93s
        0xb89s
        0xb9as
        0x427s
        0x46as
        0x461s
        0x466s
        0x60as
        0x60as
        0x61bs
        0x61fs
        0x611s
        0xb8fs
        0xb8fs
        0xb9es
        0xb9as
        0xb94s
        0x335s
        0x332s
        0x33as
        0x333s
        0x3a6s
        0x3a1s
        0x3a6s
        0x3bbs
        0x3a6s
        0x3aes
        0x3a3s
        0x3a6s
        0x3b5s
        0x3aas
        0x3abs
        0x51fs
        0x504s
        0x517s
        0x50cs
        0x501s
        0x51bs
        0x504s
        0x50cs
        0x55fs
        0x55ds
        0x55fs
        0x55ds
        0x929s
        0x938s
        0x923s
        0x948s
        0x92ds
        0x90cs
        0x901s
        0x91cs
        0x907s
        0x91as
        0x948s
        0x901s
        0x91bs
        0x948s
        0x909s
        0x948s
        0x91es
        0x90ds
        0x91as
        0x911s
        0x948s
        0x91ds
        0x91bs
        0x90ds
        0x90es
        0x91ds
        0x904s
        0x948s
        0x90ds
        0x90cs
        0x901s
        0x91cs
        0x901s
        0x906s
        0x90fs
        0x948s
        0x909s
        0x918s
        0x918s
        0x37es
        0x349s
        0x340s
        0x349s
        0x34ds
        0x35fs
        0x349s
        0x348s
        0x30cs
        0x34es
        0x355s
        0x30cs
        0x37es
        0x345s
        0x356s
        0x347s
        0x345s
        0x30cs
        0x37es
        0x345s
        0x356s
        0x34ds
        0x340s
        0x348s
        0x345s
        0xba0s
        0xbbbs
        0xba8s
        0xbb3s
        0xbbes
        0xba4s
        0xbbbs
        0xbb3s
        0xbe0s
        0xbe2s
        0xbe0s
        0xbe2s
        0xaaes
        0xabfs
        0xaa4s
        0xacfs
        0xaaas
        0xa8bs
        0xa86s
        0xa9bs
        0xa80s
        0xa9ds
        0xacfs
        0xa86s
        0xa9cs
        0xacfs
        0xa8es
        0xacfs
        0xa99s
        0xa8as
        0xa9ds
        0xa96s
        0xacfs
        0xa9as
        0xa9cs
        0xa8as
        0xa89s
        0xa9as
        0xa83s
        0xacfs
        0xa8as
        0xa8bs
        0xa86s
        0xa9bs
        0xa86s
        0xa81s
        0xa88s
        0xacfs
        0xa8es
        0xa9fs
        0xa9fs
        0x767s
        0x750s
        0x759s
        0x750s
        0x754s
        0x746s
        0x750s
        0x751s
        0x715s
        0x757s
        0x74cs
        0x715s
        0x767s
        0x75cs
        0x74fs
        0x75es
        0x75cs
        0x715s
        0x767s
        0x75cs
        0x74fs
        0x754s
        0x759s
        0x751s
        0x75cs
        0xcd6s
        0xcd7s
        0xcdas
        0xcdbs
        0xce1s
        0xcces
        0xcccs
        0xcd4s
        0xc2fs
        0xc34s
        0xc33s
        0xc2bs
        0xc03s
        0xc33s
        0xc38s
        0xc39s
        0xc24s
        0x974s
        0x96fs
        0x968s
        0x970s
        0x958s
        0x96es
        0x969s
        0x961s
        0x968s
        0xa5es
        0xa5fs
        0xa52s
        0xa53s
        0xa69s
        0xa53s
        0xa4es
        0xa5fs
        0xa42s
        0x513s
        0x508s
        0x50fs
        0x517s
        0x53fs
        0x516s
        0x505s
        0x512s
        0x509s
        0x506s
        0x519s
        0x315s
        0x30es
        0x309s
        0x311s
        0x339s
        0x315s
        0x30fs
        0x301s
        0x308s
        0x4dcs
        0x4c7s
        0x4c0s
        0x4d8s
        0x4f0s
        0x4cbs
        0x4cds
        0x5c2s
        0x589s
        0x588s
        0x58es
        0x582s
        0x589s
        0x588s
        0x589s
        0x52es
        0x529s
        0x521s
        0x528s
        0x998s
        0x99fs
        0x998s
        0x985s
        0x998s
        0x990s
        0x99ds
        0x998s
        0x98bs
        0x994s
        0x995s
        0x54bs
        0x506s
        0x50ds
        0x50as
        0x186s
        0x186s
        0x197s
        0x193s
        0x50cs
        0x51es
        0x51es
        0x508s
        0x519s
        0x51es
        0x542s
        0x50cs
        0x50cs
        0x51ds
        0x519s
        0xbcbs
        0xbc4s
        0xbces
        0xbd8s
        0xbc5s
        0xbc3s
        0xbces
        0xb84s
        0xbc0s
        0xbcbs
        0xbd8s
        0x5bds
        0x5b2s
        0x5b8s
        0x5aes
        0x5b3s
        0x5b5s
        0x5b8s
        0x5f2s
        0x5acs
        0x5b9s
        0x5aes
        0x5b1s
        0x5b5s
        0x5afs
        0x5afs
        0x5b5s
        0x5b3s
        0x5b2s
        0x5f2s
        0x58bs
        0x58es
        0x595s
        0x588s
        0x599s
        0x583s
        0x599s
        0x584s
        0x588s
        0x599s
        0x58es
        0x592s
        0x59ds
        0x590s
        0x583s
        0x58fs
        0x588s
        0x593s
        0x58es
        0x59ds
        0x59bs
        0x599s
        0x736s
        0x739s
        0x733s
        0x725s
        0x738s
        0x73es
        0x733s
        0x779s
        0x727s
        0x732s
        0x725s
        0x73as
        0x73es
        0x724s
        0x724s
        0x73es
        0x738s
        0x739s
        0x779s
        0x700s
        0x705s
        0x71es
        0x703s
        0x712s
        0x708s
        0x712s
        0x70fs
        0x703s
        0x712s
        0x705s
        0x719s
        0x716s
        0x71bs
        0x708s
        0x704s
        0x703s
        0x718s
        0x705s
        0x716s
        0x710s
        0x712s
    .end array-data
.end method

.method public constructor <init>()V
    .registers 53

    move-object/from16 v1, p0

    invoke-direct {v1}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    iput v0, v1, Lcom/gmail/heagoo/apkeditor/MainActivity;->i:I

    iput-object v1, v1, Lcom/gmail/heagoo/apkeditor/MainActivity;->c:Lcom/gmail/heagoo/apkeditor/MainActivity;

    return-void
.end method

.method private AB()V
    .registers 59

    move-object/from16 v7, p0

    const/4 v6, 0x1

    invoke-virtual {v7}, Lcom/gmail/heagoo/apkeditor/MainActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {v7}, Lcom/gmail/heagoo/apkeditor/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f030000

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

    const v4, 0x7f070028

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    sget-object v4, Lcom/gmail/heagoo/apkeditor/la;->a:Lcom/gmail/heagoo/apkeditor/la;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Lcom/gmail/heagoo/apkeditor/lb;

    invoke-direct {v4, v7}, Lcom/gmail/heagoo/apkeditor/lb;-><init>(Lcom/gmail/heagoo/apkeditor/MainActivity;)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;Landroid/app/ActionBar$LayoutParams;)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    const v0, 0x7f020163

    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->setHomeAsUpIndicator(I)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Z
    .registers 53

    move-object/from16 v1, p0

    const/4 v0, 0x1

    return v0
.end method

.method private c()V
    .registers 55

    move-object/from16 v3, p0

    :try_start_2
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3}, Lcom/gmail/heagoo/apkeditor/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    sget-object v39, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v42, 0x1aa5f0

    const-string v38, "\u06df\u06df\u06e8"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v42, v42, v38

    const v40, 0x1ac5cc

    const-string v38, "\u06e7\u06e5\u06e2"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v40, v40, v38

    const v41, 0x1ac8c6

    const-string v38, "\u06e8\u06df\u06e5"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v41, v41, v38

    invoke-static/range {v39 .. v42}, Lorg2/jf/baksmali/۟ۦۣۡۤ;->ۧۧۤۨ([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v2, v39

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_41

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/io/File;->setWritable(Z)Z

    :cond_41
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3}, Lcom/gmail/heagoo/apkeditor/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    sget-object v26, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v29, 0x1aa756

    const-string v25, "\u06e1\u06e2\u06e0"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v29, v29, v25

    const v27, 0x1ab696

    const-string v25, "\u06e3\u06e3\u06e6"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v27, v27, v25

    const v28, 0x1ac54c

    const-string v25, "\u06e7\u06e1\u06e5"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v28, v28, v25

    invoke-static/range {v26 .. v29}, Lcom/beust/jcommander/converters/ۢۨۧۥ;->ۣۣۨۦ([SIII)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v2, v26

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_80

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/io/File;->setWritable(Z)Z
    :try_end_80
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_80} :catch_1c8

    :cond_80
    :goto_80
    :try_start_80
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3}, Lcom/gmail/heagoo/apkeditor/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    sget-object v41, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v44, 0x1ab631

    const-string v40, "\u06e4\u06e4\u06e6"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v44, v44, v40

    const v42, 0x1ac17d

    const-string v40, "\u06e6\u06e0\u06e4"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v42, v42, v40

    const v43, 0x1aaf38

    const-string v40, "\u06e1\u06e5\u06e0"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v43, v43, v40

    invoke-static/range {v41 .. v44}, Lorg2/jf/dexlib2/ۦۣۧۡ;->۟ۡۢۢۥ([SIII)Ljava/lang/String;

    move-result-object v41

    move-object/from16 v2, v41

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_101

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x14

    if-lt v1, v2, :cond_101

    invoke-virtual {v3}, Lcom/gmail/heagoo/apkeditor/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    sget-object v27, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v30, 0x1ab56a

    const-string v26, "\u06e5\u06e7\u06e2"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0x1abe11

    const-string v26, "\u06e5\u06e3\u06e8"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x1aa7c6

    const-string v26, "\u06df\u06e5\u06e8"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Landroid/support/print/۟ۥ۟ۧ۟;->ۨۡ۠ۨ([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v2, v27

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-static {v1, v2}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/io/File;->setExecutable(Z)Z

    :cond_101
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lcom/gmail/heagoo/apkeditor/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v34, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v37, 0x1aa3d7

    const-string v33, "\u06df\u06e6\u06e6"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v37, v37, v33

    const v35, 0x1abdb3

    const-string v33, "\u06e5\u06e0\u06e7"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v35, v35, v33

    const v36, 0x1ab318

    const-string v33, "\u06e2\u06e6\u06e0"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v36, v36, v33

    invoke-static/range {v34 .. v37}, Landroid/support/v4/accessibilityservice/ۦۤۦۡ;->ۣ۟۠۠ۨ([SIII)Ljava/lang/String;

    move-result-object v34

    move-object/from16 v2, v34

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v29, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v32, 0x1aa894

    const-string v28, "\u06e1\u06e3\u06e1"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v32, v32, v28

    const v30, 0x1aba28

    const-string v28, "\u06e4\u06e1\u06e8"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v30, v30, v28

    const v31, 0x1ac5ad

    const-string v28, "\u06e7\u06e4\u06e5"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v31, v31, v28

    invoke-static/range {v29 .. v32}, Landroid/conver/rizall/b/a/a/a/b/ۢۥۥۡ;->۟ۦۧ۟ۨ([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v2, v29

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_17e

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_17e
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1c7

    invoke-virtual {v3}, Lcom/gmail/heagoo/apkeditor/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    sget-object v16, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v19, 0x1ac26a

    const-string v15, "\u06e8\u06e5\u06e1"

    invoke-static {v15}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v15

    xor-int v19, v19, v15

    const v17, 0x1abe8a

    const-string v15, "\u06e5\u06e8\u06e5"

    invoke-static {v15}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v15

    xor-int v17, v17, v15

    const v18, 0x1aaf04

    const-string v15, "\u06e1\u06e3\u06e3"

    invoke-static {v15}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v15

    xor-int v18, v18, v15

    invoke-static/range {v16 .. v19}, Lnet/lingala/zip4j/crypto/PBKDF2/۟ۥۤۢ۠;->ۣ۠ۧۧ([SIII)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v2, v16

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-static {v1, v2}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/io/File;->setExecutable(Z)Z
    :try_end_1c7
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_1c7} :catch_1ce

    :cond_1c7
    :goto_1c7
    return-void

    :catch_1c8
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_80

    :catch_1ce
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1c7
.end method

.method public static native isX86()I
.end method

.method public static native it(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public static lang(Lcom/gmail/heagoo/apkeditor/MainActivity;)V
    .registers 52

    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/gmail/heagoo/common/e;->l(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lc(Landroid/view/View;)V
    .registers 1

    sget p0, Lcom/gmail/heagoo/apkeditor/MainActivity;->a:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/gmail/heagoo/apkeditor/MainActivity;->a:I

    return-void
.end method

.method public static native md(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;I)V
.end method

.method public static native mg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V
.end method

.method private resetTools()V
    .registers 55

    move-object/from16 v3, p0

    const/4 v2, 0x0

    sget-object v42, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v45, 0x1ab1f9

    const-string v41, "\u06e2\u06e2\u06e5"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v45, v45, v41

    const v43, 0x1aab68

    const-string v41, "\u06e0\u06e3\u06e8"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v43, v43, v41

    const v44, 0x1abe65

    const-string v41, "\u06e5\u06e6\u06e2"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v44, v44, v41

    invoke-static/range {v42 .. v45}, Lcom/android/dx/util/۟ۤۥۡ;->ۧۨۧۤ([SIII)Ljava/lang/String;

    move-result-object v42

    move-object/from16 v0, v42

    invoke-virtual {v3, v0, v2}, Lcom/gmail/heagoo/apkeditor/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v14, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v17, 0x1ab12d

    const-string v13, "\u06e2\u06e4\u06e4"

    invoke-static {v13}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v13

    xor-int v17, v17, v13

    const v15, 0xdccc

    const-string v13, "\u06e8\u06e5"

    invoke-static {v13}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v13

    xor-int v15, v15, v13

    const v16, 0x1abeab

    const-string v13, "\u06e5\u06e8\u06e3"

    invoke-static {v13}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v13

    xor-int v16, v16, v13

    invoke-static/range {v14 .. v17}, Landroid/support/graphics/drawable/ۨۦۨۨ;->ۣۨۢۢ([SIII)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v1, v14

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const v0, 0x7f0702d3

    const/4 v1, 0x1

    invoke-static {v3, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static native vc(Ljava/lang/Object;I)I
.end method

.method private via()V
    .registers 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object v0, v9

    move-object v6, v0

    invoke-static {v6}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    move-object v2, v6

    move-object v6, v2

    sget-object v30, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v33, 0x1aaa6e

    const-string v29, "\u06e1\u06e3\u06e5"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v33, v33, v29

    const v31, 0x1aaad4

    const-string v29, "\u06e0\u06e0\u06e8"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v31, v31, v29

    const v32, 0x1ac1a6

    const-string v29, "\u06e6\u06e2\u06e6"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v32, v32, v29

    invoke-static/range {v30 .. v33}, Ljadx/core/dex/instructions/args/ۥۧۧۢ;->ۣۢ۠ۤ([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v7, v30

    const/4 v8, 0x0

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    move v3, v6

    move-object v6, v0

    const v7, 0x7f0d0005

    invoke-virtual {v6, v7}, Lcom/gmail/heagoo/apkeditor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    move-object v4, v6

    move v6, v3

    if-eqz v6, :cond_75

    move-object v6, v4

    sget-object v25, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v28, 0x1aa2ca

    const-string v24, "\u06e0\u06e6\u06e8"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v28, v28, v24

    const v26, 0x1ac257

    const-string v24, "\u06e6\u06e6\u06df"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v26, v26, v24

    const v27, 0x1ab600

    const-string v24, "\u06e3\u06e0\u06e4"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v27, v27, v24

    invoke-static/range {v25 .. v28}, Lorg2/jf/dexlib2/analysis/reflection/ۥۢۢۥ;->ۡۢۤۢ([SIII)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v7, v25

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_74
    return-void

    :cond_75
    move-object v6, v4

    sget-object v42, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v45, 0x1aa42e

    const-string v41, "\u06df\u06df\u06e2"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v45, v45, v41

    const v43, 0x1aa879

    const-string v41, "\u06df\u06e8\u06df"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v43, v43, v41

    const v44, 0x1ac9fd

    const-string v41, "\u06e8\u06e8\u06e4"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v44, v44, v41

    invoke-static/range {v42 .. v45}, Lorg/jf/dexlib2/writer/pool/ۧۥۥۣ;->ۣۡۨۢ([SIII)Ljava/lang/String;

    move-result-object v42

    move-object/from16 v7, v42

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_74
.end method

.method private via2()V
    .registers 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v9, p0

    move-object v0, v9

    move-object v6, v0

    invoke-static {v6}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    move-object v2, v6

    move-object v6, v2

    sget-object v21, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v24, 0x1aa574

    const-string v20, "\u06e1\u06e0\u06e5"

    invoke-static/range {v20 .. v20}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v20

    xor-int v24, v24, v20

    const v22, 0x1ab62e

    const-string v20, "\u06e3\u06e4\u06e7"

    invoke-static/range {v20 .. v20}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v20

    xor-int v22, v22, v20

    const v23, 0x1ab2ee

    const-string v20, "\u06e2\u06e4\u06e4"

    invoke-static/range {v20 .. v20}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v20

    xor-int v23, v23, v20

    invoke-static/range {v21 .. v24}, Lcom/android/builder/profile/ۣۣ۟ۡ۠;->۟ۤ۟ۢۦ([SIII)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v7, v21

    const/4 v8, 0x0

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    move v3, v6

    move-object v6, v0

    const v7, 0x7f0d0006

    invoke-virtual {v6, v7}, Lcom/gmail/heagoo/apkeditor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    move-object v4, v6

    move v6, v3

    if-eqz v6, :cond_75

    move-object v6, v4

    sget-object v47, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v50, 0xd6c8

    const-string v46, "\u06e1\u06e8"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v50, v50, v46

    const v48, 0x1ab973

    const-string v46, "\u06e4\u06e0\u06e3"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v48, v48, v46

    const v49, 0xdc45

    const-string v46, "\u06e3\u06e5"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v49, v49, v46

    invoke-static/range {v47 .. v50}, Landroid/support/graphics/drawable/ۣ۟۠۠۠;->ۧۥۣۢ([SIII)Ljava/lang/String;

    move-result-object v47

    move-object/from16 v7, v47

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_74
    return-void

    :cond_75
    move-object v6, v4

    sget-object v16, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v19, 0x1ab577

    const-string v15, "\u06e2\u06df\u06df"

    invoke-static {v15}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v15

    xor-int v19, v19, v15

    const v17, 0x1abd70

    const-string v15, "\u06e5\u06e1\u06e7"

    invoke-static {v15}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v15

    xor-int v17, v17, v15

    const v18, 0x1ab270

    const-string v15, "\u06e2\u06e0\u06e7"

    invoke-static {v15}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v15

    xor-int v18, v18, v15

    invoke-static/range {v16 .. v19}, Lcom/android/builder/dependency/۟ۧۥۦۡ;->۟ۦ۠ۤ۠([SIII)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v7, v16

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_74
.end method

.method private visibilityButtons()V
    .registers 58

    move-object/from16 v6, p0

    const/16 v5, 0x8

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, Ljava/lang/Boolean;

    iget-object v1, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->d:Landroid/content/SharedPreferences;

    sget-object v30, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v33, 0x1ab578

    const-string v29, "\u06e4\u06df\u06e1"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v33, v33, v29

    const v31, 0x1ac2f4

    const-string v29, "\u06e6\u06e6\u06e0"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v31, v31, v29

    const v32, 0x1ab6ac

    const-string v29, "\u06e3\u06e4\u06e5"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v32, v32, v29

    invoke-static/range {v30 .. v33}, Lnet/lingala/zip4j/crypto/PBKDF2/ۡۤۨ۟;->ۨۤۤۢ([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v2, v30

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Boolean;-><init>(Z)V

    new-instance v1, Ljava/lang/Boolean;

    invoke-direct {v1, v4}, Ljava/lang/Boolean;-><init>(Z)V

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1de

    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->e:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    :goto_4a
    new-instance v0, Ljava/lang/Boolean;

    iget-object v1, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->d:Landroid/content/SharedPreferences;

    sget-object v32, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v35, 0x1ab21d

    const-string v31, "\u06e5\u06e5\u06e1"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v35, v35, v31

    const v33, 0x1ac550

    const-string v31, "\u06e7\u06e3\u06e8"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v33, v33, v31

    const v34, 0xdcb3

    const-string v31, "\u06e6\u06e0"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v34, v34, v31

    invoke-static/range {v32 .. v35}, Lcom/gmail/heagoo/apkeditor/ac/۟ۤۨۥۤ;->۟ۤۧۢۧ([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v2, v32

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Boolean;-><init>(Z)V

    new-instance v1, Ljava/lang/Boolean;

    invoke-direct {v1, v4}, Ljava/lang/Boolean;-><init>(Z)V

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e5

    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->f:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_8e
    new-instance v0, Ljava/lang/Boolean;

    iget-object v1, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->d:Landroid/content/SharedPreferences;

    sget-object v31, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v34, 0x1ab340

    const-string v30, "\u06e4\u06e3\u06e6"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v34, v34, v30

    const v32, 0xdcc7

    const-string v30, "\u06e1\u06e3"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v32, v32, v30

    const v33, 0x1ac5ea

    const-string v30, "\u06e7\u06e6\u06e2"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v33, v33, v30

    invoke-static/range {v31 .. v34}, Landroid/conver/rizall/b/a/a/a/c/۟ۡ۟ۡۧ;->ۨۨۡۦ([SIII)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v2, v31

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Boolean;-><init>(Z)V

    new-instance v1, Ljava/lang/Boolean;

    invoke-direct {v1, v4}, Ljava/lang/Boolean;-><init>(Z)V

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1ec

    :goto_cd
    new-instance v0, Ljava/lang/Boolean;

    iget-object v1, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->d:Landroid/content/SharedPreferences;

    sget-object v33, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v36, 0xd6c9

    const-string v32, "\u06e8\u06e7"

    invoke-static/range {v32 .. v32}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v32

    xor-int v36, v36, v32

    const v34, 0x1abecc

    const-string v32, "\u06e5\u06e4\u06e1"

    invoke-static/range {v32 .. v32}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v32

    xor-int v34, v34, v32

    const v35, 0x1ac256

    const-string v32, "\u06e6\u06e8\u06e1"

    invoke-static/range {v32 .. v32}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v32

    xor-int v35, v35, v32

    invoke-static/range {v33 .. v36}, Lnet/lingala/zip4j/exception/ۥ۠ۧۢ;->۟ۦ۠ۥۢ([SIII)Ljava/lang/String;

    move-result-object v33

    move-object/from16 v2, v33

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Boolean;-><init>(Z)V

    new-instance v1, Ljava/lang/Boolean;

    invoke-direct {v1, v4}, Ljava/lang/Boolean;-><init>(Z)V

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1ee

    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->h:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    :goto_111
    new-instance v0, Ljava/lang/Boolean;

    iget-object v1, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->d:Landroid/content/SharedPreferences;

    sget-object v32, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v35, 0x1aae64

    const-string v31, "\u06e0\u06e1\u06e5"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v35, v35, v31

    const v33, 0x1ac2f2

    const-string v31, "\u06e6\u06e5\u06e4"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v33, v33, v31

    const v34, 0x1abe2b

    const-string v31, "\u06e5\u06e4\u06df"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v34, v34, v31

    invoke-static/range {v32 .. v35}, Lcom/gmail/heagoo/apkeditor/ac/ۥۣۣ۠;->۟ۢۢۥ۠([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v2, v32

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Boolean;-><init>(Z)V

    new-instance v1, Ljava/lang/Boolean;

    invoke-direct {v1, v4}, Ljava/lang/Boolean;-><init>(Z)V

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f5

    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->j:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_155
    new-instance v0, Ljava/lang/Boolean;

    iget-object v1, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->d:Landroid/content/SharedPreferences;

    sget-object v18, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v21, 0x1aada2

    const-string v17, "\u06e1\u06e1\u06e4"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v21, v21, v17

    const v19, 0x1aaa62

    const-string v17, "\u06e0\u06e4\u06e4"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v19, v19, v17

    const v20, 0x1aab4b

    const-string v17, "\u06e0\u06e3\u06e5"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v20, v20, v17

    invoke-static/range {v18 .. v21}, Landroid/support/graphics/drawable/ۣ۟۠۠۠;->ۧۥۣۢ([SIII)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v2, v18

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Boolean;-><init>(Z)V

    new-instance v1, Ljava/lang/Boolean;

    invoke-direct {v1, v4}, Ljava/lang/Boolean;-><init>(Z)V

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1fc

    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->k:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_199
    new-instance v0, Ljava/lang/Boolean;

    iget-object v1, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->d:Landroid/content/SharedPreferences;

    sget-object v33, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v36, 0x1ab22f

    const-string v32, "\u06e3\u06e3\u06e0"

    invoke-static/range {v32 .. v32}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v32

    xor-int v36, v36, v32

    const v34, 0x1ab78f

    const-string v32, "\u06e3\u06e3\u06e4"

    invoke-static/range {v32 .. v32}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v32

    xor-int v34, v34, v32

    const v35, 0x1aaf18

    const-string v32, "\u06e1\u06e4\u06e2"

    invoke-static/range {v32 .. v32}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v32

    xor-int v35, v35, v32

    invoke-static/range {v33 .. v36}, Lcom/rizalvia/apkeditor/pro/۟۠ۤۢۢ;->ۣۧۧۦ([SIII)Ljava/lang/String;

    move-result-object v33

    move-object/from16 v2, v33

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Boolean;-><init>(Z)V

    new-instance v1, Ljava/lang/Boolean;

    invoke-direct {v1, v4}, Ljava/lang/Boolean;-><init>(Z)V

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_202

    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->l:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_1dd
    return-void

    :cond_1de
    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->e:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_4a

    :cond_1e5
    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->f:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_8e

    :cond_1ec
    goto/16 :goto_cd

    :cond_1ee
    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->h:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_111

    :cond_1f5
    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->j:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_155

    :cond_1fc
    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->k:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_199

    :cond_202
    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->l:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1dd
.end method

.method public final a()V
    .registers 54

    move-object/from16 v2, p0

    :try_start_2
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/ApkComposeService;

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->stopService(Landroid/content/Intent;)Z

    invoke-static {}, Lcom/gmail/heagoo/httpserver/e;->a()Lcom/gmail/heagoo/httpserver/e;

    invoke-static {v2}, Lcom/gmail/heagoo/httpserver/e;->b(Landroid/app/Activity;)V

    invoke-virtual {v2}, Lcom/gmail/heagoo/apkeditor/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v32, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v35, 0x1aa292

    const-string v31, "\u06df\u06e3\u06e3"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v35, v35, v31

    const v33, 0x1aaa4c

    const-string v31, "\u06e0\u06e4\u06e2"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v33, v33, v31

    const v34, 0x1aa7f4

    const-string v31, "\u06df\u06e7\u06e4"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v34, v34, v31

    invoke-static/range {v32 .. v35}, Landroid/support/swiperefreshlayout/ۣ۟۟۟ۦ;->ۥ۟ۥۡ([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v1, v32

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/gmail/heagoo/common/h;->a(Ljava/io/File;)V
    :try_end_5c
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5c} :catch_5d

    :goto_5c
    return-void

    :catch_5d
    move-exception v0

    goto :goto_5c
.end method

.method public final b()V
    .registers 53

    move-object/from16 v1, p0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method public final checkingInstruments()V
    .registers 61

    move-object/from16 v9, p0

    sget-object v28, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v31, 0x1acc4d

    const-string v27, "\u06e8\u06e1\u06e3"

    invoke-static/range {v27 .. v27}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v27

    xor-int v31, v31, v27

    const v29, 0x1abba4

    const-string v27, "\u06e4\u06e7\u06e1"

    invoke-static/range {v27 .. v27}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v27

    xor-int v29, v29, v27

    const v30, 0x1ac243

    const-string v27, "\u06e6\u06e7\u06e8"

    invoke-static/range {v27 .. v27}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v27

    xor-int v30, v30, v27

    invoke-static/range {v28 .. v31}, Lorg2/jf/dexlib2/dexbacked/instruction/ۣ۟ۦۢ۠;->ۤۦ۠ۨ([SIII)Ljava/lang/String;

    move-result-object v28

    move-object/from16 v0, v28

    const/4 v1, 0x0

    invoke-virtual {v9, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sget-object v26, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v29, 0x1ac116

    const-string v25, "\u06e8\u06e0\u06df"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v29, v29, v25

    const v27, 0x1ac31b

    const-string v25, "\u06e6\u06e5\u06e4"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v27, v27, v25

    const v28, 0x1aba0d

    const-string v25, "\u06e4\u06e1\u06e3"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v28, v28, v25

    invoke-static/range {v26 .. v29}, Lcom/google2/common/base/internal/۟۠۠۠۟;->ۤ۟ۤ۠([SIII)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v2, v26

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_160

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v31, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v34, 0x1ac344

    const-string v30, "\u06e7\u06e8\u06e1"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v34, v34, v30

    const v32, 0x1abb89

    const-string v30, "\u06e4\u06e6\u06e2"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v32, v32, v30

    const v33, 0x1ac5a2

    const-string v30, "\u06e7\u06e4\u06e3"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v33, v33, v30

    invoke-static/range {v31 .. v34}, Lcom/android/dx/command/dump/ۦۢ۟ۦ;->۟۠ۢۥۦ([SIII)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v2, v31

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/io/File;

    sget-object v25, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v28, 0x1ac7c4

    const-string v24, "\u06e7\u06e8\u06e4"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v28, v28, v24

    const v26, 0x1ac046

    const-string v24, "\u06e6\u06e0\u06e5"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v26, v26, v24

    const v27, 0x1aa767

    const-string v24, "\u06df\u06e2\u06e6"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v27, v27, v24

    invoke-static/range {v25 .. v28}, Lcom/a/b/c/b/a/۟۟ۨۦۨ;->ۥ۠ۨۨ([SIII)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v3, v25

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Lcom/gmail/heagoo/apkeditor/MainActivity;->fileSize(Ljava/io/File;)J

    move-result-wide v3

    const-wide/32 v5, 0xc82f8

    const/4 v7, 0x1

    cmp-long v8, v3, v5

    if-eqz v8, :cond_db

    :goto_d9
    const/4 v2, 0x1

    goto :goto_119

    :cond_db
    const-wide/16 v3, 0x0

    :try_start_dd
    invoke-static {v2}, Lorg/apache/commons/io/FileUtils;->checksumCRC32(Ljava/io/File;)J

    move-result-wide v3
    :try_end_e1
    .catch Ljava/io/IOException; {:try_start_dd .. :try_end_e1} :catch_e2

    goto :goto_e6

    :catch_e2
    move-exception v2

    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    :goto_e6
    sget-object v20, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v23, 0x1acd9d

    const-string v19, "\u06e8\u06e0\u06e8"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v23, v23, v19

    const v21, 0x1aaa89

    const-string v19, "\u06e0\u06e7\u06df"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v21, v21, v19

    const v22, 0x1ab6ee

    const-string v19, "\u06e3\u06e6\u06e8"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v22, v22, v19

    invoke-static/range {v20 .. v23}, Lorg/jf/dexlib2/iface/debug/۟۠ۨۢۥ;->ۣ۟۟ۦۣ([SIII)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v2, v20

    invoke-virtual {v9, v2}, Lcom/gmail/heagoo/apkeditor/MainActivity;->getCrc(Ljava/lang/String;)J

    move-result-wide v5

    cmp-long v2, v5, v3

    if-eqz v2, :cond_118

    goto :goto_d9

    :cond_118
    const/4 v2, 0x0

    :goto_119
    new-instance v3, Ljava/io/File;

    sget-object v46, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v49, 0x1aca4e

    const-string v45, "\u06e6\u06e4\u06e2"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v49, v49, v45

    const v47, 0x1ac89b

    const-string v45, "\u06e8\u06e6\u06e5"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v47, v47, v45

    const v48, 0x1ac563

    const-string v45, "\u06e7\u06e2\u06e3"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v48, v48, v45

    invoke-static/range {v46 .. v49}, Lcom/google2/common/math/ۢ۟ۤۥ;->۟ۢۤ۠ۨ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v4, v46

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Lcom/gmail/heagoo/apkeditor/MainActivity;->fileSize(Ljava/io/File;)J

    move-result-wide v3

    const-wide/32 v5, 0x13b1c8

    cmp-long v0, v3, v5

    if-eqz v0, :cond_153

    goto :goto_154

    :cond_153
    move v7, v2

    :goto_154
    if-eqz v7, :cond_160

    const v0, 0x7f070150

    invoke-static {v9, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_160
    return-void
.end method

.method public final fileSize(Ljava/io/File;)J
    .registers 55

    move-object/from16 v3, p1

    move-object/from16 v2, p0

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    :cond_f
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final getCrc(Ljava/lang/String;)J
    .registers 57

    move-object/from16 v5, p1

    move-object/from16 v4, p0

    const-wide/16 v0, 0x0

    :try_start_6
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-virtual {v4}, Landroid/app/Activity;->getPackageCodePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v0

    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_1a} :catch_1b

    goto :goto_1f

    :catch_1b
    move-exception v5

    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    :goto_1f
    return-wide v0
.end method

.method public llc(Landroid/view/View;)Z
    .registers 57

    move-object/from16 v5, p1

    move-object/from16 v4, p0

    const/4 v3, 0x5

    const/4 v0, 0x0

    sget v1, Lcom/gmail/heagoo/apkeditor/MainActivity;->a:I

    if-lt v1, v3, :cond_1d

    new-instance v1, Ljava/lang/String;

    const/16 v2, 0xa

    new-array v2, v2, [B

    fill-array-data v2, :array_24

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    invoke-static {v4, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :cond_1d
    sget v1, Lcom/gmail/heagoo/apkeditor/MainActivity;->a:I

    if-lt v1, v3, :cond_22

    const/4 v0, 0x1

    :cond_22
    return v0

    nop

    :array_24
    .array-data 1
        0x2dt
        0x52t
        0x69t
        0x7at
        0x61t
        0x6ct
        0x56t
        0x69t
        0x61t
        0x2dt
    .end array-data
.end method

.method public onBackPressed()V
    .registers 52

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->finish()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 57

    move-object/from16 v5, p1

    move-object/from16 v4, p0

    invoke-virtual {v5}, Landroid/view/View;->getId()I

    move-result v0

    sparse-switch v0, :sswitch_data_8e

    :goto_b
    return-void

    :sswitch_c
    invoke-static {v4}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/FileListActivity;

    invoke-direct {v0, v4, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_b

    :sswitch_1a
    invoke-static {v4}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/UserAppActivity;

    invoke-direct {v0, v4, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_b

    :sswitch_28
    invoke-static {v4}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/prj/ProjectListActivity;

    invoke-direct {v0, v4, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_b

    :sswitch_36
    invoke-static {v4}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/OdexPatchActivity;

    invoke-direct {v0, v4, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_b

    :sswitch_44
    invoke-static {v4}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/SettingActivity;

    invoke-direct {v0, v4, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_b

    :sswitch_52
    invoke-static {v4}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/ey;

    iget-object v1, v4, Lcom/gmail/heagoo/apkeditor/MainActivity;->c:Lcom/gmail/heagoo/apkeditor/MainActivity;

    iget-object v2, v4, Lcom/gmail/heagoo/apkeditor/MainActivity;->c:Lcom/gmail/heagoo/apkeditor/MainActivity;

    const/4 v3, -0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/gmail/heagoo/apkeditor/ey;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ey;->show()V

    goto :goto_b

    :sswitch_63
    invoke-static {v4}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/VerifyActivity;

    invoke-direct {v0, v4, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_b

    :sswitch_71
    invoke-static {v4}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/SelectFileActivity;

    invoke-direct {v0, v4, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_b

    :sswitch_7f
    invoke-static {v4}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/SelectDbActivity;

    invoke-direct {v0, v4, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_b

    :sswitch_data_8e
    .sparse-switch
        0x7f0d0248 -> :sswitch_c
        0x7f0d0249 -> :sswitch_1a
        0x7f0d024a -> :sswitch_28
        0x7f0d024b -> :sswitch_36
        0x7f0d024d -> :sswitch_44
        0x7f0d024e -> :sswitch_52
        0x7f0d0259 -> :sswitch_71
        0x7f0d025b -> :sswitch_63
        0x7f0d026c -> :sswitch_7f
    .end sparse-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 59

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    const/4 v5, 0x0

    const/4 v4, 0x1

    invoke-static {v6}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->md(I)I

    move-result v0

    invoke-virtual {v6, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->setTheme(I)V

    invoke-static {v6}, Lcom/rizal/via/RizalDialog;->rizalviaimut(Landroid/content/Context;)V

    invoke-super {v6, v7}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {v6}, Lcom/gmail/heagoo/apkeditor/MainActivity;->lang(Lcom/gmail/heagoo/apkeditor/MainActivity;)V

    invoke-static {v6}, Lcom/rizalvia/apkeditor/pro/App;->setContext(Landroid/content/Context;)V

    invoke-static {v6}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->d:Landroid/content/SharedPreferences;

    invoke-static {v6}, La/a/b/a/n;->d(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/n;->b(I)I

    move-result v0

    invoke-virtual {v6, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->setContentView(I)V

    invoke-direct {v6}, Lcom/gmail/heagoo/apkeditor/MainActivity;->AB()V

    invoke-direct {v6}, Lcom/gmail/heagoo/apkeditor/MainActivity;->via()V

    invoke-direct {v6}, Lcom/gmail/heagoo/apkeditor/MainActivity;->via2()V

    const v0, 0x7f0d0248

    invoke-virtual {v6, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0249

    invoke-virtual {v6, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d024a

    invoke-virtual {v6, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->e:Landroid/view/View;

    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->e:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d024b

    invoke-virtual {v6, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->f:Landroid/view/View;

    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->f:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d024d

    invoke-virtual {v6, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d024e

    invoke-virtual {v6, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->h:Landroid/view/View;

    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->h:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d025b

    invoke-virtual {v6, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->j:Landroid/view/View;

    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->j:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0259

    invoke-virtual {v6, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->k:Landroid/view/View;

    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->k:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d026c

    invoke-virtual {v6, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->l:Landroid/view/View;

    iget-object v0, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->l:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v41, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v44, 0x1aaabe

    const-string v40, "\u06e1\u06e6\u06e7"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v44, v44, v40

    const v42, 0x1aaac4

    const-string v40, "\u06e0\u06e5\u06e8"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v42, v42, v40

    const v43, 0x1ac1cf

    const-string v40, "\u06e6\u06e4\u06e4"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v43, v43, v40

    invoke-static/range {v41 .. v44}, Lcom/google2/common/base/internal/ۣ۟ۡۥ;->ۣۢۨۨ([SIII)Ljava/lang/String;

    move-result-object v41

    move-object/from16 v0, v41

    invoke-static {v6, v0}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_10b

    new-array v0, v4, [Ljava/lang/String;

    sget-object v37, Lcom/gmail/heagoo/apkeditor/MainActivity;->short:[S

    const v40, 0x1aa82c

    const-string v36, "\u06e1\u06e7\u06e1"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v40, v40, v36

    const v38, 0x1aa651

    const-string v36, "\u06df\u06e0\u06e2"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v38, v38, v36

    const v39, 0x1ac581

    const-string v36, "\u06e7\u06e4\u06e5"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v39, v39, v36

    invoke-static/range {v37 .. v40}, Landroid/support/coreutils/ۤۨۥۧ;->ۢۦۦۨ([SIII)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v1, v37

    aput-object v1, v0, v5

    iget v1, v6, Lcom/gmail/heagoo/apkeditor/MainActivity;->i:I

    invoke-static {v6, v0, v1}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    :goto_10a
    return-void

    :cond_10b
    invoke-direct {v6}, Lcom/gmail/heagoo/apkeditor/MainActivity;->c()V

    invoke-virtual {v6}, Lcom/gmail/heagoo/apkeditor/MainActivity;->checkingInstruments()V

    goto/16 :goto_10a
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 55

    move-object/from16 v3, p3

    move-object/from16 v2, p2

    move/from16 v1, p1

    move-object/from16 v0, p0

    invoke-super {v0, v1, v2, v3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    invoke-direct {v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->c()V

    return-void
.end method

.method protected onResume()V
    .registers 53

    move-object/from16 v1, p0

    invoke-super {v1}, Landroid/app/Activity;->onResume()V

    sget-boolean v0, La/a/b/a/k;->md:Z

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    sput-boolean v0, La/a/b/a/k;->md:Z

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/MainActivity;->recreate()V

    :cond_f
    invoke-direct {v1}, Lcom/gmail/heagoo/apkeditor/MainActivity;->visibilityButtons()V

    return-void
.end method

.method public rizalC(Landroid/view/View;)V
    .registers 55

    move-object/from16 v3, p1

    move-object/from16 v2, p0

    invoke-static {v2}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lconvert/rizal/via/arsc/main/MainActivity;

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public rizalE(Landroid/view/View;)V
    .registers 55

    move-object/from16 v3, p1

    move-object/from16 v2, p0

    invoke-static {v2}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lapkeditor/rizal/via/splits/c;

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public rizalSO(Landroid/view/View;)V
    .registers 55

    move-object/from16 v3, p1

    move-object/from16 v2, p0

    invoke-static {v2}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Leditor/rizal/via/so/editor/MainActivity;

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public rizaladdd(Landroid/view/View;)V
    .registers 55

    move-object/from16 v3, p1

    move-object/from16 v2, p0

    invoke-static {v2}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mycompany/myapp2/MainActivity;

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public rizalarsc(Landroid/view/View;)V
    .registers 55

    move-object/from16 v3, p1

    move-object/from16 v2, p0

    invoke-static {v2}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rizal/via/editor/MainActivity;

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public rizall(Landroid/view/View;)V
    .registers 55

    move-object/from16 v3, p1

    move-object/from16 v2, p0

    invoke-static {v2}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Landroid/rizal/via/MainActivity;

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public rizalldex(Landroid/view/View;)V
    .registers 55

    move-object/from16 v3, p1

    move-object/from16 v2, p0

    invoke-static {v2}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Landroid/rizal/via/dex/MainActivity;

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public rizalsmali(Landroid/view/View;)V
    .registers 55

    move-object/from16 v3, p1

    move-object/from16 v2, p0

    invoke-static {v2}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/via/rizal;

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public rizalstr(Landroid/view/View;)V
    .registers 55

    move-object/from16 v3, p1

    move-object/from16 v2, p0

    invoke-static {v2}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rizal/via/MainActivity;

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
