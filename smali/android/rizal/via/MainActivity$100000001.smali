.class Landroid/rizal/via/MainActivity$100000001;
.super Ljava/lang/Object;

.implements Landroid/rizal/via/task/RunTask$Listener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/rizal/via/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000001"
.end annotation

.field private static final short:[S

.field private final this$0:Landroid/rizal/via/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x3e

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Landroid/rizal/via/MainActivity$100000001;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0xcc3s
        0xcees
        0xceas
        0xcf9s
        0xcffs
        0xcefs
        0xceds
        0xcf8s
        0xce9s
        0xcacs
        0xccfs
        0xce3s
        0xce1s
        0xcfcs
        0xce0s
        0xce9s
        0xcf8s
        0xce9s
        0xcads
        0xacds
        0xae0s
        0xae4s
        0xaf7s
        0xaf1s
        0xae1s
        0xae3s
        0xaf6s
        0xae7s
        0xaa2s
        0xac4s
        0xae3s
        0xaebs
        0xaees
        0xaa3s
        0xaa2s
        0xab8s
        0xaa2s
        0x5f7s
        0x5e6s
        0x5fds
        0x596s
        0x5dfs
        0x5c5s
        0x596s
        0x5d7s
        0x5das
        0x5c4s
        0x5d3s
        0x5d7s
        0x5d2s
        0x5cfs
        0x596s
        0x5c6s
        0x5c4s
        0x5d9s
        0x5c2s
        0x5d3s
        0x5d5s
        0x5c2s
        0x5d3s
        0x5d2s
        0x597s
    .end array-data
.end method

.method constructor <init>(Landroid/rizal/via/MainActivity;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Landroid/rizal/via/MainActivity$100000001;->this$0:Landroid/rizal/via/MainActivity;

    return-void
.end method

.method static access$0(Landroid/rizal/via/MainActivity$100000001;)Landroid/rizal/via/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Landroid/rizal/via/MainActivity$100000001;->this$0:Landroid/rizal/via/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public onCompleted()V
    .registers 56
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v2, v0

    iget-object v2, v2, Landroid/rizal/via/MainActivity$100000001;->this$0:Landroid/rizal/via/MainActivity;

    sget-object v16, Landroid/rizal/via/MainActivity$100000001;->short:[S

    const v19, 0x1ac549

    const-string v15, "\u06e8\u06e7\u06e4"

    invoke-static {v15}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v15

    xor-int v19, v19, v15

    const v17, 0xdcbf

    const-string v15, "\u06e6\u06e5"

    invoke-static {v15}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v15

    xor-int v17, v17, v15

    const v18, 0x1abd9d

    const-string v15, "\u06e5\u06df\u06e8"

    invoke-static {v15}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v15

    xor-int v18, v18, v15

    invoke-static/range {v16 .. v19}, Landroid/support/v4/provider/۟۠ۤۢۤ;->ۢۤۥۡ([SIII)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v3, v16

    invoke-virtual {v2, v3}, Landroid/rizal/via/MainActivity;->showMessage(Ljava/lang/String;)V

    return-void
.end method

.method public onFailed(Ljava/lang/String;)V
    .registers 60
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v1, v8

    move-object v3, v0

    iget-object v3, v3, Landroid/rizal/via/MainActivity$100000001;->this$0:Landroid/rizal/via/MainActivity;

    new-instance v4, Ljava/lang/StringBuffer;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v26, Landroid/rizal/via/MainActivity$100000001;->short:[S

    const v29, 0x1abce6

    const-string v25, "\u06e3\u06e2\u06e3"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v29, v29, v25

    const v27, 0x1aaeb4

    const-string v25, "\u06e1\u06e0\u06e6"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v27, v27, v25

    const v28, 0x1ab30d

    const-string v25, "\u06e2\u06e6\u06e3"

    invoke-static/range {v25 .. v25}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v25

    xor-int v28, v28, v25

    invoke-static/range {v26 .. v29}, Landroid/arch/lifecycle/۟ۦۣۡۧ;->ۡۧ۟ۤ([SIII)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v5, v26

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    move-object v5, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/rizal/via/MainActivity;->showMessage(Ljava/lang/String;)V

    return-void
.end method

.method public onProcess()V
    .registers 52
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v0, p0

    return-void
.end method

.method public onProtected()V
    .registers 56
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v2, v0

    iget-object v2, v2, Landroid/rizal/via/MainActivity$100000001;->this$0:Landroid/rizal/via/MainActivity;

    sget-object v13, Landroid/rizal/via/MainActivity$100000001;->short:[S

    const v16, 0x1ab7f1

    const-string v12, "\u06e2\u06df\u06e4"

    invoke-static {v12}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v12

    xor-int v16, v16, v12

    const v14, 0xdcfe

    const-string v12, "\u06e7\u06e2"

    invoke-static {v12}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v12

    xor-int v14, v14, v12

    const v15, 0x1abe5c

    const-string v12, "\u06e5\u06e5\u06e5"

    invoke-static {v12}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v12

    xor-int v15, v15, v12

    invoke-static/range {v13 .. v16}, Lcom/android/apksig/internal/apk/ۤۤۢۧ;->۟ۧۦۨۢ([SIII)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v3, v13

    invoke-virtual {v2, v3}, Landroid/rizal/via/MainActivity;->showMessage(Ljava/lang/String;)V

    return-void
.end method
