# Analysis of default-named `FUN_` routines — `sbbuilt_asm.txt`

**ROM:** Sonic Spinball (US). The first version of this document analysed a Ghidra
export (`sbbuilt_asm.txt`) in which 164 routines still had default names
(`FUN_000XXXXX` / `thunk_FUN_000XXXXX`; the number is the ROM address).

**Review (2026-11-21).** Every entry was checked again against the current
disassembly (`spinball.asm` + `src/`, built byte-perfect; addresses from
`output/spinball.lst`). The result:

| Status now | Count | Notes |
|---|---|---|
| Has a real name in the asm | 52 | GEMS interface (original Segapede `GEMS.ASM` names), `COLLIDE.C` math (`bsearchtan`, `atan2`), Treasure Tails / `COLLIDE.C` bonus code, sequencer commands, C library helpers, VDP helpers |
| Still `sub_XXXXX` | 92 | Described below |
| Not a function (`loc_XXXXX`) | 20 | Ghidra split them off. They are `switch` cases or branch targets inside a larger function |

Main corrections to the first version:

- **Section 1 was not Lava Powerhouse code.** The 11 "Rexxon boss" entries are
  the `case` blocks of the first object `switch` in `RunPlayerCollision_ToxicCaves`
  (`0xE65DA`). The disassembly uses the name Rexxon for a Toxic Caves object
  (`rom_obj_ToxicCaves_Rexxon`).
- **"Multiplayer" (old section 3) was wrong.** Those routines are level-object
  handlers for Toxic Caves and The Machine, and OSD text builders.
- **Old misnames carried into the descriptions.** `0xD69E4`/`0xD69FA` are random
  number helpers, not tile uploads (the old name `VDP_UploadTileToVRAM` was
  wrong). `0xF7D8E` is `bsearchtan` (arctangent table search), not a score
  bracket. `0xF3954`/`0xF3976` access VSRAM, not VRAM.
- **Modulo, not division.** `0xD6ACC` and `0xFF9A2` return the remainder.
- **Z80 / sound family (old section 6).** All of these now have their original
  GEMS library names, so the "which command is which" problem is solved.
- **Explosion pool, not HUD slots.** `0xF6A0E`–`0xF6B92` start bonus-stage
  explosion effects.

Labels in this document are the current asm labels. Names other than the GEMS,
`COLLIDE.C` and Treasure Tails ones are guesses (see the `spinball-rom-tooling`
notes). Renames in the asm do not reach Ghidra.

Legend: ⚠ = the first version of this entry was wrong or misleading · *unused* =
no reference found in the disassembly.

---

## 1. Toxic Caves player collision — `RunPlayerCollision_ToxicCaves` (`0xE65DA`)

The function tests the player against the level's collision objects in two
loops. In the first loop, an object type selects a case through the jump table
`off_E6738` (10 entries). The entries below are those cases and their internal
branches, not separate functions. `a2` = game object, `a4` = player,
`$FF0298` = scratch collision shape (box, line segment or circle).

