.class public Lcom/google/android/libraries/inputmethod/motioneventhandler/scrubmove/ScrubMoveMotionEventHandler;
.super Lcom/google/android/libraries/inputmethod/motioneventhandler/scrubmove/ScrubMotionEventHandler;
.source "PG"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lqit;)V
    .registers 12

    new-instance v0, Lqix;

    const/16 v7, -0x274e

    const v8, 0x7f0300bb

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, -0x274d

    const/16 v5, -0x2745

    const/16 v6, -0x2746

    invoke-direct/range {v0 .. v8}, Lqix;-><init>(IZIIIIII)V

    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/libraries/inputmethod/motioneventhandler/scrubmove/ScrubMotionEventHandler;-><init>(Landroid/content/Context;Lqit;Lqix;)V

    return-void
.end method


# virtual methods
.method protected final b(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p0, 0x0

    return p0
.end method
