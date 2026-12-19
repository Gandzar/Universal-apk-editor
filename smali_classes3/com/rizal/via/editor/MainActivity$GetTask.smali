.class Lcom/rizal/via/editor/MainActivity$GetTask;
.super Landroid/os/AsyncTask;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "GetTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation

.field private static final short:[S

.field private dlg:Landroid/app/ProgressDialog;

.field private final this$0:Lcom/rizal/via/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x51

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0xc7ds
        0xc5bs
        0xc4ds
        0xc4ds
        0xc4bs
        0xc5ds
        0xc5ds
        0x2b0s
        0x2bfs
        0x2b3s
        0x2bbs
        0x1ces
        0x1d9s
        0x1d4s
        0x1cds
        0x1dds
        0x7bds
        0x7b0s
        0x7b9s
        0x7acs
        0x35ds
        0x351s
        0x350s
        0x358s
        0x357s
        0x359s
        0xad5s
        0x2das
        0x1e3s
        0x624s
        0x9e6s
        0x9c0s
        0x9d6s
        0x9d6s
        0x9d0s
        0x9c6s
        0x9c6s
        0x523s
        0x505s
        0x513s
        0x513s
        0x515s
        0x503s
        0x45es
        0x441s
        0x440s
        0x443s
        0x444s
        0x450s
        0x449s
        0x451s
        0x458s
        0x6f3s
        0x6ecs
        0x6eds
        0x6ees
        0x6e9s
        0x6fds
        0x6e4s
        0x6fcs
        0x6f5s
        0xa66s
        0xa57s
        0xa44s
        0xa45s
        0xa5fs
        0xa58s
        0xa51s
        0x531s
        0x513s
        0x50es
        0x502s
        0x504s
        0x512s
        0x512s
        0x508s
        0x50fs
        0x506s
        0x54fs
        0x54fs
        0x54fs
    .end array-data
.end method

.method public constructor <init>(Lcom/rizal/via/editor/MainActivity;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Landroid/os/AsyncTask;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$GetTask;)Lcom/rizal/via/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method protected bridge doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    move-object v4, v1

    check-cast v4, [Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/rizal/via/editor/MainActivity$GetTask;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .registers 67
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v15, p1

    move-object/from16 v14, p0

    move-object v0, v14

    move-object v1, v15

    move-object v11, v0

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v11}, Lcom/rizal/via/editor/MainActivity;->access$L1000005(Lcom/rizal/via/editor/MainActivity;)I

    move-result v11

    packed-switch v11, :pswitch_data_2d8

    :goto_10
    sget-object v53, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v56, 0x1ab62c

    const-string v52, "\u06e4\u06e1\u06df"

    invoke-static/range {v52 .. v52}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v52

    xor-int v56, v56, v52

    const v54, 0x1ac5c9

    const-string v52, "\u06e7\u06e5\u06e7"

    invoke-static/range {v52 .. v52}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v52

    xor-int v54, v54, v52

    const v55, 0x1abe25

    const-string v52, "\u06e5\u06e4\u06e1"

    invoke-static/range {v52 .. v52}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v52

    xor-int v55, v55, v52

    invoke-static/range {v53 .. v56}, Landroid/support/cursoradapter/۟ۡۤۡۢ;->ۣۣ۟ۧ([SIII)Ljava/lang/String;

    move-result-object v53

    move-object/from16 v11, v53

    move-object v0, v11

    :goto_3a
    return-object v0

    :pswitch_3b
    move-object v11, v0

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v11}, Lcom/rizal/via/editor/MainActivity;->access$L1000000(Lcom/rizal/via/editor/MainActivity;)Ljava/util/List;

    move-result-object v11

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move-object v3, v11

    :cond_49
    :goto_49
    move-object v11, v3

    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_51

    goto :goto_10

    :cond_51
    move-object v11, v3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/content/ContentValues;

    move-object v5, v11

    move-object v11, v5

    sget-object v27, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v30, 0x1aad9f    # 2.450006E-39f

    const-string v26, "\u06e1\u06e5\u06e5"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0x1ab262

    const-string v26, "\u06e2\u06e0\u06e3"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x1ab9ee

    const-string v26, "\u06e4\u06e0\u06e6"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Ljadx/core/xmlgen/entry/۟ۥۣۢۥ;->ۢۡ۟ۢ([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v12, v27

    invoke-virtual {v11, v12}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    move-object v6, v11

    move-object v11, v5

    sget-object v48, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v51, 0x1ac4b5

    const-string v47, "\u06e7\u06df\u06e5"

    invoke-static/range {v47 .. v47}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v47

    xor-int v51, v51, v47

    const v49, 0x1ac921

    const-string v47, "\u06e8\u06e2\u06e4"

    invoke-static/range {v47 .. v47}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v47

    xor-int v49, v49, v47

    const v50, 0x1ac903

    const-string v47, "\u06e8\u06e1\u06df"

    invoke-static/range {v47 .. v47}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v47

    xor-int v50, v50, v47

    invoke-static/range {v48 .. v51}, Landroid/support/v7/app/۟۠ۨۢۨ;->۟۠۠ۤۧ([SIII)Ljava/lang/String;

    move-result-object v48

    move-object/from16 v12, v48

    invoke-virtual {v11, v12}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    move-object v7, v11

    move-object v11, v5

    sget-object v42, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v45, 0x1aa943

    const-string v41, "\u06e1\u06df\u06e8"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v45, v45, v41

    const v43, 0x1ac594

    const-string v41, "\u06e7\u06e3\u06e0"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v43, v43, v41

    const v44, 0x1abdee

    const-string v41, "\u06e5\u06e2\u06e7"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v44, v44, v41

    invoke-static/range {v42 .. v45}, Landroid/widget/ۡۢۤۢ;->ۣ۟ۤۥۧ([SIII)Ljava/lang/String;

    move-result-object v42

    move-object/from16 v12, v42

    invoke-virtual {v11, v12}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    move-object v8, v11

    move-object v11, v5

    sget-object v38, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v41, 0x1ab177

    const-string v37, "\u06e2\u06df\u06e6"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v41, v41, v37

    const v39, 0x1abe90

    const-string v37, "\u06e5\u06e7\u06e6"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v39, v39, v37

    const v40, 0xdcba

    const-string v37, "\u06e6\u06e2"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v40, v40, v37

    invoke-static/range {v38 .. v41}, Lcom/rizal/arsceditor/ResDecoder/data/value/۠۠ۨۢ;->۟ۥۣ۟ۤ([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v12, v38

    invoke-virtual {v11, v12}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    move-object v9, v11

    move-object v11, v9

    sget-object v34, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v37, 0x1aa451

    const-string v33, "\u06e1\u06e0\u06e8"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v37, v37, v33

    const v35, 0x1ac1b2

    const-string v33, "\u06e6\u06e2\u06e4"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v35, v35, v33

    const v36, 0x1ab6a4

    const-string v33, "\u06e3\u06e4\u06e6"

    invoke-static/range {v33 .. v33}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v33

    xor-int v36, v36, v33

    invoke-static/range {v34 .. v37}, Landroid/support/mediacompat/ۡ۟ۧۦ;->۟ۢۢۥۦ([SIII)Ljava/lang/String;

    move-result-object v34

    move-object/from16 v12, v34

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1de

    sget-object v11, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    move-object v12, v9

    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1de

    move-object v11, v8

    move-object v12, v1

    const/4 v13, 0x0

    aget-object v12, v12, v13

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1de

    sget-object v11, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    move-object v12, v9

    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v11

    :cond_172
    :goto_172
    move-object v11, v8

    move-object v12, v1

    const/4 v13, 0x0

    aget-object v12, v12, v13

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_22b

    move-object v11, v9

    sget-object v40, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v43, 0x1aac70

    const-string v39, "\u06e1\u06df\u06e5"

    invoke-static/range {v39 .. v39}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v39

    xor-int v43, v43, v39

    const v41, 0x1aa7e7

    const-string v39, "\u06df\u06e7\u06e4"

    invoke-static/range {v39 .. v39}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v39

    xor-int v41, v41, v39

    const v42, 0xdcfb

    const-string v39, "\u06e8\u06e2"

    invoke-static/range {v39 .. v39}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v39

    xor-int v42, v42, v39

    invoke-static/range {v40 .. v43}, Ljadx/core/deobf/ۣۤ۠۟;->ۡۨۧ۠([SIII)Ljava/lang/String;

    move-result-object v40

    move-object/from16 v12, v40

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_22b

    move-object v11, v9

    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    move-object v12, v1

    const/4 v13, 0x1

    aget-object v12, v12, v13

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_22b

    move-object v11, v0

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object v12, v7

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v11

    move-object v11, v0

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    const-string v12, ""

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v11

    move-object v11, v0

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity;->txtTranslated_Key:Ljava/util/List;

    move-object v12, v6

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v11

    goto/16 :goto_49

    :cond_1de
    move-object v11, v9

    sget-object v39, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v42, 0x1abf6a

    const-string v38, "\u06e5\u06e8\u06e7"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v42, v42, v38

    const v40, 0x1ac1b9

    const-string v38, "\u06e6\u06e2\u06e1"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v40, v40, v38

    const v41, 0x1aa77c

    const-string v38, "\u06df\u06e3\u06e1"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v41, v41, v38

    invoke-static/range {v39 .. v42}, Landroid/conver/rizall/c/a/۟۟۠ۤۤ;->ۦۣۧۥ([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v12, v39

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_172

    sget-object v11, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    move-object v12, v9

    invoke-interface {v11, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_172

    move-object v11, v8

    move-object v12, v1

    const/4 v13, 0x0

    aget-object v12, v12, v13

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_172

    sget-object v11, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    move-object v12, v9

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v11

    goto/16 :goto_172

    :cond_22b
    move-object v11, v8

    move-object v12, v1

    const/4 v13, 0x0

    aget-object v12, v12, v13

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_49

    move-object v11, v9

    sget-object v39, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v42, 0x1ab048

    const-string v38, "\u06e3\u06e1\u06df"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v42, v42, v38

    const v40, 0x1abe55

    const-string v38, "\u06e5\u06e5\u06e8"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v40, v40, v38

    const v41, 0x1abaa7

    const-string v38, "\u06e4\u06e6\u06e8"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v41, v41, v38

    invoke-static/range {v39 .. v42}, Lcom/android/builder/png/۟ۡۦۦۣ;->۟ۡۧۦ۟([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v12, v39

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_49

    move-object v11, v9

    move-object v12, v1

    const/4 v13, 0x1

    aget-object v12, v12, v13

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_49

    move-object v11, v0

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object v12, v7

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v11

    move-object v11, v0

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    const-string v12, ""

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v11

    move-object v11, v0

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity;->txtTranslated_Key:Ljava/util/List;

    move-object v12, v6

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v11

    goto/16 :goto_49

    :pswitch_292
    move-object v11, v0

    :try_start_293
    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v11}, Lcom/rizal/via/editor/MainActivity;->access$L1000004(Lcom/rizal/via/editor/MainActivity;)Lcom/rizal/via/editor/AndrolibResources;

    move-result-object v11

    iget-object v11, v11, Lcom/rizal/via/editor/AndrolibResources;->mAXMLDecoder:Lcom/rizal/via/editor/ResDecoder/AXMLDecoder;

    move-object v12, v0

    iget-object v12, v12, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v12, v12, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-virtual {v11, v12}, Lcom/rizal/via/editor/ResDecoder/AXMLDecoder;->getStrings(Ljava/util/List;)V

    const/4 v11, 0x0

    move v5, v11

    :goto_2a5
    move v11, v5

    move-object v12, v0

    iget-object v12, v12, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v12, v12, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    if-lt v11, v12, :cond_2b3

    goto/16 :goto_10

    :cond_2b3
    move-object v11, v0

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    const-string v12, ""

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v11

    move-object v11, v0

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v11, v11, Lcom/rizal/via/editor/MainActivity;->txtTranslated_Key:Ljava/util/List;

    const-string v12, ""

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2c8
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_293 .. :try_end_2c8} :catch_2cc

    move-result v11

    add-int/lit8 v5, v5, 0x1

    goto :goto_2a5

    :catch_2cc
    move-exception v11

    move-object v5, v11

    move-object v11, v5

    invoke-virtual {v11}, Ljava/nio/charset/CharacterCodingException;->toString()Ljava/lang/String;

    move-result-object v11

    move-object v0, v11

    goto/16 :goto_3a

    :pswitch_2d6
    goto/16 :goto_10

    :pswitch_data_2d8
    .packed-switch 0x0
        :pswitch_3b
        :pswitch_292
        :pswitch_2d6
    .end packed-switch
.end method

.method protected bridge onPostExecute(Ljava/lang/Object;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/rizal/via/editor/MainActivity$GetTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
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

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$GetTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v3}, Landroid/app/ProgressDialog;->dismiss()V

    move-object v3, v1

    sget-object v36, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v39, 0x1acc9d

    const-string v35, "\u06e7\u06e0\u06e1"

    invoke-static/range {v35 .. v35}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v35

    xor-int v39, v39, v35

    const v37, 0x1ab71a

    const-string v35, "\u06e3\u06e7\u06e8"

    invoke-static/range {v35 .. v35}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v35

    xor-int v37, v37, v35

    const v38, 0x1ac1ee

    const-string v35, "\u06e6\u06e4\u06e7"

    invoke-static/range {v35 .. v35}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v35

    xor-int v38, v38, v35

    invoke-static/range {v36 .. v39}, Lcom/gmail/heagoo/apkeditor/a/a/۠۠ۢ۠;->ۤۢۨۢ([SIII)Ljava/lang/String;

    move-result-object v36

    move-object/from16 v4, v36

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_49

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v4, v1

    invoke-static {v3, v4}, Lcom/rizal/via/editor/MainActivity;->showMessage(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v3

    :goto_48
    return-void

    :cond_49
    move-object v3, v1

    sget-object v31, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v34, 0x1aaecb

    const-string v30, "\u06e0\u06e7\u06e2"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v34, v34, v30

    const v32, 0x1abded

    const-string v30, "\u06e5\u06e1\u06e4"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v32, v32, v30

    const v33, 0x1ac56d

    const-string v30, "\u06e7\u06e2\u06e6"

    invoke-static/range {v30 .. v30}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v30

    xor-int v33, v33, v30

    invoke-static/range {v31 .. v34}, Lorg/apache/commons/io/comparator/۟ۢۥۣۤ;->ۧۡۧ۠([SIII)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v4, v31

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_100

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    if-ne v3, v4, :cond_100

    sget-object v3, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    if-eq v3, v4, :cond_100

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v3}, Lcom/rizal/via/editor/MainActivity;->access$L1000002(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/Button;

    move-result-object v3

    sget-object v4, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    sget-object v38, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v41, 0x1ab701

    const-string v37, "\u06e2\u06e5\u06e7"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v41, v41, v37

    const v39, 0x1ac582

    const-string v37, "\u06e7\u06e4\u06e6"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v39, v39, v37

    const v40, 0x1ab34b

    const-string v37, "\u06e2\u06e7\u06e7"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v40, v40, v37

    invoke-static/range {v38 .. v41}, Lcom/android/apksig/internal/pkcs7/ۧۢۢۨ;->ۦۣۤۡ([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v5, v38

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10f

    sget-object v4, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    sget-object v5, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    sget-object v27, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v30, 0x1ac3a2

    const-string v26, "\u06e7\u06df\u06e2"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0x1ab2ea

    const-string v26, "\u06e2\u06e4\u06e0"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x1aab0d

    const-string v26, "\u06e0\u06e1\u06e5"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Landroid/permissions/rizalvia/ۧۨۧۧ;->ۣۡۦ۟([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v6, v27

    invoke-interface {v5, v6}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    :goto_fd
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_100
    sget-object v3, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity;->mAdapter:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    invoke-virtual {v3}, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->notifyDataSetInvalidated()V

    goto/16 :goto_48

    :cond_10f
    sget-object v4, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    const/4 v5, 0x0

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_fd
.end method

.method protected onPreExecute()V
    .registers 63
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v11, p0

    move-object v0, v11

    move-object v6, v0

    invoke-super {v6}, Landroid/os/AsyncTask;->onPreExecute()V

    move-object v6, v0

    new-instance v7, Landroid/app/ProgressDialog;

    move-object v10, v7

    move-object v7, v10

    move-object v8, v10

    move-object v9, v0

    iget-object v9, v9, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-direct {v8, v9}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v7, v6, Lcom/rizal/via/editor/MainActivity$GetTask;->dlg:Landroid/app/ProgressDialog;

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$GetTask;->dlg:Landroid/app/ProgressDialog;

    sget-object v49, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v52, 0x1ac835

    const-string v48, "\u06e6\u06e5\u06e2"

    invoke-static/range {v48 .. v48}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v48

    xor-int v52, v52, v48

    const v50, 0x1ab61b

    const-string v48, "\u06e3\u06e0\u06e3"

    invoke-static/range {v48 .. v48}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v48

    xor-int v50, v50, v48

    const v51, 0xdcfd

    const-string v48, "\u06e8\u06e2"

    invoke-static/range {v48 .. v48}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v48

    xor-int v51, v51, v48

    invoke-static/range {v49 .. v52}, Lcom/via/ۣ۟ۤۨۦ;->۠ۡۤۡ([SIII)Ljava/lang/String;

    move-result-object v49

    move-object/from16 v7, v49

    invoke-virtual {v6, v7}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$GetTask;->dlg:Landroid/app/ProgressDialog;

    sget-object v20, Lcom/rizal/via/editor/MainActivity$GetTask;->short:[S

    const v23, 0x1ac407

    const-string v19, "\u06e6\u06e0\u06e0"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v23, v23, v19

    const v21, 0x1ac56c

    const-string v19, "\u06e7\u06e0\u06e1"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v21, v21, v19

    const v22, 0x1aa748

    const-string v19, "\u06df\u06e1\u06e7"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v22, v22, v19

    invoke-static/range {v20 .. v23}, La/a/a/۟ۤ۟ۥۤ;->۟۟ۥ۠ۧ([SIII)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v7, v20

    invoke-virtual {v6, v7}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$GetTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$GetTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v6}, Landroid/app/ProgressDialog;->show()V

    sget-object v6, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    if-nez v6, :cond_8e

    new-instance v6, Ljava/util/ArrayList;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    sput-object v6, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    :cond_8e
    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v2, v6

    move-object v6, v2

    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_d4

    :goto_a1
    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-boolean v6, v6, Lcom/rizal/via/editor/MainActivity;->isChanged:Z

    if-eqz v6, :cond_b6

    const/4 v6, 0x0

    move v4, v6

    :goto_aa
    move v6, v4

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-lt v6, v7, :cond_ec

    :cond_b6
    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->clear()V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->clear()V

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity;->txtTranslated_Key:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->clear()V

    sget-object v6, Lcom/rizal/via/editor/MainActivity;->Configs:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->clear()V

    return-void

    :cond_d4
    move-object v6, v2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object v4, v6

    move-object v6, v4

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_eb

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    const/4 v7, 0x1

    iput-boolean v7, v6, Lcom/rizal/via/editor/MainActivity;->isChanged:Z

    :cond_eb
    goto :goto_a1

    :cond_ec
    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity;->access$L1000004(Lcom/rizal/via/editor/MainActivity;)Lcom/rizal/via/editor/AndrolibResources;

    move-result-object v6

    iget-object v6, v6, Lcom/rizal/via/editor/AndrolibResources;->mARSCDecoder:Lcom/rizal/via/editor/ResDecoder/ARSCDecoder;

    iget-object v6, v6, Lcom/rizal/via/editor/ResDecoder/ARSCDecoder;->mTableStrings:Lcom/rizal/via/editor/ResDecoder/StringBlock;

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move v8, v4

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    move-object v8, v0

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity$GetTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move v9, v4

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v6, v7, v8}, Lcom/rizal/via/editor/ResDecoder/StringBlock;->sortStringBlock(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_aa
.end method
