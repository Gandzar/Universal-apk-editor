.class Leditor/rizal/via/so/editor/MainActivity$100000008;
.super Ljava/lang/Object;

.implements Landroid/text/TextWatcher;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000008"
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

    iput-object v4, v3, Leditor/rizal/via/so/editor/MainActivity$100000008;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$100000008;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000008;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 66
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/Editable;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v14, p1

    move-object/from16 v13, p0

    move-object v0, v13

    move-object v1, v14

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity$100000008;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v7}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000023(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->clear()V

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity$100000008;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    const/4 v8, 0x0

    invoke-static {v7, v8}, Leditor/rizal/via/so/editor/MainActivity;->access$S1000024(Leditor/rizal/via/so/editor/MainActivity;I)V

    move-object v7, v1

    invoke-interface {v7}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    move-object v3, v7

    move-object v7, v3

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2b

    :goto_2a
    return-void

    :cond_2b
    const/4 v7, 0x0

    move v4, v7

    :goto_2d
    move v7, v4

    move-object v8, v0

    iget-object v8, v8, Leditor/rizal/via/so/editor/MainActivity$100000008;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v8, v8, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-lt v7, v8, :cond_6f

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity$100000008;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity;->mAdapter:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    invoke-virtual {v7}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->notifyDataSetChanged()V

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity$100000008;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v7}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000023(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6e

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity$100000008;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v8, v0

    iget-object v8, v8, Leditor/rizal/via/so/editor/MainActivity$100000008;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v8}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000023(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/List;

    move-result-object v8

    move-object v9, v0

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity$100000008;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v9}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000024(Leditor/rizal/via/so/editor/MainActivity;)I

    move-result v9

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static {v7, v8}, Leditor/rizal/via/so/editor/MainActivity;->access$1000044(Leditor/rizal/via/so/editor/MainActivity;I)V

    :cond_6e
    goto :goto_2a

    :cond_6f
    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity$100000008;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move v8, v4

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    move-object v5, v7

    move-object v7, v5

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    move-object v8, v3

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_a2

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity$100000008;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v7}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000023(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/List;

    move-result-object v7

    move v8, v4

    new-instance v9, Ljava/lang/Integer;

    move v11, v8

    move-object v12, v9

    move-object v8, v12

    move v9, v11

    move-object v10, v12

    move v11, v9

    move-object v12, v10

    move-object v9, v12

    move v10, v11

    invoke-direct {v9, v10}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v7

    :cond_a2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2d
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
