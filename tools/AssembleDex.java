import brut.androlib.src.SmaliBuilder;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.writer.builder.DexBuilder;
import com.android.tools.smali.dexlib2.writer.io.FileDataStore;
import java.io.File;
import java.nio.file.*;
import java.util.*;

public class AssembleDex {
    public static void main(String[] args) throws Exception {
        File dir = new File(args[0]);
        File out = new File(args[1]);
        int api = Integer.parseInt(args[2]);
        DexBuilder db = new DexBuilder(new Opcodes(api, -1));
        SmaliBuilder sb = new SmaliBuilder(dir, api);
        Path root = dir.toPath();
        List<Path> files = new ArrayList<>();
        Files.walk(root).filter(p -> p.toString().endsWith(".smali")).sorted().forEach(files::add);
        for (Path p : files) {
            sb.buildFile(root.relativize(p).toString(), db);
        }
        out.getParentFile().mkdirs();
        db.writeTo(new FileDataStore(out));
        System.out.println("Assembled " + files.size() + " smali files -> " + out + " (" + out.length() + " bytes)");
    }
}
