package com.bramsgboard.mod;

import android.content.Context;
import android.os.Build;
import android.os.SystemClock;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.view.HapticFeedbackConstants;
import android.view.View;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

/**
 * Verbatim port of Brams 1.5.20 haptic engine (L1.C0220d0 + P1.D0):
 * - Default strength 25% (gentle, crisp mechanical switch tactile click).
 * - Mechanical switch profile duration shaping (0.8x fast/clicky, 1.25x thock/cushioned, 1.0x balanced).
 * - Cursor step tick at 0.4x strength (min 10 -> 0.28 primitive scale / EFFECT_TICK / 9ms @ amp 52)
 *   with 16ms rate guard so rapid spacebar flicks never stack harsh vibrations.
 * - Language swipe pulse at 0.6x strength (min 10 -> single crisp pulse, never double-click).
 * - Uses VibrationAttributes.USAGE_TOUCH (18) on Android 13+ (API 33+).
 */
public final class BramsHaptics {
    public static final int DEFAULT_STRENGTH = 25;
    private static final long MIN_CURSOR_TICK_INTERVAL_MS = 16L;

    private static final int KIND_TICK = 0;
    private static final int KIND_CLICK = 1;
    private static final int KIND_THUD = 2;

    private static final int PRIMITIVE_CLICK_ID = 1;
    private static final int PRIMITIVE_THUD_ID = 2;
    private static final int PRIMITIVE_TICK_ID = 7;

    private static final Set<String> FAST_PROFILES = Collections.unmodifiableSet(
            new HashSet<String>(Arrays.asList("mech", "snip", "cherry", "mac", "fast", "aluminum")));
    private static final Set<String> CUSHIONED_PROFILES = Collections.unmodifiableSet(
            new HashSet<String>(Arrays.asList("thock", "cushioned", "silent", "magnetic", "spring")));

    private static volatile Vibrator sCachedVibrator;
    private static volatile Boolean sHasVibrator;
    private static volatile Boolean sHasAmplitudeControl;
    private static volatile int sPrimCheckedMask;
    private static volatile int sPrimSupportedMask;
    private static volatile int sEffCheckedMask;
    private static volatile int sEffSupportedMask;
    private static volatile int sCachedStrength = -1;
    private static volatile Boolean sVivoFloor;
    private static volatile boolean sAttrHandlesResolved;
    private static Object sTouchVibrationAttributes;
    private static Method sVibrateWithAttrsMethod;
    private static volatile long sLastCursorTickUptimeMs = -1000L;

    private BramsHaptics() {}

    public static void invalidateStrengthCache() {
        sCachedStrength = -1;
    }

    private static boolean hasVibratorCached(Vibrator vib) {
        if (vib == null) return false;
        Boolean b = sHasVibrator;
        if (b != null) return b.booleanValue();
        boolean ok = false;
        try {
            ok = vib.hasVibrator();
        } catch (Throwable ignore) {}
        sHasVibrator = Boolean.valueOf(ok);
        return ok;
    }

    private static boolean hasAmplitudeControlCached(Vibrator vib) {
        if (vib == null || Build.VERSION.SDK_INT < 26) return false;
        Boolean b = sHasAmplitudeControl;
        if (b != null) return b.booleanValue();
        boolean ok = false;
        try {
            ok = vib.hasAmplitudeControl();
        } catch (Throwable ignore) {}
        sHasAmplitudeControl = Boolean.valueOf(ok);
        return ok;
    }

    private static boolean isPrimitiveSupportedCached(Vibrator vib, int primId) {
        int bit = 1 << (primId & 31);
        if ((sPrimCheckedMask & bit) != 0) {
            return (sPrimSupportedMask & bit) != 0;
        }
        boolean ok = false;
        try {
            ok = vib.areAllPrimitivesSupported(primId);
        } catch (Throwable ignore) {}
        if (ok) {
            sPrimSupportedMask |= bit;
        }
        sPrimCheckedMask |= bit;
        return ok;
    }

    private static boolean isEffectSupportedCached(Vibrator vib, int effId) {
        int bit = 1 << (effId & 31);
        if ((sEffCheckedMask & bit) != 0) {
            return (sEffSupportedMask & bit) != 0;
        }
        boolean ok = false;
        try {
            ok = vib.areAllEffectsSupported(effId) == Vibrator.VIBRATION_EFFECT_SUPPORT_YES;
        } catch (Throwable ignore) {}
        if (ok) {
            sEffSupportedMask |= bit;
        }
        sEffCheckedMask |= bit;
        return ok;
    }

