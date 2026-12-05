package dev.jason.gboardpatches.extension.spacebargesture;

import android.content.Context;

public final class GboardSpacebarGestureSettings {
    private GboardSpacebarGestureSettings() {}

    public static String getSpacebarLanguageSwipeMode(Context ctx) {
        return "samsung";
    }

    public static boolean isSpacebarLanguageSwipeEnabled(Context ctx) {
        return true;
    }

    public static boolean writeSpacebarLanguageSwipeEnabled(Context ctx, boolean enabled) {
        return true;
    }

    public static void invalidateCache() {}
}
