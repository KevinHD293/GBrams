package com.bramsgboard.mod;

import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.SharedPreferences;
import android.inputmethodservice.InputMethodService;
import android.os.Build;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.widget.ImageView;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;
import java.util.Locale;

/**
 * Shared device-protected preferences and Gboard view-inspection utilities for Brams Edition.
 */
public final class BramsPrefs {
    public static final String PREFS_NAME = "brams_gboard_prefs";

    /** Exact Gboard SoftKeyView primary child IDs (SoftKeyView.smali: 0x7f0b03c2 icon, 0x7f0b05f5 label). */
    public static final int ID_PRIMARY_ICON = 0x7f0b03c2;
    public static final int ID_PRIMARY_LABEL = 0x7f0b05f5;

    static final int TAG_KIND_CACHE = 0x62720090;
    private static final int TAG_IS_SOFTKEY = 0x62720091;
    private static final int TAG_RES_ENTRY_NAME = 0x62720092;
    private static volatile SharedPreferences sPrefs;

    private static volatile boolean sSkdHandlesInit;
    private static Field sSoftKeyDefField;
    private static Method sActionLookupMethod;
    private static Object sPressActionEnum;
    private static Field sActionEntriesField;
    private static Field sKeyDataCodeField;
    private static Field sKeyDataPayloadField;

    private BramsPrefs() {}

    public static SharedPreferences get(Context context) {
        if (sPrefs != null) {
            return sPrefs;
        }
        if (context == null) {
            return null;
        }
        Context app = context.getApplicationContext();
        if (app == null) {
            app = context;
        }
        Context storageCtx = app;
        if (Build.VERSION.SDK_INT >= 24) {
            try {
                Context dp = app.createDeviceProtectedStorageContext();
                if (dp != null) {
                    storageCtx = dp;
                }
            } catch (Throwable ignore) {}
        }
        try {
            SharedPreferences sp = storageCtx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            sPrefs = sp;
            return sp;
        } catch (Throwable ignore) {
            return null;
        }
    }

    public static boolean isSystemDark(Context context) {
        return BramsThemes.isSystemDarkLive(context);
    }

    public static InputMethodService findIms(Context context) {
        Context cur = context;
        int guard = 0;
        while (cur != null && guard++ < 16) {
            if (cur instanceof InputMethodService) {
                return (InputMethodService) cur;
            }
            if (cur instanceof ContextWrapper) {
                Context next = ((ContextWrapper) cur).getBaseContext();
                if (next == cur) {
                    break;
                }
                cur = next;
            } else {
                break;
            }
        }
        return null;
    }

    public static Window findImeWindow(View view) {
        if (view == null) {
            return null;
        }
        try {
            InputMethodService ims = findIms(view.getContext());
            if (ims != null) {
                Dialog dlg = ims.getWindow();
                if (dlg != null) {
                    return dlg.getWindow();
                }
            }
        } catch (Throwable ignore) {}
        return null;
    }

    public static boolean isSoftKeyView(View v) {
        if (v == null) {
            return false;
        }
        Object tag = v.getTag(TAG_IS_SOFTKEY);
        if (tag instanceof Boolean) {
            return ((Boolean) tag).booleanValue();
        }
        String n = v.getClass().getName();
        boolean res = n.endsWith(".SoftKeyView") || n.endsWith("$SoftKeyView");
        v.setTag(TAG_IS_SOFTKEY, Boolean.valueOf(res));
        return res;
    }

    public static String resourceEntryNameLower(View v) {
        if (v == null) {
            return "";
        }
        int id = v.getId();
        if (id == View.NO_ID || id == 0) {
            return "";
        }
        Object cached = v.getTag(TAG_RES_ENTRY_NAME);
        if (cached instanceof String) {
            return (String) cached;
        }
        try {
            String n = v.getResources().getResourceEntryName(id);
            String res = n != null ? n.toLowerCase(Locale.ROOT) : "";
            v.setTag(TAG_RES_ENTRY_NAME, res);
            return res;
        } catch (Throwable ignore) {
            v.setTag(TAG_RES_ENTRY_NAME, "");
            return "";
        }
    }

    public static boolean inHeader(View v) {
        ViewParent p = v != null ? v.getParent() : null;
        int guard = 0;
        while (p instanceof View && guard++ < 20) {
            View pv = (View) p;
            String idName = resourceEntryNameLower(pv);
            if ("keyboard_header_view_holder".equals(idName) || idName.contains("header")) {
                return true;
            }
            String cls = pv.getClass().getName();
            if (cls.contains(".header.") || cls.endsWith("HeaderViewImpl")) {
                return true;
            }
            if (cls.endsWith(".InputView")) {
                return false;
            }
            p = pv.getParent();
        }
        return false;
    }

