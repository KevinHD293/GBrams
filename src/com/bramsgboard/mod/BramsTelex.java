package com.bramsgboard.mod;

import java.util.Arrays;

/**
 * Standard Vietnamese Telex composition engine (UniKey / EVKey / Bộ GD&ĐT NFC standard) for GBrams.
 *
 * Supports:
 *   - Vowel modifiers: aa -> â, aw -> ă, ee -> ê, oo -> ô, ow -> ơ, uw -> ư
 *   - Standalone w -> ư (W -> Ư) at word start or after valid Vietnamese consonant onset (tw -> tư, nhw -> như)
 *   - Compound horn: uo + w -> ươ (immediate uow -> ươ, delayed uocw -> ươc, thuowng / thuongw -> thương,
 *     huowu / huouw -> hươu, nguowif / nguoiwf -> người), plus automatic ư + o -> ươ (woc -> ươc, uwoc -> ươc)
 *   - Context-aware qu / gi onsets: quow -> quơ, quaw -> quă, gias -> giá, giaw -> giă, gif -> gì, gif + a -> già
 *   - Diphthong w: ua + w -> ưa (muaw -> mưa, chuaw -> chưa), oa + w -> oă (hoawcj -> hoặc, xoawn -> xoăn)
 *   - Consonant stroke: dd -> đ (and trailing d on accented d-onset syllables: duowcdj -> được)
 *   - Tones: s (sắc), f (huyền), r (hỏi), x (ngã), j (nặng), z (xóa dấu), dynamic tone repositioning,
 *     entering-coda phonotactic guard (p/t/c/ch accept only s/j/z once coda is typed)
 *   - Double-key undo/escape: ww -> w (wwifi -> wifi), aaa -> aa, eee -> ee, ooo -> oo, ddd -> dd,
 *     uoww -> uow, tass -> tas, marrk -> mark
 *   - Preserves per-letter case (Ước, ƯỚC, Được, ĐƯỢC, Việt, VIỆT)
 */
public final class BramsTelex {
    // Vowel base IDs
    private static final int V_A  = 0;
    private static final int V_AW = 1; // ă
    private static final int V_AA = 2; // â
    private static final int V_E  = 3;
    private static final int V_EE = 4; // ê
    private static final int V_I  = 5;
    private static final int V_O  = 6;
    private static final int V_OO = 7; // ô
    private static final int V_OW = 8; // ơ
    private static final int V_U  = 9;
    private static final int V_UW = 10; // ư
    private static final int V_Y  = 11;

    private static final char[][] LOWER_VOWELS = {
        {'\u0061', '\u00e1', '\u00e0', '\u1ea3', '\u00e3', '\u1ea1'}, // a
        {'\u0103', '\u1eaf', '\u1eb1', '\u1eb3', '\u1eb5', '\u1eb7'}, // ă
        {'\u00e2', '\u1ea5', '\u1ea7', '\u1ea9', '\u1eab', '\u1ead'}, // â
        {'\u0065', '\u00e9', '\u00e8', '\u1ebb', '\u1ebd', '\u1eb9'}, // e
        {'\u00ea', '\u1ebf', '\u1ec1', '\u1ec3', '\u1ec5', '\u1ec7'}, // ê
        {'\u0069', '\u00ed', '\u00ec', '\u1ec9', '\u0129', '\u1ecb'}, // i
        {'\u006f', '\u00f3', '\u00f2', '\u1ecf', '\u00f5', '\u1ecd'}, // o
        {'\u00f4', '\u1ed1', '\u1ed3', '\u1ed5', '\u1ed7', '\u1ed9'}, // ô
        {'\u01a1', '\u1edb', '\u1edd', '\u1edf', '\u1ee1', '\u1ee3'}, // ơ
        {'\u0075', '\u00fa', '\u00f9', '\u1ee7', '\u0169', '\u1ee5'}, // u
        {'\u01b0', '\u1ee9', '\u1eeb', '\u1eed', '\u1eef', '\u1ef1'}, // ư
        {'\u0079', '\u00fd', '\u1ef3', '\u1ef7', '\u1ef9', '\u1ef5'}  // y
    };

