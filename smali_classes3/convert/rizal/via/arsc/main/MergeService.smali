.class public Lconvert/rizal/via/arsc/main/MergeService;
.super Landroid/app/IntentService;

.field private static final short:[S

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x89

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lconvert/rizal/via/arsc/main/MergeService;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x5a1s
        0x589s
        0x59es
        0x58bs
        0x589s
        0x5bfs
        0x589s
        0x59es
        0x59as
        0x585s
        0x58fs
        0x589s
        0x357s
        0x359s
        0x345s
        0x36cs
        0x35ds
        0x34fs
        0x348s
        0x386s
        0x388s
        0x394s
        0x3a6s
        0x388s
        0x394s
        0x455s
        0x446s
        0x45fs
        0x4d7s
        0x4cds
        0x4c3s
        0x4cas
        0x4e1s
        0x4cas
        0x4c5s
        0x4c6s
        0x4c8s
        0x4c1s
        0xad2s
        0xad0s
        0xadbs
        0xacas
        0xad3s
        0xadas
        0xafas
        0xad1s
        0xades
        0xadds
        0xad3s
        0xadas
        0x94es
        0x943s
        0x94cs
        0x945s
        0x957s
        0x943s
        0x945s
        0x947s
        0x967s
        0x94cs
        0x943s
        0x940s
        0x94es
        0x947s
        0x459s
        0x444s
        0x448s
        0x44es
        0x45ds
        0x45fs
        0x448s
        0x472s
        0x45ds
        0x448s
        0x455s
        0x44as
        0x459s
        0x470s
        0x455s
        0x45es
        0x44fs
        0x479s
        0x452s
        0x45ds
        0x45es
        0x450s
        0x459s
        0xacbs
        0xacfs
        0xad5s
        0xacbs
        0xac7s
        0xad2s
        0xac5s
        0xaces
        0xacfs
        0xac8s
        0xac1s
        0xaf6s
        0xac7s
        0xac5s
        0xacds
        0xac7s
        0xac1s
        0xac3s
        0xad5s
        0xae3s
        0xac8s
        0xac7s
        0xac4s
        0xacas
        0xac3s
        0x456s
        0x45bs
        0x454s
        0x45ds
        0x44fs
        0x45bs
        0x45ds
        0x45fs
        0x479s
        0x455s
        0x45es
        0x45fs
        0xb22s
        0xb37s
        0xb3cs
        0xb36s
        0xb3bs
        0xb3cs
        0xb35s
        0xb1bs
        0xb3cs
        0xb26s
        0xb37s
        0xb3cs
        0xb26s
    .end array-data
.end method

.method public constructor <init>()V
    .registers 53

    move-object/from16 v1, p0

    sget-object v7, Lconvert/rizal/via/arsc/main/MergeService;->short:[S

    const v10, 0x1aa2ee

    const-string v6, "\u06df\u06df\u06e2"

    invoke-static {v6}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v6

    xor-int v10, v10, v6

    const v8, 0x1ac227

    const-string v6, "\u06e6\u06e6\u06e7"

    invoke-static {v6}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v6

    xor-int v8, v8, v6

    const v9, 0x1aabb2

    const-string v6, "\u06e0\u06e7\u06e5"

    invoke-static {v6}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v6

    xor-int v9, v9, v6

    invoke-static/range {v7 .. v10}, Lnet/lingala/zip4j/io/ۣ۠۟ۡ;->ۡۦۧۥ([SIII)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v7

    invoke-direct {v1, v0}, Landroid/app/IntentService;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .registers 52

    move-object/from16 v0, p0

    invoke-super {v0}, Landroid/app/IntentService;->onDestroy()V

    return-void
.end method

.method protected onHandleIntent(Landroid/content/Intent;)V
    .registers 66

    move-object/from16 v14, p1

    move-object/from16 v13, p0

    sget-object v50, Lconvert/rizal/via/arsc/main/MergeService;->short:[S

    const v53, 0x1abe94

    const-string v49, "\u06e5\u06e0\u06e3"

    invoke-static/range {v49 .. v49}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v49

    xor-int v53, v53, v49

    const v51, 0x1ac608

    const-string v49, "\u06e7\u06e7\u06e4"

    invoke-static/range {v49 .. v49}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v49

    xor-int v51, v51, v49

    const v52, 0x1aaec4

    const-string v49, "\u06e1\u06e1\u06e3"

    invoke-static/range {v49 .. v49}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v49

    xor-int v52, v52, v49

    invoke-static/range {v50 .. v53}, Lcom/android/apksig/zip/ۥۢ۟۟;->ۦۥۧۨ([SIII)Ljava/lang/String;

    move-result-object v50

    move-object/from16 v0, v50

    invoke-virtual {v14, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v47, Lconvert/rizal/via/arsc/main/MergeService;->short:[S

    const v50, 0x1ac208

    const-string v46, "\u06e6\u06e4\u06e3"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v50, v50, v46

    const v48, 0xdbf3

    const-string v46, "\u06df\u06df"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v48, v48, v46

    const v49, 0x1ab601

    const-string v46, "\u06e3\u06df\u06e3"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v49, v49, v46

    invoke-static/range {v47 .. v50}, Ljadx/core/dex/instructions/args/۟ۨۦ۠;->ۣۤۨۨ([SIII)Ljava/lang/String;

    move-result-object v47

    move-object/from16 v0, v47

    invoke-virtual {v14, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v52, Lconvert/rizal/via/arsc/main/MergeService;->short:[S

    const v55, 0x1aaf4d

    const-string v51, "\u06e0\u06e4\u06e6"

    invoke-static/range {v51 .. v51}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v51

    xor-int v55, v55, v51

    const v53, 0xdcc0

    const-string v51, "\u06e7\u06e0"

    invoke-static/range {v51 .. v51}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v51

    xor-int v53, v53, v51

    const v54, 0x1ab6dd

    const-string v51, "\u06e3\u06e6\u06e1"

    invoke-static/range {v51 .. v51}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v51

    xor-int v54, v54, v51

    invoke-static/range {v52 .. v55}, Lnet/lingala/zip4j/model/ۨۢۨۤ;->۟ۧۡۡۤ([SIII)Ljava/lang/String;

    move-result-object v52

    move-object/from16 v0, v52

    invoke-virtual {v14, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v23, Lconvert/rizal/via/arsc/main/MergeService;->short:[S

    const v26, 0x1aab39

    const-string v22, "\u06e1\u06e8\u06e4"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v26, v26, v22

    const v24, 0x1abe98

    const-string v22, "\u06e5\u06e7\u06e6"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v24, v24, v22

    const v25, 0x1ac902

    const-string v22, "\u06e8\u06e1\u06e1"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v25, v25, v22

    invoke-static/range {v23 .. v26}, Ljadx/core/utils/ۣۣ۠۠;->ۨۥ۠ۢ([SIII)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v23

    const/4 v1, 0x1

    invoke-virtual {v14, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v5

    const/4 v0, 0x0

    sget-object v51, Lconvert/rizal/via/arsc/main/MergeService;->short:[S

    const v54, 0x1aad21

    const-string v50, "\u06df\u06e4\u06e3"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v54, v54, v50

    const v52, 0x1ac242

    const-string v50, "\u06e6\u06e8\u06e6"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v52, v52, v50

    const v53, 0x1ac8e0

    const-string v50, "\u06e8\u06e0\u06e4"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v53, v53, v50

    invoke-static/range {v51 .. v54}, Lcom/gmail/heagoo/apkeditor/util/۟۠۠ۧۥ;->ۣۧ۠ۡ([SIII)Ljava/lang/String;

    move-result-object v51

    move-object/from16 v1, v51

    invoke-virtual {v14, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v8

    sget-object v40, Lconvert/rizal/via/arsc/main/MergeService;->short:[S

    const v43, 0x1aa29f

    const-string v39, "\u06e0\u06e7\u06e4"

    invoke-static/range {v39 .. v39}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v39

    xor-int v43, v43, v39

    const v41, 0x1ab2b3

    const-string v39, "\u06e2\u06e1\u06e0"

    invoke-static/range {v39 .. v39}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v39

    xor-int v41, v41, v39

    const v42, 0x1aa751

    const-string v39, "\u06df\u06e2\u06e2"

    invoke-static/range {v39 .. v39}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v39

    xor-int v42, v42, v39

    invoke-static/range {v40 .. v43}, Landroid/support/v4/provider/ۨۥۥۧ;->۟ۦۣۨۧ([SIII)Ljava/lang/String;

    move-result-object v40

    move-object/from16 v1, v40

    invoke-virtual {v14, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    sget-object v51, Lconvert/rizal/via/arsc/main/MergeService;->short:[S

    const v54, 0x1aac24

    const-string v50, "\u06df\u06e8\u06e1"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v54, v54, v50

    const v52, 0xdc46

    const-string v50, "\u06e0\u06e6"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v52, v52, v50

    const v53, 0xdc36

    const-string v50, "\u06e1\u06e2"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v53, v53, v50

    invoke-static/range {v51 .. v54}, Lnet/lingala/zip4j/crypto/engine/۟ۧۢۤۤ;->ۡۧ۟([SIII)Ljava/lang/String;

    move-result-object v51

    move-object/from16 v2, v51

    invoke-virtual {v14, v2, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v10

    sget-object v23, Lconvert/rizal/via/arsc/main/MergeService;->short:[S

    const v26, 0x1acb42

    const-string v22, "\u06e6\u06e4\u06e2"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v26, v26, v22

    const v24, 0x1ac1b4

    const-string v22, "\u06e6\u06e4\u06e1"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v24, v24, v22

    const v25, 0x1ab6d9

    const-string v22, "\u06e3\u06e5\u06e2"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v25, v25, v22

    invoke-static/range {v23 .. v26}, Lcom/gmail/heagoo/pngeditor/a/ۦۨۢۦ;->۟ۤۢۧ([SIII)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v2, v23

    invoke-virtual {v14, v2, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v9

    sget-object v27, Lconvert/rizal/via/arsc/main/MergeService;->short:[S

    const v30, 0x1aa35b

    const-string v26, "\u06df\u06e2\u06e4"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0x1ab217

    const-string v26, "\u06e2\u06e0\u06e5"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x1ac9ad

    const-string v26, "\u06e8\u06e6\u06df"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Lcom/android/dx/io/۟ۡۡ۠ۢ;->ۣۣ۟ۢۧ([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v2, v27

    invoke-virtual {v14, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v41, Lconvert/rizal/via/arsc/main/MergeService;->short:[S

    const v44, 0x1ab86d

    const-string v40, "\u06e2\u06e7\u06e4"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v44, v44, v40

    const v42, 0x698

    const-string v40, "\u06e4"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v42, v42, v40

    const v43, 0x1ac608

    const-string v40, "\u06e7\u06e7\u06e5"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v43, v43, v40

    invoke-static/range {v41 .. v44}, Lcom/android/apksig/internal/zip/ۡۥۥۡ;->ۡۤۡۨ([SIII)Ljava/lang/String;

    move-result-object v41

    move-object/from16 v4, v41

    invoke-virtual {v14, v4}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v14

    move-object v11, v14

    check-cast v11, Landroid/app/PendingIntent;

    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    sget-object v12, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v12}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v4, v0, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    if-eqz v1, :cond_1f1

    :try_start_1e0
    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v8

    new-instance v0, Landroid/conver/rizall/c/a/e/b;

    move-object v1, v0

    move-object v2, v14

    move-object v9, v11

    move-object v10, v13

    invoke-direct/range {v1 .. v10}, Landroid/conver/rizall/c/a/e/b;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;[BLandroid/app/PendingIntent;Lconvert/rizal/via/arsc/main/MergeService;)V

    invoke-virtual {v0}, Landroid/conver/rizall/c/a/e/b;->a()V

    goto :goto_201

    :cond_1f1
    new-instance v0, Landroid/conver/rizall/c/a/e/a;

    move-object v1, v0

    move-object v2, v14

    move-object v12, v13

    invoke-direct/range {v1 .. v12}, Landroid/conver/rizall/c/a/e/a;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;ZZZLandroid/app/PendingIntent;Lconvert/rizal/via/arsc/main/MergeService;)V

    invoke-virtual {v0}, Landroid/conver/rizall/c/a/e/a;->a()V
    :try_end_1fc
    .catch Ljava/lang/Exception; {:try_start_1e0 .. :try_end_1fc} :catch_1fd

    goto :goto_201

    :catch_1fd
    move-exception v14

    invoke-virtual {v14}, Ljava/lang/Exception;->printStackTrace()V

    :goto_201
    return-void
.end method
