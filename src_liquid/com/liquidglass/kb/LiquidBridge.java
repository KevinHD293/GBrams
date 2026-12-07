package com.liquidglass.kb;

import android.app.UiModeManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import java.lang.ref.WeakReference;
import java.util.ArrayList;

/**
 * Same-package bridge for verbatim com.liquidglass.kb (classes11.dex from LiquidGboard 18.6.3 v1.02).
 * Provides safe access to package-private LiquidGlass helpers, master engine activation/deactivation,
 * and translucent crystal-glass RGB LED & lighting rendering across Honor MagicOS & Universal devices.
 */
public final class LiquidBridge {
    private static final int TAG_GLASS_STALE = 0x6c6b0031;
    private static final int TAG_ATTACH_AT = 0x62720310;
    private static final int TAG_LIQUID_RGB_TICK = 0x62720311;
    private static final int TAG_CAP_INLINED = 1818951696;
    private static final int TAG_CAP_R_INLINED = 1818951704;
    private static final int TAG_KEYS_INLINED = 1818951699;

    private static volatile Handler sMainHandler;

    // Zero-allocation Liquid RGB & touch-lighting state
    private static final int MAX_PTRS = 16;
    private static final int DECAY_SLOTS = 12;
    private static final int RIPPLE_SLOTS = 6;
    private static final View[] sPtrKey = new View[MAX_PTRS];
    private static final View[] sDecayViews = new View[DECAY_SLOTS];
    private static final long[] sDecayStartMs = new long[DECAY_SLOTS];
    private static int sDecayHead;
    private static final float[] sRippleX = new float[RIPPLE_SLOTS];
    private static final float[] sRippleY = new float[RIPPLE_SLOTS];
    private static final long[] sRippleStartMs = new long[RIPPLE_SLOTS];
    private static int sRippleHead;
    private static volatile long sLastTouchMs;

    // Lazily allocated render Scratch (never initialized in <clinit> so JVM unit tests run stub-free)
    private static Paint sFillPaint;
    private static Paint sRimPaint;
    private static Paint sLipPaint;
    private static Rect sTmpViewRect;
    private static RectF sTmpCapRect;
    private static RectF sTmpInnerRect;
    private static ArrayList<View> sFallbackKeys;

    private LiquidBridge() {}

    private static Handler mainHandler() {
        Handler h = sMainHandler;
        if (h == null) {
            h = new Handler(Looper.getMainLooper());
            sMainHandler = h;
        }
        return h;
    }

    /**
     * Pure gate: Glass.attach sets InputView.alpha = 0f and schedules a 350ms reveal animation.
     */
    public static boolean shouldAttachNow(boolean isAttachedToWindow, int windowVisibility) {
        return isAttachedToWindow && windowVisibility == View.VISIBLE;
    }

    /**
     * Pure failsafe check: recovers InputView.alpha -> 1f if TAG_HOLD was already cleared,
     * if >480ms elapsed since attach, or if Liquid is off.
     */
    public static boolean shouldForceOpaqueInputView(
            boolean liquidActive, boolean glassOn, boolean hasHoldTag, float alpha, long elapsedSinceAttachMs) {
        if (alpha >= 0.99f) return false;
        if (!liquidActive || !glassOn) return true;
        return !hasHoldTag || elapsedSinceAttachMs >= 480L;
    }

    public static boolean hasInputViewAncestor(View v) {
        Object cur = v;
        while (cur instanceof View) {
            if (cur.getClass().getName().endsWith(".InputView")) {
                return true;
            }
            cur = ((View) cur).getParent();
        }
        return false;
    }

    public static void enforceOpaqueIfReady(View inputView, boolean liquidActive, boolean glassOn) {
        if (inputView == null) return;
        try {
            boolean hasHold = inputView.getTag(GlassWindow.TAG_HOLD) != null;
            Object atObj = inputView.getTag(TAG_ATTACH_AT);
            long elapsed = (atObj instanceof Long)
                    ? Math.max(0L, SystemClock.uptimeMillis() - ((Long) atObj).longValue())
                    : 1000L;
            if (shouldForceOpaqueInputView(liquidActive, glassOn, hasHold, inputView.getAlpha(), elapsed)) {
                inputView.setTag(GlassWindow.TAG_HOLD, null);
                try {
                    inputView.animate().cancel();
                } catch (Throwable ignore) {}
                inputView.setAlpha(1.0f);
                inputView.invalidate();
            }
        } catch (Throwable ignore) {}
    }

