.class public Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;

.field private a:Ljava/lang/String;

.field private b:Ljava/util/ArrayList;

.field private c:Lcom/b/a/h;

.field private d:Landroid/widget/RelativeLayout;

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private a()V
    .registers 9

    const/4 v1, 0x0

    const/4 v6, -0x1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b:Ljava/util/ArrayList;

    :try_start_9
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->a:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_1a} :catch_73
    .catchall {:try_start_9 .. :try_end_1a} :catchall_7b

    :try_start_1a
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    :goto_1e
    if-eqz v2, :cond_55

    const-string v3, "<color name=\""

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-eq v3, v6, :cond_8c

    add-int/lit8 v3, v3, 0xd

    const-string v4, "\">"

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    if-eq v4, v6, :cond_8c

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, v4, 0x2

    const-string v5, "</color>"

    invoke-virtual {v2, v5, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    if-eq v5, v6, :cond_8c

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    new-instance v2, Lcom/b/a/g;

    invoke-direct {v2, v3, v4}, Lcom/b/a/g;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_49
    if-eqz v2, :cond_50

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_50
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_53} :catch_8a
    .catchall {:try_start_1a .. :try_end_53} :catchall_85

    move-result-object v2

    goto :goto_1e

    :cond_55
    :try_start_55
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_58} :catch_80

    :goto_58
    const/4 v0, 0x0

    move v1, v0

    :goto_5a
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_84

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/b/a/g;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p0, v2}, Lcom/b/a/g;->a(Landroid/content/Context;Ljava/util/List;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_5a

    :catch_73
    move-exception v0

    move-object v0, v1

    :goto_75
    :try_start_75
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_78
    .catch Ljava/io/IOException; {:try_start_75 .. :try_end_78} :catch_79

    goto :goto_58

    :catch_79
    move-exception v0

    goto :goto_58

    :catchall_7b
    move-exception v0

    :goto_7c
    :try_start_7c
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_7f
    .catch Ljava/io/IOException; {:try_start_7c .. :try_end_7f} :catch_82

    :goto_7f
    throw v0

    :catch_80
    move-exception v0

    goto :goto_58

    :catch_82
    move-exception v1

    goto :goto_7f

    :cond_84
    return-void

    :catchall_85
    move-exception v1

    move-object v7, v1

    move-object v1, v0

    move-object v0, v7

    goto :goto_7c

    :catch_8a
    move-exception v1

    goto :goto_75

    :cond_8c
    move-object v2, v1

    goto :goto_49
.end method

.method private b()V
    .registers 4

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "xmlPath"

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "extraString"

    const-string v2, "res/values/colors.xml"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->setResult(ILandroid/content/Intent;)V

    return-void
.end method

.method protected final a(II)V
    .registers 6

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_32

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/b/a/g;

    iput p2, v0, Lcom/b/a/g;->c:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/b/a/g;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->d:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->c:Lcom/b/a/h;

    invoke-virtual {v0}, Lcom/b/a/h;->notifyDataSetChanged()V

    :cond_32
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    packed-switch p1, :pswitch_data_14

    :cond_3
    :goto_3
    return-void

    :pswitch_4
    if-eqz p2, :cond_3

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->a()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->c:Lcom/b/a/h;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/b/a/h;->a(Ljava/util/ArrayList;)V

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b()V

    goto :goto_3

    :pswitch_data_14
    .packed-switch 0x0
        :pswitch_4
    .end packed-switch
.end method

.method public onClick(Landroid/view/View;)V
    .registers 7

    const/4 v2, 0x0

    const/4 v0, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v3, 0x7f0d008b

    if-ne v1, v3, :cond_f

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->finish()V

    :cond_e
    :goto_e
    return-void

    :cond_f
    const v3, 0x7f0d00d0

    if-ne v1, v3, :cond_89

    :try_start_14
    new-instance v1, Ljava/io/BufferedWriter;

    new-instance v3, Ljava/io/FileWriter;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->a:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_20} :catch_5a
    .catchall {:try_start_14 .. :try_end_20} :catchall_81

    :try_start_20
    const-string v2, "<?xml version=\"1.0\" encoding=\"utf-8\"?>\n"

    invoke-virtual {v1, v2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    const-string v2, "<resources>\n"

    invoke-virtual {v1, v2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    move v2, v0

    :goto_2b
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_4b

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/b/a/g;

    invoke-virtual {v0}, Lcom/b/a/g;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2b

    :cond_4b
    const-string v0, "</resources>"

    invoke-virtual {v1, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b()V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_53} :catch_b4
    .catchall {:try_start_20 .. :try_end_53} :catchall_b2

    :try_start_53
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_56} :catch_ae

    :cond_56
    :goto_56
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->finish()V

    goto :goto_e

    :catch_5a
    move-exception v0

    move-object v1, v2

    :goto_5c
    const v2, 0x7f07008b

    :try_start_5f
    invoke-virtual {p0, v2}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_79
    .catchall {:try_start_5f .. :try_end_79} :catchall_b2

    if-eqz v1, :cond_56

    :try_start_7b
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V
    :try_end_7e
    .catch Ljava/io/IOException; {:try_start_7b .. :try_end_7e} :catch_7f

    goto :goto_56

    :catch_7f
    move-exception v0

    goto :goto_56

    :catchall_81
    move-exception v0

    move-object v1, v2

    :goto_83
    if-eqz v1, :cond_88

    :try_start_85
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_85 .. :try_end_88} :catch_b0

    :cond_88
    :goto_88
    throw v0

    :cond_89
    const v3, 0x7f0d00d2

    if-ne v1, v3, :cond_e

    const-string v1, "xml.xml"

    const-string v3, "colors.xml"

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->a:Ljava/lang/String;

    invoke-static {p0, v4, v2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v4, "syntaxFileName"

    invoke-static {v2, v4, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v1, "displayFileName"

    invoke-static {v2, v1, v3}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v1, "extraString"

    const-string v3, "res/values/colors.xml"

    invoke-static {v2, v1, v3}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    invoke-virtual {p0, v2, v0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_e

    :catch_ae
    move-exception v0

    goto :goto_56

    :catch_b0
    move-exception v1

    goto :goto_88

    :catchall_b2
    move-exception v0

    goto :goto_83

    :catch_b4
    move-exception v0

    goto :goto_5c
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f03002c

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->setContentView(I)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "xmlPath"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->a:Ljava/lang/String;

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->a()V

    const v0, 0x7f0d00d1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->a:Ljava/lang/String;

    const/16 v2, 0x2f

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->a:Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Lcom/b/a/h;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b:Ljava/util/ArrayList;

    invoke-direct {v0, p0, v1}, Lcom/b/a/h;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->c:Lcom/b/a/h;

    const v0, 0x7f0d00d3

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->c:Lcom/b/a/h;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const v0, 0x7f0d00d0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->d:Landroid/widget/RelativeLayout;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->d:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d008b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d00d2

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 9

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/b/a/g;

    iget v0, v0, Lcom/b/a/g;->c:I

    new-instance v1, Lcom/b/a/f;

    new-instance v2, Lcom/gmail/heagoo/apkeditor/bw;

    invoke-direct {v2, p0, p3}, Lcom/gmail/heagoo/apkeditor/bw;-><init>(Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;I)V

    invoke-direct {v1, p0, v0, v2}, Lcom/b/a/f;-><init>(Landroid/content/Context;ILcom/b/a/e;)V

    invoke-virtual {v1}, Lcom/b/a/f;->show()V

    return-void
.end method
