// Merges the "<name>.conflict" data types that PortSymbolsFromUSA leaves when
// the build already had an older type of the same name and category.
//
// The .conflict copy is the one just ported from sbbuilt.bin, so it wins:
// every use of the older type (data, signatures, structure members,
// pointers, arrays) is switched to it, the older type is removed, and the
// copy takes the plain name. Pointer and array types follow automatically.
//
// Run it with a ported build focused (headless or Script Manager). Safe to
// re-run; it does nothing when no .conflict types are left.
//
// @category Spinball
// @author spindisasm

import ghidra.app.script.GhidraScript;
import ghidra.program.model.data.Array;
import ghidra.program.model.data.DataType;
import ghidra.program.model.data.DataTypeManager;
import ghidra.program.model.data.Pointer;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public class MergeConflictTypes extends GhidraScript {

	private static final String SUFFIX = DataType.CONFLICT_SUFFIX;	// ".conflict"

	@Override
	protected void run() throws Exception {
		DataTypeManager dtm = currentProgram.getDataTypeManager();
		List<DataType> conflicts = new ArrayList<>();
		for (Iterator<DataType> it = dtm.getAllDataTypes(); it.hasNext();) {
			DataType dt = it.next();
			if (dt.getName().endsWith(SUFFIX) && !(dt instanceof Pointer) && !(dt instanceof Array)) {
				conflicts.add(dt);
			}
		}

		int merged = 0;
		for (DataType ported : conflicts) {
			String name = ported.getName().substring(0, ported.getName().length() - SUFFIX.length());
			DataType older = dtm.getDataType(ported.getCategoryPath(), name);
			if (older == null) {
				println("No " + name + " next to " + ported.getPathName() + "; renaming only");
			}
			else {
				dtm.replaceDataType(older, ported, false);
				println("Replaced " + older.getPathName() + " with the ported definition");
			}
			ported.setName(name);
			merged++;
		}
		println(merged + " .conflict types merged");
	}
}
