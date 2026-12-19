.class Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000008;
.super Ljava/lang/Object;

.implements Landroid/text/TextWatcher;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity$stringListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000008"
.end annotation

.field private static final short:[S

.field private final this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

.field private final val$position:I

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x24

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000008;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x44cs
        0x459s
        0x45fs
        0xb2es
        0xb29s
        0xb2as
        0xb23s
        0xb3es
        0xb29s
        0xb18s
        0xb29s
        0xb34s
        0xb38s
        0xb0fs
        0xb24s
        0xb2ds
        0xb22s
        0xb2bs
        0xb29s
        0xb28s
        0xb61s
        0xb61s
        0xb61s
        0xb61s
        0xb61s
        0xb61s
        0xb61s
        0xb61s
        0xb61s
        0xb61s
        0xb61s
        0xb61s
        0xb61s
        0xb61s
        0xb61s
        0xb72s
    .end array-data
.end method

.method constructor <init>(Lcom/rizal/via/editor/MainActivity$stringListAdapter;I)V
    .registers 60

    move/from16 v8, p2

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move-object v1, v7

    move v2, v8

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000008;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    move-object v4, v0

    move v5, v2

    iput v5, v4, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000008;->val$position:I

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000008;)Lcom/rizal/via/editor/MainActivity$stringListAdapter;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000008;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    move-object v0, v3

    return-object v0
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 53
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/Editable;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v1, p1

    move-object/from16 v0, p0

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

    sget-object v35, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000008;->short:[S

    const v38, 0x1ac5f2

    const-string v34, "\u06e6\u06e4\u06e8"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v38, v38, v34

    const v36, 0x1aab24

    const-string v34, "\u06e0\u06e2\u06e6"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v36, v36, v34

    const v37, 0x1aba7d

    const-string v34, "\u06e4\u06e5\u06df"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v37, v37, v34

    invoke-static/range {v35 .. v38}, Lorg2/jf/dexlib2/base/reference/ۣ۟ۧۧۧ;->۟ۧۤ۟ۤ([SIII)Ljava/lang/String;

    move-result-object v35

    move-object/from16 v6, v35

    sget-object v43, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000008;->short:[S

    const v46, 0x1ab6e4

    const-string v42, "\u06e5\u06e0\u06e3"

    invoke-static/range {v42 .. v42}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v42

    xor-int v46, v46, v42

    const v44, 0x1aae80

    const-string v42, "\u06e1\u06df\u06e1"

    invoke-static/range {v42 .. v42}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v42

    xor-int v44, v44, v42

    const v45, 0x1ac92b

    const-string v42, "\u06e8\u06e1\u06e3"

    invoke-static/range {v42 .. v42}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v42

    xor-int v45, v45, v42

    invoke-static/range {v43 .. v46}, Lorg2/jf/baksmali/ۦۣۧۢ;->۟ۧۢۦۥ([SIII)Ljava/lang/String;

    move-result-object v43

    move-object/from16 v7, v43

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 65
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "III)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v13, p4

    move/from16 v12, p3

    move/from16 v11, p2

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    move-object v0, v9

    move-object v1, v10

    move v2, v11

    move v3, v12

    move v4, v13

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000008;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->access$0(Lcom/rizal/via/editor/MainActivity$stringListAdapter;)Lcom/rizal/via/editor/MainActivity;

    move-result-object v6

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object v7, v0

    iget v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000008;->val$position:I

    invoke-interface {v6, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v6

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000008;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->access$0(Lcom/rizal/via/editor/MainActivity$stringListAdapter;)Lcom/rizal/via/editor/MainActivity;

    move-result-object v6

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object v7, v0

    iget v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000008;->val$position:I

    move-object v8, v1

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method
