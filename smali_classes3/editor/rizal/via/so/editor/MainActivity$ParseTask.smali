.class Leditor/rizal/via/so/editor/MainActivity$ParseTask;
.super Landroid/os/AsyncTask;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "ParseTask"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leditor/rizal/via/so/editor/MainActivity$ParseTask$100000000;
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

.field private callback:Leditor/rizal/via/so/editor/ResourceCallBack;

.field private dlg:Landroid/app/ProgressDialog;

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x2c

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0xa10s
        0xa36s
        0xa20s
        0xa20s
        0xa26s
        0xa30s
        0xa30s
        0xac3s
        0xae4s
        0xaecs
        0xae9s
        0xaf0s
        0xaf7s
        0xae0s
        0x934s
        0x912s
        0x904s
        0x904s
        0x902s
        0x914s
        0x914s
        0xc38s
        0xc09s
        0xc1as
        0xc1bs
        0xc01s
        0xc06s
        0xc0fs
        0xc46s
        0xc46s
        0xc46s
        0x4c3s
        0x4e4s
        0x4e2s
        0x4f9s
        0x4fes
        0x4f7s
        0x4b0s
        0x4d5s
        0x4f4s
        0x4f9s
        0x4e4s
        0x4ffs
        0x4e2s
    .end array-data
.end method

