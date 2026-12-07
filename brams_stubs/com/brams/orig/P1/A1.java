package com.brams.orig.P1;
import java.util.Collections;
import java.util.List;
public final class A1 {
    public final List a;
    public final float b;
    public A1(List keys, float heightWeight) {
        this.a = keys != null ? keys : Collections.emptyList();
        this.b = heightWeight;
    }
}
