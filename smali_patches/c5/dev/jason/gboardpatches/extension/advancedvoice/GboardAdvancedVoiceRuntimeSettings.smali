.class public final Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;
.super Ljava/lang/Object;
.source "GboardAdvancedVoiceRuntimeSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;
    }
.end annotation


# static fields
.field private static final FAILURE_LOG_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final LOG_PREFIX:Ljava/lang/String; = "[gboard-advanced-voice-settings] "

.field private static final SNAPSHOT_LOCK:Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "GboardPatches"

.field private static volatile applicationContext:Landroid/content/Context;

.field private static volatile backendOverrideForTest:Ljava/lang/String;

.field private static volatile cachedSnapshot:Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

.field private static volatile disableVoiceBeepOverrideForTest:Ljava/lang/Boolean;

.field private static volatile enabledOverrideForTest:Ljava/lang/Boolean;

.field private static volatile zhTwPunctuationEnabledOverrideForTest:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->SNAPSHOT_LOCK:Ljava/lang/Object;

    .line 17
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->FAILURE_LOG_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearEnabledOverrideForTest()V
    .registers 2

    const/4 v0, 0x0

    .line 127
    sput-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->enabledOverrideForTest:Ljava/lang/Boolean;

    .line 128
    sput-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->backendOverrideForTest:Ljava/lang/String;

    .line 129
    sput-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->zhTwPunctuationEnabledOverrideForTest:Ljava/lang/Boolean;

    .line 130
    sput-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->disableVoiceBeepOverrideForTest:Ljava/lang/Boolean;

    .line 131
    sput-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->cachedSnapshot:Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    .line 132
    sput-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->applicationContext:Landroid/content/Context;

    .line 133
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->FAILURE_LOG_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method private static defaultSnapshot(Ljava/lang/String;)Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;
    .registers 7

    .line 180
    new-instance v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v1, 0x1

    const-string v2, "advanced"

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;-><init>(ZLjava/lang/String;ZZLjava/lang/String;)V

    return-object v0
.end method

.method public static effectiveMode()Ldev/jason/gboardpatches/extension/advancedvoice/GboardVoiceInputMode;
    .registers 1

    .line 43
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->enabledOverrideForTest:Ljava/lang/Boolean;

    if-eqz v0, :cond_14

    if-eqz v0, :cond_b

    .line 46
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_c

    :cond_b
    const/4 v0, 0x1

    :goto_c
    if-eqz v0, :cond_11

    .line 48
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardVoiceInputMode;->ADVANCED:Ldev/jason/gboardpatches/extension/advancedvoice/GboardVoiceInputMode;

    return-object v0

    :cond_11
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardVoiceInputMode;->STANDARD:Ldev/jason/gboardpatches/extension/advancedvoice/GboardVoiceInputMode;

    return-object v0

    .line 50
    :cond_14
    invoke-static {}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->snapshot()Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    move-result-object v0

    iget-object v0, v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;->effectiveMode:Ldev/jason/gboardpatches/extension/advancedvoice/GboardVoiceInputMode;

    return-object v0
.end method

.method static invalidateCachedSnapshot()V
    .registers 1

    const/4 v0, 0x0

    .line 137
    sput-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->cachedSnapshot:Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    return-void
.end method

.method public static isEnabled()Z
    .registers 1

    .line 31
    :try_start_0
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->enabledOverrideForTest:Ljava/lang/Boolean;

    if-eqz v0, :cond_9

    .line 32
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_9
    invoke-static {}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->snapshot()Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    move-result-object v0

    iget-boolean v0, v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;->enabled:Z
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return v0

    :catchall_10
    const/4 v0, 0x0

    return v0
.end method