    public static void ensureAttachedAndRevealed(final View inputView, final boolean userGlassToggle) {
        if (inputView == null) return;
        try {
            if (!shouldAttachNow(inputView.isAttachedToWindow(), inputView.getWindowVisibility())) {
                return;
            }
            if (inputView.getTag(Glass.TAG_DONE) == null) {
                inputView.setTag(TAG_ATTACH_AT, Long.valueOf(SystemClock.uptimeMillis()));
                Glass.attach(inputView);
                mainHandler().postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            boolean on = Prefs.b(inputView.getContext(), Prefs.GLASS_ON);
                            enforceOpaqueIfReady(inputView, on, userGlassToggle);
                        } catch (Throwable ignore) {}
                    }
                }, 500L);
            } else {
                enforceOpaqueIfReady(inputView, true, userGlassToggle);
            }
        } catch (Throwable ignore) {}
    }

    public static void restyleSubtree(View inputView, View subtreeRoot) {
        if (subtreeRoot == null) return;
        try {
            clearStyledTree(subtreeRoot, 0);
            Context subCtx = subtreeRoot.getContext();
            com.bramsgboard.mod.BramsPrefs.applyKeyboardTypefaceInTree(
                    subtreeRoot,
                    com.bramsgboard.mod.BramsThemes.isSystemFont(subCtx),
                    0);
            com.bramsgboard.mod.BramsPrefs.syncSuggestionDividersInTree(
                    subtreeRoot,
                    com.bramsgboard.mod.GBramsToolsUi.isHideSuggestionDividersEnabled(subCtx),
                    false,
                    0);
            if (inputView != null) {
                com.bramsgboard.mod.BramsThemes.syncBlankKeysOnInputViewIfNeeded(inputView);
            }
            if (inputView != null
                    && inputView.getTag(Glass.TAG_DONE) != null
                    && shouldAttachNow(inputView.isAttachedToWindow(), inputView.getWindowVisibility())) {
                Object sig = inputView.getTag(Glass.TAG_SIG);
                if (sig instanceof Runnable) {
                    inputView.removeCallbacks((Runnable) sig);
                    inputView.post((Runnable) sig);
                } else {
                    Glass.contrastChanged(inputView);
                }
            }
        } catch (Throwable ignore) {}
    }

    /** Pure root-identity check: true when a popup view lives inside the main IME window's DecorView. */
    public static boolean isSameWindowRootObj(Object popupRoot, Object imeDecorRoot, Object bodyRoot) {
        if (popupRoot == null) return false;
        return popupRoot == imeDecorRoot || popupRoot == bodyRoot;
    }

    public static boolean isInMainImeWindow(View v) {
        if (v == null) return false;
        try {
            View popupRoot = v.getRootView();
            if (popupRoot == null) return false;
            Window win = GlassWindow.imeWindow != null ? GlassWindow.imeWindow.get() : null;
            View imeDecor = win != null ? win.getDecorView() : null;
            View bRoot = GlassBody.bodyRoot();
            View bodyDecor = bRoot != null ? bRoot.getRootView() : null;
            return isSameWindowRootObj(popupRoot, imeDecor, bodyDecor);
        } catch (Throwable ignore) {
            return false;
        }
    }

    public static boolean popupWindow(
            View view, Context ctx, boolean dark, boolean panel, boolean picker, RectF shape, float radius) {
        if (isInMainImeWindow(view)) {
            return true;
        }
        return HonorGlass.window(view, ctx, dark, panel, picker, shape, radius);
    }

    public static void popupWindowOff(View view) {
        if (isInMainImeWindow(view)) {
            return;
        }
        HonorGlass.windowOff(view);
    }

    public static Drawable createPopupBlur(View key, int radius, float cornerRadius) {
        if (isInMainImeWindow(key)) {
            return null;
        }
        return GlassBody.createBlur(key, radius, cornerRadius);
    }

    public static boolean shouldUsePerKeyRenderEffect() {
        return false;
    }

    public static boolean shouldIgnoreAdaptiveTintSample(boolean typingRecentlyOrDown, boolean alreadyInitialized) {
        return typingRecentlyOrDown && alreadyInitialized;
    }

    /** Immediately strips stock inner keycap backgrounds & cleans stray comma sub-labels on Emoji/Globe keys in Liquid mode. */
    public static void onLiquidSoftKeyBound(View skv) {
        if (skv == null) return;
        try {
            Context ctx = skv.getContext();
            com.bramsgboard.mod.BramsPrefs.applyKeyboardTypefaceInTree(
                    skv, com.bramsgboard.mod.BramsThemes.isSystemFont(ctx), 0);
            if (skv instanceof ViewGroup) {
                boolean hasPrimIcon = com.bramsgboard.mod.BramsPrefs.hasVisiblePrimaryIcon(skv);
                CharSequence cdCs = skv.getContentDescription();
                String cd = cdCs != null ? cdCs.toString().toLowerCase(java.util.Locale.ROOT) : "";
                String idName = com.bramsgboard.mod.BramsPrefs.resourceEntryNameLower(skv);
                String role = com.bramsgboard.mod.BramsPrefs.detectSpecialKeyRole(skv, idName, cd, "", hasPrimIcon);
                syncSecondarySubLabelOnSpecialKey((ViewGroup) skv, "emoji".equals(role) || "language".equals(role));
                if (com.bramsgboard.mod.BramsPrefs.inHeader(skv) || com.bramsgboard.mod.BramsPrefs.isCandidate(skv)) {
                    com.bramsgboard.mod.BramsPrefs.syncSuggestionDividersInTree(
                            skv,
                            com.bramsgboard.mod.GBramsToolsUi.isHideSuggestionDividersEnabled(skv.getContext()),
                            com.bramsgboard.mod.BramsPrefs.isCandidate(skv),
                            0);
                }
            }
            if (!Prefs.b(skv.getContext(), Prefs.GLASS_ON)) return;
            Drawable bg = skv.getBackground();
            if (isLiquidOwnedDrawable(bg)) {
                GlassStyle.keyRefreshed(skv);
            }
        } catch (Throwable ignore) {}
    }

    private static void syncSecondarySubLabelOnSpecialKey(ViewGroup vg, boolean suppressSubText) {
        for (int i = 0, n = vg.getChildCount(); i < n; i++) {
            View c = vg.getChildAt(i);
            if (c == null) continue;
            int id = c.getId();
            if (c instanceof android.widget.TextView
                    && id != com.bramsgboard.mod.BramsPrefs.ID_PRIMARY_LABEL
                    && id != com.bramsgboard.mod.BramsPrefs.ID_NUMBER_LABEL) {
                float want = suppressSubText ? 0f : 1f;
                if (c.getAlpha() != want) c.setAlpha(want);
            } else if (c instanceof ViewGroup) {
                syncSecondarySubLabelOnSpecialKey((ViewGroup) c, suppressSubText);
            }
        }
    }

    private static void clearStyledTree(View v, int depth) {
        if (v == null || depth > 14) return;
        Glass.styled.remove(v);
        GlassGeometry.resetHints(v);
        if (v instanceof android.widget.ImageView) {
            if (v.getTranslationX() != 0f) v.setTranslationX(0f);
            if (v.getTranslationY() != 0f) v.setTranslationY(0f);
            if (v.getScaleX() != 1f) v.setScaleX(1f);
            if (v.getScaleY() != 1f) v.setScaleY(1f);
        }
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0, n = vg.getChildCount(); i < n; i++) {
                clearStyledTree(vg.getChildAt(i), depth + 1);
            }
        }
    }

    public static boolean isHonorAvailable() {
        try {
            return HonorGlass.available();
        } catch (Throwable t) {
            return false;
        }
    }

    public static String describeSystemGlass(Context ctx) {
        try {
            return SystemGlass.describe(ctx);
        } catch (Throwable t) {
            return "";
        }
    }

    public static boolean applyHonorPanel(View view, float radius, boolean dark) {
        try {
            return HonorGlass.available()
                    && HonorGlass.apply(view, HonorGlass.Kind.PANEL, null, radius, dark, 0.0f, 0.0f, -1);
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean isDark(Context ctx) {
        try {
            return Glass.dark(ctx);
        } catch (Throwable t) {
            return (ctx.getResources().getConfiguration().uiMode & 48) == 32;
        }
    }

    public static boolean defBool(String key) {
        try {
            return Prefs.defBool(key);
        } catch (Throwable t) {
            return true;
        }
    }

    public static int defInt(String key) {
        try {
            return Prefs.defInt(key);
        } catch (Throwable t) {
            return 50;
        }
    }

    // =========================================================================
    // LIQUID GLASS RGB LED & LIGHTING ENGINE (13 MODES + BACKLIGHT + PRESS + REFLECTIONS)
    // =========================================================================

    public static boolean shouldRenderLiquidLighting(
            String rgbMode, int backlight, int paintedOpacity, boolean pressColorOn, boolean hasActivePressOrRipple) {
        if (rgbMode != null && !"off".equals(rgbMode)) {
            return true;
        }
        if (backlight != 50 || paintedOpacity != 90) {
            return true;
        }
        return pressColorOn && hasActivePressOrRipple;
    }

    public static boolean shouldScheduleNextLiquidRgbFrame(
            boolean windowVisible, String rgbMode, boolean hasActiveTouchDecay, boolean hasActiveRipples) {
        if (!windowVisible) {
            return false;
        }
        if (hasActiveTouchDecay || hasActiveRipples) {
            return true;
        }
        if (rgbMode == null
                || "off".equals(rgbMode)
                || "static".equals(rgbMode)
                || "reactive".equals(rgbMode)
                || "ripple".equals(rgbMode)) {
            return false;
        }
        return true;
    }

    private static int hsvColor(float h, float s, float v) {
        float hh = ((h % 360f) + 360f) % 360f;
        return Color.HSVToColor(new float[]{hh, s, v});
    }

    private static int withAlpha(int rgb, int alpha) {
        int a = alpha < 0 ? 0 : (alpha > 255 ? 255 : alpha);
        return (a << 24) | (rgb & 0x00FFFFFF);
    }

    /**
     * Pure crystal-glass RGB evaluator (never mixes opaque charcoal into color channels so translucent
     * Liquid lenses stay clear in both Light and Dark glass modes).
     */
    public static int computeLiquidKeyRgbColor(
            String mode, int rgbColor, int speed, int backlight,
            float cx, float cy, float bx, float by, float bw, float bh,
            float react, long nowMs) {
        float nx = bw > 1f ? Math.max(0f, Math.min(1f, (cx - bx) / bw)) : 0.5f;
        float ny = bh > 1f ? Math.max(0f, Math.min(1f, (cy - by) / bh)) : 0.5f;
        float spd = 0.35f + (Math.max(0, Math.min(100, speed)) / 100f) * 1.9f;
        float t = (nowMs % 600000L) / 1000f * spd;
        int baseCol = (rgbColor == 1)
                ? hsvColor((nx * 300f + ny * 60f), 0.88f, 1.0f)
                : (rgbColor | 0xFF000000);
        float bl = 0.25f + (Math.max(0, Math.min(100, backlight)) / 100f) * 0.75f;

        if ("static".equals(mode) || "breathing".equals(mode)
                || "reactive".equals(mode) || "ripple".equals(mode)
                || "starlight".equals(mode) || "rain".equals(mode) || "visor".equals(mode)) {
            return baseCol;
        } else if ("wave".equals(mode)) {
            return hsvColor((nx * 300f - t * 140f), 0.90f, Math.min(1f, 0.45f + 0.55f * bl));
        } else if ("waterfall".equals(mode)) {
            return hsvColor((ny * 260f - t * 150f), 0.90f, Math.min(1f, 0.45f + 0.55f * bl));
        } else if ("cycle".equals(mode)) {
            return hsvColor((t * 95f), 0.90f, Math.min(1f, 0.45f + 0.55f * bl));
        } else if ("spiral".equals(mode)) {
            double ang = Math.atan2(ny - 0.5, nx - 0.5);
            return hsvColor((float) (Math.toDegrees(ang) + t * 160f), 0.90f, Math.min(1f, 0.45f + 0.55f * bl));
        } else if ("fire".equals(mode)) {
            float flicker = (float) (0.55 + 0.45 * Math.sin(t * 5.2 + nx * 9.0));
            float heat = Math.min(1f, (ny * 0.75f + 0.25f) * flicker);
            return hsvColor(heat * 44f, 0.96f, Math.min(1f, (0.45f + heat * 0.55f) * bl));
        }
        return backlight >= 50 ? 0xFFEAF4FF : 0xFF10141C;
    }

    public static float computeLiquidKeyRgbIntensity(
            String mode, int speed, int backlight, float nx, float ny, float react, long nowMs) {
        float bl = Math.max(0, Math.min(100, backlight)) / 100f;
        if ("off".equals(mode) || mode == null) {
            return Math.abs(backlight - 50) / 50f;
        }
        if (bl <= 0.01f) return 0f;
        float spd = 0.35f + (Math.max(0, Math.min(100, speed)) / 100f) * 1.9f;
        float t = (nowMs % 600000L) / 1000f * spd;
        float factor = 1.0f;
        if ("breathing".equals(mode)) {
            factor = 0.16f + 0.84f * (float) (0.5 + 0.5 * Math.sin(t * 2.4));
        } else if ("reactive".equals(mode) || "ripple".equals(mode)) {
            factor = Math.max(0.08f, Math.min(1f, react));
        } else if ("starlight".equals(mode)) {
            int hash = ((int) (nx * 13f) * 73856093) ^ ((int) (ny * 7f) * 19349663);
            factor = 0.10f + 0.90f * (float) Math.max(0.0, Math.sin(t * 3.1 + (hash & 63)));
        } else if ("rain".equals(mode)) {
            float drop = ((ny - t * 0.85f + ((int) (nx * 10f)) * 0.37f) % 1.0f + 1.0f) % 1.0f;
            factor = drop < 0.38f ? (1f - drop / 0.38f) : 0.08f;
        } else if ("visor".equals(mode)) {
            float scan = (float) (0.5 + 0.45 * Math.sin(t * 2.8));
            factor = 0.08f + 0.92f * Math.max(0f, 1f - Math.abs(nx - scan) * 4.0f);
        }
        return (0.28f + 0.72f * bl) * factor;
    }

    public static void onLightingPrefsChanged(View liveInputView) {
        if (liveInputView != null) {
            sLastTouchMs = SystemClock.uptimeMillis();
            liveInputView.invalidate();
        }
    }

    public static void onLiquidTouchDown(View inputView, int pid, View key, float x, float y) {
        long now = SystemClock.uptimeMillis();
        sLastTouchMs = now;
        if (pid >= 0 && pid < MAX_PTRS) {
            sPtrKey[pid] = key;
        }
        if (key == null || !"space".equals(com.bramsgboard.mod.BramsPrefs.classifyKeyKind(key))) {
            sRippleX[sRippleHead] = x;
            sRippleY[sRippleHead] = y;
            sRippleStartMs[sRippleHead] = now;
            sRippleHead = (sRippleHead + 1) % RIPPLE_SLOTS;
        }
        if (inputView != null) {
            inputView.invalidate();
        }
    }

    public static void onLiquidTouchMove(View inputView, int pid, float x, float y) {
        if (pid < 0 || pid >= MAX_PTRS || inputView == null) return;
        View prev = sPtrKey[pid];
        View cur = com.bramsgboard.mod.BramsPrefs.findSoftKeyAt(inputView, x, y);
        if (cur != prev) {
            long now = SystemClock.uptimeMillis();
            sLastTouchMs = now;
            if (prev != null) {
                recordDecay(prev, now);
            }
            sPtrKey[pid] = cur;
            inputView.invalidate();
        }
    }

    public static void onLiquidTouchUp(View inputView, int pid) {
        if (pid >= 0 && pid < MAX_PTRS) {
            View prev = sPtrKey[pid];
            sPtrKey[pid] = null;
            if (prev != null) {
                long now = SystemClock.uptimeMillis();
                sLastTouchMs = now;
                recordDecay(prev, now);
                if (inputView != null) {
                    inputView.invalidate();
                }
            }
        }
    }

    public static void onLiquidTouchCancelAll(View inputView) {
        long now = SystemClock.uptimeMillis();
        boolean any = false;
        for (int i = 0; i < MAX_PTRS; i++) {
            if (sPtrKey[i] != null) {
                recordDecay(sPtrKey[i], now);
                sPtrKey[i] = null;
                any = true;
            }
        }
        if (any && inputView != null) {
            inputView.invalidate();
        }
    }

    private static void recordDecay(View key, long nowMs) {
        for (int i = 0; i < DECAY_SLOTS; i++) {
            if (sDecayViews[i] == key) {
                sDecayStartMs[i] = nowMs;
                return;
            }
        }
        sDecayViews[sDecayHead] = key;
        sDecayStartMs[sDecayHead] = nowMs;
        sDecayHead = (sDecayHead + 1) % DECAY_SLOTS;
    }

    private static void clearTransientTouchLighting(View inputView) {
        for (int i = 0; i < MAX_PTRS; i++) sPtrKey[i] = null;
        for (int i = 0; i < DECAY_SLOTS; i++) {
            sDecayViews[i] = null;
            sDecayStartMs[i] = 0L;
        }
        for (int i = 0; i < RIPPLE_SLOTS; i++) {
            sRippleStartMs[i] = 0L;
        }
        if (inputView != null) {
            Object tick = inputView.getTag(TAG_LIQUID_RGB_TICK);
            if (tick instanceof Runnable) {
                inputView.removeCallbacks((Runnable) tick);
            }
        }
    }

    private static boolean hasActivePressOrDecay(long nowMs) {
        for (int i = 0; i < MAX_PTRS; i++) {
            if (sPtrKey[i] != null) return true;
        }
        for (int i = 0; i < DECAY_SLOTS; i++) {
            if (sDecayViews[i] != null && (nowMs - sDecayStartMs[i]) < 420L) {
                return true;
            }
        }
        return false;
    }

    private static boolean hasActiveRipples(long nowMs) {
        for (int i = 0; i < RIPPLE_SLOTS; i++) {
            long t0 = sRippleStartMs[i];
            if (t0 > 0L && (nowMs - t0) >= 0L && (nowMs - t0) < 740L) {
                return true;
            }
        }
        return false;
    }

    private static float keyPressMix(View key, long nowMs) {
        for (int i = 0; i < MAX_PTRS; i++) {
            if (sPtrKey[i] == key) return 1.0f;
        }
        float best = 0f;
        for (int i = 0; i < DECAY_SLOTS; i++) {
            if (sDecayViews[i] == key) {
                long age = nowMs - sDecayStartMs[i];
                if (age >= 0L && age < 420L) {
                    float f = 1f - (age / 420f);
                    best = Math.max(best, f * f);
                } else {
                    sDecayViews[i] = null;
                }
            }
        }
        return best;
    }

    private static float evalRippleAt(float cx, float cy, float boardW, long nowMs) {
        float best = 0f;
        float maxRadius = Math.max(120f, boardW * 0.95f);
        float bandW = Math.max(48f, boardW * 0.24f);
        for (int i = 0; i < RIPPLE_SLOTS; i++) {
            long t0 = sRippleStartMs[i];
            if (t0 <= 0L) continue;
            long age = nowMs - t0;
            if (age < 0L || age >= 740L) continue;
            float prog = age / 740f;
            float dist = (float) Math.hypot(cx - sRippleX[i], cy - sRippleY[i]);
            float ring = 1f - (Math.abs(dist - prog * maxRadius) / bandW);
            if (ring > 0f) {
                best = Math.max(best, ring * (1f - prog * 0.85f));
            }
        }
        return best;
    }

    private static void ensureRenderScratch() {
        if (sFillPaint == null) {
            sFillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            sFillPaint.setStyle(Paint.Style.FILL);
            sRimPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            sRimPaint.setStyle(Paint.Style.STROKE);
            sLipPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            sLipPaint.setStyle(Paint.Style.STROKE);
            sTmpViewRect = new Rect();
            sTmpCapRect = new RectF();
            sTmpInnerRect = new RectF();
            sFallbackKeys = new ArrayList<View>(48);
        }
    }

    private static int resolveLiquidPressColor(Context ctx, boolean dark) {
        int[] pal = com.bramsgboard.mod.BramsThemes.resolveActivePalette(ctx);
        int fallbackAcc = (pal != null && pal.length > com.bramsgboard.mod.BramsThemes.C_KEY_ACCENT)
                ? (pal[com.bramsgboard.mod.BramsThemes.C_KEY_ACCENT] | 0xFF000000)
                : 0xFF3F7FFF;
        return com.bramsgboard.mod.BramsThemes.resolvePressColorForContext(ctx, fallbackAcc);
    }

    private static void collectBodySoftKeys(ViewGroup rootVg, ViewGroup vg, ArrayList<View> out, int depth) {
        if (vg == null || depth > 12) return;
        View activeBody = (vg.getId() == com.bramsgboard.mod.BramsThemes.ID_BODY_HOLDER && vg.getChildCount() > 1)
                ? com.bramsgboard.mod.BramsThemes.resolveActiveBodyKeyboardView(vg)
                : null;
        for (int i = 0, n = vg.getChildCount(); i < n; i++) {
            View c = vg.getChildAt(i);
            if (c == null || c.getVisibility() != View.VISIBLE || c.getWidth() <= 0 || c.getHeight() <= 0) {
                continue;
            }
            if (activeBody != null && !com.bramsgboard.mod.BramsThemes.shouldCollectFromBodyChildObj(c, activeBody)) {
                continue;
            }
            if (com.bramsgboard.mod.BramsPrefs.isSoftKeyView(c)) {
                if (!com.bramsgboard.mod.BramsPrefs.inHeader(c)
                        && !com.bramsgboard.mod.BramsPrefs.isCandidate(c)
                        && com.bramsgboard.mod.BramsPrefs.isVisibleWithinAncestors(c, rootVg)) {
                    out.add(c);
                }
            } else if (c instanceof ViewGroup) {
                collectBodySoftKeys(rootVg, (ViewGroup) c, out, depth + 1);
            }
        }
    }

    public static boolean canRunOverlayLightingForEngine(
            boolean isLiquid, boolean isGboardStock, boolean liquidGlassOn) {
        if (isGboardStock) return true;
        return isLiquid && liquidGlassOn;
    }

    @SuppressWarnings("unchecked")
    public static void renderLiquidLightingPost(final View inputView, Canvas canvas) {
        if (inputView == null || canvas == null || !(inputView instanceof ViewGroup)) return;
        if (!shouldAttachNow(inputView.isAttachedToWindow(), inputView.getWindowVisibility())) return;
        Context ctx = inputView.getContext();
        if (ctx == null) return;
        boolean isGboard = com.bramsgboard.mod.BramsThemes.isGboardEngine(ctx);
        boolean isLiquid = !isGboard && com.bramsgboard.mod.BramsThemes.isLiquidEngine(ctx);
        if (!canRunOverlayLightingForEngine(isLiquid, isGboard, Prefs.b(ctx, Prefs.GLASS_ON))) return;

        long now = SystemClock.uptimeMillis();
        String rgbMode = com.bramsgboard.mod.BramsEffects.getRgbMode(ctx);
        int backlight = com.bramsgboard.mod.BramsEffects.getBacklight(ctx);
        int paintedOpacity = com.bramsgboard.mod.BramsEffects.getPaintedOpacity(ctx);
        boolean pressColorOn = com.bramsgboard.mod.BramsEffects.isPressColorOn(ctx);
        boolean reflectionsOn = com.bramsgboard.mod.BramsEffects.isReflections(ctx);
        boolean activeDecay = hasActivePressOrDecay(now);
        boolean activeRipples = hasActiveRipples(now);

        if (!shouldRenderLiquidLighting(rgbMode, backlight, paintedOpacity, pressColorOn, activeDecay || activeRipples)) {
            return;
        }
        if (com.bramsgboard.mod.BramsThemes.isActiveBodyUtilityPanel(inputView)) {
            return;
        }
        if (inputView.willNotDraw()) {
            inputView.setWillNotDraw(false);
        }

        ensureRenderScratch();
        float dp = ctx.getResources().getDisplayMetrics().density;
        boolean dark = isGboard ? com.bramsgboard.mod.BramsThemes.isActiveBramsDark(ctx) : isDark(ctx);
        int rgbColor = com.bramsgboard.mod.BramsEffects.getRgbColor(ctx);
        int rgbSpeed = com.bramsgboard.mod.BramsEffects.getRgbSpeed(ctx);
        int reflPct = com.bramsgboard.mod.BramsEffects.getReflectionIntensity(ctx);
        int customPressCol = pressColorOn ? resolveLiquidPressColor(ctx, dark) : 0;

        ArrayList<View> keys = null;
        Object tagged = isLiquid ? inputView.getTag(TAG_KEYS_INLINED) : null;
        if (tagged instanceof ArrayList) {
            ArrayList<View> rawList = (ArrayList<View>) tagged;
            if (!rawList.isEmpty()) keys = rawList;
        }
        if (keys == null) {
            sFallbackKeys.clear();
            collectBodySoftKeys((ViewGroup) inputView, (ViewGroup) inputView, sFallbackKeys, 0);
            keys = sFallbackKeys;
        }
        int n = keys.size();
        if (n == 0) return;

        float boardW = Math.max(1f, inputView.getWidth());
        float boardH = Math.max(1f, inputView.getHeight());
        float bodyTop = boardH * 0.14f;
        float bodyH = Math.max(1f, boardH - bodyTop);

        sRimPaint.setStrokeWidth(Math.max(1f, 1.35f * dp));
        sLipPaint.setStrokeWidth(Math.max(1f, 2.2f * dp));

        // Track strongest active emitter (pressed key) for neighbor edge reflection
        float emitCx = -1f, emitCy = -1f, emitHalfW = 0f, emitHalfH = 0f;
        int emitCol = 0;
        float emitStrength = 0f;

        ViewGroup rootVg = (ViewGroup) inputView;
        for (int i = 0; i < n; i++) {
            Object obj = keys.get(i);
            if (!(obj instanceof View)) continue;
            View kv = (View) obj;
            if (kv.getVisibility() != View.VISIBLE || !kv.isAttachedToWindow()
                    || kv.getWidth() <= 0 || kv.getHeight() <= 0) {
                continue;
            }
            if (com.bramsgboard.mod.BramsPrefs.inHeader(kv) || com.bramsgboard.mod.BramsPrefs.isCandidate(kv)) {
                continue;
            }
            if (!com.bramsgboard.mod.BramsPrefs.computeClippedRectInAncestor(kv, rootVg, sTmpViewRect)) {
                continue;
            }

            Object capObj = isLiquid ? kv.getTag(TAG_CAP_INLINED) : null;
            if (capObj instanceof RectF) {
                RectF cr = (RectF) capObj;
                sTmpCapRect.set(
                        sTmpViewRect.left + cr.left,
                        sTmpViewRect.top + cr.top,
                        sTmpViewRect.left + cr.right,
                        sTmpViewRect.top + cr.bottom);
            } else {
                float insetX = 3.0f * dp;
                float insetY = 5.0f * dp;
                sTmpCapRect.set(
                        sTmpViewRect.left + insetX,
                        sTmpViewRect.top + insetY,
                        sTmpViewRect.right - insetX,
                        sTmpViewRect.bottom - insetY);
            }
            if (sTmpCapRect.width() <= 4f || sTmpCapRect.height() <= 4f) continue;

            // Follow Jelly scale & translation smoothly
            float sx = kv.getScaleX();
            float sy = kv.getScaleY();
            if (Math.abs(sx - 1f) > 0.005f || Math.abs(sy - 1f) > 0.005f) {
                float mcx = sTmpCapRect.centerX();
                float mcy = sTmpCapRect.centerY();
                float hw = sTmpCapRect.width() * 0.5f * sx;
                float hh = sTmpCapRect.height() * 0.5f * sy;
                sTmpCapRect.set(mcx - hw, mcy - hh, mcx + hw, mcy + hh);
            }

            Object radObj = isLiquid ? kv.getTag(TAG_CAP_R_INLINED) : null;
            float rad = (radObj instanceof Float)
                    ? ((Float) radObj).floatValue()
                    : (isGboard
                            ? Math.min(8.5f * dp, sTmpCapRect.height() * 0.45f)
                            : Math.min(10.5f * dp, sTmpCapRect.height() * 0.5f));

            float cx = sTmpCapRect.centerX();
            float cy = sTmpCapRect.centerY();
            float nx = Math.max(0f, Math.min(1f, cx / boardW));
            float ny = Math.max(0f, Math.min(1f, (cy - bodyTop) / bodyH));

            float pressMix = keyPressMix(kv, now);
            float react = pressMix;
            if ("ripple".equals(rgbMode)) {
                react = Math.max(react, evalRippleAt(cx, cy, boardW, now));
            }

            String kind = com.bramsgboard.mod.BramsPrefs.classifyKeyKind(kv);
            boolean isFunc = !"key".equals(kind) && !"space".equals(kind);

            int keyCol = computeLiquidKeyRgbColor(
                    rgbMode, rgbColor, rgbSpeed, backlight,
                    cx, cy, 0f, bodyTop, boardW, bodyH, react, now);
            float inten = computeLiquidKeyRgbIntensity(rgbMode, rgbSpeed, backlight, nx, ny, react, now);

            if (pressColorOn && pressMix > 0.02f) {
                keyCol = com.bramsgboard.mod.BramsEffects.lerpColor(pressMix * 0.88f, keyCol, customPressCol);
                inten = Math.max(inten, pressMix * 0.95f);
            }

            if (isFunc && paintedOpacity != 90) {
                float opScale = 0.25f + (paintedOpacity / 100f) * 0.95f;
                inten = Math.min(1.15f, inten * opScale);
            }

            if (inten > 0.02f) {
                boolean rgbOn = rgbMode != null && !"off".equals(rgbMode);
                int fillAlpha = rgbOn
                        ? Math.round((dark ? 54f : 44f) * inten + pressMix * 38f)
                        : Math.round((pressColorOn && pressMix > 0.02f) ? (pressMix * 68f) : (26f * inten));
                int rimAlpha = rgbOn
                        ? Math.round((dark ? 195f : 168f) * inten + pressMix * 48f)
                        : Math.round((pressColorOn && pressMix > 0.02f) ? (pressMix * 210f) : (95f * inten));

                if (fillAlpha > 2) {
                    sFillPaint.setColor(withAlpha(keyCol, fillAlpha));
                    canvas.drawRoundRect(sTmpCapRect, rad, rad, sFillPaint);
                }
                if (rimAlpha > 4) {
                    sTmpInnerRect.set(sTmpCapRect);
                    sTmpInnerRect.inset(0.65f * dp, 0.65f * dp);
                    float innerRad = Math.max(1f, rad - 0.65f * dp);
                    sRimPaint.setColor(withAlpha(keyCol, rimAlpha));
                    canvas.drawRoundRect(sTmpInnerRect, innerRad, innerRad, sRimPaint);
                }
            }

            if (reflectionsOn && pressMix > emitStrength && pressMix > 0.08f) {
                emitStrength = pressMix;
                emitCx = cx;
                emitCy = cy;
                emitHalfW = sTmpCapRect.width() * 0.5f;
                emitHalfH = sTmpCapRect.height() * 0.5f;
                emitCol = (pressColorOn ? customPressCol : keyCol) | 0xFF000000;
            }
        }

        // Cast directional edge reflection onto neighbor glass keycaps around the pressed key
        if (reflectionsOn && emitStrength > 0.08f && reflPct > 0) {
            float reflScale = (reflPct / 100f) * emitStrength;
            float reach = (emitHalfW + emitHalfH) + 38f * dp;
            for (int i = 0; i < n; i++) {
                Object obj = keys.get(i);
                if (!(obj instanceof View)) continue;
                View kv = (View) obj;
                if (kv.getVisibility() != View.VISIBLE || kv.getWidth() <= 0 || kv.getHeight() <= 0) continue;
                if (com.bramsgboard.mod.BramsPrefs.inHeader(kv) || com.bramsgboard.mod.BramsPrefs.isCandidate(kv)) continue;
                if (!com.bramsgboard.mod.BramsPrefs.computeClippedRectInAncestor(kv, rootVg, sTmpViewRect)) {
                    continue;
                }
                Object capObj = isLiquid ? kv.getTag(TAG_CAP_INLINED) : null;
                if (capObj instanceof RectF) {
                    RectF cr = (RectF) capObj;
                    sTmpCapRect.set(
                            sTmpViewRect.left + cr.left,
                            sTmpViewRect.top + cr.top,
                            sTmpViewRect.left + cr.right,
                            sTmpViewRect.top + cr.bottom);
                } else {
                    sTmpCapRect.set(
                            sTmpViewRect.left + 3f * dp,
                            sTmpViewRect.top + 5f * dp,
                            sTmpViewRect.right - 3f * dp,
                            sTmpViewRect.bottom - 5f * dp);
                }
                float dx = sTmpCapRect.centerX() - emitCx;
                float dy = sTmpCapRect.centerY() - emitCy;
                float dist = (float) Math.hypot(dx, dy);
                if (dist < 4f || dist > reach) continue;
                float falloff = 1f - (dist / reach);
                int rAlpha = Math.round(145f * reflScale * falloff * falloff);
                if (rAlpha <= 4) continue;
                Object radObj = isLiquid ? kv.getTag(TAG_CAP_R_INLINED) : null;
                float rad = (radObj instanceof Float)
                        ? ((Float) radObj).floatValue()
                        : (isGboard
                                ? Math.min(8.5f * dp, sTmpCapRect.height() * 0.45f)
                                : Math.min(10.5f * dp, sTmpCapRect.height() * 0.5f));
                sTmpInnerRect.set(sTmpCapRect);
                sTmpInnerRect.inset(dp, dp);
                sLipPaint.setColor(withAlpha(emitCol, rAlpha));
                canvas.drawRoundRect(sTmpInnerRect, Math.max(1f, rad - dp), Math.max(1f, rad - dp), sLipPaint);
            }
        }

        if (shouldScheduleNextLiquidRgbFrame(
                inputView.getWindowVisibility() == View.VISIBLE, rgbMode, activeDecay, activeRipples)) {
            Object tickObj = inputView.getTag(TAG_LIQUID_RGB_TICK);
            Runnable tick;
            if (tickObj instanceof Runnable) {
                tick = (Runnable) tickObj;
            } else {
                tick = new Runnable() {
                    @Override
                    public void run() {
                        if (inputView.isAttachedToWindow() && inputView.getWindowVisibility() == View.VISIBLE) {
                            inputView.invalidate();
                        }
                    }
                };
                inputView.setTag(TAG_LIQUID_RGB_TICK, tick);
            }
            inputView.removeCallbacks(tick);
            long idleMs = sLastTouchMs > 0L ? Math.max(0L, now - sLastTouchMs) : 10_000L;
            long delayMs = (activeDecay || activeRipples || idleMs < 8_000L)
                    ? 33L
                    : (idleMs < 20_000L ? 66L : 120L);
            inputView.postDelayed(tick, delayMs);
        }
    }

    /**
     * Synchronizes LiquidGboard's master Prefs.GLASS_ON flag with GBrams's active engine selector,
     * and cleans up or re-applies any live InputView roots safely with visibility awareness.
     */
    public static void syncMasterEngine(Context ctx, boolean liquidActive, boolean userGlassToggle, View liveInputView) {
        if (ctx == null) return;
        try {
            SharedPreferences sp = Prefs.get(ctx);
            boolean targetGlassOn = liquidActive && userGlassToggle;
            if (sp != null && sp.getBoolean(Prefs.GLASS_ON, true) != targetGlassOn) {
                sp.edit().putBoolean(Prefs.GLASS_ON, targetGlassOn).apply();
            }
            if (liquidActive) {
                HonorGlass.forceUniversal = Prefs.b(ctx, Prefs.UNIVERSAL);
                if (targetGlassOn) {
                    DarkMode.force(ctx);
                }
                if (liveInputView != null) {
                    Glass.styled.remove(liveInputView);
                    liveInputView.setTag(TAG_GLASS_STALE, Boolean.TRUE);
                    if (shouldAttachNow(liveInputView.isAttachedToWindow(), liveInputView.getWindowVisibility())) {
                        boolean wasAttached = liveInputView.getTag(Glass.TAG_DONE) != null;
                        ensureAttachedAndRevealed(liveInputView, userGlassToggle);
                        if (wasAttached) {
                            Glass.contrastChanged(liveInputView);
                        }
                    }
                }
            } else {
                clearTransientTouchLighting(liveInputView);
                releaseForceNight(ctx);
                try {
                    Tint.stop();
                } catch (Throwable ignore) {}
                if (liveInputView != null) {
                    detachRootFromLiquid(liveInputView);
                }
                for (int i = Glass.roots.size() - 1; i >= 0; i--) {
                    WeakReference<View> ref = Glass.roots.get(i);
                    View rv = ref != null ? ref.get() : null;
                    if (rv != null && rv != liveInputView) {
                        detachRootFromLiquid(rv);
                    }
                }
            }
        } catch (Throwable ignore) {}
    }

    private static void detachRootFromLiquid(View rv) {
        try {
            clearTransientTouchLighting(rv);
            Object sig = rv.getTag(Glass.TAG_SIG);
            if (sig instanceof Runnable) {
                rv.removeCallbacks((Runnable) sig);
            }
            GlassWindow.keyboardHidden(rv);
            GlassWindow.resetSurfaceBlur(rv.getRootView());
            GlassWindow.restorePaddingFill(rv);
            boolean honor = HonorGlass.available();
            Object keysTag = rv.getTag(Glass.TAG_KEYS);
            if (keysTag instanceof ArrayList) {
                ArrayList<?> list = (ArrayList<?>) keysTag;
                for (int i = 0, n = list.size(); i < n; i++) {
                    Object item = list.get(i);
                    if (item instanceof View) {
                        View kv = (View) item;
                        GlassGeometry.resetHints(kv);
                        if (honor) {
                            HonorGlass.clear(kv);
                        }
                    }
                }
            }
            if (honor) {
                HonorGlass.windowOff(rv);
                HonorGlass.clear(rv);
                View bh = GlassBody.bodyHost(rv);
                if (bh != null && bh != rv) {
                    HonorGlass.clear(bh);
                }
            }
            GlassLabels.recolor(rv);
            GlassLabels.paintUniversal(rv, 0);
            Glass.styled.remove(rv);
            enforceOpaqueIfReady(rv, false, false);
            if ((sig instanceof Runnable) && shouldAttachNow(rv.isAttachedToWindow(), rv.getWindowVisibility())) {
                ((Runnable) sig).run();
            }
        } catch (Throwable ignore) {}
    }

    public static void releaseForceNight(Context ctx) {
        if (ctx == null) return;
        try {
            SharedPreferences sp = Prefs.get(ctx);
            if (sp != null && sp.getBoolean(Prefs.GLASS_ON, false)) {
                sp.edit().putBoolean(Prefs.GLASS_ON, false).apply();
            }
            DarkMode.force(ctx);
            int realNightBits = queryRealSystemNightBits(ctx);
            if (realNightBits != 0) {
                restoreResourcesNightBits(ctx.getResources(), realNightBits);
                Context app = ctx.getApplicationContext();
                if (app != null && app.getResources() != ctx.getResources()) {
                    restoreResourcesNightBits(app.getResources(), realNightBits);
                }
            }
        } catch (Throwable ignore) {}
    }

    private static int queryRealSystemNightBits(Context ctx) {
        try {
            UiModeManager um = ctx.getSystemService(UiModeManager.class);
            if (um != null) {
                int nm = um.getNightMode();
                if (nm == UiModeManager.MODE_NIGHT_NO) return Configuration.UI_MODE_NIGHT_NO;
                if (nm == UiModeManager.MODE_NIGHT_YES) return Configuration.UI_MODE_NIGHT_YES;
            }
        } catch (Throwable ignore) {}
        try {
            int sysBits = Resources.getSystem().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
            if (sysBits == Configuration.UI_MODE_NIGHT_NO || sysBits == Configuration.UI_MODE_NIGHT_YES) {
                return sysBits;
            }
        } catch (Throwable ignore) {}
        return 0;
    }

    @SuppressWarnings("deprecation")
    private static void restoreResourcesNightBits(Resources res, int targetNightBits) {
        if (res == null || targetNightBits == 0) return;
        Configuration cur = res.getConfiguration();
        if (cur == null) return;
        if ((cur.uiMode & Configuration.UI_MODE_NIGHT_MASK) == targetNightBits) return;
        Configuration fixed = new Configuration(cur);
        fixed.uiMode = (fixed.uiMode & ~Configuration.UI_MODE_NIGHT_MASK) | targetNightBits;
        res.updateConfiguration(fixed, res.getDisplayMetrics());
    }

    /** Immediately stops all Liquid background sensors, pollers, animators & RGB timers when keyboard hides. */
    public static void onKeyboardWindowHidden(View liveInputView) {
        clearTransientTouchLighting(liveInputView);
        try {
            Tint.stop();
        } catch (Throwable ignore) {}
        try {
            Focus.off();
        } catch (Throwable ignore) {}
        try {
            NavDim.off(0L);
        } catch (Throwable ignore) {}
        try {
            Perf.releaseNow();
        } catch (Throwable ignore) {}
        if (liveInputView != null) {
            try {
                Goo.cancel(liveInputView);
            } catch (Throwable ignore) {}
            try {
                Chips.detach(liveInputView);
            } catch (Throwable ignore) {}
            try {
                AiGlow.update(liveInputView, null, false);
            } catch (Throwable ignore) {}
            try {
                GlassWindow.keyboardHidden(liveInputView);
            } catch (Throwable ignore) {}
        }
    }

    public static boolean isLiquidOwnedDrawable(Object d) {
        if (d == null) return false;
        String n = d.getClass().getName();
        return n.startsWith("com.liquidglass.kb.");
    }
}
