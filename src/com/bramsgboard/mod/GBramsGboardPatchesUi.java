package com.bramsgboard.mod;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.content.res.ColorStateList;
import android.os.Build;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * Apple HIG controls for the GboardPatches features bundled in the stock Gboard engine:
 * key press effects, expression-footer tab order, and the custom-symbol keyboard tab.
 * All values are written to the same SharedPreferences files read by the GboardPatches runtime.
 */
public final class GBramsGboardPatchesUi {
    private static final int MATCH = -1;
    private static final int WRAP = -2;

    private static final String PREF_FILE_PATCHES = "gboard_patches_settings";
    private static final String PREF_FILE_FOOTER_ORDER = "gboard_symbol_footer_order";

    private static final String KEY_EFFECTS_MASTER = "pref_key_effects_master_enabled";
    private static final String KEY_EFFECT_MODE = "pref_key_effects_mode";
    private static final String KEY_EFFECT_INTENSITY = "pref_key_effects_intensity";
    private static final String KEY_EFFECT_PALETTE = "pref_key_effects_palette";
    private static final String KEY_KEY_COLOR_MODE = "pref_key_effects_key_color_mode";
    private static final String KEY_KEY_COLOR_PALETTE = "pref_key_effects_key_color_palette";
    private static final String KEY_KEY_MOTION_MODE = "pref_key_effects_key_motion_mode";
    private static final String KEY_MOTION_ON_SUGGESTIONS = "pref_key_effects_motion_on_suggestions";
    private static final String KEY_EFFECT_CUSTOM_COLORS = "pref_key_effects_custom_colors";
    private static final String KEY_KEY_COLOR_CUSTOM_COLORS = "pref_key_effects_key_color_custom_colors";
    private static final String KEY_FOOTER_ORDER = "pref_symbol_footer_order";

    private static final int DEFAULT_EFFECT_MODE = 3;
    private static final int DEFAULT_EFFECT_INTENSITY = 0x55;
    private static final int DEFAULT_EFFECT_PALETTE = 0;
    private static final int DEFAULT_KEY_COLOR_MODE = 2;
    private static final int DEFAULT_KEY_COLOR_PALETTE = 0;
    private static final int DEFAULT_KEY_MOTION_MODE = 3;
    private static final String DEFAULT_CUSTOM_COLORS = "#FF5252,#FFB74D,#40C4FF,#E040FB";

    private static final String[] EFFECT_MODE_LABELS = {
        "Tắt", "Vệt sáng", "Bong bóng", "Màu nước", "Quầng sáng mềm",
        "Sóng màu nước", "Sóng màu", "Quét màu", "Nở hoa"
    };
    private static final String[] PALETTE_LABELS = {
        "Cầu vồng", "Bạc hà & trời", "Pastel tươi", "Xanh đại dương", "Đào & trời",
        "Mùa xuân", "Hoàng hôn mọng", "Tím neon", "Băng ngọc lục", "Tùy chỉnh"
    };
    private static final String[] KEY_COLOR_MODE_LABELS = {
        "Tắt", "Dấu chân", "Màu đơn", "Màu nước", "Giọt mực", "Chuyển sắc", "Đường viền"
    };
    private static final String[] KEY_MOTION_LABELS = {
        "Tắt", "Nghiêng", "Trượt", "Thu nhỏ", "Phóng to", "Nảy"
    };
    private static final String[] FOOTER_TAB_IDS = {
        "smiley", "gif_search_result", "sticker_search_result", "emoticon", "jasondev_symbol"
    };
    private static final String[] FOOTER_TAB_LABELS = {
        "Emoji", "GIF", "Nhãn dán", "Emoticon", "Ký hiệu mở rộng"
    };
    private static final int[] COLOR_PRESETS = {
        0xFFFF3B30, 0xFFFF9500, 0xFFFFCC00, 0xFF34C759,
        0xFF30B0C7, 0xFF007AFF, 0xFFAF52DE, 0xFFFF2D55
    };

    private interface OptionSelectListener {
        void onSelect(int index);
    }

    private GBramsGboardPatchesUi() {}

