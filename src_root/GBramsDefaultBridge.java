import android.content.Context;
import android.inputmethodservice.InputMethodService;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import com.bramsgboard.mod.GBramsEnginePrefs;
import com.google.android.libraries.inputmethod.metadata.ActionDef;
import com.google.android.libraries.inputmethod.metadata.SoftKeyDef;
import com.google.android.libraries.inputmethod.widgets.SoftKeyView;
import java.util.List;

/**
 * Default-package static bytecode bridge to Gboard's Preferences singleton (qvt + fdm),
 * active InputConnection wrapper (phr.u -> pdf), and SoftKeyView/SoftKeyDef metadata.
 * Verified at build time against classes.dex + classes5.dex by Android D8 with zero reflection.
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

    @Override
    public InputConnection getActiveInputConnection(InputMethodService ims) {
        if (ims instanceof phr) {
            pdf u = ((phr) ims).u;
            if (u != null) {
                InputConnection ic = u.d();
                if (ic != null) return ic;
            }
        }
        return ims != null ? ims.getCurrentInputConnection() : null;
    }

    @Override
    public EditorInfo getActiveEditorInfo(InputMethodService ims) {
        if (ims instanceof phr) {
            pdf u = ((phr) ims).u;
            if (u != null) {
                EditorInfo ei = u.c();
                if (ei != null) return ei;
            }
        }
        return ims != null ? ims.getCurrentInputEditorInfo() : null;
    }

    @Override
    public Object extractSoftKeyDef(View v) {
        return (v instanceof SoftKeyView) ? ((SoftKeyView) v).e : null;
    }

    @Override
    public int extractPrimaryIconResId(Object skdObj, int primaryIconLocId) {
        if (!(skdObj instanceof SoftKeyDef)) return 0;
        SoftKeyDef skd = (SoftKeyDef) skdObj;
        List<?> icons = skd.k;
        if (icons == null || icons.isEmpty()) return 0;
        int[] locs = skd.l;
        if (locs != null) {
            int lim = Math.min(locs.length, icons.size());
            for (int i = 0; i < lim; i++) {
                if (locs[i] == primaryIconLocId) {
                    Object item = icons.get(i);
                    if (item instanceof Integer) {
                        return ((Integer) item).intValue();
                    }
                }
            }
        }
        Object first = icons.get(0);
        return (first instanceof Integer) ? ((Integer) first).intValue() : 0;
    }

    @Override
    public int extractFirstPressKeycode(Object skdObj) {
        if (!(skdObj instanceof SoftKeyDef)) return 0;
        ActionDef act = ((SoftKeyDef) skdObj).g(qae.a);
        if (act == null) return 0;
        List<?> entries = act.f;
        if (entries == null || entries.isEmpty()) return 0;
        Object first = entries.get(0);
        return (first instanceof qbc) ? ((qbc) first).c : 0;
    }

    @Override
    public String extractFirstPressPayload(Object skdObj) {
        if (!(skdObj instanceof SoftKeyDef)) return null;
        ActionDef act = ((SoftKeyDef) skdObj).g(qae.a);
        if (act == null) return null;
        List<?> entries = act.f;
        if (entries == null || entries.isEmpty()) return null;
        Object first = entries.get(0);
        if (first instanceof qbc) {
            Object p = ((qbc) first).e;
            if (p instanceof CharSequence) return p.toString();
        }
        return null;
    }
}
