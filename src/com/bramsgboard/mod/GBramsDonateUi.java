package com.bramsgboard.mod;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.OutputStream;

/**
 * Apple HIG-synchronized MBBank VietQR Donate / Buy-Me-a-Coffee page for GBrams 1.2.5.
 * Renders crisp 120Hz vector VietQR modules dynamically matched to Light/Dark HIG & active
 * keyboard theme accents while guaranteeing high-contrast VietQR/Napas247 scannability.
 */
public final class GBramsDonateUi {
    public static final String BANK_SHORT = "MBBank";
    public static final String BANK_FULL_VI = "MBBank · Ngân hàng Quân đội";
    public static final String BANK_BIN = "970422";
    public static final String ACCOUNT_HOLDER = "NGUYEN QUOC HUNG";
    public static final String ACCOUNT_NUMBER = "89988889993";
    public static final String VIETQR_PAYLOAD =
            "00020101021138570010A000000727012700069704220113VQRQADDIL20100208QRIBFTTA53037045802VN62150107NPS68690800630441FB";

    public static final int QR_SIZE = 41;
    public static final int MBBANK_SAPPHIRE = 0xFF141ED2;
    public static final int MBBANK_RED = 0xFFE6002D;

    public static final String PREF_QR_STYLE_MODE = "gbrams_donate_qr_style";
    public static final String[] QR_STYLE_LABELS_VI = new String[]{
        "Theo giao diện", "Theo chủ đề phím", "MBBank gốc"
    };

    public static final String[] FUEL_CHIP_LABELS_VI = new String[]{
        "☕ Cà phê đen", "🧋 Trà sữa", "🍜 Phở tái lăn"
    };

    public static final String[] FUEL_QUOTES_VI = new String[]{
        "☕ 1 ly cà phê đen = đủ tỉnh táo thức tới 2h sáng dẹp gọn 10 con bug ẩn cho anh em!",
        "🧋 1 ly trà sữa full thạch = buff ngay +120Hz tốc độ ra bản cập nhật mới mượt như bơ!",
        "🍜 1 bát phở bò tái lăn = nguồn năng lượng tối thượng giúp bộ gõ Tiếng Việt bách phát bách trúng!"
    };

    /** Exact 41x41 Version-6 VietQR bitmatrix for MBBank 89988889993 (NGUYEN QUOC HUNG). */
    private static final long[] QR_ROWS = new long[]{
        0x1FD5129917FL, 0x10450ADDB41L, 0x174D1CE865DL, 0x174C00C0D5DL,
        0x174D6D5385DL, 0x104C0179C41L, 0x1FD5555557FL, 0x001EC75F000L,
        0x1B412340F41L, 0x13013333397L, 0x127E6C3E124L, 0x01894835CB0L,
        0x0767DF676C1L, 0x090C92792D7L, 0x15FF94166EBL, 0x088622127DDL,
        0x1C44CA2F88EL, 0x04AEC217EB1L, 0x1AE222F36F9L, 0x020D4F1C41DL,
        0x0F40C242FE7L, 0x0791553339EL, 0x00CE75B6DB6L, 0x02831E718F9L,
        0x154E7A466CFL, 0x0E9091721DCL, 0x1C6DB69B779L, 0x04B50155057L,
        0x01D16D2F48BL, 0x14064917AB2L, 0x1CF1DFBEFC7L, 0x1E32F0187DEL,
        0x1E6E1342DF7L, 0x001F8F33315L, 0x1FCBA1EAB5CL, 0x10438641910L,
        0x1752AB667F3L, 0x1759C67A327L, 0x17482743711L, 0x105D51556D5L,
        0x1FDAE80F538L
    };

    private GBramsDonateUi() {}

    public static boolean isQrDarkModule(int row, int col) {
        if (row < 0 || row >= QR_SIZE || col < 0 || col >= QR_SIZE) return false;
        return ((QR_ROWS[row] >>> (40 - col)) & 1L) != 0L;
    }

    public static boolean isFinderModule(int row, int col) {
        if (row < 0 || row >= QR_SIZE || col < 0 || col >= QR_SIZE) return false;
        return (row < 7 && col < 7) || (row < 7 && col >= 34) || (row >= 34 && col < 7);
    }

