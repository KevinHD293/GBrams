import com.android.tools.smali.baksmali.Baksmali;
import com.android.tools.smali.baksmali.BaksmaliOptions;
import com.android.tools.smali.dexlib2.DexFileFactory;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.iface.MultiDexContainer;
import java.io.File;

public class DisassembleDex {
    public static void main(String[] args) throws Exception {
        File dex = new File(args[0]);
        File out = new File(args[1]);
        int api = Integer.parseInt(args[2]);
        MultiDexContainer mc = DexFileFactory.loadDexContainer(dex, new Opcodes(api, -1));
        String entry = (String) mc.getDexEntryNames().get(0);
        DexBackedDexFile df = mc.getEntry(entry).getDexFile();
        BaksmaliOptions opts = new BaksmaliOptions();
        opts.debugInfo = true;
        Baksmali.disassembleDexFile(df, out, 4, opts);
        System.out.println("Disassembled " + entry + " -> " + out);
    }
}
