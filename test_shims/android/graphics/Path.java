package android.graphics;
public class Path {
    public enum Direction { CW, CCW }
    public enum FillType { WINDING, EVEN_ODD }
    public Path() {}
    public void reset() {}
    public void close() {}
    public void moveTo(float x, float y) {}
    public void lineTo(float x, float y) {}
    public void quadTo(float x1, float y1, float x2, float y2) {}
    public void cubicTo(float x1, float y1, float x2, float y2, float x3, float y3) {}
}
