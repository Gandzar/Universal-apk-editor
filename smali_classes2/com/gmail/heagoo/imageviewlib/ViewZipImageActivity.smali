.class public Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;
.super Landroid/app/Activity;

.field private a:Lcom/c/a/f;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:I

.field private f:I

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private a()Landroid/graphics/Bitmap;
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    new-instance v3, Ljava/util/zip/ZipFile;

    iget-object v1, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->c:Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_8} :catch_1f
    .catchall {:try_start_1 .. :try_end_8} :catchall_3e

    :try_start_8
    iget-object v1, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->d:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_11} :catch_5d
    .catchall {:try_start_8 .. :try_end_11} :catchall_57

    move-result-object v2

    :try_start_12
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_15} :catch_60
    .catchall {:try_start_12 .. :try_end_15} :catchall_5b

    move-result-object v0

    if-eqz v2, :cond_1b

    :try_start_18
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1b} :catch_4d

    :cond_1b
    :goto_1b
    :try_start_1b
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1e} :catch_4f

    :cond_1e
    :goto_1e
    return-object v0

    :catch_1f
    move-exception v1

    move-object v2, v0

    move-object v3, v0

    :goto_22
    :try_start_22
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-static {p0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_31
    .catchall {:try_start_22 .. :try_end_31} :catchall_5b

    if-eqz v2, :cond_36

    :try_start_33
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_36} :catch_51

    :cond_36
    :goto_36
    if-eqz v3, :cond_1e

    :try_start_38
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_3b} :catch_3c

    goto :goto_1e

    :catch_3c
    move-exception v1

    goto :goto_1e

    :catchall_3e
    move-exception v1

    move-object v2, v0

    move-object v3, v0

    move-object v0, v1

    :goto_42
    if-eqz v2, :cond_47

    :try_start_44
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_47} :catch_53

    :cond_47
    :goto_47
    if-eqz v3, :cond_4c

    :try_start_49
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_4c
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_4c} :catch_55

    :cond_4c
    :goto_4c
    throw v0

    :catch_4d
    move-exception v1

    goto :goto_1b

    :catch_4f
    move-exception v1

    goto :goto_1e

    :catch_51
    move-exception v1

    goto :goto_36

    :catch_53
    move-exception v1

    goto :goto_47

    :catch_55
    move-exception v1

    goto :goto_4c

    :catchall_57
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    goto :goto_42

    :catchall_5b
    move-exception v0

    goto :goto_42

    :catch_5d
    move-exception v1

    move-object v2, v0

    goto :goto_22

    :catch_60
    move-exception v1

    goto :goto_22
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 8

    const/16 v3, 0x400

    const/4 v5, -0x1

    const/high16 v4, 0x40000000    # 2.0f

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_12

    invoke-virtual {p0}, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->finish()V

    :goto_11
    return-void

    :cond_12
    const-string v1, "fullScreen"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-virtual {p0}, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v3, v3}, Landroid/view/Window;->setFlags(II)V

    :cond_22
    const v1, 0x7f030082

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->setContentView(I)V

    const-string v1, "zipFilePath"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->c:Ljava/lang/String;

    const-string v1, "entryName"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->d:Ljava/lang/String;

    const-string v1, "imageFilePath"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->b:Ljava/lang/String;

    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_4a
    if-nez v0, :cond_55

    invoke-virtual {p0}, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->finish()V

    goto :goto_11

    :cond_50
    invoke-direct {p0}, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->a()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_4a

    :cond_55
    invoke-virtual {p0}, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    :try_start_62
    invoke-virtual {v1, v2}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V
    :try_end_65
    .catch Ljava/lang/NoSuchMethodError; {:try_start_62 .. :try_end_65} :catch_b2

    :goto_65
    iget v1, v2, Landroid/graphics/Point;->x:I

    iput v1, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->e:I

    iget v1, v2, Landroid/graphics/Point;->y:I

    iput v1, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->f:I

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    new-instance v2, Lcom/c/a/f;

    invoke-direct {v2, p0, v0}, Lcom/c/a/f;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V

    iput-object v2, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->a:Lcom/c/a/f;

    iget-object v2, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->a:Lcom/c/a/f;

    invoke-virtual {v2, v1}, Lcom/c/a/f;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->e:I

    if-gt v1, v2, :cond_a2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iget v1, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->f:I

    if-gt v0, v1, :cond_a2

    iget-object v0, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->a:Lcom/c/a/f;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/c/a/f;->b(F)V

    iget-object v0, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->a:Lcom/c/a/f;

    iget v1, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->e:I

    int-to-float v1, v1

    div-float/2addr v1, v4

    iget v2, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->f:I

    int-to-float v2, v2

    div-float/2addr v2, v4

    invoke-virtual {v0, v1, v2}, Lcom/c/a/f;->b(FF)V

    :cond_a2
    const v0, 0x7f0d01a7

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/gmail/heagoo/imageviewlib/ViewZipImageActivity;->a:Lcom/c/a/f;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto/16 :goto_11

    :catch_b2
    move-exception v3

    invoke-virtual {v1}, Landroid/view/Display;->getWidth()I

    move-result v3

    iput v3, v2, Landroid/graphics/Point;->x:I

    invoke-virtual {v1}, Landroid/view/Display;->getHeight()I

    move-result v1

    iput v1, v2, Landroid/graphics/Point;->y:I

    goto :goto_65
.end method
