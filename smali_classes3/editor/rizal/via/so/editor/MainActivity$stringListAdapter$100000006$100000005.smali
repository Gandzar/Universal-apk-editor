.class Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;
.super Ljava/lang/Object;

.implements Landroid/view/MenuItem$OnMenuItemClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000005"
.end annotation

.field private static final short:[S

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;

.field private final val$txtOriginalView:Landroid/widget/TextView;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x14

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x613s
        0x632s
        0x634s
        0x638s
        0x633s
        0x632s
        0x677s
        0x635s
        0x636s
        0x624s
        0x632s
        0x661s
        0x663s
        0xc49s
        0xc6ds
        0x1ees
        0x1d9s
        0x1d9s
        0x1c4s
        0x1d9s
    .end array-data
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

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;->val$txtOriginalView:Landroid/widget/TextView;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;)Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;

    move-object v0, v3

    return-object v0
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 63
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    move-object v0, v10

    move-object v1, v11

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;->val$txtOriginalView:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Leditor/rizal/via/so/editor/MainActivity;->base64decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v3, v6

    move-object v6, v3

    if-eqz v6, :cond_b1

    new-instance v6, Landroid/widget/EditText;

    move-object v9, v6

    move-object v6, v9

    move-object v7, v9

    move-object v8, v0

    iget-object v8, v8, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;

    invoke-static {v8}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;)Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    move-result-object v8

    invoke-static {v8}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->access$L1000008(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;)Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    move-object v4, v6

    move-object v6, v4

    move-object v7, v3

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    new-instance v6, Landroid/app/AlertDialog$Builder;

    move-object v9, v6

    move-object v6, v9

    move-object v7, v9

    move-object v8, v0

    iget-object v8, v8, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;

    invoke-static {v8}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;)Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    move-result-object v8

    invoke-static {v8}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->access$L1000008(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;)Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    move-object v7, v4

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    sget-object v38, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;->short:[S

    const v41, 0x1ab033

    const-string v37, "\u06e3\u06e2\u06e3"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v41, v41, v37

    const v39, 0x1ab31b

    const-string v37, "\u06e2\u06e6\u06df"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v39, v39, v37

    const v40, 0x1aab2b

    const-string v37, "\u06e0\u06e2\u06e8"

    invoke-static/range {v37 .. v37}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v37

    xor-int v40, v40, v37

    invoke-static/range {v38 .. v41}, Lorg/c/a/c/ۥۥ۠ۨ;->ۣۤۦۡ([SIII)Ljava/lang/String;

    move-result-object v38

    move-object/from16 v7, v38

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    sget-object v45, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;->short:[S

    const v48, 0x1ac9a3

    const-string v44, "\u06e7\u06e4\u06e2"

    invoke-static/range {v44 .. v44}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v44

    xor-int v48, v48, v44

    const v46, 0x1ac945

    const-string v44, "\u06e8\u06e3\u06e3"

    invoke-static/range {v44 .. v44}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v44

    xor-int v46, v46, v44

    const v47, 0x1ab286

    const-string v44, "\u06e2\u06e1\u06e3"

    invoke-static/range {v44 .. v44}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v44

    xor-int v47, v47, v44

    invoke-static/range {v45 .. v48}, Lcom/gmail/heagoo/b/۟ۢۡ۠ۡ;->۠ۧۧۨ([SIII)Ljava/lang/String;

    move-result-object v45

    move-object/from16 v7, v45

    const/4 v8, 0x0

    check-cast v8, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/AlertDialog;->show()V

    :goto_ae
    const/4 v6, 0x1

    move v0, v6

    return v0

    :cond_b1
    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;

    invoke-static {v6}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;->access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;)Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    move-result-object v6

    invoke-static {v6}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;)Leditor/rizal/via/so/editor/MainActivity;

    move-result-object v6

    sget-object v28, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006$100000005;->short:[S

    const v31, 0x1abf94

    const-string v27, "\u06e5\u06e5\u06df"

    invoke-static/range {v27 .. v27}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v27

    xor-int v31, v31, v27

    const v29, 0x1ab606

    const-string v27, "\u06e3\u06df\u06e5"

    invoke-static/range {v27 .. v27}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v27

    xor-int v29, v29, v27

    const v30, 0x1abe66

    const-string v27, "\u06e5\u06e6\u06e4"

    invoke-static/range {v27 .. v27}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v27

    xor-int v30, v30, v27

    invoke-static/range {v28 .. v31}, Lcom/google2/common/eventbus/ۢۥ۠ۨ;->ۦ۠ۨۥ([SIII)Ljava/lang/String;

    move-result-object v28

    move-object/from16 v7, v28

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->st(Ljava/lang/String;)V

    goto :goto_ae
.end method
