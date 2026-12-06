package com.liquidglass.kb;

import android.app.UiModeManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.content.res.Resources;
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
 * Provides safe access to package-private LiquidGlass helpers and clean master engine activation/deactivation
 * across Honor MagicOS (HnLiquidGlassMaterial) and Universal RenderEffect / Blur devices.
 */
public final class LiquidBridge {
    private static final int TAG_GLASS_STALE = 0x6c6b0031;
    private static final int TAG_ATTACH_AT = 0x62720310;
    private static volatile Handler sMainHandler;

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
     * Attaching while InputView is detached or its IME window is GONE/INVISIBLE causes ViewPropertyAnimator
     * to drop/skip the alpha -> 1f transition while wiping TAG_HOLD, leaving InputView invisible forever.
     */
    public static boolean shouldAttachNow(boolean isAttachedToWindow, int windowVisibility) {
        return isAttachedToWindow && windowVisibility == View.VISIBLE;
    }

    /**
     * Pure failsafe check: recovers InputView.alpha -> 1f if TAG_HOLD was already cleared (e.g. reveal ran
     * while window was hidden or animator duration scale == 0), if >480ms elapsed since attach, or if Liquid is off.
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

    /**
     * Returns true when v is mounted inside Gboard's in-window overlay (same DecorView / SurfaceControl / ViewRootImpl
     * as InputView), where mutating HonorGlass.window or ViewRootImpl BackgroundBlurDrawable per tap causes keyboard flicker.
     */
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

    /** Safe Honor popup window blur wrapper: never clobbers the main IME keyboard SurfaceControl with a popup bubble rect. */
    public static boolean popupWindow(
            View view, Context ctx, boolean dark, boolean panel, boolean picker, RectF shape, float radius) {
        if (isInMainImeWindow(view)) {
            return true;
        }
        return HonorGlass.window(view, ctx, dark, panel, picker, shape, radius);
    }

    /** Safe Honor popup windowOff wrapper: never disables window blur on the main IME SurfaceControl when a popup closes. */
    public static void popupWindowOff(View view) {
        if (isInMainImeWindow(view)) {
            return;
        }
        HonorGlass.windowOff(view);
    }

    /** Safe Universal popup blur wrapper: avoids per-keystroke BackgroundBlurDrawable churn on InputView's ViewRootImpl. */
    public static Drawable createPopupBlur(View key, int radius, float cornerRadius) {
        if (isInMainImeWindow(key)) {
            return null;
        }
        return GlassBody.createBlur(key, radius, cornerRadius);
    }

    /** Prevents per-keystroke View.setRenderEffect FBO layer promotion/demotion flicker on Universal HWUI. */
    public static boolean shouldUsePerKeyRenderEffect() {
        return false;
    }

    /** Ignores finger/press-highlight luminance spikes over sampleKey while actively typing once Tint is initialized. */
    public static boolean shouldIgnoreAdaptiveTintSample(boolean typingRecentlyOrDown, boolean alreadyInitialized) {
        return typingRecentlyOrDown && alreadyInitialized;
    }

    /** Immediately strips stock inner keycap backgrounds & cleans stray comma sub-labels on Emoji/Globe keys in Liquid mode. */
    public static void onLiquidSoftKeyBound(View skv) {
        if (skv == null) return;
        try {
            if (skv instanceof ViewGroup) {
                boolean hasPrimIcon = com.bramsgboard.mod.BramsPrefs.hasVisiblePrimaryIcon(skv);
                CharSequence cdCs = skv.getContentDescription();
                String cd = cdCs != null ? cdCs.toString().toLowerCase(java.util.Locale.ROOT) : "";
                String idName = com.bramsgboard.mod.BramsPrefs.resourceEntryNameLower(skv);
                String role = com.bramsgboard.mod.BramsPrefs.detectSpecialKeyRole(skv, idName, cd, "", hasPrimIcon);
                syncSecondarySubLabelOnSpecialKey((ViewGroup) skv, "emoji".equals(role) || "language".equals(role));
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
            if (c instanceof android.widget.TextView && c.getId() != com.bramsgboard.mod.BramsPrefs.ID_PRIMARY_LABEL) {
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

    /**
     * Releases OS-level UiModeManager.setApplicationNightMode(MODE_NIGHT_YES) and any in-place
     * Resources.updateConfiguration night mutation left behind by Liquid's DarkMode.force().
     */
    public static void releaseForceNight(Context ctx) {
        if (ctx == null) return;
        try {
            SharedPreferences sp = Prefs.get(ctx);
            if (sp != null && sp.getBoolean(Prefs.GLASS_ON, false)) {
                sp.edit().putBoolean(Prefs.GLASS_ON, false).apply();
            }
            // With glass_on=false, DarkMode.force(ctx) updates DarkMode.lastApp=0 and sets MODE_NIGHT_AUTO (0)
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

    /** Immediately stops all Liquid background sensors, pollers, animators & clipboard listeners when keyboard hides. */
    public static void onKeyboardWindowHidden(View liveInputView) {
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
