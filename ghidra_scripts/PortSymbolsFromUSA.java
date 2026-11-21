// Ports the USA build's (sbbuilt.bin) function signatures, comments and data
// labels to another build of Sonic Spinball open in the tool, once
// PortFunctionsFromUSA has created and named its functions.
//
// - Functions are paired by name (repeated names are paired in address order).
// - Signatures are copied for every pair except those PortFunctionsFromUSA
//   tagged USA_FUZZY or USA_CALLSITE (the code differs, so the USA
//   parameters may not fit); plate comments are copied for every pair.
// - Each pair's instructions are walked in step while their mnemonics agree:
//   EOL/pre/post comments are copied, and every reference from a USA
//   instruction to a named ROM address is followed in the other build, so the
//   label (and its data type) lands on the moved data.
// - Local variables are copied when both functions are the same size.
// - Labels and data types outside ROM (RAM and hardware registers) are copied
//   to the same addresses.
//
// Existing non-default names and user-defined data types in the destination
// are never overwritten; data auto-analysis guessed (undefinedN, word,
// pointer) is replaced. Safe to
// re-run.
//
// @category Spinball
// @author spindisasm

import ghidra.app.cmd.function.ApplyFunctionSignatureCmd;
import ghidra.app.script.GhidraScript;
import ghidra.framework.model.DomainFile;
import ghidra.program.model.address.Address;
import ghidra.program.model.address.AddressSet;
import ghidra.program.model.data.BuiltInDataType;
import ghidra.program.model.data.DataType;
import ghidra.program.model.data.DataTypeConflictHandler;
import ghidra.program.model.data.DataUtilities;
import ghidra.program.model.data.Pointer;
import ghidra.program.model.data.Undefined;
import ghidra.program.model.listing.CommentType;
import ghidra.program.model.listing.Data;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionIterator;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.InstructionIterator;
import ghidra.program.model.listing.Listing;
import ghidra.program.model.listing.LocalVariableImpl;
import ghidra.program.model.listing.Program;
import ghidra.program.model.listing.Variable;
import ghidra.program.model.mem.MemoryBlock;
import ghidra.program.model.symbol.Reference;
import ghidra.program.model.symbol.SourceType;
import ghidra.program.model.symbol.Symbol;
import ghidra.program.model.symbol.SymbolIterator;
import ghidra.program.model.symbol.SymbolTable;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class PortSymbolsFromUSA extends GhidraScript {

	private static final String SOURCE_PATH = "/sbbuilt.bin";
	private static final long SRC_ROM_END = 0x100000;
	private static final CommentType[] INSTRUCTION_COMMENTS = { CommentType.EOL, CommentType.PRE, CommentType.POST };

	private Program src;
	private long dstRomEnd;
	private int signatures, plates, locals, comments, romLabels, otherLabels, dataTypes, conflicts;

	@Override
	protected void run() throws Exception {
		if (currentProgram.getDomainFile().getPathname().equals(SOURCE_PATH)) {
			printerr("Run this on the build to port to, not on " + SOURCE_PATH);
			return;
		}
		DomainFile srcFile = state.getProject().getProjectData().getFile(SOURCE_PATH);
		src = (Program) srcFile.getReadOnlyDomainObject(this, DomainFile.DEFAULT_VERSION, monitor);
		dstRomEnd = currentProgram.getMemory().getBlock(toAddr(0)).getEnd().getOffset() + 1;
		try {
			int pairs = 0;
			for (Function[] pair : pairFunctions()) {
				monitor.checkCancelled();
				portFunction(pair[0], pair[1]);
				pairs++;
			}
			portNonRomSymbols();
			println(String.format("%d function pairs: %d signatures, %d plate comments, %d locals, %d instruction comments, "
				+ "%d ROM labels, %d RAM/hardware labels, %d data types; %d existing names left alone",
				pairs, signatures, plates, locals, comments, romLabels, otherLabels, dataTypes, conflicts));
		}
		finally {
			src.release(this);
		}
	}

	private List<Function[]> pairFunctions() {
		Map<String, List<Function>> dstByName = new HashMap<>();
		for (FunctionIterator it = currentProgram.getFunctionManager().getFunctions(true); it.hasNext();) {
			Function f = it.next();
			dstByName.computeIfAbsent(f.getName(true), k -> new ArrayList<>()).add(f);
		}
		Map<String, Integer> used = new HashMap<>();
		List<Function[]> pairs = new ArrayList<>();
		for (FunctionIterator it = src.getFunctionManager().getFunctions(true); it.hasNext();) {
			Function f = it.next();
			if (f.getSymbol().getSource() == SourceType.DEFAULT) {
				continue;
			}
			// Destination functions created by the port script have no namespace,
			// so fall back to the plain name for e.g. switchD_*::caseD_3
			String key = dstByName.containsKey(f.getName(true)) ? f.getName(true) : f.getName();
			List<Function> candidates = dstByName.get(key);
			int n = used.merge(key, 1, Integer::sum) - 1;
			if (candidates == null || n >= candidates.size()) {
				println("No match for " + f.getName(true) + " at " + f.getEntryPoint());
				continue;
			}
			pairs.add(new Function[] { f, candidates.get(n) });
		}
		return pairs;
	}

	private void portFunction(Function s, Function d) throws Exception {
		boolean sameCode = !hasTag(d, "USA_FUZZY") && !hasTag(d, "USA_CALLSITE");
		if (s.getSignatureSource() != SourceType.DEFAULT && sameCode) {
			ApplyFunctionSignatureCmd cmd =
				new ApplyFunctionSignatureCmd(d.getEntryPoint(), s.getSignature(), SourceType.USER_DEFINED);
			if (cmd.applyTo(currentProgram, monitor)) {
				signatures++;
			}
			else {
				println("Signature not applied to " + d.getName() + ": " + cmd.getStatusMsg());
			}
		}
		String plate = s.getComment();
		if (plate != null && d.getComment() == null) {
			d.setComment(plate);
			plates++;
		}
		if (s.getBody().getNumAddresses() == d.getBody().getNumAddresses()) {
			portLocals(s, d);
		}

		Listing sl = src.getListing(), dl = currentProgram.getListing();
		InstructionIterator si = sl.getInstructions(s.getBody(), true);
		InstructionIterator di = dl.getInstructions(d.getBody(), true);
		while (si.hasNext() && di.hasNext()) {
			Instruction a = si.next(), b = di.next();
			if (!a.getMnemonicString().equals(b.getMnemonicString())
				|| a.getNumOperands() != b.getNumOperands()) {
				break;
			}
			for (CommentType type : INSTRUCTION_COMMENTS) {
				String c = sl.getComment(type, a.getAddress());
				if (c != null && dl.getComment(type, b.getAddress()) == null) {
					dl.setComment(b.getAddress(), type, c);
					comments++;
				}
			}
			for (int op = 0; op < a.getNumOperands(); op++) {
				Address sa = romTarget(a.getOperandReferences(op), SRC_ROM_END);
				Address da = romTarget(b.getOperandReferences(op), dstRomEnd);
				if (sa != null && da != null) {
					portLabel(sa, da, true);
				}
			}
		}
	}

	// Same-sized pairs are the same code, so register/stack storage and
	// first-use offsets carry over unchanged.
	private void portLocals(Function s, Function d) {
		for (Variable v : s.getLocalVariables()) {
			if (v.getSource() == SourceType.DEFAULT || hasLocal(d, v)) {
				continue;
			}
			try {
				DataType dt = currentProgram.getDataTypeManager().resolve(v.getDataType(),
					DataTypeConflictHandler.DEFAULT_HANDLER);
				Variable local = new LocalVariableImpl(v.getName(), v.getFirstUseOffset(), dt,
					v.getVariableStorage().clone(currentProgram), currentProgram);
				d.addLocalVariable(local, SourceType.USER_DEFINED);
				locals++;
			}
			catch (Exception e) {
				println("Could not add local " + v.getName() + " to " + d.getName() + ": " + e.getMessage());
			}
		}
	}

	private static boolean hasLocal(Function d, Variable v) {
		for (Variable existing : d.getLocalVariables()) {
			if (existing.getName().equals(v.getName()) || (existing.getFirstUseOffset() == v.getFirstUseOffset()
				&& existing.getVariableStorage().equals(v.getVariableStorage()))) {
				return true;
			}
		}
		return false;
	}

	private static boolean hasTag(Function f, String name) {
		return f.getTags().stream().anyMatch(t -> t.getName().equals(name));
	}

	private static Address romTarget(Reference[] refs, long romEnd) {
		for (Reference r : refs) {
			Address to = r.getToAddress();
			if (to.isMemoryAddress() && to.getOffset() < romEnd) {
				return to;
			}
		}
		return null;
	}

	private void portNonRomSymbols() throws Exception {
		AddressSet nonRom = new AddressSet();
		for (MemoryBlock block : src.getMemory().getBlocks()) {
			if (block.getStart().getOffset() >= SRC_ROM_END) {
				nonRom.add(block.getStart(), block.getEnd());
			}
		}
		for (SymbolIterator it = src.getSymbolTable().getPrimarySymbolIterator(nonRom, true); it.hasNext();) {
			monitor.checkCancelled();
			Address a = it.next().getAddress();
			portLabel(a, toAddr(a.getOffset()), false);
		}
	}

	private void portLabel(Address sa, Address da, boolean rom) throws Exception {
		Symbol s = src.getSymbolTable().getPrimarySymbol(sa);
		if (s == null || s.getSource() == SourceType.DEFAULT || s.isDynamic()
			|| s.getSymbolType() == ghidra.program.model.symbol.SymbolType.FUNCTION) {
			return;
		}
		SymbolTable st = currentProgram.getSymbolTable();
		Symbol d = st.getPrimarySymbol(da);
		if (d == null || d.getSource() == SourceType.DEFAULT || d.isDynamic()) {
			st.createLabel(da, s.getName(), SourceType.USER_DEFINED).setPrimary();
			if (rom) {
				romLabels++;
			}
			else {
				otherLabels++;
			}
		}
		else if (!d.getName().equals(s.getName())) {
			conflicts++;
		}

		Data sd = src.getListing().getDefinedDataAt(sa);
		Data dd = currentProgram.getListing().getDefinedDataAt(da);
		// Replace data auto-analysis guessed (undefinedN, word, pointer...), keep anything user-defined
		boolean replaceable = dd == null || dd.getDataType() instanceof BuiltInDataType || dd.getDataType() instanceof Pointer;
		if (sd != null && replaceable && !(sd.getDataType() instanceof Undefined)
			&& (dd == null || !dd.getDataType().isEquivalent(sd.getDataType()))
			&& currentProgram.getListing().getInstructionContaining(da) == null) {
			DataType dt = currentProgram.getDataTypeManager().resolve(sd.getDataType(),
				DataTypeConflictHandler.DEFAULT_HANDLER);
			try {
				DataUtilities.createData(currentProgram, da, dt, sd.getLength(),
					dd == null ? DataUtilities.ClearDataMode.CLEAR_ALL_UNDEFINED_CONFLICT_DATA
						: DataUtilities.ClearDataMode.CLEAR_ALL_CONFLICT_DATA);
				dataTypes++;
			}
			catch (Exception e) {
				println("Could not apply " + dt.getName() + " at " + da + ": " + e.getMessage());
			}
		}
	}
}