| Address | Current label | Description |
|---|---|---|
| 0xE6756 | `loc_E6756` | ⚠ Case 0. If the object is active, selects line segment `word_C31D6` or `word_C31CA` (by flag `$4000` in object word `$20`), offsets it by the object position, then calls `ResolveCollisionWithLineSegment`. On a hit: `PlayerCollisionTest`, sound `$35`. |
| 0xE6770 | `loc_E6770` | ⚠ Not a function: the `else` branch of case 0 (`word_C31CA`). |
| 0xE67F4 | `loc_E67F4` | ⚠ Case 9. If active, calls `Level_BeginTransitionToMultiballStage` with the object. |
| 0xE6806 | `loc_E6806` | ⚠ Case 1. Circle test (`off_C31BE`, `Collision_RadialTest`) around the object's animated sprite. On a hit: player state `$16`, velocity cleared, `s_global_timer_countdown` = 60, OSD message `$66`. |
| 0xE6898 | `loc_E6898` | ⚠ Case 4. Captures the player: player state 6, velocity cleared, object deactivated, X flip set on the player sprite and bit 2 set in its VDP sprite flags, player animation 5, player placed 32 px above the object, camera move (`$A0`,`$4A`, speed `$1E`), OSD message `$2A`. |
| 0xE6918 | `loc_E6918` | ⚠ Case 5. Similar capture: player state 6, object animation 4, player placed 36 px above the object, sound `$36`. |
| 0xE696A | `loc_E696A` | ⚠ Case 6. Subtype check (`$10` = 0, 1 with `$FF8558` set, or 2 with `$FF857A` set), then `sub_E74D8`. If that returns 0: object active, player state 6, velocity cleared, player animation `$17`. |
| 0xE69CC | `loc_E69CC` | ⚠ Case 7. Same line-segment test as case 0 with `word_C3056`/`word_C303E` while the object is inactive. Otherwise `sub_E7510`, then a second segment (`word_C3062`/`word_C304A`); on a hit it plays object animation `$21` and deactivates the object. |
| 0xE69E6 | `loc_E69E6` | ⚠ Not a function: the `else` branch of case 7 (`word_C303E`). |
| 0xE6B12 | `loc_E6B12` | ⚠ Case 3. First touch: object animation `$29`, a linked object (`$FF7F9A` or `$FF7F78` by subtype) plays animation `$26`, player animation `$2A`, player state `$16`, timer = 120, player placed on the object, camera move, OSD message `$42`. Later touches: OSD message `$17` if the player is within 14 px vertically. |
| 0xE6BE8 | `loc_E6BE8` | ⚠ Case 8. Emerald: if not collected (and, for the object at `$FF852E`, only when `$FF89DC` is set), marks it collected, sets flag `$8000` at `+$22` of its animated object and calls `Trigger_OnEmeraldCollected`. |
| 0xE74D8 | `sub_E74D8` | ⚠ While `$FF9980` is set, returns 1 if the object pointer is one of the 8 game objects in `word_C323E` (`$FF8A5C` … `$FF8C38`), else 0. `$FF9980` is set in the second loop when the player is caught and `rom_obj_ToxicCaves_Rexxon` is spawned, and cleared by `RunTriggerDetection_ToxicCaves` when the player leaves Y `$474`–`$53C`. IDA shows `word_C323E` as mixed `dc.w`/`dc.b`/`dc.l`; it is 8 longs. |
| 0xE7510 | `sub_E7510` | ⚠ Same as `sub_E74D8` for the 4 pointers in `word_C325E` (`$FF7EF0`, `$FF7F12`, `$FF7F34`, `$FF7F56`). Used by case 7. |

---

## 2. Level object handlers

Small handlers called from the per-level update, trigger and collision
functions. Unless noted, the argument is a 34-byte (`$22`) game object
(`+0` = animated object pointer, `+8`/`+9` = state bytes, `+$12`/`+$14` = position).
`AnimObj_PlayAnimation(obj, anim, mode)` is written as "animation N".

### Toxic Caves

| Address | Current label | Description |
|---|---|---|
| 0xDB4A0 | `sub_DB4A0` | ⚠ Advances a 5-step ride script for an object that carries the player (10-byte steps in `unk_C0238`, or `word_C026A` when bit 0 of `+9` is set). Each step plays object animation `step+7` and player animation `step+$17`, sets `$FF0072`, adds signed deltas to the ride position `$FF005E`/`$FF0062`, and sets or clears the X flip on the object and the second object. Called from `RunUpdate_ToxicCaves`. The barrel boat is a possible match, not confirmed. |
| 0xDB5B8 | `sub_DB5B8` | ⚠ Erases a run of plane A tiles at the object's position: computes the plane A address (`$C000` + row×128 + column×2), saves the first tile word to `$FFA670`, then writes `count/4` zero words. Clears `s_level_data_load_status_flags` during the write and restores it after. |
| 0xDB654 | `sub_DB654` | ⚠ Takes the tile index saved at `$FFA670` and writes 32 zero words to that tile's pattern in VRAM. Also called from Toxic Caves init. |
| 0xDB69C | `sub_DB69C` | ⚠ Resets 5 game objects (unless object `+$D0C` is active and `+$D2E` is not): object at `+$1166` gets animation 8 and state 1; the 4 objects from `+$908` get animation `$3E` (first two) or `$31` (last two). Called from `RunTriggerDetection_ToxicCaves`. Not proven to be flippers. |
| 0xE7548 | `sub_E7548` | Plays animation `$20` on an object and its linked object (`+$22`) and sets both state bytes. |
| 0xE98C0 | `sub_E98C0` | On first call, initialises the object's animation (`off_C0D84`) and plays animation `$38`. Always shows OSD message `$20`. |
| 0xE9904 | `sub_E9904` | If the object is active, clears its state and calls `AnimObj_SetFlipXEnabled`. Despite its name, that function sets flag `$8000` at `+$22` of the animated object and clears the object's pointer to it; it does not flip anything. |
| 0xE992E | `sub_E992E` | If `+9` is set, clears it and plays animation `$3B` on the object and its linked object. |
| 0xE9968 | `sub_E9968` | When the object is active and no camera move is running: player state `$100A`, player animation `$C`, `Player_LaunchVertically($1E0, $4000)`, timer = 30. Also referenced from a ROM table at `0x2A13C`. |

