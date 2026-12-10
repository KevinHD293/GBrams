.class final Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;
.super Ljava/lang/Object;
.source "GboardClipboardClearAllButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$TrashIconDrawable;
    }
.end annotation


# static fields
.field private static final BUTTON_SIZE_DP:I = 0x26

.field static final BUTTON_TAG:Ljava/lang/String; = "gboard_patches_clipboard_clear_all_btn"

.field private static final ICON_PADDING_DP:I = 0x9


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applySiblingChipStyle(Landroid/view/ViewGroup;Landroid/widget/ImageButton;I)V
    .registers 5

    .line 199
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 200
    invoke-static {p2}, Ldev/jason/gboardpatches/extension/toolbarroundchips/GboardToolbarRoundChipsRuntime;->isToolbarChipsEnabled(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1e

    .line 201
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/toolbarroundchips/GboardToolbarRoundChipsRuntime;->resolveToolbarChipColor(Landroid/view/View;)I

    move-result p0

    .line 202
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 203
    invoke-virtual {p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 204
    invoke-virtual {p2, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 205
    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 208
    :cond_1e
    new-instance p0, Landroid/util/TypedValue;

    invoke-direct {p0}, Landroid/util/TypedValue;-><init>()V

    .line 209
    invoke-virtual {p2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    if-eqz v0, :cond_3c

    invoke-virtual {p2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p2

    const v0, 0x101045c

    invoke-virtual {p2, v0, p0, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p2

    if-eqz p2, :cond_3c

    .line 211
    iget p0, p0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    return-void

    :cond_3c
    const/4 p0, 0x0

    .line 213
    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    return-void
.end method

.method private static attachButton(Landroid/view/ViewGroup;Landroid/widget/ImageButton;)V
    .registers 9

    .line 267
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    const/16 v1, 0x26

    invoke-static {v0, v1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->dpToPx(Landroid/content/Context;I)I

    move-result v0

    .line 268
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->findReferenceSibling(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_73

    .line 270
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    .line 271
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v3

    const/4 v4, 0x6

    if-lez v2, :cond_32

    if-lez v3, :cond_32

    sub-int v5, v2, v3

    .line 272
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v4}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->dpToPx(Landroid/content/Context;I)I

    move-result v6

    if-gt v5, v6, :cond_32

    .line 273
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_73

    .line 274
    :cond_32
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_73

    .line 275
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v2, :cond_73

    .line 276
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v2, :cond_73

    .line 277
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    iget v3, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 278
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v4}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->dpToPx(Landroid/content/Context;I)I

    move-result v3

    if-gt v2, v3, :cond_73

    .line 279
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 283
    :cond_73
    :goto_73
    instance-of v1, p0, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_90

    .line 284
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x10

    .line 285
    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 286
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x4

    invoke-static {v0, v2}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->dpToPx(Landroid/content/Context;I)I

    move-result v0

    .line 287
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 288
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    goto :goto_95

    .line 291
    :cond_90
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 293
    :goto_95
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 294
    invoke-virtual {p0, p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static clearUnpinnedItems(Landroid/content/Context;Landroid/view/View;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;)V
    .registers 4

    if-eqz p0, :cond_f

    if-nez p2, :cond_5

    goto :goto_f

    .line 103
    :cond_5
    new-instance v0, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p0, p2}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$$ExternalSyntheticLambda1;-><init>(Landroid/view/View;Landroid/content/Context;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;)V

    const-string p0, "clear unpinned clipboard items"

    invoke-virtual {p2, p0, v0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;->runSafely(Ljava/lang/String;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport$ThrowingRunnable;)V

    :cond_f
    :goto_f
    return-void
.end method

.method private static containsView(Landroid/view/ViewGroup;Landroid/view/View;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_17

    if-nez p1, :cond_6

    goto :goto_17

    :cond_6
    :goto_6
    if-eqz p1, :cond_17

    if-ne p1, p0, :cond_c

    const/4 p0, 0x1

    return p0

    .line 402
    :cond_c
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of v1, p1, Landroid/view/View;

    if-eqz v1, :cond_17

    check-cast p1, Landroid/view/View;

    goto :goto_6

    :cond_17
    :goto_17
    return v0
.end method

.method private static createButton(Landroid/content/Context;ILjava/lang/Runnable;)Landroid/widget/ImageButton;
    .registers 7

    .line 175
    new-instance v0, Landroid/widget/ImageButton;

    invoke-direct {v0, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 176
    const-string v1, "gboard_patches_clipboard_clear_all_btn"

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setTag(Ljava/lang/Object;)V

    .line 177
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->isRussian(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 178
    const-string v1, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c \u043d\u0435\u0437\u0430\u043a\u0440\u0435\u043f\u043b\u0451\u043d\u043d\u044b\u0435 \u0437\u0430\u043f\u0438\u0441\u0438"

    goto :goto_15

    .line 179
    :cond_13
    const-string v1, "Clear unpinned clipboard items"

    .line 177
    :goto_15
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 180
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v1, 0x9

    .line 181
    invoke-static {p0, v1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->dpToPx(Landroid/content/Context;I)I

    move-result v1

    .line 182
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 184
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 185
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    if-eqz v2, :cond_45

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const v2, 0x101045c

    const/4 v3, 0x1

    invoke-virtual {p0, v2, v1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-eqz p0, :cond_45

    .line 187
    iget p0, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    goto :goto_49

    :cond_45
    const/4 p0, 0x0

    .line 189
    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 192
    :goto_49
    new-instance p0, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$TrashIconDrawable;

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$TrashIconDrawable;-><init>(I)V

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 193
    new-instance p0, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$$ExternalSyntheticLambda0;

    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private static dpToPx(Landroid/content/Context;I)I
    .registers 2

    .line 453
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p1, p0

    .line 454
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static extractClonableBackground(Landroid/view/View;)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 233
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 234
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->isTransparentColor(Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    if-nez v1, :cond_1f

    .line 235
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 237
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 240
    :cond_1f
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3a

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 241
    :goto_26
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3a

    .line 242
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->extractClonableBackground(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_37

    return-object v1

    :cond_37
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    :cond_3a
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findClipboardRoot(Landroid/view/View;)Landroid/view/ViewGroup;
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    const/16 v2, 0x8

    if-ge v1, v2, :cond_2a

    if-eqz p0, :cond_2a

    .line 301
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2a

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    .line 303
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getTag()Ljava/lang/Object;

    move-result-object p0

    .line 304
    instance-of v2, p0, Ljava/lang/String;

    if-eqz v2, :cond_26

    check-cast p0, Ljava/lang/String;

    const-string v2, "keyboard-base-area"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_26

    return-object v0

    :cond_26
    add-int/lit8 v1, v1, 0x1

    move-object p0, v0

    goto :goto_2

    :cond_2a
    return-object v0
.end method

.method private static findHeaderButtonContainer(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/view/ViewGroup;
    .registers 5

    const/4 v0, 0x3

    .line 316
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "clipboard_header"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "header_buttons"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "edit_button"

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->findViewByResourceNameHint(Landroid/view/View;[Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 317
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_24

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1, p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->containsView(Landroid/view/ViewGroup;Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_24

    return-object v1

    :cond_24
    if-eqz v0, :cond_37

    .line 320
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_37

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0, p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->containsView(Landroid/view/ViewGroup;Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_37

    return-object v0

    .line 323
    :cond_37
    invoke-static {p0, p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->findHorizontalHeaderGroup(Landroid/view/View;Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object p0

    return-object p0
.end method

.method private static findHorizontalHeaderGroup(Landroid/view/View;Landroid/view/View;)Landroid/view/ViewGroup;
    .registers 10

    .line 358
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_5f

    move-object v3, p0

    check-cast v3, Landroid/view/ViewGroup;

    invoke-static {v3, p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->containsView(Landroid/view/ViewGroup;Landroid/view/View;)Z

    move-result v4

    if-eqz v4, :cond_10

    goto :goto_5f

    .line 369
    :cond_10
    instance-of p0, v3, Landroid/widget/LinearLayout;

    if-eqz p0, :cond_4a

    move-object p0, v3

    check-cast p0, Landroid/widget/LinearLayout;

    .line 370
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v0

    if-nez v0, :cond_4a

    .line 371
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v4, 0x2

    if-lt v0, v4, :cond_4a

    .line 372
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4a

    move v0, v2

    move v5, v0

    .line 374
    :goto_2c
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v0, v6, :cond_47

    .line 375
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 376
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-nez v7, :cond_44

    invoke-virtual {v6}, Landroid/view/View;->isClickable()Z

    move-result v6

    if-eqz v6, :cond_44

    add-int/lit8 v5, v5, 0x1

    :cond_44
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    :cond_47
    if-lt v5, v4, :cond_4a

    return-object p0

    .line 384
    :cond_4a
    :goto_4a
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    if-ge v2, p0, :cond_5e

    .line 385
    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->findHorizontalHeaderGroup(Landroid/view/View;Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object p0

    if-eqz p0, :cond_5b

    return-object p0

    :cond_5b
    add-int/lit8 v2, v2, 0x1

    goto :goto_4a

    :cond_5e
    return-object v1

    :cond_5f
    :goto_5f
    if-eqz v0, :cond_77

    .line 359
    check-cast p0, Landroid/view/ViewGroup;

    .line 360
    :goto_63
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_77

    .line 361
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->findHorizontalHeaderGroup(Landroid/view/View;Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v0

    if-eqz v0, :cond_74

    return-object v0

    :cond_74
    add-int/lit8 v2, v2, 0x1

    goto :goto_63

    :cond_77
    return-object v1
.end method

.method private static findReferenceSibling(Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 5

    .line 256
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_2a

    .line 257
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_27

    .line 258
    const-string v2, "gboard_patches_clipboard_clear_all_btn"

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    .line 259
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_27

    invoke-virtual {v1}, Landroid/view/View;->isClickable()Z

    move-result v2

    if-eqz v2, :cond_27

    return-object v1

    :cond_27
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_2a
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findSiblingChipBackground(Landroid/view/ViewGroup;)Landroid/graphics/drawable/Drawable;
    .registers 5

    .line 218
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_2b

    .line 219
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_28

    .line 220
    const-string v2, "gboard_patches_clipboard_clear_all_btn"

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28

    .line 221
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_21

    goto :goto_28

    .line 224
    :cond_21
    invoke-static {v1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->extractClonableBackground(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_28

    return-object v1

    :cond_28
    :goto_28
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_2b
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findTaggedView(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 415
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    return-object p0

    .line 418
    :cond_f
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2a

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    .line 419
    :goto_16
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2a

    .line 420
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->findTaggedView(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_27

    return-object v2

    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_2a
    return-object v0
.end method

.method private static varargs findViewByResourceNameHint(Landroid/view/View;[Ljava/lang/String;)Landroid/view/View;
    .registers 8

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 330
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eq v1, v2, :cond_2e

    if-eqz v1, :cond_2e

    .line 333
    :try_start_e
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2e

    .line 335
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 336
    array-length v2, p1

    move v4, v3

    :goto_20
    if-ge v4, v2, :cond_2e

    aget-object v5, p1, v4

    .line 337
    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_28
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_e .. :try_end_28} :catch_2e

    if-eqz v5, :cond_2b

    return-object p0

    :cond_2b
    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    .line 346
    :catch_2e
    :cond_2e
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_48

    check-cast p0, Landroid/view/ViewGroup;

    .line 347
    :goto_34
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v3, v1, :cond_48

    .line 348
    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->findViewByResourceNameHint(Landroid/view/View;[Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_45

    return-object v1

    :cond_45
    add-int/lit8 v3, v3, 0x1

    goto :goto_34

    :cond_48
    return-object v0
.end method

.method private static isRussian(Landroid/content/Context;)Z
    .registers 3

    .line 458
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/LocaleList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    .line 459
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    goto :goto_28

    .line 460
    :cond_18
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    :goto_28
    if-eqz p0, :cond_38

    .line 461
    const-string v0, "ru"

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_38

    const/4 p0, 0x1

    return p0

    :cond_38
    return v1
.end method

.method private static isTransparentColor(Landroid/graphics/drawable/Drawable;)Z
    .registers 2

    .line 252
    instance-of v0, p0, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v0, :cond_12

    check-cast p0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p0

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result p0

    if-nez p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$clearUnpinnedItems$2(Landroid/view/View;Landroid/content/Context;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-eqz p0, :cond_b

    .line 105
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    goto :goto_f

    .line 106
    :cond_b
    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 108
    :goto_f
    invoke-virtual {p2, v0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;->reflectionHandles(Ljava/lang/ClassLoader;)Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport$ReflectionHandles;

    move-result-object v0

    .line 109
    invoke-virtual {p2, v0, p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;->createClipboardUri(Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport$ReflectionHandles;Landroid/content/Context;)Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_1a

    return-void

    .line 113
    :cond_1a
    invoke-static {p1, v1, p2}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->queryUnpinnedIds(Landroid/content/Context;Landroid/net/Uri;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;)Ljava/util/List;

    move-result-object p2

    .line 114
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 115
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->isRussian(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2d

    .line 116
    const-string p0, "\u041d\u0435\u0442 \u043d\u0435\u0437\u0430\u043a\u0440\u0435\u043f\u043b\u0451\u043d\u043d\u044b\u0445 \u0437\u0430\u043f\u0438\u0441\u0435\u0439"

    goto :goto_2f

    .line 117
    :cond_2d
    const-string p0, "Không có mục chưa ghim nào để xoá"

    .line 115
    :goto_2f
    invoke-static {p1, p0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 120
    :cond_33
    iget-object v1, v0, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport$ReflectionHandles;->deleteClipsMethod:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    invoke-static {p0, v0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->refreshRecyclerAdapter(Landroid/view/View;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport$ReflectionHandles;)V

    .line 122
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p0

    .line 123
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->isRussian(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_5a

    .line 124
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u041e\u0447\u0438\u0449\u0435\u043d\u043e \u0437\u0430\u043f\u0438\u0441\u0435\u0439: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_7b

    .line 125
    :cond_5a
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Đã xoá "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " mục chưa ghim"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 123
    :goto_7b
    invoke-static {p1, p0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$createButton$3(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 193
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$sync$0(Landroid/content/Context;Landroid/view/View;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;Landroid/view/View;)V
    .registers 4

    .line 84
    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->clearUnpinnedItems(Landroid/content/Context;Landroid/view/View;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;)V

    return-void
.end method

.method static synthetic lambda$sync$1(Landroid/content/Context;Landroid/view/View;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;)V
    .registers 3

    .line 88
    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->clearUnpinnedItems(Landroid/content/Context;Landroid/view/View;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;)V

    return-void
.end method

.method static queryUnpinnedIds(Landroid/content/Context;Landroid/net/Uri;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 133
    const-string v0, "_id"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 136
    :try_start_9
    new-array v7, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v7, v4

    const-string v8, "item_type = ?"

    new-array v9, v2, [Ljava/lang/String;

    const-string v2, "0"

    aput-object v2, v9, v4
    :try_end_16
    .catchall {:try_start_9 .. :try_end_16} :catchall_49

    const/4 v10, 0x0

    move-object v5, p0

    move-object v6, p1

    move-object v4, p2

    :try_start_1a
    invoke-virtual/range {v4 .. v10}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;->queryCursor(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_43

    .line 143
    invoke-interface {v3}, Landroid/database/Cursor;->isClosed()Z

    move-result p0

    if-nez p0, :cond_43

    .line 144
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_43

    .line 145
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_43

    .line 147
    :cond_32
    invoke-interface {v3, p0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 148
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1
    :try_end_41
    .catchall {:try_start_1a .. :try_end_41} :catchall_47

    if-nez p1, :cond_32

    .line 152
    :cond_43
    invoke-virtual {v4, v3}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;->closeQuietly(Landroid/database/Cursor;)V

    return-object v1

    :catchall_47
    move-exception v0

    goto :goto_4b

    :catchall_49
    move-exception v0

    move-object v4, p2

    :goto_4b
    move-object p0, v0

    invoke-virtual {v4, v3}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;->closeQuietly(Landroid/database/Cursor;)V

    .line 153
    throw p0
.end method

.method private static refreshRecyclerAdapter(Landroid/view/View;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport$ReflectionHandles;)V
    .registers 6

    if-eqz p0, :cond_2d

    if-nez p1, :cond_5

    goto :goto_2d

    .line 164
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getAdapter"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 165
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2d

    .line 166
    iget-object v0, p1, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport$ReflectionHandles;->adapterRefreshMethod:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 167
    iget-object p1, p1, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport$ReflectionHandles;->adapterRefreshMethod:Ljava/lang/reflect/Method;

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2d
    .catchall {:try_start_5 .. :try_end_2d} :catchall_2d

    :catchall_2d
    :cond_2d
    :goto_2d
    return-void
.end method

.method private static resolveHeaderIconColor(Landroid/view/ViewGroup;Landroid/content/Context;)I
    .registers 6

    const/4 v0, 0x0

    .line 430
    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_38

    .line 431
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 432
    const-string v2, "gboard_patches_clipboard_clear_all_btn"

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_35

    .line 435
    :cond_18
    instance-of v2, v1, Landroid/widget/ImageView;

    if-eqz v2, :cond_2a

    move-object v2, v1

    check-cast v2, Landroid/widget/ImageView;

    .line 436
    invoke-virtual {v2}, Landroid/widget/ImageView;->getImageTintList()Landroid/content/res/ColorStateList;

    move-result-object v2

    if-eqz v2, :cond_2a

    .line 438
    invoke-virtual {v2}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p0

    return p0

    .line 441
    :cond_2a
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_35

    check-cast v1, Landroid/widget/TextView;

    .line 442
    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p0

    return p0

    :cond_35
    :goto_35
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 445
    :cond_38
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 p1, 0x20

    if-ne p0, p1, :cond_4c

    const p0, -0x1c1c1d

    return p0

    :cond_4c
    const p0, -0xbbb8ba

    return p0
.end method

.method private static showToast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 466
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_c

    :catchall_c
    return-void
.end method

.method static sync(Landroid/view/View;Landroid/content/Context;ZLdev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;)V
    .registers 8

    if-eqz p0, :cond_79

    if-eqz p1, :cond_79

    if-nez p3, :cond_8

    goto/16 :goto_79

    .line 56
    :cond_8
    :try_start_8
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->findClipboardRoot(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v0

    if-nez v0, :cond_f

    goto :goto_79

    .line 60
    :cond_f
    const-string v1, "gboard_patches_clipboard_clear_all_btn"

    invoke-static {v0, v1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->findTaggedView(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-nez p2, :cond_27

    if-eqz v1, :cond_79

    .line 62
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p1, p0, Landroid/view/ViewGroup;

    if-eqz p1, :cond_79

    check-cast p0, Landroid/view/ViewGroup;

    .line 63
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void

    .line 67
    :cond_27
    invoke-static {v0, p0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->findHeaderButtonContainer(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object p2

    if-nez p2, :cond_2e

    goto :goto_79

    .line 71
    :cond_2e
    invoke-static {p2, p1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->resolveHeaderIconColor(Landroid/view/ViewGroup;Landroid/content/Context;)I

    move-result v0

    .line 72
    instance-of v2, v1, Landroid/widget/ImageButton;

    if-eqz v2, :cond_6a

    check-cast v1, Landroid/widget/ImageButton;

    .line 73
    invoke-virtual {v1}, Landroid/widget/ImageButton;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    instance-of v3, v2, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$TrashIconDrawable;

    if-eqz v3, :cond_48

    check-cast v2, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$TrashIconDrawable;

    .line 74
    invoke-virtual {v2, v0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$TrashIconDrawable;->setColor(I)V

    .line 75
    invoke-virtual {v1}, Landroid/widget/ImageButton;->invalidate()V

    .line 77
    :cond_48
    invoke-static {p2, v1, v0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->applySiblingChipStyle(Landroid/view/ViewGroup;Landroid/widget/ImageButton;I)V

    .line 78
    invoke-virtual {v1}, Landroid/widget/ImageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eq v0, p2, :cond_61

    .line 79
    invoke-virtual {v1}, Landroid/widget/ImageButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_5e

    check-cast v0, Landroid/view/ViewGroup;

    .line 80
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 82
    :cond_5e
    invoke-static {p2, v1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->attachButton(Landroid/view/ViewGroup;Landroid/widget/ImageButton;)V

    .line 84
    :cond_61
    new-instance p2, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$$ExternalSyntheticLambda2;

    invoke-direct {p2, p1, p0, p3}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Landroid/view/View;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;)V

    invoke-virtual {v1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 87
    :cond_6a
    new-instance v1, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1, p0, p3}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;Landroid/view/View;Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardRuntimeSupport;)V

    invoke-static {p1, v0, v1}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->createButton(Landroid/content/Context;ILjava/lang/Runnable;)Landroid/widget/ImageButton;

    move-result-object p0

    .line 89
    invoke-static {p2, p0, v0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->applySiblingChipStyle(Landroid/view/ViewGroup;Landroid/widget/ImageButton;I)V

    .line 90
    invoke-static {p2, p0}, Ldev/jason/gboardpatches/extension/clipboard/GboardClipboardClearAllButton;->attachButton(Landroid/view/ViewGroup;Landroid/widget/ImageButton;)V
    :try_end_79
    .catchall {:try_start_8 .. :try_end_79} :catchall_79

    :catchall_79
    :cond_79
    :goto_79
    return-void
.end method
