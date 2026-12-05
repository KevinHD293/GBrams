package com.bramsgboard.mod;

import android.content.Context;
import android.content.SharedPreferences;
import android.inputmethodservice.InputMethodService;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import dev.jason.gboardpatches.extension.spacebargesture.GboardSpacebarGestureSettings;
import dev.jason.gboardpatches.extension.spacebargesture.GboardSpacebarGestureState;
import dev.jason.gboardpatches.extension.spacebargesture.GboardSpacebarLanguageNavigator;
import dev.jason.gboardpatches.extension.spacebargesture.GboardSpacebarSwipeDirectionResolver;
import java.lang.ref.WeakReference;

/**
 * Unified Brams 1.5.20 + GboardPatches spacebar gesture controller:
 * - Language-swipe mode (DEFAULT, "language"):
 *     * Quick horizontal swipe (< 350ms, |dx| >= 16dp, |dx| >= 1.25*|dy|): switches active language
 *       immediately via GboardSpacebarLanguageNavigator; falls back seamlessly to Brams's 1D cursor
 *       ruler if only a single language is enabled.
 *     * Hold 350ms without swiping: enters Brams's full-keyboard 2D trackpad (depresses 3D keycaps
 *       to 85% travel with 2.6dp dots, steps 11dp X / 26dp Y with BiDi awareness).
 * - Cursor-ruler mode ("cursor"):
 *     * Quick horizontal swipe (> 14dp): Brams 1D scrolling ruler cursor + 350ms 2D hold-trackpad.
 * - Off ("off"): passes all spacebar touches straight through.
 */
public final class BramsSpacebarController {
    public static final String PREF_SPACE_CURSOR = "brams_space_cursor_on";
    public static final String PREF_SPACE_SWIPE_MODE = "brams_space_swipe_mode";

    public static final String SWIPE_MODE_LANGUAGE = "language";
    public static final String SWIPE_MODE_CURSOR = "cursor";
    public static final String SWIPE_MODE_OFF = "off";

    public static final String[] SWIPE_MODE_IDS = {
        SWIPE_MODE_LANGUAGE, SWIPE_MODE_CURSOR, SWIPE_MODE_OFF
    };
    public static final String[] SWIPE_MODE_LABELS_VI = {
        "Đổi ngôn ngữ", "Trượt con trỏ", "Tắt"
    };

    public static final long HOLD_TIMEOUT_MS = 350L;
    public static final float QUICK_SWIPE_SLOP_DP = 14.0f;
    public static final float LANGUAGE_SWIPE_SLOP_DP = 16.0f;
    public static final float LANGUAGE_DOMINANCE_RATIO = 1.25f;
    public static final float VERTICAL_ESCAPE_SLOP_DP = 20.0f;
    public static final float STEP_X_DP = 11.0f;
    public static final float STEP_Y_DP = 26.0f;

    public static final class MoveOutcome {
        public static final MoveOutcome NONE = new MoveOutcome(false, false, false, false, 0, 0, 0);
        public final boolean consumeEvent;
        public final boolean enteredQuickSwipe;
        public final boolean cancelDownstreamOnce;
        public final boolean cancelledPendingHold;
        public final int stepsX;
        public final int stepsY;
        public final int languageStep;

        public MoveOutcome(
                boolean consumeEvent,
                boolean enteredQuickSwipe,
                boolean cancelDownstreamOnce,
                boolean cancelledPendingHold,
                int stepsX,
                int stepsY) {
            this(consumeEvent, enteredQuickSwipe, cancelDownstreamOnce, cancelledPendingHold, stepsX, stepsY, 0);
        }

        public MoveOutcome(
                boolean consumeEvent,
                boolean enteredQuickSwipe,
                boolean cancelDownstreamOnce,
                boolean cancelledPendingHold,
                int stepsX,
                int stepsY,
                int languageStep) {
            this.consumeEvent = consumeEvent;
            this.enteredQuickSwipe = enteredQuickSwipe;
            this.cancelDownstreamOnce = cancelDownstreamOnce;
            this.cancelledPendingHold = cancelledPendingHold;
            this.stepsX = stepsX;
            this.stepsY = stepsY;
            this.languageStep = languageStep;
        }
    }