    private static final char[][] UPPER_VOWELS = {
        {'\u0041', '\u00c1', '\u00c0', '\u1ea2', '\u00c3', '\u1ea0'}, // A
        {'\u0102', '\u1eae', '\u1eb0', '\u1eb2', '\u1eb4', '\u1eb6'}, // Ă
        {'\u00c2', '\u1ea4', '\u1ea6', '\u1ea8', '\u1eaa', '\u1eac'}, // Â
        {'\u0045', '\u00c9', '\u00c8', '\u1eba', '\u1ebc', '\u1eb8'}, // E
        {'\u00ca', '\u1ebe', '\u1ec0', '\u1ec2', '\u1ec4', '\u1ec6'}, // Ê
        {'\u0049', '\u00cd', '\u00cc', '\u1ec8', '\u0128', '\u1eca'}, // I
        {'\u004f', '\u00d3', '\u00d2', '\u1ece', '\u00d5', '\u1ecc'}, // O
        {'\u00d4', '\u1ed0', '\u1ed2', '\u1ed4', '\u1ed6', '\u1ed8'}, // Ô
        {'\u01a0', '\u1eda', '\u1edc', '\u1ede', '\u1ee0', '\u1ee2'}, // Ơ
        {'\u0055', '\u00da', '\u00d9', '\u1ee6', '\u0168', '\u1ee4'}, // U
        {'\u01af', '\u1ee8', '\u1eea', '\u1eec', '\u1eee', '\u1ef0'}, // Ư
        {'\u0059', '\u00dd', '\u1ef2', '\u1ef6', '\u1ef8', '\u1ef4'}  // Y
    };

    private static final int MAX_LEN = 64;

    // Current syllable state:
    // For vowels: vBase[i] in 0..11, cLower[i] = 0, upper[i] = isUpper
    // For consonants: vBase[i] = -1, cLower[i] = lowercase char ('b'..'z' or 'đ'), upper[i] = isUpper
    private int len;
    private final int[] vBase = new int[MAX_LEN];
    private final char[] cLower = new char[MAX_LEN];
    private final boolean[] upper = new boolean[MAX_LEN];
    private int tone; // 0=ngang, 1=sắc, 2=huyền, 3=hỏi, 4=ngã, 5=nặng
    private boolean escaped;

    // Undo snapshot for immediate double-key undo (ww, aa+a, ee+e, oo+o, dd+d, ss, ff, rr, xx, jj, zz)
    private char lastTriggerLower;
    private int snapLen;
    private final int[] snapVBase = new int[MAX_LEN];
    private final char[] snapCLower = new char[MAX_LEN];
    private final boolean[] snapUpper = new boolean[MAX_LEN];
    private int snapTone;

    private final StringBuilder rawBuf = new StringBuilder(MAX_LEN);

    public BramsTelex() {
        reset();
    }

    public void reset() {
        len = 0;
        tone = 0;
        escaped = false;
        lastTriggerLower = 0;
        snapLen = 0;
        rawBuf.setLength(0);
    }

    public boolean isComposing() {
        return len > 0;
    }

    public String getRawText() {
        return rawBuf.toString();
    }

    public String getComposedText() {
        if (len == 0) return "";
        char[] out = new char[len];
        int toneIdx = (tone > 0) ? findToneIndex() : -1;
        for (int i = 0; i < len; i++) {
            int vb = vBase[i];
            if (vb >= 0) {
                int t = (i == toneIdx) ? tone : 0;
                out[i] = upper[i] ? UPPER_VOWELS[vb][t] : LOWER_VOWELS[vb][t];
            } else {
                char c = cLower[i];
                if (c == '\u0111') {
                    out[i] = upper[i] ? '\u0110' : '\u0111';
                } else {
                    out[i] = upper[i] ? Character.toUpperCase(c) : c;
                }
            }
        }
        return new String(out);
    }

    /** Convenience helper for unit testing a whole word typed key-by-key. */
    public static String typeWord(String keys) {
        BramsTelex t = new BramsTelex();
        for (int i = 0; i < keys.length(); i++) {
            t.processChar(keys.charAt(i));
        }
        return t.getComposedText();
    }

