.class Leditor/rizal/via/so/editor/MainActivity$100000013;
.super Ljava/lang/Object;

.implements Landroid/content/DialogInterface$OnClickListener;

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leditor/rizal/via/so/editor/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000013"
.end annotation

.field private static final short:[S

.field private final this$0:Leditor/rizal/via/so/editor/MainActivity;

.field private final val$exit:Z

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x23

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Leditor/rizal/via/so/editor/MainActivity$100000013;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x167s
        0x12bs
        0x128s
        0x122s
        0x55as
        0x56ds
        0x56ds
        0x570s
        0x56ds
        0x53fs
        0x568s
        0x577s
        0x57as
        0x571s
        0x53fs
        0x56ds
        0x57as
        0x571s
        0x57es
        0x572s
        0x57as
        0x57bs
        0x53fs
        0x56bs
        0x577s
        0x57as
        0x53fs
        0x579s
        0x576s
        0x573s
        0x57as
        0x525s
        0x53fs
        0x53as
        0x56cs
    .end array-data
.end method

.method constructor <init>(Leditor/rizal/via/so/editor/MainActivity;Z)V
    .registers 60

    move/from16 v8, p2

    move-object/from16 v7, p1

    move-object/from16 v6, p0

    move-object v0, v6

    move-object v1, v7

    move v2, v8

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Leditor/rizal/via/so/editor/MainActivity$100000013;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v4, v0

    move v5, v2

    iput-boolean v5, v4, Leditor/rizal/via/so/editor/MainActivity$100000013;->val$exit:Z

    return-void
.end method

.method static access$0(Leditor/rizal/via/so/editor/MainActivity$100000013;)Leditor/rizal/via/so/editor/MainActivity;
    .registers 56

    move-object/from16 v4, p0

    move-object v0, v4

    move-object v3, v0

    iget-object v3, v3, Leditor/rizal/via/so/editor/MainActivity$100000013;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 68
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/DialogInterface;",
            "I)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move/from16 v16, p2

    move-object/from16 v15, p1

    move-object/from16 v14, p0

    move-object v0, v14

    move-object v1, v15

    move/from16 v2, v16

    new-instance v8, Ljava/io/File;

    move-object v13, v8

    move-object v8, v13

    move-object v9, v13

    move-object v10, v0

    iget-object v10, v10, Leditor/rizal/via/so/editor/MainActivity$100000013;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v10}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000028(Leditor/rizal/via/so/editor/MainActivity;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v4, v8

    new-instance v8, Ljava/io/File;

    move-object v13, v8

    move-object v8, v13

    move-object v9, v13

    new-instance v10, Ljava/lang/StringBuffer;

    move-object v13, v10

    move-object v10, v13

    move-object v11, v13

    invoke-direct {v11}, Ljava/lang/StringBuffer;-><init>()V

    move-object v11, v0

    iget-object v11, v11, Leditor/rizal/via/so/editor/MainActivity$100000013;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v11}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000028(Leditor/rizal/via/so/editor/MainActivity;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v10

    sget-object v53, Leditor/rizal/via/so/editor/MainActivity$100000013;->short:[S

    const v56, 0xdd6d

    const-string v52, "\u06e1\u06e5"

    invoke-static/range {v52 .. v52}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v52

    xor-int v56, v56, v52

    const v54, 0x1abd8c

    const-string v52, "\u06e5\u06df\u06e6"

    invoke-static/range {v52 .. v52}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v52

    xor-int v54, v54, v52

    const v55, 0x1ababb

    const-string v52, "\u06e4\u06e7\u06e2"

    invoke-static/range {v52 .. v52}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v52

    xor-int v55, v55, v52

    invoke-static/range {v53 .. v56}, Lorg2/jf/dexlib2/dexbacked/value/۟ۡۤۡ;->۟ۦۢۥۨ([SIII)Ljava/lang/String;

    move-result-object v53

    move-object/from16 v11, v53

    invoke-virtual {v10, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v5, v8

    move-object v8, v4

    move-object v9, v5

    invoke-virtual {v8, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_99

    move-object v8, v4

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    move-result v8

    new-instance v8, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;

    move-object v13, v8

    move-object v8, v13

    move-object v9, v13

    move-object v10, v0

    iget-object v10, v10, Leditor/rizal/via/so/editor/MainActivity$100000013;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    move-object v11, v0

    iget-boolean v11, v11, Leditor/rizal/via/so/editor/MainActivity$100000013;->val$exit:Z

    invoke-direct {v9, v10, v11}, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;-><init>(Leditor/rizal/via/so/editor/MainActivity;Z)V

    move-object v6, v8

    move-object v8, v6

    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/String;

    move-object v13, v9

    move-object v9, v13

    move-object v10, v13

    const/4 v11, 0x0

    move-object v12, v0

    iget-object v12, v12, Leditor/rizal/via/so/editor/MainActivity$100000013;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v12}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000028(Leditor/rizal/via/so/editor/MainActivity;)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v11

    invoke-virtual {v8, v9}, Leditor/rizal/via/so/editor/MainActivity$SaveFileTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v8

    :goto_98
    return-void

    :cond_99
    move-object v8, v0

    iget-object v8, v8, Leditor/rizal/via/so/editor/MainActivity$100000013;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    new-instance v9, Ljava/lang/StringBuffer;

    move-object v13, v9

    move-object v9, v13

    move-object v10, v13

    invoke-direct {v10}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v53, Leditor/rizal/via/so/editor/MainActivity$100000013;->short:[S

    const v56, 0x1ac31d

    const-string v52, "\u06e7\u06e7\u06e2"

    invoke-static/range {v52 .. v52}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v52

    xor-int v56, v56, v52

    const v54, 0x1abe0c

    const-string v52, "\u06e5\u06e3\u06e6"

    invoke-static/range {v52 .. v52}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v52

    xor-int v54, v54, v52

    const v55, 0xdce0

    const-string v52, "\u06e8\u06e7"

    invoke-static/range {v52 .. v52}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v52

    xor-int v55, v55, v52

    invoke-static/range {v53 .. v56}, Lcom/android/dx/command/dump/۟ۡ۠۠۠;->ۦۧۨۤ([SIII)Ljava/lang/String;

    move-result-object v53

    move-object/from16 v10, v53

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    move-object v10, v0

    iget-object v10, v10, Leditor/rizal/via/so/editor/MainActivity$100000013;->this$0:Leditor/rizal/via/so/editor/MainActivity;

    invoke-static {v10}, Leditor/rizal/via/so/editor/MainActivity;->access$L1000028(Leditor/rizal/via/so/editor/MainActivity;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Leditor/rizal/via/so/editor/MainActivity;->showMessage(Landroid/content/Context;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;

    move-result-object v8

    invoke-virtual {v8}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v8

    goto :goto_98
.end method
