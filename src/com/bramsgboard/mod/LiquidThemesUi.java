package com.bramsgboard.mod;

import android.app.Dialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Process;
import android.os.SystemClock;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import com.liquidglass.kb.LiquidBridge;
import com.liquidglass.kb.Prefs;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Appearance Settings for the Liquid Glass engine in Tab 1 ("Giao diện").
 * - Pinned full-keyboard preview renders on the authentic LiquidGboard 18.6.3 5-blob backdrop &
 *   refractive glass stage (never wrapped in an opaque Apple HIG card) so users clearly see the
 *   live Liquid Glass refraction, frost, dispersion, depth, rim & jelly physics.
 * - Lighting & RGB LED settings are deduplicated out of Liquid and owned 100% by Tab 3 ("Ánh sáng").
 */
public final class LiquidThemesUi {
    private static final int MATCH = -1;
    private static final int WRAP = -2;

    /** Exact 8 fine-tune sliders from com.liquidglass.kb.Prefs. */
    public static final String[] GLASS_SLIDERS = {
        Prefs.REFRACTION,
        Prefs.THICKNESS,
        Prefs.DEPTH,
        Prefs.DISPERSION,
        Prefs.FROST,
        Prefs.TINT,
        Prefs.EDGE,
        Prefs.JELLY
    };

    private static final String DEFAULT_LONG_EDIT_MAP = "a=1,c=4,x=3,v=5,z=2,y=6";
    private static final String[] ACTION_NAMES_VI = {
        "Không gán",
        "Chọn tất cả (Select All)",
        "Hoàn tác (Undo)",
        "Cắt (Cut)",
        "Sao chép (Copy)",
        "Dán (Paste)",
        "Làm lại (Redo)"
    };

    private LiquidThemesUi() {}

    public static boolean shouldUseOpaqueHigPreviewCard() {
        return false;
    }

    public static boolean hasInlineRgbLightingSection() {
        return false;
    }

    public static int resolveLiquidStageBaseColor(boolean dark) {
        return dark ? 0xFF0B0D12 : 0xFFF1F3F7;
    }

    /**
     * Maps Liquid optical settings into live preview render factors:
     * [0]=lensBulge, [1]=frostFactor, [2]=rimFactor, [3]=dispersionFactor,
     * [4]=depthFactor, [5]=jellyFactor, [6]=tintFactor, [7]=thickFactor.
     */
    public static float[] computePreviewGlassParams(
            boolean glassOn,
            boolean keyGlass,
            int refraction,
            int thickness,
            int depth,
            int dispersion,
            int frost,
            int tint,
            int edge,
            int jelly) {
        float j = clamp01(jelly / 100f);
        if (!glassOn) {
            return new float[]{1.0f, 0.0f, 0.0f, 0.0f, 0.0f, j, 1.0f, 0.0f};
        }
        float refr = keyGlass ? (1.06f + clamp01(refraction / 100f) * 0.34f) : 1.0f;
        float fr = 0.10f + clamp01(frost / 100f) * 0.82f;
        float rm = 0.18f + clamp01(edge / 100f) * 0.82f;
        float disp = keyGlass ? clamp01(dispersion / 100f) : 0.0f;
        float dep = 0.08f + clamp01(depth / 100f) * 0.92f;
        float tn = 0.14f + clamp01(tint / 100f) * 0.86f;
        float th = 0.18f + clamp01(thickness / 100f) * 0.82f;
        return new float[]{refr, fr, rm, disp, dep, j, tn, th};
    }

    private static float clamp01(float v) {
        return v < 0f ? 0f : (v > 1f ? 1f : v);
    }

    /** Exact default values matching com.liquidglass.kb.Prefs.defInt(String). */
    public static int defaultSliderValue(String key) {
        if (Prefs.REFRACTION.equals(key)) return 70;
        if (Prefs.THICKNESS.equals(key)) return 53;
        if (Prefs.DEPTH.equals(key)) return 15;
        if (Prefs.DISPERSION.equals(key)) return 40;
        if (Prefs.FROST.equals(key)) return 45;
        if (Prefs.TINT.equals(key)) return 70;
        if (Prefs.EDGE.equals(key)) return 60;
        if (Prefs.JELLY.equals(key)) return 70;
        if (Prefs.STRENGTH.equals(key)) return 60;
        if (Prefs.STYLE.equals(key) || Prefs.AI_BACKEND.equals(key)) return 0;
        return 50;
    }

    /** Creates animated 5-blob backdrop so live glass keys refract real colors. */
    public static LiquidBlobBackdrop createBlobBackdrop(Context ctx, boolean dark) {
        return new LiquidBlobBackdrop(ctx, dark, resolveLiquidStageBaseColor(dark));
    }

    /**
     * Builds the authentic LiquidGboard ("giao diện cũ") full-keyboard preview stage:
     * animated 5-blob colorful backdrop + translucent refractive Liquid Glass chassis & lens keys,
     * with zero opaque Apple HIG card wrapper.
     */
    public static LiquidGlassRgbPreviewView mountLiquidPreviewStage(
            Context ctx,
            LinearLayout parentHost,
            boolean dark,
            float dp,
            TextView[] metaOut) {
        LinearLayout outer = new LinearLayout(ctx);
        outer.setOrientation(LinearLayout.VERTICAL);
        outer.setPadding(Math.round(dp * 16f), Math.round(dp * 2f), Math.round(dp * 16f), Math.round(dp * 8f));

        FrameLayout stage = new FrameLayout(ctx);
        GradientDrawable stageBg = new GradientDrawable();
        float stageRad = dp * 22f;
        stageBg.setCornerRadius(stageRad);
        stageBg.setColor(resolveLiquidStageBaseColor(dark));
        stageBg.setStroke(Math.max(1, Math.round(dp)), dark ? 0x38FFFFFF : 0x72FFFFFF);
        stage.setBackground(stageBg);
        stage.setClipToOutline(true);

        LiquidBlobBackdrop stageBlobs = createBlobBackdrop(ctx, dark);
        stageBlobs.setRunning(true);
        stage.addView(stageBlobs, new FrameLayout.LayoutParams(MATCH, MATCH));

        LinearLayout innerCol = new LinearLayout(ctx);
        innerCol.setOrientation(LinearLayout.VERTICAL);
        int pad = Math.round(dp * 8f);
        innerCol.setPadding(pad, pad, pad, Math.round(dp * 7f));

        LiquidGlassRgbPreviewView preview = new LiquidGlassRgbPreviewView(ctx, dark, dp);
        preview.bindStageBackdrop(stageBlobs);
        int initH = Math.round(dp * (GBramsEnginePrefs.getBool(ctx, GBramsEnginePrefs.KEY_NUMBER_ROW, false) ? 190f : 168f));
        innerCol.addView(preview, new LinearLayout.LayoutParams(MATCH, initH));

        if (metaOut != null && metaOut.length > 0) {
            int subCol = dark ? 0xCCF2F3F7 : 0xBF15161C;
            TextView meta = AppleHigUi.label(ctx, "", 11.5f, subCol, 1);
            meta.setSingleLine(true);
            meta.setGravity(Gravity.CENTER);
            meta.setPadding(0, Math.round(dp * 6f), 0, Math.round(dp * 1f));
            innerCol.addView(meta, new LinearLayout.LayoutParams(MATCH, WRAP));
            metaOut[0] = meta;
        }

        stage.addView(innerCol, new FrameLayout.LayoutParams(MATCH, WRAP));
        outer.addView(stage, new LinearLayout.LayoutParams(MATCH, WRAP));
        parentHost.addView(outer, new LinearLayout.LayoutParams(MATCH, WRAP));
        return preview;
    }

    public static void populateLiquidTab(final BramsSettingsActivity act, final LinearLayout host) {
        populateLiquidTab(act, host, act.prepareStickyTop());
    }

