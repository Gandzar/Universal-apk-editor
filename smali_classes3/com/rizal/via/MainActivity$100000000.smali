.class Lcom/rizal/via/MainActivity$100000000;
.super Landroid/os/Handler;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000000"
.end annotation

.field private final this$0:Lcom/rizal/via/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Lcom/rizal/via/MainActivity;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/rizal/via/MainActivity$100000000;->this$0:Lcom/rizal/via/MainActivity;

    return-void
.end method

.method static access$0(Lcom/rizal/via/MainActivity$100000000;)Lcom/rizal/via/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/MainActivity$100000000;->this$0:Lcom/rizal/via/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .registers 57
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v5, p1

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v1, v5

    move-object v3, v1

    iget v3, v3, Landroid/os/Message;->what:I

    return-void
.end method
