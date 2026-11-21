// Ports the USA build's functions (sbbuilt.bin) to another build of Sonic
// Spinball open in the tool (the Europe ROM, the 1993 prototypes).
//
// USA functions are found in the other build in four passes, comparing bytes
// with absolute ROM/RAM address operands masked out:
//
// 1. exact:    the whole function: long ones anywhere in the ROM if found
//              once, others searching outward from the previous match's shift. Matches
//              that break the link order are dropped, except long ones, and
//              very short functions must sit at a neighbour's shift.
// 2. prefix:   the first 16 bytes, found once in the gap between the matched
//              neighbours.
// 3. fuzzy:    12-byte grams vote for a shift inside that gap, the entry is
//              snapped to the nearest likely function start (same first
//              word, after an rts, or an auto-analysis entry), and the
//              candidate is kept if 60% of its bytes line up (LCS; unrelated
//              code scores up to about 55%).
// 3b. moved:  functions still missing (48+ bytes) are voted for across the
//              whole ROM outside earlier matches; kept from 65% similar.
// 4. callsite: for every matched pair, instructions are walked in step while
//              their mnemonics agree, and a call from the USA function to a
//              still-unmatched USA function names the other build's callee.
//              Repeated until nothing new is found.
//
// Each match is disassembled, created as a function (with its body computed
// from the code, which the MCP's create action does not do), and given the
// USA name. Prefix, fuzzy and callsite matches also get a function tag
// (USA_PREFIX, USA_FUZZY, USA_CALLSITE) so they can be reviewed;
// PortSymbolsFromUSA doesn't copy signatures to fuzzy or callsite matches.
// Names, prototypes and comments are then ported with PortSymbolsFromUSA.
//
// Headless, an optional script argument names a report file listing every
// match, every USA function not found and every function only in this build.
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
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.InstructionIterator;
import ghidra.program.model.listing.Program;
import ghidra.program.model.mem.MemoryBlock;
import ghidra.program.model.symbol.Reference;
import ghidra.program.model.symbol.SourceType;

import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

public class PortFunctionsFromUSA extends GhidraScript {

	private static final String SOURCE_PATH = "/sbbuilt.bin";
	private static final int SEARCH_RADIUS = 0x3000;	// max shift change between neighbouring functions
	private static final int GLOBAL_MIN_LEN = 64;		// exact matches this long may be anywhere
	private static final int SHORT_LEN = 12;		// shorter exact matches must share a neighbour's shift
	private static final int PREFIX_LEN = 16;
	private static final int GRAM = 12;
	private static final double FUZZY_MIN = 0.6;	// unrelated code scores up to ~0.55
	private static final int SNAP_RADIUS = 0x80;
	private static final int MOVED_MIN_LEN = 48;
	private static final int MOVED_MIN_VOTES = 3;
	private static final double MOVED_MIN = 0.65;
	private static final int LCS_CAP = 0x1000;
	private static final int MAX_FUNC_LEN = 0x4000;

	static final String TAG_PREFIX = "USA_PREFIX", TAG_FUZZY = "USA_FUZZY", TAG_CALLSITE = "USA_CALLSITE";

	private Program src;
	private byte[] srcRom, dstRom;	// absolute addresses masked
	private byte[] srcRaw, dstRaw;
	private int srcSize, dstSize;
	private List<Function> srcFuncs;
	private Map<Long, Integer> srcIndex = new HashMap<>();
	private int[] sStart, sEnd;
	private long[] dstAt;
	private String[] method;
	private double[] score;
	private Set<Long> dstTaken = new HashSet<>();

	@Override
	protected void run() throws Exception {
		if (currentProgram.getDomainFile().getPathname().equals(SOURCE_PATH)) {
			println("Repaired " + repairSingleAddressBodies(currentProgram) + " function bodies");
			return;
		}

		DomainFile srcFile = state.getProject().getProjectData().getFile(SOURCE_PATH);
		src = (Program) srcFile.getReadOnlyDomainObject(this, DomainFile.DEFAULT_VERSION, monitor);
		try {
			port();
		}
		finally {
			src.release(this);
		}
	}

