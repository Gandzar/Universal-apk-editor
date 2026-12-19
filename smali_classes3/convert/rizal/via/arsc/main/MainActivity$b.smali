.class Lconvert/rizal/via/arsc/main/MainActivity$b;
.super Landroid/permissions/rizalvia/a;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lconvert/rizal/via/arsc/main/MainActivity;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.field private static final short:[S

.field final synthetic a:Lconvert/rizal/via/arsc/main/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x5e

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lconvert/rizal/via/arsc/main/MainActivity$b;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x9d7s
        0x9e2s
        0x9f5s
        0x9eas
        0x9ees
        0x9f4s
        0x9f4s
        0x9ees
        0x9e8s
        0x9e9s
        0x9a7s
        0x9c0s
        0x9f5s
        0x9e6s
        0x9e9s
        0x9f3s
        0x9e2s
        0x9e3s
        0x9abs
        0x9a7s
        0x9c9s
        0x9e8s
        0x9f0s
        0x9a7s
        0x9fes
        0x9e8s
        0x9f2s
        0x9a7s
        0x9e4s
        0x9e6s
        0x9e9s
        0x9a7s
        0x9f2s
        0x9f4s
        0x9e2s
        0x9a7s
        0x9ebs
        0x9e8s
        0x9e4s
        0x9e6s
        0x9ebs
        0x9a7s
        0x9e3s
        0x9f5s
        0x9ees
        0x9f1s
        0x9e2s
        0x9a9s
        0x377s
        0x342s
        0x355s
        0x34as
        0x34es
        0x354s
        0x354s
        0x34es
        0x348s
        0x349s
        0x307s
        0x363s
        0x342s
        0x349s
        0x34es
        0x342s
        0x343s
        0x30bs
        0x307s
        0x37es
        0x348s
        0x352s
        0x307s
        0x344s
        0x346s
        0x349s
        0x349s
        0x348s
        0x353s
        0x307s
        0x352s
        0x354s
        0x342s
        0x307s
        0x34bs
        0x348s
        0x344s
        0x346s
        0x34bs
        0x307s
        0x343s
        0x355s
        0x34es
        0x351s
        0x342s
        0x309s
    .end array-data
.end method

.method constructor <init>(Lconvert/rizal/via/arsc/main/MainActivity;)V
    .registers 53

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    iput-object v1, v0, Lconvert/rizal/via/arsc/main/MainActivity$b;->a:Lconvert/rizal/via/arsc/main/MainActivity;

    invoke-direct {v0}, Landroid/permissions/rizalvia/a;-><init>()V

    return-void
.end method

.method public a()V
    .registers 55

    move-object/from16 v3, p0

    iget-object v0, v3, Lconvert/rizal/via/arsc/main/MainActivity$b;->a:Lconvert/rizal/via/arsc/main/MainActivity;

    sget-object v32, Lconvert/rizal/via/arsc/main/MainActivity$b;->short:[S

    const v35, 0x1ac8ef

    const-string v31, "\u06e6\u06e0\u06e2"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v35, v35, v31

    const v33, 0x1ac21f

    const-string v31, "\u06e6\u06e6\u06df"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v33, v33, v31

    const v34, 0x1aa774

    const-string v31, "\u06df\u06e1\u06e6"

    invoke-static/range {v31 .. v31}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v31

    xor-int v34, v34, v31

    invoke-static/range {v32 .. v35}, Landroid/support/coreutils/ۤۨۥۧ;->ۢۦۦۨ([SIII)Ljava/lang/String;

    move-result-object v32

    move-object/from16 v1, v32

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public b(Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 55
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v3, p2

    move-object/from16 v2, p1

    move-object/from16 v1, p0

    iget-object v2, v1, Lconvert/rizal/via/arsc/main/MainActivity$b;->a:Lconvert/rizal/via/arsc/main/MainActivity;

    sget-object v29, Lconvert/rizal/via/arsc/main/MainActivity$b;->short:[S

    const v32, 0x1aa4a5

    const-string v28, "\u06df\u06e3\u06e6"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v32, v32, v28

    const v30, 0x1abe4d

    const-string v28, "\u06e5\u06e7\u06df"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v30, v30, v28

    const v31, 0x1ab6f3

    const-string v28, "\u06e3\u06e6\u06e0"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v31, v31, v28

    invoke-static/range {v29 .. v32}, Landroid/ۥۡ۠ۢ;->۟ۥۧۡ([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v3, v29

    const/4 v0, 0x0

    invoke-static {v2, v3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    return-void
.end method
