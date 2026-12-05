.class public final Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;
.super Ljava/lang/Object;
.source "GboardSupportCoffeeFeature.java"

# interfaces
.implements Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;


# static fields
.field private static final BOOSTY_URL:Ljava/lang/String; = "https://boosty.to/vortexnode/donate"

.field private static final BTC_ADDRESS:Ljava/lang/String; = "17tzAY6JXuy6KzfZcDmb22DiHsxDKiNpx1"

.field private static final USDT_TON_ADDRESS:Ljava/lang/String; = "UQBy-hdr5yjVBPV8W4cz-stesuYvvHRghALfqltCEyagM-8N"

.field private static final USDT_TRC20_ADDRESS:Ljava/lang/String; = "TL1dvN9DLJMgo1zoKQ682BoUNr2wVYB6rW"


# instance fields
.field private final boostySummary:Ljava/lang/String;

.field private final boostyTitle:Ljava/lang/String;

.field private final btcTitle:Ljava/lang/String;

.field private final copiedFormat:Ljava/lang/String;

.field private final entrySummary:Ljava/lang/String;

.field private final entryTitle:Ljava/lang/String;

.field private final headerBadge:Ljava/lang/String;

.field private final sectionCrypto:Ljava/lang/String;

.field private final sectionDirect:Ljava/lang/String;

.field private final usdtTonTitle:Ljava/lang/String;

