package com.liquidglass.kb;

import android.content.Context;
import android.view.MotionEvent;
import android.view.View;

public final class Haptics {
    private Haptics() {}

    public static boolean touchConsume(View view, MotionEvent ev) { return false; }
    public static void touch(View view, MotionEvent ev) {}
    public static boolean perform(View view, int constant) { return false; }
    public static boolean vibrate(int ms) { return false; }
    public static void note(View view) {}
    public static void selection(int oldSelStart, int newSelStart) {}
    public static boolean preview(Context context, String kind) { return false; }
}