### Lava Powerhouse

| Address | Current label | Description |
|---|---|---|
| 0xE1FE0 | `sub_E1FE0` | Places the player 12 px above game object *n* (argument is an index into `s_game_object_array`). Also referenced from a ROM table at `0xBE0E0`. |
| 0xE2018 | `sub_E2018` | Formats `"COUNTDOWN... %d"` with object byte `+9`, clears the OSD queue and queues the text. |
| 0xE2F94 | `sub_E2F94` | ⚠ Not a duplicate of `sub_E1FE0`: the argument is an animated object, and the player is placed 12 px above it. Referenced from a ROM table at `0xADA`. |
| 0xE2FF0 | `sub_E2FF0` | Updates the player's facing flag, sets player Y velocity to `$FFFDB000` (upward launch), plays animation `$17` on game object *n*, sound `$60`. |
| 0xE3056 | `sub_E3056` | Sets state `+9` = 3 and plays animation 8, only if the state was not already 3. |
| 0xE3086 | `sub_E3086` | Sets state `+9` = 1 and plays animation `$A`, only if not already 1. |
| 0xE30B6 | `sub_E30B6` | Object pair (this object and the next at `+$22`): plays `$16` on the first and `$15` on the second, and moves flag `$4000` to the first (`+$20`). |
| 0xE30F0 | `sub_E30F0` | Opposite of `sub_E30B6`: `$15` on the first, `$16` on the second, flag `$4000` moved to the second (`+$42`). |
| 0xE312A | `sub_E312A` | OSD message 3 or 4 (which object of the pair holds the flag), then `sub_E30F0`. |
| 0xE482A | `sub_E482A` | If the object has no sprite yet: creates an animated object (`off_C0D78`) at the object's Y and an X of 0, `$600` or its own X (by subtype and position), then a second instance (`off_C0D6C`). Subtype 0 shows OSD message 5. |
| 0xE4A4A | `sub_E4A4A` | Resets the 4 game objects from `s_game_object_array+$594` with `ResetStruct_Unknown1`, clears bytes `+$147C` and `+$145A`, calls `sub_E4A8C(0)`. Called from `RunUpdate_LavaPowerhouse`. |
| 0xE4A8C | `sub_E4A8C` | Sets the indicator object at `$FF8C38` to animation `$20` (argument non-zero) or `$1F` (zero), only when the value changes. |
| 0xE510A | `sub_E510A` | Animation `$C`, sound `$7D`, and stores the object pointer in `$FF74E0`. |

### Showdown

