# Europe vs USA ROM differences

Europe ROM: SHA-1 `f61a568314133b60de82ac162b5b52473adc9e1c`. USA ROM: SHA-1 `24bf6342b98c09775089c9f39cfb2f6fbe7806f7`.
Addresses are given as USA → EU. Function names are the Ghidra (`sbbuilt.bin`) names; a few differ from the asm labels.

For how the Europe build relates to the other builds, and how it's set up in Ghidra, see [regional_builds.md](regional_builds.md).

## How this was found

`tools/rom_compare/compare_builds.py regions` and `code` reproduce these steps.

1. **Address map.** Every non-trivial 16-byte block of the USA ROM that occurs exactly once in the EU ROM is an anchor. The longest increasing run of anchors (366k of them) gives a USA → EU address map for the whole ROM.
2. **Relocations removed.** A difference counts as relocation, not a change, when it is:
   - a 32-bit ROM address that maps to the EU value;
   - a 16-bit `bcc.w`, `(d16,PC)` or jump-table displacement whose targets map to each other;
   - an 8-bit `bcc.s` displacement whose targets map to each other.
3. **Changed regions.** What remains after that are the real changes. Code regions were disassembled on both sides with `cstool` and diffed with addresses mapped. Each change was then read in the Ghidra decompile and the asm listing.

Most of the code moves 0x670–0x728 bytes earlier in EU, because data before it shrank (mainly the GEMS sequences). Only about 15 functions actually changed.

## Code changes

### Bug fixes

| Function (USA → EU) | USA | EU |
|---|---|---|
| `RunPlayerCollision_LavaPowerhouse` E5168 → E4AA8, `RunPlayerCollision_ToxicCaves` E65DC → E5F42, `RunPlayerCollision_TheMachine` F148E → F0E00 | The player's X/Y is sign-extended, then divided by 128 to index the 16×16 collision-cell grid. Out-of-range positions read outside the grid. | `andi.l #$7FF` before the divide, so the index always stays inside the grid. Showdown's collision code is unchanged. |
| `ToxicCaves_InitialiseGameObjectsForLevel` E62C2 → E5C26, `TheMachine_InitialiseGameObjectsForLevel` F112A/F1142 → F0A98/F0AB2 | When an object isn't spawned (no animation def, or its slot is already used), it still falls into the code that sets flags through `a3`. At that point `a3` is a stale pointer from the previous object. | The branch skips that block. |
| `RunUpdate_ToxicCaves` DA686 → D9FA0 | A rise-by-2 step stops when `y == target + 0x20` (`bne`). It could step past the target and never stop. | Stops when `y >= target + 0x20` (`blt`). |
| `RunTriggerDetection_ToxicCaves` E8C36 → E85A4 | `a2 = 0xFF795C` | `a2 = 0xFF797E`, i.e. +0x22, the next entry in the object array. |
| `RunPlayerCollision_TheMachine` F235E → F1CDE | `if (++s_FFEDAB == 3)` → OSD message 0x30 | `if (++s_FFEDAB >= 3 && (s_FF8426 \|\| s_FF848C))`. Otherwise message 0x15 as before. |
| `RunPlayerCollision_LavaPowerhouse` E5FC4 → E5914 | Always `AwardScore(50000)` after messages 0x23/0x25/0x15 | Skipped when the object's state is ≥ 3 and the player is above it (`$28(a5) < $14(a2)`). |
| `RunPlayerSurfaceCollisions` DCEF2 → DC812 | Snap X = `s_FF0080 ± 14`, with the side chosen from the facing flag | The side is chosen by comparing the player's X (`$26(a2)`) with `s_FF0080`, so the player lands on the side they are actually on. |
| `RunFlipperCollision` DE298 → DDBB8 | `if (y > flipper_y) skip` | `if (y > flipper_y - 0x1C) skip`, a 28-pixel narrower vertical window. |
| `RunPlayerCollision_*` (Lava E54FE, Toxic E67CE/E6A42/E6E76, multi-tile E7478, Machine F1F3A) | `PlayerCollisionTest(player, seg, result_of_ResolveCollisionWithLineSegment)` | Passes a literal `1` once the result is non-zero. |