    public static Runnable populateLiquidTab(
            final BramsSettingsActivity act, final LinearLayout host, final LinearLayout sticky) {
        final Context ctx = act;
        final AppleHigUi.HigPalette p = act.hig;
        final boolean dark = p.dark;
        final float dp = p.dp;
        final SharedPreferences sp = Prefs.get(ctx);

        // 0. Pinned Full-Keyboard Liquid Preview in authentic LiquidGboard stage (NOT opaque HIG card!)
        final TextView[] metaRef = new TextView[1];
        final LiquidGlassRgbPreviewView preview = mountLiquidPreviewStage(ctx, sticky, dark, dp, metaRef);

        View sep = new View(ctx);
        sep.setBackgroundColor(p.separator);
        sticky.addView(sep, new LinearLayout.LayoutParams(MATCH, Math.max(1, Math.round(dp * 0.55f))));

        final Runnable syncPreview = new Runnable() {
            @Override
            public void run() {
                act.setLiquidBackdropActive(true);
                int wantH = p.px(GBramsEnginePrefs.getBool(ctx, GBramsEnginePrefs.KEY_NUMBER_ROW, false) ? 190f : 168f);
                if (preview.getLayoutParams() != null && preview.getLayoutParams().height != wantH) {
                    preview.getLayoutParams().height = wantH;
                    preview.requestLayout();
                }
                boolean glassOn = sp != null ? sp.getBoolean(Prefs.GLASS_ON, true) : Prefs.b(ctx, Prefs.GLASS_ON);
                if (metaRef[0] != null) {
                    metaRef[0].setText(glassOn
                            ? "LiquidGboard  ·  Xem trước kính lỏng trực tiếp  ·  Chạm phím để thử"
                            : "LiquidGboard  ·  Đang tắt hiệu ứng kính lỏng");
                }
                preview.wakePreview();
            }
        };
        syncPreview.run();

        // 1. HIỆU ỨNG KÍNH LỎNG
        AppleHigUi.addSectionHeader(p, host, "Hiệu ứng kính lỏng");
        LinearLayout lookCard = AppleHigUi.createInsetCard(p);

        AppleHigUi.addSwitchRow(
                p, lookCard, AppleHigUi.IOS_BLUE, AppleHigUi.ICON_PALETTE,
                "Bàn phím kính lỏng",
                "Khung bàn phím, nắp phím và cửa sổ nổi trở thành thấu kính trong suốt",
                Prefs.b(ctx, Prefs.GLASS_ON),
                new AppleHigUi.ToggleListener() {
                    @Override
                    public void onToggle(boolean checked) {
                        if (sp != null) sp.edit().putBoolean(Prefs.GLASS_ON, checked).apply();
                        BramsThemes.setLiquidGlassToggleSaved(ctx, checked);
                        LiquidBridge.bumpGlassGeneration();
                        syncPreview.run();
                    }
                });

        boolean honorAvail = LiquidBridge.isHonorAvailable();
        if (honorAvail) {
            AppleHigUi.addSwitchRow(
                    p, lookCard, AppleHigUi.IOS_TEAL, AppleHigUi.ICON_SUN,
                    "Theo độ trong suốt hệ thống",
                    "Hiện tại: " + LiquidBridge.describeSystemGlass(ctx),
                    Prefs.b(ctx, Prefs.FOLLOW_SYSTEM),
                    liqToggle(sp, Prefs.FOLLOW_SYSTEM, syncPreview));
            AppleHigUi.addSwitchRow(
                    p, lookCard, AppleHigUi.IOS_INDIGO, AppleHigUi.ICON_FONT,
                    "Nhãn phím thích ứng",
                    "Tự đổi chữ sáng / tối theo nền ứng dụng phía sau",
                    Prefs.b(ctx, Prefs.ADAPT_COLOR),
                    liqToggle(sp, Prefs.ADAPT_COLOR, syncPreview));
            AppleHigUi.addSwitchRow(
                    p, lookCard, AppleHigUi.IOS_CYAN, AppleHigUi.ICON_SPARKLE,
                    "Làm mờ cửa sổ nền",
                    "Làm mờ nền phía sau theo đường viền kính",
                    Prefs.b(ctx, Prefs.WINDOW_BLUR),
                    liqToggle(sp, Prefs.WINDOW_BLUR, syncPreview));
        }

        AppleHigUi.addSwitchRow(
                p, lookCard, AppleHigUi.IOS_CYAN, AppleHigUi.ICON_KEYBOARD,
                "Phím kính nổi",
                "Mỗi nắp phím là một thấu kính khúc xạ độc lập",
                Prefs.b(ctx, Prefs.KEY_GLASS),
                liqToggle(sp, Prefs.KEY_GLASS, syncPreview));

        AppleHigUi.addSwitchRow(
                p, lookCard, AppleHigUi.IOS_PURPLE, AppleHigUi.ICON_SPARKLE,
                "Cửa sổ nổi bằng kính",
                "Áp dụng hiệu ứng kính cho popup phím nhấn và bảng chọn dấu",
                Prefs.b(ctx, Prefs.POPUP_GLASS),
                liqToggle(sp, Prefs.POPUP_GLASS, syncPreview));

        if (honorAvail || Prefs.b(ctx, Prefs.UNIVERSAL)) {
            AppleHigUi.addSwitchRow(
                    p, lookCard, AppleHigUi.IOS_ORANGE, AppleHigUi.ICON_MAGIC,
                    "Tương thích kính phổ quát",
                    "Dành cho thiết bị ngoài MagicOS (tự khởi động lại tiến trình bàn phím)",
                    Prefs.b(ctx, Prefs.UNIVERSAL),
                    new AppleHigUi.ToggleListener() {
                        @Override
                        public void onToggle(boolean checked) {
                            if (sp != null) sp.edit().putBoolean(Prefs.UNIVERSAL, checked).commit();
                            host.postDelayed(new Runnable() {
                                @Override
                                public void run() {
                                    Process.killProcess(Process.myPid());
                                }
                            }, 400L);
                        }
                    });
        }

        AppleHigUi.addNavigationRow(
                p, lookCard, AppleHigUi.IOS_INDIGO, AppleHigUi.ICON_SLIDERS,
                "Tinh chỉnh thông số thấu kính",
                "Khúc xạ, độ dày, tán sắc, độ mờ sương, màu nhuộm & độ lún",
                "8 thanh trượt",
                new Runnable() {
                    @Override
                    public void run() {
                        act.openSubPage("Giao diện", "Tinh chỉnh thấu kính", new BramsSettingsActivity.SubPageBuilder() {
                            @Override
                            public void populate(BramsSettingsActivity a, LinearLayout subHost) {
                                populateFineTuneGlassSubPage(a, subHost);
                            }
                        });
                    }
                });

        AppleHigUi.mountInsetCard(p, host, lookCard);

        // 2. TIỆN ÍCH MẶT KÍNH & PHÍM TẮT NHẤN GIỮ (RGB & Lighting live exclusively in Tab 3 "Ánh sáng")
        AppleHigUi.addSectionHeader(p, host, "Tiện ích mặt kính");
        LinearLayout extraCard = AppleHigUi.createInsetCard(p);

        AppleHigUi.addSwitchRow(
                p, extraCard, AppleHigUi.IOS_GRAY, AppleHigUi.ICON_KEYBOARD,
                "Thanh dấu cách gọn",
                "Ẩn nhãn tên ngôn ngữ trên phím cách",
                Prefs.b(ctx, Prefs.HIDE_SPACE_LABEL),
                liqToggle(sp, Prefs.HIDE_SPACE_LABEL, syncPreview));

        AppleHigUi.addSwitchRow(
                p, extraCard, AppleHigUi.IOS_ORANGE, AppleHigUi.ICON_CLIPBOARD,
                "Chip khay nhớ tạm thông minh",
                "Hiện nhanh mã OTP, số hoặc liên kết vừa sao chép trên thanh gợi ý",
                Prefs.b(ctx, Prefs.SMART_CLIP),
                liqToggle(sp, Prefs.SMART_CLIP, null));

        AppleHigUi.addSwitchRow(
                p, extraCard, AppleHigUi.IOS_TEAL, AppleHigUi.ICON_SPRING,
                "Vuốt xuống để ẩn bàn phím",
                "Vuốt xuống từ thanh gợi ý để đóng bàn phím nhanh",
                Prefs.b(ctx, Prefs.SWIPE_DISMISS),
                liqToggle(sp, Prefs.SWIPE_DISMISS, null));

        AppleHigUi.addSwitchRow(
                p, extraCard, AppleHigUi.IOS_BLUE, AppleHigUi.ICON_HAND_TAP,
                "Phím tắt nhấn giữ (A/C/X/V/Z/Y)",
                "Nhấn giữ phím chữ để Chọn hết, Sao chép, Cắt, Dán, Hoàn tác, Làm lại",
                Prefs.b(ctx, Prefs.LONG_EDIT),
                liqToggle(sp, Prefs.LONG_EDIT, null));

        AppleHigUi.addNavigationRow(
                p, extraCard, AppleHigUi.IOS_PURPLE, AppleHigUi.ICON_SLIDERS,
                "Sơ đồ phím tắt nhấn giữ",
                "Tuỳ chỉnh phím chữ gán cho từng thao tác chỉnh sửa",
                "Tuỳ chỉnh",
                new Runnable() {
                    @Override
                    public void run() {
                        act.openSubPage("Giao diện", "Sơ đồ phím nhấn giữ", new BramsSettingsActivity.SubPageBuilder() {
                            @Override
                            public void populate(BramsSettingsActivity a, LinearLayout subHost) {
                                populateLongEditSubPage(a, subHost);
                            }
                        });
                    }
                });

        AppleHigUi.mountInsetCard(p, host, extraCard);
        return syncPreview;
    }

