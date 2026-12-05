package com.liquidglass.kb;

import android.content.Context;
import android.graphics.RectF;
import android.view.View;

final class HonorGlass {
    static volatile boolean forceUniversal;

    enum Kind {
        BODY, PANEL, KEY, ACCENT, POPUP, PICKER, HIGHLIGHT, SELECT, CHOSEN, GLOW
    }

    private HonorGlass() {}

    static boolean available() { return false; }
    static boolean apply(View view, Kind kind, RectF rectF, float radius, boolean dark, float f2, float f3, int i) {
        return false;
    }
    static void clear(View view) {}
    static void windowOff(View view) {}
}
