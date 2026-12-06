.class public final Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;
.super Landroid/app/Activity;
.source "GboardPatchesSettingsActivity.java"

# interfaces
.implements Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Host;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SearchResultsList;,
        Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;,
        Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingTextDocumentWrite;,
        Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingBinaryDocumentWrite;,
        Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$AspectFitImageView;,
        Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SegmentShapeDrawable;
    }
.end annotation


# static fields
.field private static final ABOUT_ADAPTER_URL:Ljava/lang/String; = "https://github.com/vortexnode"

.field private static final ABOUT_AUTHOR_URL:Ljava/lang/String; = "https://github.com/jasonwu1994"

.field private static final ABOUT_PATCH_REPOSITORY_URL:Ljava/lang/String; = "https://github.com/vortexnode/GboardSamsung"

.field private static final DISABLED_CONTENT_ALPHA:F = 0.38f

.field private static final DOCUMENT_PICKER_FAILED:Ljava/lang/String; = "Unable to open file picker."

.field private static final DOCUMENT_READ_FAILED:Ljava/lang/String; = "Failed to import file."

.field private static final DOCUMENT_TYPE_FALLBACK:Ljava/lang/String; = "text/plain"

.field private static final DOCUMENT_WRITE_FAILED:Ljava/lang/String; = "Failed to export file."

.field private static final ENTER_PREF_HEADER_EXTRA:Ljava/lang/String; = "ENTER_PREF_HEADER"

.field public static final EXTRA_NAVIGATION_PATH:Ljava/lang/String; = "dev.jason.gboardpatches.extension.extra.PATCHES_NAVIGATION_PATH"

.field private static final GBOARD_PACKAGE_JASON_DEV:Ljava/lang/String; = "com.google.android.inputmethod.latin.jason.dev"

.field private static final GBOARD_PACKAGE_REVERSED_DEV:Ljava/lang/String; = "dev.jason.com.google.android.inputmethod.latin"

.field private static final GBOARD_PACKAGE_SAMSUNG_DEFAULT:Ljava/lang/String; = "gboardsamsung.com.google.android.inputmethod.latin"

.field private static final GBOARD_PACKAGE_STABLE:Ljava/lang/String; = "com.google.android.inputmethod.latin"

.field private static final GBOARD_SETTINGS_ACTIVITY_CLASS:Ljava/lang/String; = "com.google.android.apps.inputmethod.latin.preference.SettingsActivity"

.field private static final LARGE_TITLE_LONG_SP:F = 28.0f

.field private static final LARGE_TITLE_LONG_THRESHOLD:I = 0x6

.field private static final LARGE_TITLE_SP:F = 36.0f

.field private static final LIVE_TRANSCRIBE_PACKAGE_NAME:Ljava/lang/String; = "com.google.audio.hearing.visualization.accessibility.scribe"

.field private static final LIVE_TRANSCRIBE_PLAY_STORE_URL:Ljava/lang/String; = "https://play.google.com/store/apps/details?id=com.google.audio.hearing.visualization.accessibility.scribe"

.field private static final NO_SCROLL_POSITION_REQUESTED:I = -0x1

.field private static final OFFLINE_SPEECH_LANGUAGE_QUERY_TIMEOUT_MS:J = 0x2710L

.field private static final PLAY_STORE_PACKAGE_NAME:Ljava/lang/String; = "com.android.vending"

.field private static final PRESSED_ACCENT_FRACTION:F = 0.09f

.field private static final REQUEST_CREATE_BINARY_DOCUMENT:I = 0x4748

.field private static final REQUEST_CREATE_TEXT_DOCUMENT:I = 0x4742

.field private static final REQUEST_OPEN_BINARY_DOCUMENT:I = 0x4749

.field private static final REQUEST_OPEN_DOCUMENT_TREE:I = 0x4746

.field private static final REQUEST_OPEN_TEXT_DOCUMENT:I = 0x4743

.field private static final REQUEST_RUNTIME_PERMISSION:I = 0x4747

.field private static final RESTART_CRASH_RECOVERY_RESTORE_DELAY_MS:J = 0x7d0L

.field private static final RESTART_DELAY_MS:J = 0x1f4L

.field private static final RESTART_ICON_ROTATION_DURATION_MS:J = 0x2bcL

.field private static final RIPPLE_ACCENT_ALPHA:F = 0.05f

.field private static final ROW_SUMMARY_SP:F = 13.5f

.field private static final ROW_TITLE_SP:F = 16.0f

.field private static final SEARCH_HIGHLIGHT_ALPHA:I = 0x55

.field private static final SEARCH_HIGHLIGHT_DELAY_MS:J = 0x15eL

.field private static final SEARCH_HIGHLIGHT_FADE_MS:J = 0x578L

.field private static final SEARCH_HIGHLIGHT_TOP_MARGIN_DP:I = 0x60

.field private static final SEARCH_MORPH_DURATION_MS:J = 0x140L

.field private static final SEARCH_MORPH_FADE:F = 0.25f

.field private static final SEARCH_PILL_GAP_DP:I = 0x4

.field private static final SEARCH_PILL_HEIGHT_DP:I = 0x2c

.field private static final SEGMENT_GAP_DP:I = 0x2

.field private static final SEGMENT_INNER_RADIUS_DP:I = 0x6

.field private static final SEGMENT_OUTER_RADIUS_DP:I = 0x18

.field private static final SEGMENT_PRESS_ANIMATION_MS:J = 0xc8L

.field private static final SPEECH_SERVICES_PACKAGE_NAME:Ljava/lang/String; = "com.google.android.tts"

.field private static final SPEECH_SERVICES_PLAY_STORE_URL:Ljava/lang/String; = "https://play.google.com/store/apps/details?id=com.google.android.tts"

.field private static final SPEECH_SERVICES_RECOGNITION_SERVICE_CLASS_NAME:Ljava/lang/String; = "com.google.android.apps.speech.tts.googletts.service.GoogleTTSRecognitionService"

.field private static final SUPPORTED_DEVELOPER_OPTIONS_TARGET_VERSION:Ljava/lang/String; = "18.5.4.993608717-release-arm64-v8a"

.field private static final TAG:Ljava/lang/String; = "GboardPatches"

.field private static final TOOLBAR_HEIGHT_DP:I = 0x38

.field private static final TOOLBAR_SCROLLED_ACCENT_FRACTION:F = 0.06f

.field private static final TOOLBAR_SCROLLED_THRESHOLD_DP:I = 0x18

.field private static final TOOLBAR_SCROLL_TRANSITION_MS:J = 0xc8L

.field private static final TOOLBAR_TITLE_PATCHES:Ljava/lang/String; = "Patches"


# instance fields
.field private backInvokedCallback:Ljava/lang/Object;

.field private final backgroundStateExecutor:Ljava/util/concurrent/ExecutorService;

.field private final boundedDocumentExecutor:Ljava/util/concurrent/ExecutorService;

.field private contentColumn:Landroid/widget/LinearLayout;

.field private contentScrollView:Landroid/widget/ScrollView;

.field private final deferredRenderRunnable:Ljava/lang/Runnable;

.field private featureLifecycleEnabled:Z

.field private features:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;",
            ">;"
        }
    .end annotation
.end field

.field private featuresInitialized:Z

.field private headerCardView:Landroid/view/View;

.field private headerSummaryView:Landroid/widget/TextView;

.field private headerTitleView:Landroid/widget/TextView;

.field private initialFeatureFromIntentHandled:Z

.field private keyboardPreviewController:Ldev/jason/gboardpatches/extension/settings/keyboardpreview/GboardKeyboardPreviewController;

.field private lifecycleVisibleFeature:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;

.field private offlineSpeechLanguageQueryGeneration:I

.field private offlineSpeechLanguageQueryTimeoutRunnable:Ljava/lang/Runnable;

.field private volatile offlineSpeechLanguages:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

.field private offlineSpeechRecognizer:Landroid/speech/SpeechRecognizer;

.field private palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

.field private panelContainer:Landroid/widget/LinearLayout;

.field private pendingBinaryDocumentLimit:I

.field private pendingBinaryDocumentReader:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;

.field private pendingBinaryDocumentWrite:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingBinaryDocumentWrite;

.field private pendingDocumentTreeConsumer:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;

.field private pendingPermissionConsumer:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;

.field private pendingSearchHighlightTitle:Ljava/lang/String;

.field private pendingTextDocumentReader:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;

.field private pendingTextDocumentWrite:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingTextDocumentWrite;

.field private requestedScrollYOnNextScreenApply:I

.field private restartBadgeView:Landroid/widget/TextView;

.field private restartButton:Landroid/view/View;

.field private restartButtonAnimator:Landroid/animation/ObjectAnimator;

.field private restartPendingCount:I

.field private final restartPendingListener:Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges$Listener;

.field private screenActionContainer:Landroid/widget/LinearLayout;

.field private final screenBuildExecutor:Ljava/util/concurrent/ExecutorService;

.field private final screenBuildLock:Ljava/lang/Object;

.field private final screenRefreshHandler:Landroid/os/Handler;

.field private final screenRefreshRunnable:Ljava/lang/Runnable;

.field private final scrollState:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;

.field private searchClearButton:Landroid/widget/ImageView;

.field private searchFeature:Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

.field private searchField:Landroid/widget/EditText;

.field private searchHighlightTarget:Landroid/view/View;

.field private searchMorphAnimator:Landroid/animation/ValueAnimator;

.field private searchMorphOpen:Z

.field private searchMorphProgress:F

.field private searchPill:Landroid/widget/LinearLayout;

.field private final searchResults:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SearchResultsList;

.field private searchToggleButton:Landroid/widget/ImageView;

.field private final settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator<",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Intent;",
            ">;"
        }
    .end annotation
.end field

.field private toolbarActionsView:Landroid/widget/LinearLayout;

.field private toolbarColorAnimator:Landroid/animation/ValueAnimator;

.field private toolbarLeadingRow:Landroid/widget/LinearLayout;

.field private toolbarScrolledState:Z

.field private toolbarSearchArea:Landroid/widget/FrameLayout;

.field private toolbarTitleForced:Z

.field private toolbarTitleShown:Z

.field private toolbarTitleView:Landroid/widget/TextView;

.field private toolbarView:Landroid/widget/LinearLayout;