| Address | Current label | Description |
|---|---|---|
| 0xEACA6 | `sub_EACA6` | Object at `$FF93CA`: animation `$38`. |
| 0xEACC2 | `sub_EACC2` | Object at `$FF93EC`: animation `$38`. |
| 0xEACDE | `sub_EACDE` | Both objects (`$FF93CA`, `$FF93EC`): animation 1. *Unused.* |
| 0xEAD14 | `sub_EAD14` | Both objects: animation `$2D`. *Unused.* |
| 0xEAD4A | `sub_EAD4A` | Object `$FF9430`: animation `$2C`, active; spawns `off_C0D90` 24 px left of and 14 px below it; object `$FF9452`: animation `$25`. |
| 0xEADCC | `sub_EADCC` | Same object pair, inactive version: animation 1 on both, same spawn. |
| 0xEAE4C | `sub_EAE4C` | Mirror of `sub_EAD4A` for `$FF9496`/`$FF94B8` (spawn 24 px to the right). |
| 0xEAECE | `sub_EAECE` | Mirror of `sub_EADCC` for `$FF9496`/`$FF94B8`. |
| 0xEAF4E | `sub_EAF4E` | Four objects at `s_game_object_array+$1A6E`…`$1AD4`: animations `$21`, `$1B` (and sets it active), `$1C`, `$2A`. |
| 0xEAFB6 | `sub_EAFB6` | Same four objects: animation 1 on all. |
| 0xEB01C | `sub_EB01C` | Next four objects (`+$1AF6`…`$1B5C`): animations `$22`, `$1B` (active), `$1C`, `$2A`. |
| 0xEB084 | `sub_EB084` | Next four objects: animation 1 on all. |
| 0xEB6C2 | `sub_EB6C2` | ⚠ If state `+$B` = 1 and the player is outside a box around the object (X ±`$F5`, Y −`$105`…+`$E6`), plays animation 9 and clears the state. |
| 0xED1B6 | `sub_ED1B6` | ⚠ Three-target group (objects at `+0`, `+$22`, `+$44`). When all three are hit: increments word *n* of the `$FFAB78` table (read by animation frame data) and shows OSD message *m*. When a countdown in `+9` (set elsewhere) reaches 2, it resets the three targets and their animations. |
| 0xED288 | `sub_ED288` | ⚠ Silent variant of `Level_CheckOSDTrigger`: if trigger flag `$FF3FFC[n]` is 1, clears it, stores *n* in `$FF783E`, sets `s_global_timer_used_in_level_update` = `$18` and increments `$FFAB78` word *m*. |
| 0xED4C6 | `Level_CheckOSDTrigger` | Named. Same trigger check, then shows OSD message *m*. |
| 0xED506 | `Level_CheckOSDTrigger_SafetyLids` | Named. Same trigger check; steps a lid counter, initialises the next lid's animation, and when all are done resets them and increments `$FFF1FC` or `$FF5756`. |

### The Machine

| Address | Current label | Description |
|---|---|---|
| 0xEF45E | `sub_EF45E` | ⚠ Moving platform: adds *dx* to the object's X. If the player rides it (`+9`) and is not in states 2, 3, 4 or 7, moves the player and its collision box by the same amount and clears the camera-move timer. |
| 0xEF50E | `sub_EF50E` | State 2, animation `$11`, `$FFF1EA` = 60, starts sound `$54`. |
| 0xEF544 | `sub_EF544` | ⚠ Opposite of `sub_EF50E`: state 0, animation 6, clears bit 2 of the player byte at `$FF5764`, stops sound `$54` (`GEMS_StopSong`). Not level-clear handling. |
| 0xF0948 | `sub_F0948` | On first call: positions the animated object, sets its sprite table to `rom_level_data_sprite_table_the_machine`, animation `$1B`, and creates a child (`off_C112C`) 8 px to the side it faces. |
| 0xF0A10 | `sub_F0A10` | When object `+$EE` reaches state 4: picks a destination object from the player's velocity `$2E` and other object states, calls `sub_F0AF6` with it, and shows OSD message `$E` or `$10`. Also referenced from a ROM table at `0xCC6D4`. |
| 0xF0AF6 | `sub_F0AF6` | Places the player 16 px above the object, object state 5 and animation `$D`, player state 6, camera move. |
| 0xF0B72 | `sub_F0B72` | When the object is in state 5 and the camera move has ended: releases the player (velocity cleared, facing updated) and plays animation 1. |

---

## 3. OSD text and options screen

| Address | Current label | Description |
|---|---|---|
| 0xDE87A | `OSD_FormatPlayerStatus` | ⚠ Builds the player status text: `"P"`, player number (`$FF5737`+1), `" @"`, lives digit (player `+$46`), then the score right-aligned with `Util_NumberValueToString`. Caches the score in `$FF5738`. Not tile indices. |
| 0xDEBB4 | `OSD_QueuePlayerStatus` | Finds a free OSD message slot (`$48` bytes each, `NUM_OSD_MSGS`), fills it with `OSD_FormatPlayerStatus`'s text, measures it with `Util_strlen` (pixel width, not characters) and centres it. Called from `RunOSDUpdate`. |
| 0xFF64A | `sub_FF64A` | ⚠ Formats one high-score entry from the 5-entry table at `$FFF8DA` (6 bytes: player index, score): `"PL<n>"` plus the score, or the blank string `unk_BFBD8` for an empty entry. |
| 0xFF6B4 | `sub_FF6B4` | ⚠ Draws the options screen text: the 5 high-score lines from `sub_FF64A`, with `RenderOptionsText` between them. Called from `ResetGlobals`. |

---

## 4. VDP and palette helpers