    private static AppleHigUi.ToggleListener liqToggle(
            final SharedPreferences sp, final String key, final Runnable after) {
        return new AppleHigUi.ToggleListener() {
            @Override
            public void onToggle(boolean checked) {
                if (sp != null) sp.edit().putBoolean(key, checked).apply();
                LiquidBridge.bumpGlassGeneration();
                if (after != null) after.run();
            }
        };
    }

    public static void populateFineTuneGlassSubPage(final BramsSettingsActivity act, final LinearLayout host) {
        final Context ctx = act;
        final AppleHigUi.HigPalette p = act.hig;
        final SharedPreferences sp = Prefs.get(ctx);

        LinearLayout sticky = act.prepareStickyTop();
        final LiquidGlassRgbPreviewView preview = mountLiquidPreviewStage(ctx, sticky, p.dark, p.dp, null);

        View sep = new View(ctx);
        sep.setBackgroundColor(p.separator);
        sticky.addView(sep, new LinearLayout.LayoutParams(MATCH, Math.max(1, Math.round(p.dp * 0.55f))));

        AppleHigUi.addSectionHeader(p, host, "Quang học & Bề mặt kính");
        final LinearLayout card = AppleHigUi.createInsetCard(p);

        final String[][] sliderDefs = {
            {Prefs.REFRACTION, "Khúc xạ thấu kính"},
            {Prefs.THICKNESS, "Độ dày mặt kính"},
            {Prefs.DEPTH, "Độ sâu 3D"},
            {Prefs.DISPERSION, "Tán sắc cầu vồng ở viền"},
            {Prefs.FROST, "Độ mờ sương (Frost)"},
            {Prefs.TINT, "Độ đậm màu nhuộm"},
            {Prefs.EDGE, "Ánh sáng viền phím"},
            {Prefs.JELLY, "Độ lún đàn hồi khi nhấn"}
        };

        for (int i = 0; i < sliderDefs.length; i++) {
            final String key = sliderDefs[i][0];
            String title = sliderDefs[i][1];
            int initVal = sp != null ? sp.getInt(key, defaultSliderValue(key)) : defaultSliderValue(key);
            AppleHigUi.addSliderRow(
                    p, card, AppleHigUi.IOS_BLUE, AppleHigUi.ICON_SLIDERS,
                    title, "%", 0, 100, initVal, null,
                    new AppleHigUi.SliderListener() {
                        @Override
                        public void onProgress(int value, boolean fromUser) {
                            if (fromUser && sp != null) {
                                sp.edit().putInt(key, value).apply();
                                LiquidBridge.bumpGlassGeneration();
                                preview.wakePreview();
                            }
                        }

                        @Override
                        public void onStop(int value) {
                            if (sp != null) sp.edit().putInt(key, value).apply();
                            LiquidBridge.bumpGlassGeneration();
                            preview.wakePreview();
                        }
                    });
        }
        AppleHigUi.mountInsetCard(p, host, card);

        AppleHigUi.addSectionHeader(p, host, "Khôi phục mặc định");
        LinearLayout resetCard = AppleHigUi.createInsetCard(p);
        AppleHigUi.addNavigationRow(
                p, resetCard, AppleHigUi.IOS_RED, AppleHigUi.ICON_SPARKLE,
                "Đặt lại thông số kính về mặc định",
                "Khôi phục toàn bộ 8 thanh trượt quang học về mức chuẩn",
                "Đặt lại",
                new Runnable() {
                    @Override
                    public void run() {
                        if (sp != null) {
                            SharedPreferences.Editor ed = sp.edit();
                            for (int i = 0; i < GLASS_SLIDERS.length; i++) {
                                ed.remove(GLASS_SLIDERS[i]);
                            }
                            ed.apply();
                        }
                        LiquidBridge.bumpGlassGeneration();
                        Toast.makeText(ctx, "Đã đặt lại thông số kính về mặc định", Toast.LENGTH_SHORT).show();
                        act.openSubPage("Giao diện", "Tinh chỉnh thấu kính", new BramsSettingsActivity.SubPageBuilder() {
                            @Override
                            public void populate(BramsSettingsActivity a, LinearLayout subHost) {
                                populateFineTuneGlassSubPage(a, subHost);
                            }
                        });
                    }
                });
        AppleHigUi.mountInsetCard(p, host, resetCard);
    }

    public static LinkedHashMap<Character, Integer> parseLongEditMap(String raw) {
        String src = (raw != null && !raw.trim().isEmpty()) ? raw.trim() : DEFAULT_LONG_EDIT_MAP;
        LinkedHashMap<Character, Integer> out = new LinkedHashMap<Character, Integer>();
        String[] parts = src.split(",");
        for (int i = 0; i < parts.length; i++) {
            String item = parts[i].trim();
            int eq = item.indexOf('=');
            if (eq != 1 || eq + 1 >= item.length()) continue;
            char ch = Character.toLowerCase(item.charAt(0));
            if (ch < 'a' || ch > 'z') continue;
            try {
                int actId = Integer.parseInt(item.substring(eq + 1).trim());
                if (actId >= 1 && actId <= 6) {
                    out.put(Character.valueOf(ch), Integer.valueOf(actId));
                }
            } catch (NumberFormatException ignore) {}
        }
        return out;
    }

    public static String encodeLongEditMap(Map<Character, Integer> map) {
        if (map == null || map.isEmpty()) return "";
        StringBuilder sb = new StringBuilder();
        for (Map.Entry<Character, Integer> e : map.entrySet()) {
            char ch = Character.toLowerCase(e.getKey().charValue());
            int v = e.getValue() != null ? e.getValue().intValue() : 0;
            if (ch >= 'a' && ch <= 'z' && v >= 1 && v <= 6) {
                if (sb.length() > 0) sb.append(',');
                sb.append(ch).append('=').append(v);
            }
        }
        return sb.toString();
    }

