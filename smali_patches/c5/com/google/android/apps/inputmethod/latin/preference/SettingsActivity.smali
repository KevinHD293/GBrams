.class public Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;
.super Lfce;
.source "PG"


# instance fields
.field public p:Lrby;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Lfce;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private final ad()Lad;
    .registers 2

    .line 1
    sget-object v0, Lrbu;->b:Lokc;

    .line 2
    .line 3
    invoke-interface {v0}, Lokc;->g()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_26

    .line 14
    .line 15
    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->ae()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_1a

    .line 20
    .line 21
    new-instance p0, Lfbv;

    .line 22
    .line 23
    invoke-direct {p0}, Lfbv;-><init>()V

    .line 24
    .line 25
    .line 26
    return-object p0

    .line 27
    :cond_1a
    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->af()Z

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    if-eqz p0, :cond_26

    .line 32
    .line 33
    new-instance p0, Lfct;

    .line 34
    .line 35
    invoke-direct {p0}, Lfct;-><init>()V

    .line 36
    .line 37
    .line 38
    return-object p0

    .line 39
    :cond_26
    const/4 p0, 0x0

    .line 40
    return-object p0
.end method

.method private final ae()Z
    .registers 3

    .line 1
    invoke-static {}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->T()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_1b

    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->getBaseContext()Landroid/content/Context;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    if-eqz v0, :cond_1b

    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    const-string v0, "device_demo_mode"

    .line 19
    .line 20
    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    const/4 v0, 0x1

    .line 25
    if-ne p0, v0, :cond_1b

    .line 26
    .line 27
    return v0

    .line 28
    :cond_1b
    return v1
.end method

.method private final af()Z
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->getBaseContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_8

    .line 7
    .line 8
    return v1

    .line 9
    :cond_8
    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->getResources()Landroid/content/res/Resources;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    iget p0, p0, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 18
    .line 19
    const/16 v0, 0xc8

    .line 20
    .line 21
    if-ge p0, v0, :cond_18

    .line 22
    .line 23
    const/4 p0, 0x1

    .line 24
    return p0

    .line 25
    :cond_18
    return v1
.end method


# virtual methods
.method public final onAttachedToWindow()V
    .registers 4

    .line 1
    invoke-super {p0}, Lfce;->onAttachedToWindow()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->getApplicationContext()Landroid/content/Context;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-static {v0}, Lrdb;->e(Landroid/content/Context;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_2e

    .line 13
    .line 14
    new-instance v0, Lihj;

    .line 15
    .line 16
    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->getApplicationContext()Landroid/content/Context;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-static {}, Lqdz;->b()Lqec;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-direct {v0, v1, v2}, Lihj;-><init>(Landroid/content/Context;Lqec;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->getWindow()Landroid/view/Window;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->getWindow()Landroid/view/Window;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    const/4 v2, 0x0

    .line 44
    invoke-virtual {v0, v1, p0, v2}, Lihj;->c(Landroid/view/Window;Landroid/os/IBinder;Z)V

    .line 45
    .line 46
    .line 47
    :cond_2e
    return-void
.end method

.method protected final onCreate(Landroid/os/Bundle;)V
    .registers 7

    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settingshomepage/GboardSettingsHomepageRuntime;->applySettingsHomepagePolicy(Ljava/lang/Object;)V

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->getIntent()Landroid/content/Intent;

    .line 4
    move-result-object v0

    .line 5
    .line 6
    if-eqz v0, :cond_26

    .line 7
    .line 8
    const-string v1, ":settings:fragment_args_key"

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 12
    move-result v0

    .line 13
    .line 14
    if-eqz v0, :cond_26

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lqdz;->b()Lqec;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    sget-object v1, Lqex;->b:Lqex;

    .line 21
    .line 22
    const/16 v2, 0xa

    .line 23
    .line 24
    .line 25
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 26
    move-result-object v2

    .line 27
    const/4 v3, 0x1

    .line 28
    .line 29
    new-array v3, v3, [Ljava/lang/Object;

    .line 30
    const/4 v4, 0x0

    .line 31
    .line 32
    aput-object v2, v3, v4

    .line 33
    .line 34
    .line 35
    invoke-interface {v0, v1, v3}, Lqec;->n(Lqeh;[Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    :cond_26
    invoke-super {p0, p1}, Lfce;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0, p1}, Lcom/bramsgboard/mod/BramsHook;->maybeRedirectSettings(Landroid/app/Activity;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_gbrams_stay

    return-void

    :cond_gbrams_stay
    .line 39
    .line 40
    iget p1, p0, Lqwb;->q:I

    .line 41
    .line 42
    const/16 v0, 0x15

    .line 43
    .line 44
    if-ne p1, v0, :cond_32

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->dismissKeyboardShortcutsHelper()V

    .line 48
    :cond_32
    return-void
.end method

.method public final u()I
    .registers 1

    .line 1
    invoke-static {p0}, Ldto;->a(Landroid/content/Context;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_a

    .line 6
    .line 7
    const p0, 0x7f170eea

    .line 8
    .line 9
    .line 10
    return p0

    .line 11
    :cond_a
    const p0, 0x7f170eeb

    .line 12
    .line 13
    .line 14
    return p0
.end method

.method public final v()Lad;
    .registers 3

    .line 1
    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->ad()Lad;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_7

    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_7
    iget-object v0, p0, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->p:Lrby;

    .line 9
    .line 10
    const v1, 0x7f140a74

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, v1}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->getString(I)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-virtual {v0, p0}, Lrby;->a(Ljava/lang/String;)Lad;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0
.end method

.method public final w(ILjava/lang/String;)Lad;
    .registers 4

    .line 1
    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->ad()Lad;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_7

    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_7
    if-eqz p1, :cond_14

    .line 9
    .line 10
    iget-object p2, p0, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->p:Lrby;

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->getString(I)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    invoke-virtual {p2, p1}, Lrby;->a(Ljava/lang/String;)Lad;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    goto :goto_22

    .line 21
    :cond_14
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    if-nez p1, :cond_21

    .line 26
    .line 27
    iget-object p1, p0, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->p:Lrby;

    .line 28
    .line 29
    invoke-virtual {p1, p2}, Lrby;->a(Ljava/lang/String;)Lad;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    goto :goto_22

    .line 34
    :cond_21
    const/4 p1, 0x0

    .line 35
    :goto_22
    if-eqz p1, :cond_31

    .line 36
    .line 37
    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->getIntent()Landroid/content/Intent;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    const-string p2, ":android:show_fragment_args"

    .line 42
    .line 43
    invoke-virtual {p0, p2}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-virtual {p1, p0}, Lad;->ah(Landroid/os/Bundle;)V

    .line 48
    .line 49
    .line 50
    :cond_31
    return-object p1
.end method

.method public final x()Lad;
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/latin/preference/SettingsActivity;->ad()Lad;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    return-object p0

    .line 8
    :cond_7
    new-instance p0, Lcom/google/android/libraries/inputmethod/preferencewidgets/PreferenceHeaderFragment;

    .line 9
    .line 10
    invoke-direct {p0}, Lcom/google/android/libraries/inputmethod/preferencewidgets/PreferenceHeaderFragment;-><init>()V

    .line 11
    .line 12
    .line 13
    return-object p0
.end method

.method public final y(Landroid/content/Context;Ljava/util/Collection;)V
    .registers 3

    .line 1
    invoke-static {p1, p2}, Lfcl;->d(Landroid/content/Context;Ljava/util/Collection;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method protected final z()Z
    .registers 2

    const/4 p0, 0x0

    return p0
.end method
