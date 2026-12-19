.class Leditor/rizal/via/so/editor/MainActivity$100000020;
.super Ljava/lang/Object;

.implements Leditor/rizal/via/so/editor/util/FileChooser$FileSelectedListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000020"
.end annotation

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Leditor/rizal/via/so/editor/MainActivity;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Leditor/rizal/via/so/editor/MainActivity$100000020;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$100000020;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000020;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public fileSelected(Ljava/io/File;)V
    .registers 63
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    move-object v0, v10

    move-object v1, v11

    move-object v5, v0

    :try_start_7
    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$100000020;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v6, v1

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->access$S1000028(Leditor/rizal/via/so/editor/MainActivity;Ljava/lang/String;)V

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$100000020;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    new-instance v6, Ljava/io/FileInputStream;

    move-object v9, v6

    move-object v6, v9

    move-object v7, v9

    move-object v8, v0

    iget-object v8, v8, Leditor/rizal/via/so/editor/MainActivity$100000020;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v8}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000028(Leditor/rizal/via/so/editor/MainActivity;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-static {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->access$1000048(Leditor/rizal/via/so/editor/MainActivity;Ljava/io/InputStream;)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_26} :catch_27

    :goto_26
    return-void

    :catch_27
    move-exception v5

    move-object v3, v5

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$100000020;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    const/4 v6, 0x0

    check-cast v6, Ljava/lang/String;

    invoke-static {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->access$S1000028(Leditor/rizal/via/so/editor/MainActivity;Ljava/lang/String;)V

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$100000020;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v6, v3

    invoke-virtual {v6}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->showMessage(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v5

    goto :goto_26
.end method
