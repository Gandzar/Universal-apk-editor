.class public Lcom/gmail/heagoo/apkeditor/ApkComposeService;
.super Landroid/app/Service;

.implements Lcom/gmail/heagoo/common/j;

.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/Boolean;

.field private d:Ljava/lang/Boolean;

.field private e:Ljava/lang/Boolean;

.field private f:Ljava/util/ArrayList;

.field private g:Ljava/util/Map;

.field private h:Ljava/util/Map;

.field private i:Ljava/util/Set;

.field private j:Ljava/util/Map;

.field private k:Ljava/lang/String;

.field private l:Lcom/gmail/heagoo/apkeditor/bz;

.field private m:Lcom/gmail/heagoo/apkeditor/j;

.field private n:Ljava/lang/ref/WeakReference;

.field private o:Lcom/gmail/heagoo/apkeditor/a/d;

.field private p:Landroid/app/NotificationManager;

.field private q:Landroid/support/v4/app/NotificationCompat$Builder;

.field private r:Z

.field private s:Lcom/gmail/heagoo/apkeditor/l;

.field private t:Lcom/gmail/heagoo/apkeditor/k;

.field private u:Z

.field private v:J

.method public constructor <init>()V
    .registers 3

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/j;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/j;-><init>(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->o:Lcom/gmail/heagoo/apkeditor/a/d;

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->r:Z

    new-instance v0, Lcom/gmail/heagoo/apkeditor/l;

    invoke-direct {v0, p0, v1}, Lcom/gmail/heagoo/apkeditor/l;-><init>(Lcom/gmail/heagoo/apkeditor/ApkComposeService;B)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->s:Lcom/gmail/heagoo/apkeditor/l;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/k;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/k;-><init>(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->t:Lcom/gmail/heagoo/apkeditor/k;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->v:J

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkComposeService;J)J
    .registers 4

    iput-wide p1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->v:J

    return-wide p1
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkComposeService;Landroid/app/NotificationManager;)Landroid/app/NotificationManager;
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->p:Landroid/app/NotificationManager;

    return-object v0
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)Landroid/support/v4/app/NotificationCompat$Builder;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->q:Landroid/support/v4/app/NotificationCompat$Builder;

    return-object v0
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkComposeService;Lcom/gmail/heagoo/apkeditor/a/d;)Lcom/gmail/heagoo/apkeditor/a/d;
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->o:Lcom/gmail/heagoo/apkeditor/a/d;

    return-object p1
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkComposeService;Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->n:Ljava/lang/ref/WeakReference;

    return-object p1
.end method

.method private a(ZLjava/lang/String;Ljava/lang/String;)V
    .registers 9

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->p:Landroid/app/NotificationManager;

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->s:Lcom/gmail/heagoo/apkeditor/l;

    invoke-virtual {v0, v4}, Lcom/gmail/heagoo/apkeditor/l;->removeMessages(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->s:Lcom/gmail/heagoo/apkeditor/l;

    invoke-virtual {v0, p2, p3}, Lcom/gmail/heagoo/apkeditor/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_1e

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->v:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-lez v0, :cond_24

    :cond_1e
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->s:Lcom/gmail/heagoo/apkeditor/l;

    invoke-virtual {v0, v4}, Lcom/gmail/heagoo/apkeditor/l;->sendEmptyMessage(I)Z

    :cond_23
    :goto_23
    return-void

    :cond_24
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->s:Lcom/gmail/heagoo/apkeditor/l;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v4, v2, v3}, Lcom/gmail/heagoo/apkeditor/l;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_23
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkComposeService;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->r:Z

    return p1
.end method

.method private static b(Ljava/lang/String;)Ljava/util/Map;
    .registers 7

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    :try_start_6
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_15} :catch_2d
    .catchall {:try_start_6 .. :try_end_15} :catchall_37

    :try_start_15
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    :goto_19
    if-eqz v1, :cond_29

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_29

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_27} :catch_47
    .catchall {:try_start_15 .. :try_end_27} :catchall_42

    move-result-object v1

    goto :goto_19

    :cond_29
    :try_start_29
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2c} :catch_3e

    :cond_2c
    :goto_2c
    return-object v2

    :catch_2d
    move-exception v0

    move-object v0, v1

    :goto_2f
    if-eqz v0, :cond_2c

    :try_start_31
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_34
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_34} :catch_35

    goto :goto_2c

    :catch_35
    move-exception v0

    goto :goto_2c

    :catchall_37
    move-exception v0

    :goto_38
    if-eqz v1, :cond_3d

    :try_start_3a
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_3d} :catch_40

    :cond_3d
    :goto_3d
    throw v0

    :catch_3e
    move-exception v0

    goto :goto_2c

    :catch_40
    move-exception v1

    goto :goto_3d

    :catchall_42
    move-exception v1

    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    goto :goto_38

    :catch_47
    move-exception v1

    goto :goto_2f
.end method

