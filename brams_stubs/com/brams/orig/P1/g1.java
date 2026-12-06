package com.brams.orig.P1;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
public final class g1 {
    public static final g1 a = new g1();
    public static b1 B(boolean digits, boolean split) {
        ArrayList<Object> rows = new ArrayList<Object>(digits ? 4 : 3);
        for (int i = 0; i < (digits ? 4 : 3); i++) rows.add(Collections.emptyList());
        return new b1(rows, split, 1.0f);
    }
    public static b1 s(boolean digits, h0 field, String layout, List langs, List extraBottomKeys) {
        ArrayList<Object> rows = new ArrayList<Object>(digits ? 5 : 4);
        if (digits) rows.add("1234567890");
        rows.add("qwertyuiop");
        rows.add("asdfghjkl");
        rows.add("zxcvbnm");
        rows.add(extraBottomKeys != null ? new ArrayList<Object>(extraBottomKeys) : Collections.emptyList());
        return new b1(rows, false, 1.0f);
    }
    public static b1 F(b1 base, boolean showComma, boolean showPeriod) {
        return base;
    }
    public static y0 j(x0 kind, String label) {
        return new y0(kind, label != null ? label : "", 1.0f, Collections.emptyList(), "", false, null, null, 0);
    }
}
