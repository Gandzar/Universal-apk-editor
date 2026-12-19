.class Lcom/rizal/via/editor/MainActivity$100000004;
.super Ljava/lang/Object;

.implements Landroid/text/TextWatcher;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000004"
.end annotation

.field private static final short:[S

.field private final this$0:Lcom/rizal/via/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x24

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$100000004;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x744s
        0x751s
        0x757s
        0x6d2s
        0x6d5s
        0x6d6s
        0x6dfs
        0x6c2s
        0x6d5s
        0x6e4s
        0x6d5s
        0x6c8s
        0x6c4s
        0x6f3s
        0x6d8s
        0x6d1s
        0x6des
        0x6d7s
        0x6d5s
        0x6d4s
        0x69ds
        0x69ds
        0x69ds
        0x69ds
        0x69ds
        0x69ds
        0x69ds
        0x69ds
        0x69ds
        0x69ds
        0x69ds
        0x69ds
        0x69ds
        0x69ds
        0x69ds
        0x68es
    .end array-data
.end method

.method constructor <init>(Lcom/rizal/via/editor/MainActivity;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$100000004;->this$0:Lcom/rizal/via/editor/MainActivity;

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$100000004;)Lcom/rizal/via/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$100000004;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 64
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/Editable;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v12, p1

    move-object/from16 v11, p0

    move-object v0, v11

    move-object v1, v12

    new-instance v5, Lcom/rizal/via/editor/MainActivity$GetTask;

    move-object v10, v5

    move-object v5, v10

    move-object v6, v10

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$100000004;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-direct {v6, v7}, Lcom/rizal/via/editor/MainActivity$GetTask;-><init>(Lcom/rizal/via/editor/MainActivity;)V

    move-object v3, v5

    move-object v5, v3

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/String;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    const/4 v8, 0x0

    move-object v9, v0

    iget-object v9, v9, Lcom/rizal/via/editor/MainActivity$100000004;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v9}, Lcom/rizal/via/editor/MainActivity;->access$L1000001(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/Button;

    move-result-object v9

    invoke-virtual {v9}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v8

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    const/4 v8, 0x1

    move-object v9, v0

    iget-object v9, v9, Lcom/rizal/via/editor/MainActivity$100000004;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v9}, Lcom/rizal/via/editor/MainActivity;->access$L1000002(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/Button;

    move-result-object v9

    invoke-virtual {v9}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-virtual {v5, v6}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v5

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 64
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "III)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v12, p4

    move/from16 v11, p3

    move/from16 v10, p2

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v1, v9

    move v2, v10

    move v3, v11

    move v4, v12

    sget-object v30, Lcom/rizal/via/editor/MainActivity$100000004;->short:[S

    const v33, 0x1ac530

    const-string v29, "\u06e6\u06e6\u06e0"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v33, v33, v29

    const v31, 0xdcd9

    const-string v29, "\u06e7\u06e0"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v31, v31, v29

    const v32, 0x1abde4

    const-string v29, "\u06e5\u06e2\u06e4"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v32, v32, v29

    invoke-static/range {v30 .. v33}, Lcom/android/dx/command/dexer/۟۟ۡۤۧ;->ۨ۟ۨۤ([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v6, v30

    sget-object v23, Lcom/rizal/via/editor/MainActivity$100000004;->short:[S

    const v26, 0x1ac0b0

    const-string v22, "\u06e7\u06e7\u06e0"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v26, v26, v22

    const v24, 0x1aaec3

    const-string v22, "\u06e1\u06e1\u06e0"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v24, v24, v22

    const v25, 0x1aab40

    const-string v22, "\u06e0\u06e4\u06e5"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v25, v25, v22

    invoke-static/range {v23 .. v26}, Lorg/jf/dexlib2/builder/debug/ۣ۟ۨۨ;->۟ۥ۟ۢۧ([SIII)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v7, v23

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 56
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "III)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v4, p4

    move/from16 v3, p3

    move/from16 v2, p2

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    return-void
.end method