    public static final class ReleaseOutcome {
        public static final ReleaseOutcome NONE = new ReleaseOutcome(false, false, false, false);
        public final boolean consumeEvent;
        public final boolean wasQuickSwipe;
        public final boolean wasHoldTrackpad;
        public final boolean wasLanguageSwipe;

        public ReleaseOutcome(boolean consumeEvent, boolean wasQuickSwipe, boolean wasHoldTrackpad) {
            this(consumeEvent, wasQuickSwipe, wasHoldTrackpad, false);
        }

        public ReleaseOutcome(
                boolean consumeEvent,
                boolean wasQuickSwipe,
                boolean wasHoldTrackpad,
                boolean wasLanguageSwipe) {
            this.consumeEvent = consumeEvent;
            this.wasQuickSwipe = wasQuickSwipe;
            this.wasHoldTrackpad = wasHoldTrackpad;
            this.wasLanguageSwipe = wasLanguageSwipe;
        }
    }

    /** Pure, deterministic Brams spacebar gesture state machine. */
    public static final class GestureEngine {
        private int activePid = -1;
        private float downX;
        private float downY;
        private float anchorX;
        private float anchorY;
        private float dp = 3.0f;
        private String swipeMode = SWIPE_MODE_LANGUAGE;
        private boolean pendingHold;
        private boolean quickSwipe;
        private boolean languageSwipe;
        private boolean holdTrackpad;

        public void onSpaceDown(int pointerId, float x, float y, float density) {
            onSpaceDown(pointerId, x, y, density, SWIPE_MODE_LANGUAGE);
        }

        public void onSpaceDown(int pointerId, float x, float y, float density, String mode) {
            this.activePid = pointerId;
            this.downX = x;
            this.downY = y;
            this.anchorX = x;
            this.anchorY = y;
            this.dp = density > 0.25f ? density : 3.0f;
            this.swipeMode = normalizeSwipeMode(mode);
            this.pendingHold = !SWIPE_MODE_OFF.equals(this.swipeMode);
            this.quickSwipe = false;
            this.languageSwipe = false;
            this.holdTrackpad = false;
        }

        public boolean onOtherKeyPointerDown() {
            if (activePid != -1 && pendingHold && !quickSwipe && !languageSwipe && !holdTrackpad) {
                pendingHold = false;
                return true;
            }
            return false;
        }

        public boolean onHoldTimeout() {
            if (activePid == -1 || !pendingHold || quickSwipe || languageSwipe || holdTrackpad) {
                return false;
            }
            pendingHold = false;
            holdTrackpad = true;
            anchorX = downX;
            anchorY = downY;
            return true;
        }

        public void downgradeLanguageSwipeToCursor(float currentX) {
            if (activePid != -1 && languageSwipe) {
                languageSwipe = false;
                quickSwipe = true;
                anchorX = currentX;
            }
        }

