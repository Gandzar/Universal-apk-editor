.class Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;
.super Ljava/lang/Object;

.implements Landroid/view/View$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000006"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000004;,
        Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;
    }
.end annotation

.field private static final short:[S

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

.field private final val$txtOriginalView:Landroid/widget/TextView;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x16

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x68cs
        0x6a0s
        0x6bfs
        0x6b6s
        0x6efs
        0x6bbs
        0x6aas
        0x6b7s
        0x6bbs
        0x7cas
        0x7ebs
        0x7eds
        0x7e1s
        0x7eas
        0x7ebs
        0x7aes
        0x7ecs
        0x7efs
        0x7fds
        0x7ebs
        0x7b8s
        0x7bas
    .end array-data
.end method

.method constructor <init>(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;Landroid/widget/TextView;)V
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

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->val$txtOriginalView:Landroid/widget/TextView;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;)Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    move-object v0, v3

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 66
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v14, p1

    move-object/from16 v13, p0

    move-object v0, v13

    move-object v1, v14

    new-instance v7, Landroid/widget/PopupMenu;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    move-object v9, v0

    iget-object v9, v9, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    invoke-static {v9}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->access$L1000008(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;)Landroid/content/Context;

    move-result-object v9

    move-object v10, v1

    invoke-direct {v8, v9, v10}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    move-object v3, v7

    move-object v7, v3

    invoke-virtual {v7}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v7

    const/4 v8, 0x0

    const/16 v9, 0x3f2

    const/4 v10, 0x0

    sget-object v39, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->short:[S

    const v42, 0x1aa192

    const-string v38, "\u06df\u06e2\u06e0"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v42, v42, v38

    const v40, 0x1ab284

    const-string v38, "\u06e2\u06e1\u06e3"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v40, v40, v38

    const v41, 0x1aaf2b

    const-string v38, "\u06e1\u06e4\u06e5"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v41, v41, v38

    invoke-static/range {v39 .. v42}, Lnet/lingala/zip4j/zip/۟ۥۨۢۢ;->ۣۤۥ۟([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v11, v39

    invoke-interface {v7, v8, v9, v10, v11}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v7

    move-object v4, v7

    move-object v7, v4

    new-instance v8, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000004;

    move-object v12, v8

    move-object v8, v12

    move-object v9, v12

    move-object v10, v0

    move-object v11, v0

    iget-object v11, v11, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->val$txtOriginalView:Landroid/widget/TextView;

    invoke-direct {v9, v10, v11}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000004;-><init>(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;Landroid/widget/TextView;)V

    invoke-interface {v7, v8}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    move-result-object v7

    move-object v7, v3

    invoke-virtual {v7}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v7

    const/4 v8, 0x0

    const/16 v9, 0x3f3

    const/4 v10, 0x0

    sget-object v25, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->short:[S

    const v28, 0x1ab148

    const-string v24, "\u06e3\u06e5\u06e8"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v28, v28, v24

    const v26, 0x1ab9ef

    const-string v24, "\u06e4\u06e0\u06e2"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v26, v26, v24

    const v27, 0x1aaf09

    const-string v24, "\u06e1\u06e3\u06e6"

    invoke-static/range {v24 .. v24}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v24

    xor-int v27, v27, v24

    invoke-static/range {v25 .. v28}, Lcom/android/apksig/internal/apk/v2/ۦ۟ۢ۟;->ۥۦۤۤ([SIII)Ljava/lang/String;

    move-result-object v25

    move-object/from16 v11, v25

    invoke-interface {v7, v8, v9, v10, v11}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v7

    move-object v5, v7

    move-object v7, v5

    new-instance v8, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;

    move-object v12, v8

    move-object v8, v12

    move-object v9, v12

    move-object v10, v0

    move-object v11, v0

    iget-object v11, v11, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->val$txtOriginalView:Landroid/widget/TextView;

    invoke-direct {v9, v10, v11}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;-><init>(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;Landroid/widget/TextView;)V

    invoke-interface {v7, v8}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    move-result-object v7

    move-object v7, v3

    invoke-virtual {v7}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method
