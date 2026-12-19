.class Landroid/rizal/via/MainActivity$100000000;
.super Ljava/lang/Object;

.implements Landroid/rizal/via/task/RunTask$Listener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/rizal/via/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000000"
.end annotation

.field private static final short:[S

.field private final this$0:Landroid/rizal/via/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x57

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Landroid/rizal/via/MainActivity$100000000;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x1f9s
        0x1d4s
        0x1d0s
        0x1c3s
        0x1c5s
        0x1d5s
        0x1d7s
        0x1c2s
        0x1d3s
        0x196s
        0x1f5s
        0x1d9s
        0x1dbs
        0x1c6s
        0x1das
        0x1d3s
        0x1c2s
        0x1d3s
        0x197s
        0x9c7s
        0x9f0s
        0x9f9s
        0x9f0s
        0x9f4s
        0x9e6s
        0x9f0s
        0x9f1s
        0x9b5s
        0x9f7s
        0x9ecs
        0x9b5s
        0x9c7s
        0x9fcs
        0x9efs
        0x9fes
        0x9fcs
        0x9b5s
        0x9c7s
        0x9fcs
        0x9efs
        0x9f4s
        0x9f9s
        0x9f1s
        0x9fcs
        0xc3bs
        0xc16s
        0xc12s
        0xc01s
        0xc07s
        0xc17s
        0xc15s
        0xc00s
        0xc11s
        0xc54s
        0xc32s
        0xc15s
        0xc1ds
        0xc18s
        0xc55s
        0xc54s
        0xc4es
        0xc54s
        0x5f2s
        0x5e3s
        0x5f8s
        0x593s
        0x5das
        0x5c0s
        0x593s
        0x5d2s
        0x5dfs
        0x5c1s
        0x5d6s
        0x5d2s
        0x5d7s
        0x5cas
        0x593s
        0x5c3s
        0x5c1s
        0x5dcs
        0x5c7s
        0x5d6s
        0x5d0s
        0x5c7s
        0x5d6s
        0x5d7s
        0x592s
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

    iput-object v4, v3, Landroid/rizal/via/MainActivity$100000000;->this$0:Landroid/rizal/via/MainActivity;

    return-void
.end method

.method static access$0(Landroid/rizal/via/MainActivity$100000000;)Landroid/rizal/via/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Landroid/rizal/via/MainActivity$100000000;->this$0:Landroid/rizal/via/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public onCompleted()V
    .registers 57
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v2, v0

    iget-object v2, v2, Landroid/rizal/via/MainActivity$100000000;->this$0:Landroid/rizal/via/MainActivity;

    sget-object v31, Landroid/rizal/via/MainActivity$100000000;->short:[S

    const v34, 0x1aaeaa

    const-string v30, "\u06e1\u06e4\u06df"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v34, v34, v30

    const v32, 0x1ab683

    const-string v30, "\u06e3\u06e3\u06e3"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v32, v32, v30

    const v33, 0x1abe90

    const-string v30, "\u06e5\u06e7\u06e5"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v33, v33, v30

    invoke-static/range {v31 .. v34}, Lorg/jf/dexlib2/immutable/ۢۡۡ;->ۣ۟ۥۡ۠([SIII)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v3, v31

    invoke-virtual {v2, v3}, Landroid/rizal/via/MainActivity;->showMessage(Ljava/lang/String;)V

    move-object v2, v0

    iget-object v2, v2, Landroid/rizal/via/MainActivity$100000000;->this$0:Landroid/rizal/via/MainActivity;

    invoke-virtual {v2}, Landroid/rizal/via/MainActivity;->getApplication()Landroid/app/Application;

    move-result-object v2

    sget-object v32, Landroid/rizal/via/MainActivity$100000000;->short:[S

    const v35, 0x1ac073

    const-string v31, "\u06e8\u06e8\u06e6"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v35, v35, v31

    const v33, 0x1ac53c

    const-string v31, "\u06e7\u06e0\u06e8"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v33, v33, v31

    const v34, 0x1aa7b9

    const-string v31, "\u06df\u06e4\u06e5"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v34, v34, v31

    invoke-static/range {v32 .. v35}, Landroid/conver/rizalvia/b/ۣۣ۟ۨۤ;->ۨ۟ۥ([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v3, v32

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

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

    iget-object v3, v3, Landroid/rizal/via/MainActivity$100000000;->this$0:Landroid/rizal/via/MainActivity;

    new-instance v4, Ljava/lang/StringBuffer;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v29, Landroid/rizal/via/MainActivity$100000000;->short:[S

    const v32, 0x1aba88

    const-string v28, "\u06e3\u06e7\u06e0"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v32, v32, v28

    const v30, 0x1ac52b

    const-string v28, "\u06e7\u06df\u06df"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v30, v30, v28

    const v31, 0x1ab353

    const-string v28, "\u06e2\u06e7\u06e6"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v31, v31, v28

    invoke-static/range {v29 .. v32}, Landroid/rizal/via/dex/۟ۤ۟ۨۧ;->ۡۤ۠۟([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v5, v29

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

    iget-object v2, v2, Landroid/rizal/via/MainActivity$100000000;->this$0:Landroid/rizal/via/MainActivity;

    sget-object v10, Landroid/rizal/via/MainActivity$100000000;->short:[S

    const v13, 0x1ab68f

    const-string v9, "\u06e2\u06e7\u06e1"

    invoke-static {v9}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v9

    xor-int v13, v13, v9

    const v11, 0x1ac577

    const-string v9, "\u06e7\u06e1\u06e3"

    invoke-static {v9}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v9

    xor-int v11, v11, v9

    const v12, 0x1aba9e

    const-string v9, "\u06e4\u06e5\u06e8"

    invoke-static {v9}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v9

    xor-int v12, v12, v9

    invoke-static/range {v10 .. v13}, Lorg2/jf/dexlib2/dexbacked/instruction/۟ۢۨۥۦ;->۠۟ۤۡ([SIII)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v3, v10

    invoke-virtual {v2, v3}, Landroid/rizal/via/MainActivity;->showMessage(Ljava/lang/String;)V

    return-void
.end method