        public MoveOutcome onPointerMove(int pointerId, float x, float y) {
            if (activePid == -1 || pointerId != activePid || SWIPE_MODE_OFF.equals(swipeMode)) {
                return MoveOutcome.NONE;
            }
            if (holdTrackpad) {
                float stepX = STEP_X_DP * dp;
                float stepY = STEP_Y_DP * dp;
                int dxSteps = (int) ((x - anchorX) / stepX);
                if (dxSteps != 0) {
                    anchorX += dxSteps * stepX;
                }
                int dySteps = (int) ((y - anchorY) / stepY);
                if (dySteps != 0) {
                    anchorY += dySteps * stepY;
                }
                return new MoveOutcome(true, false, false, false, dxSteps, dySteps, 0);
            }
            if (languageSwipe) {
                return new MoveOutcome(true, false, false, false, 0, 0, 0);
            }

            if (!quickSwipe && SWIPE_MODE_LANGUAGE.equals(swipeMode)) {
                float dx = x - downX;
                float absDx = Math.abs(dx);
                float absDy = Math.abs(y - downY);
                if (absDx >= LANGUAGE_SWIPE_SLOP_DP * dp && absDx >= LANGUAGE_DOMINANCE_RATIO * absDy) {
                    languageSwipe = true;
                    pendingHold = false;
                    anchorX = x;
                    return new MoveOutcome(true, false, true, true, 0, 0, dx > 0f ? 1 : -1);
                }
                if (pendingHold && absDy > VERTICAL_ESCAPE_SLOP_DP * dp) {
                    pendingHold = false;
                    return new MoveOutcome(false, false, false, true, 0, 0, 0);
                }
                return MoveOutcome.NONE;
            }

            float slopPx = QUICK_SWIPE_SLOP_DP * dp;
            if (!quickSwipe) {
                if (Math.abs(x - downX) > slopPx) {
                    quickSwipe = true;
                    pendingHold = false;
                    anchorX = x;
                    return new MoveOutcome(true, true, true, true, 0, 0, 0);
                }
                if (pendingHold && Math.abs(y - downY) > VERTICAL_ESCAPE_SLOP_DP * dp) {
                    pendingHold = false;
                    return new MoveOutcome(false, false, false, true, 0, 0, 0);
                }
                return MoveOutcome.NONE;
            }

            float stepX = STEP_X_DP * dp;
            int dxSteps = (int) ((x - anchorX) / stepX);
            if (dxSteps != 0) {
                anchorX += dxSteps * stepX;
            }
            return new MoveOutcome(true, false, false, false, dxSteps, 0, 0);
        }

        public ReleaseOutcome onPointerUp(int pointerId) {
            if (activePid == -1 || pointerId != activePid) {
                return ReleaseOutcome.NONE;
            }
            boolean qs = quickSwipe;
            boolean ht = holdTrackpad;
            boolean ls = languageSwipe;
            reset();
            return new ReleaseOutcome(qs || ht || ls, qs, ht, ls);
        }

        public int getActivePointerId() {
            return activePid;
        }

        public boolean isQuickSwipeActive() {
            return quickSwipe;
        }

        public boolean isLanguageSwipeActive() {
            return languageSwipe;
        }

        public boolean isHoldTrackpadActive() {
            return holdTrackpad;
        }

        public boolean isIntercepting() {
            return activePid != -1 && (quickSwipe || languageSwipe || holdTrackpad);
        }

        public void reset() {
            activePid = -1;
            pendingHold = false;
            quickSwipe = false;
            languageSwipe = false;
            holdTrackpad = false;
        }
    }

    private static final GestureEngine ENGINE = new GestureEngine();
    private static final GboardSpacebarSwipeDirectionResolver DIRECTION_RESOLVER =
            new GboardSpacebarSwipeDirectionResolver();
    private static volatile Handler sMainHandler;
    private static WeakReference<View> sDownInputViewRef;
    private static boolean sDispatchingDownstreamCancel = false;

    private static final Runnable HOLD_RUNNABLE = new Runnable() {
        @Override
        public void run() {
            if (!ENGINE.onHoldTimeout()) {
                return;
            }
            View iv = sDownInputViewRef != null ? sDownInputViewRef.get() : null;
            int pid = ENGINE.getActivePointerId();
            BramsThemes.setLockedSpaceGesturePointer(pid);
            if (iv != null) {
                dispatchDownstreamCancel(iv);
            }
            BramsHook.finishComposingForSpacebar();
            Context ctx = iv != null ? iv.getContext() : null;
            if (ctx != null) {
                playHoldActivationHaptic(ctx);
                if (!BramsThemes.isLiquidEngine(ctx)) {
                    BramsThemes.setSpaceTrackpadActive(iv, true);
                }
            }
        }
    };

    private static final Runnable POST_LANG_SWITCH_SYNC = new Runnable() {
        @Override
        public void run() {
            BramsThemes.onAppearancePrefsChanged();
        }
    };

    private BramsSpacebarController() {}

    public static String normalizeSwipeMode(String raw) {
        if (SWIPE_MODE_CURSOR.equals(raw)) return SWIPE_MODE_CURSOR;
        if (SWIPE_MODE_OFF.equals(raw)) return SWIPE_MODE_OFF;
        return SWIPE_MODE_LANGUAGE;
    }

