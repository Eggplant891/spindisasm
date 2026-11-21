// Gives another build of Sonic Spinball open in the tool the same program
// setup as the USA build (sbbuilt.bin), so PortFunctionsFromUSA and
// PortSymbolsFromUSA can carry the analysis over:
//
// - The block holding the ROM image (at address 0) is renamed "rom" and made
//   read/execute only. Raw-binary imports call it "ram".
// - Every other sbbuilt.bin block (Z80, I/O, VDP ports, work RAM) is added as
//   an uninitialised block with the same name, range, permissions and
//   volatility, unless something already occupies that range.
// - The compiler spec is switched to mcc68k (sbbuilt.bin's) if it's installed.
//
// Run it before auto-analysis on a fresh import (as a headless -preScript),
// or on an existing program. Safe to re-run.
//
// @category Spinball
// @author spindisasm

import ghidra.app.script.GhidraScript;
import ghidra.framework.model.DomainFile;
import ghidra.program.model.address.Address;
import ghidra.program.model.lang.CompilerSpecID;
import ghidra.program.model.lang.CompilerSpecNotFoundException;
import ghidra.program.model.listing.Program;
import ghidra.program.model.mem.Memory;
import ghidra.program.model.mem.MemoryBlock;

public class SetupBuildFromUSA extends GhidraScript {

	private static final String SOURCE_PATH = "/sbbuilt.bin";
	private static final String COMPILER_SPEC = "mcc68k";	// Microtec MCC68K, 68000_mcc68k.cspec

	@Override
	protected void run() throws Exception {
		if (currentProgram.getDomainFile().getPathname().equals(SOURCE_PATH)) {
			printerr("Run this on the build to set up, not on " + SOURCE_PATH);
			return;
		}
		DomainFile srcFile = state.getProject().getProjectData().getFile(SOURCE_PATH);
		Program src = (Program) srcFile.getReadOnlyDomainObject(this, DomainFile.DEFAULT_VERSION, monitor);
		try {
			setUpRomBlock();
			copyBlocks(src);
			setCompilerSpec(src);
		}
		finally {
			src.release(this);
		}
	}

	private void setUpRomBlock() throws Exception {
		MemoryBlock rom = currentProgram.getMemory().getBlock(toAddr(0));
		if (rom == null) {
			throw new IllegalStateException("No memory block at address 0");
		}
		if (!rom.getName().equals("rom")) {
			println("Renaming block " + rom.getName() + " to rom");
			rom.setName("rom");
		}
		rom.setPermissions(true, false, true);
		println(String.format("ROM block: %s-%s", rom.getStart(), rom.getEnd()));
	}

	private void copyBlocks(Program src) throws Exception {
		Memory mem = currentProgram.getMemory();
		for (MemoryBlock b : src.getMemory().getBlocks()) {
			if (b.getStart().getOffset() == 0) {
				continue;
			}
			Address start = toAddr(b.getStart().getOffset());
			Address end = toAddr(b.getEnd().getOffset());
			if (mem.getBlock(b.getName()) != null || mem.intersects(start, end)) {
				continue;
			}
			MemoryBlock nb = mem.createUninitializedBlock(b.getName(), start, b.getSize(), false);
			nb.setPermissions(b.isRead(), b.isWrite(), b.isExecute());
			nb.setVolatile(b.isVolatile());
			println("Added block " + b.getName() + " " + start + "-" + end);
		}
	}

	// sbbuilt.bin's spec can't be read back when the mcc68k line is missing from
	// 68000.ldefs (Ghidra substitutes the default), so ask for it by ID.
	private void setCompilerSpec(Program src) throws Exception {
		CompilerSpecID want = new CompilerSpecID(COMPILER_SPEC);
		CompilerSpecID have = currentProgram.getCompilerSpec().getCompilerSpecID();
		if (want.equals(have)) {
			println("Compiler spec already " + want);
			return;
		}
		if (!src.getLanguageID().equals(currentProgram.getLanguageID())) {
			printerr("Language differs from " + SOURCE_PATH + " (" + currentProgram.getLanguageID()
				+ "); compiler spec left as " + have);
			return;
		}
		try {
			currentProgram.getLanguage().getCompilerSpecByID(want);
		}
		catch (CompilerSpecNotFoundException e) {
			printerr("Compiler spec " + want + " isn't installed (re-add it to 68000.ldefs); left as " + have
				+ ". Re-run this script once it is.");
			return;
		}
		currentProgram.setLanguage(currentProgram.getLanguage(), want, true, monitor);
		println("Compiler spec " + have + " -> " + want);
	}
}
