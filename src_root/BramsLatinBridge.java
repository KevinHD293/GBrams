import android.inputmethodservice.InputMethodService;
import android.view.KeyEvent;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import com.bramsgboard.mod.BramsHook;
import com.bramsgboard.mod.BramsSound;
import com.bramsgboard.mod.BramsTelex;
import com.bramsgboard.mod.BramsThemes;
import com.bramsgboard.mod.GBramsEnginePrefs;
import com.google.android.apps.inputmethod.libs.latin5.LatinIme;
import com.google.android.libraries.inputmethod.metadata.ImeDef;
import com.google.android.libraries.inputmethod.metadata.KeyboardGroupDef;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;

/**
 * Default-package static bridge connecting Gboard's LatinIme (in classes.dex) to
 * com.bramsgboard.mod.BramsTelex with 100% static type safety and zero reflection.
 */
public final class BramsLatinBridge {
    private static final BramsTelex TELEX = new BramsTelex();
    private static final Object CAND_MARKER = new Object();
    private static volatile WeakReference<LatinIme> sActiveImeRef;
    private static volatile boolean sCandidateTrailingSpacePending;
    private static final Runnable COMPOSING_FINISHER = new Runnable() {
        @Override
        public void run() {
            finishComposingAndHideCandidates();
        }
    };
    private static final Runnable CURSOR_COMPOSING_COMMITTER = new Runnable() {
        @Override
        public void run() {
            commitComposingKeepSuggestions();
        }
    };

    private BramsLatinBridge() {}

    public static boolean isWordSuggestionsHidden(LatinIme ime) {
        try {
            return ime != null && GBramsEnginePrefs.isHideWordSuggestions(ime.C);
        } catch (Throwable ignore) {
            return false;
        }
    }

    public static boolean isTelexActive(LatinIme ime) {
        if (ime == null || ime.f) return false;
        ImeDef def = ime.F;
        if (def == null) return false;
        KeyboardGroupDef kg = def.h;
        if (kg == null || !"telex".equals(kg.c)) return false;

        EditorInfo ei = ime.H;
        if (ei != null && !BramsTelex.shouldActivateForEditor(ei.inputType, ei.privateImeOptions)) {
            return false;
        }
        return true;
    }

    public static void onActivate(LatinIme ime) {
        onActivate(ime, ime != null ? ime.H : null);
    }

    public static void onActivate(LatinIme ime, EditorInfo ei) {
        TELEX.reset();
        sCandidateTrailingSpacePending = false;
        try {
            sActiveImeRef = ime != null ? new WeakReference<LatinIme>(ime) : null;
            BramsHook.setComposingFinisher(COMPOSING_FINISHER);
            BramsHook.setComposingCommitOnlyFinisher(CURSOR_COMPOSING_COMMITTER);
            if (ime != null && ime.E != null && isWordSuggestionsHidden(ime)) {
                ime.E.a(Collections.emptyList(), null, false);
                ime.E.w(false);
            }
            EditorInfo effEi = ei != null ? ei : (ime != null ? ime.H : null);
            BramsThemes.setPasswordField(BramsThemes.isPasswordEditorInfo(effEi));
            BramsThemes.onKeyboardActivated();
            BramsSound.onKeyboardActivate(ime != null ? ime.C : null);
        } catch (Throwable ignore) {}
    }

    public static void onDeactivate(LatinIme ime) {
        TELEX.reset();
        sCandidateTrailingSpacePending = false;
        try {
            LatinIme cur = sActiveImeRef != null ? sActiveImeRef.get() : null;
            if (cur == null || cur == ime) {
                sActiveImeRef = null;
            }
            BramsThemes.setPasswordField(false);
            BramsThemes.onKeyboardDeactivated();
            BramsSound.onKeyboardDeactivate();
        } catch (Throwable ignore) {}
    }