    public boolean backspace() {
        if (len <= 0) return false;
        len--;
        lastTriggerLower = 0;
        if (rawBuf.length() > 0) {
            rawBuf.setLength(rawBuf.length() - 1);
        }
        if (len == 0) {
            reset();
            return true;
        }
        // Clear tone if no vowel remains in syllable
        boolean anyVowel = false;
        for (int i = 0; i < len; i++) {
            if (vBase[i] >= 0) {
                anyVowel = true;
                break;
            }
        }
        if (!anyVowel) {
            tone = 0;
        }
        return true;
    }

    /**
     * Feeds a single typed letter (ASCII letter or long-pressed Vietnamese vowel/đ) into the Telex buffer.
     * Returns the updated composed string.
     */
    public String processChar(char ch) {
        if (len >= MAX_LEN - 2) {
            return getComposedText() + ch;
        }
        rawBuf.append(ch);

        // Handle precomposed Vietnamese characters from Gboard long-press popup directly
        int[] pre = lookupPrecomposed(ch);
        if (pre != null) {
            lastTriggerLower = 0;
            if (pre[0] == -2) {
                appendConsonant('\u0111', pre[2] == 1);
            } else {
                appendVowel(pre[0], pre[2] == 1);
                if (pre[1] > 0) {
                    tone = pre[1];
                }
            }
            return getComposedText();
        }

        boolean isUp = Character.isUpperCase(ch);
        char lo = Character.toLowerCase(ch);

        // 1. Immediate double-key undo/escape (ww -> w, aa+a -> aa, dd+d -> dd, tass -> tas, uoww -> uow, etc.)
        if (lastTriggerLower != 0 && lastTriggerLower == lo) {
            restoreSnapshot();
            appendLiteralAscii(lo, isUp);
            escaped = true;
            lastTriggerLower = 0;
            return getComposedText();
        }

        // 2. If word is already escaped, append literal character with no Telex transforms
        if (escaped) {
            lastTriggerLower = 0;
            appendLiteralAscii(lo, isUp);
            return getComposedText();
        }

        // 3. Adjacent dd -> đ (at index 0: "d" + 'd' -> "đ")
        if (lo == 'd') {
            if (len == 1 && vBase[0] == -1 && cLower[0] == 'd') {
                saveSnapshot('d');
                cLower[0] = '\u0111';
                return getComposedText();
            }
            // Free-order trailing 'd' ONLY when onset is single 'd', syllable structure is valid Vietnamese,
            // AND syllable already carries a Vietnamese vowel modifier or tone (protects English "dad", "did", "dead")
            Syllable syl = parseSyllable();
            if (syl != null && syl.onsetEnd == 1 && cLower[0] == 'd' && syl.nucStart < syl.nucEnd && hasVietnameseMark()) {
                saveSnapshot('d');
                cLower[0] = '\u0111';
                return getComposedText();
            }
            lastTriggerLower = 0;
            appendConsonant('d', isUp);
            return getComposedText();
        }

        // 4. Parse current syllable before processing vowel modifiers / w / tones
        Syllable syl = parseSyllable();

        // 5. Vowel doubling: aa -> â (or ă+a -> â), ee -> ê, oo -> ô (or ơ+o -> ô), plus automatic ư + o -> ươ!
        if (lo == 'a' || lo == 'e' || lo == 'o') {
            if (syl != null && isValidVietnameseOnset(syl) && syl.codaLen == 0 && len > syl.nucStart) {
                int lastIdx = len - 1;
                int lastVb = vBase[lastIdx];
                if (lo == 'a' && (lastVb == V_A || lastVb == V_AW)) {
                    saveSnapshot('a');
                    vBase[lastIdx] = V_AA;
                    return getComposedText();
                }
                if (lo == 'e' && lastVb == V_E) {
                    saveSnapshot('e');
                    vBase[lastIdx] = V_EE;
                    return getComposedText();
                }
                if (lo == 'o' && (lastVb == V_O || lastVb == V_OW)) {
                    // Note: if preceded by ư ("ư" + 'o' + 'o', e.g. hươu vs xoong), check if lastIdx-1 is V_UW:
                    // "ư" + 'o' became "ươ" without setting lastTriggerLower='o', so typing another 'o' after "ươ"
                    // turns "ươ" into "uô" (e.g. "uô")!
                    saveSnapshot('o');
                    if (lastVb == V_OW && lastIdx > syl.nucStart && vBase[lastIdx - 1] == V_UW) {
                        vBase[lastIdx - 1] = V_U;
                    }
                    vBase[lastIdx] = V_OO;
                    return getComposedText();
                }
                // Automatic ư + o -> ươ (so w+o+c -> ươc, uw+o+c -> ươc, th+w+o+ng -> thương, dd+w+o+c+j -> được!)
                if (lo == 'o' && lastVb == V_UW && (lastIdx == syl.nucStart)) {
                    lastTriggerLower = 0;
                    appendVowel(V_OW, isUp);
                    return getComposedText();
                }
            }
            lastTriggerLower = 0;
            appendLiteralAscii(lo, isUp);
            return getComposedText();
        }

        // 6. Standard Telex 'w' / 'W'
        if (lo == 'w') {
            if (syl != null && isValidVietnameseOnset(syl) && isValidVietnameseCoda(syl)) {
                int ns = syl.nucStart;
                int ne = syl.nucEnd;
                int nLen = ne - ns;

                if (nLen == 0) {
                    // Word start ("w" -> "ư") or after valid Vietnamese consonant onset ("tw" -> "tư", "nhw" -> "như", "giw" -> "giư")
                    // Exclude bare "q" + "w" (Vietnamese never has "qư")
                    if (!(syl.onsetEnd == 1 && cLower[0] == 'q')) {
                        saveSnapshot('w');
                        appendVowel(V_UW, isUp);
                        return getComposedText();
                    }
                } else {
                    // Shorthand "gi" + 'w' -> "giư" (e.g. giwx -> giữ, giwxa -> giữa)
                    if (syl.onsetEnd == 1 && cLower[0] == 'g' && nLen == 1 && vBase[ns] == V_I && syl.codaLen == 0) {
                        saveSnapshot('w');
                        appendVowel(V_UW, isUp);
                        return getComposedText();
                    }
                    // Case 6a: Nucleus starts with uo / uô / ưo / uơ -> ươ (handles uow -> ươ, uocw -> ươc, thuongw -> thương, nguoiw -> ngươi, huouw -> hươu!)
                    if (nLen >= 2 && (vBase[ns] == V_U || vBase[ns] == V_UW)
                            && (vBase[ns + 1] == V_O || vBase[ns + 1] == V_OO || vBase[ns + 1] == V_OW)
                            && !(vBase[ns] == V_UW && vBase[ns + 1] == V_OW)) {
                        saveSnapshot('w');
                        vBase[ns] = V_UW;
                        vBase[ns + 1] = V_OW;
                        return getComposedText();
                    }
                    // Case 6b: Diphthong oa / oâ -> oă (hoawcj / hoacwj -> hoặc, xoawn / xoanw -> xoăn)
                    if (nLen == 2 && vBase[ns] == V_O && (vBase[ns + 1] == V_A || vBase[ns + 1] == V_AA) && isValidBreveCoda(syl)) {
                        saveSnapshot('w');
                        vBase[ns + 1] = V_AW;
                        return getComposedText();
                    }
                    // Case 6c: Diphthong ua -> ưa (muaw -> mưa, chuaw -> chưa, cuawr -> cửa; note "qu" is in onset so "quaw" hits 6e -> "quă"!)
                    if (nLen == 2 && vBase[ns] == V_U && vBase[ns + 1] == V_A && syl.codaLen == 0) {
                        saveSnapshot('w');
                        vBase[ns] = V_UW;
                        return getComposedText();
                    }
                    // Case 6d: Single o/ô or diphthong oi/ôi -> ơ / ơi (ow -> ơ, honw -> hơn, quow -> quơ, thowif -> thời)
                    if ((nLen == 1 && (vBase[ns] == V_O || vBase[ns] == V_OO))
                            || (nLen == 2 && (vBase[ns] == V_O || vBase[ns] == V_OO) && vBase[ns + 1] == V_I && syl.codaLen == 0)) {
                        saveSnapshot('w');
                        vBase[ns] = V_OW;
                        return getComposedText();
                    }
                    // Case 6e: Single a/â -> ă (aw -> ă, namw -> năm, trawng -> trăng, quaw -> quă, giaw -> giă)
                    if (nLen == 1 && (vBase[ns] == V_A || vBase[ns] == V_AA) && isValidBreveCoda(syl)) {
                        saveSnapshot('w');
                        vBase[ns] = V_AW;
                        return getComposedText();
                    }
                    // Case 6f: Single u (excluding bare "qu") or ui / uu -> ư / ưi / ưu (uw -> ư, ungw -> ưng, guiwr -> gửi, luuw -> lưu, cuuws -> cứu)
                    if (!(syl.onsetEnd == 1 && cLower[0] == 'q')
                            && ((nLen == 1 && vBase[ns] == V_U)
                                || (nLen == 2 && vBase[ns] == V_U && (vBase[ns + 1] == V_I || vBase[ns + 1] == V_U) && syl.codaLen == 0))) {
                        saveSnapshot('w');
                        vBase[ns] = V_UW;
                        return getComposedText();
                    }
                }
            }
            lastTriggerLower = 0;
            appendConsonant('w', isUp);
            return getComposedText();
        }

        // 7. Tone keys: s (1), f (2), r (3), x (4), j (5), z (0)
        int newTone = toneForKey(lo);
        if (newTone >= 0) {
            if (syl != null && isValidVietnameseOnset(syl) && isValidVietnameseCoda(syl) && hasToneableVowel(syl)) {
                if (newTone == 0) {
                    // 'z' clears an active tone; if tone is already 0, 'z' is literal 'z'
                    if (tone != 0) {
                        saveSnapshot('z');
                        tone = 0;
                        return getComposedText();
                    }
                } else if (tone == newTone) {
                    // Repeating the same tone later in the syllable (e.g. t-a-s-n-s -> "tans"): undo tone + append literal + escape!
                    tone = 0;
                    appendConsonant(lo, isUp);
                    escaped = true;
                    lastTriggerLower = 0;
                    return getComposedText();
                } else if (allowsToneForCoda(syl, newTone)) {
                    saveSnapshot(lo);
                    tone = newTone;
                    return getComposedText();
                }
            }
            lastTriggerLower = 0;
            appendConsonant(lo, isUp);
            return getComposedText();
        }

        // 8. All other vowels (i, u, y) & consonants
        lastTriggerLower = 0;
        appendLiteralAscii(lo, isUp);
        return getComposedText();
    }

