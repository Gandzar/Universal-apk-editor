.class Lcom/rizal/via/editor/MainActivity$MyObj;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "MyObj"
.end annotation

.field public static final CONFIG:Ljava/lang/String;

.field public static final NAME:Ljava/lang/String;

.field public static final TYPE:Ljava/lang/String;

.field public static final VALUE:Ljava/lang/String;

.field private static final short:[S

.field private final this$0:Lcom/rizal/via/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x13

    new-array v0, v0, [S

    fill-array-data v0, :array_b8

    sput-object v0, Lcom/rizal/via/editor/MainActivity$MyObj;->short:[S

    sget-object v8, Lcom/rizal/via/editor/MainActivity$MyObj;->short:[S

    const v11, 0x1aac44

    const-string v7, "\u06e0\u06e4\u06e2"

    invoke-static {v7}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v7

    xor-int v11, v11, v7

    const v9, 0x1ab35c

    const-string v7, "\u06e2\u06e8\u06e2"

    invoke-static {v7}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v7

    xor-int v9, v9, v7

    const v10, 0x1ac54b

    const-string v7, "\u06e7\u06e1\u06e7"

    invoke-static {v7}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v7

    xor-int v10, v10, v7

    invoke-static/range {v8 .. v11}, Lcom/android/multidex/ۥۣۡۧ;->۟ۤ۠ۧۡ([SIII)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v0, v8

    sput-object v0, Lcom/rizal/via/editor/MainActivity$MyObj;->CONFIG:Ljava/lang/String;

    sget-object v7, Lcom/rizal/via/editor/MainActivity$MyObj;->short:[S

    const v10, 0x1abb0c

    const-string v6, "\u06e2\u06e6\u06e1"

    invoke-static {v6}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v6

    xor-int v10, v10, v6

    const v8, 0x1ab6a1

    const-string v6, "\u06e3\u06e4\u06e8"

    invoke-static {v6}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v6

    xor-int v8, v8, v6

    const v9, 0x1ab681

    const-string v6, "\u06e3\u06e3\u06e5"

    invoke-static {v6}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v6

    xor-int v9, v9, v6

    invoke-static/range {v7 .. v10}, Lorg/jf/baksmali/Adaptors/ۣۦۥۡ;->ۦ۟۟۠([SIII)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, v7

    sput-object v0, Lcom/rizal/via/editor/MainActivity$MyObj;->NAME:Ljava/lang/String;

    sget-object v13, Lcom/rizal/via/editor/MainActivity$MyObj;->short:[S

    const v16, 0x1aa827

    const-string v12, "\u06e1\u06e3\u06e2"

    invoke-static {v12}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v12

    xor-int v16, v16, v12

    const v14, 0x1ac1ec

    const-string v12, "\u06e6\u06e4\u06e4"

    invoke-static {v12}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v12

    xor-int v14, v14, v12

    const v15, 0xdcc4

    const-string v12, "\u06e6\u06e6"

    invoke-static {v12}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v12

    xor-int v15, v15, v12

    invoke-static/range {v13 .. v16}, Landroid/support/v7/view/ۧۧ۟ۧ;->۠ۨۥۡ([SIII)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v0, v13

    sput-object v0, Lcom/rizal/via/editor/MainActivity$MyObj;->TYPE:Ljava/lang/String;

    sget-object v8, Lcom/rizal/via/editor/MainActivity$MyObj;->short:[S

    const v11, 0x1ac799

    const-string v7, "\u06e7\u06e6\u06e7"

    invoke-static {v7}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v7

    xor-int v11, v11, v7

    const v9, 0x1ac8c3

    const-string v7, "\u06e8\u06df\u06e4"

    invoke-static {v7}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v7

    xor-int v9, v9, v7

    const v10, 0x1ac1e6

    const-string v7, "\u06e6\u06e4\u06e1"

    invoke-static {v7}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v7

    xor-int v10, v10, v7

    invoke-static/range {v8 .. v11}, Ljadx/core/dex/attributes/۟ۤۦ۠ۦ;->ۡۨۡۥ([SIII)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v0, v8

    sput-object v0, Lcom/rizal/via/editor/MainActivity$MyObj;->VALUE:Ljava/lang/String;

    return-void

    nop

    :array_b8
    .array-data 2
        0x779s
        0x775s
        0x774s
        0x77cs
        0x773s
        0x77ds
        0x87fs
        0x870s
        0x87cs
        0x874s
        0x753s
        0x75es
        0x757s
        0x742s
        0x207s
        0x210s
        0x21ds
        0x204s
        0x214s
    .end array-data
.end method

.method public constructor <init>(Lcom/rizal/via/editor/MainActivity;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/rizal/via/editor/MainActivity$MyObj;->this$0:Lcom/rizal/via/editor/MainActivity;

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$MyObj;)Lcom/rizal/via/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$MyObj;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method
