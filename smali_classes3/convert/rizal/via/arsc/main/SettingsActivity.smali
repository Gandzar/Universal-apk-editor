.class public Lconvert/rizal/via/arsc/main/SettingsActivity;
.super Landroid/preference/PreferenceActivity;

.field private static final short:[S

.field a:Landroid/content/SharedPreferences;

.field b:Landroid/preference/SwitchPreference;

.field c:Landroid/preference/SwitchPreference;

.field d:Landroid/preference/SwitchPreference;

.field e:Landroid/preference/SwitchPreference;

.field f:Landroid/preference/SwitchPreference;

.field g:Landroid/preference/EditTextPreference;

.method static constructor <clinit>()V
    .registers 52

    const v0, 0x62

    new-array v0, v0, [S

    fill-array-data v0, :array_c

    sput-object v0, Lconvert/rizal/via/arsc/main/SettingsActivity;->short:[S

    return-void

    nop

    :array_c
    .array-data 2
        0x335s
        0x32fs
        0x321s
        0x328s
        0x303s
        0x328s
        0x327s
        0x324s
        0x32as
        0x323s
        0x439s
        0x43bs
        0x430s
        0x421s
        0x438s
        0x431s
        0x411s
        0x43as
        0x435s
        0x436s
        0x438s
        0x431s
        0x290s
        0x29ds
        0x292s
        0x29bs
        0x289s
        0x29ds
        0x29bs
        0x299s
        0x2b9s
        0x292s
        0x29ds
        0x29es
        0x290s
        0x299s
        0x652s
        0x64fs
        0x643s
        0x645s
        0x656s
        0x654s
        0x643s
        0x679s
        0x656s
        0x643s
        0x65es
        0x641s
        0x652s
        0x67bs
        0x65es
        0x655s
        0x644s
        0x672s
        0x659s
        0x656s
        0x655s
        0x65bs
        0x652s
        0xa7ds
        0xa79s
        0xa63s
        0xa7ds
        0xa71s
        0xa64s
        0xa73s
        0xa78s
        0xa79s
        0xa7es
        0xa77s
        0xa40s
        0xa71s
        0xa73s
        0xa7bs
        0xa71s
        0xa77s
        0xa75s
        0xa63s
        0xa55s
        0xa7es
        0xa71s
        0xa72s
        0xa7cs
        0xa75s
        0x114s
        0x119s
        0x116s
        0x11fs
        0x10ds
        0x119s
        0x11fs
        0x11ds
        0x13bs
        0x117s
        0x11cs
        0x11ds
        0x3fes
        0x3f9s
    .end array-data
.end method

.method public constructor <init>()V
    .registers 52

    move-object/from16 v0, p0

    invoke-direct {v0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 60

    move-object/from16 v8, p1

    move-object/from16 v7, p0

    invoke-super {v7, v8}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    const v8, 0x7f050005

    invoke-virtual {v7, v8}, Landroid/preference/PreferenceActivity;->addPreferencesFromResource(I)V

    invoke-static {v7}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    iput-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->a:Landroid/content/SharedPreferences;

    invoke-virtual {v7}, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    sget-object v27, Lconvert/rizal/via/arsc/main/SettingsActivity;->short:[S

    const v30, 0x1aa9b8

    const-string v26, "\u06e0\u06e1\u06df"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v30, v30, v26

    const v28, 0x1aaac2

    const-string v26, "\u06e0\u06df\u06e1"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v28, v28, v26

    const v29, 0x1aa72c

    const-string v26, "\u06df\u06e0\u06e7"

    invoke-static/range {v26 .. v26}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v26

    xor-int v29, v29, v26

    invoke-static/range {v27 .. v30}, Lcom/a/b/a/e/ۣۡۤۦ;->ۣۧ۟ۤ([SIII)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v0, v27

    invoke-virtual {v8, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Landroid/preference/SwitchPreference;

    iput-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->b:Landroid/preference/SwitchPreference;

    invoke-virtual {v7}, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    sget-object v15, Lconvert/rizal/via/arsc/main/SettingsActivity;->short:[S

    const v18, 0x1ac130

    const-string v14, "\u06e7\u06e2\u06df"

    invoke-static {v14}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v14

    xor-int v18, v18, v14

    const v16, 0x1ac503

    const-string v14, "\u06e7\u06df\u06e1"

    invoke-static {v14}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v14

    xor-int v16, v16, v14

    const v17, 0xdc53

    const-string v14, "\u06e3\u06e2"

    invoke-static {v14}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v14

    xor-int v17, v17, v14

    invoke-static/range {v15 .. v18}, Landroid/support/documentfile/ۤۡۡۨ;->ۣۡ۠۟([SIII)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v1, v15

    invoke-virtual {v8, v1}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Landroid/preference/SwitchPreference;

    iput-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->c:Landroid/preference/SwitchPreference;

    invoke-virtual {v7}, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    sget-object v24, Lconvert/rizal/via/arsc/main/SettingsActivity;->short:[S

    const v27, 0x1ac7bb

    const-string v23, "\u06e7\u06e1\u06e1"

    invoke-static/range {v23 .. v23}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v23

    xor-int v27, v27, v23

    const v25, 0xdcea

    const-string v23, "\u06e8\u06e4"

    invoke-static/range {v23 .. v23}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v23

    xor-int v25, v25, v23

    const v26, 0x1ab6ad

    const-string v23, "\u06e3\u06e4\u06e4"

    invoke-static/range {v23 .. v23}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v23

    xor-int v26, v26, v23

    invoke-static/range {v24 .. v27}, Lorg/apache/commons/io/comparator/۟ۢۥۣۤ;->ۧۡۧ۠([SIII)Ljava/lang/String;

    move-result-object v24

    move-object/from16 v2, v24

    invoke-virtual {v8, v2}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Landroid/preference/SwitchPreference;

    iput-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->d:Landroid/preference/SwitchPreference;

    invoke-virtual {v7}, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    sget-object v29, Lconvert/rizal/via/arsc/main/SettingsActivity;->short:[S

    const v32, 0x1acff1

    const-string v28, "\u06e8\u06e7\u06e5"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v32, v32, v28

    const v30, 0x1aaf85

    const-string v28, "\u06e1\u06e8\u06e8"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v30, v30, v28

    const v31, 0xdc12

    const-string v28, "\u06e0\u06e5"

    invoke-static/range {v28 .. v28}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v28

    xor-int v31, v31, v28

    invoke-static/range {v29 .. v32}, Lcom/memetix/mst/speak/ۨۧۥۤ;->۠ۤۨۧ([SIII)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v3, v29

    invoke-virtual {v8, v3}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Landroid/preference/SwitchPreference;

    iput-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->e:Landroid/preference/SwitchPreference;

    invoke-virtual {v7}, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    sget-object v35, Lconvert/rizal/via/arsc/main/SettingsActivity;->short:[S

    const v38, 0x1ac3d8

    const-string v34, "\u06e8\u06e7\u06e7"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v38, v38, v34

    const v36, 0x1ab35b

    const-string v34, "\u06e2\u06e8\u06e6"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v36, v36, v34

    const v37, 0x1abd92

    const-string v34, "\u06e5\u06df\u06e5"

    invoke-static/range {v34 .. v34}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v34

    xor-int v37, v37, v34

    invoke-static/range {v35 .. v38}, Lcom/android/builder/profile/ۣۦۧۤ;->ۣ۟ۡۧۡ([SIII)Ljava/lang/String;

    move-result-object v35

    move-object/from16 v4, v35

    invoke-virtual {v8, v4}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Landroid/preference/SwitchPreference;

    iput-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->f:Landroid/preference/SwitchPreference;

    invoke-virtual {v7}, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v8

    sget-object v18, Lconvert/rizal/via/arsc/main/SettingsActivity;->short:[S

    const v21, 0x1aa6b8

    const-string v17, "\u06df\u06e5\u06e6"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v21, v21, v17

    const v19, 0x1ab775

    const-string v17, "\u06e3\u06e8\u06e6"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v19, v19, v17

    const v20, 0x1ac94b

    const-string v17, "\u06e8\u06e3\u06e2"

    invoke-static/range {v17 .. v17}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v17

    xor-int v20, v20, v17

    invoke-static/range {v18 .. v21}, Landroid/conver/rizall/b/a/a/a/b/ۢۥۥۡ;->۟ۦۧ۟ۨ([SIII)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v5, v18

    invoke-virtual {v8, v5}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v8

    check-cast v8, Landroid/preference/EditTextPreference;

    iput-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->g:Landroid/preference/EditTextPreference;

    iget-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->a:Landroid/content/SharedPreferences;

    const/4 v6, 0x1

    invoke-interface {v8, v0, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    iget-object v0, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->a:Landroid/content/SharedPreferences;

    const/4 v6, 0x0

    invoke-interface {v0, v1, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iget-object v1, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->a:Landroid/content/SharedPreferences;

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iget-object v2, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->a:Landroid/content/SharedPreferences;

    invoke-interface {v2, v3, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iget-object v3, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->a:Landroid/content/SharedPreferences;

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iget-object v4, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->a:Landroid/content/SharedPreferences;

    sget-object v17, Lconvert/rizal/via/arsc/main/SettingsActivity;->short:[S

    const v20, 0x1ac5ad

    const-string v16, "\u06e7\u06e8\u06e2"

    invoke-static/range {v16 .. v16}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v16

    xor-int v20, v20, v16

    const v18, 0x1abdcd

    const-string v16, "\u06e5\u06e0\u06e8"

    invoke-static/range {v16 .. v16}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v16

    xor-int v18, v18, v16

    const v19, 0x1ac9a3

    const-string v16, "\u06e8\u06e6\u06df"

    invoke-static/range {v16 .. v16}, Lsun1/security/pkcs/ۣۢ۟;->ۤۢۡۨ(Ljava/lang/Object;)I

    move-result v16

    xor-int v19, v19, v16

    invoke-static/range {v17 .. v20}, Landroid/support/documentfile/ۤۡۡۨ;->ۣۡ۠۟([SIII)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v6, v17

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->b:Landroid/preference/SwitchPreference;

    invoke-virtual {v5, v8}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    iget-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->c:Landroid/preference/SwitchPreference;

    invoke-virtual {v8, v0}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    iget-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->d:Landroid/preference/SwitchPreference;

    invoke-virtual {v8, v1}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    iget-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->e:Landroid/preference/SwitchPreference;

    invoke-virtual {v8, v2}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    iget-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->f:Landroid/preference/SwitchPreference;

    invoke-virtual {v8, v3}, Landroid/preference/SwitchPreference;->setChecked(Z)V

    iget-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->g:Landroid/preference/EditTextPreference;

    invoke-virtual {v8, v4}, Landroid/preference/EditTextPreference;->setSummary(Ljava/lang/CharSequence;)V

    iget-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->b:Landroid/preference/SwitchPreference;

    new-instance v0, Lconvert/rizal/via/arsc/main/SettingsActivity$a;

    invoke-direct {v0, v7}, Lconvert/rizal/via/arsc/main/SettingsActivity$a;-><init>(Lconvert/rizal/via/arsc/main/SettingsActivity;)V

    invoke-virtual {v8, v0}, Landroid/preference/SwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    iget-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->c:Landroid/preference/SwitchPreference;

    new-instance v0, Lconvert/rizal/via/arsc/main/SettingsActivity$b;

    invoke-direct {v0, v7}, Lconvert/rizal/via/arsc/main/SettingsActivity$b;-><init>(Lconvert/rizal/via/arsc/main/SettingsActivity;)V

    invoke-virtual {v8, v0}, Landroid/preference/SwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    iget-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->d:Landroid/preference/SwitchPreference;

    new-instance v0, Lconvert/rizal/via/arsc/main/SettingsActivity$c;

    invoke-direct {v0, v7}, Lconvert/rizal/via/arsc/main/SettingsActivity$c;-><init>(Lconvert/rizal/via/arsc/main/SettingsActivity;)V

    invoke-virtual {v8, v0}, Landroid/preference/SwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    iget-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->e:Landroid/preference/SwitchPreference;

    new-instance v0, Lconvert/rizal/via/arsc/main/SettingsActivity$d;

    invoke-direct {v0, v7}, Lconvert/rizal/via/arsc/main/SettingsActivity$d;-><init>(Lconvert/rizal/via/arsc/main/SettingsActivity;)V

    invoke-virtual {v8, v0}, Landroid/preference/SwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    iget-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->f:Landroid/preference/SwitchPreference;

    new-instance v0, Lconvert/rizal/via/arsc/main/SettingsActivity$e;

    invoke-direct {v0, v7}, Lconvert/rizal/via/arsc/main/SettingsActivity$e;-><init>(Lconvert/rizal/via/arsc/main/SettingsActivity;)V

    invoke-virtual {v8, v0}, Landroid/preference/SwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    iget-object v8, v7, Lconvert/rizal/via/arsc/main/SettingsActivity;->g:Landroid/preference/EditTextPreference;

    new-instance v0, Lconvert/rizal/via/arsc/main/SettingsActivity$f;

    invoke-direct {v0, v7}, Lconvert/rizal/via/arsc/main/SettingsActivity$f;-><init>(Lconvert/rizal/via/arsc/main/SettingsActivity;)V

    invoke-virtual {v8, v0}, Landroid/preference/EditTextPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    return-void
.end method
