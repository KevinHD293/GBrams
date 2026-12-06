package com.bramsgboard.mod;

import android.R;
import android.animation.LayoutTransition;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.drawable.GradientDrawable;
import android.os.Process;
import android.os.SystemClock;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.widget.CompoundButton;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import android.graphics.RectF;
import android.graphics.SweepGradient;
import com.liquidglass.kb.LiquidBridge;
import com.liquidglass.kb.Prefs;

/**
 * Verbatim LiquidGboard 18.6.3 (v1.02) Appearance Settings UI mounted when the user selects
 * "Liquid" in Tab 1 ("Giao diện"). Reads & writes com.liquidglass.kb.Prefs ("liquid_glass")
 * directly so the real com.liquidglass.kb engine renders the keyboard identically to LiquidGboard!
 */
public final class LiquidThemesUi {
    private static final int MATCH = -1;
    private static final int WRAP = -2;

    /** Exact 8 fine-tune sliders from com.liquidglass.kb.SettingsActivity (LiquidGboard 18.6.3 v1.02). */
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

    private LiquidThemesUi() {}

    /** Exact default values matching com.liquidglass.kb.Prefs.defInt(String) in LiquidGboard 18.6.3. */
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

    /** Creates LiquidGboard 18.6.3's animated 5-blob backdrop so live glass keys refract real colors. */
    public static LiquidBlobBackdrop createBlobBackdrop(Context ctx, boolean dark) {
        int baseBg = dark ? 0xFF0B0D12 : 0xFFF1F3F7;
        return new LiquidBlobBackdrop(ctx, dark, baseBg);
    }

