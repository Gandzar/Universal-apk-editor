.class public Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;
.super Landroid/app/Activity;

.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/widget/AdapterView$OnItemLongClickListener;
.implements Lcom/gmail/heagoo/apkeditor/bf;
.implements Lcom/gmail/heagoo/apkeditor/cz;
.implements Lcom/gmail/heagoo/apkeditor/f/b;
.implements Lcom/gmail/heagoo/apkeditor/fn;
.implements Lcom/gmail/heagoo/apkeditor/ui/b;

.field private A:Landroid/widget/ListView;

.field private B:Lcom/gmail/heagoo/apkeditor/gv;

.field private C:Ljava/util/Map;

.field private D:Ljava/lang/String;

.field private E:Ljava/util/ArrayList;

.field private F:Landroid/widget/LinearLayout;

.field private G:Landroid/widget/ListView;

.field private H:Ljava/util/Stack;

.field private I:Landroid/view/View;

.field private J:Landroid/view/View;

.field private K:Landroid/widget/HorizontalScrollView;

.field private L:Landroid/widget/LinearLayout;

.field private M:Landroid/view/View;

.field private N:Landroid/widget/TextView;

.field private O:Landroid/widget/LinearLayout;

.field private P:Landroid/widget/ListView;

.field private Q:Lcom/gmail/heagoo/apkeditor/dt;

.field private R:Landroid/widget/LinearLayout;

.field private S:Landroid/view/View;

.field private U:Landroid/view/View;

.field private V:Landroid/view/View;

.field private W:Lcom/gmail/heagoo/apkeditor/bg;

.field private X:Z

.field private Y:Z

.field private Z:Z

.field protected a:Ljava/lang/String;

.field private aA:Ljava/lang/String;

.field private aB:Lcom/gmail/heagoo/apkeditor/gu;

.field private aC:Ljava/lang/String;

.field private aD:Ljava/lang/String;

.field private aE:Ljava/lang/String;

.field private aF:J

.field private aa:Z

.field private ab:I

.field private ad:Landroid/view/View;

.field private ae:Landroid/widget/Button;

.field private af:Landroid/widget/ProgressBar;

.field private ag:Landroid/view/View;

.field private ah:Landroid/widget/TextView;

.field private ai:Landroid/widget/TextView;

.field private aj:Z

.field private ak:Ljava/util/HashMap;

.field private al:Ljava/util/HashMap;

.field private am:Ljava/util/ArrayList;

.field private an:Ljava/util/ArrayList;

.field private ao:Z

.field private ap:Z

.field private aq:I

.field private ar:Ljava/lang/String;

.field private as:Ljava/util/Map;

.field private at:Ljava/util/Map;

.field private au:Ljava/util/Set;

.field private av:Lcom/gmail/heagoo/apkeditor/ac/a;

.field private aw:Lcom/gmail/heagoo/apkeditor/ac/a;

.field private ax:Lcom/gmail/heagoo/apkeditor/ac/a;

.field private ay:Lcom/gmail/heagoo/apkeditor/cy;

.field private az:Ljava/lang/String;

.field protected b:Ljava/lang/String;

.field c:Lcom/gmail/heagoo/common/b;

.field d:Ljava/util/HashMap;

.field e:Lcom/gmail/heagoo/apkeditor/ff;

.field protected f:Lcom/gmail/heagoo/apkeditor/fl;

.field protected g:Landroid/widget/ImageView;

.field protected h:Landroid/widget/ImageView;

.field protected i:Z

.field protected j:Z

.field protected k:Ljava/util/Map;

.field protected l:I

.field protected m:Z

.field private n:Landroid/widget/ImageView;

.field private o:Landroid/widget/TextView;

.field private p:Landroid/widget/TextView;

.field private q:Landroid/widget/RadioButton;

.field private r:Landroid/widget/RadioButton;

.field private s:Landroid/widget/RadioButton;

.field private z:Landroid/widget/LinearLayout;

.method public constructor <init>()V
    .registers 5

    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    iput-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->H:Ljava/util/Stack;

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->X:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Y:Z

    iput-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->i:Z

    iput-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->j:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Z:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aa:Z

    iput v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ab:I

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aj:Z

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ap:Z

    iput v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aq:I

    return-void
.end method

.method public static a(Ljava/util/Set;)La/a/b/a/c;
    .registers 5

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/b/a/c;

    invoke-virtual {v0}, La/a/b/a/c;->a()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1d
    invoke-static {v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c(Ljava/util/Set;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_25
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/b/a/c;

    invoke-virtual {v0}, La/a/b/a/c;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_25

    :goto_3b
    return-object v0

    :cond_3c
    const/4 v0, 0x0

    goto :goto_3b
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Lcom/gmail/heagoo/apkeditor/bg;)Lcom/gmail/heagoo/apkeditor/bg;
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->W:Lcom/gmail/heagoo/apkeditor/bg;

    return-object v0
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Ljava/lang/String;ZLjava/io/File;)Lcommon/types/ActivityState_V1;
    .registers 5

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p3}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;ZLjava/io/File;)Lcommon/types/ActivityState_V1;

    move-result-object v0

    return-object v0
.end method

.method private a(Ljava/lang/String;ZLjava/io/File;)Lcommon/types/ActivityState_V1;
    .registers 10

    new-instance v0, Lcommon/types/ActivityState_V1;

    invoke-direct {v0}, Lcommon/types/ActivityState_V1;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->B:Lcom/gmail/heagoo/apkeditor/gv;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/gv;->a()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_31

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_31

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->X:Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "changedStringValues"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/lang/String;Ljava/lang/Object;)Z

    const-string v1, "changedStringValues_file"

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_31
    iget-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->m:Z

    if-nez v1, :cond_c5

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    if-eqz v1, :cond_c5

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/gmail/heagoo/apkeditor/ff;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "res_current_dir"

    invoke-virtual {v0, v2, v1}, Lcommon/types/ActivityState_V1;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/ff;->b()Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v2}, Lcom/gmail/heagoo/apkeditor/ff;->c()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v3}, Lcom/gmail/heagoo/apkeditor/ff;->d()Ljava/util/Set;

    move-result-object v3

    if-eqz p3, :cond_5c

    invoke-direct {p0, v1, v2, p3}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/util/Map;Ljava/util/Map;Ljava/io/File;)V

    :cond_5c
    if-eqz v1, :cond_7f

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7f

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "res_added"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/lang/String;Ljava/lang/Object;)Z

    const-string v1, "res_added_file"

    invoke-virtual {v0, v1, v4}, Lcommon/types/ActivityState_V1;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7f
    if-eqz v2, :cond_a2

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "res_replaced"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/lang/String;Ljava/lang/Object;)Z

    const-string v2, "res_replaced_file"

    invoke-virtual {v0, v2, v1}, Lcommon/types/ActivityState_V1;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a2
    if-eqz v3, :cond_c5

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_c5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "res_deleted"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/lang/String;Ljava/lang/Object;)Z

    const-string v2, "res_deleted_file"

    invoke-virtual {v0, v2, v1}, Lcommon/types/ActivityState_V1;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "allStringValues"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :cond_df

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    invoke-static {v1, v2}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/lang/String;Ljava/lang/Object;)Z

    :cond_df
    const-string v2, "allStringValues_file"

    invoke-virtual {v0, v2, v1}, Lcommon/types/ActivityState_V1;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "fileEntry2ZipEntry"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :cond_102

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->m:Z

    if-nez v2, :cond_102

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->k:Ljava/util/Map;

    invoke-static {v1, v2}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/lang/String;Ljava/lang/Object;)Z

    :cond_102
    const-string v2, "fileEntry2ZipEntry_file"

    invoke-virtual {v0, v2, v1}, Lcommon/types/ActivityState_V1;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "curConfig"

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "langConfigList"

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->E:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string v1, "stringModified"

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->X:Z

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "manifestModified"

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Y:Z

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "stringParsed"

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Z:Z

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "resourceParsed"

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aa:Z

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "bStringPrepared"

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ap:Z

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "searchTextContent"

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->i:Z

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "searchResSensitive"

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->j:Z

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "curSelectedRadio"

    iget v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ab:I

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putInt(Ljava/lang/String;I)V

    const-string v1, "rotateClickedTimes"

    iget v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aq:I

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putInt(Ljava/lang/String;I)V

    const-string v1, "dex2smaliClicked"

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aj:Z

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "savedParam_extraStr"

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aA:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "savedParam_filePath"

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->az:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "isFullDecoding"

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->m:Z

    invoke-virtual {v0, v1, v2}, Lcommon/types/ActivityState_V1;->putBoolean(Ljava/lang/String;Z)V

    return-object v0
.end method

