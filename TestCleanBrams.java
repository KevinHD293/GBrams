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

        // Sound engine standby release policy
        if (BramsSound.shouldReleaseStandbyPool(30_000L, 5_000L, false)) {
            if (BramsSound.shouldReleaseStandbyPool(30_000L, 25_000L, false)) {
                throw new AssertionError("Must not release SoundPool within 20s of sound playback!");
            }
            if (BramsSound.shouldReleaseStandbyPool(30_000L, 1_000L, true)) {
                throw new AssertionError("Must not release SoundPool while keyboard is active!");
            }
        } else {
            throw new AssertionError("Must release standby SoundPool after 20s idle when keyboard closed!");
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
        if (!"1.0.2".equals(AppleHigUi.GBRAMS_VERSION)) {
            throw new AssertionError("Expected GBRAMS_VERSION 1.0.2, got " + AppleHigUi.GBRAMS_VERSION);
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
        // 11d. Off-tree cached SoftKeyboardView / SoftKeyView Brams-mutation restoration epoch check
        if (!BramsThemes.needsSubtreeLiquidRestore(0, 2, false)
                || !BramsThemes.needsSubtreeLiquidRestore(2, 2, true)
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
    }
}
