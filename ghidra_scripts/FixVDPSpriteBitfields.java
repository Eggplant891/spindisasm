// Rebuilds the VDPSprite structure (one 8-byte VDP sprite table entry) with
// the bit positions from the Mega Drive VDP documentation, checks every field
// against a test entry, and only then replaces the existing VDPSprite.
//
//   +0 word  ------yy yyyyyyyy   y position (10 bits)
//   +2 byte  ----hhvv            width - 1 (2 bits), height - 1 (2 bits)
//   +3 byte  -lllllll            next sprite in the link list (7 bits)
//   +4 word  pccvhttt tttttttt   priority, palette line, vertical flip,
//                                horizontal flip, tile index (11 bits)
//   +6 word  -------x xxxxxxxx   x position (9 bits)
//
// Run it from the Script Manager in each program (sbbuilt.bin and the Europe
// ROM). Nothing changes if any field reads back wrong.
//
// @category Spinball
// @author spindisasm

import java.util.ArrayList;
import java.util.List;

import ghidra.app.script.GhidraScript;
import ghidra.docking.settings.SettingsImpl;
import ghidra.program.model.data.BitFieldDataType;
import ghidra.program.model.data.ByteDataType;
import ghidra.program.model.data.CategoryPath;
import ghidra.program.model.data.DataType;
import ghidra.program.model.data.DataTypeComponent;
import ghidra.program.model.data.DataTypeConflictHandler;
import ghidra.program.model.data.DataTypeManager;
import ghidra.program.model.data.StructureDataType;
import ghidra.program.model.data.UnsignedShortDataType;
import ghidra.program.model.mem.ByteMemBufferImpl;
import ghidra.program.model.scalar.Scalar;

public class FixVDPSpriteBitfields extends GhidraScript {

	private record Field(String name, int offset, int width, int bit, int bits, DataType base,
			String comment, long expected) {
	}

	// A test entry with every unused bit set, so a field that reads a wrong bit
	// shows up: y $1AB, 3x2 tiles, link $55, priority, palette 2, vertical
	// flip, tile $5A5, x $123.
	private static final byte[] TEST = { (byte) 0xFD, (byte) 0xAB, (byte) 0xF9, (byte) 0xD5,
		(byte) 0xD5, (byte) 0xA5, (byte) 0xFF, (byte) 0x23 };

	@Override
	protected void run() throws Exception {
		DataType ushort = UnsignedShortDataType.dataType;
		DataType byteType = ByteDataType.dataType;
		// offset, storage bytes, bit offset from the storage unit's least
		// significant bit, bits
		Field[] fields = {
			new Field("vertical_position", 0, 2, 0, 10, ushort, "Screen y + 128", 0x1AB),
			new Field("hsize", 2, 1, 2, 2, byteType, "Width in tiles - 1", 2),
			new Field("vsize", 2, 1, 0, 2, byteType, "Height in tiles - 1", 1),
			new Field("next_sprite", 3, 1, 0, 7, byteType,
				"Link to the next sprite (0 ends the list)", 0x55),
			new Field("high_priority", 4, 2, 15, 1, ushort, null, 1),
			new Field("palette_line", 4, 2, 13, 2, ushort, null, 2),
			new Field("vertical_flip", 4, 2, 12, 1, ushort, null, 1),
			new Field("horizontal_flip", 4, 2, 11, 1, ushort, null, 0),
			new Field("vram_tile_index", 4, 2, 0, 11, ushort, "First tile, VRAM address / 32", 0x5A5),
			new Field("horizontal_position", 6, 2, 0, 9, ushort, "Screen x + 128", 0x123),
		};

		DataTypeManager dtm = currentProgram.getDataTypeManager();
		DataType existing = dtm.getDataType(CategoryPath.ROOT, "VDPSprite");
		if (existing == null) {
			printerr("No /VDPSprite in this program");
			return;
		}
		if (existing instanceof ghidra.program.model.data.Structure old) {
			println("The current VDPSprite reads the test entry as:");
			for (DataTypeComponent component : old.getDefinedComponents()) {
				println(String.format("  %-20s = %s", component.getFieldName(),
					readField(component)));
			}
		}

		StructureDataType struct = new StructureDataType(CategoryPath.ROOT, "VDPSprite", 8, dtm);
		struct.setPackingEnabled(false);
		for (Field f : fields) {
			struct.insertBitFieldAt(f.offset, f.width, f.bit, f.base, f.bits, f.name, f.comment);
		}
		struct.setDescription("One VDP sprite table entry (8 bytes, big-endian)");

		List<String> failures = new ArrayList<>();
		for (DataTypeComponent component : struct.getDefinedComponents()) {
			Field f = null;
			for (Field candidate : fields) {
				if (candidate.name.equals(component.getFieldName())) {
					f = candidate;
				}
			}
			byte[] bytes = new byte[TEST.length - component.getOffset()];
			System.arraycopy(TEST, component.getOffset(), bytes, 0, bytes.length);
			ByteMemBufferImpl buffer =
				new ByteMemBufferImpl(currentProgram.getMinAddress(), bytes, true);
			BitFieldDataType bitField = (BitFieldDataType) component.getDataType();
			Object value = bitField.getValue(buffer, new SettingsImpl(), component.getLength());
			long read = value instanceof Scalar s ? s.getUnsignedValue()
					: Long.parseLong(value.toString());
			println(String.format("%-20s +%d bit %2d width %2d = $%X", f.name,
				component.getOffset(), bitField.getBitOffset(), bitField.getBitSize(), read));
			if (read != f.expected) {
				failures.add(String.format("%s read $%X, expected $%X", f.name, read, f.expected));
			}
		}

		if (!failures.isEmpty()) {
			printerr("VDPSprite left unchanged:\n  " + String.join("\n  ", failures));
			return;
		}
		dtm.addDataType(struct, DataTypeConflictHandler.REPLACE_HANDLER);
		println("VDPSprite replaced: every field matched the test entry");
	}

	private String readField(DataTypeComponent component) {
		byte[] bytes = new byte[TEST.length - component.getOffset()];
		System.arraycopy(TEST, component.getOffset(), bytes, 0, bytes.length);
		ByteMemBufferImpl buffer = new ByteMemBufferImpl(currentProgram.getMinAddress(), bytes, true);
		Object value = component.getDataType().getValue(buffer, new SettingsImpl(),
			component.getLength());
		if (value instanceof Scalar s) {
			return String.format("$%X", s.getUnsignedValue());
		}
		return String.valueOf(value);
	}
}