# direct methods
.method public static synthetic $r8$lambda$0-bVELHJ4LO7dQzDbrBZV17a1CY(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$createSelectorRow$91(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$0rcYA-gB63_a2LLECfxvU-y4Kmo(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToolbarAction;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildToolbarActionButton$76(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToolbarAction;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$0v5JDEQD-E3suIoL5vZEo8hWtfQ(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/app/AlertDialog;[Ljava/lang/String;[Z[Ljava/lang/Runnable;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Landroid/content/DialogInterface;)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showMultiChoiceDialog$17(Landroid/app/AlertDialog;[Ljava/lang/String;[Z[Ljava/lang/Runnable;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$1TAYiUihnS996X7WuL9DQtWvy0I(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/FrameLayout;ZIIII)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$updatePreviewVideoContainerHeight$50(Landroid/widget/FrameLayout;ZIIII)V

    return-void
.end method

.method public static synthetic $r8$lambda$2eN_3WuMgHnADLSqm4rBk_KoCZY(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$onCreate$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$4euQ58ToKtSGbIqPmN3MXiAreFo(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/view/View;)Z
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildRestartButton$59(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$5Ko20X9TsVDlW3KZUAjyXWKekhw(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildRootScreen$79()V

    return-void
.end method

.method public static synthetic $r8$lambda$5cyPNIMGLxdmgWyME3x_cm3tTaw(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onKeyboardPreviewDismissed()V

    return-void
.end method

.method public static synthetic $r8$lambda$5wTGTQttCketM4AJ2tXk12XOsxE(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildToolbar$54()V

    return-void
.end method

.method public static synthetic $r8$lambda$6a-IFY_AjZQDN9lWNbK3UmzkJuw(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->renderCurrentScreenSafely()V

    return-void
.end method

.method public static synthetic $r8$lambda$7JYrqOr5DP19LOSsgIV8EgaP3b4(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showPreviewSheet$30(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7QPuauvPL8IkdydP60WDGb7go94(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;Landroid/widget/FrameLayout;Landroid/media/MediaPlayer;II)Z
    .registers 6

    invoke-direct/range {p0 .. p5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildPreviewVideoView$49(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;Landroid/widget/FrameLayout;Landroid/media/MediaPlayer;II)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$8tVXJTj7UWv3RsEM5FkOKKp4mKc(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/DialogInterface;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showPositiveIntegerDialog$21(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$AUZ3lfAPytqim5q0ypox7SREGuI(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/FrameLayout;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildPreviewVideoView$48(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method public static synthetic $r8$lambda$AiErBVzIicm5EoW0R14Rlpu1HWs(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;[ILjava/lang/Runnable;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showFullScreenViewer$38([ILjava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FL3idJZmBXx8vkOmG9yI_kGHj2I(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildSearchToggleButton$56(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FUvHXsUDYAQ_L_EegMNFl_CSPrg(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildPreviewButton$96(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GF7ebYW6sX4jy6ko5jrwClD5vaM(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$openAllFilesAccessSettings$43(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GzzMLrsMjZKdrYKFAeWlIbXaSwU(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/app/Dialog;Landroid/content/DialogInterface;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showFullScreenViewer$35(Landroid/app/Dialog;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$H1fnRhgB7KTWj4hHEEO0GOHN310(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/app/AlertDialog;Landroid/widget/SeekBar;IILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/content/DialogInterface;)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showSliderDialog$24(Landroid/app/AlertDialog;Landroid/widget/SeekBar;IILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HHr5cDRl4eW1LxYCSl5t97zTma0(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;I)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$new$0(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$IB05mYBlbJVoO2nKv6Vg16CF8hg(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;Landroid/widget/Switch;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$createSplitNavigationRow$90(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;Landroid/widget/Switch;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IBA2iyw4PoctTJelWs-iTrdNQnY(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$restoreNavigationPathFromIntent$77(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IeBZgaQjh7zg9MQAHUTep4qKr8E(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$TextValueConsumer;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showTextInputDialog$26(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$TextValueConsumer;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IvZRQNwi1PecK0_3EgLqZDvThUo(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$scheduleRestartCrashRecoveryGuardRestore$61(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KikdY9QBkmtnezB-eomaB89BgII(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->initializeFeaturesAndRenderSafely()V

    return-void
.end method

.method public static synthetic $r8$lambda$Km5mMBJM1pzvoxLnhZujt0jkV7U(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/DialogInterface;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showConfirmDialog$98(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$N3l3crCN7P2H5V7CzFH0X4ezamg(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Ljava/util/List;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showMultiChoiceDialog$15(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NG4qSb2s0XZ74vHVzSRjRhEsHGQ(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showPreviewSheet$32(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NrVc-xexcbUAhLSZPsQyxkqt-iE(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/DialogInterface;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showUnsupportedDeveloperOptionsPackageDialog$7(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OxzjOQlBewepk8g1nOQjAusx_NY(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$requestGboardRestart$62(Landroid/content/Context;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PfKNV3SfSUrIfHdawif8pmKTPkk(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$reportBinaryDocumentReadFailure$52()V

    return-void
.end method

.method public static synthetic $r8$lambda$Q8mxdZ66WdzoZP1tbDNhoeI41HM(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/animation/ValueAnimator;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$updateToolbarChrome$68(Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QM2n4lJbcUf4zlei48VxNhPvvWk(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$registerBackCallback$70(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$SRmcvC8SqzqJdvkkLZGNkVd1Ml4(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$createCommandRow$92(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SlXtrJ0QgaAgNywGhe8v6Nb5_SM(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/app/AlertDialog;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$TextValueConsumer;Landroid/widget/EditText;Landroid/content/DialogInterface;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showTextInputDialog$27(Landroid/app/AlertDialog;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$TextValueConsumer;Landroid/widget/EditText;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$U0BvfBzAyN9XOOkfHThItcpkQgw(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildRootScreen$81()V

    return-void
.end method

.method public static synthetic $r8$lambda$UI-q7OnLEscUGFhRm0b9P1Ns_us(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)Ljava/util/List;
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->targetSettingsPackages()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$UtS0HwS6nVRlP29MSpFVdHByqV0(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;I)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$enqueueScreenBuild$72(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$V6w9-Nq90JWQbXhzgWS6nYgTqHw(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;ILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildAndApplyCurrentScreen$74(ILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VPoNdshkF6vKiDGroRVv6PeEAZ0(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;ILjava/lang/IllegalStateException;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildAndApplyCurrentScreen$73(ILjava/lang/IllegalStateException;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VwDBilvCjmr0BA74_1zBB9iAoCE(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;Landroid/widget/CompoundButton;Z)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$createToggleRow$86(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$WZyeqNPsinSHHSDRBGCVNHObWlM(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showSearchKeyboard$67()V

    return-void
.end method

.method public static synthetic $r8$lambda$XPtr508VyI5wdaT0tByZvSF6F4Q(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showFullScreenViewer$40(Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YJWrRrzCpyyn3WvyXbKkpjXw2IU(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;ILandroid/widget/SeekBar;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showSliderDialog$23(ILandroid/widget/SeekBar;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YL0h2dxO8UU_w3FeIUdJVXEr81w(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$installWindowInsetsHandling$71(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$YL63A8rsNGoMuryCwwZxRS2w1o4(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;I)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$queryOfflineSpeechLanguages$69(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$YW8yV62qQuZRIcbQ2IbgL_JLipQ(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;[Ljava/lang/Runnable;Landroid/content/DialogInterface;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showChoiceDialog$11([Ljava/lang/Runnable;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ye09K8aE5q0xehxOtUaJmlUZrtE(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$openBatteryOptimizationSettings$44(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Zdeo_laiptjkj17TrpIave3_tR0(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;[Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;Landroid/app/Dialog;Landroid/view/View;)V
    .registers 8

    invoke-direct/range {p0 .. p7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showChoiceDialog$10([Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Zi0KqTYuy2amnIk7I2N4iugkd_w(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/app/AlertDialog;Landroid/widget/EditText;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/content/DialogInterface;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showPositiveIntegerDialog$20(Landroid/app/AlertDialog;Landroid/widget/EditText;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$axK80tnXUlNE_Fivt7Avp2N50sY(Landroid/widget/Switch;)V
    .registers 1

    invoke-virtual {p0}, Landroid/widget/Switch;->toggle()V

    return-void
.end method

.method public static synthetic $r8$lambda$cZHCDF8G6fIAg8OLh9tN5sSRGEM(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$requestRuntimePermission$42(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dRd-M4feakCuDTyp5UAiiR_lUIs(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$openSearchResult$64(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V

    return-void
.end method

.method public static synthetic $r8$lambda$eYDxuzfeGoD3-3gbz3DxNKmAP34(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;[Ljava/lang/Runnable;Landroid/content/DialogInterface;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showMultiChoiceDialog$18([Ljava/lang/Runnable;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$f-n7wr5DJo60B7Q-51ag2vuXLyA(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/util/List;Landroid/widget/FrameLayout;[ILjava/util/List;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/TextView;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V
    .registers 11

    invoke-direct/range {p0 .. p10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showFullScreenViewer$37(Ljava/util/List;Landroid/widget/FrameLayout;[ILjava/util/List;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/TextView;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V

    return-void
.end method

.method public static synthetic $r8$lambda$f_Y1PXJ6TKxSDLyhzbUYPoGffFc(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildRootScreen$80()V

    return-void
.end method

.method public static synthetic $r8$lambda$gnLhMxmDQyRI0EpkvnhkJ49yf4g(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildPreviewButton$95(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gySbVeHbzQY3-2Wb02oucSBj1EU(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showConfirmDialog$97(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$hUv5uD6UFAWZacjQB0sBjAlwGis(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildRestartButton$60(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iSMuQYnygRVJ6EDJSq5WS9aRUR8(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/DialogInterface;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showTextInputDialog$28(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iXEhLL9ozRSg-WOm8vbtOGmcz6I(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/app/Dialog;Landroid/content/DialogInterface;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildBottomSheetDialog$12(Landroid/app/Dialog;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$k4khE5DBBHvXegg3gcs_7q9LVME(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Landroid/widget/Switch;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildMasterSwitchCard$75(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Landroid/widget/Switch;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kA8KHS0WkHLG207nCvnJ7xKiae4(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/view/View;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DangerRow;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$createDangerRow$93(Landroid/view/View;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DangerRow;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$l077TaGoJ03Noki8tcqmUp4siW8(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;I)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$scrollContentToPositionAfterLayout$78(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$lwjH_w4b7K1sQjTz59yfv5h5u4U(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/view/View;IIII)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildContentView$53(Landroid/view/View;IIII)V

    return-void
.end method

.method public static synthetic $r8$lambda$lwwj91NCSuKmeTOL81V_SWD6UbE(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;I)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$new$1(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ly9T5fTsuhxnL9IvynxGC3rxchk(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showMessage$45(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mPqHJ--URiCTmBD-trmnZlBuqXY(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;[ILjava/util/List;Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showFullScreenViewer$39([ILjava/util/List;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mqN-HH2OL80_Vd9AceGBuj3NUsY(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showPreviewSheet$31(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nbNQexSapNhC8S6nWIeWTuZ4t3A(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildSearchPill$58(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qXW5cPdwXVpIsk9Kk5rJjeEDvUE(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/DialogInterface;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showSliderDialog$25(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qczIlZdDHIAk5xjGOvscKbkK4qI(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildSearchPill$57(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$qnY36G3fzfk5mWB-bdvJ1Gh8xzQ(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildPreviewMediaCard$46(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qtALC_rha8Q999A0YoIix2-jVjM(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/EditText;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showPositiveIntegerDialog$19(Landroid/widget/EditText;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r8y39Ym9rzh7zS7_g8Yx2vbhNVY(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/VideoView;Landroid/widget/FrameLayout;ZLandroid/media/MediaPlayer;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildPreviewVideoView$47(Landroid/widget/VideoView;Landroid/widget/FrameLayout;ZLandroid/media/MediaPlayer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rLV0GhBFI0zHBDIjXZkdzwitVzM(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/animation/ValueAnimator;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$setSearchOpen$65(Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rr-jSrxq15hD442r-3vmTN-O6N0(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/util/List;Landroid/content/DialogInterface;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showPreviewSheet$34(Ljava/util/List;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$s2k_0NxaIcRJipXwZcKAUG1Fv9A(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;ILandroid/net/Uri;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$handleOpenBinaryDocumentResult$51(ILandroid/net/Uri;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sOMl4z775dx3uEJl2uOKj2E0Jeg(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleAction;ZLjava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$runToggleInBackground$94(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleAction;ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sQwNUAtxDo6ig0zMDbpVJ5E7DLY(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;[Ljava/lang/String;[Z[Ljava/lang/Runnable;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showMultiChoiceDialog$16([Ljava/lang/String;[Z[Ljava/lang/Runnable;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sTvxLVNMD0hnsZt-614zX0o--qQ(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showUnsupportedDeveloperOptionsPackageDialog$6(Ljava/lang/String;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$t3aEK65FMvn3t7Tw_Y4ju-bnuxY(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showChoiceDialog$8(Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$twP843_FO8Jq97NZ4oA-enCt0I4(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/view/View;IIIIIIII)V
    .registers 10

    invoke-direct/range {p0 .. p9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildToolbar$55(Landroid/view/View;IIIIIIII)V

    return-void
.end method

.method public static synthetic $r8$lambda$vO7XzUlzKBdkm7Hmr1lr5vfPcpM(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$createSplitNavigationRow$89(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wmIgO4FVSEqrF8p0RbftIXDqV7s(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$createNavigationRow$88(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wxayTWW3qV4yCnh3gsWwb5Bgk7M(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$buildBackButton$63(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xvfkPrVTnqC2qtIMqpMFbDAjxMs(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$createToggleRow$87(Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$y9T8Yd5M1tjAxUBoqEpjKvqi3Fw(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ManagedDialogAction;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showManagedDialog$41(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ManagedDialogAction;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yK-Qhs8gi5bgG4YkBx8K0iWSuFI(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lambda$showChoiceDialog$9(Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetofflineSpeechLanguageQueryGeneration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)I
    .registers 1

    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryGeneration:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpalette(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;
    .registers 1

    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpanelContainer(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)Landroid/widget/LinearLayout;
    .registers 1

    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrestartPendingCount(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)I
    .registers 1

    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartPendingCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetscreenActionContainer(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)Landroid/widget/LinearLayout;
    .registers 1

    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenActionContainer:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsearchMorphProgress(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)F
    .registers 1

    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchMorphProgress:F

    return p0
.end method

.method static bridge synthetic -$$Nest$mapplyPanelStyle(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PanelStyle;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyPanelStyle(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PanelStyle;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbuildSectionColumn(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)Landroid/widget/LinearLayout;
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSectionColumn()Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mbuildSectionSummary(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;Z)Landroid/widget/TextView;
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSectionSummary(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mbuildSectionTitle(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSectionTitle(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mbuildSegmentList(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)Landroid/widget/LinearLayout;
    .registers 1

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSegmentList()Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcompleteOfflineSpeechLanguageQuery(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;ILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->completeOfflineSpeechLanguageQuery(ILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreateRowView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Landroid/view/View;
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createRowView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcreateStatusBlockView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusBlock;)Landroid/view/View;
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createStatusBlockView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusBlock;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdp(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;I)I
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mmorphSegmentPosition(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/view/View;IIZ)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->morphSegmentPosition(Landroid/view/View;IIZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSearchQueryChanged(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onSearchQueryChanged(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mscrollToAndFlash(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/ScrollView;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->scrollToAndFlash(Landroid/widget/ScrollView;Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smblendColors(IIF)I
    .registers 3

    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendColors(IIF)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smformatSliderValue(ILjava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->formatSliderValue(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .registers 3

    .line 108
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 189
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda39;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda39;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartPendingListener:Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges$Listener;

    .line 204
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SearchResultsList;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SearchResultsList;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity-IA;)V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchResults:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SearchResultsList;

    .line 218
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    invoke-direct {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;-><init>()V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 223
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;

    invoke-direct {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;-><init>()V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->scrollState:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;

    .line 227
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenRefreshHandler:Landroid/os/Handler;

    .line 228
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda40;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda40;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenRefreshRunnable:Ljava/lang/Runnable;

    .line 229
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda42;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda42;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->deferredRenderRunnable:Ljava/lang/Runnable;

    .line 230
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda43;

    invoke-direct {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda43;-><init>()V

    .line 231
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenBuildExecutor:Ljava/util/concurrent/ExecutorService;

    .line 236
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda44;

    invoke-direct {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda44;-><init>()V

    .line 237
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->backgroundStateExecutor:Ljava/util/concurrent/ExecutorService;

    .line 242
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenBuildLock:Ljava/lang/Object;

    .line 243
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda45;

    invoke-direct {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda45;-><init>()V

    .line 244
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->boundedDocumentExecutor:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x0

    .line 249
    iput v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestedScrollYOnNextScreenApply:I

    const v0, 0x7fffffff

    .line 255
    iput v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingBinaryDocumentLimit:I

    .line 261
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;->loading()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguages:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

    return-void
.end method

.method private addLeadingIcon(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)V
    .registers 4

    .line 5088
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->getDecoration()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object p2

    if-eqz p2, :cond_1e

    .line 5089
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->getLeadingIcon()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_1e

    .line 5092
    :cond_d
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->getLeadingIcon()I

    move-result v0

    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->getLeadingTone()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, v0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildLeadingIcon(ILjava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1e

    .line 5094
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1e
    :goto_1e
    return-void
.end method

.method private addPreviewBelowSummary(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)V
    .registers 3

    .line 5139
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildPreviewButton(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 5141
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_9
    return-void
.end method

.method private applyLargeTitleText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    .registers 4

    if-nez p2, :cond_4

    .line 5065
    const-string p2, ""

    .line 5066
    :cond_4
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5067
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p0

    const/4 v0, 0x0

    invoke-static {p2, v0, p0}, Ljava/lang/Character;->codePointCount(Ljava/lang/CharSequence;II)I

    move-result p0

    const/4 p2, 0x6

    if-le p0, p2, :cond_14

    const/4 v0, 0x1

    :cond_14
    if-eqz v0, :cond_19

    const/high16 p0, 0x41e00000    # 28.0f

    goto :goto_1b

    :cond_19
    const/high16 p0, 0x42100000    # 36.0f

    :goto_1b
    const/4 p2, 0x2

    .line 5069
    invoke-virtual {p1, p2, p0}, Landroid/widget/TextView;->setTextSize(IF)V

    if-eqz v0, :cond_25

    const p0, 0x3f8ccccd    # 1.1f

    goto :goto_27

    :cond_25
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_27
    const/4 p2, 0x0

    .line 5071
    invoke-virtual {p1, p2, p0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-void
.end method

.method private applyMasterSwitchStyle(Landroid/widget/Switch;)V
    .registers 9

    .line 4776
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$Colors;

    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->masterSwitchTrackOn:I

    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v2, v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->masterSwitchTrackOff:I

    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v3, v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->masterSwitchOutlineOff:I

    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v4, v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->masterSwitchThumbOn:I

    iget-object v5, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v5, v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->masterSwitchOutlineOff:I

    iget-object v6, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->masterSwitchTrackOn:I

    invoke-direct/range {v0 .. v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$Colors;-><init>(IIIIII)V

    invoke-direct {p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applySwitchDrawables(Landroid/widget/Switch;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$Colors;)V

    return-void
.end method

.method private applyMaterialSwitchStyle(Landroid/widget/Switch;)V
    .registers 9

    .line 4766
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$Colors;

    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v2, v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->surface:I

    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v3, v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    const v4, 0x3e3851ec    # 0.18f

    .line 4768
    invoke-static {v2, v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendColors(IIF)I

    move-result v2

    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v3, v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v4, v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->onAccent:I

    iget-object v5, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v5, v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    iget-object v6, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    invoke-direct/range {v0 .. v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$Colors;-><init>(IIIIII)V

    .line 4766
    invoke-direct {p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applySwitchDrawables(Landroid/widget/Switch;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$Colors;)V

    return-void
.end method

.method private applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition<",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Intent;",
            ">;)Z"
        }
    .end annotation

    .line 3443
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;->getEffects()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    :cond_a
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_59

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Effect;

    .line 3444
    sget-object v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$10;->$SwitchMap$dev$jason$gboardpatches$extension$settings$GboardPatchesSettingsOrchestrator$EffectKind:[I

    invoke-virtual {v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Effect;->getKind()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;

    move-result-object v4

    invoke-virtual {v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_5e

    goto :goto_a

    :pswitch_26
    const/4 v1, 0x1

    goto :goto_a

    .line 3466
    :pswitch_28
    invoke-virtual {v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Effect;->getPayload()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Intent;

    if-eqz v2, :cond_a

    .line 3468
    invoke-interface {v2, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Intent;->apply(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Host;)V

    goto :goto_a

    .line 3463
    :pswitch_34
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->cancelDeferredRender()V

    goto :goto_a

    .line 3460
    :pswitch_38
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->cancelScheduledScreenRefresh()V

    goto :goto_a

    .line 3457
    :pswitch_3c
    invoke-virtual {v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Effect;->getDelayMs()J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->scheduleScreenRefresh(J)V

    goto :goto_a

    .line 3452
    :pswitch_44
    iget v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestedScrollYOnNextScreenApply:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_a

    .line 3453
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestScrollPositionOnNextScreenApply(I)V

    goto :goto_a

    .line 3449
    :pswitch_4d
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->refreshOfflineSpeechLanguagesForCurrentFeature()V

    goto :goto_a

    .line 3446
    :pswitch_51
    invoke-virtual {v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Effect;->getGeneration()I

    move-result v2

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->enqueueScreenBuild(I)V

    goto :goto_a

    .line 3478
    :cond_59
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->syncVisibleFeatureLifecycle()V

    return v1

    nop

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_51
        :pswitch_4d
        :pswitch_44
        :pswitch_3c
        :pswitch_38
        :pswitch_34
        :pswitch_28
        :pswitch_26
    .end packed-switch
.end method

.method private applyPanelStyle(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PanelStyle;)V
    .registers 3

    .line 3991
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    if-nez p1, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 3994
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3995
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1, p1, p1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-void
.end method

.method private applyRestartPendingCount(IZ)V
    .registers 7

    const/4 v0, 0x0

    .line 2485
    :try_start_1
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartPendingCount:I

    .line 2486
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    if-eqz v1, :cond_a9

    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartBadgeView:Landroid/widget/TextView;

    if-nez v2, :cond_11

    goto/16 :goto_a9

    :cond_11
    const/4 v2, 0x1

    if-lez p1, :cond_16

    move p1, v2

    goto :goto_17

    :cond_16
    move p1, v0

    .line 2490
    :goto_17
    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    if-eqz p1, :cond_25

    .line 2492
    sget v1, Ldev/jason/gboardpatches/extension/R$plurals;->gboard_patches_restart_action_pending:I

    iget v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartPendingCount:I

    invoke-static {p0, v1, v3}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->quantity(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v1

    goto :goto_2b

    .line 2495
    :cond_25
    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_restart_action:I

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v1

    .line 2496
    :goto_2b
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    invoke-virtual {v3, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2498
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    invoke-virtual {v3, v1}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 2500
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartBadgeView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1
    :try_end_3b
    .catchall {:try_start_1 .. :try_end_3b} :catchall_aa

    if-nez v1, :cond_3e

    goto :goto_3f

    :cond_3e
    move v2, v0

    .line 2506
    :goto_3f
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartBadgeView:Landroid/widget/TextView;

    if-nez p1, :cond_52

    .line 2502
    :try_start_43
    invoke-virtual {v1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2503
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartBadgeView:Landroid/widget/TextView;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 2506
    :cond_52
    iget p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartPendingCount:I

    const/16 v3, 0x63

    if-le p1, v3, :cond_5b

    .line 2507
    const-string p1, "99+"

    goto :goto_5f

    .line 2508
    :cond_5b
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    .line 2506
    :goto_5f
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2509
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartBadgeView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 p1, 0x3f800000    # 1.0f

    if-eqz p2, :cond_9d

    if-nez v2, :cond_9d

    .line 2511
    iget-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartBadgeView:Landroid/widget/TextView;

    const v0, 0x3ecccccd    # 0.4f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setScaleX(F)V

    .line 2512
    iget-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartBadgeView:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setScaleY(F)V

    .line 2513
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartBadgeView:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 2514
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 2515
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 p1, 0xb4

    .line 2516
    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    const/high16 p2, 0x40000000    # 2.0f

    invoke-direct {p1, p2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 2517
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 2518
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_9d
    if-nez p2, :cond_a9

    .line 2520
    iget-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartBadgeView:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setScaleX(F)V

    .line 2521
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartBadgeView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setScaleY(F)V
    :try_end_a9
    .catchall {:try_start_43 .. :try_end_a9} :catchall_aa

    :cond_a9
    :goto_a9
    return-void

    :catchall_aa
    move-exception p0

    .line 2524
    const-string p1, "GboardPatches"

    const-string p2, "Failed to update pending restart badge"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private applyScreen(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;)V
    .registers 15

    .line 3688
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->syncSearchChrome()V

    .line 3689
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isSearching()Z

    move-result v0

    const/16 v1, 0x10

    const/4 v2, 0x0

    if-eqz v0, :cond_38

    .line 3690
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getToolbarTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3691
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getToolbarActions()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyToolbarActions(Ljava/util/List;)V

    .line 3692
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentColumn:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v3, v2, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3693
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchResults:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SearchResultsList;

    invoke-virtual {v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SearchResultsList;->apply(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;)V

    .line 3694
    iput-boolean v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleForced:Z

    .line 3695
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->finishScreenApply()V

    return-void

    .line 3698
    :cond_38
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchResults:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SearchResultsList;

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SearchResultsList;->detach()V

    .line 3699
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isShowingRootScreen()Z

    move-result v0

    .line 3700
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->observeRestartRequiredRows(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;)V

    .line 3701
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getToolbarTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3702
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getToolbarActions()Ljava/util/List;

    move-result-object v3

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyToolbarActions(Ljava/util/List;)V

    .line 3703
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->isFullBleed()Z

    move-result v3

    .line 3704
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerCardView:Landroid/view/View;

    const/16 v5, 0x8

    if-eqz v3, :cond_60

    move v6, v5

    goto :goto_61

    :cond_60
    move v6, v2

    :goto_61
    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    .line 3705
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentColumn:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_6a

    move v6, v2

    goto :goto_6e

    .line 3706
    :cond_6a
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    :goto_6e
    if-eqz v3, :cond_72

    move v7, v2

    goto :goto_76

    .line 3708
    :cond_72
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v7

    :goto_76
    if-eqz v3, :cond_7a

    move v1, v2

    goto :goto_7e

    .line 3709
    :cond_7a
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    .line 3705
    :goto_7e
    invoke-virtual {v4, v6, v2, v7, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3710
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerTitleView:Landroid/widget/TextView;

    .line 3711
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getHeaderTitle()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_92

    .line 3712
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getToolbarTitle()Ljava/lang/String;

    move-result-object v4

    goto :goto_96

    .line 3713
    :cond_92
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getHeaderTitle()Ljava/lang/String;

    move-result-object v4

    .line 3710
    :goto_96
    invoke-direct {p0, v1, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyLargeTitleText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 3714
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerSummaryView:Landroid/widget/TextView;

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getHeaderSummary()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3715
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerSummaryView:Landroid/widget/TextView;

    .line 3716
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getHeaderSummary()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_b0

    move v4, v5

    goto :goto_b1

    :cond_b0
    move v4, v2

    .line 3715
    :goto_b1
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3717
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getPanelStyle()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PanelStyle;

    move-result-object v1

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyPanelStyle(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PanelStyle;)V

    .line 3718
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 3719
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getSections()Ljava/util/List;

    move-result-object v1

    const/4 v4, 0x0

    if-eqz v0, :cond_c9

    move-object v0, v4

    goto :goto_cd

    .line 3721
    :cond_c9
    invoke-static {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->findMasterToggle(Ljava/util/List;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;

    move-result-object v0

    :goto_cd
    if-nez v0, :cond_d1

    move-object v6, v4

    goto :goto_d9

    .line 3724
    :cond_d1
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getToolbarTitle()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildMasterSwitchCard(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 3725
    :goto_d9
    invoke-direct {p0, v0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->noteRenderedRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Landroid/view/View;)V

    if-eqz v6, :cond_e9

    .line 3726
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->isMasterToggleFirst()Z

    move-result v7

    if-eqz v7, :cond_e9

    .line 3727
    iget-object v7, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3729
    :cond_e9
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getStatusBlocks()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_f1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_107

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusBlock;

    .line 3730
    iget-object v9, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0, v8}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createStatusBlockView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusBlock;)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_f1

    :cond_107
    if-eqz v6, :cond_114

    .line 3732
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->isMasterToggleFirst()Z

    move-result v7

    if-nez v7, :cond_114

    .line 3733
    iget-object v7, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_114
    move v6, v2

    .line 3735
    :goto_115
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_16c

    .line 3736
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    if-nez v6, :cond_160

    if-eqz v0, :cond_160

    .line 3738
    new-instance v8, Ljava/util/ArrayList;

    .line 3739
    invoke-virtual {v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getItems()Ljava/util/List;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3740
    invoke-interface {v8, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 3741
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_169

    .line 3742
    invoke-virtual {v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getTitle()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_143

    .line 3743
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_149

    .line 3744
    :cond_143
    sget v9, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_section_settings:I

    invoke-direct {p0, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v9

    .line 3746
    :cond_149
    iget-object v10, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    new-instance v11, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    .line 3748
    invoke-virtual {v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getDescription()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getStyle()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SectionStyle;

    move-result-object v7

    invoke-direct {v11, v9, v12, v7, v8}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;-><init>(Ljava/lang/String;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SectionStyle;Ljava/util/List;)V

    .line 3746
    invoke-direct {p0, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createSectionView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_169

    .line 3751
    :cond_160
    iget-object v8, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createSectionView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_169
    :goto_169
    add-int/lit8 v6, v6, 0x1

    goto :goto_115

    .line 3755
    :cond_16c
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenActionContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 3756
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getPrimaryAction()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;

    move-result-object p1

    if-nez p1, :cond_17d

    .line 3758
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenActionContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1a0

    .line 3760
    :cond_17d
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    .line 3762
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, v4, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 3760
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createSectionView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;)Landroid/view/View;

    move-result-object p1

    .line 3763
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :cond_196

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 3764
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 3766
    :cond_196
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenActionContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3767
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenActionContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3769
    :goto_1a0
    iput-boolean v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleForced:Z

    .line 3770
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->finishScreenApply()V

    return-void
.end method

.method private applySearchFieldStyle(Landroid/view/View;)V
    .registers 6

    .line 4868
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 4869
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accentContainer:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v1, 0x1c

    .line 4870
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x1

    .line 4871
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v2, v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    const v3, 0x3f19999a    # 0.6f

    invoke-direct {p0, v2, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendAlpha(IF)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 4872
    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v2, v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    const v3, 0x3d4ccccd    # 0.05f

    .line 4873
    invoke-direct {p0, v2, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendAlpha(IF)I

    move-result p0

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 4872
    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private applySearchHighlight()V
    .registers 5

    .line 2919
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchHighlightTarget:Landroid/view/View;

    const/4 v1, 0x0

    .line 2920
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingSearchHighlightTitle:Ljava/lang/String;

    .line 2921
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchHighlightTarget:Landroid/view/View;

    if-eqz v0, :cond_1d

    .line 2922
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    if-nez v1, :cond_e

    goto :goto_1d

    .line 2926
    :cond_e
    invoke-virtual {v1}, Landroid/widget/ScrollView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    new-instance v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$7;

    invoke-direct {v3, p0, v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$7;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/ScrollView;Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 2934
    invoke-virtual {v1}, Landroid/widget/ScrollView;->requestLayout()V

    :cond_1d
    :goto_1d
    return-void
.end method

.method private applySearchMorph(F)V
    .registers 9

    .line 2875
    iput p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchMorphProgress:F

    .line 2876
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_57

    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarSearchArea:Landroid/widget/FrameLayout;

    if-nez v0, :cond_b

    goto :goto_57

    .line 2879
    :cond_b
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    .line 2880
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    cmpl-float v2, p1, v2

    const/4 v3, 0x4

    const/4 v4, 0x0

    if-lez v2, :cond_1a

    move v2, v4

    goto :goto_1b

    :cond_1a
    move v2, v3

    :goto_1b
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2881
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    const/high16 v2, 0x3e800000    # 0.25f

    div-float v2, p1, v2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2882
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->invalidateOutline()V

    .line 2883
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarLeadingRow:Landroid/widget/LinearLayout;

    neg-float v2, p1

    const/16 v6, 0x30

    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    sub-int/2addr v0, v6

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 2884
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarLeadingRow:Landroid/widget/LinearLayout;

    sub-float v1, v5, p1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2885
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarLeadingRow:Landroid/widget/LinearLayout;

    cmpl-float p1, p1, v5

    if-ltz p1, :cond_53

    goto :goto_54

    :cond_53
    move v3, v4

    :goto_54
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_57
    :goto_57
    return-void
.end method

.method private applySegmentGap(Landroid/view/View;I)V
    .registers 6

    .line 4857
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 4858
    instance-of v1, v0, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v1, :cond_b

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    goto :goto_12

    .line 4860
    :cond_b
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    :goto_12
    if-nez p2, :cond_16

    const/4 p0, 0x0

    goto :goto_1b

    :cond_16
    const/4 p2, 0x2

    .line 4863
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    :goto_1b
    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 4864
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private applySegmentPosition(Landroid/view/View;IIZ)V
    .registers 5

    .line 4852
    invoke-direct {p0, p2, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSegmentBackground(IIZ)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4853
    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applySegmentGap(Landroid/view/View;I)V

    return-void
.end method

.method private applyStatusBarColor(I)V
    .registers 4

    .line 3033
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-ge v0, v1, :cond_d

    .line 3034
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    :cond_d
    return-void
.end method

.method private applySwitchDrawables(Landroid/widget/Switch;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$Colors;)V
    .registers 5

    .line 4787
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    .line 4788
    invoke-virtual {p1, v1}, Landroid/widget/Switch;->setShowText(Z)V

    const/16 v1, 0x34

    .line 4789
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/Switch;->setSwitchMinWidth(I)V

    .line 4790
    new-instance p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$ThumbDrawable;

    invoke-direct {p0, v0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$ThumbDrawable;-><init>(FLdev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$Colors;)V

    invoke-virtual {p1, p0}, Landroid/widget/Switch;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 4792
    new-instance p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$TrackDrawable;

    invoke-direct {p0, v0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$TrackDrawable;-><init>(FLdev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables$Colors;)V

    invoke-virtual {p1, p0}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private applyToolbarActions(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToolbarAction;",
            ">;)V"
        }
    .end annotation

    .line 3931
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarActionsView:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    goto :goto_27

    .line 3934
    :cond_5
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-nez p1, :cond_b

    goto :goto_27

    .line 3938
    :cond_b
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_f
    :goto_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToolbarAction;

    if-eqz v0, :cond_f

    .line 3940
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarActionsView:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildToolbarActionButton(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToolbarAction;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_f

    :cond_27
    :goto_27
    return-void
.end method

.method private bindActionRowState(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Z)V
    .registers 7

    .line 4739
    invoke-virtual {p1, p5}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 4740
    invoke-virtual {p1, p5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 4741
    invoke-direct {p0, p5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->primaryTextColor(Z)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4742
    invoke-direct {p0, p5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->secondaryTextColor(Z)I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_22

    if-eqz p5, :cond_1c

    const p0, 0x3f333333    # 0.7f

    goto :goto_1f

    :cond_1c
    const p0, 0x3ec28f5c    # 0.38f

    .line 4744
    :goto_1f
    invoke-virtual {p4, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_22
    const/high16 p0, 0x3f800000    # 1.0f

    .line 4746
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    return-void
.end method

.method private bindSwitchRowState(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/Switch;Z)V
    .registers 8

    .line 4728
    invoke-virtual {p1, p5}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 4729
    invoke-virtual {p1, p5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 4730
    invoke-virtual {p4, p5}, Landroid/widget/Switch;->setEnabled(Z)V

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p5, :cond_f

    move v1, v0

    goto :goto_12

    :cond_f
    const v1, 0x3ec28f5c    # 0.38f

    .line 4731
    :goto_12
    invoke-virtual {p4, v1}, Landroid/widget/Switch;->setAlpha(F)V

    .line 4732
    invoke-direct {p0, p5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->primaryTextColor(Z)I

    move-result p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4733
    invoke-direct {p0, p5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->secondaryTextColor(Z)I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4734
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    return-void
.end method

.method private blendAlpha(IF)I
    .registers 4

    .line 5322
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, p2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 5323
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result p2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v0

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0, p2, v0, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method private static blendColors(IIF)I
    .registers 3

    .line 5251
    invoke-static {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSwitchDrawables;->blend(IIF)I

    move-result p0

    return p0
.end method

.method private buildAndApplyCurrentScreen(I)V
    .registers 7

    .line 3547
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v0

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->isFatal()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_22

    .line 3552
    :cond_d
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 3553
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v0

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getCurrent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;

    .line 3555
    :try_start_19
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->ensureFeaturesInitialized()V

    .line 3556
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openInitialFeatureFromIntentIfNeeded()Z

    move-result v1

    if-eqz v1, :cond_23

    :goto_22
    return-void

    .line 3559
    :cond_23
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v1

    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getCurrent()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;
    :try_end_2f
    .catch Ljava/lang/IllegalStateException; {:try_start_19 .. :try_end_2f} :catch_61
    .catchall {:try_start_19 .. :try_end_2f} :catchall_3d

    if-nez v1, :cond_36

    .line 3561
    :try_start_31
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRootScreen()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;

    move-result-object v0

    goto :goto_58

    .line 3562
    :cond_36
    invoke-interface {v1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->buildScreen(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;

    move-result-object v0
    :try_end_3a
    .catch Ljava/lang/IllegalStateException; {:try_start_31 .. :try_end_3a} :catch_61
    .catchall {:try_start_31 .. :try_end_3a} :catchall_3b

    goto :goto_58

    :catchall_3b
    move-exception v0

    goto :goto_41

    :catchall_3d
    move-exception v1

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    .line 3575
    :goto_41
    const-string v2, "GboardPatches"

    const-string v3, "Failed to render settings screen"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3576
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v0

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getCurrent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildFeatureErrorScreen(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;

    move-result-object v0

    .line 3581
    :goto_58
    new-instance v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda86;

    invoke-direct {v2, p0, p1, v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda86;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;ILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V

    invoke-virtual {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_61
    move-exception v0

    .line 3564
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda84;

    invoke-direct {v1, p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda84;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;ILjava/lang/IllegalStateException;)V

    invoke-virtual {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private buildBackButton()Landroid/view/View;
    .registers 5

    .line 2682
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$6;

    invoke-direct {v0, p0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$6;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/Context;)V

    .line 2712
    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_navigate_up:I

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2713
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x30

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x18

    .line 2714
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRippleDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2715
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda83;

    invoke-direct {v1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda83;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private buildBaseRow()Landroid/widget/LinearLayout;
    .registers 7

    .line 4806
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 4807
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 4808
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0x48

    .line 4809
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 4810
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v2, 0x1

    .line 4811
    invoke-direct {p0, v1, v2, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSegmentBackground(IIZ)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4812
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildBottomSheetContainer()Landroid/widget/LinearLayout;
    .registers 6

    .line 661
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 662
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 663
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 664
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v3, v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->surface:I

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v3, 0x1c

    .line 665
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    int-to-float p0, p0

    const/16 v3, 0x8

    .line 666
    new-array v3, v3, [F

    const/4 v4, 0x0

    aput p0, v3, v4

    aput p0, v3, v1

    const/4 v1, 0x2

    aput p0, v3, v1

    const/4 v1, 0x3

    aput p0, v3, v1

    const/4 p0, 0x4

    const/4 v1, 0x0

    aput v1, v3, p0

    const/4 p0, 0x5

    aput v1, v3, p0

    const/4 p0, 0x6

    aput v1, v3, p0

    const/4 p0, 0x7

    aput v1, v3, p0

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 668
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private buildBottomSheetDialog()Landroid/app/Dialog;
    .registers 5

    .line 646
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 647
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 648
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 649
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_2c

    .line 651
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x50

    .line 652
    invoke-virtual {v1, v2}, Landroid/view/Window;->setGravity(I)V

    const v2, 0x3eb851ec    # 0.36f

    .line 653
    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V

    const v2, 0x1030056

    .line 654
    invoke-virtual {v1, v2}, Landroid/view/Window;->setWindowAnimations(I)V

    .line 656
    :cond_2c
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda47;

    invoke-direct {v1, p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda47;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/app/Dialog;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-object v0
.end method

.method private buildBottomSheetHandle(I)Landroid/view/View;
    .registers 6

    .line 673
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 674
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 675
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v2, v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textTertiary:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v2, 0x2

    .line 676
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 677
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 678
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x20

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x1

    .line 679
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v2, 0xa

    .line 680
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 681
    iput p1, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 682
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildCappedScrollView(Landroid/view/View;F)Landroid/widget/ScrollView;
    .registers 4

    .line 688
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    mul-float/2addr v0, p2

    .line 687
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 689
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$1;

    invoke-direct {v0, p0, p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$1;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/Context;I)V

    const/4 p0, 0x0

    .line 696
    invoke-virtual {v0, p0}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/4 p0, 0x1

    .line 697
    invoke-virtual {v0, p0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 698
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private buildChevronView()Landroid/widget/ImageView;
    .registers 5

    .line 5125
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 5126
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    const/4 v2, 0x4

    .line 5127
    invoke-direct {p0, v2, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createIcon(II)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 5126
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 5128
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v1, 0x3f333333    # 0.7f

    .line 5129
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    const/4 v1, 0x2

    .line 5130
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImportantForAccessibility(I)V

    .line 5131
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    invoke-direct {v1, v3, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 p0, 0x10

    .line 5132
    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 5133
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildContentView()Landroid/view/View;
    .registers 16

    .line 2154
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2155
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->windowBackground:I

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 2156
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2160
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 2161
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2162
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2165
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 2167
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildToolbar()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2169
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    const/4 v5, 0x0

    .line 2170
    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 2171
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 2172
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 2173
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2178
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentColumn:Landroid/widget/LinearLayout;

    .line 2179
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2180
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentColumn:Landroid/widget/LinearLayout;

    const/16 v6, 0x10

    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v9

    invoke-virtual {v4, v7, v5, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2181
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentColumn:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v2, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2185
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildLargeTitleBlock()Landroid/view/View;

    move-result-object v4

    iput-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerCardView:Landroid/view/View;

    .line 2186
    iget-object v5, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentColumn:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2187
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentColumn:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildPanelCard()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2189
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    iget-object v5, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentColumn:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2190
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    new-instance v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda102;

    invoke-direct {v5, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda102;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 2193
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2195
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenActionContainer:Landroid/widget/LinearLayout;

    .line 2196
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2197
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenActionContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    invoke-virtual {v3, v4, v8, v9, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2198
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenActionContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2199
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenActionContainer:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2202
    new-instance v8, Ldev/jason/gboardpatches/extension/settings/keyboardpreview/GboardKeyboardPreviewController;

    new-instance v10, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda103;

    invoke-direct {v10, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda103;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    new-instance v11, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda57;

    invoke-direct {v11, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda57;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    new-instance v12, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda104;

    invoke-direct {v12, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda104;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v13, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accentContainer:I

    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v14, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->onAccentContainer:I

    move-object v9, p0

    invoke-direct/range {v8 .. v14}, Ldev/jason/gboardpatches/extension/settings/keyboardpreview/GboardKeyboardPreviewController;-><init>(Landroid/app/Activity;Ljava/util/function/Supplier;Ljava/lang/Runnable;Ljava/lang/Runnable;II)V

    iput-object v8, v9, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->keyboardPreviewController:Ldev/jason/gboardpatches/extension/settings/keyboardpreview/GboardKeyboardPreviewController;

    .line 2209
    invoke-virtual {v8, v0}, Ldev/jason/gboardpatches/extension/settings/keyboardpreview/GboardKeyboardPreviewController;->attachTo(Landroid/widget/FrameLayout;)V

    return-object v0
.end method

.method private buildDetailRowContainer()Landroid/widget/LinearLayout;
    .registers 7

    .line 4819
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 4820
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 4821
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0x48

    .line 4822
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 4823
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v2, 0x0

    .line 4824
    invoke-direct {p0, v2, v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSegmentBackground(IIZ)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4825
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildFatalFallbackView()Landroid/view/View;
    .registers 8

    .line 4120
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 4121
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    .line 4122
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 4123
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v2, v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->windowBackground:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v2, 0x18

    .line 4124
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    .line 4125
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4126
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4130
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4131
    sget v4, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_fatal_fallback_title:I

    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4132
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v4, v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41b00000    # 22.0f

    const/4 v5, 0x2

    .line 4133
    invoke-virtual {v2, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 4134
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 4135
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 4137
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4138
    sget v6, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_fatal_fallback_summary:I

    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4139
    iget-object v6, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41600000    # 14.0f

    .line 4140
    invoke-virtual {v4, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 4141
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x0

    const v5, 0x3f933333    # 1.15f

    .line 4142
    invoke-virtual {v4, v1, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 4143
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xc

    .line 4146
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 4148
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4149
    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildFeatureErrorScreen(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;
    .registers 9

    if-eqz p1, :cond_7

    .line 4347
    invoke-interface {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->getEntryTitle()Ljava/lang/String;

    move-result-object p1

    goto :goto_9

    .line 4348
    :cond_7
    const-string p1, "Patches"

    :goto_9
    move-object v1, p1

    .line 4349
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 4351
    new-instance p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusBlock;

    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_error_row_title:I

    .line 4352
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v0

    sget v2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_error_row_summary:I

    .line 4353
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;->WARNING:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;

    invoke-direct {p1, v0, v2, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusBlock;-><init>(Ljava/lang/String;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)V

    .line 4351
    invoke-interface {v5, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4355
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;

    sget p1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_header_badge:I

    .line 4357
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v2

    sget p1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_error_header_title:I

    .line 4358
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v3

    sget p1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_error_header_summary:I

    .line 4359
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v4

    .line 4361
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v6

    invoke-direct/range {v0 .. v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    return-object v0
.end method

.method private buildIconButton(IILjava/lang/String;)Landroid/widget/ImageButton;
    .registers 7

    .line 1289
    new-instance v0, Landroid/widget/ImageButton;

    invoke-direct {v0, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1290
    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createIcon(II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1291
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 p1, 0xc

    .line 1292
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p2, v1, v2, p1}, Landroid/widget/ImageButton;->setPadding(IIII)V

    const/16 p1, 0x3e7

    .line 1293
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRippleDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1294
    invoke-virtual {v0, p3}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private buildLargeTitleBlock()Landroid/view/View;
    .registers 9

    .line 2720
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 2721
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x8

    .line 2722
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x12

    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2723
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2727
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerTitleView:Landroid/widget/TextView;

    .line 2728
    iget-object v6, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2729
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerTitleView:Landroid/widget/TextView;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2730
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerTitleView:Landroid/widget/TextView;

    const/high16 v6, 0x42100000    # 36.0f

    const/4 v7, 0x2

    invoke-virtual {v3, v7, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2731
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerTitleView:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2734
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1c

    if-lt v3, v6, :cond_5c

    .line 2735
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerTitleView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setAccessibilityHeading(Z)V

    .line 2738
    :cond_5c
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerSummaryView:Landroid/widget/TextView;

    .line 2739
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v3, v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2740
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerSummaryView:Landroid/widget/TextView;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v1, v7, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2741
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerSummaryView:Landroid/widget/TextView;

    const/4 v3, 0x0

    const v6, 0x3f8ccccd    # 1.1f

    invoke-virtual {v1, v3, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2742
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2745
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2746
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerSummaryView:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2748
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerTitleView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2749
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerSummaryView:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private buildLeadingIcon(ILjava/lang/String;)Landroid/view/View;
    .registers 7

    .line 5099
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    invoke-virtual {v0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->toneOn(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createIcon(II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_e

    const/4 p0, 0x0

    return-object p0

    .line 5103
    :cond_e
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 5104
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x28

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x10

    .line 5105
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 5106
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 5107
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 5108
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x1

    .line 5109
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 5110
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    invoke-virtual {v2, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->toneContainer(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 5111
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x2

    .line 5112
    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->setImportantForAccessibility(I)V

    .line 5114
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 5115
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 5116
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x16

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    const/16 v1, 0x11

    invoke-direct {p1, v2, p0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildMasterSwitchCard(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ljava/lang/String;)Landroid/view/View;
    .registers 19

    move-object/from16 v0, p0

    .line 3842
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 3843
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 3844
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v4, 0x4c

    .line 3845
    invoke-direct {v0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/16 v4, 0x14

    .line 3846
    invoke-direct {v0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v7

    invoke-virtual {v1, v5, v6, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3848
    iget-object v4, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v4, v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->onMasterSwitchContainer:I

    .line 3849
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 3850
    iget-object v6, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->masterSwitchContainer:I

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v6, 0x1c

    .line 3851
    invoke-direct {v0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 3852
    new-instance v6, Landroid/graphics/drawable/RippleDrawable;

    const v7, 0x3dcccccd    # 0.1f

    .line 3853
    invoke-direct {v0, v4, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendAlpha(IF)I

    move-result v7

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v6, v7, v5, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 3852
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3854
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v9, 0x4

    .line 3856
    invoke-direct {v0, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v9, 0xe

    .line 3857
    invoke-direct {v0, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 3858
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3860
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 3861
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3862
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v2, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 3864
    iput v3, v10, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 3865
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3866
    invoke-direct {v0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v10

    invoke-virtual {v5, v2, v2, v10, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3868
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3869
    invoke-virtual/range {p1 .. p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->getTitle()Ljava/lang/CharSequence;

    move-result-object v12

    const-string v13, ""

    if-nez v12, :cond_a0

    move-object v12, v13

    goto :goto_a8

    :cond_a0
    invoke-virtual/range {p1 .. p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->getTitle()Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    :goto_a8
    if-nez p2, :cond_ab

    goto :goto_ad

    :cond_ab
    move-object/from16 v13, p2

    .line 3871
    :goto_ad
    const-string v14, "Enable"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    const-string v15, "Use "

    if-eqz v14, :cond_cb

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_cb

    .line 3872
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_109

    .line 3873
    :cond_cb
    const-string v14, "Enable "

    invoke-virtual {v12, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_e6

    .line 3874
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v14, 0x7

    invoke-virtual {v12, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_109

    .line 3875
    :cond_e6
    const-string v14, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_109

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_109

    .line 3876
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v14, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u00ab"

    invoke-direct {v12, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "\u00bb"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 3878
    :cond_109
    :goto_109
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41900000    # 18.0f

    const/4 v13, 0x2

    .line 3879
    invoke-virtual {v10, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 3880
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->mediumTypeface()Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 3881
    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3882
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3884
    invoke-virtual/range {p1 .. p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->getSummary()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_152

    .line 3885
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3886
    invoke-virtual/range {p1 .. p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->getSummary()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41600000    # 14.0f

    .line 3887
    invoke-virtual {v10, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    const v12, 0x3f4ccccd    # 0.8f

    .line 3888
    invoke-direct {v0, v4, v12}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendAlpha(IF)I

    move-result v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3889
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3891
    invoke-direct {v0, v13}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    iput v6, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3892
    invoke-virtual {v5, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3894
    :cond_152
    invoke-direct/range {p0 .. p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildPreviewButton(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Landroid/view/View;

    move-result-object v6

    .line 3895
    instance-of v7, v6, Landroid/widget/LinearLayout;

    if-eqz v7, :cond_1a4

    check-cast v6, Landroid/widget/LinearLayout;

    .line 3896
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v10, 0x3df5c28f    # 0.12f

    .line 3897
    invoke-direct {v0, v4, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendAlpha(IF)I

    move-result v12

    invoke-virtual {v7, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 3898
    invoke-direct {v0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v7, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 3899
    new-instance v3, Landroid/graphics/drawable/RippleDrawable;

    .line 3900
    invoke-direct {v0, v4, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendAlpha(IF)I

    move-result v10

    invoke-static {v10}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v10

    invoke-direct {v3, v10, v7, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 3899
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3902
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v7, v3, Landroid/widget/ImageView;

    if-eqz v7, :cond_194

    check-cast v3, Landroid/widget/ImageView;

    .line 3903
    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 3905
    :cond_194
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v7, v3, Landroid/widget/TextView;

    if-eqz v7, :cond_1a1

    check-cast v3, Landroid/widget/TextView;

    .line 3906
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3908
    :cond_1a1
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3910
    :cond_1a4
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3912
    new-instance v3, Landroid/widget/Switch;

    invoke-direct {v3, v0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 3913
    invoke-direct {v0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyMasterSwitchStyle(Landroid/widget/Switch;)V

    .line 3914
    invoke-static/range {p1 .. p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isRowChecked(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setChecked(Z)V

    .line 3915
    invoke-virtual/range {p1 .. p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->isEnabled()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setEnabled(Z)V

    .line 3916
    invoke-virtual/range {p1 .. p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_1c4

    goto :goto_1c7

    :cond_1c4
    const v11, 0x3ec28f5c    # 0.38f

    :goto_1c7
    invoke-virtual {v3, v11}, Landroid/widget/Switch;->setAlpha(F)V

    .line 3917
    invoke-virtual {v3, v2}, Landroid/widget/Switch;->setFocusable(Z)V

    .line 3918
    invoke-virtual {v3, v2}, Landroid/widget/Switch;->setClickable(Z)V

    .line 3919
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3920
    new-instance v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda52;

    move-object/from16 v4, p1

    invoke-direct {v2, v0, v4, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda52;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Landroid/widget/Switch;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private buildPanelCard()Landroid/view/View;
    .registers 5

    .line 2754
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 2755
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2756
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2759
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private buildPreviewButton(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Landroid/view/View;
    .registers 12

    .line 5146
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->getPreviewSpec()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 5150
    :cond_8
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 5151
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 5152
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v5, 0x1

    .line 5153
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 5154
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    const/16 v6, 0x8

    .line 5155
    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v7

    const/16 v8, 0xc

    invoke-direct {p0, v8}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v7, v3, v8, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v3, 0x20

    .line 5156
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 5157
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 5158
    iget-object v8, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v8, v8, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    const v9, 0x3e051eb8    # 0.13f

    invoke-direct {p0, v8, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendAlpha(IF)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 5159
    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v7, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 5160
    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    iget-object v8, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v8, v8, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->pressedOverlay:I

    .line 5161
    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-direct {v4, v8, v7, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 5160
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5163
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 5165
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;->hasVideo()Z

    move-result v4

    if-eqz v4, :cond_6d

    const/16 v6, 0xd

    :cond_6d
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v4, v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    .line 5164
    invoke-direct {p0, v6, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createIcon(II)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 5167
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v4, v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 5168
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x12

    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5170
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5171
    sget v4, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_preview_label:I

    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5172
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v4, v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x2

    const/high16 v6, 0x41500000    # 13.0f

    .line 5173
    invoke-virtual {v1, v4, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 5174
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->mediumTypeface()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 5175
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 5176
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v6, 0x4

    .line 5178
    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 5179
    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5181
    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_preview_row_description:I

    .line 5182
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->getTitle()Ljava/lang/CharSequence;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 5181
    invoke-static {p0, v1, v4}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->format(Landroid/content/Context;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 5183
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda19;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5185
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 5186
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v0

    invoke-direct {p1, v5, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xa

    .line 5187
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const p0, 0x800003

    .line 5188
    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 5189
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method private buildPreviewImageView(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewImage;Z)Landroid/view/View;
    .registers 6

    .line 1698
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewImage;->getAssetPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->decodePreviewBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 1702
    :cond_c
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$AspectFitImageView;

    if-eqz p3, :cond_13

    const/16 p3, 0x104

    goto :goto_15

    :cond_13
    const/16 p3, 0x190

    :goto_15
    invoke-direct {p0, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p3

    invoke-direct {v1, p0, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$AspectFitImageView;-><init>(Landroid/content/Context;I)V

    .line 1703
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1704
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1705
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewImage;->getCaption()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_31

    .line 1707
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_31

    move-object p1, p0

    .line 1706
    :cond_31
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-object v1
.end method

.method private buildPreviewMediaCard(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewMedia;ZLjava/util/List;Ljava/lang/Runnable;)Landroid/view/View;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewMedia;",
            "Z",
            "Ljava/util/List<",
            "Landroid/widget/VideoView;",
            ">;",
            "Ljava/lang/Runnable;",
            ")",
            "Landroid/view/View;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    if-eqz v3, :cond_d

    const/16 v4, 0x14

    goto :goto_f

    :cond_d
    const/16 v4, 0x18

    .line 1609
    :goto_f
    invoke-direct {v0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    if-eqz v3, :cond_19

    move v6, v5

    goto :goto_1b

    :cond_19
    const/16 v6, 0x10

    .line 1610
    :goto_1b
    invoke-direct {v0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    if-eqz v3, :cond_24

    const/16 v8, 0x8

    goto :goto_25

    :cond_24
    move v8, v5

    .line 1611
    :goto_25
    invoke-direct {v0, v8}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v8

    .line 1613
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 1614
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1615
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz v3, :cond_39

    const/16 v5, 0xa

    .line 1616
    :cond_39
    invoke-direct {v0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-virtual {v9, v8, v8, v8, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1617
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1618
    iget-object v8, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v8, v8, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->previewCard:I

    invoke-virtual {v5, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v4, v4

    .line 1619
    invoke-virtual {v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1620
    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    iget-object v8, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v8, v8, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->pressedOverlay:I

    .line 1621
    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    const/4 v12, 0x0

    invoke-direct {v4, v8, v5, v12}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1620
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1622
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1623
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 1624
    sget v4, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_preview_open_fullscreen:I

    invoke-direct {v0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1625
    new-instance v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda79;

    move-object/from16 v5, p5

    invoke-direct {v4, v0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda79;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1628
    instance-of v4, v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewImage;

    if-eqz v4, :cond_86

    move-object v4, v2

    check-cast v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewImage;

    .line 1629
    invoke-direct {v0, v1, v4, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildPreviewImageView(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewImage;Z)Landroid/view/View;

    move-result-object v12

    goto :goto_93

    .line 1630
    :cond_86
    instance-of v4, v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;

    if-eqz v4, :cond_93

    move-object v4, v2

    check-cast v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;

    move-object/from16 v5, p4

    .line 1631
    invoke-direct {v0, v1, v4, v3, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildPreviewVideoView(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;ZLjava/util/List;)Landroid/view/View;

    move-result-object v12

    .line 1638
    :cond_93
    :goto_93
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1639
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1640
    iget-object v5, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v5, v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->mediaBackground:I

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v5, v6

    .line 1641
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1642
    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1643
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v6, 0x0

    .line 1644
    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1645
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1646
    invoke-direct {v0, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-static {v10, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iget-object v6, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->previewMediaStroke:I

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1647
    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 1648
    invoke-virtual {v1, v10}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 1650
    instance-of v4, v12, Landroid/widget/ImageView;

    const/high16 v5, 0x41500000    # 13.0f

    const/4 v6, 0x2

    const/16 v8, 0x11

    const/4 v13, -0x1

    const/4 v14, -0x2

    if-eqz v12, :cond_f2

    .line 1652
    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    .line 1653
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    if-nez v15, :cond_e4

    if-nez v4, :cond_e2

    goto :goto_e4

    :cond_e2
    move v11, v14

    goto :goto_e5

    :cond_e4
    :goto_e4
    move v11, v13

    :goto_e5
    if-eqz v15, :cond_ea

    .line 1658
    iget v15, v15, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_eb

    :cond_ea
    move v15, v14

    .line 1659
    :goto_eb
    invoke-direct {v7, v11, v15, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1653
    invoke-virtual {v1, v12, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_124

    .line 1662
    :cond_f2
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1663
    sget v11, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_preview_load_failed:I

    invoke-direct {v0, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v11, 0xc8

    const/16 v12, 0xff

    .line 1664
    invoke-static {v11, v12, v12, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1665
    invoke-virtual {v7, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1666
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 1667
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v3, :cond_118

    const/16 v12, 0x60

    goto :goto_11a

    :cond_118
    const/16 v12, 0x8c

    .line 1669
    :goto_11a
    invoke-direct {v0, v12}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v12

    invoke-direct {v11, v13, v12, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1667
    invoke-virtual {v1, v7, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1672
    :goto_124
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v4, :cond_12a

    move v4, v14

    goto :goto_12b

    :cond_12a
    move v4, v13

    .line 1673
    :goto_12b
    invoke-direct {v7, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1675
    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1676
    invoke-virtual {v9, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1678
    invoke-virtual {v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewMedia;->getCaption()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_17c

    .line 1679
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_17c

    .line 1680
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1681
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v3, :cond_14a

    goto :goto_14c

    :cond_14a
    const/high16 v5, 0x41600000    # 14.0f

    .line 1682
    :goto_14c
    invoke-virtual {v2, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1683
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->mediumTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1684
    iget-object v1, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1685
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x0

    const v4, 0x3f933333    # 1.15f

    .line 1686
    invoke-virtual {v2, v1, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1687
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-eqz v3, :cond_171

    const/16 v7, 0x8

    goto :goto_173

    :cond_171
    const/16 v7, 0xa

    .line 1690
    :goto_173
    invoke-direct {v0, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1691
    invoke-virtual {v9, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_17c
    return-object v9
.end method

.method private buildPreviewVideoView(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;ZLjava/util/List;)Landroid/view/View;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;",
            "Z",
            "Ljava/util/List<",
            "Landroid/widget/VideoView;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 1714
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->resolvePreviewVideoUri(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;)Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 1718
    :cond_8
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x11

    .line 1719
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setForegroundGravity(I)V

    .line 1720
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz p3, :cond_19

    const/16 v3, 0xa0

    goto :goto_1b

    :cond_19
    const/16 v3, 0xf0

    .line 1722
    :goto_1b
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1720
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1724
    new-instance v2, Landroid/widget/VideoView;

    invoke-direct {v2, p0}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    .line 1725
    invoke-virtual {v2, v0}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;)V

    .line 1726
    invoke-virtual {v2, p1}, Landroid/widget/VideoView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1727
    new-instance p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda61;

    invoke-direct {p1, p0, v2, v1, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda61;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/VideoView;Landroid/widget/FrameLayout;Z)V

    invoke-virtual {v2, p1}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 1729
    new-instance p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda62;

    invoke-direct {p1, p0, p2, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda62;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;Landroid/widget/FrameLayout;)V

    invoke-virtual {v2, p1}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 1735
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1738
    invoke-interface {p4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1
.end method

.method private buildRestartBadge()Landroid/widget/TextView;
    .registers 9

    .line 2457
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41280000    # 10.5f

    const/4 v2, 0x2

    .line 2458
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2459
    const-string v1, "sans-serif-medium"

    const/4 v3, 0x1

    invoke-static {v1, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2460
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->onRestartPending:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, 0x11

    .line 2461
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x0

    .line 2462
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/16 v3, 0x12

    .line 2463
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 2464
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setMinHeight(I)V

    const/4 v4, 0x5

    .line 2465
    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v5, v1, v6, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2466
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2467
    iget-object v6, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->restartPending:I

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v6, 0x9

    .line 2468
    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2469
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    iget-object v7, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v7, v7, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->windowBackground:I

    invoke-virtual {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2470
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2471
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 2472
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 2473
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setImportantForAccessibility(I)V

    const/16 v1, 0x8

    .line 2474
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2475
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 2476
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    const v3, 0x800035

    const/4 v5, -0x2

    invoke-direct {v1, v5, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 2477
    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/4 v2, 0x3

    .line 2478
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    iput p0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 2479
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildRestartButton()Landroid/view/View;
    .registers 6

    .line 2382
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_restart_action:I

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v0

    .line 2383
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2384
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x30

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2385
    new-instance v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$5;

    invoke-direct {v2, p0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$5;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/Context;)V

    iput-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    .line 2433
    invoke-virtual {v2, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2434
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    const/16 v3, 0x18

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRippleDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2436
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 2447
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    new-instance v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda78;

    invoke-direct {v2, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda78;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2448
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2450
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRestartBadge()Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartBadgeView:Landroid/widget/TextView;

    .line 2451
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 2452
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges;->pendingCount()I

    move-result v0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyRestartPendingCount(IZ)V

    return-object v1
.end method

.method private buildRippleDrawable(I)Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 5312
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, -0x1

    .line 5313
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p1

    .line 5314
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 5315
    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->pressedOverlay:I

    .line 5316
    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private buildRootScreen()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;
    .registers 9

    .line 4169
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->features:Ljava/util/List;

    new-instance v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda72;

    invoke-direct {v5, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda72;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    new-instance v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda73;

    invoke-direct {v6, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda73;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    new-instance v7, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda75;

    invoke-direct {v7, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda75;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    const-string v2, "Jason Wu (jasonwu1994)"

    const-string v3, "vortexnode"

    const-string v4, "4.20.0"

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createRootScreen(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;

    move-result-object p0

    return-object p0
.end method

.method private static buildRootSections(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;",
            ">;",
            "Ljava/util/List<",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;",
            ">;",
            "Ljava/util/List<",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;",
            ">;",
            "Ljava/util/List<",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;",
            ">;)",
            "Ljava/util/List<",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;",
            ">;"
        }
    .end annotation

    .line 4272
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4274
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    sget v2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_section_features:I

    .line 4275
    invoke-static {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 4274
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4277
    new-instance p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_section_preferences:I

    .line 4278
    invoke-static {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 4277
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4280
    new-instance p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    sget p2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_section_about:I

    .line 4281
    invoke-static {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 4280
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4283
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3f

    .line 4284
    new-instance p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    const-string p1, ""

    invoke-direct {p0, p1, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;-><init>(Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3f
    return-object v0
.end method

.method private buildRowSummary(Ljava/lang/String;Z)Landroid/widget/TextView;
    .registers 9

    .line 4964
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4965
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->summaryTextColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41580000    # 13.5f

    const/4 v2, 0x2

    .line 4966
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const v1, 0x3f8ccccd    # 1.1f

    const/4 v3, 0x0

    .line 4967
    invoke-virtual {v0, v3, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 4968
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x4

    .line 4971
    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 4972
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4973
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4974
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_36

    const/16 v1, 0x8

    goto :goto_37

    :cond_36
    const/4 v1, 0x0

    :goto_37
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    if-nez p2, :cond_44

    .line 4975
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isLikelyMonospace(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_43

    goto :goto_44

    :cond_43
    return-object v0

    .line 4976
    :cond_44
    :goto_44
    sget-object p0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p0, 0x41400000    # 12.0f

    .line 4977
    invoke-virtual {v0, v2, p0}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 p0, 0x3f800000    # 1.0f

    .line 4978
    invoke-virtual {v0, v3, p0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-object v0
.end method

.method private buildRowTextColumn(Z)Landroid/widget/LinearLayout;
    .registers 7

    .line 4916
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 4917
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4918
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v1, v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v2, 0x10

    .line 4922
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 4923
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p1, :cond_20

    .line 4924
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    goto :goto_21

    :cond_20
    move p0, v4

    :goto_21
    invoke-virtual {v0, v4, v4, p0, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private buildRowTitle(Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .registers 3

    const/4 v0, 0x0

    .line 4929
    invoke-direct {p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowTitle(Ljava/lang/CharSequence;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method private buildRowTitle(Ljava/lang/CharSequence;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Landroid/widget/TextView;
    .registers 7

    .line 4934
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4935
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x2

    const/high16 v2, 0x41800000    # 16.0f

    .line 4936
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 4937
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->mediumTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 4938
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_64

    .line 4941
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->hasHighlightDot()Z

    move-result p2

    if-eqz p2, :cond_64

    if-eqz p1, :cond_64

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-lez p2, :cond_64

    .line 4942
    new-instance p2, Landroid/text/SpannableStringBuilder;

    invoke-direct {p2, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 4943
    const-string p1, "\u00a0\u25cf"

    invoke-virtual {p2, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 4944
    invoke-virtual {p2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 4945
    invoke-virtual {p2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    .line 4946
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->highlightDot:I

    invoke-direct {v2, p0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 p0, 0x21

    invoke-virtual {p2, v2, p1, v1, p0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 4951
    new-instance v2, Landroid/text/style/RelativeSizeSpan;

    const v3, 0x3f8a3d71    # 1.08f

    invoke-direct {v2, v3}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {p2, v2, p1, v1, p0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 4956
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0

    .line 4958
    :cond_64
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private buildSearchPill()Landroid/view/View;
    .registers 10

    .line 2303
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 2304
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2305
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2307
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x34

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v1, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2308
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2309
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v2, v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->surface:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2310
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2311
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    new-instance v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$3;

    invoke-direct {v2, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$3;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 2325
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 2326
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2328
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v0, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    const/16 v4, 0x11

    invoke-direct {p0, v4, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildToolbarIcon(II)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v4, 0x2

    .line 2329
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImportantForAccessibility(I)V

    .line 2330
    iget-object v5, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x18

    invoke-direct {p0, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v7

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2332
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    .line 2333
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2334
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2335
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v6, v1, v3, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 2336
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v3, v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2337
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v3, v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 2338
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v0, v4, v3}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 2339
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    sget v3, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_search_hint:I

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2340
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    const v3, 0x10000003

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 2341
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    const v3, 0x80001

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 2343
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    new-instance v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda81;

    invoke-direct {v3, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda81;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 2350
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    new-instance v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$4;

    invoke-direct {v3, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$4;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2364
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2367
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v0, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    const/4 v1, 0x6

    invoke-direct {p0, v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildToolbarIcon(II)Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchClearButton:Landroid/widget/ImageView;

    const/16 v1, 0x14

    .line 2368
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRippleDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2369
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchClearButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 2370
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchClearButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 2371
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchClearButton:Landroid/widget/ImageView;

    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_search_clear:I

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2372
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchClearButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2373
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchClearButton:Landroid/widget/ImageView;

    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda82;

    invoke-direct {v1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda82;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2377
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchClearButton:Landroid/widget/ImageView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x28

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2378
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private buildSearchToggleButton()Landroid/view/View;
    .registers 3

    .line 2284
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v0, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    const/16 v1, 0x11

    invoke-direct {p0, v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildToolbarIcon(II)Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchToggleButton:Landroid/widget/ImageView;

    const/16 v1, 0x18

    .line 2285
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRippleDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2286
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchToggleButton:Landroid/widget/ImageView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 2287
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchToggleButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 2288
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_search_hint:I

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v0

    .line 2289
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchToggleButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2290
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchToggleButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 2291
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchToggleButton:Landroid/widget/ImageView;

    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda8;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2299
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchToggleButton:Landroid/widget/ImageView;

    return-object p0
.end method

.method private buildSectionColumn()Landroid/widget/LinearLayout;
    .registers 5

    .line 4832
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 4833
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4834
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x12

    .line 4837
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 4838
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildSectionSummary(Ljava/lang/String;Z)Landroid/widget/TextView;
    .registers 8

    .line 5000
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5001
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5002
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41600000    # 14.0f

    const/4 v2, 0x2

    .line 5003
    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 5004
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x10

    .line 5007
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 5008
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/16 v3, 0xa

    .line 5009
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 5010
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 5011
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3e

    const/16 v1, 0x8

    goto :goto_3f

    :cond_3e
    const/4 v1, 0x0

    :goto_3f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    if-nez p2, :cond_4c

    .line 5012
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isLikelyMonospace(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4b

    goto :goto_4c

    :cond_4b
    return-object v0

    .line 5013
    :cond_4c
    :goto_4c
    sget-object p0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p0, 0x41400000    # 12.0f

    .line 5014
    invoke-virtual {v0, v2, p0}, Landroid/widget/TextView;->setTextSize(IF)V

    return-object v0
.end method

.method private buildSectionTitle(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 5

    .line 4984
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4985
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4986
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget p1, p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    .line 4987
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 4988
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->mediumTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 4989
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x10

    .line 4992
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 4993
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/16 v1, 0x8

    .line 4994
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 4995
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildSegmentBackground(IIZ)Landroid/graphics/drawable/Drawable;
    .registers 11

    .line 4877
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    if-eqz p3, :cond_7

    iget p3, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->advancedContainer:I

    goto :goto_9

    :cond_7
    iget p3, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->surface:I

    :goto_9
    move v1, p3

    .line 4878
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SegmentShapeDrawable;

    iget-object p3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget p3, p3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    const v2, 0x3db851ec    # 0.09f

    .line 4880
    invoke-static {v1, p3, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendColors(IIF)I

    move-result v2

    .line 4881
    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->segmentRadii(II)[F

    move-result-object v3

    const/16 p1, 0x18

    .line 4882
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p1

    int-to-float v4, p1

    const-wide/16 v5, 0xc8

    invoke-direct/range {v0 .. v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SegmentShapeDrawable;-><init>(II[FFJ)V

    .line 4884
    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    iget-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget p2, p2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    const p3, 0x3d4ccccd    # 0.05f

    .line 4885
    invoke-direct {p0, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendAlpha(IF)I

    move-result p0

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    const/4 p2, 0x0

    invoke-direct {p1, p0, v0, p2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private buildSegmentList()Landroid/widget/LinearLayout;
    .registers 4

    .line 4843
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    .line 4844
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4845
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildStatusCard(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)Landroid/widget/LinearLayout;
    .registers 6

    .line 5020
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 5021
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 5022
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 5023
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toneBackground(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 p1, 0x18

    .line 5024
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 5025
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0x12

    .line 5026
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x10

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 5027
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xc

    .line 5030
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 5031
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildStatusSummary(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)Landroid/widget/TextView;
    .registers 7

    .line 5047
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5048
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5049
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toneSummaryColor(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41600000    # 14.0f

    const/4 v1, 0x2

    .line 5050
    invoke-virtual {v0, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 5051
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {p2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x4

    .line 5054
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    iput v2, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 5055
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 5056
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2f

    const/16 p2, 0x8

    goto :goto_30

    :cond_2f
    const/4 p2, 0x0

    :goto_30
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 5057
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isLikelyMonospace(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_43

    .line 5058
    sget-object p0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p0, 0x41400000    # 12.0f

    .line 5059
    invoke-virtual {v0, v1, p0}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_43
    return-object v0
.end method

.method private buildStatusTitle(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)Landroid/widget/TextView;
    .registers 4

    .line 5036
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5037
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5038
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toneTitleColor(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x2

    const/high16 p2, 0x41800000    # 16.0f

    .line 5039
    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 5040
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->mediumTypeface()Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 5041
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_25

    const/16 p0, 0x8

    goto :goto_26

    :cond_25
    const/4 p0, 0x0

    :goto_26
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setVisibility(I)V

    return-object v0
.end method

.method private buildToolbar()Landroid/view/View;
    .registers 9

    .line 2214
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 2215
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2216
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2217
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v3, v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->windowBackground:I

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 2218
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x38

    .line 2220
    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2218
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2221
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2223
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildBackButton()Landroid/view/View;

    move-result-object v0

    .line 2225
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    .line 2226
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v4, v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2227
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    const/4 v4, 0x2

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-virtual {v3, v4, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2228
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2229
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2230
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2231
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 2232
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 2233
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2238
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarActionsView:Landroid/widget/LinearLayout;

    .line 2239
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2240
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarActionsView:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2244
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarSearchArea:Landroid/widget/FrameLayout;

    .line 2245
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v1, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2249
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarLeadingRow:Landroid/widget/LinearLayout;

    .line 2250
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2251
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarLeadingRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2252
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarLeadingRow:Landroid/widget/LinearLayout;

    const/16 v4, 0x30

    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    invoke-virtual {v3, v1, v1, v6, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2253
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarLeadingRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2254
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarLeadingRow:Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2255
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarLeadingRow:Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarActionsView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2256
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarSearchArea:Landroid/widget/FrameLayout;

    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarLeadingRow:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2258
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarSearchArea:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSearchPill()Landroid/view/View;

    move-result-object v1

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x2c

    .line 2259
    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    invoke-direct {v3, v5, v6, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 2258
    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2261
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarSearchArea:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSearchToggleButton()Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 2262
    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    const v5, 0x800015

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 2261
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2263
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarSearchArea:Landroid/widget/FrameLayout;

    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda33;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 2270
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarSearchArea:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2271
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRestartButton()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2272
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private buildToolbarActionButton(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToolbarAction;)Landroid/view/View;
    .registers 6

    .line 3946
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$9;

    invoke-direct {v0, p0, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$9;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/Context;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToolbarAction;)V

    .line 3979
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToolbarAction;->getContentDescription()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 3980
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x30

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x18

    .line 3981
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRippleDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3983
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToolbarAction;->getContentDescription()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 3985
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda106;

    invoke-direct {v1, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda106;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToolbarAction;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private buildToolbarIcon(II)Landroid/widget/ImageView;
    .registers 4

    .line 2276
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 2278
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 2277
    invoke-static {p1, p2, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesIcons;->create(IIF)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2279
    sget-object p0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    return-object v0
.end method

.method private buildTrailingValue(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 4

    .line 5075
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5076
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5077
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget p1, p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x2

    const/high16 v1, 0x41580000    # 13.5f

    .line 5078
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 5079
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->mediumTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x10

    .line 5080
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x1

    .line 5081
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 5082
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 p1, 0xa0

    .line 5083
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setMaxWidth(I)V

    return-object v0
.end method

.method private cancelDeferredRender()V
    .registers 2

    .line 3413
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    goto :goto_d

    :cond_5
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    :goto_d
    if-eqz v0, :cond_14

    .line 3415
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->deferredRenderRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_14
    return-void
.end method

.method private cancelOfflineSpeechLanguageQuery()V
    .registers 2

    .line 3260
    iget v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryGeneration:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryGeneration:I

    .line 3261
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->cancelOfflineSpeechLanguageQueryTimeout()V

    .line 3262
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->destroyOfflineSpeechRecognizer()V

    return-void
.end method

.method private cancelOfflineSpeechLanguageQueryTimeout()V
    .registers 3

    .line 3266
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryTimeoutRunnable:Ljava/lang/Runnable;

    if-nez v0, :cond_5

    return-void

    .line 3269
    :cond_5
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenRefreshHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 3270
    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryTimeoutRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method private cancelScheduledScreenRefresh()V
    .registers 2

    .line 4092
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenRefreshHandler:Landroid/os/Handler;

    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenRefreshRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private coldRestartGboard(Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2588
    :try_start_0
    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2590
    invoke-static {v0}, Landroid/content/Intent;->makeRestartActivityTask(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    .line 2591
    const-string v1, "dev.jason.gboardpatches.extension.extra.PATCHES_NAVIGATION_PATH"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 2592
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 2593
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x0

    .line 2594
    invoke-static {p1}, Ljava/lang/System;->exit(I)V
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    return-void

    :catchall_1f
    move-exception p1

    .line 2596
    const-string p2, "Failed to cold restart Gboard"

    invoke-direct {p0, p2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->handleRestartFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private completeOfflineSpeechLanguageQuery(ILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;)V
    .registers 4

    .line 3249
    iget v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryGeneration:I

    if-eq p1, v0, :cond_5

    return-void

    :cond_5
    add-int/lit8 v0, v0, 0x1

    .line 3252
    iput v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryGeneration:I

    .line 3253
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->cancelOfflineSpeechLanguageQueryTimeout()V

    .line 3254
    iput-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguages:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

    .line 3255
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->destroyOfflineSpeechRecognizer()V

    .line 3256
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->renderCurrentScreenSafely()V

    return-void
.end method

.method private configureSystemBarsAppearance(Landroid/view/Window;)V
    .registers 5

    if-eqz p1, :cond_33

    .line 2122
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    if-nez p0, :cond_7

    goto :goto_33

    .line 2125
    :cond_7
    iget-boolean p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->nightMode:Z

    .line 2126
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1f

    .line 2127
    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_1f

    const/16 v1, 0x18

    if-nez p0, :cond_1b

    move v2, v1

    goto :goto_1c

    :cond_1b
    const/4 v2, 0x0

    .line 2131
    :goto_1c
    invoke-interface {v0, v2, v1}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 2135
    :cond_1f
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 2136
    invoke-virtual {p1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    const/16 v1, 0x2010

    if-nez p0, :cond_2e

    or-int/lit16 p0, v0, 0x2010

    goto :goto_30

    :cond_2e
    not-int p0, v1

    and-int/2addr p0, v0

    .line 2141
    :goto_30
    invoke-virtual {p1, p0}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_33
    :goto_33
    return-void
.end method

.method private configureWindow()V
    .registers 4

    .line 2096
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 2097
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 2099
    :cond_d
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 2100
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_1b

    const/4 v1, 0x0

    .line 2101
    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 2104
    :cond_1b
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->windowBackground:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 2105
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->windowBackground:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 2107
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->configureSystemBarsAppearance(Landroid/view/Window;)V

    return-void
.end method

.method private consumeRequestedScrollPositionOnNextScreenApply()I
    .registers 3

    .line 4064
    iget v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestedScrollYOnNextScreenApply:I

    const/4 v1, -0x1

    .line 4065
    iput v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestedScrollYOnNextScreenApply:I

    return v0
.end method

.method private static containsEffect(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition<",
            "**>;",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;",
            ")Z"
        }
    .end annotation

    .line 3518
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;->getEffects()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Effect;

    .line 3519
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Effect;->getKind()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;

    move-result-object v0

    if-ne v0, p1, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method private createCommandRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;)Landroid/view/View;
    .registers 8

    .line 4599
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildBaseRow()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 4600
    invoke-direct {p0, v1, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->addLeadingIcon(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)V

    const/4 v0, 0x1

    .line 4601
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowTextColumn(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 4602
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;->getDecoration()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowTitle(Ljava/lang/CharSequence;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Landroid/widget/TextView;

    move-result-object v2

    .line 4603
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;->getSummary()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowSummary(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 4604
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4605
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4606
    invoke-direct {p0, v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->addPreviewBelowSummary(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)V

    .line 4607
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v4, 0x0

    .line 4608
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;->isEnabled()Z

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->bindActionRowState(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Z)V

    .line 4609
    new-instance p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda76;

    invoke-direct {p0, v0, v1, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda76;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;)V

    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private createDangerRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DangerRow;)Landroid/view/View;
    .registers 4

    .line 4618
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createCommandRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;)Landroid/view/View;

    move-result-object v0

    .line 4619
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda1;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/view/View;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DangerRow;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private createDetailRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;)Landroid/view/View;
    .registers 6

    .line 4587
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildDetailRowContainer()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 4588
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;->getDecoration()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowTitle(Ljava/lang/CharSequence;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Landroid/widget/TextView;

    move-result-object v1

    .line 4589
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;->getSummary()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;->isMonospace()Z

    move-result v3

    invoke-direct {p0, v2, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowSummary(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    .line 4590
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4591
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4592
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;->isEnabled()Z

    move-result v3

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->primaryTextColor(Z)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4593
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;->isEnabled()Z

    move-result v1

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->secondaryTextColor(Z)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4594
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;->isEnabled()Z

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    return-object v0
.end method

.method private createIcon(II)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 5121
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p1, p2, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesIcons;->create(IIF)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private createNavigationRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;)Landroid/view/View;
    .registers 9

    .line 4453
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->getDecoration()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 4454
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->getEntryToggle()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;

    move-result-object v1

    if-eqz v1, :cond_15

    .line 4455
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->getEntryToggle()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createSplitNavigationRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 4457
    :cond_15
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildBaseRow()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 4458
    invoke-direct {p0, v1, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->addLeadingIcon(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)V

    const/4 v0, 0x1

    .line 4459
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowTextColumn(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 4460
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->getDecoration()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowTitle(Ljava/lang/CharSequence;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Landroid/widget/TextView;

    move-result-object v2

    .line 4461
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->getSummary()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowSummary(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 4462
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4463
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4464
    invoke-direct {p0, v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->addPreviewBelowSummary(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)V

    .line 4465
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4467
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->getTrailingText()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    if-eqz v0, :cond_6a

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->getTrailingText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6a

    .line 4468
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->getTrailingText()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildTrailingValue(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v5, 0xa

    .line 4469
    invoke-direct {p0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->trailingLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v6, v0

    goto :goto_6b

    :cond_6a
    move-object v6, v4

    .line 4472
    :goto_6b
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->shouldShowChevron()Z

    move-result v0

    if-eqz v0, :cond_78

    .line 4473
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildChevronView()Landroid/widget/ImageView;

    move-result-object v4

    .line 4474
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4476
    :cond_78
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->isEnabled()Z

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->bindActionRowState(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Z)V

    if-eqz v6, :cond_91

    .line 4478
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_8b

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_8e

    :cond_8b
    const p0, 0x3ec28f5c    # 0.38f

    :goto_8e
    invoke-virtual {v6, p0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 4480
    :cond_91
    new-instance p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda38;

    invoke-direct {p0, v0, v1, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda38;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;)V

    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method static createRootScreen(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;",
            "Ljava/util/List<",
            "+",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Runnable;",
            "Ljava/lang/Runnable;",
            "Ljava/lang/Runnable;",
            ")",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;"
        }
    .end annotation

    .line 4189
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 4191
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_e

    const/4 v3, 0x0

    goto :goto_12

    .line 4193
    :cond_e
    invoke-interface {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 4194
    :goto_12
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_6b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;

    .line 4195
    new-instance v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;

    .line 4197
    invoke-interface {v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->getEntryTitle()Ljava/lang/String;

    move-result-object v7

    .line 4198
    invoke-interface {v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->getEntrySummary()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda14;

    invoke-direct {v9, v4, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda14;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V

    invoke-direct {v6, v7, v8, v5, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 4201
    invoke-static {v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardNewSettingsHighlight;->isFeatureHighlighted(Landroid/content/Context;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)Z

    move-result v7

    .line 4202
    invoke-interface {v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->getEntryIcon()I

    move-result v8

    if-nez v8, :cond_41

    if-eqz v7, :cond_5f

    .line 4203
    :cond_41
    new-instance v8, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    invoke-direct {v8}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;-><init>()V

    .line 4205
    invoke-interface {v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->getEntryIcon()I

    move-result v9

    if-eqz v9, :cond_57

    .line 4206
    invoke-interface {v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->getEntryIcon()I

    move-result v9

    invoke-interface {v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->getEntryTone()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->leadingIcon(ILjava/lang/String;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    :cond_57
    if-eqz v7, :cond_5c

    .line 4209
    invoke-virtual {v8, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->highlightDot(Z)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    .line 4211
    :cond_5c
    invoke-virtual {v6, v8}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->setDecoration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;

    .line 4213
    :cond_5f
    instance-of v4, v4, Ldev/jason/gboardpatches/extension/settings/GboardSupportCoffeeFeature;

    if-eqz v4, :cond_67

    .line 4214
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 4216
    :cond_67
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 4219
    :cond_6b
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 4221
    new-instance v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;

    sget v4, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_language_title:I

    .line 4222
    invoke-static {v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v7

    sget v4, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_language_summary:I

    .line 4223
    invoke-static {v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v8

    .line 4224
    invoke-static {v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->currentLanguageLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda15;

    invoke-direct {v11, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda15;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V

    const/4 v10, 0x1

    invoke-direct/range {v6 .. v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)V

    new-instance p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;-><init>()V

    const/16 v4, 0x10

    .line 4228
    const-string v7, "slate"

    invoke-virtual {p0, v4, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->leadingIcon(ILjava/lang/String;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object p0

    .line 4227
    invoke-virtual {v6, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;->setDecoration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;

    move-result-object p0

    .line 4221
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4229
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 4231
    new-instance v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;

    sget v6, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_about_author_title:I

    .line 4232
    invoke-static {v3, v6}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v9, p5

    invoke-direct {v4, v6, p2, v5, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;ZLjava/lang/Runnable;)V

    new-instance v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    invoke-direct {v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;-><init>()V

    const/16 v8, 0xc

    .line 4237
    invoke-virtual {v6, v8, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->leadingIcon(ILjava/lang/String;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object v6

    .line 4236
    invoke-virtual {v4, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;->setDecoration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;

    move-result-object v4

    .line 4231
    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p3, :cond_e9

    .line 4238
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_e9

    .line 4239
    new-instance v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;

    sget v6, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_about_adapted_by_title:I

    .line 4240
    invoke-static {v3, v6}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v8, p6

    invoke-direct {v4, v6, p3, v5, v8}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;ZLjava/lang/Runnable;)V

    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    invoke-direct {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;-><init>()V

    const/4 v6, 0x7

    .line 4246
    invoke-virtual {v0, v6, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->leadingIcon(ILjava/lang/String;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object v0

    .line 4245
    invoke-virtual {v4, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;->setDecoration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;

    move-result-object v0

    .line 4239
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4248
    :cond_e9
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;

    sget v4, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_about_patch_version_title:I

    .line 4249
    invoke-static {v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v6, p4

    move-object/from16 v8, p7

    invoke-direct {v0, v4, v6, v5, v8}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;ZLjava/lang/Runnable;)V

    new-instance v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    invoke-direct {v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;-><init>()V

    const/16 v5, 0xf

    .line 4255
    invoke-virtual {v4, v5, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->leadingIcon(ILjava/lang/String;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object v4

    .line 4254
    invoke-virtual {v0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;->setDecoration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;

    move-result-object v0

    .line 4248
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4256
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_activity_title:I

    invoke-static {v3, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    .line 4257
    new-instance v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;

    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_header_badge:I

    .line 4259
    invoke-static {v3, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_header_summary:I

    .line 4261
    invoke-static {v3, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v8

    .line 4262
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v9

    .line 4263
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    invoke-static {v3, v1, p1, p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRootSections(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    move-object v7, v5

    invoke-direct/range {v4 .. v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    return-object v4
.end method

.method private createRowView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Landroid/view/View;
    .registers 10

    .line 4365
    instance-of v0, p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CustomViewRow;

    if-eqz v0, :cond_f

    check-cast p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CustomViewRow;

    .line 4366
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CustomViewRow;->getViewFactory()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CustomViewFactory;

    move-result-object p1

    invoke-interface {p1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CustomViewFactory;->create(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 4368
    :cond_f
    instance-of v0, p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;

    if-eqz v0, :cond_1a

    check-cast p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;

    .line 4369
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createToggleRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 4371
    :cond_1a
    instance-of v0, p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;

    if-eqz v0, :cond_25

    check-cast p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;

    .line 4372
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createNavigationRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 4374
    :cond_25
    instance-of v0, p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;

    if-eqz v0, :cond_30

    check-cast p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;

    .line 4375
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createSelectorRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 4377
    :cond_30
    instance-of v0, p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;

    if-eqz v0, :cond_3b

    check-cast p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;

    .line 4378
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createDetailRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 4380
    :cond_3b
    instance-of v0, p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DangerRow;

    if-eqz v0, :cond_46

    check-cast p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DangerRow;

    .line 4381
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createDangerRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DangerRow;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 4383
    :cond_46
    instance-of v0, p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;

    if-eqz v0, :cond_51

    check-cast p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;

    .line 4384
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createCommandRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 4386
    :cond_51
    instance-of v0, p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;

    if-eqz v0, :cond_80

    check-cast p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;

    .line 4387
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;

    .line 4389
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    .line 4390
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;->getSummary()Ljava/lang/String;

    move-result-object v2

    .line 4391
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;->isEnabled()Z

    move-result v3

    .line 4392
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;->isChecked()Z

    move-result v4

    .line 4393
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;->getToggleAction()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleAction;

    move-result-object v5

    .line 4394
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;->getPreviewSpec()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;

    move-result-object v6

    invoke-direct/range {v0 .. v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;ZZLdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleAction;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V

    .line 4395
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;->getDecoration()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->setDecoration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;

    .line 4396
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createToggleRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 4398
    :cond_80
    instance-of v0, p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;

    if-eqz v0, :cond_c9

    check-cast p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;

    .line 4399
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;->shouldShowChevron()Z

    move-result v0

    if-eqz v0, :cond_ab

    .line 4400
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;

    .line 4401
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    .line 4402
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;->getSummary()Ljava/lang/String;

    move-result-object v3

    .line 4404
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;->isEnabled()Z

    move-result v5

    .line 4405
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;->getAction()Ljava/lang/Runnable;

    move-result-object v6

    .line 4406
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;->getPreviewSpec()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;

    move-result-object v7

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V

    .line 4400
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createNavigationRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 4408
    :cond_ab
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;

    .line 4409
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    .line 4410
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;->getSummary()Ljava/lang/String;

    move-result-object v2

    .line 4411
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;->isEnabled()Z

    move-result v3

    .line 4412
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;->getAction()Ljava/lang/Runnable;

    move-result-object v4

    .line 4413
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ActionRow;->getPreviewSpec()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;ZLjava/lang/Runnable;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V

    .line 4408
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createCommandRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 4415
    :cond_c9
    instance-of v0, p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$InfoRow;

    if-eqz v0, :cond_ed

    check-cast p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$InfoRow;

    .line 4416
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;

    .line 4417
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$InfoRow;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    .line 4418
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$InfoRow;->getSummary()Ljava/lang/String;

    move-result-object v2

    .line 4419
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$InfoRow;->isEnabled()Z

    move-result v3

    .line 4420
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$InfoRow;->getSummary()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isLikelyMonospace(Ljava/lang/String;)Z

    move-result p1

    invoke-direct {v0, v1, v2, v3, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)V

    .line 4416
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createDetailRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DetailRow;)Landroid/view/View;

    move-result-object p0

    return-object p0

    .line 4422
    :cond_ed
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported row type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private createSectionView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;)Landroid/view/View;
    .registers 10

    .line 4638
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getStyle()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SectionStyle;

    move-result-object v0

    sget-object v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SectionStyle;->FULL_BLEED:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SectionStyle;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_6f

    .line 4639
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4640
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4641
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4644
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getTitle()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_37

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_37

    .line 4645
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSectionTitle(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4647
    :cond_37
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getDescription()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_52

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_52

    .line 4648
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSectionSummary(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4650
    :cond_52
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;

    .line 4651
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createRowView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_5a

    :cond_6e
    return-object v0

    .line 4656
    :cond_6f
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getStyle()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SectionStyle;

    move-result-object v0

    sget-object v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SectionStyle;->ADVANCED:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SectionStyle;

    if-ne v0, v1, :cond_78

    goto :goto_79

    :cond_78
    move v2, v3

    .line 4657
    :goto_79
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSectionColumn()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 4658
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getTitle()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_98

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_98

    .line 4659
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSectionTitle(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4661
    :cond_98
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getDescription()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_b3

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b3

    .line 4662
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSectionSummary(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4664
    :cond_b3
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getItems()Ljava/util/List;

    move-result-object p1

    .line 4665
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_be

    return-object v0

    .line 4668
    :cond_be
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSegmentList()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 4669
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    :goto_c6
    if-ge v3, v4, :cond_ed

    .line 4671
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;

    .line 4672
    invoke-direct {p0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->createRowView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Landroid/view/View;

    move-result-object v6

    .line 4673
    invoke-direct {p0, v5, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->noteRenderedRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Landroid/view/View;)V

    .line 4674
    instance-of v7, v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CustomViewRow;

    if-eqz v7, :cond_dd

    .line 4675
    invoke-direct {p0, v6, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applySegmentGap(Landroid/view/View;I)V

    goto :goto_e0

    .line 4677
    :cond_dd
    invoke-direct {p0, v6, v3, v4, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applySegmentPosition(Landroid/view/View;IIZ)V

    .line 4679
    :goto_e0
    instance-of v5, v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SearchRow;

    if-eqz v5, :cond_e7

    invoke-direct {p0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applySearchFieldStyle(Landroid/view/View;)V

    .line 4680
    :cond_e7
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_c6

    .line 4682
    :cond_ed
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private createSelectorRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;)Landroid/view/View;
    .registers 9

    .line 4558
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildBaseRow()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 4559
    invoke-direct {p0, v1, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->addLeadingIcon(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)V

    const/4 v0, 0x1

    .line 4560
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowTextColumn(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 4561
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;->getDecoration()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowTitle(Ljava/lang/CharSequence;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Landroid/widget/TextView;

    move-result-object v2

    .line 4562
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;->getSummary()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowSummary(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 4563
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4564
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4565
    invoke-direct {p0, v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->addPreviewBelowSummary(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)V

    .line 4566
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4568
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;->getCurrentValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_53

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;->getCurrentValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_53

    .line 4569
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;->getCurrentValue()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildTrailingValue(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v4, 0x8

    .line 4570
    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->trailingLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_54

    :cond_53
    const/4 v0, 0x0

    :goto_54
    move-object v6, v0

    .line 4572
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildChevronView()Landroid/widget/ImageView;

    move-result-object v4

    .line 4573
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4574
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;->isEnabled()Z

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->bindActionRowState(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Z)V

    if-eqz v6, :cond_75

    .line 4576
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_6f

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_72

    :cond_6f
    const p0, 0x3ec28f5c    # 0.38f

    :goto_72
    invoke-virtual {v6, p0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 4578
    :cond_75
    new-instance p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda11;

    invoke-direct {p0, v0, v1, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda11;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;)V

    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private createSplitNavigationRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;)Landroid/view/View;
    .registers 14

    .line 4490
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildBaseRow()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    .line 4491
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4493
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4494
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 4495
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 4496
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v4, v5, v1, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v4, 0x48

    .line 4497
    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/4 v5, 0x1

    .line 4498
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 4499
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 4500
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRippleDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4501
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 4503
    iput v3, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 4504
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4505
    invoke-direct {p0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowTextColumn(Z)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 4506
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->getTitle()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->getDecoration()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object v10

    invoke-direct {p0, v9, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowTitle(Ljava/lang/CharSequence;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Landroid/widget/TextView;

    move-result-object v9

    .line 4507
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->getSummary()Ljava/lang/String;

    move-result-object v10

    invoke-direct {p0, v10, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowSummary(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v10

    .line 4508
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4509
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4510
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4511
    new-instance v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda6;

    invoke-direct {v6, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda6;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;)V

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4516
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4518
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 4519
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v2, v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    const v6, 0x3e99999a    # 0.3f

    invoke-direct {p0, v2, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendAlpha(IF)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 4520
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    const/16 v9, 0x24

    invoke-direct {p0, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v9

    invoke-direct {v2, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4521
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 4522
    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4524
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4525
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    .line 4526
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0xe

    .line 4527
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    invoke-virtual {p1, v2, v1, v6, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 4528
    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 4529
    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 4530
    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 4531
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRippleDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 4532
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 4533
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4535
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 4536
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4538
    new-instance v2, Landroid/widget/Switch;

    invoke-direct {v2, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 4539
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyMaterialSwitchStyle(Landroid/widget/Switch;)V

    .line 4540
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->isChecked()Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 4541
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->isEnabled()Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Switch;->setEnabled(Z)V

    .line 4542
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_f7

    goto :goto_fa

    :cond_f7
    const v8, 0x3ec28f5c    # 0.38f

    :goto_fa
    invoke-virtual {v2, v8}, Landroid/widget/Switch;->setAlpha(F)V

    .line 4543
    invoke-virtual {v2, v1}, Landroid/widget/Switch;->setFocusable(Z)V

    .line 4544
    invoke-virtual {v2, v1}, Landroid/widget/Switch;->setClickable(Z)V

    .line 4545
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4546
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p2, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda7;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;Landroid/widget/Switch;)V

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4553
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private createStatusBlockView(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusBlock;)Landroid/view/View;
    .registers 5

    .line 4631
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusBlock;->getTone()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildStatusCard(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 4632
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusBlock;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusBlock;->getTone()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildStatusTitle(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4633
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusBlock;->getSummary()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusBlock;->getTone()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildStatusSummary(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private createToggleRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;)Landroid/view/View;
    .registers 8

    .line 4426
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildBaseRow()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 4427
    invoke-direct {p0, v1, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->addLeadingIcon(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)V

    const/4 v0, 0x1

    .line 4428
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowTextColumn(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 4429
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->getDecoration()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowTitle(Ljava/lang/CharSequence;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;)Landroid/widget/TextView;

    move-result-object v2

    .line 4430
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->getSummary()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRowSummary(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    .line 4431
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4432
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4433
    invoke-direct {p0, v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->addPreviewBelowSummary(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)V

    .line 4434
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v0, v4

    .line 4436
    new-instance v4, Landroid/widget/Switch;

    invoke-direct {v4, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 4437
    invoke-virtual {v4, v0}, Landroid/widget/Switch;->setShowText(Z)V

    .line 4438
    invoke-direct {p0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyMaterialSwitchStyle(Landroid/widget/Switch;)V

    .line 4439
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->isChecked()Z

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/Switch;->setChecked(Z)V

    .line 4440
    new-instance v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda59;

    invoke-direct {v5, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda59;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;)V

    invoke-virtual {v4, v5}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4442
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->trailingLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4443
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->isEnabled()Z

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->bindSwitchRowState(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/Switch;Z)V

    .line 4444
    new-instance p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda60;

    invoke-direct {p0, v0, v1, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda60;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/LinearLayout;Landroid/widget/Switch;)V

    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private static currentLanguageLabel(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    .line 4331
    :cond_4
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettings;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 4332
    :goto_8
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->readLanguagePreference(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v0

    .line 4333
    const-string v1, "system"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 4334
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->nativeLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 4338
    :cond_19
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    .line 4336
    invoke-static {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->resolveEffectiveLanguageTag(Ljava/lang/String;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 4339
    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_language_system_value:I

    .line 4341
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->nativeLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 4339
    invoke-static {p0, v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->format(Landroid/content/Context;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private currentLocaleTag()Ljava/lang/String;
    .registers 2

    .line 3821
    :try_start_0
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    return-object p0

    .line 3823
    :catchall_16
    const-string p0, ""

    return-object p0
.end method

.method private currentScrollY()I
    .registers 1

    .line 4056
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p0

    return p0
.end method

.method private decodePreviewBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 4

    .line 1797
    :try_start_0
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_1e

    .line 1798
    :try_start_8
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_12

    if-eqz p0, :cond_11

    .line 1799
    :try_start_e
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_1e

    :cond_11
    return-object v0

    :catchall_12
    move-exception v0

    if-eqz p0, :cond_1d

    .line 1797
    :try_start_15
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_19

    goto :goto_1d

    :catchall_19
    move-exception p0

    :try_start_1a
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1d
    :goto_1d
    throw v0
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_1e

    :catchall_1e
    move-exception p0

    .line 1800
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to load preview asset: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GboardPatches"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private destroyOfflineSpeechRecognizer()V
    .registers 5

    .line 3274
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechRecognizer:Landroid/speech/SpeechRecognizer;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v1, 0x0

    .line 3278
    :try_start_6
    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_c

    .line 3282
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechRecognizer:Landroid/speech/SpeechRecognizer;

    return-void

    :catchall_c
    move-exception v0

    .line 3280
    :try_start_d
    const-string v2, "GboardPatches"

    const-string v3, "Failed to destroy on-device speech recognizer"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_17

    .line 3282
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechRecognizer:Landroid/speech/SpeechRecognizer;

    return-void

    :catchall_17
    move-exception v0

    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechRecognizer:Landroid/speech/SpeechRecognizer;

    .line 3283
    throw v0
.end method

.method private detachKeyboardPreviewSafely()V
    .registers 3

    .line 4154
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->keyboardPreviewController:Ldev/jason/gboardpatches/extension/settings/keyboardpreview/GboardKeyboardPreviewController;

    const/4 v1, 0x0

    .line 4155
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->keyboardPreviewController:Ldev/jason/gboardpatches/extension/settings/keyboardpreview/GboardKeyboardPreviewController;

    if-nez v0, :cond_8

    goto :goto_14

    .line 4158
    :cond_8
    :try_start_8
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/keyboardpreview/GboardKeyboardPreviewController;->detach()V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    return-void

    :catchall_c
    move-exception p0

    .line 4161
    :try_start_d
    const-string v0, "GboardPatches"

    const-string v1, "Failed to detach keyboard preview"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_14

    :catchall_14
    :goto_14
    return-void
.end method

.method private dp(I)I
    .registers 2

    int-to-float p1, p1

    .line 5331
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private enqueueScreenBuild(I)V
    .registers 4

    .line 3509
    :try_start_0
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenBuildExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda24;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_a
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_a} :catch_a

    :catch_a
    return-void
.end method

.method private ensureFeaturesInitialized()V
    .registers 4

    .line 3527
    iget-boolean v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->featuresInitialized:Z

    if-eqz v0, :cond_5

    return-void

    .line 3530
    :cond_5
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenBuildLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3531
    :try_start_8
    iget-boolean v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->featuresInitialized:Z

    if-eqz v1, :cond_e

    .line 3532
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_25

    return-void

    .line 3535
    :cond_e
    :try_start_e
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsFeatureRegistry;->features(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->features:Ljava/util/List;
    :try_end_14
    .catchall {:try_start_e .. :try_end_14} :catchall_1c

    .line 3541
    :try_start_14
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardNewSettingsHighlight;->ensureVersionFirstSeenRecorded(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 3542
    iput-boolean v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->featuresInitialized:Z

    .line 3543
    monitor-exit v0

    return-void

    :catchall_1c
    move-exception p0

    .line 3537
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Failed to resolve patches settings features"

    invoke-direct {v1, v2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catchall_25
    move-exception p0

    .line 3543
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_14 .. :try_end_27} :catchall_25

    throw p0
.end method

.method private static findMasterToggle(Ljava/util/List;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;",
            ">;)",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;"
        }
    .end annotation

    .line 3829
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3f

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    invoke-virtual {v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getItems()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_19

    goto :goto_3f

    .line 3832
    :cond_19
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getItems()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;

    .line 3833
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toggleActionOf(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleAction;

    move-result-object v0

    if-nez v0, :cond_30

    return-object v1

    .line 3836
    :cond_30
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->isMasterToggleExplicit()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_3e

    .line 3837
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3d

    goto :goto_3e

    :cond_3d
    return-object v1

    :cond_3e
    :goto_3e
    return-object p0

    :cond_3f
    :goto_3f
    return-object v1
.end method

.method private finishScreenApply()V
    .registers 3

    .line 3774
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->consumeRequestedScrollPositionOnNextScreenApply()I

    move-result v0

    if-ltz v0, :cond_9

    .line 3776
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->scrollContentToPositionAfterLayout(I)V

    .line 3778
    :cond_9
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->currentScrollY()I

    move-result v0

    const/16 v1, 0x18

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    if-le v0, v1, :cond_17

    const/4 v0, 0x1

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->updateToolbarChrome(Z)V

    .line 3779
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applySearchHighlight()V

    return-void
.end method

.method private static formatSliderValue(ILjava/lang/String;)Ljava/lang/String;
    .registers 3

    if-gtz p0, :cond_b

    if-eqz p1, :cond_b

    .line 935
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    return-object p1

    .line 938
    :cond_b
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private goBackOrFinish()V
    .registers 2

    .line 3039
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->navigateToRootIfNeeded()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 3042
    :cond_7
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->finish()V

    return-void
.end method

.method private handleCreateBinaryDocumentResult(ILandroid/content/Intent;)V
    .registers 5

    .line 1912
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingBinaryDocumentWrite:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingBinaryDocumentWrite;

    const/4 v1, 0x0

    .line 1913
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingBinaryDocumentWrite:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingBinaryDocumentWrite;

    const/4 v1, -0x1

    if-ne p1, v1, :cond_61

    if-eqz p2, :cond_61

    .line 1914
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_61

    if-nez v0, :cond_13

    goto :goto_61

    .line 1918
    :cond_13
    :try_start_13
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    const-string v1, "wt"

    invoke-virtual {p1, p2, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_21
    .catchall {:try_start_13 .. :try_end_21} :catchall_4f

    if-eqz p1, :cond_3c

    .line 1922
    :try_start_23
    iget-object p2, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingBinaryDocumentWrite;->data:[B

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 1923
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 1924
    iget-object p2, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingBinaryDocumentWrite;->completionAction:Ljava/lang/Runnable;

    if-eqz p2, :cond_34

    .line 1925
    iget-object p2, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingBinaryDocumentWrite;->completionAction:Ljava/lang/Runnable;

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V
    :try_end_34
    .catchall {:try_start_23 .. :try_end_34} :catchall_3a

    :cond_34
    if-eqz p1, :cond_61

    .line 1927
    :try_start_36
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_4f

    return-void

    :catchall_3a
    move-exception p2

    goto :goto_44

    .line 1920
    :cond_3c
    :try_start_3c
    new-instance p2, Ljava/io/IOException;

    const-string v0, "Content resolver returned null output stream"

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_44
    .catchall {:try_start_3c .. :try_end_44} :catchall_3a

    :goto_44
    if-eqz p1, :cond_4e

    .line 1918
    :try_start_46
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_4a

    goto :goto_4e

    :catchall_4a
    move-exception p1

    :try_start_4b
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4e
    :goto_4e
    throw p2
    :try_end_4f
    .catchall {:try_start_4b .. :try_end_4f} :catchall_4f

    :catchall_4f
    move-exception p1

    .line 1928
    const-string p2, "GboardPatches"

    const-string v0, "Failed to write selected binary document"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1929
    const-string p1, "Failed to export file."

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_61
    :goto_61
    return-void
.end method

.method private handleCreateTextDocumentResult(ILandroid/content/Intent;)V
    .registers 5

    .line 1879
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingTextDocumentWrite:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingTextDocumentWrite;

    const/4 v1, 0x0

    .line 1880
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingTextDocumentWrite:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingTextDocumentWrite;

    const/4 v1, -0x1

    if-ne p1, v1, :cond_38

    if-eqz p2, :cond_38

    .line 1881
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_38

    if-nez v0, :cond_13

    goto :goto_38

    .line 1886
    :cond_13
    :try_start_13
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iget-object p2, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingTextDocumentWrite;->text:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->writeTextDocument(Landroid/net/Uri;Ljava/lang/String;)V

    .line 1887
    iget-object p1, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingTextDocumentWrite;->completionAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_38

    .line 1888
    iget-object p1, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingTextDocumentWrite;->completionAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_25
    .catchall {:try_start_13 .. :try_end_25} :catchall_26

    return-void

    :catchall_26
    move-exception p1

    .line 1891
    const-string p2, "GboardPatches"

    const-string v0, "Failed to write selected document"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1892
    const-string p1, "Failed to export file."

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_38
    :goto_38
    return-void
.end method

.method private handleOpenBinaryDocumentResult(ILandroid/content/Intent;)V
    .registers 7

    .line 1934
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingBinaryDocumentReader:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;

    const/4 v1, 0x0

    .line 1936
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingBinaryDocumentReader:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;

    .line 1937
    iget v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingBinaryDocumentLimit:I

    const v2, 0x7fffffff

    .line 1938
    iput v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingBinaryDocumentLimit:I

    .line 1939
    invoke-static {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->selectedDocumentUri(Landroid/content/Intent;)Landroid/net/Uri;

    move-result-object p2

    const/4 v3, -0x1

    if-ne p1, v3, :cond_39

    if-eqz p2, :cond_39

    if-nez v0, :cond_18

    goto :goto_39

    .line 1943
    :cond_18
    new-instance p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda98;

    invoke-direct {p1, p0, v1, p2, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda98;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;ILandroid/net/Uri;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;)V

    if-ne v1, v2, :cond_23

    .line 1956
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 1959
    :cond_23
    :try_start_23
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isFinishing()Z

    move-result p2

    if-nez p2, :cond_39

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isDestroyed()Z

    move-result p2

    if-nez p2, :cond_39

    iget-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->boundedDocumentExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p2, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_34
    .catchall {:try_start_23 .. :try_end_34} :catchall_35

    return-void

    :catchall_35
    move-exception p1

    .line 1961
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->reportBinaryDocumentReadFailure(Ljava/lang/Throwable;)V

    :cond_39
    :goto_39
    return-void
.end method

.method private handleOpenDocumentTreeResult(ILandroid/content/Intent;)V
    .registers 5

    .line 2026
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingDocumentTreeConsumer:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;

    const/4 v1, 0x0

    .line 2027
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingDocumentTreeConsumer:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;

    const/4 v1, -0x1

    if-ne p1, v1, :cond_43

    if-eqz p2, :cond_43

    .line 2028
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_43

    if-nez v0, :cond_13

    goto :goto_43

    .line 2032
    :cond_13
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 2033
    invoke-virtual {p2}, Landroid/content/Intent;->getFlags()I

    move-result p2

    and-int/lit8 v1, p2, 0x3

    and-int/lit8 p2, p2, 0x1

    if-nez p2, :cond_22

    goto :goto_43

    .line 2040
    :cond_22
    :try_start_22
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p2, p1, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    .line 2041
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;->accept(Ljava/lang/String;)V
    :try_end_30
    .catchall {:try_start_22 .. :try_end_30} :catchall_31

    return-void

    :catchall_31
    move-exception p1

    .line 2043
    const-string p2, "GboardPatches"

    const-string v0, "Failed to persist selected document tree"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2044
    const-string p1, "Unable to open file picker."

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_43
    :goto_43
    return-void
.end method

.method private handleOpenTextDocumentResult(ILandroid/content/Intent;)V
    .registers 5

    .line 1897
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingTextDocumentReader:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;

    const/4 v1, 0x0

    .line 1898
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingTextDocumentReader:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;

    .line 1899
    invoke-static {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->selectedDocumentUri(Landroid/content/Intent;)Landroid/net/Uri;

    move-result-object p2

    const/4 v1, -0x1

    if-ne p1, v1, :cond_2b

    if-eqz p2, :cond_2b

    if-nez v0, :cond_11

    goto :goto_2b

    .line 1904
    :cond_11
    :try_start_11
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->readTextDocument(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;->accept(Ljava/lang/String;)V
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_19

    return-void

    :catchall_19
    move-exception p1

    .line 1906
    const-string p2, "GboardPatches"

    const-string v0, "Failed to read selected document"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1907
    const-string p1, "Failed to import file."

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2b
    :goto_2b
    return-void
.end method

.method private handleRestartFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    .line 2650
    const-string v0, "GboardPatches"

    :try_start_2
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardRestartCrashRecoveryGuard;->restoreIfPending(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_d

    .line 2651
    const-string v1, "Failed to roll back Gboard restart guard"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d
    .catchall {:try_start_2 .. :try_end_d} :catchall_d

    .line 2657
    :catchall_d
    :cond_d
    :try_start_d
    invoke-static {v0, p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_10

    :catchall_10
    const/4 p1, 0x0

    .line 2661
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setRestartButtonPending(Z)V

    .line 2663
    :try_start_14
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showRestartFailure()V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    goto :goto_1e

    :catchall_18
    move-exception p0

    .line 2666
    :try_start_19
    const-string p1, "Failed to show Gboard restart error"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1e
    .catchall {:try_start_19 .. :try_end_1e} :catchall_1e

    :catchall_1e
    :goto_1e
    return-void
.end method

.method private hideSearchKeyboard()V
    .registers 4

    .line 2979
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    if-nez v0, :cond_5

    return-void

    .line 2982
    :cond_5
    const-class v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_19

    .line 2984
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 2986
    :cond_19
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->clearFocus()V

    return-void
.end method

.method private initializeFeaturesAndRenderSafely()V
    .registers 3

    .line 3432
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 3433
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->requestRender()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object v1

    .line 3432
    invoke-virtual {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z

    return-void
.end method

.method private installWindowInsetsHandling(Landroid/view/View;)V
    .registers 3

    .line 3369
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda54;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda54;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 3396
    invoke-virtual {p1}, Landroid/view/View;->requestApplyInsets()V

    return-void
.end method

.method private isLatestScreenBuild(I)Z
    .registers 2

    .line 3643
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object p0

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getRenderGeneration()I

    move-result p0

    if-ne p1, p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private isLikelyMonospace(Ljava/lang/String;)Z
    .registers 2

    if-eqz p1, :cond_54

    .line 5203
    const-string p0, "\n"

    .line 5204
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_54

    const-string p0, "|--"

    .line 5205
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "`--"

    .line 5206
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "\u251c\u2500"

    .line 5207
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "\u2514\u2500"

    .line 5208
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "\n  |"

    .line 5209
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "[PC]"

    .line 5210
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "[This device]"

    .line 5211
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "http://"

    .line 5212
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "https://"

    .line 5213
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_54

    :cond_52
    const/4 p0, 0x1

    return p0

    :cond_54
    const/4 p0, 0x0

    return p0
.end method

.method private isRecognitionServiceAvailable(Landroid/content/ComponentName;)Z
    .registers 6

    .line 3229
    const-string v0, "GboardPatches"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    move-result-object p0

    .line 3232
    iget-boolean v2, p0, Landroid/content/pm/ServiceInfo;->enabled:Z

    if-eqz v2, :cond_1b

    iget-object v2, p0, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_1b

    iget-object p0, p0, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-boolean p0, p0, Landroid/content/pm/ApplicationInfo;->enabled:Z
    :try_end_17
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_17} :catch_34
    .catchall {:try_start_3 .. :try_end_17} :catchall_1c

    if-eqz p0, :cond_1b

    const/4 p0, 0x1

    return p0

    :cond_1b
    return v1

    :catchall_1c
    move-exception p0

    .line 3240
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to inspect Speech Services recognition service: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3241
    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3240
    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1

    .line 3236
    :catch_34
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Speech Services recognition service is unavailable: "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3237
    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3236
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private static isRowChecked(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Z
    .registers 2

    .line 4717
    instance-of v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;

    if-eqz v0, :cond_b

    check-cast p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;

    .line 4718
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->isChecked()Z

    move-result p0

    return p0

    .line 4720
    :cond_b
    instance-of v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;

    if-eqz v0, :cond_16

    check-cast p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;

    .line 4721
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;->isChecked()Z

    move-result p0

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private isSearching()Z
    .registers 2

    .line 2773
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchFeature:Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

    if-eqz v0, :cond_14

    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 2774
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v0

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getCurrent()Ljava/lang/Object;

    move-result-object v0

    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchFeature:Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

    if-ne v0, p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private isShowingRootScreen()Z
    .registers 1

    .line 2763
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object p0

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getCurrent()Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method static isSupportedDeveloperOptionsTargetVersion(Ljava/lang/String;)Z
    .registers 2

    .line 526
    const-string v0, "18.5.4.993608717-release-arm64-v8a"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static isSupportedTargetPackage(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_35

    .line 530
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_35

    .line 533
    :cond_a
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_12

    return v1

    .line 536
    :cond_12
    const-string p1, "com.google.android.inputmethod.latin"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_34

    const-string p1, "gboardsamsung.com.google.android.inputmethod.latin"

    .line 537
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_34

    const-string p1, "com.google.android.inputmethod.latin.jason.dev"

    .line 538
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_34

    const-string p1, "dev.jason.com.google.android.inputmethod.latin"

    .line 539
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_33

    goto :goto_34

    :cond_33
    return v0

    :cond_34
    :goto_34
    return v1

    :cond_35
    :goto_35
    return v0
.end method

.method private synthetic lambda$buildAndApplyCurrentScreen$73(ILjava/lang/IllegalStateException;)V
    .registers 3

    .line 3565
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isLatestScreenBuild(I)Z

    move-result p1

    if-eqz p1, :cond_2c

    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 3566
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object p1

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->isFatal()Z

    move-result p1

    if-nez p1, :cond_2c

    .line 3567
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_19

    goto :goto_2c

    .line 3570
    :cond_19
    invoke-virtual {p2}, Ljava/lang/IllegalStateException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-nez p1, :cond_21

    move-object p1, p2

    goto :goto_25

    :cond_21
    invoke-virtual {p2}, Ljava/lang/IllegalStateException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    .line 3571
    :goto_25
    invoke-virtual {p2}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showFatalFallbackScreen(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2c
    :goto_2c
    return-void
.end method

.method private synthetic lambda$buildAndApplyCurrentScreen$74(ILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V
    .registers 9

    .line 3582
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_81

    .line 3584
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_81

    .line 3589
    :cond_e
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 3593
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getRefreshIntervalMs()J

    move-result-wide v1

    .line 3591
    invoke-static {p1, v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->renderReady(IJ)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object v1

    .line 3590
    invoke-virtual {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object v0

    .line 3594
    sget-object v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;->APPLY_RENDER:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;

    invoke-static {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->containsEffect(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;)Z

    move-result v1

    if-eqz v1, :cond_81

    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 3596
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v1

    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->isFatal()Z

    move-result v1

    if-eqz v1, :cond_31

    goto :goto_81

    .line 3600
    :cond_31
    :try_start_31
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyScreen(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;)V

    .line 3601
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z
    :try_end_37
    .catchall {:try_start_31 .. :try_end_37} :catchall_38

    return-void

    :catchall_38
    move-exception p2

    .line 3603
    const-string v0, "GboardPatches"

    const-string v1, "Failed to apply settings screen"

    invoke-static {v0, v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3607
    :try_start_40
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 3609
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->renderFailed(I)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object v3

    .line 3608
    invoke-virtual {v2, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object v2

    .line 3611
    sget-object v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;->APPLY_RECOVERY:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;

    invoke-static {v2, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->containsEffect(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;)Z

    move-result v2

    if-nez v2, :cond_53

    goto :goto_81

    .line 3616
    :cond_53
    invoke-direct {p0, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildFeatureErrorScreen(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;

    move-result-object p3

    .line 3619
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 3623
    invoke-virtual {p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getRefreshIntervalMs()J

    move-result-wide v3

    .line 3621
    invoke-static {p1, v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->recoveryReady(IJ)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object p1

    .line 3620
    invoke-virtual {v2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object p1

    .line 3624
    sget-object v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;->APPLY_RECOVERY:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;

    invoke-static {p1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->containsEffect(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$EffectKind;)Z

    move-result v2

    if-nez v2, :cond_6e

    goto :goto_81

    .line 3628
    :cond_6e
    invoke-direct {p0, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyScreen(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;)V

    .line 3629
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z
    :try_end_74
    .catchall {:try_start_40 .. :try_end_74} :catchall_75

    goto :goto_81

    :catchall_75
    move-exception p1

    .line 3631
    const-string p3, "Failed to apply feature error screen"

    invoke-static {v0, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3633
    :try_start_7b
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_7e

    .line 3636
    :catchall_7e
    invoke-direct {p0, v1, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showFatalFallbackScreen(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_81
    :goto_81
    return-void
.end method

.method private synthetic lambda$buildBackButton$63(Landroid/view/View;)V
    .registers 2

    .line 2715
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->goBackOrFinish()V

    return-void
.end method

.method private synthetic lambda$buildBottomSheetDialog$12(Landroid/app/Dialog;Landroid/content/DialogInterface;)V
    .registers 3

    .line 656
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->matchSheetWindow(Landroid/app/Dialog;)V

    return-void
.end method

.method private synthetic lambda$buildContentView$53(Landroid/view/View;IIII)V
    .registers 6

    const/16 p1, 0x18

    .line 2192
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p1

    if-le p3, p1, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->updateToolbarChrome(Z)V

    return-void
.end method

.method private synthetic lambda$buildMasterSwitchCard$75(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Landroid/widget/Switch;Landroid/view/View;)V
    .registers 4

    .line 3921
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->isEnabled()Z

    move-result p3

    if-eqz p3, :cond_12

    .line 3922
    invoke-virtual {p2}, Landroid/widget/Switch;->toggle()V

    .line 3923
    invoke-virtual {p2}, Landroid/widget/Switch;->isChecked()Z

    move-result p2

    const-string p3, "toggle master switch"

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runToggleInBackground(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;ZLjava/lang/String;)V

    :cond_12
    return-void
.end method

.method private synthetic lambda$buildPreviewButton$95(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V
    .registers 3

    .line 5184
    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showPreviewSheet(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V

    return-void
.end method

.method private synthetic lambda$buildPreviewButton$96(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;Landroid/view/View;)V
    .registers 4

    .line 5183
    new-instance p3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda68;

    invoke-direct {p3, p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda68;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V

    const-string p1, "show row preview"

    invoke-direct {p0, p1, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$buildPreviewMediaCard$46(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 3

    .line 1625
    const-string p2, "open preview viewer"

    invoke-direct {p0, p2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$buildPreviewVideoView$47(Landroid/widget/VideoView;Landroid/widget/FrameLayout;ZLandroid/media/MediaPlayer;)V
    .registers 5

    .line 1728
    invoke-direct {p0, p4, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->preparePreviewVideo(Landroid/media/MediaPlayer;Landroid/widget/VideoView;Landroid/widget/FrameLayout;Z)V

    return-void
.end method

.method private synthetic lambda$buildPreviewVideoView$48(Landroid/widget/FrameLayout;)V
    .registers 2

    .line 1732
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showPreviewVideoLoadError(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private synthetic lambda$buildPreviewVideoView$49(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;Landroid/widget/FrameLayout;Landroid/media/MediaPlayer;II)Z
    .registers 7

    .line 1730
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Failed to prepare preview video asset: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;->getAssetPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ", what="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ", extra="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "GboardPatches"

    invoke-static {p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1732
    new-instance p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda67;

    invoke-direct {p1, p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda67;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/FrameLayout;)V

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$buildRestartButton$59(Landroid/view/View;)Z
    .registers 3

    .line 2440
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 2441
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_10

    :catchall_10
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$buildRestartButton$60(Landroid/view/View;)V
    .registers 2

    .line 2447
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestGboardRestart()V

    return-void
.end method

.method private synthetic lambda$buildRootScreen$79()V
    .registers 2

    .line 4175
    const-string v0, "https://github.com/jasonwu1994"

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openExternalUrl(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$buildRootScreen$80()V
    .registers 2

    .line 4176
    const-string v0, "https://github.com/vortexnode"

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openExternalUrl(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$buildRootScreen$81()V
    .registers 2

    .line 4177
    const-string v0, "https://github.com/vortexnode/GboardSamsung"

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openExternalUrl(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$buildSearchPill$57(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 p1, 0x3

    if-ne p2, p1, :cond_8

    .line 2345
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->hideSearchKeyboard()V

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$buildSearchPill$58(Landroid/view/View;)V
    .registers 3

    .line 2374
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2375
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showSearchKeyboard()V

    return-void
.end method

.method private synthetic lambda$buildSearchToggleButton$56(Landroid/view/View;)V
    .registers 2

    .line 2292
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isSearching()Z

    move-result p1

    if-eqz p1, :cond_d

    .line 2293
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->hideSearchKeyboard()V

    .line 2294
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->navigateBack()Z

    return-void

    .line 2296
    :cond_d
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openSearch()V

    return-void
.end method

.method private synthetic lambda$buildToolbar$54()V
    .registers 2

    .line 2266
    iget v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchMorphProgress:F

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applySearchMorph(F)V

    return-void
.end method

.method private synthetic lambda$buildToolbar$55(Landroid/view/View;IIIIIIII)V
    .registers 10

    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-eq p4, p8, :cond_c

    .line 2266
    new-instance p2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda70;

    invoke-direct {p2, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda70;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_c
    return-void
.end method

.method private synthetic lambda$buildToolbarActionButton$76(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToolbarAction;Landroid/view/View;)V
    .registers 3

    .line 3985
    const-string p2, "handle toolbar action"

    .line 3986
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToolbarAction;->getAction()Ljava/lang/Runnable;

    move-result-object p1

    .line 3985
    invoke-direct {p0, p2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$createCommandRow$92(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;Landroid/view/View;)V
    .registers 4

    .line 4610
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 4611
    const-string p1, "handle command row"

    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$CommandRow;->getAction()Ljava/lang/Runnable;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_f
    return-void
.end method

.method private synthetic lambda$createDangerRow$93(Landroid/view/View;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DangerRow;Landroid/view/View;)V
    .registers 4

    .line 4620
    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_15

    .line 4622
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DangerRow;->getConfirmTitle()Ljava/lang/String;

    move-result-object p1

    .line 4623
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DangerRow;->getConfirmMessage()Ljava/lang/String;

    move-result-object p3

    .line 4624
    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$DangerRow;->getAction()Ljava/lang/Runnable;

    move-result-object p2

    .line 4621
    invoke-direct {p0, p1, p3, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showConfirmDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_15
    return-void
.end method

.method private synthetic lambda$createNavigationRow$88(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;Landroid/view/View;)V
    .registers 4

    .line 4481
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 4482
    const-string p1, "handle navigation row"

    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->getAction()Ljava/lang/Runnable;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_f
    return-void
.end method

.method static synthetic lambda$createRootScreen$82(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V
    .registers 2

    .line 4200
    invoke-interface {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->openRootEntry(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V

    return-void
.end method

.method static synthetic lambda$createRootScreen$83(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V
    .registers 1

    .line 4226
    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showLanguageDialog(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V

    return-void
.end method

.method private synthetic lambda$createSelectorRow$91(Landroid/widget/LinearLayout;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;Landroid/view/View;)V
    .registers 4

    .line 4579
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 4580
    const-string p1, "handle selector row"

    invoke-virtual {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;->getAction()Ljava/lang/Runnable;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_f
    return-void
.end method

.method private synthetic lambda$createSplitNavigationRow$89(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;Landroid/view/View;)V
    .registers 3

    .line 4512
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->isEnabled()Z

    move-result p2

    if-eqz p2, :cond_f

    .line 4513
    const-string p2, "navigate to feature"

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$NavigationRow;->getAction()Ljava/lang/Runnable;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_f
    return-void
.end method

.method private synthetic lambda$createSplitNavigationRow$90(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;Landroid/widget/Switch;Landroid/view/View;)V
    .registers 4

    .line 4547
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->isEnabled()Z

    move-result p3

    if-eqz p3, :cond_12

    .line 4548
    invoke-virtual {p2}, Landroid/widget/Switch;->toggle()V

    .line 4549
    invoke-virtual {p2}, Landroid/widget/Switch;->isChecked()Z

    move-result p2

    const-string p3, "toggle feature entry switch"

    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runToggleInBackground(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;ZLjava/lang/String;)V

    :cond_12
    return-void
.end method

.method private synthetic lambda$createToggleRow$86(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 4441
    const-string p2, "toggle switch row"

    invoke-direct {p0, p1, p3, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runToggleInBackground(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;ZLjava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$createToggleRow$87(Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/view/View;)V
    .registers 4

    .line 4445
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_13

    .line 4446
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda23;

    invoke-direct {p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda23;-><init>(Landroid/widget/Switch;)V

    const-string p2, "toggle switch row"

    invoke-direct {p0, p2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_13
    return-void
.end method

.method private synthetic lambda$enqueueScreenBuild$72(I)V
    .registers 2

    .line 3509
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildAndApplyCurrentScreen(I)V

    return-void
.end method

.method private synthetic lambda$handleOpenBinaryDocumentResult$51(ILandroid/net/Uri;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;)V
    .registers 8

    const v0, 0x7fffffff

    if-eq p1, v0, :cond_12

    .line 1945
    :try_start_5
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_3f

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_3f

    .line 1946
    :cond_12
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocument;

    .line 1947
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->queryDisplayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p2}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    .line 1948
    invoke-direct {p0, p2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->readBinaryDocument(Landroid/net/Uri;I)[B

    move-result-object p2

    invoke-direct {v1, v2, v3, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocument;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    if-eq p1, v0, :cond_40

    .line 1950
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result p1

    if-nez p1, :cond_3f

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_3f

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isDestroyed()Z

    move-result p1

    if-eqz p1, :cond_40

    :cond_3f
    :goto_3f
    return-void

    .line 1951
    :cond_40
    invoke-interface {p3, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocument;)V
    :try_end_43
    .catchall {:try_start_5 .. :try_end_43} :catchall_44

    return-void

    :catchall_44
    move-exception p1

    .line 1953
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->reportBinaryDocumentReadFailure(Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$installWindowInsetsHandling$71(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 8

    .line 3371
    :try_start_0
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->resolveTopInset(Landroid/view/WindowInsets;)I

    move-result p1

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->updateToolbarInsets(I)V

    .line 3372
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->resolveBottomInset(Landroid/view/WindowInsets;)I

    move-result p1

    .line 3373
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    if-eqz v0, :cond_1f

    .line 3374
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->keyboardPreviewController:Ldev/jason/gboardpatches/extension/settings/keyboardpreview/GboardKeyboardPreviewController;

    if-nez v0, :cond_15

    move v0, p1

    goto :goto_19

    .line 3376
    :cond_15
    invoke-virtual {v0, p1}, Ldev/jason/gboardpatches/extension/settings/keyboardpreview/GboardKeyboardPreviewController;->contentBottomPadding(I)I

    move-result v0

    .line 3377
    :goto_19
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v2, v0}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 3379
    :cond_1f
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenActionContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3b

    const/16 v1, 0x10

    .line 3381
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    add-int/2addr v1, p1

    .line 3380
    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3383
    :cond_3b
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->keyboardPreviewController:Ldev/jason/gboardpatches/extension/settings/keyboardpreview/GboardKeyboardPreviewController;

    if-eqz v0, :cond_4f

    .line 3384
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->resolveRightInset(Landroid/view/WindowInsets;)I

    move-result p0

    invoke-virtual {v0, p0, p1}, Ldev/jason/gboardpatches/extension/settings/keyboardpreview/GboardKeyboardPreviewController;->updateSafeAreaInsets(II)V
    :try_end_46
    .catchall {:try_start_0 .. :try_end_46} :catchall_47

    return-object p2

    :catchall_47
    move-exception p0

    .line 3389
    :try_start_48
    const-string p1, "GboardPatches"

    const-string v0, "Failed to apply patches settings insets"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4f
    .catchall {:try_start_48 .. :try_end_4f} :catchall_4f

    :catchall_4f
    :cond_4f
    return-object p2
.end method

.method private synthetic lambda$new$0(I)V
    .registers 3

    const/4 v0, 0x1

    .line 190
    invoke-direct {p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyRestartPendingCount(IZ)V

    return-void
.end method

.method private synthetic lambda$new$1(I)V
    .registers 3

    .line 190
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda34;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;I)V

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->postToDecorView(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$new$2(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 232
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "GboardPatchesScreenBuild"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 233
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static synthetic lambda$new$3(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 238
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "GboardPatchesBackgroundState"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 239
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static synthetic lambda$new$4(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 245
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "GboardPatchesDocumentRead"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 246
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method private synthetic lambda$onCreate$5()V
    .registers 2

    .line 285
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget-boolean v0, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->nightMode:Z

    invoke-static {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardWhatsNewSheet;->maybeShow(Landroid/app/Activity;Z)V

    return-void
.end method

.method private synthetic lambda$openAllFilesAccessSettings$43(Ljava/lang/String;)V
    .registers 2

    .line 1506
    invoke-virtual {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openAllFilesAccessSettings(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$openBatteryOptimizationSettings$44(Ljava/lang/String;)V
    .registers 2

    .line 1531
    invoke-virtual {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openBatteryOptimizationSettings(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$openSearchResult$64(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V
    .registers 2

    .line 2832
    invoke-interface {p1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->openRootEntry(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V

    return-void
.end method

.method private synthetic lambda$queryOfflineSpeechLanguages$69(I)V
    .registers 4

    .line 3175
    iget v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryGeneration:I

    if-eq p1, v0, :cond_5

    return-void

    .line 3178
    :cond_5
    const-string v0, "GboardPatches"

    const-string v1, "Speech Services recognition support query timed out"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3181
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;->error()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

    move-result-object v0

    .line 3179
    invoke-direct {p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->completeOfflineSpeechLanguageQuery(ILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;)V

    return-void
.end method

.method private synthetic lambda$registerBackCallback$70(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3315
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_49

    .line 3316
    const-string v0, "hashCode"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 3317
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 3319
    :cond_1e
    const-string v0, "equals"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    const/4 p0, 0x0

    if-eqz p3, :cond_32

    .line 3320
    array-length p2, p3

    if-lez p2, :cond_32

    aget-object v2, p3, p0

    :cond_32
    if-ne p1, v2, :cond_35

    const/4 p0, 0x1

    .line 3321
    :cond_35
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 3323
    :cond_3a
    const-string p1, "toString"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_49

    .line 3324
    const-string p0, "GboardPatchesOnBackInvokedCallbackProxy"

    return-object p0

    .line 3327
    :cond_49
    const-string p1, "onBackInvoked"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5e

    .line 3328
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->navigateToRootIfNeeded()Z

    move-result p1

    if-nez p1, :cond_5e

    .line 3329
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->finish()V

    :cond_5e
    return-object v2
.end method

.method private synthetic lambda$reportBinaryDocumentReadFailure$52()V
    .registers 2

    .line 1972
    :try_start_0
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "Failed to import file."

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showMessage(Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_11

    :catchall_11
    :cond_11
    return-void
.end method

.method private synthetic lambda$requestGboardRestart$62(Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 3

    .line 2576
    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->coldRestartGboard(Landroid/content/Context;Ljava/util/ArrayList;)V

    return-void
.end method

.method private synthetic lambda$requestRuntimePermission$42(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;)V
    .registers 3

    .line 1479
    invoke-virtual {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestRuntimePermission(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;)V

    return-void
.end method

.method private synthetic lambda$restoreNavigationPathFromIntent$77(Ljava/util/List;)V
    .registers 4

    .line 4047
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->scrollState:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;->resetForDirectPath(I)V

    const/4 v0, 0x0

    .line 4048
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestScrollPositionOnNextScreenApply(I)V

    .line 4049
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 4050
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->replacePath(Ljava/util/List;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object p1

    .line 4049
    invoke-virtual {v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z

    return-void
.end method

.method private synthetic lambda$runToggleInBackground$94(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleAction;ZLjava/lang/String;)V
    .registers 5

    .line 4695
    :try_start_0
    invoke-interface {p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleAction;->accept(Z)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_19

    :catchall_4
    move-exception p1

    .line 4697
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Failed to "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "GboardPatches"

    invoke-static {p3, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4699
    :goto_19
    new-instance p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda12;

    invoke-direct {p1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda12;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->postToDecorView(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$scheduleRestartCrashRecoveryGuardRestore$61(Landroid/content/Context;)V
    .registers 2

    .line 2533
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restoreRestartCrashRecoveryGuard(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic lambda$scrollContentToPositionAfterLayout$78(I)V
    .registers 3

    .line 4076
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    if-nez p0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 4079
    invoke-virtual {p0, v0, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method static synthetic lambda$scrollToAndFlash$66(Landroid/graphics/drawable/GradientDrawable;Landroid/view/View;Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 2955
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 2956
    invoke-virtual {p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    if-nez p2, :cond_19

    .line 2957
    invoke-virtual {p1}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-ne p2, p0, :cond_19

    const/4 p0, 0x0

    .line 2958
    invoke-virtual {p1, p0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_19
    return-void
.end method

.method private synthetic lambda$setSearchOpen$65(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 2870
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applySearchMorph(F)V

    return-void
.end method

.method private synthetic lambda$showChoiceDialog$10([Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;Landroid/app/Dialog;Landroid/view/View;)V
    .registers 14

    .line 606
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda105;

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda105;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;)V

    const/4 p0, 0x0

    aput-object v0, p1, p0

    .line 618
    invoke-virtual {p6}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$showChoiceDialog$11([Ljava/lang/Runnable;Landroid/content/DialogInterface;)V
    .registers 5

    const/4 p2, 0x0

    .line 628
    aget-object v0, p1, p2

    const/4 v1, 0x0

    .line 629
    aput-object v1, p1, p2

    .line 630
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogDismissed()V

    if-nez v0, :cond_c

    return-void

    .line 634
    :cond_c
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->postToDecorView(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$showChoiceDialog$8(Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;)V
    .registers 5

    if-eqz p1, :cond_e

    if-eqz p2, :cond_e

    .line 611
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 612
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 614
    :cond_e
    invoke-interface {p4, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;->accept(Ljava/lang/String;)V

    .line 615
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->renderCurrentScreenSafely()V

    return-void
.end method

.method private synthetic lambda$showChoiceDialog$9(Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;)V
    .registers 11

    .line 606
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda101;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda101;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;)V

    const-string p0, "handle choice dialog selection"

    invoke-direct {v1, p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$showConfirmDialog$97(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 5260
    const-string p2, "confirm settings action"

    invoke-direct {p0, p2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$showConfirmDialog$98(Landroid/content/DialogInterface;)V
    .registers 2

    .line 5265
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogDismissed()V

    return-void
.end method

.method private synthetic lambda$showFullScreenViewer$35(Landroid/app/Dialog;Landroid/content/DialogInterface;)V
    .registers 3

    .line 1148
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->matchSheetWindow(Landroid/app/Dialog;)V

    return-void
.end method

.method static synthetic lambda$showFullScreenViewer$36(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 2

    .line 1160
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$showFullScreenViewer$37(Ljava/util/List;Landroid/widget/FrameLayout;[ILjava/util/List;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/TextView;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V
    .registers 20

    move-object/from16 v1, p7

    move-object/from16 v2, p8

    .line 1209
    invoke-direct/range {p0 .. p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->stopPreviewVideos(Ljava/util/List;)V

    .line 1210
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 1211
    invoke-virtual {p2}, Landroid/widget/FrameLayout;->removeAllViews()V

    const/4 v3, 0x0

    .line 1212
    aget p3, p3, v3

    .line 1213
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v4

    .line 1214
    const-string v5, ""

    const/4 v6, 0x1

    if-le v4, v6, :cond_33

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v8, p3, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " / "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_34

    :cond_33
    move-object v7, v5

    :goto_34
    invoke-virtual {p5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v7, 0x8

    if-le v4, v6, :cond_3d

    move v8, v3

    goto :goto_3e

    :cond_3d
    move v8, v7

    .line 1215
    :goto_3e
    invoke-virtual {p5, v8}, Landroid/widget/TextView;->setVisibility(I)V

    if-le v4, v6, :cond_44

    move v7, v3

    .line 1216
    :cond_44
    invoke-virtual {p6, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-lez p3, :cond_4b

    move v0, v6

    goto :goto_4c

    :cond_4b
    move v0, v3

    .line 1217
    :goto_4c
    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setEnabled(Z)V

    const/high16 v0, 0x3f800000    # 1.0f

    const v7, 0x3e99999a    # 0.3f

    if-lez p3, :cond_58

    move v8, v0

    goto :goto_59

    :cond_58
    move v8, v7

    .line 1218
    :goto_59
    invoke-virtual {v1, v8}, Landroid/widget/ImageButton;->setAlpha(F)V

    sub-int/2addr v4, v6

    if-ge p3, v4, :cond_60

    goto :goto_61

    :cond_60
    move v6, v3

    .line 1219
    :goto_61
    invoke-virtual {v2, v6}, Landroid/widget/ImageButton;->setEnabled(Z)V

    if-ge p3, v4, :cond_67

    goto :goto_68

    :cond_67
    move v0, v7

    .line 1220
    :goto_68
    invoke-virtual {v2, v0}, Landroid/widget/ImageButton;->setAlpha(F)V

    .line 1221
    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewMedia;

    .line 1222
    invoke-virtual {p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewMedia;->getCaption()Ljava/lang/String;

    move-result-object p4

    if-eqz p4, :cond_7b

    invoke-virtual {p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewMedia;->getCaption()Ljava/lang/String;

    move-result-object v5

    :cond_7b
    move-object/from16 p4, p9

    invoke-virtual {p4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1224
    instance-of p4, p3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewImage;

    const/4 v0, 0x0

    if-eqz p4, :cond_a0

    check-cast p3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewImage;

    .line 1225
    invoke-virtual {p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewImage;->getAssetPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->decodePreviewBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_ae

    .line 1227
    new-instance p3, Landroid/widget/ImageView;

    invoke-direct {p3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1228
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p3, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1229
    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    move-object v0, p3

    goto :goto_ae

    .line 1232
    :cond_a0
    instance-of p4, p3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;

    if-eqz p4, :cond_ae

    check-cast p3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;

    .line 1233
    invoke-virtual/range {p10 .. p10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;->getTitle()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p0, p4, p3, v3, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildPreviewVideoView(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;ZLjava/util/List;)Landroid/view/View;

    move-result-object v0

    :cond_ae
    :goto_ae
    if-eqz v0, :cond_bb

    .line 1237
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p1, 0x11

    const/4 p3, -0x1

    invoke-direct {p0, p3, p3, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, v0, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_bb
    return-void
.end method

.method private synthetic lambda$showFullScreenViewer$38([ILjava/lang/Runnable;Landroid/view/View;)V
    .registers 5

    const/4 p3, 0x0

    .line 1244
    aget v0, p1, p3

    if-lez v0, :cond_e

    add-int/lit8 v0, v0, -0x1

    .line 1245
    aput v0, p1, p3

    .line 1246
    const-string p1, "show previous preview"

    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_e
    return-void
.end method

.method private synthetic lambda$showFullScreenViewer$39([ILjava/util/List;Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 6

    const/4 p4, 0x0

    .line 1250
    aget v0, p1, p4

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    if-ge v0, p2, :cond_16

    .line 1251
    aget p2, p1, p4

    add-int/lit8 p2, p2, 0x1

    aput p2, p1, p4

    .line 1252
    const-string p1, "show next preview"

    invoke-direct {p0, p1, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_16
    return-void
.end method

.method private synthetic lambda$showFullScreenViewer$40(Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;)V
    .registers 4

    .line 1260
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->stopPreviewVideos(Ljava/util/List;)V

    .line 1261
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :catchall_7
    :goto_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_17

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/VideoView;

    .line 1263
    :try_start_13
    invoke-virtual {p2}, Landroid/widget/VideoView;->start()V
    :try_end_16
    .catchall {:try_start_13 .. :try_end_16} :catchall_7

    goto :goto_7

    .line 1267
    :cond_17
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogDismissed()V

    return-void
.end method

.method static synthetic lambda$showLanguageDialog$84()V
    .registers 0

    return-void
.end method

.method static synthetic lambda$showLanguageDialog$85(Landroid/content/Context;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;Ljava/lang/String;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    .line 4319
    :cond_3
    invoke-static {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->writeLanguagePreference(Landroid/content/Context;Ljava/lang/String;)V

    .line 4320
    instance-of p2, p0, Landroid/app/Activity;

    if-eqz p2, :cond_10

    check-cast p0, Landroid/app/Activity;

    .line 4321
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    return-void

    .line 4323
    :cond_10
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract;->refresh(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V

    return-void
.end method

.method private synthetic lambda$showManagedDialog$41(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ManagedDialogAction;)V
    .registers 2

    .line 1304
    invoke-virtual {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showManagedDialog(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ManagedDialogAction;)V

    return-void
.end method

.method private synthetic lambda$showMessage$45(Ljava/lang/String;)V
    .registers 2

    .line 1559
    invoke-virtual {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showMessage(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$showMultiChoiceDialog$13([ZLandroid/content/DialogInterface;IZ)V
    .registers 4

    if-ltz p2, :cond_7

    .line 732
    array-length p1, p0

    if-ge p2, p1, :cond_7

    .line 733
    aput-boolean p3, p0, p2

    :cond_7
    return-void
.end method

.method static synthetic lambda$showMultiChoiceDialog$14(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Ljava/util/List;)V
    .registers 2

    .line 753
    invoke-interface {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;->accept(Ljava/util/List;)V

    return-void
.end method

.method private synthetic lambda$showMultiChoiceDialog$15(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Ljava/util/List;)V
    .registers 4

    .line 751
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda64;

    invoke-direct {v0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda64;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Ljava/util/List;)V

    const-string p1, "handle multi-choice dialog selection"

    invoke-direct {p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$showMultiChoiceDialog$16([Ljava/lang/String;[Z[Ljava/lang/Runnable;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 10

    .line 742
    new-instance p6, Ljava/util/ArrayList;

    invoke-direct {p6}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    move v1, v0

    .line 743
    :goto_7
    array-length v2, p1

    if-ge v1, v2, :cond_16

    .line 744
    aget-boolean v2, p2, v1

    if-eqz v2, :cond_13

    .line 745
    aget-object v2, p1, v1

    invoke-interface {p6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 748
    :cond_16
    invoke-interface {p6}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1d

    return-void

    .line 751
    :cond_1d
    new-instance p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda29;

    invoke-direct {p1, p0, p4, p6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda29;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Ljava/util/List;)V

    aput-object p1, p3, v0

    .line 754
    invoke-virtual {p5}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$showMultiChoiceDialog$17(Landroid/app/AlertDialog;[Ljava/lang/String;[Z[Ljava/lang/Runnable;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Landroid/content/DialogInterface;)V
    .registers 14

    .line 740
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tintDialogButtons(Landroid/app/AlertDialog;)V

    const/4 p6, -0x1

    .line 741
    invoke-virtual {p1, p6}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p6

    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda69;

    move-object v1, p0

    move-object v6, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda69;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;[Ljava/lang/String;[Z[Ljava/lang/Runnable;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;Landroid/app/AlertDialog;)V

    invoke-virtual {p6, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private synthetic lambda$showMultiChoiceDialog$18([Ljava/lang/Runnable;Landroid/content/DialogInterface;)V
    .registers 5

    const/4 p2, 0x0

    .line 758
    aget-object v0, p1, p2

    const/4 v1, 0x0

    .line 759
    aput-object v1, p1, p2

    .line 760
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogDismissed()V

    if-eqz v0, :cond_e

    .line 762
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->postToDecorView(Ljava/lang/Runnable;)V

    :cond_e
    return-void
.end method

.method private synthetic lambda$showPositiveIntegerDialog$19(Landroid/widget/EditText;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 5

    .line 800
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p0, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->parsePositiveInteger(Ljava/lang/String;)I

    move-result p4

    if-gtz p4, :cond_18

    .line 802
    sget p2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_dialog_error_positive:I

    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 806
    :cond_18
    :try_start_18
    invoke-interface {p2, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;->accept(I)V

    .line 807
    invoke-virtual {p3}, Landroid/app/AlertDialog;->dismiss()V

    .line 808
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->renderCurrentScreenSafely()V
    :try_end_21
    .catch Ljava/lang/IllegalArgumentException; {:try_start_18 .. :try_end_21} :catch_34
    .catchall {:try_start_18 .. :try_end_21} :catchall_22

    return-void

    :catchall_22
    move-exception p2

    .line 812
    const-string p3, "GboardPatches"

    const-string p4, "Failed to persist positive integer setting"

    invoke-static {p3, p4, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 813
    sget p2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_dialog_error_save_failed:I

    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    goto :goto_3c

    :catch_34
    move-exception p0

    .line 810
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    :goto_3c
    return-void
.end method

.method private synthetic lambda$showPositiveIntegerDialog$20(Landroid/app/AlertDialog;Landroid/widget/EditText;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/content/DialogInterface;)V
    .registers 6

    .line 798
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tintDialogButtons(Landroid/app/AlertDialog;)V

    const/4 p4, -0x1

    .line 799
    invoke-virtual {p1, p4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p4

    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda71;

    invoke-direct {v0, p0, p2, p3, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda71;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/EditText;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/app/AlertDialog;)V

    invoke-virtual {p4, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private synthetic lambda$showPositiveIntegerDialog$21(Landroid/content/DialogInterface;)V
    .registers 2

    .line 817
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogDismissed()V

    return-void
.end method

.method static synthetic lambda$showPreviewSheet$29(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 2

    .line 1019
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$showPreviewSheet$30(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V
    .registers 4

    .line 1048
    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showFullScreenViewer(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V

    return-void
.end method

.method private synthetic lambda$showPreviewSheet$31(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V
    .registers 4

    .line 1069
    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showFullScreenViewer(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V

    return-void
.end method

.method private synthetic lambda$showPreviewSheet$32(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V
    .registers 4

    .line 1079
    invoke-direct {p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showFullScreenViewer(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V

    return-void
.end method

.method static synthetic lambda$showPreviewSheet$33(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 2

    .line 1107
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private synthetic lambda$showPreviewSheet$34(Ljava/util/List;Landroid/content/DialogInterface;)V
    .registers 3

    .line 1117
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->stopPreviewVideos(Ljava/util/List;)V

    .line 1118
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogDismissed()V

    return-void
.end method

.method private synthetic lambda$showSearchKeyboard$67()V
    .registers 3

    .line 2971
    const-class v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_10

    .line 2973
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_10
    return-void
.end method

.method static synthetic lambda$showSliderDialog$22(Landroid/widget/SeekBar;IILandroid/view/View;)V
    .registers 4

    sub-int/2addr p1, p2

    .line 911
    invoke-virtual {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method private synthetic lambda$showSliderDialog$23(ILandroid/widget/SeekBar;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 6

    .line 913
    invoke-virtual {p2}, Landroid/widget/SeekBar;->getProgress()I

    move-result p2

    add-int/2addr p1, p2

    if-eqz p3, :cond_a

    .line 916
    :try_start_7
    invoke-interface {p3, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;->accept(I)V

    .line 918
    :cond_a
    invoke-virtual {p4}, Landroid/app/AlertDialog;->dismiss()V

    .line 919
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->renderCurrentScreenSafely()V
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_11

    return-void

    :catchall_11
    move-exception p0

    .line 921
    const-string p1, "GboardPatches"

    const-string p2, "Failed to persist slider setting"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private synthetic lambda$showSliderDialog$24(Landroid/app/AlertDialog;Landroid/widget/SeekBar;IILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/content/DialogInterface;)V
    .registers 13

    .line 909
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tintDialogButtons(Landroid/app/AlertDialog;)V

    const/4 p6, -0x3

    .line 910
    invoke-virtual {p1, p6}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p6

    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda4;-><init>(Landroid/widget/SeekBar;II)V

    invoke-virtual {p6, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p3, -0x1

    .line 912
    invoke-virtual {p1, p3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p3

    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda5;

    move-object v1, p0

    move-object v5, p1

    move-object v3, p2

    move v2, p4

    move-object v4, p5

    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda5;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;ILandroid/widget/SeekBar;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;Landroid/app/AlertDialog;)V

    invoke-virtual {p3, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private synthetic lambda$showSliderDialog$25(Landroid/content/DialogInterface;)V
    .registers 2

    .line 925
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogDismissed()V

    return-void
.end method

.method private synthetic lambda$showTextInputDialog$26(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$TextValueConsumer;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 5

    .line 970
    :try_start_0
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    if-nez p4, :cond_9

    const-string p4, ""

    goto :goto_11

    :cond_9
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    :goto_11
    invoke-interface {p1, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$TextValueConsumer;->accept(Ljava/lang/String;)V

    .line 971
    invoke-virtual {p3}, Landroid/app/AlertDialog;->dismiss()V

    .line 972
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->renderCurrentScreenSafely()V
    :try_end_1a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_1a} :catch_2d
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    return-void

    :catchall_1b
    move-exception p1

    .line 976
    const-string p3, "GboardPatches"

    const-string p4, "Failed to persist text setting"

    invoke-static {p3, p4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 977
    sget p1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_dialog_error_save_failed:I

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    goto :goto_35

    :catch_2d
    move-exception p0

    .line 974
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    :goto_35
    return-void
.end method

.method private synthetic lambda$showTextInputDialog$27(Landroid/app/AlertDialog;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$TextValueConsumer;Landroid/widget/EditText;Landroid/content/DialogInterface;)V
    .registers 6

    .line 967
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tintDialogButtons(Landroid/app/AlertDialog;)V

    const/4 p4, -0x1

    .line 968
    invoke-virtual {p1, p4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p4

    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p2, p3, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda10;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$TextValueConsumer;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    invoke-virtual {p4, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private synthetic lambda$showTextInputDialog$28(Landroid/content/DialogInterface;)V
    .registers 2

    .line 981
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogDismissed()V

    return-void
.end method

.method private synthetic lambda$showUnsupportedDeveloperOptionsPackageDialog$6(Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .registers 5

    .line 465
    invoke-direct {p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tryLaunchUnverifiedDeveloperOptions(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$showUnsupportedDeveloperOptionsPackageDialog$7(Landroid/content/DialogInterface;)V
    .registers 2

    .line 469
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogDismissed()V

    return-void
.end method

.method private synthetic lambda$updatePreviewVideoContainerHeight$50(Landroid/widget/FrameLayout;ZIIII)V
    .registers 10

    .line 1770
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    if-gtz v0, :cond_14

    .line 1771
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_14

    check-cast v1, Landroid/view/View;

    .line 1772
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v0

    :cond_14
    if-gtz v0, :cond_33

    .line 1775
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    if-eqz p2, :cond_2c

    const/16 p2, 0x32

    .line 1777
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    sub-int/2addr v0, p0

    div-int/lit8 v0, v0, 0x2

    goto :goto_33

    :cond_2c
    const/16 p2, 0x28

    .line 1778
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    sub-int/2addr v0, p0

    :cond_33
    :goto_33
    int-to-float p0, v0

    int-to-float p2, p3

    int-to-float p3, p4

    div-float/2addr p2, p3

    mul-float/2addr p0, p2

    .line 1780
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 1782
    invoke-static {p6, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 1783
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    if-eqz p2, :cond_66

    .line 1784
    iget p3, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq p3, p0, :cond_66

    iget p3, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 p4, -0x1

    if-ne p3, p4, :cond_54

    goto :goto_66

    .line 1788
    :cond_54
    iput p0, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1789
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1790
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p1, p0, Landroid/view/View;

    if-eqz p1, :cond_66

    check-cast p0, Landroid/view/View;

    .line 1791
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_66
    :goto_66
    return-void
.end method

.method private synthetic lambda$updateToolbarChrome$68(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 3015
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 3016
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_11

    .line 3017
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 3019
    :cond_11
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyStatusBarColor(I)V

    return-void
.end method

.method private matchSheetWindow(Landroid/app/Dialog;)V
    .registers 3

    if-nez p1, :cond_4

    const/4 p0, 0x0

    goto :goto_8

    .line 703
    :cond_4
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    :goto_8
    if-nez p0, :cond_b

    return-void

    .line 708
    :cond_b
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v0, 0x50

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_18

    const/4 p1, 0x1

    goto :goto_19

    :cond_18
    const/4 p1, 0x0

    :goto_19
    const/4 v0, -0x1

    if-eqz p1, :cond_1e

    const/4 p1, -0x2

    goto :goto_1f

    :cond_1e
    move p1, v0

    .line 709
    :goto_1f
    invoke-virtual {p0, v0, p1}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method

.method private materializePreviewVideoAsset(Ljava/lang/String;)Ljava/io/File;
    .registers 9

    .line 1824
    const-string v0, "GboardPatches"

    .line 0
    const-string v1, "Failed to create preview video cache directory: "

    const/4 v2, 0x0

    .line 1824
    :try_start_5
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_7d

    .line 1825
    :try_start_d
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v5, "preview-videos"

    invoke-direct {v4, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1826
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_3e

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result p0

    if-nez p0, :cond_3e

    .line 1827
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1828
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1827
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catchall {:try_start_d .. :try_end_38} :catchall_71

    if-eqz v3, :cond_3d

    .line 1844
    :try_start_3a
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_7d

    :cond_3d
    return-object v2

    .line 1831
    :cond_3e
    :try_start_3e
    new-instance p0, Ljava/io/File;

    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->sanitizePreviewAssetFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1832
    new-instance v1, Ljava/io/FileOutputStream;

    const/4 v4, 0x0

    invoke-direct {v1, p0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_4d
    .catchall {:try_start_3e .. :try_end_4d} :catchall_71

    const/16 v5, 0x2000

    .line 1833
    :try_start_4f
    new-array v5, v5, [B

    .line 1835
    :goto_51
    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-gez v6, :cond_63

    .line 1841
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_5a
    .catchall {:try_start_4f .. :try_end_5a} :catchall_67

    .line 1842
    :try_start_5a
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_71

    if-eqz v3, :cond_62

    .line 1844
    :try_start_5f
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_7d

    :cond_62
    return-object p0

    .line 1839
    :cond_63
    :try_start_63
    invoke-virtual {v1, v5, v4, v6}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_67

    goto :goto_51

    :catchall_67
    move-exception p0

    .line 1832
    :try_start_68
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_6c

    goto :goto_70

    :catchall_6c
    move-exception v1

    :try_start_6d
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_70
    throw p0
    :try_end_71
    .catchall {:try_start_6d .. :try_end_71} :catchall_71

    :catchall_71
    move-exception p0

    if-eqz v3, :cond_7c

    .line 1824
    :try_start_74
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_77
    .catchall {:try_start_74 .. :try_end_77} :catchall_78

    goto :goto_7c

    :catchall_78
    move-exception v1

    :try_start_79
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7c
    :goto_7c
    throw p0
    :try_end_7d
    .catchall {:try_start_79 .. :try_end_7d} :catchall_7d

    :catchall_7d
    move-exception p0

    .line 1845
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Failed to materialize preview video asset: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v2
.end method

.method private static mediumTypeface()Landroid/graphics/Typeface;
    .registers 2

    .line 5247
    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method

.method private morphSegmentPosition(Landroid/view/View;IIZ)V
    .registers 8

    .line 4896
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 4897
    instance-of v1, v0, Landroid/graphics/drawable/RippleDrawable;

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    check-cast v0, Landroid/graphics/drawable/RippleDrawable;

    .line 4898
    invoke-virtual {v0}, Landroid/graphics/drawable/RippleDrawable;->getNumberOfLayers()I

    move-result v1

    if-lez v1, :cond_2c

    .line 4899
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/RippleDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v1, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SegmentShapeDrawable;

    if-eqz v1, :cond_2c

    check-cast v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SegmentShapeDrawable;

    .line 4900
    invoke-direct {p0, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->segmentRadii(II)[F

    move-result-object p0

    if-eqz p4, :cond_24

    const-wide/16 p1, 0xdc

    goto :goto_26

    :cond_24
    const-wide/16 p1, 0x0

    .line 4901
    :goto_26
    sget-object p3, Ldev/jason/gboardpatches/extension/settings/GboardFoldFrame;->EASING:Landroid/animation/TimeInterpolator;

    .line 4900
    invoke-virtual {v0, p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SegmentShapeDrawable;->morphRadii([FJLandroid/animation/TimeInterpolator;)V

    return-void

    .line 4904
    :cond_2c
    invoke-direct {p0, p2, p3, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildSegmentBackground(IIZ)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private navigateBack()Z
    .registers 4

    .line 3291
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 3292
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v0

    .line 3293
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getCurrent()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1d

    .line 3294
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getBackStack()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    .line 3295
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->scrollState:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;

    .line 3296
    invoke-virtual {v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;->leaveFeature(Z)I

    move-result v0

    .line 3295
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestScrollPositionOnNextScreenApply(I)V

    .line 3298
    :cond_1d
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 3299
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->back()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object v1

    .line 3298
    invoke-virtual {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z

    move-result v0

    .line 3300
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isSearching()Z

    move-result v1

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setSearchOpen(ZZ)V

    return v0
.end method

.method private navigateToRootIfNeeded()Z
    .registers 1

    .line 3287
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->navigateBack()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static normalizeMimeType(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_11

    .line 2074
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 2075
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2076
    :cond_11
    const-string p0, "text/plain"

    return-object p0
.end method

.method private static normalizeMimeTypes([Ljava/lang/String;)[Ljava/lang/String;
    .registers 8

    .line 2080
    const-string v0, "text/plain"

    const/4 v1, 0x0

    if-eqz p0, :cond_3c

    array-length v2, p0

    if-nez v2, :cond_9

    goto :goto_3c

    .line 2083
    :cond_9
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2084
    array-length v3, p0

    move v4, v1

    :goto_10
    if-ge v4, v3, :cond_2a

    aget-object v5, p0, v4

    if-eqz v5, :cond_27

    .line 2085
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_27

    .line 2086
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_27
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 2089
    :cond_2a
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_33

    .line 2090
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2092
    :cond_33
    new-array p0, v1, [Ljava/lang/String;

    invoke-interface {v2, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0

    :cond_3c
    :goto_3c
    const/4 p0, 0x1

    .line 2081
    new-array p0, p0, [Ljava/lang/String;

    aput-object v0, p0, v1

    return-object p0
.end method

.method private noteRenderedRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Landroid/view/View;)V
    .registers 4

    .line 2908
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingSearchHighlightTitle:Ljava/lang/String;

    if-eqz v0, :cond_23

    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchHighlightTarget:Landroid/view/View;

    if-nez v0, :cond_23

    if-eqz p1, :cond_23

    .line 2909
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_11

    goto :goto_23

    .line 2912
    :cond_11
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingSearchHighlightTitle:Ljava/lang/String;

    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_23

    .line 2913
    iput-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchHighlightTarget:Landroid/view/View;

    :cond_23
    :goto_23
    return-void
.end method

.method private static observeRestartRequiredRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ljava/lang/String;)V
    .registers 3

    if-eqz p0, :cond_14

    .line 3800
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->isRestartRequired()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_14

    .line 3803
    :cond_9
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->getRestartKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartValueOf(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges;->observe(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    :goto_14
    return-void
.end method

.method private observeRestartRequiredRows(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_40

    .line 3786
    :cond_3
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->currentLocaleTag()Ljava/lang/String;

    move-result-object p0

    .line 3787
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Screen;->getSections()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;

    .line 3788
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Section;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_23
    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;

    .line 3789
    invoke-static {v1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->observeRestartRequiredRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ljava/lang/String;)V

    .line 3790
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;->getDecoration()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;

    move-result-object v1

    if-eqz v1, :cond_23

    .line 3792
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$RowDecoration;->getEntryToggle()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;

    move-result-object v1

    invoke-static {v1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->observeRestartRequiredRow(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ljava/lang/String;)V

    goto :goto_23

    :cond_40
    :goto_40
    return-void
.end method

.method private onKeyboardPreviewDismissed()V
    .registers 2

    .line 391
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogDismissed()V

    .line 392
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v0

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getCurrent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;

    if-eqz v0, :cond_1a

    .line 393
    invoke-interface {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->updatesDuringKeyboardPreview()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->refresh()V

    :cond_1a
    return-void
.end method

.method private onSearchQueryChanged(Ljava/lang/String;)V
    .registers 3

    .line 2810
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchFeature:Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

    if-eqz v0, :cond_2e

    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isSearching()Z

    move-result v0

    if-eqz v0, :cond_2e

    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchFeature:Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;->getQuery()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_2e

    .line 2813
    :cond_17
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchFeature:Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

    invoke-virtual {v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;->setQuery(Ljava/lang/String;)V

    .line 2814
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchClearButton:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_27

    const/16 p1, 0x8

    goto :goto_28

    :cond_27
    const/4 p1, 0x0

    :goto_28
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2816
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->initializeFeaturesAndRenderSafely()V

    :cond_2e
    :goto_2e
    return-void
.end method

.method private openBatteryOptimizationSettingsFallback(Ljava/lang/String;)V
    .registers 5

    .line 1548
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    return-void

    :catchall_b
    move-exception v0

    .line 1550
    const-string v1, "GboardPatches"

    const-string v2, "Failed to launch battery optimization settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-nez p1, :cond_17

    .line 1551
    const-string p1, ""

    :cond_17
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1552
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private varargs openFeaturePath([Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V
    .registers 7

    if-eqz p1, :cond_3c

    .line 3999
    array-length v0, p1

    if-nez v0, :cond_6

    goto :goto_3c

    .line 4002
    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4004
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    if-ge v3, v1, :cond_1a

    aget-object v4, p1, v3

    if-eqz v4, :cond_17

    .line 4006
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 4009
    :cond_1a
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_21

    goto :goto_3c

    .line 4012
    :cond_21
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->scrollState:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;->resetForDirectPath(I)V

    .line 4013
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestScrollPositionOnNextScreenApply(I)V

    .line 4014
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 4015
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->replacePath(Ljava/util/List;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object v0

    .line 4014
    invoke-virtual {p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z

    :cond_3c
    :goto_3c
    return-void
.end method

.method private openGooglePlayListing(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 3104
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "market://details?id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3106
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 3107
    const-string p1, "com.android.vending"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 3108
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tryStartActivity(Landroid/content/Intent;)Z

    move-result p1

    if-eqz p1, :cond_27

    const/4 p0, 0x1

    return p0

    .line 3111
    :cond_27
    new-instance p1, Landroid/content/Intent;

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p1, v1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tryStartActivity(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method

.method private openInitialFeatureFromIntentIfNeeded()Z
    .registers 4

    .line 4019
    iget-boolean v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->initialFeatureFromIntentHandled:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x1

    .line 4022
    iput-boolean v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->initialFeatureFromIntentHandled:Z

    .line 4023
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-nez v2, :cond_10

    return v1

    .line 4027
    :cond_10
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restoreNavigationPathFromIntent(Landroid/content/Intent;)Z

    move-result p0

    if-eqz p0, :cond_17

    return v0

    :cond_17
    return v1
.end method

.method private openSearch()V
    .registers 7

    .line 2779
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchFeature:Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

    if-nez v0, :cond_b

    .line 2780
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchFeature:Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

    .line 2782
    :cond_b
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchFeature:Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;->resetEngine()V

    .line 2783
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 2784
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v0

    .line 2785
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getBackStack()Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchFeature:Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, 0x1

    if-ltz v1, :cond_57

    .line 2790
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getBackStack()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    :goto_2d
    if-le v3, v1, :cond_38

    .line 2791
    iget-object v5, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->scrollState:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;

    invoke-virtual {v5, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;->leaveFeature(Z)I

    move-result v5

    add-int/lit8 v3, v3, -0x1

    goto :goto_2d

    .line 2793
    :cond_38
    invoke-direct {p0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestScrollPositionOnNextScreenApply(I)V

    .line 2794
    new-instance v3, Ljava/util/ArrayList;

    .line 2796
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getBackStack()Ljava/util/List;

    move-result-object v0

    add-int/2addr v1, v2

    invoke-interface {v0, v4, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2797
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 2798
    invoke-static {v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->replacePath(Ljava/util/List;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object v1

    .line 2797
    invoke-virtual {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z

    goto :goto_73

    .line 2799
    :cond_57
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getCurrent()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchFeature:Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

    if-eq v0, v1, :cond_73

    .line 2800
    const-string v0, ""

    invoke-virtual {v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;->setQuery(Ljava/lang/String;)V

    .line 2801
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2802
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchResults:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SearchResultsList;

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$SearchResultsList;->clearCache()V

    .line 2803
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchFeature:Ldev/jason/gboardpatches/extension/settings/GboardSettingsSearchFeature;

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openFeature(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V

    .line 2805
    :cond_73
    :goto_73
    invoke-direct {p0, v2, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setSearchOpen(ZZ)V

    .line 2806
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showSearchKeyboard()V

    return-void
.end method

.method private parsePositiveInteger(Ljava/lang/String;)I
    .registers 2

    const/4 p0, -0x1

    if-nez p1, :cond_4

    return p0

    .line 5295
    :cond_4
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_c
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_c} :catch_f

    if-lez p1, :cond_f

    return p1

    :catch_f
    :cond_f
    return p0
.end method

.method private postToDecorView(Ljava/lang/Runnable;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    .line 3423
    :cond_3
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_8

    goto :goto_10

    :cond_8
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    :goto_10
    if-nez v0, :cond_16

    .line 3425
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 3428
    :cond_16
    invoke-virtual {v0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private preparePreviewVideo(Landroid/media/MediaPlayer;Landroid/widget/VideoView;Landroid/widget/FrameLayout;Z)V
    .registers 7

    .line 1745
    const-string v0, "GboardPatches"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p1, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    const/4 v1, 0x1

    .line 1746
    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 1749
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v1

    .line 1750
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result p1

    .line 1747
    invoke-direct {p0, p3, v1, p1, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->updatePreviewVideoContainerHeight(Landroid/widget/FrameLayout;IIZ)V
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_16

    goto :goto_1c

    :catchall_16
    move-exception p0

    .line 1753
    const-string p1, "Failed to configure preview video playback"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1756
    :goto_1c
    :try_start_1c
    invoke-virtual {p2}, Landroid/widget/VideoView;->start()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_20

    goto :goto_26

    :catchall_20
    move-exception p0

    .line 1758
    const-string p1, "Failed to start preview video playback"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_26
    return-void
.end method

.method private primaryTextColor(Z)I
    .registers 3

    .line 4752
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    if-eqz p1, :cond_7

    .line 4751
    iget p0, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    return p0

    .line 4752
    :cond_7
    iget p1, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    const v0, 0x3ec28f5c    # 0.38f

    invoke-direct {p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendAlpha(IF)I

    move-result p0

    return p0
.end method

.method private queryDisplayName(Landroid/net/Uri;)Ljava/lang/String;
    .registers 9

    .line 1995
    const-string v0, "_display_name"

    :try_start_2
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 p0, 0x1

    new-array v3, p0, [Ljava/lang/String;

    const/4 p0, 0x0

    aput-object v0, v3, p0
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_40

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    :try_start_10
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_41

    if-eqz p0, :cond_3a

    .line 1997
    :try_start_16
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 1998
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_3a

    .line 2000
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_2c

    if-eqz p0, :cond_2b

    .line 2003
    :try_start_28
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_41

    :cond_2b
    return-object p1

    :catchall_2c
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_39

    .line 1995
    :try_start_30
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_34

    goto :goto_39

    :catchall_34
    move-exception v0

    move-object p0, v0

    :try_start_36
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_39
    :goto_39
    throw p1

    :cond_3a
    if-eqz p0, :cond_41

    .line 2003
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3f
    .catchall {:try_start_36 .. :try_end_3f} :catchall_41

    goto :goto_41

    :catchall_40
    move-object v2, p1

    .line 2006
    :catchall_41
    :cond_41
    :goto_41
    invoke-virtual {v2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private queryOfflineSpeechLanguages()V
    .registers 8

    .line 3143
    iget v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryGeneration:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryGeneration:I

    .line 3144
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->cancelOfflineSpeechLanguageQueryTimeout()V

    .line 3145
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->destroyOfflineSpeechRecognizer()V

    .line 3146
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;->loading()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguages:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

    .line 3148
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-ge v0, v2, :cond_22

    .line 3150
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;->unsupported()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguages:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

    .line 3151
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->renderCurrentScreenSafely()V

    return-void

    .line 3154
    :cond_22
    new-instance v0, Landroid/content/ComponentName;

    const-string v2, "com.google.android.tts"

    const-string v3, "com.google.android.apps.speech.tts.googletts.service.GoogleTTSRecognitionService"

    invoke-direct {v0, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 3157
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isRecognitionServiceAvailable(Landroid/content/ComponentName;)Z

    move-result v2

    if-nez v2, :cond_3b

    .line 3159
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;->unavailable()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguages:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

    .line 3160
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->renderCurrentScreenSafely()V

    return-void

    .line 3164
    :cond_3b
    iget v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryGeneration:I

    .line 3166
    :try_start_3d
    invoke-static {p0, v0}, Landroid/speech/SpeechRecognizer;->createSpeechRecognizer(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/speech/SpeechRecognizer;

    move-result-object v3

    iput-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechRecognizer:Landroid/speech/SpeechRecognizer;

    .line 3169
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3170
    const-string v4, "android.speech.extra.LANGUAGE_MODEL"

    const-string v5, "free_form"

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3173
    const-string v4, "android.speech.extra.PREFER_OFFLINE"

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3174
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda80;

    invoke-direct {v1, p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda80;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;I)V

    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryTimeoutRunnable:Ljava/lang/Runnable;

    .line 3183
    iget-object v4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenRefreshHandler:Landroid/os/Handler;

    const-wide/16 v5, 0x2710

    invoke-virtual {v4, v1, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3186
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechRecognizer:Landroid/speech/SpeechRecognizer;

    .line 3188
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v4

    new-instance v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$8;

    invoke-direct {v5, p0, v2, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$8;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;ILandroid/content/ComponentName;)V

    .line 3186
    invoke-virtual {v1, v3, v4, v5}, Landroid/speech/SpeechRecognizer;->checkRecognitionSupport(Landroid/content/Intent;Ljava/util/concurrent/Executor;Landroid/speech/RecognitionSupportCallback;)V
    :try_end_72
    .catchall {:try_start_3d .. :try_end_72} :catchall_73

    return-void

    :catchall_73
    move-exception v0

    .line 3219
    const-string v1, "GboardPatches"

    const-string v3, "Failed to query installed on-device speech languages"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3222
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;->error()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

    move-result-object v0

    .line 3220
    invoke-direct {p0, v2, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->completeOfflineSpeechLanguageQuery(ILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;)V

    return-void
.end method

.method private readBinaryDocument(Landroid/net/Uri;I)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2010
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    if-eqz p0, :cond_3b

    .line 2014
    :try_start_a
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x2000

    .line 2015
    new-array v0, v0, [B

    .line 2017
    :goto_13
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2f

    .line 2018
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    sub-int v2, p2, v2

    if-gt v1, v2, :cond_27

    const/4 v2, 0x0

    .line 2019
    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_13

    .line 2018
    :cond_27
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Selected document exceeds size limit"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2021
    :cond_2f
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_33
    .catchall {:try_start_a .. :try_end_33} :catchall_39

    if-eqz p0, :cond_38

    .line 2022
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_38
    return-object p1

    :catchall_39
    move-exception p1

    goto :goto_43

    .line 2012
    :cond_3b
    :try_start_3b
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Content resolver returned null input stream"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_43
    .catchall {:try_start_3b .. :try_end_43} :catchall_39

    :goto_43
    if-eqz p0, :cond_4d

    .line 2010
    :try_start_45
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_49

    goto :goto_4d

    :catchall_49
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4d
    :goto_4d
    throw p1
.end method

.method private readTextDocument(Landroid/net/Uri;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2059
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    if-eqz p0, :cond_30

    .line 2063
    :try_start_a
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x1000

    .line 2064
    new-array v0, v0, [B

    .line 2066
    :goto_13
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-ltz v1, :cond_1e

    const/4 v2, 0x0

    .line 2067
    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_13

    .line 2069
    :cond_1e
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_28
    .catchall {:try_start_a .. :try_end_28} :catchall_2e

    if-eqz p0, :cond_2d

    .line 2070
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_2d
    return-object p1

    :catchall_2e
    move-exception p1

    goto :goto_38

    .line 2061
    :cond_30
    :try_start_30
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Content resolver returned null input stream."

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_38
    .catchall {:try_start_30 .. :try_end_38} :catchall_2e

    :goto_38
    if-eqz p0, :cond_42

    .line 2059
    :try_start_3a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_3e

    goto :goto_42

    :catchall_3e
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_42
    :goto_42
    throw p1
.end method

.method private refreshOfflineSpeechLanguagesForCurrentFeature()V
    .registers 2

    .line 3131
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 3132
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v0

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getCurrent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;

    if-eqz v0, :cond_18

    .line 3133
    invoke-interface {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->requiresOfflineSpeechLanguages()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 3134
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->queryOfflineSpeechLanguages()V

    return-void

    .line 3137
    :cond_18
    iget v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryGeneration:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguageQueryGeneration:I

    .line 3138
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->cancelOfflineSpeechLanguageQueryTimeout()V

    .line 3139
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->destroyOfflineSpeechRecognizer()V

    return-void
.end method

.method private registerBackCallback()V
    .registers 12

    .line 3305
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_7

    goto :goto_39

    :cond_7
    const/4 v0, 0x0

    .line 3309
    :try_start_8
    const-string v1, "android.window.OnBackInvokedCallback"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 3310
    const-string v2, "android.window.OnBackInvokedDispatcher"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 3312
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    new-instance v7, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda21;

    invoke-direct {v7, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda21;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    .line 3311
    invoke-static {v3, v5, v7}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v3

    .line 3334
    const-class v5, Landroid/app/Activity;

    const-string v7, "getOnBackInvokedDispatcher"

    new-array v8, v6, [Ljava/lang/Class;

    invoke-virtual {v5, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v7, v6, [Ljava/lang/Object;

    .line 3335
    invoke-virtual {v5, p0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_3a

    :goto_39
    return-void

    .line 3339
    :cond_3a
    const-string v7, "PRIORITY_DEFAULT"

    invoke-virtual {v2, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v7

    .line 3340
    const-string v8, "registerOnBackInvokedCallback"

    const/4 v9, 0x2

    new-array v9, v9, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v6

    aput-object v1, v9, v4

    invoke-virtual {v2, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 3341
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 3342
    iput-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->backInvokedCallback:Ljava/lang/Object;
    :try_end_60
    .catchall {:try_start_8 .. :try_end_60} :catchall_61

    return-void

    :catchall_61
    move-exception v1

    .line 3344
    const-string v2, "GboardPatches"

    const-string v3, "Failed to register platform back callback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3345
    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->backInvokedCallback:Ljava/lang/Object;

    return-void
.end method

.method private renderCurrentScreenSafely()V
    .registers 1

    .line 3684
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->initializeFeaturesAndRenderSafely()V

    return-void
.end method

.method private reportBinaryDocumentReadFailure(Ljava/lang/Throwable;)V
    .registers 4

    .line 1967
    :try_start_0
    const-string v0, "GboardPatches"

    const-string v1, "Failed to read selected binary document"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_7

    .line 1970
    :catchall_7
    :try_start_7
    new-instance p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda28;

    invoke-direct {p1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda28;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_f

    :catchall_f
    return-void
.end method

.method private requestGboardRestart()V
    .registers 6

    .line 2563
    :try_start_0
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 2564
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v0

    .line 2566
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getBackStack()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getCurrent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;

    .line 2565
    invoke-static {v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesNavigationPath;->capture(Ljava/util/List;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)Ljava/util/ArrayList;

    move-result-object v0

    .line 2568
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object v1, p0

    .line 2570
    :goto_1c
    invoke-static {v1}, Ldev/jason/gboardpatches/extension/settings/GboardRestartCrashRecoveryGuard;->prepare(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_29

    .line 2571
    const-string v0, "Failed to prepare safe Gboard restart"

    invoke-direct {p0, v0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->handleRestartFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_29
    const/4 v2, 0x1

    .line 2574
    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setRestartButtonPending(Z)V

    .line 2575
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenRefreshHandler:Landroid/os/Handler;

    new-instance v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda53;

    invoke-direct {v4, p0, v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda53;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/Context;Ljava/util/ArrayList;)V

    const-wide/16 v0, 0x1f4

    invoke-virtual {v2, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v0

    if-nez v0, :cond_41

    .line 2579
    const-string v0, "Failed to schedule Gboard restart"

    invoke-direct {p0, v0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->handleRestartFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_41
    .catchall {:try_start_0 .. :try_end_41} :catchall_42

    :cond_41
    return-void

    :catchall_42
    move-exception v0

    .line 2582
    const-string v1, "Failed to request Gboard restart"

    invoke-direct {p0, v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->handleRestartFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private requestScrollPositionOnNextScreenApply(I)V
    .registers 3

    const/4 v0, 0x0

    .line 4060
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestedScrollYOnNextScreenApply:I

    return-void
.end method

.method private resolveActivityTheme()I
    .registers 2

    .line 2146
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    if-ne p0, v0, :cond_14

    const p0, 0x1030129

    return p0

    :cond_14
    const p0, 0x103012c

    return p0
.end method

.method private resolveBottomInset(Landroid/view/WindowInsets;)I
    .registers 3

    .line 3668
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p0, v0, :cond_11

    .line 3669
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    .line 3670
    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    return p0

    .line 3672
    :cond_11
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result p0

    return p0
.end method

.method private resolveCheckedIndex([Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    const/4 p0, 0x0

    .line 5303
    :goto_1
    array-length v0, p1

    if-ge p0, v0, :cond_10

    .line 5304
    aget-object v0, p1, p0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    return p0

    :cond_d
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_10
    const/4 p0, -0x1

    return p0
.end method

.method private resolvePreviewVideoAssetUri(Ljava/lang/String;)Landroid/net/Uri;
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_16

    .line 1813
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_16

    .line 1816
    :cond_a
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->materializePreviewVideoAsset(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_11

    return-object v0

    .line 1820
    :cond_11
    invoke-static {p0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    return-object p0

    :cond_16
    :goto_16
    return-object v0
.end method

.method private resolvePreviewVideoUri(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;)Landroid/net/Uri;
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1809
    :cond_4
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewVideo;->getAssetPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->resolvePreviewVideoAssetUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private resolveRightInset(Landroid/view/WindowInsets;)I
    .registers 3

    .line 3676
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p0, v0, :cond_11

    .line 3677
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    .line 3678
    iget p0, p0, Landroid/graphics/Insets;->right:I

    return p0

    .line 3680
    :cond_11
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result p0

    return p0
.end method

.method private resolveTopInset(Landroid/view/WindowInsets;)I
    .registers 3

    .line 3660
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p0, v0, :cond_11

    .line 3661
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    .line 3662
    iget p0, p0, Landroid/graphics/Insets;->top:I

    return p0

    .line 3664
    :cond_11
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result p0

    return p0
.end method

.method static restartValueOf(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Ljava/lang/String;
    .registers 2

    .line 3807
    instance-of v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;

    if-eqz v0, :cond_f

    check-cast p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;

    .line 3808
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->isChecked()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3810
    :cond_f
    instance-of v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;

    if-eqz v0, :cond_1e

    check-cast p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;

    .line 3811
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;->isChecked()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3813
    :cond_1e
    instance-of v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;

    if-eqz v0, :cond_32

    check-cast p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;

    .line 3814
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;->getCurrentValue()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2d

    const-string p0, ""

    return-object p0

    :cond_2d
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SelectorRow;->getCurrentValue()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_32
    const/4 p0, 0x0

    return-object p0
.end method

.method private restoreNavigationPathFromIntent(Landroid/content/Intent;)Z
    .registers 5

    .line 4034
    const-string v0, "dev.jason.gboardpatches.extension.extra.PATCHES_NAVIGATION_PATH"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 4037
    :cond_a
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 4038
    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 4039
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->features:Ljava/util/List;

    .line 4040
    invoke-static {p0, p1, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesNavigationPath;->resolve(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    if-eqz v1, :cond_34

    .line 4042
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_34

    .line 4043
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eq v0, v1, :cond_2a

    goto :goto_34

    .line 4046
    :cond_2a
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda22;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/util/List;)V

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0

    :cond_34
    :goto_34
    return v2
.end method

.method private restoreRestartCrashRecoveryGuard(Landroid/content/Context;)V
    .registers 3

    .line 2549
    const-string p0, "GboardPatches"

    :try_start_2
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardRestartCrashRecoveryGuard;->restoreIfPending(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_14

    .line 2550
    const-string p1, "Failed to restore Gboard crash recovery cleanup setting"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d
    .catchall {:try_start_2 .. :try_end_d} :catchall_e

    return-void

    :catchall_e
    move-exception p1

    .line 2554
    :try_start_f
    const-string v0, "Failed to run Gboard crash recovery cleanup restoration"

    invoke-static {p0, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_14

    :catchall_14
    :cond_14
    return-void
.end method

.method private runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 5

    .line 4798
    :try_start_0
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    return-void

    :catchall_4
    move-exception p2

    .line 4800
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GboardPatches"

    invoke-static {v0, p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4801
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->renderCurrentScreenSafely()V

    return-void
.end method

.method private runToggleInBackground(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;ZLjava/lang/String;)V
    .registers 6

    .line 4688
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toggleActionOf(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleAction;

    move-result-object p1

    if-nez p1, :cond_7

    goto :goto_11

    .line 4693
    :cond_7
    :try_start_7
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->backgroundStateExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda16;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleAction;ZLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_11
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_7 .. :try_end_11} :catch_11

    :catch_11
    :goto_11
    return-void
.end method

.method private static sanitizePreviewAssetFileName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/16 v0, 0x5c

    const/16 v1, 0x2f

    .line 1851
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 1852
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_14

    add-int/lit8 v0, v0, 0x1

    .line 1853
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 1854
    :cond_14
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1855
    const-string p0, "preview-video.mp4"

    :cond_1c
    return-object p0
.end method

.method private scheduleDeferredRender()V
    .registers 3

    .line 3400
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v0

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->isFatal()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 3403
    :cond_d
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_12

    goto :goto_1a

    :cond_12
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    :goto_1a
    if-nez v0, :cond_20

    .line 3405
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->initializeFeaturesAndRenderSafely()V

    return-void

    .line 3408
    :cond_20
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->deferredRenderRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 3409
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->deferredRenderRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private scheduleRestartCrashRecoveryGuardRestore()V
    .registers 7

    .line 2530
    const-string v0, "GboardPatches"

    :try_start_2
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_9

    goto :goto_a

    :cond_9
    move-object v1, p0

    .line 2532
    :goto_a
    iget-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenRefreshHandler:Landroid/os/Handler;

    new-instance v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda58;

    invoke-direct {v3, p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda58;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/content/Context;)V

    const-wide/16 v4, 0x7d0

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p0

    if-nez p0, :cond_25

    .line 2536
    const-string p0, "Failed to schedule Gboard crash recovery cleanup restoration"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catchall {:try_start_2 .. :try_end_1e} :catchall_1f

    return-void

    :catchall_1f
    move-exception p0

    .line 2540
    :try_start_20
    const-string v1, "Failed to defer Gboard crash recovery cleanup restoration"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_25
    .catchall {:try_start_20 .. :try_end_25} :catchall_25

    :catchall_25
    :cond_25
    return-void
.end method

.method private scheduleScreenRefresh(J)V
    .registers 5

    .line 4084
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->cancelScheduledScreenRefresh()V

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_a

    return-void

    .line 4088
    :cond_a
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenRefreshHandler:Landroid/os/Handler;

    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenRefreshRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private scrollContentToPositionAfterLayout(I)V
    .registers 4

    .line 4070
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 4073
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 4074
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v1, v0, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 4075
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda27;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;I)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private scrollToAndFlash(Landroid/widget/ScrollView;Landroid/view/View;)V
    .registers 5

    .line 2938
    invoke-virtual {p2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 2941
    :cond_7
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 2942
    invoke-virtual {p2, v0}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 2943
    invoke-virtual {p1, p2, v0}, Landroid/widget/ScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 2944
    iget v0, v0, Landroid/graphics/Rect;->top:I

    const/16 v1, 0x60

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    .line 2946
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2947
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v0, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v0, 0x10

    .line 2948
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/16 p0, 0x55

    .line 2949
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    .line 2950
    invoke-virtual {p2, p1}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 2951
    filled-new-array {p0, v1}, [I

    move-result-object p0

    invoke-static {p0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p0

    const-wide/16 v0, 0x15e

    .line 2952
    invoke-virtual {p0, v0, v1}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    const-wide/16 v0, 0x578

    .line 2953
    invoke-virtual {p0, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2954
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda13;-><init>(Landroid/graphics/drawable/GradientDrawable;Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2961
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private secondaryTextColor(Z)I
    .registers 3

    if-eqz p1, :cond_7

    .line 4757
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->summaryTextColor()I

    move-result p0

    return p0

    .line 4758
    :cond_7
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->summaryTextColor()I

    move-result p1

    const v0, 0x3ec28f5c    # 0.38f

    invoke-direct {p0, p1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendAlpha(IF)I

    move-result p0

    return p0
.end method

.method private segmentRadii(II)[F
    .registers 7

    const/16 v0, 0x18

    .line 4908
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x6

    .line 4909
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    int-to-float p0, p0

    if-gtz p1, :cond_11

    move v2, v0

    goto :goto_12

    :cond_11
    move v2, p0

    :goto_12
    const/4 v3, 0x1

    sub-int/2addr p2, v3

    if-lt p1, p2, :cond_17

    goto :goto_18

    :cond_17
    move v0, p0

    :goto_18
    const/16 p0, 0x8

    .line 4912
    new-array p0, p0, [F

    const/4 p1, 0x0

    aput v2, p0, p1

    aput v2, p0, v3

    const/4 p1, 0x2

    aput v2, p0, p1

    const/4 p1, 0x3

    aput v2, p0, p1

    const/4 p1, 0x4

    aput v0, p0, p1

    const/4 p1, 0x5

    aput v0, p0, p1

    aput v0, p0, v1

    const/4 p1, 0x7

    aput v0, p0, p1

    return-object p0
.end method

.method private static selectedDocumentUri(Landroid/content/Intent;)Landroid/net/Uri;
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 1982
    :cond_4
    invoke-virtual {p0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_b

    return-object v1

    .line 1986
    :cond_b
    invoke-virtual {p0}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p0

    if-eqz p0, :cond_25

    .line 1987
    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-nez v1, :cond_18

    goto :goto_25

    :cond_18
    const/4 v1, 0x0

    .line 1990
    invoke-virtual {p0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p0

    if-nez p0, :cond_20

    return-object v0

    .line 1991
    :cond_20
    invoke-virtual {p0}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object p0

    return-object p0

    :cond_25
    :goto_25
    return-object v0
.end method

.method private setRestartButtonPending(Z)V
    .registers 4

    if-nez p1, :cond_5

    .line 2603
    :try_start_2
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->stopRestartButtonAnimation()V

    .line 2605
    :cond_5
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    if-nez v0, :cond_a

    goto :goto_24

    :cond_a
    xor-int/lit8 v1, p1, 0x1

    .line 2608
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 2609
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    if-eqz p1, :cond_24

    .line 2611
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startRestartButtonAnimation()V
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_1c

    return-void

    :catchall_1c
    move-exception p0

    .line 2615
    :try_start_1d
    const-string p1, "GboardPatches"

    const-string v0, "Failed to update Gboard restart action"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_24
    .catchall {:try_start_1d .. :try_end_24} :catchall_24

    :catchall_24
    :cond_24
    :goto_24
    return-void
.end method

.method private setSearchOpen(ZZ)V
    .registers 8

    .line 2844
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchPill:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_92

    iget-boolean v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchMorphOpen:Z

    if-ne p1, v0, :cond_a

    goto/16 :goto_92

    .line 2847
    :cond_a
    iput-boolean p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchMorphOpen:Z

    if-eqz p1, :cond_11

    .line 2849
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_search_close:I

    goto :goto_13

    .line 2850
    :cond_11
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_search_hint:I

    .line 2848
    :goto_13
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v0

    .line 2851
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchToggleButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_1d

    const/4 v2, 0x6

    goto :goto_1f

    :cond_1d
    const/16 v2, 0x11

    .line 2852
    :goto_1f
    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v3, v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    .line 2854
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    .line 2851
    invoke-static {v2, v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesIcons;->create(IIF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2855
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchToggleButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2856
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchToggleButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setTooltipText(Ljava/lang/CharSequence;)V

    .line 2857
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchMorphAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_45

    .line 2858
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_45
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    if-eqz p1, :cond_4c

    move p1, v0

    goto :goto_4d

    :cond_4c
    move p1, v1

    :goto_4d
    if-nez p2, :cond_53

    .line 2862
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applySearchMorph(F)V

    return-void

    .line 2865
    :cond_53
    iget p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchMorphProgress:F

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput p2, v2, v3

    const/4 p2, 0x1

    aput p1, v2, p2

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    iput-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchMorphAnimator:Landroid/animation/ValueAnimator;

    .line 2866
    iget v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchMorphProgress:F

    sub-float/2addr p1, v2

    .line 2867
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v2, 0x43a00000    # 320.0f

    mul-float/2addr p1, v2

    .line 2866
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long v2, p1

    invoke-virtual {p2, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2868
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchMorphAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/PathInterpolator;

    const v2, 0x3e4ccccd    # 0.2f

    invoke-direct {p2, v2, v1, v1, v0}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 2869
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchMorphAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda35;

    invoke-direct {p2, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda35;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2871
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchMorphAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    :cond_92
    :goto_92
    return-void
.end method

.method private showConfirmDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 5

    .line 5255
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5256
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 5257
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget p2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_confirm_action:I

    .line 5258
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda25;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget p2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_dialog_cancel:I

    .line 5262
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    .line 5261
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 5264
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 5265
    new-instance p2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda26;

    invoke-direct {p2, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda26;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 5267
    :try_start_33
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 5268
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogShown()V

    .line 5269
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tintDialogButtons(Landroid/app/AlertDialog;)V
    :try_end_3c
    .catchall {:try_start_33 .. :try_end_3c} :catchall_3d

    return-void

    :catchall_3d
    move-exception p0

    .line 5271
    const-string p1, "GboardPatches"

    const-string p2, "Failed to show confirmation dialog"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private showDeveloperOptionsLaunchFailure(Ljava/lang/String;)V
    .registers 3

    .line 493
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_developer_options_launch_failed:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 495
    invoke-static {p0, v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->format(Landroid/content/Context;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    .line 493
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 500
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private showFatalFallbackScreen(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    .line 4096
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->fatal()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    .line 4097
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->cancelScheduledScreenRefresh()V

    const/4 v0, 0x0

    .line 4098
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setRestartButtonPending(Z)V

    .line 4099
    const-string v0, "GboardPatches"

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4100
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->detachKeyboardPreviewSafely()V

    .line 4101
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    if-nez p1, :cond_2a

    .line 4102
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->forConfiguration(Landroid/content/res/Configuration;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    move-result-object p1

    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    :cond_2a
    const/4 p1, 0x0

    .line 4104
    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    .line 4105
    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    .line 4106
    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarActionsView:Landroid/widget/LinearLayout;

    .line 4107
    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    .line 4108
    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartBadgeView:Landroid/widget/TextView;

    .line 4109
    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerCardView:Landroid/view/View;

    .line 4110
    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerTitleView:Landroid/widget/TextView;

    .line 4111
    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerSummaryView:Landroid/widget/TextView;

    .line 4112
    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->panelContainer:Landroid/widget/LinearLayout;

    .line 4113
    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentScrollView:Landroid/widget/ScrollView;

    .line 4114
    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->contentColumn:Landroid/widget/LinearLayout;

    .line 4115
    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenActionContainer:Landroid/widget/LinearLayout;

    .line 4116
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildFatalFallbackView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method private showFullScreenViewer(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;",
            "I",
            "Ljava/util/List<",
            "Landroid/widget/VideoView;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v1, p0

    if-eqz p1, :cond_208

    .line 1131
    invoke-virtual/range {p1 .. p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;->getMediaItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_208

    .line 1134
    :cond_10
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catchall_14
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/VideoView;

    .line 1136
    :try_start_20
    invoke-virtual {v2}, Landroid/widget/VideoView;->pause()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_14

    goto :goto_14

    .line 1140
    :cond_24
    invoke-virtual/range {p1 .. p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;->getMediaItems()Ljava/util/List;

    move-result-object v5

    .line 1141
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    move/from16 v3, p2

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v3, 0x0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    filled-new-array {v0}, [I

    move-result-object v4

    .line 1143
    new-instance v12, Landroid/app/Dialog;

    const v0, 0x103000a

    invoke-direct {v12, v1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 1144
    invoke-virtual {v12}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v6, -0x1000000

    if-eqz v0, :cond_55

    .line 1146
    new-instance v7, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v7, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v7}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1148
    :cond_55
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda63;

    invoke-direct {v0, v1, v12}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda63;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/app/Dialog;)V

    invoke-virtual {v12, v0}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1150
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1151
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1152
    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1154
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1155
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 1156
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v7, 0x8

    .line 1157
    invoke-direct {v1, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v8

    invoke-direct {v1, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v9

    invoke-direct {v1, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    invoke-direct {v1, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v10

    invoke-virtual {v0, v8, v9, v6, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1158
    sget v6, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_preview_viewer_close:I

    .line 1159
    invoke-direct {v1, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x6

    const/4 v14, -0x1

    .line 1158
    invoke-direct {v1, v8, v14, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildIconButton(IILjava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v6

    .line 1160
    new-instance v8, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda74;

    invoke-direct {v8, v12}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda74;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v6, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1161
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x30

    invoke-direct {v1, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v11

    invoke-direct {v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1162
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1163
    invoke-virtual/range {p1 .. p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;->getTitle()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41800000    # 16.0f

    const/4 v10, 0x2

    .line 1164
    invoke-virtual {v6, v10, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1165
    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1166
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1167
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1168
    invoke-direct {v1, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v8

    invoke-virtual {v6, v2, v3, v8, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1169
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1171
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x41500000    # 13.0f

    .line 1172
    invoke-virtual {v6, v10, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v2, 0xb2

    const/16 v15, 0xff

    .line 1173
    invoke-static {v2, v15, v15, v15}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1174
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1175
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1177
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1178
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v11, 0xc

    .line 1180
    invoke-direct {v1, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v15

    invoke-direct {v1, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v9

    invoke-direct {v1, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v11

    invoke-virtual {v2, v15, v9, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1181
    invoke-virtual {v13, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1183
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 1184
    invoke-virtual {v2, v10, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1185
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v3, 0x11

    .line 1186
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v9, 0x14

    .line 1187
    invoke-direct {v1, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v11

    invoke-direct {v1, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v15

    invoke-direct {v1, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v9

    invoke-virtual {v2, v10, v11, v15, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1188
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v14, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1191
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    .line 1192
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1193
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1194
    invoke-direct {v1, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    const/16 v7, 0x20

    invoke-direct {v1, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v7

    invoke-virtual {v8, v9, v3, v9, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1195
    sget v3, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_preview_viewer_previous:I

    .line 1196
    invoke-direct {v1, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x3

    .line 1195
    invoke-direct {v1, v7, v14, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildIconButton(IILjava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v3

    .line 1197
    sget v7, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_preview_viewer_next:I

    .line 1198
    invoke-direct {v1, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x4

    .line 1197
    invoke-direct {v1, v9, v14, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildIconButton(IILjava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v9

    .line 1199
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x30

    invoke-direct {v1, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v11

    invoke-direct {v1, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v15

    invoke-direct {v7, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v11, 0x14

    .line 1200
    invoke-direct {v1, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v15

    invoke-direct {v1, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v14

    const/4 v11, 0x0

    invoke-virtual {v7, v15, v11, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1201
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v15

    invoke-direct {v1, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v10

    invoke-direct {v14, v15, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v10, 0x14

    .line 1202
    invoke-direct {v1, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v15

    invoke-direct {v1, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v10

    invoke-virtual {v14, v15, v11, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1203
    invoke-virtual {v8, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1204
    invoke-virtual {v8, v9, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1205
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v10, v2

    .line 1207
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v7, v8

    move-object v8, v3

    move-object v3, v0

    .line 1208
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda85;

    move-object/from16 v11, p1

    invoke-direct/range {v0 .. v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda85;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/util/List;Landroid/widget/FrameLayout;[ILjava/util/List;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/TextView;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V

    .line 1243
    new-instance v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda96;

    invoke-direct {v3, v1, v4, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda96;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;[ILjava/lang/Runnable;)V

    invoke-virtual {v8, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1249
    new-instance v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda107;

    invoke-direct {v3, v1, v4, v5, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda107;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;[ILjava/util/List;Ljava/lang/Runnable;)V

    invoke-virtual {v9, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1255
    const-string v3, "show preview viewer page"

    invoke-direct {v1, v3, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1257
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v0, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v13, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1259
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda9;

    move-object/from16 v3, p3

    invoke-direct {v0, v1, v2, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda9;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v12, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1270
    :try_start_1f6
    invoke-virtual {v12}, Landroid/app/Dialog;->show()V

    .line 1271
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogShown()V

    .line 1272
    invoke-direct {v1, v12}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->matchSheetWindow(Landroid/app/Dialog;)V
    :try_end_1ff
    .catchall {:try_start_1f6 .. :try_end_1ff} :catchall_200

    goto :goto_208

    :catchall_200
    move-exception v0

    .line 1274
    const-string v1, "GboardPatches"

    const-string v2, "Failed to show preview viewer"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_208
    :goto_208
    return-void
.end method

.method private static showLanguageDialog(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V
    .registers 12

    if-nez p0, :cond_3

    return-void

    .line 4293
    :cond_3
    invoke-interface {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 4294
    sget-object v1, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->SUPPORTED_LANGUAGES:Ljava/util/List;

    .line 4295
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    new-array v5, v2, [Ljava/lang/String;

    .line 4296
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    new-array v6, v2, [Ljava/lang/String;

    .line 4297
    sget v2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_language_system_label:I

    invoke-static {v0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v5, v3

    .line 4298
    const-string v2, "system"

    aput-object v2, v6, v3

    .line 4299
    :goto_26
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3d

    .line 4300
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    add-int/lit8 v3, v3, 0x1

    .line 4301
    aput-object v4, v6, v3

    .line 4302
    invoke-static {v4}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->nativeLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v5, v3

    goto :goto_26

    .line 4304
    :cond_3d
    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_language_title:I

    .line 4305
    invoke-static {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    if-nez v0, :cond_46

    goto :goto_4e

    .line 4311
    :cond_46
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettings;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 4310
    invoke-static {v1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->readLanguagePreference(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v2

    :goto_4e
    move-object v7, v2

    new-instance v9, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda65;

    invoke-direct {v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda65;-><init>()V

    new-instance v10, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda66;

    invoke-direct {v10, v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda66;-><init>(Landroid/content/Context;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V

    .line 4304
    const-string v8, ""

    move-object v3, p0

    invoke-static/range {v3 .. v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract;->showChoiceDialog(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;)V

    return-void
.end method

.method private showPreviewSheet(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v6, p2

    if-nez v6, :cond_7

    return-void

    .line 1002
    :cond_7
    invoke-direct {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildBottomSheetDialog()Landroid/app/Dialog;

    move-result-object v7

    .line 1003
    invoke-direct {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildBottomSheetContainer()Landroid/widget/LinearLayout;

    move-result-object v8

    const/16 v1, 0x8

    .line 1004
    invoke-direct {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildBottomSheetHandle(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1006
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    .line 1007
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    .line 1008
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v11, 0x18

    .line 1009
    invoke-direct {v0, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x4

    invoke-direct {v0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v12

    invoke-virtual {v2, v3, v9, v4, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1010
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1011
    invoke-virtual {v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41900000    # 18.0f

    const/4 v12, 0x2

    .line 1012
    invoke-virtual {v3, v12, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1013
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->mediumTypeface()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1014
    iget-object v4, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v4, v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1015
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1017
    iget-object v3, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v3, v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    sget v4, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_preview_viewer_close:I

    .line 1018
    invoke-direct {v0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v4

    const/4 v15, 0x6

    .line 1017
    invoke-direct {v0, v15, v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildIconButton(IILjava/lang/String;)Landroid/widget/ImageButton;

    move-result-object v3

    .line 1019
    new-instance v4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda87;

    invoke-direct {v4, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda87;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1020
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x30

    invoke-direct {v0, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v14

    invoke-direct {v4, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1021
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1023
    invoke-virtual {v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 1024
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_ca

    .line 1025
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1026
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1027
    iget-object v2, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v2, v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 1028
    invoke-virtual {v3, v12, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v2, 0x0

    const v4, 0x3f933333    # 1.15f

    .line 1029
    invoke-virtual {v3, v2, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1030
    invoke-direct {v0, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    invoke-virtual {v3, v2, v9, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1031
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1034
    :cond_ca
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x1

    .line 1035
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x14

    .line 1036
    invoke-direct {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-virtual {v14, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1038
    invoke-virtual {v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;->getMediaItems()Ljava/util/List;

    move-result-object v2

    .line 1039
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1040
    invoke-virtual {v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;->getLayout()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewLayout;

    move-result-object v3

    sget-object v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewLayout;->SIDE_BY_SIDE:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewLayout;

    const/16 v10, 0xc

    const/4 v12, -0x1

    if-ne v3, v5, :cond_1a4

    .line 1042
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v15, :cond_1a4

    move v3, v9

    .line 1056
    :goto_103
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_1d9

    .line 1057
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1058
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1059
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 1060
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-nez v3, :cond_11d

    move v11, v9

    goto :goto_123

    .line 1063
    :cond_11d
    invoke-direct {v0, v10}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v16

    move/from16 v11, v16

    :goto_123
    iput v11, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1064
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1067
    invoke-virtual {v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;->getTitle()Ljava/lang/String;

    move-result-object v1

    .line 1068
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewMedia;

    move-object/from16 v16, v5

    new-instance v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda89;

    invoke-direct {v5, v0, v6, v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda89;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V

    move/from16 v17, v3

    const/4 v3, 0x1

    move-object v15, v11

    move-object v11, v2

    move-object v2, v15

    move-object/from16 v15, v16

    .line 1067
    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildPreviewMediaCard(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewMedia;ZLjava/util/List;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    .line 1070
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v9, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v3, 0x6

    .line 1072
    invoke-direct {v0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1073
    invoke-virtual {v15, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v17, 0x1

    .line 1075
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_184

    .line 1077
    invoke-virtual {v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;->getTitle()Ljava/lang/String;

    move-result-object v1

    .line 1078
    invoke-interface {v11, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewMedia;

    new-instance v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda90;

    invoke-direct {v5, v0, v6, v3, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda90;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V

    const/4 v3, 0x1

    .line 1077
    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildPreviewMediaCard(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewMedia;ZLjava/util/List;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    .line 1081
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v9, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v5, 0x6

    .line 1083
    invoke-direct {v0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v10

    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1084
    invoke-virtual {v15, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_194

    :cond_184
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, 0x6

    .line 1086
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1088
    :goto_194
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v17, 0x2

    move v3, v1

    move-object v2, v11

    const/16 v1, 0x14

    const/16 v10, 0xc

    const/16 v11, 0x18

    const/4 v15, 0x1

    goto/16 :goto_103

    :cond_1a4
    move-object v11, v2

    move v10, v9

    .line 1044
    :goto_1a6
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    if-ge v10, v1, :cond_1d9

    .line 1046
    invoke-virtual {v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewMedia;

    new-instance v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda88;

    invoke-direct {v5, v0, v6, v10, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda88;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;ILjava/util/List;)V

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildPreviewMediaCard(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewMedia;ZLjava/util/List;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    .line 1049
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-nez v10, :cond_1cb

    move v5, v9

    const/16 v3, 0xc

    goto :goto_1d1

    :cond_1cb
    const/16 v3, 0xc

    .line 1052
    invoke-direct {v0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    :goto_1d1
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1053
    invoke-virtual {v14, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_1a6

    :cond_1d9
    const v1, 0x3f266666    # 0.65f

    .line 1091
    invoke-direct {v0, v14, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildCappedScrollView(Landroid/view/View;F)Landroid/widget/ScrollView;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1093
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 1094
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x14

    .line 1095
    invoke-direct {v0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    const/16 v5, 0x10

    invoke-direct {v0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    const/16 v6, 0x18

    invoke-direct {v0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v9

    invoke-virtual {v1, v3, v5, v2, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1096
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x11

    .line 1097
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v3, 0x41700000    # 15.0f

    const/4 v5, 0x2

    .line 1098
    invoke-virtual {v2, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1099
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->mediumTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v3, 0x1

    .line 1100
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1101
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 1102
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/16 v6, 0x18

    .line 1103
    invoke-direct {v0, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1104
    iget-object v5, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v5, v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->masterSwitchContainer:I

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1105
    sget v5, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_preview_done:I

    invoke-direct {v0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1106
    iget-object v5, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v5, v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->onMasterSwitchContainer:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1107
    new-instance v5, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda91;

    invoke-direct {v5, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda91;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1108
    new-instance v5, Landroid/graphics/drawable/RippleDrawable;

    iget-object v6, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->pressedOverlay:I

    .line 1109
    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    const/4 v9, 0x0

    invoke-direct {v5, v6, v3, v9}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1108
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1110
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x30

    .line 1111
    invoke-direct {v0, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {v3, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1110
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1112
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1114
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v12, v13}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1116
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda92;

    invoke-direct {v1, v0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda92;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/util/List;)V

    invoke-virtual {v7, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1121
    :try_start_283
    invoke-virtual {v7}, Landroid/app/Dialog;->show()V

    .line 1122
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogShown()V

    .line 1123
    invoke-direct {v0, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->matchSheetWindow(Landroid/app/Dialog;)V
    :try_end_28c
    .catchall {:try_start_283 .. :try_end_28c} :catchall_28d

    return-void

    :catchall_28d
    move-exception v0

    .line 1125
    const-string v1, "GboardPatches"

    const-string v2, "Failed to show preview sheet"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private showPreviewVideoLoadError(Landroid/widget/FrameLayout;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 1864
    :cond_3
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1866
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1867
    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_preview_load_failed:I

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p0, 0xc8

    const/16 v1, 0xff

    .line 1868
    invoke-static {p0, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x2

    const/high16 v1, 0x41500000    # 13.0f

    .line 1869
    invoke-virtual {v0, p0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p0, 0x11

    .line 1870
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1872
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3, p0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private showRestartFailure()V
    .registers 3

    .line 2674
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_restart_failed:I

    .line 2676
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 2674
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 2678
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private showSafeToast(I)V
    .registers 3

    .line 3092
    :try_start_0
    invoke-static {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 3093
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return-void

    :catchall_d
    move-exception p0

    .line 3096
    :try_start_e
    const-string p1, "GboardPatches"

    const-string v0, "Failed to show navigation error message"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_15

    :catchall_15
    return-void
.end method

.method private showSearchKeyboard()V
    .registers 3

    .line 2965
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    if-nez v0, :cond_5

    return-void

    .line 2968
    :cond_5
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 2969
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 2970
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda50;

    invoke-direct {v1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda50;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private showUnsupportedDeveloperOptionsPackageDialog(Ljava/lang/String;I)V
    .registers 6

    if-nez p1, :cond_4

    .line 454
    const-string p1, ""

    .line 455
    :cond_4
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_developer_options_package_warning_title:I

    .line 456
    invoke-static {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_developer_options_package_warning_message:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    .line 458
    invoke-static {p0, v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->format(Landroid/content/Context;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_dialog_close:I

    .line 462
    invoke-static {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_developer_options_try_anyway:I

    .line 463
    invoke-static {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda31;

    invoke-direct {v2, p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda31;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 468
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p2

    .line 469
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda32;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda32;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 471
    :try_start_47
    invoke-virtual {p2}, Landroid/app/AlertDialog;->show()V

    .line 472
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogShown()V

    .line 473
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tintDialogButtons(Landroid/app/AlertDialog;)V
    :try_end_50
    .catchall {:try_start_47 .. :try_end_50} :catchall_51

    return-void

    :catchall_51
    move-exception p2

    .line 475
    const-string v0, "GboardPatches"

    const-string v1, "Unable to show unsupported Gboard package warning"

    invoke-static {v0, v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 476
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showDeveloperOptionsLaunchFailure(Ljava/lang/String;)V

    return-void
.end method

.method private startRestartButtonAnimation()V
    .registers 4

    .line 2623
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->stopRestartButtonAnimation()V

    .line 2624
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    if-nez v0, :cond_8

    return-void

    .line 2627
    :cond_8
    sget-object v1, Landroid/view/View;->ROTATION:Landroid/util/Property;

    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_32

    invoke-static {v0, v1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButtonAnimator:Landroid/animation/ObjectAnimator;

    const-wide/16 v1, 0x2bc

    .line 2632
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 2633
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButtonAnimator:Landroid/animation/ObjectAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 2634
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButtonAnimator:Landroid/animation/ObjectAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 2635
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButtonAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    nop

    :array_32
    .array-data 4
        0x0
        -0x3c4c0000    # -360.0f
    .end array-data
.end method

.method private stopPreviewVideos(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/widget/VideoView;",
            ">;)V"
        }
    .end annotation

    .line 1279
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/VideoView;

    .line 1281
    :try_start_10
    invoke-virtual {p1}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_14

    goto :goto_4

    :catchall_14
    move-exception p1

    .line 1283
    const-string v0, "GboardPatches"

    const-string v1, "Failed to stop preview video playback"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4

    :cond_1d
    return-void
.end method

.method private stopRestartButtonAnimation()V
    .registers 2

    .line 2639
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButtonAnimator:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_a

    .line 2640
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    const/4 v0, 0x0

    .line 2641
    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButtonAnimator:Landroid/animation/ObjectAnimator;

    .line 2643
    :cond_a
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartButton:Landroid/view/View;

    if-eqz p0, :cond_12

    const/4 v0, 0x0

    .line 2644
    invoke-virtual {p0, v0}, Landroid/view/View;->setRotation(F)V

    :cond_12
    return-void
.end method

.method private summaryTextColor()I
    .registers 3

    .line 4762
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v0, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textTertiary:I

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v0, p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendColors(IIF)I

    move-result p0

    return p0
.end method

.method private syncSearchChrome()V
    .registers 5

    .line 2890
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    if-nez v0, :cond_5

    goto :goto_35

    .line 2893
    :cond_5
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isSearching()Z

    move-result v0

    const/4 v1, 0x1

    .line 2894
    invoke-direct {p0, v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setSearchOpen(ZZ)V

    .line 2895
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchClearButton:Landroid/widget/ImageView;

    const/16 v2, 0x8

    if-eqz v0, :cond_1d

    iget-object v3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->length()I

    move-result v3

    if-lez v3, :cond_1d

    const/4 v3, 0x0

    goto :goto_1e

    :cond_1d
    move v3, v2

    :goto_1e
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    if-eqz v0, :cond_28

    .line 2899
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->headerCardView:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_28
    if-nez v0, :cond_35

    .line 2901
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_35

    .line 2902
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->hideSearchKeyboard()V

    :cond_35
    :goto_35
    return-void
.end method

.method private syncVisibleFeatureLifecycle()V
    .registers 5

    .line 3483
    iget-boolean v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->featureLifecycleEnabled:Z

    if-eqz v0, :cond_11

    .line 3484
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v0

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getCurrent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    .line 3486
    :goto_12
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lifecycleVisibleFeature:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;

    if-ne v0, v1, :cond_17

    goto :goto_33

    .line 3490
    :cond_17
    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->lifecycleVisibleFeature:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;

    .line 3491
    const-string v2, "GboardPatches"

    if-eqz v1, :cond_27

    .line 3493
    :try_start_1d
    invoke-interface {v1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->onHidden(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_21

    goto :goto_27

    :catchall_21
    move-exception v1

    .line 3495
    const-string v3, "Failed to hide settings feature"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_27
    :goto_27
    if-eqz v0, :cond_33

    .line 3500
    :try_start_29
    invoke-interface {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;->onVisible(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$FeatureHost;)V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    goto :goto_33

    :catchall_2d
    move-exception p0

    .line 3502
    const-string v0, "Failed to show settings feature"

    invoke-static {v2, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_33
    :goto_33
    return-void
.end method

.method private targetPackageVersionName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 505
    :try_start_0
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 506
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_b} :catch_c
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_b} :catch_c

    return-object p0

    :catch_c
    const/4 p0, 0x0

    return-object p0
.end method

.method private targetSettingsPackages()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 513
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 514
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_14

    .line 515
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_14

    .line 516
    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 518
    :cond_14
    const-string p0, "com.google.android.inputmethod.latin"

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 519
    const-string p0, "gboardsamsung.com.google.android.inputmethod.latin"

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 520
    const-string p0, "com.google.android.inputmethod.latin.jason.dev"

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 521
    const-string p0, "dev.jason.com.google.android.inputmethod.latin"

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 522
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private text(I)Ljava/lang/String;
    .registers 2

    .line 5327
    invoke-static {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsText;->get(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private tintDialogButtons(Landroid/app/AlertDialog;)V
    .registers 4

    const/4 v0, -0x1

    .line 5276
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 5278
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_e
    const/4 v0, -0x2

    .line 5280
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 5282
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v1, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1c
    const/4 v0, -0x3

    .line 5284
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    if-eqz p1, :cond_2a

    .line 5286
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2a
    return-void
.end method

.method private static toggleActionOf(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleAction;
    .registers 2

    .line 4707
    instance-of v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;

    if-eqz v0, :cond_b

    check-cast p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;

    .line 4708
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleRow;->getToggleAction()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleAction;

    move-result-object p0

    return-object p0

    .line 4710
    :cond_b
    instance-of v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;

    if-eqz v0, :cond_16

    check-cast p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;

    .line 4711
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$SwitchRow;->getToggleAction()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ToggleAction;

    move-result-object p0

    return-object p0

    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method

.method private toneBackground(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)I
    .registers 3

    .line 5217
    sget-object v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;->WARNING:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;

    if-ne p1, v0, :cond_9

    .line 5218
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->warningContainer:I

    return p0

    .line 5220
    :cond_9
    sget-object v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;->INFO:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;

    .line 5223
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    if-ne p1, v0, :cond_12

    .line 5221
    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accentContainer:I

    return p0

    .line 5223
    :cond_12
    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->surface:I

    return p0
.end method

.method private toneSummaryColor(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)I
    .registers 3

    .line 5237
    sget-object v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;->WARNING:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;

    if-ne p1, v0, :cond_9

    .line 5238
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->warning:I

    return p0

    .line 5240
    :cond_9
    sget-object v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;->INFO:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;

    .line 5243
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    if-ne p1, v0, :cond_12

    .line 5241
    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->onAccentContainer:I

    return p0

    .line 5243
    :cond_12
    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    return p0
.end method

.method private toneTitleColor(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;)I
    .registers 3

    .line 5227
    sget-object v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;->WARNING:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;

    if-ne p1, v0, :cond_9

    .line 5228
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->warning:I

    return p0

    .line 5230
    :cond_9
    sget-object v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;->INFO:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StatusTone;

    .line 5233
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    if-ne p1, v0, :cond_12

    .line 5231
    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->onAccentContainer:I

    return p0

    .line 5233
    :cond_12
    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    return p0
.end method

.method private toolbarBackgroundColor(Z)I
    .registers 3

    .line 3028
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    if-eqz p1, :cond_12

    .line 3026
    iget p1, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->windowBackground:I

    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    const v0, 0x3d75c28f    # 0.06f

    invoke-static {p1, p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendColors(IIF)I

    move-result p0

    return p0

    .line 3028
    :cond_12
    iget p0, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->windowBackground:I

    return p0
.end method

.method private trailingLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 5194
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p0, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 5197
    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/16 p1, 0x10

    .line 5198
    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    return-object p0
.end method

.method private tryLaunchTargetSettingsHeader(Ljava/lang/String;I)Z
    .registers 4

    const/4 v0, 0x0

    .line 430
    invoke-direct {p0, p1, p2, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tryLaunchTargetSettingsHeader(Ljava/lang/String;IZ)Z

    move-result p0

    return p0
.end method

.method private tryLaunchTargetSettingsHeader(Ljava/lang/String;IZ)Z
    .registers 7

    .line 435
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->targetPackageVersionName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez p3, :cond_e

    .line 437
    invoke-static {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isSupportedDeveloperOptionsTargetVersion(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_e

    return v1

    .line 441
    :cond_e
    new-instance p3, Landroid/content/Intent;

    invoke-direct {p3}, Landroid/content/Intent;-><init>()V

    .line 442
    new-instance v0, Landroid/content/ComponentName;

    const-string v2, "com.google.android.apps.inputmethod.latin.preference.SettingsActivity"

    invoke-direct {v0, p1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 443
    const-string p1, "ENTER_PREF_HEADER"

    invoke-virtual {p3, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 445
    :try_start_22
    invoke-virtual {p0, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_25
    .catch Landroid/content/ActivityNotFoundException; {:try_start_22 .. :try_end_25} :catch_27
    .catch Ljava/lang/SecurityException; {:try_start_22 .. :try_end_25} :catch_27

    const/4 p0, 0x1

    return p0

    :catch_27
    return v1
.end method

.method private tryLaunchUnverifiedDeveloperOptions(Ljava/lang/String;I)V
    .registers 5

    const/4 v0, 0x1

    .line 483
    :try_start_1
    invoke-direct {p0, p1, p2, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tryLaunchTargetSettingsHeader(Ljava/lang/String;IZ)Z

    move-result p2

    if-nez p2, :cond_a

    .line 484
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showDeveloperOptionsLaunchFailure(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_b

    :cond_a
    return-void

    :catchall_b
    move-exception p2

    .line 487
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unable to open Developer options for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GboardPatches"

    invoke-static {v1, v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 488
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showDeveloperOptionsLaunchFailure(Ljava/lang/String;)V

    return-void
.end method

.method private tryStartActivity(Landroid/content/Intent;)Z
    .registers 6

    .line 3115
    const-string v0, "GboardPatches"

    const/4 v1, 0x0

    if-nez p1, :cond_6

    return v1

    .line 3119
    :cond_6
    :try_start_6
    invoke-virtual {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_9
    .catch Landroid/content/ActivityNotFoundException; {:try_start_6 .. :try_end_9} :catch_21
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_9} :catch_1f
    .catchall {:try_start_6 .. :try_end_9} :catchall_b

    const/4 p0, 0x1

    return p0

    :catchall_b
    move-exception p0

    .line 3125
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected activity navigation failure: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1

    :catch_1f
    move-exception p0

    goto :goto_22

    :catch_21
    move-exception p0

    .line 3122
    :goto_22
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Activity navigation attempt failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method private unregisterBackCallback()V
    .registers 7

    .line 3350
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_4a

    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->backInvokedCallback:Ljava/lang/Object;

    if-nez v0, :cond_b

    goto :goto_4a

    .line 3354
    :cond_b
    :try_start_b
    const-string v0, "android.window.OnBackInvokedCallback"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 3355
    const-string v1, "android.window.OnBackInvokedDispatcher"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 3356
    const-class v2, Landroid/app/Activity;

    const-string v3, "getOnBackInvokedDispatcher"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    .line 3357
    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_47

    .line 3359
    const-string v3, "unregisterOnBackInvokedCallback"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    aput-object v0, v5, v4

    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->backInvokedCallback:Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 3360
    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3e
    .catchall {:try_start_b .. :try_end_3e} :catchall_3f

    goto :goto_47

    :catchall_3f
    move-exception v0

    .line 3363
    const-string v1, "GboardPatches"

    const-string v2, "Failed to unregister platform back callback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_47
    :goto_47
    const/4 v0, 0x0

    .line 3365
    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->backInvokedCallback:Ljava/lang/Object;

    :cond_4a
    :goto_4a
    return-void
.end method

.method private updatePreviewVideoContainerHeight(Landroid/widget/FrameLayout;IIZ)V
    .registers 14

    if-eqz p1, :cond_2c

    if-lez p2, :cond_2c

    if-gtz p3, :cond_7

    goto :goto_2c

    :cond_7
    if-eqz p4, :cond_c

    const/16 v0, 0xdc

    goto :goto_e

    :cond_c
    const/16 v0, 0x1a4

    .line 1767
    :goto_e
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v0

    move v8, v0

    if-eqz p4, :cond_18

    const/16 v0, 0x60

    goto :goto_1a

    :cond_18
    const/16 v0, 0x8c

    .line 1768
    :goto_1a
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v0

    move v7, v0

    .line 1769
    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda97;

    move-object v2, p0

    move-object v3, p1

    move v6, p2

    move v5, p3

    move v4, p4

    invoke-direct/range {v1 .. v8}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda97;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/FrameLayout;ZIIII)V

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    :cond_2c
    :goto_2c
    return-void
.end method

.method private updateToolbarChrome(Z)V
    .registers 8

    .line 2990
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_7c

    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    if-nez v0, :cond_a

    goto/16 :goto_7c

    :cond_a
    if-nez p1, :cond_13

    .line 2993
    iget-boolean v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleForced:Z

    if-eqz v1, :cond_11

    goto :goto_13

    :cond_11
    const/4 v1, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v1, 0x1

    .line 2994
    :goto_14
    iget-boolean v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleShown:Z

    const-wide/16 v3, 0xc8

    if-eq v1, v2, :cond_48

    .line 2995
    iput-boolean v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleShown:Z

    .line 2996
    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2997
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarTitleView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v1, :cond_2f

    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_30

    :cond_2f
    move v5, v2

    .line 2998
    :goto_30
    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v1, :cond_37

    goto :goto_3d

    :cond_37
    const/4 v1, 0x6

    .line 2999
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    int-to-float v2, v1

    :goto_3d
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3000
    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 3001
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 3003
    :cond_48
    iget-boolean v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarScrolledState:Z

    if-ne p1, v0, :cond_4d

    goto :goto_7c

    .line 3006
    :cond_4d
    iput-boolean p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarScrolledState:Z

    .line 3007
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarColorAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_56

    .line 3008
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_56
    xor-int/lit8 v0, p1, 0x1

    .line 3011
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarBackgroundColor(Z)I

    move-result v0

    .line 3012
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarBackgroundColor(Z)I

    move-result p1

    filled-new-array {v0, p1}, [I

    move-result-object p1

    .line 3010
    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofArgb([I)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarColorAnimator:Landroid/animation/ValueAnimator;

    .line 3013
    invoke-virtual {p1, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 3014
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarColorAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda20;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 3021
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarColorAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    :cond_7c
    :goto_7c
    return-void
.end method

.method private updateToolbarInsets(I)V
    .registers 5

    .line 3647
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 3650
    :cond_5
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/16 v1, 0x38

    .line 3651
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    add-int/2addr v1, p1

    .line 3652
    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v2, v1, :cond_1b

    .line 3653
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 3654
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3656
    :cond_1b
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->toolbarView:Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, p0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-void
.end method

.method private writeTextDocument(Landroid/net/Uri;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2049
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "wt"

    invoke-virtual {p0, p1, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p0

    if-eqz p0, :cond_23

    if-eqz p2, :cond_f

    goto :goto_11

    .line 2053
    :cond_f
    :try_start_f
    const-string p2, ""

    :goto_11
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 2054
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_1d
    .catchall {:try_start_f .. :try_end_1d} :catchall_2b

    if-eqz p0, :cond_22

    .line 2055
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    :cond_22
    return-void

    .line 2051
    :cond_23
    :try_start_23
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Content resolver returned null output stream."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_2b

    :catchall_2b
    move-exception p1

    if-eqz p0, :cond_36

    .line 2049
    :try_start_2e
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_36

    :catchall_32
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_36
    :goto_36
    throw p1
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .registers 2

    .line 268
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardSettingsLocaleManager;->wrapContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public createBinaryDocument(Ljava/lang/String;Ljava/lang/String;[BLjava/lang/Runnable;)V
    .registers 7

    .line 1378
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingBinaryDocumentWrite;

    const/4 v1, 0x0

    if-nez p3, :cond_8

    .line 1379
    new-array p3, v1, [B

    goto :goto_e

    :cond_8
    invoke-virtual {p3}, [B->clone()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    :goto_e
    invoke-direct {v0, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingBinaryDocumentWrite;-><init>([BLjava/lang/Runnable;)V

    iput-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingBinaryDocumentWrite:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingBinaryDocumentWrite;

    .line 1380
    new-instance p3, Landroid/content/Intent;

    const-string p4, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {p3, p4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p4, "android.intent.category.OPENABLE"

    .line 1381
    invoke-virtual {p3, p4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p3

    const/4 p4, 0x2

    .line 1382
    invoke-virtual {p3, p4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p3

    .line 1383
    invoke-static {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->normalizeMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    if-eqz p1, :cond_42

    .line 1384
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/addsymbols/GboardAddSymbolsDataset$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_42

    .line 1386
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/jason/gboardpatches/extension/backuprestore/GboardExportFileNames;->timestamped(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1385
    const-string p3, "android.intent.extra.TITLE"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_42
    const/16 p1, 0x4748

    .line 1389
    :try_start_44
    invoke-virtual {p0, p2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    return-void

    :catchall_48
    move-exception p1

    const/4 p2, 0x0

    .line 1391
    iput-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingBinaryDocumentWrite:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingBinaryDocumentWrite;

    .line 1392
    const-string p2, "GboardPatches"

    const-string p3, "Failed to launch binary document create picker"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1393
    const-string p1, "Unable to open file picker."

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public createTextDocument(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 7

    .line 1320
    const-string v0, "Unable to open file picker."

    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingTextDocumentWrite;

    if-eqz p3, :cond_7

    goto :goto_9

    .line 1321
    :cond_7
    const-string p3, ""

    :goto_9
    invoke-direct {v1, p3, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingTextDocumentWrite;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingTextDocumentWrite:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingTextDocumentWrite;

    .line 1323
    new-instance p3, Landroid/content/Intent;

    const-string p4, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {p3, p4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1324
    const-string p4, "android.intent.category.OPENABLE"

    invoke-virtual {p3, p4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 p4, 0x2

    .line 1325
    invoke-virtual {p3, p4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1326
    invoke-static {p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->normalizeMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p1, :cond_3e

    .line 1327
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_3e

    .line 1329
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldev/jason/gboardpatches/extension/backuprestore/GboardExportFileNames;->timestamped(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1328
    const-string p2, "android.intent.extra.TITLE"

    invoke-virtual {p3, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_3e
    const/16 p1, 0x4742

    const/4 p2, 0x0

    const/4 p4, 0x0

    .line 1332
    :try_start_42
    invoke-virtual {p0, p3, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_45
    .catch Landroid/content/ActivityNotFoundException; {:try_start_42 .. :try_end_45} :catch_58
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    return-void

    :catchall_46
    move-exception p1

    .line 1337
    iput-object p4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingTextDocumentWrite:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingTextDocumentWrite;

    .line 1338
    const-string p3, "GboardPatches"

    const-string p4, "Failed to launch document create picker"

    invoke-static {p3, p4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1339
    invoke-static {p0, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_61

    .line 1334
    :catch_58
    iput-object p4, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingTextDocumentWrite:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$PendingTextDocumentWrite;

    .line 1335
    invoke-static {p0, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_61
    return-void
.end method

.method public getContext()Landroid/content/Context;
    .registers 1

    return-object p0
.end method

.method public getOfflineSpeechLanguages()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;
    .registers 1

    .line 360
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->offlineSpeechLanguages:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$OfflineSpeechLanguages;

    return-object p0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 1568
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x4742

    if-ne p1, v0, :cond_b

    .line 1570
    invoke-direct {p0, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->handleCreateTextDocumentResult(ILandroid/content/Intent;)V

    return-void

    :cond_b
    const/16 v0, 0x4743

    if-ne p1, v0, :cond_13

    .line 1574
    invoke-direct {p0, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->handleOpenTextDocumentResult(ILandroid/content/Intent;)V

    return-void

    :cond_13
    const/16 v0, 0x4746

    if-ne p1, v0, :cond_1b

    .line 1578
    invoke-direct {p0, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->handleOpenDocumentTreeResult(ILandroid/content/Intent;)V

    return-void

    :cond_1b
    const/16 v0, 0x4748

    if-ne p1, v0, :cond_23

    .line 1582
    invoke-direct {p0, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->handleCreateBinaryDocumentResult(ILandroid/content/Intent;)V

    return-void

    :cond_23
    const/16 v0, 0x4749

    if-ne p1, v0, :cond_2a

    .line 1586
    invoke-direct {p0, p2, p3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->handleOpenBinaryDocumentResult(ILandroid/content/Intent;)V

    :cond_2a
    return-void
.end method

.method public onAttachedToWindow()V
    .registers 3

    .line 2112
    invoke-super {p0}, Landroid/app/Activity;->onAttachedToWindow()V

    .line 2114
    :try_start_3
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->configureSystemBarsAppearance(Landroid/view/Window;)V
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_b

    return-void

    :catchall_b
    move-exception p0

    .line 2116
    const-string v0, "GboardPatches"

    const-string v1, "Failed to configure patches settings system bars"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onBackPressed()V
    .registers 2

    .line 341
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->navigateBack()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 344
    :cond_7
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 273
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->resolveActivityTheme()I

    move-result v0

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setTheme(I)V

    .line 274
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/bramsgboard/mod/BramsHook;->maybeRedirectPatchesSettings(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_gbrams_patches_stay

    return-void

    :cond_gbrams_patches_stay

    .line 276
    :try_start_a
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->scheduleRestartCrashRecoveryGuardRestore()V

    .line 277
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->forConfiguration(Landroid/content/res/Configuration;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    move-result-object p1

    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    .line 278
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->features:Ljava/util/List;

    const/4 p1, 0x0

    .line 279
    iput-boolean p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->featuresInitialized:Z

    .line 280
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->configureWindow()V

    .line 281
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildContentView()Landroid/view/View;

    move-result-object p1

    .line 282
    invoke-virtual {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setContentView(Landroid/view/View;)V

    .line 283
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->installWindowInsetsHandling(Landroid/view/View;)V

    .line 284
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->registerBackCallback()V

    .line 285
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda48;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda48;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_3c
    .catchall {:try_start_a .. :try_end_3c} :catchall_3d

    return-void

    :catchall_3d
    move-exception p1

    .line 287
    const-string v0, "Failed to initialize patches settings activity"

    invoke-direct {p0, v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showFatalFallbackScreen(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method protected onDestroy()V
    .registers 4

    const/4 v0, 0x0

    .line 323
    iput-boolean v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->featureLifecycleEnabled:Z

    .line 324
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartPendingListener:Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges$Listener;

    invoke-static {v1}, Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges;->removeListener(Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges$Listener;)V

    .line 325
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 326
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->pause()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object v2

    .line 325
    invoke-virtual {v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object v1

    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z

    .line 327
    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setRestartButtonPending(Z)V

    .line 328
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->cancelDeferredRender()V

    .line 329
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->cancelOfflineSpeechLanguageQuery()V

    .line 330
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->unregisterBackCallback()V

    .line 331
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->detachKeyboardPreviewSafely()V

    .line 332
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->screenBuildExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 333
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->backgroundStateExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 334
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->boundedDocumentExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 335
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onManagedDialogDismissed()V
    .registers 3

    .line 382
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_13

    .line 383
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda49;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda49;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 386
    :cond_13
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 387
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->modalDismissed()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object v1

    .line 386
    invoke-virtual {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z

    return-void
.end method

.method public onManagedDialogShown()V
    .registers 3

    .line 373
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_13

    .line 374
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda57;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda57;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 377
    :cond_13
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 378
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->modalShown()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object v1

    .line 377
    invoke-virtual {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 2

    .line 293
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 294
    invoke-virtual {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setIntent(Landroid/content/Intent;)V

    const/4 p1, 0x0

    .line 295
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setRestartButtonPending(Z)V

    .line 296
    iput-boolean p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->initialFeatureFromIntentHandled:Z

    .line 297
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->scheduleDeferredRender()V

    return-void
.end method

.method protected onPause()V
    .registers 3

    const/4 v0, 0x0

    .line 312
    iput-boolean v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->featureLifecycleEnabled:Z

    .line 313
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartPendingListener:Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges$Listener;

    invoke-static {v0}, Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges;->removeListener(Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges$Listener;)V

    .line 314
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 315
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->pause()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object v1

    .line 314
    invoke-virtual {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z

    .line 316
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->cancelDeferredRender()V

    .line 317
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->cancelOfflineSpeechLanguageQuery()V

    .line 318
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 4

    .line 1593
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x4747

    if-eq p1, p2, :cond_8

    goto :goto_1d

    .line 1597
    :cond_8
    iget-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingPermissionConsumer:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;

    const/4 p2, 0x0

    .line 1598
    iput-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingPermissionConsumer:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;

    if-eqz p1, :cond_1d

    const/4 p0, 0x0

    if-eqz p3, :cond_1a

    .line 1600
    array-length p2, p3

    if-lez p2, :cond_1a

    aget p2, p3, p0

    if-nez p2, :cond_1a

    const/4 p0, 0x1

    :cond_1a
    invoke-interface {p1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;->accept(Z)V

    :cond_1d
    :goto_1d
    return-void
.end method

.method protected onResume()V
    .registers 3

    .line 302
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    .line 303
    iput-boolean v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->featureLifecycleEnabled:Z

    .line 304
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->restartPendingListener:Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges$Listener;

    invoke-static {v0}, Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges;->addListener(Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges$Listener;)V

    .line 305
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardRestartPendingChanges;->pendingCount()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyRestartPendingCount(IZ)V

    .line 306
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 307
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->resume()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object v1

    .line 306
    invoke-virtual {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z

    return-void
.end method

.method public openAllFilesAccessSettings(Ljava/lang/String;)V
    .registers 7

    .line 1505
    const-string v0, ""

    const-string v1, "GboardPatches"

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    if-eq v2, v3, :cond_17

    .line 1506
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda46;

    invoke-direct {v0, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda46;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 1509
    :cond_17
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "package:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1510
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v2

    const/4 v3, 0x1

    .line 1512
    :try_start_3a
    invoke-virtual {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_3d
    .catch Landroid/content/ActivityNotFoundException; {:try_start_3a .. :try_end_3d} :catch_4f
    .catchall {:try_start_3a .. :try_end_3d} :catchall_3e

    return-void

    :catchall_3e
    move-exception v2

    .line 1522
    const-string v4, "Failed to launch app all files access settings"

    invoke-static {v1, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-nez p1, :cond_47

    move-object p1, v0

    .line 1523
    :cond_47
    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1524
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_6a

    .line 1515
    :catch_4f
    :try_start_4f
    new-instance v2, Landroid/content/Intent;

    const-string v4, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v2, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_5a

    goto :goto_6a

    :catchall_5a
    move-exception v2

    .line 1517
    const-string v4, "Failed to launch all files access settings"

    invoke-static {v1, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-nez p1, :cond_63

    move-object p1, v0

    .line 1518
    :cond_63
    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1519
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_6a
    return-void
.end method

.method public openBatteryOptimizationSettings(Ljava/lang/String;)V
    .registers 5

    .line 1530
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_13

    .line 1531
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda36;

    invoke-direct {v0, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda36;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 1534
    :cond_13
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1535
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v0

    .line 1537
    :try_start_35
    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_38
    .catch Landroid/content/ActivityNotFoundException; {:try_start_35 .. :try_end_38} :catch_45
    .catchall {:try_start_35 .. :try_end_38} :catchall_39

    return-void

    :catchall_39
    move-exception v0

    .line 1541
    const-string v1, "GboardPatches"

    const-string v2, "Failed to launch app battery optimization settings"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1542
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openBatteryOptimizationSettingsFallback(Ljava/lang/String;)V

    goto :goto_48

    .line 1539
    :catch_45
    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openBatteryOptimizationSettingsFallback(Ljava/lang/String;)V

    :goto_48
    return-void
.end method

.method public openBinaryDocument([Ljava/lang/String;ILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;)V
    .registers 6

    if-nez p3, :cond_3

    return-void

    :cond_3
    if-lez p2, :cond_55

    .line 1412
    iput-object p3, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingBinaryDocumentReader:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;

    .line 1413
    iput p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingBinaryDocumentLimit:I

    .line 1414
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->normalizeMimeTypes([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1415
    new-instance p2, Landroid/content/Intent;

    const-string p3, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p2, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p3, "android.intent.category.OPENABLE"

    .line 1416
    invoke-virtual {p2, p3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const/4 p3, 0x1

    .line 1417
    invoke-virtual {p2, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p2

    const-string v0, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v1, 0x0

    .line 1418
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p2

    .line 1419
    array-length v0, p1

    if-ne v0, p3, :cond_2c

    aget-object v0, p1, v1

    goto :goto_2e

    :cond_2c
    const-string v0, "*/*"

    :goto_2e
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 1420
    array-length v0, p1

    if-le v0, p3, :cond_3a

    .line 1421
    const-string p3, "android.intent.extra.MIME_TYPES"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    :cond_3a
    const/16 p1, 0x4749

    .line 1424
    :try_start_3c
    invoke-virtual {p0, p2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_40

    return-void

    :catchall_40
    move-exception p1

    const/4 p2, 0x0

    .line 1426
    iput-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingBinaryDocumentReader:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;

    .line 1427
    const-string p2, "GboardPatches"

    const-string p3, "Failed to launch binary document open picker"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1428
    const-string p1, "Unable to open file picker."

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1411
    :cond_55
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Document limit must be positive"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public openBinaryDocument([Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;)V
    .registers 4

    const v0, 0x7fffffff

    .line 1401
    invoke-virtual {p0, p1, v0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openBinaryDocument([Ljava/lang/String;ILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BinaryDocumentConsumer;)V

    return-void
.end method

.method public openDocumentTree(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;)V
    .registers 6

    .line 1446
    const-string v0, "Unable to open file picker."

    if-nez p2, :cond_5

    goto :goto_49

    .line 1449
    :cond_5
    iput-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingDocumentTreeConsumer:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;

    .line 1450
    new-instance p2, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {p2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v1, 0xc3

    .line 1451
    invoke-virtual {p2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    if-eqz p1, :cond_26

    .line 1455
    const-string v1, "content://"

    .line 1456
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 1458
    :try_start_1d
    const-string v1, "android.provider.extra.INITIAL_URI"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
    :try_end_26
    .catchall {:try_start_1d .. :try_end_26} :catchall_26

    :catchall_26
    :cond_26
    const/16 p1, 0x4746

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1464
    :try_start_2a
    invoke-virtual {p0, p2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2d
    .catch Landroid/content/ActivityNotFoundException; {:try_start_2a .. :try_end_2d} :catch_40
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    goto :goto_49

    :catchall_2e
    move-exception p1

    .line 1469
    iput-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingDocumentTreeConsumer:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;

    .line 1470
    const-string p2, "GboardPatches"

    const-string v2, "Failed to launch document tree picker"

    invoke-static {p2, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1471
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_49

    .line 1466
    :catch_40
    iput-object v2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingDocumentTreeConsumer:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;

    .line 1467
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_49
    return-void
.end method

.method public openExternalUrl(Ljava/lang/String;)V
    .registers 5

    .line 3047
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x4000000

    .line 3048
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3050
    :try_start_10
    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_13
    .catch Landroid/content/ActivityNotFoundException; {:try_start_10 .. :try_end_13} :catch_29
    .catchall {:try_start_10 .. :try_end_13} :catchall_14

    return-void

    :catchall_14
    move-exception p0

    .line 3054
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to open external URL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GboardPatches"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_29
    return-void
.end method

.method public openFeature(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    .line 401
    :cond_3
    invoke-static {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardNewSettingsHighlight;->markFeatureViewed(Landroid/content/Context;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V

    .line 402
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 403
    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->snapshot()Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;

    move-result-object v0

    .line 404
    iget-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->scrollState:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;

    invoke-virtual {v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$State;->getCurrent()Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_18

    move v0, v2

    goto :goto_19

    :cond_18
    move v0, v3

    :goto_19
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->currentScrollY()I

    move-result v4

    invoke-virtual {v1, v0, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsScrollState;->enterFeature(ZI)V

    .line 405
    invoke-direct {p0, v3}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestScrollPositionOnNextScreenApply(I)V

    .line 406
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 407
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->open(Ljava/lang/Object;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object p1

    .line 406
    invoke-virtual {v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z

    .line 409
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isSearching()Z

    move-result p1

    invoke-direct {p0, p1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->setSearchOpen(ZZ)V

    return-void
.end method

.method public openLiveTranscribeLanguageManager()V
    .registers 5

    .line 3071
    const-string v0, "com.google.audio.hearing.visualization.accessibility.scribe"

    .line 3073
    :try_start_2
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_b

    goto :goto_14

    :catchall_b
    move-exception v1

    .line 3076
    const-string v2, "GboardPatches"

    const-string v3, "Failed to resolve Live Transcribe launcher"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    .line 3078
    :goto_14
    invoke-direct {p0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tryStartActivity(Landroid/content/Intent;)Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_23

    .line 3081
    :cond_1b
    const-string v1, "https://play.google.com/store/apps/details?id=com.google.audio.hearing.visualization.accessibility.scribe"

    invoke-direct {p0, v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openGooglePlayListing(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    :goto_23
    return-void

    .line 3086
    :cond_24
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_advanced_voice_live_transcribe_open_failed:I

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showSafeToast(I)V

    return-void
.end method

.method openSearchResult(Ldev/jason/gboardpatches/extension/settings/search/GboardSettingsSearchEngine$Result;)V
    .registers 5

    .line 2821
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/search/GboardSettingsSearchEngine$Result;->getFeaturePath()Ljava/util/List;

    move-result-object v0

    .line 2822
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    return-void

    .line 2825
    :cond_b
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->hideSearchKeyboard()V

    .line 2826
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;

    const/4 v1, 0x0

    .line 2827
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->searchHighlightTarget:Landroid/view/View;

    .line 2828
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/search/GboardSettingsSearchEngine$Result;->getEntry()Ldev/jason/gboardpatches/extension/settings/search/GboardSettingsSearchIndex$Entry;

    move-result-object v2

    invoke-virtual {v2}, Ldev/jason/gboardpatches/extension/settings/search/GboardSettingsSearchIndex$Entry;->isPage()Z

    move-result v2

    if-eqz v2, :cond_34

    .line 2831
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingSearchHighlightTitle:Ljava/lang/String;

    .line 2832
    new-instance p1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda0;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V

    const-string v0, "open search result"

    invoke-direct {p0, v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runSafely(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 2835
    :cond_34
    invoke-virtual {p1}, Ldev/jason/gboardpatches/extension/settings/search/GboardSettingsSearchEngine$Result;->getTitle()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingSearchHighlightTitle:Ljava/lang/String;

    .line 2836
    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openFeature(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;)V

    return-void
.end method

.method public openSpeechRecognitionAndSynthesisStoreListing()V
    .registers 3

    .line 3060
    const-string v0, "com.google.android.tts"

    const-string v1, "https://play.google.com/store/apps/details?id=com.google.android.tts"

    invoke-direct {p0, v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->openGooglePlayListing(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 3065
    :cond_b
    sget v0, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_advanced_voice_speech_services_open_failed:I

    invoke-direct {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showSafeToast(I)V

    return-void
.end method

.method public openTargetSettingsHeader(I)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_1c

    .line 417
    :cond_3
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 418
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->isSupportedTargetPackage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 419
    invoke-direct {p0, v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showUnsupportedDeveloperOptionsPackageDialog(Ljava/lang/String;I)V

    return-void

    :cond_15
    const/4 v1, 0x0

    .line 422
    invoke-direct {p0, v0, p1, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->tryLaunchTargetSettingsHeader(Ljava/lang/String;IZ)Z

    move-result p0

    if-eqz p0, :cond_1d

    :goto_1c
    return-void

    .line 425
    :cond_1d
    new-instance p0, Landroid/content/ActivityNotFoundException;

    const-string p1, "No supported Gboard Developer options entry is available"

    invoke-direct {p0, p1}, Landroid/content/ActivityNotFoundException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public openTextDocument([Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;)V
    .registers 7

    .line 1347
    const-string v0, "Unable to open file picker."

    if-nez p2, :cond_5

    goto :goto_56

    .line 1350
    :cond_5
    iput-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingTextDocumentReader:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;

    .line 1351
    new-instance p2, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1352
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x1

    .line 1353
    invoke-virtual {p2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1354
    const-string v2, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v3, 0x0

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1355
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->normalizeMimeTypes([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1356
    array-length v2, p1

    if-ne v2, v1, :cond_27

    .line 1357
    aget-object v2, p1, v3

    goto :goto_29

    .line 1358
    :cond_27
    const-string v2, "*/*"

    .line 1356
    :goto_29
    invoke-virtual {p2, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1359
    array-length v2, p1

    if-le v2, v1, :cond_34

    .line 1360
    const-string v1, "android.intent.extra.MIME_TYPES"

    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    :cond_34
    const/16 p1, 0x4743

    const/4 v1, 0x0

    .line 1363
    :try_start_37
    invoke-virtual {p0, p2, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_3a
    .catch Landroid/content/ActivityNotFoundException; {:try_start_37 .. :try_end_3a} :catch_4d
    .catchall {:try_start_37 .. :try_end_3a} :catchall_3b

    return-void

    :catchall_3b
    move-exception p1

    .line 1368
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingTextDocumentReader:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;

    .line 1369
    const-string p2, "GboardPatches"

    const-string v1, "Failed to launch document open picker"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1370
    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_56

    .line 1365
    :catch_4d
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingTextDocumentReader:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;

    .line 1366
    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_56
    return-void
.end method

.method public refresh()V
    .registers 3

    .line 365
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_13

    .line 366
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda40;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda40;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 369
    :cond_13
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->initializeFeaturesAndRenderSafely()V

    return-void
.end method

.method public requestRuntimePermission(Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;)V
    .registers 6

    .line 1478
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_13

    .line 1479
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda55;

    invoke-direct {v0, p0, p1, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda55;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;)V

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_13
    if-eqz p1, :cond_59

    .line 1482
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/addsymbols/GboardAddSymbolsDataset$$ExternalSyntheticBackport0;->m(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_59

    if-nez p2, :cond_1e

    goto :goto_59

    .line 1485
    :cond_1e
    invoke-virtual {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_29

    .line 1486
    invoke-interface {p2, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;->accept(Z)V

    return-void

    .line 1489
    :cond_29
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingPermissionConsumer:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;

    const/4 v2, 0x0

    if-eqz v0, :cond_32

    .line 1490
    invoke-interface {p2, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;->accept(Z)V

    return-void

    .line 1493
    :cond_32
    iput-object p2, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingPermissionConsumer:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;

    .line 1495
    :try_start_34
    new-array v0, v1, [Ljava/lang/String;

    aput-object p1, v0, v2

    const/16 v1, 0x4747

    invoke-virtual {p0, v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_3d
    .catchall {:try_start_34 .. :try_end_3d} :catchall_3e

    return-void

    :catchall_3e
    move-exception v0

    const/4 v1, 0x0

    .line 1497
    iput-object v1, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->pendingPermissionConsumer:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;

    .line 1498
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to request runtime permission "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GboardPatches"

    invoke-static {p1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1499
    invoke-interface {p2, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$BooleanValueConsumer;->accept(Z)V

    :cond_59
    :goto_59
    return-void
.end method

.method public requestTargetRestart()V
    .registers 3

    .line 1434
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_13

    .line 1435
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda37;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda37;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 1438
    :cond_13
    :try_start_13
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->requestGboardRestart()V
    :try_end_16
    .catchall {:try_start_13 .. :try_end_16} :catchall_17

    return-void

    :catchall_17
    move-exception v0

    .line 1439
    const-string v1, "Failed to request target restart"

    invoke-direct {p0, v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->handleRestartFailure(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method searchRoots()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Feature;",
            ">;"
        }
    .end annotation

    .line 2768
    invoke-direct {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->ensureFeaturesInitialized()V

    .line 2769
    iget-object p0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->features:Ljava/util/List;

    return-object p0
.end method

.method public showChoiceDialog(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;)V
    .registers 29

    move-object/from16 v1, p0

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v0, p4

    .line 546
    invoke-direct {v1, v9, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->resolveCheckedIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    const/4 v11, 0x1

    .line 547
    new-array v2, v11, [Ljava/lang/Runnable;

    .line 548
    invoke-direct {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildBottomSheetDialog()Landroid/app/Dialog;

    move-result-object v7

    .line 549
    invoke-direct {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildBottomSheetContainer()Landroid/widget/LinearLayout;

    move-result-object v12

    const/16 v13, 0x18

    .line 550
    invoke-direct {v1, v13}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v0

    const/4 v14, 0x0

    invoke-virtual {v12, v14, v14, v14, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v15, 0xe

    .line 551
    invoke-direct {v1, v15}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v0

    invoke-direct {v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildBottomSheetHandle(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 553
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v3, p1

    .line 554
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41900000    # 18.0f

    const/4 v4, 0x2

    .line 555
    invoke-virtual {v0, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 556
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->mediumTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 557
    iget-object v3, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v3, v3, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 558
    invoke-direct {v1, v13}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v13}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xa

    invoke-direct {v1, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v14, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 559
    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 561
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 562
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 563
    array-length v3, v8

    array-length v4, v9

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    move v4, v14

    :goto_6f
    const/4 v5, -0x1

    if-ge v4, v3, :cond_17d

    move/from16 v16, v5

    .line 565
    aget-object v5, v9, v4

    if-ne v4, v10, :cond_7a

    move v6, v11

    goto :goto_7b

    :cond_7a
    move v6, v14

    .line 568
    :goto_7b
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 569
    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v14, 0x10

    .line 570
    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 571
    invoke-direct {v1, v13}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v14

    move-object/from16 v18, v0

    invoke-direct {v1, v15}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v0

    move-object/from16 v19, v2

    invoke-direct {v1, v13}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v15}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v13

    invoke-virtual {v11, v14, v0, v2, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v0, 0x38

    .line 572
    invoke-direct {v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/4 v0, 0x1

    .line 573
    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 574
    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 575
    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->setSelected(Z)V

    const/4 v2, 0x0

    .line 576
    invoke-direct {v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildRippleDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 578
    new-instance v13, Landroid/widget/FrameLayout;

    invoke-direct {v13, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 579
    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v14}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 580
    invoke-virtual {v14, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 581
    invoke-virtual {v14, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v0, 0x2

    .line 582
    invoke-direct {v1, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    iget-object v0, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    if-eqz v6, :cond_d6

    iget v0, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    goto :goto_d8

    :cond_d6
    iget v0, v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    :goto_d8
    invoke-virtual {v14, v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 583
    invoke-virtual {v13, v14}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v6, :cond_10c

    .line 585
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 586
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v14, 0x1

    .line 587
    invoke-virtual {v2, v14}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 588
    iget-object v6, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->accent:I

    invoke-virtual {v2, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 589
    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 590
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0xa

    .line 591
    invoke-direct {v1, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v15

    const/16 v6, 0x11

    invoke-direct {v2, v14, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 590
    invoke-virtual {v13, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 593
    :cond_10c
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x14

    .line 594
    invoke-direct {v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v6

    invoke-direct {v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x10

    .line 595
    invoke-direct {v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 596
    invoke-virtual {v11, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 598
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 599
    aget-object v2, v8, v4

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41800000    # 16.0f

    const/4 v6, 0x2

    .line 600
    invoke-virtual {v0, v6, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 601
    iget-object v2, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v2, v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 602
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    const/4 v15, 0x0

    invoke-direct {v2, v15, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 605
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda99;

    move/from16 v17, v6

    move v8, v14

    move/from16 v15, v16

    move-object/from16 v13, v18

    move-object/from16 v2, v19

    const/16 v20, 0xa

    move-object/from16 v6, p7

    move v14, v3

    move/from16 v16, v4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    invoke-direct/range {v0 .. v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda99;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;[Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringValueConsumer;Landroid/app/Dialog;)V

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 620
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v16, 0x1

    move-object/from16 v8, p2

    move-object v0, v13

    move v3, v14

    move/from16 v6, v20

    const/4 v11, 0x1

    const/16 v13, 0x18

    const/4 v14, 0x0

    const/16 v15, 0xe

    goto/16 :goto_6f

    :cond_17d
    move-object v13, v0

    move v15, v5

    const/4 v8, -0x2

    const v0, 0x3f19999a    # 0.6f

    .line 623
    invoke-direct {v1, v13, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->buildCappedScrollView(Landroid/view/View;F)Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 625
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v15, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v12, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 627
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda100;

    invoke-direct {v0, v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda100;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;[Ljava/lang/Runnable;)V

    invoke-virtual {v7, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 637
    :try_start_19a
    invoke-virtual {v7}, Landroid/app/Dialog;->show()V

    .line 638
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogShown()V

    .line 639
    invoke-direct {v1, v7}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->matchSheetWindow(Landroid/app/Dialog;)V
    :try_end_1a3
    .catchall {:try_start_19a .. :try_end_1a3} :catchall_1a4

    return-void

    :catchall_1a4
    move-exception v0

    .line 641
    const-string v1, "GboardPatches"

    const-string v2, "Failed to show choice dialog"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public showManagedDialog(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ManagedDialogAction;)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_2d

    .line 1303
    :cond_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_16

    .line 1304
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda56;

    invoke-direct {v0, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda56;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ManagedDialogAction;)V

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 1307
    :cond_16
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda57;

    invoke-direct {v0, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda57;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    new-instance v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda49;

    invoke-direct {v1, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda49;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-static {p1, v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardManagedDialogRunner;->run(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$ManagedDialogAction;Ljava/lang/Runnable;Ljava/lang/Runnable;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_2d

    .line 1312
    const-string p1, "GboardPatches"

    const-string v0, "Failed to show managed settings dialog"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2d
    :goto_2d
    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .registers 4

    .line 1558
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_13

    .line 1559
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda51;

    invoke-direct {v0, p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda51;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_13
    if-nez p1, :cond_17

    .line 1562
    const-string p1, ""

    :cond_17
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public showMultiChoiceDialog(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[ZLjava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;)V
    .registers 14

    if-eqz p2, :cond_63

    if-eqz p3, :cond_63

    if-eqz p4, :cond_63

    .line 720
    array-length v0, p2

    array-length v1, p3

    if-ne v0, v1, :cond_63

    array-length v0, p2

    array-length v1, p4

    if-ne v0, v1, :cond_63

    if-nez p6, :cond_11

    goto :goto_63

    .line 726
    :cond_11
    invoke-virtual {p4}, [Z->clone()Ljava/lang/Object;

    move-result-object p4

    move-object v4, p4

    check-cast v4, [Z

    const/4 p4, 0x1

    .line 727
    new-array v5, p4, [Ljava/lang/Runnable;

    .line 728
    new-instance p4, Landroid/app/AlertDialog$Builder;

    invoke-direct {p4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 729
    invoke-virtual {p4, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p4, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda93;

    invoke-direct {p4, v4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda93;-><init>([Z)V

    .line 730
    invoke-virtual {p1, p2, v4, p4}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p2, 0x0

    .line 736
    invoke-virtual {p1, p5, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget p4, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_dialog_cancel:I

    .line 737
    invoke-direct {p0, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 738
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 739
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda94;

    move-object v1, p0

    move-object v3, p3

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda94;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/app/AlertDialog;[Ljava/lang/String;[Z[Ljava/lang/Runnable;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$StringListConsumer;)V

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 757
    new-instance p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda95;

    invoke-direct {p0, v1, v5}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda95;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;[Ljava/lang/Runnable;)V

    invoke-virtual {v2, p0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 766
    :try_start_53
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 767
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogShown()V
    :try_end_59
    .catchall {:try_start_53 .. :try_end_59} :catchall_5a

    return-void

    :catchall_5a
    move-exception v0

    move-object p0, v0

    .line 769
    const-string p1, "GboardPatches"

    const-string p2, "Failed to show multi-choice dialog"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_63
    :goto_63
    return-void
.end method

.method public showPositiveIntegerDialog(Ljava/lang/String;Ljava/lang/String;ILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;)V
    .registers 9

    .line 776
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x2

    .line 777
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 778
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 779
    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    .line 780
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 782
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 783
    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p2, 0x18

    .line 784
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p2

    const/4 v3, 0x0

    invoke-virtual {p3, v1, v2, p2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 785
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 789
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 790
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 791
    invoke-virtual {p1, p3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget p2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_dialog_save:I

    .line 792
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget p2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_dialog_cancel:I

    .line 794
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object p2

    .line 793
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 796
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 797
    new-instance p2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda30;

    invoke-direct {p2, p0, p1, v0, p4}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda30;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/app/AlertDialog;Landroid/widget/EditText;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 817
    new-instance p2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda41;

    invoke-direct {p2, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda41;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 819
    :try_start_73
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 820
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogShown()V

    .line 821
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 822
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-interface {p0}, Landroid/text/Editable;->length()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setSelection(I)V
    :try_end_87
    .catchall {:try_start_73 .. :try_end_87} :catchall_88

    return-void

    :catchall_88
    move-exception p0

    .line 824
    const-string p1, "GboardPatches"

    const-string p2, "Failed to show positive integer dialog"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public showPreviewDialog(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V
    .registers 3

    const/4 v0, 0x0

    .line 994
    invoke-direct {p0, v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->showPreviewSheet(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Row;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PreviewSpec;)V

    return-void
.end method

.method public showSliderDialog(Ljava/lang/String;IIIILjava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;)V
    .registers 24

    move-object/from16 v1, p0

    move-object/from16 v0, p6

    const/4 v2, 0x0

    move/from16 v3, p2

    .line 832
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v3, v5, 0x1

    move/from16 v4, p3

    .line 833
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    move/from16 v4, p4

    .line 834
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    move/from16 v6, p5

    .line 835
    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 837
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 838
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x18

    .line 839
    invoke-direct {v1, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v10

    const/16 v11, 0x10

    invoke-direct {v1, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v12

    invoke-direct {v1, v9}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v9

    const/16 v13, 0x1c

    invoke-direct {v1, v13}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v13

    invoke-virtual {v7, v10, v12, v9, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 841
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 842
    iget-object v10, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v10, v10, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41800000    # 16.0f

    const/4 v12, 0x2

    .line 843
    invoke-virtual {v9, v12, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 844
    invoke-static {}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->mediumTypeface()Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 845
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 846
    invoke-static {v6, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->formatSliderValue(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 847
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v13, -0x2

    invoke-direct {v8, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v14, 0xc

    .line 850
    invoke-direct {v1, v14}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v15

    iput v15, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 851
    invoke-virtual {v7, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 853
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 854
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 855
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 857
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 858
    iget-object v15, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v15, v15, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v15, 0x41500000    # 13.0f

    .line 859
    invoke-virtual {v11, v12, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 860
    invoke-static {v5, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->formatSliderValue(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 861
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v10, v3

    .line 863
    new-instance v3, Landroid/widget/SeekBar;

    invoke-direct {v3, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    sub-int v11, v10, v5

    .line 864
    invoke-virtual {v3, v11}, Landroid/widget/SeekBar;->setMax(I)V

    sub-int/2addr v6, v5

    .line 865
    invoke-virtual {v3, v6}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 866
    iget-object v6, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 867
    iget-object v6, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textPrimary:I

    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 868
    iget-object v6, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    const v11, 0x3eb33333    # 0.35f

    .line 869
    invoke-direct {v1, v6, v11}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->blendAlpha(IF)I

    move-result v6

    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    .line 868
    invoke-virtual {v3, v6}, Landroid/widget/SeekBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 870
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 872
    invoke-direct {v1, v14}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 873
    invoke-direct {v1, v14}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 874
    invoke-virtual {v8, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 876
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 877
    iget-object v6, v1, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->palette:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;

    iget v6, v6, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$Palette;->textSecondary:I

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 878
    invoke-virtual {v2, v12, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 879
    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 880
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 882
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v2, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 886
    new-instance v2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$2;

    invoke-direct {v2, v1, v9, v5, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$2;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/widget/TextView;ILjava/lang/String;)V

    invoke-virtual {v3, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 901
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    move-object/from16 v2, p1

    .line 902
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 903
    invoke-virtual {v0, v7}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_dialog_reset:I

    .line 904
    invoke-direct {v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    invoke-virtual {v0, v2, v6}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_dialog_cancel:I

    .line 905
    invoke-direct {v1, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v2, 0x104000a

    .line 906
    invoke-virtual {v0, v2, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 907
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 908
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda2;

    move-object/from16 v6, p7

    invoke-direct/range {v0 .. v6}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda2;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/app/AlertDialog;Landroid/widget/SeekBar;IILdev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$PositiveIntegerConsumer;)V

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 925
    new-instance v0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda3;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 927
    :try_start_15e
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 928
    invoke-virtual {v1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogShown()V
    :try_end_164
    .catchall {:try_start_15e .. :try_end_164} :catchall_165

    return-void

    :catchall_165
    move-exception v0

    .line 930
    const-string v1, "GboardPatches"

    const-string v2, "Failed to show slider dialog"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public showTextInputDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$TextValueConsumer;)V
    .registers 9

    .line 944
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const v1, 0x80001

    .line 945
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 947
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    if-nez p3, :cond_12

    .line 948
    const-string p3, ""

    :cond_12
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    .line 949
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 951
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 952
    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p2, 0x18

    .line 953
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->dp(I)I

    move-result p2

    const/4 v3, 0x0

    invoke-virtual {p3, v1, v2, p2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 954
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 958
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 959
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 960
    invoke-virtual {p1, p3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget p2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_dialog_save:I

    .line 961
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget p2, Ldev/jason/gboardpatches/extension/R$string;->gboard_patches_dialog_cancel:I

    .line 963
    invoke-direct {p0, p2}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->text(I)Ljava/lang/String;

    move-result-object p2

    .line 962
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 965
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 966
    new-instance p2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda17;

    invoke-direct {p2, p0, p1, p4, v0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda17;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;Landroid/app/AlertDialog;Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$TextValueConsumer;Landroid/widget/EditText;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 981
    new-instance p2, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda18;

    invoke-direct {p2, p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity$$ExternalSyntheticLambda18;-><init>(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 983
    :try_start_75
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 984
    invoke-virtual {p0}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->onManagedDialogShown()V

    .line 985
    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 986
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-interface {p0}, Landroid/text/Editable;->length()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setSelection(I)V
    :try_end_89
    .catchall {:try_start_75 .. :try_end_89} :catchall_8a

    return-void

    :catchall_8a
    move-exception p0

    .line 988
    const-string p1, "GboardPatches"

    const-string p2, "Failed to show text input dialog"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public submit(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsContract$Intent;)V
    .registers 3

    .line 354
    iget-object v0, p0, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->settingsOrchestrator:Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;

    .line 355
    invoke-static {p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;->featureIntent(Ljava/lang/Object;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;

    move-result-object p1

    .line 354
    invoke-virtual {v0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator;->accept(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Event;)Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;

    move-result-object p1

    invoke-direct {p0, p1}, Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;->applyOrchestration(Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsOrchestrator$Transition;)Z

    return-void
.end method
