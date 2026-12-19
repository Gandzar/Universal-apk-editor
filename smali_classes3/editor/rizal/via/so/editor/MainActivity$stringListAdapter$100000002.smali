.class Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000002;
.super Ljava/lang/Object;

.implements Landroid/text/InputFilter;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000002"
.end annotation

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

.field private final val$originalStr:Ljava/lang/String;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;Ljava/lang/String;)V
    .registers 60

    move-object/from16 v8, p2

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move-object v1, v7

    move-object v2, v8

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000002;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000002;->val$originalStr:Ljava/lang/String;

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000002;)Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000002;->this$0:Leditor/rizal/via/so/editor/MainActivity$stringListAdapter;

    move-object v0, v3

    return-object v0
.end method

.method public filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .registers 77
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v25, p6

    move/from16 v24, p5

    move-object/from16 v23, p4

    move/from16 v22, p3

    move/from16 v21, p2

    move-object/from16 v20, p1

    move-object/from16 v19, p0

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    move/from16 v2, v21

    move/from16 v3, v22

    move-object/from16 v4, v23

    move/from16 v5, v24

    move/from16 v6, v25

    const/4 v12, 0x0

    move v8, v12

    const/4 v12, 0x0

    move v9, v12

    :cond_20
    new-instance v12, Landroid/text/SpannableStringBuilder;

    move-object/from16 v18, v12

    move-object/from16 v12, v18

    move-object/from16 v13, v18

    move-object v14, v4

    invoke-direct {v13, v14}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    move v13, v5

    move v14, v6

    move-object v15, v1

    move/from16 v16, v2

    move/from16 v17, v3

    invoke-interface/range {v15 .. v17}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v15

    invoke-virtual {v12, v13, v14, v15}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v12

    move-object v10, v12

    move-object v12, v10

    invoke-virtual {v12}, Landroid/text/SpannableStringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->getBytes()[B

    move-result-object v12

    array-length v12, v12

    move v8, v12

    move v12, v8

    move-object v13, v0

    iget-object v13, v13, Leditor/rizal/via/so/editor/MainActivity$stringListAdapter$100000002;->val$originalStr:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->getBytes()[B

    move-result-object v13

    array-length v13, v13

    if-gt v12, v13, :cond_67

    const/4 v12, 0x0

    :goto_53
    move v9, v12

    move v12, v9

    if-eqz v12, :cond_61

    add-int/lit8 v3, v3, -0x1

    move-object v12, v1

    move v13, v2

    move v14, v3

    invoke-interface {v12, v13, v14}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v12

    move-object v1, v12

    :cond_61
    move v12, v9

    if-nez v12, :cond_20

    move-object v12, v1

    move-object v0, v12

    return-object v0

    :cond_67
    const/4 v12, 0x1

    goto :goto_53
.end method
