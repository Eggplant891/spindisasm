# Regional builds and prototypes

How the other known builds of Sonic Spinball relate to the USA build that this
disassembly reproduces, and how the USA analysis was carried over to them.
Measured November 2026.

- **Europe:** see also [eu_vs_usa_differences.md](eu_vs_usa_differences.md), which lists every code and data change.
- **Aug 1993 prototype:** see also [august_1993_prototype_notes.txt](august_1993_prototype_notes.txt).
- **1993 prototypes in Ghidra:** see [prototype_ghidra_port.md](prototype_ghidra_port.md) for what ported and what didn't.

## The ROMs

| Build | File | Size | SHA-1 |
|---|---|---|---|
| USA (this disassembly) | `bin/spinball.bin` from `bash build.sh spinball` | 0x100000 | `24bf6342b98c09775089c9f39cfb2f6fbe7806f7` |
| Europe | `sonicspintool/roms/original/Sonic The Hedgehog Spinball (Europe).zip` | 0x100000 | `f61a568314133b60de82ac162b5b52473adc9e1c` |
| Sep 17 1993 prototype | `sonicspintool/roms/prototype/Sonic Spinball (Sep 17, 1993 prototype).md` | 0x100000 | `1b17e659f8a18656c36b8e26cc997c0d8312761b` |
| Sep 22 1993 build | `sonicspintool/roms/prototype/Sonic the Hedgehog Spinball (Sep 22, 1993 build).bin` | 0x100000 | `dffa4d4a996c9bf757c48584b933e16944eff86c` |
| Aug 1993 prototype | `sonicspintool/roms/prototype/Sonic the Hedgehog Spinball (Aug 1993 prototype).md` (same file as `Sonic Spinball (Beta).gen`) | 0x140000 | `b426457e5b440ed33ee1756bc6dad2bdcd0c0d9f` |

The Sep 22 build is the retail USA ROM except the last 32 bytes, which hold `SegaChannel` (XORed with `$A5`) instead of `$FF` padding.