    private void saveSnapshot(char triggerLo) {
        lastTriggerLower = triggerLo;
        snapLen = len;
        System.arraycopy(vBase, 0, snapVBase, 0, len);
        System.arraycopy(cLower, 0, snapCLower, 0, len);
        System.arraycopy(upper, 0, snapUpper, 0, len);
        snapTone = tone;
    }

    private void restoreSnapshot() {
        len = snapLen;
        System.arraycopy(snapVBase, 0, vBase, 0, len);
        System.arraycopy(snapCLower, 0, cLower, 0, len);
        System.arraycopy(snapUpper, 0, upper, 0, len);
        tone = snapTone;
    }

    private void appendLiteralAscii(char lo, boolean isUp) {
        int vb = asciiVowelBase(lo);
        if (vb >= 0) {
            appendVowel(vb, isUp);
        } else {
            appendConsonant(lo, isUp);
        }
    }

    private void appendVowel(int vb, boolean isUp) {
        vBase[len] = vb;
        cLower[len] = 0;
        upper[len] = isUp;
        len++;
    }

    private void appendConsonant(char lo, boolean isUp) {
        vBase[len] = -1;
        cLower[len] = lo;
        upper[len] = isUp;
        len++;
    }

    private boolean hasVietnameseMark() {
        if (tone != 0) return true;
        for (int i = 0; i < len; i++) {
            if (vBase[i] == -1 && cLower[i] == '\u0111') return true;
            int vb = vBase[i];
            if (vb == V_AW || vb == V_AA || vb == V_EE || vb == V_OO || vb == V_OW || vb == V_UW) return true;
        }
        return false;
    }