    public static boolean isCandidate(View v) {
        ViewParent p = v != null ? v.getParent() : null;
        int guard = 0;
        while (p instanceof View && guard++ < 20) {
            String cls = p.getClass().getName();
            if (cls.contains("ReadingText")) {
                return false;
            }
            if (cls.contains("CandidatesHolder") || cls.contains("Candidate")) {
                return true;
            }
            if (cls.endsWith(".InputView")) {
                return false;
            }
            p = ((View) p).getParent();
        }
        return false;
    }

    public static boolean inPopupOrFloating(View v) {
        ViewParent p = v != null ? v.getParent() : null;
        boolean insideInputView = false;
        int guard = 0;
        while (p instanceof View && guard++ < 24) {
            String cls = p.getClass().getName();
            if (cls.contains("Popup") || cls.contains("Floating") || cls.contains("AccessPointDrag")) {
                return true;
            }
            if (cls.endsWith(".InputView")) {
                insideInputView = true;
                break;
            }
            p = ((View) p).getParent();
        }
        return !insideInputView;
    }

    private static void ensureSoftKeyHandles(ClassLoader cl) {
        if (sSkdHandlesInit || cl == null) return;
        synchronized (BramsPrefs.class) {
            if (sSkdHandlesInit) return;
            try {
                Class<?> skvCls = Class.forName("com.google.android.libraries.inputmethod.widgets.SoftKeyView", false, cl);
                Class<?> skdCls = Class.forName("com.google.android.libraries.inputmethod.metadata.SoftKeyDef", false, cl);
                Class<?> actCls = Class.forName("com.google.android.libraries.inputmethod.metadata.ActionDef", false, cl);
                Class<?> qaeCls = Class.forName("qae", false, cl);
                Class<?> qbcCls = Class.forName("qbc", false, cl);

                Field skdF = skvCls.getDeclaredField("e");
                Method lookupM = skdCls.getDeclaredMethod("g", qaeCls);
                Field entriesF = actCls.getDeclaredField("f");
                Field codeF = qbcCls.getDeclaredField("c");
                Field payloadF = qbcCls.getDeclaredField("e");
                skdF.setAccessible(true);
                lookupM.setAccessible(true);
                entriesF.setAccessible(true);
                codeF.setAccessible(true);
                payloadF.setAccessible(true);

                @SuppressWarnings({"unchecked", "rawtypes"})
                Object pressEnum = Enum.valueOf((Class<Enum>) qaeCls.asSubclass(Enum.class), "PRESS");

                sSoftKeyDefField = skdF;
                sActionLookupMethod = lookupM;
                sPressActionEnum = pressEnum;
                sActionEntriesField = entriesF;
                sKeyDataCodeField = codeF;
                sKeyDataPayloadField = payloadF;
            } catch (Throwable ignore) {
            } finally {
                sSkdHandlesInit = true;
            }
        }
    }

    /** Returns Gboard's bound SoftKeyDef object on a SoftKeyView (null if unbound or non-SoftKeyView). */
    public static Object extractSoftKeyDef(View v) {
        if (v == null || !isSoftKeyView(v)) return null;
        try {
            ensureSoftKeyHandles(v.getClass().getClassLoader());
            Field f = sSoftKeyDefField;
            return f != null ? f.get(v) : null;
        } catch (Throwable ignore) {
            return null;
        }
    }

    private static Object extractFirstPressKeyData(Object skd) {
        if (skd == null || sActionLookupMethod == null || sPressActionEnum == null || sActionEntriesField == null) {
            return null;
        }
        try {
            Object actDef = sActionLookupMethod.invoke(skd, sPressActionEnum);
            if (actDef == null) return null;
            Object entries = sActionEntriesField.get(actDef);
            if (entries instanceof List) {
                List<?> list = (List<?>) entries;
                return list.isEmpty() ? null : list.get(0);
            }
            if (entries instanceof Object[]) {
                Object[] arr = (Object[]) entries;
                return arr.length == 0 ? null : arr[0];
            }
        } catch (Throwable ignore) {}
        return null;
    }

