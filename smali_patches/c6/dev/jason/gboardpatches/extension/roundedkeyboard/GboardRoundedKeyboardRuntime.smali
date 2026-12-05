.class public final Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardRuntime;
.super Ljava/lang/Object;
.source "GboardRoundedKeyboardRuntime.java"


# static fields
.field private static final BOTTOM_OUTLINE_SELECTOR:Ljava/lang/String; = ".keyboard-body-area.keyboard-outline-bottom.clip-to-outline-for-old-android"

.field private static final MAIN_PANEL_SELECTOR:Ljava/lang/String; = ".keyboard-base-area.keyboard-outline"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyThemeAdmission(Z)Z
    .registers 3

    const/4 v0, 0x1

    if-eqz p0, :cond_4

    return v0

    .line 21
    :cond_4
    :try_start_4
    invoke-static {}, Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardRuntime;->readConfigOrNull()Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 22
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig;->isEnabled()Z

    move-result p0
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_12

    if-eqz p0, :cond_11

    return v0

    :cond_11
    const/4 p0, 0x0

    :catchall_12
    return p0
.end method

.method private static readConfigOrNull()Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig;
    .registers 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static resolveEffectiveRadiiDp(Ljava/lang/String;)[F
    .registers 8

    const/4 v0, 0x0

    .line 30
    :try_start_1
    const-string v1, ".keyboard-base-area.keyboard-outline"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_56

    const-string v2, ".keyboard-body-area.keyboard-outline-bottom.clip-to-outline-for-old-android"

    if-nez v1, :cond_12

    .line 31
    :try_start_b
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    return-object v0

    .line 34
    :cond_12
    invoke-static {}, Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardRuntime;->readConfigOrNull()Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig;

    move-result-object v1

    if-eqz v1, :cond_56

    .line 35
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_1f

    goto :goto_56

    .line 38
    :cond_1f
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig;->getMode()Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig$Mode;

    move-result-object v3

    sget-object v4, Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig$Mode;->BOTTOM:Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig$Mode;

    const/4 v5, 0x0

    if-ne v3, v4, :cond_2a

    move v3, v5

    goto :goto_2f

    .line 39
    :cond_2a
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig;->getTopRadiusDp()I

    move-result v3

    int-to-float v3, v3

    .line 40
    :goto_2f
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig;->getMode()Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig$Mode;

    move-result-object v4

    sget-object v6, Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig$Mode;->TOP:Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig$Mode;

    if-ne v4, v6, :cond_39

    move v1, v5

    goto :goto_3e

    .line 41
    :cond_39
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/roundedkeyboard/GboardRoundedKeyboardConfig;->getBottomRadiusDp()I

    move-result v1

    int-to-float v1, v1

    .line 42
    :goto_3e
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    goto :goto_46

    :cond_45
    move v5, v3

    :goto_46
    const/4 p0, 0x4

    .line 45
    new-array p0, p0, [F

    const/4 v2, 0x0

    aput v5, p0, v2

    const/4 v2, 0x1

    aput v5, p0, v2

    const/4 v2, 0x2

    aput v1, p0, v2

    const/4 v2, 0x3

    aput v1, p0, v2
    :try_end_55
    .catchall {:try_start_b .. :try_end_55} :catchall_56

    return-object p0

    :catchall_56
    :cond_56
    :goto_56
    return-object v0
.end method
