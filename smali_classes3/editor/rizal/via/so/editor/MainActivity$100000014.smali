.class Leditor/rizal/via/so/editor/MainActivity$100000014;
.super Ljava/lang/Object;

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000014"
.end annotation

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.field private final val$exit:Z

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Leditor/rizal/via/so/editor/MainActivity;Z)V
    .registers 60

    move/from16 v8, p2

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move-object v1, v7

    move v2, v8

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$100000014;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v4, v0

    move v5, v2

    iput-boolean v5, v4, Leditor/rizal/via/so/editor/MainActivity$100000014;->val$exit:Z

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$100000014;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000014;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 61
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/DialogInterface;",
            "I)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v1, v8

    move v2, v9

    move-object v4, v0

    iget-boolean v4, v4, Leditor/rizal/via/so/editor/MainActivity$100000014;->val$exit:Z

    if-eqz v4, :cond_22

    move-object v4, v0

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity$100000014;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    const/4 v5, 0x0

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$100000014;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-virtual {v6}, Leditor/rizal/via/so/editor/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->setResult(ILandroid/content/Intent;)V

    move-object v4, v0

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity$100000014;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-virtual {v4}, Leditor/rizal/via/so/editor/MainActivity;->finish()V

    :cond_22
    return-void
.end method
