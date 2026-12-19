.class Leditor/rizal/via/so/editor/MainActivity$100000010;
.super Ljava/lang/Object;

.implements Landroid/view/View$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000010"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leditor/rizal/via/so/editor/MainActivity$100000010$100000009;
    }
.end annotation

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    return-void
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

    iput-object v4, v3, Leditor/rizal/via/so/editor/MainActivity$100000010;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$100000010;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000010;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 62
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    move-object v0, v9

    move-object v1, v10

    move-object v3, v1

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v3

    packed-switch v3, :pswitch_data_46

    :goto_e
    return-void

    :pswitch_f
    new-instance v3, Landroid/app/AlertDialog$Builder;

    move-object v8, v3

    move-object v3, v8

    move-object v4, v8

    move-object v5, v0

    iget-object v5, v5, Leditor/rizal/via/so/editor/MainActivity$100000010;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, ""

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    sget-object v4, Leditor/rizal/via/so/editor/MainActivity;->mTypes:Ljava/util/List;

    sget-object v5, Leditor/rizal/via/so/editor/MainActivity;->mTypes:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    new-instance v5, Leditor/rizal/via/so/editor/MainActivity$100000010$100000009;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    move-object v7, v0

    invoke-direct {v6, v7}, Leditor/rizal/via/so/editor/MainActivity$100000010$100000009;-><init>(Leditor/rizal/via/so/editor/MainActivity$100000010;)V

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    goto :goto_e

    nop

    :pswitch_data_46
    .packed-switch 0x7f0d029d
        :pswitch_f
    .end packed-switch
.end method
