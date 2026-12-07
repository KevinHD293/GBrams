package com.bramsgboard.mod;

import android.content.Context;
import android.content.ContextWrapper;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.AssetManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.os.Build;
import android.util.DisplayMetrics;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/**
 * Wraps Gboard's Context so transplanted com.brams.orig.{L1,N1,P1} classes resolve all 0x7f
 * Brams resource IDs (murals, ic_k_* vector icons, custom_*, google_sans_flex.ttf) directly
 * from assets/brams_res.apk while preserving live screen density & UI night mode safely.
 */
public final class BramsResContext extends ContextWrapper {
    private static final String ASSET_NAME = "brams_res.apk";
    private static final String EXTRACTED_NAME = "brams_res_1520_v2.apk";
    private static final String BRAND_FONT_ENTRY = "res/font/google_sans_flex.ttf";
    private static final String EXTRACTED_FONT_NAME = "google_sans_flex_1520.ttf";

    private static volatile Resources sBaseBramsRes;
    private static volatile Typeface sBrandTypeface;
    private static volatile Typeface sBrandTf500;
    private static volatile Typeface sBrandTf600;
    private static volatile Typeface sSystemTf400;
    private static volatile Typeface sSystemTf500;
    private static volatile Typeface sSystemTf600;
    private static volatile boolean sGlobalsInitialized;
    private static int sLastNightMask = -1;
    private static int sLastDensityDpi = -1;

    private final Resources mResources;
    private Resources.Theme mTheme;

    private BramsResContext(Context base, Resources res) {
        super(base);
        this.mResources = res;
    }

    public static Context wrap(Context base) {
        if (base == null) return null;
        if (base instanceof BramsResContext) {
            syncConfigurationIfNeeded(((BramsResContext) base).getBaseContext());
            return base;
        }
        initBramsGlobals(base);
        Resources bramsRes = obtainBramsResources(base);
        if (bramsRes == null) {
            return base;
        }
        syncConfigurationIfNeeded(base);
        return new BramsResContext(base, bramsRes);
    }

    /**
     * Thread-safe & idempotent configuration sync: never mutates native AssetManager ResTable_config
     * unless night mode or densityDpi actually changed!
     */
    public static void syncConfigurationIfNeeded(Context base) {
        syncConfigurationIfNeeded(base, null);
    }

    public static void syncConfigurationIfNeeded(Context base, Configuration overrideCfg) {
        if (base == null) return;
        Resources bramsRes = sBaseBramsRes;
        if (bramsRes == null) return;
        try {
            Resources src = base.getResources();
            Configuration cfg = overrideCfg != null ? overrideCfg : src.getConfiguration();
            DisplayMetrics dm = src.getDisplayMetrics();
            int night = cfg.uiMode & Configuration.UI_MODE_NIGHT_MASK;
            int dpi = dm.densityDpi;
            if (night == sLastNightMask && dpi == sLastDensityDpi) {
                return;
            }
            synchronized (BramsResContext.class) {
                if (night != sLastNightMask || dpi != sLastDensityDpi) {
                    bramsRes.updateConfiguration(cfg, dm);
                    sLastNightMask = night;
                    sLastDensityDpi = dpi;
                }
            }
        } catch (Throwable ignore) {}
    }

    public static void initBramsGlobals(Context ctx) {
        if (ctx == null) return;
        Context app = ctx.getApplicationContext();
        if (app == null) app = ctx;
        if (com.brams.orig.L1.q0.Z2 == null) {
            com.brams.orig.L1.q0.Z2 = app;
        }
        if (!sGlobalsInitialized) {
            synchronized (BramsResContext.class) {
                if (!sGlobalsInitialized) {
                    try {
                        Context dp = app;
                        if (Build.VERSION.SDK_INT >= 24) {
                            Context c = app.createDeviceProtectedStorageContext();
                            if (c != null) dp = c;
                        }
                        File texDir = new File(dp.getCacheDir(), "brams_textures");
                        if (!texDir.exists()) texDir.mkdirs();
                        com.brams.orig.L1.S0.g = texDir;
                    } catch (Throwable ignore) {}
                    sGlobalsInitialized = true;
                }
            }
        }
    }

    public static void setBrandTypefaceForTest(Typeface tf) {
        synchronized (BramsResContext.class) {
            sBrandTypeface = tf;
            sBrandTf500 = null;
            sBrandTf600 = null;
        }
    }

