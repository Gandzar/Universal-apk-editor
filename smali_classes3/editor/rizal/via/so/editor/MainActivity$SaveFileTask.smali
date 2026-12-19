.class Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;
.super Landroid/os/AsyncTask;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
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

.field private exit:Z

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x1c

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x28fs
        0x2a9s
        0x2bfs
        0x2bfs
        0x2b9s
        0x2afs
        0x56fs
        0x549s
        0x55fs
        0x55fs
        0x559s
        0x54fs
        0x54fs
        0x987s
        0x9a1s
        0x9b7s
        0x9b7s
        0x9b1s
        0x9a7s
        0x1a3s
        0x191s
        0x186s
        0x199s
        0x19es
        0x197s
        0x1des
        0x1des
        0x1des
    .end array-data
.end method

.method public constructor <init>(Leditor/rizal/via/so/editor/MainActivity;Z)V
    .registers 60

    move/from16 v8, p2

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move-object v1, v7

    move v2, v8

    move-object v4, v0

    invoke-direct {v4}, Landroid/os/AsyncTask;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v4, v0

    move v5, v2

    iput-boolean v5, v4, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->exit:Z

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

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

    invoke-virtual {v3, v4}, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .registers 61
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v1, v9

    move-object v5, v0

    :try_start_7
    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v6, v1

    const/4 v7, 0x0

    aget-object v6, v6, v7

    invoke-virtual {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->writeELFString(Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_10} :catch_3b

    sget-object v19, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->short:[S

    const v22, 0x1ac73f

    const-string v18, "\u06e7\u06e6\u06e2"

    invoke-static/range {v18 .. v18}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v18

    xor-int v22, v22, v18

    const v20, 0x1ac988

    const-string v18, "\u06e8\u06e5\u06e5"

    invoke-static/range {v18 .. v18}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v18

    xor-int v20, v20, v18

    const v21, 0x1ab347

    const-string v18, "\u06e2\u06e7\u06e6"

    invoke-static/range {v18 .. v18}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v18

    xor-int v21, v21, v18

    invoke-static/range {v19 .. v22}, Lcom/android/dx/rop/type/ۣ۠۟۟;->۟ۢۨۧ([SIII)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v5, v19

    move-object v0, v5

    :goto_3a
    return-object v0

    :catch_3b
    move-exception v5

    move-object v3, v5

    move-object v5, v3

    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    move-object v5, v3

    invoke-virtual {v5}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v0, v5

    goto :goto_3a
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

    invoke-virtual {v3, v4}, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->onPostExecute(Ljava/lang/String;)V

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

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v6}, Landroid/app/ProgressDialog;->dismiss()V

    move-object v6, v1

    sget-object v29, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->short:[S

    const v32, 0xd922

    const-string v28, "\u06e1\u06df"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v32, v32, v28

    const v30, 0x1aa766

    const-string v28, "\u06df\u06e2\u06e3"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v30, v30, v28

    const v31, 0x1abe60

    const-string v28, "\u06e5\u06e6\u06e8"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v31, v31, v28

    invoke-static/range {v29 .. v32}, Landroid/support/drawerlayout/۟ۢ۟ۧ۠;->۠ۨۤۡ([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v7, v29

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_49

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v7, v1

    invoke-static {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->showMessage(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v6

    :goto_48
    return-void

    :cond_49
    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    sget-object v36, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->short:[S

    const v39, 0xd56a

    const-string v35, "\u06e6\u06e4"

    invoke-static/range {v35 .. v35}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v35

    xor-int v39, v39, v35

    const v37, 0x1ac503

    const-string v35, "\u06e7\u06df\u06e6"

    invoke-static/range {v35 .. v35}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v35

    xor-int v37, v37, v35

    const v38, 0xdcc4

    const-string v35, "\u06e6\u06e8"

    invoke-static/range {v35 .. v35}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v35

    xor-int v38, v38, v35

    invoke-static/range {v36 .. v39}, Landroid/support/graphics/drawable/ۨۦۨۨ;->ۣۨۢۢ([SIII)Ljava/lang/String;

    move-result-object v36

    move-object/from16 v7, v36

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->st(Ljava/lang/String;)V

    move-object v6, v0

    iget-boolean v6, v6, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->exit:Z

    if-eqz v6, :cond_84

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-virtual {v6}, Leditor/rizal/via/so/editor/MainActivity;->finish()V

    :goto_83
    goto :goto_48

    :cond_84
    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    const/4 v7, 0x0

    iput-boolean v7, v6, Leditor/rizal/via/so/editor/MainActivity;->isChanged:Z

    const/4 v6, 0x0

    move v3, v6

    :goto_8c
    move v6, v3

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-lt v6, v7, :cond_a1

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity;->mAdapter:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    invoke-virtual {v6}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->notifyDataSetChanged()V

    goto :goto_83

    :cond_a1
    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move v7, v3

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object v4, v6

    move-object v6, v4

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_ce

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move v7, v3

    move-object v8, v4

    invoke-interface {v6, v7, v8}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move v7, v3

    const-string v8, ""

    invoke-interface {v6, v7, v8}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    :cond_ce
    add-int/lit8 v3, v3, 0x1

    goto :goto_8c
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

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-direct {v4, v5}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v3, v2, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->dlg:Landroid/app/ProgressDialog;

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->dlg:Landroid/app/ProgressDialog;

    sget-object v14, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->short:[S

    const v17, 0x1ab70b

    const-string v13, "\u06e3\u06e7\u06df"

    invoke-static {v13}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v13

    xor-int v17, v17, v13

    const v15, 0x1aa70d

    const-string v13, "\u06df\u06e0\u06df"

    invoke-static {v13}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v13

    xor-int v15, v15, v13

    const v16, 0x1aba28

    const-string v13, "\u06e4\u06e2\u06df"

    invoke-static {v13}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v13

    xor-int v16, v16, v13

    invoke-static/range {v14 .. v17}, Lcom/a/b/a/e/ۣۡۤۦ;->ۣۧ۟ۤ([SIII)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v3, v14

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v2}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method