.method public static isRamblerEnabled()Z
    .registers 2

    :try_start_0
    invoke-static {}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {}, Ldev/jason/gboardpatches/extension/rambler/GboardRamblerOfficialSelectionRuntime;->shouldEnableAgenticDictation()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    :catchall_e
    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public static isVoiceBeepDisabled()Z
    .registers 1

    .line 67
    :try_start_0
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->disableVoiceBeepOverrideForTest:Ljava/lang/Boolean;

    if-eqz v0, :cond_9

    .line 68
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_9
    invoke-static {}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->snapshot()Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    move-result-object v0

    iget-boolean v0, v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;->disableVoiceBeep:Z
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return v0

    :catchall_10
    const/4 v0, 0x0

    return v0
.end method

.method public static isZhTwPunctuationInterventionEnabled()Z
    .registers 3

    const/4 v0, 0x0

    .line 55
    :try_start_1
    sget-object v1, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->zhTwPunctuationEnabledOverrideForTest:Ljava/lang/Boolean;

    if-eqz v1, :cond_a

    .line 57
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_10

    .line 58
    :cond_a
    invoke-static {}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->snapshot()Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    move-result-object v1

    iget-boolean v1, v1, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;->zhTwPunctuationEnabled:Z

    .line 59
    :goto_10
    invoke-static {}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->isEnabled()Z

    move-result v2
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_19

    if-eqz v2, :cond_19

    if-eqz v1, :cond_19

    const/4 v0, 0x1

    :catchall_19
    :cond_19
    return v0
.end method

.method private static loadSnapshot()Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;
    .registers 3

    .line 165
    invoke-static {}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->resolveContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 170
    :cond_8
    :try_start_8
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettings;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 171
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceSettings;->ensureDefaults(Landroid/content/SharedPreferences;)V

    .line 172
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->snapshotFromPreferences(Landroid/content/SharedPreferences;)Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_8 .. :try_end_13} :catchall_14

    return-object v0

    :catchall_14
    move-exception v0

    .line 174
    const-string v2, "failed to read local settings"

    invoke-static {v2, v0}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v1
.end method

.method private static logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    const-string v0, "[gboard-advanced-voice-settings] "

    .line 221
    sget-object v1, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->FAILURE_LOG_COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v1

    const/4 v2, 0x6

    if-lt v1, v2, :cond_c

    goto :goto_1e

    .line 225
    :cond_c
    :try_start_c
    const-string v1, "GboardPatches"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_1e

    :catchall_1e
    :goto_1e
    return-void
.end method

