package com.bramsgboard.mod;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.brams.orig.N1.c;
import com.brams.orig.N1.e;
import com.brams.orig.N1.f;
import com.brams.orig.N1.k;
import com.brams.orig.N1.w;
import com.brams.orig.N1.z;
import com.brams.orig.Q1.B5;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Verbatim port of Brams 1.5.20 "Nắp phím tuỳ chỉnh" (Custom Keycaps) studio:
 * - All 83 authentic 3D custom keycaps across 9 collections (100% unlocked).
 * - 4 target key slots ("Đặt ở đâu"): Shift, ?123, Enter, Xoá (Backspace).
 * - Exact Brams single-assignment rule ("Mỗi mẫu chỉ đặt lên một phím"), stock restore per-key & reset-all.
 * - Live interactive 3D keyboard preview pinned at top with Brams's 700ms keycap swap animation.
 * - Offscreen LruCache bitmap caching + lazy pagination for 0% idle CPU/GPU drain.
 */
public final class BramsCustomKeysUi {
    public static final String PREF_CUSTOM_KEYS = "brams_custom_keys_applied";

    public static final String[] SLOTS = {
        "shift", "symbols", "enter", "backspace"
    };
    public static final String[] SLOT_LABELS = {
        "Shift", "?123", "Enter", "Xoá"
    };

    public static final String[] COLL_IDS = {
        "all", "brams", "gpu", "materials", "atelier", "spidertype", "halloween", "xmas", "zodiac", "flags"
    };
    public static final String[] COLL_NAMES = {
        "Tất cả", "Fan Brams", "Card đồ hoạ", "Chất liệu", "Atelier",
        "SpiderType", "Halloween", "Đồ trang trí Giáng sinh", "Cung hoàng đạo", "Cờ"
    };

    public static final int COUNT = 83;

    public static final String[] KCC_IDS = {
        // Halloween (3)
        "kcc_hw_lantern", "kcc_hw_cauldron", "kcc_hw_tomb",
        // Giáng sinh / xmas (6)
        "kcc_xm_bauble", "kcc_xm_star", "kcc_xm_tree", "kcc_xm_bulb", "kcc_xm_bell", "kcc_xm_knit",
        // Card đồ hoạ / gpu (9)
        "kcc_gpu_fan", "kcc_gpu_fan_white", "kcc_gpu_fan_black", "kcc_gpu_fan_rgb", "kcc_gpu_fan_stripe",
        "kcc_gpu_blower", "kcc_gpu_chip", "kcc_gpu_sink", "kcc_gpu_back",
        // SpiderType (2)
        "kcc_sp_fur", "kcc_sp_sky",
        // Cờ / flags (33)
        "kcc_flag_br", "kcc_flag_pt", "kcc_flag_us", "kcc_flag_gb", "kcc_flag_ca", "kcc_flag_mx",
        "kcc_flag_ar", "kcc_flag_es", "kcc_flag_fr", "kcc_flag_de", "kcc_flag_it", "kcc_flag_jp",
        "kcc_flag_in", "kcc_flag_id", "kcc_flag_tr", "kcc_flag_vn", "kcc_flag_ps", "kcc_flag_bd",
        "kcc_flag_kr", "kcc_flag_cn", "kcc_flag_eg", "kcc_flag_pk", "kcc_flag_ng", "kcc_flag_ph",
        "kcc_flag_co", "kcc_flag_cl", "kcc_flag_pe", "kcc_flag_ru", "kcc_flag_ua", "kcc_flag_pl",
        "kcc_flag_nl", "kcc_flag_za", "kcc_flag_sv",
        // Atelier (7)
        "kcc_art_duck", "kcc_art_crystal", "kcc_art_pcb", "kcc_art_porcelain",
        "kcc_pop_flower", "kcc_pop_eye", "kcc_pop_wave",
        // Cung hoàng đạo / zodiac (12)
        "kcc_zodiac_aries", "kcc_zodiac_taurus", "kcc_zodiac_gemini", "kcc_zodiac_cancer",
        "kcc_zodiac_leo", "kcc_zodiac_virgo", "kcc_zodiac_libra", "kcc_zodiac_scorpio",
        "kcc_zodiac_sagittarius", "kcc_zodiac_capricorn", "kcc_zodiac_aquarius", "kcc_zodiac_pisces",
        // Chất liệu / materials (7)
        "kcc_mat_carbon", "kcc_mat_forged", "kcc_mat_carbon_red", "kcc_mat_jelly",
        "kcc_mat_milk", "kcc_mat_amber", "kcc_mat_ocean",
        // Fan Brams / brams (4)
        "kcc_brams_heart", "kcc_brams_blueprint", "kcc_brams_orange", "kcc_brams_graphite"
    };

