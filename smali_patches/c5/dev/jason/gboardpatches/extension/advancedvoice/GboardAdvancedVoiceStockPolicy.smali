.class public final Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceStockPolicy;
.super Ljava/lang/Object;
.source "GboardAdvancedVoiceStockPolicy.java"


# static fields
.field public static final ENABLE_ADVANCED_FEATURES_FLAG:Ljava/lang/String; = "enable_advanced_features_in_consolidated_sd_stack"

.field public static final ENABLE_DICTATION_SPLIT_INSTALL_FLAG:Ljava/lang/String; = "enable_dictation_feature_split_install"

.field public static final ENABLE_NGA_FLAG:Ljava/lang/String; = "enable_nga"

.field public static final ENABLE_SODA_LONGFORM_EXPERIMENT_FLAG:Ljava/lang/String; = "enable_soda_longform_experiment"

.field public static final ENABLE_STICKY_MIC_BACKGROUND_FLAG:Ljava/lang/String; = "enable_sticky_mic_background"

.field public static final HANDLE_FALLBACK_INSIDE_SD_STACK_FLAG:Ljava/lang/String; = "handle_fallback_inside_sd_stack"

.field private static final STOCK_FLAGS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 22
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "enable_nga"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "enable_advanced_features_in_consolidated_sd_stack"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "enable_dictation_feature_split_install"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "enable_sticky_mic_background"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "enable_soda_longform_experiment"

    aput-object v3, v1, v2

    .line 23
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 22
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceStockPolicy;->STOCK_FLAGS:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isTargetFlagName(Ljava/lang/String;)Z
    .registers 2

    .line 41
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceStockPolicy;->STOCK_FLAGS:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static maybeForceStockFlag(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 35
    sget-object v0, Ldev/jason/gboardpatches/extension/advancedvoice/GboardAdvancedVoiceStockPolicy;->STOCK_FLAGS:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    instance-of p0, p1, Ljava/lang/Boolean;

    if-eqz p0, :cond_f

    .line 36
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :cond_f
    return-object p1
.end method
