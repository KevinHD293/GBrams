.class public final Lqin;
.super Ljava/lang/Object;
.source "PG"

# interfaces
.implements Ljava/lang/AutoCloseable;
.implements Lqid;
.implements Ltku;


# static fields
.field public static final synthetic F:I


# instance fields
.field public A:Lxqp;

.field public B:Lxqp;

.field public final C:Ljava/lang/Runnable;

.field public final D:Lqhx;

.field public E:Lqie;

.field private final G:Landroid/graphics/Rect;

.field private H:I

.field private I:Lxqp;

.field private final J:Ljava/lang/Runnable;

.field private K:I

.field private final L:Ljava/lang/Runnable;

.field private M:Lxqp;

.field private final N:Ljava/lang/Runnable;

.field private O:Z

.field public a:I

.field public b:F

.field public c:F

.field public d:F

.field public e:F

.field public f:F

.field public g:F

.field public h:F

.field public i:Lqae;

.field public j:I

.field public k:Z

.field public l:Z

.field public m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

.field public n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

.field public o:Z

.field public p:Z

.field public q:Lqsl;

.field public final r:Lqio;

.field public final s:Lxqt;

.field public t:Z

.field public u:J

.field public v:Ljava/util/ArrayList;

.field public w:J

.field public x:J

.field public y:Lxqp;

.field public final z:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    .line 2
    const-string v0, "softKeyDebugMgr"

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Lwxe;->i(Ljava/lang/String;)Lwxe;

    .line 6
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lqio;)V
    .registers 7

    .line 1
    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    const/4 v0, -0x1

    .line 5
    .line 6
    iput v0, p0, Lqin;->a:I

    .line 7
    .line 8
    const/high16 v0, -0x800000    # Float.NEGATIVE_INFINITY

    .line 9
    .line 10
    iput v0, p0, Lqin;->b:F

    .line 11
    .line 12
    iput v0, p0, Lqin;->c:F

    .line 13
    .line 14
    iput v0, p0, Lqin;->d:F

    .line 15
    .line 16
    iput v0, p0, Lqin;->e:F

    .line 17
    .line 18
    iput v0, p0, Lqin;->f:F

    .line 19
    .line 20
    new-instance v0, Landroid/graphics/Rect;

    .line 21
    .line 22
    .line 23
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 24
    .line 25
    iput-object v0, p0, Lqin;->G:Landroid/graphics/Rect;

    .line 26
    const/4 v0, 0x0

    .line 27
    .line 28
    iput-object v0, p0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 29
    const/4 v1, 0x0

    .line 30
    .line 31
    iput-boolean v1, p0, Lqin;->o:Z

    .line 32
    .line 33
    iput-boolean v1, p0, Lqin;->p:Z

    .line 34
    .line 35
    sget-object v1, Lnos;->b:Lnos;

    .line 36
    .line 37
    iput-object v1, p0, Lqin;->s:Lxqt;

    .line 38
    .line 39
    sget-object v1, Lxql;->a:Lxqp;

    .line 40
    .line 41
    iput-object v1, p0, Lqin;->I:Lxqp;

    .line 42
    .line 43
    new-instance v2, Lpvx;

    .line 44
    .line 45
    const/16 v3, 0xc

    .line 46
    .line 47
    .line 48
    invoke-direct {v2, p0, v3, v0}, Lpvx;-><init>(Lqin;I[C)V

    .line 49
    .line 50
    iput-object v2, p0, Lqin;->J:Ljava/lang/Runnable;

    .line 51
    .line 52
    iput-object v1, p0, Lqin;->y:Lxqp;

    .line 53
    .line 54
    new-instance v2, Lpvx;

    .line 55
    .line 56
    const/16 v3, 0x9

    .line 57
    .line 58
    .line 59
    invoke-direct {v2, p0, v3}, Lpvx;-><init>(Ljava/lang/Object;I)V

    .line 60
    .line 61
    iput-object v2, p0, Lqin;->z:Ljava/lang/Runnable;

    .line 62
    .line 63
    iput-object v1, p0, Lqin;->A:Lxqp;

    .line 64
    .line 65
    new-instance v2, Lpvx;

    .line 66
    .line 67
    const/16 v3, 0xa

    .line 68
    .line 69
    .line 70
    invoke-direct {v2, p0, v3}, Lpvx;-><init>(Ljava/lang/Object;I)V

    .line 71
    .line 72
    iput-object v2, p0, Lqin;->L:Ljava/lang/Runnable;

    .line 73
    .line 74
    iput-object v1, p0, Lqin;->B:Lxqp;

    .line 75
    .line 76
    new-instance v2, Lpvx;

    .line 77
    .line 78
    const/16 v3, 0xd

    .line 79
    .line 80
    .line 81
    invoke-direct {v2, p0, v3, v0}, Lpvx;-><init>(Lqin;I[S)V

    .line 82
    .line 83
    iput-object v2, p0, Lqin;->C:Ljava/lang/Runnable;

    .line 84
    .line 85
    iput-object v1, p0, Lqin;->M:Lxqp;

    .line 86
    .line 87
    new-instance v1, Lpvx;

    .line 88
    .line 89
    const/16 v2, 0xe

    .line 90
    .line 91
    .line 92
    invoke-direct {v1, p0, v2, v0}, Lpvx;-><init>(Lqin;I[I)V

    .line 93
    .line 94
    iput-object v1, p0, Lqin;->N:Ljava/lang/Runnable;

    .line 95
    .line 96
    iput-object p2, p0, Lqin;->r:Lqio;

    .line 97
    .line 98
    .line 99
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 100
    move-result-object p1

    .line 101
    .line 102
    new-instance p2, Lqhx;

    .line 103
    .line 104
    .line 105
    const v0, 0x7f070131

    .line 106
    .line 107
    .line 108
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    .line 109
    move-result v0

    .line 110
    .line 111
    .line 112
    const v1, 0x7f0c001c

    .line 113
    .line 114
    .line 115
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getInteger(I)I

    .line 116
    move-result p1

    .line 117
    int-to-long v1, p1

    .line 118
    .line 119
    .line 120
    invoke-direct {p2, v0, v1, v2}, Lqhx;-><init>(FJ)V

    .line 121
    .line 122
    iput-object p2, p0, Lqin;->D:Lqhx;

    .line 123
    return-void
.end method

.method public static K(Lqae;)Z
    .registers 2

    .line 1
    .line 2
    sget-object v0, Lqae;->c:Lqae;

    .line 3
    .line 4
    if-eq p0, v0, :cond_12

    .line 5
    .line 6
    sget-object v0, Lqae;->d:Lqae;

    .line 7
    .line 8
    if-eq p0, v0, :cond_12

    .line 9
    .line 10
    sget-object v0, Lqae;->e:Lqae;

    .line 11
    .line 12
    if-eq p0, v0, :cond_12

    .line 13
    .line 14
    sget-object v0, Lqae;->f:Lqae;

    .line 15
    .line 16
    if-eq p0, v0, :cond_12

    .line 17
    const/4 p0, 0x0

    .line 18
    return p0

    .line 19
    :cond_12
    const/4 p0, 0x1

    .line 20
    return p0
.end method

.method public static L(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;)Z
    .registers 1

    .line 1
    .line 2
    if-eqz p0, :cond_c

    .line 3
    .line 4
    iget-object p0, p0, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->e:Lqae;

    .line 5
    .line 6
    .line 7
    invoke-static {p0}, Lqin;->K(Lqae;)Z

    .line 8
    move-result p0

    .line 9
    .line 10
    if-eqz p0, :cond_c

    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_c
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public static N(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;)Z
    .registers 5

    .line 1
    .line 2
    iget-boolean v0, p0, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->k:Z

    .line 3
    const/4 v1, 0x0

    .line 4
    .line 5
    if-eqz v0, :cond_1b

    .line 6
    .line 7
    iget-object v0, p0, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->e:Lqae;

    .line 8
    .line 9
    sget-object v2, Lqae;->a:Lqae;

    .line 10
    const/4 v3, 0x1

    .line 11
    .line 12
    if-eq v0, v2, :cond_1a

    .line 13
    .line 14
    sget-object v2, Lqae;->g:Lqae;

    .line 15
    .line 16
    if-eq v0, v2, :cond_1a

    .line 17
    .line 18
    sget-object v2, Lqae;->b:Lqae;

    .line 19
    .line 20
    if-ne v0, v2, :cond_19

    .line 21
    .line 22
    iget-boolean p0, p0, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->g:Z

    .line 23
    .line 24
    if-eqz p0, :cond_19

    .line 25
    return v3

    .line 26
    :cond_19
    return v1

    .line 27
    :cond_1a
    return v3

    .line 28
    :cond_1b
    return v1
.end method

.method static final P(Landroid/view/MotionEvent;)F
    .registers 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    .line 4
    move-result v0

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getX()F

    .line 8
    move-result p0

    .line 9
    sub-float/2addr v0, p0

    .line 10
    return v0
.end method

.method static final Q(Landroid/view/MotionEvent;)F
    .registers 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F

    .line 4
    move-result v0

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getY()F

    .line 8
    move-result p0

    .line 9
    sub-float/2addr v0, p0

    .line 10
    return v0
.end method

.method private final R(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;)J
    .registers 5

    .line 1
    const/4 v0, 0x1

    .line 2
    .line 3
    iget-boolean v1, p0, Lqin;->k:Z

    .line 4
    .line 5
    if-eq v0, v1, :cond_8

    .line 6
    .line 7
    const/high16 v0, 0x3f800000    # 1.0f

    .line 8
    goto :goto_b

    .line 9
    .line 10
    .line 11
    :cond_8
    const v0, 0x3fcccccd    # 1.6f

    .line 12
    .line 13
    .line 14
    :goto_b
    invoke-virtual {p1}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->d()I

    .line 15
    move-result p1

    .line 16
    int-to-long v1, p1

    .line 17
    .line 18
    iget-object p0, p0, Lqin;->r:Lqio;

    .line 19
    .line 20
    .line 21
    invoke-interface {p0}, Lqio;->e()Lj$/time/Duration;

    .line 22
    move-result-object p0

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Lj$/time/Duration;->toMillis()J

    .line 26
    move-result-wide p0

    .line 27
    .line 28
    .line 29
    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->max(JJ)J

    .line 30
    move-result-wide p0

    .line 31
    long-to-float p0, p0

    .line 32
    mul-float/2addr p0, v0

    .line 33
    float-to-long p0, p0

    .line 34
    return-wide p0
.end method

.method private final S(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;)J
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-direct {p0, p1}, Lqin;->R(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;)J

    .line 4
    move-result-wide p0

    .line 5
    .line 6
    const-wide/16 v0, -0x64

    .line 7
    add-long/2addr p0, v0

    .line 8
    .line 9
    const-wide/16 v0, 0xfa

    .line 10
    .line 11
    .line 12
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    .line 13
    move-result-wide p0

    .line 14
    .line 15
    const-wide/16 v0, 0x0

    .line 16
    .line 17
    .line 18
    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->max(JJ)J

    .line 19
    move-result-wide p0

    .line 20
    return-wide p0
.end method

.method private static T(Lqae;)Lqae;
    .registers 3

    .line 1
    .line 2
    sget-object v0, Lqae;->a:Lqae;

    .line 3
    .line 4
    if-eq p0, v0, :cond_9

    .line 5
    .line 6
    sget-object v1, Lqae;->g:Lqae;

    .line 7
    .line 8
    if-eq p0, v1, :cond_9

    .line 9
    return-object p0

    .line 10
    :cond_9
    return-object v0
.end method

.method private final U()V
    .registers 3

    .line 1
    .line 2
    .line 3
    invoke-direct {p0}, Lqin;->V()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lqin;->p()V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Lqin;->o()V

    .line 10
    .line 11
    iget-object v0, p0, Lqin;->B:Lxqp;

    .line 12
    const/4 v1, 0x0

    .line 13
    .line 14
    .line 15
    invoke-interface {v0, v1}, Lxqp;->cancel(Z)Z

    .line 16
    .line 17
    .line 18
    invoke-direct {p0}, Lqin;->W()V

    .line 19
    return-void
.end method

.method private final V()V
    .registers 3

    .line 1
    .line 2
    const-wide/16 v0, 0x0

    .line 3
    .line 4
    iput-wide v0, p0, Lqin;->x:J

    .line 5
    .line 6
    iget-object p0, p0, Lqin;->I:Lxqp;

    .line 7
    const/4 v0, 0x0

    .line 8
    .line 9
    .line 10
    invoke-interface {p0, v0}, Lxqp;->cancel(Z)Z

    .line 11
    return-void
.end method

.method private final W()V
    .registers 2

    .line 1
    .line 2
    iget-object p0, p0, Lqin;->M:Lxqp;

    .line 3
    const/4 v0, 0x0

    .line 4
    .line 5
    .line 6
    invoke-interface {p0, v0}, Lxqp;->cancel(Z)Z

    .line 7
    return-void
.end method

.method private final X(F)V
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->r:Lqio;

    .line 3
    .line 4
    check-cast v0, Lqil;

    .line 5
    .line 6
    iget v0, v0, Lqil;->j:I

    .line 7
    int-to-float v0, v0

    .line 8
    .line 9
    cmpl-float p1, p1, v0

    .line 10
    .line 11
    if-lez p1, :cond_e

    .line 12
    .line 13
    .line 14
    invoke-direct {p0}, Lqin;->ab()V

    .line 15
    :cond_e
    return-void
.end method

.method private final Y(Landroid/view/View;Landroid/graphics/Rect;)V
    .registers 3

    .line 1
    .line 2
    iget-object p0, p0, Lqin;->r:Lqio;

    .line 3
    .line 4
    check-cast p0, Lqil;

    .line 5
    .line 6
    iget-object p0, p0, Lqil;->p:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyboardView;

    .line 7
    .line 8
    .line 9
    invoke-static {p1, p0, p2}, Ltmk;->H(Landroid/view/View;Landroid/view/View;Landroid/graphics/Rect;)V

    .line 10
    return-void
.end method

.method private final Z(I)V
    .registers 3

    .line 1
    .line 2
    iget-object p0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 3
    .line 4
    if-eqz p0, :cond_1c

    .line 5
    .line 6
    .line 7
    const v0, 0x7f0b03c3

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->d(I)Landroid/view/View;

    .line 11
    move-result-object p0

    .line 12
    .line 13
    if-eqz p0, :cond_1c

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    .line 17
    move-result-object p0

    .line 18
    .line 19
    if-eqz p0, :cond_1c

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    .line 23
    move-result p1

    .line 24
    .line 25
    if-eqz p1, :cond_1c

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 29
    :cond_1c
    return-void
.end method

.method private final aa(J)V
    .registers 7

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->I:Lxqp;

    .line 3
    .line 4
    .line 5
    invoke-interface {v0}, Lxqp;->isDone()Z

    .line 6
    move-result v0

    .line 7
    .line 8
    if-eqz v0, :cond_41

    .line 9
    .line 10
    iput-wide p1, p0, Lqin;->x:J

    .line 11
    .line 12
    iget-wide p1, p0, Lqin;->u:J

    .line 13
    .line 14
    const-wide/16 v0, 0x0

    .line 15
    .line 16
    cmp-long p1, p1, v0

    .line 17
    .line 18
    if-lez p1, :cond_37

    .line 19
    .line 20
    iget-object p1, p0, Lqin;->q:Lqsl;

    .line 21
    .line 22
    if-eqz p1, :cond_19

    .line 23
    .line 24
    iget-wide p1, p1, Lqsl;->n:J

    .line 25
    goto :goto_1a

    .line 26
    :cond_19
    move-wide p1, v0

    .line 27
    .line 28
    :goto_1a
    cmp-long v2, p1, v0

    .line 29
    .line 30
    if-lez v2, :cond_27

    .line 31
    .line 32
    .line 33
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 34
    move-result-wide v2

    .line 35
    sub-long/2addr v2, p1

    .line 36
    .line 37
    .line 38
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 39
    move-result-wide v0

    .line 40
    .line 41
    :cond_27
    iget-object p1, p0, Lqin;->s:Lxqt;

    .line 42
    .line 43
    iget-object p2, p0, Lqin;->J:Ljava/lang/Runnable;

    .line 44
    .line 45
    iget-wide v2, p0, Lqin;->u:J

    .line 46
    sub-long/2addr v2, v0

    .line 47
    .line 48
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 49
    .line 50
    .line 51
    invoke-interface {p1, p2, v2, v3, v0}, Lxqt;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Lxqr;

    .line 52
    move-result-object p1

    .line 53
    .line 54
    iput-object p1, p0, Lqin;->I:Lxqp;

    .line 55
    return-void

    .line 56
    .line 57
    :cond_37
    iget-object p1, p0, Lqin;->s:Lxqt;

    .line 58
    .line 59
    iget-object p2, p0, Lqin;->J:Ljava/lang/Runnable;

    .line 60
    .line 61
    .line 62
    invoke-interface {p1, p2}, Lxqt;->hK(Ljava/lang/Runnable;)Lxqp;

    .line 63
    move-result-object p1

    .line 64
    .line 65
    iput-object p1, p0, Lqin;->I:Lxqp;

    .line 66
    :cond_41
    return-void
.end method

.method private final ab()V
    .registers 8

    .line 1
    .line 2
    iget v2, p0, Lqin;->b:F

    .line 3
    .line 4
    iget v3, p0, Lqin;->c:F

    .line 5
    .line 6
    const-wide/16 v4, 0x0

    .line 7
    .line 8
    const/high16 v6, -0x80000000

    .line 9
    const/4 v1, 0x0

    .line 10
    move-object v0, p0

    .line 11
    .line 12
    .line 13
    invoke-virtual/range {v0 .. v6}, Lqin;->B(Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;FFJI)V

    .line 14
    return-void
.end method

.method private final ac()V
    .registers 8

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->M:Lxqp;

    .line 3
    .line 4
    .line 5
    invoke-interface {v0}, Lxqp;->isDone()Z

    .line 6
    move-result v0

    .line 7
    .line 8
    iget-object v1, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 9
    .line 10
    .line 11
    invoke-direct {p0}, Lqin;->U()V

    .line 12
    .line 13
    iget-object v2, p0, Lqin;->E:Lqie;

    .line 14
    const/4 v3, 0x0

    .line 15
    .line 16
    if-eqz v2, :cond_15

    .line 17
    .line 18
    .line 19
    invoke-virtual {v2}, Lqie;->a()V

    .line 20
    .line 21
    iput-object v3, p0, Lqin;->E:Lqie;

    .line 22
    .line 23
    :cond_15
    iget-object v2, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 24
    const/4 v4, 0x0

    .line 25
    .line 26
    if-eqz v2, :cond_38

    .line 27
    .line 28
    .line 29
    invoke-virtual {v2, p0}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->j(Ltku;)V

    .line 30
    .line 31
    iget-object v2, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 32
    .line 33
    .line 34
    invoke-virtual {v2}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->isPressed()Z

    .line 35
    move-result v2

    .line 36
    .line 37
    if-eqz v2, :cond_2a

    .line 38
    .line 39
    iget-object v2, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v2, v4}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->setPressed(Z)V

    .line 43
    .line 44
    .line 45
    :cond_2a
    invoke-direct {p0, v4}, Lqin;->Z(I)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0}, Lqin;->g()Lmpy;

    .line 49
    move-result-object v2

    .line 50
    .line 51
    iget-object v5, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 52
    .line 53
    .line 54
    invoke-interface {v2, v5}, Lmpy;->m(Landroid/view/View;)V

    .line 55
    .line 56
    iput-object v3, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 57
    .line 58
    :cond_38
    if-eqz v1, :cond_55

    .line 59
    .line 60
    if-nez v0, :cond_55

    .line 61
    const/4 v0, 0x1

    .line 62
    .line 63
    .line 64
    invoke-virtual {v1, v0}, Landroid/view/View;->setPressed(Z)V

    .line 65
    .line 66
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 67
    .line 68
    .line 69
    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 70
    .line 71
    sget-object v1, Lnos;->b:Lnos;

    .line 72
    .line 73
    new-instance v2, Lpvx;

    .line 74
    .line 75
    const/16 v5, 0xb

    .line 76
    .line 77
    .line 78
    invoke-direct {v2, v0, v5}, Lpvx;-><init>(Ljava/lang/Object;I)V

    .line 79
    .line 80
    const-wide/16 v5, 0x64

    .line 81
    .line 82
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 83
    .line 84
    .line 85
    invoke-interface {v1, v2, v5, v6, v0}, Lxqt;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Lxqr;

    .line 86
    :cond_55
    const/4 v0, -0x1

    .line 87
    .line 88
    iput v0, p0, Lqin;->a:I

    .line 89
    .line 90
    iput-object v3, p0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 91
    .line 92
    iput-boolean v4, p0, Lqin;->o:Z

    .line 93
    .line 94
    iput-boolean v4, p0, Lqin;->p:Z

    .line 95
    .line 96
    iput-object v3, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 97
    .line 98
    const/high16 v0, -0x800000    # Float.NEGATIVE_INFINITY

    .line 99
    .line 100
    iput v0, p0, Lqin;->b:F

    .line 101
    .line 102
    iput v0, p0, Lqin;->c:F

    .line 103
    .line 104
    iput v0, p0, Lqin;->d:F

    .line 105
    .line 106
    iput v0, p0, Lqin;->e:F

    .line 107
    .line 108
    iput v0, p0, Lqin;->f:F

    .line 109
    .line 110
    iput-object v3, p0, Lqin;->i:Lqae;

    .line 111
    .line 112
    iput v4, p0, Lqin;->j:I

    .line 113
    .line 114
    iput-boolean v4, p0, Lqin;->k:Z

    .line 115
    .line 116
    iput-boolean v4, p0, Lqin;->l:Z

    .line 117
    .line 118
    iput v4, p0, Lqin;->H:I

    .line 119
    .line 120
    iget-object p0, p0, Lqin;->D:Lqhx;

    .line 121
    .line 122
    .line 123
    invoke-virtual {p0}, Lqhx;->b()V

    .line 124
    return-void
.end method

.method private final ad(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;)Z
    .registers 5

    .line 1
    .line 2
    sget-object v0, Lqae;->b:Lqae;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lqin;->k(Lqae;)Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    if-eqz p1, :cond_b

    .line 9
    .line 10
    iget-object p1, p1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->e:Lqae;

    .line 11
    goto :goto_c

    .line 12
    :cond_b
    const/4 p1, 0x0

    .line 13
    :goto_c
    const/4 v1, 0x0

    .line 14
    .line 15
    if-eqz p1, :cond_18

    .line 16
    .line 17
    sget-object v2, Lqae;->a:Lqae;

    .line 18
    .line 19
    if-eq p1, v2, :cond_18

    .line 20
    .line 21
    sget-object v2, Lqae;->g:Lqae;

    .line 22
    .line 23
    if-eq p1, v2, :cond_18

    .line 24
    return v1

    .line 25
    .line 26
    :cond_18
    iget-boolean p1, p0, Lqin;->p:Z

    .line 27
    .line 28
    if-nez p1, :cond_2d

    .line 29
    .line 30
    if-eqz v0, :cond_2d

    .line 31
    .line 32
    iget-boolean p1, v0, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->g:Z

    .line 33
    const/4 v0, 0x1

    .line 34
    .line 35
    if-eqz p1, :cond_2c

    .line 36
    .line 37
    iget-object p0, p0, Lqin;->r:Lqio;

    .line 38
    .line 39
    .line 40
    invoke-interface {p0}, Lqio;->r()Z

    .line 41
    move-result p0

    .line 42
    .line 43
    if-eqz p0, :cond_2c

    .line 44
    return v1

    .line 45
    :cond_2c
    return v0

    .line 46
    :cond_2d
    return v1
.end method

.method private final ae(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;Lqae;F)Z
    .registers 8

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->r:Lqio;

    .line 3
    .line 4
    .line 5
    invoke-interface {v0}, Lqio;->r()Z

    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    .line 9
    if-nez v0, :cond_25

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1, p2}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->l(Lqae;)Z

    .line 13
    move-result p2

    .line 14
    .line 15
    if-eqz p2, :cond_25

    .line 16
    .line 17
    iget-boolean p0, p0, Lqin;->t:Z

    .line 18
    const/4 p2, 0x0

    .line 19
    .line 20
    if-nez p0, :cond_15

    .line 21
    return p2

    .line 22
    .line 23
    .line 24
    :cond_15
    invoke-virtual {p1}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->n()Z

    .line 25
    move-result p0

    .line 26
    .line 27
    if-nez p0, :cond_1c

    .line 28
    return v1

    .line 29
    :cond_1c
    float-to-double p0, p3

    .line 30
    .line 31
    const-wide/high16 v2, 0x3fd0000000000000L    # 0.25

    .line 32
    .line 33
    cmpl-double p0, p0, v2

    .line 34
    .line 35
    if-lez p0, :cond_24

    .line 36
    return v1

    .line 37
    :cond_24
    return p2

    .line 38
    :cond_25
    return v1