    public static final String[] KCC_NAMES = {
        // Halloween
        "Đèn lồng", "Vạc phù thuỷ", "Bia mộ",
        // Giáng sinh
        "Quả châu", "Ngôi sao đỉnh thông", "Cây thông", "Bóng đèn cổ", "Chuông đồng", "Áo len",
        // Card đồ hoạ
        "Quạt bạc", "Quạt trắng", "Quạt đen", "Vòng RGB", "Sọc",
        "Quạt thổi", "Chip", "Tản nhiệt", "Tấm lưng",
        // SpiderType
        "Lông của Bit", "Bầu trời SpiderType",
        // Cờ (Vietnamese + International recognizable names)
        "Brazil", "Bồ Đào Nha", "Hoa Kỳ", "Vương quốc Anh", "Canada", "Mexico",
        "Argentina", "Tây Ban Nha", "Pháp", "Đức", "Ý", "Nhật Bản",
        "Ấn Độ", "Indonesia", "Thổ Nhĩ Kỳ", "Việt Nam", "Palestine", "Bangladesh",
        "Hàn Quốc", "Trung Quốc", "Ai Cập", "Pakistan", "Nigeria", "Philippines",
        "Colombia", "Chile", "Peru", "Nga", "Ukraina", "Ba Lan",
        "Hà Lan", "Nam Phi", "El Salvador",
        // Atelier
        "Vịt", "Khối pha lê", "Mạch nhựa", "Hoa sứ",
        "Hoa pop", "Mắt pop", "Sóng pop",
        // Cung hoàng đạo
        "Bạch Dương", "Kim Ngưu", "Song Tử", "Cự Giải",
        "Sư Tử", "Xử Nữ", "Thiên Bình", "Bọ Cạp",
        "Nhân Mã", "Ma Kết", "Bảo Bình", "Song Ngư",
        // Chất liệu
        "Sợi carbon", "Carbon rèn", "Carbon đỏ", "Thạch",
        "Nhựa sữa", "Hổ phách", "Đại dương",
        // Fan Brams
        "Trái tim Brams", "Blueprint", "Cam Brams", "Graphite"
    };

    public static final String[] KCC_COLLS = {
        "halloween", "halloween", "halloween",
        "xmas", "xmas", "xmas", "xmas", "xmas", "xmas",
        "gpu", "gpu", "gpu", "gpu", "gpu", "gpu", "gpu", "gpu", "gpu",
        "spidertype", "spidertype",
        "flags", "flags", "flags", "flags", "flags", "flags",
        "flags", "flags", "flags", "flags", "flags", "flags",
        "flags", "flags", "flags", "flags", "flags", "flags",
        "flags", "flags", "flags", "flags", "flags", "flags",
        "flags", "flags", "flags", "flags", "flags", "flags",
        "flags", "flags", "flags",
        "atelier", "atelier", "atelier", "atelier", "atelier", "atelier", "atelier",
        "zodiac", "zodiac", "zodiac", "zodiac", "zodiac", "zodiac",
        "zodiac", "zodiac", "zodiac", "zodiac", "zodiac", "zodiac",
        "materials", "materials", "materials", "materials", "materials", "materials", "materials",
        "brams", "brams", "brams", "brams"
    };

    public static final String[] KCC_BEST_SLOTS = {
        "enter", "symbols", "backspace",
        "enter", "symbols", "shift", "backspace", "enter", "shift",
        "enter", "backspace", "shift", "enter", "symbols", "backspace", "symbols", "backspace", "shift",
        "enter", "shift",
        "enter", "enter", "enter", "enter", "enter", "enter",
        "enter", "enter", "enter", "enter", "enter", "enter",
        "enter", "enter", "enter", "enter", "enter", "enter",
        "enter", "enter", "enter", "enter", "enter", "enter",
        "enter", "enter", "enter", "enter", "enter", "enter",
        "enter", "enter", "enter",
        "enter", "backspace", "symbols", "enter", "shift", "backspace", "symbols",
        "enter", "enter", "enter", "enter", "enter", "enter",
        "enter", "enter", "enter", "enter", "enter", "enter",
        "enter", "backspace", "shift", "shift", "enter", "enter", "symbols",
        "enter", "shift", "enter", "backspace"
    };

    public static final boolean[] KCC_LIVE = {
        true, true, true,
        true, true, true, true, true, false,
        true, true, true, true, true, true, true, true, true,
        true, true,
        false, false, false, false, false, false,
        false, false, false, false, false, false,
        false, false, false, false, false, false,
        false, false, false, false, false, false,
        false, false, false, false, false, false,
        false, false, false,
        true, true, true, false, false, true, false,
        false, false, false, false, false, false,
        false, false, false, false, false, false,
        false, false, false, false, false, false, true,
        false, false, false, false
    };

    public static final boolean[] KCC_LEGEND = {
        true, true, true,
        false, false, false, false, false, true,
        false, false, false, false, false, false, false, true, true,
        false, true,
        false, false, false, false, false, false,
        false, false, false, false, false, false,
        false, false, false, false, false, false,
        false, false, false, false, false, false,
        false, false, false, false, false, false,
        false, false, false,
        false, false, false, false, false, false, false,
        false, false, false, false, false, false,
        false, false, false, false, false, false,
        true, true, true, true, true, true, true,
        false, true, true, true
    };