	private void port() throws Exception {
		srcSize = romSize(src);
		dstSize = romSize(currentProgram);
		int maskEnd = Math.max(srcSize, dstSize) + 0x20000;
		srcRaw = readRom(src, srcSize);
		dstRaw = readRom(currentProgram, dstSize);
		srcRom = normalise(srcRaw, maskEnd);
		dstRom = normalise(dstRaw, maskEnd);

		srcFuncs = new ArrayList<>();
		for (FunctionIterator it = src.getFunctionManager().getFunctions(true); it.hasNext();) {
			Function f = it.next();
			if (f.getEntryPoint().getOffset() < srcSize) {
				srcIndex.put(f.getEntryPoint().getOffset(), srcFuncs.size());
				srcFuncs.add(f);
			}
		}
		int n = srcFuncs.size();
		sStart = new int[n];
		sEnd = new int[n];
		dstAt = new long[n];
		method = new String[n];
		score = new double[n];
		Arrays.fill(dstAt, -1);
		for (int i = 0; i < n; i++) {
			sStart[i] = (int) srcFuncs.get(i).getEntryPoint().getOffset();
			sEnd[i] = funcEnd(srcFuncs.get(i), i + 1 < n ? srcFuncs.get(i + 1) : null, srcSize);
		}

		exactPass();
		gapPass();
		movedPass();
		int created = 0;
		for (int i = 0; i < n; i++) {
			if (dstAt[i] >= 0 && portFunction(i)) {
				created++;
			}
		}
		created += callsitePass();

		Map<String, Integer> counts = new HashMap<>();
		List<String> missing = new ArrayList<>();
		for (int i = 0; i < n; i++) {
			if (dstAt[i] >= 0) {
				counts.merge(method[i], 1, Integer::sum);
			}
			else {
				missing.add(String.format("%06x %5d %s", sStart[i], sEnd[i] - sStart[i], srcFuncs.get(i).getName()));
			}
		}
		List<String> dstOnly = dstOnlyFunctions();
		println(String.format("%d source functions: %d exact, %d prefix, %d fuzzy, %d moved, %d callsite, %d not found; "
			+ "%d created or repaired; %d functions only in this build",
			n, counts.getOrDefault("exact", 0), counts.getOrDefault("prefix", 0), counts.getOrDefault("fuzzy", 0),
			counts.getOrDefault("moved", 0),
			counts.getOrDefault("callsite", 0), missing.size(), created, dstOnly.size()));
		for (String m : missing) {
			println("Not found: " + m);
		}
		println("Repaired " + repairSingleAddressBodies(currentProgram) + " further function bodies");
		writeReport(missing, dstOnly);
	}

	// Pass 1: whole-function matches, filtered to the link order.
	private void exactPass() {
		int n = srcFuncs.size();
		long[] cand = new long[n];
		Arrays.fill(cand, -1);
		// Long functions found once anywhere seed the expected shift, so the
		// search also works where the code moved further than SEARCH_RADIUS
		long[] global = new long[n];
		long nextDelta = 0;
		for (int i = n - 1; i >= 0; i--) {
			int len = sEnd[i] - sStart[i];
			global[i] = len >= GLOBAL_MIN_LEN ? findUnique(sStart[i], len, 0, dstSize) : -1;
		}
		for (int i = 0; i < n; i++) {
			if (global[i] >= 0) {
				nextDelta = global[i] - sStart[i];
				break;
			}
		}
		long delta = nextDelta;
		for (int i = 0; i < n; i++) {
			int len = sEnd[i] - sStart[i];
			long at = global[i] >= 0 ? global[i]
				: findNear(sStart[i], len, sStart[i] + delta, SEARCH_RADIUS);
			if (at >= 0) {
				cand[i] = at;
				if (len >= SHORT_LEN) {
					delta = at - sStart[i];
				}
			}
		}

		boolean[] inOrder = longestIncreasing(cand);
		for (int i = 0; i < n; i++) {
			int len = sEnd[i] - sStart[i];
			if (cand[i] < 0 || (!inOrder[i] && len < GLOBAL_MIN_LEN)) {
				continue;
			}
			if (len < SHORT_LEN && !sharesNeighbourShift(i, cand, inOrder)) {
				continue;
			}
			accept(i, cand[i], "exact", 1.0);
		}
	}