    public static void populateLongEditSubPage(final BramsSettingsActivity act, final LinearLayout host) {
        final Context ctx = act;
        final AppleHigUi.HigPalette p = act.hig;
        final SharedPreferences sp = Prefs.get(ctx);

        AppleHigUi.addSectionHeader(p, host, "Cấu hình chung");
        LinearLayout topCard = AppleHigUi.createInsetCard(p);
        AppleHigUi.addSwitchRow(
                p, topCard, AppleHigUi.IOS_BLUE, AppleHigUi.ICON_HAND_TAP,
                "Bật phím tắt nhấn giữ",
                "Hiện thao tác chỉnh sửa nhanh khi nhấn giữ trên phím chữ đã gán",
                Prefs.b(ctx, Prefs.LONG_EDIT),
                liqToggle(sp, Prefs.LONG_EDIT, null));
        AppleHigUi.addSwitchRow(
                p, topCard, AppleHigUi.IOS_INDIGO, AppleHigUi.ICON_SLIDERS,
                "Ưu tiên đặt ở vị trí đầu popup",
                "Đặt nút thao tác lên trước các ký tự dấu phụ khi nhấn giữ",
                sp != null && sp.getBoolean(Prefs.LONG_EDIT_FIRST, false),
                liqToggle(sp, Prefs.LONG_EDIT_FIRST, null));
        AppleHigUi.mountInsetCard(p, host, topCard);

        AppleHigUi.addSectionHeader(p, host, "Sơ đồ phím chữ đang gán");
        final LinearLayout mapCard = AppleHigUi.createInsetCard(p);
        AppleHigUi.mountInsetCard(p, host, mapCard);

        final Runnable[] rebuildRef = new Runnable[1];
        rebuildRef[0] = new Runnable() {
            @Override
            public void run() {
                mapCard.removeAllViews();
                String raw = sp != null ? sp.getString(Prefs.LONG_EDIT_MAP, DEFAULT_LONG_EDIT_MAP) : DEFAULT_LONG_EDIT_MAP;
                final LinkedHashMap<Character, Integer> current = parseLongEditMap(raw);
                for (Map.Entry<Character, Integer> entry : current.entrySet()) {
                    final char keyChar = entry.getKey().charValue();
                    final int actIdx = entry.getValue().intValue();
                    String actLabel = (actIdx >= 1 && actIdx < ACTION_NAMES_VI.length) ? ACTION_NAMES_VI[actIdx] : "";
                    AppleHigUi.addNavigationRow(
                            p, mapCard, AppleHigUi.IOS_PURPLE, AppleHigUi.ICON_KEYBOARD,
                            "Phím " + Character.toUpperCase(keyChar),
                            actLabel,
                            "Đổi",
                            new Runnable() {
                                @Override
                                public void run() {
                                    showLongEditActionPicker(act, sp, current, keyChar, rebuildRef[0]);
                                }
                            });
                }
            }
        };
        rebuildRef[0].run();

        AppleHigUi.addSectionHeader(p, host, "Quản lý sơ đồ");
        LinearLayout manageCard = AppleHigUi.createInsetCard(p);
        AppleHigUi.addNavigationRow(
                p, manageCard, AppleHigUi.IOS_GREEN, AppleHigUi.ICON_SPARKLE,
                "Gán thêm phím chữ khác (A–Z)",
                "Chọn một phím chữ bất kỳ để gán thao tác chỉnh sửa",
                "Thêm",
                new Runnable() {
                    @Override
                    public void run() {
                        String raw = sp != null ? sp.getString(Prefs.LONG_EDIT_MAP, DEFAULT_LONG_EDIT_MAP) : DEFAULT_LONG_EDIT_MAP;
                        showLongEditLetterPicker(act, sp, parseLongEditMap(raw), rebuildRef[0]);
                    }
                });
        AppleHigUi.addNavigationRow(
                p, manageCard, AppleHigUi.IOS_RED, AppleHigUi.ICON_BOOK,
                "Khôi phục sơ đồ chuẩn (A/C/X/V/Z/Y)",
                "A Chọn hết · C Sao chép · X Cắt · V Dán · Z Hoàn tác · Y Làm lại",
                "Mặc định",
                new Runnable() {
                    @Override
                    public void run() {
                        if (sp != null) {
                            sp.edit().putString(Prefs.LONG_EDIT_MAP, DEFAULT_LONG_EDIT_MAP).apply();
                        }
                        rebuildRef[0].run();
                        Toast.makeText(ctx, "Đã khôi phục sơ đồ A/C/X/V/Z/Y mặc định", Toast.LENGTH_SHORT).show();
                    }
                });
        AppleHigUi.mountInsetCard(p, host, manageCard);
    }

