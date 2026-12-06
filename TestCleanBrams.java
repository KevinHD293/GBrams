package com.bramsgboard.mod;

import java.io.File;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

/**
 * Automated JVM verification of BramsThemeCatalog, BramsThemes, BramsEffects, BramsSound,
 * and transplanted Brams core artifacts (classes10.dex + brams_res.apk).
 */
public final class TestCleanBrams {
    public static void main(String[] args) {
        // 1. Verify all 236 Brams themes, 22 collections, and 18 keycap profiles (zero stock Gboard 'off' themes!)
        if (BramsThemeCatalog.COUNT != 236 || BramsThemeCatalog.IDS.length != 236 || BramsThemeCatalog.NAMES.length != 236) {
            throw new AssertionError("Expected 236 themes, got " + BramsThemeCatalog.COUNT);
        }
        if (BramsThemeCatalog.COLL_IDS.length != 22 || BramsThemeCatalog.COLL_NAMES.length != 22) {
            throw new AssertionError("Expected 22 collections, got " + BramsThemeCatalog.COLL_IDS.length);
        }
        if (BramsThemeCatalog.SHAPE_IDS.length != 18 || BramsThemeCatalog.SHAPE_NAMES.length != 18) {
            throw new AssertionError("Expected 18 Brams keycap shapes, got " + BramsThemeCatalog.SHAPE_IDS.length);
        }

        Set<String> seenIds = new HashSet<String>();
        for (int i = 0; i < BramsThemeCatalog.COUNT; i++) {
            String tid = BramsThemeCatalog.IDS[i];
            String tname = BramsThemeCatalog.NAMES[i];
            String coll = BramsThemeCatalog.THEME_COLLS[i];
            if (tid == null || tid.isEmpty() || "off".equals(tid) || tname == null || tname.isEmpty()) {
                throw new AssertionError("Invalid or stock 'off' theme at " + i + ": " + tid);
            }
            if (!seenIds.add(tid)) {
                throw new AssertionError("Duplicate theme id: " + tid);
            }
            boolean validColl = false;
            for (String c : BramsThemeCatalog.COLL_IDS) {
                if (c.equals(coll)) {
                    validColl = true;
                    break;
                }
            }
            if (!validColl) {
                throw new AssertionError("Unknown collection '" + coll + "' for theme " + tid);
            }
        }

        for (String req : new String[]{"braun", "morph", "supimpa", "supimpa2", "ex_onyx_gold", "st_star", "eanasir", "sator", "unibody"}) {
            if (BramsThemes.findThemeIndex(req) < 0) {
                throw new AssertionError("Missing signature Brams theme: " + req);
            }
        }
        if (BramsThemes.findThemeIndex("off") != -1) {
            throw new AssertionError("Stock 'off' theme must not exist!");
        }
        if (!"chiclet".equals(BramsThemes.effectiveKeycapIdForTheme("unibody", "sa"))) {
            throw new AssertionError("Unibody preset must override keycap shape to chiclet!");
        }
        if (!"sa".equals(BramsThemes.effectiveKeycapIdForTheme("braun", "sa"))) {
            throw new AssertionError("Standard theme must keep user keycap shape!");
        }

        // 2. Verify transplanted verbatim Brams artifacts exist on disk
        File c10 = new File("out_dex/classes10.dex");
        if (!c10.isFile()) c10 = new File("prebuilt/classes10.dex");
        File bRes = new File("out_res/brams_res.apk");
        if (!bRes.isFile()) bRes = new File("prebuilt/brams_res.apk");
        if (!c10.isFile() || c10.length() < 4_000_000L) {
            throw new AssertionError("Missing or truncated classes10.dex: " + c10.length());
        }
        if (!bRes.isFile() || bRes.length() < 500_000L) {
            throw new AssertionError("Missing or truncated brams_res.apk: " + bRes.length());
        }

        // 3. Verify all 13 RGB modes & swatches
        if (BramsEffects.RGB_MODES.length != 13 || BramsEffects.RGB_SWATCHES.length != 24) {
            throw new AssertionError("RGB modes/swatches count mismatch!");
        }
        for (String mode : BramsEffects.RGB_MODES) {
            int c1 = BramsEffects.evalRgbColor(mode, 1, 50, 65, 220f, 180f, 0f, 0f, 1080f, 700f, 0.8f, 12345L, false);
            int c2 = BramsEffects.evalRgbColor(mode, -16719617, 80, 40, 540f, 350f, 0f, 0f, 1080f, 700f, 0.0f, 67890L, false);
            if (!"off".equals(mode) && (c1 == 0 || c2 == 0)) {
                throw new AssertionError("RGB mode returned 0: " + mode);
            }
        }

        // 4. Verify all 14 switch profiles & 231 WAV files on disk
        if (BramsSound.PROFILES.length != 14) {
            throw new AssertionError("Expected 14 switch profiles!");
        }
        File wavDir = new File("prebuilt/brams_snd");
        if (!wavDir.isDirectory()) wavDir = new File("/opt/openclaw/gboard-mod/brams_raw/res/raw");
        String[] wavs = wavDir.list();
        Set<String> wavSet = new HashSet<String>(Arrays.asList(wavs != null ? wavs : new String[0]));
        int totalWav = 0;
        for (String w : wavSet) {
            if (w.startsWith("snd_") && w.endsWith(".wav")) totalWav++;
        }
        if (totalWav != 231) {
            throw new AssertionError("Expected 231 WAVs, found " + totalWav);
        }
        for (String prof : BramsSound.PROFILES) {
            if (!wavSet.contains("snd_" + prof + "_letter_down_1.wav")) {
                throw new AssertionError("Missing letter down WAV for profile: " + prof);
            }
        }

        // 5. Verify Standard Vietnamese Telex engine (BramsTelex) across 60+ real-world cases!
        String[][] telexCases = new String[][]{
            // Standalone w -> ư & uo + w -> ươ / ươc / ước (user's exact requested examples!)
            {"w", "ư"},
            {"W", "Ư"},
            {"tw", "tư"},
            {"twj", "tự"},
            {"nhw", "như"},
            {"nhwng", "nhưng"},
            {"uow", "ươ"},
            {"uowc", "ươc"},
            {"uowcs", "ước"},
            {"uocw", "ươc"},
            {"uocws", "ước"},
            {"woc", "ươc"},
            {"wocs", "ước"},
            {"uwoc", "ươc"},
            {"uwocs", "ước"},
            {"Uowcs", "Ước"},
            {"UOWCS", "ƯỚC"},
            // Classic ươ syllables & delayed w
            {"dduowcj", "được"},
            {"dduocwj", "được"},
            {"ddwocj", "được"},
            {"duowcdj", "được"},
            {"Dduowcj", "Được"},
            {"DDUOWCJ", "ĐƯỢC"},
            {"thuowng", "thương"},
            {"thuongw", "thương"},
            {"thwong", "thương"},
            {"nguowif", "người"},
            {"nguoiwf", "người"},
            {"huowu", "hươu"},
            {"huouw", "hươu"},
            {"ruowuj", "rượu"},
            // Vowel modifiers aa, aw, ee, oo, ow, uw & switching
            {"aa", "â"},
            {"aw", "ă"},
            {"aaw", "ă"},
            {"awa", "â"},
            {"ee", "ê"},
            {"oo", "ô"},
            {"ow", "ơ"},
            {"oow", "ơ"},
            {"owo", "ô"},
            {"uw", "ư"},
            {"dd", "đ"},
            {"Vieetj", "Việt"},
            {"VIEETJ", "VIỆT"},
            {"tieengs", "tiếng"},
            {"trawng", "trăng"},
            {"namw", "năm"},
            {"honw", "hơn"},
            // Context-aware qu / gi / ua / oa
            {"quow", "quơ"},
            {"quaw", "quă"},
            {"quawngj", "quặng"},
            {"quoocs", "quốc"},
            {"quyeets", "quyết"},
            {"gias", "giá"},
            {"giaw", "giă"},
            {"gif", "gì"},
            {"gifa", "già"},
            {"giuwx", "giữ"},
            {"giwxa", "giữa"},
            {"muaw", "mưa"},
            {"chuaw", "chưa"},
            {"cuawr", "cửa"},
            {"hoawcj", "hoặc"},
            {"hoacwj", "hoặc"},
            {"xoawn", "xoăn"},
            {"xoanw", "xoăn"},
            {"guiwr", "gửi"},
            {"cuuws", "cứu"},
            // Dynamic tone repositioning & z removal
            {"toans", "toán"},
            {"toasn", "toán"},
            {"hoafn", "hoàn"},
            {"hoanf", "hoàn"},
            {"hoaf", "hoà"},
            {"tuyf", "tuỳ"},
            {"tuyeets", "tuyết"},
            {"nguyeenx", "nguyễn"},
            {"khuaays", "khuấy"},
            {"toansz", "toan"},
            // Double-key undo/escape & natural English/brand preservation
            {"ww", "w"},
            {"wwifi", "wifi"},
            {"www", "ww"},
            {"wwww", "www"},
            {"aaa", "aa"},
            {"eee", "ee"},
            {"ooo", "oo"},
            {"xooong", "xoong"},
            {"ddd", "dd"},
            {"uoww", "uow"},
            {"boss", "bos"},
            {"bosss", "boss"},
            {"gass", "gas"},
            {"marrk", "mark"},
            {"GBrams", "GBrams"},
            {"Brams", "Brams"},
            {"shopee", "shopee"},
            {"facebook", "facebook"},
            {"photo", "photo"},
            {"video", "video"},
            {"yellow", "yellow"},
            {"quit", "quit"}
        };
        for (String[] tc : telexCases) {
            String got = BramsTelex.typeWord(tc[0]);
            if (!tc[1].equals(got)) {
                throw new AssertionError("Telex failed for '" + tc[0] + "': expected '" + tc[1] + "', got '" + got + "'");
            }
        }

        // Step-by-step Backspace check on "ước"
        BramsTelex bt = new BramsTelex();
        for (char c : "uowcs".toCharArray()) bt.processChar(c);
        if (!"ước".equals(bt.getComposedText()) || !"uowcs".equals(bt.getRawText())) {
            throw new AssertionError("Expected ước / uowcs");
        }
        bt.backspace();
        if (!"ướ".equals(bt.getComposedText())) {
            throw new AssertionError("Expected ướ after 1st backspace, got " + bt.getComposedText());
        }
        bt.backspace();
        if (!"ứ".equals(bt.getComposedText())) {
            throw new AssertionError("Expected ứ after 2nd backspace, got " + bt.getComposedText());
        }
        bt.backspace();
        if (bt.isComposing() || !"".equals(bt.getComposedText())) {
            throw new AssertionError("Expected empty after 3rd backspace");
        }

        // 6. Verify v1.0.1 Crash-Fix & Battery-Saving Invariants!
        if (BramsThemes.BRAMS_RENDER_LOCK == null) {
            throw new AssertionError("Missing global BRAMS_RENDER_LOCK for native Skia thread safety!");
        }
        if (BramsThemes.gboardBareThemeResForDark(true) != 0x7f1408db
                || BramsThemes.gboardBareThemeResForDark(false) != 0x7f1408dc) {
            throw new AssertionError("Expected valid Gboard bare dark/light theme resource IDs!");
        }

        // Idle auto-sleep state machine for BramsCanvasView (RGB / CapsLock / timers)
        if (!BramsCanvasView.shouldAllowContinuousFrame(5000L, 3500L, false)) {
            throw new AssertionError("Should allow continuous frame within 3s of touch!");
        }
        if (BramsCanvasView.shouldAllowContinuousFrame(7000L, 3500L, false)) {
            throw new AssertionError("Must sleep (0 FPS) when idle > 3s!");
        }
        if (BramsCanvasView.shouldAllowContinuousFrame(5000L, 3500L, true)) {
            throw new AssertionError("Must sleep after 1s in Android Power Save Mode!");
        }
        if (BramsCanvasView.clampContinuousDelayMs(33L, false) < 42L) {
            throw new AssertionError("Expected continuous RGB frame interval >= 42ms!");
        }
        if (BramsCanvasView.clampContinuousDelayMs(33L, true) < 66L) {
            throw new AssertionError("Expected power-save RGB frame interval >= 66ms!");
        }

        // Theme Studio lazy pagination (must NOT inflate all 236 cards upfront on 'all')
        int firstBatch = BramsThemesUi.computeNextBatchSize(0, 236, "all", "");
        if (firstBatch <= 0 || firstBatch > 30) {
            throw new AssertionError("Expected lazy initial batch <= 30 cards, got " + firstBatch);
        }
        int secondBatch = BramsThemesUi.computeNextBatchSize(firstBatch, 236, "all", "");
        if (secondBatch <= firstBatch || secondBatch > 60) {
            throw new AssertionError("Expected progressive second batch, got " + secondBatch);
        }

        // Sound engine standby release policy (3s grace window in v1.0.6 zero-background mode)
        if (BramsSound.shouldReleaseStandbyPool(30_000L, 5_000L, false)) {
            if (BramsSound.shouldReleaseStandbyPool(30_000L, 28_000L, false)) {
                throw new AssertionError("Must not release SoundPool within 3s grace window of sound playback!");
            }
            if (BramsSound.shouldReleaseStandbyPool(30_000L, 1_000L, true)) {
                throw new AssertionError("Must not release SoundPool while keyboard is active!");
            }
        } else {
            throw new AssertionError("Must release standby SoundPool after idle grace window when keyboard closed!");
        }

        // 7. Verify BramsCanvasView never overrides any final method of com.brams.orig.P1.a1!
        for (java.lang.reflect.Method dm : BramsCanvasView.class.getDeclaredMethods()) {
            int mod = dm.getModifiers();
            if (java.lang.reflect.Modifier.isStatic(mod) || java.lang.reflect.Modifier.isPrivate(mod)) {
                continue;
            }
            try {
                java.lang.reflect.Method sm = com.brams.orig.P1.a1.class.getDeclaredMethod(dm.getName(), dm.getParameterTypes());
                if (java.lang.reflect.Modifier.isFinal(sm.getModifiers())) {
                    throw new AssertionError("BramsCanvasView overrides final a1 method: " + dm);
                }
            } catch (NoSuchMethodException ok) {}
        }

        System.out.println("PASS TestCleanBrams v1.0.1: 236 verbatim Brams themes, 22 collections, 18 W keycap shapes, "
                + "classes10.dex (" + c10.length() + " B), brams_res.apk (" + bRes.length() + " B), "
                + "13 RGB modes, 14 switch profiles (231 WAVs), " + telexCases.length + " Standard Telex assertions, "
                + "and all v1.0.1 crash-fix & battery-saving invariants verified!");

        // 8. Verify v1.0.2 Apple HIG Design System, Unified 4-Tab Architecture & Zero-Overlap State Sync!
        if (!"1.1.1".equals(AppleHigUi.GBRAMS_VERSION)) {
            throw new AssertionError("Expected GBRAMS_VERSION 1.1.1, got " + AppleHigUi.GBRAMS_VERSION);
        }
        AppleHigUi.HigPalette lightHig = AppleHigUi.HigPalette.forColors(false, 1.0f);
        AppleHigUi.HigPalette darkHig = AppleHigUi.HigPalette.forColors(true, 1.0f);
        if (lightHig.bg != 0xFFF2F2F7 || lightHig.card != 0xFFFFFFFF || lightHig.blue != 0xFF007AFF || lightHig.green != 0xFF34C759) {
            throw new AssertionError("Light palette violates Apple HIG semantic colors!");
        }
        if (darkHig.bg != 0xFF000000 || darkHig.card != 0xFF1C1C1E || darkHig.blue != 0xFF0A84FF || darkHig.green != 0xFF30D158) {
            throw new AssertionError("Dark palette violates Apple HIG OLED semantic colors!");
        }
        if (AppleHigUi.separatorInsetDp(true) != 54 || AppleHigUi.separatorInsetDp(false) != 16) {
            throw new AssertionError("Apple HIG separator inset must be 54dp with icon badge and 16dp without!");
        }
        if (AppleHigUi.TAB_IDS.length != 4
                || !"themes".equals(AppleHigUi.TAB_IDS[0])
                || !"sound".equals(AppleHigUi.TAB_IDS[1])
                || !"lights".equals(AppleHigUi.TAB_IDS[2])
                || !"typing".equals(AppleHigUi.TAB_IDS[3])) {
            throw new AssertionError("Expected 4 unified Apple HIG tabs: themes, sound, lights, typing!");
        }
        if (AppleHigUi.resolveTabIndex("spring") != 1
                || AppleHigUi.resolveTabIndex("sound") != 1
                || AppleHigUi.resolveTabIndex("lights") != 2
                || AppleHigUi.resolveTabIndex("typing") != 3
                || AppleHigUi.resolveTabIndex("themes") != 0
                || AppleHigUi.resolveTabIndex(null) != 0) {
            throw new AssertionError("Tab routing failed (spring must fold into sound tab 1 without duplication)!");
        }

        // SettingsActivity routing: root & theme-toolbar -> unified Apple HIG; sub-fragments -> single-pane subpage
        if (!"REDIRECT_HOME".equals(BramsHook.classifySettingsRoute(false, "android.intent.action.MAIN", 0, false, null, null))) {
            throw new AssertionError("Root SettingsActivity launch must redirect to unified Apple HIG home!");
        }
        if (!"REDIRECT_THEMES".equals(BramsHook.classifySettingsRoute(false, null, 0x7f140a7e, false, null, null))) {
            throw new AssertionError("Toolbar Theme button (0x7f140a7e) must route to Apple HIG Themes tab!");
        }
        if (!"SUBPAGE".equals(BramsHook.classifySettingsRoute(false, null, 0x7f140a74, true, null, null))
                || !"SUBPAGE".equals(BramsHook.classifySettingsRoute(true, null, 0, false, null, null))
                || !"SUBPAGE".equals(BramsHook.classifySettingsRoute(false, "android.view.inputmethod.action.IME_LANGUAGE_SETTINGS", 0, false, null, null))
                || !"SUBPAGE".equals(BramsHook.classifySettingsRoute(false, null, 0, false, "settings_header_correction", null))) {
            throw new AssertionError("Sub-fragment launches and restored instance states must stay in SUBPAGE mode!");
        }

        // Mutual-exclusion state deduplication: Switch key (Globe / Emoji / Hidden) & Press Color source
        boolean[] globeFlags = BramsEffects.computeSwitchKeyFlags(0);
        boolean[] emojiFlags = BramsEffects.computeSwitchKeyFlags(1);
        boolean[] hideFlags = BramsEffects.computeSwitchKeyFlags(2);
        if (!globeFlags[0] || globeFlags[1] || emojiFlags[0] || !emojiFlags[1] || hideFlags[0] || hideFlags[1]) {
            throw new AssertionError("Switch key 3-way flags must never enable both Globe and Emoji simultaneously!");
        }
        if (BramsEffects.resolveSwitchKeyMode(true, false) != 0
                || BramsEffects.resolveSwitchKeyMode(false, true) != 1
                || BramsEffects.resolveSwitchKeyMode(false, false) != 2
                || BramsEffects.resolveSwitchKeyMode(true, true) != 0) {
            throw new AssertionError("resolveSwitchKeyMode mismatch!");
        }

        boolean[] srcTheme = BramsEffects.computePressSourceFlags(0);
        boolean[] srcSys = BramsEffects.computePressSourceFlags(1);
        boolean[] srcCustom = BramsEffects.computePressSourceFlags(2);
        if (!srcTheme[0] || srcTheme[1] || srcSys[0] || !srcSys[1] || srcCustom[0] || srcCustom[1]) {
            throw new AssertionError("Press color source 3-way flags must be mutually exclusive!");
        }
        if (BramsEffects.resolvePressSource(true, false) != 0
                || BramsEffects.resolvePressSource(false, true) != 1
                || BramsEffects.resolvePressSource(false, false) != 2) {
            throw new AssertionError("resolvePressSource mismatch!");
        }

        if (!BramsThemes.shouldUseBrandTypeface(false) || BramsThemes.shouldUseBrandTypeface(true)) {
            throw new AssertionError("System font toggle must control brand typeface cleanly!");
        }

        // 9. Verify Android 15/16 Edge-to-Edge WindowInsets & Sticky Live Preview Dock invariants!
        // 9a. Status bar + cutout top inset must never collapse to 0 on fullscreen phones (pre-dispatch or OEM)
        if (AppleHigUi.computeHeaderTopInsetPx(0, 0, 108, false, 3.0f) != 108) {
            throw new AssertionError("Fullscreen pre-dispatch top inset must use status_bar_height fallback!");
        }
        if (AppleHigUi.computeHeaderTopInsetPx(96, 124, 108, false, 3.0f) != 124) {
            throw new AssertionError("Must pick max(systemBars.top, displayCutout.top) for punch-hole cameras!");
        }
        if (AppleHigUi.computeHeaderTopInsetPx(0, 0, 0, false, 3.0f) != 72) {
            throw new AssertionError("Must fall back to 24dp when resource status_bar_height is unavailable!");
        }
        if (AppleHigUi.computeHeaderTopInsetPx(0, 0, 108, true, 3.0f) != 0) {
            throw new AssertionError("Bottom split-screen multi-window must respect 0 top inset!");
        }
        // 9b. Bottom navigation bar & IME keyboard detection
        if (AppleHigUi.isImeInsetOpen(48, 48, 3.0f) || !AppleHigUi.isImeInsetOpen(820, 48, 3.0f)) {
            throw new AssertionError("IME open detection failed!");
        }
        if (AppleHigUi.computeBottomBarPaddingPx(24, 48) != 72 || AppleHigUi.computeBottomBarPaddingPx(24, -10) != 24) {
            throw new AssertionError("Bottom tab bar inset padding math failed!");
        }
        // 9c. Sticky live preview dock visibility (pinned across scroll on Themes & Frame subpage, hidden on other tabs or while IME covers screen)
        if (!AppleHigUi.shouldShowStickyTop(1, false)
                || AppleHigUi.shouldShowStickyTop(0, false)
                || AppleHigUi.shouldShowStickyTop(1, true)) {
            throw new AssertionError("Sticky top preview dock visibility rules failed!");
        }
        try {
            BramsSettingsActivity.class.getDeclaredField("stickyTopHost");
            BramsSettingsActivity.class.getDeclaredMethod("prepareStickyTop");
            BramsSettingsActivity.class.getDeclaredMethod("clearStickyTop");
        } catch (NoSuchFieldException | NoSuchMethodException e) {
            throw new AssertionError("BramsSettingsActivity missing stickyTopHost dock API: " + e);
        }

        // 10. Verify Dual-Engine (Brams vs Liquid Gboard 18.6.3) Isolation & Verbatim Slider Defaults!
        File c11 = new File("out_dex/classes11.dex");
        if (!c11.isFile()) c11 = new File("prebuilt/classes11.dex");
        if (!c11.isFile() || c11.length() < 280_000) {
            throw new AssertionError("Missing verbatim LiquidGboard 18.6.3 classes11.dex: " + c11);
        }
        if (BramsThemes.ENGINE_IDS.length != 2
                || !"brams".equals(BramsThemes.ENGINE_IDS[0])
                || !"liquid".equals(BramsThemes.ENGINE_IDS[1])) {
            throw new AssertionError("Expected 2 appearance engines: brams and liquid!");
        }
        if (!"brams".equals(BramsThemes.normalizeEngineId(null))
                || !"liquid".equals(BramsThemes.normalizeEngineId("liquid"))
                || !"brams".equals(BramsThemes.normalizeEngineId("invalid"))
                || BramsThemes.engineIndexForId("brams") != 0
                || BramsThemes.engineIndexForId("liquid") != 1) {
            throw new AssertionError("Engine ID normalization / index mapping failed!");
        }
        if (!BramsThemes.shouldRunBramsRenderer("brams") || BramsThemes.shouldRunBramsRenderer("liquid")
                || BramsThemes.shouldRunLiquidRenderer("brams") || !BramsThemes.shouldRunLiquidRenderer("liquid")) {
            throw new AssertionError("Brams and Liquid renderers must be strictly mutually exclusive!");
        }
        String[] expectedSliders = {"refraction", "thickness", "depth", "dispersion", "frost", "tint", "edge", "jelly"};
        int[] expectedDefs = {70, 53, 15, 40, 45, 70, 60, 70};
        if (LiquidThemesUi.GLASS_SLIDERS.length != expectedSliders.length) {
            throw new AssertionError("Expected 8 LiquidGboard glass sliders!");
        }
        for (int i = 0; i < expectedSliders.length; i++) {
            if (!expectedSliders[i].equals(LiquidThemesUi.GLASS_SLIDERS[i])) {
                throw new AssertionError("Slider key mismatch at " + i + ": " + LiquidThemesUi.GLASS_SLIDERS[i]);
            }
            if (LiquidThemesUi.defaultSliderValue(expectedSliders[i]) != expectedDefs[i]) {
                throw new AssertionError("Slider default mismatch for " + expectedSliders[i]
                        + ": got " + LiquidThemesUi.defaultSliderValue(expectedSliders[i]));
            }
        }

        // 11. Verify Liquid Multi-Device Rendering Fixes (Honor MagicOS & Brams <-> Liquid Live Switch):
        // 11a. Never attach Glass while InputView is detached or hidden (prevents stuck InputView.alpha == 0f!)
        if (!com.liquidglass.kb.LiquidBridge.shouldAttachNow(true, 0)
                || com.liquidglass.kb.LiquidBridge.shouldAttachNow(false, 0)
                || com.liquidglass.kb.LiquidBridge.shouldAttachNow(true, 8)
                || com.liquidglass.kb.LiquidBridge.shouldAttachNow(true, 4)) {
            throw new AssertionError("LiquidBridge.shouldAttachNow must only attach when attached AND VISIBLE!");
        }
        // 11b. Failsafe alpha=1f recovery if ViewPropertyAnimator stalls or TAG_HOLD expires
        if (!com.liquidglass.kb.LiquidBridge.shouldForceOpaqueInputView(true, true, false, 0.0f, 100L)
                || !com.liquidglass.kb.LiquidBridge.shouldForceOpaqueInputView(true, true, true, 0.0f, 500L)
                || com.liquidglass.kb.LiquidBridge.shouldForceOpaqueInputView(true, true, true, 0.0f, 120L)
                || com.liquidglass.kb.LiquidBridge.shouldForceOpaqueInputView(true, true, false, 1.0f, 600L)
                || !com.liquidglass.kb.LiquidBridge.shouldForceOpaqueInputView(false, false, true, 0.0f, 50L)) {
            throw new AssertionError("LiquidBridge.shouldForceOpaqueInputView failsafe logic broken!");
        }
        // 11c. Engine-specific Gboard base theme spec (Silk Material3 for Liquid vs Bare Google Blue for Brams)
        if (BramsThemes.gboardThemeResForEngine("liquid", true) != 0x7f1408d9
                || BramsThemes.gboardThemeResForEngine("liquid", false) != 0x7f1408da
                || BramsThemes.gboardThemeResForEngine("brams", true) != 0x7f1408db
                || BramsThemes.gboardThemeResForEngine("brams", false) != 0x7f1408dc) {
            throw new AssertionError("Engine Gboard theme resource mapping failed!");
        }
        // 11d. Off-tree cached SoftKeyboardView / SoftKeyView Brams-mutation restoration epoch check:
        // ONLY subtrees actually carrying TAG_BRAMS_MUTATED may be restored/restyled; unmutated Liquid subtrees must NOT flicker!
        if (!BramsThemes.needsSubtreeLiquidRestore(0, 2, true)
                || !BramsThemes.needsSubtreeLiquidRestore(2, 2, true)
                || BramsThemes.needsSubtreeLiquidRestore(0, 2, false)
                || BramsThemes.needsSubtreeLiquidRestore(2, 2, false)) {
            throw new AssertionError("Cached SoftKeyboardView subtree restoration epoch check failed!");
        }
        // 11e. Keep LiquidBlobBackdrop full-screen behind translucent Liquid keyboard during IME test input
        if (!AppleHigUi.shouldKeepBackdropBehindIme(true, true)
                || AppleHigUi.shouldKeepBackdropBehindIme(true, false)
                || AppleHigUi.shouldKeepBackdropBehindIme(false, true)) {
            throw new AssertionError("AppleHigUi.shouldKeepBackdropBehindIme failed!");
        }
        if (!BramsHook.class.getDeclaredMethods()[0].getDeclaringClass().equals(BramsHook.class)) {
            throw new AssertionError("Unreachable");
        }
        try {
            BramsHook.class.getDeclaredMethod("isLiquidMode", android.content.Context.class);
        } catch (NoSuchMethodException e) {
            throw new AssertionError("BramsHook missing isLiquidMode(Context) for rmu.smali Silk delegation!");
        }

        // 12. Verify GBramsUpdater (GitHub Releases parser, semantic version comparison, URL security & session prompt gate):
        if (!"hungnq131193-ux".equals(GBramsUpdater.OWNER) || !"GBrams".equals(GBramsUpdater.REPO)) {
            throw new AssertionError("Unexpected GBramsUpdater repo coordinates!");
        }
        if (!"1.0.2".equals(GBramsUpdater.normalizeVersion("v1.0.2"))
                || !"1.0.10".equals(GBramsUpdater.normalizeVersion("1.0.10"))
                || GBramsUpdater.normalizeVersion("v1.0.beta") != null
                || GBramsUpdater.normalizeVersion("") != null) {
            throw new AssertionError("GBramsUpdater.normalizeVersion failed!");
        }
        if (GBramsUpdater.compareVersions("1.0.3", "1.0.2") <= 0
                || GBramsUpdater.compareVersions("1.0.10", "1.0.2") <= 0
                || GBramsUpdater.compareVersions("1.0.2", "1.0.2") != 0
                || GBramsUpdater.compareVersions("1.0.1", "1.0.2") >= 0
                || !GBramsUpdater.isUpdateAvailable("1.0.2", "1.0.3")
                || GBramsUpdater.isUpdateAvailable("1.0.2", "1.0.2")) {
            throw new AssertionError("GBramsUpdater version comparison failed!");
        }
        if (!GBramsUpdater.validApkUrl("https://github.com/hungnq131193-ux/GBrams/releases/download/v1.0.3/GBrams-1.0.3-vi.apk")
                || GBramsUpdater.validApkUrl("http://github.com/hungnq131193-ux/GBrams/releases/download/v1.0.3/GBrams-1.0.3-vi.apk")
                || GBramsUpdater.validApkUrl("https://evil.example.com/hungnq131193-ux/GBrams/releases/download/v1.0.3/GBrams-1.0.3-vi.apk")
                || GBramsUpdater.validApkUrl("https://github.com/other/GBrams/releases/download/v1.0.3/GBrams-1.0.3-vi.apk")
                || GBramsUpdater.validApkUrl("https://github.com/hungnq131193-ux/GBrams/releases/download/v1.0.3/../GBrams-1.0.3-vi.apk")) {
            throw new AssertionError("GBramsUpdater.validApkUrl security boundary failed!");
        }
        String sampleReleaseJson = "{"
                + "\"tag_name\":\"v1.0.3\","
                + "\"draft\":false,"
                + "\"prerelease\":false,"
                + "\"html_url\":\"https://github.com/hungnq131193-ux/GBrams/releases/tag/v1.0.3\","
                + "\"body\":\"## 1.0.3\\n- Nâng cấp hiệu năng & sửa lỗi\\n\","
                + "\"assets\":[{"
                + "\"name\":\"GBrams-1.0.3-vi.apk\","
                + "\"size\":97400123,"
                + "\"digest\":\"sha256:81856f959449ecc1fefb51ab3032856793a0f639041d43315dad47b4e2199359\","
                + "\"browser_download_url\":\"https://github.com/hungnq131193-ux/GBrams/releases/download/v1.0.3/GBrams-1.0.3-vi.apk\""
                + "}]"
                + "}";
        GBramsUpdater.ReleaseInfo rel = GBramsUpdater.parseRelease(sampleReleaseJson);
        if (rel == null
                || !"1.0.3".equals(rel.version)
                || rel.apkSize != 97400123L
                || !"81856f959449ecc1fefb51ab3032856793a0f639041d43315dad47b4e2199359".equals(rel.sha256)
                || !rel.notes.contains("Nâng cấp hiệu năng")) {
            throw new AssertionError("GBramsUpdater.parseRelease failed on valid GitHub Release JSON!");
        }
        String draftJson = sampleReleaseJson.replace("\"draft\":false", "\"draft\":true");
        if (GBramsUpdater.parseRelease(draftJson) != null) {
            throw new AssertionError("GBramsUpdater.parseRelease must reject draft releases!");
        }
        if (!GBramsUpdater.shouldAutoPrompt("1.0.2", rel, null)
                || GBramsUpdater.shouldAutoPrompt("1.0.3", rel, null)
                || GBramsUpdater.shouldAutoPrompt("1.0.2", rel, "1.0.3")) {
            throw new AssertionError("GBramsUpdater.shouldAutoPrompt gate failed!");
        }

        System.out.println("PASS TestCleanBrams v1.0.2: Dual-engine (Brams + LiquidGboard 18.6.3), Honor/Universal Liquid rendering fixes, GBramsUpdater OTA, Apple HIG palette, edge-to-edge WindowInsets, sticky live preview dock, and zero-overlap state sync verified!");

        // 13. Verify v1.0.3 Brams Custom Keycaps ("Nắp phím tuỳ chỉnh") — 83 designs, 9 collections, 4 slots, single-assignment rule & password masking!
        if (BramsCustomKeysUi.COUNT != 83
                || BramsCustomKeysUi.KCC_IDS.length != 83
                || BramsCustomKeysUi.KCC_NAMES.length != 83
                || BramsCustomKeysUi.KCC_COLLS.length != 83
                || BramsCustomKeysUi.KCC_BEST_SLOTS.length != 83
                || BramsCustomKeysUi.KCC_LIVE.length != 83
                || BramsCustomKeysUi.KCC_LEGEND.length != 83) {
            throw new AssertionError("Expected 83 Brams custom keycaps, got " + BramsCustomKeysUi.COUNT);
        }
        if (BramsCustomKeysUi.SLOTS.length != 4
                || !"shift".equals(BramsCustomKeysUi.SLOTS[0])
                || !"symbols".equals(BramsCustomKeysUi.SLOTS[1])
                || !"enter".equals(BramsCustomKeysUi.SLOTS[2])
                || !"backspace".equals(BramsCustomKeysUi.SLOTS[3])) {
            throw new AssertionError("Expected 4 Brams custom keycap slots: shift, symbols, enter, backspace!");
        }
        if (!"Shift".equals(BramsCustomKeysUi.slotLabel("shift"))
                || !"?123".equals(BramsCustomKeysUi.slotLabel("symbols"))
                || !"Enter".equals(BramsCustomKeysUi.slotLabel("enter"))
                || !"Xoá".equals(BramsCustomKeysUi.slotLabel("backspace"))) {
            throw new AssertionError("Vietnamese slot labels must match Brams strings.xml!");
        }
        Set<String> seenKcc = new HashSet<String>();
        for (int i = 0; i < BramsCustomKeysUi.COUNT; i++) {
            String kid = BramsCustomKeysUi.KCC_IDS[i];
            String kname = BramsCustomKeysUi.KCC_NAMES[i];
            String kcoll = BramsCustomKeysUi.KCC_COLLS[i];
            String kslot = BramsCustomKeysUi.KCC_BEST_SLOTS[i];
            if (kid == null || !kid.startsWith("kcc_") || kname == null || kname.isEmpty()) {
                throw new AssertionError("Invalid custom keycap at " + i + ": " + kid);
            }
            if (!seenKcc.add(kid)) {
                throw new AssertionError("Duplicate custom keycap id: " + kid);
            }
            if (BramsCustomKeysUi.findCollectionIndex(kcoll) <= 0) {
                throw new AssertionError("Unknown custom keycap collection '" + kcoll + "' for " + kid);
            }
            if (BramsCustomKeysUi.findSlotIndex(kslot) < 0) {
                throw new AssertionError("Invalid bestSlot '" + kslot + "' for " + kid);
            }
        }
        // Must include Vietnam flag, RGB GPU fan, Brams Heart, Tree-top Star, etc.
        for (String reqKcc : new String[]{"kcc_flag_vn", "kcc_gpu_fan_rgb", "kcc_brams_heart", "kcc_xm_tree", "kcc_hw_lantern", "kcc_art_crystal", "kcc_mat_forged", "kcc_zodiac_leo"}) {
            if (BramsCustomKeysUi.findKeycapIndex(reqKcc) < 0) {
                throw new AssertionError("Missing signature Brams custom keycap: " + reqKcc);
            }
        }

        // Parse & serialize custom_keys_applied ("shift=kcc_xm_tree;enter=kcc_gpu_fan_rgb")
        java.util.Map<String, String> parsedKcc = BramsCustomKeysUi.parseAppliedMap("enter=kcc_gpu_fan_rgb;invalid=foo;shift=kcc_xm_tree;symbols=unknown_id");
        if (parsedKcc.size() != 2
                || !"kcc_xm_tree".equals(parsedKcc.get("shift"))
                || !"kcc_gpu_fan_rgb".equals(parsedKcc.get("enter"))) {
            throw new AssertionError("parseAppliedMap failed: " + parsedKcc);
        }
        String serKcc = BramsCustomKeysUi.serializeAppliedMap(parsedKcc);
        if (!"shift=kcc_xm_tree;enter=kcc_gpu_fan_rgb".equals(serKcc)) {
            throw new AssertionError("serializeAppliedMap order/format mismatch: " + serKcc);
        }
        if (!"Tất cả về gốc".equals(BramsCustomKeysUi.formatSummary(java.util.Collections.<String, String>emptyMap()))) {
            throw new AssertionError("Empty custom keys summary must be 'Tất cả về gốc'!");
        }
        String nonEmptySum = BramsCustomKeysUi.formatSummary(parsedKcc);
        if (!"Shift: Cây thông · Enter: Vòng RGB".equals(nonEmptySum)) {
            throw new AssertionError("Unexpected custom keys summary: " + nonEmptySum);
        }

        // Single-assignment rule ("Mỗi mẫu chỉ đặt lên một phím"): moving kcc_xm_tree from shift -> backspace removes shift!
        java.util.Map<String, String> movedKcc = BramsCustomKeysUi.toggleOrAssignKeycap(parsedKcc, "backspace", "kcc_xm_tree");
        if (movedKcc.containsKey("shift")
                || !"kcc_xm_tree".equals(movedKcc.get("backspace"))
                || !"kcc_gpu_fan_rgb".equals(movedKcc.get("enter"))) {
            throw new AssertionError("Moving design to another slot must unassign old slot: " + movedKcc);
        }
        // Tapping same design on same slot toggles back to stock ("Nắp phím gốc")
        java.util.Map<String, String> toggledOff = BramsCustomKeysUi.toggleOrAssignKeycap(movedKcc, "backspace", "kcc_xm_tree");
        if (toggledOff.containsKey("backspace") || toggledOff.size() != 1) {
            throw new AssertionError("Tapping active design on current slot must restore stock keycap: " + toggledOff);
        }

        // Password field masking (live custom keycaps must NOT react to touches in password fields)
        if (!BramsThemes.isPasswordInputType(0x00000081) // TYPE_CLASS_TEXT | TYPE_TEXT_VARIATION_PASSWORD
                || !BramsThemes.isPasswordInputType(0x00000091) // VISIBLE_PASSWORD
                || !BramsThemes.isPasswordInputType(0x000000E1) // WEB_PASSWORD
                || !BramsThemes.isPasswordInputType(0x00000012) // TYPE_CLASS_NUMBER | TYPE_NUMBER_VARIATION_PASSWORD
                || BramsThemes.isPasswordInputType(0x00000001)) { // normal text
            throw new AssertionError("BramsThemes.isPasswordInputType detection failed!");
        }

        // 14. Verify v1.0.3 Brams Automatic Day/Night Switching (System UI Mode + Sunset Schedule + Poison Recovery):
        if (!Boolean.TRUE.equals(BramsThemes.extractNightFromUiMode(0x21))
                || !Boolean.FALSE.equals(BramsThemes.extractNightFromUiMode(0x11))
                || BramsThemes.extractNightFromUiMode(0x01) != null) {
            throw new AssertionError("BramsThemes.extractNightFromUiMode failed!");
        }
        // UiModeManager.MODE_NIGHT_NO (1) must return false even if a stale Resources Configuration was poisoned to 0x20!
        if (BramsThemes.resolveSystemDarkFromSources(1, Boolean.TRUE, 0x20, 0x20)
                || !BramsThemes.resolveSystemDarkFromSources(2, Boolean.FALSE, 0x10, 0x10)) {
            throw new AssertionError("Direct UiModeManager night toggle must override stale/poisoned Configuration!");
        }
        // Scheduled Auto/Custom modes (0 or 3) must follow live onConfigurationChanged / Context / System Configuration!
        if (!BramsThemes.resolveSystemDarkFromSources(0, Boolean.TRUE, 0x10, 0x10)
                || BramsThemes.resolveSystemDarkFromSources(3, Boolean.FALSE, 0x20, 0x20)
                || !BramsThemes.resolveSystemDarkFromSources(0, null, 0x20, 0x10)
                || BramsThemes.resolveSystemDarkFromSources(0, null, 0x00, 0x10)) {
            throw new AssertionError("Scheduled Auto/Custom Day/Night resolution failed!");
        }
        if (BramsThemes.resolveEffectiveDark("system", false)
                || !BramsThemes.resolveEffectiveDark("system", true)
                || BramsThemes.resolveEffectiveDark("light", true)
                || !BramsThemes.resolveEffectiveDark("dark", false)
                || !BramsThemes.resolveEffectiveDark("amoled", false)) {
            throw new AssertionError("BramsThemes.resolveEffectiveDark failed!");
        }
        if (!BramsThemes.shouldRefreshForSystemUiMode("brams", "system", Boolean.FALSE, true)
                || !BramsThemes.shouldRefreshForSystemUiMode("brams", "system", Boolean.TRUE, false)
                || !BramsThemes.shouldRefreshForSystemUiMode("brams", "system", null, false)
                || BramsThemes.shouldRefreshForSystemUiMode("brams", "system", Boolean.TRUE, true)
                || BramsThemes.shouldRefreshForSystemUiMode("brams", "dark", Boolean.FALSE, true)
                || BramsThemes.shouldRefreshForSystemUiMode("liquid", "system", Boolean.FALSE, true)) {
            throw new AssertionError("BramsThemes.shouldRefreshForSystemUiMode failed!");
        }

        // 15. Verify v1.0.3 App-Wide Battery Optimization Invariants (Smart VSync/Ambient Throttle, Zero-Walk Fast Path & Zero-Alloc Text Check):
        // 15a. Frame scheduler: VSync (1) during spring/urgent transitions, Throttled 24fps (2) during post-spring ambient window, Sleep 0fps (0) when idle!
        if (BramsCanvasView.classifyFrameSchedule(4200L, 4000L, false, false) != 1
                || BramsCanvasView.classifyFrameSchedule(9000L, 4000L, true, false) != 1
                || BramsCanvasView.classifyFrameSchedule(5200L, 4000L, false, false) != 2
                || BramsCanvasView.classifyFrameSchedule(7500L, 4000L, false, false) != 0
                || BramsCanvasView.classifyFrameSchedule(5200L, 4000L, false, true) != 0) {
            throw new AssertionError("BramsCanvasView.classifyFrameSchedule battery state machine failed!");
        }
        // 15b. Zero-walk SoftKey tree sync fast-path gate
        if (!BramsThemes.canSkipSoftKeyTreeSync(5, 5, 1080, 1080, 720, 720, 0, 0, 120, 120, false, true, 34)
                || BramsThemes.canSkipSoftKeyTreeSync(6, 5, 1080, 1080, 720, 720, 0, 0, 120, 120, false, true, 34)
                || BramsThemes.canSkipSoftKeyTreeSync(5, 5, 1080, 1080, 740, 720, 0, 0, 120, 120, false, true, 34)
                || BramsThemes.canSkipSoftKeyTreeSync(5, 5, 1080, 1080, 720, 720, 0, 0, 120, 120, true, true, 34)
                || BramsThemes.canSkipSoftKeyTreeSync(5, 5, 1080, 1080, 720, 720, 0, 0, 120, 120, false, false, 34)
                || BramsThemes.canSkipSoftKeyTreeSync(5, 5, 1080, 1080, 720, 720, 0, 0, 120, 120, false, true, 0)) {
            throw new AssertionError("BramsThemes.canSkipSoftKeyTreeSync gate failed!");
        }
        // 15c. Zero-allocation CharSequence comparison
        if (!BramsThemes.charSeqEquals(new StringBuilder("GBrams"), "GBrams")
                || BramsThemes.charSeqEquals(new StringBuilder("GBrams"), "Brams")
                || !BramsThemes.charSeqEquals(null, "")
                || BramsThemes.charSeqEquals("a", "b")) {
            throw new AssertionError("BramsThemes.charSeqEquals failed!");
        }
        // 15d. RGB Mini-Board card timer gate (only animate active selected mode automatically)
        if (!BramsLightsUi.shouldAutoAnimateRgbCard("cycle", "cycle")
                || BramsLightsUi.shouldAutoAnimateRgbCard("wave", "cycle")
                || BramsLightsUi.shouldAutoAnimateRgbCard("static", "static")
                || BramsLightsUi.shouldAutoAnimateRgbCard("off", "off")) {
            throw new AssertionError("BramsLightsUi.shouldAutoAnimateRgbCard failed!");
        }

        System.out.println("PASS TestCleanBrams v1.0.3: 83 Custom Keycaps, Automatic Day/Night Switching, and App-Wide Battery Optimizations verified!");

        // 16. Verify v1.0.4 Item 1 — Brams Bare-Switch Keycap Entrance Animation ("Hiệu ứng mở bàn phím Brams"):
        if (!BramsEffects.DEFAULT_CAP_ENTRANCE) {
            throw new AssertionError("PREF_CAP_ENTRANCE must default to true in v1.0.4 so Brams open animation works out-of-the-box!");
        }
        if (BramsSound.clampEntrancePitch(0.2f) != 0.5f
                || BramsSound.clampEntrancePitch(1.06f) != 1.06f
                || BramsSound.clampEntrancePitch(3.0f) != 2.0f) {
            throw new AssertionError("BramsSound.clampEntrancePitch must clamp rate to [0.5f, 2.0f]!");
        }
        // Entrance preview flag must support non-destructive peek before view has layout dimensions
        BramsEffects.triggerEntrancePreview();
        if (!BramsEffects.peekEntrancePreview() || !BramsEffects.consumeEntrancePreview() || BramsEffects.peekEntrancePreview()) {
            throw new AssertionError("BramsEffects peek/consume entrance preview state machine failed!");
        }
        // Window hidden -> shown gate: fires on genuine Brams open, skips Liquid, disabled pref, utility panel, Morph, or <220ms flicker
        if (!BramsThemes.shouldTriggerWindowEntrance(false, "brams", true, false, false, 5000L, 4000L)
                || !BramsThemes.shouldTriggerWindowEntrance(false, "brams", true, false, false, 1000L, 0L)
                || BramsThemes.shouldTriggerWindowEntrance(true, "brams", true, false, false, 5000L, 4000L)
                || BramsThemes.shouldTriggerWindowEntrance(false, "liquid", true, false, false, 5000L, 4000L)
                || BramsThemes.shouldTriggerWindowEntrance(false, "brams", false, false, false, 5000L, 4000L)
                || BramsThemes.shouldTriggerWindowEntrance(false, "brams", true, true, false, 5000L, 4000L)
                || BramsThemes.shouldTriggerWindowEntrance(false, "brams", true, false, true, 5000L, 4000L)
                || BramsThemes.shouldTriggerWindowEntrance(false, "brams", true, false, false, 4150L, 4000L)) {
            throw new AssertionError("BramsThemes.shouldTriggerWindowEntrance gate failed!");
        }
        try {
            com.brams.orig.P1.a1.class.getDeclaredField("p0");
            com.brams.orig.P1.a1.class.getDeclaredMethod("s1");
            com.brams.orig.P1.a1.class.getDeclaredMethod("setOnCapAnimation", com.brams.orig.l3.c.class);
            BramsHook.class.getDeclaredMethod("onImeWindowShown", android.content.Context.class);
            BramsHook.class.getDeclaredMethod("onImeWindowHidden", android.content.Context.class);
            BramsHook.class.getDeclaredMethod("onImeStartInputView", android.content.Context.class, android.view.inputmethod.EditorInfo.class, boolean.class);
        } catch (NoSuchFieldException | NoSuchMethodException e) {
            throw new AssertionError("Missing P1.a1 / BramsHook entrance animation bindings: " + e);
        }

        // 17. Verify v1.0.4 Item 2 — Predictive Back (OnBackInvokedCallback) & Interactive Left-Edge Swipe-Back on SubPages:
        if (!BramsSettingsActivity.shouldInterceptBackNavigation(true, false, false)
                || !BramsSettingsActivity.shouldInterceptBackNavigation(false, true, false)
                || !BramsSettingsActivity.shouldInterceptBackNavigation(false, false, true)
                || BramsSettingsActivity.shouldInterceptBackNavigation(false, false, false)) {
            throw new AssertionError("BramsSettingsActivity.shouldInterceptBackNavigation failed!");
        }
        // Left-edge swipe-back: triggers when inSubPage, downX <= 32dp, dx >= 64dp, and horizontal dominant
        if (!BramsSettingsActivity.shouldTriggerEdgeSwipeBack(true, 40f, 260f, 500f, 520f, 3.0f)
                || BramsSettingsActivity.shouldTriggerEdgeSwipeBack(false, 40f, 260f, 500f, 520f, 3.0f)
                || BramsSettingsActivity.shouldTriggerEdgeSwipeBack(true, 150f, 380f, 500f, 520f, 3.0f)
                || BramsSettingsActivity.shouldTriggerEdgeSwipeBack(true, 40f, 180f, 500f, 520f, 3.0f)
                || BramsSettingsActivity.shouldTriggerEdgeSwipeBack(true, 40f, 260f, 500f, 700f, 3.0f)) {
            throw new AssertionError("BramsSettingsActivity.shouldTriggerEdgeSwipeBack failed!");
        }

        // 18. Verify v1.0.4 Item 3 — In-App Function Search (Vietnamese Diacritic-Insensitive + Multi-Token Ranking):
        if (!"nap phim tuy chinh".equals(GBramsSearch.normalizeText("  Nắp Phím Tuỳ Chỉnh  "))
                || !" do day va do nay ".trim().equals(GBramsSearch.normalizeText("Độ dày và độ nảy"))) {
            throw new AssertionError("GBramsSearch.normalizeText Vietnamese normalization failed!");
        }
        java.util.List<GBramsSearch.SearchItem> catalog = GBramsSearch.buildCatalog(null);
        if (catalog == null || catalog.size() < 30) {
            throw new AssertionError("Expected comprehensive GBramsSearch catalog >= 30 functions, got " + (catalog == null ? 0 : catalog.size()));
        }
        String[][] mustFindQueries = new String[][]{
            {"nap phim tuy chinh", "custom_keys"},
            {"mo ban phim", "cap_entrance"},
            {"phim cach", "space_cursor"},
            {"hang phim so", "number_row"},
            {"tu dien", "dictionary"},
            {"bang nho tam", "clipboard"},
            {"thock", "switches"},
            {"nhip tho", "rgb_mode"},
            {"co chu", "legend_scale"},
            {"cap nhat", "updater"}
        };
        for (String[] mq : mustFindQueries) {
            java.util.List<GBramsSearch.SearchItem> hits = GBramsSearch.search(catalog, mq[0]);
            boolean found = false;
            for (GBramsSearch.SearchItem it : hits) {
                if (mq[1].equals(it.id)) {
                    found = true;
                    break;
                }
            }
            if (!found) {
                throw new AssertionError("GBramsSearch failed to match '" + mq[0] + "' -> expected item id '" + mq[1] + "'");
            }
        }
        if (!GBramsSearch.search(catalog, "zzzz_nonexistent_xyz").isEmpty()) {
            throw new AssertionError("GBramsSearch must return empty list for unmatched query!");
        }

        // 19. Verify v1.0.4 Item 4 — Verbatim Brams Spacebar Swipe (14dp slop, 11dp step, ruler) & Hold (350ms 2D trackpad, 11dp X / 26dp Y):
        if (BramsSpacebarController.HOLD_TIMEOUT_MS != 350L
                || BramsSpacebarController.QUICK_SWIPE_SLOP_DP != 14.0f
                || BramsSpacebarController.STEP_X_DP != 11.0f
                || BramsSpacebarController.STEP_Y_DP != 26.0f) {
            throw new AssertionError("BramsSpacebarController constants must match Brams 1.5.20 verbatim!");
        }
        try {
            com.brams.orig.P1.a1.class.getDeclaredField("L0");
            com.brams.orig.P1.a1.class.getDeclaredField("M0");
            com.brams.orig.P1.a1.class.getDeclaredField("d5");
            com.brams.orig.P1.a1.class.getDeclaredField("e5");
            com.brams.orig.P1.a1.class.getDeclaredField("f5");
            com.brams.orig.P1.a1.class.getDeclaredMethod("H1");
        } catch (NoSuchFieldException | NoSuchMethodException e) {
            throw new AssertionError("Missing P1.a1 trackpad/ruler visual bindings: " + e);
        }
        // BiDi RTL detection
        if (BramsSpacebarController.isRtlContext("Hello ", "world")
                || !BramsSpacebarController.isRtlContext("مرحبا ", "")
                || !BramsSpacebarController.isRtlContext("123 ", "שלום")) {
            throw new AssertionError("BramsSpacebarController.isRtlContext BiDi detection failed!");
        }

        // 19a. Normal tap (< 350ms, |dx| <= 14dp) -> passes through without consuming or cancelling downstream!
        BramsSpacebarController.GestureEngine ge = new BramsSpacebarController.GestureEngine();
        ge.onSpaceDown(0, 500f, 1800f, 3.0f); // dp=3 -> slop=42px, stepX=33px, stepY=78px
        BramsSpacebarController.MoveOutcome tapJitter = ge.onPointerMove(0, 520f, 1805f); // +20px < 42px slop
        if (tapJitter.consumeEvent || tapJitter.enteredQuickSwipe || tapJitter.stepsX != 0) {
            throw new AssertionError("Small thumb jitter (<14dp) must NOT trigger quick-swipe!");
        }
        BramsSpacebarController.ReleaseOutcome tapUp = ge.onPointerUp(0);
        if (tapUp.consumeEvent || tapUp.wasQuickSwipe || tapUp.wasHoldTrackpad) {
            throw new AssertionError("Normal spacebar tap must pass ACTION_UP through to insert space!");
        }

        // 19b. Quick horizontal swipe in CURSOR mode (< 350ms, |dx| > 14dp) -> enters ruler mode, cancels hold, steps every 11dp, ignores Y!
        ge.onSpaceDown(1, 500f, 1800f, 3.0f, BramsSpacebarController.SWIPE_MODE_CURSOR);
        BramsSpacebarController.MoveOutcome enterSwipe = ge.onPointerMove(1, 545f, 1800f); // +45px > 42px -> anchor=545
        if (!enterSwipe.consumeEvent || !enterSwipe.enteredQuickSwipe || !enterSwipe.cancelDownstreamOnce || enterSwipe.stepsX != 0) {
            throw new AssertionError("Crossing 14dp slop must enter quick-swipe, anchor at crossing X, and cancel downstream tap!");
        }
        if (ge.onHoldTimeout()) {
            throw new AssertionError("350ms hold timeout MUST NOT fire after quick-swipe has started!");
        }
        BramsSpacebarController.MoveOutcome swipeRight2 = ge.onPointerMove(1, 615f, 1650f); // +70px -> 2 steps (66px), Y=-150px ignored!
        if (!swipeRight2.consumeEvent || swipeRight2.cancelDownstreamOnce || swipeRight2.stepsX != 2 || swipeRight2.stepsY != 0) {
            throw new AssertionError("Expected +2 horizontal steps and 0 vertical steps in quick-swipe, got X=" + swipeRight2.stepsX + " Y=" + swipeRight2.stepsY);
        }
        BramsSpacebarController.ReleaseOutcome swipeUp = ge.onPointerUp(1);
        if (!swipeUp.consumeEvent || !swipeUp.wasQuickSwipe || swipeUp.wasHoldTrackpad) {
            throw new AssertionError("Quick-swipe release must consume ACTION_UP (no space inserted) and fade out ruler!");
        }

        // 19c. 350ms Hold-Trackpad -> enters full-keyboard 2D trackpad, steps 11dp X & 26dp Y!
        ge.onSpaceDown(0, 500f, 1800f, 3.0f);
        if (!ge.onHoldTimeout() || !ge.isHoldTrackpadActive()) {
            throw new AssertionError("350ms timeout without movement must enter 2D hold-trackpad!");
        }
        BramsSpacebarController.MoveOutcome move2D = ge.onPointerMove(0, 430f, 1640f); // dx=-70px (-2 steps @33px), dy=-160px (-2 steps @78px)
        if (!move2D.consumeEvent || move2D.stepsX != -2 || move2D.stepsY != -2) {
            throw new AssertionError("Expected 2D trackpad steps (-2, -2), got (" + move2D.stepsX + ", " + move2D.stepsY + ")");
        }
        BramsSpacebarController.ReleaseOutcome holdUp = ge.onPointerUp(0);
        if (!holdUp.consumeEvent || !holdUp.wasHoldTrackpad || holdUp.wasQuickSwipe) {
            throw new AssertionError("Hold-trackpad release must consume ACTION_UP and restore 3D keycaps!");
        }

        // 19d. Two-thumb fast typing rollover (space down, then letter pointer down at +40ms) cancels pending 350ms hold!
        ge.onSpaceDown(0, 500f, 1800f, 3.0f);
        ge.onOtherKeyPointerDown();
        if (ge.onHoldTimeout()) {
            throw new AssertionError("Two-thumb rollover onto another key must cancel pending spacebar hold timer!");
        }

        System.out.println("PASS TestCleanBrams v1.0.4: Brams Bare-Switch Entrance Animation, Android 13-16 SubPage Back Navigation, Vietnamese Function Search, and Verbatim Brams Spacebar Swipe & 2D Hold-Trackpad verified!");

        // 20. Verify v1.0.5+ Release — Version 1.0.9, Liquid Anti-Flicker Guards & Large-Font Update Popup Layout:
        if (!"1.1.1".equals(AppleHigUi.GBRAMS_VERSION)) {
            throw new AssertionError("Expected AppleHigUi.GBRAMS_VERSION == '1.1.1', got '" + AppleHigUi.GBRAMS_VERSION + "'");
        }

        // 20a. Liquid anti-flicker guards:
        // - In-window key-press popups sharing InputView's DecorView / bodyRoot must NEVER clobber IME SurfaceControl blur or ViewRootImpl BlurAggregator
        Object fakeDecor = new Object();
        Object fakeOtherWindow = new Object();
        if (!com.liquidglass.kb.LiquidBridge.isSameWindowRootObj(fakeDecor, fakeDecor, null)
                || !com.liquidglass.kb.LiquidBridge.isSameWindowRootObj(fakeDecor, null, fakeDecor)
                || com.liquidglass.kb.LiquidBridge.isSameWindowRootObj(fakeOtherWindow, fakeDecor, fakeDecor)
                || com.liquidglass.kb.LiquidBridge.isSameWindowRootObj(null, fakeDecor, fakeDecor)) {
            throw new AssertionError("LiquidBridge.isSameWindowRootObj popup window isolation failed!");
        }
        // - Per-key View.setRenderEffect FBO layer toggling must stay disabled to prevent HWUI layer flicker on taps
        if (com.liquidglass.kb.LiquidBridge.shouldUsePerKeyRenderEffect()) {
            throw new AssertionError("LiquidBridge.shouldUsePerKeyRenderEffect must be false to prevent per-keystroke FBO flicker!");
        }
        // - Honor adaptive Tint must ignore transient finger/press luminance spikes while actively typing once initialized
        if (!com.liquidglass.kb.LiquidBridge.shouldIgnoreAdaptiveTintSample(true, true)
                || com.liquidglass.kb.LiquidBridge.shouldIgnoreAdaptiveTintSample(true, false)
                || com.liquidglass.kb.LiquidBridge.shouldIgnoreAdaptiveTintSample(false, true)) {
            throw new AssertionError("LiquidBridge.shouldIgnoreAdaptiveTintSample gate failed!");
        }

        // 20b. GBramsUpdater large-font & zoomed-screen popup layout invariants ("Cập nhật ngay" button always visible!):
        // Normal font (1.0x) on standard 1080x2400 (dp=3.0): side-by-side buttons, generous scrollable release notes box
        int normW = GBramsUpdater.computePopupWidthPx(1080, 3.0f, 1.0f);
        if (normW < 900 || normW > 1080 - Math.round(24f * 3.0f)) {
            throw new AssertionError("Unexpected normal popup width: " + normW);
        }
        if (GBramsUpdater.shouldStackPopupButtons(normW, 3.0f, 1.0f)) {
            throw new AssertionError("Normal 1.0x font on 360dp+ screen must keep horizontal Apple HIG buttons!");
        }
        // Large font (1.4x .. 2.0x) or narrow zoomed display (320dp width): must stack buttons vertically so "Cập nhật ngay" is never clipped!
        int largeW = GBramsUpdater.computePopupWidthPx(1080, 3.375f, 1.75f); // 320dp zoomed width, 1.75x font
        if (!GBramsUpdater.shouldStackPopupButtons(largeW, 3.375f, 1.75f)
                || !GBramsUpdater.shouldStackPopupButtons(normW, 3.0f, 1.35f)
                || !GBramsUpdater.shouldStackPopupButtons(Math.round(280f * 3.0f), 3.0f, 1.0f)) {
            throw new AssertionError("GBramsUpdater.shouldStackPopupButtons must stack on large fontScale or narrow zoomed screens!");
        }
        // Notes ScrollView max height must strictly leave vertical budget for header + progress + action buttons at ALL font scales & screen heights!
        float[][] screenConfigs = new float[][]{
            // {screenH_px, dp, fontScale}
            {2400f, 3.0f, 1.0f},
            {2400f, 3.0f, 1.6f},
            {1920f, 3.375f, 2.0f}, // 568dp tall zoomed + 200% fontScale!
            {1280f, 3.0f, 1.8f},   // 426dp short screen + 180% fontScale!
            {1080f, 3.0f, 1.5f}    // 360dp landscape + 150% fontScale!
        };
        for (float[] cfg : screenConfigs) {
            int sh = Math.round(cfg[0]);
            float dp = cfg[1];
            float fs = cfg[2];
            int w = GBramsUpdater.computePopupWidthPx(Math.round(360f * dp), dp, fs);
            boolean stacked = GBramsUpdater.shouldStackPopupButtons(w, dp, fs);
            int maxIdle = GBramsUpdater.computePopupNotesMaxHeightPx(sh, dp, fs, false, stacked);
            int maxProg = GBramsUpdater.computePopupNotesMaxHeightPx(sh, dp, fs, true, stacked);
            if (maxIdle < Math.round(36f * dp) || maxProg < Math.round(36f * dp)) {
                throw new AssertionError("Notes ScrollView height collapsed too small: idle=" + maxIdle + " prog=" + maxProg);
            }
            if (maxProg > maxIdle) {
                throw new AssertionError("Showing download progress must not increase notes maxHeight: idle=" + maxIdle + " prog=" + maxProg);
            }
            // Verify guaranteed remaining height for header + buttons + margins (>= 180dp on portrait, >= 145dp on 360dp landscape)
            int minReservedPx = Math.round((sh >= Math.round(480f * dp) ? 185f : 145f) * dp);
            if (sh - maxProg < minReservedPx) {
                throw new AssertionError("Insufficient vertical room for Update button! sh=" + sh + " maxProg=" + maxProg + " minReserved=" + minReservedPx);
            }
        }

        System.out.println("PASS TestCleanBrams v1.0.5: Liquid Anti-Flicker Engine, Redundant Code Cleanup, and Large-Font Update Popup verified!");

        // 21. Verify v1.0.6 On-Demand Zero-Background Architecture (keyboard runs ONLY when active; 100% features preserved):
        if (GBramsPowerController.isKeyboardOrUiActive(false, 0)
                || !GBramsPowerController.isKeyboardOrUiActive(true, 0)
                || !GBramsPowerController.isKeyboardOrUiActive(false, 1)
                || !GBramsPowerController.isKeyboardOrUiActive(true, 2)) {
            throw new AssertionError("GBramsPowerController.isKeyboardOrUiActive failed!");
        }

        // 21a. Periodic/telemetry/training/GC WorkManager workers MUST NEVER schedule background OS jobs (even while active):
        String[] blockedBgWorkers = new String[]{
            "com.google.android.libraries.inputmethod.dailyping.DailyPingWorker",
            "com.google.android.apps.inputmethod.libs.latin5.PeriodicTaskWorker",
            "com.google.android.libraries.inputmethod.trainingcache.maintenance.maintainer.MaintenanceTaskWorker",
            "com.google.android.apps.inputmethod.libs.dataservice.superpacks.SuperpacksGcWorker",
            "com.google.android.apps.inputmethod.libs.expression.history.ExpressionDataPrunePeriodicWorker",
            "com.google.android.libraries.inputmethod.cache.module.AutoDirectoryCleanerModule$DirectoryAutoCleanerTaskWorker",
            "com.google.android.libraries.inputmethod.contentsuggestion.contentfetcher.sqlite.EmojiKitchenDataCleanupWorker",
            "com.google.android.libraries.inputmethod.dynamiclanguagesetter.DynamicLanguageSetterModule$CleanupDynamicLanguagesPeriodicWorker",
            "com.google.android.libraries.inputmethod.mdd.cleanup.MddMetadataCleanupWorker",
            "com.google.android.libraries.inputmethod.mdd.MDDTaskScheduler$Worker",
            "com.google.android.apps.inputmethod.libs.expression.image.storage.ImageFileCleanupWorker",
            "androidx.work.impl.workers.DiagnosticsWorker"
        };
        for (String bw : blockedBgWorkers) {
            if (GBramsPowerController.shouldAllowWorkManagerJob(bw, true)
                    || GBramsPowerController.shouldAllowWorkManagerJob(bw, false)) {
                throw new AssertionError("Background bloat worker must be blocked in all states: " + bw);
            }
        }

        // 21b. On-demand user feature workers (voice/dictionary/content downloads) work ONLY while GBrams is open, NEVER in background:
        String[] onDemandWorkers = new String[]{
            "com.google.android.apps.inputmethod.libs.voiceime.backend.ondevice.OnDevicePackDownloadWorker",
            "com.google.android.libraries.inputmethod.mdd.ForegroundDownloadTaskWorker",
            "com.google.android.apps.inputmethod.libs.expression.contentcache.ContentDownloadWorker"
        };
        for (String odw : onDemandWorkers) {
            if (!GBramsPowerController.shouldAllowWorkManagerJob(odw, true)) {
                throw new AssertionError("On-demand feature worker must work when GBrams is active: " + odw);
            }
            if (GBramsPowerController.shouldAllowWorkManagerJob(odw, false)) {
                throw new AssertionError("On-demand feature worker must NOT wake GBrams in background: " + odw);
            }
        }

        // 21c. Superpacks & Brella Training JobScheduler gates:
        if (GBramsPowerController.shouldAllowSuperpacksJob(true, true)
                || GBramsPowerController.shouldAllowSuperpacksJob(true, false)) {
            throw new AssertionError("4-hour periodic Superpacks background job must ALWAYS be blocked!");
        }
        if (!GBramsPowerController.shouldAllowSuperpacksJob(false, true)
                || GBramsPowerController.shouldAllowSuperpacksJob(false, false)) {
            throw new AssertionError("One-shot Superpacks download job must be allowed ONLY while GBrams is active!");
        }
        if (GBramsPowerController.shouldAllowTrainingJob()) {
            throw new AssertionError("Brella federated training jobs must ALWAYS be blocked!");
        }

        // 21d. Idle suspend grace window & BramsSound / LiquidBridge immediate background suspension bindings:
        if (GBramsPowerController.IDLE_SUSPEND_DELAY_MS != 3000L
                || BramsSound.STANDBY_RELEASE_MS != 3000L) {
            throw new AssertionError("Expected 3000ms idle suspend window for GBramsPowerController & BramsSound!");
        }
        if (GBramsPowerController.shouldSuspendNow(true, 0, 10000L, 1000L)
                || GBramsPowerController.shouldSuspendNow(false, 1, 10000L, 1000L)
                || GBramsPowerController.shouldSuspendNow(false, 0, 3500L, 1000L)
                || !GBramsPowerController.shouldSuspendNow(false, 0, 4000L, 1000L)) {
            throw new AssertionError("GBramsPowerController.shouldSuspendNow gate failed!");
        }
        try {
            BramsSound.class.getDeclaredMethod("suspendForBackground");
            com.liquidglass.kb.LiquidBridge.class.getDeclaredMethod("onKeyboardWindowHidden", android.view.View.class);
        } catch (NoSuchMethodException e) {
            throw new AssertionError("Missing background suspend hook method: " + e);
        }

        System.out.println("PASS TestCleanBrams v1.0.6: On-Demand Zero-Background Architecture verified!");

        // 22. Verify v1.0.7 Fixes: Spacebar Swipe Language Switch, Rock-Solid Emoji Key Identity, and Unblocked RGB Lighting!
        // 22a. Spacebar default mode is LANGUAGE swipe (with 350ms 2D hold-trackpad preserved + single-language cursor fallback!):
        if (!BramsSpacebarController.SWIPE_MODE_LANGUAGE.equals(BramsSpacebarController.normalizeSwipeMode(null))
                || !BramsSpacebarController.SWIPE_MODE_CURSOR.equals(BramsSpacebarController.normalizeSwipeMode("cursor"))
                || !BramsSpacebarController.SWIPE_MODE_OFF.equals(BramsSpacebarController.normalizeSwipeMode("off"))) {
            throw new AssertionError("BramsSpacebarController.normalizeSwipeMode failed!");
        }
        BramsSpacebarController.GestureEngine langGe = new BramsSpacebarController.GestureEngine();
        langGe.onSpaceDown(0, 500f, 1800f, 3.0f, BramsSpacebarController.SWIPE_MODE_LANGUAGE);
        // Horizontal swipe right +54px (18dp >= 16dp) -> triggers +1 language step once, cancels 350ms hold, consumes stream
        BramsSpacebarController.MoveOutcome langRight = langGe.onPointerMove(0, 554f, 1804f);
        if (!langRight.consumeEvent || langRight.languageStep != 1 || !langRight.cancelDownstreamOnce || !langRight.cancelledPendingHold || langRight.stepsX != 0) {
            throw new AssertionError("Expected +1 languageStep on right spacebar swipe, got step=" + langRight.languageStep + " stepsX=" + langRight.stepsX);
        }
        // Further movement in same swipe must stay consumed without firing duplicate language switches
        BramsSpacebarController.MoveOutcome langCont = langGe.onPointerMove(0, 640f, 1806f);
        if (!langCont.consumeEvent || langCont.languageStep != 0 || langCont.stepsX != 0) {
            throw new AssertionError("Continued finger drag after language switch must not double-switch or move cursor!");
        }
        if (langGe.onHoldTimeout()) {
            throw new AssertionError("Hold timeout must not fire after language swipe!");
        }
        BramsSpacebarController.ReleaseOutcome langUp = langGe.onPointerUp(0);
        if (!langUp.consumeEvent || !langUp.wasLanguageSwipe || langUp.wasQuickSwipe || langUp.wasHoldTrackpad) {
            throw new AssertionError("Language swipe release must consume ACTION_UP without inserting space!");
        }
        // Left swipe -54px -> -1 language step; and if only 1 language is enabled, downgradeLanguageSwipeToCursor seamlessly switches to cursor ruler!
        langGe.onSpaceDown(2, 500f, 1800f, 3.0f, BramsSpacebarController.SWIPE_MODE_LANGUAGE);
        BramsSpacebarController.MoveOutcome langLeft = langGe.onPointerMove(2, 446f, 1802f);
        if (langLeft.languageStep != -1) {
            throw new AssertionError("Expected -1 languageStep on left spacebar swipe, got " + langLeft.languageStep);
        }
        langGe.downgradeLanguageSwipeToCursor(446f);
        if (!langGe.isQuickSwipeActive()) {
            throw new AssertionError("downgradeLanguageSwipeToCursor must activate 1D cursor ruler when single-language!");
        }
        BramsSpacebarController.MoveOutcome fallbackMove = langGe.onPointerMove(2, 380f, 1802f); // -66px -> -2 cursor steps!
        if (fallbackMove.stepsX != -2) {
            throw new AssertionError("Expected -2 fallback cursor steps, got " + fallbackMove.stepsX);
        }
        langGe.onPointerUp(2);
        // Holding 350ms in LANGUAGE mode still enters 2D full-keyboard trackpad!
        langGe.onSpaceDown(3, 500f, 1800f, 3.0f, BramsSpacebarController.SWIPE_MODE_LANGUAGE);
        if (!langGe.onHoldTimeout() || !langGe.isHoldTrackpadActive()) {
            throw new AssertionError("350ms hold in LANGUAGE mode must still enter Brams 2D trackpad!");
        }
        langGe.reset();

        // 22b. Emoji key deterministic role & cache invalidation (never turns into ?123, Enter, or secondary hint key!):
        if (BramsPrefs.ID_PRIMARY_ICON != 0x7f0b03c2 || BramsPrefs.ID_PRIMARY_LABEL != 0x7f0b05f5) {
            throw new AssertionError("Gboard SoftKeyView primary icon/label IDs mismatch!");
        }
        if (!"emoji".equals(BramsPrefs.resolveSpecialKeyRole(0, null, "key_pos_switch_to_smiley", "", "", true))
                || !"emoji".equals(BramsPrefs.resolveSpecialKeyRole(0, null, "key_pos_switch_to_smiley", "ẩn bàn phím biểu tượng", ",", true))
                || !"emoji".equals(BramsPrefs.resolveSpecialKeyRole(-10004, "smiley", "key_pos_ime_action", "", "", true))
                || !"emoji".equals(BramsPrefs.resolveSpecialKeyRole(-10004, "emoji", "key_pos_bottom_symbol_1", "", "", true))
                || !"emoji".equals(BramsPrefs.resolveSpecialKeyRole(317, null, "key_pos_header_end_extra_key", "", "", true))
                || !"language".equals(BramsPrefs.resolveSpecialKeyRole(-10011, null, "key_pos_switch_to_next_language", "", "", true))
                || !"language".equals(BramsPrefs.resolveSpecialKeyRole(0, "globe", "key_pos_qwerty_globe", "", "", true))
                || BramsPrefs.resolveSpecialKeyRole(-10004, "symbol", "key_pos_switch_to_symbol", "?123", "?123", false) != null
                || BramsPrefs.resolveSpecialKeyRole(66, null, "key_pos_ime_action", "nhập", "", true) != null
                || BramsPrefs.resolveSpecialKeyRole(0, ",", "key_pos_bottom_symbol_1", ",", ",", false) != null) {
            throw new AssertionError("BramsPrefs.resolveSpecialKeyRole misclassified Emoji/Language/Symbol/Enter/Comma key!");
        }
        if (!BramsThemes.shouldInvalidateBodySyncOnBind(false, true, false)
                || !BramsThemes.shouldInvalidateBodySyncOnBind(false, false, true)
                || BramsThemes.shouldInvalidateBodySyncOnBind(true, true, true)
                || BramsThemes.shouldInvalidateBodySyncOnBind(false, false, false)) {
            throw new AssertionError("BramsThemes.shouldInvalidateBodySyncOnBind failed!");
        }
        if (BramsThemes.canReuseKeyBinding(
                com.brams.orig.P1.x0.m, com.brams.orig.P1.x0.m, "", "", "", "", "symbols", "sym_alt", 3, 3, true, true)
                || BramsThemes.canReuseKeyBinding(
                com.brams.orig.P1.x0.m, com.brams.orig.P1.x0.C, "", "", "", "", "sym_alt", "emoji", 3, 3, true, false)
                || !BramsThemes.canReuseKeyBinding(
                com.brams.orig.P1.x0.C, com.brams.orig.P1.x0.C, "", "", "", "", "emoji", "emoji", 3, 3, false, false)) {
            throw new AssertionError("BramsThemes.canReuseKeyBinding failed to isolate slots/actions!");
        }

        // 22c. RGB lighting unblocked on painted themes (e.g. default 'braun' where A=true, G=false) + continuous visible ambient animation:
        com.brams.orig.L1.q0 paintedPal = new com.brams.orig.L1.q0();
        paintedPal.A = true;
        paintedPal.G = false;
        if (!paintedPal.A || paintedPal.G) {
            throw new AssertionError("Expected painted palette test fixture to have A=true, G=false!");
        }
        for (String rm : BramsEffects.RGB_MODES) {
            if (!rm.equals(BramsThemes.resolveLiveRgbMode(rm))) {
                throw new AssertionError("BramsThemes.resolveLiveRgbMode must preserve RGB mode '" + rm + "' across all themes!");
            }
        }
        if (!"off".equals(BramsThemes.resolveLiveRgbMode(null))
                || !"off".equals(BramsThemes.resolveLiveRgbMode("invalid_mode"))) {
            throw new AssertionError("BramsThemes.resolveLiveRgbMode must normalize null/invalid to 'off'!");
        }
        String[] contModes = {"breathing", "wave", "waterfall", "cycle", "starlight", "spiral", "rain", "visor", "fire"};
        for (String cm : contModes) {
            if (!BramsCanvasView.isAmbientRgbActive(cm, false)) {
                throw new AssertionError("Continuous RGB mode '" + cm + "' must be marked ambient-active!");
            }
            if (!BramsCanvasView.shouldAllowContinuousFrame(25_000L, 1_000L, false, BramsCanvasView.isAmbientRgbActive(cm, false))) {
                throw new AssertionError("Continuous RGB mode '" + cm + "' must NOT freeze after 3s while keyboard is visible!");
            }
        }
        if (BramsCanvasView.isAmbientRgbActive("off", false)
                || BramsCanvasView.isAmbientRgbActive("static", false)
                || BramsCanvasView.isAmbientRgbActive("reactive", false)
                || BramsCanvasView.isAmbientRgbActive("ripple", false)
                || !BramsCanvasView.isAmbientRgbActive("ripple", true)) {
            throw new AssertionError("BramsCanvasView.isAmbientRgbActive static/reactive/ripple classification failed!");
        }
        if (BramsCanvasView.shouldAllowContinuousFrame(25_000L, 1_000L, false, false)) {
            throw new AssertionError("Idle non-animated RGB ('off'/'static'/'reactive') must still sleep at 0 FPS after 3s!");
        }

        System.out.println("PASS TestCleanBrams v1.0.7: Spacebar Language Swipe + 2D Trackpad, Deterministic Emoji Key Identity, and Full 13-Mode RGB Lighting verified!");

        // 23. Verify v1.0.8 Fixes:
        // 23a. Hide word suggestions while keeping toolbar visible ("Ẩn gợi ý từ nhưng thanh công cụ vẫn hiện"):
        if (!"show_suggestions".equals(GBramsEnginePrefs.KEY_SHOW_SUGGESTIONS)) {
            throw new AssertionError("Expected KEY_SHOW_SUGGESTIONS == 'show_suggestions'");
        }
        boolean[] hideOnFlags = GBramsEnginePrefs.computeSuggestionFlags(true, false);
        if (hideOnFlags[0] || !hideOnFlags[1]) {
            throw new AssertionError("Enabling hideWordSuggestions must set show_suggestions=false AND keep show_suggestion_strip=true (toolbar visible)!");
        }
        boolean[] hideOffFlags = GBramsEnginePrefs.computeSuggestionFlags(false, true);
        if (!hideOffFlags[0] || !hideOffFlags[1]) {
            throw new AssertionError("Disabling hideWordSuggestions must restore show_suggestions=true while preserving toolbar!");
        }
        java.util.List<GBramsSearch.SearchItem> hideSearchHits =
                GBramsSearch.search(GBramsSearch.buildCatalog(null), "an goi y tu");
        if (hideSearchHits.isEmpty()
                || !"hide_word_suggestions".equals(hideSearchHits.get(0).id)
                || !hideSearchHits.get(0).isToggle()) {
            throw new AssertionError("GBramsSearch must index 'hide_word_suggestions' toggle at top for 'an goi y tu'!");
        }

        // 23b. Live Translate frame color sync across ALL 236 Brams themes x 3 modes (708 palettes):
        if (!BramsThemes.isTranslateBoxView(0x7f0b29e0, null)
                || !BramsThemes.isTranslateBoxView(0, ".translate.queryholder.panel.v2")
                || !BramsThemes.isTranslateBoxView(0x7f0b29e4, null)
                || BramsThemes.isTranslateBoxView(0x7f0b05bf, ".icon.for-header-icon")) {
            throw new AssertionError("BramsThemes.isTranslateBoxView detection failed!");
        }
        if (!BramsThemes.isTranslateLanguagePill(0x7f0b29e8, null)
                || !BramsThemes.isTranslateLanguagePill(0x7f0b29eb, null)
                || BramsThemes.isTranslateLanguagePill(0x7f0b05bf, null)) {
            throw new AssertionError("BramsThemes.isTranslateLanguagePill detection failed!");
        }
        String[] testModes = {"light", "dark", "amoled"};
        for (int ti = 0; ti < BramsThemeCatalog.COUNT; ti++) {
            String tid = BramsThemeCatalog.IDS[ti];
            for (String tm : testModes) {
                com.brams.orig.L1.q0 tPal = BramsThemes.resolvePalettePure(tid, tm, "dark".equals(tm));
                int boxFill = BramsThemes.resolveTranslateBoxFillColor(tPal);
                int boxTxt = BramsThemes.resolveTranslateBoxTextColor(tPal, boxFill);
                int boxHint = BramsThemes.resolveTranslateHintColor(boxTxt, boxFill);
                int strokeIdle = BramsThemes.resolveTranslateBoxStrokeColor(tPal, boxFill, false);
                int strokeAct = BramsThemes.resolveTranslateBoxStrokeColor(tPal, boxFill, true);
                float cr = BramsThemes.contrastRatio(boxTxt, boxFill);
                if (cr < 4.5f) {
                    throw new AssertionError("Translate box text contrast too low (" + cr + ") on theme " + tid + "/" + tm);
                }
                if ("dark".equals(tm) && boxFill == 0xFFFFFFFF) {
                    throw new AssertionError("Dark theme " + tid + " must NEVER render a harsh #FFFFFFFF white translate box!");
                }
                if ("light".equals(tm) && boxFill == 0xFF000000) {
                    throw new AssertionError("Light theme " + tid + " must NEVER render a harsh #FF000000 black translate box!");
                }
                if ((boxHint >>> 24) != 0xFF || (strokeIdle >>> 24) != 0xFF || (strokeAct >>> 24) != 0xFF) {
                    throw new AssertionError("Translate colors must be opaque ARGB on " + tid + "/" + tm);
                }
            }
        }

        // 23c. Emoji key complete recognition (OPEN_EXTENSION -10058, POLICY_TRANSPARENCY, icon res 0x7f080572/0x7f0804a1) & icon centering:
        if (!"emoji".equals(BramsPrefs.resolveSpecialKeyRoleWithIcon(
                -10058,
                "com.google.android.apps.inputmethod.libs.expression.extension.IEmojiOrGifExtension",
                0,
                "key_pos_switch_to_symbol",
                "",
                "",
                true))
                || !"emoji".equals(BramsPrefs.resolveSpecialKeyRoleWithIcon(
                -10108, "policy_emoji", 0x7f080572, "key_pos_switch_to_smiley", "", "", true))
                || !"emoji".equals(BramsPrefs.resolveSpecialKeyRoleWithIcon(
                0, null, 0x7f080572, "key_pos_switch_to_symbol", "", "", true))
                || !"emoji".equals(BramsPrefs.resolveSpecialKeyRoleWithIcon(
                0, null, 0x7f0804a1, "a02", "", "", true))
                || !"language".equals(BramsPrefs.resolveSpecialKeyRoleWithIcon(
                0, null, 0x7f0805b8, "key_pos_switch_to_next_language", "", "", true))
                || BramsPrefs.resolveSpecialKeyRoleWithIcon(
                -10058,
                "com.google.android.apps.inputmethod.libs.translate.ITranslateExtension",
                0,
                "key_pos_header_translate",
                "translate",
                "",
                true) != null) {
            throw new AssertionError("BramsPrefs.resolveSpecialKeyRoleWithIcon failed on OPEN_EXTENSION / icon res IDs!");
        }
        float[] iconOff = BramsThemes.computeCapFaceIconOffset(10f, 12f, 90f, 112f, 8f, 18f, 84f, 88f, 0f);
        // cap center = (50, 62), icon center = (8 + 42, 18 + 44) = (50, 62) -> (0, 0); if icon shifted down by +6px -> dy = -6f!
        if (Math.abs(iconOff[0]) > 0.01f || Math.abs(iconOff[1]) > 0.01f) {
            throw new AssertionError("Centered icon must have 0 offset!");
        }
        float[] shiftedOff = BramsThemes.computeCapFaceIconOffset(10f, 12f, 90f, 112f, 14f, 24f, 84f, 88f, 1.5f);
        // cap face center = (50, 60.5), icon center = (56, 68) -> dx = -6.0, dy = -7.5!
        if (Math.abs(shiftedOff[0] - (-6.0f)) > 0.01f || Math.abs(shiftedOff[1] - (-7.5f)) > 0.01f) {
            throw new AssertionError("computeCapFaceIconOffset failed to recenter shifted icon: " + shiftedOff[0] + ", " + shiftedOff[1]);
        }

        // 23d. Verbatim Brams Haptic Engine (L1.C0220d0 curves, switch profile shaping, gentle spacebar ticks):
        if (BramsHaptics.DEFAULT_STRENGTH != 25) {
            throw new AssertionError("Brams default haptic strength must be 25!");
        }
        if (BramsHaptics.resolveEffectiveStrength(false, 50) != 0
                || BramsHaptics.resolveEffectiveStrength(true, 0) != 25
                || BramsHaptics.resolveEffectiveStrength(true, -1) != 25
                || BramsHaptics.resolveEffectiveStrength(true, 64) != 64) {
            throw new AssertionError("BramsHaptics.resolveEffectiveStrength failed!");
        }
        if (Math.abs(BramsHaptics.profileDurationFactor("cherry") - 0.8f) > 0.001f
                || Math.abs(BramsHaptics.profileDurationFactor("thock") - 1.25f) > 0.001f
                || Math.abs(BramsHaptics.profileDurationFactor("pebble") - 1.0f) > 0.001f) {
            throw new AssertionError("BramsHaptics.profileDurationFactor mismatch!");
        }
        if (BramsHaptics.computeCursorMoveStrength(25) != 10
                || BramsHaptics.computeLanguageSwipeStrength(25) != 15
                || Math.abs(BramsHaptics.computePrimitiveScale(10, 1.0f) - 0.28f) > 0.001f
                || Math.abs(BramsHaptics.computePrimitiveScale(25, 1.0f) - 0.40f) > 0.001f) {
            throw new AssertionError("BramsHaptics cursor/key scale curves mismatch L1.C0220d0!");
        }
        if (BramsHaptics.computeOneShotDurationMs(10, 0L, 1.0f, 1.0f, false) != 9L
                || BramsHaptics.computeOneShotAmplitude(10, 1.0f, false) != 52) {
            throw new AssertionError("BramsHaptics fallback OneShot duration/amplitude mismatch L1.C0220d0!");
        }

        // 23e. Spacebar cursor scrub to start-of-line: bottom-row re-clutch protects '.' & 'Enter', and suggestion strip stays alive!
        if (BramsSpacebarController.shouldClearSuggestionsOnCursorMove(false)
                || !BramsSpacebarController.shouldClearSuggestionsOnCursorMove(true)) {
            throw new AssertionError("Swiping spacebar must NEVER hide active word suggestions unless hideWordSuggestions is enabled!");
        }
        BramsSpacebarController.GestureEngine reclutchGe = new BramsSpacebarController.GestureEngine();
        reclutchGe.onSpaceDown(0, 600f, 1800f, 3.0f, BramsSpacebarController.SWIPE_MODE_CURSOR);
        reclutchGe.onPointerMove(0, 540f, 1800f); // enters quickSwipe
        reclutchGe.onPointerMove(0, 408f, 1800f); // -4 steps
        BramsSpacebarController.ReleaseOutcome firstRel = reclutchGe.onPointerUp(0, 1000L);
        if (!firstRel.wasQuickSwipe) {
            throw new AssertionError("Expected first spacebar swipe to record quickSwipe!");
        }
        // Within 950ms re-clutch window, user places thumb on '.' or 'Enter' and TAPS -> must NOT consume (types '.' or 'Enter' normally!):
        if (!reclutchGe.onReclutchCandidateDown(1, 920f, 1800f, 3.0f, 1400L)) {
            throw new AssertionError("Expected bottom-row '.' / 'Enter' touch within 950ms to arm re-clutch continuation!");
        }
        reclutchGe.onPointerMove(1, 916f, 1802f); // tiny 4px jitter < 42px slop
        BramsSpacebarController.ReleaseOutcome tapDotRel = reclutchGe.onPointerUp(1, 1500L);
        if (tapDotRel.consumeEvent) {
            throw new AssertionError("Normal tap on '.' or 'Enter' after cursor move must NOT be consumed!");
        }
        // Now re-run: swipe spacebar, lift at t=2000, re-clutch onto '.' / 'Enter' at t=2350 and SWIPE LEFT -> must cancel '.' / 'Enter' and scrub cursor!
        reclutchGe.onSpaceDown(0, 600f, 1800f, 3.0f, BramsSpacebarController.SWIPE_MODE_CURSOR);
        reclutchGe.onPointerMove(0, 540f, 1800f);
        reclutchGe.onPointerUp(0, 2000L);
        reclutchGe.onReclutchCandidateDown(2, 950f, 1800f, 3.0f, 2350L);
        BramsSpacebarController.MoveOutcome reclutchSwipe = reclutchGe.onPointerMove(2, 895f, 1802f); // -55px > 42px slop!
        if (!reclutchSwipe.consumeEvent || !reclutchSwipe.enteredQuickSwipe || !reclutchSwipe.cancelDownstreamOnce) {
            throw new AssertionError("Horizontal swipe starting on '.' / 'Enter' during re-clutch must cancel key press and continue cursor scrub!");
        }
        BramsSpacebarController.MoveOutcome reclutchSteps = reclutchGe.onPointerMove(2, 763f, 1802f); // -132px -> -4 steps toward line start!
        if (reclutchSteps.stepsX != -4) {
            throw new AssertionError("Expected -4 cursor steps toward line start on re-clutch, got " + reclutchSteps.stepsX);
        }
        reclutchGe.onPointerUp(2, 2600L);
        // After 950ms expires (t = 3700 > 2600 + 950), touching '.' / 'Enter' must NOT arm re-clutch!
        if (reclutchGe.onReclutchCandidateDown(3, 950f, 1800f, 3.0f, 3700L)) {
            throw new AssertionError("Re-clutch window must expire after 950ms!");
        }

        System.out.println("PASS TestCleanBrams v1.0.8: Hide Word Suggestions (Keep Toolbar), Live Translate Theme Sync (708 Palettes), Emoji Key Alignment, Brams Haptics Engine, and Spacebar Start-of-Line Scrub Protection verified!");

        // 24. Verify v1.0.9 Live Translate 100% Opaque "Nhập vào đây để dịch" Box & Header Backdrop Sync:
        if (BramsThemes.ID_TOP_HEADER_HOLDER != 0x7f0b02ce
                || BramsThemes.ID_TRANSLATE_HEADER_ROOT != 0x7f0b29d8
                || BramsThemes.ID_CLIPBOARD_TRANSLATE_EDIT != 0x7f0b00e9) {
            throw new AssertionError("BramsThemes v1.0.9 holder/translate IDs mismatch!");
        }
        if (!BramsThemes.isTranslateHeaderRoot(0x7f0b29d8, null)
                || !BramsThemes.isTranslateHeaderRoot(0x7f0b019f, null)
                || !BramsThemes.isTranslateHeaderRoot(0, ".keyboard-header-area.panel.v2")
                || !BramsThemes.isTranslateHeaderRoot(0, ".keyboard-header-area.panel")
                || BramsThemes.isTranslateHeaderRoot(0x7f0b05c8, ".keyboard-body-area")) {
            throw new AssertionError("BramsThemes.isTranslateHeaderRoot detection failed!");
        }
        if (!BramsThemes.isTranslateEditField(0x7f0b29e1, null)
                || !BramsThemes.isTranslateEditField(0x7f0b00e9, null)
                || !BramsThemes.isTranslateEditField(0, ".translate-query.non-linear-scale")
                || BramsThemes.isTranslateEditField(0x7f0b05f5, ".label")) {
            throw new AssertionError("BramsThemes.isTranslateEditField detection failed!");
        }
        if (!BramsThemes.shouldSkipSiblingQueryHolderDraw(true, true)
                || BramsThemes.shouldSkipSiblingQueryHolderDraw(true, false)
                || BramsThemes.shouldSkipSiblingQueryHolderDraw(false, true)
                || BramsThemes.shouldSkipSiblingQueryHolderDraw(false, false)) {
            throw new AssertionError("BramsThemes.shouldSkipSiblingQueryHolderDraw gate failed!");
        }

        // Verify 100% opacity (alpha == 0xFF) & crisp "Nhập vào đây để dịch" readability across ALL 708 palettes:
        for (int ti = 0; ti < BramsThemeCatalog.COUNT; ti++) {
            String tid = BramsThemeCatalog.IDS[ti];
            for (String tm : testModes) {
                com.brams.orig.L1.q0 tPal = BramsThemes.resolvePalettePure(tid, tm, "dark".equals(tm));
                int chassisCol = BramsThemes.resolveChassisBaseColor(tPal, tm);
                int hdrBg = BramsThemes.resolveHeaderBackdropColor(tPal, tm);
                int boxFill = BramsThemes.resolveTranslateBoxFillColor(tPal);
                int boxTxt = BramsThemes.resolveTranslateBoxTextColor(tPal, boxFill);
                int boxHint = BramsThemes.resolveTranslateHintColor(boxTxt, boxFill);
                int strokeIdle = BramsThemes.resolveTranslateBoxStrokeColor(tPal, boxFill, false);
                if ((chassisCol >>> 24) != 0xFF
                        || (hdrBg >>> 24) != 0xFF
                        || (boxFill >>> 24) != 0xFF
                        || (boxTxt >>> 24) != 0xFF
                        || (boxHint >>> 24) != 0xFF) {
                    throw new AssertionError("Non-opaque Live Translate color on " + tid + "/" + tm);
                }
                float hintCr = BramsThemes.contrastRatio(boxHint, boxFill);
                if (hintCr < 2.8f) {
                    throw new AssertionError("Hint 'Nhập vào đây để dịch' contrast too low (" + hintCr + ") on " + tid + "/" + tm);
                }
                float lumDiff = Math.abs(BramsThemes.relativeLuminance(boxFill) - BramsThemes.relativeLuminance(hdrBg));
                float strokeHdrCr = BramsThemes.contrastRatio(strokeIdle, hdrBg);
                if (lumDiff < 0.015f && strokeHdrCr < 1.20f) {
                    throw new AssertionError("Translate input box indistinguishable from header on " + tid + "/" + tm);
                }
            }
        }

        // Synthetic translucent palette guard (e.g. translucent Q=0x1AFFFFFF or Q=0x00000000 on dark theme must stay dark & 100% opaque):
        com.brams.orig.L1.q0 synthDark = new com.brams.orig.L1.q0();
        synthDark.a = true;
        synthDark.b = 0x66181A20;
        synthDark.Q = Integer.valueOf(0x1AFFFFFF);
        synthDark.v = 0x33FFFFFF;
        synthDark.k = 0xFF4F8CFF;
        int synthHdr = BramsThemes.resolveHeaderBackdropColor(synthDark, "dark");
        int synthBox = BramsThemes.resolveTranslateBoxFillColor(synthDark);
        if ((synthHdr >>> 24) != 0xFF || (synthBox >>> 24) != 0xFF
                || BramsThemes.relativeLuminance(synthHdr) > 0.25f
                || BramsThemes.relativeLuminance(synthBox) > 0.35f) {
            throw new AssertionError("Translucent Q/b/v on dark palette leaked bright/transparent color! hdr="
                    + Integer.toHexString(synthHdr) + " box=" + Integer.toHexString(synthBox));
        }

        System.out.println("PASS TestCleanBrams v1.0.9: 100% Opaque Live Translate Frame, Direct EditTextOnKeyboard Box Styling, and Full Header Backdrop Sync verified!");

        // 25. Verify v1.1.0 Performance, Smali Sound Interception, Multi-Thumb Rollover & Exhaustive Telex Accuracy:
        // 25a. Canonical uwow, open -uơ, toned oo, free-order circumflex, free-order d->đ, and English/URL phonotactic auto-restore:
        String[][] v110TelexCases = new String[][]{
            // Canonical full Telex uwow (u-w-o-w)
            {"nuwowcs", "nước"},
            {"dduwowcj", "được"},
            {"thuwowng", "thương"},
            {"nguwowif", "người"},
            {"truwowngf", "trường"},
            {"giuwowngf", "giường"},
            {"huwowu", "hươu"},
            {"ruwowuj", "rượu"},
            {"uwowcs", "ước"},
            {"uwow", "ươ"},
            {"uoww", "uow"},
            // Open -uơ syllables (thuở, huơ, khuơ) vs closed/triphthong -ươ-
            {"thuowr", "thuở"},
            {"thuorw", "thuở"},
            {"huow", "huơ"},
            {"khuow", "khuơ"},
            {"huowu", "hươu"},
            {"thuowng", "thương"},
            // Toned double-oo Vietnamese words (moóc, soóc, goòng, boóng)
            {"mooocs", "moóc"},
            {"mooosc", "moóc"},
            {"sooocs", "soóc"},
            {"gooongf", "goòng"},
            {"booongs", "boóng"},
            // Delayed / free-order circumflex (aa->â, ee->ê, oo->ô) & modifier switching
            {"quaya", "quây"},
            {"quayar", "quẩy"},
            {"giayas", "giấy"},
            {"khuayas", "khuấy"},
            {"daya", "dây"},
            {"daua", "dâu"},
            {"auas", "ấu"},
            {"toio", "tôi"},
            {"cuoios", "cuối"},
            {"yeue", "yêu"},
            {"nhieuef", "nhiều"},
            {"gieue", "giêu"},
            {"tienges", "tiếng"},
            {"tiengse", "tiếng"},
            {"vietej", "việt"},
            {"vietje", "việt"},
            {"quyenes", "quyến"},
            {"quocos", "quốc"},
            {"muonos", "muốn"},
            {"khongo", "không"},
            {"tawna", "tân"},
            {"xuawan", "xuân"},
            // Free-order trailing 'd' -> 'đ' + Vietnamese chat shorthand + English 'dad'/'did'/'darkd' safety
            {"dangd", "đang"},
            {"dend", "đen"},
            {"daud", "đau"},
            {"duocdwj", "được"},
            {"ddc", "đc"},
            {"ddk", "đk"},
            {"ddt", "đt"},
            {"dad", "dad"},
            {"did", "did"},
            {"darkd", "darkd"},
            // Mixed English / URL / brand phonotactic auto-restore & Auto-Cap W+w escape
            {"wifi", "wifi"},
            {"Wwifi", "Wifi"},
            {"Wweb", "Web"},
            {"what", "what"},
            {"when", "when"},
            {"where", "where"},
            {"web", "web"},
            {"win", "win"},
            {"with", "with"},
            {"want", "want"},
            {"wait", "wait"},
            {"way", "way"},
            {"work", "work"},
            {"word", "word"},
            {"text", "text"},
            {"next", "next"},
            {"left", "left"},
            {"soft", "soft"},
            {"gift", "gift"},
            {"part", "part"},
            {"sort", "sort"},
            {"chart", "chart"},
            {"march", "march"},
            {"search", "search"},
            {"heart", "heart"},
            {"learn", "learn"},
            {"your", "your"},
            {"tour", "tour"},
            {"house", "house"},
            {"samsung", "samsung"},
            {"google", "google"},
            {"discord", "discord"},
            {"book", "book"},
            {"good", "good"},
            {"cool", "cool"},
            {"mark", "mark"},
            {"card", "card"},
            {"girl", "girl"}
        };
        for (String[] tc : v110TelexCases) {
            String got = BramsTelex.typeWord(tc[0]);
            if (!tc[1].equals(got)) {
                throw new AssertionError("v1.1.0 Telex failed for '" + tc[0] + "': expected '" + tc[1] + "', got '" + got + "'");
            }
        }

        // 25b. Backspace accuracy on 'quá', escaped words ('tass'), raw candidate sync ('tieengs'), and >64-char tokens:
        BramsTelex btQu = new BramsTelex();
        for (char c : "quas".toCharArray()) btQu.processChar(c);
        if (!"quá".equals(btQu.getComposedText())) {
            throw new AssertionError("Expected quá, got " + btQu.getComposedText());
        }
        btQu.backspace();
        if (!"qu".equals(btQu.getComposedText())) {
            throw new AssertionError("Backspace after 'quá' must clear tone to 'qu' (never 'qú'), got " + btQu.getComposedText());
        }

        BramsTelex btEsc = new BramsTelex();
        for (char c : "tass".toCharArray()) btEsc.processChar(c);
        if (!"tas".equals(btEsc.getComposedText())) {
            throw new AssertionError("Expected tas, got " + btEsc.getComposedText());
        }
        btEsc.backspace(); // back to "ta" -> escaped must clear!
        btEsc.processChar('s');
        if (!"tá".equals(btEsc.getComposedText())) {
            throw new AssertionError("Backspace past escaped char must re-enable Telex ('tá'), got " + btEsc.getComposedText());
        }

        BramsTelex btRaw = new BramsTelex();
        for (char c : "tieengs".toCharArray()) btRaw.processChar(c);
        btRaw.backspace(); // deletes 'g' -> composed "tiến"
        if (!"tiến".equals(btRaw.getComposedText()) || btRaw.getRawText().endsWith("g")) {
            throw new AssertionError("Expected 'tiến' and rawText without deleted 'g', got composed="
                    + btRaw.getComposedText() + " raw=" + btRaw.getRawText());
        }

        BramsTelex btLong = new BramsTelex();
        StringBuilder expLong = new StringBuilder();
        for (int i = 0; i < 80; i++) {
            char ch = (char) ('a' + (i % 20 == 0 ? 1 : 2)); // 'b' / 'c' consonants, 80 chars > 64
            expLong.append(ch);
            btLong.processChar(ch);
        }
        if (!expLong.toString().equals(btLong.getComposedText())) {
            throw new AssertionError(">64-char token dropped characters! len=" + btLong.getComposedText().length());
        }

        // 25c. Two-thumb rollover, Row-3 re-clutch protection, and EditorInfo Telex field guards:
        BramsSpacebarController.GestureEngine rolloverGe = new BramsSpacebarController.GestureEngine();
        rolloverGe.onSpaceDown(0, 500f, 1800f, 3.0f, BramsSpacebarController.SWIPE_MODE_LANGUAGE);
        rolloverGe.onOtherKeyPointerDown(); // Thumb 2 hits next letter 20ms later!
        BramsSpacebarController.MoveOutcome rollMove = rolloverGe.onPointerMove(0, 560f, 1802f); // +60px (> 48px language slop)
        if (rollMove.consumeEvent || rollMove.languageStep != 0 || rollMove.cancelDownstreamOnce) {
            throw new AssertionError("Two-thumb rollover must NEVER trigger languageSwipe or cancel downstream keys!");
        }
        if (BramsHook.isReclutchEligibleKey(800, 610f, "key", "z")
                || BramsHook.isReclutchEligibleKey(800, 680f, "key", "m")
                || BramsHook.isReclutchEligibleKey(800, 680f, "key", "đ")
                || BramsHook.isReclutchEligibleKey(800, 680f, "delete", "")
                || !BramsHook.isReclutchEligibleKey(800, 700f, "key", ".")
                || !BramsHook.isReclutchEligibleKey(800, 700f, "enter", "")) {
            throw new AssertionError("BramsHook.isReclutchEligibleKey failed to protect Row-3 letters or allow bottom-row '.'/'Enter'!");
        }
        if (BramsTelex.shouldActivateForEditor(0 /* TYPE_NULL */, null)
                || BramsTelex.shouldActivateForEditor(0x21 /* TEXT | EMAIL_ADDRESS */, null)
                || BramsTelex.shouldActivateForEditor(0xd1 /* TEXT | WEB_EMAIL_ADDRESS */, null)
                || BramsTelex.shouldActivateForEditor(0x81 /* TEXT | PASSWORD */, null)
                || BramsTelex.shouldActivateForEditor(0x01, "com.google.android.inputmethod.latin.noDecoding")
                || !BramsTelex.shouldActivateForEditor(0x01 /* TYPE_CLASS_TEXT */, null)
                || !BramsTelex.shouldActivateForEditor(0x11 /* TEXT | URI (Chrome omnibox) */, null)) {
            throw new AssertionError("BramsTelex.shouldActivateForEditor field gating failed!");
        }

        // 25d. Smali hot-path regression checks (pun.smali sound suppression & InputView.smali zero StringBuilder churn):
        try {
            String punSmali = new String(java.nio.file.Files.readAllBytes(
                    java.nio.file.Paths.get("smali_patches/c1/pun.smali")), "UTF-8");
            int hookPos = punSmali.indexOf("onPlayKeySound");
            if (hookPos < 0) {
                throw new AssertionError("Missing onPlayKeySound hook in pun.smali!");
            }
            String afterHook = punSmali.substring(hookPos, Math.min(punSmali.length(), hookPos + 200));
            if (!afterHook.contains("if-nez v0, :cond_32")) {
                throw new AssertionError("pun.smali onPlayKeySound branch is inverted (must be 'if-nez v0, :cond_32')!");
            }
            String ivSmali = new String(java.nio.file.Files.readAllBytes(
                    java.nio.file.Paths.get("smali_patches/c5/com/google/android/libraries/inputmethod/inputview/InputView.smali")), "UTF-8");
            if (ivSmali.contains("dispatchTouchEvent(action=")) {
                throw new AssertionError("InputView.smali still allocates per-MotionEvent StringBuilder('dispatchTouchEvent(action=')!");
            }
        } catch (java.io.IOException ioe) {
            throw new RuntimeException(ioe);
        }

        System.out.println("PASS TestCleanBrams v1.1.0: Canonical/Delayed Telex, Phonotactic Auto-Restore, Backspace Accuracy, Two-Thumb Rollover, and Zero-Lag Smali Hot Paths verified!");

        // 26. Verify v1.1.1 Features: Product Footer Credit, Auto-Space After Comma, Horizontal Tab Swipe & Cold-Open Fast Path:
        // 26a. Product footer credit must read "GBrams <ver>\nMod by Nguyễn Quốc Hưng"
        String footer111 = GBramsTypingUi.buildProductFooterText("1.1.1");
        if (!"GBrams 1.1.1\nMod by Nguyễn Quốc Hưng".equals(footer111) || footer111.contains("Bàn phím cơ học 3D")) {
            throw new AssertionError("Unexpected product footer text: " + footer111);
        }

        // 26b. Auto-space after comma editor gating & surrounding-text intelligence
        if (!BramsTelex.shouldAllowCommaAutoSpaceForEditor(0x01 /* TYPE_CLASS_TEXT */, null)
                || !BramsTelex.shouldAllowCommaAutoSpaceForEditor(0x01, "com.google.android.inputmethod.latin.noDecoding")
                || BramsTelex.shouldAllowCommaAutoSpaceForEditor(0 /* TYPE_NULL */, null)
                || BramsTelex.shouldAllowCommaAutoSpaceForEditor(0x02 /* TYPE_CLASS_NUMBER */, null)
                || BramsTelex.shouldAllowCommaAutoSpaceForEditor(0x03 /* TYPE_CLASS_PHONE */, null)
                || BramsTelex.shouldAllowCommaAutoSpaceForEditor(0x11 /* TEXT | URI */, null)
                || BramsTelex.shouldAllowCommaAutoSpaceForEditor(0x21 /* TEXT | EMAIL */, null)
                || BramsTelex.shouldAllowCommaAutoSpaceForEditor(0xd1 /* TEXT | WEB_EMAIL */, null)
                || BramsTelex.shouldAllowCommaAutoSpaceForEditor(0x81 /* TEXT | PASSWORD */, null)
                || BramsTelex.shouldAllowCommaAutoSpaceForEditor(0x91 /* TEXT | VISIBLE_PASSWORD */, null)
                || BramsTelex.shouldAllowCommaAutoSpaceForEditor(0xe1 /* TEXT | WEB_PASSWORD */, null)) {
            throw new AssertionError("shouldAllowCommaAutoSpaceForEditor failed editor type checks!");
        }

        if (!BramsTelex.shouldInsertSpaceAfterCommittedComma("Xin chào,", 9, 9)
                || !BramsTelex.shouldInsertSpaceAfterCommittedComma("ước,", 4, 4)
                || !BramsTelex.shouldInsertSpaceAfterCommittedComma("Hello,", 6, 6)
                || !BramsTelex.shouldInsertSpaceAfterCommittedComma("(Việt Nam),", 11, 11)
                || !BramsTelex.shouldInsertSpaceAfterCommittedComma("100%,", 5, 5)
                || BramsTelex.shouldInsertSpaceAfterCommittedComma("3,", 2, 2)
                || BramsTelex.shouldInsertSpaceAfterCommittedComma("100,", 4, 4)
                || BramsTelex.shouldInsertSpaceAfterCommittedComma(",", 1, 1)
                || BramsTelex.shouldInsertSpaceAfterCommittedComma(" ,", 2, 2)
                || BramsTelex.shouldInsertSpaceAfterCommittedComma("chào,,", 6, 6)
                || BramsTelex.shouldInsertSpaceAfterCommittedComma("Xin chào, bạn", 9, 9)
                || BramsTelex.shouldInsertSpaceAfterCommittedComma("https://example.com/a,", 22, 22)
                || BramsTelex.shouldInsertSpaceAfterCommittedComma("www.google.com,", 15, 15)
                || BramsTelex.shouldInsertSpaceAfterCommittedComma("user@gmail.com,", 15, 15)
                || BramsTelex.shouldInsertSpaceAfterCommittedComma("Xin chào.", 9, 9)) {
            throw new AssertionError("shouldInsertSpaceAfterCommittedComma failed edge-case matrix!");
        }

        // 26c. Spotlight search catalog must index "Dấu cách tự động sau dấu phẩy"
        java.util.List<GBramsSearch.SearchItem> cat111 = GBramsSearch.buildCatalog(null);
        java.util.List<GBramsSearch.SearchItem> commaHits = GBramsSearch.search(cat111, "dau cach tu dong sau dau phay");
        if (commaHits.isEmpty() || !"comma_auto_space".equals(commaHits.get(0).id) || !commaHits.get(0).isToggle()) {
            throw new AssertionError("Search catalog missing toggleable 'comma_auto_space' item!");
        }

        // 26d. Horizontal tab swipe state gating & target tab resolution
        if (!BramsSettingsActivity.canSwipeBetweenTabs(false, false, false)
                || BramsSettingsActivity.canSwipeBetweenTabs(true, false, false)
                || BramsSettingsActivity.canSwipeBetweenTabs(false, true, false)
                || BramsSettingsActivity.canSwipeBetweenTabs(false, false, true)) {
            throw new AssertionError("canSwipeBetweenTabs gating failed!");
        }
        // Drag left (dx < 0) -> next tab; drag right (dx > 0) -> prev tab; clamp at 0 and 3
        if (BramsSettingsActivity.resolveTabSwipeTarget(0, 4, -260f, -100f, 1080f, 3.0f) != 1
                || BramsSettingsActivity.resolveTabSwipeTarget(1, 4, -110f, -1900f, 1080f, 3.0f) != 2
                || BramsSettingsActivity.resolveTabSwipeTarget(2, 4, 260f, 200f, 1080f, 3.0f) != 1
                || BramsSettingsActivity.resolveTabSwipeTarget(0, 4, 300f, 2000f, 1080f, 3.0f) != 0
                || BramsSettingsActivity.resolveTabSwipeTarget(3, 4, -300f, -2000f, 1080f, 3.0f) != 3
                || BramsSettingsActivity.resolveTabSwipeTarget(1, 4, -40f, -200f, 1080f, 3.0f) != 1
                || BramsSettingsActivity.resolveTabSwipeTarget(1, 4, -120f, 1800f, 1080f, 3.0f) != 1) {
            throw new AssertionError("resolveTabSwipeTarget failed directional/threshold/clamp checks!");
        }

        // 26e. SVG Path cache & LauncherActivity zero-jank direct redirect smali check
        android.graphics.Path pA = AppleHigUi.obtainCachedSvgPath(AppleHigUi.ICON_KEYBOARD);
        android.graphics.Path pB = AppleHigUi.obtainCachedSvgPath(AppleHigUi.ICON_KEYBOARD);
        if (pA == null || pA != pB) {
            throw new AssertionError("AppleHigUi.obtainCachedSvgPath must cache and reuse parsed SVG Path instances!");
        }
        java.io.File launcherPatch = new java.io.File("smali_patches/c2/com/google/android/libraries/inputmethod/launcher/LauncherActivity.smali");
        if (!launcherPatch.isFile()) {
            throw new AssertionError("Missing LauncherActivity.smali cold-open fast-path patch!");
        }

        System.out.println("PASS TestCleanBrams v1.1.1: Footer Credit, Comma Auto-Space, Horizontal Tab Swipe & Cold-Open Fast Path verified!");
    }
}