| Address | Current label | Description |
|---|---|---|
| 0xD84C2 | `loc_D84C2` | Not a function: the end of `VDP_CopyThenFlipSpriteBuffer`. Waits until the other sprite buffer's flag (2 or 4) in `s_level_data_load_status_flags` is clear, flips the buffer index and sets the flag for the new buffer. |
| 0xD857C | `sub_D857C` | Sets all 4 palette-line upload flags and `s_palette_fade_cmd` = 3. *Unused.* (Known values: 2 = load, 4 = from black, 5 = to black.) |
| 0xD861A | `sub_D861A` | Same with `s_palette_fade_cmd` = 1. *Unused.* |
| 0xD8688 | `VDP_SetBackgroundColor` | ⚠ Writes VDP register 7 (background colour). Not a VRAM address helper. |
| 0xD8BB6 | `SetVRAMWriteAddr` | Sets a VRAM write address. |
| 0xD8BCE | `sub_D8BCE` | ⚠ Sets a VRAM **read** address (no command bits). Used by `sub_DB5B8`. |
| 0xD8BE2 | `SetCRAMWriteAddr` | Sets a CRAM write address. |
| 0xD8BFA | `sub_D8BFA` | ⚠ Clears all of VRAM (32768 words), CRAM (64 words) and VSRAM (32 words). Called from `VDP_Initialise`. |
| 0xF376A | `sub_F376A` | Stores its argument in `$FF02C4`. Called by a sequencer script in the intro (command `$0B`). |
| 0xF3954 | `VSRAMRead` | ⚠ Sets a VSRAM read address (from `a0`) and reads one word. |
| 0xF3976 | `VSRAMWriteOne` | ⚠ Writes one word to VSRAM. |
| 0xF39E8 | `sub_F39E8` | Stores the result of `VDP_SetTransferFlags_question` through its pointer argument. *Unused.* |
| 0xF39F4 | `sub_F39F4` | Writes VDP register `$0F` (auto-increment). *Unused.* |
| 0xF3A3A | `sub_F3A3A` | Returns `Input_ReadJoypads() & mask`. *Unused.* |
| 0xF3B3E | `sub_F3B3E` | Rotates a run of CRAM colours by one place; bit 7 of the third argument selects the direction. |
| 0xF3CFE | `sub_F3CFE` | ⚠ Clears a rectangle of plane A (`$C000`); width and height come from the struct argument. *Unused.* |
| 0xF3D76 | `sub_F3D76` | ⚠ Same for plane B (`$E000`). Called from `Cutscene_RobotnikFallsIntoMountMobius`. |
| 0xF3DEE | `sub_F3DEE` | ⚠ **Data, not code.** The first 4 bytes are the table `06 07 00 08` (row stride shift per plane-size code, read by `LoadTileLayoutToPlaneA/B`). IDA shows them as `addi.b #8,d7`. The real routine starts at `0xF3DF2` and clears all of plane A. No caller found for `0xF3DF2`. |
| 0xF3E48 | `sub_F3E48` | ⚠ Clears all of plane B. *Unused.* |
| 0xF3FE6 | `sub_F3FE6` | ⚠ Reads the vertical scroll table from VSRAM into a buffer (temporary auto-increment from `VDP_SetTransferFlags_question`, then back to 2). Returns the count. |
| 0xF43EE | `loc_F43EE` | Not a function: the body of `IntroCutscene_AnimateWater` (VBlank callback). Rotates CRAM colours 3–10 by one place every 4 frames. |
| 0xF4430 | `sub_F4430` | Every 4 frames (`$FFF2C4`), rotates CRAM colours 8–10; bit 2 of `$FFF2C5` selects the direction. No caller found. |
| 0xF443E | `loc_F443E` | Not a function: branch inside `sub_F4430`. |
| 0xF4476 | `loc_F4476` | Not a function: branch inside `sub_F4430`. |

---

## 5. Cutscene sequencer and its helper functions

The sequencer (`src/cutscenes/sequencer/`) runs byte scripts. The command table
`rom_sequencer_command_jump_table` now has names for all 18 commands
(`$00` End … `$11` CallGEMSFunction). Command `$0B` (`CallFunction`) pushes *n*
long arguments and calls a function pointer. Most of the `sub_F48FE`–`sub_F5F82`
routines are such targets, referenced from the intro, Sega logo and ending
scripts in `src/frontend/data/frontend_data_*.asm`.