    /** EMVCo CRC-16/CCITT-FALSE (polynomial 0x1021, initial value 0xFFFF). */
    public static int computeEmvCrc16(String payloadUpTo6304) {
        if (payloadUpTo6304 == null) return 0;
        int crc = 0xFFFF;
        for (int i = 0, n = payloadUpTo6304.length(); i < n; i++) {
            crc ^= ((payloadUpTo6304.charAt(i) & 0xFF) << 8);
            for (int b = 0; b < 8; b++) {
                if ((crc & 0x8000) != 0) {
                    crc = ((crc << 1) ^ 0x1021) & 0xFFFF;
                } else {
                    crc = (crc << 1) & 0xFFFF;
                }
            }
        }
        return crc;
    }

    public static String formatGroupedAccountNumber(String raw) {
        if (raw == null) return "";
        String digits = raw.trim();
        if (digits.length() == 11) {
            return digits.substring(0, 4) + " " + digits.substring(4, 8) + " " + digits.substring(8);
        }
        return digits;
    }

    public static String getFuelQuote(int idx) {
        int clamped = Math.max(0, Math.min(FUEL_QUOTES_VI.length - 1, idx));
        return FUEL_QUOTES_VI[clamped];
    }

    public static float perceptualLuma(int argb) {
        int r = (argb >>> 16) & 0xFF;
        int g = (argb >>> 8) & 0xFF;
        int b = argb & 0xFF;
        return 0.299f * r + 0.587f * g + 0.114f * b;
    }

    /**
     * Blends any theme accent with a deep midnight ink base and clamps perceptual luminance
     * so even bright yellow/white keyboard themes maintain >= 8.5:1 scannable VietQR contrast.
     */
    public static int clampQrInkColor(int accentArgb, float mixRatio, float maxLuma) {
        int ar = (accentArgb >>> 16) & 0xFF;
        int ag = (accentArgb >>> 8) & 0xFF;
        int ab = accentArgb & 0xFF;
        float inv = 1.0f - mixRatio;
        int r = Math.round(ar * mixRatio + 12f * inv);
        int g = Math.round(ag * mixRatio + 16f * inv);
        int b = Math.round(ab * mixRatio + 28f * inv);
        float luma = 0.299f * r + 0.587f * g + 0.114f * b;
        if (luma > maxLuma && luma > 0.5f) {
            float s = maxLuma / luma;
            r = Math.round(r * s);
            g = Math.round(g * s);
            b = Math.round(b * s);
        }
        r = Math.max(0, Math.min(255, r));
        g = Math.max(0, Math.min(255, g));
        b = Math.max(0, Math.min(255, b));
        return 0xFF000000 | (r << 16) | (g << 8) | b;
    }

    /**
     * Returns {stageBg, moduleInk, finderOuterInk, finderInnerInk} synchronized to Light/Dark HIG
     * and the chosen style mode (0 = HIG UI, 1 = Active Keyboard Theme, 2 = MBBank Original).
     */
    public static int[] resolveQrColors(boolean darkUi, int styleMode, int themeAccentArgb) {
        int stageBg = darkUi ? 0xFFF2F5FC : 0xFFFFFFFF;
        int effAccent;
        if (styleMode == 1) {
            effAccent = themeAccentArgb != 0 ? (themeAccentArgb | 0xFF000000) : (darkUi ? 0xFF0A84FF : 0xFF007AFF);
        } else if (styleMode == 2) {
            effAccent = MBBANK_SAPPHIRE;
        } else {
            effAccent = darkUi ? 0xFF0A84FF : 0xFF007AFF;
        }
        int moduleInk = clampQrInkColor(effAccent, 0.28f, 26f);
        int finderOuter = clampQrInkColor(effAccent, 0.45f, 34f);
        int finderInner = clampQrInkColor(effAccent, 0.72f, 62f);
        return new int[]{stageBg, moduleInk, finderOuter, finderInner};
    }

    public static int resolveActiveThemeAccent(Context ctx, int fallbackBlue) {
        if (ctx == null) return fallbackBlue;
        try {
            if (BramsThemes.isLiquidEngine(ctx)) {
                if (!"off".equals(BramsEffects.getRgbMode(ctx))) {
                    int rgbCol = BramsEffects.getRgbColor(ctx);
                    if ((rgbCol & 0x00FFFFFF) != 0) {
                        return rgbCol | 0xFF000000;
                    }
                }
                return AppleHigUi.IOS_CYAN;
            }
            if (BramsThemes.isMineEngine(ctx)) {
                int mineAcc = GBramsMineTheme.resolveActiveStyle(ctx).accentRgb;
                if ((mineAcc & 0x00FFFFFF) != 0) {
                    return mineAcc | 0xFF000000;
                }
            }
            int[] pal = BramsThemes.resolveActivePalette(ctx);
            if (pal != null && pal.length >= 3) {
                int candidate = pal[2] != 0 ? pal[2] : pal[0];
                if ((candidate & 0x00FFFFFF) != 0) {
                    return candidate | 0xFF000000;
                }
            }
        } catch (Throwable ignore) {}
        return fallbackBlue;
    }