    public static int swipeModeIndex(String mode) {
        String norm = normalizeSwipeMode(mode);
        if (SWIPE_MODE_CURSOR.equals(norm)) return 1;
        if (SWIPE_MODE_OFF.equals(norm)) return 2;
        return 0;
    }

    public static String getSwipeMode(Context ctx) {
        if (ctx == null) return SWIPE_MODE_LANGUAGE;
        SharedPreferences sp = BramsPrefs.get(ctx);
        if (sp == null) return SWIPE_MODE_LANGUAGE;
        String stored = sp.getString(PREF_SPACE_SWIPE_MODE, null);
        if (stored != null && !stored.isEmpty()) {
            return normalizeSwipeMode(stored);
        }
        if (!sp.getBoolean(PREF_SPACE_CURSOR, true)) {
            return SWIPE_MODE_OFF;
        }
        try {
            if (!GboardSpacebarGestureSettings.isSpacebarLanguageSwipeEnabled(ctx)) {
                return SWIPE_MODE_CURSOR;
            }
        } catch (Throwable ignore) {}
        return SWIPE_MODE_LANGUAGE;
    }

    public static void setSwipeMode(Context ctx, String mode) {
        if (ctx == null) return;
        String norm = normalizeSwipeMode(mode);
        boolean enabled = !SWIPE_MODE_OFF.equals(norm);
        SharedPreferences sp = BramsPrefs.get(ctx);
        if (sp != null) {
            sp.edit()
                    .putString(PREF_SPACE_SWIPE_MODE, norm)
                    .putBoolean(PREF_SPACE_CURSOR, enabled)
                    .apply();
        }
        try {
            GboardSpacebarGestureSettings.writeSpacebarLanguageSwipeEnabled(
                    ctx, SWIPE_MODE_LANGUAGE.equals(norm));
            GboardSpacebarGestureSettings.invalidateCache();
        } catch (Throwable ignore) {}
        GBramsEnginePrefs.putBool(ctx, GBramsEnginePrefs.KEY_SCRUB_MOVE, false);
    }

    public static boolean isEnabled(Context ctx) {
        return !SWIPE_MODE_OFF.equals(getSwipeMode(ctx));
    }

    public static void setEnabled(Context ctx, boolean enabled) {
        setSwipeMode(ctx, enabled ? SWIPE_MODE_LANGUAGE : SWIPE_MODE_OFF);
    }

    public static boolean isDispatchingDownstreamCancel() {
        return sDispatchingDownstreamCancel;
    }

    private static Handler mainHandler() {
        Handler h = sMainHandler;
        if (h == null) {
            h = new Handler(Looper.getMainLooper());
            sMainHandler = h;
        }
        return h;
    }

    private static void cancelHoldTimer() {
        Handler h = sMainHandler;
        if (h != null) {
            h.removeCallbacks(HOLD_RUNNABLE);
        }
    }

    private static void dispatchDownstreamCancel(View inputView) {
        if (inputView == null || sDispatchingDownstreamCancel) return;
        long now = SystemClock.uptimeMillis();
        MotionEvent cancelEv = MotionEvent.obtain(now, now, MotionEvent.ACTION_CANCEL, 0f, 0f, 0);
        try {
            sDispatchingDownstreamCancel = true;
            inputView.dispatchTouchEvent(cancelEv);
        } catch (Throwable ignore) {
        } finally {
            sDispatchingDownstreamCancel = false;
            cancelEv.recycle();
        }
    }

    public static void onSpacePointerDown(View inputView, int pointerId, float x, float y) {
        if (inputView == null) return;
        Context ctx = inputView.getContext();
        String mode = getSwipeMode(ctx);
        if (SWIPE_MODE_OFF.equals(mode)) return;
        cancelHoldTimer();
        float dp = ctx != null && ctx.getResources() != null
                ? ctx.getResources().getDisplayMetrics().density
                : 3.0f;
        sDownInputViewRef = new WeakReference<View>(inputView);
        ENGINE.onSpaceDown(pointerId, x, y, dp, mode);
        mainHandler().postDelayed(HOLD_RUNNABLE, HOLD_TIMEOUT_MS);
    }

