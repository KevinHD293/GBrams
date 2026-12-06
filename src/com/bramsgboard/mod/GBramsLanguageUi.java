package com.bramsgboard.mod;

import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.lang.ref.WeakReference;
import java.util.List;

/**
 * Apple HIG "Ngôn ngữ & Kiểu gõ" sub-page for GBrams 1.1.4:
 * Supports flexible 1-language (locked single-language) OR multi-language (2..N languages)
 * selection, instant tap-to-activate language switching, 16-language built-in catalog +
 * 500+ language Gboard subtype picker, and Vietnamese Telex / Simple Telex / VNI rules.
 */
public final class GBramsLanguageUi {
    private static WeakReference<Runnable> sResumeRefresh;

    private GBramsLanguageUi() {}

    public static void onActivityResume() {
        Runnable r = sResumeRefresh != null ? sResumeRefresh.get() : null;
        if (r != null) r.run();
    }

    public static String describeViInputMethod(int methodId) {
        int norm = GBramsSmartEngine.normalizeViInputMethod(methodId);
        if (norm == GBramsSmartEngine.METHOD_SIMPLE_TELEX) {
            return "Giữ nguyên phím w đứng độc lập; chỉ biến đổi uw → ư, ow → ơ, aw → ă";
        }
        if (norm == GBramsSmartEngine.METHOD_VNI) {
            return "Bỏ dấu bằng phím số: 1 sắc · 2 huyền · 3 hỏi · 4 ngã · 5 nặng · 6 mũ · 7 móc · 8 trăng · 9 đ · 0 xoá dấu";
        }
        return "Chuẩn phổ thông: aa → â, aw → ă, ee → ê, oo → ô, ow → ơ, uw/w → ư, dd → đ, s/f/r/x/j/z";
    }

    private static String subtitleForLangTag(Context ctx, String tag) {
        if ("vi-VN".equalsIgnoreCase(tag)) {
            return "Kiểu gõ: " + GBramsSmartEngine.getViInputMethodLabel(ctx);
        }
        int idx = GBramsSmartEngine.findCatalogLangIndex(tag);
        if (idx >= 0) {
            return GBramsSmartEngine.CATALOG_LANG_SUBTITLES_VI[idx];
        }
        return tag;
    }

    public static void populateLanguagePage(final BramsSettingsActivity act, final LinearLayout host) {
        final AppleHigUi.HigPalette p = act.hig;
        final Context ctx = act;

        // Ensure Gboard's live InputMethodEntryManager is synced on entry
        GBramsSmartEngine.syncFromGboardSubtypesIfAdded(ctx);

        // 1. NGÔN NGỮ ĐANG BẬT (1 ngôn ngữ cố định hoặc N ngôn ngữ xoay vòng)
        AppleHigUi.addSectionHeader(p, host, "Ngôn ngữ đang bật");
        final LinearLayout enabledCard = AppleHigUi.createInsetCard(p);
        AppleHigUi.mountInsetCard(p, host, enabledCard);

        final TextView modeFooter = AppleHigUi.label(ctx, "", 12.5f, p.secondaryLabel, 0);
        modeFooter.setLineSpacing(p.px(2f), 1.0f);
        modeFooter.setPadding(p.px(16f), p.px(2f), p.px(16f), p.px(6f));
        host.addView(modeFooter, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));

        // 2. CHỌN NGÔN NGỮ BÀN PHÍM (Tìm nhanh + Bật/tắt 1 hoặc nhiều ngôn ngữ)
        AppleHigUi.addSectionHeader(p, host, "Chọn ngôn ngữ bàn phím");
        LinearLayout catalogCard = AppleHigUi.createInsetCard(p);

        LinearLayout filterWrap = new LinearLayout(ctx);
        filterWrap.setOrientation(LinearLayout.HORIZONTAL);
        filterWrap.setGravity(Gravity.CENTER_VERTICAL);
        filterWrap.setPadding(p.px(14f), p.px(10f), p.px(14f), p.px(8f));

        LinearLayout filterPill = new LinearLayout(ctx);
        filterPill.setOrientation(LinearLayout.HORIZONTAL);
        filterPill.setGravity(Gravity.CENTER_VERTICAL);
        GradientDrawable fpBg = new GradientDrawable();
        fpBg.setCornerRadius(p.dp * 10f);
        fpBg.setColor(p.tertiary);
        filterPill.setBackground(fpBg);
        filterPill.setPadding(p.px(10f), p.px(2f), p.px(10f), p.px(2f));