    private static void showLongEditLetterPicker(
            final BramsSettingsActivity act,
            final SharedPreferences sp,
            final LinkedHashMap<Character, Integer> current,
            final Runnable onSaved) {
        if (act == null || act.isFinishing()) return;
        final AppleHigUi.HigPalette p = act.hig;
        final Dialog dlg = new Dialog(act);
        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dlg.setCanceledOnTouchOutside(true);

        DisplayMetrics dm = act.getResources().getDisplayMetrics();
        int targetW = GBramsUpdater.computePopupWidthPx(dm.widthPixels, p.dp, 1.0f);

        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(p.px(18f), p.px(18f), p.px(18f), p.px(14f));
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(p.dp * 20f);
        bg.setColor(p.dark ? 0xFF1E1E22 : 0xFFFFFFFF);
        bg.setStroke(Math.max(1, Math.round(p.dp * 0.7f)), p.separator);
        card.setBackground(bg);

        card.addView(AppleHigUi.label(act, "Chọn phím chữ cần gán", 17f, p.label, 1));
        TextView sub = AppleHigUi.label(act, "Chạm vào một chữ cái để chọn thao tác:", 13f, p.secondaryLabel, 0);
        sub.setPadding(0, p.px(4f), 0, p.px(10f));
        card.addView(sub);

        String[] gridRows = {"QWERTYUIOP", "ASDFGHJKL", "ZXCVBNM"};
        for (int r = 0; r < gridRows.length; r++) {
            LinearLayout row = new LinearLayout(act);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER);
            String letters = gridRows[r];
            for (int c = 0; c < letters.length(); c++) {
                final char lower = Character.toLowerCase(letters.charAt(c));
                TextView btn = AppleHigUi.label(act, String.valueOf(letters.charAt(c)), 13.5f,
                        current.containsKey(Character.valueOf(lower)) ? p.blue : p.label, 1);
                btn.setGravity(Gravity.CENTER);
                btn.setPadding(0, p.px(8f), 0, p.px(8f));
                GradientDrawable kbg = new GradientDrawable();
                kbg.setCornerRadius(p.dp * 8f);
                kbg.setColor(p.tertiary);
                btn.setBackground(kbg);
                btn.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        dlg.dismiss();
                        showLongEditActionPicker(act, sp, current, lower, onSaved);
                    }
                });
                LinearLayout.LayoutParams klp = new LinearLayout.LayoutParams(0, WRAP, 1f);
                klp.leftMargin = p.px(2f);
                klp.rightMargin = p.px(2f);
                row.addView(btn, klp);
            }
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(MATCH, WRAP);
            rlp.bottomMargin = p.px(6f);
            card.addView(row, rlp);
        }

        dlg.setContentView(card);
        Window w = dlg.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(0));
            w.setLayout(targetW, WRAP);
        }
        dlg.show();
    }

    private static void showLongEditActionPicker(
            final BramsSettingsActivity act,
            final SharedPreferences sp,
            final LinkedHashMap<Character, Integer> current,
            final char keyChar,
            final Runnable onSaved) {
        if (act == null || act.isFinishing()) return;
        final AppleHigUi.HigPalette p = act.hig;
        final Dialog dlg = new Dialog(act);
        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dlg.setCanceledOnTouchOutside(true);

        DisplayMetrics dm = act.getResources().getDisplayMetrics();
        int targetW = GBramsUpdater.computePopupWidthPx(dm.widthPixels, p.dp, 1.0f);

        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(p.px(18f), p.px(18f), p.px(18f), p.px(14f));
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(p.dp * 20f);
        bg.setColor(p.dark ? 0xFF1E1E22 : 0xFFFFFFFF);
        bg.setStroke(Math.max(1, Math.round(p.dp * 0.7f)), p.separator);
        card.setBackground(bg);

        card.addView(AppleHigUi.label(
                act, "Thao tác cho phím " + Character.toUpperCase(keyChar), 17f, p.label, 1));
        int curAct = current.containsKey(Character.valueOf(keyChar))
                ? current.get(Character.valueOf(keyChar)).intValue()
                : 0;

        for (int i = 0; i < ACTION_NAMES_VI.length; i++) {
            final int actId = i;
            boolean sel = (i == curAct);
            TextView opt = AppleHigUi.label(
                    act,
                    i == 0 ? "Gỡ phím tắt khỏi phím này" : ACTION_NAMES_VI[i],
                    14.5f,
                    i == 0 ? AppleHigUi.IOS_RED : (sel ? p.blue : p.label),
                    sel ? 1 : 0);
            opt.setPadding(p.px(12f), p.px(10f), p.px(12f), p.px(10f));
            GradientDrawable obg = new GradientDrawable();
            obg.setCornerRadius(p.dp * 10f);
            obg.setColor(sel ? ((p.blue & 0x00FFFFFF) | 0x22000000) : p.tertiary);
            opt.setBackground(obg);
            opt.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (actId == 0) {
                        current.remove(Character.valueOf(keyChar));
                    } else {
                        current.put(Character.valueOf(keyChar), Integer.valueOf(actId));
                    }
                    if (sp != null) {
                        sp.edit().putString(Prefs.LONG_EDIT_MAP, encodeLongEditMap(current)).apply();
                    }
                    dlg.dismiss();
                    if (onSaved != null) onSaved.run();
                }
            });
            LinearLayout.LayoutParams olp = new LinearLayout.LayoutParams(MATCH, WRAP);
            olp.topMargin = p.px(6f);
            card.addView(opt, olp);
        }

        dlg.setContentView(card);
        Window w = dlg.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(0));
            w.setLayout(targetW, WRAP);
        }
        dlg.show();
    }

    /**
     * Full 4/5-row interactive LiquidGboard preview rendering real convex-lens blob refraction,
     * frosted glass tint, Fresnel specular rim, chromatic dispersion, jelly touch squish, and
     * active Tab-3 RGB/lighting effects.
     */
    public static final class LiquidGlassRgbPreviewView extends View implements Runnable {
        private static final String[][] ROWS_4 = {
            {"Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"},
            {"A", "S", "D", "F", "G", "H", "J", "K", "L"},
            {"⇧", "Z", "X", "C", "V", "B", "N", "M", "⌫"},
            {"?123", ",", "🌐", "GBrams", ".", "⏎"}
        };
        private static final String[][] ROWS_5 = {
            {"1", "2", "3", "4", "5", "6", "7", "8", "9", "0"},
            {"Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"},
            {"A", "S", "D", "F", "G", "H", "J", "K", "L"},
            {"⇧", "Z", "X", "C", "V", "B", "N", "M", "⌫"},
            {"?123", ",", "🌐", "GBrams", ".", "⏎"}
        };

        public static String[][] resolvePreviewRows(boolean numberRow) {
            return numberRow ? ROWS_5 : ROWS_4;
        }

        public static String resolveSpaceKeyLabel(boolean hideSpaceLabel) {
            return hideSpaceLabel ? "" : "GBrams";
        }

        private static String[] buildBottomRow(boolean showComma, boolean showPeriod, int switchKeyMode) {
            ArrayList<String> keys = new ArrayList<String>(6);
            keys.add("?123");
            if (showComma) keys.add(",");
            if (switchKeyMode == 0) keys.add("🌐");
            else if (switchKeyMode == 1) keys.add("😊");
            keys.add("GBrams");
            if (showPeriod) keys.add(".");
            keys.add("⏎");
            return keys.toArray(new String[keys.size()]);
        }

        private final boolean dark;
        private final float dp;
        private final Shader[] lensBlobShaders = new Shader[LiquidBlobBackdrop.DARK_COLS.length];
        private final Matrix blobMtx = new Matrix();
        private final Paint blobPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fillP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint strokeP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint txtP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private final RectF inner = new RectF();
        private final RectF domeRect = new RectF();
        private final Path clipPath = new Path();
        private LiquidBlobBackdrop stageBackdrop;
        private boolean attached;
        private long wakeMs;
        private float tapX = -1f;
        private float tapY = -1f;
        private long tapAtMs;
        private boolean fingerDown;

        public LiquidGlassRgbPreviewView(Context ctx, boolean dark, float dp) {
            super(ctx);
            this.dark = dark;
            this.dp = dp;
            setTag("gbrams_no_tab_swipe");
            txtP.setTextAlign(Paint.Align.CENTER);
            txtP.setTypeface(AppleHigUi.cachedTypeface(1));

            int[] cols = dark ? LiquidBlobBackdrop.DARK_COLS : LiquidBlobBackdrop.LIGHT_COLS;
            int alpha = dark ? 195 : 225;
            for (int i = 0; i < cols.length; i++) {
                int rgb = cols[i] & 0x00FFFFFF;
                lensBlobShaders[i] = new RadialGradient(
                        0f, 0f, 1f,
                        new int[]{(alpha << 24) | rgb, ((alpha / 2) << 24) | rgb, rgb},
                        new float[]{0f, 0.52f, 1f},
                        Shader.TileMode.CLAMP);
            }
        }

        void bindStageBackdrop(LiquidBlobBackdrop backdrop) {
            this.stageBackdrop = backdrop;
        }

        public void wakePreview() {
            wakeMs = SystemClock.uptimeMillis();
            if (stageBackdrop != null) {
                stageBackdrop.setRunning(true);
            }
            removeCallbacks(this);
            if (attached && isShown()) {
                postOnAnimation(this);
            } else {
                invalidate();
            }
        }

        public void pausePreview() {
            removeCallbacks(this);
            if (stageBackdrop != null) {
                stageBackdrop.setRunning(false);
            }
        }

        public void pulseDemoTap() {
            float w = getWidth();
            float h = getHeight();
            tapX = w > 0f ? w * 0.5f : 160f * dp;
            tapY = h > 0f ? h * 0.45f : 80f * dp;
            tapAtMs = SystemClock.uptimeMillis();
            wakePreview();
        }

        @Override
        public boolean onTouchEvent(MotionEvent event) {
            if (event == null) return false;
            int a = event.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN || a == MotionEvent.ACTION_MOVE) {
                fingerDown = true;
                tapX = event.getX();
                tapY = event.getY();
                tapAtMs = SystemClock.uptimeMillis();
                if (a == MotionEvent.ACTION_DOWN) {
                    BramsSound.playFx(getContext(), BramsSound.FX_SWITCH);
                }
                wakePreview();
                return true;
            }
            if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                fingerDown = false;
                tapAtMs = SystemClock.uptimeMillis();
                wakePreview();
                return true;
            }
            return super.onTouchEvent(event);
        }

        @Override
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            attached = true;
            wakeMs = SystemClock.uptimeMillis();
            if (stageBackdrop != null) {
                stageBackdrop.setRunning(true);
            }
            postOnAnimation(this);
        }

        @Override
        protected void onDetachedFromWindow() {
            attached = false;
            fingerDown = false;
            pausePreview();
            super.onDetachedFromWindow();
        }

        @Override
        public void run() {
            if (!attached || !isShown()) return;
            invalidate();
            long now = SystemClock.uptimeMillis();
            boolean animTap = fingerDown || (now - tapAtMs) < 760L;
            if (animTap || (now - wakeMs) < 12_000L) {
                postDelayed(this, animTap ? 32L : 48L);
            }
        }

        private static float keyWeight(int rowIdx, int rowCount, String lbl) {
            int fromBottom = (rowCount - 1) - rowIdx;
            if (fromBottom == 1) {
                if ("⇧".equals(lbl) || "⌫".equals(lbl)) return 1.45f;
                return 1.0f;
            }
            if (fromBottom == 0) {
                if ("?123".equals(lbl) || "⏎".equals(lbl)) return 1.45f;
                if ("GBrams".equals(lbl)) return 4.1f;
                return 1.0f;
            }
            return 1.0f;
        }

        private void drawRefractedLensBlobs(
                Canvas canvas, float w, float h, float keyCx, float keyCy, float bulge, int alphaScale, float tSec) {
            if (alphaScale <= 4) return;
            blobPaint.setAlpha(Math.min(255, alphaScale));
            float maxDim = Math.max(w, h);
            for (int i = 0; i < lensBlobShaders.length; i++) {
                double ang = (LiquidBlobBackdrop.SPEED[i] * tSec * 2.0 * Math.PI) + LiquidBlobBackdrop.PHASE[i];
                float bx = (((float) Math.sin(ang) * 0.38f) + 0.5f) * w;
                float by = (((float) Math.cos(0.7 * ang + i) * 0.3f) + 0.5f) * h;
                float rad = (((float) Math.sin(0.5 * ang + i) * 0.08f) + 0.32f) * maxDim;
                float refrX = keyCx + (bx - keyCx) * bulge;
                float refrY = keyCy + (by - keyCy) * bulge;
                float refrRad = rad * (0.92f + (bulge - 1f) * 0.65f);
                blobMtx.reset();
                blobMtx.postScale(refrRad, refrRad);
                blobMtx.postTranslate(refrX, refrY);
                lensBlobShaders[i].setLocalMatrix(blobMtx);
                blobPaint.setShader(lensBlobShaders[i]);
                canvas.drawCircle(refrX, refrY, refrRad, blobPaint);
            }
            blobPaint.setShader(null);
            blobPaint.setAlpha(255);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float w = getWidth();
            float h = getHeight();
            if (w <= 0f || h <= 0f) return;
            Context ctx = getContext();
            long now = SystemClock.uptimeMillis();
            float tSec = stageBackdrop != null ? stageBackdrop.elapsedSeconds(now) : ((now % 600_000L) / 1000f);

            SharedPreferences sp = Prefs.get(ctx);
            boolean glassOn = sp != null ? sp.getBoolean(Prefs.GLASS_ON, true) : Prefs.b(ctx, Prefs.GLASS_ON);
            boolean keyGlass = sp != null ? sp.getBoolean(Prefs.KEY_GLASS, true) : Prefs.b(ctx, Prefs.KEY_GLASS);
            boolean hideSpace = sp != null ? sp.getBoolean(Prefs.HIDE_SPACE_LABEL, false) : Prefs.b(ctx, Prefs.HIDE_SPACE_LABEL);
            int refrVal = sp != null ? sp.getInt(Prefs.REFRACTION, defaultSliderValue(Prefs.REFRACTION)) : defaultSliderValue(Prefs.REFRACTION);
            int thickVal = sp != null ? sp.getInt(Prefs.THICKNESS, defaultSliderValue(Prefs.THICKNESS)) : defaultSliderValue(Prefs.THICKNESS);
            int depthVal = sp != null ? sp.getInt(Prefs.DEPTH, defaultSliderValue(Prefs.DEPTH)) : defaultSliderValue(Prefs.DEPTH);
            int dispVal = sp != null ? sp.getInt(Prefs.DISPERSION, defaultSliderValue(Prefs.DISPERSION)) : defaultSliderValue(Prefs.DISPERSION);
            int frostVal = sp != null ? sp.getInt(Prefs.FROST, defaultSliderValue(Prefs.FROST)) : defaultSliderValue(Prefs.FROST);
            int tintVal = sp != null ? sp.getInt(Prefs.TINT, defaultSliderValue(Prefs.TINT)) : defaultSliderValue(Prefs.TINT);
            int edgeVal = sp != null ? sp.getInt(Prefs.EDGE, defaultSliderValue(Prefs.EDGE)) : defaultSliderValue(Prefs.EDGE);
            int jellyVal = sp != null ? sp.getInt(Prefs.JELLY, defaultSliderValue(Prefs.JELLY)) : defaultSliderValue(Prefs.JELLY);

            float[] gp = computePreviewGlassParams(
                    glassOn, keyGlass, refrVal, thickVal, depthVal, dispVal, frostVal, tintVal, edgeVal, jellyVal);
            float lensBulge = gp[0];
            float frostF = gp[1];
            float rimF = gp[2];
            float dispF = gp[3];
            float depthF = gp[4];
            float jellyF = gp[5];
            float tintF = gp[6];
            float thickF = gp[7];

            boolean numRow = GBramsEnginePrefs.getBool(ctx, GBramsEnginePrefs.KEY_NUMBER_ROW, false);
            boolean showComma = GBramsEnginePrefs.getBool(ctx, GBramsEnginePrefs.KEY_COMMA, true);
            boolean showPeriod = GBramsEnginePrefs.getBool(ctx, GBramsEnginePrefs.KEY_PERIOD, true);
            int swMode = GBramsEnginePrefs.getSwitchKeyMode(ctx);
            String[][] baseRows = resolvePreviewRows(numRow);
            int rowCount = baseRows.length;
            String[] dynBottom = buildBottomRow(showComma, showPeriod, swMode);

            String mode = BramsEffects.getRgbMode(ctx);
            int rgbCol = BramsEffects.getRgbColor(ctx);
            int speed = BramsEffects.getRgbSpeed(ctx);
            int bl = BramsEffects.getBacklight(ctx);
            boolean pressOn = BramsEffects.isPressColorOn(ctx);
            boolean reflOn = BramsEffects.isReflections(ctx);
            int reflPct = BramsEffects.getReflectionIntensity(ctx);
            int pressCol = BramsEffects.getPressColor(ctx) | 0xFF000000;

            // 1. Keyboard Chassis Panel (translucent frosted Liquid Glass vs standard opaque Gboard when off)
            rect.set(0f, 0f, w, h);
            float chassisR = 16f * dp;
            fillP.setStyle(Paint.Style.FILL);
            fillP.setShader(null);
            if (glassOn) {
                int chassisAlpha = Math.min(215, Math.round((dark ? 44f : 62f) + frostF * (dark ? 78f : 96f) * tintF));
                fillP.setColor((chassisAlpha << 24) | (dark ? 0x00151821 : 0x00FFFFFF));
                canvas.drawRoundRect(rect, chassisR, chassisR, fillP);

                strokeP.setStyle(Paint.Style.STROKE);
                strokeP.setStrokeWidth(1.05f * dp);
                int cRimA = Math.min(230, Math.round((dark ? 52f : 110f) + rimF * 75f));
                strokeP.setColor((cRimA << 24) | 0x00FFFFFF);
                inner.set(rect);
                inner.inset(0.5f * dp, 0.5f * dp);
                canvas.drawRoundRect(inner, chassisR - 0.5f * dp, chassisR - 0.5f * dp, strokeP);
            } else {
                fillP.setColor(dark ? 0xFF1F222A : 0xFFE5E8EF);
                canvas.drawRoundRect(rect, chassisR, chassisR, fillP);
            }

            float padX = 6f * dp;
            float padY = 6f * dp;
            float innerW = w - padX * 2f;
            float innerH = h - padY * 2f;
            float gapX = 3.6f * dp;
            float gapY = 4.2f * dp;
            float rowH = (innerH - gapY * (rowCount - 1)) / rowCount;
            float kr = Math.min(7.2f * dp, rowH * 0.38f);

            float emitCx = -1f;
            float emitCy = -1f;
            float emitStrength = 0f;
            int emitCol = 0;

            for (int r = 0; r < rowCount; r++) {
                int fromBottom = (rowCount - 1) - r;
                String[] rowKeys = (fromBottom == 0) ? dynBottom : baseRows[r];
                float top = padY + r * (rowH + gapY);
                float inset = (fromBottom == 2) ? innerW * 0.045f : 0f;
                float availW = innerW - inset * 2f;
                float totalUnits = 0f;
                for (int c = 0; c < rowKeys.length; c++) {
                    totalUnits += keyWeight(r, rowCount, rowKeys[c]);
                }
                float unitW = (availW - gapX * (rowKeys.length - 1)) / Math.max(1f, totalUnits);
                float curX = padX + inset;

                for (int c = 0; c < rowKeys.length; c++) {
                    String lbl = rowKeys[c];
                    float kw = unitW * keyWeight(r, rowCount, lbl);
                    float rawCx = curX + kw * 0.5f;
                    float rawCy = top + rowH * 0.5f;

                    float tapAge = (tapAtMs > 0L) ? (now - tapAtMs) : 9999f;
                    float dist = (tapX >= 0f) ? (float) Math.hypot(rawCx - tapX, rawCy - tapY) : 9999f;
                    float hitRadius = Math.max(kw * 0.72f, rowH * 0.75f);
                    float pressMix = 0f;
                    if (dist < hitRadius) {
                        if (fingerDown) {
                            pressMix = 1.0f - (dist / hitRadius) * 0.25f;
                        } else if (tapAge >= 0f && tapAge < 420f) {
                            pressMix = (1f - tapAge / 420f);
                        }
                    }

                    // Jelly keycap deformation on touch
                    float sx = 1f + 0.08f * jellyF * pressMix;
                    float sy = 1f - 0.10f * jellyF * pressMix;
                    float liftY = -1.2f * dp * jellyF * pressMix;
                    float drawHw = kw * 0.5f * sx;
                    float drawHh = rowH * 0.5f * sy;
                    float cx = rawCx;
                    float cy = rawCy + liftY;
                    rect.set(cx - drawHw, cy - drawHh, cx + drawHw, cy + drawHh);

                    boolean isEnter = "⏎".equals(lbl);

                    if (glassOn && keyGlass) {
                        // a) 3D Lens Depth Drop Shadow
                        int shA = Math.min(110, Math.round((dark ? 54f : 28f) * depthF));
                        if (shA > 3) {
                            inner.set(rect);
                            inner.offset(0f, (0.8f + 1.8f * depthF) * dp);
                            fillP.setShader(null);
                            fillP.setColor((shA << 24) | 0x0005070C);
                            canvas.drawRoundRect(inner, kr, kr, fillP);
                        }

                        // b) Convex Lens Blob Refraction (magnifies & bends backdrop blobs inside each keycap!)
                        int refrAlpha = Math.round((1f - frostF * 0.55f) * (dark ? 175f : 205f));
                        if (refrAlpha > 8 && lensBulge > 1.005f) {
                            int sc = canvas.save();
                            clipPath.reset();
                            clipPath.addRoundRect(rect, kr, kr, Path.Direction.CW);
                            canvas.clipPath(clipPath);
                            drawRefractedLensBlobs(canvas, w, h, cx, cy, lensBulge, refrAlpha, tSec);
                            canvas.restoreToCount(sc);
                        }

                        // c) GlassCaps Frosted Body & Enter Accent
                        int topA = Math.min(225, Math.round(((dark ? 44f : 126f) + frostF * 52f) * tintF + pressMix * 36f));
                        int botA = Math.min(205, Math.round(((dark ? 20f : 82f) + frostF * 38f) * tintF + pressMix * 24f));
                        fillP.setShader(new LinearGradient(
                                0f, rect.top, 0f, rect.bottom,
                                (topA << 24) | 0x00FFFFFF,
                                (botA << 24) | (dark ? 0x00DCE6FF : 0x00FFFFFF),
                                Shader.TileMode.CLAMP));
                        canvas.drawRoundRect(rect, kr, kr, fillP);
                        fillP.setShader(null);

                        if (isEnter) {
                            fillP.setColor(dark ? 0x723F7FFF : 0x883F7FFF);
                            canvas.drawRoundRect(rect, kr, kr, fillP);
                        }

                        // d) Top-Left Specular Glare Dome
                        int domeA = Math.min(210, Math.round((dark ? 48f : 108f) * rimF));
                        if (domeA > 4) {
                            domeRect.set(
                                    rect.left + dp * 1.2f,
                                    rect.top + dp * 0.8f,
                                    rect.right - dp * 1.2f,
                                    rect.top + rect.height() * 0.44f);
                            fillP.setShader(new LinearGradient(
                                    0f, domeRect.top, 0f, domeRect.bottom,
                                    (domeA << 24) | 0x00FFFFFF,
                                    0x00FFFFFF,
                                    Shader.TileMode.CLAMP));
                            float dr = Math.max(1f, kr - dp);
                            canvas.drawRoundRect(domeRect, dr, dr, fillP);
                            fillP.setShader(null);
                        }

                        // e) Inner Glass Thickness Bevel Band
                        int thickA = Math.min(120, Math.round((dark ? 46f : 28f) * thickF));
                        if (thickA > 4) {
                            inner.set(rect);
                            float ti = (1.1f + 0.9f * thickF) * dp;
                            inner.inset(ti, ti);
                            strokeP.setStyle(Paint.Style.STROKE);
                            strokeP.setStrokeWidth((0.7f + 0.8f * thickF) * dp);
                            strokeP.setShader(null);
                            strokeP.setColor((thickA << 24) | (dark ? 0x00000000 : 0x00243048));
                            canvas.drawRoundRect(inner, Math.max(1f, kr - ti), Math.max(1f, kr - ti), strokeP);
                        }

                        // f) Chromatic Rainbow Dispersion Fringe on Lens Rim
                        if (dispF > 0.03f) {
                            int dispA = Math.min(195, Math.round(150f * dispF));
                            inner.set(rect);
                            inner.inset(0.55f * dp, 0.55f * dp);
                            strokeP.setStyle(Paint.Style.STROKE);
                            strokeP.setStrokeWidth(1.15f * dp);
                            strokeP.setShader(new LinearGradient(
                                    rect.left, rect.top, rect.right, rect.bottom,
                                    new int[]{
                                        (dispA << 24) | 0x0032E6FF,
                                        0x00FFFFFF,
                                        (dispA << 24) | 0x00FF5AC8
                                    },
                                    new float[]{0f, 0.5f, 1f},
                                    Shader.TileMode.CLAMP));
                            canvas.drawRoundRect(inner, Math.max(1f, kr - 0.5f * dp), Math.max(1f, kr - 0.5f * dp), strokeP);
                            strokeP.setShader(null);
                        }

                        // g) Crisp Diagonal Fresnel Rim
                        int rimHi = Math.min(250, Math.round((dark ? 118f : 215f) * rimF + pressMix * 35f));
                        int rimMid = Math.min(165, Math.round((dark ? 34f : 86f) * rimF));
                        int rimLo = Math.min(210, Math.round((dark ? 78f : 155f) * rimF));
                        inner.set(rect);
                        inner.inset(0.45f * dp, 0.45f * dp);
                        strokeP.setStyle(Paint.Style.STROKE);
                        strokeP.setStrokeWidth(0.95f * dp);
                        strokeP.setShader(new LinearGradient(
                                rect.left, rect.top, rect.right, rect.bottom,
                                new int[]{
                                    (rimHi << 24) | 0x00FFFFFF,
                                    (rimMid << 24) | 0x00FFFFFF,
                                    (rimLo << 24) | (dark ? 0x00DCE8FF : 0x00FFFFFF)
                                },
                                new float[]{0f, 0.55f, 1f},
                                Shader.TileMode.CLAMP));
                        canvas.drawRoundRect(inner, Math.max(1f, kr - 0.45f * dp), Math.max(1f, kr - 0.45f * dp), strokeP);
                        strokeP.setShader(null);
                    } else if (glassOn) {
                        // Bare borderless glass keys (KEY_GLASS == off): subtle hover pool only
                        if (isEnter) {
                            fillP.setColor(0x553F7FFF);
                            canvas.drawRoundRect(rect, kr, kr, fillP);
                        } else if (pressMix > 0.02f) {
                            fillP.setColor(((Math.round(64f * pressMix)) << 24) | 0x00FFFFFF);
                            canvas.drawRoundRect(rect, kr, kr, fillP);
                        }
                    } else {
                        // Standard flat non-glass fallback (GLASS_ON == off)
                        fillP.setColor(isEnter ? 0xFF3F7FFF : (dark ? 0xFF323642 : 0xFFFFFFFF));
                        canvas.drawRoundRect(rect, kr, kr, fillP);
                    }

                    // Active RGB & Lighting Overlay (controlled from Tab 3 "Ánh sáng")
                    float react = pressMix;
                    if ("ripple".equals(mode) && tapAge >= 0f && tapAge < 740f) {
                        float prog = tapAge / 740f;
                        float ring = 1f - Math.abs(dist - prog * innerW) / Math.max(24f, innerW * 0.25f);
                        if (ring > 0f) react = Math.max(react, ring * (1f - prog));
                    } else if ("reactive".equals(mode) && tapAge >= 900f) {
                        int autoIdx = (int) ((now / 460L) % 10L);
                        if (r == (numRow ? 1 : 0) && c == autoIdx) react = 1f - ((now % 460L) / 460f);
                    }

                    int kCol = LiquidBridge.computeLiquidKeyRgbColor(
                            mode, rgbCol, speed, bl, cx, cy, padX, padY, innerW, innerH, react, now);
                    float nx = (cx - padX) / Math.max(1f, innerW);
                    float ny = (cy - padY) / Math.max(1f, innerH);
                    float inten = LiquidBridge.computeLiquidKeyRgbIntensity(mode, speed, bl, nx, ny, react, now);
                    if (pressOn && pressMix > 0.02f) {
                        kCol = BramsEffects.lerpColor(pressMix * 0.88f, kCol, pressCol);
                        inten = Math.max(inten, pressMix * 0.95f);
                    }

                    if (inten > 0.02f && (!"off".equals(mode) || bl != 50 || (pressOn && pressMix > 0.02f))) {
                        int fa = Math.min(165, Math.round(48f * inten + pressMix * 34f));
                        int ra = Math.min(242, Math.round(182f * inten + pressMix * 44f));
                        fillP.setShader(null);
                        fillP.setColor((fa << 24) | (kCol & 0x00FFFFFF));
                        canvas.drawRoundRect(rect, kr, kr, fillP);
                        inner.set(rect);
                        inner.inset(0.6f * dp, 0.6f * dp);
                        strokeP.setStyle(Paint.Style.STROKE);
                        strokeP.setShader(null);
                        strokeP.setStrokeWidth(1.3f * dp);
                        strokeP.setColor((ra << 24) | (kCol & 0x00FFFFFF));
                        canvas.drawRoundRect(inner, Math.max(1f, kr - 0.6f * dp), Math.max(1f, kr - 0.6f * dp), strokeP);
                    }

                    if (reflOn && pressMix > emitStrength && pressMix > 0.08f) {
                        emitStrength = pressMix;
                        emitCx = cx;
                        emitCy = cy;
                        emitCol = (pressOn ? pressCol : kCol) | 0xFF000000;
                    }

                    String drawLbl = "GBrams".equals(lbl) ? resolveSpaceKeyLabel(hideSpace) : lbl;
                    if (!drawLbl.isEmpty()) {
                        txtP.setColor((isEnter && (!glassOn || !keyGlass || !dark))
                                ? 0xFFFFFFFF
                                : (dark ? 0xF5FFFFFF : 0xE615161C));
                        if ("GBrams".equals(lbl) || "?123".equals(lbl)) {
                            txtP.setTextSize(9.5f * dp);
                        } else {
                            txtP.setTextSize(11f * dp);
                        }
                        canvas.drawText(drawLbl, cx, cy + 3.6f * dp, txtP);
                    }
                    curX += kw + gapX;
                }
            }

            // Neighbor edge reflection glow when touching preview keys
            if (reflOn && emitStrength > 0.08f && reflPct > 0) {
                float reach = 52f * dp;
                int glowA = Math.min(120, Math.round(95f * (reflPct / 100f) * emitStrength));
                if (glowA > 4) {
                    fillP.setShader(new RadialGradient(
                            emitCx, emitCy, reach,
                            (glowA << 24) | (emitCol & 0x00FFFFFF),
                            0x00FFFFFF & emitCol,
                            Shader.TileMode.CLAMP));
                    canvas.drawCircle(emitCx, emitCy, reach, fillP);
                    fillP.setShader(null);
                }
            }
        }
    }

    /** Verbatim animated 5-blob radial gradient backdrop from LiquidGboard 18.6.3 SettingsActivity.BlobView. */
    public static final class LiquidBlobBackdrop extends View {
        static final int[] DARK_COLS = {-12616449, -6071041, -14628944, -41073, -24001};
        static final int[] LIGHT_COLS = {-9461505, -3957761, -8395822, -24641, -12150};
        static final float[] SPEED = {0.11f, 0.08f, 0.13f, 0.09f, 0.07f};
        static final float[] PHASE = {0.0f, 1.7f, 3.1f, 4.4f, 5.2f};

        private final int base;
        private final Shader[] shaders = new Shader[DARK_COLS.length];
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Matrix m = new Matrix();
        private final long t0 = SystemClock.uptimeMillis();
        private long activeSinceMs = SystemClock.uptimeMillis();
        private boolean running = false;

        private final Runnable tick = new Runnable() {
            @Override
            public void run() {
                if (!running || !isShown()) return;
                invalidate();
                if (SystemClock.uptimeMillis() - activeSinceMs <= 12_000L) {
                    postDelayed(this, 64L);
                }
            }
        };

        LiquidBlobBackdrop(Context ctx, boolean dark, int baseColor) {
            super(ctx);
            this.base = baseColor;
            int[] cols = dark ? DARK_COLS : LIGHT_COLS;
            int alpha = dark ? 150 : 190;
            for (int i = 0; i < cols.length; i++) {
                int rgb = cols[i] & 0x00FFFFFF;
                shaders[i] = new RadialGradient(
                        0f, 0f, 1f,
                        new int[]{(alpha << 24) | rgb, ((alpha / 2) << 24) | rgb, rgb},
                        new float[]{0f, 0.5f, 1f},
                        Shader.TileMode.CLAMP);
            }
        }

        float elapsedSeconds(long nowMs) {
            return (nowMs - t0) / 1000f;
        }

        public void setRunning(boolean run) {
            running = run;
            removeCallbacks(tick);
            if (run && getVisibility() == View.VISIBLE) {
                activeSinceMs = SystemClock.uptimeMillis();
                post(tick);
            }
        }

        public void notifyActivityTouch() {
            if (running && getVisibility() == View.VISIBLE) {
                long now = SystemClock.uptimeMillis();
                boolean wasAsleep = (now - activeSinceMs) > 12_000L;
                activeSinceMs = now;
                if (wasAsleep) {
                    removeCallbacks(tick);
                    post(tick);
                }
            }
        }

        @Override
        protected void onDetachedFromWindow() {
            running = false;
            removeCallbacks(tick);
            super.onDetachedFromWindow();
        }

        @Override
        protected void onDraw(Canvas canvas) {
            canvas.drawColor(base);
            float t = (SystemClock.uptimeMillis() - t0) / 1000f;
            float w = getWidth();
            float h = getHeight();
            if (w <= 0f || h <= 0f) return;
            float max = Math.max(w, h);
            for (int i = 0; i < shaders.length; i++) {
                double ang = (SPEED[i] * t * 2.0 * Math.PI) + PHASE[i];
                float cx = (((float) Math.sin(ang) * 0.38f) + 0.5f) * w;
                float cy = (((float) Math.cos(0.7 * ang + i) * 0.3f) + 0.5f) * h;
                float rad = (((float) Math.sin(0.5 * ang + i) * 0.08f) + 0.3f) * max;
                m.reset();
                m.postScale(rad, rad);
                m.postTranslate(cx, cy);
                shaders[i].setLocalMatrix(m);
                paint.setShader(shaders[i]);
                canvas.drawCircle(cx, cy, rad, paint);
            }
        }
    }
}
