package com.liquidglass.kb;

import android.content.Context;
import android.content.SharedPreferences;

public final class Prefs {
    public static final String ADAPT_COLOR = "adapt_color";
    public static final String AI_ALL_LANGS = "ai_all_langs";
    public static final String AI_BACKEND = "ai_backend";
    public static final String AI_TOOLS = "ai_tools";
    public static final String AUTOFILL = "hid_autofill";
    public static final String BT_MIC = "hid_bt_mic";
    public static final String CLIP_HISTORY = "hid_clip_history";
    public static final String CLOSE_PROACTIVE = "hid_close_proactive";
    public static final String DEPTH = "depth";
    public static final String DISPERSION = "dispersion";
    public static final String EDGE = "edge";
    public static final String FILE = "liquid_glass";
    public static final String FOLLOW_SYSTEM = "follow_system";
    public static final String FROST = "frost";
    public static final String GLASS_ON = "glass_on";
    public static final String GRAMMAR = "hid_grammar";
    public static final String HAPTICS_ON = "haptics_on";
    public static final String HAPTIC_DELETE = "haptic_delete";
    public static final String HAPTIC_ENTER = "haptic_enter";
    public static final String HAPTIC_RELEASE = "haptic_release";
    public static final String HAPTIC_SPACE = "haptic_space";
    public static final String HIDE_SPACE_LABEL = "hide_space_label";
    public static final String JELLY = "jelly";
    public static final String KEY_GLASS = "key_glass";
    public static final String LONG_EDIT = "long_edit";
    public static final String LONG_EDIT_FIRST = "long_edit_first";
    public static final String LONG_EDIT_MAP = "long_edit_map";
    public static final String POPUP_GLASS = "popup_glass";
    public static final String RAMBLER = "rambler";
    public static final String RAMBLER_PRO = "rambler_pro";
    public static final String REFRACTION = "refraction";
    public static final String SMART_CLIP = "smart_clip";
    public static final String SMART_COMPOSE = "hid_smart_compose";
    public static final String SPLIT = "hid_split";
    public static final String STRENGTH = "strength";
    public static final String STYLE = "style";
    public static final String SWIPE_DISMISS = "swipe_dismiss";
    public static final String THICKNESS = "thickness";
    public static final String TINT = "tint";
    public static final String UNIVERSAL = "universal_preview";
    public static final String WINDOW_BLUR = "window_blur";

    private Prefs() {}

    public static SharedPreferences get(Context context) { return null; }
    public static boolean b(Context context, String str) { return false; }
    public static int i(Context context, String str) { return 0; }
    public static String s(Context context, String str, String str2) { return str2; }
    static boolean defBool(String str) { return true; }
    static int defInt(String str) { return 0; }
}
