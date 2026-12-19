.class Lcom/rizal/via/editor/MainActivity$SaveFileTask;
.super Landroid/os/AsyncTask;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "SaveFileTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation

.field private static final short:[S

.field private dlg:Landroid/app/ProgressDialog;

.field private final this$0:Lcom/rizal/via/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x31

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0xc22s
        0xc04s
        0xc12s
        0xc12s
        0xc14s
        0xc02s
        0xc02s
        0x98as
        0x9b0s
        0x9b1s
        0x9e5s
        0x9aas
        0x9a3s
        0x9e5s
        0x988s
        0x9a0s
        0x9a8s
        0x9aas
        0x9b7s
        0x9bcs
        0xa26s
        0xa00s
        0xa16s
        0xa16s
        0xa10s
        0xa06s
        0xa06s
        0x86ds
        0x85fs
        0x848s
        0x857s
        0x850s
        0x859s
        0x810s
        0x810s
        0x810s
        0x5b4s
        0x596s
        0x58bs
        0x587s
        0x581s
        0x597s
        0x597s
        0x58ds
        0x58as
        0x583s
        0x5cas
        0x5cas
        0x5cas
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

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$SaveFileTask;)Lcom/rizal/via/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->this$0:Lcom/rizal/via/editor/MainActivity;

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

    invoke-virtual {v3, v4}, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .registers 64
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v12, p1

    move-object/from16 v11, p0

    move-object v0, v11

    move-object v1, v12

    move-object v6, v0

    :try_start_7
    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity;->access$L1000005(Lcom/rizal/via/editor/MainActivity;)I
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_c} :catch_8e
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7 .. :try_end_c} :catch_97

    move-result v6

    packed-switch v6, :pswitch_data_c6

    :goto_10
    sget-object v42, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->short:[S

    const v45, 0x1ac994

    const-string v41, "\u06e7\u06e6\u06e4"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v45, v45, v41

    const v43, 0x1abdac

    const-string v41, "\u06e5\u06e0\u06e7"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v43, v43, v41

    const v44, 0x1aaf9a

    const-string v41, "\u06e1\u06e8\u06e4"

    invoke-static/range {v41 .. v41}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v41

    xor-int v44, v44, v41

    invoke-static/range {v42 .. v45}, Lorg2/jf/dexlib2/ۦۣۧۡ;->۟ۡۢۢۥ([SIII)Ljava/lang/String;

    move-result-object v42

    move-object/from16 v6, v42

    move-object v0, v6

    :goto_3a
    return-object v0

    :pswitch_3b
    :try_start_3b
    new-instance v6, Ljava/io/FileOutputStream;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    move-object v8, v1

    const/4 v9, 0x0

    aget-object v8, v8, v9

    invoke-direct {v7, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    move-object v3, v6

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity;->access$L1000004(Lcom/rizal/via/editor/MainActivity;)Lcom/rizal/via/editor/AndrolibResources;

    move-result-object v6

    iget-object v6, v6, Lcom/rizal/via/editor/AndrolibResources;->mARSCDecoder:Lcom/rizal/via/editor/ResDecoder/ARSCDecoder;

    move-object v7, v3

    move-object v8, v0

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object v9, v0

    iget-object v9, v9, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v9, v9, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    invoke-virtual {v6, v7, v8, v9}, Lcom/rizal/via/editor/ResDecoder/ARSCDecoder;->write(Ljava/io/OutputStream;Ljava/util/List;Ljava/util/List;)V

    move-object v6, v3

    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    goto :goto_10

    :pswitch_64
    new-instance v6, Ljava/io/FileOutputStream;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    move-object v8, v1

    const/4 v9, 0x0

    aget-object v8, v8, v9

    invoke-direct {v7, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    move-object v4, v6

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v6}, Lcom/rizal/via/editor/MainActivity;->access$L1000004(Lcom/rizal/via/editor/MainActivity;)Lcom/rizal/via/editor/AndrolibResources;

    move-result-object v6

    iget-object v6, v6, Lcom/rizal/via/editor/AndrolibResources;->mAXMLDecoder:Lcom/rizal/via/editor/ResDecoder/AXMLDecoder;

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object v8, v0

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object v9, v4

    invoke-virtual {v6, v7, v8, v9}, Lcom/rizal/via/editor/ResDecoder/AXMLDecoder;->write(Ljava/util/List;Ljava/util/List;Ljava/io/OutputStream;)V

    move-object v6, v4

    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_8c
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_8c} :catch_8e
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3b .. :try_end_8c} :catch_97

    goto :goto_10

    :pswitch_8d
    goto :goto_10

    :catch_8e
    move-exception v6

    move-object v3, v6

    move-object v6, v3

    invoke-virtual {v6}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v0, v6

    goto :goto_3a

    :catch_97
    move-exception v6

    move-object v3, v6

    sget-object v46, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->short:[S

    const v49, 0xd5c0

    const-string v45, "\u06e0\u06e5"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v49, v49, v45

    const v47, 0xdcf8

    const-string v45, "\u06e8\u06e7"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v47, v47, v45

    const v48, 0x1aab31

    const-string v45, "\u06e0\u06e3\u06df"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v48, v48, v45

    invoke-static/range {v46 .. v49}, Lcom/a/b/c/b/ۥۣۡۤ;->۠ۦۨۦ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v6, v46

    move-object v0, v6

    goto/16 :goto_3a

    nop

    :pswitch_data_c6
    .packed-switch 0x0
        :pswitch_3b
        :pswitch_64
        :pswitch_8d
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

    invoke-virtual {v3, v4}, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .registers 58
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v3}, Landroid/app/ProgressDialog;->dismiss()V

    move-object v3, v1

    sget-object v20, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->short:[S

    const v23, 0x1ab949

    const-string v19, "\u06e2\u06e7\u06e1"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v23, v23, v19

    const v21, 0x1ac8f8

    const-string v19, "\u06e8\u06e0\u06e4"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v21, v21, v19

    const v22, 0x1ac50f

    const-string v19, "\u06e7\u06df\u06e0"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v22, v22, v19

    invoke-static/range {v20 .. v23}, Lcom/gmail/heagoo/apkeditor/pro/ۣۣۣ۟۠;->۟ۥۣۡۥ([SIII)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v4, v20

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_49

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v4, v1

    invoke-static {v3, v4}, Lcom/rizal/via/editor/MainActivity;->showMessage(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v3

    :goto_48
    return-void

    :cond_49
    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/rizal/via/editor/MainActivity;->isChanged:Z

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

    new-instance v3, Landroid/app/ProgressDialog;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    move-object v5, v0

    iget-object v5, v5, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-direct {v4, v5}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v3, v2, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->dlg:Landroid/app/ProgressDialog;

    move-object v2, v0

    iget-object v2, v2, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->dlg:Landroid/app/ProgressDialog;

    sget-object v20, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->short:[S

    const v23, 0xd4e5

    const-string v19, "\u06e7\u06e2"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v23, v23, v19

    const v21, 0x1abe87

    const-string v19, "\u06e5\u06e8\u06df"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v21, v21, v19

    const v22, 0x1ab332

    const-string v19, "\u06e2\u06e7\u06e0"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v22, v22, v19

    invoke-static/range {v20 .. v23}, Lcom/android/builder/sdk/ۣۣ۟ۡۦ;->ۦۥ۠ۤ([SIII)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v3, v20

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    move-object v2, v0

    iget-object v2, v2, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    move-object v2, v0

    iget-object v2, v2, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->dlg:Landroid/app/ProgressDialog;

    sget-object v16, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->short:[S

    const v19, 0x1ab780

    const-string v15, "\u06e2\u06e0\u06e2"

    invoke-static {v15}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v15

    xor-int v19, v19, v15

    const v17, 0x1aa71b

    const-string v15, "\u06df\u06e1\u06e1"

    invoke-static {v15}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v15

    xor-int v17, v17, v15

    const v18, 0x1ac9cb

    const-string v15, "\u06e8\u06e7\u06e5"

    invoke-static {v15}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v15

    xor-int v18, v18, v15

    invoke-static/range {v16 .. v19}, Lcom/gmail/heagoo/neweditor/۟ۦۥۤۢ;->ۦۣۧۡ([SIII)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v3, v16

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    move-object v2, v0

    iget-object v2, v2, Lcom/rizal/via/editor/MainActivity$SaveFileTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v2}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method