    public static void onNonSpacePointerDown() {
        if (ENGINE.onOtherKeyPointerDown()) {
            cancelHoldTimer();
        }
    }

    public static boolean onTouchMove(View inputView, MotionEvent ev, boolean liquid) {
        int activePid = ENGINE.getActivePointerId();
        if (activePid == -1 || ev == null) {
            return false;
        }
        int pIdx = ev.findPointerIndex(activePid);
        if (pIdx < 0) {
            return ENGINE.isIntercepting();
        }
        float x = ev.getX(pIdx);
        float y = ev.getY(pIdx);
        MoveOutcome out = ENGINE.onPointerMove(activePid, x, y);
        if (out.cancelledPendingHold) {
            cancelHoldTimer();
        }
        Context ctx = inputView != null ? inputView.getContext() : null;

        if (out.languageStep != 0) {
            BramsThemes.setLockedSpaceGesturePointer(activePid);
            if (out.cancelDownstreamOnce && inputView != null) {
                dispatchDownstreamCancel(inputView);
            }
            boolean switched = ctx != null && switchLanguageBySwipe(ctx, out.languageStep);
            if (switched) {
                playHoldActivationHaptic(ctx);
                BramsThemes.onAppearancePrefsChanged();
                mainHandler().removeCallbacks(POST_LANG_SWITCH_SYNC);
                mainHandler().postDelayed(POST_LANG_SWITCH_SYNC, 65L);
            } else {
                // Single active language -> seamlessly downgrade into Brams 1D scrolling ruler cursor!
                ENGINE.downgradeLanguageSwipeToCursor(x);
                if (!liquid) {
                    BramsThemes.setSpaceRulerState(inputView, true, x);
                }
            }
            return true;
        }

        if (out.enteredQuickSwipe) {
            BramsThemes.setLockedSpaceGesturePointer(activePid);
            if (out.cancelDownstreamOnce && inputView != null) {
                dispatchDownstreamCancel(inputView);
            }
            if (!liquid) {
                BramsThemes.setSpaceRulerState(inputView, true, x);
            }
        } else if (ENGINE.isQuickSwipeActive() && !liquid) {
            BramsThemes.updateSpaceRulerFingerX(inputView, x);
        }

        if (out.stepsX != 0 && ctx != null) {
            moveCursorHorizontal(ctx, out.stepsX);
        }
        if (out.stepsY != 0 && ctx != null) {
            moveCursorVertical(ctx, out.stepsY);
        }
        return out.consumeEvent;
    }

    public static boolean onPointerUp(View inputView, int pointerId, float x, boolean liquid) {
        if (pointerId != ENGINE.getActivePointerId()) {
            return false;
        }
        cancelHoldTimer();
        BramsThemes.setLockedSpaceGesturePointer(-1);
        ReleaseOutcome rel = ENGINE.onPointerUp(pointerId);
        if (!liquid) {
            if (rel.wasHoldTrackpad) {
                BramsThemes.setSpaceTrackpadActive(inputView, false);
            } else if (rel.wasQuickSwipe) {
                BramsThemes.setSpaceRulerState(inputView, false, x);
            }
        }
        return rel.consumeEvent;
    }

    public static void cancelAll(View inputView) {
        cancelHoldTimer();
        boolean wasHold = ENGINE.isHoldTrackpadActive();
        boolean wasSwipe = ENGINE.isQuickSwipeActive();
        ENGINE.reset();
        BramsThemes.setLockedSpaceGesturePointer(-1);
        if (wasHold) {
            BramsThemes.setSpaceTrackpadActive(inputView, false);
        }
        if (wasSwipe) {
            BramsThemes.setSpaceRulerState(inputView, false, 0f);
        }
    }