    public static Typeface getBrandTypeface(Context ctx) {
        if (sBrandTypeface != null) return sBrandTypeface;
        synchronized (BramsResContext.class) {
            if (sBrandTypeface != null) return sBrandTypeface;
            if (ctx != null) {
                try {
                    File fontFile = ensureExtractedBrandFont(ctx);
                    if (fontFile != null && fontFile.exists() && fontFile.length() > 10000L) {
                        Typeface fromFile = Typeface.createFromFile(fontFile);
                        if (fromFile != null) {
                            sBrandTypeface = fromFile;
                            return fromFile;
                        }
                    }
                } catch (Throwable ignore) {}
                try {
                    Context wrapped = wrap(ctx);
                    Typeface tf = com.brams.orig.V0.k.a(wrapped);
                    if (tf != null) {
                        sBrandTypeface = tf;
                        return tf;
                    }
                } catch (Throwable ignore) {}
            }
            sBrandTypeface = Typeface.create("sans-serif", Typeface.NORMAL);
            return sBrandTypeface;
        }
    }

    public static Typeface resolveKeyboardTypeface(Context ctx, boolean useSystemFont, int weight) {
        if (useSystemFont) {
            return resolveSystemTypefaceForWeight(weight);
        }
        return resolveBrandTypefaceForWeight(ctx, weight);
    }

    private static Typeface resolveBrandTypefaceForWeight(Context ctx, int weight) {
        Typeface base = getBrandTypeface(ctx);
        if (weight <= 450) {
            return base;
        }
        if (weight <= 550) {
            Typeface m = sBrandTf500;
            if (m != null) return m;
            synchronized (BramsResContext.class) {
                if (sBrandTf500 != null) return sBrandTf500;
                Typeface created = (Build.VERSION.SDK_INT >= 28)
                        ? Typeface.create(base, 500, false)
                        : Typeface.create(base, Typeface.NORMAL);
                sBrandTf500 = created != null ? created : base;
                return sBrandTf500;
            }
        }
        Typeface s = sBrandTf600;
        if (s != null) return s;
        synchronized (BramsResContext.class) {
            if (sBrandTf600 != null) return sBrandTf600;
            Typeface created = (Build.VERSION.SDK_INT >= 28)
                    ? Typeface.create(base, 600, false)
                    : Typeface.create(base, Typeface.BOLD);
            sBrandTf600 = created != null ? created : base;
            return sBrandTf600;
        }
    }

    private static Typeface resolveSystemTypefaceForWeight(int weight) {
        if (weight <= 450) {
            Typeface r = sSystemTf400;
            if (r != null) return r;
            synchronized (BramsResContext.class) {
                if (sSystemTf400 != null) return sSystemTf400;
                Typeface base = Typeface.SANS_SERIF != null
                        ? Typeface.SANS_SERIF
                        : Typeface.create("sans-serif", Typeface.NORMAL);
                sSystemTf400 = base != null ? base : Typeface.DEFAULT;
                return sSystemTf400;
            }
        }
        if (weight <= 550) {
            Typeface m = sSystemTf500;
            if (m != null) return m;
            synchronized (BramsResContext.class) {
                if (sSystemTf500 != null) return sSystemTf500;
                Typeface med = Typeface.create("sans-serif-medium", Typeface.NORMAL);
                if (med == null) {
                    med = resolveSystemTypefaceForWeight(400);
                }
                sSystemTf500 = med;
                return sSystemTf500;
            }
        }
        Typeface s = sSystemTf600;
        if (s != null) return s;
        synchronized (BramsResContext.class) {
            if (sSystemTf600 != null) return sSystemTf600;
            Typeface base = resolveSystemTypefaceForWeight(400);
            Typeface semi = (Build.VERSION.SDK_INT >= 28)
                    ? Typeface.create(base, 600, false)
                    : Typeface.create("sans-serif-medium", Typeface.BOLD);
            sSystemTf600 = semi != null ? semi : base;
            return sSystemTf600;
        }
    }

