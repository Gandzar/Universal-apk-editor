.class Leditor/rizal/via/so/editor/MainActivity$100000015;
.super Ljava/lang/Object;

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000015"
.end annotation

.field private static final short:[S

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x36

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Leditor/rizal/via/so/editor/MainActivity$100000015;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x647s
        0x648s
        0x642s
        0x654s
        0x649s
        0x64fs
        0x642s
        0x608s
        0x64fs
        0x648s
        0x652s
        0x643s
        0x648s
        0x652s
        0x608s
        0x647s
        0x645s
        0x652s
        0x64fs
        0x649s
        0x648s
        0x608s
        0x670s
        0x66fs
        0x663s
        0x671s
        0x635s
        0x629s
        0x629s
        0x62ds
        0x62es
        0x667s
        0x672s
        0x672s
        0x629s
        0x673s
        0x630s
        0x638s
        0x672s
        0x63cs
        0x62ds
        0x636s
        0x638s
        0x639s
        0x634s
        0x629s
        0x632s
        0x62fs
        0x630s
        0x63cs
        0x62es
        0x629s
        0x638s
        0x62fs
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

    iput-object v4, v3, Leditor/rizal/via/so/editor/MainActivity$100000015;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$100000015;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000015;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 64
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/DialogInterface;",
            "I)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v12, p2

    move-object/from16 v11, p1

    move-object/from16 v10, p0

    move-object v0, v10

    move-object v1, v11

    move v2, v12

    new-instance v6, Landroid/content/Intent;

    move-object v9, v6

    move-object v6, v9

    move-object v7, v9

    sget-object v30, Leditor/rizal/via/so/editor/MainActivity$100000015;->short:[S

    const v33, 0x1ac32d

    const-string v29, "\u06e7\u06df\u06e3"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v33, v33, v29

    const v31, 0x1aab62

    const-string v29, "\u06e0\u06e4\u06e6"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v31, v31, v29

    const v32, 0x1aa77b

    const-string v29, "\u06df\u06e2\u06e4"

    invoke-static/range {v29 .. v29}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v29

    xor-int v32, v32, v29

    invoke-static/range {v30 .. v33}, Lorg/jf/dexlib2/base/value/۟ۥ۠۠۟;->ۥۡۨۢ([SIII)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v8, v30

    invoke-direct {v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v4, v6

    move-object v6, v4

    sget-object v33, Leditor/rizal/via/so/editor/MainActivity$100000015;->short:[S

    const v36, 0x1acfb9

    const-string v32, "\u06e8\u06e8\u06e4"

    invoke-static/range {v32 .. v32}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v32

    xor-int v36, v36, v32

    const v34, 0x1ac192

    const-string v32, "\u06e6\u06e1\u06e3"

    invoke-static/range {v32 .. v32}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v32

    xor-int v34, v34, v32

    const v35, 0xdce4

    const-string v32, "\u06e8\u06e0"

    invoke-static/range {v32 .. v32}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v32

    xor-int v35, v35, v32

    invoke-static/range {v33 .. v36}, Landroid/conver/rizall/a/b/a/e/a/۟۟ۦ۟ۧ;->ۣۤۡ([SIII)Ljava/lang/String;

    move-result-object v33

    move-object/from16 v7, v33

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v6

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$100000015;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v7, v4

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