    private static int asciiVowelBase(char lo) {
        switch (lo) {
            case 'a': return V_A;
            case 'e': return V_E;
            case 'i': return V_I;
            case 'o': return V_O;
            case 'u': return V_U;
            case 'y': return V_Y;
            default: return -1;
        }
    }

    private static int toneForKey(char lo) {
        switch (lo) {
            case 's': return 1;
            case 'f': return 2;
            case 'r': return 3;
            case 'x': return 4;
            case 'j': return 5;
            case 'z': return 0;
            default: return -1;
        }
    }

    private static int[] lookupPrecomposed(char ch) {
        if (ch == '\u0111') return new int[]{-2, 0, 0};
        if (ch == '\u0110') return new int[]{-2, 0, 1};
        if (ch < 128) return null;
        for (int vb = 0; vb < 12; vb++) {
            for (int t = 0; t < 6; t++) {
                if (LOWER_VOWELS[vb][t] == ch) return new int[]{vb, t, 0};
                if (UPPER_VOWELS[vb][t] == ch) return new int[]{vb, t, 1};
            }
        }
        return null;
    }

    private static final class Syllable {
        final int onsetEnd; // [0 .. onsetEnd)
        final int nucStart; // [nucStart .. nucEnd) == [onsetEnd .. nucEnd)
        final int nucEnd;
        final int codaLen;  // len - nucEnd

