package dev.jason.gboardpatches.extension.spacebargesture;

import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;

public final class GboardSpacebarCursorSender {
    private GboardSpacebarCursorSender() {}

    public static boolean finishComposingText(InputConnection ic) {
        return false;
    }

    public static boolean sendHorizontalSteps(InputConnection ic, int steps) {
        return false;
    }

    public static boolean sendVerticalSteps(InputConnection ic, EditorInfo ei, int steps) {
        return false;
    }
}
