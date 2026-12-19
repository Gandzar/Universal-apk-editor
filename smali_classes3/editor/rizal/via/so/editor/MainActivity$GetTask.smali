.class Leditor/rizal/via/so/editor/MainActivity$GetTask;
.super Landroid/os/AsyncTask;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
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
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation

.field private static final short:[S

.field private dlg:Landroid/app/ProgressDialog;

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x17

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Leditor/rizal/via/so/editor/MainActivity$GetTask;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x64as
        0x66ds
        0x66bs
        0x670s
        0x677s
        0x67es
        0x639s
        0x65cs
        0x67ds
        0x670s
        0x66ds
        0x676s
        0x66bs
        0xcd5s
        0xce4s
        0xcf7s
        0xcf6s
        0xcecs
        0xcebs
        0xce2s
        0xcabs
        0xcabs
        0xcabs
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

    iput-object v4, v3, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$GetTask;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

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

    invoke-virtual {v3, v4}, Leditor/rizal/via/so/editor/MainActivity$GetTask;->doInBackground([Ljava/lang/String;)Ljava/lang/Void;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/Void;
    .registers 66
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v14, p1

    move-object/from16 v13, p0

    move-object v0, v13

    move-object v1, v14

    move-object v9, v0

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v9}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000019(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/Map;

    move-result-object v9

    if-eqz v9, :cond_98

    move-object v9, v0

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v9}, Leditor/rizal/via/so/editor/MainActivity;->access$1000040(Leditor/rizal/via/so/editor/MainActivity;)Z

    move-result v9

    if-eqz v9, :cond_79

    move-object v9, v0

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v9}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000020(Leditor/rizal/via/so/editor/MainActivity;)Landroid/widget/Button;

    move-result-object v9

    invoke-virtual {v9}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    sget-object v50, Leditor/rizal/via/so/editor/MainActivity$GetTask;->short:[S

    const v53, 0x1ac447

    const-string v49, "\u06e6\u06e8\u06e0"

    invoke-static/range {v49 .. v49}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v49

    xor-int v53, v53, v49

    const v51, 0x1aaefe

    const-string v49, "\u06e1\u06e3\u06e0"

    invoke-static/range {v49 .. v49}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v49

    xor-int v51, v51, v49

    const v52, 0xdbee

    const-string v49, "\u06df\u06e2"

    invoke-static/range {v49 .. v49}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v49

    xor-int v52, v52, v49

    invoke-static/range {v50 .. v53}, Lcom/android/builder/png/ۢۢۡۥ;->ۣ۟ۧ۠ۨ([SIII)Ljava/lang/String;

    move-result-object v50

    move-object/from16 v10, v50

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9d

    move-object v9, v0

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v9}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000018(Leditor/rizal/via/so/editor/MainActivity;)Leditor/rizal/via/so/editor/Elf;

    move-result-object v9

    move-object v10, v0

    iget-object v10, v10, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v10, v10, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object v11, v0

    iget-object v11, v11, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v11, v11, Leditor/rizal/via/so/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object v12, v0

    iget-object v12, v12, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v12}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000018(Leditor/rizal/via/so/editor/MainActivity;)Leditor/rizal/via/so/editor/Elf;

    move-result-object v12

    iget-object v12, v12, Leditor/rizal/via/so/editor/Elf;->ro_items:Ljava/util/List;

    invoke-virtual {v9, v10, v11, v12}, Leditor/rizal/via/so/editor/Elf;->sortStrData(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    :goto_73
    move-object v9, v0

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    const/4 v10, 0x1

    iput-boolean v10, v9, Leditor/rizal/via/so/editor/MainActivity;->isChanged:Z

    :cond_79
    move-object v9, v0

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v9}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000019(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/Map;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v9

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move-object v3, v9

    :cond_8b
    :goto_8b
    move-object v9, v3

    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_bb

    move-object v9, v0

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v9}, Leditor/rizal/via/so/editor/MainActivity;->access$1000041(Leditor/rizal/via/so/editor/MainActivity;)V

    :cond_98
    const/4 v9, 0x0

    check-cast v9, Ljava/lang/Void;

    move-object v0, v9

    return-object v0

    :cond_9d
    move-object v9, v0

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v9}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000018(Leditor/rizal/via/so/editor/MainActivity;)Leditor/rizal/via/so/editor/Elf;

    move-result-object v9

    move-object v10, v0

    iget-object v10, v10, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v10, v10, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object v11, v0

    iget-object v11, v11, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v11, v11, Leditor/rizal/via/so/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object v12, v0

    iget-object v12, v12, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v12}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000018(Leditor/rizal/via/so/editor/MainActivity;)Leditor/rizal/via/so/editor/Elf;

    move-result-object v12

    iget-object v12, v12, Leditor/rizal/via/so/editor/Elf;->dy_items:Ljava/util/List;

    invoke-virtual {v9, v10, v11, v12}, Leditor/rizal/via/so/editor/Elf;->sortStrData(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    goto :goto_73

    :cond_bb
    move-object v9, v3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Leditor/rizal/via/so/editor/ResourceHelper;

    move-object v5, v9

    move-object v9, v5

    iget-object v9, v9, Leditor/rizal/via/so/editor/ResourceHelper;->VALUE:Ljava/lang/String;

    move-object v6, v9

    move-object v9, v5

    iget-object v9, v9, Leditor/rizal/via/so/editor/ResourceHelper;->TYPE:Ljava/lang/String;

    move-object v7, v9

    move-object v9, v7

    move-object v10, v1

    const/4 v11, 0x0

    aget-object v10, v10, v11

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8b

    move-object v9, v0

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object v10, v6

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v9

    goto :goto_8b
.end method

.method protected bridge onPostExecute(Ljava/lang/Object;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    move-object v4, v1

    check-cast v4, Ljava/lang/Void;

    invoke-virtual {v3, v4}, Leditor/rizal/via/so/editor/MainActivity$GetTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .registers 57
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Void;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v5, p1

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v1, v5

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$GetTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v3}, Landroid/app/ProgressDialog;->dismiss()V

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->mAdapter:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    invoke-virtual {v3}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->notifyDataSetInvalidated()V

    return-void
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

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-direct {v4, v5}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v3, v2, Leditor/rizal/via/so/editor/MainActivity$GetTask;->dlg:Landroid/app/ProgressDialog;

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$GetTask;->dlg:Landroid/app/ProgressDialog;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$GetTask;->dlg:Landroid/app/ProgressDialog;

    sget-object v35, Leditor/rizal/via/so/editor/MainActivity$GetTask;->short:[S

    const v38, 0x1acaa4

    const-string v34, "\u06e7\u06e8\u06e2"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v38, v38, v34

    const v36, 0x1abe73

    const-string v34, "\u06e5\u06e7\u06e0"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v36, v36, v34

    const v37, 0x1ab28d

    const-string v34, "\u06e2\u06e1\u06e6"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v37, v37, v34

    invoke-static/range {v35 .. v38}, Lcom/memetix/mst/translate/ۣۢۡۤ;->ۨۥۥۤ([SIII)Ljava/lang/String;

    move-result-object v35

    move-object/from16 v3, v35

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$GetTask;->dlg:Landroid/app/ProgressDialog;

    invoke-virtual {v2}, Landroid/app/ProgressDialog;->show()V

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$GetTask;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity;->txtTranslated:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    return-void
.end method
