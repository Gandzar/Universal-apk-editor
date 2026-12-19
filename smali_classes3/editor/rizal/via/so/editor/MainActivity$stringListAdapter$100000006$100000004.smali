.class Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000004;
.super Ljava/lang/Object;

.implements Landroid/view/MenuItem$OnMenuItemClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000004"
.end annotation

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;

.field private final val$txtOriginalView:Landroid/widget/TextView;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;Landroid/widget/TextView;)V
    .registers 60

    move-object/from16 v8, p2

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move-object v1, v7

    move-object v2, v8

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000004;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000004;->val$txtOriginalView:Landroid/widget/TextView;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000004;)Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000004;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;

    move-object v0, v3

    return-object v0
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 58
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000004;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;

    invoke-static {v3}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;)Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    move-result-object v3

    invoke-static {v3}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;)Leditor/rizal/via/so/editor/MainActivity;

    move-result-object v3

    move-object v4, v0

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000004;->val$txtOriginalView:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Leditor/rizal/via/so/editor/MainActivity;->setClipboard(Ljava/lang/String;)V

    const/4 v3, 0x1

    move v0, v3

    return v0
.end method
