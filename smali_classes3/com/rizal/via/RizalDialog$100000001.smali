.class Lcom/rizal/via/RizalDialog$100000001;
.super Ljava/lang/Object;

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/RizalDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000001"
.end annotation

.field private static final short:[S

.field private final val$c:Landroid/content/Context;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x6b

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/RizalDialog$100000001;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x853s
        0x85cs
        0x856s
        0x840s
        0x85ds
        0x85bs
        0x856s
        0x81cs
        0x85bs
        0x85cs
        0x846s
        0x857s
        0x85cs
        0x846s
        0x81cs
        0x853s
        0x851s
        0x846s
        0x85bs
        0x85ds
        0x85cs
        0x81cs
        0x864s
        0x87bs
        0x877s
        0x865s
        0x201s
        0x20es
        0x204s
        0x212s
        0x20fs
        0x209s
        0x204s
        0x24es
        0x209s
        0x20es
        0x214s
        0x205s
        0x20es
        0x214s
        0x24es
        0x203s
        0x201s
        0x214s
        0x205s
        0x207s
        0x20fs
        0x212s
        0x219s
        0x24es
        0x222s
        0x232s
        0x22fs
        0x237s
        0x233s
        0x221s
        0x222s
        0x22cs
        0x225s
        0x535s
        0x529s
        0x529s
        0x52ds
        0x52es
        0x567s
        0x572s
        0x572s
        0x53es
        0x535s
        0x53cs
        0x529s
        0x573s
        0x52as
        0x535s
        0x53cs
        0x529s
        0x52es
        0x53cs
        0x52ds
        0x52ds
        0x573s
        0x53es
        0x532s
        0x530s
        0x572s
        0x511s
        0x529s
        0x512s
        0x56fs
        0x515s
        0x510s
        0x509s
        0x50as
        0x514s
        0x564s
        0x569s
        0x56fs
        0x51es
        0x536s
        0x534s
        0x525s
        0x513s
        0x51es
        0x536s
        0x532s
        0x565s
        0x508s
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/rizal/via/RizalDialog$100000001;->val$c:Landroid/content/Context;

    return-void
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

    new-instance v6, Landroid/content/Intent;

    move-object v8, v6

    move-object v6, v8

    move-object v7, v8

    invoke-direct {v7}, Landroid/content/Intent;-><init>()V

    move-object v4, v6

    move-object v6, v4

    sget-object v22, Lcom/rizal/via/RizalDialog$100000001;->short:[S

    const v25, 0xd416

    const-string v21, "\u06e1\u06e5"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v25, v25, v21

    const v23, 0x1aaf03

    const-string v21, "\u06e1\u06e3\u06e5"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v23, v23, v21

    const v24, 0x1aaad8

    const-string v21, "\u06e0\u06df\u06e1"

    invoke-static/range {v21 .. v21}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v21

    xor-int v24, v24, v21

    invoke-static/range {v22 .. v25}, Landroid/support/v7/view/ۣ۟ۧۢۦ;->۟ۤۦۤۡ([SIII)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v7, v22

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    move-object v6, v4

    sget-object v30, Lcom/rizal/via/RizalDialog$100000001;->short:[S

    const v33, 0x1ab8e7

    const-string v29, "\u06e4\u06e5\u06e8"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v33, v33, v29

    const v31, 0x1aab39

    const-string v29, "\u06e0\u06e2\u06e5"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v31, v31, v29

    const v32, 0x1abea7

    const-string v29, "\u06e5\u06e7\u06e8"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v32, v32, v29

    invoke-static/range {v30 .. v33}, La/a/b/b/۟ۥۦۤۧ;->ۧۤۥۦ([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v7, v30

    invoke-virtual {v6, v7}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    move-object v6, v4

    sget-object v36, Lcom/rizal/via/RizalDialog$100000001;->short:[S

    const v39, 0x1aa226

    const-string v35, "\u06df\u06e3\u06df"

    invoke-static/range {v35 .. v35}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v35

    xor-int v39, v39, v35

    const v37, 0x1ab318

    const-string v35, "\u06e2\u06e6\u06e7"

    invoke-static/range {v35 .. v35}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v35

    xor-int v37, v37, v35

    const v38, 0x1abe55

    const-string v35, "\u06e5\u06e6\u06e6"

    invoke-static/range {v35 .. v35}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v35

    xor-int v38, v38, v35

    invoke-static/range {v36 .. v39}, Lcom/google2/common/collect/۟ۥۣۢۨ;->ۣ۟ۤۡۥ([SIII)Ljava/lang/String;

    move-result-object v36

    move-object/from16 v7, v36

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v6

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/RizalDialog$100000001;->val$c:Landroid/content/Context;

    move-object v7, v4

    invoke-virtual {v6, v7}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