    private static int clampInt(int v, int lo, int hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }

    private static float clampFloat(float v, float lo, float hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }

    public static int resolveEffectiveStrength(boolean vibrateEnabled, int configuredStrength) {
        if (!vibrateEnabled) return 0;
        if (configuredStrength <= 0) return DEFAULT_STRENGTH;
        return clampInt(configuredStrength, 1, 100);
    }

    public static float profileDurationFactor(String switchProfile) {
        if (switchProfile == null || switchProfile.isEmpty()) return 1.0f;
        if (FAST_PROFILES.contains(switchProfile)) return 0.8f;
        if (CUSHIONED_PROFILES.contains(switchProfile)) return 1.25f;
        return 1.0f;
    }

    public static int computeCursorMoveStrength(int strength) {
        if (strength <= 0) return 0;
        return Math.max(10, (int) (strength * 0.4f));
    }

    public static int computeLanguageSwipeStrength(int strength) {
        if (strength <= 0) return 0;
        return Math.max(10, (int) (strength * 0.6f));
    }

    public static float computePrimitiveScale(int strength, float mult) {
        int g = clampInt(strength, 1, 100);
        float raw = (((g * 0.8f) / 100.0f) + 0.2f) * mult;
        return clampFloat(raw, 0.1f, 1.0f);
    }

    public static long computeOneShotDurationMs(
            int strength, long extraMs, float durMult, float profileFactor, boolean vivoFloor) {
        int g = clampInt(strength, 1, 100);
        long minFloor = vivoFloor ? 25L : 12L;
        long raw = (long) ((((g * 14) / 100) + 8 + extraMs) * durMult * profileFactor);
        if (minFloor <= 12L) {
            minFloor = 6L;
        }
        return Math.max(raw, minFloor);
    }

    public static int computeOneShotAmplitude(int strength, float ampMult, boolean vivoFloor) {
        int g = clampInt(strength, 1, 100);
        int base = ((g * 225) / 100) + 30;
        int scaled = (int) (base * ampMult);
        return clampInt(scaled, vivoFloor ? 140 : 1, 255);
    }

    private static boolean isVivoDevice() {
        Boolean cached = sVivoFloor;
        if (cached != null) return cached.booleanValue();
        boolean v = false;
        try {
            String m = (Build.MANUFACTURER != null ? Build.MANUFACTURER : "")
                    + " "
                    + (Build.BRAND != null ? Build.BRAND : "");
            String lc = m.toLowerCase(Locale.ROOT);
            v = lc.contains("vivo") || lc.contains("iqoo") || lc.contains("jovi");
        } catch (Throwable ignore) {}
        sVivoFloor = Boolean.valueOf(v);
        return v;
    }

    private static Vibrator getVibrator(Context ctx) {
        Vibrator cached = sCachedVibrator;
        if (cached != null) return cached;
        if (ctx == null) return null;
        Context app = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
        Vibrator vib = null;
        if (Build.VERSION.SDK_INT >= 31) {
            try {
                Object vm = app.getSystemService("vibrator_manager");
                if (vm != null) {
                    Method m = vm.getClass().getMethod("getDefaultVibrator");
                    Object res = m.invoke(vm);
                    if (res instanceof Vibrator) vib = (Vibrator) res;
                }
            } catch (Throwable ignore) {}
        }
        if (vib == null) {
            try {
                vib = (Vibrator) app.getSystemService(Context.VIBRATOR_SERVICE);
            } catch (Throwable ignore) {}
        }
        if (vib != null) {
            sCachedVibrator = vib;
        }
        return vib;
    }