    private static final int INITIAL_BATCH = 24;
    private static final int STEP_BATCH = 30;

    private static final int MAX_TILE_CACHE_BYTES = 8 * 1024 * 1024;
    private static int sTileCacheBytes = 0;
    private static volatile c sPreviewArt;
    private static final LinkedHashMap<String, Bitmap> TILE_BMP_CACHE =
            new LinkedHashMap<String, Bitmap>(64, 0.75f, true);

    private BramsCustomKeysUi() {}

    public static int findSlotIndex(String slot) {
        if (slot == null) return -1;
        for (int i = 0; i < SLOTS.length; i++) {
            if (SLOTS[i].equals(slot)) return i;
        }
        return -1;
    }

    public static String slotLabel(String slot) {
        int idx = findSlotIndex(slot);
        return idx >= 0 ? SLOT_LABELS[idx] : slot;
    }

    public static int findCollectionIndex(String coll) {
        if (coll == null) return -1;
        for (int i = 0; i < COLL_IDS.length; i++) {
            if (COLL_IDS[i].equals(coll)) return i;
        }
        return -1;
    }

    public static int findKeycapIndex(String id) {
        if (id == null || id.isEmpty()) return -1;
        for (int i = 0; i < COUNT; i++) {
            if (KCC_IDS[i].equals(id)) return i;
        }
        return -1;
    }

    public static String keycapName(String id) {
        int idx = findKeycapIndex(id);
        return idx >= 0 ? KCC_NAMES[idx] : id;
    }

    public static Map<String, String> parseAppliedMap(String raw) {
        LinkedHashMap<String, String> parsed = new LinkedHashMap<String, String>();
        if (raw == null || raw.isEmpty()) return parsed;
        String[] entries = raw.split(";");
        for (int i = 0; i < entries.length; i++) {
            String item = entries[i];
            int eq = item.indexOf('=');
            if (eq <= 0 || eq >= item.length() - 1) continue;
            String slot = item.substring(0, eq).trim();
            String kcc = item.substring(eq + 1).trim();
            if (findSlotIndex(slot) < 0 || findKeycapIndex(kcc) < 0) continue;
            // Enforce Brams single-assignment invariant even if raw string had duplicates
            String existingSlot = findAssignedSlot(parsed, kcc);
            if (existingSlot != null) {
                parsed.remove(existingSlot);
            }
            parsed.put(slot, kcc);
        }
        return orderedCopy(parsed);
    }

