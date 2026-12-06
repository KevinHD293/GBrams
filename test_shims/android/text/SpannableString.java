package android.text;

import java.lang.reflect.Array;
import java.util.ArrayList;

public class SpannableString implements CharSequence, GetChars, Spannable {
    private static final class SpanRec {
        final Object span;
        final int start;
        final int end;
        final int flags;
        SpanRec(Object span, int start, int end, int flags) {
            this.span = span;
            this.start = start;
            this.end = end;
            this.flags = flags;
        }
    }

    private final String text;
    private final ArrayList<SpanRec> spans = new ArrayList<SpanRec>();

    public SpannableString(CharSequence source) {
        this.text = source != null ? source.toString() : "";
        if (source instanceof Spanned) {
            Spanned sp = (Spanned) source;
            Object[] all = sp.getSpans(0, this.text.length(), Object.class);
            if (all != null) {
                for (int i = 0; i < all.length; i++) {
                    Object s = all[i];
                    spans.add(new SpanRec(s, sp.getSpanStart(s), sp.getSpanEnd(s), sp.getSpanFlags(s)));
                }
            }
        }
    }

    public static SpannableString valueOf(CharSequence source) {
        return source instanceof SpannableString ? (SpannableString) source : new SpannableString(source);
    }

    @Override
    public void setSpan(Object what, int start, int end, int flags) {
        removeSpan(what);
        spans.add(new SpanRec(what, start, end, flags));
    }

    @Override
    public void removeSpan(Object what) {
        for (int i = spans.size() - 1; i >= 0; i--) {
            if (spans.get(i).span == what) {
                spans.remove(i);
            }
        }
    }

    @Override
    @SuppressWarnings("unchecked")
    public <T> T[] getSpans(int queryStart, int queryEnd, Class<T> kind) {
        Class<?> eff = kind != null ? kind : Object.class;
        ArrayList<T> matched = new ArrayList<T>();
        for (int i = 0; i < spans.size(); i++) {
            SpanRec r = spans.get(i);
            if (r.span != null && eff.isInstance(r.span) && r.end >= queryStart && r.start <= queryEnd) {
                matched.add((T) r.span);
            }
        }
        T[] arr = (T[]) Array.newInstance(eff, matched.size());
        return matched.toArray(arr);
    }

    @Override
    public int getSpanStart(Object tag) {
        for (int i = 0; i < spans.size(); i++) {
            if (spans.get(i).span == tag) return spans.get(i).start;
        }
        return -1;
    }

    @Override
    public int getSpanEnd(Object tag) {
        for (int i = 0; i < spans.size(); i++) {
            if (spans.get(i).span == tag) return spans.get(i).end;
        }
        return -1;
    }

    @Override
    public int getSpanFlags(Object tag) {
        for (int i = 0; i < spans.size(); i++) {
            if (spans.get(i).span == tag) return spans.get(i).flags;
        }
        return 0;
    }

    @Override
    public int nextSpanTransition(int start, int limit, Class type) {
        return limit;
    }

    @Override
    public final int length() {
        return text.length();
    }

    @Override
    public final char charAt(int index) {
        return text.charAt(index);
    }

    @Override
    public final CharSequence subSequence(int start, int end) {
        return text.subSequence(start, end);
    }

    @Override
    public final void getChars(int start, int end, char[] dest, int destoff) {
        text.getChars(start, end, dest, destoff);
    }

    @Override
    public final String toString() {
        return text;
    }
}
