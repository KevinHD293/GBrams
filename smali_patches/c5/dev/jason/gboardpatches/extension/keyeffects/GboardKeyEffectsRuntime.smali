.class public final Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;
.super Ljava/lang/Object;
.source "GboardKeyEffectsRuntime.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$ObservingWindowCallback;,
        Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$KeyCapTarget;
    }
.end annotation


# static fields
.field private static volatile hostRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field private static keyColorStep:I

.field private static volatile serviceRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/inputmethodservice/InputMethodService;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smonTouchDown(Landroid/inputmethodservice/InputMethodService;Landroid/view/MotionEvent;)V
    .registers 2

    invoke-static {p0, p1}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->onTouchDown(Landroid/inputmethodservice/InputMethodService;Landroid/view/MotionEvent;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 34
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->serviceRef:Ljava/lang/ref/WeakReference;

    .line 35
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->hostRef:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x0

    .line 36
    sput v0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->keyColorStep:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static classifySoundRole(Landroid/view/View;Landroid/view/ViewGroup;)I
    .registers 5

    if-eqz p0, :cond_ab

    .line 212
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x2

    if-eqz v0, :cond_97

    .line 214
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 215
    const-string v2, "delete"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_95

    const-string v2, "backspace"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_95

    const-string v2, "\u0443\u0434\u0430\u043b\u0438\u0442\u044c"

    .line 216
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_95

    const-string v2, "\u0441\u0442\u0435\u0440\u0435\u0442\u044c"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_34

    goto :goto_95

    .line 219
    :cond_34
    const-string v2, "space"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_94

    const-string v2, "\u043f\u0440\u043e\u0431\u0435\u043b"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_94

    const-string v2, "enter"

    .line 220
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_94

    const-string v2, "\u0432\u0432\u043e\u0434"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_94

    const-string v2, "search"

    .line 221
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_94

    const-string v2, "\u043f\u043e\u0438\u0441\u043a"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_94

    const-string v2, "shift"

    .line 222
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_94

    const-string v2, "caps"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_94

    const-string v2, "symbol"

    .line 223
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_94

    const-string v2, "emoji"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_94

    const-string v2, "send"

    .line 224
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_94

    const-string v2, "\u043e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_97

    :cond_94
    return v1

    :cond_95
    :goto_95
    const/4 p0, 0x1

    return p0

    :cond_97
    if-eqz p1, :cond_ab

    .line 228
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr p1, v0

    cmpl-float p0, p0, p1

    if-lez p0, :cond_ab

    return v1

    :cond_ab
    const/4 p0, 0x0

    return p0
.end method

.method private static ensureBackgroundDrawable(Landroid/view/View;)Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsBackgroundDrawable;
    .registers 3

    .line 172
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 173
    instance-of v1, v0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsBackgroundDrawable;

    if-eqz v1, :cond_b

    check-cast v0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsBackgroundDrawable;

    return-object v0

    .line 176
    :cond_b
    new-instance v1, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsBackgroundDrawable;

    invoke-direct {v1, v0, p0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsBackgroundDrawable;-><init>(Landroid/graphics/drawable/Drawable;Landroid/view/View;)V

    .line 178
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method private static ensureKeyCapDrawable(Landroid/view/View;Z)Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyCapEffectDrawable;
    .registers 4

    .line 200
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 201
    instance-of v1, v0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyCapEffectDrawable;

    if-eqz v1, :cond_b

    check-cast v0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyCapEffectDrawable;

    return-object v0

    .line 204
    :cond_b
    new-instance v1, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyCapEffectDrawable;

    invoke-direct {v1, v0, p0, p1}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyCapEffectDrawable;-><init>(Landroid/graphics/drawable/Drawable;Landroid/view/View;Z)V

    .line 206
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method private static findKeyViewAt(Landroid/view/View;FF)Landroid/view/View;
    .registers 9

    const/4 v0, 0x0

    if-eqz p0, :cond_67

    .line 236
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_67

    :cond_a
    const/4 v1, 0x2

    .line 237
    new-array v1, v1, [I

    .line 238
    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 239
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 240
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    if-lez v2, :cond_67

    if-lez v3, :cond_67

    const/4 v4, 0x0

    .line 241
    aget v4, v1, v4

    int-to-float v5, v4

    cmpg-float v5, p1, v5

    if-ltz v5, :cond_67

    add-int/2addr v4, v2

    int-to-float v2, v4

    cmpl-float v2, p1, v2

    if-gtz v2, :cond_67

    const/4 v2, 0x1

    aget v1, v1, v2

    int-to-float v4, v1

    cmpg-float v4, p2, v4

    if-ltz v4, :cond_67

    add-int/2addr v1, v3

    int-to-float v1, v1

    cmpl-float v1, p2, v1

    if-lez v1, :cond_39

    goto :goto_67

    .line 246
    :cond_39
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4c

    .line 247
    const-string v3, "SoftKeyView"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4c

    return-object p0

    .line 250
    :cond_4c
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_67

    check-cast p0, Landroid/view/ViewGroup;

    .line 251
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    sub-int/2addr v1, v2

    :goto_57
    if-ltz v1, :cond_67

    .line 252
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1, p2}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->findKeyViewAt(Landroid/view/View;FF)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_64

    return-object v2

    :cond_64
    add-int/lit8 v1, v1, -0x1

    goto :goto_57

    :cond_67
    :goto_67
    return-object v0
.end method

.method private static findKeyboardBaseArea(Landroid/view/View;)Landroid/view/ViewGroup;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 275
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    .line 276
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1e

    move-object v3, p0

    check-cast v3, Landroid/view/ViewGroup;

    instance-of v4, v1, Ljava/lang/String;

    if-eqz v4, :cond_1e

    check-cast v1, Ljava/lang/String;

    const-string v4, "keyboard-base-area"

    .line 277
    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1e

    return-object v3

    .line 280
    :cond_1e
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    if-eqz v2, :cond_45

    .line 281
    move-object v3, p0

    check-cast v3, Landroid/view/ViewGroup;

    const/4 v4, -0x1

    if-eq v1, v4, :cond_45

    if-eqz v1, :cond_45

    .line 283
    :try_start_2c
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v1

    .line 284
    const-string v4, "keyboard_holder"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_44

    const-string v4, "input_area"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_42
    .catchall {:try_start_2c .. :try_end_42} :catchall_45

    if-eqz v1, :cond_45

    :cond_44
    return-object v3

    :catchall_45
    :cond_45
    if-eqz v2, :cond_5e

    .line 290
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    .line 291
    :goto_4a
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_5e

    .line 292
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->findKeyboardBaseArea(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v2

    if-eqz v2, :cond_5b

    return-object v2

    :cond_5b
    add-int/lit8 v1, v1, 0x1

    goto :goto_4a

    :cond_5e
    return-object v0
.end method

.method private static installWindowCallbackIfNeeded(Landroid/inputmethodservice/InputMethodService;)V
    .registers 4

    .line 51
    :try_start_0
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_21

    .line 53
    :cond_7
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_e

    goto :goto_21

    .line 55
    :cond_e
    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v1

    if-eqz v1, :cond_21

    .line 56
    instance-of v2, v1, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$ObservingWindowCallback;

    if-eqz v2, :cond_19

    goto :goto_21

    .line 57
    :cond_19
    new-instance v2, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$ObservingWindowCallback;

    invoke-direct {v2, v1, p0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$ObservingWindowCallback;-><init>(Landroid/view/Window$Callback;Landroid/inputmethodservice/InputMethodService;)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_21

    :catchall_21
    :cond_21
    :goto_21
    return-void
.end method

.method public static onInputSessionStarted(Ljava/lang/Object;)V
    .registers 2

    .line 42
    instance-of v0, p0, Landroid/inputmethodservice/InputMethodService;

    if-eqz v0, :cond_10

    check-cast p0, Landroid/inputmethodservice/InputMethodService;

    .line 45
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->serviceRef:Ljava/lang/ref/WeakReference;

    .line 46
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->installWindowCallbackIfNeeded(Landroid/inputmethodservice/InputMethodService;)V

    :cond_10
    return-void
.end method

.method private static onTouchDown(Landroid/inputmethodservice/InputMethodService;Landroid/view/MotionEvent;)V
    .registers 14

    if-eqz p0, :cond_fb

    if-nez p1, :cond_6

    goto/16 :goto_fb

    .line 65
    :cond_6
    :try_start_6
    invoke-static {p0}, Lcom/bramsgboard/mod/GBramsGboardPatchesUi;->shouldAllowGboardKeyEffects(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_gbrams_allow

    goto/16 :goto_fb

    :cond_gbrams_allow
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsSettings;->isEffectsMasterEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 66
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsSettings;->isCustomSoundEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v0, :cond_14

    if-nez v1, :cond_14

    goto/16 :goto_fb

    :cond_14
    const/4 v2, 0x0

    if-eqz v0, :cond_1d

    .line 70
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsSettings;->getEffectMode(Landroid/content/Context;)I

    move-result v3

    move v7, v3

    goto :goto_1e

    :cond_1d
    move v7, v2

    :goto_1e
    if-eqz v0, :cond_25

    .line 72
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsSettings;->getKeyColorMode(Landroid/content/Context;)I

    move-result v3

    goto :goto_26

    :cond_25
    move v3, v2

    .line 75
    :goto_26
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->resolveKeyboardHost(Landroid/inputmethodservice/InputMethodService;)Landroid/view/ViewGroup;

    move-result-object v4

    if-eqz v4, :cond_fb

    .line 76
    invoke-virtual {v4}, Landroid/view/ViewGroup;->isShown()Z

    move-result v5

    if-nez v5, :cond_34

    goto/16 :goto_fb

    :cond_34
    const/4 v5, 0x2

    .line 79
    new-array v6, v5, [I

    .line 80
    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->getLocationOnScreen([I)V

    .line 81
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v8

    .line 82
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    .line 83
    aget v9, v6, v2

    int-to-float v10, v9

    cmpg-float v10, v8, v10

    if-ltz v10, :cond_fb

    const/4 v10, 0x1

    aget v11, v6, v10

    int-to-float v11, v11

    cmpg-float v11, p1, v11

    if-ltz v11, :cond_fb

    .line 84
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getWidth()I

    move-result v11

    add-int/2addr v9, v11

    int-to-float v9, v9

    cmpl-float v9, v8, v9

    if-gtz v9, :cond_fb

    aget v6, v6, v10

    .line 85
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getHeight()I

    move-result v9

    add-int/2addr v6, v9

    int-to-float v6, v6

    cmpl-float v6, p1, v6

    if-lez v6, :cond_69

    goto/16 :goto_fb

    .line 89
    :cond_69
    invoke-static {v4, v8, p1}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->findKeyViewAt(Landroid/view/View;FF)Landroid/view/View;

    move-result-object v11

    if-eqz v1, :cond_76

    .line 93
    invoke-static {v11, v4}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->classifySoundRole(Landroid/view/View;Landroid/view/ViewGroup;)I

    move-result v1

    .line 94
    invoke-static {p0, v1}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeySoundsEngine;->play(Landroid/content/Context;I)V

    :cond_76
    if-nez v0, :cond_7a

    goto/16 :goto_fb

    :cond_7a
    move v0, v8

    .line 101
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsSettings;->getEffectPalette(Landroid/content/Context;)I

    move-result v8

    .line 102
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsSettings;->getEffectIntensity(Landroid/content/Context;)I

    move-result v9

    if-eqz v7, :cond_d0

    .line 106
    invoke-static {v11, v4}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->resolveKeyboardGridContainer(Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_d0

    .line 107
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v4

    if-lez v4, :cond_d0

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v4

    if-lez v4, :cond_d0

    .line 108
    invoke-static {v1}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->ensureBackgroundDrawable(Landroid/view/View;)Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsBackgroundDrawable;

    move-result-object v4

    .line 109
    new-array v6, v5, [I

    .line 110
    invoke-virtual {v1, v6}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 111
    aget v1, v6, v2

    int-to-float v1, v1

    sub-float/2addr v0, v1

    .line 112
    aget v1, v6, v10

    int-to-float v1, v1

    sub-float/2addr p1, v1

    if-eqz v11, :cond_cb

    .line 114
    new-array p1, v5, [I

    .line 115
    invoke-virtual {v11, p1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 116
    aget v0, p1, v2

    aget v1, v6, v2

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {v11}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 117
    aget p1, p1, v10

    aget v1, v6, v10

    sub-int/2addr p1, v1

    int-to-float p1, p1

    invoke-virtual {v11}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v2

    add-float/2addr p1, v1

    :cond_cb
    move v6, p1

    move v5, v0

    .line 119
    invoke-virtual/range {v4 .. v9}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsBackgroundDrawable;->spawn(FFIII)V

    :cond_d0
    if-eqz v3, :cond_fb

    if-eqz v11, :cond_fb

    .line 125
    invoke-static {v11}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->resolveKeycapTarget(Landroid/view/View;)Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$KeyCapTarget;

    move-result-object p1

    if-eqz p1, :cond_fb

    .line 126
    iget-object v0, p1, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$KeyCapTarget;->view:Landroid/view/View;

    if-eqz v0, :cond_fb

    .line 127
    iget-object v0, p1, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$KeyCapTarget;->view:Landroid/view/View;

    iget-boolean p1, p1, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$KeyCapTarget;->isInnerChild:Z

    .line 128
    invoke-static {v0, p1}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->ensureKeyCapDrawable(Landroid/view/View;Z)Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyCapEffectDrawable;

    move-result-object p1

    .line 129
    sget v0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->keyColorStep:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->keyColorStep:I

    .line 130
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsSettings;->getKeyColorPalette(Landroid/content/Context;)I

    move-result v2

    .line 131
    invoke-static {p0, v2, v0, v10}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsBackgroundDrawable;->pickColor(Landroid/content/Context;IIZ)I

    move-result v0

    .line 132
    invoke-static {p0, v2, v1, v10}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsBackgroundDrawable;->pickColor(Landroid/content/Context;IIZ)I

    move-result p0

    .line 133
    invoke-virtual {p1, v3, v0, p0, v9}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyCapEffectDrawable;->trigger(IIII)V
    :try_end_fb
    .catchall {:try_start_6 .. :try_end_fb} :catchall_fb

    :catchall_fb
    :cond_fb
    :goto_fb
    return-void
.end method

.method private static resolveKeyboardGridContainer(Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 8

    if-eqz p0, :cond_54

    .line 142
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 145
    :goto_8
    instance-of v3, v0, Landroid/view/View;

    if-eqz v3, :cond_46

    check-cast v0, Landroid/view/View;

    const/16 v3, 0xa

    if-ge v2, v3, :cond_46

    .line 146
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3c

    .line 147
    const-string v4, "SoftKeyboardView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_34

    const-string v5, "KeyboardView"

    .line 148
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_34

    const-string v5, "KeyboardHolder"

    .line 149
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3c

    .line 151
    :cond_34
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3b

    return-object v0

    :cond_3b
    move-object v1, v0

    :cond_3c
    if-ne v0, p1, :cond_3f

    goto :goto_46

    .line 158
    :cond_3f
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_46
    :goto_46
    if-eqz v1, :cond_49

    return-object v1

    .line 164
    :cond_49
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_54

    check-cast p0, Landroid/view/View;

    return-object p0

    :cond_54
    return-object p1
.end method

.method private static resolveKeyboardHost(Landroid/inputmethodservice/InputMethodService;)Landroid/view/ViewGroup;
    .registers 3

    .line 260
    sget-object v0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->hostRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_17

    .line 261
    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    if-lez v1, :cond_17

    return-object v0

    .line 264
    :cond_17
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_41

    .line 265
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-nez v1, :cond_25

    goto :goto_41

    .line 266
    :cond_25
    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 267
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_41

    check-cast p0, Landroid/view/ViewGroup;

    .line 268
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->findKeyboardBaseArea(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object p0

    if-eqz p0, :cond_40

    .line 269
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime;->hostRef:Ljava/lang/ref/WeakReference;

    :cond_40
    return-object p0

    :cond_41
    :goto_41
    return-object v0
.end method

.method private static resolveKeycapTarget(Landroid/view/View;)Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$KeyCapTarget;
    .registers 6

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 184
    :cond_4
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_41

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    move v2, v1

    .line 185
    :goto_d
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_41

    .line 186
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 187
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_3e

    instance-of v4, v3, Landroid/widget/TextView;

    if-nez v4, :cond_3e

    instance-of v4, v3, Landroid/widget/ImageView;

    if-nez v4, :cond_3e

    .line 190
    invoke-virtual {v3}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_3e

    .line 191
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v4

    if-lez v4, :cond_3e

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v4

    if-lez v4, :cond_3e

    .line 192
    new-instance p0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$KeyCapTarget;

    const/4 v0, 0x1

    invoke-direct {p0, v3, v0}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$KeyCapTarget;-><init>(Landroid/view/View;Z)V

    return-object p0

    :cond_3e
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 196
    :cond_41
    new-instance v0, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$KeyCapTarget;

    invoke-direct {v0, p0, v1}, Ldev/jason/gboardpatches/extension/keyeffects/GboardKeyEffectsRuntime$KeyCapTarget;-><init>(Landroid/view/View;Z)V

    return-object v0
.end method
