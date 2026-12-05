.class public final Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;
.super Ljava/lang/Object;
.source "GboardSettingsText.java"


# static fields
.field private static final LANGUAGE_ENGLISH:Ljava/lang/String; = "en"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static extractLocale(Landroid/content/Context;)Ljava/util/Locale;
    .registers 2

    if-nez p0, :cond_7

    .line 109
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    return-object p0

    .line 113
    :cond_7
    :try_start_7
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_12

    .line 114
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    return-object p0

    .line 116
    :cond_12
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_4c

    if-nez p0, :cond_21

    .line 121
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    return-object p0

    .line 124
    :cond_21
    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    if-eqz v0, :cond_42

    .line 125
    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/LocaleList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_42

    .line 126
    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    if-eqz p0, :cond_3d

    return-object p0

    .line 127
    :cond_3d
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    return-object p0

    .line 129
    :cond_42
    iget-object p0, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    if-eqz p0, :cond_47

    return-object p0

    .line 130
    :cond_47
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    return-object p0

    .line 118
    :catchall_4c
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    return-object p0
.end method

.method public static varargs format(Landroid/content/Context;I[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 24
    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->resolveStableText(Landroid/content/Context;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 28
    :cond_7
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->requireContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs formatTemplate(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    if-eqz p2, :cond_1e

    .line 83
    array-length v0, p2

    if-nez v0, :cond_a

    goto :goto_1e

    .line 86
    :cond_a
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 87
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    goto :goto_19

    .line 88
    :cond_15
    invoke-static {p0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p0

    .line 89
    :goto_19
    invoke-static {p0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1e
    :goto_1e
    return-object p1
.end method

.method public static get(Landroid/content/Context;I)Ljava/lang/String;
    .registers 3

    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_header_badge:I

    if-ne p1, v0, :cond_gbrams_t1

    const-string p0, "GBrams"

    return-object p0

    :cond_gbrams_t1
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_activity_title:I

    if-ne p1, v0, :cond_gbrams_t2

    const-string p0, "Ti\u1ec7n \u00edch m\u1edf r\u1ed9ng"

    return-object p0

    :cond_gbrams_t2
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_header_summary:I

    if-ne p1, v0, :cond_gbrams_t3

    const-string p0, "C\u00f4ng c\u1ee5 b\u1ed5 sung cho GBrams: ph\u00edm t\u1eaft nhanh, AI, m\u00e1y t\u00ednh & sao l\u01b0u."

    return-object p0

    :cond_gbrams_t3
    const/4 v0, 0x0

    .line 16
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->resolveStableText(Landroid/content/Context;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    return-object v0

    .line 20
    :cond_a
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->requireContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getInLanguage(ILjava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 46
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->normalizeLanguageTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsTextCatalog;->template(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static languageTag(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    .line 41
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->resolveLanguageTag(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static normalizeLanguageTag(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_18

    .line 134
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/addsymbols/GboardAddSymbolsDataset$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 135
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->isSupportedLanguageTag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    return-object p0

    .line 139
    :cond_f
    invoke-static {p0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p0

    .line 138
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->matchSupportedLocale(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 141
    :cond_18
    const-string p0, "en"

    return-object p0
.end method

.method public static quantity(Landroid/content/Context;II)Ljava/lang/String;
    .registers 4

    .line 32
    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->resolveStableQuantity(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 36
    :cond_7
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->requireContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static requireContext(Landroid/content/Context;)Landroid/content/Context;
    .registers 2

    if-eqz p0, :cond_3

    return-object p0

    .line 146
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Context required for Gboard settings text lookup."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static resolveLanguageTag(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 93
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->extractLocale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v0

    if-eqz p0, :cond_13

    .line 97
    :try_start_6
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettings;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 96
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->readLanguagePreference(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object p0

    .line 98
    invoke-static {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->resolveEffectiveLanguageTag(Ljava/lang/String;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0
    :try_end_12
    .catchall {:try_start_6 .. :try_end_12} :catchall_13

    return-object p0

    .line 104
    :catchall_13
    :cond_13
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->matchSupportedLocale(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static resolveStableQuantity(ILjava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 75
    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsTextCatalog;->quantityTemplate(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 76
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 73
    invoke-static {p1, p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->formatTemplate(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static resolveStableQuantity(Landroid/content/Context;II)Ljava/lang/String;
    .registers 3

    .line 69
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->resolveLanguageTag(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->resolveStableQuantity(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static resolveStableQuantityForTesting(ILjava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 54
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->normalizeLanguageTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->resolveStableQuantity(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs resolveStableText(ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 64
    invoke-static {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsTextCatalog;->template(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 62
    invoke-static {p1, p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->formatTemplate(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs resolveStableText(Landroid/content/Context;I[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 58
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->resolveLanguageTag(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->resolveStableText(ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static varargs resolveStableTextForTesting(ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 50
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->normalizeLanguageTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->resolveStableText(ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
