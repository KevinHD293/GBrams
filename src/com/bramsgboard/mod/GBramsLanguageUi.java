package com.bramsgboard.mod;

import android.content.Context;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * Apple HIG "Ngôn ngữ & Kiểu gõ" sub-page for GBrams 1.1.2:
 * Unifies active language switching (Tiếng Việt / Tiếng Anh QWERTY), Vietnamese input methods
 * (Telex / Telex đơn giản / VNI), Vietnamese diacritic & consonant shorthand rules, and
 * Smart Auto-Correction + Habit Learning in one cohesive screen.
 */
public final class GBramsLanguageUi {
    private GBramsLanguageUi() {}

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

    public static void populateLanguagePage(final BramsSettingsActivity act, final LinearLayout host) {
        final AppleHigUi.HigPalette p = act.hig;
        final Context ctx = act;

        // 1. NGÔN NGỮ ĐANG GÕ
        AppleHigUi.addSectionHeader(p, host, "Ngôn ngữ đang gõ");
        LinearLayout langCard = AppleHigUi.createInsetCard(p);
        LinearLayout langBox = new LinearLayout(ctx);
        langBox.setOrientation(LinearLayout.VERTICAL);
        langBox.setPadding(p.px(16f), p.px(12f), p.px(14f), p.px(12f));
        TextView langTitle = AppleHigUi.label(ctx, "Chế độ ngôn ngữ bàn phím", 15f, p.label, 0);
        langBox.addView(langTitle);
        TextView langSub = AppleHigUi.label(
                ctx,
                "Áp dụng trực tiếp trên mọi bố cục QWERTY mà không cần cấu hình rườm rà",
                12.5f,
                p.secondaryLabel,
                0);
        langSub.setPadding(0, p.px(2f), 0, p.px(8f));
        langBox.addView(langSub);
        LinearLayout langSeg = AppleHigUi.createSegmentedControl(
                p,
                GBramsSmartEngine.TYPING_LANG_LABELS_VI,
                GBramsSmartEngine.getActiveTypingLang(ctx) == GBramsSmartEngine.LANG_EN ? 1 : 0,
                new AppleHigUi.SegmentListener() {
                    @Override
                    public void onSelect(int index) {
                        GBramsSmartEngine.setActiveTypingLang(
                                ctx, index == 1 ? GBramsSmartEngine.LANG_EN : GBramsSmartEngine.LANG_VI);
                        GBramsTypingUi.onActivityResume();
                    }
                });
        langBox.addView(langSeg, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));
        langCard.addView(langBox, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));
        AppleHigUi.mountInsetCard(p, host, langCard);
        AppleHigUi.addSectionFooter(
                p,
                host,
                "Mẹo: Vuốt ngang phím cách hoặc chạm phím Quả địa cầu để đổi nhanh Tiếng Việt ↔ Tiếng Anh ngay khi đang gõ.");

        // 2. KIỂU GÕ TIẾNG VIỆT (TELEX / TELEX ĐƠN GIẢN / VNI)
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
                        GBramsTypingUi.onActivityResume();
                    }
                });
        methodBox.addView(methodSeg, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));
        methodCard.addView(methodBox, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));
        AppleHigUi.mountInsetCard(p, host, methodCard);

        // 3. QUY TẮC BỎ DẤU & TỐC KÝ TIẾNG VIỆT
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

        // 4. TỰ ĐỘNG SỬA TỪ & HỌC THÓI QUEN
        AppleHigUi.addSectionHeader(p, host, "Tự động sửa & Học thói quen");
        LinearLayout corrCard = AppleHigUi.createInsetCard(p);

        LinearLayout autoBox = new LinearLayout(ctx);
        autoBox.setOrientation(LinearLayout.VERTICAL);
        autoBox.setPadding(p.px(16f), p.px(12f), p.px(14f), p.px(12f));
        TextView autoTitle = AppleHigUi.label(ctx, "Mức độ tự động sửa từ", 15f, p.label, 0);
        autoBox.addView(autoTitle);
        TextView autoSub = AppleHigUi.label(
                ctx,
                "Phân tích vị trí chạm phím & ngữ cảnh câu để sửa lỗi chính tả",
                12.5f,
                p.secondaryLabel,
                0);
        autoSub.setPadding(0, p.px(2f), 0, p.px(8f));
        autoBox.addView(autoSub);
        LinearLayout autoSeg = AppleHigUi.createSegmentedControl(
                p,
                GBramsSmartEngine.MODE_LABELS_VI,
                GBramsSmartEngine.getAutoCorrectMode(ctx),
                new AppleHigUi.SegmentListener() {
                    @Override
                    public void onSelect(int index) {
                        GBramsSmartEngine.setAutoCorrectMode(ctx, index);
                    }
                });
        autoBox.addView(autoSeg, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));
        corrCard.addView(autoBox, new LinearLayout.LayoutParams(AppleHigUi.MATCH, AppleHigUi.WRAP));

        AppleHigUi.addSwitchRow(
                p, corrCard, AppleHigUi.IOS_BLUE, AppleHigUi.ICON_MAGIC,
                "Kiểm tra chính tả thông minh",
                "Giữ nguyên từ tiếng Anh & từ viết tắt khi gõ xen kẽ Tiếng Việt",
                GBramsSmartEngine.isSmartSpellCheckEnabled(ctx),
                new AppleHigUi.ToggleListener() {
                    @Override
                    public void onToggle(boolean checked) {
                        GBramsSmartEngine.setSmartSpellCheckEnabled(ctx, checked);
                    }
                });

        AppleHigUi.addSwitchRow(
                p, corrCard, AppleHigUi.IOS_PURPLE, AppleHigUi.ICON_SPARKLE,
                "Học từ & cụm từ theo thói quen",
                "Nhấn Xoá ngay sau khi tự sửa để hoàn tác & ghi nhớ từ của bạn",
                GBramsSmartEngine.isHabitLearningEnabled(ctx),
                new AppleHigUi.ToggleListener() {
                    @Override
                    public void onToggle(boolean checked) {
                        GBramsSmartEngine.setHabitLearningEnabled(ctx, checked);
                    }
                });

        final TextView[] clearStatusRef = new TextView[1];
        clearStatusRef[0] = AppleHigUi.addNavigationRow(
                p, corrCard, AppleHigUi.IOS_RED, AppleHigUi.ICON_BOOK,
                "Xoá dữ liệu học thói quen",
                "Đặt lại toàn bộ từ vựng và ngữ cảnh đã học trên thiết bị",
                "Đặt lại",
                new Runnable() {
                    @Override
                    public void run() {
                        GBramsTypingUi.showClearHabitConfirmDialog(act, clearStatusRef[0]);
                    }
                });

        AppleHigUi.mountInsetCard(p, host, corrCard);

        // 5. BÀN PHÍM HỆ THỐNG MỞ RỘNG (CJK / CYRILLIC / ARABIC)
        AppleHigUi.addSectionHeader(p, host, "Bàn phím hệ thống khác");
        LinearLayout extCard = AppleHigUi.createInsetCard(p);
        AppleHigUi.addNavigationRow(
                p, extCard, AppleHigUi.IOS_GRAY, AppleHigUi.ICON_GLOBE,
                "Thêm bàn phím chữ tượng hình & đa hệ chữ",
                "Dành cho Tiếng Nhật, Hàn, Trung, Thái, Nga, Ả Rập...",
                null,
                new Runnable() {
                    @Override
                    public void run() {
                        GBramsEnginePrefs.openGboardSubPage(ctx, GBramsEnginePrefs.HEADER_LANGUAGE);
                    }
                });
        AppleHigUi.mountInsetCard(p, host, extCard);
    }
}
