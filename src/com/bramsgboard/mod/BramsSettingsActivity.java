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
import android.os.SystemClock;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.DisplayCutout;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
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

    private EditText appSearchEdit;
    private TextView appSearchClearBtn;
    private TextView appSearchCancelBtn;
    private boolean searchActive = false;
    private boolean suppressSearchWatcher = false;

    private Object mBackCallbackObj;
    private boolean mBackCallbackRegistered = false;
    private int edgeSwipePtrId = -1;
    private float edgeDownX;
    private float edgeDownY;
    private boolean edgeSwipeTriggered = false;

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
        scrollInner.setFocusable(true);
        scrollInner.setFocusableInTouchMode(true);
        scrollInner.setDescendantFocusability(ViewGroup.FOCUS_BEFORE_DESCENDANTS);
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

                boolean showSticky = !searchActive && AppleHigUi.shouldShowStickyTop(stickyTopHost.getChildCount(), nowIme);
                stickyTopHost.setVisibility(showSticky ? View.VISIBLE : View.GONE);
                return insets;
            }
        });
    }

    public LinearLayout prepareStickyTop() {
        stickyTopHost.removeAllViews();
        stickyTopHost.setVisibility((!searchActive && AppleHigUi.shouldShowStickyTop(1, imeVisible)) ? View.VISIBLE : View.GONE);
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
        LinearLayout outer = new LinearLayout(this);
        outer.setOrientation(LinearLayout.VERTICAL);
        outer.setFocusable(true);
        outer.setFocusableInTouchMode(true);
        outer.setDescendantFocusability(ViewGroup.FOCUS_BEFORE_DESCENDANTS);

        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.HORIZONTAL);
        box.setGravity(Gravity.CENTER_VERTICAL);
        box.setPadding(px(20), px(8), px(16), px(6));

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
        outer.addView(box, new LinearLayout.LayoutParams(MATCH, WRAP));

        // Apple HIG Spotlight Function Search Bar (searches all 40+ features across all 4 tabs & subpages)
        LinearLayout searchWrap = new LinearLayout(this);
        searchWrap.setOrientation(LinearLayout.HORIZONTAL);
        searchWrap.setGravity(Gravity.CENTER_VERTICAL);
        searchWrap.setPadding(px(16), px(2), px(16), px(8));

        LinearLayout searchPill = new LinearLayout(this);
        searchPill.setOrientation(LinearLayout.HORIZONTAL);
        searchPill.setGravity(Gravity.CENTER_VERTICAL);
        GradientDrawable spBg = new GradientDrawable();
        spBg.setCornerRadius(dp * 10f);
        spBg.setColor(hig.tertiary);
        searchPill.setBackground(spBg);
        searchPill.setPadding(px(10), px(2), px(8), px(2));

        AppleHigUi.VectorGlyphView magIcon = new AppleHigUi.VectorGlyphView(this, AppleHigUi.ICON_SEARCH, hig.secondaryLabel);
        LinearLayout.LayoutParams milp = new LinearLayout.LayoutParams(px(16), px(16));
        milp.rightMargin = px(8);
        searchPill.addView(magIcon, milp);

        appSearchEdit = new EditText(this);
        appSearchEdit.setHint("Tìm chức năng, cài đặt trong GBrams…");
        appSearchEdit.setTextColor(hig.label);
        appSearchEdit.setHintTextColor(hig.secondaryLabel);
        appSearchEdit.setTextSize(14.5f);
        appSearchEdit.setSingleLine(true);
        appSearchEdit.setBackground(null);
        appSearchEdit.setPadding(0, px(6), 0, px(6));
        searchPill.addView(appSearchEdit, new LinearLayout.LayoutParams(0, WRAP, 1f));

        appSearchClearBtn = AppleHigUi.label(this, "×", 18f, hig.secondaryLabel, 1);
        appSearchClearBtn.setPadding(px(8), 0, px(4), 0);
        appSearchClearBtn.setVisibility(View.GONE);
        appSearchClearBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (appSearchEdit != null) appSearchEdit.setText("");
            }
        });
        searchPill.addView(appSearchClearBtn, new LinearLayout.LayoutParams(WRAP, WRAP));
        searchWrap.addView(searchPill, new LinearLayout.LayoutParams(0, WRAP, 1f));

        appSearchCancelBtn = AppleHigUi.label(this, "Huỷ", 14.5f, hig.blue, 1);
        appSearchCancelBtn.setPadding(px(10), px(6), px(2), px(6));
        appSearchCancelBtn.setVisibility(View.GONE);
        appSearchCancelBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                exitSearchMode();
            }
        });
        searchWrap.addView(appSearchCancelBtn, new LinearLayout.LayoutParams(WRAP, WRAP));

        appSearchEdit.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                boolean hasText = appSearchEdit.getText() != null && appSearchEdit.getText().length() > 0;
                appSearchCancelBtn.setVisibility((hasFocus || hasText) ? View.VISIBLE : View.GONE);
            }
        });

        appSearchEdit.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
            @Override
            public void afterTextChanged(Editable s) {
                if (suppressSearchWatcher) return;
                String q = s != null ? s.toString() : "";
                boolean nonEmpty = !q.trim().isEmpty();
                appSearchClearBtn.setVisibility(q.isEmpty() ? View.GONE : View.VISIBLE);
                appSearchCancelBtn.setVisibility((nonEmpty || appSearchEdit.hasFocus()) ? View.VISIBLE : View.GONE);
                onAppSearchQueryChanged(q);
            }
        });

        outer.addView(searchWrap, new LinearLayout.LayoutParams(MATCH, WRAP));
        return outer;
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

    public void openTestDrawerForPreview() {
        setTestDrawerOpen(true);
    }

    private void setTestDrawerOpen(boolean open) {
        testBarOpen = open;
        testBarWrap.setVisibility(open ? View.VISIBLE : View.GONE);
        if (testToggleBtn != null) {
            testToggleBtn.setText(open ? "Đóng thử" : "Gõ thử");
        }
        syncBackCallbackRegistration();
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

    private void hideKeyboardFromFocus() {
        try {
            View foc = getCurrentFocus();
            if (foc != null) {
                foc.clearFocus();
                InputMethodManager imm = (InputMethodManager) getSystemService(Context.INPUT_METHOD_SERVICE);
                if (imm != null) imm.hideSoftInputFromWindow(foc.getWindowToken(), 0);
            }
            if (scrollInner != null) {
                scrollInner.requestFocus();
            }
        } catch (Throwable ignore) {}
    }

    private void onAppSearchQueryChanged(String query) {
        String trimmed = query != null ? query.trim() : "";
        if (trimmed.isEmpty()) {
            if (searchActive) {
                searchActive = false;
                syncBackCallbackRegistration();
                renderCurrentTab();
                if (mainScroll != null) mainScroll.scrollTo(0, 0);
            }
            return;
        }
        searchActive = true;
        inSubPage = false;
        subNavHeader.setVisibility(View.GONE);
        rootNavHeader.setVisibility(View.VISIBLE);
        clearStickyTop();
        setLiquidBackdropActive(false);
        setupBannerHost.removeAllViews();
        syncBackCallbackRegistration();
        GBramsSearch.populateSearchResults(this, contentHost, trimmed);
        if (mainScroll != null) {
            mainScroll.scrollTo(0, 0);
        }
    }

    public void exitSearchMode() {
        boolean wasSearching = searchActive;
        searchActive = false;
        if (appSearchEdit != null) {
            suppressSearchWatcher = true;
            appSearchEdit.setText("");
            suppressSearchWatcher = false;
            appSearchEdit.clearFocus();
        }
        if (appSearchClearBtn != null) appSearchClearBtn.setVisibility(View.GONE);
        if (appSearchCancelBtn != null) appSearchCancelBtn.setVisibility(View.GONE);
        hideKeyboardFromFocus();
        syncBackCallbackRegistration();
        if (wasSearching) {
            renderCurrentTab();
            if (mainScroll != null) mainScroll.scrollTo(0, 0);
        }
    }

    public void exitSearchAndSwitchTab(int tabIdx) {
        searchActive = false;
        if (appSearchEdit != null) {
            suppressSearchWatcher = true;
            appSearchEdit.setText("");
            suppressSearchWatcher = false;
            appSearchEdit.clearFocus();
        }
        if (appSearchClearBtn != null) appSearchClearBtn.setVisibility(View.GONE);
        if (appSearchCancelBtn != null) appSearchCancelBtn.setVisibility(View.GONE);
        hideKeyboardFromFocus();
        switchToTab(tabIdx);
    }

    public void exitSearchAndOpenCustomKeys() {
        exitSearchAndSwitchTab(0);
        openSubPage("Giao diện", "Nắp phím tuỳ chỉnh", new SubPageBuilder() {
            @Override
            public void populate(BramsSettingsActivity act, LinearLayout subHost) {
                BramsCustomKeysUi.populateCustomKeysPage(act, subHost);
            }
        });
    }

    public void exitSearchAndOpenFrameTypography() {
        exitSearchAndSwitchTab(0);
        openSubPage("Giao diện", "Khung & Ký tự", new SubPageBuilder() {
            @Override
            public void populate(BramsSettingsActivity act, LinearLayout subHost) {
                BramsThemesUi.populateFrameTypographySubPage(act, act.hig, act.sp, subHost);
            }
        });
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

    public static boolean shouldInterceptBackNavigation(boolean inSubPage, boolean searchActive, boolean testBarOpen) {
        return inSubPage || searchActive || testBarOpen;
    }

    public static boolean shouldTriggerEdgeSwipeBack(
            boolean inSubPage, float downX, float curX, float downY, float curY, float dp) {
        if (!inSubPage) return false;
        float effDp = dp > 0.25f ? dp : 3.0f;
        if (downX < 0f || downX > 32f * effDp) return false;
        float dx = curX - downX;
        float dy = Math.abs(curY - downY);
        return dx >= 64f * effDp && dx > dy * 1.6f;
    }

    private static final class Api33BackHelper {
        static Object createCallback(final BramsSettingsActivity act) {
            return new android.window.OnBackInvokedCallback() {
                @Override
                public void onBackInvoked() {
                    act.handleBackNavigation();
                }
            };
        }

        static void setRegistered(Activity act, Object cbObj, boolean register) {
            if (!(cbObj instanceof android.window.OnBackInvokedCallback)) return;
            android.window.OnBackInvokedDispatcher disp = act.getOnBackInvokedDispatcher();
            if (disp == null) return;
            android.window.OnBackInvokedCallback cb = (android.window.OnBackInvokedCallback) cbObj;
            if (register) {
                disp.registerOnBackInvokedCallback(android.window.OnBackInvokedDispatcher.PRIORITY_DEFAULT, cb);
            } else {
                disp.unregisterOnBackInvokedCallback(cb);
            }
        }
    }

    private void syncBackCallbackRegistration() {
        if (Build.VERSION.SDK_INT < 33) return;
        boolean want = shouldInterceptBackNavigation(inSubPage, searchActive, testBarOpen);
        if (want == mBackCallbackRegistered) return;
        try {
            if (mBackCallbackObj == null) {
                mBackCallbackObj = Api33BackHelper.createCallback(this);
            }
            Api33BackHelper.setRegistered(this, mBackCallbackObj, want);
            mBackCallbackRegistered = want;
        } catch (Throwable ignore) {}
    }

    boolean handleBackNavigation() {
        if (inSubPage) {
            closeSubPage();
            return true;
        }
        if (searchActive) {
            exitSearchMode();
            return true;
        }
        if (testBarOpen) {
            setTestDrawerOpen(false);
            return true;
        }
        return false;
    }

    public void openSubPage(String backTitle, String title, SubPageBuilder builder) {
        if (!inSubPage) {
            savedMainScrollY = mainScroll != null ? mainScroll.getScrollY() : 0;
        }
        hideKeyboardFromFocus();
        inSubPage = true;
        syncBackCallbackRegistration();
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
        if (scrollInner != null) {
            scrollInner.requestFocus();
        }
        if (mainScroll != null) {
            mainScroll.scrollTo(0, 0);
        }
    }

    public void closeSubPage() {
        if (!inSubPage) return;
        hideKeyboardFromFocus();
        inSubPage = false;
        syncBackCallbackRegistration();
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
        if (handleBackNavigation()) {
            return;
        }
        super.onBackPressed();
    }

    @Override
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        if (keyCode == KeyEvent.KEYCODE_BACK
                && event != null
                && event.getRepeatCount() == 0
                && shouldInterceptBackNavigation(inSubPage, searchActive, testBarOpen)) {
            if (handleBackNavigation()) {
                return true;
            }
        }
        return super.onKeyDown(keyCode, event);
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
    protected void onDestroy() {
        if (Build.VERSION.SDK_INT >= 33 && mBackCallbackRegistered && mBackCallbackObj != null) {
            try {
                Api33BackHelper.setRegistered(this, mBackCallbackObj, false);
            } catch (Throwable ignore) {}
            mBackCallbackRegistered = false;
        }
        super.onDestroy();
    }

    @Override
    public boolean dispatchTouchEvent(MotionEvent ev) {
        if (liquidBackdrop != null) {
            liquidBackdrop.notifyActivityTouch();
        }
        if (ev != null && inSubPage) {
            int act = ev.getActionMasked();
            if (act == MotionEvent.ACTION_DOWN) {
                edgeSwipePtrId = ev.getPointerId(0);
                edgeDownX = ev.getX(0);
                edgeDownY = ev.getY(0);
                edgeSwipeTriggered = false;
            } else if (act == MotionEvent.ACTION_MOVE && edgeSwipePtrId != -1) {
                if (edgeSwipeTriggered) {
                    return true;
                }
                int idx = ev.findPointerIndex(edgeSwipePtrId);
                if (idx >= 0 && ev.getPointerCount() == 1
                        && shouldTriggerEdgeSwipeBack(inSubPage, edgeDownX, ev.getX(idx), edgeDownY, ev.getY(idx), dp)) {
                    edgeSwipeTriggered = true;
                    long now = SystemClock.uptimeMillis();
                    MotionEvent cancel = MotionEvent.obtain(now, now, MotionEvent.ACTION_CANCEL, 0f, 0f, 0);
                    try {
                        super.dispatchTouchEvent(cancel);
                    } finally {
                        cancel.recycle();
                    }
                    BramsSound.playFx(this, BramsSound.FX_SWITCH);
                    closeSubPage();
                    return true;
                }
            } else if (act == MotionEvent.ACTION_UP || act == MotionEvent.ACTION_CANCEL) {
                boolean consumed = edgeSwipeTriggered;
                edgeSwipePtrId = -1;
                edgeSwipeTriggered = false;
                if (consumed) {
                    return true;
                }
            }
        } else if (ev != null && (ev.getActionMasked() == MotionEvent.ACTION_UP
                || ev.getActionMasked() == MotionEvent.ACTION_CANCEL)) {
            edgeSwipePtrId = -1;
            edgeSwipeTriggered = false;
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
        if (searchActive) {
            searchActive = false;
            if (appSearchEdit != null) {
                suppressSearchWatcher = true;
                appSearchEdit.setText("");
                suppressSearchWatcher = false;
                appSearchEdit.clearFocus();
            }
            if (appSearchClearBtn != null) appSearchClearBtn.setVisibility(View.GONE);
            if (appSearchCancelBtn != null) appSearchCancelBtn.setVisibility(View.GONE);
        }
        syncBackCallbackRegistration();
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