.method private b()V
    .registers 10

    const/4 v3, 0x0

    const/16 v8, 0x80

    const/4 v7, 0x1

    const/4 v6, 0x0

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.gmail.heagoo.action.apkcompose"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x20000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-static {p0, v6, v0, v6}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    const-string v0, "com.gmail.heagoo.seticon.SetIcon"

    const-string v2, "getIconId"

    invoke-static {v0, v2, v3, v3}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v3

    const v0, 0x7f070028

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->p:Landroid/app/NotificationManager;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-lt v0, v5, :cond_86

    new-instance v0, Landroid/support/v4/app/NotificationCompat$Builder;

    const-string v5, "default"

    invoke-direct {v0, p0, v5}, Landroid/support/v4/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->q:Landroid/support/v4/app/NotificationCompat$Builder;

    :goto_50
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->q:Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-virtual {v0, v4}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/support/v4/app/NotificationCompat$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v0

    const v4, 0x7f0701f2

    invoke-virtual {p0, v4}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/support/v4/app/NotificationCompat$Builder;->setSmallIcon(I)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v0

    invoke-static {v3, v8, v8, v6}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/support/v4/app/NotificationCompat$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/support/v4/app/NotificationCompat$Builder;->setOngoing(Z)Landroid/support/v4/app/NotificationCompat$Builder;

    const/16 v0, 0x1f41

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->q:Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-virtual {v1}, Landroid/support/v4/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->startForeground(ILandroid/app/Notification;)V

    iput-boolean v7, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->r:Z

    return-void

    :cond_86
    new-instance v0, Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-direct {v0, p0}, Landroid/support/v4/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->q:Landroid/support/v4/app/NotificationCompat$Builder;

    goto :goto_50
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->r:Z

    return v0
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)Landroid/app/NotificationManager;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->p:Landroid/app/NotificationManager;

    return-object v0
.end method

.method private c()V
    .registers 4

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->l:Lcom/gmail/heagoo/apkeditor/bz;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->l:Lcom/gmail/heagoo/apkeditor/bz;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/bz;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->l:Lcom/gmail/heagoo/apkeditor/bz;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/bz;->b()V

    :cond_12
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/gmail/heagoo/apkeditor/j;->a:Z

    iput-object v2, v0, Lcom/gmail/heagoo/apkeditor/j;->c:Ljava/lang/String;

    iput-object v2, v0, Lcom/gmail/heagoo/apkeditor/j;->d:Lcom/gmail/heagoo/common/k;

    return-void
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)Lcom/gmail/heagoo/apkeditor/j;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    return-object v0
.end method

