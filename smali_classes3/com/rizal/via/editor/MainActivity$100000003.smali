.class Lcom/rizal/via/editor/MainActivity$100000003;
.super Ljava/lang/Object;

.implements Landroid/text/TextWatcher;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000003"
.end annotation

.field private static final short:[S

.field private final this$0:Lcom/rizal/via/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x24

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$100000003;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x8f0s
        0x8e5s
        0x8e3s
        0x88es
        0x889s
        0x88as
        0x883s
        0x89es
        0x889s
        0x8b8s
        0x889s
        0x894s
        0x898s
        0x8afs
        0x884s
        0x88ds
        0x882s
        0x88bs
        0x889s
        0x888s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8c1s
        0x8d2s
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

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$100000003;->this$0:Lcom/rizal/via/editor/MainActivity;

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$100000003;)Lcom/rizal/via/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$100000003;->this$0:Lcom/rizal/via/editor/MainActivity;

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

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$100000003;->this$0:Lcom/rizal/via/editor/MainActivity;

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

    iget-object v9, v9, Lcom/rizal/via/editor/MainActivity$100000003;->this$0:Lcom/rizal/via/editor/MainActivity;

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

    iget-object v9, v9, Lcom/rizal/via/editor/MainActivity$100000003;->this$0:Lcom/rizal/via/editor/MainActivity;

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

    sget-object v37, Lcom/rizal/via/editor/MainActivity$100000003;->short:[S

    const v40, 0x1ac10e

    const-string v36, "\u06e8\u06e6\u06e8"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v40, v40, v36

    const v38, 0x1ac606

    const-string v36, "\u06e7\u06e7\u06e6"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v38, v38, v36

    const v39, 0x1aaae0

    const-string v36, "\u06e0\u06e0\u06e3"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v39, v39, v36

    invoke-static/range {v37 .. v40}, Lorg2/jf/baksmali/Adaptors/Debug/۠ۦۣۨ;->ۦۧۦۣ([SIII)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v6, v37

    sget-object v23, Lcom/rizal/via/editor/MainActivity$100000003;->short:[S

    const v26, 0x1ab671

    const-string v22, "\u06e5\u06e8\u06e0"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v26, v26, v22

    const v24, 0xdcfc

    const-string v22, "\u06e8\u06e7"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v24, v24, v22

    const v25, 0xdc62

    const-string v22, "\u06e2\u06e5"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v25, v25, v22

    invoke-static/range {v23 .. v26}, Landroid/support/v4/content/pm/ۨۤۢۨ;->۟۟۟ۥۨ([SIII)Ljava/lang/String;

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