    public static int resolveBadgeAccent(boolean darkUi, int styleMode, int themeAccentArgb) {
        if (styleMode == 2) return darkUi ? 0xFF4C6FFF : MBBANK_SAPPHIRE;
        if (styleMode == 1) {
            float luma = perceptualLuma(themeAccentArgb);
            if (darkUi && luma < 75f) return 0xFF0A84FF;
            if (!darkUi && luma > 190f) return clampQrInkColor(themeAccentArgb, 0.75f, 120f);
            return themeAccentArgb | 0xFF000000;
        }
        return darkUi ? 0xFF0A84FF : 0xFF007AFF;
    }

    public static void drawQrMatrix(Canvas canvas, float left, float top, float boxSizePx, int[] qrColors, Paint paint, RectF rect) {
        if (canvas == null || qrColors == null || qrColors.length < 4 || boxSizePx <= 20f) return;
        int stageBg = qrColors[0];
        int modInk = qrColors[1];
        int eyeOuter = qrColors[2];
        int eyeInner = qrColors[3];

        int quiet = 4;
        int gridTotal = QR_SIZE + quiet * 2; // 49 modules
        int cellPx = Math.max(4, ((int) boxSizePx) / gridTotal);
        int actualGridPx = cellPx * gridTotal;
        float ox = left + (boxSizePx - actualGridPx) * 0.5f;
        float oy = top + (boxSizePx - actualGridPx) * 0.5f;

        paint.setStyle(Paint.Style.FILL);

        // 1. Draw the 3 squircle Finder Patterns (preserving 100% corner homography accuracy)
        float eyeR1 = Math.max(1f, cellPx * 0.35f);
        float eyeR2 = Math.max(1f, cellPx * 0.22f);
        float eyeR3 = Math.max(1f, cellPx * 0.20f);
        int[][] eyes = new int[][]{{0, 0}, {0, 34}, {34, 0}};
        for (int i = 0; i < eyes.length; i++) {
            float ex = ox + (quiet + eyes[i][1]) * cellPx;
            float ey = oy + (quiet + eyes[i][0]) * cellPx;

            paint.setColor(eyeOuter);
            rect.set(ex, ey, ex + 7 * cellPx, ey + 7 * cellPx);
            canvas.drawRoundRect(rect, eyeR1, eyeR1, paint);

            paint.setColor(stageBg);
            rect.set(ex + cellPx, ey + cellPx, ex + 6 * cellPx, ey + 6 * cellPx);
            canvas.drawRoundRect(rect, eyeR2, eyeR2, paint);

            paint.setColor(eyeInner);
            rect.set(ex + 2 * cellPx, ey + 2 * cellPx, ex + 5 * cellPx, ey + 5 * cellPx);
            canvas.drawRoundRect(rect, eyeR3, eyeR3, paint);
        }

        // 2. Draw connected Apple-HIG rounded pill modules
        paint.setColor(modInk);
        float modRad = Math.max(1f, cellPx * 0.34f);
        float half = cellPx * 0.5f;
        for (int r = 0; r < QR_SIZE; r++) {
            for (int c = 0; c < QR_SIZE; c++) {
                if (isFinderModule(r, c) || !isQrDarkModule(r, c)) continue;
                float x0 = ox + (quiet + c) * cellPx;
                float y0 = oy + (quiet + r) * cellPx;
                float x1 = x0 + cellPx;
                float y1 = y0 + cellPx;
                rect.set(x0, y0, x1, y1);
                canvas.drawRoundRect(rect, modRad, modRad, paint);

                if (c + 1 < QR_SIZE && !isFinderModule(r, c + 1) && isQrDarkModule(r, c + 1)) {
                    canvas.drawRect(x0 + half, y0, x1, y1, paint);
                }
                if (c - 1 >= 0 && !isFinderModule(r, c - 1) && isQrDarkModule(r, c - 1)) {
                    canvas.drawRect(x0, y0, x0 + half, y1, paint);
                }
                if (r + 1 < QR_SIZE && !isFinderModule(r + 1, c) && isQrDarkModule(r + 1, c)) {
                    canvas.drawRect(x0, y0 + half, x1, y1, paint);
                }
                if (r - 1 >= 0 && !isFinderModule(r - 1, c) && isQrDarkModule(r - 1, c)) {
                    canvas.drawRect(x0, y0, x1, y0 + half, paint);
                }
            }
        }
    }

