.class public final Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;
.super Landroid/widget/FrameLayout;
.source "PG"


# instance fields
.field public final a:F

.field public final b:[I

.field public final c:Landroid/graphics/Rect;

.field public d:Landroid/view/View;

.field public e:Lmvu;

.field public f:F

.field public g:F

.field public h:Z

.field public i:F

.field public j:F

.field public k:F

.field public l:F

.field public m:F

.field public n:F

.field public o:Z

.field public p:Lnus;

.field private final q:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    .line 1
    .line 2
    .line 3
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 4
    const/4 v0, 0x2

    .line 5
    .line 6
    new-array v0, v0, [I

    .line 7
    .line 8
    iput-object v0, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->b:[I

    .line 9
    .line 10
    new-instance v0, Landroid/graphics/Rect;

    .line 11
    .line 12
    .line 13
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 14
    .line 15
    iput-object v0, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->c:Landroid/graphics/Rect;

    .line 16
    .line 17
    :try_start_f
    sget-object v0, Lmxy;->a:[I

    .line 18
    const/4 v1, 0x0

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1, p2, v0, v1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 22
    move-result-object p1
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_2d

    .line 23
    .line 24
    .line 25
    :try_start_16
    invoke-virtual {p1, v1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 26
    move-result p2

    .line 27
    .line 28
    iput p2, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->q:I

    .line 29
    const/4 p2, 0x1

    .line 30
    .line 31
    const/high16 v0, 0x3f800000    # 1.0f

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    .line 35
    move-result p2

    .line 36
    .line 37
    iput p2, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->a:F
    :try_end_25
    .catchall {:try_start_16 .. :try_end_25} :catchall_2b

    .line 38
    .line 39
    if-eqz p1, :cond_2a

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 43
    :cond_2a
    return-void

    .line 44
    :catchall_2b
    move-exception p0

    .line 45
    goto :goto_2f

    .line 46
    :catchall_2d
    move-exception p0

    .line 47
    const/4 p1, 0x0

    .line 48
    .line 49
    :goto_2f
    if-eqz p1, :cond_34

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 53
    :cond_34
    throw p0
.end method

.method private final morpheStockMenuInflate()V
    .registers 3

    .line 1
    .line 2
    .line 3
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 4
    .line 5
    iget v0, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->q:I

    .line 6
    .line 7
    if-eqz v0, :cond_e

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->findViewById(I)Landroid/view/View;

    .line 11
    move-result-object v0

    .line 12
    .line 13
    iput-object v0, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->d:Landroid/view/View;

    .line 14
    goto :goto_17

    .line 15
    .line 16
    .line 17
    :cond_e
    const v0, 0x7f0b03c2

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v0}, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->findViewById(I)Landroid/view/View;

    .line 21
    move-result-object v0

    .line 22
    .line 23
    iput-object v0, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->d:Landroid/view/View;

    .line 24
    .line 25
    :goto_17
    if-eqz v0, :cond_2a

    .line 26
    .line 27
    new-instance v1, Lmvq;

    .line 28
    .line 29
    .line 30
    invoke-direct {v1, p0}, Lmvq;-><init>(Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 34
    .line 35
    new-instance v0, Lmvu;

    .line 36
    .line 37
    iget-object v1, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->d:Landroid/view/View;

    .line 38
    .line 39
    .line 40
    invoke-direct {v0, v1}, Lmvu;-><init>(Landroid/view/View;)V

    .line 41
    .line 42
    iput-object v0, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->e:Lmvu;

    .line 43
    :cond_2a
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    .line 1
    .line 2
    iget-boolean v0, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->o:Z

    .line 3
    .line 4
    if-eqz v0, :cond_28

    .line 5
    .line 6
    iget-object v0, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->d:Landroid/view/View;

    .line 7
    .line 8
    if-eqz v0, :cond_28

    .line 9
    .line 10
    iget v1, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->f:F

    .line 11
    .line 12
    iget-object v2, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->c:Landroid/graphics/Rect;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    .line 16
    move-result v3

    .line 17
    int-to-float v3, v3

    .line 18
    sub-float/2addr v1, v3

    .line 19
    .line 20
    iget v3, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->k:F

    .line 21
    add-float/2addr v1, v3

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 25
    .line 26
    iget-object v0, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->d:Landroid/view/View;

    .line 27
    .line 28
    iget v1, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->g:F

    .line 29
    .line 30
    .line 31
    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    .line 32
    move-result v2

    .line 33
    int-to-float v2, v2

    .line 34
    sub-float/2addr v1, v2

    .line 35
    .line 36
    iget p0, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->l:F

    .line 37
    add-float/2addr v1, p0

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 41
    :cond_28
    return-void
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 1
    .line 2
    iget-object v0, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->p:Lnus;

    .line 3
    .line 4
    if-eqz v0, :cond_17

    .line 5
    .line 6
    iget-object v1, v0, Lnus;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v1, Lmvp;

    .line 9
    .line 10
    iget-object v2, v1, Lmvp;->e:Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;

    .line 11
    .line 12
    if-eqz v2, :cond_17

    .line 13
    .line 14
    iget-object p0, v0, Lnus;->a:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p0, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyboardView;

    .line 17
    .line 18
    iget-object p0, p0, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyboardView;->O:Landroid/view/MotionEvent;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1, p0}, Lmvp;->c(Landroid/view/MotionEvent;)V

    .line 22
    const/4 p0, 0x1

    .line 23
    return p0

    .line 24
    .line 25
    .line 26
    :cond_17
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 27
    move-result p0

    .line 28
    return p0
.end method

.method protected final onFinishInflate()V
    .registers 5

    iget-object v2, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->d:Landroid/view/View;

    iget-object v3, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->e:Lmvu;

    :try_start_4
    invoke-static {}, Ldev/jason/gboardpatches/extension/accesspointsmenu/GboardAccessPointsMenuRuntime;->wantsLegacy()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/google/android/libraries/inputmethod/widgets/NonLinearScaleImageView;

    invoke-direct {v1, v0}, Lcom/google/android/libraries/inputmethod/widgets/NonLinearScaleImageView;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v1}, Ldev/jason/gboardpatches/extension/accesspointsmenu/GboardAccessPointsMenuRuntime;->prepareDrag(Landroid/view/View;Landroid/widget/ImageView;)V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_16} :catch_17

    :cond_16
    goto :goto_1b

    :catch_17
    move-exception v0

    invoke-static {p0}, Ldev/jason/gboardpatches/extension/accesspointsmenu/GboardAccessPointsMenuRuntime;->rollbackDrag(Landroid/view/View;)V

    :goto_1b
    :try_start_1b
    invoke-direct {p0}, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->morpheStockMenuInflate()V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_1e} :catch_22

    invoke-static {p0}, Ldev/jason/gboardpatches/extension/accesspointsmenu/GboardAccessPointsMenuRuntime;->completeDrag(Landroid/view/View;)V

    return-void

    :catch_22
    move-exception v0

    invoke-static {p0}, Ldev/jason/gboardpatches/extension/accesspointsmenu/GboardAccessPointsMenuRuntime;->rollbackDrag(Landroid/view/View;)V

    iput-object v2, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->d:Landroid/view/View;

    iput-object v3, p0, Lcom/google/android/libraries/inputmethod/accesspoint/impl/AccessPointDragPopupView;->e:Lmvu;

    throw v0
.end method

.method protected onAttachedToWindow()V
    .registers 1

    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    invoke-static {p0}, Lcom/bramsgboard/mod/BramsHook;->onPopupAttached(Landroid/view/View;)V

    return-void
.end method
