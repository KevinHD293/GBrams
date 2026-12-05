package com.liquidglass.kb;

import android.view.View;
import android.view.Window;
import java.lang.ref.WeakReference;

final class GlassWindow {
    static final int TAG_HOLD = 0x6c6b0019;
    static WeakReference<Window> imeWindow;

    private GlassWindow() {}

    static void resetSurfaceBlur(View view) {}
    static void keyboardHidden(View view) {}
    static void restorePaddingFill(View view) {}
    static void reveal(View view) {}
}
