# Idea: sprite table kept in RAM and sent by DMA (not implemented)

An optimisation for `spinball_modified` that was designed but not built (November 2026). Recorded so it can be picked up later. Every other optimisation is behind an `OPT_*` flag in `spinball_modified.asm` and checked with lockstep demos (identical RAM, VRAM and CRAM against a flag-off build); this one would be too. Code references are to master as of commit `51a8df2`.

## What it would save

Every sprite piece that moves is written to the sprite table one entry at a time:

- **Main loop:** about 230 cycles per piece to build a 22-byte queue record (type 1: VRAM address, y, size/link, tile, x) in `s_sprite_buffer_A_unknown` / `s_sprite_buffer_B_unknown`.
- **VBlank:** about 120 cycles per record in `VDP_SpriteQueue_Opt` (`src/opt/opt.asm`) to work out the VRAM command and write y, tile and x.

Busy scenes queue about 35 entries a frame (Showdown) to 55 (Toxic Caves boss explosion).

**Expected net gain** after the costs below:

| Scene | Entries a frame | Net gain per frame |
|---|---|---|
| Showdown | about 35 | about 3,000 cycles |
| Boss explosion | about 55 | about 5,000 cycles |
| Quiet scenes | under about 13 | up to about 1,000 cycles *slower* (the DMA costs more than it saves) |

Doing it and checking it was estimated at 1½–3 hours, most of it emulator runs.

## How the sprite table is written today (VRAM `$F800`, 80 entries of 8 bytes)

| Word | Written by |
|---|---|
| +0 y | type 1 queue records |
| +2 size/link | only the link pass at the end of `VDP_UpdateSpriteData`: it compares the 80 words in the A/B data buffer (`s_sprite_data_buffer_A` / `_B`, filled by `VDP_CopyThenFlipSpriteBuffer`) with the last-sent copy at `$FFAC78` and writes the changed ones |
| +4 tile | type 1 records; type 2 records (`VDPSpriteArray_InitialiseEntry`, VRAM address `slot*8 - $7FC`) write 0 here when a sprite is freed |
| +6 x | type 1 records |

The only type 2 writes are to the tile word, never the link word, so the link pass and the queue never write the same word.

Other writers of the table:
- `VDP_LoadSprites`: the reset at every sprite array initialisation. It writes all four words of entries 0–1, but only y, size/link and tile of entries 2–79; **their x word is left as it was**.
- `VDP_UpdateUnknown_0x4F_tiles`: copies all 80 entries from `$FFF2D2` (sequencer data) in VBlank, only while the sequencer runs.
- The bonus stage (`src/bonus/update.asm`) writes the table directly.

Producers of type 1/type 2 records during level play, with the current flags:
1. `GameSprite_Update` multi-piece fast path (`GameSprite_Update_Opt@have_slot`, `src/opt/opt.asm`).
2. The one-piece path `GameSprite_UpdateOnePiece_Opt` (`src/opt/opt_end.asm`).
3. The new-frame piece loop `GameSprite_UpdatePieces_Opt@have_slot` (`src/opt/opt.asm`).
4. `VDPSpriteArray_InitialiseEntry` (type 2).
5. Rings: `RunUpdate_Rings_Opt3` (`src/opt/opt_end.asm`), at `@write` and `@collected` (records via `a4`, count in the high word of `d2`, flushed by `@flush`).

Timing: the main loop fills queue A or B (chosen by `s_alternating_sprite_buffer_index_question`). `VDP_CopyThenFlipSpriteBuffer` waits until VBlank has used the other buffer, then swaps and marks the finished one ready in `s_level_data_load_status_flags`. VBlank applies only a finished buffer, so a half-built frame never reaches VRAM, and a buffer is used exactly once.

## Design

**RAM:** the sequencer block `$FFF2CE`–`$FFF87E` (1,456 bytes). Only the intro, menu and cutscene sequencer uses it. A write audit found nothing writing it during level play (states `showdown_3`, `toxic_caves_has_cluck`, `toxic_caves_boss_room_explosion`, plus Toxic Caves and Showdown demos from demo start). Proposed layout:

| Address | Contents |
|---|---|
| `$FFF2CE` | word: on/off magic |
| `$FFF2D0`–`$FFF54F` | copy A (640 bytes) |
| `$FFF550`–`$FFF7CF` | copy B |
| `$FFF7D0` | changed list for A: word count + 80 slot bytes (a full list falls back to copying all 80) |
| `$FFF822` | changed list for B |
| `$FFF874`, `$FFF875` | DMA-needed bytes for A and B |

There is no other free block of 1,280 bytes. The free space under the stack, `$FFFBD2`–`$FFFDBA`, is only about 300 bytes once our tables are counted.

**Writers:** each producer writes y, tile and x (or the zeroed tile) straight into the copy for the buffer being built, and adds the slot to that copy's changed list, instead of queuing a record. Tile uploads (types 0 and 3) stay in the queue.

**Buffer swap** (`VDP_CopyThenFlipSpriteBuffer`, after the swap):
- Copy the changed slots' words +0, +4 and +6 from the finished copy into the other. Skip +2, because VBlank may update links during the copy.
- Set the finished buffer's DMA-needed byte if its list wasn't empty, then clear the list.

This keeps both copies equal at the start of each frame without copying all 640 bytes every swap. A full `movem` copy would cost about 2,800 cycles and wipe out most of the gain.

**VBlank** (`VDP_UpdateSpriteData`, for the finished buffer):
- Run the queue, which now holds only tile uploads.
- Run the link pass as now. A changed link also goes into word +2 of *both* copies and sets the DMA-needed byte.
- If DMA is needed, send the finished copy to `$F800` in one 640-byte DMA, between `GEMS_DmaStart` and `GEMS_DmaEnd` as `SpriteDMA_Send` does. The CPU is paused about 1,000–1,500 cycles.
- Skipping the DMA when nothing changed keeps quiet frames cheap.

**On/off:**
- **Off:** at the start of `VDP_LoadSprites`, which every sprite reset goes through (`LevelInitialise_ActiveSpriteArray`, `Initialise_ActiveSpriteArray`).
- **On:** after the level's resets in `LoadLevelTileData` and `PlayPlayerVictoryAnimation` (the outro is still level play). Each time:
  - read the 640-byte table back from VRAM into both copies, because the x words of entries 2–79 aren't reset;
  - clear the lists and DMA-needed bytes;
  - only switch on if both queue sizes are 0 (both reset paths clear them).
- **Must stay off:** in the bonus stage, menus, the ending and any sequencer mode, because they reuse the RAM or write the table themselves. Every route into them has to pass an off point. A missed one would put sprite writes into the sequencer's data.
- **Two-player games** only add writes to `s_player_data_array`, so they don't affect this.

**Layout:**
- **`opt.asm` hooks:** pad to the size of the code they replace, so existing save states (`output/profiling/_work/states/`) still load for lockstep checking. That's how `OPT_GSU_ONE_PIECE` and `OPT_COLLISION_TEST` were done.
- **New code:** at the end of `src/opt/opt_end.asm`.

## Checking it

- Lockstep demos in all four levels, flag on against flag off.
- `tools/profiling` lockstep runs from the `showdown_3`, Cluck and boss explosion states, made with a lockstep build that puts its test code at the end of the ROM. The `state_lock.sh` scratch script did this; recreate it from `demo_bench.sh`.
- Because the table is now written once per VBlank instead of entry by entry, compare the sprite table after every VBlank, not just at the end of a run.
- Separate runs through the bonus stage, a menu and the ending, to check the off points.
- Known run-end artifacts that aren't real differences: stack bytes, CRAM caught mid-upload, and single timing bytes (for example `$FF0001`, `$FFF2C5`) that vary with the end frame.

## Alternatives already looked at

- **One RAM copy written by the main loop, with no A/B pair:** a VBlank landing mid-update would send half the next frame, which is a visible difference.
- **Copying all 640 bytes at every swap:** about 2,800 cycles, most of the gain.
- **Lookup tables for piece sizes:** a 68000 indexed table read costs about as much as the shifts it replaces, and it needs a spare address register, which the fast path doesn't have. That saves only 25–35 cycles a piece.