### Behaviour and tuning changes

| Function | Change |
|---|---|
| `LevelInitialise_AnimObjectActiveStates` D56E0 → D4FB8 | Also calls `Util_ZeroMemory(0xFFAB78, 0x40)`, clearing a 64-byte RAM block on level init. |
| `Level_InitialisePersistentVars_Common` D7AB8 → D73A2 | `DAT_00ff003e = (s_current_level == LEVEL_SHOWDOWN) ? 0xFFFF : 0`. USA always sets 0. |
| `RunUpdate_ToxicCaves` DA5F0 → D9F08 | A curve-animated object sets its child's +4 to 100 when it starts, and also clears flag `$A(a2)` when it finishes. |
| `RunUpdate_ToxicCaves` DAB76 → DA490 | Sound `SFX_HEAVY_METAL_COLLIDE` (0x35) → `SFX_BIG_OBJECT_DESTROYED` (0x6A). |
| `RunUpdate_LavaPowerhouse` E22C6 → E1BF2 | The end of a curve animation plays animation 0x12 on the object (`AnimObj_PlayAnimation(obj, 0x12, 1)`) instead of setting flag 0x8000. It also sets `bbox_height = 0x50` at an earlier step. |
| `RunUpdate_TheMachine` EE24E/EE2D2 → EDBBC/EDC40 | An object's X/Y step goes from ±4 to ±6 per frame. |
| `Level_TriggerOSDMessage` E03CE → DFCFA | "QUICK, JUMP INSIDE!" display time 0x1E → 0x0F. |
| `Level_TriggerOSDMessage` E0FCE → E08FA | "GET THE OTHER ONE!" sound `SFX_BIG_OBJECT_DESTROYED` (0x6A) → `SFX_ERUPTION_BONUS` (0x6B). |
| `Level_TriggerOSDMessage` E07E4 → E0110 | "** TOTAL ACTION **" was shown only when a flag (`d3`) was set. EU always shows it, calling `OSD_ClearMessageQueue` first. |

### Code-generation differences only