| Address | Current label | Description |
|---|---|---|
| 0xF407C | `sub_F407C` | ⚠ Inserts a sequencer sprite into the linked list at `$FFF2D2` (18-byte entries), sorted by the word at `+8`. Called from `LoadSpriteTile`. |
| 0xF42FE | `sub_F42FE` | ⚠ Reads sequencer sprite *n* into a caller struct (position, depth, size code from `word_F4350`). It reads; it does not write the table. |
| 0xF465A | `loc_F465A` | Not a function: the loop in `Sequencer_Command_CreateSpriteList`. |
| 0xF4684 | `Sequencer_Command_DeleteSprite` | Named (command 3). |
| 0xF46A0 | `Sequencer_Command_DeleteSpriteList` | Named (command 4). |
| 0xF46DA | `Sequencer_Command_UpdateSprite` | Named (command 7). |
| 0xF4714 | `Sequencer_Command_UpdateSpriteList` | Named (command 8). |
| 0xF47D2 | `Sequencer_Command_CallFunction` | Named (command `$0B`). |
| 0xF47F2 | `Sequencer_Command_Repeat` | Named (command `$0C`). |
| 0xF481C | `Sequencer_Command_ScrollPlane` | Named (command `$0D`). |
| 0xF486C | `Sequencer_Command_PaletteGradient` | Named (command `$0F`). |
| 0xF488A | `Sequencer_Command_LoadTileLayout` | Named (command `$10`). |
| 0xF48FE | `sub_F48FE` | Intro script function: resets the streaming counters (`$FFF8CE`, `$FF60D4`), uploads `s_level_tile_working_data` and reads VSRAM with `sub_F3FE6`. |
| 0xF4928 | `sub_F4928` | ⚠ Intro script function. Updates what looks like a per-line horizontal scroll table (about 224 longs) in `s_level_tile_working_data`: adds the argument to the plane A half and 1 to the plane B half of the first 177 entries, then steps the rest. Uploads it under `VBlankMutex_Lock`. Every `$D8` units it advances `$FF60DA` and uploads the VSRAM copy at `$FF60D8`. Not tile streaming. |
| 0xF49B8 | `sub_F49B8` | Sega logo script function: computes a sprite frame from size and frame arguments (multiply/divide) and loads it with `LoadSpriteTile`. |
| 0xF4ABA | `sub_F4ABA` | Updates the 12 sequencer sprites listed at `$FF02C8` (8-byte stride). Sega logo script and `IntroCutscene_SegaLogo`. |
| 0xF4C36 | `sub_F4C36` | Intro script function: loads sprite tiles from `word_9BC18`. |
| 0xF4D00 | `sub_F4D00` | Updates the 5 sequencer sprites at `$FF02C8`. Intro script and `IntroCutscene_Prologue`. |
| 0xF4D2A | `sub_F4D2A` | Intro script function (called about 24 times): loads a tile, requests a tile from memory and updates sequencer sprite data. |
| 0xF4DFE | `sub_F4DFE` | Intro script function: loads tiles, uploads the scroll table, reads VSRAM and starts a song. |
| 0xF4F00 | `sub_F4F00` | Updates the sequencer sprites at `$FF02C8`. Intro script and `IntroCutscene_Prologue`. |
| 0xF4F2A | `sub_F4F2A` | Intro script function: tile loads, sprite update and a song start (`off_9BC62`). |
| 0xF504A | `sub_F504A` | Intro script function: loads a sprite tile with a scaled offset (`byte_A19D4`). |
| 0xF54F8 | `sub_F54F8` | Updates sequencer sprites at `$FF02C8`. Intro script and `IntroCutscene_Prologue`. |
| 0xF5C98 | `sub_F5C98` | Loads sprite tiles from `word_A8816`/`off_A881E`. Called from `Cutscene_EndingSequence`. |
| 0xF5D02 | `sub_F5D02` | Ending and Sega logo script function (called about 24 times): tile load, memory tile request, sprite update, and reads sprite info with `sub_F42FE`. Also called from `Sequencer_UnknownPaletteAnimation`. |
| 0xF5F82 | `sub_F5F82` | Updates the 40 sequencer sprites listed in `s_level_tile_working_data`. Called from `Cutscene_EndingSequence`. |

---

## 6. GEMS sound driver interface

