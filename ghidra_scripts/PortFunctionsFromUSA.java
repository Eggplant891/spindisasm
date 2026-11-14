// Ports the USA build's functions (sbbuilt.bin) to another build of Sonic
// Spinball open in the tool (e.g. the Europe ROM).
//
// Each USA function's bytes are compared with absolute address operands
// masked out, searching outward from the shift found for the previous
// function. Each match is disassembled, created as a function (with its body
// computed from the code, which the MCP's create action does not do), and
// given the USA name. Names, prototypes and comments are then ported with
// Version Tracking.
//
// Run on sbbuilt.bin itself, it only repairs functions whose body is a single
// address (left behind by the MCP's create action).
//
// Safe to re-run.
//
// @category Spinball
// @author spindisasm

import ghidra.app.cmd.function.CreateFunctionCmd;
import ghidra.app.script.GhidraScript;
import ghidra.framework.model.DomainFile;
import ghidra.program.model.address.Address;
import ghidra.program.model.address.AddressSetView;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionIterator;
import ghidra.program.model.listing.Program;
import ghidra.program.model.mem.Memory;
import ghidra.program.model.symbol.SourceType;

import java.util.ArrayList;
import java.util.List;

public class PortFunctionsFromUSA extends GhidraScript {

	private static final String SOURCE_PATH = "/sbbuilt.bin";
	private static final int ROM_SIZE = 0x100000;
	private static final int SEARCH_RADIUS = 0x3000;	// max shift change between neighbouring functions
	private static final int PREFIX_LEN = 16;		// bytes compared for changed functions
	private static final int PREFIX_RADIUS = 0x400;
	private static final int MAX_FUNC_LEN = 0x4000;

	@Override
	protected void run() throws Exception {
		if (currentProgram.getDomainFile().getPathname().equals(SOURCE_PATH)) {
			println("Repaired " + repairSingleAddressBodies(currentProgram) + " function bodies");
			return;
		}

		DomainFile srcFile = state.getProject().getProjectData().getFile(SOURCE_PATH);
		Program src = (Program) srcFile.getReadOnlyDomainObject(this, DomainFile.DEFAULT_VERSION, monitor);
		try {
			port(src);
		}
		finally {
			src.release(this);
		}
	}

	private void port(Program src) throws Exception {
		byte[] srcRom = normalise(readRom(src));
		byte[] dstRom = normalise(readRom(currentProgram));

		List<Function> srcFuncs = new ArrayList<>();
		for (FunctionIterator it = src.getFunctionManager().getFunctions(true); it.hasNext();) {
			Function f = it.next();
			if (f.getEntryPoint().getOffset() < ROM_SIZE) {
				srcFuncs.add(f);
			}
		}

		long delta = 0;
		int exact = 0, prefix = 0, created = 0;
		List<String> missing = new ArrayList<>();
		for (int i = 0; i < srcFuncs.size(); i++) {
			monitor.checkCancelled();
			Function f = srcFuncs.get(i);
			int start = (int) f.getEntryPoint().getOffset();
			int end = funcEnd(f, i + 1 < srcFuncs.size() ? srcFuncs.get(i + 1) : null);

			long at = findNear(srcRom, start, end - start, dstRom, start + delta, SEARCH_RADIUS);
			if (at >= 0) {
				exact++;
				delta = at - start;
			}
			else {
				at = findNear(srcRom, start, Math.min(PREFIX_LEN, end - start), dstRom, start + delta, PREFIX_RADIUS);
				if (at < 0) {
					missing.add(String.format("%06x %s", start, f.getName()));
					continue;
				}
				prefix++;
				println(String.format("Prefix-only match: %06x %s -> %06x", start, f.getName(), at));
			}

			if (portFunction(toAddr(at), f.getName())) {
				created++;
			}
		}

		println(String.format("%d source functions: %d exact, %d prefix-only, %d not found; %d created or repaired",
			srcFuncs.size(), exact, prefix, missing.size(), created));
		for (String m : missing) {
			println("Not found: " + m);
		}
		println("Repaired " + repairSingleAddressBodies(currentProgram) + " further function bodies");
	}

