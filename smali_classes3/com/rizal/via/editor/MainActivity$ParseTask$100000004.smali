.class Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;
.super Ljava/lang/Object;

.implements Lcom/rizal/via/editor/ResDecoder/ARSCCallBack;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity$ParseTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000004"
.end annotation

.field private static final short:[S

.field i:I

.field private final this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x13

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x1d5s
        0x1das
        0x1d6s
        0x1des
        0x387s
        0x390s
        0x39ds
        0x384s
        0x394s
        0x45es
        0x453s
        0x45as
        0x44fs
        0x66ds
        0x661s
        0x660s
        0x668s
        0x667s
        0x669s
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

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    move-object v3, v0

    const/4 v4, 0x0

    iput v4, v3, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->i:I

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;)Lcom/rizal/via/editor/MainActivity$ParseTask;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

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

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    new-instance v7, Landroid/content/ContentValues;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    invoke-static {v6, v7}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$S1000019(Lcom/rizal/via/editor/MainActivity$ParseTask;Landroid/content/ContentValues;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$L1000019(Lcom/rizal/via/editor/MainActivity$ParseTask;)Landroid/content/ContentValues;

    move-result-object v6

    sget-object v47, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->short:[S

    const v50, 0x1aaf45

    const-string v46, "\u06e1\u06e3\u06e0"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v50, v50, v46

    const v48, 0x1aaf9c

    const-string v46, "\u06e1\u06e8\u06e3"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v48, v48, v46

    const v49, 0x1ac581

    const-string v46, "\u06e7\u06e3\u06e1"

    invoke-static/range {v46 .. v46}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v46

    xor-int v49, v49, v46

    invoke-static/range {v47 .. v50}, Lorg2/jf/dexlib2/dexbacked/۟۠ۡ۟ۧ;->ۣۢ۟ۨ([SIII)Ljava/lang/String;

    move-result-object v47

    move-object/from16 v7, v47

    move-object v8, v3

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$L1000019(Lcom/rizal/via/editor/MainActivity$ParseTask;)Landroid/content/ContentValues;

    move-result-object v6

    sget-object v46, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->short:[S

    const v49, 0x1aac68

    const-string v45, "\u06e1\u06e8\u06e0"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v49, v49, v45

    const v47, 0x1aa798

    const-string v45, "\u06df\u06e4\u06e1"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v47, v47, v45

    const v48, 0x1ac529

    const-string v45, "\u06e7\u06e0\u06e5"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v48, v48, v45

    invoke-static/range {v46 .. v49}, Lnet/lingala/zip4j/exception/ۡۨۡۢ;->ۣۣۣۢ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v7, v46

    move-object v8, v4

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$L1000019(Lcom/rizal/via/editor/MainActivity$ParseTask;)Landroid/content/ContentValues;

    move-result-object v6

    sget-object v34, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->short:[S

    const v37, 0x1ab2ca

    const-string v33, "\u06e3\u06e6\u06e3"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v37, v37, v33

    const v35, 0x1ab648

    const-string v33, "\u06e3\u06e1\u06df"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v35, v35, v33

    const v36, 0x1ab6e5

    const-string v33, "\u06e3\u06e6\u06e4"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v36, v36, v33

    invoke-static/range {v34 .. v37}, Lcom/android/dx/merge/۟ۦۢۦۢ;->ۤۦۢ۠([SIII)Ljava/lang/String;

    move-result-object v34

    move-object/from16 v7, v34

    move-object v8, v2

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$L1000019(Lcom/rizal/via/editor/MainActivity$ParseTask;)Landroid/content/ContentValues;

    move-result-object v6

    sget-object v52, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->short:[S

    const v55, 0x1acfe8

    const-string v51, "\u06e8\u06e8\u06e6"

    invoke-static/range {v51 .. v51}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v51

    xor-int v55, v55, v51

    const v53, 0x1aba0a

    const-string v51, "\u06e4\u06e1\u06e4"

    invoke-static/range {v51 .. v51}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v51

    xor-int v53, v53, v51

    const v54, 0x1ab35a

    const-string v51, "\u06e2\u06e8\u06e2"

    invoke-static/range {v51 .. v51}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v51

    xor-int v54, v54, v51

    invoke-static/range {v52 .. v55}, Landroid/permissions/rizalvia/ۧۨۧۧ;->ۣۡۦ۟([SIII)Ljava/lang/String;

    move-result-object v52

    move-object/from16 v7, v52

    move-object v8, v1

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$0(Lcom/rizal/via/editor/MainActivity$ParseTask;)Lcom/rizal/via/editor/MainActivity;

    move-result-object v6

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity;->access$L1000000(Lcom/rizal/via/editor/MainActivity;)Ljava/util/List;

    move-result-object v6

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    invoke-static {v7}, Lcom/rizal/via/editor/MainActivity$ParseTask;->access$L1000019(Lcom/rizal/via/editor/MainActivity$ParseTask;)Landroid/content/ContentValues;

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

    iget v7, v7, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->i:I

    const/4 v8, 0x1

    add-int/lit8 v7, v7, 0x1

    iput v7, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->i:I

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->this$0:Lcom/rizal/via/editor/MainActivity$ParseTask;

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Integer;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    const/4 v9, 0x0

    move-object v10, v0

    iget v10, v10, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;->i:I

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
