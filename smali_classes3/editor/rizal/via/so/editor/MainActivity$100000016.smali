.class Leditor/rizal/via/so/editor/MainActivity$100000016;
.super Ljava/lang/Object;

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000016"
.end annotation

.field private static final short:[S

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x4a

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Leditor/rizal/via/so/editor/MainActivity$100000016;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0xb7cs
        0xb73s
        0xb79s
        0xb6fs
        0xb72s
        0xb74s
        0xb79s
        0xb33s
        0xb74s
        0xb73s
        0xb69s
        0xb78s
        0xb73s
        0xb69s
        0xb33s
        0xb7cs
        0xb7es
        0xb69s
        0xb74s
        0xb72s
        0xb73s
        0xb33s
        0xb4bs
        0xb54s
        0xb58s
        0xb4as
        0xa17s
        0xa0bs
        0xa0bs
        0xa0fs
        0xa0cs
        0xa45s
        0xa50s
        0xa50s
        0xa1cs
        0xa17s
        0xa1es
        0xa0bs
        0xa51s
        0xa08s
        0xa17s
        0xa1es
        0xa0bs
        0xa0cs
        0xa1es
        0xa0fs
        0xa0fs
        0xa51s
        0xa1cs
        0xa10s
        0xa12s
        0xa50s
        0xa33s
        0xa0bs
        0xa30s
        0xa4ds
        0xa37s
        0xa32s
        0xa2bs
        0xa28s
        0xa36s
        0xa46s
        0xa4bs
        0xa4ds
        0xa3cs
        0xa14s
        0xa16s
        0xa07s
        0xa31s
        0xa3cs
        0xa14s
        0xa10s
        0xa47s
        0xa2as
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

    iput-object v4, v3, Leditor/rizal/via/so/editor/MainActivity$100000016;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$100000016;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000016;->this$0:Leditor/rizal/via/so/editor/MainActivity;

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

    sget-object v45, Leditor/rizal/via/so/editor/MainActivity$100000016;->short:[S

    const v48, 0x1aa41d

    const-string v44, "\u06e1\u06e3\u06e2"

    invoke-static/range {v44 .. v44}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v44

    xor-int v48, v48, v44

    const v46, 0x1aa722

    const-string v44, "\u06df\u06e0\u06e3"

    invoke-static/range {v44 .. v44}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v44

    xor-int v46, v46, v44

    const v47, 0x1aa7e5

    const-string v44, "\u06df\u06e7\u06e7"

    invoke-static/range {v44 .. v44}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v44

    xor-int v47, v47, v44

    invoke-static/range {v45 .. v48}, Ljadx/core/dex/attributes/۟ۤۦ۠ۦ;->ۡۨۡۥ([SIII)Ljava/lang/String;

    move-result-object v45

    move-object/from16 v8, v45

    invoke-direct {v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v4, v6

    move-object v6, v4

    sget-object v18, Leditor/rizal/via/so/editor/MainActivity$100000016;->short:[S

    const v21, 0x1aa4a1

    const-string v17, "\u06e1\u06e2\u06df"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v21, v21, v17

    const v19, 0x1ac992

    const-string v17, "\u06e8\u06e5\u06e5"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v19, v19, v17

    const v20, 0x1abdfa

    const-string v17, "\u06e5\u06e1\u06e6"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v20, v20, v17

    invoke-static/range {v18 .. v21}, Lcom/android/dx/dex/cf/۟ۡۥۥۡ;->۟۠ۥ۟ۧ([SIII)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v7, v18

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v6

    move-object v6, v0

    iget-object v6, v6, Leditor/rizal/via/so/editor/MainActivity$100000016;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v7, v4

    invoke-virtual {v6, v7}, Leditor/rizal/via/so/editor/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