    public static void populateGboardPatchesTab(final BramsSettingsActivity act, final LinearLayout host) {
        if (act == null || host == null) return;
        host.removeAllViews();
        if (!BramsThemes.isGboardEngine(act)) return;

        final AppleHigUi.HigPalette p = act.hig;
        final Context ctx = act;

        AppleHigUi.addSectionHeader(p, host, "GboardPatches");

        LinearLayout fxCard = AppleHigUi.createInsetCard(p);
        AppleHigUi.addSwitchRow(
                p, fxCard, AppleHigUi.IOS_PINK, AppleHigUi.ICON_SPARKLE,
                "Hiệu ứng nhấn phím",
                "Hiệu ứng hình ảnh khi chạm phím trên bàn phím Gboard gốc",
                readSyncedBool(ctx, PREF_FILE_PATCHES, KEY_EFFECTS_MASTER, false),
                new AppleHigUi.ToggleListener() {
                    @Override
                    public void onToggle(boolean checked) {
                        putSyncedBool(ctx, PREF_FILE_PATCHES, KEY_EFFECTS_MASTER, checked);
                    }
                });

        AppleHigUi.addSliderRow(
                p, fxCard, AppleHigUi.IOS_ORANGE, AppleHigUi.ICON_GAUGE,
                "Cường độ hiệu ứng", "%", 20, 100,
                clamp(readSyncedInt(ctx, PREF_FILE_PATCHES, KEY_EFFECT_INTENSITY, DEFAULT_EFFECT_INTENSITY), 20, 100),
                null,
                new AppleHigUi.SliderListener() {
                    @Override
                    public void onProgress(int value, boolean fromUser) {}
                    @Override
                    public void onStop(int value) {
                        putSyncedInt(ctx, PREF_FILE_PATCHES, KEY_EFFECT_INTENSITY, clamp(value, 20, 100));
                    }
                });

        addPickerRow(
                p, fxCard, AppleHigUi.IOS_BLUE, AppleHigUi.ICON_MAGIC,
                "Kiểu hiệu ứng", null,
                EFFECT_MODE_LABELS[clamp(readSyncedInt(ctx, PREF_FILE_PATCHES, KEY_EFFECT_MODE, DEFAULT_EFFECT_MODE), 0, EFFECT_MODE_LABELS.length - 1)],
                new Runnable() {
                    @Override
                    public void run() {
                        openOptionPicker(act, "Kiểu hiệu ứng", EFFECT_MODE_LABELS,
                                readSyncedInt(ctx, PREF_FILE_PATCHES, KEY_EFFECT_MODE, DEFAULT_EFFECT_MODE),
                                new OptionSelectListener() {
                                    @Override
                                    public void onSelect(int index) {
                                        putSyncedInt(ctx, PREF_FILE_PATCHES, KEY_EFFECT_MODE, index);
                                    }
                                });
                    }
                });

        addPickerRow(
                p, fxCard, AppleHigUi.IOS_PURPLE, AppleHigUi.ICON_PALETTE,
                "Bảng màu hiệu ứng", null,
                PALETTE_LABELS[clamp(readSyncedInt(ctx, PREF_FILE_PATCHES, KEY_EFFECT_PALETTE, DEFAULT_EFFECT_PALETTE), 0, PALETTE_LABELS.length - 1)],
                new Runnable() {
                    @Override
                    public void run() {
                        openOptionPicker(act, "Bảng màu hiệu ứng", PALETTE_LABELS,
                                readSyncedInt(ctx, PREF_FILE_PATCHES, KEY_EFFECT_PALETTE, DEFAULT_EFFECT_PALETTE),
                                new OptionSelectListener() {
                                    @Override
                                    public void onSelect(int index) {
                                        putSyncedInt(ctx, PREF_FILE_PATCHES, KEY_EFFECT_PALETTE, index);
                                    }
                                });
                    }
                });

        addPickerRow(
                p, fxCard, AppleHigUi.IOS_TEAL, AppleHigUi.ICON_HAND_TAP,
                "Màu phím khi nhấn", null,
                KEY_COLOR_MODE_LABELS[clamp(readSyncedInt(ctx, PREF_FILE_PATCHES, KEY_KEY_COLOR_MODE, DEFAULT_KEY_COLOR_MODE), 0, KEY_COLOR_MODE_LABELS.length - 1)],
                new Runnable() {
                    @Override
                    public void run() {
                        openOptionPicker(act, "Màu phím khi nhấn", KEY_COLOR_MODE_LABELS,
                                readSyncedInt(ctx, PREF_FILE_PATCHES, KEY_KEY_COLOR_MODE, DEFAULT_KEY_COLOR_MODE),
                                new OptionSelectListener() {
                                    @Override
                                    public void onSelect(int index) {
                                        putSyncedInt(ctx, PREF_FILE_PATCHES, KEY_KEY_COLOR_MODE, index);
                                    }
                                });
                    }
                });

        addPickerRow(
                p, fxCard, AppleHigUi.IOS_CYAN, AppleHigUi.ICON_PALETTE,
                "Bảng màu phím", null,
                PALETTE_LABELS[clamp(readSyncedInt(ctx, PREF_FILE_PATCHES, KEY_KEY_COLOR_PALETTE, DEFAULT_KEY_COLOR_PALETTE), 0, PALETTE_LABELS.length - 1)],
                new Runnable() {
                    @Override
                    public void run() {
                        openOptionPicker(act, "Bảng màu phím", PALETTE_LABELS,
                                readSyncedInt(ctx, PREF_FILE_PATCHES, KEY_KEY_COLOR_PALETTE, DEFAULT_KEY_COLOR_PALETTE),
                                new OptionSelectListener() {
                                    @Override
                                    public void onSelect(int index) {
                                        putSyncedInt(ctx, PREF_FILE_PATCHES, KEY_KEY_COLOR_PALETTE, index);
                                    }
                                });
                    }
                });

        addPickerRow(
                p, fxCard, AppleHigUi.IOS_GREEN, AppleHigUi.ICON_SPRING,
                "Chuyển động phím", null,
                KEY_MOTION_LABELS[clamp(readSyncedInt(ctx, PREF_FILE_PATCHES, KEY_KEY_MOTION_MODE, DEFAULT_KEY_MOTION_MODE), 0, KEY_MOTION_LABELS.length - 1)],
                new Runnable() {
                    @Override
                    public void run() {
                        openOptionPicker(act, "Chuyển động phím", KEY_MOTION_LABELS,
                                readSyncedInt(ctx, PREF_FILE_PATCHES, KEY_KEY_MOTION_MODE, DEFAULT_KEY_MOTION_MODE),
                                new OptionSelectListener() {
                                    @Override
                                    public void onSelect(int index) {
                                        putSyncedInt(ctx, PREF_FILE_PATCHES, KEY_KEY_MOTION_MODE, index);
                                    }
                                });
                    }
                });

        addPickerRow(
                p, fxCard, AppleHigUi.IOS_ORANGE, AppleHigUi.ICON_PALETTE,
                "Màu tùy chỉnh hiệu ứng", "4 màu dùng khi bảng màu là Tùy chỉnh",
                colorSummary(readColorSlots(ctx, KEY_EFFECT_CUSTOM_COLORS)),
                new Runnable() {
                    @Override
                    public void run() {
                        openCustomColorsPage(act, "Màu tùy chỉnh hiệu ứng", KEY_EFFECT_CUSTOM_COLORS);
                    }
                });

        addPickerRow(
                p, fxCard, AppleHigUi.IOS_PINK, AppleHigUi.ICON_PALETTE,
                "Màu tùy chỉnh phím", "4 màu dùng khi bảng màu phím là Tùy chỉnh",
                colorSummary(readColorSlots(ctx, KEY_KEY_COLOR_CUSTOM_COLORS)),
                new Runnable() {
                    @Override
                    public void run() {
                        openCustomColorsPage(act, "Màu tùy chỉnh phím", KEY_KEY_COLOR_CUSTOM_COLORS);
                    }
                });

        AppleHigUi.addSwitchRow(
                p, fxCard, AppleHigUi.IOS_BLUE, AppleHigUi.ICON_WAVE,
                "Chuyển động trên gợi ý",
                "Cho phép hiệu ứng chuyển động chạy cả trên thanh gợi ý",
                readSyncedBool(ctx, PREF_FILE_PATCHES, KEY_MOTION_ON_SUGGESTIONS, false),
                new AppleHigUi.ToggleListener() {
                    @Override
                    public void onToggle(boolean checked) {
                        putSyncedBool(ctx, PREF_FILE_PATCHES, KEY_MOTION_ON_SUGGESTIONS, checked);
                    }
                });

        AppleHigUi.mountInsetCard(p, host, fxCard);

        LinearLayout footerCard = AppleHigUi.createInsetCard(p);
        addPickerRow(
                p, footerCard, AppleHigUi.IOS_YELLOW, AppleHigUi.ICON_SMILE,
                "Thứ tự tab ký hiệu", "Sắp xếp Emoji, GIF, Nhãn dán, Emoticon và Ký hiệu mở rộng",
                footerOrderSummary(readFooterOrder(ctx)),
                new Runnable() {
                    @Override
                    public void run() {
                        act.openSubPage("Ánh sáng", "Thứ tự tab ký hiệu", new BramsSettingsActivity.SubPageBuilder() {
                            @Override
                            public void populate(BramsSettingsActivity a, LinearLayout pageHost) {
                                populateFooterOrderPage(a, pageHost);
                            }
                        });
                    }
                });

        addStatusRow(
                p, footerCard, AppleHigUi.IOS_GREEN, AppleHigUi.ICON_MAGIC,
                "Ký hiệu mở rộng",
                "Bàn phím ký hiệu tuỳ chỉnh của GboardPatches đã sẵn sàng",
                hasFeature(ctx, "dev.jason.gboardpatches.feature.custom_symbols") ? "Bật" : "Tắt");

        AppleHigUi.mountInsetCard(p, host, footerCard);
        AppleHigUi.addSectionFooter(
                p, host,
                "Các tuỳ chọn này chỉ áp dụng cho chế độ bàn phím Gboard gốc và được lưu trực tiếp vào cấu hình GboardPatches.");
    }

