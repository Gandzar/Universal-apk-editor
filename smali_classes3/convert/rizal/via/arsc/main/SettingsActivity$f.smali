.class Lconvert/rizal/via/arsc/main/SettingsActivity$f;
.super Ljava/lang/Object;

.implements Landroid/preference/Preference$OnPreferenceChangeListener;

.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lconvert/rizal/via/arsc/main/SettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.field final synthetic a:Lconvert/rizal/via/arsc/main/SettingsActivity;

.method static constructor <clinit>()V
    .registers 52

    return-void
.end method

.method constructor <init>(Lconvert/rizal/via/arsc/main/SettingsActivity;)V
    .registers 53

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    iput-object v1, v0, Lconvert/rizal/via/arsc/main/SettingsActivity$f;->a:Lconvert/rizal/via/arsc/main/SettingsActivity;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .registers 54

    move-object/from16 v2, p2

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    iget-object v1, v0, Lconvert/rizal/via/arsc/main/SettingsActivity$f;->a:Lconvert/rizal/via/arsc/main/SettingsActivity;

    iget-object v1, v1, Lconvert/rizal/via/arsc/main/SettingsActivity;->g:Landroid/preference/EditTextPreference;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/preference/EditTextPreference;->setSummary(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    return v1
.end method
