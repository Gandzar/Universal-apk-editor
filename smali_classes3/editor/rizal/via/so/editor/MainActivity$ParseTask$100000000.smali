.class Leditor/rizal/via/so/editor/MainActivity$ParseTask$100000000;
.super Ljava/lang/Object;

.implements Leditor/rizal/via/so/editor/ResourceCallBack;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity$ParseTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000000"
.end annotation

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity$ParseTask;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Leditor/rizal/via/so/editor/MainActivity$ParseTask;)V
    .registers 58

    move-object/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move-object v1, v6

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Leditor/rizal/via/so/editor/MainActivity$ParseTask$100000000;->this$0:Leditor/rizal/via/so/editor/MainActivity$ParseTask;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$ParseTask$100000000;)Leditor/rizal/via/so/editor/MainActivity$ParseTask;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$ParseTask$100000000;->this$0:Leditor/rizal/via/so/editor/MainActivity$ParseTask;

    move-object v0, v3

    return-object v0
.end method

.method public back(Leditor/rizal/via/so/editor/ResourceHelper;)V
    .registers 60
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Leditor/rizal/via/so/editor/ResourceHelper;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    move-object v0, v7

    move-object v1, v8

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$ParseTask$100000000;->this$0:Leditor/rizal/via/so/editor/MainActivity$ParseTask;

    invoke-static {v3}, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->access$0(Leditor/rizal/via/so/editor/MainActivity$ParseTask;)Leditor/rizal/via/so/editor/MainActivity;

    move-result-object v3

    invoke-static {v3}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000019(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/Map;

    move-result-object v3

    if-nez v3, :cond_25

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$ParseTask$100000000;->this$0:Leditor/rizal/via/so/editor/MainActivity$ParseTask;

    invoke-static {v3}, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->access$0(Leditor/rizal/via/so/editor/MainActivity$ParseTask;)Leditor/rizal/via/so/editor/MainActivity;

    move-result-object v3

    new-instance v4, Ljava/util/LinkedHashMap;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {v3, v4}, Leditor/rizal/via/so/editor/MainActivity;->access$S1000019(Leditor/rizal/via/so/editor/MainActivity;Ljava/util/Map;)V

    :cond_25
    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$ParseTask$100000000;->this$0:Leditor/rizal/via/so/editor/MainActivity$ParseTask;

    invoke-static {v3}, Leditor/rizal/via/so/editor/MainActivity$ParseTask;->access$0(Leditor/rizal/via/so/editor/MainActivity$ParseTask;)Leditor/rizal/via/so/editor/MainActivity;

    move-result-object v3

    invoke-static {v3}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000019(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/Map;

    move-result-object v3

    move-object v4, v1

    iget-object v4, v4, Leditor/rizal/via/so/editor/ResourceHelper;->VALUE:Ljava/lang/String;

    move-object v5, v1

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sget-object v3, Leditor/rizal/via/so/editor/MainActivity;->mTypes:Ljava/util/List;

    move-object v4, v1

    iget-object v4, v4, Leditor/rizal/via/so/editor/ResourceHelper;->TYPE:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4c

    sget-object v3, Leditor/rizal/via/so/editor/MainActivity;->mTypes:Ljava/util/List;

    move-object v4, v1

    iget-object v4, v4, Leditor/rizal/via/so/editor/ResourceHelper;->TYPE:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v3

    :cond_4c
    return-void
.end method