    private static void addPickerRow(
            AppleHigUi.HigPalette p, LinearLayout card, int badgeColor, String svgPath,
            String title, String subtitle, String value, Runnable onClick) {
        AppleHigUi.addNavigationRow(p, card, badgeColor, svgPath, title, subtitle, value, onClick);
    }

    private static void addStatusRow(
            AppleHigUi.HigPalette p, LinearLayout card, int badgeColor, String svgPath,
            String title, String subtitle, String value) {
        AppleHigUi.addInsetSeparator(p, card, svgPath != null);
        LinearLayout row = new LinearLayout(p.ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setMinimumHeight(p.px(48f));
        row.setPadding(p.px(16f), p.px(subtitle != null ? 10f : 11f), p.px(14f), p.px(subtitle != null ? 10f : 11f));

        FrameLayout badge = AppleHigUi.createSquircleBadge(p, badgeColor, svgPath);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(p.px(29f), p.px(29f));
        blp.rightMargin = p.px(12f);
        row.addView(badge, blp);

        LinearLayout textCol = new LinearLayout(p.ctx);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.setMinimumWidth(p.px(116f));
        textCol.addView(AppleHigUi.label(p.ctx, title, 16f, p.label, 0));
        if (subtitle != null && !subtitle.isEmpty()) {
            TextView sub = AppleHigUi.label(p.ctx, subtitle, 12.5f, p.secondaryLabel, 0);
            sub.setPadding(0, p.px(2f), p.px(6f), 0);
            textCol.addView(sub);
        }
        row.addView(textCol, new LinearLayout.LayoutParams(0, WRAP, 1f));

        TextView valTv = AppleHigUi.label(p.ctx, value != null ? value : "", 14.5f, p.blue, 1);
        valTv.setSingleLine(true);
        row.addView(valTv, new LinearLayout.LayoutParams(WRAP, WRAP));
        card.addView(row, new LinearLayout.LayoutParams(MATCH, WRAP));
    }

    private static void openOptionPicker(
            final BramsSettingsActivity act, String title, final String[] labels,
            int selectedIndex, final OptionSelectListener listener) {
        act.openSubPage("Ánh sáng", title, new BramsSettingsActivity.SubPageBuilder() {
            @Override
            public void populate(BramsSettingsActivity a, LinearLayout host) {
                populateOptionPickerPage(a, host, title, labels, selectedIndex, listener);
            }
        });
    }

    private static void populateOptionPickerPage(
            final BramsSettingsActivity act, final LinearLayout host, final String title,
            final String[] labels, final int selectedIndex, final OptionSelectListener listener) {
        final AppleHigUi.HigPalette p = act.hig;
        host.removeAllViews();
        LinearLayout card = AppleHigUi.createInsetCard(p);
        for (int i = 0; i < labels.length; i++) {
            final int index = i;
            addOptionRow(p, card, labels[i], index == selectedIndex, new Runnable() {
                @Override
                public void run() {
                    if (listener != null) listener.onSelect(index);
                    BramsSound.playFx(act, BramsSound.FX_SWITCH);
                    populateOptionPickerPage(act, host, title, labels, index, listener);
                }
            });
        }
        AppleHigUi.mountInsetCard(p, host, card);
        AppleHigUi.addSectionFooter(p, host, "Chạm vào một lựa chọn để áp dụng ngay.");
    }

    private static void addOptionRow(
            AppleHigUi.HigPalette p, LinearLayout card, String title,
            boolean selected, final Runnable onClick) {
        AppleHigUi.addInsetSeparator(p, card, false);
        LinearLayout row = new LinearLayout(p.ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setMinimumHeight(p.px(48f));
        row.setPadding(p.px(16f), p.px(11f), p.px(14f), p.px(11f));
        row.setClickable(true);
        AppleHigUi.applyRowRipple(p.ctx, row, p);

        LinearLayout textCol = new LinearLayout(p.ctx);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.addView(AppleHigUi.label(p.ctx, title, 16f, p.label, 0));
        row.addView(textCol, new LinearLayout.LayoutParams(0, WRAP, 1f));

        if (selected) {
            AppleHigUi.VectorGlyphView check = new AppleHigUi.VectorGlyphView(p.ctx, AppleHigUi.ICON_CHECK, p.blue);
            row.addView(check, new LinearLayout.LayoutParams(p.px(18f), p.px(18f)));
        }
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (onClick != null) onClick.run();
            }
        });
        card.addView(row, new LinearLayout.LayoutParams(MATCH, WRAP));
    }

    private static void populateFooterOrderPage(final BramsSettingsActivity act, final LinearLayout host) {
        final AppleHigUi.HigPalette p = act.hig;
        host.removeAllViews();
        final List<String> order = readFooterOrder(act);
        LinearLayout card = AppleHigUi.createInsetCard(p);

        for (int i = 0; i < order.size(); i++) {
            final int index = i;
            addFooterOrderRow(p, card, order.get(i), i, order.size(), new Runnable() {
                @Override
                public void run() {
                    moveFooterTab(act, order, index, index - 1);
                    populateFooterOrderPage(act, host);
                }
            }, new Runnable() {
                @Override
                public void run() {
                    moveFooterTab(act, order, index, index + 1);
                    populateFooterOrderPage(act, host);
                }
            });
        }
        AppleHigUi.mountInsetCard(p, host, card);

        LinearLayout resetCard = AppleHigUi.createInsetCard(p);
        AppleHigUi.addNavigationRow(
                p, resetCard, AppleHigUi.IOS_GRAY, AppleHigUi.ICON_CLOCK,
                "Khôi phục mặc định",
                "Đưa thứ tự tab ký hiệu về bố cục GboardPatches gốc",
                null,
                new Runnable() {
                    @Override
                    public void run() {
                        writeFooterOrder(act, defaultFooterOrder());
                        populateFooterOrderPage(act, host);
                    }
                });
        AppleHigUi.mountInsetCard(p, host, resetCard);
        AppleHigUi.addSectionFooter(p, host, "Kéo thứ tự bằng nút lên/xuống; thay đổi áp dụng ngay trên bàn phím.");
    }

    private static void addFooterOrderRow(
            AppleHigUi.HigPalette p, LinearLayout card, String tabId, int index, int count,
            final Runnable moveUp, final Runnable moveDown) {
        AppleHigUi.addInsetSeparator(p, card, false);
        LinearLayout row = new LinearLayout(p.ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setMinimumHeight(p.px(52f));
        row.setPadding(p.px(16f), p.px(8f), p.px(12f), p.px(8f));

        TextView pos = AppleHigUi.label(p.ctx, String.valueOf(index + 1), 15f, p.secondaryLabel, 1);
        pos.setMinWidth(p.px(22f));
        row.addView(pos, new LinearLayout.LayoutParams(p.px(22f), WRAP));

        LinearLayout textCol = new LinearLayout(p.ctx);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.addView(AppleHigUi.label(p.ctx, footerTabLabel(tabId), 16f, p.label, 0));
        textCol.addView(AppleHigUi.label(p.ctx, tabId, 11.5f, p.tertiaryLabel, 0));
        row.addView(textCol, new LinearLayout.LayoutParams(0, WRAP, 1f));

        row.addView(makeMoveButton(p, AppleHigUi.ICON_CHEVRON_RIGHT, -90f, index > 0, moveUp));
        row.addView(makeMoveButton(p, AppleHigUi.ICON_CHEVRON_RIGHT, 90f, index < count - 1, moveDown));
        card.addView(row, new LinearLayout.LayoutParams(MATCH, WRAP));
    }

    private static View makeMoveButton(
            final AppleHigUi.HigPalette p, String path, float rotation,
            boolean enabled, final Runnable onClick) {
        FrameLayout btn = new FrameLayout(p.ctx);
        btn.setClickable(enabled);
        btn.setAlpha(enabled ? 1f : 0.32f);

        GradientDrawable bg = new GradientDrawable();
        bg.setShape(GradientDrawable.OVAL);
        bg.setColor(p.tertiary);
        GradientDrawable mask = new GradientDrawable();
        mask.setShape(GradientDrawable.OVAL);
        mask.setColor(0xFFFFFFFF);
        btn.setBackground(new RippleDrawable(
                ColorStateList.valueOf(p.dark ? 0x24FFFFFF : 0x14000000), bg, mask));

        AppleHigUi.VectorGlyphView glyph = new AppleHigUi.VectorGlyphView(p.ctx, path, p.secondaryLabel);
        glyph.setRotation(rotation);
        FrameLayout.LayoutParams glp = new FrameLayout.LayoutParams(p.px(15f), p.px(15f), Gravity.CENTER);
        btn.addView(glyph, glp);

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(p.px(34f), p.px(34f));
        lp.leftMargin = p.px(6f);
        btn.setLayoutParams(lp);
        btn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (enabled && onClick != null) {
                    BramsSound.playFx(p.ctx, BramsSound.FX_SWITCH);
                    onClick.run();
                }
            }
        });
        return btn;
    }

    private static void moveFooterTab(Context ctx, List<String> order, int from, int to) {
        if (from < 0 || from >= order.size() || to < 0 || to >= order.size() || from == to) return;
        String value = order.remove(from);
        order.add(to, value);
        writeFooterOrder(ctx, order);
    }

    private static void openCustomColorsPage(
            final BramsSettingsActivity act, String title, final String prefKey) {
        act.openSubPage("Ánh sáng", title, new BramsSettingsActivity.SubPageBuilder() {
            @Override
            public void populate(BramsSettingsActivity a, LinearLayout host) {
                populateCustomColorsPage(a, host, title, prefKey);
            }
        });
    }

    private static void populateCustomColorsPage(
            final BramsSettingsActivity act, final LinearLayout host,
            final String title, final String prefKey) {
        final AppleHigUi.HigPalette p = act.hig;
        final Context ctx = act;
        host.removeAllViews();
        final int[] colors = readColorSlots(ctx, prefKey);

        for (int i = 0; i < 4; i++) {
            final int slot = i;
            AppleHigUi.addSectionHeader(p, host, "Màu " + (i + 1));
            LinearLayout card = AppleHigUi.createInsetCard(p);

            LinearLayout head = new LinearLayout(ctx);
            head.setOrientation(LinearLayout.HORIZONTAL);
            head.setGravity(Gravity.CENTER_VERTICAL);
            head.setPadding(p.px(16f), p.px(10f), p.px(14f), p.px(10f));
            GradientDrawable dot = new GradientDrawable();
            dot.setShape(GradientDrawable.OVAL);
            dot.setColor(colors[i]);
            View swatch = new View(ctx);
            swatch.setBackground(dot);
            LinearLayout.LayoutParams swp = new LinearLayout.LayoutParams(p.px(24f), p.px(24f));
            swp.rightMargin = p.px(10f);
            head.addView(swatch, swp);
            TextView hex = AppleHigUi.label(ctx, colorHex(colors[i]), 14.5f, p.secondaryLabel, 1);
            head.addView(hex, new LinearLayout.LayoutParams(WRAP, WRAP));
            card.addView(head, new LinearLayout.LayoutParams(MATCH, WRAP));

            LinearLayout swatchRow = new LinearLayout(ctx);
            swatchRow.setOrientation(LinearLayout.HORIZONTAL);
            swatchRow.setGravity(Gravity.CENTER_VERTICAL);
            swatchRow.setPadding(p.px(12f), p.px(8f), p.px(12f), p.px(12f));
            for (int c = 0; c < COLOR_PRESETS.length; c++) {
                final int preset = COLOR_PRESETS[c];
                View chip = new View(ctx);
                GradientDrawable chipBg = new GradientDrawable();
                chipBg.setShape(GradientDrawable.OVAL);
                chipBg.setColor(preset);
                GradientDrawable chipMask = new GradientDrawable();
                chipMask.setShape(GradientDrawable.OVAL);
                chipMask.setColor(0xFFFFFFFF);
                chip.setBackground(new RippleDrawable(
                        ColorStateList.valueOf(p.dark ? 0x24FFFFFF : 0x14000000),
                        chipBg,
                        preset == colors[slot] ? null : chipMask));
                if (preset == colors[slot]) {
                    chipBg.setStroke(Math.max(1, p.px(2f)), p.blue);
                    chip.setBackground(new RippleDrawable(
                            ColorStateList.valueOf(p.dark ? 0x24FFFFFF : 0x14000000),
                            chipBg,
                            chipMask));
                }
                chip.setClickable(true);
                LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, p.px(30f), 1f);
                clp.leftMargin = c == 0 ? 0 : p.px(6f);
                clp.rightMargin = c == COLOR_PRESETS.length - 1 ? 0 : p.px(6f);
                chip.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        colors[slot] = preset;
                        writeColorSlots(ctx, prefKey, colors);
                        BramsSound.playFx(ctx, BramsSound.FX_SWITCH);
                        populateCustomColorsPage(act, host, title, prefKey);
                    }
                });
                swatchRow.addView(chip, clp);
            }
            card.addView(swatchRow, new LinearLayout.LayoutParams(MATCH, WRAP));
            AppleHigUi.mountInsetCard(p, host, card);
        }
        AppleHigUi.addSectionFooter(p, host, "Chọn một màu cho từng vị trí; bảng màu sẽ dùng 4 màu này khi đặt ở chế độ Tùy chỉnh.");
    }

    private static String colorHex(int color) {
        return String.format(Locale.US, "#%06X", Integer.valueOf(color & 0xFFFFFF));
    }

    private static String colorSummary(int[] colors) {
        if (colors == null || colors.length < 4) return DEFAULT_CUSTOM_COLORS;
        StringBuilder sb = new StringBuilder(32);
        for (int i = 0; i < 4; i++) {
            if (i > 0) sb.append(", ");
            sb.append(colorHex(colors[i]));
        }
        return sb.toString();
    }

    private static int[] defaultColorSlots() {
        int[] out = new int[4];
        String[] parts = DEFAULT_CUSTOM_COLORS.split(",");
        for (int i = 0; i < 4; i++) {
            out[i] = i < parts.length ? parseColor(parts[i], COLOR_PRESETS[i % COLOR_PRESETS.length]) : COLOR_PRESETS[i % COLOR_PRESETS.length];
        }
        return out;
    }

    private static int[] readColorSlots(Context ctx, String prefKey) {
        int[] fallback = defaultColorSlots();
        String raw = readSyncedString(ctx, PREF_FILE_PATCHES, prefKey, null);
        if (raw == null || raw.trim().isEmpty()) return fallback;
        String[] parts = raw.trim().split("[,;\\s]+");
        int[] out = new int[4];
        for (int i = 0; i < 4; i++) {
            out[i] = i < parts.length ? parseColor(parts[i], fallback[i]) : fallback[i];
        }
        return out;
    }

    private static int parseColor(String token, int fallback) {
        if (token == null) return fallback;
        String s = token.trim();
        if (s.startsWith("#")) s = s.substring(1);
        try {
            if (s.length() == 6) {
                return 0xFF000000 | Integer.parseInt(s, 16);
            }
            if (s.length() == 8) {
                return Integer.parseInt(s, 16);
            }
        } catch (Throwable ignore) {}
        return fallback;
    }

    private static void writeColorSlots(Context ctx, String prefKey, int[] colors) {
        if (colors == null || colors.length < 4) return;
        StringBuilder sb = new StringBuilder(35);
        for (int i = 0; i < 4; i++) {
            if (i > 0) sb.append(',');
            sb.append(colorHex(colors[i]));
        }
        putSyncedString(ctx, PREF_FILE_PATCHES, prefKey, sb.toString());
    }

    private static List<String> defaultFooterOrder() {
        List<String> out = new ArrayList<String>();
        for (String id : FOOTER_TAB_IDS) out.add(id);
        return out;
    }

    private static List<String> availableFooterTabs(Context ctx) {
        List<String> out = new ArrayList<String>();
        boolean customSymbols = hasFeature(ctx, "dev.jason.gboardpatches.feature.custom_symbols");
        for (String id : FOOTER_TAB_IDS) {
            if (!customSymbols && "jasondev_symbol".equals(id)) continue;
            out.add(id);
        }
        return out;
    }

    public static List<String> readFooterOrder(Context ctx) {
        List<String> available = availableFooterTabs(ctx);
        List<String> out = new ArrayList<String>();
        String raw = readSyncedString(ctx, PREF_FILE_FOOTER_ORDER, KEY_FOOTER_ORDER, null);
        if (raw != null && !raw.trim().isEmpty()) {
            String[] parts = raw.split(",");
            for (String part : parts) {
                String id = part == null ? "" : part.trim();
                if (available.contains(id) && !out.contains(id)) out.add(id);
            }
        }
        for (String id : available) {
            if (!out.contains(id)) out.add(id);
        }
        return out;
    }

    private static void writeFooterOrder(Context ctx, List<String> order) {
        if (order == null || order.isEmpty()) return;
        List<String> available = availableFooterTabs(ctx);
        List<String> clean = new ArrayList<String>();
        for (String id : order) {
            if (available.contains(id) && !clean.contains(id)) clean.add(id);
        }
        for (String id : available) {
            if (!clean.contains(id)) clean.add(id);
        }
        StringBuilder sb = new StringBuilder(80);
        for (int i = 0; i < clean.size(); i++) {
            if (i > 0) sb.append(',');
            sb.append(clean.get(i));
        }
        putSyncedString(ctx, PREF_FILE_FOOTER_ORDER, KEY_FOOTER_ORDER, sb.toString());
        invalidateFooterOrderRuntime();
    }

    public static void invalidateFooterOrderRuntime() {
        try {
            Class<?> cls = Class.forName("dev.jason.gboardpatches.extension.symbolfooter.GboardSymbolFooterOrderRuntime");
            cls.getMethod("invalidateCachedSettings").invoke(null);
        } catch (Throwable ignore) {}
    }

    private static String footerTabLabel(String tabId) {
        for (int i = 0; i < FOOTER_TAB_IDS.length; i++) {
            if (FOOTER_TAB_IDS[i].equals(tabId)) return FOOTER_TAB_LABELS[i];
        }
        return tabId != null ? tabId : "";
    }

    private static String footerOrderSummary(List<String> order) {
        if (order == null || order.isEmpty()) return "Mặc định";
        StringBuilder sb = new StringBuilder(48);
        for (int i = 0; i < order.size(); i++) {
            if (i > 0) sb.append(" → ");
            sb.append(footerTabLabel(order.get(i)));
        }
        return sb.toString();
    }

    private static boolean hasFeature(Context ctx, String featureName) {
        if (ctx == null || featureName == null || featureName.isEmpty()) return false;
        try {
            Context app = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
            PackageManager pm = app.getPackageManager();
            ApplicationInfo ai = pm.getApplicationInfo(app.getPackageName(), PackageManager.GET_META_DATA);
            return ai != null && ai.metaData != null && ai.metaData.getBoolean(featureName, false);
        } catch (Throwable ignore) {
            return false;
        }
    }

    private static int clamp(int value, int min, int max) {
        return value < min ? min : (value > max ? max : value);
    }

    private static SharedPreferences openCePrefs(Context ctx, String name) {
        if (ctx == null) return null;
        Context app = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
        try {
            return app.getSharedPreferences(name, Context.MODE_PRIVATE);
        } catch (Throwable ignore) {
            return null;
        }
    }

    private static SharedPreferences openDevicePrefs(Context ctx, String name) {
        if (ctx == null) return null;
        Context app = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
        if (Build.VERSION.SDK_INT >= 24) {
            try {
                Context dp = app.createDeviceProtectedStorageContext();
                if (dp != null) app = dp;
            } catch (Throwable ignore) {}
        }
        try {
            return app.getSharedPreferences(name, Context.MODE_PRIVATE);
        } catch (Throwable ignore) {
            return null;
        }
    }

    private static Object readSyncedValue(Context ctx, String file, String key) {
        SharedPreferences ce = openCePrefs(ctx, file);
        if (ce != null && ce.contains(key)) return ce.getAll().get(key);
        SharedPreferences de = openDevicePrefs(ctx, file);
        if (de != null && de.contains(key)) return de.getAll().get(key);
        return null;
    }

    private static boolean readSyncedBool(Context ctx, String file, String key, boolean defVal) {
        Object value = readSyncedValue(ctx, file, key);
        if (value instanceof Boolean) return ((Boolean) value).booleanValue();
        if (value instanceof Number) return ((Number) value).intValue() != 0;
        if (value instanceof String) return Boolean.parseBoolean((String) value);
        return defVal;
    }

    private static int readSyncedInt(Context ctx, String file, String key, int defVal) {
        Object value = readSyncedValue(ctx, file, key);
        if (value instanceof Number) return ((Number) value).intValue();
        if (value instanceof String) {
            try {
                return Integer.parseInt(((String) value).trim());
            } catch (Throwable ignore) {}
        }
        if (value instanceof Boolean) return ((Boolean) value).booleanValue() ? 1 : 0;
        return defVal;
    }

    private static String readSyncedString(Context ctx, String file, String key, String defVal) {
        Object value = readSyncedValue(ctx, file, key);
        return value != null ? String.valueOf(value) : defVal;
    }

    private static void putSyncedBool(Context ctx, String file, String key, boolean val) {
        SharedPreferences ce = openCePrefs(ctx, file);
        if (ce != null) ce.edit().putBoolean(key, val).commit();
        SharedPreferences de = openDevicePrefs(ctx, file);
        if (de != null && de != ce) de.edit().putBoolean(key, val).commit();
    }

    private static void putSyncedInt(Context ctx, String file, String key, int val) {
        SharedPreferences ce = openCePrefs(ctx, file);
        if (ce != null) ce.edit().putInt(key, val).commit();
        SharedPreferences de = openDevicePrefs(ctx, file);
        if (de != null && de != ce) de.edit().putInt(key, val).commit();
    }

    private static void putSyncedString(Context ctx, String file, String key, String val) {
        SharedPreferences ce = openCePrefs(ctx, file);
        if (ce != null) ce.edit().putString(key, val).commit();
        SharedPreferences de = openDevicePrefs(ctx, file);
        if (de != null && de != ce) de.edit().putString(key, val).commit();
    }
}
