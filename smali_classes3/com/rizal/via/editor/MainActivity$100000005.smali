.class Lcom/rizal/via/editor/MainActivity$100000005;
.super Ljava/lang/Object;

.implements Landroid/text/TextWatcher;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000005"
.end annotation

.field private static final short:[S

.field private final this$0:Lcom/rizal/via/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x24

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$100000005;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x5f6s
        0x5e3s
        0x5e5s
        0xce4s
        0xce3s
        0xce0s
        0xce9s
        0xcf4s
        0xce3s
        0xcd2s
        0xce3s
        0xcfes
        0xcf2s
        0xcc5s
        0xcees
        0xce7s
        0xce8s
        0xce1s
        0xce3s
        0xce2s
        0xcabs
        0xcabs
        0xcabs
        0xcabs
        0xcabs
        0xcabs
        0xcabs
        0xcabs
        0xcabs
        0xcabs
        0xcabs
        0xcabs
        0xcabs
        0xcabs
        0xcabs
        0xcb8s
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

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$100000005;->this$0:Lcom/rizal/via/editor/MainActivity;

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$100000005;)Lcom/rizal/via/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$100000005;->this$0:Lcom/rizal/via/editor/MainActivity;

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

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$100000005;->this$0:Lcom/rizal/via/editor/MainActivity;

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

    iget-object v9, v9, Lcom/rizal/via/editor/MainActivity$100000005;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v9}, Lcom/rizal/via/editor/MainActivity;->access$L1000001(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v9}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v8

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    const/4 v8, 0x1

    move-object v9, v0

    iget-object v9, v9, Lcom/rizal/via/editor/MainActivity$100000005;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v9}, Lcom/rizal/via/editor/MainActivity;->access$L1000002(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v9}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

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

    sget-object v38, Lcom/rizal/via/editor/MainActivity$100000005;->short:[S

    const v41, 0x1ac7a5

    const-string v37, "\u06e6\u06e5\u06e6"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v41, v41, v37

    const v39, 0x1ac547

    const-string v37, "\u06e7\u06e1\u06e1"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v39, v39, v37

    const v40, 0x1abd8f

    const-string v37, "\u06e5\u06df\u06e6"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v40, v40, v37

    invoke-static/range {v38 .. v41}, Lorg/c/a/c/ۥۥ۠ۨ;->ۣۤۦۡ([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v6, v38

    sget-object v46, Lcom/rizal/via/editor/MainActivity$100000005;->short:[S

    const v49, 0x1aa3e4

    const-string v45, "\u06e1\u06e6\u06e7"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v49, v49, v45

    const v47, 0x1ac601

    const-string v45, "\u06e7\u06e7\u06e2"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v47, v47, v45

    const v48, 0x1aab7c

    const-string v45, "\u06e0\u06e4\u06e1"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v48, v48, v45

    invoke-static/range {v46 .. v49}, Landroid/support/multidex/ۥۦۣۤ;->ۣ۟۟ۨۦ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v7, v46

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
