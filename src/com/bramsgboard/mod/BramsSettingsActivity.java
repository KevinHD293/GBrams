package com.bramsgboard.mod;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Insets;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.view.DisplayCutout;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/**
 * Unified Apple Human Interface Guidelines (iOS 17/18 Settings) Hub for GBrams 1.0.2.
 * Full Android 15/16 edge-to-edge WindowInsets safe-area support + Sticky Top Live 3D Keyboard Dock.
 */
public class BramsSettingsActivity extends Activity {
    private static final int MATCH = -1;
    private static final int WRAP = -2;

    public interface SubPageBuilder {
        void populate(BramsSettingsActivity act, LinearLayout host);
    }

    public AppleHigUi.HigPalette hig;
    public boolean dark;
    public float dp;
    public int bg;
    public int fg;
    public int sub;
    public int fill;
    public int cardFill;
    public int accent;
    public SharedPreferences sp;

    private LinearLayout screenRoot;
    private LinearLayout headerSafeWrap;
    private LinearLayout rootNavHeader;
    private LinearLayout subNavHeader;
    private TextView subBackLabel;
    private TextView subPageTitle;

    private LinearLayout testBarWrap;
    private EditText testEdit;
    private TextView testToggleBtn;
    private boolean testBarOpen = false;

    /** Sticky dock above ScrollView so Live 3D Keyboard Preview stays pinned while scrolling 236 themes. */
    public LinearLayout stickyTopHost;

    private FrameLayout scrollBackdropFrame;
    private LiquidThemesUi.LiquidBlobBackdrop liquidBackdrop;
    private ScrollView mainScroll;
    private LinearLayout scrollInner;
    private LinearLayout setupBannerHost;
    public LinearLayout contentHost;

    private LinearLayout tabBarWrap;
    private LinearLayout tabBarRow;
    private final AppleHigUi.VectorGlyphView[] tabIcons = new AppleHigUi.VectorGlyphView[4];
    private final TextView[] tabLabels = new TextView[4];

    private int currentTab = 0;
    private boolean inSubPage = false;
    private int savedMainScrollY = 0;
    private boolean imeVisible = false;
    private int fallbackStatusBarPx = 0;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        requestWindowFeature(Window.FEATURE_NO_TITLE);

        BramsThemes.ensurePrefs(this);
        BramsThemes.onSystemConfigChanged(this, getResources() != null ? getResources().getConfiguration() : null);
        BramsEffects.ensurePrefs(this);

        hig = AppleHigUi.HigPalette.fromContext(this);
        dp = hig.dp;
        dark = hig.dark;
        sp = BramsPrefs.get(this);
        fallbackStatusBarPx = AppleHigUi.resolveResourceStatusBarHeightPx(this);

        bg = hig.bg;
        fg = hig.label;
        sub = hig.secondaryLabel;
        fill = hig.tertiary;
        cardFill = hig.card;
        accent = hig.blue;

        configureSystemBars();

        BramsSound.warmUp(this);

        screenRoot = new LinearLayout(this);
        screenRoot.setOrientation(LinearLayout.VERTICAL);
        screenRoot.setBackgroundColor(hig.bg);

        // 1. Safe-area Header Wrapper (protects Large Title & Back bar from status bar + camera cutout)
        headerSafeWrap = new LinearLayout(this);
        headerSafeWrap.setOrientation(LinearLayout.VERTICAL);
        headerSafeWrap.setBackgroundColor(hig.bg);
        int initTopInset = AppleHigUi.computeHeaderTopInsetPx(
                0, 0, fallbackStatusBarPx, isActivityInMultiWindow(), dp);
        headerSafeWrap.setPadding(0, initTopInset, 0, 0);

        rootNavHeader = buildRootHeader();
        headerSafeWrap.addView(rootNavHeader, new LinearLayout.LayoutParams(MATCH, WRAP));

        subNavHeader = buildSubPageHeader();
        subNavHeader.setVisibility(View.GONE);
        headerSafeWrap.addView(subNavHeader, new LinearLayout.LayoutParams(MATCH, WRAP));