    private static File ensureExtractedBrandFont(Context ctx) {
        try {
            File apkFile = ensureExtractedApk(ctx);
            if (apkFile == null || !apkFile.exists()) return null;
            File dir = apkFile.getParentFile();
            File dst = new File(dir, EXTRACTED_FONT_NAME);
            if (dst.exists() && dst.length() > 10000L) {
                return dst;
            }
            File tmp = new File(dir, EXTRACTED_FONT_NAME + ".tmp");
            if (tmp.exists()) tmp.delete();
            ZipFile zf = new ZipFile(apkFile);
            try {
                ZipEntry ze = zf.getEntry(BRAND_FONT_ENTRY);
                if (ze == null) return null;
                InputStream in = zf.getInputStream(ze);
                try {
                    FileOutputStream out = new FileOutputStream(tmp);
                    try {
                        byte[] buf = new byte[16384];
                        int n;
                        while ((n = in.read(buf)) > 0) {
                            out.write(buf, 0, n);
                        }
                        out.flush();
                    } finally {
                        out.close();
                    }
                } finally {
                    in.close();
                }
            } finally {
                zf.close();
            }
            if (dst.exists()) dst.delete();
            if (!tmp.renameTo(dst)) return null;
            dst.setReadOnly();
            return dst;
        } catch (Throwable ignore) {
            return null;
        }
    }

    private static Resources obtainBramsResources(Context ctx) {
        if (sBaseBramsRes != null) return sBaseBramsRes;
        synchronized (BramsResContext.class) {
            if (sBaseBramsRes != null) return sBaseBramsRes;
            try {
                File apkFile = ensureExtractedApk(ctx);
                if (apkFile != null && apkFile.exists()) {
                    String path = apkFile.getAbsolutePath();
                    PackageManager pm = ctx.getPackageManager();
                    if (pm != null) {
                        PackageInfo pi = pm.getPackageArchiveInfo(path, 0);
                        ApplicationInfo ai = (pi != null && pi.applicationInfo != null) ? pi.applicationInfo : new ApplicationInfo();
                        ai.sourceDir = path;
                        ai.publicSourceDir = path;
                        Resources r = pm.getResourcesForApplication(ai);
                        if (r != null) {
                            sBaseBramsRes = r;
                            return r;
                        }
                    }
                    AssetManager am = AssetManager.class.newInstance();
                    AssetManager.class.getMethod("addAssetPath", String.class).invoke(am, path);
                    Resources baseRes = ctx.getResources();
                    Resources r2 = new Resources(am, baseRes.getDisplayMetrics(), baseRes.getConfiguration());
                    sBaseBramsRes = r2;
                    return r2;
                }
            } catch (Throwable ignore) {}
            return null;
        }
    }

    private static File ensureExtractedApk(Context ctx) {
        try {
            Context app = ctx.getApplicationContext();
            if (app == null) app = ctx;
            Context storage = app;
            if (Build.VERSION.SDK_INT >= 24) {
                Context dp = app.createDeviceProtectedStorageContext();
                if (dp != null) storage = dp;
            }
            File dir = storage.getFilesDir();
            if (!dir.exists()) dir.mkdirs();
            File dst = new File(dir, EXTRACTED_NAME);
            if (dst.exists() && dst.length() > 100000) {
                dst.setReadOnly();
                return dst;
            }
            File tmp = new File(dir, EXTRACTED_NAME + ".tmp");
            if (tmp.exists()) tmp.delete();
            InputStream in = ctx.getAssets().open(ASSET_NAME);
            try {
                FileOutputStream out = new FileOutputStream(tmp);
                try {
                    byte[] buf = new byte[16384];
                    int n;
                    while ((n = in.read(buf)) > 0) {
                        out.write(buf, 0, n);
                    }
                    out.flush();
                } finally {
                    out.close();
                }
            } finally {
                in.close();
            }
            if (dst.exists()) dst.delete();
            if (!tmp.renameTo(dst)) {
                return null;
            }
            dst.setReadOnly();
            return dst;
        } catch (Throwable ignore) {
            return null;
        }
    }

    @Override
    public Resources getResources() {
        return mResources != null ? mResources : super.getResources();
    }

    @Override
    public AssetManager getAssets() {
        return mResources != null ? mResources.getAssets() : super.getAssets();
    }

    @Override
    public Resources.Theme getTheme() {
        if (mResources == null) return super.getTheme();
        if (mTheme == null) {
            // Never call setTo(baseTheme) across separate AssetManagers (brams_res.apk vs Gboard APK)!
            mTheme = mResources.newTheme();
        }
        return mTheme;
    }
}
