package dev.jason.gboardpatches.extension.spacebargesture;

public final class GboardSpacebarSwipeDirectionResolver {
    public GboardSpacebarSwipeDirectionResolver() {}

    public synchronized void reset() {}

    public synchronized int resolveStep(
            String mode,
            GboardSpacebarGestureState.LanguageDirection dir,
            long nowElapsedMs,
            String editorSig) {
        if (dir == GboardSpacebarGestureState.LanguageDirection.NEXT) return 1;
        if (dir == GboardSpacebarGestureState.LanguageDirection.PREVIOUS) return -1;
        return 0;
    }
}
