.class Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;
.super Ljava/lang/Object;

.implements Landroid/text/TextWatcher;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity$stringListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000007"
.end annotation

.field private static final short:[S

.field private final this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

.field private final val$position:I

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x24

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x98fs
        0x99as
        0x99cs
        0x7b4s
        0x7b3s
        0x7b0s
        0x7b9s
        0x7a4s
        0x7b3s
        0x782s
        0x7b3s
        0x7aes
        0x7a2s
        0x795s
        0x7bes
        0x7b7s
        0x7b8s
        0x7b1s
        0x7b3s
        0x7b2s
        0x7fbs
        0x7fbs
        0x7fbs
        0x7fbs
        0x7fbs
        0x7fbs
        0x7fbs
        0x7fbs
        0x7fbs
        0x7fbs
        0x7fbs
        0x7fbs
        0x7fbs
        0x7fbs
        0x7fbs
        0x7e8s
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

    iput-object v5, v4, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    move-object v4, v0

    move v5, v2

    iput v5, v4, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;->val$position:I

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;)Lcom/rizal/via/editor/MainActivity$stringListAdapter;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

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

    sget-object v47, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;->short:[S

    const v50, 0x1aa778

    const-string v46, "\u06e1\u06e0\u06e2"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v50, v50, v46

    const v48, 0x1aa77b

    const-string v46, "\u06df\u06e3\u06df"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v48, v48, v46

    const v49, 0x1ac5c9

    const-string v46, "\u06e7\u06e5\u06e8"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v49, v49, v46

    invoke-static/range {v47 .. v50}, Landroid/conver/rizall/a/b/a/e/a/ۣ۟۟۠;->۟ۤ۠۟ۨ([SIII)Ljava/lang/String;

    move-result-object v47

    move-object/from16 v6, v47

    sget-object v34, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;->short:[S

    const v37, 0x1aced0

    const-string v33, "\u06e8\u06e1\u06df"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v37, v37, v33

    const v35, 0x1ac244

    const-string v33, "\u06e6\u06e7\u06e8"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v35, v35, v33

    const v36, 0x1ab9ed

    const-string v33, "\u06e4\u06df\u06e7"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v36, v36, v33

    invoke-static/range {v34 .. v37}, La/a/b/c/ۣۤۥۧ;->ۦۦ۟([SIII)Ljava/lang/String;

    move-result-object v34

    move-object/from16 v7, v34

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

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->access$0(Lcom/rizal/via/editor/MainActivity$stringListAdapter;)Lcom/rizal/via/editor/MainActivity;

    move-result-object v6

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object v7, v0

    iget v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;->val$position:I

    invoke-interface {v6, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v6

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->access$0(Lcom/rizal/via/editor/MainActivity$stringListAdapter;)Lcom/rizal/via/editor/MainActivity;

    move-result-object v6

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object v7, v0

    iget v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;->val$position:I

    move-object v8, v1

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method
