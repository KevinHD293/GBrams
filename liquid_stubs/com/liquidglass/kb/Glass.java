package com.liquidglass.kb;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.View;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.WeakHashMap;

public final class Glass {
    static final int TAG_DONE = 0x6c6b0001;
    static final int TAG_SIG = 0x6c6b0002;
    static final int TAG_KEYS = 0x6c6b0013;
    static int generation;
    static final ArrayList<WeakReference<View>> roots = new ArrayList<WeakReference<View>>();
    static final WeakHashMap<View, String> styled = new WeakHashMap<View, String>();

    private Glass() {}

    public static void attach(View view) {}
    public static void key(View view) {}
    public static boolean keyBackground(View view, Drawable drawable) { return false; }
    public static void popup(View view) {}
    public static void ramblerWidget(View view) {}
    static void contrastChanged(View view) {}
    static boolean dark(Context context) { return false; }
}