.method private d()V
    .registers 11

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->b:Ljava/lang/String;

    if-eqz v0, :cond_4a

    new-instance v0, Lcom/gmail/heagoo/apkeditor/m;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->k:Ljava/lang/String;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/gmail/heagoo/apkeditor/m;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->l:Lcom/gmail/heagoo/apkeditor/bz;

    :goto_11
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->o:Lcom/gmail/heagoo/apkeditor/a/d;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->l:Lcom/gmail/heagoo/apkeditor/bz;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->o:Lcom/gmail/heagoo/apkeditor/a/d;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/bz;->a(Lcom/gmail/heagoo/apkeditor/a/d;)V

    :cond_1c
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->l:Lcom/gmail/heagoo/apkeditor/bz;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->c:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->d:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->e:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->f:Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->g:Ljava/util/Map;

    iget-object v6, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->h:Ljava/util/Map;

    iget-object v7, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->i:Ljava/util/Set;

    iget-object v8, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->j:Ljava/util/Map;

    iget-boolean v9, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->u:Z

    invoke-virtual/range {v0 .. v9}, Lcom/gmail/heagoo/apkeditor/bz;->a(ZZZLjava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;Z)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->l:Lcom/gmail/heagoo/apkeditor/bz;

    invoke-virtual {v0, p0}, Lcom/gmail/heagoo/apkeditor/bz;->a(Lcom/gmail/heagoo/common/j;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->l:Lcom/gmail/heagoo/apkeditor/bz;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/bz;->start()V

    return-void

    :cond_4a
    new-instance v0, Lcom/gmail/heagoo/apkeditor/o;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->k:Ljava/lang/String;

    invoke-direct {v0, p0, v1, v2}, Lcom/gmail/heagoo/apkeditor/o;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->l:Lcom/gmail/heagoo/apkeditor/bz;

    goto :goto_11
.end method

.method static synthetic e(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)V
    .registers 1

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->c()V

    return-void
.end method

.method static synthetic f(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)V
    .registers 1

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->d()V

    return-void
.end method

.method static synthetic g(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)Lcom/gmail/heagoo/apkeditor/bz;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->l:Lcom/gmail/heagoo/apkeditor/bz;

    return-object v0
.end method

.method static synthetic h(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->b:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic i(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->k:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic j(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic k(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)Ljava/util/ArrayList;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->f:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic l(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->u:Z

    return v0
.end method

.method static synthetic m(Lcom/gmail/heagoo/apkeditor/ApkComposeService;)V
    .registers 1

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->b()V

    return-void
.end method

.method public final a()V
    .registers 5

    const/4 v3, 0x1

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    monitor-enter v1

    :try_start_4
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/gmail/heagoo/apkeditor/j;->a:Z

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/gmail/heagoo/apkeditor/j;->b:Z

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    const/4 v2, 0x0

    iput-object v2, v0, Lcom/gmail/heagoo/apkeditor/j;->c:Ljava/lang/String;

    monitor-exit v1
    :try_end_14
    .catchall {:try_start_4 .. :try_end_14} :catchall_37

    const v0, 0x7f0701ef

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f070123

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v3, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->a(ZLjava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->n:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->n:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/common/j;

    if-eqz v0, :cond_36

    invoke-interface {v0}, Lcom/gmail/heagoo/common/j;->a()V

    :cond_36
    return-void

    :catchall_37
    move-exception v0

    :try_start_38
    monitor-exit v1
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_37

    throw v0
.end method

.method public final a(Lcom/gmail/heagoo/common/k;)V
    .registers 8

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    monitor-enter v3

    :try_start_5
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    iput-object p1, v0, Lcom/gmail/heagoo/apkeditor/j;->d:Lcom/gmail/heagoo/common/k;

    monitor-exit v3
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_67

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->n:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->n:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/common/j;

    if-eqz v0, :cond_1b

    invoke-interface {v0, p1}, Lcom/gmail/heagoo/common/j;->a(Lcom/gmail/heagoo/common/k;)V

    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070118

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " %d/%d: %s"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    iget v4, p1, Lcom/gmail/heagoo/common/k;->a:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v2

    iget v4, p1, Lcom/gmail/heagoo/common/k;->b:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    const/4 v4, 0x2

    iget-object v5, p1, Lcom/gmail/heagoo/common/k;->c:Ljava/lang/String;

    aput-object v5, v3, v4

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget v0, p1, Lcom/gmail/heagoo/common/k;->a:I

    iget v4, p1, Lcom/gmail/heagoo/common/k;->b:I

    if-ne v0, v4, :cond_6a

    move v0, v1

    :goto_5c
    const v1, 0x7f0701f2

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1, v3}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->a(ZLjava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_67
    move-exception v0

    :try_start_68
    monitor-exit v3
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_67

    throw v0

    :cond_6a
    move v0, v2

    goto :goto_5c
.end method

.method public final a(Ljava/lang/String;)V
    .registers 6

    const/4 v3, 0x1

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    monitor-enter v1

    :try_start_4
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/gmail/heagoo/apkeditor/j;->a:Z

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/gmail/heagoo/apkeditor/j;->b:Z

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->m:Lcom/gmail/heagoo/apkeditor/j;

    iput-object p1, v0, Lcom/gmail/heagoo/apkeditor/j;->c:Ljava/lang/String;

    monitor-exit v1
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_36

    const v0, 0x7f0701ef

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f070079

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v3, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->a(ZLjava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->n:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->n:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/common/j;

    if-eqz v0, :cond_35

    invoke-interface {v0, p1}, Lcom/gmail/heagoo/common/j;->a(Ljava/lang/String;)V

    :cond_35
    return-void

    :catchall_36
    move-exception v0

    :try_start_37
    monitor-exit v1
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    throw v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->t:Lcom/gmail/heagoo/apkeditor/k;

    return-object v0
.end method

.method public onCreate()V
    .registers 1

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    return-void
.end method

.method public onDestroy()V
    .registers 1

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 7

    if-nez p1, :cond_7

    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result v0

    :goto_6
    return v0

    :cond_7
    const-string v0, "decodeRootPath"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->a:Ljava/lang/String;

    const-string v0, "srcApkPath"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->b:Ljava/lang/String;

    const-string v0, "targetApkPath"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->k:Ljava/lang/String;

    const-string v0, "stringModified"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->c:Ljava/lang/Boolean;

    const-string v0, "manifestModified"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->d:Ljava/lang/Boolean;

    const-string v0, "resFileModified"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->e:Ljava/lang/Boolean;

    const-string v0, "modifiedSmaliFolders"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->c(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->f:Ljava/util/ArrayList;

    const-string v0, "signAPK"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->b(Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->u:Z

    const-string v0, "addedFiles"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->g:Ljava/util/Map;

    const-string v0, "replacedFiles"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->h:Ljava/util/Map;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->i:Ljava/util/Set;

    const-string v0, "deletedFiles"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->c(Landroid/content/Intent;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_74
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_86

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->i:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_74

    :cond_86
    const-string v0, "fileEntry2ZipEntry"

    invoke-static {p1, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_94

    invoke-static {v0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->b(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->j:Ljava/util/Map;

    :cond_94
    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->c()V

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->b()V

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkComposeService;->d()V

    const/4 v0, 0x1

    goto/16 :goto_6
.end method
