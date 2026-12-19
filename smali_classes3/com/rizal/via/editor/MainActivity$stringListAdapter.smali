.class public Lcom/rizal/via/editor/MainActivity$stringListAdapter;
.super Landroid/widget/BaseAdapter;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rizal/via/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x21
    name = "stringListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000006;,
        Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;
    }
.end annotation

.field private static final short:[S

.field private mContext:Landroid/content/Context;

.field private final this$0:Lcom/rizal/via/editor/MainActivity;

.field touch:Landroid/view/View$OnTouchListener;

.field private txtOriginalView:Landroid/widget/TextView;

.field private txtTranslatedView:Landroid/widget/EditText;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x1d

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x7b4s
        0x7b3s
        0x7bes
        0x7abs
        0x7a2s
        0x50bs
        0x50as
        0x545s
        0x516s
        0x511s
        0x517s
        0x50cs
        0x50bs
        0x502s
        0x516s
        0x545s
        0x503s
        0x50as
        0x517s
        0x545s
        0x500s
        0x501s
        0x50cs
        0x511s
        0x50cs
        0x50bs
        0x502s
        0x297s
        0x29as
    .end array-data
.end method

.method public constructor <init>(Lcom/rizal/via/editor/MainActivity;Landroid/content/Context;)V
    .registers 63

    move-object/from16 v11, p2

    move-object/from16 v10, p1

    move-object/from16 v9, p0

    move-object v0, v9

    move-object v1, v10

    move-object v2, v11

    move-object v4, v0

    invoke-direct {v4}, Landroid/widget/BaseAdapter;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v4, v0

    new-instance v5, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000006;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    move-object v7, v0

    invoke-direct {v6, v7}, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000006;-><init>(Lcom/rizal/via/editor/MainActivity$stringListAdapter;)V

    iput-object v5, v4, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->touch:Landroid/view/View$OnTouchListener;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->mContext:Landroid/content/Context;

    return-void
.end method

.method static access$0(Lcom/rizal/via/editor/MainActivity$stringListAdapter;)Lcom/rizal/via/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public getCount()I
    .registers 55
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v3, p0

    move-object v0, v3

    move-object v2, v0

    iget-object v2, v2, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v2, v2, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    move v0, v2

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 61
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v9, p1

    move-object/from16 v8, p0

    move-object v0, v8

    move v1, v9

    move v3, v1

    new-instance v4, Ljava/lang/Integer;

    move v6, v3

    move-object v7, v4

    move-object v3, v7

    move v4, v6

    move-object v5, v7

    move v6, v4

    move-object v7, v5

    move-object v4, v7

    move v5, v6

    invoke-direct {v4, v5}, Ljava/lang/Integer;-><init>(I)V

    move-object v0, v3

    return-object v0
.end method

.method public getItemId(I)J
    .registers 58
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v6, p1

    move-object/from16 v5, p0

    move-object v0, v5

    move v1, v6

    move v3, v1

    int-to-long v3, v3

    move-wide v0, v3

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 67
    .annotation runtime Landroid/annotation/SuppressLint;
        value = {
            "ViewHolder",
            "InflateParams"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v15, p3

    move-object/from16 v14, p2

    move/from16 v13, p1

    move-object/from16 v12, p0

    move-object v0, v12

    move v1, v13

    move-object v2, v14

    move-object v3, v15

    new-instance v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    move-object v9, v0

    move v10, v1

    invoke-direct {v8, v9, v10}, Lcom/rizal/via/editor/MainActivity$stringListAdapter$100000007;-><init>(Lcom/rizal/via/editor/MainActivity$stringListAdapter;I)V

    move-object v5, v7

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->mContext:Landroid/content/Context;

    invoke-static {v7}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v7

    const v8, 0x7f03012c

    const/4 v9, 0x0

    check-cast v9, Landroid/view/ViewGroup;

    invoke-virtual {v7, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    move-object v2, v7

    move-object v7, v0

    move-object v8, v2

    const v9, 0x7f0d02b4

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    iput-object v8, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->txtOriginalView:Landroid/widget/TextView;

    move-object v7, v0

    move-object v8, v2

    const v9, 0x7f0d02b5

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/EditText;

    iput-object v8, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->txtTranslatedView:Landroid/widget/EditText;

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v7}, Lcom/rizal/via/editor/MainActivity;->access$L1000001(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v7}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    sget-object v51, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->short:[S

    const v54, 0x1abe22

    const-string v50, "\u06e4\u06e0\u06e1"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v54, v54, v50

    const v52, 0x1ac247

    const-string v50, "\u06e6\u06e7\u06e8"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v52, v52, v50

    const v53, 0x1ab606

    const-string v50, "\u06e3\u06df\u06df"

    invoke-static/range {v50 .. v50}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v50

    xor-int v53, v53, v50

    invoke-static/range {v51 .. v54}, Lcom/memetix/mst/۟۟ۧۥۡ;->۠ۥ۟۟([SIII)Ljava/lang/String;

    move-result-object v51

    move-object/from16 v8, v51

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_cb

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity;->stringListView:Landroid/widget/ListView;

    const/4 v8, 0x4

    invoke-virtual {v7, v8}, Landroid/widget/ListView;->setVisibility(I)V

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v7}, Lcom/rizal/via/editor/MainActivity;->access$L1000003(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/TextView;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v7}, Lcom/rizal/via/editor/MainActivity;->access$L1000003(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/TextView;

    move-result-object v7

    sget-object v35, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->short:[S

    const v38, 0x1accc1

    const-string v34, "\u06e8\u06e6\u06e2"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v38, v38, v34

    const v36, 0x1ac9c3

    const-string v34, "\u06e8\u06e7\u06e5"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v36, v36, v34

    const v37, 0x1ab6c9

    const-string v34, "\u06e3\u06e6\u06e2"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v37, v37, v34

    invoke-static/range {v35 .. v38}, Lcom/gmail/heagoo/apkeditor/pro/ۣۣۣ۟۠;->۟ۥۣۡۥ([SIII)Ljava/lang/String;

    move-result-object v35

    move-object/from16 v8, v35

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object v7, v2

    move-object v0, v7

    :goto_ca
    return-object v0

    :cond_cb
    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v7}, Lcom/rizal/via/editor/MainActivity;->access$L1000003(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/TextView;

    move-result-object v7

    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setVisibility(I)V

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity;->stringListView:Landroid/widget/ListView;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/ListView;->setVisibility(I)V

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    invoke-static {v7}, Lcom/rizal/via/editor/MainActivity;->access$L1000001(Lcom/rizal/via/editor/MainActivity;)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v7}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    sget-object v48, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->short:[S

    const v51, 0x1aac1f

    const-string v47, "\u06e1\u06e2\u06e2"

    invoke-static/range {v47 .. v47}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v47

    xor-int v51, v51, v47

    const v49, 0x1aaee4

    const-string v47, "\u06e1\u06e3\u06e1"

    invoke-static/range {v47 .. v47}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v47

    xor-int v49, v49, v47

    const v50, 0x1ab6dc

    const-string v47, "\u06e3\u06e6\u06e1"

    invoke-static/range {v47 .. v47}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v47

    xor-int v50, v50, v47

    invoke-static/range {v48 .. v51}, Lcom/android/builder/internal/packaging/zip/utils/۠ۨۧ;->۟ۡۦۣۡ([SIII)Ljava/lang/String;

    move-result-object v48

    move-object/from16 v8, v48

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_12e

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->txtTranslatedView:Landroid/widget/EditText;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setFocusable(Z)V

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->txtTranslatedView:Landroid/widget/EditText;

    move-object v8, v0

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->touch:Landroid/view/View$OnTouchListener;

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_12e
    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->txtOriginalView:Landroid/widget/TextView;

    move-object v8, v0

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move v9, v1

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->txtTranslatedView:Landroid/widget/EditText;

    move-object v8, v0

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move v9, v1

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->txtTranslatedView:Landroid/widget/EditText;

    move-object v8, v0

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->this$0:Lcom/rizal/via/editor/MainActivity;

    iget-object v8, v8, Lcom/rizal/via/editor/MainActivity;->txtTranslated_Key:Ljava/util/List;

    move v9, v1

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    move-object v7, v0

    iget-object v7, v7, Lcom/rizal/via/editor/MainActivity$stringListAdapter;->txtTranslatedView:Landroid/widget/EditText;

    move-object v8, v5

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    move-object v7, v2

    move-object v0, v7

    goto/16 :goto_ca
.end method
