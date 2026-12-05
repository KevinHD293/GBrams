import android.text.InputType;
import android.view.KeyEvent;
import android.view.inputmethod.EditorInfo;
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
        if (ei != null) {
            int it = ei.inputType;
            int cls = it & InputType.TYPE_MASK_CLASS;
            if (cls == InputType.TYPE_CLASS_NUMBER
                    || cls == InputType.TYPE_CLASS_PHONE
                    || cls == InputType.TYPE_CLASS_DATETIME) {
                return false;
            }
            if (cls == InputType.TYPE_CLASS_TEXT) {
                int var = it & InputType.TYPE_MASK_VARIATION;
                if (var == InputType.TYPE_TEXT_VARIATION_PASSWORD
                        || var == InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD
                        || var == InputType.TYPE_TEXT_VARIATION_WEB_PASSWORD) {
                    return false;
                }
            }
        }
        return true;
    }

    public static void onActivate(LatinIme ime) {
        onActivate(ime, ime != null ? ime.H : null);
    }

    public static void onActivate(LatinIme ime, EditorInfo ei) {
        TELEX.reset();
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
            ime.E.d(" ", 1);
            ime.E.w(false);
            ime.C(true, gae.a, 4);
            ime.E.i();
            return true;
        } catch (Throwable ignore) {
            return false;
        }
    }

    public static boolean onKeyEvent(LatinIme ime, ohe ev) {
        try {
            if (ime == null || ev == null || ev.b == null || ev.b.length == 0 || ime.E == null) {
                return false;
            }
            BramsThemes.wakeLiveCanvas();
            if (!isTelexActive(ime)) {
                if (TELEX.isComposing()) {
                    TELEX.reset();
                }
                return false;
            }

            qbc kd = ev.b[0];
            if (kd == null) return false;
            int code = kd.c;

            // Glide typing gesture: commit active Telex word first, then hand off to native Delight5 decoder
            if ((ev.t != null && ev.t.length > 0) || code == -10028 || code == -10029) {
                commitActiveComposing(ime);
                return false;
            }

            // Backspace (KEYCODE_DEL = 67)
            if (code == KeyEvent.KEYCODE_DEL) {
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
                } else {
                    ime.E.w(!isWordSuggestionsHidden(ime));
                }
                ime.E.i();
                return true;
            }

            // Character / text / keycode events (ALPHABET=-10043, SHORT_TEXT=-10027, COMMIT_TEXT=-10009, or positive Android KeyEvent)
            if (code >= 0 || code == -10043 || code == -10027 || code == -10009 || code == -10012 || code == -10013) {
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
                        ime.y.y(1, true);
                        ime.y.h();
                    }
                    ime.E.w(!isWordSuggestionsHidden(ime));
                    ime.E.i();
                    return true;
                }

                // Non-letter text/punctuation/space/enter/digit commits active Telex word before native handling
                if ((kd.e instanceof CharSequence)
                        || code == KeyEvent.KEYCODE_SPACE
                        || code == KeyEvent.KEYCODE_ENTER
                        || code == KeyEvent.KEYCODE_NUMPAD_ENTER
                        || (code >= KeyEvent.KEYCODE_0 && code <= KeyEvent.KEYCODE_POUND)) {
                    commitActiveComposing(ime);
                }
                return false;
            }

            // Scrub-delete / scrub-move / IME action / voice-commit: finish active Telex word first
            if ((code <= -10050 && code >= -10054) || code == -10018 || code == -10024 || code == -700005) {
                commitActiveComposing(ime);
            }
            // All other internal negative state notifications (-10044 UPDATE_KEYBOARD_LAYOUT, -10032/-10033 SHIFT, -10055 DELETE_FINISH, etc.)
            // leave active Telex composition untouched!
            return false;
        } catch (Throwable ignore) {
            return false;
        }
    }

    private static void commitActiveComposing(LatinIme ime) {
        if (!TELEX.isComposing()) return;
        TELEX.reset();
        ime.E.b();
        ime.E.j();
        ime.E.w(false);
        ime.C(true, gae.a, 4);
        ime.E.i();
    }

    private static boolean isTelexLetter(char ch) {
        if ((ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z')) {
            return true;
        }
        if (ch == '\u0111' || ch == '\u0110') {
            return true;
        }
        if (ch >= 0x00C0 && ch <= 0x1EF9) {
            return Character.isLetter(ch);
        }
        return false;
    }
}