The Oct 19 1993 dump (five byte-split 128 KB EPROMs) is incomplete: its code half is missing. The Mar–May 1994 prototypes in the same folder are Game Gear ROMs. See [prototype_ghidra_port.md](prototype_ghidra_port.md#not-ported).

Don't use `sonicspintool/roms/original/Sonic_Spinball_Aug_1993_Prototype_Modded.bin` as a reference. It's a hack of the Aug prototype, 0x1050D8 bytes long.

The JP and alternate-music USA hashes are in [rom_hashes.txt](rom_hashes.txt). They haven't been compared yet.

## How close each build is to the USA code

Each USA function (the `S U B R O U T I N E` markers in the listing, code region 0xD3D4C–0xFFB10, 485 functions, 0x2BDC4 bytes) was looked up in the other ROM with absolute ROM/RAM addresses masked out:

| Build | Identical | ≥90% | 70–90% | below 70% / not found |
|---|---|---|---|---|
| Europe | 467 fns (74% of bytes) | 16 (25.5%) | 1 | 1 |
| Sep 17 1993 | 407 (31%) | 74 (68%) | 1 | 3 |
| Aug 1993 | 243 (11%) | 74 (17%) | 78 (51%) | 90 (21%) |

- **Europe** is the USA code with about 15 functions changed (bug fixes and tuning). The code sits 0x670–0x728 bytes earlier than in the USA build, because the GEMS music data before it shrank. A region-conditional build from one asm source looks realistic.
- **Sep 17 1993** is a PAL prototype (header region `E`) and almost the retail code. The code sits about 0x4BC–0x558 bytes earlier. Some of its code differences from the USA may be EU changes; they haven't been compared with the EU build.
- **Sep 22 1993** is the retail code, byte for byte (see above).
- **Aug 1993** has mostly the same link order, but its code sits later in the ROM (+0x1F00 to +0x4A00) and many gameplay, menu and main-loop functions were rewritten. GEMS, the VDP helpers, the sequencer and the maths/libc code are stable. Going through the September builds doesn't help: they're no closer to Aug than the USA build is, so the big rewrite happened between Aug and Sep.

To re-run the comparison:

```
python3 tools/rom_compare/compare_builds.py functions bin/spinball.bin <other ROM> output/spinball.lst
```

## The Europe build in Ghidra

The Ghidra project (`ghidra/spinball_decompile.gpr`) contains `Sonic The Hedgehog Spinball (Europe).md`, now fully set up:

- **Program setup:** the same memory map as `sbbuilt.bin` (rom, Z80, VDP, IO, RAM blocks) and the `mcc68k` compiler spec.
- **Functions:** all 487, with the USA names. `RunPlayerSurfaceCollisions` and `RunPlayerCollisionOnMultiTileSprite` were matched by hand: they're the same functions compiled with a different register allocation.
- **Ported from the USA:** signatures, plate and instruction comments, local variables (for same-size functions), ROM data labels and types (carried to the moved data by following references), and RAM/hardware labels with their enum types. Decompiles match the USA's.
- **Version Tracking:** a session `USA_to_EU` (source `sbbuilt.bin`) holds the accepted matches.

### Porting further USA changes, or another build

Use the three scripts in `ghidra_scripts/`. Run them from Ghidra's Script Manager with the target program focused, or headless (see [prototype_ghidra_port.md](prototype_ghidra_port.md#re-running)). All are safe to re-run.

1. **`SetupBuildFromUSA.java`** gives a fresh import the `sbbuilt.bin` memory map and the `mcc68k` compiler spec. Run it before auto-analysis.
2. **`PortFunctionsFromUSA.java`** finds each `sbbuilt.bin` function in the current program, then disassembles it, creates the function with a real body and gives it the USA name. It tries masked-byte matching first: exact, then the first 16 bytes, then gram voting with an LCS similarity check (in order, then anywhere in the ROM). Last, it follows calls from matched functions. Non-exact matches are tagged `USA_PREFIX`, `USA_FUZZY` or `USA_CALLSITE`. Pass a file name as the script argument for a per-function report. Run on `sbbuilt.bin` itself, it only repairs function bodies that are a single address.
3. **`PortSymbolsFromUSA.java`** copies signatures (except to fuzzy/callsite matches), comments, locals, ROM data labels and types, and RAM/hardware labels. It never overwrites existing user-defined names or types.

Results for the 1993 builds: Sep 22 487/487, Sep 17 486/487, Aug 394/487 functions.

### GhidraMCP limits

These apply when driving Ghidra from an agent:

- `functions create` gives the new function a one-address body. Never delete and recreate a function through the MCP; use the scripts above.
- The MCP can't disassemble, add memory blocks or change the compiler spec.
- VT `apply_all_markup` skips signatures whose parameter count differs from the destination's, even with REPLACE. Single-match `apply_markup` works.
- `batch_operations` can't contain `vt_operations`.
- `project undo` uses Ghidra's undo stack, which every session shares. Don't use it.

## Europe vs USA in brief

Full details are in [eu_vs_usa_differences.md](eu_vs_usa_differences.md).

- **Code:**
  - The collision-cell index is clamped with `& 0x7FF` in the Toxic Caves, Lava Powerhouse and The Machine collision code.
  - Object init no longer writes through a stale pointer (Toxic Caves, The Machine).
  - A loop overshoot in Toxic Caves is fixed, and a trigger that pointed at the wrong object entry is corrected.
  - Smaller logic fixes: score awards, a hit counter, the surface-snap side, the flipper hit window.
  - Tuning: two sound effects, a message time, an object's speed, extra RAM clearing on level init.
- **Data:**
  - GEMS music sequences (about 1.8 KB smaller), retimed for 50 Hz: see [the songs](eu_vs_usa_differences.md#the-songs-a-50-hz-retiming).
  - Collision data for Toxic Caves, Showdown and Lava Powerhouse.
  - Intro, Sega logo and main-menu sequence scripts.
  - One OSD typo ("MULTIPIER") and the header (region `E`, "SEGA MEGA DRIVE").
- **Compiler:** the changed functions also show different code generation (register allocation, merged stack pops), so the EU build may have used a different MCC68K version or settings for the C files it rebuilt.

To regenerate the lists (needs `cstool` from Capstone for `code`):

```
python3 tools/rom_compare/compare_builds.py regions bin/spinball.bin EU.md output/spinball.lst --json regions.json
python3 tools/rom_compare/compare_builds.py code    bin/spinball.bin EU.md output/spinball.lst --json regions.json
```

## GEMS banks in the 1993 builds

Each GEMS bank was compared with the USA one (November 2026):

| Build | Driver | Instruments | Envelopes | Sequences | Samples |
|---|---|---|---|---|---|
| Sep 22 1993 | same | same | same | same | same |
| Sep 17 1993 | same | same | same | differs | same |
| Aug 1993 | same | differs | same | differs | differs |

The banks that differ are extracted for reference. These files aren't part of the build:

- **Sequences:** `src/gems/sequences_sep17_1993.asm` + `src/gems/sep17_1993/`, and `src/gems/sequences_aug_1993.asm` + `src/gems/aug_1993/`. They're split per song with the same labels as the USA and EU banks, so they can be diffed song by song.
- **Aug instruments and samples:** `src/gems/aug_1993/instruments.asm`, `samples.asm` and `sample_NN.bin`.

Each generated file rebuilds the ROM's bytes exactly. To regenerate:

```
tools/gems/split_sequences.py --prototype sep17_1993 "<Sep 17 ROM>" "Sep 17 1993 prototype"
tools/gems/split_sequences.py --prototype aug_1993   "<Aug ROM>"    "Aug 1993 prototype"
tools/gems/extract_banks.py   aug_1993 "<Aug ROM>" "Aug 1993 prototype"   # instruments, samples
```

What the differences show:

- **Sep 17 is a PAL prototype** (its header region is `E`), so it has the 50 Hz song retiming. Of the 20 songs that differ from the USA, 11 are already identical to the EU release: `$00` `$04` `$08` `$09` `$0E` `$11` `$12` `$14` `$2C` `$5C` `$6F`. These include the faster tempos, for example song `$00` at 158 BPM against the USA's 132.
- **Sep 17's other changed songs** (`$02` `$07` `$0B` `$10` `$13` `$15` `$16` `$17`) differ from both the USA and EU banks: an earlier pass of the PAL retiming. `$25` still matches the USA; the EU release changed it later.
- **Aug** is an NTSC build with the USA tempos.
- **Aug sequences:** 11 songs exist only in Aug (`$05` `$0C` `$0D` `$1A` `$3D` `$52` `$57` `$5A` `$64` `$6C` `$72`), and 7 USA songs have no data in Aug (`$21` `$22` `$25`–`$28` `$4D`). Most other songs and sound effects differ slightly.
- **Aug instruments:** patches `$45`–`$48`, `$5C`, `$5D`, `$5F` and `$65`–`$69` are empty stubs (runs of `$63`), and patch `$64` differs.
- **Aug samples:** Aug has sample `$08` (3905 bytes), which the USA bank no longer has. The other 14 samples are identical.
- **Aug song `$00`'s drum glitch:** channel 6 plays DAC notes `$46` and `$4E` once each. Those select samples `$16` and `$1E`, past the 22-slot sample table, so the driver reads sample `$00`'s data as their headers and plays garbage. That's a GEMS data bug, present in the Aug ROM itself.

`spinball_modified.asm` can build with the Aug songs: set `PROTO_AUG_GEMS = 1`. Setting `FEATURE_AUG_GEMS_DAC_FIX = 1` as well uses `src/gems/sequences_aug_1993_fixed.asm`, where song `$00` has both notes replaced with `$3D` (`src/gems/aug_1993_fixed/seq_00.asm`). The instrument and sample banks stay the USA ones.

## SonicSpintool metadata for the Europe ROM

`tools/rom_compare/spintool_metadata.py` writes SonicSpintool's Europe metadata from the USA ROM, the Europe ROM and SonicSpintool's USA `metadata.json`:

```
python3 tools/rom_compare/spintool_metadata.py bin/spinball.bin <Europe ROM> \
    <spintool>/metadata/metadata.json <spintool>/metadata/metadata_eur.json \
    --version eur --source <spintool>
```

It maps the level data tables to `metadata_eur.json`. With `--source`, it also collects every USA ROM address SonicSpintool uses from its source and writes their Europe addresses, in three sets: `metadata_eur.json` (`rom_addresses`), `bonus_stage_eur.json` and `frontend_eur.json`. Each address is checked against the Europe ROM's bytes, following any pointers in them one level. Inside the intro and menu data the Europe build edited (`$9942C`–`$9990E`), the address map's anchors can mislead: a table there can match the Europe bytes at the wrong address, because absolute pointers can coincide while pointing at different data. So an offset that the address and the data its pointers lead to all share is preferred, and the tool reports where it overrides the address map.

With these files, SonicSpintool's title screen, Tails plane and bonus stage decoders give the same frames on the Europe ROM as on the USA one.

## Open questions

- What the RAM flags in the EU fixes are: `0xFF8426`, `0xFF848C`, `0xFFAB78`, `0xFF003E`, `0xFFEDAB`.
- The JP and alternate-music USA builds haven't been compared.
