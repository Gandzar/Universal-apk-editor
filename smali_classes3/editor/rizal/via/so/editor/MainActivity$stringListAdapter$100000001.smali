.class Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;
.super Ljava/lang/Object;

.implements Landroid/text/TextWatcher;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000001"
.end annotation

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

.field private final val$position:I

.field private final val$view:Landroid/view/View;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;ILandroid/view/View;)V
    .registers 62

    move-object/from16 v10, p3

    move/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v1, v8

    move v2, v9

    move-object v3, v10

    move-object v5, v0

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    move-object v5, v0

    move-object v6, v1

    iput-object v6, v5, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    move-object v5, v0

    move v6, v2

    iput v6, v5, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;->val$position:I

    move-object v5, v0

    move-object v6, v3

    iput-object v6, v5, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;->val$view:Landroid/view/View;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;)Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    move-object v0, v3

    return-object v0
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 62
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/Editable;",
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

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    invoke-static {v3}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;)Leditor/rizal/via/so/editor/MainActivity;

    move-result-object v3

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object v4, v0

    iget v4, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;->val$position:I

    move-object v5, v1

    invoke-interface {v5}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    invoke-static {v3}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;)Leditor/rizal/via/so/editor/MainActivity;

    move-result-object v3

    const/4 v4, 0x1

    iput-boolean v4, v3, Leditor/rizal/via/so/editor/MainActivity;->isChanged:Z

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    invoke-static {v3}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;)Leditor/rizal/via/so/editor/MainActivity;

    move-result-object v3

    invoke-static {v3}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000023(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/List;

    move-result-object v3

    move-object v4, v0

    iget v4, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;->val$position:I

    new-instance v5, Ljava/lang/Integer;

    move v7, v4

    move-object v8, v5

    move-object v4, v8

    move v5, v7

    move-object v6, v8

    move v7, v5

    move-object v8, v6

    move-object v5, v8

    move v6, v7

    invoke-direct {v5, v6}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_60

    move-object v3, v1

    invoke-interface {v3}, Landroid/text/Editable;->length()I

    move-result v3

    const/4 v4, 0x0

    if-le v3, v4, :cond_61

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;->val$view:Landroid/view/View;

    move-object v4, v0

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    invoke-static {v4}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;)Leditor/rizal/via/so/editor/MainActivity;

    move-result-object v4

    invoke-static {v4}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000001(Leditor/rizal/via/so/editor/MainActivity;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_60
    :goto_60
    return-void

    :cond_61
    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;->val$view:Landroid/view/View;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_60
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 56
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "III)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v4, p4

    move/from16 v3, p3

    move/from16 v2, p2

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 56
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "III)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v4, p4

    move/from16 v3, p3

    move/from16 v2, p2

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    return-void
.end method
