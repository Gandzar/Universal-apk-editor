.class Lcom/rizal/via/MainActivity$100000001;
.super Ljava/lang/Object;

.implements Ljava/lang/Runnable;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000001"
.end annotation

.field private static final short:[S

.field private final this$0:Lcom/rizal/via/MainActivity;

.field private final val$context:Landroid/content/Context;

.field private final val$message:Ljava/lang/String;

.field private final val$title:Ljava/lang/String;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x5

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/MainActivity$100000001;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x516s
        0x539s
        0x53as
        0x526s
        0x530s
    .end array-data
.end method

.method constructor <init>(Lcom/rizal/via/MainActivity;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 64

    move-object/from16 v12, p4

    move-object/from16 v11, p3

    move-object/from16 v10, p2

    move-object/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move-object v1, v9

    move-object v2, v10

    move-object v3, v11

    move-object v4, v12

    move-object v6, v0

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    move-object v6, v0

    move-object v7, v1

    iput-object v7, v6, Lcom/rizal/via/MainActivity$100000001;->this$0:Lcom/rizal/via/MainActivity;

    move-object v6, v0

    move-object v7, v2

    iput-object v7, v6, Lcom/rizal/via/MainActivity$100000001;->val$context:Landroid/content/Context;

    move-object v6, v0

    move-object v7, v3

    iput-object v7, v6, Lcom/rizal/via/MainActivity$100000001;->val$title:Ljava/lang/String;

    move-object v6, v0

    move-object v7, v4

    iput-object v7, v6, Lcom/rizal/via/MainActivity$100000001;->val$message:Ljava/lang/String;

    return-void
.end method

.method static access$0(Lcom/rizal/via/MainActivity$100000001;)Lcom/rizal/via/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/MainActivity$100000001;->this$0:Lcom/rizal/via/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public run()V
    .registers 60
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v8, p0

    move-object v0, v8

    new-instance v4, Landroid/app/AlertDialog$Builder;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    move-object v6, v0

    iget-object v6, v6, Lcom/rizal/via/MainActivity$100000001;->val$context:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    move-object v2, v4

    move-object v4, v2

    move-object v5, v0

    iget-object v5, v5, Lcom/rizal/via/MainActivity$100000001;->val$title:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    move-object v4, v2

    move-object v5, v0

    iget-object v5, v5, Lcom/rizal/via/MainActivity$100000001;->val$message:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    move-object v4, v2

    sget-object v36, Lcom/rizal/via/MainActivity$100000001;->short:[S

    const v39, 0x1abfea

    const-string v35, "\u06e4\u06e7\u06e2"

    invoke-static/range {v35 .. v35}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v35

    xor-int v39, v39, v35

    const v37, 0x1abe9e

    const-string v35, "\u06e5\u06e8\u06e1"

    invoke-static/range {v35 .. v35}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v35

    xor-int v37, v37, v35

    const v38, 0x1aab67

    const-string v35, "\u06e0\u06e4\u06e6"

    invoke-static/range {v35 .. v35}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v35

    xor-int v38, v38, v35

    invoke-static/range {v36 .. v39}, Ljadx/core/dex/instructions/mods/ۣ۟ۢ۠ۤ;->ۡۥ۠۠([SIII)Ljava/lang/String;

    move-result-object v36

    move-object/from16 v5, v36

    const/4 v6, 0x0

    check-cast v6, Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v4, v5, v6}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    move-object v4, v2

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v4

    return-void
.end method