.method private static reflectedApplicationContext(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Context;
    .registers 6

    const/4 v0, 0x0

    .line 205
    :try_start_1
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    .line 206
    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 207
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 208
    instance-of v1, p1, Landroid/app/Application;

    if-nez v1, :cond_17

    return-object v0

    .line 211
    :cond_17
    check-cast p1, Landroid/content/Context;

    .line 212
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_21

    if-eqz p0, :cond_20

    return-object p0

    :cond_20
    return-object p1

    :catchall_21
    move-exception p1

    .line 215
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed to resolve application context via "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private static resolveContext()Landroid/content/Context;
    .registers 2

    .line 189
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->applicationContext:Landroid/content/Context;

    if-eqz v0, :cond_5

    return-object v0

    .line 193
    :cond_5
    const-string v0, "android.app.ActivityThread"

    const-string v1, "currentApplication"

    invoke-static {v0, v1}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->reflectedApplicationContext(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_17

    .line 196
    const-string v0, "android.app.AppGlobals"

    const-string v1, "getInitialApplication"

    invoke-static {v0, v1}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->reflectedApplicationContext(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    .line 199
    :cond_17
    sput-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->applicationContext:Landroid/content/Context;

    return-object v0
.end method

.method static seedApplicationContext(Landroid/content/Context;)V
    .registers 3

    if-nez p0, :cond_3

    goto :goto_1c

    .line 146
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_a

    if-eqz v0, :cond_a

    move-object p0, v0

    .line 153
    :catchall_a
    :cond_a
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->applicationContext:Landroid/content/Context;

    if-ne v0, p0, :cond_f

    goto :goto_1c

    .line 156
    :cond_f
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->SNAPSHOT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 157
    :try_start_12
    sget-object v1, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->applicationContext:Landroid/content/Context;

    if-eq v1, p0, :cond_1b

    .line 158
    sput-object p0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->applicationContext:Landroid/content/Context;

    const/4 p0, 0x0

    .line 159
    sput-object p0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->cachedSnapshot:Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    .line 161
    :cond_1b
    monitor-exit v0

    :goto_1c
    return-void

    :catchall_1d
    move-exception p0

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_12 .. :try_end_1f} :catchall_1d

    throw p0
.end method

.method public static setBackendOverrideForTest(Ljava/lang/String;)V
    .registers 1

    .line 123
    sput-object p0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->backendOverrideForTest:Ljava/lang/String;

    return-void
.end method

.method public static setDisableVoiceBeepOverrideForTest(Z)V
    .registers 1

    .line 119
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->disableVoiceBeepOverrideForTest:Ljava/lang/Boolean;

    return-void
.end method

.method public static setEnabledOverrideForTest(Z)V
    .registers 1

    .line 111
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->enabledOverrideForTest:Ljava/lang/Boolean;

    return-void
.end method

.method public static setZhTwPunctuationEnabledOverrideForTest(Z)V
    .registers 1

    .line 115
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->zhTwPunctuationEnabledOverrideForTest:Ljava/lang/Boolean;

    return-void
.end method

.method static snapshot()Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;
    .registers 2

    .line 75
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->cachedSnapshot:Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    if-eqz v0, :cond_5

    return-object v0

    .line 79
    :cond_5
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->SNAPSHOT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 80
    :try_start_8
    sget-object v1, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->cachedSnapshot:Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    if-eqz v1, :cond_e

    .line 82
    monitor-exit v0

    return-object v1

    .line 84
    :cond_e
    invoke-static {}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->loadSnapshot()Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    move-result-object v1

    if-nez v1, :cond_1c

    .line 86
    const-string v1, "transient-defaults"

    invoke-static {v1}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->defaultSnapshot(Ljava/lang/String;)Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 88
    :cond_1c
    sput-object v1, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->cachedSnapshot:Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    .line 89
    monitor-exit v0

    return-object v1

    :catchall_20
    move-exception v1

    .line 90
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_8 .. :try_end_22} :catchall_20

    throw v1
.end method

.method static snapshotFromPreferences(Landroid/content/SharedPreferences;)Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;
    .registers 7

    if-nez p0, :cond_9

    .line 95
    const-string p0, "defaults"

    invoke-static {p0}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->defaultSnapshot(Ljava/lang/String;)Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    move-result-object p0

    return-object p0

    .line 98
    :cond_9
    :try_start_9
    new-instance v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    .line 99
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceSettings;->readEnabled(Landroid/content/SharedPreferences;)Z

    move-result v1

    .line 100
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceSettings;->readBackend(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v2

    .line 101
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceSettings;->readZhTwPunctuationEnabled(Landroid/content/SharedPreferences;)Z

    move-result v3

    .line 102
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceSettings;->readDisableVoiceBeep(Landroid/content/SharedPreferences;)Z

    move-result v4

    const-string v5, "local"

    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;-><init>(ZLjava/lang/String;ZZLjava/lang/String;)V
    :try_end_20
    .catchall {:try_start_9 .. :try_end_20} :catchall_21

    return-object v0

    :catchall_21
    move-exception v0

    move-object p0, v0

    .line 105
    const-string v0, "failed to parse settings"

    invoke-static {v0, p0}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 106
    const-string p0, "local-error"

    invoke-static {p0}, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings;->defaultSnapshot(Ljava/lang/String;)Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceRuntimeSettings$Snapshot;

    move-result-object p0

    return-object p0
.end method
