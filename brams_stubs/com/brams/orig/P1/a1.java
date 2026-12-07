package com.brams.orig.P1;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.PointF;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowInsets;
import com.brams.orig.L1.q0;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;
public class a1 extends View {
    public final float I = 1.0f;
    public long B3;
    public Bitmap W4;
    public final HashMap W2 = new HashMap();
    public final HashMap X2 = new HashMap();
    public final ArrayList B2 = new ArrayList();
    public final ArrayList I2 = new ArrayList();
    public final ArrayList P2 = new ArrayList();
    public final RectF Q2 = new RectF();
    public final ArrayList p = new ArrayList();
    public C1 P1;
    public int U1;
    public String d2;
    public q0 e0;
    public W f0;
    public W l0;
    public long m0;
    public float n0;
    public boolean o0;
    public boolean p0;
    public com.brams.orig.l3.c q0;
    public boolean w0;
    public boolean L0;
    public float M0;
    public boolean d5;
    public long e5;
    public float f5;
    public final Typeface e3 = null;
    public final Typeface f3 = null;
    public final Typeface g3 = null;
    public final android.graphics.Paint i3 = null;

    public a1(Context context, boolean preview) { super(context); }
    public static final Set d2(q0 pal) { return Collections.emptySet(); }
    public final q0 getPalette() { return e0; }
    public final boolean getCopperWear() { return false; }
    public final boolean getBloodWear() { return false; }
    public final boolean getGardenWear() { return false; }
    @Override public final void onAttachedToWindow() { super.onAttachedToWindow(); }
    @Override public final void onDetachedFromWindow() { super.onDetachedFromWindow(); }
    @Override public final void onWindowVisibilityChanged(int visibility) { super.onWindowVisibilityChanged(visibility); }
    @Override public final WindowInsets onApplyWindowInsets(WindowInsets insets) { return super.onApplyWindowInsets(insets); }
    @Override public final void onMeasure(int wms, int hms) { super.onMeasure(wms, hms); }
    @Override public final void onLayout(boolean changed, int l, int t, int r, int b) { super.onLayout(changed, l, t, r, b); }
    @Override public final void onDraw(Canvas canvas) {}
    @Override public final boolean onTouchEvent(MotionEvent event) { return false; }
    @Override public final boolean dispatchHoverEvent(MotionEvent event) { return false; }
    public final void H(Canvas canvas, float top, int edgeCol) {}
    public final void y1(U0 ptr, O0 key) {}
    public final void D1(O0 key) {}
    public final void s1() {}
    public final float H1() { return 0.0f; }
    public final float J1(float f) { return 0.0f; }
    public final void setOnCapAnimation(com.brams.orig.l3.c cb) {}
    public final void setBacklight(float v) {}
    public final void setBlankKeys(boolean v) {}
    public final void setBloodWear(boolean v) {}
    public final void setBrandTypeface(Typeface tf) {}
    public final void setCapShape(W shape) {}
    public final void setCopperWear(boolean v) {}
    public final void setCustomLang(String lang) {}
    public final void setDigitHints(boolean v) {}
    public final void setEnterIcon(int iconRes) {}
    public final void setGapHorizontalPx(float px) {}
    public final void setGapVerticalPx(float px) {}
    public final void setGardenWear(boolean v) {}
    public final void setHeightPercent(int pct) {}
    public final void setHoldAnimations(boolean v) {}
    public final void setKeyReflections(boolean v) {}
    public final void setKeySpring(int v) {}
    public final void setLayout(b1 layout) {}
    public final void setLegendCaps(boolean v) {}
    public final void setLegendScale(float v) {}
    public final void setPaintedOpacity(float v) {}
    public final void setPalette(q0 pal) {}
    public final void setPressColor(Integer col) {}
    public final void setPreviewCorner(float px) {}
    public final void setPreviewToolbar(boolean v) {}
    public final void setReflectionIntensity(float v) {}
    public final void setRgbColor(int col) {}
    public String x2 = "off";
    public final String getRgbMode() { return x2; }
    public final void setRgbMode(String mode) { this.x2 = mode; }
    public final void setRgbSpeed(int spd) {}
    public final void setShift(C1 shift) {}
    public final void setShiftLit(boolean v) {}
    public final void setSpaceLabel(String lbl) {}
    public final void setSymbolHints(boolean v) {}
    public final void setThemeWave(boolean v) {}
    public final void setTopRadius(float px) {}
    public final void setWearDemo(Float v) {}
    public final PointF getLastPaintTouch() { return null; }
    public final Map getTouchOffsets() { return null; }
    public final void setTouchOffsets(Map m) {}
    public boolean E5;
    public final HashMap F5 = new HashMap();
    public boolean h2;
    public final void O1(String sticker, Map customKeys, boolean anim) {}
    public final Map getCustomKeys() { return Collections.emptyMap(); }
    public final void setPasswordField(boolean v) {}
}
