.class public final Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassLifecycleRuntime;
.super Ljava/lang/Object;
.source "GboardFrostedGlassLifecycleRuntime.java"


# static fields
.field private static final PENDING_AMOLED_WINDOW:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/view/Window;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 8
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassLifecycleRuntime;->PENDING_AMOLED_WINDOW:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static afterConfigureWindow(Landroid/view/Window;ZZ)V
    .registers 4

    .line 16
    invoke-static {}, Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassLifecycleRuntime;->supported()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_d

    .line 18
    :cond_7
    :try_start_7
    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassRuntime;->afterConfigureWindow(Landroid/view/Window;ZZ)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_a

    .line 21
    :catchall_a
    :try_start_a
    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/frostedglass/GboardAmoledBlackRuntime;->afterConfigureWindow(Landroid/view/Window;ZZ)V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_d

    :catchall_d
    :goto_d
    return-void
.end method

.method public static onApplyNavBarEntry(Landroid/view/Window;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 44
    invoke-static {}, Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassLifecycleRuntime;->supported()Z

    move-result v0

    if-nez v0, :cond_7

    return-object p2

    .line 45
    :cond_7
    sget-object v0, Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassLifecycleRuntime;->PENDING_AMOLED_WINDOW:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, p0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 48
    :try_start_c
    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/frostedglass/GboardSeamlessNavBarRuntime;->onApplyNavBarEntry(Landroid/view/Window;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_10

    .line 52
    :catchall_10
    :try_start_10
    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/frostedglass/GboardAmoledBlackRuntime;->onApplyNavBarEntry(Landroid/view/Window;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_15

    return-object p0

    :catchall_15
    return-object p2
.end method

.method public static onApplyNavBarExit(Ljava/lang/Object;)V
    .registers 3

    .line 59
    invoke-static {}, Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassLifecycleRuntime;->supported()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_18

    .line 60
    :cond_7
    sget-object v0, Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassLifecycleRuntime;->PENDING_AMOLED_WINDOW:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/Window;

    .line 61
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 63
    :try_start_12
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/frostedglass/GboardSeamlessNavBarRuntime;->onApplyNavBarExit(Ljava/lang/Object;)V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_15

    .line 66
    :catchall_15
    :try_start_15
    invoke-static {v1}, Ldev/jason/gboardpatches/extension/frostedglass/GboardAmoledBlackRuntime;->onApplyNavBarExit(Landroid/view/Window;)V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_18

    :catchall_18
    :goto_18
    return-void
.end method

.method public static onInputViewStarted(Ljava/lang/Object;)V
    .registers 2

    .line 25
    invoke-static {}, Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassLifecycleRuntime;->supported()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_d

    .line 27
    :cond_7
    :try_start_7
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassRuntime;->onWindowShown(Ljava/lang/Object;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_a

    .line 30
    :catchall_a
    :try_start_a
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/frostedglass/GboardAmoledBlackRuntime;->onWindowShown(Ljava/lang/Object;)V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_d

    :catchall_d
    :goto_d
    return-void
.end method

.method public static onInputWindowHidden(Ljava/lang/Object;)V
    .registers 2

    .line 34
    invoke-static {}, Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassLifecycleRuntime;->supported()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_d

    .line 36
    :cond_7
    :try_start_7
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/frostedglass/GboardFrostedGlassRuntime;->onWindowHidden(Ljava/lang/Object;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_a

    .line 39
    :catchall_a
    :try_start_a
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/frostedglass/GboardAmoledBlackRuntime;->onWindowHidden(Ljava/lang/Object;)V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_d

    :catchall_d
    :goto_d
    return-void
.end method

.method private static supported()Z
    .registers 1

    const/4 v0, 0x0

    return v0
.end method
