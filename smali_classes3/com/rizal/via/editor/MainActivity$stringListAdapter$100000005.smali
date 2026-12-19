.class Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000005;
.super Ljava/lang/Object;

.implements Landroid/view/View$OnTouchListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity$stringListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000005"
.end annotation

.field private static final short:[S

.field private final this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0xc

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000005;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x779s
        0x75bs
        0x754s
        0x765s
        0x754s
        0x755s
        0x74es
        0x765s
        0x75fs
        0x75es
        0x753s
        0x74es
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

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000005;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000005;)Lcom/rizal/via/editor/MainActivity$stringListAdapter;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000005;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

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

    iget-object v4, v4, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000005;->this$0:Lcom/rizal/via/editor/MainActivity$stringListAdapter;

    invoke-static {v4}, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->access$0(Lcom/rizal/via/editor/MainActivity$stringListAdapter;)Lcom/rizal/via/editor/MainActivity;

    move-result-object v4

    sget-object v46, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000005;->short:[S

    const v49, 0x1aa998

    const-string v45, "\u06e1\u06e0\u06e1"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v49, v49, v45

    const v47, 0x1abe9e

    const-string v45, "\u06e5\u06e8\u06e1"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v47, v47, v45

    const v48, 0x1aa792

    const-string v45, "\u06df\u06e4\u06e3"

    invoke-static/range {v45 .. v45}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v45

    xor-int v48, v48, v45

    invoke-static/range {v46 .. v49}, Lorg/apache/commons/io/comparator/ۨۡۦۤ;->ۣ۟ۢۨۡ([SIII)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v5, v46

    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    :cond_49
    const/4 v4, 0x0

    move v0, v4

    return v0
.end method