	private boolean sharesNeighbourShift(int i, long[] cand, boolean[] inOrder) {
		long d = cand[i] - sStart[i];
		for (int step = -1; step <= 1; step += 2) {
			for (int j = i + step; j >= 0 && j < cand.length; j += step) {
				if (cand[j] >= 0 && inOrder[j] && sEnd[j] - sStart[j] >= SHORT_LEN) {
					if (cand[j] - sStart[j] == d) {
						return true;
					}
					break;
				}
			}
		}
		return false;
	}

	// Passes 2 and 3: unmatched functions looked for between their matched neighbours.
	private void gapPass() {
		int n = srcFuncs.size();
		int prev = -1;
		for (int i = 0; i < n; i++) {
			if (dstAt[i] >= 0) {
				if (inOrderAfter(prev, i)) {
					prev = i;
				}
				continue;
			}
			int next = i + 1;
			while (next < n && (dstAt[next] < 0 || !inOrderAfter(prev, next))) {
				next++;
			}
			long lo = prev < 0 ? 0 : dstAt[prev] + 2;
			long hi = next < n ? dstAt[next] : dstSize;
			if (prev >= 0 && "exact".equals(method[prev])) {
				lo = dstAt[prev] + (sEnd[prev] - sStart[prev]);
			}
			if (hi - lo < 2 || hi - lo > 0x20000) {
				continue;
			}
			int len = sEnd[i] - sStart[i];
			if (len >= PREFIX_LEN) {
				long at = findUnique(sStart[i], PREFIX_LEN, lo, hi);
				if (at >= 0) {
					accept(i, at, "prefix", similarity(i, at, hi));
					prev = i;
					continue;
				}
			}
			if (len >= GRAM * 2) {
				long at = snapStart(i, voteShift(i, lo, hi), lo, hi);
				if (at >= 0) {
					double s = similarity(i, at, hi);
					if (s >= FUZZY_MIN) {
						accept(i, at, "fuzzy", s);
						prev = i;
					}
				}
			}
		}
	}

	// The voted shift lines up the body, not the entry, which moves when the
	// prologue changed. Pick the nearby boundary most like a function start:
	// the same first word as the USA function, just after an rts, or an
	// entry auto-analysis found.
	private long snapStart(int i, long at, long lo, long hi) {
		if (at < 0) {
			return -1;
		}
		int first = word(srcRaw, sStart[i]);
		long best = -1;
		int bestScore = 0;
		long bestDist = 0;
		for (long p = Math.max(lo, at - SNAP_RADIUS) & ~1L; p <= at + SNAP_RADIUS && p < hi; p += 2) {
			if (dstTaken.contains(p)) {
				continue;
			}
			int sc = 0;
			if (word(dstRaw, (int) p) == first) {
				sc += 2;
			}
			if (p >= 2 && word(dstRaw, (int) p - 2) == 0x4E75) {
				sc += 1;
			}
			if (getFunctionAt(toAddr(p)) != null) {
				sc += 1;
			}
			long dist = Math.abs(p - at);
			if (sc > bestScore || (sc == bestScore && sc > 0 && dist < bestDist)) {
				best = p;
				bestScore = sc;
				bestDist = dist;
			}
		}
		return bestScore >= 2 ? best : -1;
	}

	private static int word(byte[] b, int at) {
		return at + 2 <= b.length ? ((b[at] & 0xFF) << 8) | (b[at + 1] & 0xFF) : -1;
	}