    private static boolean switchLanguageBySwipe(Context ctx, int rawDirection) {
        InputMethodService ims = BramsHook.resolveIms(ctx);
        if (ims == null || rawDirection == 0) return false;
        BramsHook.finishComposingForSpacebar();
        try {
            InputConnection ic = ims.getCurrentInputConnection();
            if (ic != null) ic.finishComposingText();
        } catch (Throwable ignore) {}

        try {
            String navMode = GboardSpacebarGestureSettings.getSpacebarLanguageSwipeMode(ctx);
            if (navMode == null || navMode.isEmpty()) navMode = "samsung";
            EditorInfo ei = null;
            try {
                ei = ims.getCurrentInputEditorInfo();
            } catch (Throwable ignore) {}
            String editorSig = ei != null
                    ? ((ei.packageName != null ? ei.packageName : "") + ":" + ei.fieldId + ":" + ei.inputType)
                    : "";
            GboardSpacebarGestureState.LanguageDirection dir = rawDirection > 0
                    ? GboardSpacebarGestureState.LanguageDirection.NEXT
                    : GboardSpacebarGestureState.LanguageDirection.PREVIOUS;
            int step = DIRECTION_RESOLVER.resolveStep(navMode, dir, SystemClock.elapsedRealtime(), editorSig);
            if (step == 0) step = rawDirection > 0 ? 1 : -1;
            return GboardSpacebarLanguageNavigator.switchByStep(ims, step, "gboard".equals(navMode));
        } catch (Throwable ignore) {
            return false;
        }
    }

    // =========================================================================
    // EXACT BRAMS CURSOR MOVEMENT, BIDI DETECTION & HAPTICS
    // =========================================================================

    public static boolean isRtlContext(CharSequence before, CharSequence after) {
        if (before != null) {
            for (int i = before.length() - 1; i >= 0; i--) {
                byte dir = Character.getDirectionality(before.charAt(i));
                if (dir == Character.DIRECTIONALITY_LEFT_TO_RIGHT) return false;
                if (dir == Character.DIRECTIONALITY_RIGHT_TO_LEFT
                        || dir == Character.DIRECTIONALITY_RIGHT_TO_LEFT_ARABIC) {
                    return true;
                }
            }
        }
        if (after != null) {
            for (int i = 0, n = after.length(); i < n; i++) {
                byte dir = Character.getDirectionality(after.charAt(i));
                if (dir == Character.DIRECTIONALITY_LEFT_TO_RIGHT) return false;
                if (dir == Character.DIRECTIONALITY_RIGHT_TO_LEFT
                        || dir == Character.DIRECTIONALITY_RIGHT_TO_LEFT_ARABIC) {
                    return true;
                }
            }
        }
        return false;
    }

    private static void moveCursorHorizontal(Context ctx, int steps) {
        if (steps == 0) return;
        playStepTickHaptic(ctx);
        BramsHook.finishComposingForSpacebar();

        InputMethodService ims = BramsHook.resolveIms(ctx);
        if (ims == null) return;
        InputConnection ic = null;
        try {
            ic = ims.getCurrentInputConnection();
            if (ic != null) ic.finishComposingText();
        } catch (Throwable ignore) {}

        CharSequence before24 = null;
        CharSequence after24 = null;
        if (ic != null) {
            try {
                before24 = ic.getTextBeforeCursor(24, 0);
                after24 = ic.getTextAfterCursor(24, 0);
            } catch (Throwable ignore) {}
        }
        boolean rtl = isRtlContext(before24, after24);
        int keyCode = (steps < 0) ? KeyEvent.KEYCODE_DPAD_LEFT : KeyEvent.KEYCODE_DPAD_RIGHT;
        boolean towardLogicalStart = (steps < 0) != rtl;
        int count = Math.min(32, Math.abs(steps));

        for (int i = 0; i < count; i++) {
            if (ic != null) {
                try {
                    CharSequence probe = towardLogicalStart
                            ? ic.getTextBeforeCursor(1, 0)
                            : ic.getTextAfterCursor(1, 0);
                    if (probe != null && probe.length() == 0) {
                        break;
                    }
                } catch (Throwable ignore) {}
            }
            try {
                ims.sendDownUpKeyEvents(keyCode);
            } catch (Throwable ignore) {
                break;
            }
        }
    }

