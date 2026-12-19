.class Leditor/rizal/via/so/editor/MainActivity$100000017;
.super Ljava/lang/Object;

.implements Ljava/lang/Runnable;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000017"
.end annotation

.field private static final short:[S

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0xc

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Leditor/rizal/via/so/editor/MainActivity$100000017;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0xb9cs
        0xb9bs
        0xb85s
        0xb80s
        0xb81s
        0xbaas
        0xb98s
        0xb90s
        0xb81s
        0xb9ds
        0xb9as
        0xb91s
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

    iput-object v4, v3, Leditor/rizal/via/so/editor/MainActivity$100000017;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$100000017;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000017;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public run()V
    .registers 59
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v4, v0

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity$100000017;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v4}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000022(Leditor/rizal/via/so/editor/MainActivity;)Landroid/widget/EditText;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/EditText;->requestFocus()Z

    move-result v4

    move-object v4, v0

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity$100000017;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    sget-object v22, Leditor/rizal/via/so/editor/MainActivity$100000017;->short:[S

    const v25, 0x1ac215

    const-string v21, "\u06e8\u06e8\u06e0"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v25, v25, v21

    const v23, 0x1abd89

    const-string v21, "\u06e5\u06df\u06e3"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v23, v23, v21

    const v24, 0x1ac941

    const-string v21, "\u06e8\u06e3\u06e8"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v24, v24, v21

    invoke-static/range {v22 .. v25}, Lnet/lingala/zip4j/exception/ۡۨۡۢ;->ۣۣۣۢ([SIII)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v5, v22

    invoke-virtual {v4, v5}, Leditor/rizal/via/so/editor/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/inputmethod/InputMethodManager;

    move-object v2, v4

    move-object v4, v2

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$100000017;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v5}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000022(Leditor/rizal/via/so/editor/MainActivity;)Landroid/widget/EditText;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    move-result v4

    move-object v4, v0

    iget-object v4, v4, Leditor/rizal/via/so/editor/MainActivity$100000017;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v4}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000022(Leditor/rizal/via/so/editor/MainActivity;)Landroid/widget/EditText;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/EditText;->selectAll()V

    return-void
.end method
