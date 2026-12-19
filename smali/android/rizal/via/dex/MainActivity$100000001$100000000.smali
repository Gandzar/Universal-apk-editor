.class Landroid/rizal/via/dex/MainActivity$100000001$100000000;
.super Ljava/lang/Thread;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/rizal/via/dex/MainActivity$100000001;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000000"
.end annotation

.field private static final short:[S

.field private final this$0:Landroid/rizal/via/dex/MainActivity$100000001;

.field private final val$path:Ljava/lang/String;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0xf

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Landroid/rizal/via/dex/MainActivity$100000001$100000000;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0xb14s
        0x442s
        0x478s
        0x473s
        0x47es
        0x46fs
        0x464s
        0x46ds
        0x469s
        0x478s
        0x479s
        0x433s
        0x47cs
        0x46ds
        0x476s
    .end array-data
.end method

.method constructor <init>(Landroid/rizal/via/dex/MainActivity$100000001;Ljava/lang/String;)V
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

    iput-object v5, v4, Landroid/rizal/via/dex/MainActivity$100000001$100000000;->this$0:Landroid/rizal/via/dex/MainActivity$100000001;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Landroid/rizal/via/dex/MainActivity$100000001$100000000;->val$path:Ljava/lang/String;

    return-void
.end method

.method static access$0(Landroid/rizal/via/dex/MainActivity$100000001$100000000;)Landroid/rizal/via/dex/MainActivity$100000001;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Landroid/rizal/via/dex/MainActivity$100000001$100000000;->this$0:Landroid/rizal/via/dex/MainActivity$100000001;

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

    iget-object v12, v12, Landroid/rizal/via/dex/MainActivity$100000001$100000000;->val$path:Ljava/lang/String;

    invoke-direct {v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    sget-object v32, Landroid/rizal/via/dex/MainActivity$100000001$100000000;->short:[S

    const v35, 0xd73d

    const-string v31, "\u06e0\u06e6"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v35, v35, v31

    const v33, 0x1ac603

    const-string v31, "\u06e7\u06e7\u06e3"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v33, v33, v31

    const v34, 0x1ab2c0

    const-string v31, "\u06e2\u06e3\u06e2"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v34, v34, v31

    invoke-static/range {v32 .. v35}, Lcom/a/b/d/a/ۡ۟ۢۨ;->ۨ۠۟۠([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v10, v32

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    move-object v9, v0

    iget-object v9, v9, Landroid/rizal/via/dex/MainActivity$100000001$100000000;->val$path:Ljava/lang/String;

    invoke-static {v9}, Landroid/rizal/via/dex/MainActivity;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    sget-object v51, Landroid/rizal/via/dex/MainActivity$100000001$100000000;->short:[S

    const v54, 0x1aaed5

    const-string v50, "\u06e0\u06df\u06e7"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v54, v54, v50

    const v52, 0x1aaf43

    const-string v50, "\u06e1\u06e5\u06e6"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v52, v52, v50

    const v53, 0x1abaac

    const-string v50, "\u06e4\u06e6\u06e4"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v53, v53, v50

    invoke-static/range {v51 .. v54}, Landroid/support/drawerlayout/۟ۢ۟ۧ۠;->۠ۨۤۡ([SIII)Ljava/lang/String;

    move-result-object v51

    move-object/from16 v8, v51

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

    iget-object v7, v7, Landroid/rizal/via/dex/MainActivity$100000001$100000000;->this$0:Landroid/rizal/via/dex/MainActivity$100000001;

    invoke-static {v7}, Landroid/rizal/via/dex/MainActivity$100000001;->access$0(Landroid/rizal/via/dex/MainActivity$100000001;)Landroid/rizal/via/dex/MainActivity;

    move-result-object v7

    move-object v8, v0

    iget-object v8, v8, Landroid/rizal/via/dex/MainActivity$100000001$100000000;->val$path:Ljava/lang/String;

    move-object v9, v2

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    move-object v10, v0

    iget-object v10, v10, Landroid/rizal/via/dex/MainActivity$100000001$100000000;->this$0:Landroid/rizal/via/dex/MainActivity$100000001;

    invoke-static {v10}, Landroid/rizal/via/dex/MainActivity$100000001;->access$0(Landroid/rizal/via/dex/MainActivity$100000001;)Landroid/rizal/via/dex/MainActivity;

    move-result-object v10

    invoke-static {v10}, Landroid/rizal/via/dex/MainActivity;->access$L1000002(Landroid/rizal/via/dex/MainActivity;)Landroid/rizal/via/dex/ui/StepLoading;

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