.end method

.method private static af(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;)Z
    .registers 3

    .line 1
    const/4 v0, 0x0

    .line 2
    .line 3
    if-nez p0, :cond_4

    .line 4
    return v0

    .line 5
    .line 6
    :cond_4
    iget-boolean v1, p0, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->h:Z

    .line 7
    .line 8
    if-eqz v1, :cond_14

    .line 9
    .line 10
    iget-object p0, p0, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->e:Lqae;

    .line 11
    .line 12
    sget-object v1, Lqae;->g:Lqae;

    .line 13
    .line 14
    if-eq p0, v1, :cond_14

    .line 15
    .line 16
    sget-object v1, Lqae;->b:Lqae;

    .line 17
    .line 18
    if-eq p0, v1, :cond_14

    .line 19
    const/4 p0, 0x1

    .line 20
    return p0

    .line 21
    :cond_14
    return v0
.end method

.method private final ag()Z
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lqin;->q:Lqsl;

    .line 3
    .line 4
    if-eqz p0, :cond_12

    .line 5
    .line 6
    iget-object p0, p0, Lqsl;->e:Landroid/view/View;

    .line 7
    .line 8
    if-eqz p0, :cond_12

    .line 9
    .line 10
    check-cast p0, Ltkd;

    .line 11
    .line 12
    .line 13
    invoke-interface {p0}, Ltkd;->i()Z

    .line 14
    move-result p0

    .line 15
    .line 16
    if-eqz p0, :cond_12

    .line 17
    const/4 p0, 0x0

    .line 18
    return p0

    .line 19
    :cond_12
    const/4 p0, 0x1

    .line 20
    return p0
.end method


# virtual methods
.method public final A(JI)V
    .registers 5

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->r:Lqio;

    .line 3
    .line 4
    .line 5
    invoke-interface {v0, p0}, Lqio;->p(Lqin;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p1, p2, p3}, Lqin;->r(JI)V

    .line 9
    .line 10
    .line 11
    invoke-direct {p0}, Lqin;->ac()V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Lqin;->J()Z

    .line 15
    move-result p3

    .line 16
    .line 17
    if-eqz p3, :cond_18

    .line 18
    const/4 p3, 0x1

    .line 19
    .line 20
    iput-boolean p3, p0, Lqin;->l:Z

    .line 21
    .line 22
    .line 23
    invoke-direct {p0, p1, p2}, Lqin;->aa(J)V

    .line 24
    return-void

    .line 25
    .line 26
    .line 27
    :cond_18
    invoke-interface {v0, p0}, Lqio;->j(Lqin;)V

    .line 28
    return-void
.end method

.method final B(Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;FFJI)V
    .registers 28

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move/from16 v16, p2

    move/from16 v17, p3

    move-wide/from16 v18, p4

    move/from16 v20, p6

    .line 1
    .line 2
    move/from16 v0, v16

    .line 3
    .line 4
    move/from16 v1, v17

    .line 5
    .line 6
    move-wide/from16 v11, v18

    .line 7
    .line 8
    iget v2, v14, Lqin;->a:I

    .line 9
    .line 10
    iget-object v3, v14, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 11
    .line 12
    move/from16 v13, v20

    .line 13
    .line 14
    .line 15
    invoke-virtual {v14, v11, v12, v13}, Lqin;->r(JI)V

    .line 16
    .line 17
    .line 18
    invoke-direct {v14}, Lqin;->ac()V

    .line 19
    .line 20
    if-eqz v15, :cond_38

    .line 21
    .line 22
    iget-object v4, v15, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->e:Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 23
    .line 24
    if-eqz v4, :cond_38

    .line 25
    .line 26
    iput-object v15, v14, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v15, v14}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->i(Ltku;)V

    .line 30
    .line 31
    iget-object v15, v14, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 32
    .line 33
    iget-object v4, v14, Lqin;->G:Landroid/graphics/Rect;

    .line 34
    .line 35
    .line 36
    invoke-direct {v14, v15, v4}, Lqin;->Y(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 37
    .line 38
    iget-boolean v15, v14, Lqin;->O:Z

    .line 39
    .line 40
    if-eqz v15, :cond_3b

    .line 41
    .line 42
    .line 43
    invoke-virtual {v14, v11, v12}, Lqin;->s(J)V

    .line 44
    goto :goto_3b

    .line 45
    .line 46
    .line 47
    :cond_38
    invoke-virtual {v14, v11, v12}, Lqin;->s(J)V

    .line 48
    .line 49
    :cond_3b
    :goto_3b
    iput v2, v14, Lqin;->a:I

    .line 50
    .line 51
    iput v0, v14, Lqin;->b:F

    .line 52
    .line 53
    iput v1, v14, Lqin;->c:F

    .line 54
    .line 55
    iput v0, v14, Lqin;->d:F

    .line 56
    .line 57
    iput v1, v14, Lqin;->e:F

    .line 58
    .line 59
    if-eqz v3, :cond_4e

    .line 60
    .line 61
    iget-object v15, v14, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 62
    .line 63
    if-eq v3, v15, :cond_4e

    .line 64
    const/4 v15, 0x1

    .line 65
    .line 66
    iput-boolean v15, v14, Lqin;->k:Z

    .line 67
    .line 68
    :cond_4e
    sget-object v2, Lqae;->h:Lqae;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v14, v2}, Lqin;->k(Lqae;)Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 72
    move-result-object v15

    .line 73
    .line 74
    if-eqz v15, :cond_6f

    .line 75
    .line 76
    iget-object v0, v14, Lqin;->r:Lqio;

    .line 77
    .line 78
    .line 79
    invoke-virtual {v15}, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->b()Lqbc;

    .line 80
    move-result-object v3

    .line 81
    .line 82
    .line 83
    invoke-virtual {v14}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 84
    move-result-object v4

    .line 85
    .line 86
    .line 87
    invoke-virtual {v14}, Lqin;->f()J

    .line 88
    move-result-wide v5

    .line 89
    const/4 v9, 0x0

    .line 90
    const/4 v10, 0x1

    .line 91
    const/4 v7, 0x1

    .line 92
    const/4 v8, 0x0

    .line 93
    move-object v1, v14

    .line 94
    .line 95
    .line 96
    invoke-interface/range {v0 .. v13}, Lqio;->f(Lqin;Lqae;Lqbc;Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;JZZIZJI)V

    invoke-static/range {p0 .. p1}, Ldev/jason/gboardpatches/extension/longpressquickactions/GboardLongPressQuickActionsRuntime;->maybeEnsureLongPressScheduled(Ljava/lang/Object;Landroid/view/View;)V

    .line 97
    :cond_6f
    return-void