    public static void finishComposingAndHideCandidates() {
        LatinIme ime = sActiveImeRef != null ? sActiveImeRef.get() : null;
        if (ime == null) return;
        try {
            if (TELEX.isComposing()) {
                commitActiveComposing(ime);
            }
            ime.b(null);
            if (ime.E != null) {
                ime.E.j();
                ime.E.w(false);
            }
        } catch (Throwable ignore) {}
    }

    /**
     * Commits only an active Telex inline composition at the start of a spacebar cursor gesture
     * WITHOUT wiping Gboard's active suggestion strip (unless "Ẩn gợi ý từ" is enabled).
     */
    public static void commitComposingKeepSuggestions() {
        LatinIme ime = sActiveImeRef != null ? sActiveImeRef.get() : null;
        if (ime == null) return;
        try {
            boolean hide = isWordSuggestionsHidden(ime);
            if (TELEX.isComposing()) {
                TELEX.reset();
                if (ime.E != null) {
                    ime.E.b();
                    ime.E.j();
                    if (hide) {
                        ime.E.w(false);
                    }
                    ime.E.i();
                }
            } else if (hide && ime.E != null) {
                ime.E.a(Collections.emptyList(), null, false);
                ime.E.w(false);
            }
        } catch (Throwable ignore) {}
    }

    public static void onFinishComposing(LatinIme ime) {
        if (TELEX.isComposing()) {
            TELEX.reset();
            if (ime != null && ime.E != null) {
                try {
                    ime.E.j();
                    ime.E.w(false);
                } catch (Throwable ignore) {}
            }
        }
    }

    public static void onSelectionChanged(LatinIme ime, pdl reason) {
        if (!TELEX.isComposing()) return;
        if (reason != null && (reason.i == pdk.b || reason.i == pdk.c)) {
            return;
        }
        TELEX.reset();
        if (ime != null && ime.E != null) {
            try {
                ime.E.w(false);
            } catch (Throwable ignore) {}
        }
    }

    public static boolean onRequestCandidates(LatinIme ime, int count) {
        try {
            if (ime != null && ime.E != null && isWordSuggestionsHidden(ime)) {
                ime.E.a(Collections.emptyList(), null, false);
                ime.E.w(false);
                return true;
            }
            if (ime == null || ime.E == null || !isTelexActive(ime) || !TELEX.isComposing()) {
                return false;
            }
            String composed = TELEX.getComposedText();
            String raw = TELEX.getRawText();
            ArrayList<owu> list = new ArrayList<owu>(2);

            owr r1 = new owr();
            r1.a = composed;
            r1.e = owt.a;
            r1.g = true;
            r1.n = CAND_MARKER;
            owu c1 = r1.a();
            list.add(c1);

            if (raw != null && raw.length() > 0 && !raw.equals(composed)) {
                owr r2 = new owr();
                r2.a = raw;
                r2.e = owt.a;
                r2.n = CAND_MARKER;
                list.add(r2.a());
            }
            ime.E.a(list, c1, false);
            return true;
        } catch (Throwable ignore) {
            return false;
        }
    }

    public static boolean onSelectCandidate(LatinIme ime, owu cand, boolean commit) {
        try {
            if (cand == null || cand.n != CAND_MARKER) {
                return false;
            }
            if (!commit || ime == null || ime.E == null) {
                return true;
            }
            CharSequence chosen = cand.a != null ? cand.a : "";
            TELEX.reset();
            ime.E.b();
            ime.E.t(chosen, 1);
            ime.E.j();
            if (shouldAppendTrailingSpace(ime.H)) {
                ime.E.d(" ", 1);
                sCandidateTrailingSpacePending = true;
            } else {
                sCandidateTrailingSpacePending = false;
            }
            ime.E.w(false);
            ime.C(true, gae.a, 4);
            if (ime.y != null) {
                ime.y.h();
            }
            ime.E.i();
            return true;
        } catch (Throwable ignore) {
            return false;
        }
    }

