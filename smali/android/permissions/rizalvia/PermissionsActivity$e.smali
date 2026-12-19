.class Landroid/permissions/rizalvia/PermissionsActivity$e;
.super Ljava/lang/Object;

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/permissions/rizalvia/PermissionsActivity;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.field final synthetic a:Landroid/permissions/rizalvia/PermissionsActivity;

.method constructor <init>(Landroid/permissions/rizalvia/PermissionsActivity;)V
    .registers 2

    iput-object p1, p0, Landroid/permissions/rizalvia/PermissionsActivity$e;->a:Landroid/permissions/rizalvia/PermissionsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Landroid/permissions/rizalvia/PermissionsActivity$e;->a:Landroid/permissions/rizalvia/PermissionsActivity;

    invoke-virtual {p2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "package"

    const/4 v1, 0x0

    invoke-static {v0, p2, v1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    const-string v0, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {p1, v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object p2, p0, Landroid/permissions/rizalvia/PermissionsActivity$e;->a:Landroid/permissions/rizalvia/PermissionsActivity;

    const/16 v0, 0x1a53

    invoke-virtual {p2, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