.method public constructor <init>(Leditor/rizal/via/so/editor/MainActivity;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Landroid/os/AsyncTask;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$ParseTask;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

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

    check-cast v4, [Ljava/io/InputStream;

    invoke-virtual {v3, v4}, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->doInBackground([Ljava/io/InputStream;)Ljava/lang/String;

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
    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->callback:Leditor/rizal/via/so/editor/ResourceCallBack;

    move-object v7, v1

    const/4 v8, 0x0

    aget-object v7, v7, v8

    invoke-virtual {v5, v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->parseELF(Leditor/rizal/via/so/editor/ResourceCallBack;Ljava/io/InputStream;)V
    :try_end_13
    .catch Ljava/util/UnknownFormatConversionException; {:try_start_7 .. :try_end_13} :catch_3e
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_13} :catch_6f

    sget-object v46, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->short:[S

    const v49, 0x1aa4c5

    const-string v45, "\u06e1\u06df\u06e4"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v49, v49, v45

    const v47, 0xdbe0

    const-string v45, "\u06df\u06df"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v47, v47, v45

    const v48, 0x1ac98c

    const-string v45, "\u06e8\u06e5\u06e8"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v48, v48, v45

    invoke-static/range {v46 .. v49}, Lcom/google2/common/base/internal/۟۠۠۠۟;->ۤ۟ۤ۠([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v5, v46

    move-object v0, v5

    :goto_3d
    return-object v0

    :catch_3e
    move-exception v5

    :goto_3f
    move-object v3, v5

    move-object v5, v3

    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    sget-object v29, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->short:[S

    const v32, 0x1aad78

    const-string v28, "\u06df\u06e7\u06e5"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v32, v32, v28

    const v30, 0x1abd8b

    const-string v28, "\u06e5\u06df\u06e6"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v30, v30, v28

    const v31, 0x1ab35c

    const-string v28, "\u06e2\u06e8\u06e1"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v31, v31, v28

    invoke-static/range {v29 .. v32}, Lcom/gmail/heagoo/apkeditor/translate/۟ۤ۟ۧۨ;->۟ۤۢۧۡ([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v5, v29

    move-object v0, v5

    goto :goto_3d

    :catch_6f
    move-exception v5

    goto :goto_3f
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

    invoke-virtual {v3, v4}, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .registers 64
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v12, p1

    move-object/from16 v11, p0

    move-object v0, v11

    move-object v1, v12

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v5}, Landroid/app/ProgressDialog;->dismiss()V

    move-object v5, v1

    sget-object v46, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->short:[S

    const v49, 0x1acb03

    const-string v45, "\u06e6\u06e8\u06e6"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v49, v49, v45

    const v47, 0x1aae89

    const-string v45, "\u06e1\u06df\u06e5"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v47, v47, v45

    const v48, 0x1aa766

    const-string v45, "\u06df\u06e2\u06e4"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v48, v48, v45

    invoke-static/range {v46 .. v49}, Lcom/android/dx/rop/type/ۣ۠۟۟;->۟ۢۨۧ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v6, v46

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_49

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v6, v1

    invoke-static {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->showMessage(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v5

    :goto_48
    return-void

    :cond_49
    sget-object v5, Leditor/rizal/via/so/editor/MainActivity;->mTypes:Ljava/util/List;

    invoke-static {v5}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    new-instance v5, Leditor/rizal/via/so/editor/MainActivity$GetTask;

    move-object v10, v5

    move-object v5, v10

    move-object v6, v10

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-direct {v6, v7}, Leditor/rizal/via/so/editor/MainActivity$GetTask;-><init>(Leditor/rizal/via/so/editor/MainActivity;)V

    move-object v3, v5

    move-object v5, v3

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    const/4 v8, 0x0

    move-object v9, v0

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v9}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000020(Leditor/rizal/via/so/editor/MainActivity;)Landroid/widget/Button;

    move-result-object v9

    invoke-virtual {v9}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-virtual {v5, v6}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v5

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    const/4 v6, 0x1

    invoke-static {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->access$S1000025(Leditor/rizal/via/so/editor/MainActivity;Z)V

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-virtual {v5}, Leditor/rizal/via/so/editor/MainActivity;->invalidateOptionsMenu()V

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

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-direct {v4, v5}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v3, v2, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

    sget-object v43, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->short:[S

    const v46, 0x1ab248

    const-string v42, "\u06e5\u06e4\u06df"

    invoke-static/range {v42 .. v42}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v42

    xor-int v46, v46, v42

    const v44, 0x1abaa9

    const-string v42, "\u06e4\u06e7\u06df"

    invoke-static/range {v42 .. v42}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v42

    xor-int v44, v44, v42

    const v45, 0x1aab0a

    const-string v42, "\u06e0\u06e1\u06e1"

    invoke-static/range {v42 .. v42}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v42

    xor-int v45, v45, v42

    invoke-static/range {v43 .. v46}, Ljadx/core/dex/attributes/nodes/ۣۡ۠ۢ;->ۥۤۧۡ([SIII)Ljava/lang/String;

    move-result-object v43

    move-object/from16 v3, v43

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v2}, Landroid/app/ProgressDialog;->show()V

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v2}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000020(Leditor/rizal/via/so/editor/MainActivity;)Landroid/widget/Button;

    move-result-object v2

    sget-object v46, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->short:[S

    const v49, 0x1ac199

    const-string v45, "\u06e7\u06df\u06e1"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v49, v49, v45

    const v47, 0x1ac935

    const-string v45, "\u06e8\u06e2\u06e4"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v47, v47, v45

    const v48, 0x1ab68b

    const-string v45, "\u06e3\u06e3\u06e6"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v48, v48, v45

    invoke-static/range {v46 .. v49}, Lcom/google/common/collect/ۨۥۥ;->ۧۢۡۤ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v3, v46

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    sget-object v2, Leditor/rizal/via/so/editor/MainActivity;->mTypes:Ljava/util/List;

    if-nez v2, :cond_92

    new-instance v2, Ljava/util/ArrayList;

    move-object v6, v2

    move-object v2, v6

    move-object v3, v6

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sput-object v2, Leditor/rizal/via/so/editor/MainActivity;->mTypes:Ljava/util/List;

    :cond_92
    move-object v2, v0

    new-instance v3, Leditor/rizal/via/so/editor/MainActivity$ParseTask$100000000;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    move-object v5, v0

    invoke-direct {v4, v5}, Leditor/rizal/via/so/editor/MainActivity$ParseTask$100000000;-><init>(Leditor/rizal/via/so/editor/MainActivity$ParseTask;)V

    iput-object v3, v2, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->callback:Leditor/rizal/via/so/editor/ResourceCallBack;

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

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->dlg:Landroid/app/ProgressDialog;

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

    invoke-virtual {v3, v4}, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method
