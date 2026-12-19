.class Lcom/rizal/via/editor/MainActivity$ParseTask;
.super Landroid/os/AsyncTask;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "ParseTask"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;,
        Lcom/rizal/via/editor/MainActivity$ParseTask$100000005;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/io/InputStream;",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation

.field private static final short:[S

.field private callback:Lcom/rizal/via/editor/ResDecoder/ARSCCallBack;

.field private dlg:Landroid/app/ProgressDialog;

.field private final this$0:Lcom/rizal/via/editor/MainActivity;

.field private values:Landroid/content/ContentValues;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x21

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$ParseTask;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x8e3s
        0x8c5s
        0x8d3s
        0x8d3s
        0x8d5s
        0x8c3s
        0x8c3s
        0x7c0s
        0x7e6s
        0x7f0s
        0x7f0s
        0x7f6s
        0x7e0s
        0x7e0s
        0xcf5s
        0xcc4s
        0xcd7s
        0xcd6s
        0xcccs
        0xccbs
        0xcc2s
        0xac6s
        0xae4s
        0xaf9s
        0xaf5s
        0xaf3s
        0xae5s
        0xae5s
        0xaffs
        0xaf8s
        0xaf1s
        0xab8s
        0xab8s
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

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$ParseTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v3, v0

    const/4 v4, 0x0

    check-cast v4, Landroid/content/ContentValues;

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$ParseTask;->values:Landroid/content/ContentValues;

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$ParseTask;)Lcom/rizal/via/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$ParseTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$L1000019(Lcom/rizal/via/editor/MainActivity$ParseTask;)Landroid/content/ContentValues;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$ParseTask;->values:Landroid/content/ContentValues;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$S1000019(Lcom/rizal/via/editor/MainActivity$ParseTask;Landroid/content/ContentValues;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/rizal/via/editor/MainActivity$ParseTask;->values:Landroid/content/ContentValues;

    return-void
.end method

.method static synthetic access$android$os$AsyncTask$20(Lcom/rizal/via/editor/MainActivity$ParseTask;[Ljava/lang/Object;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    invoke-virtual {v4, v5}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    return-void
.end method

.method protected bridge doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    move-object v4, v1

    check-cast v4, [Ljava/io/InputStream;

    invoke-virtual {v3, v4}, Lcom/rizal/via/editor/MainActivity$ParseTask;->doInBackground([Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/io/InputStream;)Ljava/lang/String;
    .registers 62
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    move-object v0, v9

    move-object v1, v10

    move-object v5, v0

    :try_start_7
    iget-object v5, v5, Lcom/rizal/via/editor/MainActivity$ParseTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v5}, Lcom/rizal/via/editor/MainActivity;->access$L1000005(Lcom/rizal/via/editor/MainActivity;)I
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_c} :catch_61

    move-result v5

    packed-switch v5, :pswitch_data_6a

    :goto_10
    sget-object v46, Lcom/rizal/via/editor/MainActivity$ParseTask;->short:[S

    const v49, 0x1aa30f

    const-string v45, "\u06e0\u06e7\u06e6"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v49, v49, v45

    const v47, 0x1ac8c8

    const-string v45, "\u06e8\u06df\u06df"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v47, v47, v45

    const v48, 0x1ac225

    const-string v45, "\u06e6\u06e6\u06e2"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v48, v48, v45

    invoke-static/range {v46 .. v49}, Lorg2/jf/dexlib2/iface/۟ۡۦۨۦ;->۟ۤۦۣ۟([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v5, v46

    move-object v0, v5

    :goto_3a
    return-object v0

    :pswitch_3b
    move-object v5, v0

    :try_start_3c
    iget-object v5, v5, Lcom/rizal/via/editor/MainActivity$ParseTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v5}, Lcom/rizal/via/editor/MainActivity;->access$L1000004(Lcom/rizal/via/editor/MainActivity;)Lcom/rizal/via/editor/AndrolibResources;

    move-result-object v5

    move-object v6, v0

    move-object v7, v1

    const/4 v8, 0x0

    aget-object v7, v7, v8

    invoke-virtual {v6, v7}, Lcom/rizal/via/editor/MainActivity$ParseTask;->getResTable(Ljava/io/InputStream;)Lcom/rizal/via/editor/ResDecoder/data/ResTable;

    move-result-object v6

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$ParseTask;->callback:Lcom/rizal/via/editor/ResDecoder/ARSCCallBack;

    invoke-virtual {v5, v6, v7}, Lcom/rizal/via/editor/AndrolibResources;->decodeARSC(Lcom/rizal/via/editor/ResDecoder/data/ResTable;Lcom/rizal/via/editor/ResDecoder/ARSCCallBack;)V

    goto :goto_10

    :pswitch_52
    move-object v5, v0

    iget-object v5, v5, Lcom/rizal/via/editor/MainActivity$ParseTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v5}, Lcom/rizal/via/editor/MainActivity;->access$L1000004(Lcom/rizal/via/editor/MainActivity;)Lcom/rizal/via/editor/AndrolibResources;

    move-result-object v5

    move-object v6, v1

    const/4 v7, 0x0

    aget-object v6, v6, v7

    invoke-virtual {v5, v6}, Lcom/rizal/via/editor/AndrolibResources;->decodeAXML(Ljava/io/InputStream;)V
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_60} :catch_61

    goto :goto_10

    :catch_61
    move-exception v5

    move-object v3, v5

    move-object v5, v3

    invoke-virtual {v5}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v0, v5

    goto :goto_3a

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_3b
        :pswitch_52
    .end packed-switch
.end method

.method public getResTable(Ljava/io/InputStream;)Lcom/rizal/via/editor/ResDecoder/data/ResTable;
    .registers 58
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$ParseTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v3}, Lcom/rizal/via/editor/MainActivity;->access$L1000004(Lcom/rizal/via/editor/MainActivity;)Lcom/rizal/via/editor/AndrolibResources;

    move-result-object v3

    move-object v4, v1

    invoke-virtual {v3, v4}, Lcom/rizal/via/editor/AndrolibResources;->getResTable(Ljava/io/InputStream;)Lcom/rizal/via/editor/ResDecoder/data/ResTable;

    move-result-object v3

    move-object v0, v3

    return-object v0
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

    invoke-virtual {v3, v4}, Lcom/rizal/via/editor/MainActivity$ParseTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .registers 62
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    move-object v0, v9

    move-object v1, v10

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v3}, Landroid/app/ProgressDialog;->dismiss()V

    move-object v3, v1

    sget-object v41, Lcom/rizal/via/editor/MainActivity$ParseTask;->short:[S

    const v44, 0x1ac214

    const-string v40, "\u06e7\u06e3\u06e3"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v44, v44, v40

    const v42, 0x1ab35d

    const-string v40, "\u06e2\u06e8\u06e0"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v42, v42, v40

    const v43, 0x1ab6a1

    const-string v40, "\u06e3\u06e4\u06e7"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v43, v43, v40

    invoke-static/range {v41 .. v44}, Lorg2/jf/baksmali/Renderers/ۣ۟۠ۨۡ;->ۣ۟ۧۢۨ([SIII)Ljava/lang/String;

    move-result-object v41

    move-object/from16 v4, v41

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_49

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$ParseTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v4, v1

    invoke-static {v3, v4}, Lcom/rizal/via/editor/MainActivity;->showMessage(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v3

    :goto_48
    return-void

    :cond_49
    new-instance v3, Landroid/app/AlertDialog$Builder;

    move-object v8, v3

    move-object v3, v8

    move-object v4, v8

    move-object v5, v0

    iget-object v5, v5, Lcom/rizal/via/editor/MainActivity$ParseTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, ""

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    sget-object v4, Lcom/rizal/via/editor/MainActivity;->Types:Ljava/util/List;

    sget-object v5, Lcom/rizal/via/editor/MainActivity;->Types:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    check-cast v4, [Ljava/lang/String;

    new-instance v5, Lcom/rizal/via/editor/MainActivity$ParseTask$100000005;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    move-object v7, v0

    invoke-direct {v6, v7}, Lcom/rizal/via/editor/MainActivity$ParseTask$100000005;-><init>(Lcom/rizal/via/editor/MainActivity$ParseTask;)V

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    sget-object v3, Lcom/rizal/via/editor/MainActivity;->Types:Ljava/util/List;

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    goto :goto_48
.end method

.method protected onPreExecute()V
    .registers 59
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v2, v0

    invoke-super {v2}, Landroid/os/AsyncTask;->onPreExecute()V

    move-object v2, v0

    iget-object v2, v2, Lcom/rizal/via/editor/MainActivity$ParseTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    new-instance v3, Lcom/rizal/via/editor/AndrolibResources;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    move-object v5, v0

    iget-object v5, v5, Lcom/rizal/via/editor/MainActivity$ParseTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-direct {v4, v5}, Lcom/rizal/via/editor/AndrolibResources;-><init>(Landroid/content/Context;)V

    invoke-static {v2, v3}, Lcom/rizal/via/editor/MainActivity;->access$S1000004(Lcom/rizal/via/editor/MainActivity;Lcom/rizal/via/editor/AndrolibResources;)V

    move-object v2, v0

    new-instance v3, Landroid/app/ProgressDialog;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    move-object v5, v0

    iget-object v5, v5, Lcom/rizal/via/editor/MainActivity$ParseTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-direct {v4, v5}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v3, v2, Lcom/rizal/via/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

    move-object v2, v0

    iget-object v2, v2, Lcom/rizal/via/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

    sget-object v27, Lcom/rizal/via/editor/MainActivity$ParseTask;->short:[S

    const v30, 0x1ac52f

    const-string v26, "\u06e8\u06e5\u06e7"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0x1ab2ae

    const-string v26, "\u06e2\u06e2\u06e0"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x1aab05

    const-string v26, "\u06e0\u06e1\u06e3"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Lcom/android/builder/internal/compiler/۟ۤ۟ۧ۟;->۟ۤۢۧ۠([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v3, v27

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    move-object v2, v0

    iget-object v2, v2, Lcom/rizal/via/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

    sget-object v23, Lcom/rizal/via/editor/MainActivity$ParseTask;->short:[S

    const v26, 0x1ab0d5

    const-string v22, "\u06e4\u06e3\u06e2"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v26, v26, v22

    const v24, 0x1ab256

    const-string v22, "\u06e2\u06df\u06e0"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v24, v24, v22

    const v25, 0xdbe5

    const-string v22, "\u06df\u06e8"

    invoke-static/range {v22 .. v22}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v22

    xor-int v25, v25, v22

    invoke-static/range {v23 .. v26}, Landroid/support/v4/view/animation/۟ۤۧۡۡ;->۟ۧ۠ۧۨ([SIII)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v3, v23

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    move-object v2, v0

    iget-object v2, v2, Lcom/rizal/via/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    move-object v2, v0

    iget-object v2, v2, Lcom/rizal/via/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v2}, Landroid/app/ProgressDialog;->show()V

    sget-object v2, Lcom/rizal/via/editor/MainActivity;->Types:Ljava/util/List;

    if-nez v2, :cond_9f

    new-instance v2, Ljava/util/ArrayList;

    move-object v6, v2

    move-object v2, v6

    move-object v3, v6

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sput-object v2, Lcom/rizal/via/editor/MainActivity;->Types:Ljava/util/List;

    :cond_9f
    move-object v2, v0

    new-instance v3, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    move-object v5, v0

    invoke-direct {v4, v5}, Lcom/rizal/via/editor/MainActivity$ParseTask$100000004;-><init>(Lcom/rizal/via/editor/MainActivity$ParseTask;)V

    iput-object v3, v2, Lcom/rizal/via/editor/MainActivity$ParseTask;->callback:Lcom/rizal/via/editor/ResDecoder/ARSCCallBack;

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Integer;)V
    .registers 59
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move-object v1, v7

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

    move-object v4, v1

    const/4 v5, 0x0

    aget-object v4, v4, v5

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected bridge onProgressUpdate([Ljava/lang/Object;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    move-object v4, v1

    check-cast v4, [Ljava/lang/Integer;

    invoke-virtual {v3, v4}, Lcom/rizal/via/editor/MainActivity$ParseTask;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method
