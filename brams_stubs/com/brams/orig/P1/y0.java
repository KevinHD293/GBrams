package com.brams.orig.P1;
import java.util.List;
public final class y0 {
    public final x0 a;
    public final String b;
    public final float c;
    public final List d;
    public final String e;
    public final String f;
    public final String g;
    public final boolean h;
    public final boolean i;
    public final z0 j;
    public final boolean k;
    public final boolean m;
    public y0(x0 action, String text, float width, List popup, String hint, boolean accent, String f, String g, int mask) {
        this.a = action;
        this.b = text;
        this.c = width;
        this.d = popup;
        this.e = hint;
        this.f = f;
        this.g = g;
        this.h = true;
        this.i = true;
        if (accent || action == x0.k) {
            this.j = z0.j;
        } else if (action == x0.h || action == x0.l) {
            this.j = z0.h;
        } else {
            this.j = z0.i;
        }
        this.k = false;
        this.m = false;
    }
}
