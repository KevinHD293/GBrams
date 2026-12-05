import android.content.Context;
import com.bramsgboard.mod.GBramsEnginePrefs;

/**
 * Default-package static bytecode bridge to Gboard's Preferences singleton (qvt + fdm).
 * Verified at build time against classes.dex by Android D8.
 */
public final class GBramsDefaultBridge implements GBramsEnginePrefs.Backend {
    private static volatile boolean sDefaultsSeeded;

    private static qvt prefs(Context ctx) {
        qvt p = qvt.I(ctx);
        if (p != null && !sDefaultsSeeded) {
            sDefaultsSeeded = true;
            try {
                fdm.a(ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx, p);
            } catch (Throwable ignore) {}
        }
        return p;
    }

    @Override
    public boolean getBoolean(Context ctx, String key, boolean defVal) {
        qvt p = prefs(ctx);
        return p != null ? p.k(key, defVal) : defVal;
    }

    @Override
    public void putBoolean(Context ctx, String key, boolean val) {
        qvt p = prefs(ctx);
        if (p != null) {
            p.f(key, val);
        }
    }

    @Override
    public int getStringInt(Context ctx, String key, int defVal) {
        qvt p = prefs(ctx);
        return p != null ? p.C(key, defVal) : defVal;
    }

    @Override
    public void putStringInt(Context ctx, String key, int val) {
        qvt p = prefs(ctx);
        if (p != null) {
            p.i(key, Integer.toString(val));
        }
    }

    @Override
    public void remove(Context ctx, String key) {
        qvt p = prefs(ctx);
        if (p != null) {
            p.w(key);
        }
    }
}
