.class Lcom/rizal/via/editor/MainActivity$100000001$100000000;
.super Ljava/lang/Object;

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity$100000001;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000000"
.end annotation

.field private final this$0:Lcom/rizal/via/editor/MainActivity$100000001;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Lcom/rizal/via/editor/MainActivity$100000001;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$100000001$100000000;->this$0:Lcom/rizal/via/editor/MainActivity$100000001;

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$100000001$100000000;)Lcom/rizal/via/editor/MainActivity$100000001;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$100000001$100000000;->this$0:Lcom/rizal/via/editor/MainActivity$100000001;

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

    iget-object v4, v4, Lcom/rizal/via/editor/MainActivity$100000001$100000000;->this$0:Lcom/rizal/via/editor/MainActivity$100000001;

    invoke-static {v4}, Lcom/rizal/via/editor/MainActivity$100000001;->access$0(Lcom/rizal/via/editor/MainActivity$100000001;)Lcom/rizal/via/editor/MainActivity;

    move-result-object v4

    invoke-static {v4}, Lcom/rizal/via/editor/MainActivity;->access$L1000001(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/Button;

    move-result-object v4

    sget-object v5, Lcom/rizal/via/editor/MainActivity;->Types:Ljava/util/List;

    move v6, v2

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