    private static boolean shouldAppendTrailingSpace(EditorInfo ei) {
        if (ei == null) return true;
        int it = ei.inputType;
        if ((it & InputType_CLASS_MASK) != InputType_CLASS_TEXT) return false;
        int var = it & InputType_VARIATION_MASK;
        return var != 0x10 /* URI */ && var != 0x20 /* EMAIL */ && var != 0xd0 /* WEB_EMAIL */;
    }

    private static final int InputType_CLASS_MASK = 0x0000000f;
    private static final int InputType_CLASS_TEXT = 0x00000001;
    private static final int InputType_VARIATION_MASK = 0x00000ff0;

    /**
     * Runs at the entry of LatinIme.p(ohe) BEFORE Gboard's scrub-delete, scrub-move, paste,
     * voice, undo, emoji, and asyncPreemptiveDecode (-20003) handlers execute:
     * - Skips wasted native Delight5 asyncPreemptiveDecode (-20003) while Telex is active & composing.
     * - Commits active Telex composition cleanly before scrub-delete, scrub-move, undo, paste, or emoji!
     */
    public static boolean onPreEvent(LatinIme ime, ohe ev) {
        try {
            if (ime == null || ev == null || ev.b == null || ev.b.length == 0 || ime.E == null) {
                return false;
            }
            qbc kd = ev.b[0];
            if (kd == null) return false;
            int code = kd.c;

            // Skip wasted native JNI asyncPreemptiveDecode (-0x4e23 == -20003) when Telex owns composition
            if (code == -20003) {
                return isTelexActive(ime) && TELEX.isComposing();
            }

            if (!TELEX.isComposing()) {
                return false;
            }
            if (!isTelexActive(ime)) {
                TELEX.reset();
                return false;
            }

            // Scrub-delete (-10050..-10054), scrub-move (-10061..-10063), undo/delete-word/inline/replace (-10133..-10141),
            // emoji/rich commit (-101116), voice/dictation (-10042, -700005), or multi-character paste/toolbar string:
            if ((code <= -10050 && code >= -10054)
                    || (code <= -10061 && code >= -10063)
                    || (code <= -10133 && code >= -10141)
                    || code == -101116
                    || code == -10042
                    || code == -700005
                    || (kd.e instanceof String && ((String) kd.e).length() > 1)) {
                commitActiveComposing(ime);
            }
        } catch (Throwable ignore) {}
        return false;
    }