        screenRoot.addView(headerSafeWrap, new LinearLayout.LayoutParams(MATCH, WRAP));

        // 2. Collapsible iOS Spotlight-style Live Keyboard Test Input
        testBarWrap = buildTestInputDrawer();
        testBarWrap.setVisibility(View.GONE);
        screenRoot.addView(testBarWrap, new LinearLayout.LayoutParams(MATCH, WRAP));

        // 3. Pinned Top Dock (outside ScrollView — keeps Live 3D Keyboard Preview visible while scrolling!)
        stickyTopHost = new LinearLayout(this);
        stickyTopHost.setOrientation(LinearLayout.VERTICAL);
        stickyTopHost.setBackgroundColor(hig.bg);
        stickyTopHost.setVisibility(View.GONE);
        screenRoot.addView(stickyTopHost, new LinearLayout.LayoutParams(MATCH, WRAP));

        // 4. Main Inset Grouped Scroll Area (with optional LiquidGboard 18.6.3 animated BlobView backdrop)
        scrollBackdropFrame = new FrameLayout(this);
        scrollBackdropFrame.setBackgroundColor(hig.bg);

        liquidBackdrop = LiquidThemesUi.createBlobBackdrop(this, dark);
        liquidBackdrop.setVisibility(View.GONE);
        scrollBackdropFrame.addView(liquidBackdrop, new FrameLayout.LayoutParams(MATCH, MATCH));

        mainScroll = new ScrollView(this);
        mainScroll.setBackgroundColor(hig.bg);
        mainScroll.setFillViewport(true);
        mainScroll.setVerticalScrollBarEnabled(false);

        scrollInner = new LinearLayout(this);
        scrollInner.setOrientation(LinearLayout.VERTICAL);
        int side = px(16);
        scrollInner.setPadding(side, px(4), side, px(28));

        setupBannerHost = new LinearLayout(this);
        setupBannerHost.setOrientation(LinearLayout.VERTICAL);
        scrollInner.addView(setupBannerHost, new LinearLayout.LayoutParams(MATCH, WRAP));

        contentHost = new LinearLayout(this);
        contentHost.setOrientation(LinearLayout.VERTICAL);
        scrollInner.addView(contentHost, new LinearLayout.LayoutParams(MATCH, WRAP));

        mainScroll.addView(scrollInner, new FrameLayout.LayoutParams(MATCH, WRAP));
        scrollBackdropFrame.addView(mainScroll, new FrameLayout.LayoutParams(MATCH, MATCH));
        screenRoot.addView(scrollBackdropFrame, new LinearLayout.LayoutParams(MATCH, 0, 1f));

        // 5. Bottom iOS 4-Tab UITabBar (pads for Android gesture pill / 3-button nav bar)
        tabBarWrap = buildBottomTabBar();
        screenRoot.addView(tabBarWrap, new LinearLayout.LayoutParams(MATCH, WRAP));

        installWindowInsetsHandling(screenRoot);
        setContentView(screenRoot);

