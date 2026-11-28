# Main-game source files

This document tracks the C reconstruction of the main game's source files
(outside the bonus stage, which has its own document,
[bonus_stage_source.md](bonus_stage_source.md)). The file boundaries come
from [source_files.md](source_files.md). Measured November 2026 against the
USA build, with MCC68K 4.3K and the 4.2 rules (the compiler differences in
[shared_source.md](shared_source.md#compiler-differences-42-against-43k)).

The C files for these source files are in [decompiled/](../decompiled/).

## Flippers (`$DDE6C`–`$DE08D`)

| Address | Disassembly label | Result |
|---|---|---|
| `$DDE6C` | `Level_InstantiateFlippers` | 96% of bytes; differs by difference 13 (byte-loop struct copy) |
| `$DDF5A` | `Flippers_PlayAnimation` | byte-exact |
| `$DDF9E` | `RunFlippersUpdate` | 91% of bytes; differs by difference 7 (two cached addresses) |

`Level_InstantiateFlippers` copies the level's flipper records (10 bytes
each: object pointer, X, Y, flags) into RAM and creates an animated object
for each. `RunFlippersUpdate` swings each flipper up while its button is
held (A/B or B/C, chosen by flag `$4000`) and down when it is let go.

What the code shows about the source:

- The per-level ROM tables and the player array were declared with sizes.
  Without sizes, 4.3K uses 32-bit index maths.
- The player flags byte is `unsigned char`.
- The loop in `RunFlippersUpdate` sets and steps the flipper pointer before
  the counter (`for(f = flipperTable, i = 0; …; f++, i++)`).

## OSD (`$DE774`–`$E1955`)

15 functions, all done:

| Address | Disassembly label | C name used | Result |
|---|---|---|---|
| `$DE774` | `Util_strlen` | `TextWidth` | byte-exact |
| `$DE79A` | `Util_itoa` | `FormatNumber` | 95% of bytes; register order (difference 7) |
| `$DE816` | `Util_NumberValueToString` | `NumberValueToString` | byte-exact |
| `$DE87A` | `OSD_FormatPlayerStatus` | `OSD_FormatPlayerStatus` | byte-exact |
| `$DE8EC` | `OSD_UpdateTilesInRAM` | `OSD_UpdateTilesInRAM` | 82% of bytes; register choices (difference 7) |
| `$DE996` | `OSD_ClearMessageQueue` | `OSD_ClearMessageQueue` | 87% of bytes; 4.3K puts the counter in `d1`, 4.2 in `d2` |
| `$DE9D4` | `OSD_QueueMessage` | `OSD_QueueMessage` | 98% of bytes; two registers swapped (difference 7) |
| `$DEBB4` | `OSD_QueuePlayerStatus` | `OSD_QueuePlayerStatus` | byte-exact |
| `$DEC6C` | `RunOSDUpdate` | `RunOSDUpdate` | byte-exact |
| `$DED78` | `OSD_ProcessAnimationForMsg` | `OSD_ProcessAnimationForMsg` | byte-exact |
| `$DF232` | `OSD_RunAnimationUpdate` | `OSD_RunAnimationUpdate` | 85% of bytes; 98.5% of instructions if two register pairs are swapped back (difference 7) |
| `$DF7A6` | `VDP_UploadOSDTileset` | `VDP_UploadOSDTileset` | byte-exact |
| `$DF85A` | `OSD_RenderCurrentMsg` | `OSD_RenderCurrentMsg` | byte-exact |
| `$DF89C` | `VDP_UpdateOSDTileData` | `VDP_UpdateOSDTileData` | 99% of bytes; 4.2 loads the addresses that it keeps in registers after the first statement |
| `$DFAE0` | `Level_TriggerOSDMessage` | `Level_TriggerOSDMessage` | 1 byte different in 7798 (difference 14) |

- `Util_strlen` is not `strlen`: it adds the glyph widths from the table at
  `$C1430`.
- `Util_itoa` formats a number with commas between groups of three digits.
  `Util_NumberValueToString` puts a number at the right of a line after a
  label.
- String copies are MCC68K's inline `strcpy` (`move.b (a0)+,(a1)+` /
  `bne`).
- **`register` parameters.** In `Util_itoa`, declaring the parameters
  `register` gives them the ROM's registers (from 62% to 89% of
  instructions). So the original probably declared them that way. The
  order of the local `register` declarations also matters.