⚠ The first version described these as anonymous Z80 mutex and ring-buffer
commands. They are the 68000 GEMS library, and the asm labels now carry the
original routine names from Segapede's `ASM/GEMS.ASM` (comment above each label
in `src/GEMS.asm`).

| Address | Current label | Original name |
|---|---|---|
| 0xF5FA6 | `GEMS_DmaStart` (also `GEMS`) | `_gemsdmastart` |
| 0xF60D0 | `GEMS_StdCmdWrite` | `stdcmdwrite` |
| 0xF60EA | `GEMS_PutCByte` | `_gemsputcbyte` |
| 0xF617C | `GEMS_SetTempo` | `_gemssettempo` |
| 0xF61AE | `GEMS_LockChannel` | `_gemslockchannel` |
| 0xF61B6 | `GEMS_UnlockChannel` | `_gemsunlockchannel` |
| 0xF61BE | `GEMS_ProgChange` | `_gemsprogchange` |
| 0xF61DC | `GEMS_NoteOn` | `_gemsnoteon` |
| 0xF61E4 | `GEMS_NoteOff` | `_gemsnoteoff` |
| 0xF61EC | `GEMS_SetPrio` | `_gemssetprio` |
| 0xF61F4 | `GEMS_PitchBend` | `_gemspitchbend` |
| 0xF6218 | `GEMS_SetEnv` | `_gemssetenv` |
| 0xF6220 | `GEMS_RetrigEnv` | `_gemsretrigenv` |
| 0xF6228 | `GEMS_Sustain` | `_gemssustain` |
| 0xF6230 | `GEMS_Mute` | `_gemsmute` |
| 0xF6256 | `GEMS_StoreMBox` | `_gemsstorembox` |
| 0xF6260 | `GEMS_ReadMBox` | `_gemsreadmbox` |
| 0xF6282 | `GEMS_SampRate` | `_gemssamprate` |

---

## 7. Math and C library routines

The original compiler is Microtec MCC68K 4.x. Its 4.3K runtime library matches
the multiply, divide, modulo, integer-to-ASCII and `memset` code byte for byte
(original names `__lmul`, `__ldiv`, `__lrem`, `__itoa`/`__ltoa`). The two
instructions `move.l (a0),d1` / `exg d0,d1` before several entry points are the
`__a*` variants that take an operand through `a0`.

| Address | Current label | Description |
|---|---|---|
| 0xD67F2 | `Math_Multiply_u16` | Unsigned 16×16→32 multiply. *Unused.* |
| 0xD67FC | `Math_Multiply_Q14_Rounded` | Signed multiply, `(a*b + $2000) >> 14`: rounded Q14 multiply. *Unused.* |
| 0xD6888 | `Util_memmove8` | Overlap-safe byte copy. |
| 0xD68B2 | `Util_memmove16` | Overlap-safe word copy. |
| 0xD68DE | `Math_Matrix2x2_Rotate` | Q14 rotation: stores `(a*d − b*c) >> 14` through the pointer and returns `(a*c + b*d) >> 14`. *Unused.* |
| 0xD69E4 | `Util_RandomInRange` | ⚠ `lo + ((rand() * (hi − lo + 1)) >> 16)`. Not a tile upload. |
| 0xD69FA | `Util_RandomMod` | ⚠ `(rand() * n) >> 16`. |
| 0xD6A9E | `Math_isqrt` | Integer square root (bit-by-bit), rounded. Called from `Player_LaunchVertically`. |
| 0xD6ACC | `Math_Modulo_s16` | ⚠ `DIVS` then `SWAP`: returns the 16-bit **remainder**, not the quotient. *Unused.* |
| 0xF6A0E | `sub_F6A0E` | ⚠ Picks a slot in the 5-entry explosion timer table at `$FFF2B8`: the first free slot (0), otherwise the slot with the smallest remaining time. |
| 0xF6A66 | `StartExplosion` | ⚠ Original name (called in `COLLIDE.C`). Starts a bonus-stage explosion at (x, y) in the slot from `sub_F6A0E`: timer `$15`, 32-byte entry at `$FFF218`, animation `off_D2E94`. |
| 0xF6ACA | `sub_F6ACA` | ⚠ Same with timer 7 and animation `off_D2EE4`. *Unused.* |
| 0xF6B2E | `StartSmallExplosion` | ⚠ Original name (called in `COLLIDE.C`). Same with animation `off_D2F34`. |
| 0xF6B92 | `sub_F6B92` | ⚠ Same with timer `$C`, base `$FF5482`+`$6000` and animation `off_D2F5C`. Called from `RunUpdate_BonusStage`. |
| 0xF7D8E | `bsearchtan` | ⚠ Original `COLLIDE.C`/`MATH.C` name. Binary search of the tangent table `tanTable` (`0xD338E`) for `atan2`. Not a score bracket. |
| 0xF7DDC | `atan2` | ⚠ Original name. Not a divide wrapper. |
| 0xFF8FE | `loc_FF8FE` | Not a function: slow path of `Math_Divide` (signed 32-bit divide, `__ldiv`) when `DIVS` cannot be used. |
| 0xFF93A | `loc_FF93A` | Not a function: `Math_Divide_Unsigned` path for a 16-bit divisor whose quotient overflows a single `DIVU` (two chained `DIVU`). |
| 0xFF95A | `loc_FF95A` | Not a function: `Math_Divide_Unsigned` path for a 32-bit divisor (16-step shift-and-subtract). |
| 0xFF9A2 | `sub_FF9A2` | ⚠ Signed 32-bit **modulo** (`__lrem`): fast `DIVS` path, else `Math_Divide_Unsigned`; the result takes the sign of the dividend. Called from `Util_itoa` and others. |
| 0xFF9BC | `loc_FF9BC` | Not a function: slow path of `sub_FF9A2`. |
| 0xFF9DE | `Util_NumberToAsciiString` | Runtime integer-to-ASCII: signed 32-bit to decimal, returns the length. |
| 0xFFA4A | `sub_FFA4A` | `memset(dst, byte, n)`; returns `dst`. Byte fill to align, then long fill. |
| 0xFFAAE | `Util_NumberToAsciiString_2` | `jmp` to `Util_NumberToAsciiString`. Used by `Util_sprintf` and `Util_itoa`. |