    /**
     * Deterministically resolves "emoji" or "language" role from Gboard SoftKeyDef PRESS metadata,
     * view ID (e.g. key_pos_switch_to_smiley), and localized contentDescription — immune to secondary
     * sub-label hint TextViews or contextual key recycling!
     */
    public static String resolveSpecialKeyRole(
            int pressKeycode,
            String pressPayload,
            String idName,
            String cd,
            String primaryText,
            boolean hasVisibleIcon) {
        String pay = pressPayload != null ? pressPayload.toLowerCase(Locale.ROOT) : "";
        String id = idName != null ? idName : "";
        String desc = cd != null ? cd : "";
        String txt = primaryText != null ? primaryText.trim() : "";

        if (pressKeycode == 317) {
            return "emoji";
        }
        if (pressKeycode == -10011 || pressKeycode == -10197 || "globe".equals(pay)) {
            return "language";
        }
        if (pressKeycode == -10004 || pressKeycode == -10030 || pressKeycode == -10095
                || pressKeycode == -10104 || pressKeycode == -10117
                || pressKeycode == -10123 || pressKeycode == -10129) {
            if (pay.contains("smiley") || pay.contains("emoji") || pay.contains("emoticon")) {
                return "emoji";
            }
            if (pay.contains("language") || pay.contains("globe")) {
                return "language";
            }
        }

        boolean iconLike = txt.isEmpty() || hasVisibleIcon;
        if (iconLike) {
            if (id.contains("emoji") || id.contains("smiley") || id.contains("emoticon")
                    || desc.contains("emoji") || desc.contains("smiley") || desc.contains("emoticon")
                    || desc.contains("biểu tượng cảm xúc") || desc.contains("bàn phím biểu tượng")
                    || desc.contains("mặt cười")) {
                return "emoji";
            }
            if (id.contains("language") || id.contains("globe")
                    || desc.contains("ngôn ngữ") || desc.contains("next language")) {
                return "language";
            }
        }
        return null;
    }

    public static String detectSpecialKeyRole(
            View skv, String idName, String cd, String primaryText, boolean hasVisibleIcon) {
        int code = 0;
        String payloadStr = null;
        Object skd = extractSoftKeyDef(skv);
        if (skd != null) {
            Object qbc = extractFirstPressKeyData(skd);
            if (qbc != null) {
                try {
                    if (sKeyDataCodeField != null) code = sKeyDataCodeField.getInt(qbc);
                    if (sKeyDataPayloadField != null) {
                        Object p = sKeyDataPayloadField.get(qbc);
                        if (p instanceof CharSequence) payloadStr = p.toString();
                    }
                } catch (Throwable ignore) {}
            }
        }
        return resolveSpecialKeyRole(code, payloadStr, idName, cd, primaryText, hasVisibleIcon);
    }

    /**
     * Finds the primary label TextView of a SoftKeyView without ever promoting a secondary hint
     * sub-label on icon keys (such as Emoji / Globe / Backspace / Enter)!
     */
    public static TextView findMainText(View v) {
        if (v instanceof TextView) {
            return v.getVisibility() == View.VISIBLE ? (TextView) v : null;
        }
        if (!(v instanceof ViewGroup)) {
            return null;
        }
        View primaryLbl = v.findViewById(ID_PRIMARY_LABEL);
        if (primaryLbl instanceof TextView) {
            if (primaryLbl.getVisibility() == View.VISIBLE) {
                CharSequence cs = ((TextView) primaryLbl).getText();
                if (cs != null && cs.length() > 0) {
                    return (TextView) primaryLbl;
                }
            }
            View primaryIcon = v.findViewById(ID_PRIMARY_ICON);
            if (primaryIcon instanceof ImageView
                    && primaryIcon.getVisibility() == View.VISIBLE
                    && ((ImageView) primaryIcon).getDrawable() != null) {
                return null;
            }
        } else {
            View primaryIcon = v.findViewById(ID_PRIMARY_ICON);
            if (primaryIcon instanceof ImageView
                    && primaryIcon.getVisibility() == View.VISIBLE
                    && ((ImageView) primaryIcon).getDrawable() != null) {
                return null;
            }
        }
        return findMainTextFallback((ViewGroup) v);
    }

