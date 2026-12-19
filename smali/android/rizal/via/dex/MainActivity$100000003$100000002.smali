.class Landroid/rizal/via/dex/MainActivity$100000003$100000002;
.super Ljava/lang/Thread;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/rizal/via/dex/MainActivity$100000003;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000002"
.end annotation

.field private static final short:[S

.field private final this$0:Landroid/rizal/via/dex/MainActivity$100000003;

.field private final val$path:Ljava/lang/String;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0xf

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Landroid/rizal/via/dex/MainActivity$100000003$100000002;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x20bs
        0x50as
        0x530s
        0x53bs
        0x536s
        0x527s
        0x52cs
        0x525s
        0x521s
        0x530s
        0x531s
        0x57bs
        0x534s
        0x525s
        0x53es
    .end array-data
.end method

.method constructor <init>(Landroid/rizal/via/dex/MainActivity$100000003;Ljava/lang/String;)V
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

    iput-object v5, v4, Landroid/rizal/via/dex/MainActivity$100000003$100000002;->this$0:Landroid/rizal/via/dex/MainActivity$100000003;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Landroid/rizal/via/dex/MainActivity$100000003$100000002;->val$path:Ljava/lang/String;

    return-void
.end method

.method static access$0(Landroid/rizal/via/dex/MainActivity$100000003$100000002;)Landroid/rizal/via/dex/MainActivity$100000003;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Landroid/rizal/via/dex/MainActivity$100000003$100000002;->this$0:Landroid/rizal/via/dex/MainActivity$100000003;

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

    iget-object v12, v12, Landroid/rizal/via/dex/MainActivity$100000003$100000002;->val$path:Ljava/lang/String;

    invoke-direct {v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    sget-object v24, Landroid/rizal/via/dex/MainActivity$100000003$100000002;->short:[S

    const v27, 0x1aad46

    const-string v23, "\u06e1\u06e6\u06e7"

    invoke-static/range {v23 .. v23}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v23

    xor-int v27, v27, v23

    const v25, 0x1ab9eb

    const-string v23, "\u06e4\u06e0\u06e7"

    invoke-static/range {v23 .. v23}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v23

    xor-int v25, v25, v23

    const v26, 0x1aa7f8

    const-string v23, "\u06df\u06e7\u06e1"

    invoke-static/range {v23 .. v23}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v23

    xor-int v26, v26, v23

    invoke-static/range {v24 .. v27}, Lsun1/security/provider/ۨۦۧۧ;->ۣۨۤ([SIII)Ljava/lang/String;

    move-result-object v24

    move-object/from16 v10, v24

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    move-object v9, v0

    iget-object v9, v9, Landroid/rizal/via/dex/MainActivity$100000003$100000002;->val$path:Ljava/lang/String;

    invoke-static {v9}, Landroid/rizal/via/dex/MainActivity;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    sget-object v50, Landroid/rizal/via/dex/MainActivity$100000003$100000002;->short:[S

    const v53, 0x1ab78b

    const-string v49, "\u06e2\u06e4\u06e0"

    invoke-static/range {v49 .. v49}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v49

    xor-int v53, v53, v49

    const v51, 0x1aaf20

    const-string v49, "\u06e1\u06e4\u06e4"

    invoke-static/range {v49 .. v49}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v49

    xor-int v51, v51, v49

    const v52, 0x1abe04

    const-string v49, "\u06e5\u06e3\u06e8"

    invoke-static/range {v49 .. v49}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v49

    xor-int v52, v52, v49

    invoke-static/range {v50 .. v53}, Landroid/support/swiperefreshlayout/ۣۡۡۦ;->ۣ۟ۡۦ([SIII)Ljava/lang/String;

    move-result-object v50

    move-object/from16 v8, v50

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

    iget-object v7, v7, Landroid/rizal/via/dex/MainActivity$100000003$100000002;->this$0:Landroid/rizal/via/dex/MainActivity$100000003;

    invoke-static {v7}, Landroid/rizal/via/dex/MainActivity$100000003;->access$0(Landroid/rizal/via/dex/MainActivity$100000003;)Landroid/rizal/via/dex/MainActivity;

    move-result-object v7

    move-object v8, v0

    iget-object v8, v8, Landroid/rizal/via/dex/MainActivity$100000003$100000002;->val$path:Ljava/lang/String;

    move-object v9, v2

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    move-object v10, v0

    iget-object v10, v10, Landroid/rizal/via/dex/MainActivity$100000003$100000002;->this$0:Landroid/rizal/via/dex/MainActivity$100000003;

    invoke-static {v10}, Landroid/rizal/via/dex/MainActivity$100000003;->access$0(Landroid/rizal/via/dex/MainActivity$100000003;)Landroid/rizal/via/dex/MainActivity;

    move-result-object v10

    invoke-static {v10}, Landroid/rizal/via/dex/MainActivity;->access$L1000003(Landroid/rizal/via/dex/MainActivity;)Landroid/rizal/via/dex/ui/StepLoading;

    move-result-object v10

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/rizal/via/dex/shell/ApkEncryption;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/rizal/via/dex/ui/StepLoading;)V

    invoke-virtual {v5}, Landroid/rizal/via/dex/shell/ApkEncryption;->encrypt()V
    :try_end_d5
    .catch Ljava/lang/Exception; {:try_start_b0 .. :try_end_d5} :catch_d6

    :goto_d5
    return-void

    :catch_d6
    move-exception v5

    move-object v3, v5

    move-object v5, v3

    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_d5
.end method