    private static void dispatchVibration(Vibrator vib, VibrationEffect effect) {
        if (vib == null || effect == null) return;
        if (Build.VERSION.SDK_INT >= 33) {
            if (!sAttrHandlesResolved) {
                synchronized (BramsHaptics.class) {
                    if (!sAttrHandlesResolved) {
                        try {
                            Class<?> vaCls = Class.forName("android.os.VibrationAttributes");
                            Method createM = vaCls.getMethod("createForUsage", int.class);
                            Object attrs = createM.invoke(null, Integer.valueOf(18)); // USAGE_TOUCH = 18
                            Method vibM = Vibrator.class.getMethod("vibrate", VibrationEffect.class, vaCls);
                            sTouchVibrationAttributes = attrs;
                            sVibrateWithAttrsMethod = vibM;
                        } catch (Throwable ignore) {
                        } finally {
                            sAttrHandlesResolved = true;
                        }
                    }
                }
            }
            if (sVibrateWithAttrsMethod != null && sTouchVibrationAttributes != null) {
                try {
                    sVibrateWithAttrsMethod.invoke(vib, effect, sTouchVibrationAttributes);
                    return;
                } catch (Throwable ignore) {}
            }
        }
        if (Build.VERSION.SDK_INT >= 26) {
            vib.vibrate(effect);
        }
    }

    /** Exact port of C0220d0.g(Vibrator, C0216b0) with cached hardware capabilities (0 Binder IPC on keypress!). */
    private static VibrationEffect buildModernEffect(Vibrator vib, int kind, float scale) {
        if (Build.VERSION.SDK_INT < 29 || vib == null) return null;
        try {
            if (kind == KIND_THUD && Build.VERSION.SDK_INT >= 31) {
                if (isPrimitiveSupportedCached(vib, PRIMITIVE_THUD_ID)) {
                    return VibrationEffect.startComposition()
                            .addPrimitive(PRIMITIVE_THUD_ID, scale)
                            .compose();
                }
            }
            if (Build.VERSION.SDK_INT >= 30) {
                int effId;
                if (kind == KIND_THUD) {
                    effId = VibrationEffect.EFFECT_HEAVY_CLICK;
                } else if (kind == KIND_TICK || scale < 0.4f) {
                    effId = VibrationEffect.EFFECT_TICK;
                } else if (scale >= 0.75f) {
                    effId = VibrationEffect.EFFECT_HEAVY_CLICK;
                } else {
                    effId = VibrationEffect.EFFECT_CLICK;
                }
                if (isEffectSupportedCached(vib, effId)) {
                    return VibrationEffect.createPredefined(effId);
                }
                int prim = (kind == KIND_TICK) ? PRIMITIVE_TICK_ID : PRIMITIVE_CLICK_ID;
                if (isPrimitiveSupportedCached(vib, prim)) {
                    return VibrationEffect.startComposition()
                            .addPrimitive(prim, scale)
                            .compose();
                }
            }
        } catch (Throwable ignore) {}
        return null;
    }

    /** Exact port of C0220d0.h(d0, strength, f4, flags). */
    private static void playH(
            Context ctx, int strength, float f4, int flags, int forceKindOrNeg) {
        if (strength <= 0 || ctx == null) return;
        Vibrator vib = getVibrator(ctx);
        if (!hasVibratorCached(vib)) return;

        long extraMs = (flags & 2) != 0 ? 0L : 18L;
        float durMult = (flags & 4) != 0 ? 1.0f : 1.3f;
        float ampMult = (flags & 8) != 0 ? 1.0f : f4;

        int kind = forceKindOrNeg >= 0
                ? forceKindOrNeg
                : (extraMs >= 15L ? KIND_THUD : (durMult < 1.0f ? KIND_TICK : KIND_CLICK));
        float scale = computePrimitiveScale(strength, ampMult);

        VibrationEffect modern = buildModernEffect(vib, kind, scale);
        if (modern != null) {
            dispatchVibration(vib, modern);
            return;
        }

        float profFactor = profileDurationFactor(BramsSound.currentProfile(ctx));
        boolean vivo = isVivoDevice();
        if (Build.VERSION.SDK_INT >= 26) {
            VibrationEffect oneShot;
            if (hasAmplitudeControlCached(vib)) {
                long dur = computeOneShotDurationMs(strength, extraMs, durMult, profFactor, vivo);
                int amp = computeOneShotAmplitude(strength, ampMult, vivo);
                oneShot = VibrationEffect.createOneShot(dur, amp);
            } else {
                int g = clampInt(strength, 1, 100);
                long floor = (vivo ? 25L : 12L) + extraMs;
                long dur = Math.max((long) ((((g * 18) / 100) + 4 + extraMs) * durMult * profFactor), floor);
                oneShot = VibrationEffect.createOneShot(dur, VibrationEffect.DEFAULT_AMPLITUDE);
            }
            dispatchVibration(vib, oneShot);
        } else {
            vib.vibrate(computeOneShotDurationMs(strength, extraMs, durMult, profFactor, vivo));
        }
    }