.end method

.method public final C()V
    .registers 3

    invoke-static {p0}, Ldev/jason/gboardpatches/extension/longpressquickactions/GboardGlobeDragRuntime;->onPointerCancel(Ljava/lang/Object;)V

    .line 1
    .line 2
    const-wide/16 v0, 0x0

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, v0, v1}, Lqin;->s(J)V

    .line 6
    .line 7
    .line 8
    invoke-direct {p0}, Lqin;->ac()V

    .line 9
    return-void
.end method

.method public final D(J)V
    .registers 27

    .line 1
    .line 2
    move-object/from16 v0, p0

    .line 3
    .line 4
    move-wide/from16 v1, p1

    .line 5
    .line 6
    const-string v3, "TouchActionBundle.showPopup"

    .line 7
    .line 8
    .line 9
    invoke-static {v3}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    :try_start_9
    invoke-direct {v0}, Lqin;->V()V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Lqin;->I()Z

    .line 16
    move-result v3

    .line 17
    .line 18
    if-eqz v3, :cond_264

    .line 19
    .line 20
    iget-object v3, v0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v3}, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->d()Z

    .line 24
    move-result v3

    .line 25
    .line 26
    if-eqz v3, :cond_264

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Lqin;->M()Z

    .line 30
    move-result v3

    .line 31
    .line 32
    if-eqz v3, :cond_264

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 36
    move-result-object v3

    .line 37
    .line 38
    iget-object v4, v0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 39
    .line 40
    iget-object v4, v4, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->e:Lqae;

    .line 41
    .line 42
    if-eqz v3, :cond_264

    .line 43
    .line 44
    .line 45
    invoke-virtual {v3}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->i()Lqcx;

    .line 46
    move-result-object v5

    .line 47
    .line 48
    sget-object v6, Lqcx;->a:Lqcx;

    .line 49
    .line 50
    if-eq v5, v6, :cond_264

    .line 51
    .line 52
    sget-object v5, Lqae;->a:Lqae;

    .line 53
    .line 54
    if-ne v4, v5, :cond_3e

    .line 55
    .line 56
    .line 57
    invoke-virtual {v3}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->i()Lqcx;

    .line 58
    move-result-object v3

    .line 59
    .line 60
    sget-object v4, Lqcx;->b:Lqcx;

    .line 61
    .line 62
    if-ne v3, v4, :cond_264

    .line 63
    .line 64
    :cond_3e
    iget-object v3, v0, Lqin;->r:Lqio;

    .line 65
    move-object v4, v3

    .line 66
    .line 67
    check-cast v4, Lqil;

    .line 68
    .line 69
    iget-object v7, v4, Lqil;->p:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyboardView;

    .line 70
    .line 71
    if-eqz v7, :cond_26d

    .line 72
    .line 73
    .line 74
    invoke-virtual {v7}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyboardView;->getWindowToken()Landroid/os/IBinder;

    .line 75
    move-result-object v4

    .line 76
    .line 77
    if-eqz v4, :cond_26d

    .line 78
    .line 79
    iget-object v4, v0, Lqin;->q:Lqsl;

    .line 80
    .line 81
    if-nez v4, :cond_5c

    .line 82
    move-object v4, v3

    .line 83
    .line 84
    check-cast v4, Lqil;

    .line 85
    .line 86
    iget-object v4, v4, Lqil;->n:Lqij;

    .line 87
    .line 88
    .line 89
    invoke-interface {v4}, Lqij;->c()Lqsl;

    .line 90
    move-result-object v4

    .line 91
    .line 92
    iput-object v4, v0, Lqin;->q:Lqsl;

    .line 93
    .line 94
    :cond_5c
    iget-object v11, v0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 95
    .line 96
    iget-object v4, v0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 97
    .line 98
    iget-object v14, v11, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->e:Lqae;

    .line 99
    .line 100
    sget-object v15, Lqae;->b:Lqae;

    .line 101
    const/4 v6, 0x0

    .line 102
    const/4 v8, 0x1

    .line 103
    const/4 v9, 0x0

    .line 104
    .line 105
    if-eq v14, v15, :cond_6f

    .line 106
    .line 107
    .line 108
    invoke-interface {v3}, Lqio;->k()V

    .line 109
    .line 110
    iput-boolean v9, v0, Lqin;->O:Z

    .line 111
    goto :goto_d2

    .line 112
    :cond_6f
    move-object v10, v3

    .line 113
    .line 114
    check-cast v10, Lqil;

    .line 115
    .line 116
    .line 117
    invoke-virtual {v10}, Lqil;->a()Lmpy;

    .line 118
    move-result-object v10

    .line 119
    .line 120
    .line 121
    invoke-interface {v10}, Lmpy;->v()Z

    .line 122
    move-result v10

    .line 123
    .line 124
    if-eqz v10, :cond_d0

    .line 125
    move-object v10, v3

    .line 126
    .line 127
    check-cast v10, Lqil;

    .line 128
    .line 129
    iget-object v10, v10, Lqil;->a:Lcom/google/android/libraries/inputmethod/widgets/AccessibilityFullScreenPopupView;

    .line 130
    .line 131
    if-nez v10, :cond_a3

    .line 132
    move-object v10, v3

    .line 133
    .line 134
    check-cast v10, Lqil;

    .line 135
    .line 136
    iget-object v10, v10, Lqil;->b:Landroid/content/Context;

    .line 137
    .line 138
    .line 139
    const v12, 0x7f0e002b

    .line 140
    .line 141
    .line 142
    invoke-static {v10, v12, v6}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 143
    move-result-object v10

    .line 144
    .line 145
    check-cast v10, Lcom/google/android/libraries/inputmethod/widgets/AccessibilityFullScreenPopupView;

    .line 146
    move-object v12, v3

    .line 147
    .line 148
    check-cast v12, Lqil;

    .line 149
    .line 150
    iput-object v10, v12, Lqil;->a:Lcom/google/android/libraries/inputmethod/widgets/AccessibilityFullScreenPopupView;

    .line 151
    move-object v10, v3

    .line 152
    .line 153
    check-cast v10, Lqil;

    .line 154
    .line 155
    iget-object v10, v10, Lqil;->a:Lcom/google/android/libraries/inputmethod/widgets/AccessibilityFullScreenPopupView;

    .line 156
    move-object v12, v3

    .line 157
    .line 158
    check-cast v12, Lqil;

    .line 159
    .line 160
    iget-object v12, v12, Lqil;->p:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyboardView;

    .line 161
    .line 162
    .line 163
    invoke-virtual {v10, v12}, Lcom/google/android/libraries/inputmethod/widgets/AccessibilityFullScreenPopupView;->a(Lcom/google/android/libraries/inputmethod/widgets/SoftKeyboardView;)V

    .line 164
    :cond_a3
    move-object v10, v3

    .line 165
    .line 166
    check-cast v10, Lqil;

    .line 167
    .line 168
    .line 169
    invoke-virtual {v10}, Lqil;->d()Lqtm;

    .line 170
    move-result-object v16

    .line 171
    move-object v10, v3

    .line 172
    .line 173
    check-cast v10, Lqil;

    .line 174
    .line 175
    iget-object v10, v10, Lqil;->a:Lcom/google/android/libraries/inputmethod/widgets/AccessibilityFullScreenPopupView;

    .line 176
    move-object v12, v3

    .line 177
    .line 178
    check-cast v12, Lqil;

    .line 179
    .line 180
    iget-object v12, v12, Lqil;->p:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyboardView;

    .line 181
    .line 182
    const/16 v20, 0x0

    .line 183
    .line 184
    const/16 v21, 0x0

    .line 185
    .line 186
    const/16 v19, 0x0

    .line 187
    .line 188
    move-object/from16 v17, v10

    .line 189
    .line 190
    move-object/from16 v18, v12

    .line 191
    .line 192
    .line 193
    invoke-interface/range {v16 .. v21}, Lqtm;->E(Landroid/view/View;Landroid/view/View;III)V

    .line 194
    move-object v10, v3

    .line 195
    .line 196
    check-cast v10, Lqil;

    .line 197
    .line 198
    iget-object v10, v10, Lqil;->a:Lcom/google/android/libraries/inputmethod/widgets/AccessibilityFullScreenPopupView;

    .line 199
    .line 200
    .line 201
    invoke-virtual {v10}, Lcom/google/android/libraries/inputmethod/widgets/AccessibilityFullScreenPopupView;->b()V

    .line 202
    .line 203
    check-cast v3, Lqil;

    .line 204
    .line 205
    iget-object v3, v3, Lqil;->n:Lqij;

    .line 206
    .line 207
    .line 208
    invoke-interface {v3, v8}, Lqij;->q(Z)V

    .line 209
    .line 210
    :cond_d0
    iput-boolean v8, v0, Lqin;->O:Z

    .line 211
    .line 212
    :goto_d2
    iget-object v3, v0, Lqin;->q:Lqsl;

    .line 213
    .line 214
    if-eqz v3, :cond_249

    .line 215
    .line 216
    iget v10, v0, Lqin;->d:F

    .line 217
    move v12, v10

    .line 218
    .line 219
    iget v10, v0, Lqin;->e:F

    .line 220
    move v13, v8

    .line 221
    .line 222
    .line 223
    invoke-virtual {v4}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->e()Landroid/view/ViewGroup;

    .line 224
    move-result-object v8

    .line 225
    .line 226
    iget-object v13, v4, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->e:Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 227
    .line 228
    if-eqz v13, :cond_ed

    .line 229
    .line 230
    .line 231
    invoke-virtual {v13, v15}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->l(Lqae;)Z

    .line 232
    move-result v13

    .line 233
    .line 234
    if-eqz v13, :cond_ed

    .line 235
    .line 236
    const/16 v17, 0x1

    .line 237
    goto :goto_ef

    .line 238
    .line 239
    :cond_ed
    move/from16 v17, v9

    .line 240
    .line 241
    :goto_ef
    iput-object v7, v3, Lqsl;->r:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyboardView;

    .line 242
    .line 243
    move/from16 v18, v10

    .line 244
    .line 245
    iget-wide v9, v3, Lqsl;->l:J

    .line 246
    .line 247
    move-object/from16 v19, v14

    .line 248
    .line 249
    const-wide/16 v13, 0x0

    .line 250
    .line 251
    cmp-long v9, v9, v13

    .line 252
    .line 253
    if-nez v9, :cond_101

    .line 254
    .line 255
    iput-wide v1, v3, Lqsl;->l:J

    .line 256
    .line 257
    iput-wide v13, v3, Lqsl;->m:J

    .line 258
    .line 259
    :cond_101
    iget v9, v11, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->i:I

    .line 260
    .line 261
    if-eqz v9, :cond_10c

    .line 262
    .line 263
    iget-object v10, v3, Lqsl;->a:Landroid/content/Context;

    .line 264
    .line 265
    .line 266
    invoke-static {v10, v9}, Lsgd;->k(Landroid/content/Context;I)I

    .line 267
    move-result v9

    .line 268
    goto :goto_10e

    .line 269
    .line 270
    :cond_10c
    iget v9, v3, Lqsl;->h:I

    .line 271
    .line 272
    :goto_10e
    if-nez v9, :cond_116

    .line 273
    .line 274
    .line 275
    invoke-virtual {v3, v1, v2}, Lqsl;->a(J)V

    .line 276
    const/4 v5, 0x0

    .line 277
    .line 278
    goto/16 :goto_24a

    .line 279
    .line 280
    :cond_116
    iget v1, v3, Lqsl;->g:I

    .line 281
    .line 282
    if-eq v9, v1, :cond_145

    .line 283
    .line 284
    iput v9, v3, Lqsl;->g:I

    .line 285
    .line 286
    iget-object v1, v3, Lqsl;->i:Landroid/util/SparseArray;

    .line 287
    .line 288
    .line 289
    invoke-virtual {v1, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 290
    move-result-object v2

    .line 291
    .line 292
    check-cast v2, Landroid/view/View;

    .line 293
    .line 294
    iput-object v2, v3, Lqsl;->e:Landroid/view/View;

    .line 295
    .line 296
    iget-object v2, v3, Lqsl;->e:Landroid/view/View;

    .line 297
    .line 298
    if-nez v2, :cond_13b

    .line 299
    .line 300
    iget-object v2, v3, Lqsl;->a:Landroid/content/Context;

    .line 301
    .line 302
    iget v9, v3, Lqsl;->g:I

    .line 303
    .line 304
    .line 305
    invoke-static {v2, v9, v6}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 306
    move-result-object v2

    .line 307
    .line 308
    iput-object v2, v3, Lqsl;->e:Landroid/view/View;

    .line 309
    .line 310
    iget v2, v3, Lqsl;->g:I

    .line 311
    .line 312
    iget-object v9, v3, Lqsl;->e:Landroid/view/View;

    .line 313
    .line 314
    .line 315
    invoke-virtual {v1, v2, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 316
    .line 317
    :cond_13b
    iget-object v1, v3, Lqsl;->d:Ltkc;

    .line 318
    .line 319
    .line 320
    invoke-virtual {v1}, Ltkc;->removeAllViews()V

    .line 321
    .line 322
    iget-object v2, v3, Lqsl;->e:Landroid/view/View;

    .line 323
    .line 324
    .line 325
    invoke-virtual {v1, v2}, Ltkc;->addView(Landroid/view/View;)V

    .line 326
    :cond_145
    const/4 v1, 0x3

    .line 327
    .line 328
    new-array v1, v1, [I

    .line 329
    .line 330
    const/16 v2, 0x1022

    .line 331
    const/4 v14, 0x2

    .line 332
    .line 333
    aput v2, v1, v14

    .line 334
    .line 335
    sget-object v2, Lmpo;->a:Lokc;

    .line 336
    .line 337
    .line 338
    invoke-interface {v2}, Lokc;->g()Ljava/lang/Object;

    .line 339
    move-result-object v2

    .line 340
    .line 341
    check-cast v2, Ljava/lang/Boolean;

    .line 342
    .line 343
    .line 344
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 345
    move-result v2

    .line 346
    .line 347
    if-eqz v2, :cond_177

    .line 348
    .line 349
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 350
    .line 351
    const/16 v9, 0x1c

    .line 352
    .line 353
    if-lt v2, v9, :cond_175

    .line 354
    .line 355
    iget-object v2, v3, Lqsl;->d:Ltkc;

    .line 356
    .line 357
    iget-object v9, v3, Lqsl;->k:Lmpy;

    .line 358
    .line 359
    iget-object v10, v3, Lqsl;->a:Landroid/content/Context;

    .line 360
    .line 361
    .line 362
    const v13, 0x7f1408a9

    .line 363
    .line 364
    .line 365
    invoke-virtual {v10, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 366
    move-result-object v10

    .line 367
    .line 368
    .line 369
    invoke-interface {v9, v10}, Lmpy;->b(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 370
    move-result-object v9

    .line 371
    .line 372
    .line 373
    invoke-virtual {v2, v9}, Ltkc;->setAccessibilityPaneTitle(Ljava/lang/CharSequence;)V

    .line 374
    :cond_175
    const/4 v13, 0x0

    .line 375
    goto :goto_182

    .line 376
    .line 377
    :cond_177
    iget-object v2, v3, Lqsl;->k:Lmpy;

    .line 378
    const/4 v13, 0x0

    .line 379
    .line 380
    new-array v9, v13, [Ljava/lang/Object;

    .line 381
    .line 382
    .line 383
    const v10, 0x7f140863

    .line 384
    .line 385
    .line 386
    invoke-interface {v2, v10, v9}, Lmpy;->e(I[Ljava/lang/Object;)V

    .line 387
    .line 388
    :goto_182
    iget-object v2, v3, Lqsl;->e:Landroid/view/View;

    .line 389
    .line 390
    check-cast v2, Ltkd;

    .line 391
    .line 392
    iget-object v9, v3, Lqsl;->s:Landroid/view/View$OnClickListener;

    .line 393
    .line 394
    .line 395
    invoke-interface {v2, v9}, Ltkd;->f(Landroid/view/View$OnClickListener;)V

    .line 396
    .line 397
    .line 398
    invoke-interface {v2}, Ltkd;->l()V

    .line 399
    .line 400
    if-eqz v17, :cond_1a1

    .line 401
    .line 402
    move-object/from16 v9, v19

    .line 403
    .line 404
    if-ne v9, v5, :cond_271

    .line 405
    move v5, v12

    .line 406
    move-object v12, v1

    .line 407
    move-object v1, v9

    .line 408
    move v9, v5

    .line 409
    move-object v5, v6

    .line 410
    move-object v6, v2

    .line 411
    move-object v2, v5

    .line 412
    move v5, v13

    .line 413
    .line 414
    move/from16 v10, v18

    .line 415
    const/4 v13, 0x1

    .line 416
    .line 417
    goto/16 :goto_27b

    .line 418
    :cond_1a1
    move-object v5, v6

    .line 419
    move-object v6, v2

    .line 420
    move-object v2, v5

    .line 421
    move v9, v12

    .line 422
    move v5, v13

    .line 423
    .line 424
    move/from16 v10, v18

    .line 425
    .line 426
    const/16 v16, 0x1

    .line 427
    move-object v12, v1

    .line 428
    .line 429
    move-object/from16 v1, v19

    .line 430
    .line 431
    .line 432
    :goto_1ad
    invoke-interface/range {v6 .. v13}, Ltkd;->b(Lcom/google/android/libraries/inputmethod/widgets/SoftKeyboardView;Landroid/view/View;FFLcom/google/android/libraries/inputmethod/metadata/ActionDef;[IZ)Lqbc;

    .line 433
    move-result-object v7

    .line 434
    .line 435
    iput-object v7, v3, Lqsl;->f:Lqbc;

    .line 436
    .line 437
    .line 438
    invoke-interface {v6}, Ltkd;->j()Z

    .line 439
    move-result v7

    .line 440
    .line 441
    if-eqz v7, :cond_1f2

    .line 442
    .line 443
    iget-object v7, v3, Lqsl;->o:Landroid/view/View;

    .line 444
    .line 445
    if-eqz v7, :cond_1f2

    .line 446
    .line 447
    iget-object v9, v3, Lqsl;->q:Landroid/view/View;

    .line 448
    .line 449
    if-nez v9, :cond_1cc

    .line 450
    .line 451
    iget-object v9, v3, Lqsl;->a:Landroid/content/Context;

    .line 452
    .line 453
    .line 454
    const v10, 0x7f0e0643

    .line 455
    .line 456
    .line 457
    invoke-static {v9, v10, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 458
    move-result-object v2

    .line 459
    .line 460
    iput-object v2, v3, Lqsl;->q:Landroid/view/View;

    .line 461
    .line 462
    :cond_1cc
    iget-object v2, v3, Lqsl;->q:Landroid/view/View;

    .line 463
    .line 464
    .line 465
    invoke-virtual {v7}, Landroid/view/View;->getOutlineProvider()Landroid/view/ViewOutlineProvider;

    .line 466
    move-result-object v9

    .line 467
    .line 468
    .line 469
    invoke-virtual {v2, v9}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 470
    .line 471
    iget-object v2, v3, Lqsl;->q:Landroid/view/View;

    .line 472
    .line 473
    .line 474
    invoke-virtual {v7}, Landroid/view/View;->getClipToOutline()Z

    .line 475
    move-result v9

    .line 476
    .line 477
    .line 478
    invoke-virtual {v2, v9}, Landroid/view/View;->setClipToOutline(Z)V

    .line 479
    .line 480
    iget-object v2, v3, Lqsl;->j:Lqtm;

    .line 481
    .line 482
    iget-object v9, v3, Lqsl;->q:Landroid/view/View;

    .line 483
    .line 484
    const/16 v22, 0x0

    .line 485
    .line 486
    const/16 v23, 0x0

    .line 487
    .line 488
    .line 489
    const v21, 0xa366

    .line 490
    .line 491
    move-object/from16 v18, v2

    .line 492
    .line 493
    move-object/from16 v20, v7

    .line 494
    .line 495
    move-object/from16 v19, v9

    .line 496
    .line 497
    .line 498
    invoke-interface/range {v18 .. v23}, Lqtm;->E(Landroid/view/View;Landroid/view/View;III)V

    .line 499
    .line 500
    .line 501
    :cond_1f2
    invoke-interface {v6}, Ltkd;->m()V

    .line 502
    .line 503
    iget-object v2, v3, Lqsl;->e:Landroid/view/View;

    .line 504
    .line 505
    check-cast v2, Ltkd;

    .line 506
    .line 507
    iget-object v6, v3, Lqsl;->j:Lqtm;

    .line 508
    .line 509
    iget-object v7, v3, Lqsl;->d:Ltkc;

    .line 510
    .line 511
    .line 512
    invoke-interface {v6, v7}, Lqtm;->A(Landroid/view/View;)Z

    .line 513
    move-result v9

    .line 514
    .line 515
    iget-object v10, v3, Lqsl;->t:Ltwj;

    .line 516
    .line 517
    .line 518
    invoke-interface {v2, v10, v9}, Ltkd;->o(Ltwj;Z)Landroid/animation/Animator;

    .line 519
    move-result-object v2

    .line 520
    .line 521
    .line 522
    invoke-static {}, Lqup;->z()Lqul;

    .line 523
    move-result-object v9

    .line 524
    .line 525
    .line 526
    invoke-virtual {v9, v8}, Lqul;->e(Landroid/view/View;)V

    .line 527
    .line 528
    .line 529
    invoke-virtual {v9, v7}, Lqul;->E(Landroid/view/View;)V

    .line 530
    .line 531
    aget v7, v12, v14

    .line 532
    .line 533
    .line 534
    invoke-virtual {v9, v7}, Lqul;->v(I)V

    .line 535
    .line 536
    aget v7, v12, v5

    .line 537
    .line 538
    .line 539
    invoke-virtual {v9, v7}, Lqul;->J(I)V

    .line 540
    .line 541
    aget v7, v12, v16

    .line 542
    .line 543
    .line 544
    invoke-virtual {v9, v7}, Lqul;->K(I)V

    .line 545
    .line 546
    iget-object v7, v3, Lqsl;->p:Lqtn;

    .line 547
    .line 548
    iput-object v7, v9, Lqul;->h:Lqtn;

    .line 549
    .line 550
    iput-object v2, v9, Lqul;->c:Landroid/animation/Animator;

    .line 551
    .line 552
    .line 553
    invoke-virtual {v9}, Lqul;->c()Lqup;

    .line 554
    move-result-object v7

    .line 555
    .line 556
    .line 557
    invoke-interface {v6, v7}, Lqtm;->v(Lqup;)V

    .line 558
    .line 559
    if-eqz v17, :cond_24a

    .line 560
    .line 561
    if-ne v1, v15, :cond_24a

    .line 562
    .line 563
    iget-object v1, v3, Lqsl;->c:Lpul;

    .line 564
    .line 565
    .line 566
    invoke-interface {v1}, Lpul;->h()Z

    .line 567
    move-result v6

    .line 568
    .line 569
    if-eqz v6, :cond_24a

    .line 570
    .line 571
    if-eqz v2, :cond_245

    .line 572
    .line 573
    new-instance v1, Lhpn;

    .line 574
    const/4 v6, 0x4

    .line 575
    .line 576
    .line 577
    invoke-direct {v1, v3, v8, v6}, Lhpn;-><init>(Lqsl;Landroid/view/View;I)V

    .line 578
    .line 579
    .line 580
    invoke-virtual {v2, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 581
    goto :goto_24a

    .line 582
    .line 583
    .line 584
    :cond_245
    invoke-interface {v1, v8, v14}, Lpul;->d(Landroid/view/View;I)V

    .line 585
    goto :goto_24a

    .line 586
    :cond_249
    move v5, v9

    .line 587
    .line 588
    .line 589
    :cond_24a
    :goto_24a
    invoke-direct {v0}, Lqin;->ag()Z

    .line 590
    move-result v1

    .line 591
    .line 592
    if-nez v1, :cond_26d

    .line 593
    .line 594
    .line 595
    invoke-direct {v0}, Lqin;->W()V

    .line 596
    .line 597
    .line 598
    invoke-virtual {v4}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->isPressed()Z

    .line 599
    move-result v1

    .line 600
    .line 601
    if-eqz v1, :cond_26d

    .line 602
    .line 603
    .line 604
    invoke-virtual {v4, v5}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->setPressed(Z)V

    .line 605
    .line 606
    .line 607
    invoke-virtual {v0}, Lqin;->g()Lmpy;

    .line 608
    move-result-object v0

    .line 609
    .line 610
    .line 611
    invoke-interface {v0, v4}, Lmpy;->m(Landroid/view/View;)V

    .line 612
    goto :goto_26d

    .line 613
    .line 614
    .line 615
    :cond_264
    invoke-virtual {v0}, Lqin;->J()Z

    .line 616
    move-result v3

    .line 617
    .line 618
    if-eqz v3, :cond_26d

    .line 619
    .line 620
    .line 621
    invoke-direct/range {p0 .. p2}, Lqin;->aa(J)V
    :try_end_26d
    .catchall {:try_start_9 .. :try_end_26d} :catchall_27f

    .line 622
    .line 623
    .line 624
    :cond_26d
    :goto_26d
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 625
    return-void

    .line 626
    :cond_271
    move v5, v12

    .line 627
    move-object v12, v1

    .line 628
    move-object v1, v9

    .line 629
    move v9, v5

    .line 630
    move-object v5, v6

    .line 631
    move-object v6, v2

    .line 632
    move-object v2, v5

    .line 633
    move v5, v13

    .line 634
    .line 635
    move/from16 v10, v18

    .line 636
    .line 637
    :goto_27b
    const/16 v16, 0x1

    .line 638
    .line 639
    goto/16 :goto_1ad

    .line 640
    :catchall_27f
    move-exception v0

    .line 641
    .line 642
    .line 643
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 644
    throw v0
.end method

.method public final E()V
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 3
    .line 4
    if-eqz v0, :cond_9

    .line 5
    .line 6
    iget-object v1, p0, Lqin;->G:Landroid/graphics/Rect;

    .line 7
    .line 8
    .line 9
    invoke-direct {p0, v0, v1}, Lqin;->Y(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 10
    :cond_9
    return-void
.end method

.method public final F(Landroid/view/MotionEvent;I)V
    .registers 13

    .line 1
    .line 2
    const-string v0, "TouchActionBundle.updateTargetView"

    .line 3
    .line 4
    .line 5
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 6
    .line 7
    :try_start_5
    iget-object v0, p0, Lqin;->r:Lqio;

    .line 8
    move-object v1, v0

    .line 9
    .line 10
    check-cast v1, Lqil;

    .line 11
    .line 12
    iget-object v1, v1, Lqil;->n:Lqij;

    .line 13
    .line 14
    .line 15
    invoke-interface {v1, p1, p2}, Lqij;->a(Landroid/view/MotionEvent;I)Landroid/view/View;

    .line 16
    move-result-object v1

    .line 17
    .line 18
    instance-of v2, v1, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 19
    .line 20
    if-eqz v2, :cond_46

    .line 21
    move-object v4, v1

    .line 22
    .line 23
    check-cast v4, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 24
    .line 25
    check-cast v0, Lqil;

    .line 26
    .line 27
    iget-object v0, v0, Lqil;->o:Lqip;

    .line 28
    .line 29
    iget-object v0, v0, Lqip;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 33
    move-result-object v0

    .line 34
    .line 35
    .line 36
    :cond_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 37
    move-result v1

    .line 38
    .line 39
    if-eqz v1, :cond_32

    .line 40
    .line 41
    .line 42
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 43
    move-result-object v1

    .line 44
    .line 45
    check-cast v1, Lqin;

    .line 46
    .line 47
    iget-object v1, v1, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 48
    .line 49
    if-ne v1, v4, :cond_21

    .line 50
    goto :goto_46

    .line 51
    .line 52
    .line 53
    :cond_32
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getX(I)F

    .line 54
    move-result v5

    .line 55
    .line 56
    .line 57
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getY(I)F

    .line 58
    move-result v6

    .line 59
    .line 60
    .line 61
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    .line 62
    move-result-wide v7

    .line 63
    .line 64
    .line 65
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    .line 66
    move-result v9

    .line 67
    move-object v3, p0

    .line 68
    .line 69
    .line 70
    invoke-virtual/range {v3 .. v9}, Lqin;->B(Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;FFJI)V
    :try_end_46
    .catchall {:try_start_5 .. :try_end_46} :catchall_4a

    .line 71
    .line 72
    .line 73
    :cond_46
    :goto_46
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 74
    return-void

    .line 75
    :catchall_4a
    move-exception v0

    .line 76
    move-object p0, v0

    .line 77
    .line 78
    .line 79
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 80
    throw p0
.end method

.method public final G(Landroid/view/MotionEvent;Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;II)Z
    .registers 20

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->q:Lqsl;

    .line 3
    .line 4
    if-eqz v0, :cond_50

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lqsl;->b()Z

    .line 8
    move-result v0

    .line 9
    .line 10
    if-eqz v0, :cond_50

    .line 11
    const/4 v14, 0x1

    .line 12
    .line 13
    move/from16 v0, p3

    .line 14
    .line 15
    move/from16 v2, p4

    .line 16
    .line 17
    if-ne v0, v2, :cond_1a

    .line 18
    .line 19
    iget-object v0, p0, Lqin;->q:Lqsl;

    .line 20
    .line 21
    iget v2, p0, Lqin;->d:F

    .line 22
    .line 23
    iget v3, p0, Lqin;->e:F

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, v2, v3, v14}, Lqsl;->c(FFZ)Z

    .line 27
    .line 28
    :cond_1a
    iget-object v0, p0, Lqin;->q:Lqsl;

    .line 29
    .line 30
    iget-object v3, v0, Lqsl;->f:Lqbc;

    .line 31
    .line 32
    if-eqz v3, :cond_4f

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lqin;->i()Lqae;

    .line 36
    move-result-object v0

    .line 37
    .line 38
    iput-object v0, p0, Lqin;->i:Lqae;

    .line 39
    .line 40
    iget v0, v3, Lqbc;->c:I

    .line 41
    .line 42
    iput v0, p0, Lqin;->j:I

    .line 43
    .line 44
    iget-object v2, p0, Lqin;->i:Lqae;

    .line 45
    .line 46
    if-eqz v2, :cond_4f

    .line 47
    .line 48
    iget-object v0, p0, Lqin;->r:Lqio;

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 52
    move-result-object v4

    .line 53
    .line 54
    .line 55
    invoke-virtual {p0}, Lqin;->f()J

    .line 56
    move-result-wide v5

    .line 57
    .line 58
    .line 59
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    .line 60
    move-result-wide v11

    .line 61
    .line 62
    .line 63
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getDeviceId()I

    .line 64
    move-result v13

    .line 65
    const/4 v7, 0x0

    .line 66
    const/4 v8, 0x0

    .line 67
    const/4 v9, 0x0

    .line 68
    const/4 v10, 0x1

    .line 69
    move-object v1, p0

    .line 70
    .line 71
    .line 72
    invoke-interface/range {v0 .. v13}, Lqio;->f(Lqin;Lqae;Lqbc;Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;JZZIZJI)V

    .line 73
    .line 74
    iget-object v0, p0, Lqin;->i:Lqae;

    .line 75
    .line 76
    move-object/from16 v2, p2

    .line 77
    .line 78
    .line 79
    invoke-virtual {p0, v2, v0}, Lqin;->w(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;Lqae;)V

    .line 80
    :cond_4f
    return v14

    .line 81
    :cond_50
    const/4 v0, 0x0

    .line 82
    return v0
.end method

.method public final H()Z
    .registers 2

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 3
    .line 4
    if-eqz v0, :cond_12

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->isEnabled()Z

    .line 8
    move-result v0

    .line 9
    .line 10
    if-eqz v0, :cond_12

    .line 11
    .line 12
    iget-object p0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 13
    .line 14
    iget-boolean p0, p0, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->i:Z

    .line 15
    .line 16
    if-eqz p0, :cond_12

    .line 17
    const/4 p0, 0x1

    .line 18
    return p0

    .line 19
    :cond_12
    const/4 p0, 0x0

    .line 20
    return p0
.end method

.method public final I()Z
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 3
    .line 4
    if-eqz p0, :cond_6

    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_6
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public final J()Z
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lqin;->q:Lqsl;

    .line 3
    .line 4
    if-eqz p0, :cond_c

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Lqsl;->d()Z

    .line 8
    move-result p0

    .line 9
    .line 10
    if-eqz p0, :cond_c

    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_c
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public final M()Z
    .registers 1

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 4
    move-result-object p0

    .line 5
    .line 6
    if-eqz p0, :cond_8

    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public final O(Landroid/view/MotionEvent;I)Z
    .registers 4

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lqin;->v(Landroid/view/MotionEvent;)V

    .line 4
    .line 5
    iget v0, p0, Lqin;->a:I

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    .line 9
    move-result p1

    .line 10
    .line 11
    if-eq p1, p2, :cond_d

    .line 12
    const/4 p0, 0x0

    .line 13
    return p0

    .line 14
    .line 15
    .line 16
    :cond_d
    invoke-virtual {p0}, Lqin;->M()Z

    .line 17
    move-result p0

    .line 18
    return p0
.end method

.method public final a(Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;)V
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 3
    .line 4
    if-ne v0, p1, :cond_7

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Lqin;->ab()V

    .line 8
    :cond_7
    return-void
.end method

.method public final b(Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;)V
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 3
    .line 4
    if-ne v0, p1, :cond_54

    .line 5
    .line 6
    iget-boolean v0, p0, Lqin;->o:Z

    .line 7
    .line 8
    if-eqz v0, :cond_54

    .line 9
    .line 10
    iget-object v0, p0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 11
    .line 12
    if-eqz v0, :cond_14

    .line 13
    .line 14
    iget-object v0, v0, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->e:Lqae;

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1, v0}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->g(Lqae;)Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    iput-object v0, p0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 21
    .line 22
    .line 23
    :cond_14
    invoke-static {v0}, Lqin;->af(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;)Z

    .line 24
    move-result p1

    .line 25
    .line 26
    iget-object v0, p0, Lqin;->y:Lxqp;

    .line 27
    .line 28
    .line 29
    invoke-interface {v0}, Lxqp;->isDone()Z

    .line 30
    move-result v0

    .line 31
    .line 32
    if-nez v0, :cond_26

    .line 33
    .line 34
    if-nez p1, :cond_26

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0}, Lqin;->p()V

    .line 38
    goto :goto_33

    .line 39
    .line 40
    :cond_26
    iget-object v0, p0, Lqin;->y:Lxqp;

    .line 41
    .line 42
    .line 43
    invoke-interface {v0}, Lxqp;->isDone()Z

    .line 44
    move-result v0

    .line 45
    .line 46
    if-eqz v0, :cond_33

    .line 47
    .line 48
    if-eqz p1, :cond_33

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Lqin;->z()V

    .line 52
    .line 53
    :cond_33
    :goto_33
    iget-object p1, p0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 54
    .line 55
    .line 56
    invoke-direct {p0, p1}, Lqin;->ad(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;)Z

    .line 57
    move-result p1

    .line 58
    .line 59
    iget-object v0, p0, Lqin;->A:Lxqp;

    .line 60
    .line 61
    .line 62
    invoke-interface {v0}, Lxqp;->isDone()Z

    .line 63
    move-result v0

    .line 64
    .line 65
    if-nez v0, :cond_47

    .line 66
    .line 67
    if-nez p1, :cond_47

    .line 68
    .line 69
    .line 70
    invoke-virtual {p0}, Lqin;->o()V

    .line 71
    return-void

    .line 72
    .line 73
    :cond_47
    iget-object v0, p0, Lqin;->A:Lxqp;

    .line 74
    .line 75
    .line 76
    invoke-interface {v0}, Lxqp;->isDone()Z

    .line 77
    move-result v0

    .line 78
    .line 79
    if-eqz v0, :cond_54

    .line 80
    .line 81
    if-eqz p1, :cond_54

    .line 82
    .line 83
    .line 84
    invoke-virtual {p0}, Lqin;->y()V

    .line 85
    :cond_54
    return-void
.end method

.method public final c(Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;)V
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 3
    .line 4
    if-ne v0, p1, :cond_d

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->isShown()Z

    .line 8
    move-result p1

    .line 9
    .line 10
    if-nez p1, :cond_d

    .line 11
    .line 12
    .line 13
    invoke-direct {p0}, Lqin;->ab()V

    .line 14
    :cond_d
    return-void
.end method

.method public final close()V
    .registers 3

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lqin;->C()V

    .line 4
    .line 5
    iget-object v0, p0, Lqin;->q:Lqsl;

    .line 6
    .line 7
    if-eqz v0, :cond_13

    .line 8
    .line 9
    iget-object v1, p0, Lqin;->r:Lqio;

    .line 10
    .line 11
    check-cast v1, Lqil;

    .line 12
    .line 13
    iget-object v1, v1, Lqil;->n:Lqij;

    .line 14
    .line 15
    .line 16
    invoke-interface {v1, v0}, Lqij;->p(Lqsl;)V

    .line 17
    const/4 v0, 0x0

    .line 18
    .line 19
    iput-object v0, p0, Lqin;->q:Lqsl;

    .line 20
    :cond_13
    return-void
.end method

.method public final d()I
    .registers 2

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 3
    .line 4
    if-eqz v0, :cond_11

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->isEnabled()Z

    .line 8
    move-result v0

    .line 9
    .line 10
    if-eqz v0, :cond_11

    .line 11
    .line 12
    iget-object p0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->getId()I

    .line 16
    move-result p0

    .line 17
    return p0

    .line 18
    :cond_11
    const/4 p0, 0x0

    .line 19
    return p0
.end method

.method public final e()I
    .registers 2

    .line 1
    .line 2
    sget-object v0, Lqae;->a:Lqae;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lqin;->k(Lqae;)Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 6
    move-result-object p0

    .line 7
    .line 8
    if-nez p0, :cond_a

    .line 9
    const/4 p0, 0x0

    .line 10
    return p0

    .line 11
    .line 12
    .line 13
    :cond_a
    invoke-virtual {p0}, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->b()Lqbc;

    .line 14
    move-result-object p0

    .line 15
    .line 16
    iget p0, p0, Lqbc;->c:I

    .line 17
    return p0
.end method

.method public final f()J
    .registers 3

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 3
    .line 4
    if-eqz v0, :cond_f

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->isEnabled()Z

    .line 8
    move-result v0

    .line 9
    .line 10
    if-eqz v0, :cond_f

    .line 11
    .line 12
    iget-object p0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 13
    .line 14
    iget-wide v0, p0, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->f:J

    .line 15
    return-wide v0

    .line 16
    .line 17
    :cond_f
    const-wide/16 v0, 0x0

    .line 18
    return-wide v0
.end method

.method public final g()Lmpy;
    .registers 1

    .line 1
    .line 2
    iget-object p0, p0, Lqin;->r:Lqio;

    .line 3
    .line 4
    .line 5
    invoke-interface {p0}, Lqio;->a()Lmpy;

    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final h(FFLqae;)Lqae;
    .registers 8

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lqin;->M()Z

    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    .line 7
    if-nez v0, :cond_8

    .line 8
    return-object v1

    .line 9
    .line 10
    :cond_8
    sget-object v0, Lqae;->b:Lqae;

    .line 11
    .line 12
    if-eq p3, v0, :cond_ac

    .line 13
    .line 14
    iget v0, p0, Lqin;->b:F

    .line 15
    .line 16
    const/high16 v2, -0x800000    # Float.NEGATIVE_INFINITY

    .line 17
    .line 18
    cmpl-float v0, v0, v2

    .line 19
    .line 20
    if-eqz v0, :cond_a8

    .line 21
    .line 22
    iget v0, p0, Lqin;->c:F

    .line 23
    .line 24
    cmpl-float v0, v0, v2

    .line 25
    .line 26
    if-eqz v0, :cond_a8

    .line 27
    .line 28
    iget-object v0, p0, Lqin;->r:Lqio;

    .line 29
    .line 30
    .line 31
    invoke-interface {v0}, Lqio;->r()Z

    .line 32
    move-result v2

    .line 33
    .line 34
    if-nez v2, :cond_ad

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 38
    move-result-object v2

    .line 39
    .line 40
    iget-boolean v3, p0, Lqin;->t:Z

    .line 41
    .line 42
    if-eqz v3, :cond_32

    .line 43
    .line 44
    if-eqz v2, :cond_a3

    .line 45
    .line 46
    .line 47
    invoke-virtual {v2}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->n()Z

    .line 48
    move-result v2

    .line 49
    .line 50
    if-eqz v2, :cond_a3

    .line 51
    .line 52
    :cond_32
    iget v2, p0, Lqin;->b:F

    .line 53
    sub-float/2addr p1, v2

    .line 54
    .line 55
    iget v2, p0, Lqin;->c:F

    .line 56
    sub-float/2addr p2, v2

    .line 57
    .line 58
    iget-object v2, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 59
    .line 60
    iget-object v2, v2, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->e:Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 61
    .line 62
    if-eqz v2, :cond_49

    .line 63
    .line 64
    .line 65
    invoke-virtual {v2}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->j()Lqcy;

    .line 66
    move-result-object v3

    .line 67
    .line 68
    if-eqz v3, :cond_49

    .line 69
    .line 70
    .line 71
    invoke-virtual {v2}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->j()Lqcy;

    .line 72
    move-result-object v2

    .line 73
    goto :goto_4b

    .line 74
    .line 75
    :cond_49
    sget-object v2, Lqcy;->c:Lqcy;

    .line 76
    .line 77
    :goto_4b
    if-nez v2, :cond_4f

    .line 78
    .line 79
    sget-object v2, Lqcy;->c:Lqcy;

    .line 80
    .line 81
    .line 82
    :cond_4f
    invoke-virtual {v2}, Lqcy;->ordinal()I

    .line 83
    move-result v2

    .line 84
    .line 85
    if-eqz v2, :cond_72

    .line 86
    const/4 v3, 0x1

    .line 87
    .line 88
    if-eq v2, v3, :cond_6d

    .line 89
    const/4 v3, 0x3

    .line 90
    .line 91
    if-eq v2, v3, :cond_68

    .line 92
    const/4 v3, 0x4

    .line 93
    .line 94
    if-eq v2, v3, :cond_63

    .line 95
    .line 96
    check-cast v0, Lqil;

    .line 97
    .line 98
    iget v0, v0, Lqil;->g:I

    .line 99
    goto :goto_76

    .line 100
    .line 101
    :cond_63
    check-cast v0, Lqil;

    .line 102
    .line 103
    iget v0, v0, Lqil;->i:I

    .line 104
    goto :goto_76

    .line 105
    .line 106
    :cond_68
    check-cast v0, Lqil;

    .line 107
    .line 108
    iget v0, v0, Lqil;->h:I

    .line 109
    goto :goto_76

    .line 110
    .line 111
    :cond_6d
    check-cast v0, Lqil;

    .line 112
    .line 113
    iget v0, v0, Lqil;->f:I

    .line 114
    goto :goto_76

    .line 115
    .line 116
    :cond_72
    check-cast v0, Lqil;

    .line 117
    .line 118
    iget v0, v0, Lqil;->e:I

    .line 119
    .line 120
    .line 121
    :goto_76
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    .line 122
    move-result v2

    .line 123
    .line 124
    .line 125
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    .line 126
    move-result v3

    .line 127
    .line 128
    cmpl-float v2, v2, v3

    .line 129
    int-to-float v3, v0

    .line 130
    .line 131
    if-lez v2, :cond_93

    .line 132
    .line 133
    cmpl-float p1, p2, v3

    .line 134
    .line 135
    if-lez p1, :cond_8a

    .line 136
    .line 137
    sget-object p0, Lqae;->d:Lqae;

    .line 138
    return-object p0

    .line 139
    :cond_8a
    neg-int p1, v0

    .line 140
    int-to-float p1, p1

    .line 141
    .line 142
    cmpg-float p1, p2, p1

    .line 143
    .line 144
    if-gez p1, :cond_a3

    .line 145
    .line 146
    sget-object p0, Lqae;->c:Lqae;

    .line 147
    return-object p0

    .line 148
    .line 149
    :cond_93
    cmpl-float p2, p1, v3

    .line 150
    .line 151
    if-lez p2, :cond_9a

    .line 152
    .line 153
    sget-object p0, Lqae;->f:Lqae;

    .line 154
    return-object p0

    .line 155
    :cond_9a
    neg-int p2, v0

    .line 156
    int-to-float p2, p2

    .line 157
    .line 158
    cmpg-float p1, p1, p2

    .line 159
    .line 160
    if-gez p1, :cond_a3

    .line 161
    .line 162
    sget-object p0, Lqae;->e:Lqae;

    .line 163
    return-object p0

    .line 164
    .line 165
    :cond_a3
    iget-boolean p0, p0, Lqin;->p:Z

    .line 166
    .line 167
    if-eqz p0, :cond_a8

    .line 168
    return-object v1

    .line 169
    .line 170
    :cond_a8
    sget-object p0, Lqae;->g:Lqae;

    .line 171
    .line 172
    if-ne p3, p0, :cond_ad

    .line 173
    :cond_ac
    return-object p3

    .line 174
    .line 175
    :cond_ad
    sget-object p0, Lqae;->a:Lqae;

    .line 176
    return-object p0
.end method

.method public final i()Lqae;
    .registers 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lqin;->I()Z

    .line 4
    move-result v0

    .line 5
    .line 6
    if-eqz v0, :cond_b

    .line 7
    .line 8
    iget-object p0, p0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 9
    .line 10
    iget-object p0, p0, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->e:Lqae;

    .line 11
    return-object p0

    .line 12
    :cond_b
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public final j(Lqae;)Lcom/google/android/libraries/inputmethod/metadata/ActionDef;
    .registers 2

    .line 1
    .line 2
    iget-object p0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 3
    .line 4
    if-eqz p0, :cond_b

    .line 5
    .line 6
    if-eqz p1, :cond_b

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, p1}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->g(Lqae;)Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_b
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public final k(Lqae;)Lcom/google/android/libraries/inputmethod/metadata/ActionDef;
    .registers 2

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 4
    move-result-object p0

    .line 5
    .line 6
    if-eqz p0, :cond_b

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, p1}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->g(Lqae;)Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_b
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public final l()Lcom/google/android/libraries/inputmethod/metadata/ActionDef;
    .registers 6

    .line 1
    .line 2
    sget-object v0, Lqae;->a:Lqae;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lqin;->k(Lqae;)Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    if-eqz v0, :cond_2b

    .line 9
    .line 10
    iget-object v1, p0, Lqin;->i:Lqae;

    .line 11
    .line 12
    if-nez v1, :cond_2b

    .line 13
    .line 14
    iget-object v1, p0, Lqin;->r:Lqio;

    .line 15
    .line 16
    iget-object v2, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->b()Lqbc;

    .line 20
    move-result-object v3

    .line 21
    .line 22
    iget v3, v3, Lqbc;->c:I

    .line 23
    .line 24
    if-eqz v2, :cond_2b

    .line 25
    .line 26
    check-cast v1, Lqil;

    .line 27
    .line 28
    iget-object v4, v1, Lqil;->q:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 29
    .line 30
    if-ne v4, v2, :cond_2b

    .line 31
    .line 32
    iget v1, v1, Lqil;->r:I

    .line 33
    .line 34
    if-ne v1, v3, :cond_2b

    .line 35
    .line 36
    sget-object v1, Lqae;->g:Lqae;

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0, v1}, Lqin;->k(Lqae;)Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 40
    move-result-object p0

    .line 41
    .line 42
    if-eqz p0, :cond_2b

    .line 43
    return-object p0

    .line 44
    :cond_2b
    return-object v0
.end method

.method public final m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;
    .registers 2

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 3
    .line 4
    if-eqz v0, :cond_f

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->isEnabled()Z

    .line 8
    move-result v0

    .line 9
    .line 10
    if-eqz v0, :cond_f

    .line 11
    .line 12
    iget-object p0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 13
    .line 14
    iget-object p0, p0, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->e:Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 15
    return-object p0

    .line 16
    :cond_f
    const/4 p0, 0x0

    .line 17
    return-object p0
.end method

.method public final n(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;ZZZJI)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1
    iget-boolean v2, v0, Lqin;->o:Z

    const/4 v10, 0x0

    if-eqz v2, :cond_53

    iget-object v2, v0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    if-ne v2, v1, :cond_53

    iget-object v1, v0, Lqin;->E:Lqie;

    if-eqz v1, :cond_31b

    invoke-virtual {v1}, Lqie;->c()Z

    move-result v1

    if-eqz v1, :cond_31b

    iget-object v1, v0, Lqin;->E:Lqie;

    iget v0, v0, Lqin;->e:F

    iget v2, v1, Lqie;->d:F

    sub-float/2addr v0, v2

    iget-object v2, v1, Lqie;->c:Landroid/animation/AnimatorSet;

    if-eqz v2, :cond_31b

    .line 2
    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_31b

    iget-object v2, v1, Lqie;->c:Landroid/animation/AnimatorSet;

    .line 3
    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->isPaused()Z

    move-result v2

    if-nez v2, :cond_35

    iget-object v2, v1, Lqie;->c:Landroid/animation/AnimatorSet;

    .line 4
    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->pause()V

    :cond_35
    iget v2, v1, Lqie;->e:F

    div-float/2addr v0, v2

    const/high16 v2, 0x3f800000    # 1.0f

    .line 5
    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v1, Lqie;->p:F

    iget-object v2, v1, Lqie;->c:Landroid/animation/AnimatorSet;

    .line 6
    invoke-static {v2}, Lk$$ExternalSyntheticApiModelOutline0;->m(Landroid/animation/AnimatorSet;)J

    move-result-wide v2

    long-to-float v2, v2

    mul-float/2addr v0, v2

    iget-object v1, v1, Lqie;->c:Landroid/animation/AnimatorSet;

    float-to-long v2, v0

    .line 7
    invoke-static {v1, v2, v3}, Lk$$ExternalSyntheticApiModelOutline1;->m(Landroid/animation/AnimatorSet;J)V

    return-void

    .line 8
    :cond_53
    invoke-direct {v0}, Lqin;->U()V

    const/4 v11, 0x0

    iput v11, v0, Lqin;->K:I

    iget-object v12, v0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    iput-object v1, v0, Lqin;->n:Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    const/4 v13, 0x1

    iput-boolean v13, v0, Lqin;->o:Z

    if-eqz v1, :cond_d3

    if-eqz p4, :cond_90

    invoke-static {v1}, Lqin;->N(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;)Z

    move-result v2

    if-eqz v2, :cond_90

    iget-object v2, v0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    if-eqz v2, :cond_90

    iget-boolean v2, v2, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->h:Z

    if-eqz v2, :cond_ab

    iget-object v2, v0, Lqin;->B:Lxqp;

    .line 9
    invoke-interface {v2}, Lxqp;->isDone()Z

    move-result v2

    if-eqz v2, :cond_90

    .line 10
    invoke-virtual {v0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    move-result-object v2

    if-eqz v2, :cond_90

    iget-object v3, v0, Lqin;->s:Lxqt;

    iget-object v4, v0, Lqin;->C:Ljava/lang/Runnable;

    .line 11
    invoke-direct {v0, v2}, Lqin;->S(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;)J

    move-result-wide v5

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 12
    invoke-interface {v3, v4, v5, v6, v2}, Lxqt;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Lxqr;

    move-result-object v2

    iput-object v2, v0, Lqin;->B:Lxqp;

    :cond_90
    move v14, v11

    :goto_91
    if-nez p2, :cond_9f

    iget-boolean v2, v1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->j:Z

    if-nez v2, :cond_9f

    iget-object v2, v1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->f:Lwns;

    .line 13
    invoke-virtual {v2}, Lwns;->size()I

    move-result v2

    if-le v2, v13, :cond_ad

    :cond_9f
    iget-object v2, v1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->e:Lqae;

    sget-object v3, Lqae;->b:Lqae;

    if-eq v2, v3, :cond_ad

    move-wide/from16 v7, p5

    .line 14
    invoke-virtual {v0, v7, v8}, Lqin;->D(J)V

    goto :goto_af

    :cond_ab
    move v14, v13

    goto :goto_91

    :cond_ad
    move-wide/from16 v7, p5

    .line 15
    :goto_af
    invoke-virtual {v0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    move-result-object v2

    .line 16
    invoke-virtual {v0}, Lqin;->f()J

    move-result-wide v3

    const/4 v5, 0x1

    move/from16 v6, p3

    move/from16 v9, p7

    .line 17
    invoke-virtual/range {v0 .. v9}, Lqin;->u(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;JZZJI)V

    iget v2, v1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->m:I

    .line 18
    invoke-direct {v0, v2}, Lqin;->Z(I)V

    invoke-static {v1}, Lqin;->af(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;)Z

    move-result v2

    if-eqz v2, :cond_d4

    .line 19
    invoke-virtual {v0}, Lqin;->z()V

    iget-object v2, v0, Lqin;->D:Lqhx;

    .line 20
    invoke-virtual {v2}, Lqhx;->a()V

    goto :goto_d4

    :cond_d3
    move v14, v11

    .line 21
    :cond_d4
    :goto_d4
    invoke-direct/range {p0 .. p1}, Lqin;->ad(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;)Z

    move-result v2

    if-eqz v2, :cond_e2

    .line 22
    invoke-virtual {v0}, Lqin;->y()V

    iget-object v2, v0, Lqin;->D:Lqhx;

    .line 23
    invoke-virtual {v2}, Lqhx;->a()V

    :cond_e2
    iget-object v2, v0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    if-eqz v2, :cond_2a9

    if-eqz v1, :cond_2a9

    iget-object v2, v1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->e:Lqae;

    sget-object v3, Lqae;->d:Lqae;

    if-ne v2, v3, :cond_2a9

    iget-object v2, v0, Lqin;->r:Lqio;

    move-object v3, v2

    check-cast v3, Lqil;

    iget-boolean v3, v3, Lqil;->m:Z

    if-eqz v3, :cond_2a9

    .line 24
    invoke-interface {v2}, Lqio;->s()Z

    move-result v2

    if-nez v2, :cond_2a9

    .line 25
    invoke-virtual {v0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    move-result-object v2

    if-eqz v2, :cond_2a9

    sget-object v3, Lqae;->c:Lqae;

    .line 26
    invoke-virtual {v2, v3}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->l(Lqae;)Z

    move-result v2

    if-nez v2, :cond_2a9

    iget-object v2, v0, Lqin;->E:Lqie;

    if-nez v2, :cond_116

    .line 27
    new-instance v2, Lqie;

    invoke-direct {v2, v0}, Lqie;-><init>(Lqid;)V

    iput-object v2, v0, Lqin;->E:Lqie;

    .line 28
    :cond_116
    invoke-virtual {v2}, Lqie;->c()Z

    move-result v2

    if-nez v2, :cond_2a6

    iget-object v2, v0, Lqin;->E:Lqie;

    iget v3, v0, Lqin;->e:F

    iput v3, v2, Lqie;->d:F

    iget-object v3, v2, Lqie;->b:Lqid;

    check-cast v3, Lqin;

    iget-object v3, v3, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    if-eqz v3, :cond_2a6

    .line 29
    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v4, v5

    iput v4, v2, Lqie;->e:F

    cmpl-float v4, v4, v10

    if-eqz v4, :cond_2a6

    .line 30
    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f0b05f5

    .line 31
    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const v6, 0x7f0b05fc

    .line 32
    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const/4 v7, 0x0

    if-eqz v5, :cond_29d

    if-eqz v6, :cond_29d

    .line 33
    invoke-static {v6}, Lqie;->b(Landroid/widget/TextView;)Z

    move-result v8

    const/4 v9, 0x3

    const v12, 0x7f020054

    const/4 v15, 0x2

    if-eqz v8, :cond_253

    .line 34
    invoke-static {v4, v12}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v3

    .line 35
    invoke-virtual {v3, v5}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    .line 36
    invoke-virtual {v5}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v4

    iput v4, v2, Lqie;->f:I

    .line 37
    invoke-virtual {v6}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v4

    iput v4, v2, Lqie;->g:I

    .line 38
    invoke-virtual {v5}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v4

    iput-object v4, v2, Lqie;->h:Landroid/graphics/Typeface;

    .line 39
    invoke-virtual {v6}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v4

    iput-object v4, v2, Lqie;->i:Landroid/graphics/Typeface;

    .line 40
    invoke-virtual {v5}, Landroid/widget/TextView;->getTextSize()F

    move-result v4

    .line 41
    invoke-virtual {v5}, Landroid/widget/TextView;->getScaleX()F

    move-result v7

    .line 42
    invoke-virtual {v5}, Landroid/widget/TextView;->getScaleY()F

    move-result v8

    .line 43
    invoke-virtual {v6}, Landroid/widget/TextView;->getTextSize()F

    move-result v12

    move/from16 v16, v10

    .line 44
    invoke-virtual {v6}, Landroid/widget/TextView;->getScaleX()F

    move-result v10

    iput v10, v2, Lqie;->j:F

    .line 45
    invoke-virtual {v6}, Landroid/widget/TextView;->getScaleY()F

    move-result v10

    iput v10, v2, Lqie;->k:F

    mul-float/2addr v7, v4

    div-float/2addr v7, v12

    iput v7, v2, Lqie;->l:F

    mul-float/2addr v8, v4

    div-float/2addr v8, v12

    iput v8, v2, Lqie;->m:F

    .line 46
    invoke-virtual {v5}, Landroid/widget/TextView;->getX()F

    move-result v4

    .line 47
    invoke-virtual {v5}, Landroid/widget/TextView;->getPivotX()F

    move-result v7

    add-float/2addr v4, v7

    .line 48
    invoke-virtual {v6}, Landroid/widget/TextView;->getX()F

    move-result v7

    sub-float/2addr v4, v7

    .line 49
    invoke-virtual {v6}, Landroid/widget/TextView;->getPivotX()F

    move-result v7

    sub-float/2addr v4, v7

    iput v4, v2, Lqie;->n:F

    .line 50
    invoke-virtual {v5}, Landroid/widget/TextView;->getY()F

    move-result v4

    .line 51
    invoke-virtual {v5}, Landroid/widget/TextView;->getPivotY()F

    move-result v5

    add-float/2addr v4, v5

    .line 52
    invoke-virtual {v6}, Landroid/widget/TextView;->getY()F

    move-result v5

    sub-float/2addr v4, v5

    .line 53
    invoke-virtual {v6}, Landroid/widget/TextView;->getPivotY()F

    move-result v5

    sub-float/2addr v4, v5

    iput v4, v2, Lqie;->o:F

    .line 54
    new-instance v7, Landroid/animation/AnimatorSet;

    invoke-direct {v7}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v4, 0x6

    new-array v4, v4, [Landroid/animation/Animator;

    aput-object v3, v4, v11

    iget v3, v2, Lqie;->g:I

    iget v5, v2, Lqie;->f:I

    filled-new-array {v3, v5}, [I

    move-result-object v3

    const-string v5, "textColor"

    .line 55
    invoke-static {v6, v5, v3}, Landroid/animation/ObjectAnimator;->ofArgb(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object v3

    aput-object v3, v4, v13

    iget v3, v2, Lqie;->j:F

    iget v5, v2, Lqie;->l:F

    new-array v8, v15, [F

    aput v3, v8, v11

    aput v5, v8, v13

    const-string v3, "scaleX"

    .line 56
    invoke-static {v6, v3, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    aput-object v3, v4, v15

    iget v3, v2, Lqie;->k:F

    iget v5, v2, Lqie;->m:F

    new-array v8, v15, [F

    aput v3, v8, v11

    aput v5, v8, v13

    const-string v3, "scaleY"

    .line 57
    invoke-static {v6, v3, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    aput-object v3, v4, v9

    iget v3, v2, Lqie;->n:F

    new-array v5, v15, [F

    aput v16, v5, v11

    aput v3, v5, v13

    const-string v3, "translationX"

    .line 58
    invoke-static {v6, v3, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    const/4 v5, 0x4

    aput-object v3, v4, v5

    iget v3, v2, Lqie;->o:F

    new-array v5, v15, [F

    aput v16, v5, v11

    aput v3, v5, v13

    const-string v3, "translationY"

    .line 59
    invoke-static {v6, v3, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    const/4 v5, 0x5

    aput-object v3, v4, v5

    .line 60
    invoke-virtual {v7, v4}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    sget-object v3, Lqie;->a:Lj$/time/Duration;

    .line 61
    invoke-virtual {v3}, Lj$/time/Duration;->toMillis()J

    move-result-wide v3

    invoke-virtual {v7, v3, v4}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    move-result-object v3

    .line 62
    invoke-static {}, La;->au()Landroid/animation/TimeInterpolator;

    move-result-object v4

    .line 63
    invoke-virtual {v3, v4}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v3, Lqib;

    .line 64
    invoke-direct {v3, v2, v6}, Lqib;-><init>(Lqie;Landroid/widget/TextView;)V

    invoke-virtual {v7, v3}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_29d

    :cond_253
    const v8, 0x7f0b0603

    .line 65
    invoke-virtual {v3, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_29d

    .line 66
    invoke-static {v4, v12}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v7

    .line 67
    invoke-virtual {v7, v5}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    const v5, 0x7f020016

    .line 68
    invoke-static {v4, v5}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v5

    .line 69
    invoke-virtual {v5, v6}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    .line 70
    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setVisibility(I)V

    const v6, 0x7f02005f

    .line 72
    invoke-static {v4, v6}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v4

    .line 73
    invoke-virtual {v4, v3}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    .line 74
    new-instance v3, Landroid/animation/AnimatorSet;

    invoke-direct {v3}, Landroid/animation/AnimatorSet;-><init>()V

    new-array v6, v9, [Landroid/animation/Animator;

    aput-object v7, v6, v11

    aput-object v5, v6, v13

    aput-object v4, v6, v15

    .line 75
    invoke-virtual {v3, v6}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    sget-object v4, Lqie;->a:Lj$/time/Duration;

    .line 76
    invoke-virtual {v4}, Lj$/time/Duration;->toMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    move-object v7, v3

    .line 77
    :cond_29d
    :goto_29d
    iput-object v7, v2, Lqie;->c:Landroid/animation/AnimatorSet;

    iget-object v2, v2, Lqie;->c:Landroid/animation/AnimatorSet;

    if-eqz v2, :cond_2a6

    .line 78
    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->start()V

    .line 79
    :cond_2a6
    iput-boolean v13, v0, Lqin;->p:Z

    goto :goto_310

    .line 80
    :cond_2a9
    iget-object v2, v0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    if-eqz v2, :cond_310

    .line 81
    invoke-direct {v0}, Lqin;->ag()Z

    move-result v2

    if-eqz v2, :cond_310

    iget-object v2, v0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    iget-boolean v2, v2, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->h:Z

    if-eqz v2, :cond_2d8

    iget-object v2, v0, Lqin;->M:Lxqp;

    .line 82
    invoke-interface {v2}, Lxqp;->isDone()Z

    move-result v2

    if-eqz v2, :cond_310

    .line 83
    invoke-virtual {v0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    move-result-object v2

    if-eqz v2, :cond_310

    iget-object v3, v0, Lqin;->s:Lxqt;

    iget-object v4, v0, Lqin;->N:Ljava/lang/Runnable;

    .line 84
    invoke-direct {v0, v2}, Lqin;->S(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;)J

    move-result-wide v5

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v3, v4, v5, v6, v2}, Lxqt;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Lxqr;

    move-result-object v2

    iput-object v2, v0, Lqin;->M:Lxqp;

    goto :goto_310

    .line 85
    :cond_2d8
    invoke-virtual {v0}, Lqin;->x()V

    .line 86
    invoke-virtual {v0}, Lqin;->g()Lmpy;

    move-result-object v2

    if-eqz v1, :cond_305

    invoke-static {v1}, Lqin;->L(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;)Z

    move-result v3

    if-nez v3, :cond_2ed

    invoke-static {v12}, Lqin;->L(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;)Z

    move-result v3

    if-eqz v3, :cond_305

    .line 87
    :cond_2ed
    invoke-virtual {v1, v11}, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->c(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->o:Ljava/lang/String;

    .line 88
    invoke-interface {v2, v3, v4}, Lmpy;->c(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 89
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_310

    .line 90
    invoke-interface {v2, v3}, Lmpy;->b(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v2, v3}, Lmpy;->g(Ljava/lang/CharSequence;)V

    goto :goto_310

    .line 91
    :cond_305
    invoke-interface {v2}, Lmpy;->w()Z

    move-result v3

    if-nez v3, :cond_310

    iget-object v3, v0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 92
    invoke-interface {v2, v3}, Lmpy;->l(Landroid/view/View;)V

    :cond_310
    :goto_310
    if-eqz v14, :cond_31b

    .line 93
    iget-object v0, v0, Lqin;->r:Lqio;

    .line 94
    invoke-virtual {v1}, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->b()Lqbc;

    move-result-object v1

    invoke-interface {v0, v1}, Lqio;->l(Lqbc;)V

    :cond_31b
    return-void
.end method

.method public final o()V
    .registers 2

    .line 1
    .line 2
    iget-object p0, p0, Lqin;->A:Lxqp;

    .line 3
    const/4 v0, 0x0

    .line 4
    .line 5
    .line 6
    invoke-interface {p0, v0}, Lxqp;->cancel(Z)Z

    .line 7
    return-void
.end method

.method public final p()V
    .registers 2

    .line 1
    .line 2
    iget-object p0, p0, Lqin;->y:Lxqp;

    .line 3
    const/4 v0, 0x0

    .line 4
    .line 5
    .line 6
    invoke-interface {p0, v0}, Lxqp;->cancel(Z)Z

    .line 7
    return-void
.end method

.method public final q(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;JZJI)V
    .registers 23

    .line 1
    .line 2
    iget-object v2, p1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->e:Lqae;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p1}, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->b()Lqbc;

    .line 6
    move-result-object v3

    .line 7
    .line 8
    iput-object v2, p0, Lqin;->i:Lqae;

    .line 9
    .line 10
    iget v0, v3, Lqbc;->c:I

    .line 11
    .line 12
    iput v0, p0, Lqin;->j:I

    .line 13
    .line 14
    iget v9, p0, Lqin;->K:I

    .line 15
    .line 16
    add-int/lit8 v0, v9, 0x1

    .line 17
    .line 18
    iput v0, p0, Lqin;->K:I

    .line 19
    .line 20
    iget-object v0, p0, Lqin;->r:Lqio;

    .line 21
    .line 22
    iget-boolean v7, p1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->g:Z

    .line 23
    .line 24
    iget-boolean v8, p1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->h:Z

    .line 25
    move-object v1, p0

    .line 26
    .line 27
    move-object/from16 v4, p2

    .line 28
    .line 29
    move-wide/from16 v5, p3

    .line 30
    .line 31
    move/from16 v10, p5

    .line 32
    .line 33
    move-wide/from16 v11, p6

    .line 34
    .line 35
    move/from16 v13, p8

    .line 36
    .line 37
    .line 38
    invoke-interface/range {v0 .. v13}, Lqio;->f(Lqin;Lqae;Lqbc;Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;JZZIZJI)V

    .line 39
    return-void
.end method

.method public final r(JI)V
    .registers 18

    .line 1
    .line 2
    sget-object v2, Lqae;->i:Lqae;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, v2}, Lqin;->k(Lqae;)Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 6
    move-result-object v0

    .line 7
    .line 8
    if-eqz v0, :cond_25

    .line 9
    move-object v1, v0

    .line 10
    .line 11
    iget-object v0, p0, Lqin;->r:Lqio;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v1}, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->b()Lqbc;

    .line 15
    move-result-object v3

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 19
    move-result-object v4

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Lqin;->f()J

    .line 23
    move-result-wide v5

    .line 24
    const/4 v9, 0x0

    .line 25
    const/4 v10, 0x1

    .line 26
    const/4 v7, 0x0

    .line 27
    const/4 v8, 0x0

    .line 28
    move-object v1, p0

    .line 29
    move-wide v11, p1

    .line 30
    .line 31
    move/from16 v13, p3

    .line 32
    .line 33
    .line 34
    invoke-interface/range {v0 .. v13}, Lqio;->f(Lqin;Lqae;Lqbc;Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;JZZIZJI)V

    invoke-static {p0}, Ldev/jason/gboardpatches/extension/longpressquickactions/GboardGlobeDragRuntime;->onPointerFinish(Ljava/lang/Object;)V

    .line 35
    :cond_25
    return-void
.end method

.method public final s(J)V
    .registers 4

    invoke-static {p0}, Ldev/jason/gboardpatches/extension/longpressquickactions/GboardGlobeDragRuntime;->onPointerCancel(Ljava/lang/Object;)V

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->q:Lqsl;

    .line 3
    .line 4
    if-eqz v0, :cond_a

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0, p1, p2}, Lqsl;->a(J)V

    .line 8
    .line 9
    :cond_a
    iget-object p1, p0, Lqin;->r:Lqio;

    .line 10
    .line 11
    .line 12
    invoke-interface {p1}, Lqio;->k()V

    .line 13
    const/4 p1, 0x0

    .line 14
    .line 15
    iput-boolean p1, p0, Lqin;->O:Z

    .line 16
    return-void
.end method

.method public final t(Landroid/view/MotionEvent;I)V
    .registers 13

    .line 1
    .line 2
    .line 3
    invoke-virtual {p0}, Lqin;->M()Z

    .line 4
    move-result v0

    .line 5
    .line 6
    if-eqz v0, :cond_e7

    .line 7
    .line 8
    iget-object v0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 9
    .line 10
    if-eqz v0, :cond_26

    .line 11
    .line 12
    iget-boolean v1, p0, Lqin;->t:Z

    .line 13
    .line 14
    if-nez v1, :cond_12

    .line 15
    .line 16
    iget-boolean v0, v0, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->g:Z

    .line 17
    .line 18
    if-nez v0, :cond_e6

    .line 19
    .line 20
    :cond_12
    iget-object v0, p0, Lqin;->q:Lqsl;

    .line 21
    .line 22
    if-eqz v0, :cond_26

    .line 23
    .line 24
    iget-object v1, v0, Lqsl;->e:Landroid/view/View;

    .line 25
    .line 26
    check-cast v1, Ltkd;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Lqsl;->d()Z

    .line 30
    move-result v0

    .line 31
    .line 32
    if-eqz v0, :cond_26

    .line 33
    .line 34
    .line 35
    invoke-interface {v1}, Ltkd;->h()Z

    .line 36
    move-result v0

    .line 37
    .line 38
    if-eqz v0, :cond_e6

    .line 39
    .line 40
    .line 41
    :cond_26
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getX(I)F

    .line 42
    move-result v0

    .line 43
    .line 44
    .line 45
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getY(I)F

    .line 46
    move-result v1

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 50
    move-result-object v2

    .line 51
    .line 52
    iget-object v3, p0, Lqin;->G:Landroid/graphics/Rect;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    .line 56
    move-result v4

    .line 57
    const/4 v5, 0x1

    .line 58
    .line 59
    .line 60
    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    .line 61
    move-result v4

    .line 62
    .line 63
    .line 64
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    .line 65
    move-result v6

    .line 66
    .line 67
    .line 68
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    .line 69
    move-result v6

    .line 70
    .line 71
    iget v7, p0, Lqin;->b:F

    .line 72
    .line 73
    sub-float v7, v0, v7

    .line 74
    int-to-float v4, v4

    .line 75
    .line 76
    .line 77
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    .line 78
    move-result v7

    .line 79
    div-float/2addr v7, v4

    .line 80
    .line 81
    iget v4, p0, Lqin;->c:F

    .line 82
    .line 83
    sub-float v4, v1, v4

    .line 84
    int-to-float v6, v6

    .line 85
    .line 86
    .line 87
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    .line 88
    move-result v4

    .line 89
    div-float/2addr v4, v6

    .line 90
    .line 91
    iget-object v6, p0, Lqin;->r:Lqio;

    .line 92
    .line 93
    .line 94
    invoke-interface {v6}, Lqio;->r()Z

    .line 95
    move-result v6

    .line 96
    const/4 v8, 0x0

    .line 97
    .line 98
    if-nez v6, :cond_6f

    .line 99
    .line 100
    iget-boolean v6, p0, Lqin;->t:Z

    .line 101
    .line 102
    .line 103
    const v9, 0x3f4ccccd    # 0.8f

    .line 104
    .line 105
    if-eqz v6, :cond_70

    .line 106
    .line 107
    .line 108
    invoke-virtual {v2}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->n()Z

    .line 109
    move-result v6

    .line 110
    .line 111
    if-nez v6, :cond_70

    .line 112
    :cond_6f
    move v9, v8

    .line 113
    .line 114
    :cond_70
    cmpg-float v6, v7, v9

    .line 115
    .line 116
    if-gez v6, :cond_78

    .line 117
    .line 118
    cmpg-float v6, v4, v9

    .line 119
    .line 120
    if-ltz v6, :cond_e2

    .line 121
    .line 122
    :cond_78
    iget v6, v3, Landroid/graphics/Rect;->left:I

    .line 123
    int-to-float v6, v6

    .line 124
    sub-float/2addr v6, v0

    .line 125
    .line 126
    sget-object v9, Lqae;->e:Lqae;

    .line 127
    .line 128
    .line 129
    invoke-direct {p0, v2, v9, v7}, Lqin;->ae(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;Lqae;F)Z

    .line 130
    move-result v9

    .line 131
    .line 132
    if-eqz v9, :cond_92

    .line 133
    .line 134
    cmpl-float v9, v7, v4

    .line 135
    .line 136
    if-lez v9, :cond_92

    .line 137
    .line 138
    cmpl-float v9, v6, v8

    .line 139
    .line 140
    if-lez v9, :cond_92

    .line 141
    .line 142
    .line 143
    invoke-direct {p0, v6}, Lqin;->X(F)V

    .line 144
    .line 145
    iput v5, p0, Lqin;->H:I

    .line 146
    goto :goto_e2

    .line 147
    .line 148
    :cond_92
    iget v5, v3, Landroid/graphics/Rect;->right:I

    .line 149
    int-to-float v5, v5

    .line 150
    sub-float/2addr v0, v5

    .line 151
    .line 152
    sget-object v5, Lqae;->f:Lqae;

    .line 153
    .line 154
    .line 155
    invoke-direct {p0, v2, v5, v7}, Lqin;->ae(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;Lqae;F)Z

    .line 156
    move-result v5

    .line 157
    .line 158
    if-eqz v5, :cond_ad

    .line 159
    .line 160
    cmpl-float v5, v7, v4

    .line 161
    .line 162
    if-lez v5, :cond_ad

    .line 163
    .line 164
    cmpl-float v5, v0, v8

    .line 165
    .line 166
    if-lez v5, :cond_ad

    .line 167
    .line 168
    .line 169
    invoke-direct {p0, v0}, Lqin;->X(F)V

    .line 170
    const/4 v0, 0x3

    .line 171
    .line 172
    iput v0, p0, Lqin;->H:I

    .line 173
    goto :goto_e2

    .line 174
    .line 175
    :cond_ad
    iget v0, v3, Landroid/graphics/Rect;->top:I

    .line 176
    int-to-float v0, v0

    .line 177
    sub-float/2addr v0, v1

    .line 178
    .line 179
    sget-object v5, Lqae;->c:Lqae;

    .line 180
    .line 181
    .line 182
    invoke-direct {p0, v2, v5, v4}, Lqin;->ae(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;Lqae;F)Z

    .line 183
    move-result v5

    .line 184
    .line 185
    if-eqz v5, :cond_c8

    .line 186
    .line 187
    cmpg-float v5, v7, v4

    .line 188
    .line 189
    if-gez v5, :cond_c8

    .line 190
    .line 191
    cmpl-float v5, v0, v8

    .line 192
    .line 193
    if-lez v5, :cond_c8

    .line 194
    .line 195
    .line 196
    invoke-direct {p0, v0}, Lqin;->X(F)V

    .line 197
    const/4 v0, 0x2

    .line 198
    .line 199
    iput v0, p0, Lqin;->H:I

    .line 200
    goto :goto_e2

    .line 201
    .line 202
    :cond_c8
    iget v0, v3, Landroid/graphics/Rect;->bottom:I

    .line 203
    int-to-float v0, v0

    .line 204
    sub-float/2addr v1, v0

    .line 205
    .line 206
    sget-object v0, Lqae;->d:Lqae;

    .line 207
    .line 208
    .line 209
    invoke-direct {p0, v2, v0, v4}, Lqin;->ae(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;Lqae;F)Z

    .line 210
    move-result v0

    .line 211
    .line 212
    if-eqz v0, :cond_e2

    .line 213
    .line 214
    cmpg-float v0, v7, v4

    .line 215
    .line 216
    if-gez v0, :cond_e2

    .line 217
    .line 218
    cmpl-float v0, v1, v8

    .line 219
    .line 220
    if-lez v0, :cond_e2

    .line 221
    .line 222
    .line 223
    invoke-direct {p0, v1}, Lqin;->X(F)V

    .line 224
    const/4 v0, 0x4

    .line 225
    .line 226
    iput v0, p0, Lqin;->H:I

    .line 227
    .line 228
    :cond_e2
    :goto_e2
    iget v0, p0, Lqin;->H:I

    .line 229
    .line 230
    if-nez v0, :cond_e7

    .line 231
    :cond_e6
    return-void

    .line 232
    .line 233
    .line 234
    :cond_e7
    invoke-virtual {p0, p1, p2}, Lqin;->F(Landroid/view/MotionEvent;I)V

    .line 235
    return-void
.end method

.method public final u(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;JZZJI)V
    .registers 19

    .line 1
    .line 2
    if-eqz p1, :cond_38

    .line 3
    .line 4
    iget-boolean v3, p0, Lqin;->t:Z

    .line 5
    .line 6
    iget-object v4, p1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->e:Lqae;

    .line 7
    const/4 v5, 0x0

    .line 8
    .line 9
    if-eqz v3, :cond_d

    .line 10
    .line 11
    sget-object v3, Lqae;->b:Lqae;

    .line 12
    .line 13
    if-ne v4, v3, :cond_12

    .line 14
    .line 15
    :cond_d
    iget-boolean v3, p1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->g:Z

    .line 16
    .line 17
    if-eqz v3, :cond_12

    .line 18
    const/4 v5, 0x1

    .line 19
    .line 20
    :cond_12
    sget-object v3, Lqae;->b:Lqae;

    .line 21
    .line 22
    if-ne v4, v3, :cond_27

    .line 23
    .line 24
    if-eqz v5, :cond_38

    .line 25
    .line 26
    if-eqz p5, :cond_38

    .line 27
    :goto_1a
    move-object v0, p0

    .line 28
    move-object v1, p1

    .line 29
    move-object v2, p2

    .line 30
    move-wide v3, p3

    .line 31
    move v5, p6

    .line 32
    .line 33
    move-wide/from16 v6, p7

    .line 34
    .line 35
    move/from16 v8, p9

    .line 36
    .line 37
    .line 38
    invoke-virtual/range {v0 .. v8}, Lqin;->q(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;JZJI)V

    .line 39
    return-void

    .line 40
    .line 41
    :cond_27
    if-eqz v4, :cond_38

    .line 42
    .line 43
    if-ne v5, p5, :cond_38

    .line 44
    .line 45
    .line 46
    invoke-static {v4}, Lqin;->T(Lqae;)Lqae;

    .line 47
    move-result-object v2

    .line 48
    .line 49
    iget-object v3, p0, Lqin;->i:Lqae;

    .line 50
    .line 51
    .line 52
    invoke-static {v3}, Lqin;->T(Lqae;)Lqae;

    .line 53
    move-result-object v3

    .line 54
    .line 55
    if-eq v2, v3, :cond_38

    .line 56
    goto :goto_1a

    .line 57
    :cond_38
    return-void
.end method

.method public final v(Landroid/view/MotionEvent;)V
    .registers 6

    .line 1
    .line 2
    .line 3
    invoke-static {p1}, Lqin;->P(Landroid/view/MotionEvent;)F

    .line 4
    move-result v0

    .line 5
    .line 6
    .line 7
    invoke-static {p1}, Lqin;->Q(Landroid/view/MotionEvent;)F

    .line 8
    move-result p1

    .line 9
    .line 10
    iget v1, p0, Lqin;->g:F

    .line 11
    .line 12
    cmpl-float v2, v0, v1

    .line 13
    .line 14
    if-nez v2, :cond_15

    .line 15
    .line 16
    iget v2, p0, Lqin;->h:F

    .line 17
    .line 18
    cmpl-float v2, p1, v2

    .line 19
    .line 20
    if-nez v2, :cond_15

    .line 21
    return-void

    .line 22
    .line 23
    :cond_15
    sub-float v1, v0, v1

    .line 24
    .line 25
    iget v2, p0, Lqin;->h:F

    .line 26
    .line 27
    sub-float v2, p1, v2

    .line 28
    .line 29
    iget v3, p0, Lqin;->d:F

    .line 30
    sub-float/2addr v3, v1

    .line 31
    .line 32
    iput v3, p0, Lqin;->d:F

    .line 33
    .line 34
    iget v3, p0, Lqin;->e:F

    .line 35
    sub-float/2addr v3, v2

    .line 36
    .line 37
    iput v3, p0, Lqin;->e:F

    .line 38
    .line 39
    iget v3, p0, Lqin;->b:F

    .line 40
    sub-float/2addr v3, v1

    .line 41
    .line 42
    iput v3, p0, Lqin;->b:F

    .line 43
    .line 44
    iget v1, p0, Lqin;->c:F

    .line 45
    sub-float/2addr v1, v2

    .line 46
    .line 47
    iput v1, p0, Lqin;->c:F

    .line 48
    .line 49
    .line 50
    invoke-virtual {p0}, Lqin;->E()V

    .line 51
    .line 52
    iput v0, p0, Lqin;->g:F

    .line 53
    .line 54
    iput p1, p0, Lqin;->h:F

    .line 55
    return-void
.end method

.method public final w(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;Lqae;)V
    .registers 3

    .line 1
    .line 2
    if-eqz p2, :cond_7

    .line 3
    .line 4
    .line 5
    invoke-virtual {p1, p2}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->g(Lqae;)Lcom/google/android/libraries/inputmethod/metadata/ActionDef;

    .line 6
    move-result-object p1

    .line 7
    goto :goto_8

    .line 8
    :cond_7
    const/4 p1, 0x0

    .line 9
    .line 10
    :goto_8
    if-eqz p1, :cond_26

    .line 11
    .line 12
    iget-boolean p2, p1, Lcom/google/android/libraries/inputmethod/metadata/ActionDef;->l:Z

    .line 13
    .line 14
    if-eqz p2, :cond_26

    .line 15
    .line 16
    .line 17
    invoke-static {p1}, Lqin;->N(Lcom/google/android/libraries/inputmethod/metadata/ActionDef;)Z

    .line 18
    move-result p1

    .line 19
    .line 20
    if-eqz p1, :cond_26

    .line 21
    .line 22
    iget-object p1, p0, Lqin;->r:Lqio;

    .line 23
    .line 24
    iget-object p0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 25
    .line 26
    if-nez p0, :cond_1e

    .line 27
    .line 28
    check-cast p1, Lqil;

    .line 29
    .line 30
    iget-object p0, p1, Lqil;->p:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyboardView;

    .line 31
    .line 32
    .line 33
    :cond_1e
    invoke-static {}, Lpuj;->a()Lpul;

    .line 34
    move-result-object p1

    .line 35
    const/4 p2, 0x1

    .line 36
    .line 37
    .line 38
    invoke-interface {p1, p0, p2}, Lpul;->d(Landroid/view/View;I)V

    .line 39
    :cond_26
    return-void
.end method

.method public final x()V
    .registers 2

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 3
    .line 4
    if-eqz v0, :cond_12

    .line 5
    .line 6
    iget-object v0, v0, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->e:Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 7
    .line 8
    .line 9
    invoke-static {v0}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->r(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;)Z

    .line 10
    move-result v0

    .line 11
    .line 12
    if-eqz v0, :cond_12

    .line 13
    .line 14
    iget-object p0, p0, Lqin;->m:Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;

    .line 15
    const/4 v0, 0x1

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0, v0}, Lcom/google/android/libraries/inputmethod/widgets/SoftKeyView;->setPressed(Z)V

    .line 19
    :cond_12
    return-void
.end method

.method public final y()V
    .registers 6

    invoke-virtual {p0}, Lqin;->e()I

    move-result v0

    const/16 v1, 0x3e

    if-ne v0, v1, :cond_gbrams_not_space

    invoke-static {}, Lcom/bramsgboard/mod/BramsHook;->shouldSuppressSpaceLongPress()Z

    move-result v0

    if-eqz v0, :cond_gbrams_not_space

    return-void

    :cond_gbrams_not_space
    .line 1
    .line 2
    iget-object v0, p0, Lqin;->A:Lxqp;

    .line 3
    .line 4
    .line 5
    invoke-interface {v0}, Lxqp;->isDone()Z

    .line 6
    move-result v0

    .line 7
    .line 8
    if-eqz v0, :cond_26

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 12
    move-result-object v0

    .line 13
    .line 14
    if-eqz v0, :cond_26

    .line 15
    .line 16
    sget-object v1, Lqae;->b:Lqae;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v1}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->l(Lqae;)Z

    .line 20
    move-result v1

    .line 21
    .line 22
    if-eqz v1, :cond_26

    .line 23
    .line 24
    iget-object v1, p0, Lqin;->s:Lxqt;

    .line 25
    .line 26
    iget-object v2, p0, Lqin;->L:Ljava/lang/Runnable;

    .line 27
    .line 28
    .line 29
    invoke-direct {p0, v0}, Lqin;->R(Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;)J

    .line 30
    move-result-wide v3

    .line 31
    .line 32
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 33
    .line 34
    .line 35
    invoke-interface {v1, v2, v3, v4, v0}, Lxqt;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Lxqr;

    .line 36
    move-result-object v0

    .line 37
    .line 38
    iput-object v0, p0, Lqin;->A:Lxqp;

    .line 39
    :cond_26
    return-void
.end method

.method public final z()V
    .registers 6

    .line 1
    .line 2
    iget-object v0, p0, Lqin;->y:Lxqp;

    .line 3
    .line 4
    .line 5
    invoke-interface {v0}, Lxqp;->isDone()Z

    .line 6
    move-result v0

    .line 7
    .line 8
    if-eqz v0, :cond_33

    .line 9
    .line 10
    iget-boolean v0, p0, Lqin;->t:Z

    .line 11
    .line 12
    if-eqz v0, :cond_18

    .line 13
    .line 14
    iget-object v0, p0, Lqin;->r:Lqio;

    .line 15
    .line 16
    .line 17
    invoke-interface {v0}, Lqio;->e()Lj$/time/Duration;

    .line 18
    move-result-object v0

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Lj$/time/Duration;->toMillis()J

    .line 22
    move-result-wide v0

    .line 23
    long-to-int v0, v0

    .line 24
    goto :goto_24

    .line 25
    .line 26
    .line 27
    :cond_18
    invoke-virtual {p0}, Lqin;->m()Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;

    .line 28
    move-result-object v0

    .line 29
    .line 30
    if-eqz v0, :cond_23

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0}, Lcom/google/android/libraries/inputmethod/metadata/SoftKeyDef;->f()I

    .line 34
    move-result v0

    .line 35
    goto :goto_24

    .line 36
    :cond_23
    const/4 v0, -0x1

    .line 37
    .line 38
    :goto_24
    if-ltz v0, :cond_33

    .line 39
    .line 40
    iget-object v1, p0, Lqin;->s:Lxqt;

    .line 41
    .line 42
    iget-object v2, p0, Lqin;->z:Ljava/lang/Runnable;

    .line 43
    int-to-long v3, v0

    .line 44
    .line 45
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 46
    .line 47
    .line 48
    invoke-interface {v1, v2, v3, v4, v0}, Lxqt;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Lxqr;

    .line 49
    move-result-object v0

    .line 50
    .line 51
    iput-object v0, p0, Lqin;->y:Lxqp;

    .line 52
    :cond_33
    return-void
.end method
