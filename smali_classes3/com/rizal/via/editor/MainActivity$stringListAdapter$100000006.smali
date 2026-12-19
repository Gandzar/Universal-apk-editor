.class Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000006;
.super Ljava/lang/Object;

.implements Landroid/view/View$OnTouchListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity$stringListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000006"
.end annotation

.field private static final short:[S

.field private final this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0xc

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000006;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0xbf1s
        0xbd3s
        0xbdcs
        0xbeds
        0xbdcs
        0xbdds
        0xbc6s
        0xbeds
        0xbd7s
        0xbd6s
        0xbdbs
        0xbc6s
    .end array-data
.end method

.method constructor <init>(Lcom/rizal/via/editor/MainActivity$stringListAdapter;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000006;)Lcom/rizal/via/editor/MainActivity$stringListAdapter;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    move-object v0, v3

    return-object v0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 61
    .annotation runtime Landroid/annotation/SuppressLint;
        value = "ClickableViewAccessibility"
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v9, p2

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v1, v8

    move-object v2, v9

    move-object v4, v2

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_49

    move-object v4, v0

    iget-object v4, v4, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000006;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    invoke-static {v4}, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->access$0(Lcom/rizal/via/editor/MainActivity$stringListAdapter;)Lcom/rizal/via/editor/MainActivity;

    move-result-object v4

    sget-object v20, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000006;->short:[S

    const v23, 0x1abd56

    const-string v19, "\u06e3\u06e6\u06e7"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v23, v23, v19

    const v21, 0x1aaba2

    const-string v19, "\u06e0\u06e6\u06e8"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v21, v21, v19

    const v22, 0x1abe4c

    const-string v19, "\u06e5\u06e5\u06e0"

    invoke-static/range {v19 .. v19}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v19

    xor-int v22, v22, v19

    invoke-static/range {v20 .. v23}, Lcom/google/common/base/۟ۤۥ۟۟;->ۧۧۨ۠([SIII)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v5, v20

    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    :cond_49
    const/4 v4, 0x0

    move v0, v4

    return v0
.end method