        Syllable(int onsetEnd, int nucEnd, int totalLen) {
            this.onsetEnd = onsetEnd;
            this.nucStart = onsetEnd;
            this.nucEnd = nucEnd;
            this.codaLen = totalLen - nucEnd;
        }
    }

    /**
     * Parses current buffer into Onset + Contiguous Vowel Nucleus + Coda.
     * Returns null if buffer has multiple separated vowel clusters (multi-syllable English word like "video", "hello").
     */
    private Syllable parseSyllable() {
        int i = 0;
        while (i < len && vBase[i] == -1) {
            i++;
        }
        int onsetEnd = i;

        // Handle "qu" onset when 'q' + 'u' is followed by another vowel (qua, quê, quơ, quốc, quyết)
        if (onsetEnd == 1 && cLower[0] == 'q' && i < len && vBase[i] == V_U && i + 1 < len && vBase[i + 1] >= 0) {
            onsetEnd = 2;
            i = 2;
        }
        // Handle "gi" onset when 'g' + 'i' is followed by another vowel (gia, già, giờ, giữa, giếng)
        else if (onsetEnd == 1 && cLower[0] == 'g' && i < len && vBase[i] == V_I && i + 1 < len && vBase[i + 1] >= 0) {
            onsetEnd = 2;
            i = 2;
        }

        while (i < len && vBase[i] >= 0) {
            i++;
        }
        int nucEnd = i;
        if (nucEnd - onsetEnd > 3) {
            return null; // Vietnamese nuclei have at most 3 vowels
        }

        while (i < len && vBase[i] == -1) {
            i++;
        }
        if (i < len) {
            return null; // Second vowel cluster after consonant -> multi-syllable foreign word!
        }
        return new Syllable(onsetEnd, nucEnd, len);
    }

    private boolean isValidVietnameseOnset(Syllable s) {
        int n = s.onsetEnd;
        if (n == 0) return true;
        if (n == 1) {
            char c0 = cLower[0];
            return c0 == 'b' || c0 == 'c' || c0 == 'd' || c0 == '\u0111' || c0 == 'g' || c0 == 'h'
                || c0 == 'k' || c0 == 'l' || c0 == 'm' || c0 == 'n' || c0 == 'p' || c0 == 'q'
                || c0 == 'r' || c0 == 's' || c0 == 't' || c0 == 'v' || c0 == 'x';
        }
        if (n == 2) {
            if (vBase[1] >= 0) {
                // "qu" or "gi" parsed into onset
                return (cLower[0] == 'q' && vBase[1] == V_U) || (cLower[0] == 'g' && vBase[1] == V_I);
            }
            char c0 = cLower[0], c1 = cLower[1];
            return (c0 == 'c' && c1 == 'h')
                || (c0 == 'g' && c1 == 'h')
                || (c0 == 'k' && c1 == 'h')
                || (c0 == 'n' && c1 == 'g')
                || (c0 == 'n' && c1 == 'h')
                || (c0 == 'p' && c1 == 'h')
                || (c0 == 't' && c1 == 'h')
                || (c0 == 't' && c1 == 'r');
        }
        if (n == 3) {
            return cLower[0] == 'n' && cLower[1] == 'g' && cLower[2] == 'h';
        }
        return false;
    }