        AppleHigUi.VectorGlyphView searchIc = new AppleHigUi.VectorGlyphView(ctx, AppleHigUi.ICON_SEARCH, p.secondaryLabel);
        LinearLayout.LayoutParams silp = new LinearLayout.LayoutParams(p.px(15f), p.px(15f));
        silp.rightMargin = p.px(8f);
        filterPill.addView(searchIc, silp);

        final EditText langFilterEdit = new EditText(ctx);
        langFilterEdit.setHint("Tìm ngôn ngữ (Việt, Anh, Nhật, Hàn, Trung, Pháp…)");
        langFilterEdit.setTextColor(p.label);
        langFilterEdit.setHintTextColor(p.secondaryLabel);
        langFilterEdit.setTextSize(14f);
        langFilterEdit.setSingleLine(true);
        langFilterEdit.setBackground(null);
        langFilterEdit.setPadding(0, p.px(6f), 0, p.px(6f));
        filterPill.addView(langFilterEdit, new LinearLayout.LayoutParams(0, AppleHigUi.WRAP, 1f));
        filterWrap.addView(filterPill, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));
        catalogCard.addView(filterWrap, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));

        final int catCount = GBramsSmartEngine.CATALOG_LANG_TAGS.length;
        final LinearLayout[] catRows = new LinearLayout[catCount];
        final View[] catSeps = new View[catCount];
        final AppleHigUi.HigSwitchView[] catSwitches = new AppleHigUi.HigSwitchView[catCount];
        final String[] catNormSearch = new String[catCount];
        final boolean[] suppressSwitchCallbacks = new boolean[]{false};

        final Runnable[] rebuildEnabledRef = new Runnable[1];

        for (int i = 0; i < catCount; i++) {
            final int idx = i;
            final String tag = GBramsSmartEngine.CATALOG_LANG_TAGS[i];
            final String nameVi = GBramsSmartEngine.CATALOG_LANG_NAMES_VI[i];
            final String subVi = GBramsSmartEngine.CATALOG_LANG_SUBTITLES_VI[i];
            catNormSearch[i] = GBramsSearch.normalizeText(nameVi + " " + subVi + " " + tag);

            View sep = new View(ctx);
            sep.setBackgroundColor(p.separator);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    AppleHigUi.MATCH, Math.max(1, Math.round(p.dp * 0.55f)));
            slp.leftMargin = p.px(54f);
            catalogCard.addView(sep, slp);
            catSeps[i] = sep;

            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setMinimumHeight(p.px(48f));
            row.setPadding(p.px(16f), p.px(9f), p.px(14f), p.px(9f));
            AppleHigUi.applyRowRipple(ctx, row, p);

            int badgeCol = "vi-VN".equals(tag)
                    ? AppleHigUi.IOS_RED
                    : ("en-US".equals(tag) ? AppleHigUi.IOS_BLUE : AppleHigUi.IOS_TEAL);
            FrameLayout badge = AppleHigUi.createSquircleBadge(p, badgeCol, AppleHigUi.ICON_GLOBE);
            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(p.px(29f), p.px(29f));
            blp.rightMargin = p.px(12f);
            row.addView(badge, blp);

            LinearLayout textCol = new LinearLayout(ctx);
            textCol.setOrientation(LinearLayout.VERTICAL);
            textCol.addView(AppleHigUi.label(ctx, nameVi, 15.5f, p.label, 0));
            TextView subTv = AppleHigUi.label(ctx, subVi, 12.5f, p.secondaryLabel, 0);
            subTv.setPadding(0, p.px(2f), p.px(8f), 0);
            textCol.addView(subTv);
            row.addView(textCol, new LinearLayout.LayoutParams(0, AppleHigUi.WRAP, 1f));

            boolean initOn = GBramsSmartEngine.getEnabledLanguages(ctx).contains(tag);
            final AppleHigUi.HigSwitchView sw = new AppleHigUi.HigSwitchView(p, initOn);
            catSwitches[i] = sw;
            sw.setListener(new AppleHigUi.ToggleListener() {
                @Override
                public void onToggle(boolean checked) {
                    if (suppressSwitchCallbacks[0]) return;
                    List<String> cur = GBramsSmartEngine.getEnabledLanguages(ctx);
                    boolean hasNow = cur.contains(tag);
                    if (checked == hasNow) return;
                    List<String> updated = GBramsSmartEngine.toggleLanguageSelection(cur, tag);
                    if (updated == null) {
                        suppressSwitchCallbacks[0] = true;
                        sw.setChecked(true, true);
                        suppressSwitchCallbacks[0] = false;
                        Toast.makeText(ctx, "Cần bật ít nhất 1 ngôn ngữ cho bàn phím", Toast.LENGTH_SHORT).show();
                        return;
                    }
                    GBramsSmartEngine.setEnabledLanguages(ctx, updated, checked ? tag : null);
                    if (rebuildEnabledRef[0] != null) rebuildEnabledRef[0].run();
                    GBramsTypingUi.onActivityResume();
                }
            });
            LinearLayout.LayoutParams swLp = new LinearLayout.LayoutParams(p.px(51f), p.px(31f));
            swLp.leftMargin = p.px(8f);
            row.addView(sw, swLp);

            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    sw.toggleFromUser();
                }
            });
            catalogCard.addView(row, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));
            catRows[idx] = row;
        }

        AppleHigUi.addNavigationRow(
                p, catalogCard, AppleHigUi.IOS_INDIGO, AppleHigUi.ICON_GLOBE,
                "Danh mục 500+ ngôn ngữ & bố cục khác",
                "Mở kho ngôn ngữ đầy đủ của hệ thống (Dvorak, Colemak, Ả Rập, Do Thái…)",
                null,
                new Runnable() {
                    @Override
                    public void run() {
                        GBramsEnginePrefs.openGboardSubPage(ctx, GBramsEnginePrefs.HEADER_LANGUAGE);
                    }
                });

        AppleHigUi.mountInsetCard(p, host, catalogCard);

        langFilterEdit.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
            @Override
            public void afterTextChanged(Editable s) {
                String q = GBramsSearch.normalizeText(s != null ? s.toString() : "");
                for (int i = 0; i < catCount; i++) {
                    boolean vis = q.isEmpty() || catNormSearch[i].contains(q);
                    catRows[i].setVisibility(vis ? View.VISIBLE : View.GONE);
                    catSeps[i].setVisibility(vis ? View.VISIBLE : View.GONE);
                }
            }
        });

        rebuildEnabledRef[0] = new Runnable() {
            @Override
            public void run() {
                List<String> enabled = GBramsSmartEngine.syncFromGboardSubtypesIfAdded(ctx);
                String activeTag = GBramsSmartEngine.getActiveLanguageTag(ctx);

                suppressSwitchCallbacks[0] = true;
                for (int i = 0; i < catCount; i++) {
                    catSwitches[i].setChecked(enabled.contains(GBramsSmartEngine.CATALOG_LANG_TAGS[i]), false);
                }
                suppressSwitchCallbacks[0] = false;

                enabledCard.removeAllViews();
                final boolean multi = enabled.size() >= 2;
                for (int i = 0; i < enabled.size(); i++) {
                    final String tag = enabled.get(i);
                    final boolean isActive = tag.equalsIgnoreCase(activeTag);
                    if (i > 0) {
                        AppleHigUi.addInsetSeparator(p, enabledCard, true);
                    }
                    LinearLayout row = new LinearLayout(ctx);
                    row.setOrientation(LinearLayout.HORIZONTAL);
                    row.setGravity(Gravity.CENTER_VERTICAL);
                    row.setMinimumHeight(p.px(50f));
                    row.setPadding(p.px(16f), p.px(10f), p.px(14f), p.px(10f));
                    row.setClickable(true);
                    AppleHigUi.applyRowRipple(ctx, row, p);

                    FrameLayout badge = AppleHigUi.createSquircleBadge(
                            p,
                            isActive ? AppleHigUi.IOS_BLUE : AppleHigUi.IOS_GRAY,
                            isActive ? AppleHigUi.ICON_CHECK : AppleHigUi.ICON_GLOBE);
                    LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(p.px(29f), p.px(29f));
                    blp.rightMargin = p.px(12f);
                    row.addView(badge, blp);

                    LinearLayout textCol = new LinearLayout(ctx);
                    textCol.setOrientation(LinearLayout.VERTICAL);
                    textCol.addView(AppleHigUi.label(
                            ctx,
                            GBramsSmartEngine.displayNameForLangTag(tag, null),
                            16f,
                            p.label,
                            isActive ? 1 : 0));
                    TextView subTv = AppleHigUi.label(ctx, subtitleForLangTag(ctx, tag), 12.5f, p.secondaryLabel, 0);
                    subTv.setPadding(0, p.px(2f), p.px(6f), 0);
                    textCol.addView(subTv);
                    row.addView(textCol, new LinearLayout.LayoutParams(0, AppleHigUi.WRAP, 1f));

                    if (isActive || multi) {
                        TextView statusPill = AppleHigUi.label(
                                ctx,
                                isActive ? "Đang gõ" : "Chạm để gõ",
                                12f,
                                isActive ? p.blue : p.secondaryLabel,
                                isActive ? 1 : 0);
                        if (isActive) {
                            GradientDrawable pillBg = new GradientDrawable();
                            pillBg.setCornerRadius(p.dp * 8f);
                            pillBg.setColor((p.blue & 0x00FFFFFF) | (p.dark ? 0x2E000000 : 0x18000000));
                            statusPill.setBackground(pillBg);
                            statusPill.setPadding(p.px(8f), p.px(3f), p.px(8f), p.px(3f));
                        } else {
                            statusPill.setPadding(p.px(4f), 0, p.px(4f), 0);
                        }
                        row.addView(statusPill, new LinearLayout.LayoutParams(AppleHigUi.WRAP, AppleHigUi.WRAP));
                    }

                    final AppleHigUi.HigSwitchView sw = new AppleHigUi.HigSwitchView(p, true);
                    sw.setClickable(true);
                    sw.setListener(new AppleHigUi.ToggleListener() {
                        @Override
                        public void onToggle(boolean checked) {
                            if (checked) return;
                            List<String> cur = GBramsSmartEngine.getEnabledLanguages(ctx);
                            List<String> next = GBramsSmartEngine.toggleLanguageSelection(cur, tag);
                            if (next == null) {
                                sw.setChecked(true, true);
                                Toast.makeText(ctx, "Cần bật ít nhất 1 ngôn ngữ cho bàn phím", Toast.LENGTH_SHORT).show();
                                return;
                            }
                            GBramsSmartEngine.setEnabledLanguages(ctx, next, null);
                            rebuildEnabledRef[0].run();
                            GBramsTypingUi.onActivityResume();
                        }
                    });
                    sw.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            sw.toggleFromUser();
                        }
                    });
                    LinearLayout.LayoutParams swLp = new LinearLayout.LayoutParams(p.px(51f), p.px(31f));
                    swLp.leftMargin = p.px(8f);
                    row.addView(sw, swLp);

                    row.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            BramsSound.playFx(ctx, BramsSound.FX_SWITCH);
                            GBramsSmartEngine.selectActiveLanguageTag(ctx, tag);
                            rebuildEnabledRef[0].run();
                            GBramsTypingUi.onActivityResume();
                        }
                    });
                    enabledCard.addView(row, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));
                }

                if (!multi) {
                    modeFooter.setText(
                            "Chế độ 1 ngôn ngữ cố định: bàn phím luôn giữ nguyên ngôn ngữ này; vuốt ngang phím cách sẽ trượt con trỏ mượt thay vì đổi ngôn ngữ.");
                } else {
                    modeFooter.setText(
                            "Đang bật " + enabled.size() + " ngôn ngữ: chạm vào tên ngôn ngữ để gõ ngay, hoặc vuốt ngang phím cách / chạm Quả địa cầu để chuyển vòng tròn.");
                }
            }
        };

        // 3. KIỂU GÕ TIẾNG VIỆT (TELEX / TELEX ĐƠN GIẢN / VNI)
        AppleHigUi.addSectionHeader(p, host, "Kiểu gõ Tiếng Việt");
        LinearLayout methodCard = AppleHigUi.createInsetCard(p);
        LinearLayout methodBox = new LinearLayout(ctx);
        methodBox.setOrientation(LinearLayout.VERTICAL);
        methodBox.setPadding(p.px(16f), p.px(12f), p.px(14f), p.px(12f));
        TextView methodTitle = AppleHigUi.label(ctx, "Phương thức bỏ dấu", 15f, p.label, 0);
        methodBox.addView(methodTitle);
        int curMethod = GBramsSmartEngine.getViInputMethod(ctx);
        final TextView methodDesc = AppleHigUi.label(
                ctx, describeViInputMethod(curMethod), 12.5f, p.secondaryLabel, 0);
        methodDesc.setPadding(0, p.px(3f), 0, p.px(9f));
        methodBox.addView(methodDesc);
        LinearLayout methodSeg = AppleHigUi.createSegmentedControl(
                p,
                GBramsSmartEngine.VI_METHOD_LABELS_VI,
                GBramsSmartEngine.viMethodIndexForId(curMethod),
                new AppleHigUi.SegmentListener() {
                    @Override
                    public void onSelect(int index) {
                        int chosen = GBramsSmartEngine.VI_METHOD_IDS[index];
                        GBramsSmartEngine.setViInputMethod(ctx, chosen);
                        methodDesc.setText(describeViInputMethod(chosen));
                        rebuildEnabledRef[0].run();
                        GBramsTypingUi.onActivityResume();
                    }
                });
        methodBox.addView(methodSeg, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));
        methodCard.addView(methodBox, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));
        AppleHigUi.mountInsetCard(p, host, methodCard);

        // 4. QUY TẮC BỎ DẤU & TỐC KÝ TIẾNG VIỆT
        AppleHigUi.addSectionHeader(p, host, "Quy tắc bỏ dấu & Gõ nhanh");
        LinearLayout rulesCard = AppleHigUi.createInsetCard(p);

        AppleHigUi.addSwitchRow(
                p, rulesCard, AppleHigUi.IOS_BLUE, AppleHigUi.ICON_KEYBOARD,
                "Bỏ dấu tự do",
                "Cho phép đặt dấu thanh ở bất kỳ vị trí nào trong âm tiết",
                GBramsSmartEngine.isViMarkAnywhere(ctx),
                new AppleHigUi.ToggleListener() {
                    @Override
                    public void onToggle(boolean checked) {
                        GBramsSmartEngine.setViMarkAnywhere(ctx, checked);
                    }
                });

        AppleHigUi.addSwitchRow(
                p, rulesCard, AppleHigUi.IOS_INDIGO, AppleHigUi.ICON_FONT,
                "Đặt dấu kiểu mới (oà, uý)",
                "Dùng hoà, thuý thay cho quy tắc cũ hòa, thúy",
                GBramsSmartEngine.isViModernStyle(ctx),
                new AppleHigUi.ToggleListener() {
                    @Override
                    public void onToggle(boolean checked) {
                        GBramsSmartEngine.setViModernStyle(ctx, checked);
                    }
                });

        AppleHigUi.addSwitchRow(
                p, rulesCard, AppleHigUi.IOS_GREEN, AppleHigUi.ICON_MAGIC,
                "Tự khôi phục phím từ nước ngoài",
                "Tự trả lại chuỗi phím gốc khi từ không hợp âm tiết Tiếng Việt",
                GBramsSmartEngine.isViAutoRecover(ctx),
                new AppleHigUi.ToggleListener() {
                    @Override
                    public void onToggle(boolean checked) {
                        GBramsSmartEngine.setViAutoRecover(ctx, checked);
                    }
                });

        AppleHigUi.addSwitchRow(
                p, rulesCard, AppleHigUi.IOS_TEAL, AppleHigUi.ICON_SPARKLE,
                "Telex tốc ký phụ âm kép",
                "Cho phép gõ cc=ch, gg=gi, kk=kh, nn=ng, pp=ph, qq=qu, tt=th, uu=ươ",
                GBramsSmartEngine.isViEnhancedTelex(ctx),
                new AppleHigUi.ToggleListener() {
                    @Override
                    public void onToggle(boolean checked) {
                        GBramsSmartEngine.setViEnhancedTelex(ctx, checked);
                    }
                });

        AppleHigUi.addSwitchRow(
                p, rulesCard, AppleHigUi.IOS_ORANGE, AppleHigUi.ICON_HAND_TAP,
                "Gõ nhanh phụ âm đầu",
                "Gõ f, j, w thay cho ph, gi, qu (ví dụ: wá → quá)",
                GBramsSmartEngine.isViQuickPrefix(ctx),
                new AppleHigUi.ToggleListener() {
                    @Override
                    public void onToggle(boolean checked) {
                        GBramsSmartEngine.setViQuickPrefix(ctx, checked);
                    }
                });

        AppleHigUi.addSwitchRow(
                p, rulesCard, AppleHigUi.IOS_PURPLE, AppleHigUi.ICON_HAND_TAP,
                "Gõ nhanh phụ âm cuối",
                "Gõ g, h, k thay cho ng, nh, ch (ví dụ: ảh → ảnh)",
                GBramsSmartEngine.isViQuickSuffix(ctx),
                new AppleHigUi.ToggleListener() {
                    @Override
                    public void onToggle(boolean checked) {
                        GBramsSmartEngine.setViQuickSuffix(ctx, checked);
                    }
                });

        AppleHigUi.mountInsetCard(p, host, rulesCard);

        sResumeRefresh = new WeakReference<Runnable>(rebuildEnabledRef[0]);
        rebuildEnabledRef[0].run();
    }
}
