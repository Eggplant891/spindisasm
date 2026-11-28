# The bonus-stage source file

The calls in the ROM show that the whole bonus stage, `$F62F4`–`$FE375`, was
one C source file (see [source_files.md](source_files.md)). This document
tracks the work to write that file again as C that compiles to the same code.
It lists each function in ROM order, how close the compiled C is, and what
the code shows about how the original was written. Measured November 2026
against the USA build.

The compiler is Microtec MCC68K 4.3K with `-Og -Oe`. Spinball was compiled
with 4.2, which is not available. The known differences between the two are
listed in [shared_source.md](shared_source.md#compiler-differences-42-against-43k).
"4.2 rules" means the 4.3K output with those differences undone where they
follow a fixed pattern (differences 1, 3, 4, 5 and 11).

The C is in [decompiled/bonus/](../decompiled/bonus/), in parts in ROM
order.

## Functions

"Exact" means every instruction is the same. "Byte-exact" means the
assembled and linked bytes are the same as the ROM. A difference number
refers to the list of compiler differences.

| Address | Disassembly label | C name used | Source | Result |
|---|---|---|---|---|
| `$F62F4` | `BonusStage_UnknownStateSetter` | `UpdateEyes` | written to fit | byte-exact |
| `$F6382` | `sub_F6382` | `UpdateTableShake` | written to fit | byte-exact with the 4.2 rules |
| `$F641C` | `BonusStage_Multiball_UpdateScoreString` | `MakeScoreString` | written to fit | byte-exact with the 4.2 rules |
| `$F64EC` | `BonusStage_OSD_Update_Queue` | `QueueScoreMessage` | written to fit | byte-exact with the 4.2 rules |
| `$F65A2` | `StartMessage` | `StartMessage` | name from `COLLIDE.C` | byte-exact |
| `$F6A0E` | `sub_F6A0E` | `FindExplosionSlot` | written to fit | byte-exact with the 4.2 rules |
| `$F6A4C` | `BonusStage_AnimateObjectSub_question` | `UpdateExplosionTimers` | written to fit | byte-exact |
| `$F6A66` | `StartExplosion` | `StartExplosion` | name from `COLLIDE.C` | byte-exact |
| `$F6ACA` | `sub_F6ACA` | `StartShortExplosion` | written to fit | byte-exact |
| `$F6B2E` | `StartSmallExplosion` | `StartSmallExplosion` | name from `COLLIDE.C` | byte-exact |
| `$F6B92` | `sub_F6B92` | `StartDebris` | written to fit | byte-exact |
| `$F6BF6` | `BonusStage_EventHandler` | `DoAnimFlags` | Treasure Tails signature | 81% with the 4.2 rules; 98% apart from register choices (difference 7) and the frame (difference 9) |
| `$F780E` | `BonusStage_AnimateCreatureParts` | `AnimateCreatureParts` | Treasure Tails pattern | byte-exact |
| `$F785A` | `BonusStage_AnimateCreature` | `AnimateCreature` | Treasure Tails | byte-exact |
| `$F789A` | `BonusStage_BeginAnimation` | `BeginAnimation` | Treasure Tails style | byte-exact |
| `$F78C6` | `BonusStage_SortCreatures` | `SortCreatures` | written to fit | exact |
| `$F798A` | `BonusStage_DrawCreatures` | `DrawCreatures` | Treasure Tails / Segapede | 77% |
| `$F7AFE` | `BonusStage_DrawParts` | `DrawBonusParts` | Treasure Tails | 86% |
| `$F7C08` | `BonusStage_BallPhysics` | `BallPhysics` | written to fit | differs only by difference 10 (the two squared velocities) |
| `$F7D8E` | `bsearchtan` | `bsearchtan` | Segapede `MATH.C` | 94% (difference 8) |
| `$F7DDC` | `atan2` | `atan2` | Segapede `COLLIDE.C` | byte-exact |
| `$F7E8E`–`$FA247` | `CheckRobotnikCollision` … `DoCreatureCollisions` | same | Segapede `COLLIDE.C` | 84–100%; 4 byte-exact with the 4.2 rules (see [shared_source.md](shared_source.md#mathc-and-collidec)) |
| `$FA248` | `BonusStage_FlipperStateMachine` | `FlipperStateMachine` | written to fit | same instructions apart from the order of the four cached address registers (difference 7) |
| `$FA536` | `BonusStage_JackpotRisingTick` | `JackpotRise` | written to fit | byte-exact with the 4.2 rules |
| `$FA588` | `RunUpdate_BonusStage` | `RunUpdate_BonusStage` | written to fit | 94% of instructions and 93% of bytes with the 4.2 rules; the rest is differences 2, 4, 5, 7, 9 and 12 (see below) |

Every function in the file now has C, and the whole file compiles as one
unit, with the functions in ROM order and `COLLIDE.C` in the middle. The
compiler then makes the `bsr.w` calls and the `jsr (pc)` calls between the
functions by itself. With the 4.2 rules, the file is 95% identical to the
ROM byte for byte. 21 of the 35 functions are byte-exact, and the
`COLLIDE.C` data tables link byte-identical. The scores in the table are
from the separate tests. In the whole file, `CheckRobotnikCollision` (96%),
`CheckPlayfieldCollisions` (95%), `DrawCreatures` (80%) and
`RunUpdate_BonusStage` (95%) are a little closer to the ROM, because the
compiler sees the real definitions of the other functions.

### `RunUpdate_BonusStage`

This is nearly half of the file. Its argument selects the bonus round, and
it returns the score (negative if robot parts were still moving at the
end). It has three parts:

1. **Set-up.** It clears the state with `memset` (`sub_FFA4A`), loads the
   tiles and palettes, draws the two planes, and sets up the balls, the
   table parts, the objects of the round and Robotnik's head parts.
2. **Main loop.** Each pass reads the pad (with pause and tilt), runs the
   collision, flipper and eye code, and moves every object with a `switch`
   on its type (0 to 13). Then it draws the sprites and sends the scroll
   and sprite table to the VDP, cycles the palette, shows the round's
   messages and serves the next ball.
3. **End.** It pays a bonus for the round through `JackpotRisingTick`,
   shows the last message, waits for a button or a time limit and fades
   out.

What the code shows about the source:

- The `memset` sizes are `sizeof` values. They show `things[20]` (not 16)
  and `roboParts[15]`.
- `word_C6EEE` and `word_C734E` are IDA labels for two bytes before the
  start of the two tile layouts. The mirrored half of each row reads the
  layout backwards from the current position.
- The plane loops step a pointer through the layout. As in
  `MakeScoreString`, either the source had the pointer or 4.2 made it.
- The pad variables are `volatile`, so the pad is read again in each pass
  of the pause loops. The button flags are plain `char`.
- `explosionTileBase` is copied into a local variable inside the first
  expression that uses it, and `base + 0x2800` has its own variable.
- Objects other than types 1, 2 and 4 get a perspective position: a binary
  search in the depth table at `$D1E94` gives the screen row, and the X
  position is scaled by that row.
- The ball frame comes from a tree of 15 comparisons on its Y position.
  Three leaves give the same frame on both sides, which looks like copied
  code.
- Round 2 uses its own chamber score and message tables (`$D20F0`,
  `$D210C`), not the ones in `COLLIDE.C`.
- The source has a project hook (`FEATURE_BONUS_MODE`) that the comparison
  skips.

What stays different is the compiler: the VDP port temporaries
(difference 12, which also makes the stack frame of difference 9), which
values 4.3K keeps in registers (difference 7), the start address of stepped
pointers (differences 4 and 5) and one deferred stack pop (difference 2).

## How the source was written

These points come from the functions above. Each one was tested: the form
given here compiles to the ROM's code, and the obvious other forms do not.

- **Arrays, not pointers, in loops.** Loops index arrays
  (`explosionTimer[i]`). The compiler makes the stepping pointer itself.
- **Loop entry tests.** When a loop counter starts at a constant that passes
  the test, the ROM never jumps to the test before the first pass. 4.3K
  leaves the jump out only when the counter's set-up comes just before the
  loop. With a comma in the `for` set-up (`for(i = 10, p = &s[i]; …)` in
  `MakeScoreString`), or with a call between the set-up and the loop
  (`JackpotRise`), 4.3K adds the jump. This is a compiler difference
  (difference 11), not a source difference.
- **Pointers where the code steps through a string.** `MakeScoreString`
  steps a pointer `p` through the string as it compares characters, and
  copies with `s[j++] = s[i++]`.
- **A pointer set at the top of the loop body.** `QueueScoreMessage` sets
  `m = &osdMessages[i]` first in the loop and uses `m` in the body. With
  `osdMessages[i].field` everywhere, 4.3K computes the address again inside
  the body.
- **Assignment inside an expression.** The explosion functions set their
  first field with `(t = &bonusParts[n])->chBase = …`. This gives the ROM's
  order: the value first, then the address with 16-bit maths, then a copy to
  `a2` and a store through `a0`.
- **`goto` into other cases.** In `DoAnimFlags`, cases 11 and 12 jump into
  the code of cases 9 and 7, and cases 7 and 9 jump to the unlink code of
  case 2 (`goto remove`). The compiler then merges the shared code as in the
  ROM.
- **Explicit `case 0: break;`** and an explicit last case (`case 5: break;`
  in `UpdateTableShake`) put those entries in the jump table.
- **`short` casts in a `long` product.** `BallPhysics` squares each velocity
  as `(long)(short)(v >> 8) * (long)(short)(v >> 8)`. The ROM sign-extends
  both operands and calls the 32-bit multiply. 4.3K uses `muls.w` for this
  product (difference 10).
- **Bounce code.** The three wall checks in `BallPhysics` use
  `-(v * 3) / 4` for the new speed. Two of them test the same speed twice
  (`v > 0 && v > 0`), which looks like copied code.
- **Shared case code.** In `FlipperStateMachine`, case 1 plays a sound and
  falls into case 13. Cases 2, 3 and 4 share their code with cases 12, 11
  and 10, which play the same frames as the flipper comes back down.
- **One call for each message.** `StartMessage` returns at once if the
  message is 12 while robot parts move, or if the last message was 18
  (`TILT`). Otherwise it clears the OSD queue, plays sound 122, and has one
  `case` for each message number. Each case is a single call,
  `OSD_QueueMessage(a, b, c, d, e, text)`, with five constants and the
  text. In the ROM, the argument pushes of the 50 cases form a web of
  shared code. That is the compiler's cross-jumping. The source was a
  plain list of calls.
- **Copied blocks.** The four explosion start functions have the same
  statements, and so do the seven set-up blocks in `DoAnimFlags` case 26.
  They were probably macros.

## Data found

| Address | C name used | Type | Use |
|---|---|---|---|
| `$FF40C0` | `headParts` | `DL[8]` | Robotnik's head parts. `UpdateEyes` moves parts 0 and 4 to follow ball 0. |
| `$FF5898` | `shakeState` | `short` | Table shake state, 1 to 5. |
| `$FF3CB2` | `xShake` | `short` | Horizontal shake offset. |
| `$FF5738` | `lastScore` | `long` | Score last shown in the OSD; −1 forces a new message. |
| `$FFF218` | `bonusParts` | `DL[5]` | Explosion sprites. |
| `$FFF2B8` | `explosionTimer` | `short[5]` | Countdown for each explosion sprite. |
| `$FF5480`, `$FF5484` | `robotTileBase`, `explosionTileBase` | `long` | Tile bases. The code uses their low words. |
| `$FF547C` | `partsMoving` | `short` | Set when robot parts start to move. |
| `$FFEE7A` | `lastMessage` | `short` | The last message that `StartMessage` started. |
| `$FFAB74`, `$FF7846` | `rightFlipperButton`, `leftFlipperButton` | `short` | Set when a flipper button is pressed; cleared each frame by `FlipperStateMachine`. |
| `$FFF1EE`, `$FF55A6` | `rightFlipperCounter`, `leftFlipperCounter` | `short` | Flipper state, 0 to 14. |
| `$FFF1EC`, `$FF55A4` | `rightFlipperPhase`, `leftFlipperPhase` | `short` | Flipper position, 0 to 6, for the collision code. |

The flippers are `things[ballCount + 5]` (right) and `things[ballCount + 4]`
(left).

The OSD message slots at `s_OSD_msg_array` are `$48` bytes each: a mode
(`long`) at `+$00`, the text (`char[40]`) at `+$12`, its length at `+$3E`
and its start column at `+$40`.