    private static void moveCursorVertical(Context ctx, int dySteps) {
        if (dySteps == 0) return;
        BramsHook.finishComposingForSpacebar();

        InputMethodService ims = BramsHook.resolveIms(ctx);
        if (ims == null) return;
        InputConnection ic = null;
        try {
            ic = ims.getCurrentInputConnection();
            if (ic != null) ic.finishComposingText();
        } catch (Throwable ignore) {}

        int keyCode = (dySteps < 0) ? KeyEvent.KEYCODE_DPAD_UP : KeyEvent.KEYCODE_DPAD_DOWN;
        int count = Math.min(16, Math.abs(dySteps));
        for (int i = 0; i < count; i++) {
            if (ic != null) {
                try {
                    CharSequence probe = (dySteps < 0)
                            ? ic.getTextBeforeCursor(1, 0)
                            : ic.getTextAfterCursor(1, 0);
                    if (probe != null && probe.length() == 0) {
                        break;
                    }
                } catch (Throwable ignore) {}
            }
            try {
                ims.sendDownUpKeyEvents(keyCode);
            } catch (Throwable ignore) {
                break;
            }
        }
    }

    private static int effectiveStrength(Context ctx) {
        if (!GBramsEnginePrefs.getBool(ctx, GBramsEnginePrefs.KEY_VIBRATE_ON, true)) {
            return 0;
        }
        int raw = GBramsEnginePrefs.getVibrationDurationMs(ctx);
        return raw <= 0 ? 35 : Math.max(1, Math.min(100, raw));
    }

    private static void playHoldActivationHaptic(Context ctx) {
        int str = effectiveStrength(ctx);
        if (str <= 0 || ctx == null) return;
        try {
            Vibrator vib = (Vibrator) ctx.getSystemService(Context.VIBRATOR_SERVICE);
            if (vib == null || !vib.hasVibrator()) return;
            float scale = Math.max(0.1f, Math.min(1.0f, (str * 0.8f / 100f) + 0.2f));
            if (Build.VERSION.SDK_INT >= 30) {
                try {
                    if (vib.areAllPrimitivesSupported(VibrationEffect.Composition.PRIMITIVE_CLICK)) {
                        VibrationEffect ve = VibrationEffect.startComposition()
                                .addPrimitive(VibrationEffect.Composition.PRIMITIVE_CLICK, scale)
                                .addPrimitive(VibrationEffect.Composition.PRIMITIVE_CLICK, scale, 45)
                                .compose();
                        vib.vibrate(ve);
                        return;
                    }
                } catch (Throwable ignore) {}
            }
            if (Build.VERSION.SDK_INT >= 29) {
                vib.vibrate(VibrationEffect.createPredefined(VibrationEffect.EFFECT_DOUBLE_CLICK));
            } else {
                long p = Math.max(8L, str / 3L);
                vib.vibrate(new long[]{0L, p, 45L, p}, -1);
            }
        } catch (Throwable ignore) {}
    }

    private static void playStepTickHaptic(Context ctx) {
        int str = effectiveStrength(ctx);
        if (str <= 0 || ctx == null) return;
        try {
            Vibrator vib = (Vibrator) ctx.getSystemService(Context.VIBRATOR_SERVICE);
            if (vib == null || !vib.hasVibrator()) return;
            int moveStr = Math.max(12, (int) (str * 0.5f));
            float scale = Math.max(0.05f, Math.min(1.0f, ((moveStr * 0.8f / 100f) + 0.1f) * 0.55f));
            if (Build.VERSION.SDK_INT >= 30) {
                try {
                    if (vib.areAllPrimitivesSupported(VibrationEffect.Composition.PRIMITIVE_TICK)) {
                        VibrationEffect ve = VibrationEffect.startComposition()
                                .addPrimitive(VibrationEffect.Composition.PRIMITIVE_TICK, scale)
                                .compose();
                        vib.vibrate(ve);
                        return;
                    }
                } catch (Throwable ignore) {}
            }
            if (Build.VERSION.SDK_INT >= 29) {
                vib.vibrate(VibrationEffect.createPredefined(VibrationEffect.EFFECT_TICK));
            } else {
                vib.vibrate(Math.max(5L, moveStr / 4L));
            }
        } catch (Throwable ignore) {}
    }
}
