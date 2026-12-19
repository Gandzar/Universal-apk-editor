.class public Landroid/permissions/rizalvia/PermissionsActivity;
.super Landroid/app/Activity;

.field static e:Landroid/permissions/rizalvia/a;

.field private a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private d:Landroid/permissions/rizalvia/b$a;

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic a(Landroid/permissions/rizalvia/PermissionsActivity;)Ljava/util/ArrayList;
    .registers 1

    iget-object p0, p0, Landroid/permissions/rizalvia/PermissionsActivity;->b:Ljava/util/ArrayList;

    return-object p0
.end method

.method private a()V
    .registers 4

    sget-object v0, Landroid/permissions/rizalvia/PermissionsActivity;->e:Landroid/permissions/rizalvia/a;

    invoke-virtual {p0}, Landroid/permissions/rizalvia/PermissionsActivity;->finish()V

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Landroid/permissions/rizalvia/PermissionsActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Landroid/permissions/rizalvia/a;->b(Landroid/content/Context;Ljava/util/ArrayList;)V

    :cond_10
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 5

    new-instance v0, Landroid/permissions/rizalvia/PermissionsActivity$a;

    invoke-direct {v0, p0}, Landroid/permissions/rizalvia/PermissionsActivity$a;-><init>(Landroid/permissions/rizalvia/PermissionsActivity;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Landroid/permissions/rizalvia/PermissionsActivity;->d:Landroid/permissions/rizalvia/b$a;

    iget-object v2, v2, Landroid/permissions/rizalvia/b$a;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v1, 0x104000a

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/high16 v1, 0x1040000

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Landroid/permissions/rizalvia/PermissionsActivity$b;

    invoke-direct {v0, p0}, Landroid/permissions/rizalvia/PermissionsActivity$b;-><init>(Landroid/permissions/rizalvia/PermissionsActivity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method static synthetic a(Landroid/permissions/rizalvia/PermissionsActivity;Ljava/util/ArrayList;)[Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Landroid/permissions/rizalvia/PermissionsActivity;->a(Ljava/util/ArrayList;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/util/ArrayList;)[Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_14

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_14
    return-object v1
.end method

.method private b()V
    .registers 2

    sget-object v0, Landroid/permissions/rizalvia/PermissionsActivity;->e:Landroid/permissions/rizalvia/a;

    invoke-virtual {p0}, Landroid/permissions/rizalvia/PermissionsActivity;->finish()V

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroid/permissions/rizalvia/a;->a()V

    :cond_a
    return-void
.end method

.method static synthetic b(Landroid/permissions/rizalvia/PermissionsActivity;)V
    .registers 1

    invoke-direct {p0}, Landroid/permissions/rizalvia/PermissionsActivity;->a()V

    return-void
.end method

.method private c()V
    .registers 4

    iget-object v0, p0, Landroid/permissions/rizalvia/PermissionsActivity;->d:Landroid/permissions/rizalvia/b$a;

    iget-boolean v0, v0, Landroid/permissions/rizalvia/b$a;->e:Z

    if-nez v0, :cond_a

    invoke-direct {p0}, Landroid/permissions/rizalvia/PermissionsActivity;->a()V

    return-void

    :cond_a
    const-string v0, "Ask to go to settings."

    invoke-static {v0}, Landroid/permissions/rizalvia/b;->a(Ljava/lang/String;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->d:Landroid/permissions/rizalvia/b$a;

    iget-object v1, v1, Landroid/permissions/rizalvia/b$a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->d:Landroid/permissions/rizalvia/b$a;

    iget-object v1, v1, Landroid/permissions/rizalvia/b$a;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->d:Landroid/permissions/rizalvia/b$a;

    iget-object v1, v1, Landroid/permissions/rizalvia/b$a;->a:Ljava/lang/String;

    new-instance v2, Landroid/permissions/rizalvia/PermissionsActivity$e;

    invoke-direct {v2, p0}, Landroid/permissions/rizalvia/PermissionsActivity$e;-><init>(Landroid/permissions/rizalvia/PermissionsActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    new-instance v2, Landroid/permissions/rizalvia/PermissionsActivity$d;

    invoke-direct {v2, p0}, Landroid/permissions/rizalvia/PermissionsActivity$d;-><init>(Landroid/permissions/rizalvia/PermissionsActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Landroid/permissions/rizalvia/PermissionsActivity$c;

    invoke-direct {v1, p0}, Landroid/permissions/rizalvia/PermissionsActivity$c;-><init>(Landroid/permissions/rizalvia/PermissionsActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public finish()V
    .registers 2

    const/4 v0, 0x0

    sput-object v0, Landroid/permissions/rizalvia/PermissionsActivity;->e:Landroid/permissions/rizalvia/a;

    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    const/16 p2, 0x1a53

    if-ne p1, p2, :cond_16

    sget-object p1, Landroid/permissions/rizalvia/PermissionsActivity;->e:Landroid/permissions/rizalvia/a;

    if-eqz p1, :cond_16

    iget-object p1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->a:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Landroid/permissions/rizalvia/PermissionsActivity;->a(Ljava/util/ArrayList;)[Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    iget-object p3, p0, Landroid/permissions/rizalvia/PermissionsActivity;->d:Landroid/permissions/rizalvia/b$a;

    sget-object v0, Landroid/permissions/rizalvia/PermissionsActivity;->e:Landroid/permissions/rizalvia/a;

    invoke-static {p0, p1, p2, p3, v0}, Landroid/permissions/rizalvia/b;->a(Landroid/content/Context;[Ljava/lang/String;Ljava/lang/String;Landroid/permissions/rizalvia/b$a;Landroid/permissions/rizalvia/a;)V

    :cond_16
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setFinishOnTouchOutside(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_a8

    const-string v1, "permissions"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_17

    goto/16 :goto_a8

    :cond_17
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    iput-object v1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->a:Ljava/util/ArrayList;

    const-string v1, "options"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Landroid/permissions/rizalvia/b$a;

    iput-object v1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->d:Landroid/permissions/rizalvia/b$a;

    if-nez v1, :cond_39

    new-instance v1, Landroid/permissions/rizalvia/b$a;

    invoke-direct {v1}, Landroid/permissions/rizalvia/b$a;-><init>()V

    iput-object v1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->d:Landroid/permissions/rizalvia/b$a;

    :cond_39
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->b:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->c:Ljava/util/ArrayList;

    const/4 v1, 0x1

    iget-object v2, p0, Landroid/permissions/rizalvia/PermissionsActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4e
    :goto_4e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_73

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, v3}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_4e

    iget-object v4, p0, Landroid/permissions/rizalvia/PermissionsActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, v3}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6d

    const/4 v1, 0x0

    goto :goto_4e

    :cond_6d
    iget-object v4, p0, Landroid/permissions/rizalvia/PermissionsActivity;->c:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4e

    :cond_73
    iget-object p1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7f

    invoke-direct {p0}, Landroid/permissions/rizalvia/PermissionsActivity;->b()V

    return-void

    :cond_7f
    const-string p1, "rationale"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez v1, :cond_97

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8e

    goto :goto_97

    :cond_8e
    const-string v0, "Show rationale."

    invoke-static {v0}, Landroid/permissions/rizalvia/b;->a(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroid/permissions/rizalvia/PermissionsActivity;->a(Ljava/lang/String;)V

    goto :goto_a7

    :cond_97
    :goto_97
    const-string p1, "No rationale."

    invoke-static {p1}, Landroid/permissions/rizalvia/b;->a(Ljava/lang/String;)V

    iget-object p1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->b:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Landroid/permissions/rizalvia/PermissionsActivity;->a(Ljava/util/ArrayList;)[Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x1b19

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :goto_a7
    return-void

    :cond_a8
    :goto_a8
    invoke-virtual {p0}, Landroid/permissions/rizalvia/PermissionsActivity;->finish()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 7

    array-length p1, p3

    if-nez p1, :cond_8

    :goto_3
    invoke-direct {p0}, Landroid/permissions/rizalvia/PermissionsActivity;->a()V

    goto/16 :goto_9f

    :cond_8
    iget-object p1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    const/4 p1, 0x0

    :goto_e
    array-length v0, p3

    if-ge p1, v0, :cond_1f

    aget v0, p3, p1

    if-eqz v0, :cond_1c

    iget-object v0, p0, Landroid/permissions/rizalvia/PermissionsActivity;->b:Ljava/util/ArrayList;

    aget-object v1, p2, p1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1c
    add-int/lit8 p1, p1, 0x1

    goto :goto_e

    :cond_1f
    iget-object p1, p0, Landroid/permissions/rizalvia/PermissionsActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_31

    const-string p1, "Just allowed."

    invoke-static {p1}, Landroid/permissions/rizalvia/b;->a(Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/permissions/rizalvia/PermissionsActivity;->b()V

    goto/16 :goto_9f

    :cond_31
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Landroid/permissions/rizalvia/PermissionsActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_46
    :goto_46
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5c

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_46

    :cond_5c
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Landroid/permissions/rizalvia/PermissionsActivity;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_46

    :cond_6b
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_82

    sget-object p1, Landroid/permissions/rizalvia/PermissionsActivity;->e:Landroid/permissions/rizalvia/a;

    invoke-virtual {p0}, Landroid/permissions/rizalvia/PermissionsActivity;->finish()V

    if-eqz p1, :cond_9f

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    iget-object v0, p0, Landroid/permissions/rizalvia/PermissionsActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {p1, p3, p2, v0}, Landroid/permissions/rizalvia/a;->a(Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    goto :goto_9f

    :cond_82
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_8a

    goto/16 :goto_3

    :cond_8a
    sget-object p2, Landroid/permissions/rizalvia/PermissionsActivity;->e:Landroid/permissions/rizalvia/a;

    if-eqz p2, :cond_9c

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p2, p3, p1}, Landroid/permissions/rizalvia/a;->a(Landroid/content/Context;Ljava/util/ArrayList;)Z

    move-result p1

    if-nez p1, :cond_9c

    invoke-direct {p0}, Landroid/permissions/rizalvia/PermissionsActivity;->c()V

    goto :goto_9f

    :cond_9c
    invoke-virtual {p0}, Landroid/permissions/rizalvia/PermissionsActivity;->finish()V

    :cond_9f
    :goto_9f
    return-void
.end method
