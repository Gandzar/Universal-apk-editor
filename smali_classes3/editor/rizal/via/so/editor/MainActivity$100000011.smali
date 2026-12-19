.class Leditor/rizal/via/so/editor/MainActivity$100000011;
.super Ljava/lang/Object;

.implements Landroid/view/View$OnKeyListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000011"
.end annotation

.field private static final short:[S

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0xa

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Leditor/rizal/via/so/editor/MainActivity$100000011;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0xa51s
        0xa70s
        0xa6bs
        0xa3fs
        0xa79s
        0xa70s
        0xa6as
        0xa71s
        0xa7bs
        0xa3es
    .end array-data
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

    iput-object v4, v3, Leditor/rizal/via/so/editor/MainActivity$100000011;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$100000011;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000011;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 64

    move-object/from16 v12, p3

    move/from16 v11, p2

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    move-object v0, v9

    move-object v1, v10

    move v2, v11

    move-object v3, v12

    move-object v5, v3

    invoke-virtual {v5}, Landroid/view/KeyEvent;->getAction()I

    move-result v5

    const/4 v6, 0x0

    if-ne v5, v6, :cond_a8

    move v5, v2

    const/16 v6, 0x42

    if-ne v5, v6, :cond_a8

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$100000011;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v5}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000024(Leditor/rizal/via/so/editor/MainActivity;)I

    move-result v5

    const/4 v6, 0x1

    add-int/lit8 v5, v5, 0x1

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$100000011;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v6}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000023(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_7f

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$100000011;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    invoke-static {v6}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000024(Leditor/rizal/via/so/editor/MainActivity;)I

    move-result v6

    const/4 v7, 0x1

    add-int/lit8 v6, v6, 0x1

    invoke-static {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->access$S1000024(Leditor/rizal/via/so/editor/MainActivity;I)V

    :goto_40
    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$100000011;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v5}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000023(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_87

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$100000011;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    sget-object v41, Leditor/rizal/via/so/editor/MainActivity$100000011;->short:[S

    const v44, 0x1aa0c0

    const-string v40, "\u06e0\u06e0\u06df"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v44, v44, v40

    const v42, 0x1abe5e

    const-string v40, "\u06e5\u06e6\u06df"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v42, v42, v40

    const v43, 0xdc2f

    const-string v40, "\u06e1\u06e6"

    invoke-static/range {v40 .. v40}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v40

    xor-int v43, v43, v40

    invoke-static/range {v41 .. v44}, Lcom/google2/common/eventbus/ۤ۠ۥۥ;->ۥۦۨۤ([SIII)Ljava/lang/String;

    move-result-object v41

    move-object/from16 v6, v41

    invoke-virtual {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->st(Ljava/lang/String;)V

    :goto_7c
    const/4 v5, 0x1

    move v0, v5

    :goto_7e
    return v0

    :cond_7f
    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$100000011;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    const/4 v6, 0x0

    invoke-static {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->access$S1000024(Leditor/rizal/via/so/editor/MainActivity;I)V

    goto :goto_40

    :cond_87
    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$100000011;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$100000011;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v6}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000023(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/List;

    move-result-object v6

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity$100000011;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v7}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000024(Leditor/rizal/via/so/editor/MainActivity;)I

    move-result v7

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v5, v6}, Leditor/rizal/via/so/editor/MainActivity;->access$1000044(Leditor/rizal/via/so/editor/MainActivity;I)V

    goto :goto_7c

    :cond_a8
    const/4 v5, 0x0

    move v0, v5

    goto :goto_7e
.end method
