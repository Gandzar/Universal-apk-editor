.class Leditor/rizal/via/so/editor/MainActivity$100000018;
.super Ljava/lang/Object;

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000018"
.end annotation

.field private static final short:[S

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.field private final val$et:Landroid/widget/EditText;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0xa

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Leditor/rizal/via/so/editor/MainActivity$100000018;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x80cs
        0x83bs
        0x83bs
        0x826s
        0x83bs
        0x9aes
        0x999s
        0x999s
        0x984s
        0x999s
    .end array-data
.end method

.method constructor <init>(Leditor/rizal/via/so/editor/MainActivity;Landroid/widget/EditText;)V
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

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$100000018;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$100000018;->val$et:Landroid/widget/EditText;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$100000018;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000018;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 63
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/DialogInterface;",
            "I)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v11, p2

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    move-object v0, v9

    move-object v1, v10

    move v2, v11

    move-object v6, v0

    :try_start_a
    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$100000018;->val$et:Landroid/widget/EditText;

    invoke-virtual {v6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-interface {v6}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    move v4, v6

    move v6, v4

    const/4 v7, 0x0

    if-le v6, v7, :cond_39

    move v6, v4

    move-object v7, v0

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity$100000018;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v7, v7, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-gt v6, v7, :cond_39

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$100000018;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move v7, v4

    const/4 v8, 0x1

    add-int/lit8 v7, v7, -0x1

    const/4 v8, 0x0

    invoke-static {v6, v7, v8}, Leditor/rizal/via/so/editor/MainActivity;->access$1000046(Leditor/rizal/via/so/editor/MainActivity;IZ)V

    :goto_38
    return-void

    :cond_39
    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$100000018;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    sget-object v29, Leditor/rizal/via/so/editor/MainActivity$100000018;->short:[S

    const v32, 0x1aa375

    const-string v28, "\u06e0\u06e3\u06df"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v32, v32, v28

    const v30, 0x1aba7f

    const-string v28, "\u06e4\u06e5\u06e0"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v30, v30, v28

    const v31, 0x1aaf1a

    const-string v28, "\u06e1\u06e4\u06e2"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v31, v31, v28

    invoke-static/range {v29 .. v32}, Lnet/margaritov/preference/colorpicker/۟ۡۦۣ;->ۣۤۨۧ([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v7, v29

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->st(Ljava/lang/String;)V
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_68} :catch_69

    goto :goto_38

    :catch_69
    move-exception v6

    move-object v4, v6

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$100000018;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    sget-object v29, Leditor/rizal/via/so/editor/MainActivity$100000018;->short:[S

    const v32, 0x1abf17

    const-string v28, "\u06e3\u06e7\u06e0"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v32, v32, v28

    const v30, 0x1aaf87

    const-string v28, "\u06e1\u06e7\u06e8"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v30, v30, v28

    const v31, 0x1ab247

    const-string v28, "\u06e2\u06df\u06df"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v31, v31, v28

    invoke-static/range {v29 .. v32}, Lcom/android/dx/command/dexer/۟۟ۡۤۧ;->ۨ۟ۨۤ([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v7, v29

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->st(Ljava/lang/String;)V

    goto :goto_38
.end method
