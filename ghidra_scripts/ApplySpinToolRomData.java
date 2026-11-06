// Applies the ROM data layouts used by sonicspintool (spintool::rom) to the
// level data in the USA Sonic Spinball ROM: ring, game object and flipper
// instance arrays, animated object definitions, collision splines, and the
// spline / game object / animated object culling tables.
//
// Safe to re-run: existing data in each target range is replaced.
//
// @category Spinball
// @author spindisasm

import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.data.*;
import ghidra.program.model.mem.Memory;
import ghidra.program.model.symbol.SourceType;
import ghidra.program.model.symbol.SymbolTable;

import java.util.TreeSet;

public class ApplySpinToolRomData extends GhidraScript {

	private static final String[] LEVELS = { "toxic_caves", "lava_powerhouse", "the_machine", "showdown" };

	// LevelDataTableOffsets (sonicspintool/redist/rom/rom_asset_definitions.h)
	private static final long COLLISION_DATA_TERRAIN = 0xBFC40; // Ptr32[4] -> spline culling tables
	private static final long CAMERA_ACTIVATION_SECTOR_ANIM_OBJ_IDS = 0xBFD14; // Ptr32[4] -> anim obj culling tables
	private static final long FLIPPER_DATA = 0xC08BE; // Ptr32[4] -> FlipperInstance[]
	private static final long FLIPPER_COUNT = 0xC08EE; // Uint16[4]

	private static final long[][] RING_INSTANCES = { { 0xC3854, 0x3A }, { 0xC1D70, 0x43 }, { 0xC60B2, 0x51 }, { 0xC49CC, 0x3E } };
	private static final long[][] OBJECT_INSTANCES = { { 0xC39B0, 0xAD }, { 0xC1F02, 0xD3 }, { 0xC6298, 0x9E }, { 0xC4B40, 0xBA } };
	private static final long[] GAME_OBJ_CULLING_TABLES = { 0xC326E, 0xC1764, 0xC5B9C }; // Showdown has none

	private static final int SPLINE_CELLS = 256; // 16x16 grid of 128px cells
	private static final int GAME_OBJ_CELLS = 256; // 16x16 grid of 128px cells
	private static final int ANIM_OBJ_CELLS = 48; // 6x8 grid of 0x168 x 0x108 cells
	private static final int GAME_OBJ_DEF_SIZE = 0x14;

	private Memory mem;
	private DataTypeManager dtm;
	private int defined = 0;

	@Override
	protected void run() throws Exception {
		mem = currentProgram.getMemory();
		dtm = currentProgram.getDataTypeManager();

		DataType ring = requireType("/GameObjects/RingDefinition");
		DataType gameObj = requireType("/GameObjects/GameObjectDefinition");
		DataType flipper = requireType("/FlipperInstance");
		DataType animObjDef = requireType("/AnimObjDef");
		DataType spline = requireType("/Collision/CollisionSpline");
		DataType u8 = ByteDataType.dataType;
		DataType u16 = UnsignedShortDataType.dataType;

		TreeSet<Long> animDefs = new TreeSet<>();
		TreeSet<Long> objSplines = new TreeSet<>();

		for (int level = 0; level < 4; ++level) {
			String name = LEVELS[level];

			long ringBase = RING_INSTANCES[level][0];
			define(ringBase, new ArrayDataType(ring, (int) RING_INSTANCES[level][1], ring.getLength()));
			label(ringBase, "rom_level_data_rings_" + name);

			long objBase = OBJECT_INSTANCES[level][0];
			int objCount = (int) OBJECT_INSTANCES[level][1];
			define(objBase, new ArrayDataType(gameObj, objCount, gameObj.getLength()));
			label(objBase, "rom_level_data_object_defs_" + name);
			for (int i = 0; i < objCount; ++i) {
				long rec = objBase + (long) i * GAME_OBJ_DEF_SIZE;
				long animDef = u32(rec + 10);
				long collision = u32(rec + 14);
				if (animDef != 0)
					animDefs.add(animDef);
				if (collision != 0)
					objSplines.add(collision);
			}

			long flipperBase = u32(FLIPPER_DATA + 4L * level);
			int flipperCount = u16(FLIPPER_COUNT + 2L * level);
			define(flipperBase, new ArrayDataType(flipper, flipperCount, flipper.getLength()));
			label(flipperBase, "rom_level_data_flippers_" + name);

			long splineTable = u32(COLLISION_DATA_TERRAIN + 4L * level);
			label(splineTable, "rom_level_data_collision_data_" + name);
			applyCullingTable(splineTable, SPLINE_CELLS, true, u16, spline);

			if (level < GAME_OBJ_CULLING_TABLES.length) {
				long goTable = GAME_OBJ_CULLING_TABLES[level];
				label(goTable, "rom_level_data_collision_tile_objects_" + name);
				applyCullingTable(goTable, GAME_OBJ_CELLS, true, u16, u16);
			}

			long aoTable = u32(CAMERA_ACTIVATION_SECTOR_ANIM_OBJ_IDS + 4L * level);
			label(aoTable, "rom_level_data_camera_sector_data_" + name);
			applyCullingTable(aoTable, ANIM_OBJ_CELLS, false, u8, u8);
		}

		for (long a : animDefs)
			define(a, animObjDef);
		for (long a : objSplines)
			define(a, spline);

		println("ApplySpinToolRomData: defined " + defined + " data items (" + animDefs.size()
				+ " AnimObjDef, " + objSplines.size() + " object CollisionSpline)");
	}

	// Header of per-cell jump offsets, then each cell is { count, item[count] }.
	// Word tables store offsets in words; byte tables store offsets in bytes.
	// The last cell is never read by the game or sonicspintool.
	private void applyCullingTable(long table, int cells, boolean wordTable, DataType countType, DataType itemType)
			throws Exception {
		DataType headerItem = wordTable ? UnsignedShortDataType.dataType : ByteDataType.dataType;
		define(table, new ArrayDataType(headerItem, cells, headerItem.getLength()));

		TreeSet<Long> cellAddrs = new TreeSet<>();
		for (int c = 0; c < cells - 1; ++c) {
			long jump = wordTable ? u16(table + 2L * c) * 2L : u8(table + c);
			cellAddrs.add(table + jump);
		}
		for (long cell : cellAddrs) {
			int count = wordTable ? u16(cell) : u8(cell);
			define(cell, countType);
			if (count > 0)
				define(cell + countType.getLength(), new ArrayDataType(itemType, count, itemType.getLength()));
		}
	}

	private DataType requireType(String path) throws Exception {
		DataType dt = dtm.getDataType(path);
		if (dt == null)
			throw new Exception("Missing data type " + path);
		return dt;
	}

	private void define(long offset, DataType dt) throws Exception {
		Address a = toAddr(offset);
		DataUtilities.createData(currentProgram, a, dt, -1, DataUtilities.ClearDataMode.CLEAR_ALL_CONFLICT_DATA);
		++defined;
	}

	private void label(long offset, String name) throws Exception {
		SymbolTable st = currentProgram.getSymbolTable();
		Address a = toAddr(offset);
		if (st.getGlobalSymbols(name).isEmpty())
			st.createLabel(a, name, SourceType.USER_DEFINED).setPrimary();
	}

	private int u8(long offset) throws Exception {
		return mem.getByte(toAddr(offset)) & 0xFF;
	}

	private int u16(long offset) throws Exception {
		return mem.getShort(toAddr(offset)) & 0xFFFF;
	}

	private long u32(long offset) throws Exception {
		return mem.getInt(toAddr(offset)) & 0xFFFFFFFFL;
	}
}