    /** Crisp 5-ray capsule star emblem matching MBBank's signature red star mark. */
    public static void drawMbStarEmblem(Canvas canvas, float cx, float cy, float radius, Paint paint, RectF rect) {
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(MBBANK_RED);
        float rayLen = radius * 0.72f;
        float rayW = Math.max(2f, radius * 0.24f);
        float innerOffset = radius * 0.24f;
        for (int i = 0; i < 5; i++) {
            float deg = -90f + i * 72f;
            canvas.save();
            canvas.translate(cx, cy);
            canvas.rotate(deg);
            rect.set(-rayW * 0.5f, -(innerOffset + rayLen), rayW * 0.5f, -innerOffset);
            canvas.drawRoundRect(rect, rayW * 0.5f, rayW * 0.5f, paint);
            canvas.restore();
        }
    }

    public static final class MbStarBadgeView extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private final int pillBg;

        public MbStarBadgeView(Context ctx, int pillBg) {
            super(ctx);
            this.pillBg = pillBg;
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float w = getWidth();
            float h = getHeight();
            if (w <= 0f || h <= 0f) return;
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(pillBg);
            rect.set(0f, 0f, w, h);
            canvas.drawRoundRect(rect, w * 0.26f, h * 0.26f, paint);
            drawMbStarEmblem(canvas, w * 0.5f, h * 0.52f, Math.min(w, h) * 0.36f, paint, rect);
        }
    }

    public static final class HigQrView extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private final float dp;
        private boolean darkUi;
        private int[] qrColors;

        public HigQrView(Context ctx, float dp, boolean darkUi, int[] qrColors) {
            super(ctx);
            this.dp = dp;
            this.darkUi = darkUi;
            this.qrColors = qrColors;
        }

        public void updateColors(boolean darkUi, int[] nextColors) {
            this.darkUi = darkUi;
            this.qrColors = nextColors;
            invalidate();
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            int maxSide = Math.round(256f * dp);
            int availW = MeasureSpec.getSize(widthMeasureSpec);
            int side = availW > 0 ? Math.min(availW, maxSide) : maxSide;
            side = Math.max(Math.round(196f * dp), side);
            setMeasuredDimension(side, side);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float w = getWidth();
            float h = getHeight();
            if (w <= 0f || h <= 0f || qrColors == null) return;
            float side = Math.min(w, h);
            float ox = (w - side) * 0.5f;
            float oy = (h - side) * 0.5f;
            float corner = 18f * dp;

            paint.setStyle(Paint.Style.FILL);
            paint.setColor(qrColors[0]);
            rect.set(ox, oy, ox + side, oy + side);
            canvas.drawRoundRect(rect, corner, corner, paint);

            drawQrMatrix(canvas, ox, oy, side, qrColors, paint, rect);

            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(Math.max(1f, 0.8f * dp));
            paint.setColor(darkUi ? 0x38FFFFFF : 0x1E0E245C);
            float inset = 0.5f * dp;
            rect.set(ox + inset, oy + inset, ox + side - inset, oy + side - inset);
            canvas.drawRoundRect(rect, corner, corner, paint);
        }
    }

    public static boolean copyAccountNumber(Context ctx) {
        if (ctx == null) return false;
        try {
            ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm == null) return false;
            cm.setPrimaryClip(ClipData.newPlainText("MBBank STK", ACCOUNT_NUMBER));
            return true;
        } catch (Throwable ignore) {
            return false;
        }
    }

    /**
     * Renders a crisp 980x1260 HIG VietQR Pass PNG and saves directly into MediaStore Pictures/GBrams
     * (zero extra storage permissions required on Android 10+ / API 29+).
     */
    public static boolean saveQrCardToGallery(Context ctx, boolean darkUi, int styleMode, int themeAccentArgb) {
        if (ctx == null) return false;
        Bitmap bmp = null;
        OutputStream os = null;
        try {
            int W = 980;
            int H = 1260;
            bmp = Bitmap.createBitmap(W, H, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(bmp);
            Paint pt = new Paint(Paint.ANTI_ALIAS_FLAG);
            RectF rf = new RectF();

            int[] qrCols = resolveQrColors(false, styleMode, themeAccentArgb);
            int badgeAccent = resolveBadgeAccent(false, styleMode, themeAccentArgb);

            // Outer soft Apple HIG backdrop
            c.drawColor(darkUi ? 0xFF101218 : 0xFFF2F4F9);

            // Inner white VietQR Wallet card
            pt.setStyle(Paint.Style.FILL);
            pt.setColor(0xFFFFFFFF);
            rf.set(48f, 48f, W - 48f, H - 48f);
            c.drawRoundRect(rf, 44f, 44f, pt);

            // Header tint band
            pt.setColor(0xFFF3F7FF);
            rf.set(48f, 48f, W - 48f, 236f);
            c.drawRoundRect(rf, 44f, 44f, pt);
            c.drawRect(48f, 180f, W - 48f, 236f, pt);

            // MBBank star + account header
            drawMbStarEmblem(c, 132f, 144f, 44f, pt, rf);

            pt.setColor(badgeAccent);
            pt.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            pt.setTextSize(30f);
            c.drawText(ACCOUNT_HOLDER, 198f, 130f, pt);

            pt.setColor(0xFF111827);
            pt.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
            pt.setTextSize(44f);
            c.drawText(ACCOUNT_NUMBER, 198f, 186f, pt);

            // 784x784 (16px/module * 49) high-density QR code
            float qrBox = 784f;
            float qrLeft = (W - qrBox) * 0.5f;
            float qrTop = 264f;
            drawQrMatrix(c, qrLeft, qrTop, qrBox, qrCols, pt, rf);

            // Footer: MBBank · VietQR · Napas 247 + GBrams signature
            pt.setColor(MBBANK_RED);
            pt.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
            pt.setTextSize(30f);
            c.drawText("VIETQR", 108f, 1118f, pt);

            pt.setColor(0xFF1E3A8A);
            c.drawText(" · napas 247 · MBBank", 224f, 1118f, pt);

            pt.setColor(0xFF6B7280);
            pt.setTypeface(Typeface.create("sans-serif", Typeface.NORMAL));
            pt.setTextSize(24f);
            c.drawText("GBrams " + AppleHigUi.GBRAMS_VERSION + " — Cảm ơn bạn đã tiếp thêm caffeine!", 108f, 1166f, pt);

            ContentResolver cr = ctx.getContentResolver();
            ContentValues cv = new ContentValues();
            String fileName = "GBrams-MBBank-" + ACCOUNT_NUMBER + "-" + (System.currentTimeMillis() / 1000L) + ".png";
            cv.put(MediaStore.Images.Media.DISPLAY_NAME, fileName);
            cv.put(MediaStore.Images.Media.MIME_TYPE, "image/png");
            if (Build.VERSION.SDK_INT >= 29) {
                cv.put(MediaStore.Images.Media.RELATIVE_PATH, Environment.DIRECTORY_PICTURES + "/GBrams");
                cv.put(MediaStore.Images.Media.IS_PENDING, 1);
            }
            Uri uri = cr.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, cv);
            if (uri == null) return false;
            os = cr.openOutputStream(uri);
            if (os == null) return false;
            boolean ok = bmp.compress(Bitmap.CompressFormat.PNG, 100, os);
            os.flush();
            try { os.close(); os = null; } catch (Throwable ignore) {}
            if (Build.VERSION.SDK_INT >= 29) {
                ContentValues done = new ContentValues();
                done.put(MediaStore.Images.Media.IS_PENDING, 0);
                cr.update(uri, done, null, null);
            }
            return ok;
        } catch (Throwable ignore) {
            return false;
        } finally {
            if (os != null) {
                try { os.close(); } catch (Throwable ignore) {}
            }
            if (bmp != null) {
                try { bmp.recycle(); } catch (Throwable ignore) {}
            }
        }
    }

    public static void populateDonatePage(final BramsSettingsActivity act, final LinearLayout host) {
        if (act == null || host == null) return;
        final AppleHigUi.HigPalette p = act.hig;
        final SharedPreferences sp = BramsPrefs.get(act);
        final int themeAccent = resolveActiveThemeAccent(act, p.blue);
        final int[] curStyleMode = new int[]{
            sp != null ? Math.max(0, Math.min(2, sp.getInt(PREF_QR_STYLE_MODE, 0))) : 0
        };

        // 1. HERO HUMOR CARD ("Trạm Tiếp Caffeine Cho Tác Giả")
        LinearLayout heroCard = AppleHigUi.createInsetCard(p);
        heroCard.setPadding(p.px(16f), p.px(16f), p.px(16f), p.px(15f));

        LinearLayout heroHead = new LinearLayout(act);
        heroHead.setOrientation(LinearLayout.HORIZONTAL);
        heroHead.setGravity(Gravity.CENTER_VERTICAL);

        FrameLayout coffeeBadge = AppleHigUi.createSquircleBadge(p, AppleHigUi.IOS_ORANGE, AppleHigUi.ICON_COFFEE);
        LinearLayout.LayoutParams cblp = new LinearLayout.LayoutParams(p.px(36f), p.px(36f));
        cblp.rightMargin = p.px(12f);
        heroHead.addView(coffeeBadge, cblp);

        LinearLayout heroTitleCol = new LinearLayout(act);
        heroTitleCol.setOrientation(LinearLayout.VERTICAL);
        heroTitleCol.addView(AppleHigUi.label(act, "Trạm Tiếp Caffeine Cho Tác Giả", 17f, p.label, 2));
        TextView heroTag = AppleHigUi.label(
                act, "App 0đ · 0 quảng cáo · Chạy bằng đam mê & cà phê đen", 12.5f, p.secondaryLabel, 0);
        heroTag.setPadding(0, p.px(2f), 0, 0);
        heroTitleCol.addView(heroTag);
        heroHead.addView(heroTitleCol, new LinearLayout.LayoutParams(0, AppleHigUi.WRAP, 1f));
        heroCard.addView(heroHead, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));

        TextView story = AppleHigUi.label(
                act,
                "GBrams hoàn toàn miễn phí, không thu thập dữ liệu và tự ngủ đông 0% pin khi đóng bàn phím — chỉ có tác giả là thức đêm gõ code bằng cà phê. Nếu bàn phím giúp bạn nhắn tin mượt hơn, tán crush dính hơn hay chat sếp đỡ sai chính tả hơn, mời tác giả một ly tiếp sức nhé!",
                13.5f,
                p.label,
                0);
        story.setLineSpacing(p.px(2.5f), 1.0f);
        story.setPadding(0, p.px(12f), 0, p.px(12f));
        heroCard.addView(story, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));

        // Interactive playful fuel menu
        final TextView quoteBox = AppleHigUi.label(act, getFuelQuote(0), 12.5f, p.secondaryLabel, 0);
        quoteBox.setLineSpacing(p.px(2f), 1.0f);
        quoteBox.setPadding(p.px(12f), p.px(9f), p.px(12f), p.px(9f));
        GradientDrawable quoteBg = new GradientDrawable();
        quoteBg.setCornerRadius(p.dp * 10f);
        quoteBg.setColor(p.dark ? 0xFF262629 : 0xFFF4F5F9);
        quoteBox.setBackground(quoteBg);

        LinearLayout fuelSeg = AppleHigUi.createSegmentedControl(
                p,
                FUEL_CHIP_LABELS_VI,
                0,
                new AppleHigUi.SegmentListener() {
                    @Override
                    public void onSelect(int index) {
                        quoteBox.setText(getFuelQuote(index));
                    }
                });
        fuelSeg.setTag("gbrams_no_tab_swipe");
        heroCard.addView(fuelSeg, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));

        LinearLayout.LayoutParams qlp = new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP);
        qlp.topMargin = p.px(9f);
        heroCard.addView(quoteBox, qlp);

        LinearLayout.LayoutParams hclp = new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP);
        hclp.topMargin = p.px(8f);
        hclp.bottomMargin = p.px(4f);
        host.addView(heroCard, hclp);

        // 2. APPLE HIG SYNCHRONIZED VIETQR WALLET PASS CARD
        AppleHigUi.addSectionHeader(p, host, "Mã VietQR đồng bộ giao diện");
        LinearLayout qrCard = AppleHigUi.createInsetCard(p);
        qrCard.setPadding(p.px(16f), p.px(14f), p.px(16f), p.px(16f));

        // 2a. Bank Pass Header (MBBank Vector Star + VietQR 24/7 Pill)
        LinearLayout bankHeader = new LinearLayout(act);
        bankHeader.setOrientation(LinearLayout.HORIZONTAL);
        bankHeader.setGravity(Gravity.CENTER_VERTICAL);

        MbStarBadgeView mbBadge = new MbStarBadgeView(act, p.dark ? 0xFF2A1D24 : 0xFFFFEEF2);
        LinearLayout.LayoutParams mblp = new LinearLayout.LayoutParams(p.px(34f), p.px(34f));
        mblp.rightMargin = p.px(10f);
        bankHeader.addView(mbBadge, mblp);

        LinearLayout bankTextCol = new LinearLayout(act);
        bankTextCol.setOrientation(LinearLayout.VERTICAL);
        final TextView bankNameTv = AppleHigUi.label(act, BANK_FULL_VI, 14.5f, p.label, 1);
        bankTextCol.addView(bankNameTv);
        TextView bankSubTv = AppleHigUi.label(act, "Chuyển khoản nhanh Napas 247", 12f, p.secondaryLabel, 0);
        bankTextCol.addView(bankSubTv);
        bankHeader.addView(bankTextCol, new LinearLayout.LayoutParams(0, AppleHigUi.WRAP, 1f));

        final TextView vietQrPill = AppleHigUi.label(act, "VietQR", 11.5f, p.blue, 2);
        vietQrPill.setPadding(p.px(9f), p.px(4f), p.px(9f), p.px(4f));
        final GradientDrawable vqPillBg = new GradientDrawable();
        vqPillBg.setCornerRadius(p.dp * 8f);
        vietQrPill.setBackground(vqPillBg);
        bankHeader.addView(vietQrPill, new LinearLayout.LayoutParams(AppleHigUi.WRAP, AppleHigUi.WRAP));

        qrCard.addView(bankHeader, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));

        // 2b. 3-Way QR Theme Synchronization Selector ("Theo giao diện" / "Theo chủ đề phím" / "MBBank gốc")
        LinearLayout syncWrap = new LinearLayout(act);
        syncWrap.setOrientation(LinearLayout.VERTICAL);
        syncWrap.setPadding(0, p.px(12f), 0, p.px(14f));
        final HigQrView qrView = new HigQrView(
                act, p.dp, p.dark, resolveQrColors(p.dark, curStyleMode[0], themeAccent));

        final GradientDrawable saveBtnBg = new GradientDrawable();
        saveBtnBg.setCornerRadius(p.dp * 12f);

        final Runnable applyQrPalette = new Runnable() {
            @Override
            public void run() {
                int mode = curStyleMode[0];
                qrView.updateColors(p.dark, resolveQrColors(p.dark, mode, themeAccent));
                int accentCol = resolveBadgeAccent(p.dark, mode, themeAccent);
                vietQrPill.setTextColor(accentCol);
                vqPillBg.setColor((accentCol & 0x00FFFFFF) | (p.dark ? 0x2E000000 : 0x16000000));
                saveBtnBg.setColor(accentCol);
            }
        };

        LinearLayout styleSeg = AppleHigUi.createSegmentedControl(
                p,
                QR_STYLE_LABELS_VI,
                curStyleMode[0],
                new AppleHigUi.SegmentListener() {
                    @Override
                    public void onSelect(int index) {
                        curStyleMode[0] = index;
                        if (sp != null) {
                            sp.edit().putInt(PREF_QR_STYLE_MODE, index).apply();
                        }
                        applyQrPalette.run();
                    }
                });
        styleSeg.setTag("gbrams_no_tab_swipe");
        syncWrap.addView(styleSeg, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));
        qrCard.addView(syncWrap, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));

        // 2c. Centered Vector VietQR Stage
        LinearLayout qrCenterBox = new LinearLayout(act);
        qrCenterBox.setOrientation(LinearLayout.VERTICAL);
        qrCenterBox.setGravity(Gravity.CENTER_HORIZONTAL);
        qrCenterBox.addView(qrView, new LinearLayout.LayoutParams(AppleHigUi.WRAP, AppleHigUi.WRAP));
        qrCard.addView(qrCenterBox, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));

        // 2d. Account Holder & Tap-to-Copy STK Strip
        LinearLayout acctBox = new LinearLayout(act);
        acctBox.setOrientation(LinearLayout.VERTICAL);
        acctBox.setGravity(Gravity.CENTER_HORIZONTAL);
        acctBox.setPadding(p.px(12f), p.px(14f), p.px(12f), p.px(12f));
        GradientDrawable acctBg = new GradientDrawable();
        acctBg.setCornerRadius(p.dp * 14f);
        acctBg.setColor(p.dark ? 0xFF26262A : 0xFFF4F6FB);
        acctBox.setBackground(acctBg);

        TextView holderTv = AppleHigUi.label(act, ACCOUNT_HOLDER, 13f, p.secondaryLabel, 2);
        holderTv.setLetterSpacing(0.06f);
        acctBox.addView(holderTv, new LinearLayout.LayoutParams(AppleHigUi.WRAP, AppleHigUi.WRAP));

        final TextView stkTv = AppleHigUi.label(
                act, formatGroupedAccountNumber(ACCOUNT_NUMBER), 22f, p.label, 2);
        stkTv.setLetterSpacing(0.03f);
        stkTv.setPadding(0, p.px(3f), 0, p.px(2f));
        acctBox.addView(stkTv, new LinearLayout.LayoutParams(AppleHigUi.WRAP, AppleHigUi.WRAP));

        final TextView stkHintTv = AppleHigUi.label(
                act, "Chạm để sao chép số tài khoản MBBank", 12f, p.secondaryLabel, 0);
        acctBox.addView(stkHintTv, new LinearLayout.LayoutParams(AppleHigUi.WRAP, AppleHigUi.WRAP));

        LinearLayout.LayoutParams ablp = new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP);
        ablp.topMargin = p.px(14f);
        ablp.bottomMargin = p.px(12f);
        qrCard.addView(acctBox, ablp);

        // 2e. Action Buttons: "Sao chép STK" + "Lưu ảnh QR" (auto-stacks on large font / narrow displays)
        DisplayMetrics dm = act.getResources().getDisplayMetrics();
        float fontScale = act.getResources().getConfiguration() != null
                ? act.getResources().getConfiguration().fontScale
                : 1.0f;
        boolean stackBtns = GBramsUpdater.shouldStackPopupButtons(dm.widthPixels, p.dp, fontScale);

        LinearLayout btnRow = new LinearLayout(act);
        btnRow.setOrientation(stackBtns ? LinearLayout.VERTICAL : LinearLayout.HORIZONTAL);

        final TextView copyBtn = AppleHigUi.label(act, "Sao chép STK", 14.5f, p.label, 1);
        copyBtn.setGravity(Gravity.CENTER);
        copyBtn.setPadding(p.px(14f), p.px(12f), p.px(14f), p.px(12f));
        GradientDrawable copyBg = new GradientDrawable();
        copyBg.setCornerRadius(p.dp * 12f);
        copyBg.setColor(p.tertiary);
        copyBtn.setBackground(copyBg);

        final Runnable doCopyStk = new Runnable() {
            @Override
            public void run() {
                BramsSound.playFx(act, BramsSound.FX_SWITCH);
                if (copyAccountNumber(act)) {
                    copyBtn.setText("Đã chép STK ✓");
                    stkHintTv.setText("Đã chép " + ACCOUNT_NUMBER + " vào bảng nhớ tạm ✓");
                    stkHintTv.setTextColor(p.green);
                    Toast.makeText(
                            act,
                            "Đã chép STK " + ACCOUNT_NUMBER + " — Đa tạ nhà tài trợ vàng trong làng gõ phím!",
                            Toast.LENGTH_SHORT).show();
                }
            }
        };
        copyBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                doCopyStk.run();
            }
        });
        acctBox.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                doCopyStk.run();
            }
        });
        qrView.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                doCopyStk.run();
            }
        });

        final TextView saveBtn = AppleHigUi.label(act, "Lưu ảnh QR", 14.5f, 0xFFFFFFFF, 1);
        saveBtn.setGravity(Gravity.CENTER);
        saveBtn.setPadding(p.px(14f), p.px(12f), p.px(14f), p.px(12f));
        saveBtn.setBackground(saveBtnBg);
        saveBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                BramsSound.playFx(act, BramsSound.FX_SWITCH);
                boolean saved = saveQrCardToGallery(act, p.dark, curStyleMode[0], themeAccent);
                if (saved) {
                    saveBtn.setText("Đã lưu vào Ảnh ✓");
                    Toast.makeText(
                            act,
                            "Đã lưu ảnh QR vào Thư viện — mở app ngân hàng chọn ảnh là quét cái rẹt!",
                            Toast.LENGTH_LONG).show();
                } else {
                    copyAccountNumber(act);
                    Toast.makeText(
                            act,
                            "Đã chép thẳng STK " + ACCOUNT_NUMBER + " vào bộ nhớ tạm để bạn dán nhanh!",
                            Toast.LENGTH_SHORT).show();
                }
            }
        });

        applyQrPalette.run();

        if (stackBtns) {
            LinearLayout.LayoutParams lp1 = new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP);
            lp1.bottomMargin = p.px(8f);
            btnRow.addView(copyBtn, lp1);
            btnRow.addView(saveBtn, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));
        } else {
            LinearLayout.LayoutParams lp1 = new LinearLayout.LayoutParams(0, AppleHigUi.WRAP, 1f);
            lp1.rightMargin = p.px(8f);
            btnRow.addView(copyBtn, lp1);
            btnRow.addView(saveBtn, new LinearLayout.LayoutParams(0, AppleHigUi.WRAP, 1f));
        }
        qrCard.addView(btnRow, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));

        AppleHigUi.mountInsetCard(p, host, qrCard);
        AppleHigUi.addSectionFooter(
                p,
                host,
                "Cam kết 3 không: Không quảng cáo · Không khoá tính năng đòi phí · Không buồn nếu bạn chỉ ghé ngắm mã QR cho vui rồi bấm quay ra. Chúc bạn gõ phím 120Hz bách phát bách trúng!");
    }
}