    private static TextView findMainTextFallback(ViewGroup vg) {
        TextView best = null;
        for (int i = 0, n = vg.getChildCount(); i < n; i++) {
            View c = vg.getChildAt(i);
            if (c == null || c.getVisibility() != View.VISIBLE) {
                continue;
            }
            if (c instanceof TextView) {
                CharSequence cs = ((TextView) c).getText();
                if (cs != null && cs.length() > 0) {
                    TextView tv = (TextView) c;
                    if (best == null || tv.getTextSize() > best.getTextSize()) {
                        best = tv;
                    }
                }
            } else if (c instanceof ViewGroup) {
                TextView tv = findMainTextFallback((ViewGroup) c);
                if (tv != null && (best == null || tv.getTextSize() > best.getTextSize())) {
                    best = tv;
                }
            }
        }
        return best;
    }

    /**
     * Classifies a SoftKeyView into: "space", "delete", "shift", "enter", "layout", or "key".
     */
    public static String classifyKeyKind(View v) {
        if (v == null) {
            return "key";
        }
        CharSequence cdCs = v.getContentDescription();
        String cd = cdCs != null ? cdCs.toString().toLowerCase(Locale.ROOT) : "";
        Object skd = extractSoftKeyDef(v);
        Object cached = v.getTag(TAG_KIND_CACHE);
        if (cached instanceof Object[]) {
            Object[] triple = (Object[]) cached;
            if (triple.length == 3 && cd.equals(triple[1]) && skd == triple[2]) {
                return (String) triple[0];
            }
        }
        String id = resourceEntryNameLower(v);
        boolean hasPrimaryIcon = false;
        View pIcon = v.findViewById(ID_PRIMARY_ICON);
        if (pIcon instanceof ImageView && pIcon.getVisibility() == View.VISIBLE && ((ImageView) pIcon).getDrawable() != null) {
            hasPrimaryIcon = true;
        }
        String specialRole = detectSpecialKeyRole(v, id, cd, "", hasPrimaryIcon);
        String kind;
        if ("emoji".equals(specialRole) || "language".equals(specialRole)) {
            kind = "layout";
        } else if (id.contains("space") || "space".equals(cd) || cd.contains("phím cách") || cd.contains("spacebar")) {
            kind = "space";
        } else if (id.contains("del") || cd.contains("delete") || cd.contains("backspace") || cd.contains("xóa")) {
            kind = "delete";
        } else if (id.contains("shift") || cd.startsWith("shift") || cd.contains("caps lock") || cd.contains("viết hoa")) {
            kind = "shift";
        } else if (id.contains("enter") || id.endsWith("ime_action")
                || "enter".equals(cd) || "search".equals(cd) || "send".equals(cd)
                || "done".equals(cd) || "next".equals(cd) || "go".equals(cd) || "previous".equals(cd)
                || cd.contains("nhập") || cd.contains("tìm kiếm") || cd.contains("gửi") || cd.contains("xong") || cd.contains("tiếp")) {
            kind = "enter";
        } else if (id.contains("switch") || id.contains("symbol") || id.contains("emoji")
                || id.contains("smiley") || id.contains("emoticon") || id.contains("language")
                || id.contains("globe") || cd.contains("symbols") || "letters".equals(cd)
                || cd.contains("emoji") || cd.contains("biểu tượng") || cd.contains("ký hiệu")
                || cd.contains("switch to") || cd.contains("next language") || cd.contains("ngôn ngữ")
                || cd.contains("numbers") || cd.contains("bàn phím số")) {
            kind = "layout";
        } else {
            kind = "key";
        }
        v.setTag(TAG_KIND_CACHE, new Object[]{kind, cd, skd});
        return kind;
    }

    /**
     * Fast top-down hit-test in root (InputView) coordinates to find the touched SoftKeyView in 0ms.
     */
    public static View findSoftKeyAt(View root, float x, float y) {
        if (!(root instanceof ViewGroup)) {
            return isSoftKeyView(root) ? root : null;
        }
        ViewGroup vg = (ViewGroup) root;
        for (int i = vg.getChildCount() - 1; i >= 0; i--) {
            View child = vg.getChildAt(i);
            if (child == null || child.getVisibility() != View.VISIBLE || child.getAlpha() <= 0.01f) {
                continue;
            }
            float cx = x + vg.getScrollX() - child.getLeft();
            float cy = y + vg.getScrollY() - child.getTop();
            if (cx < 0f || cy < 0f || cx > child.getWidth() || cy > child.getHeight()) {
                continue;
            }
            if (isSoftKeyView(child)) {
                return child;
            }
            if (child instanceof ViewGroup) {
                View hit = findSoftKeyAt(child, cx, cy);
                if (hit != null) {
                    return hit;
                }
            }
        }
        return null;
    }
}