- `OSD_QueueMessage` looks for a free slot, starting at the current message.
  Messages of kinds 3 and 4 can replace a busy slot. The slot's first field
  selects the message colours, which go into palette RAM (entries 44–47)
  when the message becomes the current one. `OSD_QueuePlayerStatus` is the main-game
  copy of the bonus stage's `QueueScoreMessage` for the player status line.
- **Boolean values.** `mayReplace = mode != 4 && mode != 3;` is how the
  source set its flags: 4.2 computes such a value in the variable's own
  register (it even loads the constants for the compares into it). An
  `if`/`else` or a `!(… || …)` gives different code.
- `RunOSDUpdate` moves to the next queued message. With none left, it
  queues the bonus score (bonus stage) or the player status (game states 2
  and 4), or clears the OSD.
- `OSD_ProcessAnimationForMsg` draws the current message into the tile
  buffer at `$FF009C` (three rows). It has four forms: centred and growing
  from the middle (kind 3), revealed one row at a time (kind 5), a wide
  form (kind 6) and plain. Each character is one or two tiles wide; the
  `switch` on the width falls through from 2 to 1. In the reveal form the
  source tested `n >= m->unk42` first, with the full draw in the `else`.
- `OSD_RunAnimationUpdate` runs each frame. On its first timer it moves the
  current message through its states: scroll in (or reveal), hold
  (refreshing the score or player status text when it changes), and scroll
  out or shrink. On its second timer it runs the colour effect on palette
  row 2 (fade in, fade out, wipe, flash or colour cycle). The source sets
  the next state with `!m->unk0c ? 2 : 1`, and both branches of the text
  refresh end with their own copy of the measure-and-draw code (the
  compiler merges them).
- `VDP_UploadOSDTileset` sets the OSD width and VRAM address, clears the
  queue and loads the OSD tiles after the level's tiles (or the options
  menu's). Its test for menu mode can never be true: the source tests the
  mode for 0 and then, in the branch where it is 0, for 2.
- `VDP_UpdateOSDTileData` copies the tile buffer to VRAM: six rows of 20
  tiles in the bonus-stage layout, or three rows of the message width. It
  uses a pointer variable for the buffer (32-bit index maths), unlike the
  other functions.
- Some tables have no size in the source (the glyph tables at `$7E45A` and
  `$7DE1A`), so they are indexed with 32-bit maths, as in the ROM.

- `Level_TriggerOSDMessage` shows the message for an event id. Ids 100 to
  102 are the emerald messages, for all levels. Other ids go to a `switch`
  for the current level (69 cases for Toxic Caves, 37 for Lava Powerhouse,
  51 for The Machine and 100 for Showdown). Most cases queue one or two
  messages, set the score to award and play a sound or a jingle. Many
  queue the message only when the id is not the same as the previous id
  (`newMessage`). At the end the function awards the score and keeps the
  id.
- The ROM puts the case bodies in address order, not in id order. The
  source has the cases in that address order. In id order, the compiler
  puts the bodies in a different order.
- The compiler merges the identical ends of the cases (the queue call, the
  sound call and the jump to the end), so one case often continues inside
  the code of another case.
- `OSD_QueueMessage` and `GEMS_StartSound` are called through `a3` and
  `a4`. The compiler loads these addresses itself. `GEMS_PlayJingle` is
  not cached only because no address register is free: the Robotnik bonus
  case keeps a pointer in `a2`. Without that pointer in the source, 4.3K
  caches `GEMS_PlayJingle` in `a5` too.
- The Robotnik bonus case is written
  `score = (u = *(p = &robotnikHits)) * 50000 * 2;` and later tests `*p`.
  This gives the ROM's copy of the address from `a0` to `a2`.
- The messages are string literals. The proof is the copy of "TRIGGER "
  into the local buffer: `strcpy` with a literal becomes two `move.l` and
  a `move.b`, as in the ROM. A `char` array as the source gives a loop.
- When two ids share a case, the message is chosen with `?:` (for example
  `id == 4 ? "LEFT" : "RIGHT"`).
- `++robotnikHits` is written inside the `sprintf` call. As a separate
  statement, the `moveq #0` goes after the increment.
- The bonus multiplier (`$FF5892`) times 5000 or 15000 compiles to shifts
  and adds. Times 25000, 50000 or 100000 calls `__lmul`.

With the 4.2 rules, the fifteen functions are 98% identical to the ROM byte
for byte; eight are byte-exact.
