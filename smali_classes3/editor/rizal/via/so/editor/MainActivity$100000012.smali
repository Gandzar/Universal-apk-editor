.class Leditor/rizal/via/so/editor/MainActivity$100000012;
.super Ljava/lang/Object;

.implements Ljava/lang/Runnable;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000012"
.end annotation

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.field private final val$focus:Z

.field private final val$pos:I

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Leditor/rizal/via/so/editor/MainActivity;IZ)V
    .registers 62

    move/from16 v10, p3

    move/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v1, v8

    move v2, v9

    move v3, v10

    move-object v5, v0

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    move-object v5, v0

    move-object v6, v1

    iput-object v6, v5, Leditor/rizal/via/so/editor/MainActivity$100000012;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v5, v0

    move v6, v2

    iput v6, v5, Leditor/rizal/via/so/editor/MainActivity$100000012;->val$pos:I

    move-object v5, v0

    move v6, v3

    iput-boolean v6, v5, Leditor/rizal/via/so/editor/MainActivity$100000012;->val$focus:Z

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$100000012;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000012;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public run()V
    .registers 56
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$100000012;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity;->stringListView:Landroid/widget/ListView;

    move-object v3, v0

    iget v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000012;->val$pos:I

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setSelection(I)V

    move-object v2, v0

    iget-boolean v2, v2, Leditor/rizal/via/so/editor/MainActivity$100000012;->val$focus:Z

    if-eqz v2, :cond_37

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$100000012;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v2}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000022(Leditor/rizal/via/so/editor/MainActivity;)Landroid/widget/EditText;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/EditText;->requestFocus()Z

    move-result v2

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$100000012;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v2}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000022(Leditor/rizal/via/so/editor/MainActivity;)Landroid/widget/EditText;

    move-result-object v2

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000012;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v3}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000022(Leditor/rizal/via/so/editor/MainActivity;)Landroid/widget/EditText;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-interface {v3}, Landroid/text/Editable;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSelection(I)V

    :cond_37
    return-void
.end method
