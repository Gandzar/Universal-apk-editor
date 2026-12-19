.class public Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;
.super Landroid/widget/BaseAdapter;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x21
    name = "stringListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;,
        Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000002;,
        Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000003;,
        Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;
    }
.end annotation

.field private mContext:Landroid/content/Context;

.field private minWidth:I

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method public constructor <init>(Leditor/rizal/via/so/editor/MainActivity;Landroid/content/Context;)V
    .registers 60

    move-object/from16 v8, p2

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move-object v1, v7

    move-object v2, v8

    move-object v4, v0

    invoke-direct {v4}, Landroid/widget/BaseAdapter;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v4, v0

    const/4 v5, 0x0

    iput v5, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->minWidth:I

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->mContext:Landroid/content/Context;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$L1000008(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;)Landroid/content/Context;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->mContext:Landroid/content/Context;

    move-object v0, v3

    return-object v0
.end method

.method static synthetic access$S1000008(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;Landroid/content/Context;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->mContext:Landroid/content/Context;

    return-void
.end method

.method public getCount()I
    .registers 55
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v3, p0

    move-object v0, v3

    move-object v2, v0

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    iget-object v2, v2, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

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
    .registers 82
    .annotation runtime Landroid/annotation/SuppressLint;
        value = {
            "ViewHolder",
            "InflateParams"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object/from16 v30, p3

    move-object/from16 v29, p2

    move/from16 v28, p1

    move-object/from16 v27, p0

    move-object/from16 v2, v27

    move/from16 v3, v28

    move-object/from16 v4, v29

    move-object/from16 v5, v30

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->mContext:Landroid/content/Context;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v17

    const v18, 0x7f030125

    const/16 v19, 0x0

    check-cast v19, Landroid/view/ViewGroup;

    invoke-virtual/range {v17 .. v19}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v17

    move-object/from16 v7, v17

    new-instance v17, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;

    move-object/from16 v25, v17

    move-object/from16 v17, v25

    move-object/from16 v18, v25

    move-object/from16 v19, v2

    move/from16 v20, v3

    move-object/from16 v21, v7

    invoke-direct/range {v18 .. v21}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000001;-><init>(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;ILandroid/view/View;)V

    move-object/from16 v8, v17

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Leditor/rizal/via/so/editor/MainActivity;->txtTranslated:Ljava/util/List;

    move-object/from16 v17, v0

    move/from16 v18, v3

    invoke-interface/range {v17 .. v18}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/String;

    move-object/from16 v9, v17

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000023(Leditor/rizal/via/so/editor/MainActivity;)Ljava/util/List;

    move-result-object v17

    move/from16 v18, v3

    new-instance v19, Ljava/lang/Integer;

    move/from16 v25, v18

    move-object/from16 v26, v19

    move-object/from16 v18, v26

    move/from16 v19, v25

    move-object/from16 v20, v26

    move/from16 v25, v19

    move-object/from16 v26, v20

    move-object/from16 v19, v26

    move/from16 v20, v25

    invoke-direct/range {v19 .. v20}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface/range {v17 .. v18}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_1de

    move-object/from16 v17, v7

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000000(Leditor/rizal/via/so/editor/MainActivity;)I

    move-result v18

    invoke-virtual/range {v17 .. v18}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_90
    move-object/from16 v17, v7

    const v18, 0x7f0d0295

    invoke-virtual/range {v17 .. v18}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/LinearLayout;

    move-object/from16 v10, v17

    move-object/from16 v17, v7

    const v18, 0x7f0d0296

    invoke-virtual/range {v17 .. v18}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/TextView;

    move-object/from16 v11, v17

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000027(Leditor/rizal/via/so/editor/MainActivity;)Z

    move-result v17

    if-eqz v17, :cond_204

    move-object/from16 v17, v10

    const/16 v18, 0x0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/LinearLayout;->setVisibility(I)V

    move-object/from16 v17, v11

    move/from16 v18, v3

    const/16 v19, 0x1

    add-int/lit8 v18, v18, 0x1

    invoke-static/range {v18 .. v18}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget v0, v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->minWidth:I

    move/from16 v17, v0

    const/16 v18, 0x0

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_133

    move-object/from16 v17, v11

    invoke-virtual/range {v17 .. v17}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v17

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object/from16 v18, v0

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v18

    invoke-static/range {v18 .. v18}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v17

    const/16 v18, 0x6

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    add-float v17, v17, v18

    move/from16 v12, v17

    move-object/from16 v17, v2

    move/from16 v18, v12

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->mContext:Landroid/content/Context;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v19

    move-object/from16 v0, v19

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    move/from16 v19, v0

    mul-float v18, v18, v19

    const/high16 v19, 0x3f000000    # 0.5f

    mul-float v18, v18, v19

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v18

    move/from16 v0, v18

    move-object/from16 v1, v17

    iput v0, v1, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->minWidth:I

    :cond_133
    move-object/from16 v17, v11

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget v0, v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->minWidth:I

    move/from16 v18, v0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setMinimumWidth(I)V

    :goto_140
    move-object/from16 v17, v7

    const v18, 0x7f0d0297

    invoke-virtual/range {v17 .. v18}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/TextView;

    move-object/from16 v12, v17

    move-object/from16 v17, v7

    const v18, 0x7f0d0298

    invoke-virtual/range {v17 .. v18}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/EditText;

    move-object/from16 v13, v17

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Leditor/rizal/via/so/editor/MainActivity;->txtOriginal:Ljava/util/List;

    move-object/from16 v17, v0

    move/from16 v18, v3

    invoke-interface/range {v17 .. v18}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/String;

    move-object/from16 v14, v17

    move-object/from16 v17, v12

    move-object/from16 v18, v14

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v17, v13

    move-object/from16 v18, v9

    invoke-virtual/range {v17 .. v18}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v17, v13

    const/16 v18, 0x1

    move/from16 v0, v18

    new-array v0, v0, [Landroid/text/InputFilter;

    move-object/from16 v18, v0

    move-object/from16 v25, v18

    move-object/from16 v18, v25

    move-object/from16 v19, v25

    const/16 v20, 0x0

    new-instance v21, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000002;

    move-object/from16 v25, v21

    move-object/from16 v21, v25

    move-object/from16 v22, v25

    move-object/from16 v23, v2

    move-object/from16 v24, v14

    invoke-direct/range {v22 .. v24}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000002;-><init>(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;Ljava/lang/String;)V

    aput-object v21, v19, v20

    invoke-virtual/range {v17 .. v18}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    move-object/from16 v17, v13

    move-object/from16 v18, v8

    invoke-virtual/range {v17 .. v18}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    new-instance v17, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000003;

    move-object/from16 v25, v17

    move-object/from16 v17, v25

    move-object/from16 v18, v25

    move-object/from16 v19, v2

    move-object/from16 v20, v12

    invoke-direct/range {v18 .. v20}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000003;-><init>(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;Landroid/widget/TextView;)V

    move-object/from16 v15, v17

    move-object/from16 v17, v12

    new-instance v18, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;

    move-object/from16 v25, v18

    move-object/from16 v18, v25

    move-object/from16 v19, v25

    move-object/from16 v20, v2

    move-object/from16 v21, v12

    invoke-direct/range {v19 .. v21}, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000006;-><init>(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;Landroid/widget/TextView;)V

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v17, v12

    move-object/from16 v18, v15

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    move-object/from16 v17, v7

    move-object/from16 v2, v17

    return-object v2

    :cond_1de
    move-object/from16 v17, v9

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_1fb

    move-object/from16 v17, v7

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000001(Leditor/rizal/via/so/editor/MainActivity;)I

    move-result v18

    invoke-virtual/range {v17 .. v18}, Landroid/view/View;->setBackgroundColor(I)V

    goto/16 :goto_90

    :cond_1fb
    move-object/from16 v17, v7

    const/16 v18, 0x0

    invoke-virtual/range {v17 .. v18}, Landroid/view/View;->setBackgroundColor(I)V

    goto/16 :goto_90

    :cond_204
    move-object/from16 v17, v10

    const/16 v18, 0x8

    invoke-virtual/range {v17 .. v18}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_140
.end method
