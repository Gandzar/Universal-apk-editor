.class public Lcom/gmail/heagoo/apkeditor/TemplatesActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;

.field private TAG:Ljava/lang/String;

.field private adapter:Lcom/gmail/heagoo/apkeditor/gzb;

.field content:Ljava/lang/String;

.field context:Landroid/content/Context;

.field private db:Lcom/gmail/heagoo/apkeditor/gza;

.field delete_bnt:Landroid/widget/Button;

.field editText_content:Landroid/widget/EditText;

.field editText_title:Landroid/widget/EditText;

.field private position:I

.field save_btn:Landroid/widget/Button;

.field private snackbar_desc:Landroid/widget/TextView;

.field private snackbar_title:Landroid/widget/TextView;

.field spinner:Landroid/widget/Spinner;

.field templatesList:Ljava/util/List;

.field templates_listView:Landroid/widget/ListView;

.field textView:Landroid/widget/TextView;

.field title:Ljava/lang/String;

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->templatesList:Ljava/util/List;

    return-void
.end method

.method private AB()V
    .registers 8

    const/4 v6, 0x1

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const/high16 v3, 0x7f030000

    const/4 v0, 0x0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v2, v3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/app/ActionBar$LayoutParams;

    const/4 v0, -0x2

    const/4 v4, -0x1

    const/16 v5, 0x11

    invoke-direct {v3, v0, v4, v5}, Landroid/app/ActionBar$LayoutParams;-><init>(III)V

    const v0, 0x1020016

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v4, 0x7f0701f8

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {v1, v2, v3}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;Landroid/app/ActionBar$LayoutParams;)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    invoke-virtual {v1, v6}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    return-void
.end method

.method public createTemplates(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->db:Lcom/gmail/heagoo/apkeditor/gza;

    invoke-virtual {v0, p1, p2}, Lcom/gmail/heagoo/apkeditor/gza;->insertTemplates(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->db:Lcom/gmail/heagoo/apkeditor/gza;

    invoke-virtual {v2, v0, v1}, Lcom/gmail/heagoo/apkeditor/gza;->getText(J)Lcom/gmail/heagoo/apkeditor/gzd;

    move-result-object v0

    if-eqz v0, :cond_19

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->templatesList:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->adapter:Lcom/gmail/heagoo/apkeditor/gzb;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/gzb;->notifyDataSetChanged()V

    :cond_19
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 6

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_7c

    :goto_7
    return-void

    :pswitch_8
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->editText_content:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->editText_content:Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07006d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    goto :goto_7

    :cond_29
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->editText_title:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->title:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->editText_content:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->createTemplates(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->editText_title:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->editText_content:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    :pswitch_53
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->db:Lcom/gmail/heagoo/apkeditor/gza;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/gza;->deleteTabble()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->db:Lcom/gmail/heagoo/apkeditor/gza;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->db:Lcom/gmail/heagoo/apkeditor/gza;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/gza;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Lcom/gmail/heagoo/apkeditor/gza;->onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->adapter:Lcom/gmail/heagoo/apkeditor/gzb;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/gzb;->clear()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->adapter:Lcom/gmail/heagoo/apkeditor/gzb;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/gzb;->notifyDataSetChanged()V

    const v0, 0x7f0702c4

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_7

    nop

    :pswitch_data_7c
    .packed-switch 0x7f0d025e
        :pswitch_8
        :pswitch_53
    .end packed-switch
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .registers 8

    const/4 v2, 0x1

    const/4 v5, 0x0

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_a6

    invoke-super {p0, p1}, Landroid/app/Activity;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    :goto_d
    return v0

    :pswitch_e
    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v0

    check-cast v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "removing item pos="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    iget v4, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->db:Lcom/gmail/heagoo/apkeditor/gza;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->templatesList:Ljava/util/List;

    iget v4, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gmail/heagoo/apkeditor/gzd;

    invoke-virtual {v3, v1}, Lcom/gmail/heagoo/apkeditor/gza;->deleteTemplates(Lcom/gmail/heagoo/apkeditor/gzd;)V

    const v1, 0x7f0702c5

    invoke-static {p0, v1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    iget v1, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    iput v1, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->position:I

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->templatesList:Ljava/util/List;

    iget v0, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->adapter:Lcom/gmail/heagoo/apkeditor/gzb;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/gzb;->notifyDataSetChanged()V

    move v0, v2

    goto :goto_d

    :pswitch_59
    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v0

    check-cast v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v4, "copy item pos="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    iget v4, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "clipboard"

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    const-string v3, "label"

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->templatesList:Ljava/util/List;

    iget v0, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/apkeditor/gzd;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/gzd;->getContent()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const v0, 0x7f0702c6

    invoke-static {p0, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    move v0, v2

    goto/16 :goto_d

    nop

    :pswitch_data_a6
    .packed-switch 0x0
        :pswitch_e
        :pswitch_59
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->md(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->setTheme(I)V

    invoke-static {p0}, Lcom/rizal/via/RizalDialog;->rizalvia(Landroid/content/Context;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    const v0, 0x7f030119

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->setContentView(I)V

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->AB()V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/gza;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/gza;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->db:Lcom/gmail/heagoo/apkeditor/gza;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->templatesList:Ljava/util/List;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->db:Lcom/gmail/heagoo/apkeditor/gza;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/gza;->getAllTemplates()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const v0, 0x7f0d0260

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->templates_listView:Landroid/widget/ListView;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/gzb;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->templatesList:Ljava/util/List;

    invoke-direct {v0, p0, v1}, Lcom/gmail/heagoo/apkeditor/gzb;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->adapter:Lcom/gmail/heagoo/apkeditor/gzb;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->templates_listView:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->adapter:Lcom/gmail/heagoo/apkeditor/gzb;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->templates_listView:Landroid/widget/ListView;

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->registerForContextMenu(Landroid/view/View;)V

    const v0, 0x7f0d0261

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->editText_title:Landroid/widget/EditText;

    const v0, 0x7f0d0262

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->editText_content:Landroid/widget/EditText;

    const v0, 0x7f0d025e

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->save_btn:Landroid/widget/Button;

    const v0, 0x7f0d025f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->delete_bnt:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->save_btn:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->delete_bnt:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .registers 7

    const/4 v2, 0x0

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_1a

    :goto_8
    return-void

    :pswitch_9
    check-cast p3, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    const v0, 0x7f0700e8

    invoke-interface {p1, v2, v2, v2, v0}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    const/4 v0, 0x1

    const v1, 0x1040001

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    goto :goto_8

    nop

    :pswitch_data_1a
    .packed-switch 0x7f0d0260
        :pswitch_9
    .end packed-switch
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 3

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_e

    const/4 v0, 0x0

    :goto_8
    return v0

    :pswitch_9
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/TemplatesActivity;->finish()V

    const/4 v0, 0x1

    goto :goto_8

    :pswitch_data_e
    .packed-switch 0x102002c
        :pswitch_9
    .end packed-switch
.end method
