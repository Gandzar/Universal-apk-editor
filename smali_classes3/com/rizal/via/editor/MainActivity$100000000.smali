.class Lcom/rizal/via/editor/MainActivity$100000000;
.super Ljava/lang/Object;

.implements Lcom/rizal/via/editor/FileChooser$FileSelectedListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000000"
.end annotation

.field private final this$0:Lcom/rizal/via/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Lcom/rizal/via/editor/MainActivity;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$100000000;->this$0:Lcom/rizal/via/editor/MainActivity;

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$100000000;)Lcom/rizal/via/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$100000000;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public fileSelected(Ljava/io/File;)V
    .registers 60
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v1, v8

    move-object v5, v0

    :try_start_7
    iget-object v5, v5, Lcom/rizal/via/editor/MainActivity$100000000;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v6, v1

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/rizal/via/editor/MainActivity;->access$1000010(Lcom/rizal/via/editor/MainActivity;Ljava/lang/String;)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_11} :catch_12

    :goto_11
    return-void

    :catch_12
    move-exception v5

    move-object v3, v5

    move-object v5, v0

    iget-object v5, v5, Lcom/rizal/via/editor/MainActivity$100000000;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v6, v3

    invoke-virtual {v6}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/rizal/via/editor/MainActivity;->showMessage(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v5

    goto :goto_11
.end method
