.class public final Lcom/google/android/libraries/inputmethod/inlinesuggestion/InlineSuggestionScrubSpaceMotionEventHandler;
.super Lcom/google/android/libraries/inputmethod/motioneventhandler/scrubmove/ScrubMotionEventHandler;
.source "PG"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lqit;)V
    .registers 12

    new-instance v0, Lqix;

    const v7, -0xc352

    const v8, 0x7f0300bb

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const v4, -0xc351

    const v5, -0xc353

    const v6, -0xc354

    invoke-direct/range {v0 .. v8}, Lqix;-><init>(IZIIIIII)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0c0063

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-long v4, v1

    move-object v1, p1

    move-object v2, p2

    move-object v3, v0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/android/libraries/inputmethod/motioneventhandler/scrubmove/ScrubMotionEventHandler;-><init>(Landroid/content/Context;Lqit;Lqix;J)V

    return-void
.end method


# virtual methods
.method protected final b(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p0, 0x0

    return p0
.end method
