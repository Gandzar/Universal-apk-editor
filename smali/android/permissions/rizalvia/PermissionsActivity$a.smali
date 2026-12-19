.class Landroid/permissions/rizalvia/PermissionsActivity$a;
.super Ljava/lang/Object;

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/permissions/rizalvia/PermissionsActivity;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.field final synthetic a:Landroid/permissions/rizalvia/PermissionsActivity;

.method constructor <init>(Landroid/permissions/rizalvia/PermissionsActivity;)V
    .registers 2

    iput-object p1, p0, Landroid/permissions/rizalvia/PermissionsActivity$a;->a:Landroid/permissions/rizalvia/PermissionsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const/4 p1, -0x1

    if-ne p2, p1, :cond_13

    iget-object p1, p0, Landroid/permissions/rizalvia/PermissionsActivity$a;->a:Landroid/permissions/rizalvia/PermissionsActivity;

    invoke-static {p1}, Landroid/permissions/rizalvia/PermissionsActivity;->a(Landroid/permissions/rizalvia/PermissionsActivity;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/permissions/rizalvia/PermissionsActivity;->a(Landroid/permissions/rizalvia/PermissionsActivity;Ljava/util/ArrayList;)[Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x1b19

    invoke-virtual {p1, p2, v0}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_18

    :cond_13
    iget-object p1, p0, Landroid/permissions/rizalvia/PermissionsActivity$a;->a:Landroid/permissions/rizalvia/PermissionsActivity;

    invoke-static {p1}, Landroid/permissions/rizalvia/PermissionsActivity;->b(Landroid/permissions/rizalvia/PermissionsActivity;)V

    :goto_18
    return-void
.end method