.method public static a(Ljava/lang/String;)Lcommon/types/ProjectInfo_V1;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/.prj_version"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/ae.prj"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_50

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_50

    :try_start_3c
    new-instance v2, Lcom/gmail/heagoo/common/w;

    invoke-direct {v2, v0}, Lcom/gmail/heagoo/common/w;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/gmail/heagoo/common/w;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    packed-switch v0, :pswitch_data_5e

    :cond_50
    :goto_50
    const/4 v0, 0x0

    :goto_51
    return-object v0

    :pswitch_52
    invoke-static {v1}, Lcom/gmail/heagoo/a/c/a;->j(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcommon/types/ProjectInfo_V1;
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_58} :catch_59

    goto :goto_51

    :catch_59
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_50

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_52
    .end packed-switch
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    return-object p1
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const/4 v3, 0x0

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".apk"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_79

    invoke-virtual {v1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_79

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".apk"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "2.apk"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_79
    :goto_79
    return-object v0

    :cond_7a
    const-string v2, "[1-9][0-9]*\\.apk"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_79

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :try_start_8c
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".apk"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_b6
    .catch Ljava/lang/Exception; {:try_start_8c .. :try_end_b6} :catch_b8

    move-result-object v0

    goto :goto_79

    :catch_b8
    move-exception v1

    goto :goto_79
.end method

.method public static a(Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    const-string v1, "smali/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11

    const-string v1, "smali_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    :cond_11
    const-string v1, ".smali"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_27

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_27
    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2a
    return-object v0
.end method

.method private a(Landroid/os/Bundle;)V
    .registers 5

    new-instance v0, Lcom/gmail/heagoo/apkeditor/ey;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/q;

    invoke-direct {v1, p0, p1}, Lcom/gmail/heagoo/apkeditor/q;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Landroid/os/Bundle;)V

    const/4 v2, -0x1

    invoke-direct {v0, p0, v1, v2}, Lcom/gmail/heagoo/apkeditor/ey;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ey;->show()V

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V
    .registers 4

    const/4 v2, 0x0

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->s()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a()V

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->x()V

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aj:Z

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ad:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_15
    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->n()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->S:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->U:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->V:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Landroid/os/Bundle;)V
    .registers 11

    const-string v0, "allStringValues_file"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gmail/heagoo/a/c/a;->j(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    const-string v0, "changedStringValues_file"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_83

    invoke-static {v0}, Lcom/gmail/heagoo/a/c/a;->j(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->C:Ljava/util/Map;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->C:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_83

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_4a
    :goto_4a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_60
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcommon/types/StringItem;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v8, v2, Lcommon/types/StringItem;->name:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_60

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v2, Lcommon/types/StringItem;->value:Ljava/lang/String;

    goto :goto_4a

    :cond_83
    const-string v0, "fileEntry2ZipEntry_file"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gmail/heagoo/a/c/a;->j(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->k:Ljava/util/Map;

    const-string v0, "curConfig"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    const-string v0, "langConfigList"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->E:Ljava/util/ArrayList;

    const-string v0, "stringModified"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->X:Z

    const-string v0, "manifestModified"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Y:Z

    const-string v0, "stringParsed"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Z:Z

    const-string v0, "resourceParsed"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aa:Z

    const-string v0, "bStringPrepared"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ap:Z

    const-string v0, "searchTextContent"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->i:Z

    const-string v0, "searchResSensitive"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->j:Z

    const-string v0, "curSelectedRadio"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ab:I

    const-string v0, "rotateClickedTimes"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aq:I

    const-string v0, "res_current_dir"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ar:Ljava/lang/String;

    const-string v0, "res_added_file"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_103

    invoke-static {v0}, Lcom/gmail/heagoo/a/c/a;->j(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->as:Ljava/util/Map;

    :cond_103
    const-string v0, "res_replaced_file"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_113

    invoke-static {v0}, Lcom/gmail/heagoo/a/c/a;->j(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->at:Ljava/util/Map;

    :cond_113
    const-string v0, "res_deleted_file"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_123

    invoke-static {v0}, Lcom/gmail/heagoo/a/c/a;->j(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->au:Ljava/util/Set;

    :cond_123
    const-string v0, "dex2smaliClicked"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aj:Z

    const-string v0, "savedParam_extraStr"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aA:Ljava/lang/String;

    const-string v0, "savedParam_filePath"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->az:Ljava/lang/String;

    const-string v0, "isFullDecoding"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->m:Z

    return-void
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e(Z)V

    return-void
.end method

.method private static a(Ljava/io/Closeable;)V
    .registers 2

    if-eqz p0, :cond_5

    :try_start_2
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_6

    :cond_5
    :goto_5
    return-void

    :catch_6
    move-exception v0

    goto :goto_5
.end method

.method private a(Ljava/lang/String;Ljava/util/List;)V
    .registers 8

    invoke-direct {p0, p1, p2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Ljava/lang/String;Ljava/util/List;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->X:Z

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_11
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4a

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :goto_35
    move-object v2, v1

    goto :goto_11

    :cond_37
    if-nez v2, :cond_46

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_46
    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->w()V

    return-void

    :cond_4a
    move-object v1, v2

    goto :goto_35
.end method

.method private a(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .registers 9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/AndroidManifest.xml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_15
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    const/4 v0, 0x1

    :goto_29
    if-eqz v1, :cond_42

    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3b
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_29

    :cond_42
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_48} :catch_49

    :goto_48
    return-void

    :catch_49
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_48
.end method

.method private a(Ljava/util/ArrayList;)V
    .registers 4

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->B:Lcom/gmail/heagoo/apkeditor/gv;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/gmail/heagoo/apkeditor/gv;->a(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method private a(Ljava/util/Map;Ljava/util/Map;Ljava/io/File;)V
    .registers 10

    :try_start_0
    const-string v0, "tmp"

    invoke-static {p0, v0}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_92

    move-result-object v2

    if-eqz p1, :cond_4c

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4c

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_16
    :goto_16
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_16

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_16

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, p3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_16

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    :cond_4c
    if-eqz p2, :cond_93

    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_93

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5c
    :goto_5c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_93

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_5c

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5c

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, p3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_5c

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5c

    :catch_92
    move-exception v0

    :cond_93
    return-void
.end method

.method private static a(Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.DEFAULT"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x0

    const-string v3, "application/com.gmail.heagoo.apkeditor-translate"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_22

    const/4 v0, 0x1

    :cond_22
    return v0
.end method

.method static synthetic a(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Ljava/lang/String;Lcommon/types/ProjectInfo_V1;)Z
    .registers 4

    invoke-static {p1, p2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Lcommon/types/ProjectInfo_V1;)Z

    move-result v0

    return v0
.end method

.method private static a(Ljava/lang/String;Lcommon/types/ProjectInfo_V1;)Z
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/.prj_version"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/ae.prj"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :try_start_26
    const-string v2, "1"

    invoke-static {v0, v2}, Lcom/gmail/heagoo/a/c/a;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1, p1}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/lang/String;Ljava/lang/Object;)Z
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_2e} :catch_30

    move-result v0

    :goto_2f
    return v0

    :catch_30
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v0, 0x0

    goto :goto_2f
.end method

.method static synthetic b(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)Lcom/gmail/heagoo/apkeditor/bg;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->W:Lcom/gmail/heagoo/apkeditor/bg;

    return-object v0
.end method

.method private b(Ljava/util/Map;)Ljava/lang/String;
    .registers 7

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tmp"

    invoke-static {p0, v1}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x8

    invoke-static {v1}, Lcom/gmail/heagoo/common/s;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/io/BufferedOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_63

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/io/BufferedOutputStream;->write([B)V

    const/16 v1, 0xa

    invoke-virtual {v3, v1}, Ljava/io/BufferedOutputStream;->write(I)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/BufferedOutputStream;->write([B)V

    const/16 v0, 0xa

    invoke-virtual {v3, v0}, Ljava/io/BufferedOutputStream;->write(I)V

    goto :goto_2f

    :catch_60
    move-exception v0

    const/4 v0, 0x0

    :goto_62
    return-object v0

    :cond_63
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_66
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_66} :catch_60

    move-object v0, v2

    goto :goto_62
.end method

.method private b(Ljava/lang/String;Ljava/util/List;)V
    .registers 11

    const/4 v7, 0x0

    const-string v0, "strings.xml"

    new-instance v1, La/d/h;

    invoke-direct {v1}, La/d/h;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/res/values"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2f

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    :cond_2f
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    new-instance v3, Ljava/io/OutputStreamWriter;

    invoke-direct {v3, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-interface {v1, v3}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/Writer;)V

    const-string v0, "<?xml version=\"1.0\" encoding=\"utf-8\"?>\n"

    invoke-virtual {v3, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    const-string v0, "<resources>\n"

    invoke-virtual {v3, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_66
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ca

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcommon/types/StringItem;

    const-string v5, "string"

    invoke-interface {v1, v7, v5}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v5, "name"

    iget-object v6, v0, Lcommon/types/StringItem;->name:Ljava/lang/String;

    invoke-interface {v1, v7, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    iget-object v5, v0, Lcommon/types/StringItem;->value:Ljava/lang/String;

    invoke-static {v5}, Lcom/gmail/heagoo/a/c/a;->d(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8d

    const-string v5, "formatted"

    const-string v6, "false"

    invoke-interface {v1, v7, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_8d
    iget-object v5, v0, Lcommon/types/StringItem;->value:Ljava/lang/String;

    const-string v6, "@string/"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_a1

    iget-object v5, v0, Lcommon/types/StringItem;->value:Ljava/lang/String;

    const-string v6, "@android:string/"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b4

    :cond_a1
    iget-object v0, v0, Lcommon/types/StringItem;->value:Ljava/lang/String;

    :goto_a3
    invoke-interface {v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->ignorableWhitespace(Ljava/lang/String;)V

    const-string v0, "string"

    invoke-interface {v1, v7, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    const-string v0, "\n"

    invoke-virtual {v3, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    goto :goto_66

    :cond_b4
    iget-object v5, v0, Lcommon/types/StringItem;->styledValue:Ljava/lang/String;

    if-nez v5, :cond_c3

    iget-object v0, v0, Lcommon/types/StringItem;->value:Ljava/lang/String;

    invoke-static {v0}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gmail/heagoo/a/c/a;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a3

    :cond_c3
    iget-object v0, v0, Lcommon/types/StringItem;->styledValue:Ljava/lang/String;

    invoke-static {v0}, Lcom/gmail/heagoo/a/c/a;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a3

    :cond_ca
    const-string v0, "</resources>\n"

    invoke-virtual {v3, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/OutputStreamWriter;->close()V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    return-void
.end method

.method private b(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .registers 13

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v3, v4

    move-object v2, v4

    :goto_d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2d

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    move-object v3, v0

    goto :goto_d

    :cond_2d
    const-string v6, ""

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e8

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    :goto_3b
    move-object v2, v0

    goto :goto_d

    :cond_3d
    if-nez v2, :cond_60

    if-eqz v3, :cond_e7

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_45
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcommon/types/StringItem;

    new-instance v2, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;

    iget-object v3, v0, Lcommon/types/StringItem;->name:Ljava/lang/String;

    const-string v4, ""

    iget-object v0, v0, Lcommon/types/StringItem;->value:Ljava/lang/String;

    invoke-direct {v2, v3, v4, v0}, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_45

    :cond_60
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    if-eqz v3, :cond_84

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_70
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_84

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcommon/types/StringItem;

    iget-object v7, v0, Lcommon/types/StringItem;->name:Ljava/lang/String;

    iget-object v0, v0, Lcommon/types/StringItem;->value:Ljava/lang/String;

    invoke-interface {v5, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_70

    :cond_84
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_88
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcommon/types/StringItem;

    iget-object v7, v0, Lcommon/types/StringItem;->name:Ljava/lang/String;

    iget-object v0, v0, Lcommon/types/StringItem;->value:Ljava/lang/String;

    invoke-interface {v6, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_88

    :cond_9c
    if-eqz v3, :cond_c2

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_a2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcommon/types/StringItem;

    iget-object v7, v1, Lcommon/types/StringItem;->name:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, v1, Lcommon/types/StringItem;->value:Ljava/lang/String;

    new-instance v8, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;

    invoke-direct {v8, v7, v0, v1}, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a2

    :cond_c2
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_c6
    :goto_c6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcommon/types/StringItem;

    iget-object v3, v0, Lcommon/types/StringItem;->name:Ljava/lang/String;

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_c6

    iget-object v0, v0, Lcommon/types/StringItem;->value:Ljava/lang/String;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;

    invoke-direct {v1, v3, v0, v4}, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c6

    :cond_e7
    return-void

    :cond_e8
    move-object v0, v2

    goto/16 :goto_3b
.end method

.method private b(Ljava/util/List;)V
    .registers 12

    const/4 v7, 0x0

    const/4 v3, 0x0

    const v0, 0x7f070102

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v2, Lcom/gmail/heagoo/apkeditor/ak;

    invoke-direct {v2, p0, p1}, Lcom/gmail/heagoo/apkeditor/ak;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Ljava/util/List;)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/cn;

    const/4 v6, 0x1

    move-object v1, p0

    move-object v4, v3

    move v8, v7

    move-object v9, v3

    invoke-direct/range {v0 .. v9}, Lcom/gmail/heagoo/apkeditor/cn;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/apkeditor/cu;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZLjava/lang/String;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/cn;->show()V

    return-void
.end method

.method public static b(Ljava/lang/String;)Z
    .registers 2

    const-string v0, ".jpg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, ".png"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string v0, ".9.png"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1a

    :cond_18
    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method private static c(Ljava/util/Set;)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-r"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "*****realQualifier="

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v1, v0

    :goto_42
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_55

    :goto_54
    return-object v0

    :cond_55
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5d

    move-object v1, v0

    goto :goto_42

    :cond_5d
    const-string v5, ""

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_69

    if-nez v1, :cond_69

    :goto_67
    move-object v1, v0

    goto :goto_42

    :cond_69
    move-object v0, v1

    goto :goto_67

    :cond_6b
    move-object v0, v1

    goto :goto_54
.end method

.method static synthetic c(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V
    .registers 4

    new-instance v0, Lcom/gmail/heagoo/apkeditor/ey;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/ap;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/ap;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    const/4 v2, -0x1

    invoke-direct {v0, p0, v1, v2}, Lcom/gmail/heagoo/apkeditor/ey;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ey;->show()V

    return-void
.end method

.method private c(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    const/4 v4, 0x0

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aget-object v1, v0, v1

    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_69

    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int v0, v1, v0

    invoke-virtual {p1, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_29
    if-eqz v0, :cond_65

    const-string v1, "/APKEDITOR.xcrhfvke"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_65

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x12

    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x8

    invoke-static {v2}, Lcom/gmail/heagoo/common/s;->a(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_6b

    move-object p1, v0

    :cond_65
    :goto_65
    invoke-virtual {p0, p1, p2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_69
    move-object v0, p1

    goto :goto_29

    :cond_6b
    const-string v0, "DEBUG"

    const-string v1, "file rename error."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_65
.end method

.method static synthetic d(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)Lcom/gmail/heagoo/apkeditor/dt;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Q:Lcom/gmail/heagoo/apkeditor/dt;

    return-object v0
.end method

.method private d(Z)V
    .registers 7

    const/4 v1, 0x1

    const-class v2, Lcom/gmail/heagoo/apkeditor/ApkComposeService;

    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const v3, 0x7fffffff

    invoke-virtual {v0, v3}, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_16
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningServiceInfo;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    iget-object v0, v0, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    move v0, v1

    :goto_33
    if-eqz v0, :cond_47

    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/gmail/heagoo/apkeditor/ApkComposeService;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    new-instance v2, Lcom/gmail/heagoo/apkeditor/au;

    invoke-direct {v2, p0, p1}, Lcom/gmail/heagoo/apkeditor/au;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Z)V

    invoke-virtual {p0, v0, v2, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    :goto_44
    return-void

    :cond_45
    const/4 v0, 0x0

    goto :goto_33

    :cond_47
    invoke-direct {p0, p1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e(Z)V

    goto :goto_44
.end method

.method static synthetic e(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V
    .registers 4

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0701f0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f07021f

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private e(Z)V
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/ApkEditorMaster"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_29

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    :cond_29
    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingActivity;->d(Landroid/content/Context;)I

    move-result v0

    packed-switch v0, :pswitch_data_130

    :pswitch_30
    if-eqz p1, :cond_120

    const-string v0, "gen_signed"

    :goto_34
    invoke-static {v0}, Lcom/gmail/heagoo/common/h;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    invoke-static {v2, v1, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/gmail/heagoo/apkeditor/ApkComposeService;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "decodeRootPath"

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->m:Z

    if-nez v2, :cond_57

    const-string v2, "srcApkPath"

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    :cond_57
    const-string v2, "targetApkPath"

    invoke-static {v1, v2, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v2, "stringModified"

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->X:Z

    if-eqz v0, :cond_124

    const-string v0, "true"

    :goto_64
    invoke-static {v1, v2, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v2, "manifestModified"

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Y:Z

    if-eqz v0, :cond_128

    const-string v0, "true"

    :goto_6f
    invoke-static {v1, v2, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v2, "resFileModified"

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ao:Z

    if-eqz v0, :cond_12c

    const-string v0, "true"

    :goto_7a
    invoke-static {v1, v2, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const-string v0, "modifiedSmaliFolders"

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->an:Ljava/util/ArrayList;

    invoke-static {v1, v0, v2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/util/ArrayList;)Landroid/os/Bundle;

    const-string v0, "addedFiles"

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ak:Ljava/util/HashMap;

    invoke-static {v1, v0, v2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/util/Map;)V

    const-string v0, "deletedFiles"

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->am:Ljava/util/ArrayList;

    invoke-static {v1, v0, v2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/util/ArrayList;)Landroid/os/Bundle;

    const-string v0, "replacedFiles"

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->al:Ljava/util/HashMap;

    invoke-static {v1, v0, v2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/util/Map;)V

    const-string v0, "signAPK"

    invoke-static {v1, v0, p1}, Lcom/gmail/heagoo/a/c/a;->b(Landroid/content/Intent;Ljava/lang/String;Z)Landroid/os/Bundle;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->k:Ljava/util/Map;

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "fileEntry2ZipEntry"

    invoke-static {v1, v2, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gmail/heagoo/apkeditor/ApkComposeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :pswitch_b8
    if-eqz p1, :cond_d3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v2, v2, Lcom/gmail/heagoo/common/b;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "_signed"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_34

    :cond_d3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v2, v2, Lcom/gmail/heagoo/common/b;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "_unsigned"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_34

    :pswitch_ec
    if-eqz p1, :cond_107

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v2, v2, Lcom/gmail/heagoo/common/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "_signed"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_34

    :cond_107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v2, v2, Lcom/gmail/heagoo/common/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "_unsigned"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_34

    :cond_120
    const-string v0, "gen_unsigned"

    goto/16 :goto_34

    :cond_124
    const-string v0, "false"

    goto/16 :goto_64

    :cond_128
    const-string v0, "false"

    goto/16 :goto_6f

    :cond_12c
    const-string v0, "false"

    goto/16 :goto_7a

    :pswitch_data_130
    .packed-switch 0x0
        :pswitch_b8
        :pswitch_30
        :pswitch_ec
    .end packed-switch
.end method

.method static synthetic f(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->s()V

    return-void
.end method

.method static synthetic g(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->x()V

    return-void
.end method

.method static synthetic h(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->S:Landroid/view/View;

    return-object v0
.end method

.method private j(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const/4 v3, -0x1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v3, :cond_4c

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :goto_f
    const-string v1, ""

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_1e

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    :cond_1e
    :try_start_1e
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->k:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tmp"

    invoke-static {p0, v3}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "APKEDITOR.xcrhfvke"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_51

    :goto_45
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    invoke-static {v2, v0, v1}, La/a/b/a/a/x;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_4a} :catch_4e

    move-object v0, v1

    :goto_4b
    return-object v0

    :cond_4c
    move-object v0, p1

    goto :goto_f

    :catch_4e
    move-exception v0

    const/4 v0, 0x0

    goto :goto_4b

    :cond_51
    move-object v0, p1

    goto :goto_45
.end method

.method static synthetic j(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method static synthetic k(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->U:Landroid/view/View;

    return-object v0
.end method

.method static synthetic l(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->V:Landroid/view/View;

    return-object v0
.end method

.method static synthetic m(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)Ljava/util/ArrayList;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->E:Ljava/util/ArrayList;

    return-object v0
.end method

.method private n()V
    .registers 4

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->i:Z

    if-eqz v0, :cond_19

    const v0, 0x7f020121

    :goto_7
    iget-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->j:Z

    if-eqz v1, :cond_1d

    const v1, 0x7f0200c3

    :goto_e
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->g:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void

    :cond_19
    const v0, 0x7f020123

    goto :goto_7

    :cond_1d
    const v1, 0x7f0200c1

    goto :goto_e
.end method

.method static synthetic n(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->u()V

    return-void
.end method

.method private o()Z
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v1, "com.gmail.heagoo.publish_channel"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "amazon"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1b} :catch_1d

    move-result v0

    :goto_1c
    return v0

    :catch_1d
    move-exception v0

    const/4 v0, 0x0

    goto :goto_1c
.end method

.method private p()V
    .registers 13

    const/4 v4, -0x1

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->B:Lcom/gmail/heagoo/apkeditor/gv;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/gv;->a()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_12f

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12f

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->X:Z

    :try_start_12
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const-string v2, "strings.xml"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "/res/values"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_5b

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    :cond_5b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v1, Lcom/gmail/heagoo/common/w;

    invoke-direct {v1, v6}, Lcom/gmail/heagoo/common/w;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/gmail/heagoo/common/w;->a()Ljava/util/List;

    move-result-object v7

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    const/4 v3, 0x0

    move v2, v4

    :goto_87
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_f3

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v10, "<string name=\""

    invoke-virtual {v1, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v10

    if-ne v10, v4, :cond_a2

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v3

    :goto_9f
    add-int/lit8 v3, v1, 0x1

    goto :goto_87

    :cond_a2
    add-int/lit8 v10, v10, 0xe

    const/16 v11, 0x22

    invoke-virtual {v1, v11, v10}, Ljava/lang/String;->indexOf(II)I

    move-result v11

    if-ne v11, v4, :cond_b1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v3

    goto :goto_9f

    :cond_b1
    invoke-virtual {v1, v10, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_ee

    const/4 v11, 0x0

    invoke-static {v10, v2, v11}, Lcommon/types/StringItem;->toString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v9, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v2, "</string>"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f1

    :cond_d0
    add-int/lit8 v3, v3, 0x1

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_f1

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "</string>"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d0

    move v1, v3

    :goto_e7
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    goto :goto_9f

    :cond_ee
    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f1
    move v1, v3

    goto :goto_e7

    :cond_f3
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_fb
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_126

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v9, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_123

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    add-int/lit8 v2, v2, 0x1

    const/4 v10, 0x0

    invoke-static {v1, v0, v10}, Lcommon/types/StringItem;->toString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_123
    move v0, v2

    move v2, v0

    goto :goto_fb

    :cond_126
    invoke-static {v6, v8}, Lcom/gmail/heagoo/common/h;->a(Ljava/lang/String;Ljava/util/List;)V
    :try_end_129
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_129} :catch_12b

    goto/16 :goto_1a

    :catch_12b
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_12f
    return-void
.end method

.method private q()V
    .registers 6

    const/4 v4, 0x4

    const/4 v3, 0x0

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->R:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->O:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->z:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->F:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ab:I

    packed-switch v0, :pswitch_data_4e

    :goto_1c
    return-void

    :pswitch_1d
    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Z:Z

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->z:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1c

    :cond_27
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->R:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1c

    :pswitch_2d
    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aa:Z

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->F:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1c

    :cond_37
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->R:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1c

    :pswitch_3d
    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aa:Z

    if-eqz v0, :cond_47

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->O:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1c

    :cond_47
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->R:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1c

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_2d
        :pswitch_3d
    .end packed-switch
.end method

.method private r()Z
    .registers 9

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->W:Lcom/gmail/heagoo/apkeditor/bg;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/bg;->a()La/a/b/a/e;

    move-result-object v0

    if-nez v0, :cond_11

    const/4 v0, 0x0

    :goto_10
    return v0

    :cond_11
    invoke-virtual {v0}, La/a/b/a/e;->a()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_19
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/b/a/f;

    const-string v1, "string"

    invoke-virtual {v0}, La/a/b/a/f;->h()La/a/b/a/i;

    move-result-object v2

    invoke-virtual {v2}, La/a/b/a/i;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-virtual {v0}, La/a/b/a/f;->f()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, La/a/b/a/f;->b()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_45
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/Map$Entry;

    const/4 v3, 0x0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/b/a/c;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/a/b/a/g;

    invoke-virtual {v1}, La/a/b/a/g;->d()La/a/b/a/a/w;

    move-result-object v2

    instance-of v1, v2, La/a/b/a/a/s;

    if-nez v1, :cond_a3

    instance-of v1, v2, La/a/b/a/a/t;

    if-eqz v1, :cond_a3

    move-object v1, v2

    check-cast v1, La/a/b/a/a/t;

    invoke-virtual {v1}, La/a/b/a/a/t;->n()Z

    move-result v7

    if-eqz v7, :cond_78

    invoke-virtual {v1}, La/a/b/a/a/t;->l()Ljava/lang/String;

    move-result-object v3

    :cond_78
    invoke-virtual {v1}, La/a/b/a/a/t;->m()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_82

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_82
    :goto_82
    new-instance v2, Lcommon/types/StringItem;

    invoke-direct {v2, v5, v1, v3}, Lcommon/types/StringItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, La/a/b/a/c;->a()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    if-nez v0, :cond_9f

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    invoke-virtual {v3, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9f
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_45

    :cond_a3
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_82

    :cond_a8
    const/4 v0, 0x1

    goto/16 :goto_10
.end method

.method private s()V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->B:Lcom/gmail/heagoo/apkeditor/gv;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->C:Ljava/util/Map;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->B:Lcom/gmail/heagoo/apkeditor/gv;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->C:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/gv;->a(Ljava/util/Map;)V

    :cond_f
    const v0, 0x7f0d0096

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/gmail/heagoo/apkeditor/y;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/y;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0098

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_2e
    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->v()V

    const v0, 0x7f0d006d

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Z:Z

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->q()V

    return-void

    :cond_42
    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->t()Z

    move-result v1

    if-eqz v1, :cond_4c

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2e

    :cond_4c
    new-instance v1, Lcom/gmail/heagoo/apkeditor/z;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/z;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2e
.end method

.method private t()Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "apkeditor.translate"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_b} :catch_d

    const/4 v0, 0x1

    :goto_c
    return v0

    :catch_d
    move-exception v1

    goto :goto_c
.end method

.method private u()V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c(Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "********BEST*********"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/util/ArrayList;)V

    return-void
.end method

.method private v()V
    .registers 8

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    if-nez v0, :cond_6

    :cond_5
    :goto_5
    return-void

    :cond_6
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c(Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    :cond_16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->E:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    new-array v4, v0, [Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_39
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, La/d/i;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v5, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_39

    :cond_50
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v3, v2

    :goto_58
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    aput-object v1, v4, v2

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->E:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a8

    move v0, v2

    :goto_7b
    add-int/lit8 v2, v2, 0x1

    move v3, v0

    goto :goto_58

    :cond_7f
    const v0, 0x7f0d0097

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    if-eqz v0, :cond_5

    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090008

    invoke-direct {v1, p0, v2, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v2, 0x1090009

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    new-instance v1, Lcom/gmail/heagoo/apkeditor/ab;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/ab;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setSelection(I)V

    goto/16 :goto_5

    :cond_a8
    move v0, v3

    goto :goto_7b
.end method

.method private w()V
    .registers 1

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->v()V

    return-void
.end method

.method private x()V
    .registers 9

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ar:Ljava/lang/String;

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ar:Ljava/lang/String;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8a

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ar:Ljava/lang/String;

    :goto_10
    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->m:Z

    if-eqz v0, :cond_8d

    const/4 v2, 0x0

    :goto_15
    new-instance v0, Lcom/gmail/heagoo/apkeditor/ff;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    iget-object v5, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->k:Ljava/util/Map;

    new-instance v6, Lcom/gmail/heagoo/apkeditor/ac;

    invoke-direct {v6, p0}, Lcom/gmail/heagoo/apkeditor/ac;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    move-object v1, p0

    move-object v7, p0

    invoke-direct/range {v0 .. v7}, Lcom/gmail/heagoo/apkeditor/ff;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/io/FilenameFilter;Lcom/gmail/heagoo/apkeditor/fn;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->as:Ljava/util/Map;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->au:Ljava/util/Set;

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->at:Ljava/util/Map;

    invoke-virtual {v0, v1, v2, v3}, Lcom/gmail/heagoo/apkeditor/ff;->a(Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->G:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->G:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->G:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/dt;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/AndroidManifest.xml"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1, p0}, Lcom/gmail/heagoo/apkeditor/dt;-><init>(Landroid/app/Activity;Ljava/lang/String;Lcom/gmail/heagoo/apkeditor/cz;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Q:Lcom/gmail/heagoo/apkeditor/dt;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->P:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Q:Lcom/gmail/heagoo/apkeditor/dt;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->P:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Q:Lcom/gmail/heagoo/apkeditor/dt;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->P:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Q:Lcom/gmail/heagoo/apkeditor/dt;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->f:Lcom/gmail/heagoo/apkeditor/fl;

    if-eqz v0, :cond_83

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ar:Ljava/lang/String;

    if-eqz v0, :cond_83

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->f:Lcom/gmail/heagoo/apkeditor/fl;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ar:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/fl;->a(Ljava/lang/String;)V

    :cond_83
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aa:Z

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->q()V

    return-void

    :cond_8a
    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    goto :goto_10

    :cond_8d
    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    goto :goto_15
.end method

.method public final a(Lcom/gmail/heagoo/apkeditor/dj;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    return-object v0
.end method

.method protected final a()V
    .registers 3

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->q:Landroid/widget/RadioButton;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/as;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/as;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->r:Landroid/widget/RadioButton;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/at;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/at;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->s:Landroid/widget/RadioButton;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/r;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/r;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0094

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->V:Landroid/view/View;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->V:Landroid/view/View;

    new-instance v1, Lcom/gmail/heagoo/apkeditor/s;

    invoke-direct {v1, p0}, Lcom/gmail/heagoo/apkeditor/s;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0093

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->U:Landroid/view/View;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->U:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0091

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->S:Landroid/view/View;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->S:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected final a(I)V
    .registers 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/ff;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/b/a;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Lcom/gmail/heagoo/apkeditor/gu;)V

    return-void
.end method

.method public final a(Lcom/gmail/heagoo/apkeditor/cy;)V
    .registers 5

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ay:Lcom/gmail/heagoo/apkeditor/cy;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/f/a;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-direct {v0, p0, v1, v2, p0}, Lcom/gmail/heagoo/apkeditor/f/a;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/gmail/heagoo/apkeditor/f/b;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/f/a;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aj:Z

    return-void
.end method

.method public final a(Ljava/lang/String;I)V
    .registers 7

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v0, p1}, Lcom/gmail/heagoo/apkeditor/ff;->c(Ljava/lang/String;)V

    if-lez p2, :cond_30

    const/4 v1, 0x0

    const/4 v0, 0x0

    move-object v2, v1

    move v1, v0

    :goto_b
    if-ge v1, p2, :cond_19

    :try_start_d
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->H:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/d/e;

    add-int/lit8 v1, v1, 0x1

    move-object v2, v0

    goto :goto_b

    :cond_19
    if-eqz v2, :cond_30

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->G:Landroid/widget/ListView;

    iget-object v0, v2, La/d/e;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v0, v2, La/d/e;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v3, v0}, Landroid/widget/ListView;->setSelectionFromTop(II)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_30} :catch_31

    :cond_30
    :goto_30
    return-void

    :catch_31
    move-exception v0

    goto :goto_30
.end method

.method protected final a(Ljava/lang/String;Lcom/gmail/heagoo/apkeditor/gu;)V
    .registers 13

    const/4 v6, 0x0

    const/4 v5, 0x0

    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2e

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    :goto_1b
    new-instance v0, Lcom/gmail/heagoo/apkeditor/cn;

    new-instance v2, Lcom/gmail/heagoo/apkeditor/al;

    invoke-direct {v2, p0, p2, v3}, Lcom/gmail/heagoo/apkeditor/al;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Lcom/gmail/heagoo/apkeditor/gu;Ljava/lang/String;)V

    const/4 v8, 0x1

    move-object v1, p0

    move-object v4, p1

    move v7, v6

    move-object v9, v5

    invoke-direct/range {v0 .. v9}, Lcom/gmail/heagoo/apkeditor/cn;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/apkeditor/cu;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZLjava/lang/String;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/cn;->show()V

    return-void

    :cond_2e
    move-object v3, v5

    goto :goto_1b
.end method

.method protected final a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    if-nez p2, :cond_e

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    :cond_e
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v0, p2, p1}, Lcom/gmail/heagoo/apkeditor/ff;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Lcom/gmail/heagoo/apkeditor/gu;)V
    .registers 4

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->az:Ljava/lang/String;

    iput-object p2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aA:Ljava/lang/String;

    iput-object p3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aB:Lcom/gmail/heagoo/apkeditor/gu;

    return-void
.end method

.method protected final a(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;ZZ)V
    .registers 12

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aw:Lcom/gmail/heagoo/apkeditor/ac/a;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aw:Lcom/gmail/heagoo/apkeditor/ac/a;

    invoke-virtual {v0, p1}, Lcom/gmail/heagoo/apkeditor/ac/a;->a(Ljava/lang/String;)V

    :cond_9
    if-eqz p4, :cond_19

    new-instance v0, Lcom/gmail/heagoo/apkeditor/fo;

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p1

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/gmail/heagoo/apkeditor/fo;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Z)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/fo;->show()V

    :goto_18
    return-void

    :cond_19
    new-instance v0, Lcom/gmail/heagoo/apkeditor/fv;

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p1

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/gmail/heagoo/apkeditor/fv;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Z)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/fv;->show()V

    goto :goto_18
.end method

.method protected final a(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 10

    const/16 v5, 0x3ea

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    move-object v0, p2

    :goto_c
    const-string v1, ".xml"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_65

    const-string v1, "xml.xml"

    move-object v2, v1

    :goto_17
    if-eqz v2, :cond_116

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/ff;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_e0

    if-eqz p3, :cond_c9

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_e0

    const v1, 0x7f0701f6

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_40
    :goto_40
    return-void

    :cond_41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_65
    const-string v1, ".smali"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_71

    const-string v1, "smali.xml"

    move-object v2, v1

    goto :goto_17

    :cond_71
    const-string v1, ".html"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_81

    const-string v1, ".htm"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_85

    :cond_81
    const-string v1, "html.xml"

    move-object v2, v1

    goto :goto_17

    :cond_85
    const-string v1, ".css"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_91

    const-string v1, "css.xml"

    move-object v2, v1

    goto :goto_17

    :cond_91
    const-string v1, ".java"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9e

    const-string v1, "java.xml"

    move-object v2, v1

    goto/16 :goto_17

    :cond_9e
    const-string v1, ".json"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ab

    const-string v1, "json.xml"

    move-object v2, v1

    goto/16 :goto_17

    :cond_ab
    const-string v1, ".txt"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b8

    const-string v1, "txt.xml"

    move-object v2, v1

    goto/16 :goto_17

    :cond_b8
    const-string v1, ".js"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c5

    const-string v1, "js.xml"

    move-object v2, v1

    goto/16 :goto_17

    :cond_c5
    const/4 v1, 0x0

    move-object v2, v1

    goto/16 :goto_17

    :cond_c9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_e0
    const-string v3, "res/values/colors.xml"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_fa

    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/gmail/heagoo/apkeditor/ColorXmlActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "xmlPath"

    invoke-static {v0, v2, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_40

    :cond_fa
    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    invoke-static {p0, v1, v3}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v3, "syntaxFileName"

    invoke-static {v1, v3, v2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    if-eqz p2, :cond_10c

    const-string v2, "displayFileName"

    invoke-static {v1, v2, p2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    :cond_10c
    const-string v2, "extraString"

    invoke-static {v1, v2, v0}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    invoke-virtual {p0, v1, v4}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_40

    :cond_116
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/ff;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_124

    if-eqz p3, :cond_14e

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_124
    :goto_124
    if-eqz v1, :cond_40

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aD:Ljava/lang/String;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aE:Ljava/lang/String;

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aF:J

    const-string v0, ".png"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_171

    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/gmail/heagoo/pngeditor/PngEditActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "filePath"

    invoke-static {v0, v2, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    invoke-virtual {p0, v0, v5}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_40

    :cond_14e
    invoke-static {p2}, Lcom/gmail/heagoo/apkeditor/ff;->b(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_159

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_124

    :cond_159
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_124

    :cond_171
    invoke-static {p0, v1, v5}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/app/Activity;Ljava/lang/String;I)V

    goto/16 :goto_40
.end method

.method protected final a(Ljava/util/List;)V
    .registers 10

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v0, v2}, Lcom/gmail/heagoo/apkeditor/ff;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_14
    :goto_14
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_88

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_14

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/b/a;

    new-instance v5, Lcom/gmail/heagoo/apkeditor/cg;

    invoke-direct {v5}, Lcom/gmail/heagoo/apkeditor/cg;-><init>()V

    iget-boolean v6, v0, Lcom/gmail/heagoo/b/a;->c:Z

    if-eqz v6, :cond_6c

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v0, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/gmail/heagoo/apkeditor/cg;->a:Ljava/lang/String;

    :goto_60
    iget-boolean v6, v0, Lcom/gmail/heagoo/b/a;->c:Z

    iput-boolean v6, v5, Lcom/gmail/heagoo/apkeditor/cg;->c:Z

    iget-boolean v0, v0, Lcom/gmail/heagoo/b/a;->b:Z

    iput-boolean v0, v5, Lcom/gmail/heagoo/apkeditor/cg;->b:Z

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_6c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v0, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/gmail/heagoo/apkeditor/cg;->a:Ljava/lang/String;

    goto :goto_60

    :cond_88
    invoke-direct {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Ljava/util/List;)V

    return-void
.end method

.method public final a(Ljava/util/Map;)V
    .registers 4

    iput-object p1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->k:Ljava/util/Map;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/v;

    invoke-direct {v0, p0, p1}, Lcom/gmail/heagoo/apkeditor/v;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Ljava/util/Map;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/v;->start()V

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ap:Z

    if-nez v0, :cond_22

    const/4 v0, 0x1

    :goto_f
    iget-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ap:Z

    if-nez v1, :cond_19

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->r()Z

    move-result v1

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ap:Z

    :cond_19
    new-instance v1, Lcom/gmail/heagoo/apkeditor/w;

    invoke-direct {v1, p0, v0}, Lcom/gmail/heagoo/apkeditor/w;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Z)V

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_22
    const/4 v0, 0x0

    goto :goto_f
.end method

.method public final a(Z)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Y:Z

    if-eqz p1, :cond_b

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Q:Lcom/gmail/heagoo/apkeditor/dt;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/dt;->a()V

    :goto_a
    return-void

    :cond_b
    new-instance v0, Lcom/gmail/heagoo/apkeditor/aq;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/aq;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_a
.end method

.method public final a(ZLjava/lang/String;Ljava/lang/String;)V
    .registers 11

    const/4 v6, 0x0

    const/16 v5, 0x8

    const/4 v4, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ay:Lcom/gmail/heagoo/apkeditor/cy;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ay:Lcom/gmail/heagoo/apkeditor/cy;

    invoke-interface {v0}, Lcom/gmail/heagoo/apkeditor/cy;->a()V

    iput-object v6, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ay:Lcom/gmail/heagoo/apkeditor/cy;

    :cond_11
    if-eqz p1, :cond_7a

    if-eqz p3, :cond_6b

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ah:Landroid/widget/TextView;

    const v3, 0x7f070124

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v3, 0x7f070139

    invoke-virtual {p0, v3}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ai:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ai:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    move v0, v1

    :goto_46
    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ae:Landroid/widget/Button;

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->af:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v4}, Landroid/widget/ProgressBar;->setVisibility(I)V

    if-eqz v0, :cond_9a

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ag:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_57
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v0, v6}, Lcom/gmail/heagoo/apkeditor/ff;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/decoded"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6a

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/ff;->c(Ljava/lang/String;)V

    :cond_6a
    return-void

    :cond_6b
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ah:Landroid/widget/TextView;

    const v3, 0x7f070123

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ai:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    move v0, v2

    goto :goto_46

    :cond_7a
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ah:Landroid/widget/TextView;

    const v3, 0x7f070079

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ai:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p2, :cond_90

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ai:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move v0, v1

    goto :goto_46

    :cond_90
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ai:Landroid/widget/TextView;

    const v3, 0x7f070130

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    move v0, v1

    goto :goto_46

    :cond_9a
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ad:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f070187

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_57
.end method

.method protected final b()V
    .registers 8

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/MainActivity;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1b

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f07021f

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f0701f1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :goto_1a
    return-void

    :cond_1b
    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->p()V

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingActivity;->f(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ff;->b()Ljava/util/Map;

    move-result-object v4

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ff;->c()Ljava/util/Map;

    move-result-object v5

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ff;->d()Ljava/util/Set;

    move-result-object v6

    new-instance v0, Lcom/gmail/heagoo/apkeditor/fc;

    iget-boolean v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->X:Z

    iget-boolean v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Y:Z

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/gmail/heagoo/apkeditor/fc;-><init>(Landroid/content/Context;ZZLjava/util/Map;Ljava/util/Map;Ljava/util/Set;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/fc;->a()V

    goto :goto_1a

    :cond_44
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Z)V

    goto :goto_1a
.end method

.method protected final b(I)V
    .registers 12

    const/4 v3, 0x0

    const/4 v6, 0x1

    const v0, 0x7f070105

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/ff;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/gmail/heagoo/b/a;

    new-instance v2, Lcom/gmail/heagoo/apkeditor/am;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/apkeditor/am;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    new-instance v0, Lcom/gmail/heagoo/apkeditor/cn;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "/"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v1, v1, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v8, 0x0

    move-object v1, p0

    move v7, v6

    move-object v9, v3

    invoke-direct/range {v0 .. v9}, Lcom/gmail/heagoo/apkeditor/cn;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/apkeditor/cu;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZLjava/lang/String;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/cn;->show()V

    return-void
.end method

.method protected final b(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    const/4 v2, 0x0

    :try_start_1
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_6} :catch_15
    .catchall {:try_start_1 .. :try_end_6} :catchall_21

    :try_start_6
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_b} :catch_33
    .catchall {:try_start_6 .. :try_end_b} :catchall_2a

    :try_start_b
    invoke-static {v3, v1}, Lcom/gmail/heagoo/a/c/a;->b(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_e} :catch_37
    .catchall {:try_start_b .. :try_end_e} :catchall_2c

    invoke-static {v3}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/io/Closeable;)V

    invoke-static {v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/io/Closeable;)V

    :goto_14
    return-void

    :catch_15
    move-exception v0

    move-object v1, v2

    :goto_17
    :try_start_17
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_2f

    invoke-static {v2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/io/Closeable;)V

    invoke-static {v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/io/Closeable;)V

    goto :goto_14

    :catchall_21
    move-exception v0

    move-object v3, v2

    :goto_23
    invoke-static {v3}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/io/Closeable;)V

    invoke-static {v2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/io/Closeable;)V

    throw v0

    :catchall_2a
    move-exception v0

    goto :goto_23

    :catchall_2c
    move-exception v0

    move-object v2, v1

    goto :goto_23

    :catchall_2f
    move-exception v0

    move-object v3, v2

    move-object v2, v1

    goto :goto_23

    :catch_33
    move-exception v0

    move-object v1, v2

    move-object v2, v3

    goto :goto_17

    :catch_37
    move-exception v0

    move-object v2, v3

    goto :goto_17
.end method

.method public b(Ljava/util/Set;)V
    .registers 6

    const/4 v1, 0x1

    const/16 v3, 0x8

    const/4 v2, 0x0

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3e

    move v0, v1

    :goto_b
    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->I:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->L:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->J:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->M:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0700bc

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->N:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_3d
    return-void

    :cond_3e
    move v0, v2

    goto :goto_b

    :cond_40
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->J:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->M:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->I:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->L:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_3d
.end method

.method protected final b(Z)V
    .registers 10

    const/4 v7, 0x1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ao:Z

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/res"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gmail/heagoo/common/h;->b(Ljava/io/File;)J

    move-result-wide v0

    const-string v3, "DEBUG"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "resModifyTime="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/AndroidManifest.xml"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gmail/heagoo/common/h;->b(Ljava/io/File;)J

    move-result-wide v0

    const-string v3, "DEBUG"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "manifestTime="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ff;->b()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/ff;->c()Ljava/util/Map;

    move-result-object v3

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/ff;->d()Ljava/util/Set;

    move-result-object v4

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ak:Ljava/util/HashMap;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->al:Ljava/util/HashMap;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->am:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_9c
    :goto_9c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v6, "res/"

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_d0

    iget-boolean v6, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ao:Z

    if-nez v6, :cond_c2

    invoke-static {v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c2

    iput-boolean v7, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ao:Z

    :cond_c2
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ak:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v6, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9c

    :cond_d0
    invoke-static {v1, v2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_9c

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ak:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v6, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9c

    :cond_e4
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_ec
    :goto_ec
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_134

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v5, "res/"

    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_120

    iget-boolean v5, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ao:Z

    if-nez v5, :cond_112

    invoke-static {v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_112

    iput-boolean v7, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ao:Z

    :cond_112
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->al:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v5, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ec

    :cond_120
    invoke-static {v1, v2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_ec

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->al:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v5, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ec

    :cond_134
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_138
    :goto_138
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "res/"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_15e

    iget-boolean v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ao:Z

    if-nez v3, :cond_158

    invoke-static {v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_158

    iput-boolean v7, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ao:Z

    :cond_158
    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->am:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_138

    :cond_15e
    invoke-static {v0, v2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_138

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->am:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_138

    :cond_16a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->an:Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_175
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_187

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->an:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_175

    :cond_187
    invoke-direct {p0, p1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d(Z)V

    return-void
.end method

.method protected final c()V
    .registers 3

    const/4 v1, 0x2

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ab:I

    if-eq v0, v1, :cond_a

    iput v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ab:I

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->q()V

    :cond_a
    return-void
.end method

.method public final c(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/ff;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1, v0, p1}, Lcom/gmail/heagoo/apkeditor/ff;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final c(Z)V
    .registers 3

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->r()Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ap:Z

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ap:Z

    if-eqz v0, :cond_12

    new-instance v0, Lcom/gmail/heagoo/apkeditor/u;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/u;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_12
    return-void
.end method

.method protected final d()V
    .registers 6

    const/4 v4, 0x1

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ab:I

    if-ne v0, v4, :cond_6

    :cond_5
    :goto_5
    return-void

    :cond_6
    iput v4, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ab:I

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->q()V

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aj:Z

    if-nez v0, :cond_5

    const-string v0, "HideSmaliMsgShown"

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-gtz v2, :cond_5

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingActivity;->e(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_5

    const v3, 0x7f070090

    invoke-static {p0, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_5
.end method

.method public final d(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/ff;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/gmail/heagoo/apkeditor/ey;

    new-instance v2, Lcom/gmail/heagoo/apkeditor/t;

    invoke-direct {v2, p0, p1, v0}, Lcom/gmail/heagoo/apkeditor/t;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    invoke-direct {v1, p0, v2, v0}, Lcom/gmail/heagoo/apkeditor/ey;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/fa;I)V

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/ey;->show()V

    return-void
.end method

.method protected final e()V
    .registers 2

    iget v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ab:I

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    iput v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ab:I

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->q()V

    :cond_a
    return-void
.end method

.method public final e(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/gmail/heagoo/apkeditor/x;

    invoke-direct {v0, p0, p1}, Lcom/gmail/heagoo/apkeditor/x;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected final editorSwitch(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 10

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingActivity;->extEditor(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_c8

    const-string v1, "colors.xml"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    goto/16 :goto_c8

    :cond_10
    const-string v1, ".xml"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5e

    const-string v1, ".smali"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5e

    const-string v1, ".html"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5e

    const-string v1, ".htm"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5e

    const-string v1, ".css"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5e

    const-string v1, ".java"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5e

    const-string v1, ".json"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5e

    const-string v1, ".txt"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5e

    const-string v1, ".js"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_59

    goto :goto_5e

    :cond_59
    invoke-virtual {p0, p1, p2, p3}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    goto/16 :goto_cb

    :cond_5e
    :goto_5e
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "/"

    if-eqz v1, :cond_6a

    move-object v1, p2

    goto :goto_88

    :cond_6a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_88
    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v3, v1}, Lcom/gmail/heagoo/apkeditor/ff;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_b1

    if-eqz p3, :cond_97

    :goto_92
    invoke-direct {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_b0

    :cond_97
    invoke-static {p2}, Lcom/gmail/heagoo/apkeditor/ff;->b(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9e

    goto :goto_92

    :cond_9e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_b0
    move-object v3, v2

    :cond_b1
    if-eqz v3, :cond_c7

    iput-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aD:Ljava/lang/String;

    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aE:Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aF:J

    const/16 v2, 0x3ea

    invoke-static {p0, v3, v2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/app/Activity;Ljava/lang/String;I)V

    :cond_c7
    goto :goto_cb

    :cond_c8
    :goto_c8
    invoke-virtual {p0, p1, p2, p3}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    :goto_cb
    return-void
.end method

.method protected final f()V
    .registers 7

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v0, v3}, Lcom/gmail/heagoo/apkeditor/ff;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    new-instance v0, Lcom/gmail/heagoo/apkeditor/cn;

    new-instance v2, Lcom/gmail/heagoo/apkeditor/an;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/apkeditor/an;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    const v1, 0x7f07001f

    invoke-virtual {p0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/gmail/heagoo/apkeditor/cn;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/apkeditor/cu;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/cn;->show()V

    return-void
.end method

.method public final f(Ljava/lang/String;)V
    .registers 8

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, v1, v2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    :try_start_d
    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_7a

    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v3, 0x0

    const-string v4, "application/com.gmail.heagoo.apkeditor-translate"

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    :goto_25
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "tmp"

    invoke-static {p0, v5}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "translated"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/lang/String;Ljava/lang/Object;)Z

    const-string v1, "translatedList_file"

    invoke-virtual {v3, v1, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tmp"

    invoke-static {p0, v4}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "untranslatedList"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/gmail/heagoo/a/c/a;->a(Ljava/lang/String;Ljava/lang/Object;)Z

    const-string v2, "untranslatedList_file"

    invoke-virtual {v3, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "targetLanguageCode"

    invoke-virtual {v3, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    const/16 v1, 0x3e8

    invoke-virtual {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_79
    return-void

    :cond_7a
    new-instance v3, Landroid/content/ComponentName;

    const-string v0, "apkeditor.translate"

    const-string v4, "apkeditor.translate.TranslateActivity"

    invoke-direct {v3, v0, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_8b} :catch_8c

    goto :goto_25

    :catch_8c
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_79
.end method

.method public final g(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x3

    if-ge v1, v4, :cond_15

    const v1, 0x7f070097

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_14
    return-object v0

    :cond_15
    iget-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aa:Z

    if-nez v1, :cond_21

    const v1, 0x7f070138

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_21
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, v5, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3c

    const v1, 0x7f07009c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_3c
    const/4 v4, 0x0

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_46
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;

    new-instance v7, Lcommon/types/StringItem;

    iget-object v8, v0, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;->name:Ljava/lang/String;

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;->originValue:Ljava/lang/String;

    invoke-direct {v7, v8, v0}, Lcommon/types/StringItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_46

    :cond_5f
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_69
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_69

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-object v0, v1

    :goto_8b
    if-nez v0, :cond_d1

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, p1

    :goto_93
    if-nez v3, :cond_a3

    :try_start_95
    invoke-direct {p0, p1, v6}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Ljava/lang/String;Ljava/util/List;)V

    :goto_98
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->X:Z
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_95 .. :try_end_9b} :catch_c5

    :goto_9b
    iput-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->w()V

    move-object v0, v2

    goto/16 :goto_14

    :cond_a3
    :try_start_a3
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_ac
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ca

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;

    new-instance v5, Lcommon/types/StringItem;

    iget-object v7, v0, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;->name:Ljava/lang/String;

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;->translatedValue:Ljava/lang/String;

    invoke-direct {v5, v7, v0}, Lcommon/types/StringItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_c4
    .catch Ljava/lang/Exception; {:try_start_a3 .. :try_end_c4} :catch_c5

    goto :goto_ac

    :catch_c5
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_9b

    :cond_ca
    :try_start_ca
    invoke-interface {v3, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-direct {p0, p1, v3}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Ljava/lang/String;Ljava/util/List;)V
    :try_end_d0
    .catch Ljava/lang/Exception; {:try_start_ca .. :try_end_d0} :catch_c5

    goto :goto_98

    :cond_d1
    move-object v1, v0

    goto :goto_93

    :cond_d3
    move-object v0, v2

    move v3, v4

    goto :goto_8b
.end method

.method protected final g()V
    .registers 3

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->m:Z

    new-instance v1, Lcom/gmail/heagoo/apkeditor/ui/a;

    invoke-direct {v1, p0, p0, v0}, Lcom/gmail/heagoo/apkeditor/ui/a;-><init>(Landroid/content/Context;Lcom/gmail/heagoo/apkeditor/ui/b;Z)V

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/ui/a;->show()V

    return-void
.end method

.method public final h()V
    .registers 3

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ae:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ag:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->af:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method protected final h(Ljava/lang/String;)V
    .registers 5

    const/4 v2, 0x0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/gmail/heagoo/apkeditor/cg;

    invoke-direct {v1}, Lcom/gmail/heagoo/apkeditor/cg;-><init>()V

    iput-boolean v2, v1, Lcom/gmail/heagoo/apkeditor/cg;->c:Z

    iput-boolean v2, v1, Lcom/gmail/heagoo/apkeditor/cg;->b:Z

    iput-object p1, v1, Lcom/gmail/heagoo/apkeditor/cg;->a:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b(Ljava/util/List;)V

    return-void
.end method

.method public final i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final i(Ljava/lang/String;)V
    .registers 7

    const/4 v1, 0x0

    :try_start_1
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/AndroidManifest.xml"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1b} :catch_29
    .catchall {:try_start_1 .. :try_end_1b} :catchall_33

    :try_start_1b
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->Y:Z
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_25} :catch_43
    .catchall {:try_start_1b .. :try_end_25} :catchall_3e

    :try_start_25
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_28} :catch_3a

    :cond_28
    :goto_28
    return-void

    :catch_29
    move-exception v0

    move-object v0, v1

    :goto_2b
    if-eqz v0, :cond_28

    :try_start_2d
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_30} :catch_31

    goto :goto_28

    :catch_31
    move-exception v0

    goto :goto_28

    :catchall_33
    move-exception v0

    :goto_34
    if-eqz v1, :cond_39

    :try_start_36
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_39} :catch_3c

    :cond_39
    :goto_39
    throw v0

    :catch_3a
    move-exception v0

    goto :goto_28

    :catch_3c
    move-exception v1

    goto :goto_39

    :catchall_3e
    move-exception v1

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_34

    :catch_43
    move-exception v1

    goto :goto_2b
.end method

.method public final j()Lcom/gmail/heagoo/apkeditor/ff;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    return-object v0
.end method

.method public final k()Z
    .registers 2

    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aj:Z

    return v0
.end method

.method public final l()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final m()Lcom/gmail/heagoo/common/b;
    .registers 2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c:Lcom/gmail/heagoo/common/b;

    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 11

    const/4 v6, 0x1

    sparse-switch p1, :sswitch_data_108

    :cond_4
    :goto_4
    return-void

    :sswitch_5
    if-eqz p2, :cond_4

    const-string v0, "modifiedFiles"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_13

    :cond_24
    const-string v0, "xmlPath"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "extraString"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :sswitch_34
    const/16 v0, 0x2715

    if-ne p2, v0, :cond_4

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->finish()V

    goto :goto_4

    :sswitch_3c
    if-eqz p2, :cond_4

    invoke-virtual {p0, v6}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Z)V

    goto :goto_4

    :sswitch_42
    const/4 v0, -0x1

    if-ne p2, v0, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "targetLanguageCode"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "translatedList_file"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gmail/heagoo/a/c/a;->j(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_85

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;

    new-instance v4, Lcommon/types/StringItem;

    iget-object v5, v0, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;->name:Ljava/lang/String;

    iget-object v0, v0, Lcom/gmail/heagoo/apkeditor/translate/TranslateItem;->translatedValue:Ljava/lang/String;

    invoke-direct {v4, v5, v0}, Lcommon/types/StringItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6c

    :cond_85
    :try_start_85
    invoke-direct {p0, v1, v2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Ljava/util/List;)V

    const v0, 0x7f0700f6

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_a9
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_a9} :catch_ab

    goto/16 :goto_4

    :catch_ab
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_4

    :sswitch_b9
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aA:Ljava/lang/String;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->az:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/gmail/heagoo/apkeditor/ff;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/AnfroidManifest.xml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e2

    invoke-virtual {p0, v6}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Z)V

    :cond_e2
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aB:Lcom/gmail/heagoo/apkeditor/gu;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aB:Lcom/gmail/heagoo/apkeditor/gu;

    invoke-interface {v0}, Lcom/gmail/heagoo/apkeditor/gu;->a()V

    goto/16 :goto_4

    :sswitch_ed
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aD:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aF:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aD:Ljava/lang/String;

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aE:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    nop

    :sswitch_data_108
    .sparse-switch
        0x0 -> :sswitch_5
        0x1 -> :sswitch_34
        0x2 -> :sswitch_3c
        0x3 -> :sswitch_5
        0x3e8 -> :sswitch_42
        0x3e9 -> :sswitch_b9
        0x3ea -> :sswitch_ed
    .end sparse-switch
.end method

.method public onBackPressed()V
    .registers 6

    const/4 v4, 0x0

    const/4 v2, 0x1

    const/4 v0, 0x0

    iget v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ab:I

    if-ne v1, v2, :cond_b

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    if-nez v1, :cond_e

    :cond_b
    :goto_b
    if-eqz v0, :cond_62

    :goto_d
    return-void

    :cond_e
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/ff;->e()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_21

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/ff;->a(Z)V

    move v0, v2

    goto :goto_b

    :cond_21
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/ff;->f()Z

    move-result v1

    if-nez v1, :cond_b

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1, v4}, Lcom/gmail/heagoo/apkeditor/ff;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x2f

    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    invoke-virtual {v1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/ff;->c(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->f:Lcom/gmail/heagoo/apkeditor/fl;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/fl;->a(Ljava/lang/String;)V

    :try_start_43
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->H:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/d/e;

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->G:Landroid/widget/ListView;

    iget-object v1, v0, La/d/e;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v0, v0, La/d/e;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v3, v1, v0}, Landroid/widget/ListView;->setSelectionFromTop(II)V
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_60} :catch_a7

    :goto_60
    move v0, v2

    goto :goto_b

    :cond_62
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f070125

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f07013b

    new-instance v2, Lcom/gmail/heagoo/apkeditor/aa;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/apkeditor/aa;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f0700b4

    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aC:Ljava/lang/String;

    if-nez v1, :cond_a2

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->W:Lcom/gmail/heagoo/apkeditor/bg;

    if-eqz v1, :cond_91

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->W:Lcom/gmail/heagoo/apkeditor/bg;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/bg;->isAlive()Z

    move-result v1

    if-nez v1, :cond_a2

    :cond_91
    const v1, 0x7f070229

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f0701cc

    new-instance v2, Lcom/gmail/heagoo/apkeditor/ao;

    invoke-direct {v2, p0}, Lcom/gmail/heagoo/apkeditor/ao;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_a2
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_d

    :catch_a7
    move-exception v0

    goto :goto_60
.end method

.method public onClick(Landroid/view/View;)V
    .registers 10

    invoke-static {p0}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    const v2, 0x7f07006d

    const/4 v7, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d006d

    if-ne v0, v1, :cond_84

    const v0, 0x7f0d009a

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v0, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_80

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->d:Ljava/util/HashMap;

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->D:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    if-eqz v0, :cond_67

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_48
    :goto_48
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcommon/types/StringItem;

    iget-object v5, v0, Lcommon/types/StringItem;->value:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_48

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_48

    :cond_64
    invoke-direct {p0, v3}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/util/ArrayList;)V

    :cond_67
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->av:Lcom/gmail/heagoo/apkeditor/ac/a;

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/ac/a;->a(Ljava/lang/String;)V

    :goto_6c
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v7}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_7f
    :goto_7f
    return-void

    :cond_80
    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->u()V

    goto :goto_6c

    :cond_84
    const v1, 0x7f0d00ba

    if-ne v0, v1, :cond_109

    const v0, 0x7f0d00b9

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ae

    invoke-static {p0, v2, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_7f

    :cond_ae
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ax:Lcom/gmail/heagoo/apkeditor/ac/a;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/ac/a;->a(Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0, v1, v2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d1

    const v0, 0x7f0700ba

    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_7f

    :cond_d1
    new-instance v0, Landroid/content/Intent;

    const-class v3, Lcom/gmail/heagoo/apkeditor/MfSearchRetActivity;

    invoke-direct {v0, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/AndroidManifest.xml"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "xmlPath"

    invoke-virtual {v3, v5, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "lineIndexs"

    invoke-virtual {v3, v4, v1}, Landroid/os/Bundle;->putIntegerArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const-string v1, "lineContents"

    invoke-virtual {v3, v1, v2}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v3}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    invoke-virtual {p0, v0, v7}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_7f

    :cond_109
    const v1, 0x7f0d00b4

    if-ne v0, v1, :cond_188

    const v0, 0x7f0d00af

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v0, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_134

    invoke-static {p0, v2, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_7f

    :cond_134
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    if-eqz v0, :cond_7f

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v0, v7}, Lcom/gmail/heagoo/apkeditor/ff;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    const-string v4, ".."

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/b/a;

    iget-object v0, v0, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_163

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/b/a;

    iget-object v0, v0, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_163
    move v4, v5

    :goto_164
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_179

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/b/a;

    iget-object v0, v0, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_164

    :cond_179
    iget-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->i:Z

    if-nez v0, :cond_186

    move v4, v5

    :goto_17e
    iget-boolean v5, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->j:Z

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;ZZ)V

    goto/16 :goto_7f

    :cond_186
    move v4, v6

    goto :goto_17e

    :cond_188
    const v1, 0x7f0d00a4

    if-ne v0, v1, :cond_1a3

    const-string v0, "smali_license_showed"

    invoke-static {p0, v0, v6}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_19d

    new-instance v0, Lcom/gmail/heagoo/apkeditor/gt;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/gt;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/gt;->show()V

    :cond_19d
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Lcom/gmail/heagoo/apkeditor/cy;)V

    goto/16 :goto_7f

    :cond_1a3
    const v1, 0x7f0d00a7

    if-ne v0, v1, :cond_1b1

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ad:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_7f

    :cond_1b1
    const v1, 0x7f0d0091

    if-ne v0, v1, :cond_1c1

    invoke-static {}, Lcom/gmail/heagoo/httpserver/e;->a()Lcom/gmail/heagoo/httpserver/e;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    invoke-virtual {v0, p0, v1}, Lcom/gmail/heagoo/httpserver/e;->a(Landroid/app/Activity;Ljava/lang/String;)V

    goto/16 :goto_7f

    :cond_1c1
    const v1, 0x7f0d0093

    if-ne v0, v1, :cond_1d0

    new-instance v0, Lcom/gmail/heagoo/apkeditor/eu;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/eu;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/eu;->show()V

    goto/16 :goto_7f

    :cond_1d0
    const v1, 0x7f0d0098

    if-ne v0, v1, :cond_7f

    new-instance v0, Lcom/gmail/heagoo/apkeditor/dh;

    sget-object v1, Lcom/gmail/heagoo/apkeditor/translate/PossibleLanguages;->languages:[Ljava/lang/String;

    sget-object v2, Lcom/gmail/heagoo/apkeditor/translate/PossibleLanguages;->codes:[Ljava/lang/String;

    invoke-direct {v0, p0, v1, v2}, Lcom/gmail/heagoo/apkeditor/dh;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;[Ljava/lang/String;[Ljava/lang/String;)V

    const v1, 0x7f070108

    invoke-virtual {v0, v1}, Lcom/gmail/heagoo/apkeditor/dh;->setTitle(I)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/dh;->show()V

    goto/16 :goto_7f
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 11
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    invoke-static {p0}, La/a/b/a/k;->a(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, La/a/b/a/k;->mdNoActionBar(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->setTheme(I)V

    const/4 v3, -0x1

    const/16 v8, 0x8

    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v1, 0x0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/rizal/via/update/apkeditor/RizalViaMain;->RizalShow(Landroid/content/Context;)V

    const v0, 0x7f030020

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->setContentView(I)V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "projectName"

    invoke-static {v0, v2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aC:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aC:Ljava/lang/String;

    if-eqz v0, :cond_27f

    :try_start_2d
    const-string v0, ".projects"

    invoke-static {p0, v0}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aC:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;)Lcommon/types/ProjectInfo_V1;

    move-result-object v1

    iget-object v0, v1, Lcommon/types/ProjectInfo_V1;->apkPath:Ljava/lang/String;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    iget-object v0, v1, Lcommon/types/ProjectInfo_V1;->decodeRootPath:Ljava/lang/String;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_52} :catch_270

    :cond_52
    :goto_52
    :try_start_52
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    if-eqz v0, :cond_6d

    const-string v0, ""

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6d

    new-instance v0, Lcom/gmail/heagoo/common/a;

    invoke-direct {v0}, Lcom/gmail/heagoo/common/a;-><init>()V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/gmail/heagoo/common/a;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/gmail/heagoo/common/b;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c:Lcom/gmail/heagoo/common/b;
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_6d} :catch_47f

    :cond_6d
    :goto_6d
    new-instance v0, Lcom/gmail/heagoo/apkeditor/gv;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/gv;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->B:Lcom/gmail/heagoo/apkeditor/gv;

    const v0, 0x7f0d008e

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->n:Landroid/widget/ImageView;

    const v0, 0x7f0d008f

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->o:Landroid/widget/TextView;

    const v0, 0x7f0d0090

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->p:Landroid/widget/TextView;

    const v0, 0x7f0d00bf

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->q:Landroid/widget/RadioButton;

    const v0, 0x7f0d00c0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->r:Landroid/widget/RadioButton;

    const v0, 0x7f0d00c1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->s:Landroid/widget/RadioButton;

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->o()Z

    move-result v0

    if-eqz v0, :cond_c1

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->s:Landroid/widget/RadioButton;

    invoke-virtual {v0, v8}, Landroid/widget/RadioButton;->setVisibility(I)V

    :cond_c1
    new-instance v0, Lcom/gmail/heagoo/apkeditor/ar;

    invoke-direct {v0, p0}, Lcom/gmail/heagoo/apkeditor/ar;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;)V

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/ar;->start()V

    const v0, 0x7f0d00b7

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0d00b8

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0d00ba

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d0095

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->z:Landroid/widget/LinearLayout;

    const v0, 0x7f0d0099

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->A:Landroid/widget/ListView;

    const v0, 0x7f0d009b

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->F:Landroid/widget/LinearLayout;

    const v0, 0x7f0d00aa

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->G:Landroid/widget/ListView;

    const v0, 0x7f0d00b4

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0d00ac

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->I:Landroid/view/View;

    const v0, 0x7f0d00ab

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->J:Landroid/view/View;

    const v0, 0x7f0d00a0

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->K:Landroid/widget/HorizontalScrollView;

    const v0, 0x7f0d00a1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->L:Landroid/widget/LinearLayout;

    const v0, 0x7f0d009c

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->M:Landroid/view/View;

    new-instance v0, Lcom/gmail/heagoo/apkeditor/fl;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->L:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->K:Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, p0, v2, v3, v4}, Lcom/gmail/heagoo/apkeditor/fl;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/HorizontalScrollView;)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->f:Lcom/gmail/heagoo/apkeditor/fl;

    const v0, 0x7f0d009e

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->N:Landroid/widget/TextView;

    const v0, 0x7f0d00b5

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->O:Landroid/widget/LinearLayout;

    const v0, 0x7f0d00b6

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->P:Landroid/widget/ListView;

    const v0, 0x7f0d00bb

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->R:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c:Lcom/gmail/heagoo/common/b;

    if-eqz v0, :cond_404

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->n:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v2, v2, Lcom/gmail/heagoo/common/b;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->o:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v2, v2, Lcom/gmail/heagoo/common/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->p:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->c:Lcom/gmail/heagoo/common/b;

    iget-object v2, v2, Lcom/gmail/heagoo/common/b;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1a6
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->A:Landroid/widget/ListView;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->B:Lcom/gmail/heagoo/apkeditor/gv;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->A:Landroid/widget/ListView;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->B:Lcom/gmail/heagoo/apkeditor/gv;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const v0, 0x7f0d00a3

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ad:Landroid/view/View;

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingActivity;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_42e

    const v0, 0x7f0d00a4

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ae:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ae:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ae:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const v0, 0x7f0d00a5

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->af:Landroid/widget/ProgressBar;

    const v0, 0x7f0d00a6

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ag:Landroid/view/View;

    const v0, 0x7f0d00a8

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ah:Landroid/widget/TextView;

    const v0, 0x7f0d00a9

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ai:Landroid/widget/TextView;

    const v0, 0x7f0d00a7

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_20c
    const v0, 0x7f0d00b3

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->g:Landroid/widget/ImageView;

    const v0, 0x7f0d00b1

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->h:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->n()V

    const v0, 0x7f0d009a

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/AutoCompleteTextView;

    new-instance v2, Lcom/gmail/heagoo/apkeditor/ac/a;

    const-string v4, "string_keywords"

    invoke-direct {v2, p0, v4}, Lcom/gmail/heagoo/apkeditor/ac/a;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->av:Lcom/gmail/heagoo/apkeditor/ac/a;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->av:Lcom/gmail/heagoo/apkeditor/ac/a;

    invoke-virtual {v0, v2}, Landroid/widget/AutoCompleteTextView;->setAdapter(Landroid/widget/ListAdapter;)V

    const v0, 0x7f0d00af

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/AutoCompleteTextView;

    new-instance v2, Lcom/gmail/heagoo/apkeditor/ac/a;

    const-string v4, "res_keywords"

    invoke-direct {v2, p0, v4}, Lcom/gmail/heagoo/apkeditor/ac/a;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aw:Lcom/gmail/heagoo/apkeditor/ac/a;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aw:Lcom/gmail/heagoo/apkeditor/ac/a;

    invoke-virtual {v0, v2}, Landroid/widget/AutoCompleteTextView;->setAdapter(Landroid/widget/ListAdapter;)V

    const v0, 0x7f0d00b9

    invoke-virtual {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/AutoCompleteTextView;

    new-instance v2, Lcom/gmail/heagoo/apkeditor/ac/a;

    const-string v4, "mf_keywords"

    invoke-direct {v2, p0, v4}, Lcom/gmail/heagoo/apkeditor/ac/a;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ax:Lcom/gmail/heagoo/apkeditor/ac/a;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ax:Lcom/gmail/heagoo/apkeditor/ac/a;

    invoke-virtual {v0, v2}, Landroid/widget/AutoCompleteTextView;->setAdapter(Landroid/widget/ListAdapter;)V

    if-eqz p1, :cond_435

    invoke-direct {p0, p1}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Landroid/os/Bundle;)V

    :goto_26f
    return-void

    :catch_270
    move-exception v0

    const v0, 0x7f070142

    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->finish()V

    goto :goto_26f

    :cond_27f
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_2c1

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {p0, v2}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_29c

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v3, v2, v7

    const/16 v3, 0x3eb

    invoke-static {p0, v2, v3}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    :cond_29c
    :try_start_29c
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v3, v4, v2}, Lcom/gmail/heagoo/apkeditor/MainActivity;->it(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2ba
    .catch Ljava/lang/Exception; {:try_start_29c .. :try_end_2ba} :catch_482

    :goto_2ba
    if-eqz p0, :cond_2be

    if-nez v0, :cond_2fe

    :cond_2be
    move-object v0, v1

    :goto_2bf
    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    :cond_2c1
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    if-nez v0, :cond_2d1

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "apkPath"

    invoke-static {v0, v2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    :cond_2d1
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "decodeRootPath"

    invoke-static {v0, v2}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    if-nez v0, :cond_52

    invoke-static {p0}, Lcom/gmail/heagoo/apkeditor/SettingActivity;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3e5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/decoded"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    goto/16 :goto_52

    :cond_2fe
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x13

    if-lt v2, v3, :cond_3ac

    invoke-static {p0, v0}, Landroid/provider/DocumentsContract;->isDocumentUri(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v2

    if-eqz v2, :cond_3ac

    const-string v2, "com.android.externalstorage.documents"

    invoke-virtual {v0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33e

    invoke-static {v0}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v0, v0, v6

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2bf

    :cond_33e
    const-string v2, "com.android.providers.downloads.documents"

    invoke-virtual {v0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_366

    invoke-static {v0}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "content://downloads/public_downloads"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-static {v2, v4, v5}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    invoke-static {p0, v0, v1, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2bf

    :cond_366
    const-string v2, "com.android.providers.media.documents"

    invoke-virtual {v0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3e2

    invoke-static {v0}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v0, v2, v7

    const-string v3, "image"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_396

    sget-object v0, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    :goto_388
    const-string v3, "_id=?"

    new-array v4, v6, [Ljava/lang/String;

    aget-object v2, v2, v6

    aput-object v2, v4, v7

    invoke-static {p0, v0, v3, v4}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2bf

    :cond_396
    const-string v3, "video"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a1

    sget-object v0, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    goto :goto_388

    :cond_3a1
    const-string v3, "audio"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_485

    sget-object v0, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    goto :goto_388

    :cond_3ac
    const-string v2, "content"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3d0

    const-string v2, "com.google.android.apps.photos.content"

    invoke-virtual {v0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3ca

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2bf

    :cond_3ca
    invoke-static {p0, v0, v1, v1}, Lcom/gmail/heagoo/a/c/a;->a(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2bf

    :cond_3d0
    const-string v2, "file"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3e2

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2bf

    :cond_3e2
    move-object v0, v1

    goto/16 :goto_2bf

    :cond_3e5
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/decoded"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    goto/16 :goto_52

    :cond_404
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aC:Ljava/lang/String;

    if-eqz v0, :cond_41e

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->n:Landroid/widget/ImageView;

    const v2, 0x7f020055

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->o:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aC:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_417
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->p:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_1a6

    :cond_41e
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->n:Landroid/widget/ImageView;

    const v2, 0x7f02010b

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->o:Landroid/widget/TextView;

    const-string v2, "UNKNOWN"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_417

    :cond_42e
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ad:Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_20c

    :cond_435
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aC:Ljava/lang/String;

    if-eqz v0, :cond_45d

    if-eqz v1, :cond_44e

    iget-object v0, v1, Lcommon/types/ProjectInfo_V1;->state:Lcommon/types/ActivityState_V1;

    if-eqz v0, :cond_44e

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iget-object v1, v1, Lcommon/types/ProjectInfo_V1;->state:Lcommon/types/ActivityState_V1;

    invoke-virtual {v1, v0}, Lcommon/types/ActivityState_V1;->toBundle(Landroid/os/Bundle;)V

    invoke-direct {p0, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Landroid/os/Bundle;)V

    goto/16 :goto_26f

    :cond_44e
    const v0, 0x7f070142

    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->finish()V

    goto/16 :goto_26f

    :cond_45d
    invoke-virtual {p0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "isFullDecoding"

    invoke-static {v0, v1}, Lcom/gmail/heagoo/a/c/a;->b(Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->m:Z

    new-instance v0, Lcom/gmail/heagoo/apkeditor/bg;

    iget-object v3, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->b:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->m:Z

    move-object v1, p0

    move-object v2, p0

    invoke-direct/range {v0 .. v5}, Lcom/gmail/heagoo/apkeditor/bg;-><init>(Landroid/app/Activity;Lcom/gmail/heagoo/apkeditor/bf;Ljava/lang/String;Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->W:Lcom/gmail/heagoo/apkeditor/bg;

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->W:Lcom/gmail/heagoo/apkeditor/bg;

    invoke-virtual {v0}, Lcom/gmail/heagoo/apkeditor/bg;->start()V

    goto/16 :goto_26f

    :catch_47f
    move-exception v0

    goto/16 :goto_6d

    :catch_482
    move-exception v2

    goto/16 :goto_2ba

    :cond_485
    move-object v0, v1

    goto/16 :goto_388
.end method

.method public onDestroy()V
    .registers 2

    invoke-static {}, Lcom/gmail/heagoo/httpserver/e;->a()Lcom/gmail/heagoo/httpserver/e;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/gmail/heagoo/httpserver/e;->a(Landroid/app/Activity;)V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 13

    invoke-static {p0}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    const/4 v2, 0x0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/ff;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gmail/heagoo/b/a;

    if-nez v0, :cond_18

    :goto_17
    return-void

    :cond_18
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1}, Lcom/gmail/heagoo/apkeditor/ff;->e()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2a

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v0, p3}, Lcom/gmail/heagoo/apkeditor/ff;->a(I)V

    goto :goto_17

    :cond_2a
    iget-boolean v1, v0, Lcom/gmail/heagoo/b/a;->b:Z

    if-eqz v1, :cond_bf

    iget-object v1, v0, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    const-string v4, ".."

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_71

    const/4 v0, 0x1

    const/16 v1, 0x2f

    invoke-virtual {v3, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    invoke-virtual {v3, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    move v2, v0

    move-object v0, v1

    :goto_45
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->e:Lcom/gmail/heagoo/apkeditor/ff;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/ff;->c(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->f:Lcom/gmail/heagoo/apkeditor/fl;

    invoke-virtual {v1, v0}, Lcom/gmail/heagoo/apkeditor/fl;->a(Ljava/lang/String;)V

    if-eqz v2, :cond_b8

    :try_start_51
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->H:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/d/e;

    iget-object v2, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->G:Landroid/widget/ListView;

    iget-object v1, v0, La/d/e;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v0, v0, La/d/e;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v2, v1, v0}, Landroid/widget/ListView;->setSelectionFromTop(II)V
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_6e} :catch_6f

    goto :goto_17

    :catch_6f
    move-exception v0

    goto :goto_17

    :cond_71
    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->G:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v4

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->G:Landroid/widget/ListView;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_ac

    move v1, v2

    :goto_80
    iget-object v5, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->H:Ljava/util/Stack;

    new-instance v6, La/d/e;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v6, v4, v1}, La/d/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v6}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_45

    :cond_ac
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    iget-object v5, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->G:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/widget/ListView;->getPaddingTop()I

    move-result v5

    sub-int/2addr v1, v5

    goto :goto_80

    :cond_b8
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->G:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->setSelectionAfterHeaderView()V

    goto/16 :goto_17

    :cond_bf
    iget-object v1, v0, Lcom/gmail/heagoo/b/a;->a:Ljava/lang/String;

    iget-boolean v0, v0, Lcom/gmail/heagoo/b/a;->c:Z

    invoke-virtual {p0, v3, v1, v0}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->editorSwitch(Ljava/lang/String;Ljava/lang/String;Z)V

    goto/16 :goto_17
.end method

.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .registers 9

    const/4 v1, 0x0

    if-nez p3, :cond_10

    const/4 v0, 0x1

    :goto_4
    invoke-static {p0}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    new-instance v2, Lcom/gmail/heagoo/apkeditor/ad;

    invoke-direct {v2, p0, p3, v0}, Lcom/gmail/heagoo/apkeditor/ad;-><init>(Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;IZ)V

    invoke-virtual {p1, v2}, Landroid/widget/AdapterView;->setOnCreateContextMenuListener(Landroid/view/View$OnCreateContextMenuListener;)V

    return v1

    :cond_10
    move v0, v1

    goto :goto_4
.end method

.method public onLongClick(Landroid/view/View;)Z
    .registers 4

    invoke-static {p0}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0d00a4

    if-ne v0, v1, :cond_15

    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->ad:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x1

    :goto_14
    return v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method

.method public onPause()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onResume()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aC:Ljava/lang/String;

    if-eqz v0, :cond_30

    const-string v0, ".projects"

    invoke-static {p0, v0}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->aC:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_23
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/gmail/heagoo/apkeditor/ApkInfoActivity;->a(Ljava/lang/String;ZLjava/io/File;)Lcommon/types/ActivityState_V1;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcommon/types/ActivityState_V1;->toBundle(Landroid/os/Bundle;)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2c} :catch_37

    :goto_2c
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void

    :cond_30
    :try_start_30
    const-string v0, "tmp"

    invoke-static {p0, v0}, Lcom/gmail/heagoo/a/c/a;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_35} :catch_37

    move-result-object v0

    goto :goto_23

    :catch_37
    move-exception v0

    goto :goto_2c
.end method

.method public onStart()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method

.method public onStop()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public rizalMf(Landroid/view/View;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    invoke-static {p0}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    move-object v4, v0

    invoke-static {v3, v4}, Lcom/via/RizalDelete;->RizalD3(Landroid/app/Activity;Landroid/content/Context;)V

    return-void
.end method

.method public rizalRes(Landroid/view/View;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    invoke-static {p0}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    move-object v4, v0

    invoke-static {v3, v4}, Lcom/via/RizalDelete;->RizalD2(Landroid/app/Activity;Landroid/content/Context;)V

    return-void
.end method

.method public rizalStr(Landroid/view/View;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    invoke-static {p0}, Lgetaran/rizal/RizalVA;->RizalVA(Landroid/content/Context;)V

    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    move-object v4, v0

    invoke-static {v3, v4}, Lcom/via/RizalDelete;->RizalD1(Landroid/app/Activity;Landroid/content/Context;)V

    return-void
.end method