        int startTab = resolveTabFromIntent(getIntent());
        switchToTab(startTab);
        if (!GBramsUpdater.handleInstallStatusIntent(this, getIntent())) {
            GBramsUpdater.checkOnAppOpen(this);
        }
    }

    @Override
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (screenRoot != null) {
            screenRoot.requestApplyInsets();
        }
    }

    private boolean isActivityInMultiWindow() {
        if (Build.VERSION.SDK_INT >= 24) {
            try {
                return isInMultiWindowMode();
            } catch (Throwable ignore) {}
        }
        return false;
    }

    private void configureSystemBars() {
        Window win = getWindow();
        if (win == null) return;
        win.setStatusBarColor(hig.bg);
        win.setNavigationBarColor(hig.tabBarBg);
        if (Build.VERSION.SDK_INT >= 30) {
            try {
                WindowInsetsController wic = win.getInsetsController();
                if (wic != null) {
                    int mask = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
                            | WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS;
                    wic.setSystemBarsAppearance(dark ? 0 : mask, mask);
                }
            } catch (Throwable ignore) {}
        }
        View decor = win.getDecorView();
        if (decor != null && Build.VERSION.SDK_INT >= 23) {
            int vis = decor.getSystemUiVisibility();
            if (!dark) {
                vis |= View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
                if (Build.VERSION.SDK_INT >= 26) vis |= View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
            } else {
                vis &= ~View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
                if (Build.VERSION.SDK_INT >= 26) vis &= ~View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
            }
            decor.setSystemUiVisibility(vis);
        }
    }

    private void installWindowInsetsHandling(final View root) {
        root.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
            @Override
            public WindowInsets onApplyWindowInsets(View v, WindowInsets insets) {
                if (insets == null) return insets;
                int sysTop = 0;
                int cutoutTop = 0;
                int navBottom = 0;
                int imeBottom = 0;
                int sideLeft = 0;
                int sideRight = 0;

                if (Build.VERSION.SDK_INT >= 30) {
                    Insets sys = insets.getInsets(WindowInsets.Type.systemBars());
                    Insets cut = insets.getInsets(WindowInsets.Type.displayCutout());
                    Insets ime = insets.getInsets(WindowInsets.Type.ime());
                    sysTop = sys.top;
                    cutoutTop = cut.top;
                    navBottom = sys.bottom;
                    imeBottom = ime.bottom;
                    sideLeft = Math.max(sys.left, cut.left);
                    sideRight = Math.max(sys.right, cut.right);
                } else {
                    sysTop = insets.getSystemWindowInsetTop();
                    navBottom = insets.getSystemWindowInsetBottom();
                    sideLeft = insets.getSystemWindowInsetLeft();
                    sideRight = insets.getSystemWindowInsetRight();
                    if (Build.VERSION.SDK_INT >= 28) {
                        DisplayCutout dc = insets.getDisplayCutout();
                        if (dc != null) {
                            cutoutTop = dc.getSafeInsetTop();
                            sideLeft = Math.max(sideLeft, dc.getSafeInsetLeft());
                            sideRight = Math.max(sideRight, dc.getSafeInsetRight());
                        }
                    }
                    if (navBottom > Math.round(96f * dp)) {
                        imeBottom = navBottom;
                        navBottom = 0;
                    }
                }

                int topSafe = AppleHigUi.computeHeaderTopInsetPx(
                        sysTop, cutoutTop, fallbackStatusBarPx, isActivityInMultiWindow(), dp);
                boolean nowIme = AppleHigUi.isImeInsetOpen(imeBottom, navBottom, dp);
                boolean keepBackdrop = AppleHigUi.shouldKeepBackdropBehindIme(
                        nowIme, liquidBackdrop != null && liquidBackdrop.getVisibility() == View.VISIBLE);
                imeVisible = nowIme;

                headerSafeWrap.setPadding(sideLeft, topSafe, sideRight, 0);
                testBarWrap.setPadding(px(16) + sideLeft, px(2), px(16) + sideRight, px(10));
                stickyTopHost.setPadding(sideLeft, 0, sideRight, 0);
                scrollInner.setPadding(
                        px(16) + sideLeft,
                        px(4),
                        px(16) + sideRight,
                        px(28) + (keepBackdrop ? Math.max(0, imeBottom) : 0));

                if (nowIme) {
                    tabBarWrap.setVisibility(View.GONE);
                    screenRoot.setPadding(0, 0, 0, keepBackdrop ? 0 : Math.max(0, imeBottom));
                } else {
                    tabBarWrap.setVisibility(View.VISIBLE);
                    screenRoot.setPadding(0, 0, 0, 0);
                    tabBarRow.setPadding(
                            px(4) + sideLeft,
                            px(6),
                            px(4) + sideRight,
                            AppleHigUi.computeBottomBarPaddingPx(px(8), navBottom));
                }

                boolean showSticky = AppleHigUi.shouldShowStickyTop(stickyTopHost.getChildCount(), nowIme);
                stickyTopHost.setVisibility(showSticky ? View.VISIBLE : View.GONE);
                return insets;
            }
        });
    }

    public LinearLayout prepareStickyTop() {
        stickyTopHost.removeAllViews();
        stickyTopHost.setVisibility(AppleHigUi.shouldShowStickyTop(1, imeVisible) ? View.VISIBLE : View.GONE);
        return stickyTopHost;
    }

    public void clearStickyTop() {
        if (stickyTopHost != null) {
            stickyTopHost.removeAllViews();
            stickyTopHost.setVisibility(View.GONE);
        }
    }

    public void setLiquidBackdropActive(boolean active) {
        if (liquidBackdrop != null) {
            liquidBackdrop.setVisibility(active ? View.VISIBLE : View.GONE);
            liquidBackdrop.setRunning(active);
        }
        if (mainScroll != null) {
            mainScroll.setBackgroundColor(active ? 0x00000000 : hig.bg);
        }
        if (screenRoot != null) {
            screenRoot.requestApplyInsets();
        }
    }

    public void refreshCurrentTab() {
        renderCurrentTab();
        if (mainScroll != null) {
            mainScroll.scrollTo(0, 0);
        }
    }

    private LinearLayout buildRootHeader() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.HORIZONTAL);
        box.setGravity(Gravity.CENTER_VERTICAL);
        box.setPadding(px(20), px(8), px(16), px(8));

        LinearLayout titleRow = new LinearLayout(this);
        titleRow.setOrientation(LinearLayout.HORIZONTAL);
        titleRow.setGravity(Gravity.BOTTOM);

        TextView largeTitle = AppleHigUi.label(this, "GBrams", 30f, hig.label, 2);
        titleRow.addView(largeTitle, new LinearLayout.LayoutParams(WRAP, WRAP));

        TextView verPill = AppleHigUi.label(this, GBramsUpdater.currentVersion(this), 11.5f, hig.secondaryLabel, 1);
        GradientDrawable vBg = new GradientDrawable();
        vBg.setCornerRadius(dp * 8f);
        vBg.setColor(hig.tertiary);
        verPill.setBackground(vBg);
        verPill.setPadding(px(7), px(2), px(7), px(2));
        LinearLayout.LayoutParams vlp = new LinearLayout.LayoutParams(WRAP, WRAP);
        vlp.leftMargin = px(8);
        vlp.bottomMargin = px(5);
        titleRow.addView(verPill, vlp);

        box.addView(titleRow, new LinearLayout.LayoutParams(0, WRAP, 1f));

        // Right action pill: "Gõ thử"
        LinearLayout testPill = new LinearLayout(this);
        testPill.setOrientation(LinearLayout.HORIZONTAL);
        testPill.setGravity(Gravity.CENTER_VERTICAL);
        testPill.setPadding(px(12), px(7), px(12), px(7));
        GradientDrawable pBg = new GradientDrawable();
        pBg.setCornerRadius(dp * 16f);
        pBg.setColor((hig.blue & 0x00FFFFFF) | (dark ? 0x2E000000 : 0x18000000));
        testPill.setBackground(pBg);

        AppleHigUi.VectorGlyphView kbIc = new AppleHigUi.VectorGlyphView(this, AppleHigUi.ICON_KEYBOARD, hig.blue);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(px(16), px(16));
        ilp.rightMargin = px(6);
        testPill.addView(kbIc, ilp);

        testToggleBtn = AppleHigUi.label(this, "Gõ thử", 13.5f, hig.blue, 1);
        testPill.addView(testToggleBtn);

        testPill.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                setTestDrawerOpen(!testBarOpen);
            }
        });
        box.addView(testPill, new LinearLayout.LayoutParams(WRAP, WRAP));
        return box;
    }

    private LinearLayout buildSubPageHeader() {
        LinearLayout outer = new LinearLayout(this);
        outer.setOrientation(LinearLayout.VERTICAL);
        outer.setBackgroundColor(hig.bg);

        FrameLayout bar = new FrameLayout(this);
        bar.setMinimumHeight(px(46));
        bar.setPadding(px(8), px(4), px(12), px(6));

        LinearLayout backRow = new LinearLayout(this);
        backRow.setOrientation(LinearLayout.HORIZONTAL);
        backRow.setGravity(Gravity.CENTER_VERTICAL);
        backRow.setPadding(px(4), px(6), px(12), px(6));
        AppleHigUi.VectorGlyphView chev = new AppleHigUi.VectorGlyphView(this, AppleHigUi.ICON_CHEVRON_LEFT, hig.blue);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(px(18), px(18));
        clp.rightMargin = px(2);
        backRow.addView(chev, clp);

        subBackLabel = AppleHigUi.label(this, "Giao diện", 16f, hig.blue, 0);
        backRow.addView(subBackLabel);
        backRow.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                BramsSound.playFx(BramsSettingsActivity.this, BramsSound.FX_SWITCH);
                closeSubPage();
            }
        });
        bar.addView(backRow, new FrameLayout.LayoutParams(WRAP, WRAP, Gravity.START | Gravity.CENTER_VERTICAL));

        subPageTitle = AppleHigUi.label(this, "", 16.5f, hig.label, 1);
        subPageTitle.setSingleLine(true);
        FrameLayout.LayoutParams tlp = new FrameLayout.LayoutParams(WRAP, WRAP, Gravity.CENTER);
        tlp.leftMargin = px(96);
        tlp.rightMargin = px(64);
        bar.addView(subPageTitle, tlp);

        outer.addView(bar, new LinearLayout.LayoutParams(MATCH, WRAP));

        View sep = new View(this);
        sep.setBackgroundColor(hig.separator);
        outer.addView(sep, new LinearLayout.LayoutParams(MATCH, Math.max(1, Math.round(dp * 0.55f))));
        return outer;
    }

    private LinearLayout buildTestInputDrawer() {
        LinearLayout wrap = new LinearLayout(this);
        wrap.setOrientation(LinearLayout.VERTICAL);
        wrap.setPadding(px(16), px(2), px(16), px(10));

        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        GradientDrawable bgGd = new GradientDrawable();
        bgGd.setCornerRadius(dp * 12f);
        bgGd.setColor(hig.card);
        row.setBackground(bgGd);
        row.setPadding(px(12), px(6), px(8), px(6));

        testEdit = new EditText(this);
        testEdit.setHint("Gõ thử Tiếng Việt Telex, cảm nhận âm phím & độ nảy…");
        testEdit.setTextColor(hig.label);
        testEdit.setHintTextColor(hig.secondaryLabel);
        testEdit.setTextSize(15f);
        testEdit.setBackground(null);
        testEdit.setInputType(131073);
        testEdit.setMinLines(1);
        testEdit.setMaxLines(2);
        testEdit.setPadding(px(2), px(6), px(6), px(6));
        row.addView(testEdit, new LinearLayout.LayoutParams(0, WRAP, 1f));

        TextView doneBtn = AppleHigUi.label(this, "Xong", 14.5f, hig.blue, 1);
        doneBtn.setPadding(px(10), px(8), px(8), px(8));
        doneBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                setTestDrawerOpen(false);
            }
        });
        row.addView(doneBtn, new LinearLayout.LayoutParams(WRAP, WRAP));

        wrap.addView(row, new LinearLayout.LayoutParams(MATCH, WRAP));
        return wrap;
    }

    private void setTestDrawerOpen(boolean open) {
        testBarOpen = open;
        testBarWrap.setVisibility(open ? View.VISIBLE : View.GONE);
        if (testToggleBtn != null) {
            testToggleBtn.setText(open ? "Đóng thử" : "Gõ thử");
        }
        try {
            InputMethodManager imm = (InputMethodManager) getSystemService(Context.INPUT_METHOD_SERVICE);
            if (open) {
                testEdit.requestFocus();
                if (imm != null) imm.showSoftInput(testEdit, InputMethodManager.SHOW_IMPLICIT);
            } else {
                testEdit.clearFocus();
                if (imm != null) imm.hideSoftInputFromWindow(testEdit.getWindowToken(), 0);
            }
        } catch (Throwable ignore) {}
    }

    private LinearLayout buildBottomTabBar() {
        LinearLayout outer = new LinearLayout(this);
        outer.setOrientation(LinearLayout.VERTICAL);
        outer.setBackgroundColor(hig.tabBarBg);

        View sep = new View(this);
        sep.setBackgroundColor(hig.separator);
        outer.addView(sep, new LinearLayout.LayoutParams(MATCH, Math.max(1, Math.round(dp * 0.55f))));

        tabBarRow = new LinearLayout(this);
        tabBarRow.setOrientation(LinearLayout.HORIZONTAL);
        tabBarRow.setGravity(Gravity.CENTER_VERTICAL);
        tabBarRow.setPadding(px(4), px(6), px(4), px(8));

        for (int i = 0; i < AppleHigUi.TAB_LABELS.length; i++) {
            final int tabIdx = i;
            LinearLayout item = new LinearLayout(this);
            item.setOrientation(LinearLayout.VERTICAL);
            item.setGravity(Gravity.CENTER);
            item.setPadding(px(4), px(2), px(4), px(2));
            item.setClickable(true);

            AppleHigUi.VectorGlyphView ic = new AppleHigUi.VectorGlyphView(
                    this, AppleHigUi.TAB_ICONS[i], hig.secondaryLabel);
            tabIcons[i] = ic;
            item.addView(ic, new LinearLayout.LayoutParams(px(23), px(23)));

            TextView lbl = AppleHigUi.label(this, AppleHigUi.TAB_LABELS[i], 10.5f, hig.secondaryLabel, 0);
            lbl.setSingleLine(true);
            lbl.setPadding(0, px(2), 0, 0);
            tabLabels[i] = lbl;
            item.addView(lbl, new LinearLayout.LayoutParams(WRAP, WRAP));

            item.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (inSubPage || currentTab != tabIdx) {
                        BramsSound.playFx(BramsSettingsActivity.this, BramsSound.FX_SWITCH);
                        switchToTab(tabIdx);
                    }
                }
            });
            tabBarRow.addView(item, new LinearLayout.LayoutParams(0, WRAP, 1f));
        }
        outer.addView(tabBarRow, new LinearLayout.LayoutParams(MATCH, WRAP));
        return outer;
    }

    public void openSubPage(String backTitle, String title, SubPageBuilder builder) {
        if (!inSubPage) {
            savedMainScrollY = mainScroll != null ? mainScroll.getScrollY() : 0;
        }
        inSubPage = true;
        rootNavHeader.setVisibility(View.GONE);
        subNavHeader.setVisibility(View.VISIBLE);
        subBackLabel.setText(backTitle != null ? backTitle : AppleHigUi.TAB_LABELS[currentTab]);
        subPageTitle.setText(title != null ? title : "");
        clearStickyTop();
        setLiquidBackdropActive(false);
        setupBannerHost.removeAllViews();
        contentHost.removeAllViews();
        if (builder != null) {
            builder.populate(this, contentHost);
        }
        if (mainScroll != null) {
            mainScroll.scrollTo(0, 0);
        }
    }

    public void closeSubPage() {
        if (!inSubPage) return;
        inSubPage = false;
        subNavHeader.setVisibility(View.GONE);
        rootNavHeader.setVisibility(View.VISIBLE);
        renderCurrentTab();
        final int targetY = savedMainScrollY;
        if (mainScroll != null) {
            mainScroll.post(new Runnable() {
                @Override
                public void run() {
                    mainScroll.scrollTo(0, targetY);
                }
            });
        }
    }

    @Override
    public void onBackPressed() {
        if (inSubPage) {
            closeSubPage();
            return;
        }
        if (testBarOpen) {
            setTestDrawerOpen(false);
            return;
        }
        super.onBackPressed();
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (GBramsUpdater.handleInstallStatusIntent(this, intent)) {
            return;
        }
        setIntent(intent);
        switchToTab(resolveTabFromIntent(intent));
        GBramsUpdater.checkOnAppOpen(this);
    }

    @Override
    protected void onResume() {
        super.onResume();
        BramsThemes.onSystemConfigChanged(this, getResources() != null ? getResources().getConfiguration() : null);
        if (hig != null && hig.dark != BramsPrefs.isSystemDark(this)) {
            recreate();
            return;
        }
        GBramsUpdater.onActivityResume(this);
        if (liquidBackdrop != null && liquidBackdrop.getVisibility() == View.VISIBLE) {
            liquidBackdrop.setRunning(true);
        }
        setStickyPreviewRunning(true);
        if (!inSubPage && setupBannerHost != null) {
            if (currentTab != 3) {
                GBramsTypingUi.populateSetupBannerIfNeeded(hig, setupBannerHost);
            } else {
                setupBannerHost.removeAllViews();
            }
        }
        BramsSoundUi.onActivityResume();
        GBramsTypingUi.onActivityResume();
    }

    @Override
    protected void onPause() {
        if (liquidBackdrop != null) {
            liquidBackdrop.setRunning(false);
        }
        setStickyPreviewRunning(false);
        super.onPause();
    }

    @Override
    public boolean dispatchTouchEvent(android.view.MotionEvent ev) {
        if (liquidBackdrop != null) {
            liquidBackdrop.notifyActivityTouch();
        }
        return super.dispatchTouchEvent(ev);
    }

    @Override
    public void onTrimMemory(int level) {
        super.onTrimMemory(level);
        if (level >= TRIM_MEMORY_UI_HIDDEN) {
            BramsCustomKeysUi.trimCaches();
        }
    }

    private void setStickyPreviewRunning(boolean running) {
        if (stickyTopHost == null) return;
        toggleCanvasInTree(stickyTopHost, running);
    }

    private static void toggleCanvasInTree(View v, boolean running) {
        if (v instanceof BramsCanvasView) {
            if (running) ((BramsCanvasView) v).wakeUp();
            else ((BramsCanvasView) v).pauseAndReleaseTransient();
            return;
        }
        if (v instanceof android.view.ViewGroup) {
            android.view.ViewGroup vg = (android.view.ViewGroup) v;
            for (int i = 0, n = vg.getChildCount(); i < n; i++) {
                toggleCanvasInTree(vg.getChildAt(i), running);
            }
        }
    }

    private int resolveTabFromIntent(Intent intent) {
        if (intent == null) return 0;
        return AppleHigUi.resolveTabIndex(intent.getStringExtra("section"));
    }

    public void switchToTab(int idx) {
        inSubPage = false;
        savedMainScrollY = 0;
        subNavHeader.setVisibility(View.GONE);
        rootNavHeader.setVisibility(View.VISIBLE);
        currentTab = Math.max(0, Math.min(AppleHigUi.TAB_LABELS.length - 1, idx));

        for (int i = 0; i < AppleHigUi.TAB_LABELS.length; i++) {
            boolean sel = (i == currentTab);
            int col = sel ? hig.blue : hig.secondaryLabel;
            tabIcons[i].setColor(col);
            tabLabels[i].setTextColor(col);
            tabLabels[i].setTypeface(AppleHigUi.cachedTypeface(sel ? 1 : 0));
        }

        renderCurrentTab();
        if (mainScroll != null) {
            mainScroll.scrollTo(0, 0);
        }
    }

    private void renderCurrentTab() {
        clearStickyTop();
        setLiquidBackdropActive(false);
        contentHost.removeAllViews();
        if (setupBannerHost != null) {
            if (currentTab != 3) {
                GBramsTypingUi.populateSetupBannerIfNeeded(hig, setupBannerHost);
            } else {
                setupBannerHost.removeAllViews();
            }
        }
        if (currentTab == 0) {
            BramsThemesUi.populateThemesTab(this, contentHost);
        } else if (currentTab == 1) {
            BramsSoundUi.populateSoundTab(this, contentHost);
        } else if (currentTab == 2) {
            BramsLightsUi.populateLightsTab(this, contentHost);
        } else {
            GBramsTypingUi.populateTypingTab(this, contentHost);
        }
    }

    public int px(float v) {
        return Math.round(dp * v);
    }
}
