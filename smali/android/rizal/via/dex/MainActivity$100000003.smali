.class Landroid/rizal/via/dex/MainActivity$100000003;
.super Ljava/lang/Object;

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/rizal/via/dex/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000003"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/rizal/via/dex/MainActivity$100000003$100000002;
    }
.end annotation

.field private final this$0:Landroid/rizal/via/dex/MainActivity;

.field private final val$path:Ljava/lang/String;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Landroid/rizal/via/dex/MainActivity;Ljava/lang/String;)V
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

    iput-object v5, v4, Landroid/rizal/via/dex/MainActivity$100000003;->this$0:Landroid/rizal/via/dex/MainActivity;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Landroid/rizal/via/dex/MainActivity$100000003;->val$path:Ljava/lang/String;

    return-void
.end method

.method static access$0(Landroid/rizal/via/dex/MainActivity$100000003;)Landroid/rizal/via/dex/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Landroid/rizal/via/dex/MainActivity$100000003;->this$0:Landroid/rizal/via/dex/MainActivity;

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

    move-object v4, v1

    invoke-interface {v4}, Landroid/content/DialogInterface;->dismiss()V

    move v4, v2

    packed-switch v4, :pswitch_data_2a

    :goto_11
    new-instance v4, Landroid/rizal/via/dex/MainActivity$100000003$100000002;

    move-object v8, v4

    move-object v4, v8

    move-object v5, v8

    move-object v6, v0

    move-object v7, v0

    iget-object v7, v7, Landroid/rizal/via/dex/MainActivity$100000003;->val$path:Ljava/lang/String;

    invoke-direct {v5, v6, v7}, Landroid/rizal/via/dex/MainActivity$100000003$100000002;-><init>(Landroid/rizal/via/dex/MainActivity$100000003;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/rizal/via/dex/MainActivity$100000003$100000002;->start()V

    return-void

    :pswitch_21
    const/4 v4, 0x1

    sput-boolean v4, Landroid/rizal/via/dex/shell/ApkEncryption;->singleDEX:Z

    goto :goto_11

    :pswitch_25
    const/4 v4, 0x0

    sput-boolean v4, Landroid/rizal/via/dex/shell/ApkEncryption;->singleDEX:Z

    goto :goto_11

    nop

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_21
        :pswitch_25
    .end packed-switch
.end method