	// Pass 3b: functions still missing, looked for anywhere in the ROM outside
	// the matches so far (Aug 1993 moved some modules), with stricter limits.
	private void movedPass() {
		Map<Long, List<Integer>> where = new HashMap<>();
		for (int j = 0; j + GRAM <= dstSize; j += 2) {
			where.computeIfAbsent(gramKey(dstRom, j), k -> new ArrayList<>()).add(j);
		}
		long[] taken = new long[dstSize / 2];	// matched dst bytes, by word
		for (int i = 0; i < dstAt.length; i++) {
			if (dstAt[i] >= 0 && ("exact".equals(method[i]) || "prefix".equals(method[i]))) {
				for (long a = dstAt[i]; a < Math.min(dstSize, dstAt[i] + sEnd[i] - sStart[i]); a += 2) {
					taken[(int) (a / 2)] = 1;
				}
			}
		}
		for (int i = 0; i < dstAt.length; i++) {
			int len = sEnd[i] - sStart[i];
			if (dstAt[i] >= 0 || len < MOVED_MIN_LEN) {
				continue;
			}
			Map<Long, Integer> votes = new HashMap<>();
			for (int k = sStart[i]; k + GRAM <= sEnd[i]; k += 2) {
				if (distinct(srcRom, k, GRAM) < 4) {
					continue;
				}
				List<Integer> hits = where.get(gramKey(srcRom, k));
				if (hits == null || hits.size() > 4) {
					continue;
				}
				for (int h : hits) {
					if (taken[h / 2] == 0) {
						votes.merge((long) h - (k - sStart[i]), 1, Integer::sum);
					}
				}
			}
			long best = -1;
			int bestVotes = MOVED_MIN_VOTES - 1;
			for (Map.Entry<Long, Integer> e : votes.entrySet()) {
				if (e.getValue() > bestVotes) {
					best = e.getKey();
					bestVotes = e.getValue();
				}
			}
			long at = snapStart(i, best, 0, dstSize);
			if (at < 0 || taken[(int) (at / 2)] != 0 || coversMatchedEntry(at, at + len / 2)) {
				continue;
			}
			double sc = similarity(i, at, dstSize);
			if (sc >= MOVED_MIN) {
				accept(i, at, "moved", sc);
			}
		}
	}

	private boolean coversMatchedEntry(long lo, long hi) {
		for (long a : dstTaken) {
			if (a > lo && a < hi) {
				return true;
			}
		}
		return false;
	}

	private boolean inOrderAfter(int prev, int i) {
		return prev < 0 || dstAt[i] > dstAt[prev];
	}

	private long voteShift(int i, long lo, long hi) {
		Map<Long, List<Integer>> where = new HashMap<>();
		for (long j = lo; j + GRAM <= hi; j += 2) {
			where.computeIfAbsent(gramKey(dstRom, (int) j), k -> new ArrayList<>()).add((int) j);
		}
		Map<Long, Integer> votes = new HashMap<>();
		for (int k = sStart[i]; k + GRAM <= sEnd[i]; k += 2) {
			if (distinct(srcRom, k, GRAM) < 4) {
				continue;
			}
			List<Integer> hits = where.get(gramKey(srcRom, k));
			if (hits == null || hits.size() > 8) {
				continue;
			}
			for (int h : hits) {
				votes.merge((long) h - (k - sStart[i]), 1, Integer::sum);
			}
		}
		long best = -1;
		int bestVotes = 1;	// need at least two grams agreeing
		for (Map.Entry<Long, Integer> e : votes.entrySet()) {
			long at = e.getKey();
			if (at >= lo && at < hi && (e.getValue() > bestVotes || (e.getValue() == bestVotes && at < best))) {
				best = at;
				bestVotes = e.getValue();
			}
		}
		return best;
	}

	// Pass 4: callees named by matched callers.
	private int callsitePass() throws Exception {
		int created = 0;
		boolean changed = true;
		while (changed) {
			changed = false;
			for (int i = 0; i < srcFuncs.size(); i++) {
				monitor.checkCancelled();
				if (dstAt[i] < 0) {
					continue;
				}
				Function d = getFunctionAt(toAddr(dstAt[i]));
				if (d == null) {
					continue;
				}
				InstructionIterator si = src.getListing().getInstructions(srcFuncs.get(i).getBody(), true);
				InstructionIterator di = currentProgram.getListing().getInstructions(d.getBody(), true);
				while (si.hasNext() && di.hasNext()) {
					Instruction a = si.next(), b = di.next();
					if (!a.getMnemonicString().equals(b.getMnemonicString())) {
						break;
					}
					Address sa = flowTarget(a), da = flowTarget(b);
					if (sa == null || da == null) {
						continue;
					}
					Integer k = srcIndex.get(sa.getOffset());
					long to = da.getOffset();
					if (k == null || dstAt[k] >= 0 || to >= dstSize || dstTaken.contains(to)) {
						continue;
					}
					accept(k, to, "callsite", similarity(k, to, Math.min(dstSize, to + MAX_FUNC_LEN)));
					if (portFunction(k)) {
						created++;
					}
					changed = true;
				}
			}
		}
		return created;
	}