.field private final usdtTrc20Title:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$Kgu1q_rJAEyOMVA8kNsH2NF4xHg(Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->lambda$buildScreen$1(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$O9XJkm7RsyVE_n-eNMAYl2rTZlE(Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->lambda$buildScreen$2(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dKKYh3mru0pc2Ab_x3_utuwt6og(Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->lambda$buildScreen$3(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_support_coffee_title:I

    invoke-static {p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->entryTitle:Ljava/lang/String;

    .line 38
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_support_coffee_summary:I

    invoke-static {p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->entrySummary:Ljava/lang/String;

    .line 39
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_header_badge:I

    invoke-static {p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->headerBadge:Ljava/lang/String;

    .line 40
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_support_section_direct:I

    invoke-static {p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->sectionDirect:Ljava/lang/String;

    .line 41
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_support_section_crypto:I

    invoke-static {p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->sectionCrypto:Ljava/lang/String;

    .line 42
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_support_boosty_title:I

    invoke-static {p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->boostyTitle:Ljava/lang/String;

    .line 43
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_support_boosty_summary:I

    invoke-static {p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->boostySummary:Ljava/lang/String;

    .line 44
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_support_usdt_trc20_title:I

    invoke-static {p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->usdtTrc20Title:Ljava/lang/String;

    .line 45
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_support_usdt_ton_title:I

    invoke-static {p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->usdtTonTitle:Ljava/lang/String;

    .line 46
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_support_btc_title:I

    invoke-static {p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->btcTitle:Ljava/lang/String;

    .line 47
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_support_copied_format:I

    invoke-static {p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->copiedFormat:Ljava/lang/String;

    return-void
.end method

.method private copyAddress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_2a

    .line 121
    :cond_3
    :try_start_3
    const-string v0, "clipboard"

    .line 122
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_14

    .line 124
    invoke-static {p2, p3}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 127
    :cond_14
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->copiedFormat:Ljava/lang/String;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 128
    invoke-static {p0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x0

    .line 126
    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 129
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_2a

    :catchall_2a
    :goto_2a
    return-void
.end method

.method static synthetic lambda$buildScreen$0(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V
    .registers 2

    .line 84
    const-string v0, "https://boosty.to/vortexnode/donate"

    invoke-static {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract;->openExternalUrl(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$buildScreen$1(Landroid/content/Context;)V
    .registers 4

    .line 91
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->usdtTrc20Title:Ljava/lang/String;

    const-string v1, "TL1dvN9DLJMgo1zoKQ682BoUNr2wVYB6rW"

    invoke-direct {p0, p1, v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->copyAddress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$buildScreen$2(Landroid/content/Context;)V
    .registers 4

    .line 96
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->usdtTonTitle:Ljava/lang/String;

    const-string v1, "UQBy-hdr5yjVBPV8W4cz-stesuYvvHRghALfqltCEyagM-8N"

    invoke-direct {p0, p1, v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->copyAddress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$buildScreen$3(Landroid/content/Context;)V
    .registers 4

    .line 101
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->btcTitle:Ljava/lang/String;

    const-string v1, "17tzAY6JXuy6KzfZcDmb22DiHsxDKiNpx1"

    invoke-direct {p0, p1, v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->copyAddress(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public buildScreen(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;
    .registers 16

    if-nez p1, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    .line 78
    :cond_4
    invoke-interface {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 79
    :goto_8
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;

    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->boostyTitle:Ljava/lang/String;

    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->boostySummary:Ljava/lang/String;

    new-instance v4, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature$$ExternalSyntheticLambda0;

    invoke-direct {v4, p1}, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature$$ExternalSyntheticLambda0;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V

    const/4 p1, 0x1

    invoke-direct {v1, v2, v3, p1, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;ZLjava/lang/Runnable;)V

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x3

    .line 86
    new-array v2, v2, [Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;

    new-instance v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;

    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->usdtTrc20Title:Ljava/lang/String;

    new-instance v5, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature$$ExternalSyntheticLambda1;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;Landroid/content/Context;)V

    const-string v6, "TL1dvN9DLJMgo1zoKQ682BoUNr2wVYB6rW"

    invoke-direct {v3, v4, v6, p1, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;ZLjava/lang/Runnable;)V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-instance v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;

    iget-object v5, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->usdtTonTitle:Ljava/lang/String;

    new-instance v6, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature$$ExternalSyntheticLambda2;

    invoke-direct {v6, p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature$$ExternalSyntheticLambda2;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;Landroid/content/Context;)V

    const-string v7, "UQBy-hdr5yjVBPV8W4cz-stesuYvvHRghALfqltCEyagM-8N"

    invoke-direct {v3, v5, v7, p1, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;ZLjava/lang/Runnable;)V

    aput-object v3, v2, p1

    new-instance v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;

    iget-object v5, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->btcTitle:Ljava/lang/String;

    new-instance v6, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature$$ExternalSyntheticLambda3;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;Landroid/content/Context;)V

    const-string v0, "17tzAY6JXuy6KzfZcDmb22DiHsxDKiNpx1"

    invoke-direct {v3, v5, v0, p1, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;ZLjava/lang/Runnable;)V

    const/4 v0, 0x2

    aput-object v3, v2, v0

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 103
    new-instance v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;

    iget-object v6, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->entryTitle:Ljava/lang/String;

    iget-object v7, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->headerBadge:Ljava/lang/String;

    iget-object v9, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->entrySummary:Ljava/lang/String;

    .line 108
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v10

    new-array v0, v0, [Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    new-instance v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    iget-object v8, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->sectionDirect:Ljava/lang/String;

    invoke-direct {v3, v8, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;-><init>(Ljava/lang/String;Ljava/util/List;)V

    aput-object v3, v0, v4

    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->sectionCrypto:Ljava/lang/String;

    invoke-direct {v1, p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;-><init>(Ljava/lang/String;Ljava/util/List;)V

    aput-object v1, v0, p1

    .line 109
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .line 112
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RefreshPolicy;->none()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RefreshPolicy;

    move-result-object v12

    sget-object v13, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PanelStyle;->FLAT:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PanelStyle;

    move-object v8, v6

    invoke-direct/range {v5 .. v13}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RefreshPolicy;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PanelStyle;)V

    return-object v5
.end method

.method public getEntryIcon()I
    .registers 1

    const/16 p0, 0x14

    return p0
.end method

.method public getEntrySummary()Ljava/lang/String;
    .registers 1

    .line 57
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->entrySummary:Ljava/lang/String;

    return-object p0
.end method

.method public getEntryTitle()Ljava/lang/String;
    .registers 1

    .line 52
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;->entryTitle:Ljava/lang/String;

    return-object p0
.end method

.method public getEntryTone()Ljava/lang/String;
    .registers 1

    .line 67
    const-string p0, "pink"

    return-object p0
.end method

.method public isAvailable(Landroid/content/Context;)Z
    .registers 2

    const/4 p0, 0x0

    return p0
.end method