	private boolean portFunction(Address addr, String name) throws Exception {
		disassemble(addr);
		Function func = getFunctionAt(addr);
		if (func == null) {
			CreateFunctionCmd cmd = new CreateFunctionCmd(null, addr, null, SourceType.USER_DEFINED);
			if (!cmd.applyTo(currentProgram, monitor)) {
				println("Could not create function at " + addr + ": " + cmd.getStatusMsg());
				return false;
			}
			func = cmd.getFunction();
		}
		else if (func.getBody().getNumAddresses() <= 1) {
			CreateFunctionCmd.fixupFunctionBody(currentProgram, func, monitor);
		}
		if (!name.startsWith("FUN_") && func.getSymbol().getSource() != SourceType.USER_DEFINED) {
			func.setName(name, SourceType.USER_DEFINED);
		}
		return true;
	}

	private int repairSingleAddressBodies(Program program) throws Exception {
		int repaired = 0;
		for (FunctionIterator it = program.getFunctionManager().getFunctions(true); it.hasNext();) {
			Function func = it.next();
			if (func.getBody().getNumAddresses() <= 1) {
				disassemble(func.getEntryPoint());
				if (CreateFunctionCmd.fixupFunctionBody(program, func, monitor)) {
					println("Repaired body of " + func.getName() + " at " + func.getEntryPoint());
					repaired++;
				}
			}
		}
		return repaired;
	}

	private static int funcEnd(Function f, Function next) {
		AddressSetView body = f.getBody();
		long start = f.getEntryPoint().getOffset();
		long end = body.getNumAddresses() > 1 ? body.getMaxAddress().getOffset() + 1 : start + 2;
		if (next != null) {
			end = Math.min(end, next.getEntryPoint().getOffset());
		}
		end = Math.min(end, Math.min(start + MAX_FUNC_LEN, ROM_SIZE));
		return (int) Math.max(end, start + 2);
	}

	// Finds src[start, start+len) in dst, closest to `expected` first.
	private static long findNear(byte[] src, int start, int len, byte[] dst, long expected, int radius) {
		for (int d = 0; d <= radius; d += 2) {
			if (matches(src, start, len, dst, expected + d)) {
				return expected + d;
			}
			if (d != 0 && matches(src, start, len, dst, expected - d)) {
				return expected - d;
			}
		}
		return -1;
	}

	private static boolean matches(byte[] src, int start, int len, byte[] dst, long at) {
		if (at < 0 || at + len > dst.length) {
			return false;
		}
		for (int i = 0; i < len; i++) {
			if (src[start + i] != dst[(int) at + i]) {
				return false;
			}
		}
		return true;
	}

	private byte[] readRom(Program program) throws Exception {
		Memory mem = program.getMemory();
		byte[] rom = new byte[ROM_SIZE];
		mem.getBytes(program.getAddressFactory().getDefaultAddressSpace().getAddress(0), rom);
		return rom;
	}

	// Masks big-endian longwords that look like ROM or RAM addresses, so code
	// that has only moved compares equal.
	private static byte[] normalise(byte[] rom) {
		byte[] out = rom.clone();
		for (int i = 0; i + 4 <= rom.length; i += 2) {
			long v = ((rom[i] & 0xFFL) << 24) | ((rom[i + 1] & 0xFFL) << 16) | ((rom[i + 2] & 0xFFL) << 8) | (rom[i + 3] & 0xFFL);
			if ((v >= 0x200 && v < 0x120000) || (v >= 0xFF0000 && v <= 0xFFFFFF)) {
				out[i] = out[i + 1] = out[i + 2] = out[i + 3] = (byte) 0xAA;
			}
		}
		return out;
	}
}