    public static void populateLiquidTab(final BramsSettingsActivity act, final LinearLayout host) {
        final Context ctx = act;
        final boolean dark = act.dark;
        final float dp = act.dp;
        final SharedPreferences sp = Prefs.get(ctx);

        // Exact LiquidGboard 18.6.3 v1.02 color tokens (from com.liquidglass.kb.SettingsActivity)
        final int fg = dark ? 0xFFF2F3F7 : 0xFF15161C;
        final int sub = dark ? 0xB3F2F3F7 : 0xB315161C;
        final int cardFill = dark ? 0x551D2027 : 0x81FFFFFF;
        final int fill = dark ? 0x33FFFFFF : 0x14000000;
        final int accent = 0xFF3F7FFF;

        // 1. Hero Header Banner (LiquidGboard 18.6.3 v1.02)
        LinearLayout heroRow = new LinearLayout(ctx);
        heroRow.setOrientation(LinearLayout.HORIZONTAL);
        heroRow.setGravity(Gravity.CENTER_VERTICAL);
        heroRow.setPadding(Math.round(dp * 4f), Math.round(dp * 8f), Math.round(dp * 4f), Math.round(dp * 2f));

        LinearLayout heroTextCol = new LinearLayout(ctx);
        heroTextCol.setOrientation(LinearLayout.VERTICAL);

        LinearLayout titleLine = new LinearLayout(ctx);
        titleLine.setOrientation(LinearLayout.HORIZONTAL);
        titleLine.setGravity(Gravity.CENTER_VERTICAL);
        titleLine.addView(liqLabel(ctx, "LiquidGboard", 22, fg, true));

        TextView badge = liqLabel(ctx, "18.6.3 · v1.02", 11, accent, true);
        GradientDrawable badgeBg = new GradientDrawable();
        badgeBg.setCornerRadius(dp * 10f);
        badgeBg.setColor((accent & 0x00FFFFFF) | 0x26000000);
        badge.setBackground(badgeBg);
        badge.setPadding(Math.round(dp * 8f), Math.round(dp * 2f), Math.round(dp * 8f), Math.round(dp * 2f));
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(WRAP, WRAP);
        blp.leftMargin = Math.round(dp * 8f);
        titleLine.addView(badge, blp);
        heroTextCol.addView(titleLine);

        TextView heroSub = liqLabel(ctx, "Engine kính lỏng nguyên bản — bàn phím, phím và cửa sổ nổi trở thành thấu kính thật", 13, sub, false);
        heroSub.setPadding(0, Math.round(dp * 2f), 0, 0);
        heroTextCol.addView(heroSub);
        heroRow.addView(heroTextCol, new LinearLayout.LayoutParams(0, WRAP, 1f));
        host.addView(heroRow, new LinearLayout.LayoutParams(MATCH, WRAP));

        // 2. "Giao diện" ("Look") — Exact LiquidGboard 18.6.3 Appearance Card & 8 Fine-Tune Sliders
        addSectionTitle(ctx, host, "Giao diện kính lỏng", sub, dp);
        LinearLayout lookCard = createGlassCard(ctx, dp);

        addToggle(ctx, lookCard, sp, Prefs.GLASS_ON,
                "Bàn phím kính lỏng",
                "Bàn phím, phím và cửa sổ nổi trở thành kính",
                fg, sub, accent, dark, dp,
                new ToggleHook() {
                    @Override
                    public void onChanged(boolean checked) {
                        BramsThemes.setLiquidGlassToggleSaved(ctx, checked);
                    }
                });

        boolean honorAvail = LiquidBridge.isHonorAvailable();
        if (honorAvail) {
            addToggle(ctx, lookCard, sp, Prefs.FOLLOW_SYSTEM,
                    "Theo độ trong suốt của hệ thống",
                    "Cùng thanh trượt và lựa chọn lỏng / mờ như Cài đặt › Màn hình › Độ trong suốt. Hiện tại: "
                            + LiquidBridge.describeSystemGlass(ctx),
                    fg, sub, accent, dark, dp, null);
            addToggle(ctx, lookCard, sp, Prefs.ADAPT_COLOR,
                    "Nhãn phím thích ứng",
                    "Chữ đen trên ứng dụng sáng, chữ trắng trên ứng dụng tối",
                    fg, sub, accent, dark, dp, null);
            addToggle(ctx, lookCard, sp, Prefs.WINDOW_BLUR,
                    "Làm mờ cửa sổ",
                    "Làm mờ thật phía sau toàn bộ bàn phím, theo hình dạng của kính",
                    fg, sub, accent, dark, dp, null);
        }

        addToggle(ctx, lookCard, sp, Prefs.KEY_GLASS,
                "Phím kính",
                "Mỗi phím là một thấu kính riêng",
                fg, sub, accent, dark, dp, null);

        addToggle(ctx, lookCard, sp, Prefs.POPUP_GLASS,
                "Cửa sổ nổi kính",
                "Xem trước phím và bộ chọn dấu",
                fg, sub, accent, dark, dp, null);

        if (honorAvail || Prefs.b(ctx, Prefs.UNIVERSAL)) {
            addToggle(ctx, lookCard, sp, Prefs.UNIVERSAL,
                    "Xem trước kính phổ quát",
                    "Giao diện LiquidGboard trên điện thoại không có MagicOS 11. Khởi động lại bàn phím",
                    fg, sub, accent, dark, dp,
                    new ToggleHook() {
                        @Override
                        public void onChanged(boolean checked) {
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

        attachFineTuneSection(ctx, lookCard, sp, fg, sub, fill, accent, dark, dp);
        mountGlassCard(host, lookCard, cardFill, dark, dp);

        // 3. ĐÈN LED RGB & ÁNH SÁNG MẶT KÍNH (Full 13 RGB Modes + Color + Speed + Backlight + Press Glow!)
        addSectionTitle(ctx, host, "Đèn LED RGB & Ánh sáng mặt kính", sub, dp);
        attachLiquidRgbLightingCard(act, host, fg, sub, fill, cardFill, accent, dark, dp);

        // 4. Liquid Keyboard Surface Extras ("Gõ phím" card from LiquidGboard 18.6.3)
        addSectionTitle(ctx, host, "Tiện ích mặt kính", sub, dp);
        LinearLayout extraCard = createGlassCard(ctx, dp);
        addToggle(ctx, extraCard, sp, Prefs.HIDE_SPACE_LABEL,
                "Thanh dấu cách gọn",
                "Ẩn tên ngôn ngữ trên phím cách",
                fg, sub, accent, dark, dp, null);
        addToggle(ctx, extraCard, sp, Prefs.SMART_CLIP,
                "Chip khay nhớ tạm thông minh",
                "Mã, số và liên kết đã sao chép nổi lên thành một chip kính để dán",
                fg, sub, accent, dark, dp, null);
        addToggle(ctx, extraCard, sp, Prefs.SWIPE_DISMISS,
                "Vuốt xuống để ẩn",
                "Vuốt xuống trên thanh gợi ý để ẩn bàn phím",
                fg, sub, accent, dark, dp, null);
        addToggle(ctx, extraCard, sp, Prefs.LONG_EDIT,
                "Phím tắt khi nhấn giữ (A/C/X/V/Z/Y)",
                "Giữ phím chữ để chọn tất cả, sao chép, cắt, dán, hoàn tác, làm lại",
                fg, sub, accent, dark, dp, null);
        addActionRow(ctx, extraCard,
                "Tuỳ chỉnh sơ đồ phím tắt nhấn giữ",
                "Đổi phím gán cho từng thao tác chỉnh sửa nhanh",
                "›", fg, sub, dark, dp,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        try {
                            Intent it = new Intent(ctx, com.liquidglass.kb.SettingsActivity.class);
                            it.putExtra("section", "longedit");
                            ctx.startActivity(it);
                        } catch (Throwable ignore) {}
                    }
                });
        mountGlassCard(host, extraCard, cardFill, dark, dp);
    }

    private interface ToggleHook {
        void onChanged(boolean checked);
    }

    private static void attachFineTuneSection(
            final Context ctx, final LinearLayout parentCard, final SharedPreferences sp,
            int fg, int sub, int fill, int accent, boolean dark, float dp) {
        final LinearLayout drawer = new LinearLayout(ctx);
        drawer.setOrientation(LinearLayout.VERTICAL);
        drawer.setVisibility(View.GONE);

        final TextView[] chevHolder = new TextView[1];
        LinearLayout headerRow = addActionRow(ctx, parentCard,
                "Tinh chỉnh kính",
                "Khúc xạ, độ dày, độ mờ sương, màu nhuộm và hơn thế",
                "⌄", fg, sub, dark, dp, null);
        chevHolder[0] = (TextView) headerRow.getTag();
        headerRow.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                boolean expand = drawer.getVisibility() != View.VISIBLE;
                drawer.setVisibility(expand ? View.VISIBLE : View.GONE);
                if (chevHolder[0] != null) {
                    chevHolder[0].animate().rotation(expand ? 180f : 0f).setDuration(200L).start();
                }
            }
        });