    public static boolean onKeyEvent(LatinIme ime, ohe ev) {
        try {
            if (ime == null || ev == null || ev.b == null || ev.b.length == 0 || ime.E == null) {
                return false;
            }
            if (sCandidateTrailingSpacePending) {
                sCandidateTrailingSpacePending = false;
                if (isCommaKeyEvent(ev)) {
                    stripTrailingCandidateSpaceBeforeComma(ime);
                }
            }
            if (!isTelexActive(ime)) {
                if (TELEX.isComposing()) {
                    TELEX.reset();
                }
                return false;
            }

            qbc kd = ev.b[0];
            if (kd == null) return false;
            int code = kd.c;

            // Ignore hardware keyboard ACTION_UP; commit active composing before Ctrl/Alt/Meta shortcuts
            if (ev.u != null) {
                if (ev.u.getAction() == KeyEvent.ACTION_UP) {
                    return false;
                }
                if (ev.u.isCtrlPressed() || ev.u.isAltPressed() || ev.u.isMetaPressed()) {
                    commitActiveComposing(ime);
                    return false;
                }
            }

            // Glide typing gesture: commit active Telex word first, then hand off to native Delight5 decoder
            if ((ev.t != null && ev.t.length > 0) || code == -10028 || code == -10029) {
                BramsThemes.wakeLiveCanvas();
                commitActiveComposing(ime);
                return false;
            }

            // Backspace (KEYCODE_DEL = 67)
            if (code == KeyEvent.KEYCODE_DEL) {
                BramsThemes.wakeLiveCanvas();
                if (!TELEX.isComposing()) {
                    return false;
                }
                TELEX.backspace();
                String after = TELEX.getComposedText();
                ime.E.b();
                ime.E.t(after, 1);
                if (after.length() == 0) {
                    ime.E.w(false);
                    ime.C(true, gae.a, 4);
                    if (ime.y != null) {
                        ime.y.h();
                    }
                } else {
                    ime.E.w(!isWordSuggestionsHidden(ime));
                }
                ime.E.i();
                return true;
            }

            // Character / text / keycode events
            if (code >= 0 || code == -10043 || code == -10027 || code == -10009 || code == -10012 || code == -10013) {
                BramsThemes.wakeLiveCanvas();
                char ch = 0;
                if (kd.e instanceof String) {
                    String s = (String) kd.e;
                    if (s.length() == 1) {
                        ch = s.charAt(0);
                    }
                } else if (kd.e == null && code >= KeyEvent.KEYCODE_A && code <= KeyEvent.KEYCODE_Z && ev.u != null) {
                    int uni = ev.u.getUnicodeChar();
                    if (uni > 0 && uni < 0x10000) {
                        ch = (char) uni;
                    }
                }

                if (isTelexLetter(ch)) {
                    String composed = TELEX.processChar(ch);
                    ime.E.b();
                    ime.E.t(composed, 1);
                    if (ime.y != null && ime.y.x() == 2) {
                        // Pass false so auto-cap unshifts cleanly even on the 1st Telex letter when gbc.b == false!
                        ime.y.y(1, false);
                        ime.y.h();
                    }
                    ime.E.w(!isWordSuggestionsHidden(ime));
                    ime.E.i();
                    return true;
                }

                // Any non-letter text/punctuation/space/enter/digit/navigation key commits active Telex word first
                if ((kd.e instanceof CharSequence) || isCommitBoundaryKeycode(code)) {
                    commitActiveComposing(ime);
                }
                return false;
            }

            // Any negative keycode carrying text payload (emoji, symbols, snippets) or IME action commits active Telex word
            if ((kd.e instanceof CharSequence)
                    || (code <= -10050 && code >= -10054)
                    || code == -10018
                    || code == -10024
                    || code == -700005) {
                commitActiveComposing(ime);
            }
            return false;
        } catch (Throwable ignore) {
            return false;
        }
    }

    private static boolean isCommitBoundaryKeycode(int code) {
        return code == KeyEvent.KEYCODE_SPACE
                || code == KeyEvent.KEYCODE_ENTER
                || code == KeyEvent.KEYCODE_NUMPAD_ENTER
                || code == KeyEvent.KEYCODE_TAB
                || (code >= KeyEvent.KEYCODE_0 && code <= KeyEvent.KEYCODE_POUND)
                || (code >= KeyEvent.KEYCODE_DPAD_UP && code <= KeyEvent.KEYCODE_DPAD_RIGHT)
                || (code >= KeyEvent.KEYCODE_COMMA && code <= KeyEvent.KEYCODE_SLASH)
                || code == KeyEvent.KEYCODE_MINUS
                || code == KeyEvent.KEYCODE_EQUALS
                || code == KeyEvent.KEYCODE_LEFT_BRACKET
                || code == KeyEvent.KEYCODE_RIGHT_BRACKET
                || code == KeyEvent.KEYCODE_BACKSLASH
                || code == KeyEvent.KEYCODE_SEMICOLON
                || code == KeyEvent.KEYCODE_APOSTROPHE
                || code == KeyEvent.KEYCODE_GRAVE;
    }

    private static void commitActiveComposing(LatinIme ime) {
        if (!TELEX.isComposing()) return;
        TELEX.reset();
        ime.E.b();
        ime.E.j();
        ime.E.w(false);
        ime.C(true, gae.a, 4);
        if (ime.y != null) {
            ime.y.h();
        }
        ime.E.i();
    }