    /** Exact port of C0220d0.b(strength, isEnter) for Enter & Backspace keys. */
    private static void playEnterOrDelete(Context ctx, int strength, boolean isEnter) {
        if (strength <= 0 || ctx == null) return;
        Vibrator vib = getVibrator(ctx);
        if (!hasVibratorCached(vib)) return;
        int g = clampInt(strength, 1, 100);
        long dur = (isEnter ? ((g * 12) / 100 + 26) : ((g * 10) / 100 + 20));
        boolean vivo = isVivoDevice();
        dur = Math.max(dur, vivo ? 25L : 12L);
        int amp = clampInt(((g * 135) / 100) + 120, vivo ? 140 : 1, 255);
        if (Build.VERSION.SDK_INT >= 26) {
            VibrationEffect ve = VibrationEffect.createOneShot(
                    dur, hasAmplitudeControlCached(vib) ? amp : VibrationEffect.DEFAULT_AMPLITUDE);
            dispatchVibration(vib, ve);
        } else {
            vib.vibrate(dur);
        }
    }

    private static int currentEffectiveStrength(Context ctx) {
        if (ctx == null) return 0;
        int cached = sCachedStrength;
        if (cached >= 0) return cached;
        boolean enabled = GBramsEnginePrefs.getBool(ctx, GBramsEnginePrefs.KEY_VIBRATE_ON, true);
        int raw = GBramsEnginePrefs.getVibrationDurationMs(ctx);
        int resolved = resolveEffectiveStrength(enabled, raw);
        sCachedStrength = resolved;
        return resolved;
    }

    public static void playKeyPress(Context ctx, View keyView) {
        int str = currentEffectiveStrength(ctx);
        if (str <= 0) return;
        try {
            String kind = keyView != null ? BramsPrefs.classifyKeyKind(keyView) : "key";
            if ("space".equals(kind)) {
                playH(ctx, str, 0.0f, 12, KIND_THUD);
            } else if ("enter".equals(kind)) {
                playEnterOrDelete(ctx, str, true);
            } else if ("delete".equals(kind)) {
                playEnterOrDelete(ctx, str, false);
            } else if ("shift".equals(kind) || "layout".equals(kind)) {
                playH(ctx, str, 0.8f, 6, -1);
            } else {
                playH(ctx, str, 1.0f, 6, -1);
            }
        } catch (Throwable ignore) {}
    }

    public static void playCursorStepTick(Context ctx) {
        int str = currentEffectiveStrength(ctx);
        if (str <= 0) return;
        long now = SystemClock.uptimeMillis();
        if (now > 0L && (now - sLastCursorTickUptimeMs) < MIN_CURSOR_TICK_INTERVAL_MS) {
            return;
        }
        sLastCursorTickUptimeMs = now;
        try {
            int moveStr = computeCursorMoveStrength(str);
            playH(ctx, moveStr, 1.0f, 6, KIND_TICK);
        } catch (Throwable ignore) {}
    }

    public static void playLanguageSwipePulse(Context ctx) {
        int str = currentEffectiveStrength(ctx);
        if (str <= 0) return;
        try {
            int langStr = computeLanguageSwipeStrength(str);
            playH(ctx, langStr, 0.0f, 14, KIND_CLICK);
        } catch (Throwable ignore) {}
    }

    public static void playHoldActivationPulse(Context ctx, View view) {
        int str = currentEffectiveStrength(ctx);
        if (str <= 0) return;
        try {
            Vibrator vib = getVibrator(ctx);
            if (hasVibratorCached(vib)) {
                int holdStr = Math.max(12, (int) (str * 0.75f));
                playH(ctx, holdStr, 0.9f, 6, KIND_CLICK);
                return;
            }
            if (view != null) {
                view.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
            }
        } catch (Throwable ignore) {}
    }

    public static void previewStrength(Context ctx, int configuredStrength) {
        if (ctx == null) return;
        try {
            int str = configuredStrength <= 0 ? DEFAULT_STRENGTH : clampInt(configuredStrength, 1, 100);
            playH(ctx, str, 1.0f, 6, -1);
        } catch (Throwable ignore) {}
    }
}
