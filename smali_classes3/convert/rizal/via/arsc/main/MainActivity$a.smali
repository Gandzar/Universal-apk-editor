.class Lconvert/rizal/via/arsc/main/MainActivity$a;
.super Ljava/lang/Object;

.implements Landroid/text/TextWatcher;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lconvert/rizal/via/arsc/main/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.field final synthetic a:Lconvert/rizal/via/arsc/main/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Lconvert/rizal/via/arsc/main/MainActivity;)V
    .registers 53

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    iput-object v1, v0, Lconvert/rizal/via/arsc/main/MainActivity$a;->a:Lconvert/rizal/via/arsc/main/MainActivity;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 53

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 56

    move/from16 v4, p4

    move/from16 v3, p3

    move/from16 v2, p2

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 56

    move/from16 v4, p4

    move/from16 v3, p3

    move/from16 v2, p2

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    iget-object v1, v0, Lconvert/rizal/via/arsc/main/MainActivity$a;->a:Lconvert/rizal/via/arsc/main/MainActivity;

    invoke-static {v1}, Lconvert/rizal/via/arsc/main/MainActivity;->a(Lconvert/rizal/via/arsc/main/MainActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lconvert/rizal/via/arsc/main/MainActivity;->a(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method
