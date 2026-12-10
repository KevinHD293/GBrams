.class public final Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;
.super Ljava/lang/Object;
.source "GboardTextShortcutsRuntime.java"


# static fields
.field private static final MAIN_HANDLER:Landroid/os/Handler;

.field private static final SUGGESTION_CHIP_TAG:Ljava/lang/String; = "gboard_text_shortcut_suggestion_chip"

.field private static final UNDO_WINDOW_MS:J = 0x1770L

.field private static volatile activeServiceRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/inputmethodservice/InputMethodService;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile candidatesHostRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile lastExpandedText:Ljava/lang/String;

.field private static volatile lastExpansionTimeMs:J

.field private static volatile lastOriginalShortcut:Ljava/lang/String;

.field private static volatile passwordFieldActive:Z

.field private static volatile pendingQuickAddDialog:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 55
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->MAIN_HANDLER:Landroid/os/Handler;

    .line 56
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->activeServiceRef:Ljava/lang/ref/WeakReference;

    .line 57
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->candidatesHostRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildSuggestionChipView(Landroid/content/Context;)Landroid/widget/TextView;
    .registers 6

    .line 347
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 348
    const-string v1, "gboard_text_shortcut_suggestion_chip"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const/4 v1, 0x1

    .line 349
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 350
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v1, 0x2

    const/high16 v2, 0x41700000    # 15.0f

    .line 351
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 352
    const-string v1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v1, 0x11

    .line 353
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v1, 0xc

    .line 354
    invoke-static {p0, v1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x4

    invoke-static {p0, v3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, v2, v4, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private static clearUndoState()V
    .registers 2

    const/4 v0, 0x0

    .line 711
    sput-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->lastExpandedText:Ljava/lang/String;

    .line 712
    sput-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->lastOriginalShortcut:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 713
    sput-wide v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->lastExpansionTimeMs:J

    return-void
.end method

.method public static consumePendingQuickAddDialog()Z
    .registers 2

    .line 65
    sget-boolean v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->pendingQuickAddDialog:Z

    const/4 v1, 0x0

    .line 66
    sput-boolean v1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->pendingQuickAddDialog:Z

    return v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    int-to-float p1, p1

    .line 673
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static extractTrailingToken(Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_2c

    .line 738
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_2c

    .line 741
    :cond_a
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    move v2, v1

    :goto_f
    if-lez v2, :cond_20

    add-int/lit8 v3, v2, -0x1

    .line 743
    invoke-interface {p0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v3

    if-nez v3, :cond_20

    add-int/lit8 v2, v2, -0x1

    goto :goto_f

    :cond_20
    if-ne v2, v1, :cond_23

    return-object v0

    .line 749
    :cond_23
    invoke-interface {p0, v2, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2c
    :goto_2c
    return-object v0
.end method

.method private static findCandidatesAreaHost(Landroid/view/View;)Landroid/view/ViewGroup;
    .registers 10

    .line 397
    const-string v0, ".for-candidate-key"

    invoke-static {p0, v0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hasTagContaining(Landroid/view/View;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, ".candidates-area"

    const/4 v4, 0x1

    if-nez v1, :cond_15

    .line 398
    invoke-static {p0, v3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hasTagContaining(Landroid/view/View;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_15

    :cond_13
    move v1, v2

    goto :goto_16

    :cond_15
    :goto_15
    move v1, v4

    :goto_16
    const/4 v5, 0x0

    move-object v6, v5

    :goto_18
    const/4 v7, 0x6

    if-ge v2, v7, :cond_53

    if-eqz p0, :cond_53

    .line 402
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v7, p0, Landroid/view/ViewGroup;

    if-eqz v7, :cond_53

    check-cast p0, Landroid/view/ViewGroup;

    .line 403
    invoke-static {p0, v0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hasTagContaining(Landroid/view/View;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2e

    move v1, v4

    .line 406
    :cond_2e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_41

    .line 407
    const-string v8, "Candidate"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_41

    move v1, v4

    .line 410
    :cond_41
    invoke-static {p0, v3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hasTagContaining(Landroid/view/View;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_49

    move-object v6, p0

    move v1, v4

    :cond_49
    if-eqz v1, :cond_50

    .line 414
    instance-of v7, p0, Landroid/widget/FrameLayout;

    if-eqz v7, :cond_50

    return-object p0

    :cond_50
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_53
    if-eqz v1, :cond_56

    return-object v6

    :cond_56
    return-object v5
.end method

.method private static findChipInParent(Landroid/view/ViewGroup;)Landroid/widget/TextView;
    .registers 5

    const/4 v0, 0x0

    .line 337
    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_21

    .line 338
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 339
    const-string v2, "gboard_text_shortcut_suggestion_chip"

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_1e

    check-cast v1, Landroid/widget/TextView;

    return-object v1

    :cond_1e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_21
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findSampleCandidateTextView(Landroid/view/View;)Landroid/widget/TextView;
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_43

    .line 655
    const-string v1, "gboard_text_shortcut_suggestion_chip"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_43

    .line 658
    :cond_10
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_28

    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_28

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_28

    return-object v1

    .line 661
    :cond_28
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_43

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    .line 662
    :goto_2f
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_43

    .line 663
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->findSampleCandidateTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_40

    return-object v2

    :cond_40
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    :cond_43
    :goto_43
    return-object v0
.end method

.method private static hasTagContaining(Landroid/view/View;Ljava/lang/String;)Z
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_8

    .line 426
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    .line 427
    :goto_8
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_16

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private static hideSuggestionChip()V
    .registers 3

    .line 301
    sget-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->candidatesHostRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_b

    goto :goto_29

    .line 305
    :cond_b
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->resolveOverlayParent(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    move-result-object v0

    if-nez v0, :cond_12

    goto :goto_29

    .line 309
    :cond_12
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->findChipInParent(Landroid/view/ViewGroup;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_29

    .line 311
    invoke-virtual {v1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/16 v2, 0x8

    .line 312
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 313
    invoke-static {v0, v1, v2}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->setSiblingCandidatesAlpha(Landroid/view/ViewGroup;Landroid/view/View;F)V

    :cond_29
    :goto_29
    return-void
.end method

.method public static isBackspaceEvent(ILjava/lang/String;)Z
    .registers 2

    const/16 p1, 0x43

    if-eq p0, p1, :cond_b

    const/16 p1, -0x2710

    if-ne p0, p1, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method public static isBackspaceEvent(Ljava/lang/String;I)Z
    .registers 2

    .line 717
    invoke-static {p1, p0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->isBackspaceEvent(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static isDarkTheme(Landroid/content/Context;Landroid/view/View;)Z
    .registers 6

    .line 643
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->findSampleCandidateTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_20

    .line 645
    invoke-virtual {p1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p1

    .line 646
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    const/16 v3, 0x80

    if-le v2, v3, :cond_20

    .line 647
    invoke-static {p1}, Landroid/graphics/Color;->luminance(I)F

    move-result p0

    const/high16 p1, 0x3f000000    # 0.5f

    cmpl-float p0, p0, p1

    if-lez p0, :cond_1f

    return v0

    :cond_1f
    return v1

    .line 650
    :cond_20
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 p1, 0x20

    if-ne p0, p1, :cond_31

    return v0

    :cond_31
    return v1
.end method

.method private static isFrostedGlassActive(Landroid/content/Context;)Z
    .registers 2

    .line 389
    :try_start_0
    const-string v0, "gboard_patches_settings"

    .line 390
    invoke-static {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettings;->openPreferences(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 389
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassSettings;->readEnabled(Landroid/content/SharedPreferences;)Z

    move-result p0
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    return p0

    :catchall_b
    const/4 p0, 0x0

    return p0
.end method

.method public static isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 756
    :cond_4
    iget p0, p0, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit8 v1, p0, 0xf

    and-int/lit16 p0, p0, 0xff0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1c

    const/16 v1, 0x80

    if-eq p0, v1, :cond_1b

    const/16 v1, 0xe0

    if-eq p0, v1, :cond_1b

    const/16 v1, 0x90

    if-ne p0, v1, :cond_1a

    goto :goto_1b

    :cond_1a
    return v0

    :cond_1b
    :goto_1b
    return v2

    :cond_1c
    const/4 v3, 0x2

    if-ne v1, v3, :cond_24

    const/16 v1, 0x10

    if-ne p0, v1, :cond_24

    return v2

    :cond_24
    return v0
.end method

.method static synthetic lambda$showAttachedQuickDialog$2(Landroid/inputmethodservice/InputMethodService;Landroid/widget/EditText;Landroid/view/View;)V
    .registers 3

    .line 486
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->readClipboardText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 487
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_14

    .line 488
    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 489
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_14
    return-void
.end method

.method static synthetic lambda$showAttachedQuickDialog$3(Landroid/inputmethodservice/InputMethodService;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 511
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->openFullSettings(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$showAttachedQuickDialog$4(Landroid/inputmethodservice/InputMethodService;Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 4

    .line 551
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object p0

    if-eqz p0, :cond_c

    .line 553
    iget-object p1, p1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;->phrase:Ljava/lang/String;

    const/4 p3, 0x1

    invoke-interface {p0, p1, p3}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 555
    :cond_c
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$showAttachedQuickDialog$5(Landroid/widget/EditText;Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;Landroid/widget/EditText;Landroid/view/View;)V
    .registers 4

    .line 564
    iget-object p3, p1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;->shortcut:Ljava/lang/String;

    invoke-virtual {p0, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 565
    iget-object p1, p1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;->phrase:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 566
    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method

.method static synthetic lambda$showAttachedQuickDialog$6(Landroid/inputmethodservice/InputMethodService;Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;[Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 4

    .line 575
    iget-object p1, p1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;->shortcut:Ljava/lang/String;

    invoke-static {p0, p1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings;->deleteEntry(Landroid/content/Context;Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 576
    aget-object p0, p2, p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$showAttachedQuickDialog$7(Landroid/widget/LinearLayout;Landroid/inputmethodservice/InputMethodService;Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/EditText;[Ljava/lang/Runnable;)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 517
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 519
    invoke-static {v1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings;->readEntries(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 520
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/high16 v4, 0x3f400000    # 0.75f

    const/16 v5, 0x8

    if-eqz v3, :cond_3e

    .line 521
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 522
    sget v3, Ldev/jason/gboardpatches/extension/R$string;->gboard_text_shortcuts_empty_summary:I

    invoke-static {v1, v3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x4

    .line 523
    invoke-static {v1, v3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v1, v5}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v1, v3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v1, v5}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v2, v6, v7, v3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 524
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 525
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 528
    :cond_3e
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_42
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_112

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;

    .line 529
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    .line 530
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    .line 531
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v8, 0x6

    .line 532
    invoke-static {v1, v8}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v1, v5}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v1, v8}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {v1, v5}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v6, v9, v10, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 534
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 535
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 536
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v7, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 538
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 539
    iget-object v12, v3, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;->shortcut:Ljava/lang/String;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 540
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v12, 0x41600000    # 14.0f

    const/4 v13, 0x2

    .line 541
    invoke-virtual {v11, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 542
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 543
    iget-object v14, v3, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;->phrase:Ljava/lang/String;

    const/16 v15, 0xa

    const/16 v5, 0x20

    invoke-virtual {v14, v15, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 544
    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 545
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 546
    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setAlpha(F)V

    const/high16 v5, 0x41400000    # 12.0f

    .line 547
    invoke-virtual {v12, v13, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 548
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 549
    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 550
    new-instance v5, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda0;

    move-object/from16 v9, p2

    invoke-direct {v5, v1, v3, v9}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda0;-><init>(Landroid/inputmethodservice/InputMethodService;Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;Landroid/app/AlertDialog;)V

    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 557
    invoke-virtual {v6, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 559
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 560
    const-string v8, "\u270e"

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 561
    invoke-virtual {v5, v7}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 562
    invoke-virtual {v5, v7}, Landroid/widget/Button;->setMinWidth(I)V

    .line 563
    new-instance v8, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda1;

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    invoke-direct {v8, v10, v3, v11}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda1;-><init>(Landroid/widget/EditText;Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;Landroid/widget/EditText;)V

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 568
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 570
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 571
    const-string v8, "\u2715"

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 572
    invoke-virtual {v5, v7}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 573
    invoke-virtual {v5, v7}, Landroid/widget/Button;->setMinWidth(I)V

    .line 574
    new-instance v7, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda2;

    move-object/from16 v8, p5

    invoke-direct {v7, v1, v3, v8}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda2;-><init>(Landroid/inputmethodservice/InputMethodService;Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Entry;[Ljava/lang/Runnable;)V

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 578
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 580
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v5, 0x8

    goto/16 :goto_42

    :cond_112
    return-void
.end method

.method static synthetic lambda$showAttachedQuickDialog$8(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/inputmethodservice/InputMethodService;[Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 8

    .line 585
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    const-string v0, ""

    if-nez p4, :cond_a

    move-object p4, v0

    goto :goto_16

    :cond_a
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    .line 586
    :goto_16
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    if-nez v1, :cond_1e

    move-object v1, v0

    goto :goto_26

    :cond_1e
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_26
    const/4 v2, 0x0

    .line 587
    invoke-static {p2, v2, p4, v1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings;->upsertEntry(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_39

    .line 588
    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 589
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x0

    .line 590
    aget-object p0, p3, p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_39
    return-void
.end method

.method static synthetic lambda$showQuickOverlayDialog$1(Landroid/content/Context;)V
    .registers 1

    .line 435
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->showQuickOverlayDialog(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$showSuggestionChip$0(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .registers 5

    const/4 v0, 0x3

    .line 281
    invoke-virtual {p3, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 282
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object p0

    if-eqz p0, :cond_25

    .line 285
    :try_start_a
    invoke-interface {p0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_25

    .line 287
    :try_start_d
    invoke-interface {p0}, Landroid/view/inputmethod/InputConnection;->finishComposingText()Z

    .line 288
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 p3, 0x0

    invoke-interface {p0, p1, p3}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    const/4 p1, 0x1

    .line 289
    invoke-interface {p0, p2, p1}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z
    :try_end_1c
    .catchall {:try_start_d .. :try_end_1c} :catchall_20

    .line 291
    :try_start_1c
    invoke-interface {p0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    goto :goto_25

    :catchall_20
    move-exception p1

    invoke-interface {p0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 292
    throw p1
    :try_end_25
    .catchall {:try_start_1c .. :try_end_25} :catchall_25

    .line 296
    :catchall_25
    :cond_25
    :goto_25
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return-void
.end method

.method public static maybeHandleInputEvent(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 122
    :cond_4
    invoke-static {}, LBramsLatinBridge;->shouldDeferTextShortcutsToSmartEngine()Z

    move-result v1

    if-eqz v1, :cond_gbrams_cont

    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return v0

    :cond_gbrams_cont
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->activeServiceRef:Ljava/lang/ref/WeakReference;

    .line 123
    sget-boolean v1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->passwordFieldActive:Z

    if-eqz v1, :cond_13

    .line 124
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return v0

    :cond_13
    if-eqz p1, :cond_1e

    .line 127
    const-string v1, "PRESS"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1e

    return v0

    .line 131
    :cond_1e
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings;->readSnapshot(Landroid/content/Context;)Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;

    move-result-object p1

    .line 132
    iget-boolean v1, p1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;->enabled:Z

    if-eqz v1, :cond_7b

    iget-object v1, p1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;->shortcutToPhrase:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2f

    goto :goto_7b

    .line 137
    :cond_2f
    invoke-static {p3, p2}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->isBackspaceEvent(ILjava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_4e

    .line 138
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;->autoExpandsOnSpace()Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 139
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object p0

    invoke-static {p0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->maybeUndoLastExpansion(Landroid/view/inputmethod/InputConnection;)Z

    move-result p0

    if-eqz p0, :cond_4a

    .line 140
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return v2

    .line 143
    :cond_4a
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->scheduleSuggestionRefresh()V

    return v0

    .line 147
    :cond_4e
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;->autoExpandsOnSpace()Z

    move-result v1

    if-eqz v1, :cond_6a

    .line 148
    invoke-static {p2, p3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->resolveTriggerText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_6a

    .line 150
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object p0

    if-eqz p0, :cond_6a

    .line 151
    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->tryExpandBeforeCursor(Landroid/view/inputmethod/InputConnection;Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6a

    .line 152
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return v2

    .line 158
    :cond_6a
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->clearUndoState()V

    .line 159
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;->showsSuggestionChip()Z

    move-result p0

    if-eqz p0, :cond_77

    .line 160
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->scheduleSuggestionRefresh()V

    goto :goto_7a

    .line 162
    :cond_77
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    :goto_7a
    return v0

    .line 133
    :cond_7b
    :goto_7b
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return v0
.end method

.method private static maybeUndoLastExpansion(Landroid/view/inputmethod/InputConnection;)Z
    .registers 8

    .line 681
    sget-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->lastExpandedText:Ljava/lang/String;

    .line 682
    sget-object v1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->lastOriginalShortcut:Ljava/lang/String;

    .line 683
    sget-wide v2, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->lastExpansionTimeMs:J

    .line 684
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->clearUndoState()V

    const/4 v4, 0x0

    if-eqz p0, :cond_4c

    if-eqz v0, :cond_4c

    if-nez v1, :cond_11

    goto :goto_4c

    .line 688
    :cond_11
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v2

    const-wide/16 v2, 0x1770

    cmp-long v2, v5, v2

    if-lez v2, :cond_1d

    return v4

    .line 692
    :cond_1d
    :try_start_1d
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-interface {p0, v2, v4}, Landroid/view/inputmethod/InputConnection;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_4c

    .line 693
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32

    goto :goto_4c

    .line 696
    :cond_32
    invoke-interface {p0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z
    :try_end_35
    .catchall {:try_start_1d .. :try_end_35} :catchall_4c

    .line 698
    :try_start_35
    invoke-interface {p0}, Landroid/view/inputmethod/InputConnection;->finishComposingText()Z

    .line 699
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-interface {p0, v0, v4}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    const/4 v0, 0x1

    .line 700
    invoke-interface {p0, v1, v0}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z
    :try_end_43
    .catchall {:try_start_35 .. :try_end_43} :catchall_47

    .line 702
    :try_start_43
    invoke-interface {p0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    return v0

    :catchall_47
    move-exception v0

    invoke-interface {p0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 703
    throw v0
    :try_end_4c
    .catchall {:try_start_43 .. :try_end_4c} :catchall_4c

    :catchall_4c
    :cond_4c
    :goto_4c
    return v4
.end method

.method public static onInputSessionStarted(Ljava/lang/Object;Landroid/view/inputmethod/EditorInfo;)V
    .registers 3

    .line 74
    instance-of v0, p0, Landroid/inputmethodservice/InputMethodService;

    if-eqz v0, :cond_d

    check-cast p0, Landroid/inputmethodservice/InputMethodService;

    .line 75
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->activeServiceRef:Ljava/lang/ref/WeakReference;

    .line 77
    :cond_d
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result p0

    sput-boolean p0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->passwordFieldActive:Z

    .line 78
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->clearUndoState()V

    .line 79
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return-void
.end method

.method public static onSoftKeyBound(Landroid/view/View;)V
    .registers 3

    if-eqz p0, :cond_30

    .line 83
    sget-boolean v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->passwordFieldActive:Z

    if-eqz v0, :cond_7

    goto :goto_30

    .line 86
    :cond_7
    sget-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->activeServiceRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_20

    .line 87
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->resolveInputMethodService(Landroid/content/Context;)Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 89
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->activeServiceRef:Ljava/lang/ref/WeakReference;

    .line 92
    :cond_20
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->findCandidatesAreaHost(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object p0

    if-eqz p0, :cond_30

    .line 94
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->candidatesHostRef:Ljava/lang/ref/WeakReference;

    .line 95
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->scheduleSuggestionRefresh()V

    :cond_30
    :goto_30
    return-void
.end method

.method private static openFullSettings(Landroid/content/Context;)V
    .registers 4

    .line 617
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 618
    const-string v1, "dev.jason.gboardpatches.extension.keyboard.GboardKeyboardToolsSettingsGroupFeature"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 619
    const-class v1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettingsFeature;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 620
    new-instance v1, Landroid/content/Intent;

    const-class v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x10000000

    .line 621
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 622
    const-string v2, "dev.jason.gboardpatches.extension.extra.PATCHES_NAVIGATION_PATH"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 624
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_28

    :catchall_28
    return-void
.end method

.method private static readClipboardText(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 631
    const-string v0, ""

    :try_start_2
    const-string v1, "clipboard"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    if-eqz v1, :cond_37

    .line 632
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v2

    if-eqz v2, :cond_37

    .line 633
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-lez v2, :cond_37

    .line 634
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p0

    if-nez p0, :cond_32

    return-object v0

    .line 635
    :cond_32
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_36
    .catchall {:try_start_2 .. :try_end_36} :catchall_37

    return-object p0

    :catchall_37
    :cond_37
    return-object v0
.end method

.method public static refreshSuggestionChip()V
    .registers 6

    .line 205
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_15

    .line 206
    sget-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->MAIN_HANDLER:Landroid/os/Handler;

    new-instance v1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 209
    :cond_15
    invoke-static {}, LBramsLatinBridge;->shouldDeferTextShortcutsToSmartEngine()Z

    move-result v0

    if-eqz v0, :cond_brams_allow_chip

    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return-void

    :cond_brams_allow_chip
    sget-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->activeServiceRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/inputmethodservice/InputMethodService;

    .line 210
    sget-object v1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->candidatesHostRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_8f

    if-eqz v1, :cond_8f

    .line 211
    invoke-virtual {v1}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_8f

    sget-boolean v2, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->passwordFieldActive:Z

    if-eqz v2, :cond_34

    goto :goto_8f

    .line 216
    :cond_34
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings;->readSnapshot(Landroid/content/Context;)Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;

    move-result-object v2

    .line 217
    iget-boolean v3, v2, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;->enabled:Z

    if-eqz v3, :cond_8b

    invoke-virtual {v2}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;->showsSuggestionChip()Z

    move-result v3

    if-eqz v3, :cond_8b

    iget-object v3, v2, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;->shortcutToPhrase:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4b

    goto :goto_8b

    .line 221
    :cond_4b
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v3

    if-nez v3, :cond_55

    .line 223
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return-void

    .line 228
    :cond_55
    :try_start_55
    iget v4, v2, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;->maxShortcutLength:I

    add-int/lit8 v4, v4, 0x2

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/view/inputmethod/InputConnection;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object v3
    :try_end_64
    .catchall {:try_start_55 .. :try_end_64} :catchall_87

    .line 233
    invoke-static {v3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->extractTrailingToken(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_83

    .line 234
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_71

    goto :goto_83

    .line 238
    :cond_71
    iget-object v2, v2, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;->shortcutToPhrase:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_7f

    invoke-static {v0, v3}, Lcom/bramsgboard/mod/GBramsSmartEngine;->lookupTextShortcutFallback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_7f

    .line 240
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return-void

    .line 243
    :cond_7f
    invoke-static {v0, v1, v3, v2}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->showSuggestionChip(Landroid/inputmethodservice/InputMethodService;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 235
    :cond_83
    :goto_83
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return-void

    .line 230
    :catchall_87
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return-void

    .line 218
    :cond_8b
    :goto_8b
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return-void

    .line 212
    :cond_8f
    :goto_8f
    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return-void
.end method

.method private static resolveImeWindowToken(Landroid/inputmethodservice/InputMethodService;)Landroid/os/IBinder;
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_27

    .line 608
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object v1

    if-eqz v1, :cond_27

    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-nez v1, :cond_14

    goto :goto_27

    .line 611
    :cond_14
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_27

    .line 612
    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    return-object p0

    :cond_27
    :goto_27
    return-object v0
.end method

.method private static resolveInputMethodService(Landroid/content/Context;)Landroid/inputmethodservice/InputMethodService;
    .registers 3

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xc

    if-ge v0, v1, :cond_1b

    if-eqz p0, :cond_1b

    .line 102
    instance-of v1, p0, Landroid/inputmethodservice/InputMethodService;

    if-eqz v1, :cond_e

    check-cast p0, Landroid/inputmethodservice/InputMethodService;

    return-object p0

    .line 105
    :cond_e
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_1b

    check-cast p0, Landroid/content/ContextWrapper;

    .line 106
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method

.method private static resolveOverlayParent(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;
    .registers 3

    .line 327
    instance-of v0, p0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_5

    goto :goto_10

    .line 330
    :cond_5
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_10

    check-cast v0, Landroid/widget/FrameLayout;

    return-object v0

    :cond_10
    :goto_10
    return-object p0
.end method

.method public static resolveTriggerText(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    const/16 v0, 0x3e

    .line 725
    const-string v1, " "

    if-eq p1, v0, :cond_36

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_36

    :cond_d
    if-eqz p0, :cond_34

    .line 728
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_34

    const/4 p1, 0x0

    .line 729
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x2e

    if-eq p1, v0, :cond_33

    const/16 v0, 0x2c

    if-eq p1, v0, :cond_33

    const/16 v0, 0x21

    if-eq p1, v0, :cond_33

    const/16 v0, 0x3f

    if-eq p1, v0, :cond_33

    const/16 v0, 0x3b

    if-eq p1, v0, :cond_33

    const/16 v0, 0x3a

    if-ne p1, v0, :cond_34

    :cond_33
    return-object p0

    :cond_34
    const/4 p0, 0x0

    return-object p0

    :cond_36
    :goto_36
    return-object v1
.end method

.method private static scheduleSuggestionRefresh()V
    .registers 2

    .line 201
    sget-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->MAIN_HANDLER:Landroid/os/Handler;

    new-instance v1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static setSiblingCandidatesAlpha(Landroid/view/ViewGroup;Landroid/view/View;F)V
    .registers 5

    const/4 v0, 0x0

    .line 318
    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_13

    .line 319
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eq v1, p1, :cond_10

    .line 321
    invoke-virtual {v1, p2}, Landroid/view/View;->setAlpha(F)V

    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_13
    return-void
.end method

.method private static showAttachedQuickDialog(Landroid/inputmethodservice/InputMethodService;Landroid/os/IBinder;)V
    .registers 16

    .line 448
    invoke-virtual {p0}, Landroid/inputmethodservice/InputMethodService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_14

    const v0, 0x10302d1

    goto :goto_17

    :cond_14
    const v0, 0x10302d2

    .line 454
    :goto_17
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 455
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 456
    invoke-static {p0, v3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0xa

    .line 457
    invoke-static {p0, v4}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v5, 0x6

    invoke-static {p0, v5}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v1, v3, v4, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 460
    new-instance v11, Landroid/widget/EditText;

    invoke-direct {v11, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 461
    invoke-virtual {v11, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const v3, 0x80001

    .line 462
    invoke-virtual {v11, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 463
    sget v3, Ldev/jason/gboardpatches/extension/R$string;->gboard_text_shortcuts_field_shortcut_hint:I

    invoke-static {p0, v3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 464
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 466
    new-instance v12, Landroid/widget/EditText;

    invoke-direct {v12, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const v3, 0x24001

    .line 467
    invoke-virtual {v12, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 470
    invoke-virtual {v12, v2}, Landroid/widget/EditText;->setMinLines(I)V

    const/4 v3, 0x4

    .line 471
    invoke-virtual {v12, v3}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 472
    sget v3, Ldev/jason/gboardpatches/extension/R$string;->gboard_text_shortcuts_field_phrase_hint:I

    invoke-static {p0, v3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 473
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 475
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 476
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v6, 0x800005

    .line 477
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 478
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, -0x1

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 480
    invoke-static {p0, v5}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v5, 0x8

    .line 481
    invoke-static {p0, v5}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 483
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 484
    sget v7, Ldev/jason/gboardpatches/extension/R$string;->gboard_text_shortcuts_from_clipboard:I

    invoke-static {p0, v7}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 485
    new-instance v7, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda6;

    invoke-direct {v7, p0, v12}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda6;-><init>(Landroid/inputmethodservice/InputMethodService;Landroid/widget/EditText;)V

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 492
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 494
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 495
    sget v7, Ldev/jason/gboardpatches/extension/R$string;->gboard_text_shortcuts_save:I

    invoke-static {p0, v7}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 496
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 497
    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 499
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    move v6, v8

    .line 500
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 501
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 502
    invoke-virtual {v3, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 503
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0xd2

    .line 504
    invoke-static {p0, v9}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-direct {v7, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 505
    invoke-virtual {v1, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 507
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_text_shortcuts_title:I

    .line 508
    invoke-static {p0, v0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 509
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_text_shortcuts_open_settings:I

    .line 510
    invoke-static {p0, v1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->text(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda7;-><init>(Landroid/inputmethodservice/InputMethodService;)V

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v3, 0x0

    .line 512
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 513
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v10

    .line 515
    new-array v13, v2, [Ljava/lang/Runnable;

    .line 516
    new-instance v7, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda8;

    move-object v9, p0

    invoke-direct/range {v7 .. v13}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda8;-><init>(Landroid/widget/LinearLayout;Landroid/inputmethodservice/InputMethodService;Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/EditText;[Ljava/lang/Runnable;)V

    aput-object v7, v13, v4

    .line 584
    new-instance p0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda9;

    invoke-direct {p0, v11, v12, v9, v13}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda9;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/inputmethodservice/InputMethodService;[Ljava/lang/Runnable;)V

    invoke-virtual {v5, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 594
    aget-object p0, v13, v4

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 596
    invoke-virtual {v10}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_138

    .line 598
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 599
    iput-object p1, v0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    const/16 p1, 0x3eb

    .line 600
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 601
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const/high16 p1, 0x20000

    .line 602
    invoke-virtual {p0, p1}, Landroid/view/Window;->addFlags(I)V

    .line 604
    :cond_138
    invoke-virtual {v10}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public static showQuickOverlayDialog(Landroid/content/Context;)V
    .registers 3

    .line 434
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_15

    .line 435
    sget-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->MAIN_HANDLER:Landroid/os/Handler;

    new-instance v1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda5;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 438
    :cond_15
    invoke-static {}, LBramsLatinBridge;->shouldDeferTextShortcutsToSmartEngine()Z

    move-result v0

    if-eqz v0, :cond_brams_allow_chip

    invoke-static {}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->hideSuggestionChip()V

    return-void

    :cond_brams_allow_chip
    sget-object v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->activeServiceRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/inputmethodservice/InputMethodService;

    if-eqz v0, :cond_20

    move-object p0, v0

    :cond_20
    if-nez p0, :cond_23

    return-void

    :cond_23
    const/4 v0, 0x1

    .line 443
    sput-boolean v0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->pendingQuickAddDialog:Z

    .line 444
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->openFullSettings(Landroid/content/Context;)V

    return-void
.end method

.method private static showSuggestionChip(Landroid/inputmethodservice/InputMethodService;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 248
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->resolveOverlayParent(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 252
    :cond_7
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->findChipInParent(Landroid/view/ViewGroup;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_17

    .line 253
    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_15

    goto :goto_17

    :cond_15
    move v3, v2

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v3, 0x1

    :goto_18
    if-nez v1, :cond_43

    .line 255
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->buildSuggestionChipView(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v1

    .line 256
    instance-of v4, v0, Landroid/widget/FrameLayout;

    const/4 v5, -0x1

    if-eqz v4, :cond_3b

    .line 257
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x11

    invoke-direct {v4, v5, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/4 v5, 0x4

    .line 261
    invoke-static {p0, v5}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v6

    iput v6, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 262
    invoke-static {p0, v5}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 263
    invoke-virtual {v0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_43

    .line 265
    :cond_3b
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_43
    :goto_43
    const/4 v4, 0x0

    .line 270
    invoke-static {v0, v1, v4}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->setSiblingCandidatesAlpha(Landroid/view/ViewGroup;Landroid/view/View;F)V

    .line 271
    invoke-static {v1, p0, p1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->styleSuggestionChip(Landroid/widget/TextView;Landroid/content/Context;Landroid/view/View;)V

    const/16 p1, 0xa

    const/16 v0, 0x20

    .line 272
    invoke-virtual {p3, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 273
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 274
    invoke-virtual {v1}, Landroid/widget/TextView;->bringToFront()V

    if-eqz v3, :cond_7e

    .line 276
    invoke-virtual {v1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 277
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 278
    invoke-virtual {v1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v2, 0x8c

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 280
    :cond_7e
    new-instance p1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0, p2, p3}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime$$ExternalSyntheticLambda4;-><init>(Landroid/inputmethodservice/InputMethodService;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static styleSuggestionChip(Landroid/widget/TextView;Landroid/content/Context;Landroid/view/View;)V
    .registers 6

    .line 359
    invoke-static {p1, p2}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->isDarkTheme(Landroid/content/Context;Landroid/view/View;)Z

    move-result p2

    .line 360
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->isFrostedGlassActive(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-eqz v0, :cond_5a

    .line 362
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 363
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/16 v2, 0x12

    .line 364
    invoke-static {p1, v2}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_24

    const v2, -0x47e1dfda    # -3.7700076E-5f

    goto :goto_27

    :cond_24
    const v2, -0x26000001

    .line 365
    :goto_27
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 366
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p2, :cond_33

    const p2, -0x854701

    goto :goto_36

    :cond_33
    const p2, -0xff9d34

    .line 367
    :goto_36
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 368
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of p2, p0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p2, :cond_83

    check-cast p0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 369
    invoke-static {p1, v1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result p2

    .line 370
    iput p2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 371
    iput p2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    const/16 p2, 0x8

    .line 372
    invoke-static {p1, p2}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 373
    invoke-static {p1, p2}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    return-void

    .line 376
    :cond_5a
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    if-eqz p2, :cond_63

    const p2, -0x975701

    goto :goto_66

    :cond_63
    const p2, -0xfc7e02

    .line 377
    :goto_66
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 378
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of p2, p0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p2, :cond_83

    check-cast p0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 379
    iput v2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 380
    iput v2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 381
    invoke-static {p1, v1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result p2

    iput p2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 382
    invoke-static {p1, v1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->dp(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    :cond_83
    return-void
.end method

.method private static text(Landroid/content/Context;I)Ljava/lang/String;
    .registers 2

    .line 677
    invoke-static {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static tryExpandBeforeCursor(Landroid/view/inputmethod/InputConnection;Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    .line 172
    :try_start_1
    iget v1, p1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;->maxShortcutLength:I

    add-int/lit8 v1, v1, 0x2

    const/16 v2, 0x10

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 173
    invoke-interface {p0, v1, v0}, Landroid/view/inputmethod/InputConnection;->getTextBeforeCursor(II)Ljava/lang/CharSequence;

    move-result-object v1

    .line 174
    invoke-static {v1}, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->extractTrailingToken(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5c

    .line 175
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1c

    goto :goto_5c

    .line 178
    :cond_1c
    iget-object p1, p1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsSettings$Snapshot;->shortcutToPhrase:Ljava/util/Map;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_27

    const/4 p1, 0x0

    invoke-static {p1, v1}, Lcom/bramsgboard/mod/GBramsSmartEngine;->lookupTextShortcutFallback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_27

    return v0

    .line 182
    :cond_27
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 183
    invoke-interface {p0}, Landroid/view/inputmethod/InputConnection;->beginBatchEdit()Z
    :try_end_3b
    .catchall {:try_start_1 .. :try_end_3b} :catchall_5c

    .line 185
    :try_start_3b
    invoke-interface {p0}, Landroid/view/inputmethod/InputConnection;->finishComposingText()Z

    .line 186
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p2

    invoke-interface {p0, p2, v0}, Landroid/view/inputmethod/InputConnection;->deleteSurroundingText(II)Z

    const/4 p2, 0x1

    .line 187
    invoke-interface {p0, p1, p2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z
    :try_end_49
    .catchall {:try_start_3b .. :try_end_49} :catchall_57

    .line 189
    :try_start_49
    invoke-interface {p0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 191
    sput-object p1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->lastExpandedText:Ljava/lang/String;

    .line 192
    sput-object v1, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->lastOriginalShortcut:Ljava/lang/String;

    .line 193
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Ldev/jason/gboardpatches/extension/textshortcuts/GboardTextShortcutsRuntime;->lastExpansionTimeMs:J

    return p2

    :catchall_57
    move-exception p1

    .line 189
    invoke-interface {p0}, Landroid/view/inputmethod/InputConnection;->endBatchEdit()Z

    .line 190
    throw p1
    :try_end_5c
    .catchall {:try_start_49 .. :try_end_5c} :catchall_5c

    :catchall_5c
    :cond_5c
    :goto_5c
    return v0
.end method