        addSlider(ctx, drawer, sp, Prefs.REFRACTION, "Khúc xạ", "Độ mạnh mà phím bẻ cong hình ảnh phía sau", fg, sub, fill, accent, dark, dp);
        addSlider(ctx, drawer, sp, Prefs.THICKNESS, "Độ dày", null, fg, sub, fill, accent, dark, dp);
        addSlider(ctx, drawer, sp, Prefs.DEPTH, "Độ sâu", null, fg, sub, fill, accent, dark, dp);
        addSlider(ctx, drawer, sp, Prefs.DISPERSION, "Tán sắc", "Viền cầu vồng ở mép", fg, sub, fill, accent, dark, dp);
        addSlider(ctx, drawer, sp, Prefs.FROST, "Độ mờ sương", "Độ mờ của ứng dụng phía sau", fg, sub, fill, accent, dark, dp);
        addSlider(ctx, drawer, sp, Prefs.TINT, "Màu nhuộm", "Làm kính tối hoặc sáng hơn để chữ luôn dễ đọc", fg, sub, fill, accent, dark, dp);
        addSlider(ctx, drawer, sp, Prefs.EDGE, "Ánh sáng viền", null, fg, sub, fill, accent, dark, dp);
        addSlider(ctx, drawer, sp, Prefs.JELLY, "Độ lún khi nhấn", "Phím lún sâu bao nhiêu khi bạn nhấn", fg, sub, fill, accent, dark, dp);