These don't change behaviour.
- **Register allocation:** the changed functions often use different registers or a different stack frame (e.g. `RunPlayerCollisionOnMultiTileSprite` saves `d2-d4` instead of `d2-d6`). Code that jumps into these functions has to follow that: see [Registers in the recompiled functions](#registers-in-the-recompiled-functions-and-the-optimisations).
- **Stack pops:** `Level_TriggerOSDMessage` merges stack pops (`lea $C` + `lea $18` → `lea $24`) and duplicates a tail instead of branching into it. That's the deferred-pop behaviour the MCC68K matching notes attribute to a different compiler version, so the changed C files may have been rebuilt with different compiler settings.
- **Branch promotion:** many `bcc.s` became `bcc.w` because code between branch and target grew.
- **Intro and cutscene code** (F2xxx–F5xxx) differs only in pointers into resized data.

## Building the EU ROM

`bash build.sh spinball_eu` builds `bin/spinball_eu.bin`, which is the Europe ROM byte for byte (SHA-1 `f61a5683…`). It comes from the USA source with two sets of switches.

### Code: `REGION_EU_CODE`

The code changes are switches in `spinball.asm` and `src/`:

```
                if REGION_EU_CODE
                <the EU instructions>
                else
                <the USA instructions>
                endc
```

`spinball_eu.asm` sets `REGION_EU_CODE = 1` and includes `spinball.asm`. Each file that has switches starts with `feature_default REGION_EU_CODE`, so the flag is 0 in `spinball.asm` and `spinball_modified.asm`, and those ROMs are unchanged.

The switches cover every changed instruction in the EU recompile, not only the behaviour changes in the tables above. That includes the register allocation, merged stack pops and branch promotions that came with them, so each EU function assembles byte for byte as in the EU ROM. Labels named `eu_XXXXXX` mark branch targets that only exist in the EU code, by their EU ROM address.

The switches were generated by `tools/rom_compare/eu_code_switch.py` from the USA and EU ROMs and the USA listing. It aligns each changed function's disassembly, converts the changed EU instructions to asm68k syntax with EU ROM addresses turned back into USA labels, and wraps the matching USA lines. Run it on a clean tree against a fresh `output/spinball.lst`, with `--apply` to write the switches (without it, it prints them).

Checks:
- `spinball.bin` is still SHA-1 `24bf6342…`, and `spinball_modified.bin` builds unchanged.
- `compare_builds.py functions bin/spinball_eu.bin <EU ROM> output/spinball_eu.lst` reports all 483 functions identical, with absolute addresses masked.
- Every absolute ROM address in the EU build's code maps to the address the EU ROM uses, except 13 references into the intro data that the EU build resized (`$99906`–`$9BCC6`). Those are data changes, which `REGION_EU_CODE` does not cover.

The generator skipped `RunTriggerDetection_ToxicCaves` at first, because its only change is a RAM address (`$FF795C` → `$FF797E`) and its masked comparison hid RAM addresses too. That switch was added by hand, and the generator now masks only ROM addresses.

#### Registers in the recompiled functions, and the optimisations

The EU recompile often keeps a function's values in different registers or stack slots. Optimisations in `spinball_modified.asm` that replace part of such a function and jump back into it must leave the same values where the EU code expects them. With `REGION_EU_CODE` they otherwise freeze or corrupt state. Toxic Caves froze at the first mud launcher, and Lava Powerhouse read from unmapped `$900198`.

These are the known differences. `src/opt/opt_end.asm` maps them with register aliases (`equr`/`equ`) under `if REGION_EU_CODE`.

| Function (optimisation) | Value | USA | EU |
|---|---|---|---|
| `RunPlayerCollision_ToxicCaves` (`OPT_TC_COLLISION_LOOPS`) | box x0 / x1 | `d2` / `d4` | `d2` / `d3` |
| | box y0 / y1 | `d3` / `d5` | `d5` / `d4` |
| | ball box left / right / top / bottom | `-$10` / `-$C` / `-$E` / `-$A(a6)` | `-$E` / `-$A` / `-$C` / `-$8(a6)` |
| | loop 1 count | `-4(a6)` (`var_4`) | `d7` |
| `RunPlayerCollision_LavaPowerhouse` (`OPT_LP_COLLISION_LOOP`, `OPT_LP_RADIAL_LOOP`) | box x0 / x1 | `d2` / `d3` | `d2` / `d6` |
| | box y0 / y1 | `d6` / `d5` | `d5` / `d4` |
| | loop index | `d4` | `d3` |
| | ball box, count, list pointer | `var_12`/`var_E`/`var_10`/`var_C`, `d7`, `a4` | the same |

The Machine's collision loops (`OPT_TM_COLLISION_LOOPS`), the level object loops and handlers, and `OPT_TM_VISIBILITY` behave the same with EU code. They were checked with the comparison below.

When an optimisation misbehaves only with `REGION_EU_CODE`:
- **Bisect:** turn off one `OPT_*` flag at a time on top of `REGION_EU_CODE = 1`.
- **Find the instruction:** the patched blastem prints the PC with "Machine freeze due to unmapped read", and its watch log records the writing PC.
- **Compare the switches:** in the function the optimisation hooks into, read the `if REGION_EU_CODE` blocks next to the hook and its return labels, and note which registers and `(a6)` slots each version uses.
- **Check for exactness:** build EU code with only `OPT_DEMO_TIMING` and EU code with all the optimisations. Run the attract demo in each level (temporarily change `clr.w d3` to `moveq #level,d3` in `src/main_menu/start_game.asm`). Compare their write logs for `$FF5754`–`$FF57FF` (camera and player data). They should match write for write.

### Data: `REGION_EU_DATA`

The data changes are 25 switches, mostly in `src/spinball_data.asm` (one of them, with its EU and USA copies, in `src/frontend/data/`), plus the GEMS switch below: `if REGION_EU_DATA`, the EU ROM's bytes for the span (as `dc.b`), `else`, the USA lines. Labels inside a span that code outside the spans refers to are defined in the EU bytes at their EU addresses, and the pointers in the EU bytes are labels too (see below), so `REGION_EU_DATA` works with either build's code. The end of the ROM is also switched: the EU ROM pads with `$FF` to 1 MB from the end of its smaller code.

The switches were generated by `tools/rom_compare/eu_data_switch.py`, in two passes:
1. `regions`: on a build with only `REGION_EU_CODE`, the data regions that really differ (relocated pointers discounted), each widened to whole source lines that start in unchanged data.
2. `direct`: on the full build, once its layout matches the EU ROM, any bytes that still differ at the same address. Two collision bytes the first pass took for relocations needed this.

Matching the EU layout needed fixes to the shared source first. They assemble to the same USA ROM, and they make the data relocatable, so the modified build benefits too:
- **Alignment.** IDA wrote 3,075 padding runs in the data as `align` directives. Those pad to a different length once the data before them moves, so they are now the fixed `dcb.b n,0` they assemble to in the USA ROM.
- **Pointers written as numbers.** About 1,600 code and data addresses in the data (animation callbacks, for example) were raw numbers, so they did not follow the code when it moved. `tools/rom_compare/eu_symbolise.py` turned them into labels, with new `loc_`/`unk_` labels where needed. A pointer split across two source lines is written as byte expressions of its label.
- **Numbers written as labels.** About 1,000 values that IDA took for addresses (`#byte_A0000` for the 16.16 value 10.0, pixel data such as `dc.l byte_FFFFF`) are numbers again. The EU ROM keeps them unchanged.

**Pointers inside the switches.** The generator writes the EU side of each switch as raw bytes, so any pointer in it was frozen at its EU ROM address. With `REGION_EU_DATA` alone, the data then sits at different addresses, and the boot froze reading the main menu sequences. `tools/rom_compare/eu_data_relocate.py` (run on the listing of a full EU build) writes those pointers as labels: a 4-byte value counts as a pointer when it is the EU address of a label that the USA side of the same switch points at. It wrote 1,177, including the vector table and the menu, intro and Sega logo sequences. Run it again after regenerating the switches.

That needed the USA side of the menu-sequence switch (`$99404`–`$9BD04`) fixed first: IDA had left about 950 pointers there as numbers (`dc.l $BE4A0000, $99430, 9, …`, sprite piece records with a 4-byte pointer and a flags word). They never showed up in an EU build, because the EU build skips the USA side, but they break as soon as anything before `$99430` changes size. That side is now a byte stream like the EU side, with `dc.l label` for each pointer and 88 new labels (defined on both sides). A value counted as a pointer only when the EU ROM moves it with the relocation, so 117 label references there that the EU ROM keeps unchanged are bytes again (palette words and flags such as `dword_E94+$2C` = `$EC0`, and 16.16 values); `byte_99999`, which sat inside a pointer, is the number `$99999` in the sprite data that used it.

Checked by a shift test (`$40` bytes inserted before `cstart`, every pointer must move by `$40`) and in blastem: with `REGION_EU_DATA` alone, the main menu's VRAM and palettes match the EU ROM's, and each GEMS mix matches its reference build apart from the moved addresses.

`eu_symbolise.py` works from the differences that remain in a full EU build, so the process is: generate the data switches, build, symbolise from the build, restore the source without data switches, and generate again, until only real data differences remain.

### Music: `REGION_EU_GEMS`

Of the five GEMS banks only the sequence bank (the songs) differs; the Z80 driver, instruments, envelopes and samples are byte-identical. The two sequence banks, `src/gems/sequences_usa.asm` and `src/gems/sequences_eu.asm` (each including one file per song), are picked by `REGION_EU_GEMS`. It follows `REGION_EU_DATA` unless it is set before `spinball.asm` is included.

The banks hold offsets, not ROM addresses (the samples bank is the same bytes at a different address in each ROM), so either songs bank works with either build's code. For example, `REGION_EU_GEMS = 1` alone gives the USA game with the EU music, and setting it to 0 in `spinball_eu.asm` gives the EU game with the USA music. Neither mixed build updates the header checksum, but the game doesn't check it. The USA game with the EU songs comes out `$772` bytes short of 1 MB, because the USA padding is a fixed length.

Sixteen labels that IDA had put inside the USA songs bank (`unk_B0000`, `byte_B000A`, `dword_B000C` and others) were really numbers used elsewhere: 16.16 values in `cmpi.l #$B0000`, music IDs in `rom_level_data_music_id_array`, and sprite data. They sit at the same addresses in both ROMs. They are now written as numbers, so nothing outside the bank refers into it. The data generator had also given the EU bank fake labels to keep them lining up.

With all of them: `spinball_eu.bin` matches the Europe ROM's SHA-1, `spinball.bin` is still `24bf6342…`, and `spinball_modified.bin` builds unchanged.

#### The songs: a 50 Hz retiming

The EU songs were sped up by 6/5 so they play at the right speed on a 50 Hz console. The Sep 17 1993 prototype already has these faster tempos, and several of its songs are identical to the EU ones; see [regional_builds.md](regional_builds.md#gems-banks-in-the-1993-builds). The GEMS Z80 driver's only clock is the VBlank interrupt (60 Hz NTSC, 50 Hz PAL), so on PAL everything runs at 5/6 speed.

The facts below come from the GEMS 2 driver source in the Segapede tree (`segapede/SEGAPEDE/ASM/Z80.22`: `seqcmdloop`, the `seq*` handlers, `CHECKTICK`, `SETTEMPO`). Spinball's driver has the same code (`CHECKTICK` is at Z80 `$0041`).

- **Sequence bytes:**
  - `$00`–`$5F` are notes and `$60`–`$72` are commands.
  - `$80`–`$BF` set the duration and `$C0`–`$FF` set the delay. Each byte carries 6 bits, and consecutive bytes join, high bits first.
  - Both settings are sticky: every note, and most commands, waits the current delay.
- **Command argument counts:** `$61`–`$62` 1, `$63` 0, `$64` 1 (loop start, 127 = endless), `$65` 0 (loop end), `$66`–`$6B` 1, `$6C` 2, `$6D` 0, `$6E` 1, `$6F` 2, `$70` 2, `$71` 3, `$72` 2.
- **`$68` sets the tempo:** BPM = value + 40. The tempo is global, so a song without its own `$68` runs at whatever tempo was last set. `$22`, the boss explosions, is one: it fires sounds `$6A`/`$6B` on tempo-based delays during the boss music, song `$04`.
- **`$6D` puts a channel on the sfx timebase:** it counts raw frame ticks and ignores the tempo.

Each song is in its own file, `src/gems/usa/seq_NN.asm` and `src/gems/eu/seq_NN.asm`, where NN is the song ID in hex. The labels are the same in both regions, so diffing a song's two files shows the EU changes. The bank files hold the offset and channel tables as `gems_offset` label offsets. `tools/gems/split_sequences.py` regenerates all of it from built ROMs.

66 of the 86 songs with data are the same in both regions. The EU build sped up the others in one of two ways:

| How | Songs | EU change |
|---|---|---|
| Tempo raised by 6/5, notes and timing unchanged | `$00` `$04` `$08` `$09` `$0B` `$14` | 132→158, 98→118, 132→158, 137→164, 125→150, 120→140 BPM |
| Tempo raised, song also re-arranged | `$16` | 121→145 BPM, channels re-arranged |
| Delays and durations scaled, tempo kept | `$10` | ×5/6 exactly (150 BPM in both); ch4 drops one note |
| | `$07` (Lava Powerhouse) | ×0.734 rather than 5/6, 145→146 BPM: about 11% faster than a 6/5 retiming |
| | sfx timebase jingles `$0E` `$11` `$12` `$13` `$15` `$17` | about ×5/6 (see below) |
| Other | `$02` | re-arranged: half the notes, a third of the length, and a lower tempo (155→135 BPM) |
| | `$25`, `$2C`, `$5C`, `$6F` | no timing change: retrigger turned off, or (`$25`, which has no notes) two commands dropped |

In the jingles each delay was rounded on its own, so their channels drift apart by a few ticks. Some swing is also flattened: `$12` alternates 3- and 4-tick delays in USA, and EU makes them all 3.

Several of the timing-scaled songs also carry small non-timing edits: a sustain change in `$12`, patches, priorities, command order, and `$15` swaps two channels' contents.

#### Cross-region tempo (`gems_tempo_usa` / `gems_tempo_eu`)

The ten songs that set a tempo (`$00` `$02` `$04` `$07` `$08` `$09` `$0B` `$10` `$14` `$16`) write it with a macro. It scales the tempo when the bank's region and `REGION_EU_DATA` differ, rounded to the nearest BPM:

- a USA song in an EU build gets (value + 40) × 6/5 − 40;
- an EU song in a USA build gets (value + 40) × 5/6 − 40.

Each bank keeps its original value in its own region, so the USA and EU builds are unchanged. Only the tempo bytes change; the song contents stay as each bank has them.

For the tempo-only songs this lands exactly on the other region's tempo, with two exceptions:

- `$14`: EU rounded to 140 rather than 144, so the conversions give 117 and 144 instead of 120 and 140.
- `$02`: EU's 135 converts to 113, against USA's 155.

Limits:

- The sfx timebase jingles have no tempo, so they keep EU's faster timing in a USA-region build.
- `$07` and `$10` were sped up through their timing, so scaling their tempo as well makes them slower than USA: 122 and 125 BPM, against 145 and 150. Later songs without a tempo of their own inherit that.

Converting the jingles' timing was tried and dropped. Scaling each delay separately lets the channels drift apart. Taking each note's timing from the other region's song works, but it changes the song contents.

A driver-level alternative, not applied: patch `CHECKTICK` to skip one frame tick in six (or add one in every five frames for the other direction). The whole driver would then run at the other region's rate, and no song would need changing.

## Data changes

| USA range | Bytes (USA → EU) | What |
|---|---|---|
| 000100–0001F0 | — | Header: "SEGA GENESIS" → "SEGA MEGA DRIVE", checksum, region `U` → `E` |
| 04C626–04DEB6 | ~1.2 KB, +0x48 | `rom_level_data_collision_data_toxic_caves` |
| 064024–064B6A | ~0.8 KB, same size | `rom_level_data_collision_data_showdown` |
| 07B152–07BD84 | ~0.2 KB, same size | `rom_level_data_collision_data_lava_powerhouse` |
| 09942C–09990E | 1.1 KB → 1.1 KB | Data around `rom_intro_sega_logo_palette_question` and the start of `rom_anim_sequence_main_menu_entrance` |
| 099EA6–09A580 | 1.7 KB, +0x10 | `rom_anim_sequence_main_menu_exit` |
| 09AE74–09B11E | 682 B, same size | `rom_intro_sequences_begin` |
| 09B4B8–09B64C | 404 B, same size | `rom_sequence_sega_logo` |
| 09BC3C–09BCD2 | 132 B, same size | `rom_intro_sega_logo_sprites_question` / `rom_intro_sprite_array` |
| 0AB4F8–0AB85E | 870 → 868 B | Start of `rom_GEMS_Sequences` (just after the envelopes) |
| 0ACD34–0B38C6 | ~19 KB → ~17 KB | `rom_GEMS_Sequences`: music data. Several songs are rewritten and the block shrinks by ~1.8 KB, which is why all the later code moved. Retimed for 50 Hz: see [The songs: a 50 Hz retiming](#the-songs-a-50-hz-retiming). |
| 0BED4C–0BED76 | 42 → 44 B | OSD text typo fixed: "LIGHT ALL GATES FOR EXTRA MULTIPIER" → "MULTIPLIER" |

There are no changes to tilesets, tile layouts, sprites, palettes (apart from the intro area above), object/ring placement or the bonus-stage data.

The collision-data edits don't line up exactly with the code fixes. Toxic Caves and Lava Powerhouse had both changed. Showdown's data changed but not its code, and The Machine's code changed but not its collision data.
