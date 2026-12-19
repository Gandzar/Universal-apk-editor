.class Landroid/rizal/via/dex/MainActivity$100000000;
.super Ljava/lang/Thread;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/rizal/via/dex/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000000"
.end annotation

.field private static final short:[S

.field private final this$0:Landroid/rizal/via/dex/MainActivity;

.field private final val$path:Ljava/lang/String;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0xf

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Landroid/rizal/via/dex/MainActivity$100000000;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x9e3s
        0x88bs
        0x8b1s
        0x8bas
        0x8b7s
        0x8a6s
        0x8ads
        0x8a4s
        0x8a0s
        0x8b1s
        0x8b0s
        0x8fas
        0x8b5s
        0x8a4s
        0x8bfs
    .end array-data
.end method

.method constructor <init>(Landroid/rizal/via/dex/MainActivity;Ljava/lang/String;)V
    .registers 60

    move-object/from16 v8, p2

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move-object v1, v7

    move-object v2, v8

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Thread;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Landroid/rizal/via/dex/MainActivity$100000000;->this$0:Landroid/rizal/via/dex/MainActivity;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Landroid/rizal/via/dex/MainActivity$100000000;->val$path:Ljava/lang/String;

    return-void
.end method

.method static access$0(Landroid/rizal/via/dex/MainActivity$100000000;)Landroid/rizal/via/dex/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Landroid/rizal/via/dex/MainActivity$100000000;->this$0:Landroid/rizal/via/dex/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public run()V
    .registers 66
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v14, p0

    move-object v0, v14

    new-instance v5, Ljava/io/File;

    move-object v13, v5

    move-object v5, v13

    move-object v6, v13

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v8, Ljava/lang/StringBuffer;

    move-object v13, v8

    move-object v8, v13

    move-object v9, v13

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v9, Ljava/lang/StringBuffer;

    move-object v13, v9

    move-object v9, v13

    move-object v10, v13

    invoke-direct {v10}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v10, Ljava/io/File;

    move-object v13, v10

    move-object v10, v13

    move-object v11, v13

    move-object v12, v0

    iget-object v12, v12, Landroid/rizal/via/dex/MainActivity$100000000;->val$path:Ljava/lang/String;

    invoke-direct {v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    sget-object v46, Landroid/rizal/via/dex/MainActivity$100000000;->short:[S

    const v49, 0x1ac0eb

    const-string v45, "\u06e8\u06e2\u06e1"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v49, v49, v45

    const v47, 0x1aaec8

    const-string v45, "\u06e1\u06e1\u06e8"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v47, v47, v45

    const v48, 0x1aa709

    const-string v45, "\u06df\u06df\u06e8"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v48, v48, v45

    invoke-static/range {v46 .. v49}, Ljadx/core/dex/attributes/nodes/ۣۧۤۨ;->ۥۧۤۧ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v10, v46

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    move-object v9, v0

    iget-object v9, v9, Landroid/rizal/via/dex/MainActivity$100000000;->val$path:Ljava/lang/String;

    invoke-static {v9}, Landroid/rizal/via/dex/MainActivity;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    sget-object v29, Landroid/rizal/via/dex/MainActivity$100000000;->short:[S

    const v32, 0x1ab230

    const-string v28, "\u06e4\u06e8\u06e8"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v32, v32, v28

    const v30, 0x1aa81b

    const-string v28, "\u06df\u06e8\u06e3"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v30, v30, v28

    const v31, 0x1aa7b1

    const-string v28, "\u06df\u06e5\u06e5"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v31, v31, v28

    invoke-static/range {v29 .. v32}, Lorg2/jf/dexlib2/analysis/reflection/util/۟ۢۧۨۦ;->۟ۡ۠ۨۦ([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v8, v29

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v2, v5

    :try_start_b0
    new-instance v5, Landroid/rizal/via/dex/shell/ApkEncryption;

    move-object v13, v5

    move-object v5, v13

    move-object v6, v13

    move-object v7, v0

    iget-object v7, v7, Landroid/rizal/via/dex/MainActivity$100000000;->this$0:Landroid/rizal/via/dex/MainActivity;

    move-object v8, v0

    iget-object v8, v8, Landroid/rizal/via/dex/MainActivity$100000000;->val$path:Ljava/lang/String;

    move-object v9, v2

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    move-object v10, v0

    iget-object v10, v10, Landroid/rizal/via/dex/MainActivity$100000000;->this$0:Landroid/rizal/via/dex/MainActivity;

    invoke-static {v10}, Landroid/rizal/via/dex/MainActivity;->access$L1000002(Landroid/rizal/via/dex/MainActivity;)Landroid/rizal/via/dex/ui/StepLoading;

    move-result-object v10

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/rizal/via/dex/shell/ApkEncryption;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/rizal/via/dex/ui/StepLoading;)V

    invoke-virtual {v5}, Landroid/rizal/via/dex/shell/ApkEncryption;->encrypt()V
    :try_end_cd
    .catch Ljava/lang/Exception; {:try_start_b0 .. :try_end_cd} :catch_ce

    :goto_cd
    return-void

    :catch_ce
    move-exception v5

    move-object v3, v5

    move-object v5, v3

    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_cd
.end method