        addActionRow(ctx, drawer, "Đặt lại kính về mặc định", null, "›", fg, sub, dark, dp,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        if (sp != null) {
                            SharedPreferences.Editor ed = sp.edit();
                            for (int i = 0; i < GLASS_SLIDERS.length; i++) {
                                ed.remove(GLASS_SLIDERS[i]);
                            }
                            ed.apply();
                        }
                        for (int i = 0; i < drawer.getChildCount(); i++) {
                            Object tag = drawer.getChildAt(i).getTag();
                            if (tag instanceof SeekBar) {
                                SeekBar sb = (SeekBar) tag;
                                String key = (String) sb.getTag();
                                sb.setProgress(defaultSliderValue(key));
                            }
                        }
                        Toast.makeText(ctx, "Đã đặt lại kính về mặc định", Toast.LENGTH_SHORT).show();
                    }
                });

        parentCard.addView(drawer, new LinearLayout.LayoutParams(MATCH, WRAP));
        parentCard.setLayoutTransition(new LayoutTransition());
    }

    private static TextView liqLabel(Context ctx, String text, int spSize, int color, boolean medium) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(spSize);
        tv.setTextColor(color);
        if (medium) {
            tv.setTypeface(AppleHigUi.cachedTypeface(1));
        }
        return tv;
    }

    private static void addSectionTitle(Context ctx, LinearLayout host, String title, int subCol, float dp) {
        TextView tv = liqLabel(ctx, title, 14, subCol, true);
        tv.setLetterSpacing(0.02f);
        tv.setPadding(Math.round(dp * 12f), Math.round(dp * 18f), 0, Math.round(dp * 8f));
        host.addView(tv, new LinearLayout.LayoutParams(MATCH, WRAP));
    }

    private static LinearLayout createGlassCard(Context ctx, float dp) {
        LinearLayout card = new LinearLayout(ctx);
        card.setOrientation(LinearLayout.VERTICAL);
        int p16 = Math.round(dp * 16f);
        card.setPadding(p16, Math.round(dp * 6f), p16, Math.round(dp * 6f));
        return card;
    }

    private static void mountGlassCard(
            LinearLayout host, final LinearLayout card, final int cardFill, final boolean dark, final float dp) {
        final float rad = dp * 28f;
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(MATCH, WRAP);
        lp.bottomMargin = Math.round(dp * 14f);
        host.addView(card, lp);
        card.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
            @Override
            public void onLayoutChange(View v, int l, int t, int r, int b, int ol, int ot, int or, int ob) {
                if (r - l == or - ol && b - t == ob - ot && v.getBackground() != null) {
                    return;
                }
                if (!LiquidBridge.applyHonorPanel(v, rad, dark)) {
                    GradientDrawable gd = new GradientDrawable();
                    gd.setCornerRadius(rad);
                    gd.setColor(cardFill);
                    gd.setStroke(Math.max(1, Math.round(dp)), dark ? 0x33FFFFFF : 0x67FFFFFF);
                    v.setBackground(gd);
                }
            }
        });
    }

    private static void addDividerIfNeeded(Context ctx, LinearLayout card, boolean dark, float dp) {
        if (card.getChildCount() == 0) return;
        View div = new View(ctx);
        div.setBackgroundColor(dark ? 0x1FFFFFFF : 0x1A000000);
        card.addView(div, new LinearLayout.LayoutParams(MATCH, Math.max(1, Math.round(dp * 0.6f))));
    }

    private static void addToggle(
            Context ctx, LinearLayout card, final SharedPreferences sp, final String key,
            String title, String summary, int fg, int sub, int accent, boolean dark, float dp,
            final ToggleHook hook) {
        addDividerIfNeeded(ctx, card, dark, dp);
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        int vPad = Math.round(dp * 14f);
        row.setPadding(0, vPad, 0, vPad);

        LinearLayout textCol = new LinearLayout(ctx);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.addView(liqLabel(ctx, title, 16, fg, false));
        if (summary != null) {
            textCol.addView(liqLabel(ctx, summary, 13, sub, false));
        }
        textCol.setPadding(0, 0, Math.round(dp * 12f), 0);
        row.addView(textCol, new LinearLayout.LayoutParams(0, WRAP, 1f));

        final Switch sw = new Switch(ctx);
        boolean initVal = sp != null ? sp.getBoolean(key, LiquidBridge.defBool(key)) : LiquidBridge.defBool(key);
        sw.setChecked(initVal);
        sw.setThumbTintList(new ColorStateList(
                new int[][]{new int[]{R.attr.state_checked}, new int[0]},
                new int[]{0xFFFFFFFF, dark ? 0xFFCFD3DC : 0xFFFFFFFF}));
        sw.setTrackTintList(new ColorStateList(
                new int[][]{new int[]{R.attr.state_checked}, new int[0]},
                new int[]{accent, dark ? 0x59FFFFFF : 0x59000000}));
        sw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                if (sp != null) sp.edit().putBoolean(key, isChecked).apply();
                if (hook != null) hook.onChanged(isChecked);
            }
        });
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                sw.toggle();
            }
        });
        row.addView(sw, new LinearLayout.LayoutParams(WRAP, WRAP));
        card.addView(row, new LinearLayout.LayoutParams(MATCH, WRAP));
    }

    private static void addSlider(
            Context ctx, LinearLayout card, final SharedPreferences sp, final String key,
            String title, String summary, int fg, int sub, int fill, int accent, boolean dark, float dp) {
        addDividerIfNeeded(ctx, card, dark, dp);
        LinearLayout wrap = new LinearLayout(ctx);
        wrap.setOrientation(LinearLayout.VERTICAL);
        wrap.setPadding(0, Math.round(dp * 12f), 0, Math.round(dp * 6f));

        LinearLayout topRow = new LinearLayout(ctx);
        topRow.setOrientation(LinearLayout.HORIZONTAL);
        topRow.setGravity(Gravity.CENTER_VERTICAL);
        topRow.addView(liqLabel(ctx, title, 16, fg, false), new LinearLayout.LayoutParams(0, WRAP, 1f));

        final TextView valPill = liqLabel(ctx, "", 13, fg, true);
        GradientDrawable pillBg = new GradientDrawable();
        pillBg.setCornerRadius(dp * 10f);
        pillBg.setColor(fill);
        valPill.setBackground(pillBg);
        valPill.setMinWidth(Math.round(dp * 36f));
        valPill.setGravity(Gravity.CENTER);
        valPill.setPadding(Math.round(dp * 8f), Math.round(dp * 2f), Math.round(dp * 8f), Math.round(dp * 2f));
        topRow.addView(valPill, new LinearLayout.LayoutParams(WRAP, WRAP));
        wrap.addView(topRow, new LinearLayout.LayoutParams(MATCH, WRAP));

        if (summary != null) {
            wrap.addView(liqLabel(ctx, summary, 13, sub, false));
        }

        SeekBar sb = new SeekBar(ctx);
        sb.setTag(key);
        wrap.setTag(sb);
        sb.setMax(100);
        int defV = defaultSliderValue(key);
        int curV = sp != null ? sp.getInt(key, defV) : defV;
        sb.setProgress(curV);
        valPill.setText(String.valueOf(curV));
        sb.setProgressTintList(ColorStateList.valueOf(accent));
        sb.setThumbTintList(ColorStateList.valueOf(accent));
        sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                valPill.setText(String.valueOf(progress));
                if (fromUser && sp != null) {
                    sp.edit().putInt(key, progress).apply();
                }
            }
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override
            public void onStopTrackingTouch(SeekBar seekBar) {
                if (sp != null) sp.edit().putInt(key, seekBar.getProgress()).apply();
            }
        });
        wrap.addView(sb, new LinearLayout.LayoutParams(MATCH, WRAP));
        card.addView(wrap, new LinearLayout.LayoutParams(MATCH, WRAP));
    }

    private static LinearLayout addActionRow(
            Context ctx, LinearLayout card, String title, String summary, String trailing,
            int fg, int sub, boolean dark, float dp, View.OnClickListener listener) {
        addDividerIfNeeded(ctx, card, dark, dp);
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        int vPad = Math.round(dp * 14f);
        row.setPadding(0, vPad, 0, vPad);

        LinearLayout textCol = new LinearLayout(ctx);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.addView(liqLabel(ctx, title, 16, fg, false));
        if (summary != null) {
            textCol.addView(liqLabel(ctx, summary, 13, sub, false));
        }
        row.addView(textCol, new LinearLayout.LayoutParams(0, WRAP, 1f));

        TextView rightTv = liqLabel(ctx, trailing, 22, sub, false);
        rightTv.setPadding(Math.round(dp * 12f), 0, Math.round(dp * 4f), 0);
        row.addView(rightTv, new LinearLayout.LayoutParams(WRAP, WRAP));
        row.setTag(rightTv);

        TypedValue tv = new TypedValue();
        if (ctx.getTheme().resolveAttribute(R.attr.selectableItemBackground, tv, true)) {
            row.setBackgroundResource(tv.resourceId);
        }
        if (listener != null) {
            row.setOnClickListener(listener);
        }
        card.addView(row, new LinearLayout.LayoutParams(MATCH, WRAP));
        return row;
    }

    private static void attachLiquidRgbLightingCard(
            final BramsSettingsActivity act, LinearLayout host,
            final int fg, final int sub, final int fill, int cardFill, final int accent,
            final boolean dark, final float dp) {
        final Context ctx = act;
        LinearLayout rgbCard = createGlassCard(ctx, dp);

        // Interactive Liquid Glass RGB Preview Strip
        final LiquidGlassRgbPreviewView preview = new LiquidGlassRgbPreviewView(ctx, dark, dp);
        LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(MATCH, Math.round(dp * 108f));
        plp.topMargin = Math.round(dp * 8f);
        plp.bottomMargin = Math.round(dp * 6f);
        rgbCard.addView(preview, plp);

        final TextView modeSummaryTv = liqLabel(ctx, "", 13, sub, false);
        modeSummaryTv.setPadding(0, Math.round(dp * 2f), 0, Math.round(dp * 6f));
        rgbCard.addView(modeSummaryTv, new LinearLayout.LayoutParams(MATCH, WRAP));

        // Horizontal 13-mode RGB selector chips (marked gbrams_no_tab_swipe via HorizontalScrollView)
        HorizontalScrollView modeHsv = new HorizontalScrollView(ctx);
        modeHsv.setHorizontalScrollBarEnabled(false);
        modeHsv.setClipToPadding(false);
        modeHsv.setPadding(0, Math.round(dp * 2f), 0, Math.round(dp * 10f));

        LinearLayout chipRow = new LinearLayout(ctx);
        chipRow.setOrientation(LinearLayout.HORIZONTAL);
        final int modeCount = BramsEffects.RGB_MODES.length;
        final TextView[] modeChips = new TextView[modeCount];

        final LinearLayout colorWrap = new LinearLayout(ctx);
        colorWrap.setOrientation(LinearLayout.VERTICAL);
        final LinearLayout speedWrap = new LinearLayout(ctx);
        speedWrap.setOrientation(LinearLayout.VERTICAL);

        final Runnable refreshRgbUi = new Runnable() {
            @Override
            public void run() {
                String cur = BramsEffects.getRgbMode(ctx);
                int selIdx = BramsEffects.rgbModeIndex(cur);
                modeSummaryTv.setText("Hiệu ứng đang chọn: "
                        + BramsEffects.RGB_LABELS_VI[selIdx]
                        + " · Chạm phím kính phía trên để thử gợn sóng");
                for (int i = 0; i < modeCount; i++) {
                    boolean chosen = (i == selIdx);
                    GradientDrawable bg = new GradientDrawable();
                    bg.setCornerRadius(dp * 14f);
                    bg.setColor(chosen
                            ? ((accent & 0x00FFFFFF) | (dark ? 0x42000000 : 0x24000000))
                            : fill);
                    if (chosen) {
                        bg.setStroke(Math.max(1, Math.round(dp * 1.4f)), accent);
                    }
                    modeChips[i].setBackground(bg);
                    modeChips[i].setTextColor(chosen ? accent : fg);
                    modeChips[i].setTypeface(AppleHigUi.cachedTypeface(chosen ? 1 : 0));
                }
                colorWrap.setVisibility(BramsEffects.modeUsesColor(cur) ? View.VISIBLE : View.GONE);
                speedWrap.setVisibility(BramsEffects.modeUsesSpeed(cur) ? View.VISIBLE : View.GONE);
                preview.wakePreview();
            }
        };

        for (int i = 0; i < modeCount; i++) {
            final String mId = BramsEffects.RGB_MODES[i];
            TextView chip = liqLabel(ctx, BramsEffects.RGB_LABELS_VI[i], 13, fg, false);
            chip.setSingleLine(true);
            chip.setPadding(Math.round(dp * 12f), Math.round(dp * 7f), Math.round(dp * 12f), Math.round(dp * 7f));
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    BramsEffects.setRgbMode(ctx, mId);
                    BramsSound.playFx(ctx, BramsSound.FX_SWITCH);
                    act.onSearchToggleMutated();
                    refreshRgbUi.run();
                }
            });
            modeChips[i] = chip;
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(WRAP, WRAP);
            if (i > 0) clp.leftMargin = Math.round(dp * 6f);
            chipRow.addView(chip, clp);
        }
        modeHsv.addView(chipRow);
        rgbCard.addView(modeHsv, new LinearLayout.LayoutParams(MATCH, WRAP));

        // RGB Color Swatches (Rainbow + 23 colors)
        addDividerIfNeeded(ctx, colorWrap, dark, dp);
        TextView colTitle = liqLabel(ctx, "Màu sắc LED RGB", 15, fg, false);
        colTitle.setPadding(0, Math.round(dp * 10f), 0, Math.round(dp * 6f));
        colorWrap.addView(colTitle);
        HorizontalScrollView colHsv = new HorizontalScrollView(ctx);
        colHsv.setHorizontalScrollBarEnabled(false);
        colHsv.setPadding(0, 0, 0, Math.round(dp * 10f));
        LinearLayout swRow = new LinearLayout(ctx);
        swRow.setOrientation(LinearLayout.HORIZONTAL);
        final int[] swatches = BramsEffects.RGB_SWATCHES;
        final LiquidSwatchDot[] dots = new LiquidSwatchDot[swatches.length];
        final Runnable refreshSwatches = new Runnable() {
            @Override
            public void run() {
                int curC = BramsEffects.getRgbColor(ctx);
                for (int i = 0; i < swatches.length; i++) {
                    dots[i].setChosen(swatches[i] == curC);
                }
            }
        };
        int dotPx = Math.round(dp * 32f);
        for (int i = 0; i < swatches.length; i++) {
            final int val = swatches[i];
            LiquidSwatchDot dot = new LiquidSwatchDot(ctx, val, accent, dp);
            dots[i] = dot;
            dot.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    BramsEffects.setRgbColor(ctx, val);
                    BramsSound.playFx(ctx, BramsSound.FX_SWITCH);
                    act.onSearchToggleMutated();
                    refreshSwatches.run();
                    preview.wakePreview();
                }
            });
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(dotPx, dotPx);
            if (i > 0) dlp.leftMargin = Math.round(dp * 8f);
            swRow.addView(dot, dlp);
        }
        refreshSwatches.run();
        colHsv.addView(swRow);
        colorWrap.addView(colHsv, new LinearLayout.LayoutParams(MATCH, WRAP));
        rgbCard.addView(colorWrap, new LinearLayout.LayoutParams(MATCH, WRAP));

        // RGB Effect Speed Slider
        addLiquidEffectSlider(ctx, speedWrap, "Tốc độ hiệu ứng RGB", BramsEffects.getRgbSpeed(ctx),
                fg, fill, accent, dark, dp, new EffectSliderHook() {
                    @Override public void onProgress(int val) {
                        BramsEffects.previewRgbSpeed(val);
                        preview.wakePreview();
                    }
                    @Override public void onStop(int val) {
                        BramsEffects.setRgbSpeed(ctx, val);
                        act.onSearchToggleMutated();
                        preview.wakePreview();
                    }
                });
        rgbCard.addView(speedWrap, new LinearLayout.LayoutParams(MATCH, WRAP));

        // Backlight Brightness Slider
        addLiquidEffectSlider(ctx, rgbCard, "Độ sáng đèn nền & viền kính", BramsEffects.getBacklight(ctx),
                fg, fill, accent, dark, dp, new EffectSliderHook() {
                    @Override public void onProgress(int val) {
                        BramsEffects.previewBacklight(val);
                        preview.wakePreview();
                    }
                    @Override public void onStop(int val) {
                        BramsEffects.setBacklight(ctx, val);
                        act.onSearchToggleMutated();
                        preview.wakePreview();
                    }
                });

        // Press Color & Edge Reflections quick toggles
        addLiquidEffectToggle(ctx, rgbCard,
                "Đổi màu phím kính khi nhấn",
                "Phát sáng mặt kính tại phím đang chạm",
                BramsEffects.isPressColorOn(ctx),
                fg, sub, accent, dark, dp,
                new ToggleHook() {
                    @Override
                    public void onChanged(boolean checked) {
                        BramsEffects.setPressColorOn(ctx, checked);
                        act.onSearchToggleMutated();
                        preview.wakePreview();
                    }
                });

        addLiquidEffectToggle(ctx, rgbCard,
                "Hắt sáng cạnh phím kế bên",
                "Truyền ánh sáng màu sang viền kính các phím lân cận khi gõ",
                BramsEffects.isReflections(ctx),
                fg, sub, accent, dark, dp,
                new ToggleHook() {
                    @Override
                    public void onChanged(boolean checked) {
                        BramsEffects.setReflections(ctx, checked);
                        act.onSearchToggleMutated();
                        preview.wakePreview();
                    }
                });

        addActionRow(ctx, rgbCard,
                "Mở bảng Ánh sáng nâng cao",
                "Tuỳ chỉnh nguồn màu nhấn, cường độ hắt sáng & 13 mô phỏng chi tiết",
                "›", fg, sub, dark, dp,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        BramsSound.playFx(ctx, BramsSound.FX_SWITCH);
                        act.switchToTab(2);
                    }
                });

        refreshRgbUi.run();
        mountGlassCard(host, rgbCard, cardFill, dark, dp);
    }

    private interface EffectSliderHook {
        void onProgress(int val);
        void onStop(int val);
    }

    private static void addLiquidEffectSlider(
            Context ctx, LinearLayout card, String title, int initVal,
            int fg, int fill, int accent, boolean dark, float dp, final EffectSliderHook hook) {
        addDividerIfNeeded(ctx, card, dark, dp);
        LinearLayout wrap = new LinearLayout(ctx);
        wrap.setOrientation(LinearLayout.VERTICAL);
        wrap.setPadding(0, Math.round(dp * 11f), 0, Math.round(dp * 6f));

        LinearLayout topRow = new LinearLayout(ctx);
        topRow.setOrientation(LinearLayout.HORIZONTAL);
        topRow.setGravity(Gravity.CENTER_VERTICAL);
        topRow.addView(liqLabel(ctx, title, 15, fg, false), new LinearLayout.LayoutParams(0, WRAP, 1f));

        final TextView valPill = liqLabel(ctx, initVal + "%", 13, fg, true);
        GradientDrawable pillBg = new GradientDrawable();
        pillBg.setCornerRadius(dp * 10f);
        pillBg.setColor(fill);
        valPill.setBackground(pillBg);
        valPill.setMinWidth(Math.round(dp * 42f));
        valPill.setGravity(Gravity.CENTER);
        valPill.setPadding(Math.round(dp * 8f), Math.round(dp * 2f), Math.round(dp * 8f), Math.round(dp * 2f));
        topRow.addView(valPill, new LinearLayout.LayoutParams(WRAP, WRAP));
        wrap.addView(topRow, new LinearLayout.LayoutParams(MATCH, WRAP));

        SeekBar sb = new SeekBar(ctx);
        sb.setMax(100);
        sb.setProgress(initVal);
        sb.setProgressTintList(ColorStateList.valueOf(accent));
        sb.setThumbTintList(ColorStateList.valueOf(accent));
        sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                valPill.setText(progress + "%");
                if (fromUser && hook != null) hook.onProgress(progress);
            }
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override
            public void onStopTrackingTouch(SeekBar seekBar) {
                if (hook != null) hook.onStop(seekBar.getProgress());
            }
        });
        wrap.addView(sb, new LinearLayout.LayoutParams(MATCH, WRAP));
        card.addView(wrap, new LinearLayout.LayoutParams(MATCH, WRAP));
    }

    private static void addLiquidEffectToggle(
            Context ctx, LinearLayout card, String title, String summary, boolean initVal,
            int fg, int sub, int accent, boolean dark, float dp, final ToggleHook hook) {
        addDividerIfNeeded(ctx, card, dark, dp);
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        int vPad = Math.round(dp * 12f);
        row.setPadding(0, vPad, 0, vPad);

        LinearLayout textCol = new LinearLayout(ctx);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.addView(liqLabel(ctx, title, 15, fg, false));
        if (summary != null) {
            textCol.addView(liqLabel(ctx, summary, 12, sub, false));
        }
        textCol.setPadding(0, 0, Math.round(dp * 12f), 0);
        row.addView(textCol, new LinearLayout.LayoutParams(0, WRAP, 1f));

        final Switch sw = new Switch(ctx);
        sw.setChecked(initVal);
        sw.setThumbTintList(new ColorStateList(
                new int[][]{new int[]{R.attr.state_checked}, new int[0]},
                new int[]{0xFFFFFFFF, dark ? 0xFFCFD3DC : 0xFFFFFFFF}));
        sw.setTrackTintList(new ColorStateList(
                new int[][]{new int[]{R.attr.state_checked}, new int[0]},
                new int[]{accent, dark ? 0x59FFFFFF : 0x59000000}));
        sw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                if (hook != null) hook.onChanged(isChecked);
            }
        });
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                sw.toggle();
            }
        });
        row.addView(sw, new LinearLayout.LayoutParams(WRAP, WRAP));
        card.addView(row, new LinearLayout.LayoutParams(MATCH, WRAP));
    }

    private static final class LiquidSwatchDot extends View {
        private static final int[] RAINBOW = {
            0xFFFF1744, 0xFFFF9100, 0xFFFFEA00, 0xFF00E676, 0xFF00E5FF, 0xFF2979FF, 0xFFD500F9, 0xFFFF1744
        };
        private final int val;
        private final int ringCol;
        private final float dp;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private SweepGradient sweep;
        private boolean chosen;

        LiquidSwatchDot(Context ctx, int val, int ringCol, float dp) {
            super(ctx);
            this.val = val;
            this.ringCol = ringCol;
            this.dp = dp;
        }

        void setChosen(boolean c) {
            if (chosen != c) {
                chosen = c;
                invalidate();
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float cx = getWidth() * 0.5f;
            float cy = getHeight() * 0.5f;
            float r = Math.min(cx, cy) - dp * 2.4f;
            paint.setStyle(Paint.Style.FILL);
            if (val == 1) {
                if (sweep == null && cx > 0f) {
                    sweep = new SweepGradient(cx, cy, RAINBOW, null);
                }
                paint.setShader(sweep);
                canvas.drawCircle(cx, cy, r, paint);
                paint.setShader(null);
            } else {
                paint.setColor(val | 0xFF000000);
                canvas.drawCircle(cx, cy, r, paint);
            }
            paint.setStyle(Paint.Style.STROKE);
            if (chosen) {
                paint.setStrokeWidth(2.2f * dp);
                paint.setColor(ringCol);
                canvas.drawCircle(cx, cy, r + dp * 1.4f, paint);
            } else {
                paint.setStrokeWidth(0.9f * dp);
                paint.setColor(0x44FFFFFF);
                canvas.drawCircle(cx, cy, r, paint);
            }
        }
    }

    /** Interactive translucent Liquid-glass mini keyboard previewing live RGB LED, press glow & ripples. */
    public static final class LiquidGlassRgbPreviewView extends View implements Runnable {
        private static final String[][] ROWS = {
            {"Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"},
            {"A", "S", "D", "F", "G", "H", "J", "K", "L"},
            {"⇧", "Z", "X", "C", " ", "⌫", "⏎"}
        };
        private final boolean dark;
        private final float dp;
        private final Paint fillP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint strokeP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint txtP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private final RectF inner = new RectF();
        private boolean attached;
        private long wakeMs;
        private float tapX = -1f;
        private float tapY = -1f;
        private long tapAtMs;

        public LiquidGlassRgbPreviewView(Context ctx, boolean dark, float dp) {
            super(ctx);
            this.dark = dark;
            this.dp = dp;
            setTag("gbrams_no_tab_swipe");
            txtP.setTextAlign(Paint.Align.CENTER);
            txtP.setTypeface(AppleHigUi.cachedTypeface(1));
        }

        public void wakePreview() {
            wakeMs = SystemClock.uptimeMillis();
            removeCallbacks(this);
            if (attached && isShown()) {
                postOnAnimation(this);
            } else {
                invalidate();
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent event) {
            if (event == null) return false;
            int a = event.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN || a == MotionEvent.ACTION_MOVE) {
                tapX = event.getX();
                tapY = event.getY();
                tapAtMs = SystemClock.uptimeMillis();
                if (a == MotionEvent.ACTION_DOWN) {
                    BramsSound.playFx(getContext(), BramsSound.FX_SWITCH);
                }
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
            postOnAnimation(this);
        }

        @Override
        protected void onDetachedFromWindow() {
            attached = false;
            removeCallbacks(this);
            super.onDetachedFromWindow();
        }

        @Override
        public void run() {
            if (!attached || !isShown()) return;
            invalidate();
            long now = SystemClock.uptimeMillis();
            String mode = BramsEffects.getRgbMode(getContext());
            boolean animTap = (now - tapAtMs) < 760L;
            boolean dyn = !"off".equals(mode) && !"static".equals(mode);
            if (animTap || (dyn && (now - wakeMs) < 9000L)) {
                postDelayed(this, 42L);
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float w = getWidth();
            float h = getHeight();
            if (w <= 0f || h <= 0f) return;
            Context ctx = getContext();
            long now = SystemClock.uptimeMillis();

            String mode = BramsEffects.getRgbMode(ctx);
            int rgbCol = BramsEffects.getRgbColor(ctx);
            int speed = BramsEffects.getRgbSpeed(ctx);
            int bl = BramsEffects.getBacklight(ctx);
            boolean pressOn = BramsEffects.isPressColorOn(ctx);
            int pressCol = BramsEffects.getPressColor(ctx) | 0xFF000000;

            rect.set(0f, 0f, w, h);
            fillP.setStyle(Paint.Style.FILL);
            fillP.setColor(dark ? 0x4810131A : 0x52FFFFFF);
            canvas.drawRoundRect(rect, 16f * dp, 16f * dp, fillP);
            strokeP.setStyle(Paint.Style.STROKE);
            strokeP.setStrokeWidth(dp);
            strokeP.setColor(dark ? 0x30FFFFFF : 0x66FFFFFF);
            canvas.drawRoundRect(rect, 16f * dp, 16f * dp, strokeP);

            float padX = 7f * dp;
            float padY = 7f * dp;
            float innerW = w - padX * 2f;
            float innerH = h - padY * 2f;
            float gap = 4f * dp;
            float rowH = (innerH - gap * 2f) / 3f;
            float kr = Math.min(8f * dp, rowH * 0.45f);
            txtP.setTextSize(10.5f * dp);

            for (int r = 0; r < 3; r++) {
                String[] rowKeys = ROWS[r];
                float top = padY + r * (rowH + gap);
                float inset = (r == 1) ? innerW * 0.045f : 0f;
                float availW = innerW - inset * 2f;
                float totalUnits = (r == 2) ? 9.4f : rowKeys.length;
                float unitW = (availW - gap * (rowKeys.length - 1)) / totalUnits;
                float curX = padX + inset;

                for (int c = 0; c < rowKeys.length; c++) {
                    String lbl = rowKeys[c];
                    float mult = (r == 2) ? (" ".equals(lbl) ? 3.4f : 1.0f) : 1.0f;
                    float kw = unitW * mult;
                    rect.set(curX, top, curX + kw, top + rowH);
                    float cx = rect.centerX();
                    float cy = rect.centerY();

                    // Base frosted Liquid glass keycap
                    fillP.setColor(dark ? 0x2EFFFFFF : 0x68FFFFFF);
                    canvas.drawRoundRect(rect, kr, kr, fillP);

                    float tapAge = (tapAtMs > 0L) ? (now - tapAtMs) : 9999f;
                    float dist = (tapX >= 0f) ? (float) Math.hypot(cx - tapX, cy - tapY) : 9999f;
                    float pressMix = (tapAge >= 0f && tapAge < 420f && dist < kw * 0.85f)
                            ? (1f - tapAge / 420f)
                            : 0f;
                    float react = pressMix;
                    if ("ripple".equals(mode) && tapAge >= 0f && tapAge < 740f) {
                        float prog = tapAge / 740f;
                        float ring = 1f - Math.abs(dist - prog * innerW) / Math.max(24f, innerW * 0.25f);
                        if (ring > 0f) react = Math.max(react, ring * (1f - prog));
                    } else if ("reactive".equals(mode) && tapAge >= 900f) {
                        int autoIdx = (int) ((now / 460L) % 10L);
                        if (r == 0 && c == autoIdx) react = 1f - ((now % 460L) / 460f);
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

                    if (inten > 0.02f && (!"off".equals(mode) || bl != 50 || pressMix > 0.02f)) {
                        int fa = Math.min(180, Math.round(56f * inten + pressMix * 36f));
                        int ra = Math.min(245, Math.round(188f * inten + pressMix * 44f));
                        fillP.setColor((fa << 24) | (kCol & 0x00FFFFFF));
                        canvas.drawRoundRect(rect, kr, kr, fillP);
                        inner.set(rect);
                        inner.inset(0.6f * dp, 0.6f * dp);
                        strokeP.setStrokeWidth(1.3f * dp);
                        strokeP.setColor((ra << 24) | (kCol & 0x00FFFFFF));
                        canvas.drawRoundRect(inner, Math.max(1f, kr - 0.6f * dp), Math.max(1f, kr - 0.6f * dp), strokeP);
                    } else {
                        strokeP.setStrokeWidth(0.8f * dp);
                        strokeP.setColor(dark ? 0x38FFFFFF : 0x78FFFFFF);
                        canvas.drawRoundRect(rect, kr, kr, strokeP);
                    }

                    txtP.setColor(dark ? 0xF2FFFFFF : 0xDE15161C);
                    if (!" ".equals(lbl)) {
                        canvas.drawText(lbl, cx, cy + 3.6f * dp, txtP);
                    } else {
                        txtP.setTextSize(9f * dp);
                        canvas.drawText("Liquid RGB", cx, cy + 3.2f * dp, txtP);
                        txtP.setTextSize(10.5f * dp);
                    }
                    curX += kw + gap;
                }
            }
        }
    }

    /** Verbatim animated 5-blob radial gradient backdrop from LiquidGboard 18.6.3 SettingsActivity.BlobView. */
    public static final class LiquidBlobBackdrop extends View {
        private static final int[] DARK_COLS = {-12616449, -6071041, -14628944, -41073, -24001};
        private static final int[] LIGHT_COLS = {-9461505, -3957761, -8395822, -24641, -12150};
        private static final float[] SPEED = {0.11f, 0.08f, 0.13f, 0.09f, 0.07f};
        private static final float[] PHASE = {0.0f, 1.7f, 3.1f, 4.4f, 5.2f};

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
                    postDelayed(this, 80L);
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
