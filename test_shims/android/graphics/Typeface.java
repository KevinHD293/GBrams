package android.graphics;
import java.io.File;
public class Typeface {
    public static final int NORMAL = 0;
    public static final int BOLD = 1;
    public static final int ITALIC = 2;
    public static final int BOLD_ITALIC = 3;
    public static final Typeface DEFAULT = new Typeface();
    public static final Typeface DEFAULT_BOLD = new Typeface();
    public static final Typeface SANS_SERIF = new Typeface();
    public static final Typeface SERIF = new Typeface();
    public static Typeface create(String family, int style) { return new Typeface(); }
    public static Typeface create(Typeface family, int style) { return new Typeface(); }
    public static Typeface create(Typeface family, int weight, boolean italic) { return new Typeface(); }
    public static Typeface createFromFile(File path) { return new Typeface(); }
}
