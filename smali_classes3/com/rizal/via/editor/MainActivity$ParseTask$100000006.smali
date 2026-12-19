.class Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;
.super Ljava/lang/Object;

.implements Lcom/rizal/via/editor/ResDecoder/ARSCCallBack;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity$ParseTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000006"
.end annotation

.field private static final short:[S

.field i:I

.field private final this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x13

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x55fs
        0x550s
        0x55cs
        0x554s
        0x854s
        0x843s
        0x84es
        0x857s
        0x847s
        0xc13s
        0xc1es
        0xc17s
        0xc02s
        0x50bs
        0x507s
        0x506s
        0x50es
        0x501s
        0x50fs
    .end array-data
.end method

.method constructor <init>(Lcom/rizal/via/editor/MainActivity$ParseTask;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    move-object v3, v0

    const/4 v4, 0x0

    iput v4, v3, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->i:I

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;)Lcom/rizal/via/editor/MainActivity$ParseTask;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    move-object v0, v3

    return-object v0
.end method

.method public back(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 71
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v19, p4

    move-object/from16 v18, p3

    move-object/from16 v17, p2

    move-object/from16 v16, p1

    move-object/from16 v15, p0

    move-object v0, v15

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object v6, v2

    if-eqz v6, :cond_10a

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    new-instance v7, Landroid/content/ContentValues;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    invoke-static {v6, v7}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$S1000025(Lcom/rizal/via/editor/MainActivity$ParseTask;Landroid/content/ContentValues;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$L1000025(Lcom/rizal/via/editor/MainActivity$ParseTask;)Landroid/content/ContentValues;

    move-result-object v6

    sget-object v51, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->short:[S

    const v54, 0x1ac097

    const-string v50, "\u06e7\u06e4\u06e3"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v54, v54, v50

    const v52, 0x1ac148

    const-string v50, "\u06e6\u06df\u06e1"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v52, v52, v50

    const v53, 0x1ab6bb

    const-string v50, "\u06e3\u06e5\u06e1"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v53, v53, v50

    invoke-static/range {v51 .. v54}, Lorg/jf/dexlib2/iface/instruction/۟ۤۢۢۧ;->۟ۢۧۧ۠([SIII)Ljava/lang/String;

    move-result-object v51

    move-object/from16 v7, v51

    move-object v8, v3

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$L1000025(Lcom/rizal/via/editor/MainActivity$ParseTask;)Landroid/content/ContentValues;

    move-result-object v6

    sget-object v53, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->short:[S

    const v56, 0x1ace20

    const-string v52, "\u06e7\u06e7\u06e2"

    invoke-static/range {v52 .. v52}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v52

    xor-int v56, v56, v52

    const v54, 0x1aab22

    const-string v52, "\u06e0\u06e2\u06e8"

    invoke-static/range {v52 .. v52}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v52

    xor-int v54, v54, v52

    const v55, 0x1ac90b

    const-string v52, "\u06e8\u06e1\u06e7"

    invoke-static/range {v52 .. v52}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v52

    xor-int v55, v55, v52

    invoke-static/range {v53 .. v56}, Lcom/android/dx/cf/code/۠ۨۡۡ;->۟ۢۡۥ۟([SIII)Ljava/lang/String;

    move-result-object v53

    move-object/from16 v7, v53

    move-object v8, v4

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$L1000025(Lcom/rizal/via/editor/MainActivity$ParseTask;)Landroid/content/ContentValues;

    move-result-object v6

    sget-object v31, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->short:[S

    const v34, 0x1aa7c5

    const-string v30, "\u06e0\u06e6\u06e8"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v34, v34, v30

    const v32, 0x1ab337

    const-string v30, "\u06e2\u06e7\u06e3"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v32, v32, v30

    const v33, 0x1abab9

    const-string v30, "\u06e4\u06e7\u06e0"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v33, v33, v30

    invoke-static/range {v31 .. v34}, Landroid/arch/lifecycle/livedata/core/ۨۢۡۡ;->۟ۥۥۤۢ([SIII)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v7, v31

    move-object v8, v2

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$L1000025(Lcom/rizal/via/editor/MainActivity$ParseTask;)Landroid/content/ContentValues;

    move-result-object v6

    sget-object v37, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->short:[S

    const v40, 0x1acc0e

    const-string v36, "\u06e8\u06e4\u06e2"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v40, v40, v36

    const v38, 0x1ac1aa

    const-string v36, "\u06e6\u06e2\u06e3"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v38, v38, v36

    const v39, 0x1ac245

    const-string v36, "\u06e6\u06e7\u06e4"

    invoke-static/range {v36 .. v36}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v36

    xor-int v39, v39, v36

    invoke-static/range {v37 .. v40}, Lorg2/jf/dexlib2/analysis/util/ۡۡۨ۟;->ۣۣۧ([SIII)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v7, v37

    move-object v8, v1

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$0(Lcom/rizal/via/editor/MainActivity$ParseTask;)Lcom/rizal/via/editor/MainActivity;

    move-result-object v6

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity;->access$L1000000(Lcom/rizal/via/editor/MainActivity;)Ljava/util/List;

    move-result-object v6

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    invoke-static {v7}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$L1000025(Lcom/rizal/via/editor/MainActivity$ParseTask;)Landroid/content/ContentValues;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v6

    :cond_10a
    sget-object v6, Lcom/rizal/via/editor/MainActivity;->Types:Ljava/util/List;

    move-object v7, v2

    invoke-interface {v6, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11a

    sget-object v6, Lcom/rizal/via/editor/MainActivity;->Types:Ljava/util/List;

    move-object v7, v2

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v6

    :cond_11a
    move-object v6, v0

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    iget v7, v7, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->i:I

    const/4 v8, 0x1

    add-int/lit8 v7, v7, 0x1

    iput v7, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->i:I

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Integer;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    const/4 v9, 0x0

    move-object v10, v0

    iget v10, v10, Lcom/rizal/via/editor/MainActivity$ParseTask$100000006;->i:I

    new-instance v11, Ljava/lang/Integer;

    move v13, v10

    move-object v14, v11

    move-object v10, v14

    move v11, v13

    move-object v12, v14

    move v13, v11

    move-object v14, v12

    move-object v11, v14

    move v12, v13

    invoke-direct {v11, v12}, Ljava/lang/Integer;-><init>(I)V

    aput-object v10, v8, v9

    invoke-static {v6, v7}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$android$os$AsyncTask$20(Lcom/rizal/via/editor/MainActivity$ParseTask;[Ljava/lang/Object;)V

    return-void
.end method
