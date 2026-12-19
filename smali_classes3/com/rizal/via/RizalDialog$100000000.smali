.class Lcom/rizal/via/RizalDialog$100000000;
.super Ljava/lang/Object;

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/RizalDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000000"
.end annotation

.field private static final short:[S

.field private final val$c:Landroid/content/Context;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x55

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/RizalDialog$100000000;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0xc3es
        0xc31s
        0xc3bs
        0xc2ds
        0xc30s
        0xc36s
        0xc3bs
        0xc71s
        0xc36s
        0xc31s
        0xc2bs
        0xc3as
        0xc31s
        0xc2bs
        0xc71s
        0xc3es
        0xc3cs
        0xc2bs
        0xc36s
        0xc30s
        0xc31s
        0xc71s
        0xc09s
        0xc16s
        0xc1as
        0xc08s
        0xac7s
        0xac8s
        0xac2s
        0xad4s
        0xac9s
        0xacfs
        0xac2s
        0xa88s
        0xacfs
        0xac8s
        0xad2s
        0xac3s
        0xac8s
        0xad2s
        0xa88s
        0xac5s
        0xac7s
        0xad2s
        0xac3s
        0xac1s
        0xac9s
        0xad4s
        0xadfs
        0xa88s
        0xae4s
        0xaf4s
        0xae9s
        0xaf1s
        0xaf5s
        0xae7s
        0xae4s
        0xaeas
        0xae3s
        0x883s
        0x89fs
        0x89fs
        0x89bs
        0x898s
        0x8d1s
        0x8c4s
        0x8c4s
        0x89fs
        0x8c5s
        0x886s
        0x88es
        0x8c4s
        0x88as
        0x89bs
        0x880s
        0x88es
        0x88fs
        0x882s
        0x89fs
        0x884s
        0x899s
        0x89bs
        0x887s
        0x89es
        0x898s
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

    iput-object v4, v3, Lcom/rizal/via/RizalDialog$100000000;->val$c:Landroid/content/Context;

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

    sget-object v45, Lcom/rizal/via/RizalDialog$100000000;->short:[S

    const v48, 0x1aabbf

    const-string v44, "\u06df\u06e6\u06e7"

    invoke-static/range {v44 .. v44}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v44

    xor-int v48, v48, v44

    const v46, 0x1aba68

    const-string v44, "\u06e4\u06e4\u06e8"

    invoke-static/range {v44 .. v44}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v44

    xor-int v46, v46, v44

    const v47, 0xdcc2

    const-string v44, "\u06e7\u06df"

    invoke-static/range {v44 .. v44}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v44

    xor-int v47, v47, v44

    invoke-static/range {v45 .. v48}, Lcom/gmail/heagoo/apkeditor/ac/۟ۤۨۥۤ;->۟ۤۧۢۧ([SIII)Ljava/lang/String;

    move-result-object v45

    move-object/from16 v7, v45

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    move-object v6, v4

    sget-object v39, Lcom/rizal/via/RizalDialog$100000000;->short:[S

    const v42, 0x1ab4c6

    const-string v38, "\u06e5\u06e6\u06e1"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v42, v42, v38

    const v40, 0x1abe9c

    const-string v38, "\u06e5\u06e7\u06e8"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v40, v40, v38

    const v41, 0x1ab645

    const-string v38, "\u06e3\u06e2\u06e3"

    invoke-static/range {v38 .. v38}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v38

    xor-int v41, v41, v38

    invoke-static/range {v39 .. v42}, Ljadx/core/utils/files/ۨۢۨۡ;->ۣۣۨۢ([SIII)Ljava/lang/String;

    move-result-object v39

    move-object/from16 v7, v39

    invoke-virtual {v6, v7}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    move-object v6, v4

    sget-object v35, Lcom/rizal/via/RizalDialog$100000000;->short:[S

    const v38, 0x1abe54

    const-string v34, "\u06e3\u06e5\u06e1"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v38, v38, v34

    const v36, 0x1abe3d

    const-string v34, "\u06e5\u06e3\u06e4"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v36, v36, v34

    const v37, 0xdc79

    const-string v34, "\u06e3\u06e6"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v37, v37, v34

    invoke-static/range {v35 .. v38}, Lcom/google2/common/cache/۟ۢۧۢۧ;->۟ۢۧۧۤ([SIII)Ljava/lang/String;

    move-result-object v35

    move-object/from16 v7, v35

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v6

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/RizalDialog$100000000;->val$c:Landroid/content/Context;

    move-object v7, v4

    invoke-virtual {v6, v7}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