    public static String serializeAppliedMap(Map<String, String> map) {
        if (map == null || map.isEmpty()) return "";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < SLOTS.length; i++) {
            String slot = SLOTS[i];
            String kcc = map.get(slot);
            if (kcc != null && findKeycapIndex(kcc) >= 0) {
                if (sb.length() > 0) sb.append(';');
                sb.append(slot).append('=').append(kcc);
            }
        }
        return sb.toString();
    }

    public static String findAssignedSlot(Map<String, String> map, String kccId) {
        if (map == null || kccId == null) return null;
        for (int i = 0; i < SLOTS.length; i++) {
            String s = SLOTS[i];
            if (kccId.equals(map.get(s))) return s;
        }
        return null;
    }

    public static Map<String, String> assignKeycap(Map<String, String> current, String slot, String kccIdOrNull) {
        LinkedHashMap<String, String> next = new LinkedHashMap<String, String>();
        if (current != null) {
            for (int i = 0; i < SLOTS.length; i++) {
                String s = SLOTS[i];
                String v = current.get(s);
                if (v != null && findKeycapIndex(v) >= 0 && !v.equals(kccIdOrNull)) {
                    next.put(s, v);
                }
            }
        }
        if (findSlotIndex(slot) >= 0) {
            if (kccIdOrNull == null || kccIdOrNull.isEmpty() || findKeycapIndex(kccIdOrNull) < 0) {
                next.remove(slot);
            } else {
                next.put(slot, kccIdOrNull);
            }
        }
        return orderedCopy(next);
    }

    public static Map<String, String> toggleOrAssignKeycap(Map<String, String> current, String slot, String kccId) {
        if (current != null && kccId != null && kccId.equals(current.get(slot))) {
            return assignKeycap(current, slot, null);
        }
        return assignKeycap(current, slot, kccId);
    }

    private static LinkedHashMap<String, String> orderedCopy(Map<String, String> src) {
        LinkedHashMap<String, String> out = new LinkedHashMap<String, String>();
        if (src == null) return out;
        for (int i = 0; i < SLOTS.length; i++) {
            String s = SLOTS[i];
            String v = src.get(s);
            if (v != null && findKeycapIndex(v) >= 0) {
                out.put(s, v);
            }
        }
        return out;
    }

    public static String formatSummary(Map<String, String> map) {
        if (map == null || map.isEmpty()) {
            return "Tất cả về gốc";
        }
        StringBuilder sb = new StringBuilder();
        int shown = 0;
        int total = 0;
        for (int i = 0; i < SLOTS.length; i++) {
            String slot = SLOTS[i];
            String kcc = map.get(slot);
            if (kcc != null && findKeycapIndex(kcc) >= 0) {
                total++;
                if (shown < 2) {
                    if (shown > 0) sb.append(" · ");
                    sb.append(slotLabel(slot)).append(": ").append(keycapName(kcc));
                    shown++;
                }
            }
        }
        if (total == 0) {
            return "Tất cả về gốc";
        }
        if (total > shown) {
            sb.append(" +").append(total - shown);
        }
        return sb.toString();
    }

    public static String currentSummary(Context ctx) {
        return formatSummary(BramsThemes.getCustomKeysMap(ctx));
    }

    public static int computeNextBatchSize(int currentLimit, int totalMatched, String coll, String query) {
        if (totalMatched <= 0) return 0;
        boolean filtered = (coll != null && !"all".equals(coll)) || (query != null && !query.trim().isEmpty());
        if (filtered) return totalMatched;
        if (currentLimit <= 0) return Math.min(INITIAL_BATCH, totalMatched);
        return Math.min(currentLimit + STEP_BATCH, totalMatched);
    }

    private static c ensurePreviewArt(Context ctx) {
        c art = sPreviewArt;
        if (art != null) return art;
        synchronized (BramsCustomKeysUi.class) {
            if (sPreviewArt == null) {
                Context resCtx = BramsResContext.wrap(ctx);
                Typeface tf = BramsResContext.getBrandTypeface(ctx);
                sPreviewArt = new c(resCtx.getResources(), tf != null ? tf : Typeface.SANS_SERIF);
            }
            return sPreviewArt;
        }
    }

    public static synchronized void trimCaches() {
        TILE_BMP_CACHE.clear();
        sTileCacheBytes = 0;
    }

    private static synchronized Bitmap getCachedTile(String key) {
        Bitmap b = TILE_BMP_CACHE.get(key);
        return (b != null && !b.isRecycled()) ? b : null;
    }

    private static synchronized void putCachedTile(String key, Bitmap bmp) {
        if (bmp == null) return;
        Bitmap old = TILE_BMP_CACHE.put(key, bmp);
        if (old != null) sTileCacheBytes -= old.getAllocationByteCount();
        sTileCacheBytes += bmp.getAllocationByteCount();
        java.util.Iterator<Map.Entry<String, Bitmap>> it = TILE_BMP_CACHE.entrySet().iterator();
        while (sTileCacheBytes > MAX_TILE_CACHE_BYTES && it.hasNext()) {
            Map.Entry<String, Bitmap> e = it.next();
            if (e.getValue() != null) sTileCacheBytes -= e.getValue().getAllocationByteCount();
            it.remove();
        }
    }

    private static Bitmap renderKeycapBitmap(Context ctx, int idx, String slot, int wPx, int hPx) {
        if (wPx <= 4 || hPx <= 4 || idx < 0 || idx >= COUNT) return null;
        String kccId = KCC_IDS[idx];
        String effSlot = KCC_LEGEND[idx] ? slot : "_";
        String cacheKey = kccId + ":" + effSlot + ":" + wPx + "x" + hPx;
        Bitmap cached = getCachedTile(cacheKey);
        if (cached != null) {
            return cached;
        }
        try {
            Bitmap bmp = Bitmap.createBitmap(wPx, hPx, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(bmp);
            Context resCtx = BramsResContext.wrap(ctx);
            c art = ensurePreviewArt(ctx);
            synchronized (BramsThemes.BRAMS_RENDER_LOCK) {
                float fw = wPx;
                float fh = hPx;
                float min = Math.min(fw / 184.0f, fh / 191.0f);
                canvas.save();
                canvas.translate((fw - 154.0f * min) * 0.5f, (4.0f * min) + (fh - 161.0f * min) * 0.5f);
                canvas.scale(min, min);
                f legendDrawer = new B5(resCtx, slot, 0);
                e animState = new e(0.0f, 0.0f, false, new z(), 0.0f, 0.0f, 0.0f, 240);
                w.c(kccId, new k(canvas), slot, 150.0f, legendDrawer, animState, art);
                canvas.restore();
            }
            putCachedTile(cacheKey, bmp);
            return bmp;
        } catch (Throwable ignore) {
            return null;
        }
    }

    private static final class KeycapArtView extends View {
        private final int kccIdx;
        private String slot;
        private final Paint bmpPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);

        KeycapArtView(Context ctx, int kccIdx, String slot) {
            super(ctx);
            this.kccIdx = kccIdx;
            this.slot = slot;
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            Bitmap bmp = renderKeycapBitmap(getContext(), kccIdx, slot, getWidth(), getHeight());
            if (bmp != null && !bmp.isRecycled()) {
                canvas.drawBitmap(bmp, 0f, 0f, bmpPaint);
            }
        }
    }

    public static void populateCustomKeysPage(
            final BramsSettingsActivity act,
            final LinearLayout host) {
        final Context ctx = act;
        final AppleHigUi.HigPalette hig = act.hig;
        final float dp = hig.dp;

        BramsThemes.ensurePrefs(ctx);
        BramsSound.warmUp(ctx);

        // 1. Sticky interactive 3D keyboard preview pinned at top (shows live 700ms keycap pull/snap!)
        LinearLayout sticky = act.prepareStickyTop();
        final BramsCanvasView livePreview = BramsThemesUi.createInteractivePreviewCard(
                hig, sticky, BramsThemes.getThemeId(ctx), BramsThemes.getThemeMode(ctx), null, true);

        // Intro note (verbatim Brams custom_keys_intro)
        TextView intro = AppleHigUi.label(
                ctx,
                "Chọn phím ở “Đặt ở đâu”, rồi chọn mẫu. Mỗi mẫu chỉ đặt lên một phím.",
                13.5f, hig.secondaryLabel, 0);
        intro.setPadding(Math.round(4f * dp), Math.round(2f * dp), Math.round(4f * dp), Math.round(6f * dp));
        host.addView(intro);

        // Mutable UI state
        final String[] selectedSlot = {SLOTS[2]}; // Default to "enter" or first active slot
        Map<String, String> initApplied = BramsThemes.getCustomKeysMap(ctx);
        for (int i = 0; i < SLOTS.length; i++) {
            if (initApplied.containsKey(SLOTS[i])) {
                selectedSlot[0] = SLOTS[i];
                break;
            }
        }
        final String[] selectedColl = {"all"};
        final String[] searchQuery = {""};
        final int[] renderLimit = {INITIAL_BATCH};

        // 2. "ĐẶT Ở ĐÂU" Card (4 slot pills + current slot status + Nắp phím gốc / Tất cả về gốc)
        AppleHigUi.addSectionHeader(hig, host, "Đặt ở đâu");
        LinearLayout whereCard = AppleHigUi.createInsetCard(hig);
        whereCard.setPadding(Math.round(12f * dp), Math.round(12f * dp), Math.round(12f * dp), Math.round(12f * dp));

        final LinearLayout slotRow = new LinearLayout(ctx);
        slotRow.setOrientation(LinearLayout.HORIZONTAL);
        whereCard.addView(slotRow, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final TextView activeSlotStatus = AppleHigUi.label(ctx, "", 13f, hig.secondaryLabel, 0);
        activeSlotStatus.setPadding(Math.round(4f * dp), Math.round(10f * dp), Math.round(4f * dp), Math.round(8f * dp));
        whereCard.addView(activeSlotStatus);

        LinearLayout actionBtnRow = new LinearLayout(ctx);
        actionBtnRow.setOrientation(LinearLayout.HORIZONTAL);
        actionBtnRow.setGravity(Gravity.CENTER_VERTICAL);

        final TextView removeSlotBtn = createActionPill(ctx, hig, "Nắp phím gốc", false);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        rlp.rightMargin = Math.round(8f * dp);
        actionBtnRow.addView(removeSlotBtn, rlp);

        final TextView resetAllBtn = createActionPill(ctx, hig, "Tất cả về gốc", true);
        actionBtnRow.addView(resetAllBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        whereCard.addView(actionBtnRow, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        AppleHigUi.mountInsetCard(hig, host, whereCard);

        // 3. Search + Collection Filter Chips
        AppleHigUi.addSectionHeader(hig, host, "Bộ sưu tập (" + COUNT + " mẫu mở khoá sẵn)");

        EditText searchBox = new EditText(ctx);
        searchBox.setHint("Tìm mẫu nắp phím (VD: RGB, Việt Nam, Carbon, Sư Tử...)");
        searchBox.setHintTextColor(hig.secondaryLabel);
        searchBox.setTextColor(hig.label);
        searchBox.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14.5f);
        searchBox.setSingleLine(true);
        GradientDrawable sBg = new GradientDrawable();
        sBg.setCornerRadius(12f * dp);
        sBg.setColor(hig.card);
        sBg.setStroke(Math.max(1, Math.round(0.8f * dp)), hig.separator);
        searchBox.setBackground(sBg);
        int spH = Math.round(14f * dp);
        int spV = Math.round(10f * dp);
        searchBox.setPadding(spH, spV, spH, spV);
        LinearLayout.LayoutParams sLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        sLp.bottomMargin = Math.round(10f * dp);
        host.addView(searchBox, sLp);

        HorizontalScrollView collScroll = new HorizontalScrollView(ctx);
        collScroll.setHorizontalScrollBarEnabled(false);
        final LinearLayout collRow = new LinearLayout(ctx);
        collRow.setOrientation(LinearLayout.HORIZONTAL);
        collRow.setPadding(0, 0, 0, Math.round(10f * dp));
        collScroll.addView(collRow);
        host.addView(collScroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // 4. Grid Host + Footer Note
        final LinearLayout gridHost = new LinearLayout(ctx);
        gridHost.setOrientation(LinearLayout.VERTICAL);
        host.addView(gridHost, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        AppleHigUi.addSectionFooter(
                hig, host,
                "Một số nắp phím tự chuyển động và phản ứng khi bạn gõ. Trong ô mật khẩu, không có gì phản ứng với thao tác chạm.");

        final Runnable[] refreshUiRef = new Runnable[1];

        final Runnable rebuildSlotControls = new Runnable() {
            @Override
            public void run() {
                Map<String, String> applied = BramsThemes.getCustomKeysMap(ctx);
                slotRow.removeAllViews();
                for (int i = 0; i < SLOTS.length; i++) {
                    final String s = SLOTS[i];
                    boolean isSel = s.equals(selectedSlot[0]);
                    boolean hasCap = applied.containsKey(s);

                    LinearLayout pill = new LinearLayout(ctx);
                    pill.setOrientation(LinearLayout.VERTICAL);
                    pill.setGravity(Gravity.CENTER);
                    pill.setPadding(Math.round(6f * dp), Math.round(9f * dp), Math.round(6f * dp), Math.round(9f * dp));

                    GradientDrawable bg = new GradientDrawable();
                    bg.setCornerRadius(11f * dp);
                    if (isSel) {
                        bg.setColor(hig.blue);
                    } else {
                        bg.setColor(hig.tertiary);
                        if (hasCap) {
                            bg.setStroke(Math.max(1, Math.round(1.2f * dp)), (hig.blue & 0x00FFFFFF) | 0x88000000);
                        }
                    }
                    pill.setBackground(bg);

                    String titleTxt = SLOT_LABELS[i] + (hasCap ? " •" : "");
                    TextView tv = AppleHigUi.label(ctx, titleTxt, 13f, isSel ? 0xFFFFFFFF : hig.label, 2);
                    tv.setSingleLine(true);
                    tv.setEllipsize(TextUtils.TruncateAt.END);
                    tv.setGravity(Gravity.CENTER);
                    pill.addView(tv);

                    String subTxt = hasCap ? keycapName(applied.get(s)) : "Gốc";
                    TextView sub = AppleHigUi.label(ctx, subTxt, 10.5f,
                            isSel ? 0xE6FFFFFF : hig.secondaryLabel, 0);
                    sub.setSingleLine(true);
                    sub.setEllipsize(TextUtils.TruncateAt.END);
                    sub.setGravity(Gravity.CENTER);
                    pill.addView(sub);

                    LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                    if (i < SLOTS.length - 1) lp.rightMargin = Math.round(6f * dp);
                    pill.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            if (!s.equals(selectedSlot[0])) {
                                selectedSlot[0] = s;
                                BramsSound.playFx(ctx, BramsSound.FX_SWITCH);
                                if (refreshUiRef[0] != null) refreshUiRef[0].run();
                            }
                        }
                    });
                    slotRow.addView(pill, lp);
                }

                String curCap = applied.get(selectedSlot[0]);
                if (curCap != null) {
                    activeSlotStatus.setText("Phím " + slotLabel(selectedSlot[0]) + " đang gắn: " + keycapName(curCap));
                    removeSlotBtn.setAlpha(1.0f);
                    removeSlotBtn.setEnabled(true);
                } else {
                    activeSlotStatus.setText("Phím " + slotLabel(selectedSlot[0]) + " đang dùng nắp phím gốc.");
                    removeSlotBtn.setAlpha(0.45f);
                    removeSlotBtn.setEnabled(false);
                }
                boolean anyApplied = !applied.isEmpty();
                resetAllBtn.setAlpha(anyApplied ? 1.0f : 0.45f);
                resetAllBtn.setEnabled(anyApplied);
            }
        };

        final Runnable rebuildCollChips = new Runnable() {
            @Override
            public void run() {
                collRow.removeAllViews();
                for (int i = 0; i < COLL_IDS.length; i++) {
                    final String cid = COLL_IDS[i];
                    boolean sel = cid.equals(selectedColl[0]);
                    TextView chip = AppleHigUi.label(ctx, COLL_NAMES[i], 13f, sel ? 0xFFFFFFFF : hig.label, sel ? 2 : 1);
                    chip.setPadding(Math.round(13f * dp), Math.round(7f * dp), Math.round(13f * dp), Math.round(7f * dp));
                    GradientDrawable cbg = new GradientDrawable();
                    cbg.setCornerRadius(16f * dp);
                    cbg.setColor(sel ? hig.blue : hig.card);
                    if (!sel) {
                        cbg.setStroke(Math.max(1, Math.round(0.8f * dp)), hig.separator);
                    }
                    chip.setBackground(cbg);
                    LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                    clp.rightMargin = Math.round(7f * dp);
                    chip.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            if (!cid.equals(selectedColl[0])) {
                                selectedColl[0] = cid;
                                renderLimit[0] = INITIAL_BATCH;
                                BramsSound.playFx(ctx, BramsSound.FX_SWITCH);
                                if (refreshUiRef[0] != null) refreshUiRef[0].run();
                            }
                        }
                    });
                    collRow.addView(chip, clp);
                }
            }
        };

        final Runnable rebuildGrid = new Runnable() {
            @Override
            public void run() {
                gridHost.removeAllViews();
                final Map<String, String> applied = BramsThemes.getCustomKeysMap(ctx);
                final String curSlot = selectedSlot[0];
                String q = searchQuery[0] != null ? searchQuery[0].trim().toLowerCase(Locale.ROOT) : "";

                List<Integer> matched = new ArrayList<Integer>();
                for (int i = 0; i < COUNT; i++) {
                    if (!"all".equals(selectedColl[0]) && !selectedColl[0].equals(KCC_COLLS[i])) {
                        continue;
                    }
                    if (!q.isEmpty()) {
                        String nLow = KCC_NAMES[i].toLowerCase(Locale.ROOT);
                        String idLow = KCC_IDS[i].toLowerCase(Locale.ROOT);
                        if (!nLow.contains(q) && !idLow.contains(q)) {
                            continue;
                        }
                    }
                    matched.add(Integer.valueOf(i));
                }

                if (matched.isEmpty()) {
                    TextView empty = AppleHigUi.label(ctx, "Không tìm thấy mẫu nắp phím phù hợp.", 14f, hig.secondaryLabel, 0);
                    empty.setGravity(Gravity.CENTER);
                    empty.setPadding(0, Math.round(24f * dp), 0, Math.round(24f * dp));
                    gridHost.addView(empty);
                    return;
                }

                int limit = computeNextBatchSize(renderLimit[0] - STEP_BATCH, matched.size(), selectedColl[0], q);
                if (renderLimit[0] > limit) limit = Math.min(renderLimit[0], matched.size());
                if ("all".equals(selectedColl[0]) && q.isEmpty() && renderLimit[0] <= INITIAL_BATCH) {
                    limit = Math.min(INITIAL_BATCH, matched.size());
                } else if (!"all".equals(selectedColl[0]) || !q.isEmpty()) {
                    limit = matched.size();
                }

                final int cols = 3;
                LinearLayout curRow = null;
                for (int m = 0; m < limit; m++) {
                    if (m % cols == 0) {
                        curRow = new LinearLayout(ctx);
                        curRow.setOrientation(LinearLayout.HORIZONTAL);
                        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                        rlp.bottomMargin = Math.round(9f * dp);
                        gridHost.addView(curRow, rlp);
                    }
                    final int idx = matched.get(m).intValue();
                    final String kid = KCC_IDS[idx];
                    String assignedSlot = findAssignedSlot(applied, kid);
                    boolean activeHere = curSlot.equals(assignedSlot);

                    LinearLayout tile = buildKeycapTile(ctx, hig, idx, curSlot, assignedSlot, activeHere, new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            Map<String, String> prev = BramsThemes.getCustomKeysMap(ctx);
                            Map<String, String> next = toggleOrAssignKeycap(prev, curSlot, kid);
                            BramsThemes.setCustomKeysApplied(ctx, next);
                            BramsSound.playFx(ctx, BramsSound.FX_KEYCAP);
                            livePreview.O1(null, next, true);
                            livePreview.wakeUp();
                            if (refreshUiRef[0] != null) refreshUiRef[0].run();
                        }
                    });
                    LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                    if (m % cols < cols - 1) tlp.rightMargin = Math.round(8f * dp);
                    curRow.addView(tile, tlp);
                }
                int rem = limit % cols;
                if (rem != 0 && curRow != null) {
                    for (int p = rem; p < cols; p++) {
                        View spacer = new View(ctx);
                        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(0, 1, 1f);
                        if (p < cols - 1) slp.rightMargin = Math.round(8f * dp);
                        curRow.addView(spacer, slp);
                    }
                }

                if (limit < matched.size()) {
                    final int nextTarget = Math.min(limit + STEP_BATCH, matched.size());
                    TextView moreBtn = createActionPill(
                            ctx, hig,
                            "Xem thêm mẫu nắp phím (" + limit + "/" + matched.size() + ")",
                            false);
                    LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                    mlp.topMargin = Math.round(4f * dp);
                    mlp.bottomMargin = Math.round(8f * dp);
                    moreBtn.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            renderLimit[0] = nextTarget;
                            if (refreshUiRef[0] != null) refreshUiRef[0].run();
                        }
                    });
                    gridHost.addView(moreBtn, mlp);
                }
            }
        };

        refreshUiRef[0] = new Runnable() {
            @Override
            public void run() {
                rebuildSlotControls.run();
                rebuildCollChips.run();
                rebuildGrid.run();
            }
        };

        removeSlotBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Map<String, String> prev = BramsThemes.getCustomKeysMap(ctx);
                if (!prev.containsKey(selectedSlot[0])) return;
                Map<String, String> next = assignKeycap(prev, selectedSlot[0], null);
                BramsThemes.setCustomKeysApplied(ctx, next);
                BramsSound.playFx(ctx, BramsSound.FX_KEYCAP);
                livePreview.O1(null, next, true);
                livePreview.wakeUp();
                refreshUiRef[0].run();
            }
        });

        resetAllBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Map<String, String> prev = BramsThemes.getCustomKeysMap(ctx);
                if (prev.isEmpty()) return;
                Map<String, String> empty = Collections.emptyMap();
                BramsThemes.setCustomKeysApplied(ctx, empty);
                BramsSound.playFx(ctx, BramsSound.FX_KEYCAP);
                livePreview.O1(null, empty, true);
                livePreview.wakeUp();
                refreshUiRef[0].run();
            }
        });

        searchBox.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
            @Override
            public void afterTextChanged(Editable s) {
                searchQuery[0] = s != null ? s.toString() : "";
                rebuildGrid.run();
            }
        });

        refreshUiRef[0].run();
    }

    private static LinearLayout buildKeycapTile(
            Context ctx,
            AppleHigUi.HigPalette hig,
            int idx,
            String curSlot,
            String assignedSlot,
            boolean activeHere,
            View.OnClickListener onClick) {
        float dp = hig.dp;
        LinearLayout box = new LinearLayout(ctx);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER_HORIZONTAL);
        int pad = Math.round(8f * dp);
        box.setPadding(pad, Math.round(8f * dp), pad, Math.round(9f * dp));

        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(14f * dp);
        bg.setColor(hig.card);
        if (activeHere) {
            bg.setStroke(Math.max(2, Math.round(2f * dp)), hig.blue);
        } else if (assignedSlot != null) {
            bg.setStroke(Math.max(1, Math.round(1.3f * dp)), hig.green);
        } else {
            bg.setStroke(Math.max(1, Math.round(0.7f * dp)), hig.separator);
        }
        box.setBackground(bg);

        FrameLayout artWrap = new FrameLayout(ctx);
        KeycapArtView artView = new KeycapArtView(ctx, idx, curSlot);
        int artSize = Math.round(78f * dp);
        artWrap.addView(artView, new FrameLayout.LayoutParams(artSize, artSize, Gravity.CENTER));

        if (KCC_LIVE[idx]) {
            TextView liveBadge = AppleHigUi.label(ctx, "ĐỘNG", 8.5f, 0xFFFFFFFF, 2);
            liveBadge.setPadding(Math.round(5f * dp), Math.round(1.5f * dp), Math.round(5f * dp), Math.round(1.5f * dp));
            GradientDrawable lBg = new GradientDrawable();
            lBg.setCornerRadius(6f * dp);
            lBg.setColor((AppleHigUi.IOS_ORANGE & 0x00FFFFFF) | 0xDD000000);
            liveBadge.setBackground(lBg);
            FrameLayout.LayoutParams blp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                    Gravity.TOP | Gravity.END);
            artWrap.addView(liveBadge, blp);
        }
        box.addView(artWrap, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, artSize));

        TextView nameTv = AppleHigUi.label(ctx, KCC_NAMES[idx], 12.2f, hig.label, activeHere ? 2 : 1);
        nameTv.setSingleLine(true);
        nameTv.setEllipsize(TextUtils.TruncateAt.END);
        nameTv.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams nlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        nlp.topMargin = Math.round(3f * dp);
        box.addView(nameTv, nlp);

        String stateStr;
        int stateCol;
        if (activeHere) {
            stateStr = "Đang dùng";
            stateCol = hig.blue;
        } else if (assignedSlot != null) {
            stateStr = "Trên " + slotLabel(assignedSlot);
            stateCol = hig.green;
        } else {
            stateStr = "Gợi ý: " + slotLabel(KCC_BEST_SLOTS[idx]);
            stateCol = hig.secondaryLabel;
        }
        TextView stateTv = AppleHigUi.label(ctx, stateStr, 10.5f, stateCol, (activeHere || assignedSlot != null) ? 1 : 0);
        stateTv.setSingleLine(true);
        stateTv.setEllipsize(TextUtils.TruncateAt.END);
        stateTv.setGravity(Gravity.CENTER);
        box.addView(stateTv, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        box.setOnClickListener(onClick);
        return box;
    }

    private static TextView createActionPill(Context ctx, AppleHigUi.HigPalette hig, String text, boolean destructive) {
        float dp = hig.dp;
        int col = destructive ? AppleHigUi.IOS_RED : hig.blue;
        TextView tv = AppleHigUi.label(ctx, text, 13f, col, 1);
        tv.setSingleLine(true);
        tv.setEllipsize(TextUtils.TruncateAt.END);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(Math.round(10f * dp), Math.round(9f * dp), Math.round(10f * dp), Math.round(9f * dp));
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(10f * dp);
        bg.setColor((col & 0x00FFFFFF) | (hig.dark ? 0x26000000 : 0x16000000));
        tv.setBackground(bg);
        return tv;
    }
}