    private boolean isValidVietnameseCoda(Syllable s) {
        int cl = s.codaLen;
        if (cl == 0) return true;
        int cs = s.nucEnd;
        if (cl == 1) {
            char c0 = cLower[cs];
            return c0 == 'c' || c0 == 'm' || c0 == 'n' || c0 == 'p' || c0 == 't';
        }
        if (cl == 2) {
            char c0 = cLower[cs], c1 = cLower[cs + 1];
            return (c0 == 'c' && c1 == 'h')
                || (c0 == 'n' && c1 == 'g')
                || (c0 == 'n' && c1 == 'h');
        }
        return false;
    }

    private boolean isValidBreveCoda(Syllable s) {
        int cl = s.codaLen;
        if (cl == 0) return true;
        int cs = s.nucEnd;
        if (cl == 1) {
            char c0 = cLower[cs];
            return c0 == 'c' || c0 == 'm' || c0 == 'n' || c0 == 'p' || c0 == 't';
        }
        if (cl == 2) {
            return cLower[cs] == 'n' && cLower[cs + 1] == 'g';
        }
        return false;
    }

    private boolean isStopCoda(Syllable s) {
        if (s.codaLen == 1) {
            char c0 = cLower[s.nucEnd];
            return c0 == 'c' || c0 == 'p' || c0 == 't';
        }
        if (s.codaLen == 2) {
            return cLower[s.nucEnd] == 'c' && cLower[s.nucEnd + 1] == 'h';
        }
        return false;
    }

    private boolean allowsToneForCoda(Syllable s, int newTone) {
        if (isStopCoda(s)) {
            // Stop codas (p, t, c, ch) in Vietnamese only allow sắc (1) or nặng (5)
            return newTone == 1 || newTone == 5;
        }
        return true;
    }

    private boolean hasToneableVowel(Syllable s) {
        if (s.onsetEnd == 1 && cLower[0] == 'q' && s.nucEnd - s.nucStart == 1 && vBase[1] == V_U) {
            return false;
        }
        return s.nucEnd > s.nucStart;
    }

    private int findToneIndex() {
        Syllable s = parseSyllable();
        if (s == null || s.nucEnd <= s.nucStart) {
            // Fallback: last modified vowel, else first vowel
            for (int i = len - 1; i >= 0; i--) {
                int vb = vBase[i];
                if (vb == V_AW || vb == V_AA || vb == V_EE || vb == V_OO || vb == V_OW || vb == V_UW) return i;
            }
            for (int i = 0; i < len; i++) {
                if (vBase[i] >= 0) return i;
            }
            return -1;
        }

        int ns = s.nucStart;
        int ne = s.nucEnd;
        int nLen = ne - ns;

        if (nLen == 1) {
            return ns;
        }

        // 1. Compound "ươ" (e.g. ước, người, hươu, thương): tone ALWAYS sits on 'ơ'
        for (int i = ns; i + 1 < ne; i++) {
            if (vBase[i] == V_UW && vBase[i + 1] == V_OW) {
                return i + 1;
            }
        }

        // 2. Any modified vowel (ă, â, ê, ô, ơ, ư): tone sits on that modified vowel
        for (int i = ns; i < ne; i++) {
            int vb = vBase[i];
            if (vb == V_AW || vb == V_AA || vb == V_EE || vb == V_OO || vb == V_OW || vb == V_UW) {
                return i;
            }
        }

        // 3. Three unmodified vowels (oai, oay, uya, uyu, oeo): middle vowel
        if (nLen == 3) {
            return ns + 1;
        }

        // 4. Two unmodified vowels (nLen == 2):
        //    - If closed syllable (has coda, e.g. toán, hoàn, hoàng): 2nd vowel (ns + 1)
        //    - If open syllable oa, oe, uy (hoà, khoẻ, tuỳ, thuỷ — matching Gboard's own Vietnamese strings): 2nd vowel (ns + 1)
        //    - All other open diphthongs (mái, sáo, sáu, máy, mèo, mía, múa, túi): 1st vowel (ns)
        if (s.codaLen > 0) {
            return ns + 1;
        }
        int v0 = vBase[ns], v1 = vBase[ns + 1];
        if ((v0 == V_O && (v1 == V_A || v1 == V_E)) || (v0 == V_U && v1 == V_Y)) {
            return ns + 1;
        }
        return ns;
    }
}
