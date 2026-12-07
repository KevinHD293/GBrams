package android.os;

public final class SystemClock {
    private static final long START_NANO = System.nanoTime();
    private SystemClock() {}
    public static long uptimeMillis() {
        return 10_000L + ((System.nanoTime() - START_NANO) / 1_000_000L);
    }
    public static long elapsedRealtime() {
        return uptimeMillis();
    }
}
