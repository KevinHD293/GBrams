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
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Process;
import android.os.SystemClock;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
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

        // 2. "Thử ngay" ("Try it") Live Glass Refraction Box (exact LiquidGboard 18.6.3 card)
        addSectionTitle(ctx, host, "Thử ngay", sub, dp);
        LinearLayout tryCard = createGlassCard(ctx, dp);
        EditText tryEdit = new EditText(ctx);
        tryEdit.setHint("Gõ ở đây để cảm nhận kính lỏng trực tiếp");
        tryEdit.setTextColor(fg);
        tryEdit.setHintTextColor(sub);
        tryEdit.setInputType(131073);
        tryEdit.setGravity(Gravity.TOP | Gravity.START);
        tryEdit.setMinLines(2);
        GradientDrawable tryBg = new GradientDrawable();
        tryBg.setCornerRadius(dp * 18f);
        tryBg.setColor(fill);
        tryEdit.setBackground(tryBg);
        int p14 = Math.round(dp * 14f);
        tryEdit.setPadding(p14, p14, p14, p14);
        LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(MATCH, WRAP);
        elp.setMargins(0, Math.round(dp * 10f), 0, Math.round(dp * 10f));
        tryCard.addView(tryEdit, elp);
        mountGlassCard(host, tryCard, cardFill, dark, dp);

        // 3. "Giao diện" ("Look") — Exact LiquidGboard 18.6.3 Appearance Card & 8 Fine-Tune Sliders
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
        addActionRow(ctx, extraCard,
                "Phím tắt khi nhấn giữ (Long-press editing)",
                "Giữ A, C, X, V, Z hoặc Y để chọn tất cả, sao chép, cắt, dán, hoàn tác, làm lại",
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
