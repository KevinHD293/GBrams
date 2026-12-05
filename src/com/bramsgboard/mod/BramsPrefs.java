package com.bramsgboard.mod;

import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.inputmethodservice.InputMethodService;
import android.os.Build;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.widget.TextView;
import java.util.Locale;

/**
 * Shared device-protected preferences and Gboard view-inspection utilities for Brams Edition.
 */
public final class BramsPrefs {
    public static final String PREFS_NAME = "brams_gboard_prefs";

    private static final int TAG_KIND_CACHE = 0x62720090;
    private static final int TAG_IS_SOFTKEY = 0x62720091;
    private static final int TAG_RES_ENTRY_NAME = 0x62720092;
    private static volatile SharedPreferences sPrefs;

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
        if (context == null) {
            return true;
        }
        try {
            int ui = context.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
            return ui == Configuration.UI_MODE_NIGHT_YES;
        } catch (Throwable ignore) {
            return true;
        }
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

    public static TextView findMainText(View v) {
        if (v instanceof TextView) {
            return v.getVisibility() == View.VISIBLE ? (TextView) v : null;
        }
        if (!(v instanceof ViewGroup)) {
            return null;
        }
        ViewGroup vg = (ViewGroup) v;
        TextView best = null;
        for (int i = 0, n = vg.getChildCount(); i < n; i++) {
            View c = vg.getChildAt(i);
            if (c.getVisibility() != View.VISIBLE) {
                continue;
            }
            TextView tv = findMainText(c);
            if (tv != null) {
                CharSequence cs = tv.getText();
                if (cs != null && cs.length() > 0) {
                    if (best == null || tv.getTextSize() > best.getTextSize()) {
                        best = tv;
                    }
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
        Object cached = v.getTag(TAG_KIND_CACHE);
        if (cached instanceof String[]) {
            String[] pair = (String[]) cached;
            if (pair.length == 2 && cd.equals(pair[1])) {
                return pair[0];
            }
        }
        String id = resourceEntryNameLower(v);
        String kind;
        if (id.contains("space") || "space".equals(cd) || cd.contains("phím cách") || cd.contains("spacebar")) {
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
        } else if (id.contains("switch") || id.contains("symbol") || id.contains("emoji") || id.contains("language")
                || id.contains("globe") || cd.contains("symbols") || "letters".equals(cd)
                || cd.contains("emoji") || cd.contains("biểu tượng") || cd.contains("ký hiệu")
                || cd.contains("switch to") || cd.contains("next language") || cd.contains("ngôn ngữ")
                || cd.contains("numbers") || cd.contains("bàn phím số")) {
            kind = "layout";
        } else {
            kind = "key";
        }
        v.setTag(TAG_KIND_CACHE, new String[]{kind, cd});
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