    private static boolean isTelexLetter(char ch) {
        if ((ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z')) {
            return true;
        }
        if (ch == '\u0111' || ch == '\u0110') {
            return true;
        }
        return ch >= '\u00c0' && ch <= '\u1ef9';
    }

    private static boolean isCommaKeyEvent(ohe ev) {
        if (ev == null || ev.b == null || ev.b.length != 1) return false;
        if (ev.t != null && ev.t.length > 0) return false;
        if (ev.u != null) {
            if (ev.u.getAction() == KeyEvent.ACTION_UP) return false;
            if (ev.u.isCtrlPressed() || ev.u.isAltPressed() || ev.u.isMetaPressed()) return false;
        }
        qbc kd = ev.b[0];
        if (kd == null) return false;
        if (kd.e instanceof CharSequence) {
            String s = kd.e.toString();
            return ",".equals(s) || "\u060C".equals(s);
        }
        if (kd.e == null && kd.c == KeyEvent.KEYCODE_COMMA) {
            if (ev.u != null) {
                int uni = ev.u.getUnicodeChar();
                return uni == ',' || (uni == 0 && !ev.u.isShiftPressed());
            }
            return true;
        }
        return false;
    }

    private static void stripTrailingCandidateSpaceBeforeComma(LatinIme ime) {
        try {
            pdx gc = ime.E.gc(4, 1, 0);
            if (gc == null || gc.b == null || gc.c != gc.d || gc.c < 2 || gc.c > gc.b.length()) {
                return;
            }
            if (gc.b.charAt(gc.c - 1) != ' ' || !Character.isLetter(gc.b.charAt(gc.c - 2))) {
                return;
            }
            InputMethodService ims = BramsHook.resolveIms(ime.C);
            InputConnection ic = GBramsEnginePrefs.getActiveInputConnection(ims);
            if (ic != null) {
                ic.deleteSurroundingText(1, 0);
            }
        } catch (Throwable ignore) {}
    }

    /** Called right after LatinIme.K(ohe) commits a key via Delight5/Gboard. */
    public static void onPostKeyCommitted(LatinIme ime, ohe ev) {
        try {
            if (ime == null || ime.E == null || !isCommaKeyEvent(ev)) {
                return;
            }
            if (!GBramsEnginePrefs.isAutoSpaceAfterComma(ime.C)) {
                return;
            }
            EditorInfo ei = ime.H;
            if (ei != null && !BramsTelex.shouldAllowCommaAutoSpaceForEditor(ei.inputType, ei.privateImeOptions)) {
                return;
            }
            pdx gc = ime.E.gc(64, 2, 0);
            if (gc != null && BramsTelex.shouldInsertSpaceAfterCommittedComma(gc.b, gc.c, gc.d)) {
                ime.E.b();
                ime.E.d(" ", 1);
                if (ime.y != null) {
                    ime.y.h();
                }
                ime.E.i();
            }
        } catch (Throwable ignore) {}
    }

    /** Fallback when Delight5 is inactive (e.g. Live Translate 'noDecoding') and K(ohe) would return false. */
    public static boolean onUnhandledKeyFallback(LatinIme ime, ohe ev) {
        try {
            if (ime == null || ime.E == null || !isCommaKeyEvent(ev)) {
                return false;
            }
            if (!GBramsEnginePrefs.isAutoSpaceAfterComma(ime.C)) {
                return false;
            }
            EditorInfo ei = ime.H;
            if (ei != null && !BramsTelex.shouldAllowCommaAutoSpaceForEditor(ei.inputType, ei.privateImeOptions)) {
                return false;
            }
            pdx gc = ime.E.gc(64, 2, 0);
            if (gc != null && BramsTelex.shouldInsertSpaceBeforeCommaCommit(gc.b, gc.c, gc.d)) {
                Object raw = ev.b[0].e;
                String comma = (raw instanceof CharSequence && "\u060C".equals(raw.toString())) ? "\u060C " : ", ";
                ime.E.b();
                ime.E.j();
                ime.E.d(comma, 1);
                if (ime.y != null) {
                    ime.y.h();
                }
                ime.E.i();
                return true;
            }
        } catch (Throwable ignore) {}
        return false;
    }
}