Not in the first version: `sub_FF982` (`0xFF982`) is unsigned 32-bit modulo and
has no caller found.

---

## 8. Animation script callbacks

⚠ The first version described these as game-object flag helpers. They take an
**animated object** (64 bytes), and they are called from animation scripts:
command `$D000` is followed by a function pointer (for example in
`src/sonic_animations.asm` and `src/spinball_data.asm`, next to
`AnimCallback_ToxicCavesTeleporterTongue`). Animated-object flag `$4000` at `+$22`
is X flip.

| Address | Current label | Description |
|---|---|---|
| 0xD617A | `sub_D617A` | Copies bytes `+$30`/`+$31` to words `+$36`/`+$38`. Meaning of the fields not known. |
| 0xD61AC | `sub_D61AC` | Sets X flip. |
| 0xD61B8 | `sub_D61B8` | Clears X flip. |
| 0xD61C4 | `sub_D61C4` | Toggles X flip. |
| 0xD61D2 | `sub_D61D2` | If byte `+$30` equals the instance ID `+$2F`, clears `+$2A`/`+$2B` (frame timer and speed), which stops the animation. Used 16 times. |

---

## 9. Bonus stage animation (Treasure Tails code)

These match Treasure Tails' `AnimateCreature`/`DoAnimFlags` code byte for byte
when built with MCC68K 4.3K. `BonusStage_EventHandler` is TT's `DoAnimFlags`.

| Address | Current label | Description |
|---|---|---|
| 0xF780E | `AnimateCreatureParts` | Runs the `AnimateCreature` step for each part in a creature's linked list (`+$18`). Name is a guess. |
| 0xF785A | `AnimateCreature` | TT name. Counts down the frame time; at 0 loads the next `AnimState` (frame, time, next pointer) and calls `BonusStage_EventHandler` with its flags. |
| 0xF789A | `BeginAnimation` | Original `COLLIDE.C` name. Starts an animation: loads the first `AnimState` and calls `BonusStage_EventHandler`. |

---

## Notes on confidence

- All entries were checked against the current asm on 2026-11-21. Descriptions
  are about what the code does. Gameplay meaning (which hazard, which sound) is
  given only where the callers or data show it.
- *Unused* means no `jsr`/`bsr`/`dc.l` reference was found in `spinball.asm`
  and `src/`. A computed call could still exist.
- Open questions: the meaning of palette fade commands 1 and 3; which object
  `sub_DB4A0` animates; the fields `+$30`/`+$31`/`+$36`/`+$38` of the animated
  object.