	private static Address flowTarget(Instruction insn) {
		if (!insn.getFlowType().isCall() && !insn.getFlowType().isJump()) {
			return null;
		}
		for (Reference r : insn.getReferencesFrom()) {
			if (r.getReferenceType().isFlow() && r.getToAddress().isMemoryAddress()) {
				return r.getToAddress();
			}
		}
		return null;
	}

	private void accept(int i, long at, String how, double s) {
		if (dstTaken.contains(at)) {
			return;
		}
		dstAt[i] = at;
		method[i] = how;
		score[i] = s;
		dstTaken.add(at);
	}

	private boolean portFunction(int i) throws Exception {
		Address addr = toAddr(dstAt[i]);
		String name = srcFuncs.get(i).getName();
		disassemble(addr);
		Function func = getFunctionAt(addr);
		if (func == null) {
			CreateFunctionCmd cmd = new CreateFunctionCmd(null, addr, null, SourceType.USER_DEFINED);
			if (!cmd.applyTo(currentProgram, monitor)) {
				println("Could not create function " + name + " at " + addr + ": " + cmd.getStatusMsg());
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
		String tag = switch (method[i]) {
			case "prefix" -> TAG_PREFIX;
			case "fuzzy", "moved" -> TAG_FUZZY;
			case "callsite" -> TAG_CALLSITE;
			default -> null;
		};
		if (tag != null) {
			func.addTag(tag);
		}
		return true;
	}

	private List<String> dstOnlyFunctions() {
		long lo = Long.MAX_VALUE, hi = 0;
		for (int i = 0; i < dstAt.length; i++) {
			if (dstAt[i] >= 0 && sStart[i] >= 0x1000) {
				lo = Math.min(lo, dstAt[i]);
				hi = Math.max(hi, dstAt[i]);
			}
		}
		List<String> out = new ArrayList<>();
		for (FunctionIterator it = currentProgram.getFunctionManager().getFunctions(true); it.hasNext();) {
			Function f = it.next();
			long a = f.getEntryPoint().getOffset();
			if (a >= dstSize || dstTaken.contains(a) || f.getSymbol().getSource() != SourceType.DEFAULT) {
				continue;
			}
			out.add(String.format("%06x %5d %s%s", a, f.getBody().getNumAddresses(), f.getName(),
				a >= lo && a <= hi ? "" : " (outside the matched code range)"));
		}
		return out;
	}

	private void writeReport(List<String> missing, List<String> dstOnly) throws Exception {
		String[] args = getScriptArgs();
		if (args.length == 0) {
			return;
		}
		try (PrintWriter w = new PrintWriter(args[0])) {
			w.println("# " + currentProgram.getName() + " vs " + SOURCE_PATH);
			w.println("# method   score usa    this   size name");
			for (int i = 0; i < dstAt.length; i++) {
				if (dstAt[i] >= 0) {
					w.println(String.format("%-9s %5.2f %06x %06x %5d %s", method[i], score[i], sStart[i], dstAt[i],
						sEnd[i] - sStart[i], srcFuncs.get(i).getName()));
				}
			}
			for (String m : missing) {
				w.println("missing   " + m);
			}
			for (String m : dstOnly) {
				w.println("only      " + m);
			}
		}
		println("Report written to " + args[0]);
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

	// Byte similarity of USA function i and the other build's bytes at `at`:
	// 2 * LCS / (len_a + len_b), on at most LCS_CAP bytes of each.
	private double similarity(int i, long at, long hi) {
		int la = Math.min(sEnd[i] - sStart[i], LCS_CAP);
		int lb = (int) Math.min(Math.min(la, hi - at), dstSize - at);
		if (la <= 0 || lb <= 0) {
			return 0;
		}
		int[] prev = new int[lb + 1], cur = new int[lb + 1];
		for (int x = 0; x < la; x++) {
			for (int y = 0; y < lb; y++) {
				cur[y + 1] = same(sStart[i] + x, (int) at + y) ? prev[y] + 1 : Math.max(prev[y + 1], cur[y]);
			}
			int[] t = prev;
			prev = cur;
			cur = t;
		}
		return 2.0 * prev[lb] / (la + lb);
	}

	// Indices of the longest strictly increasing subsequence of the matched values.
	private static boolean[] longestIncreasing(long[] v) {
		int n = v.length;
		int[] tails = new int[n], prev = new int[n];
		int len = 0;
		for (int i = 0; i < n; i++) {
			if (v[i] < 0) {
				continue;
			}
			int lo = 0, hi = len;
			while (lo < hi) {
				int mid = (lo + hi) >>> 1;
				if (v[tails[mid]] < v[i]) {
					lo = mid + 1;
				}
				else {
					hi = mid;
				}
			}
			prev[i] = lo > 0 ? tails[lo - 1] : -1;
			tails[lo] = i;
			if (lo == len) {
				len++;
			}
		}
		boolean[] keep = new boolean[n];
		for (int k = len > 0 ? tails[len - 1] : -1; k >= 0; k = prev[k]) {
			keep[k] = true;
		}
		return keep;
	}

	private static int funcEnd(Function f, Function next, int romSize) {
		AddressSetView body = f.getBody();
		long start = f.getEntryPoint().getOffset();
		long end = body.getNumAddresses() > 1 ? body.getMaxAddress().getOffset() + 1 : start + 2;
		if (next != null) {
			end = Math.min(end, next.getEntryPoint().getOffset());
		}
		end = Math.min(end, Math.min(start + MAX_FUNC_LEN, romSize));
		return (int) Math.max(end, start + 2);
	}

	// Finds USA bytes [start, start+len) in this build, closest to `expected` first.
	private long findNear(int start, int len, long expected, int radius) {
		for (int d = 0; d <= radius; d += 2) {
			if (matches(start, len, expected + d)) {
				return expected + d;
			}
			if (d != 0 && matches(start, len, expected - d)) {
				return expected - d;
			}
		}
		return -1;
	}

	// The only even offset in [lo, hi) where USA bytes [start, start+len) occur, or -1.
	private long findUnique(int start, int len, long lo, long hi) {
		long found = -1;
		for (long at = lo & ~1L; at + len <= Math.min(hi + len, dstSize) && at < hi; at += 2) {
			if (matches(start, len, at)) {
				if (found >= 0) {
					return -1;
				}
				found = at;
			}
		}
		return found;
	}

	private boolean matches(int start, int len, long at) {
		if (at < 0 || at + len > dstSize) {
			return false;
		}
		for (int i = 0; i < len; i++) {
			if (!same(start + i, (int) at + i)) {
				return false;
			}
		}
		return true;
	}

	// Bytes match if both are masked addresses or the raw bytes agree. The raw
	// check catches a longword masked on one side only because it straddles
	// the start of the function (e.g. 000D 48E7 after the previous one's end).
	private boolean same(int s, int d) {
		return srcRom[s] == dstRom[d] || srcRaw[s] == dstRaw[d];
	}

	private static long gramKey(byte[] b, int at) {
		long h = 1125899906842597L;
		for (int i = 0; i < GRAM; i++) {
			h = 31 * h + (b[at + i] & 0xFF);
		}
		return h;
	}

	private static int distinct(byte[] b, int at, int len) {
		Set<Byte> s = new HashSet<>();
		for (int i = 0; i < len; i++) {
			s.add(b[at + i]);
		}
		return s.size();
	}

	private static int romSize(Program program) {
		MemoryBlock rom = program.getMemory().getBlock(program.getAddressFactory().getDefaultAddressSpace().getAddress(0));
		return (int) rom.getSize();
	}

	private static byte[] readRom(Program program, int size) throws Exception {
		byte[] rom = new byte[size];
		program.getMemory().getBytes(program.getAddressFactory().getDefaultAddressSpace().getAddress(0), rom);
		return rom;
	}

	// Masks big-endian longwords that look like ROM or RAM addresses, so code
	// that has only moved compares equal.
	private static byte[] normalise(byte[] rom, int romEnd) {
		byte[] out = rom.clone();
		for (int i = 0; i + 4 <= rom.length; i += 2) {
			long v = ((rom[i] & 0xFFL) << 24) | ((rom[i + 1] & 0xFFL) << 16) | ((rom[i + 2] & 0xFFL) << 8) | (rom[i + 3] & 0xFFL);
			if ((v >= 0x200 && v < romEnd) || (v >= 0xFF0000 && v <= 0xFFFFFF)) {
				out[i] = out[i + 1] = out[i + 2] = out[i + 3] = (byte) 0xAA;
			}
		}
		return out;
	}
}
