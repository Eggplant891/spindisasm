# Code shared with Segapede and Treasure Tails

Two other Sega Technical Institute (STI) projects have surviving source code.
Parts of that code are also in Sonic Spinball. This file lists every Spinball
function and data block that overlaps with them, and how close each one is.
Measured November 2026 against the USA build.

- **Segapede** (STI, 1993–94, Sierra C): `SEGAPEDE/` source tree with its
  makefile and toolchain. It includes `COLLIDE.C`, the Spinball bonus-stage
  collision code, dated 1993-09-09.
- **Treasure Tails** (STI, Feb–Apr 1993, unreleased; Ken Rose and Earl
  Stratton, starring Tails): about 3,600 lines of CWEB (`.W` files, literate
  C). An archive of the same project holds a built ROM (`tt.bin`, linked
  1993-04-06), the Sierra link map (`TT.MAP`), the compiler listing
  (`TTALES.LST`) and the generated C for that exact build (`TTALES.C`).

Treasure Tails is the older code base. Segapede's engine is a near-verbatim
descendant of it (I/O queue, palette fades, `ExpandLZ`, start-up code, sprite
drawing). Spinball took a smaller part: the bonus-stage animation and sprite
code, and the sound driver.

## How similarity was measured

- **Compilation:** the C was compiled with Microtec MCC68K 4.3K (`-Og -Oe`) and
  compared with the ROM, first by normalised instructions and then by bytes
  after assembling and linking at the ROM addresses. "Exact" means every
  instruction (or byte) is the same.
- **Logic:** statement-by-statement reading of the source against the
  disassembly, for code that can't be compiled as-is (it's assembly, or the
  surviving source is an earlier version).

Spinball was compiled with MCC68K 4.2A–4.2D, not with Sierra C. 4.3K is the
nearest version available, so some differences remain that come from the
compiler and not from the source. They are listed in
[Compiler differences](#compiler-differences-42-against-43k). Where a "4.2
rule" figure is given, the 4.3K output was adjusted for the one difference
that is understood well enough to apply automatically (the redundant `tst`).

Treasure Tails' own ROM confirms that the studio's Sierra C output looks
nothing like Spinball's. Its compiled `AnimateCreature` uses `link a6`, saves
registers through the frame, calls with PC-relative `jsr` and sign-extends
`char` arguments to `long`. Spinball's compiled code does none of these.

## Summary

| Spinball | Address | Source | Compilation | Logic |
|---|---|---|---|---|
| `bsearchtan`, `atan2` | `$F7D8E`–`$F7E8D` | Segapede `MATH.C`, `COLLIDE.C` | `atan2` byte-exact; `bsearchtan` 94% | same |
| Bonus-stage collision (11 functions) | `$F7E8E`–`$FA247` | Segapede `COLLIDE.C` | 84–100% each; 4 byte-exact with the 4.2 rule | same |
| Collision data tables | `$D338E`–`$D3B29` | Segapede `COLLIDE.C` | byte-identical | same |
| `BonusStage_AnimateCreatureParts` | `$F780E` | Treasure Tails `ANIM.W` pattern | byte-exact | same, in a loop |
| `BonusStage_AnimateCreature` | `$F785A` | Treasure Tails `AnimateCreature` | byte-exact | same |
| `BonusStage_BeginAnimation` | `$F789A` | name from `COLLIDE.C`, body in Treasure Tails style | byte-exact | same |
| `BonusStage_SortCreatures` | `$F78C6` | none found (written to fit) | instruction-exact | — |
| `BonusStage_DrawCreatures` | `$F798A` | Treasure Tails / Segapede `DrawCreatures` | 77% | rewritten |
| `BonusStage_DrawParts` | `$F7AFE` | Treasure Tails `DrawCreatures` | 86% | rewritten |
| Explosion slots (6 functions) | `$F6A0E`–`$F6BF5` | names `StartExplosion`, `StartSmallExplosion` from `COLLIDE.C`; bodies written to fit | 5 byte-exact; `FindExplosionSlot` differs only by difference 5 | — |
| `BonusStage_EventHandler` | `$F6BF6` | Treasure Tails `DoAnimFlags` | 81% with the 4.2 rules; 98% if 4.3K's register choices are set aside | same role, own body |
| GEMS 68000 interface | `$F5FA6`–`$F628B` | Segapede / Treasure Tails `GEMS.ASM` (2.2) | — | later revision |
| GEMS Z80 driver | `$A882A`, 6,278 bytes | Segapede `Z80.ASM` (2.5) | byte-identical | same |
| 4 FM instruments | in `rom_GEMS_Instruments` (`$AA0B0`) | Treasure Tails `PBANK.ASM` | byte-identical | same |
| Joypad read in `Input_ReadJoypads` | `$F37AA` | Treasure Tails `STARTUP.W` (inline assembly) | identical instructions | same |

## Segapede

### `MATH.C` and `COLLIDE.C`

`COLLIDE.C` is the bonus-stage collision code. Its functions are in the ROM in
the same order as in the file, and they carry their original names in the
disassembly. `bsearchtan` and `atan2` are also in Segapede's `MATH.C`, with the
same `tanTable`.

The ROM matches the retail version of the file: its `#if 1` flipper geometry
and the `9/8/93 kr` fix (`move.w #$FFFF,(a3)` at `$F89A2`), which agrees with
the ROM header date of September 1993. `COLLIDE.C` has its own `#include` lines
disabled (`#if 0`), so it was built inside another file that supplied
Spinball's declarations. That file isn't in the Segapede tree, so the
`Creature`, `DL` and `AnimState` structures, globals and constants had to be
rebuilt from the ROM. Segapede's own `Creature` structure is different.

| Function | Address | Instructions (4.3K) | With 4.2 rule | Bytes (4.2 rule) | Remaining differences |
|---|---|---|---|---|---|
| `bsearchtan` | `$F7D8E` | 93.9% | 93.9% | 92.3% | one block of the `for(;;)` placed differently |
| `atan2` | `$F7DDC` | exact | exact | exact | — |
| `CheckRobotnikCollision` | `$F7E8E` | 95.3% | 95.5% | 95.4% | `ballCount` low-word index; argument saved on the stack; different `roboParts` address caching |
| `CheckDropCollision` | `$F8578` | exact | exact | exact | — |
| `CheckEggCollision` | `$F866C` | 84.2% | 84.6% | 84.8% | ROM caches `roboParts` in `a5`, 4.3K caches `StartSound`, which shifts most lines |
| `CheckCluckCollisions` | `$F89FC` | 99.5% | exact | exact | — |
| `CheckChamberCollision` | `$F8C4C` | 99.5% | exact | exact | — |
| `CheckThumperCollision` | `$F8EAE` | 98.9% | 98.9% | 98.1% | stack pop after `atan2` deferred |
| `CheckSlidingThumperCollision` | `$F90C4` | 98.7% | 98.7% | 99.2% | stack pop deferred |
| `CheckSaucerCollision` | `$F9392` | 98.4% | 98.9% | 98.8% | divisor saved on the stack, not in `d7` |
| `CheckOtherCollisions` | `$F95EC` | exact | exact | exact | — |
| `CheckPlayfieldCollisions` | `$F9656` | 93.0% | 93.7% | 98.3% | register choices; the instruction score is lowered by table labels |
| `DoCreatureCollisions` | `$FA000` | 98.0% | 99.0% | 99.7% | stack pop deferred |
| **Total** | | **95.4%** | **95.8%** | **96.9%** | |

Byte-exact functions: 3 with plain 4.3K output, 5 with the 4.2 rule. The data
tables from `tanTable` to `flipperBaseList` (1,948 bytes) link byte-identical.

None of the remaining differences change behaviour. Each one is a compiler
choice of the kind listed under
[Compiler differences](#compiler-differences-42-against-43k).

`COLLIDE.C` calls `BeginAnimation`, `StartMessage`, `StartExplosion` and
`StartSmallExplosion`, so those names are original. The ROM calls all four with
`bsr.w`, which MCC68K emits only for a function defined earlier in the same
source file. So they were in the same bonus-stage C file as the collision
code, above it. Their bodies are not in the Segapede tree. `StartSound(n)` is
`GEMS_StartSound`, and `AddScore(x)` is a macro (`bonusScore += x;
StartSound(47);`).

### GEMS sound driver

| Part | Segapede | Spinball | Similarity |
|---|---|---|---|
| Z80 driver | `ASM/Z80.ASM`, GEMS 2.5 (1992-05-21) | `$A882A`, 6,278 bytes | byte-identical |
| 68000 interface | `ASM/GEMS.ASM`, 2.2 for MicroTec (1992-03-05), ported to Sierra C 1992-05-14 | `$F5FA6`–`$F628B` | same routines in the same order, but a later revision |

The 68000 interface differs from `GEMS.ASM` in three ways:

- Calls read 16-bit arguments at `$A(a6)` (the low word of each `int`), where
  `GEMS.ASM` reads 32-bit ones at `8(a6)`.
- `GEMS_Init` takes no arguments. It pushes the bank addresses
  (`rom_GEMS_Instruments`, `rom_GEMS_Envelopes`, `rom_GEMS_Sequences`,
  `rom_GEMS_Samples`) itself.
- `GEMS_ApplyPitchBend` sends command `$1E`, which `GEMS.ASM` doesn't have, so
  its name isn't original.

### Segapede code with no overlap

`STARTUP.ASM`, `IO.S`, `UTILS.C`, `MMGR.C` and `MALLOC.C` have no counterpart in
the ROM. `DRAW.C`'s `DrawCreatures` and `ANIM.C` are related to Spinball only
through their common Treasure Tails ancestor (see below): Segapede's
`AnimState` uses table indices, but Spinball keeps Treasure Tails' pointers.

## Treasure Tails

### Bonus-stage animation

Spinball's bonus stage keeps Treasure Tails' animation-step structure. Segapede
replaced it with an indexed table, so this code came to Spinball from Treasure
Tails' line of the code, not from Segapede.

```c
typedef struct ans {            /* Treasure Tails ANIM.W */
    unsigned short *frame;      /* +0 */
    char time;                  /* +4 */
    char flags;                 /* +5: passed to DoAnimFlags */
    struct ans *next;           /* +6 */
} AnimState;                    /* 10 bytes */
```

In Spinball the fields live in a `DL` (display list entry, 32 bytes): `next`
at `+$00`, `prev` (back link) at `+$04`, `screenX` at `+$08`, `screenY` at
`+$0A`, a step counter at `+$0C`, `chBase` at `+$0E`, `anim_time` at `+$10`,
`frame` at `+$14`, `anim_next` at `+$18` and the owner `Creature` at `+$1C`. A bonus-stage
`Creature` (28 bytes) points to its first `DL` at `+$18`.

| Spinball | Treasure Tails | Compilation | Notes |
|---|---|---|---|
| `BonusStage_AnimateCreature` | `AnimateCreature` | byte-exact (64 bytes) | Same statements: `if(!(t->anim_time--))` (post-decrement, as in Treasure Tails; Segapede pre-decrements), then step to `anim_next` and call `DoAnimFlags(a->flags, t)`. |
| `BonusStage_AnimateCreatureParts` | none | byte-exact (76 bytes) | The same body inside `for(t = c->dl; t; t = t->next)`. |
| `BonusStage_BeginAnimation` | none (Segapede has an index version) | byte-exact (44 bytes) | Treasure Tails-style pointer version of Segapede's `BeginAnimation`. |
| `BonusStage_EventHandler` | `DoAnimFlags(char f, CreaturePtr t)` | 81% (98% apart from register choices) | Same signature and role (a `switch` on the flags byte), but `t` is a `DL`. Treasure Tails' body is empty; Spinball's has 31 cases. See below. |

The `char` flags argument is pushed without sign extension in all three
callers, and `DoAnimFlags` is called with `bsr.w`, so it was defined above
them in the same file.

#### `DoAnimFlags` (`BonusStage_EventHandler`)

A reconstruction was compiled and compared (3,026 bytes, 804 instructions).
The ROM's code shows these things about the source:

- **`case 0: break;`** is written out, as in Treasure Tails. The jump table
  starts at 0, not at the first real case.
- **Fall-through.** Case 8 flips the sprite and falls into case 7, and case 10
  falls into case 9. Cases 8 and 10 come first in the source.
- **`goto`.** Cases 11 and 12 set a flag and jump into the case 9 and case 7
  code. Cases 7 and 9 (moving robot parts) jump to the unlink code of case 2
  when a part leaves the screen. With `goto remove` into case 2, MCC68K
  cross-jumps the shared tails exactly as in the ROM. With the unlink code
  written out in each case, one tail is not merged.
- **Sized tables.** The slide tables (`$D3164`, `$D322C`, `$D32B2`) are
  indexed with 16-bit maths, so they were declared with sizes.
- **Unrolled set-up.** Case 26 sets up seven `Creature`/`DL` pairs with the
  same statements each time (probably a macro). The palette copy before it is
  a `do`/`while` loop with the counter increment as its own statement.
- **Explosions.** Cases 4, 25 and 27 call `StartExplosion` with
  `roboParts[n].screenX + (Random >> 11) + (Random >> 11) + 128` and the same
  for `screenY` with 103.

What stays different is the compiler, not the source:

- 4.3K keeps `&ballCount` in `a5` and `roboParts` in `a4`. 4.2 keeps
  `roboParts` in `a5` and reads `ballCount` directly (difference 7). About
  130 lines differ only in that register.
- Differences 3 and 4 (as refined below) account for about 50 lines.
- 4.2 makes a stack frame (`link a6,#0`) for this function. See difference 9.

#### Explosion slots

(The rest of the bonus-stage file is tracked in
[bonus_stage_source.md](bonus_stage_source.md).)

`COLLIDE.C` calls `StartExplosion(x, y)` and `StartSmallExplosion(x, y)`.
In Spinball they come just before `DoAnimFlags`, with four helpers. The five
`bonusParts` DLs at `$FFF218` are shared by all explosions. Each one has a
countdown in `explosionTimer[5]` at `$FFF2B8`.

| Spinball | C name used | Compilation | Notes |
|---|---|---|---|
| `sub_F6A0E` | `FindExplosionSlot` | differs only by difference 5 | Returns the first slot with a zero timer, or else the slot with the smallest timer (start value 500). |
| `BonusStage_AnimateObjectSub_question` | `UpdateExplosionTimers` | byte-exact | Counts down the non-zero timers. |
| `StartExplosion` | `StartExplosion` | byte-exact | Timer 21, explosion frame, animation `$D2E94`. |
| `sub_F6ACA` | `StartShortExplosion` | byte-exact | The same with timer 7 and animation `$D2EE4`. |
| `StartSmallExplosion` | `StartSmallExplosion` | byte-exact | Timer 9, animation `$D2F34`. |
| `sub_F6B92` | `StartDebris` | byte-exact | Timer 12, robot tiles, frame `$CB08C`, animation `$D2F5C`. |

The source details that matter:

- The loops index the array (`explosionTimer[i]`). The compiler makes the
  stepping pointer itself. With a pointer in the source, or with a comma in
  the `for` set-up, 4.3K adds a jump to the loop test at the start.
- The start functions set the first field as `(t = &bonusParts[n])->chBase =
  …`. This makes the compiler compute the value first, then the address with
  16-bit maths, and store through `a0` after a copy to `a2`, as in the ROM.
  The plain statement `t = &bonusParts[n];` gives 32-bit maths and a
  different order.
- The four start functions have the same statements. They were probably a
  macro or copied code.

### Bonus-stage sprite building

Two Spinball functions descend from Treasure Tails' `DrawCreatures`. Both keep
its frame format (sprite count, x and y registration, then four words per
sprite, starting at word 3), its visible-height test `ty > 32 && ty < 380`
(`$20`/`$17C`) and its `hp & 0x1ff` test ("don't let it sit at 0").

| Spinball | Compilation | Logic |
|---|---|---|
| `BonusStage_SortCreatures` | instruction-exact | Two-way bubble sort of `drawOrder` (`long` thing indices at `$FF1054`, count `$FF5894`) by `things[].Ypos.l`. No source was found; the C was written to fit. |
| `BonusStage_DrawCreatures` | 77.1% (89% if one register swap is ignored) | Walks the sorted things, then each thing's `DL` list. Has Segapede's horizontal-flip branch and writes the fields in Segapede's order (`vp`, `cell`, `size`, `link`, `hp`). Adds `xShake` (`$FF3CB2`) to every x position and ends the sprite list like both sources. |
| `BonusStage_DrawParts` | 85.9% | Treasure Tails layout for the five `DL`s at `$FFF218`: skips entries with `screenX` 0, calls `BonusStage_AnimateCreature`, no flip branch, no list terminator. |

Unlike both sources, these two functions advance the sprite pointer and the
frame index only when a sprite is kept. After a sprite is rejected by the `hp`
test, the next pass reads the same frame entry again. The sprite table is
`SpriteDef spriteAttributes[80]` at `$FFA674`, which ends exactly at the
`long` sprite count `s_bonus_stage_sprite_count` (`$FFA8F4`; the main game uses the same RAM for `s_loaded_vdp_sprites`).

What is left in the two drawing functions is the compiler, not the logic: the
unfolded start values of `&bonusParts[i]` and `&st[n+3]`, the low-word index of
`sprite`, a register swap between `t` and `st`, and a pointer copy before the
final store. `BonusStage_DrawCreatures` has no test before its first `DL`, so
its source used a loop tested at the bottom.

### Hand-written assembly

Treasure Tails' `<Read one controller>` block (inline `asm()` in `STARTUP.W`)
is the core of `Input_ReadJoypads` in the cutscene and frontend module,
instruction for instruction, once for each port (`$F37B0` and `$F37DA`, 40
bytes each, identical in both ROMs). The surrounding code differs. The
cold-start port set-up in `cstart` shares only its first three instructions
(`moveq #$40,d0` and the writes to `$A10009`/`$A1000B`). Both sequences look
like Sega's standard sample routines, so this is weaker evidence than the
compiled code: the two programmers may each have copied them from Sega's
documentation.

### Sound data

Treasure Tails links GEMS 2.2: its `Z80.ASM` is the same as Segapede's
`Z80.22`, and its `GEMS.ASM` is Segapede's apart from white space. Spinball has
the later 2.5 driver. Four FM instruments in Treasure Tails' patch bank are
byte-identical to Spinball's:

| Treasure Tails patch | Spinball patch |
|---|---|
| 13 | 89 |
| 34 | 85 |
| 40 | 41 |
| 66 | 43 |

No other instrument and no art (Sega logo, digit font, Miles sprites, path
tiles) is shared.

### Treasure Tails code with no overlap

Every other function in `TTALES.C` was compiled and compared with every
Spinball function, and the whole of `tt.bin` was searched in the Spinball ROM
for shared byte runs. Nothing else matches:

- **Engine:** `main`, the memory manager (`AllocMem`, `FreeMem`, `InitHeap`),
  the I/O request queue (`DoIO`), the interrupt handlers, `WaitTOF`, the VDP
  register table and the Sega logo.
- **State machines:** Treasure Tails' table-driven `fsm()` runs records of
  `{test, next, attribute, flags}`. Spinball's state machines (game state,
  player state, animation scripts) are all `switch` statements or bytecode
  interpreters.
- **Compression:** `ExpandLZ` (Mark Cerny's LZ, modified by Scott Chandler)
  isn't used. Spinball's level tiles use a hand-written LZSS decoder (SSC), and
  its cutscene and bonus-stage art use LZW.
- **Palettes:** `InterpolateColor`, `FadeIn` and `FadeOut` share only the idea
  of a linear blend with the cutscene routines
  (`Sequencer_AnimatePaletteGradient_question`, `Sequencer_FadeToBlack`).
  Spinball's versions read colours back from CRAM, use 4-bit bit-fields and
  32-bit maths, and have no rounding bias. The main game's fades step each
  channel once per frame instead.
- **Gameplay:** the path scrolling, Miles' movement and the square logic.

## Compiler differences (4.2 against 4.3K)

These are seen consistently in the ROM and explain every difference that
remains in the tables above. Only the first is applied in the "4.2 rule"
figures for the collision code. The `DoAnimFlags` figure also applies the
refined forms of 3 and 4. [bonus_stage_source.md](bonus_stage_source.md) also
applies 11.

1. **Redundant `tst`:** 4.2 keeps `tst.<size> Dn` between an instruction that
   writes `Dn` and a branch on it. 4.3K removes it. This holds for every such
   branch from a C `if` in the collision code.
2. **Deferred stack pop:** after a call inside a branch, 4.2 pops the
   arguments where the paths join, together with later pops. 4.3K pops them
   straight away.
3. **Saved values:** 4.2 saves a value across a call with `move.l d0,-(sp)`;
   4.3K uses a spare data register. When 4.3K also saves on the stack, it
   pops into a scratch register and adds the word (`move.l (sp)+,d1` /
   `add.w d1,d0`). 4.2 adds straight from the stack (`add.l (sp)+,d0`).
4. **Low-word index:** for a sized array indexed by a `long` variable, 4.2
   uses the variable's low word (`move.w ballCount+2`, `move.w sprite+2`) and
   16-bit maths. 4.3K uses all 32 bits. In `DoAnimFlags`, 4.3K uses the low
   word for element access (`things[ballCount + 8].type = 8`) but 32 bits and
   `adda.l` for an element's address (`&things[ballCount + 8]`). 4.2 uses the
   low word and `lea (a0,d0.w)` for both.
5. **Start value of a stepped pointer:** when a loop steps a pointer through
   an array, 4.2 computes its start from the index register even when the
   index is a known constant (`&bonusParts[i]` after `i = 0`, `&st[n+3]` after
   `n = 3`). 4.3K folds the constant in.
   In the bonus-stage file this happens for every loop with a `short`
   counter that starts at 0. Loops with a `long` counter are the same in
   both versions.
6. **Pointer copy before a store:** 4.2 copies an address into the pointer
   register before a final store (`movea.l a0,a2` / `clr.b 3(a2)`); 4.3K
   stores through `a0` directly.
7. **Register caching:** the two versions sometimes keep a different value in
   an address register (for example `roboParts` against `StartSound`), which
   shifts every later line that uses it.
   They can also cache the same values but give them to the registers in a
   different order. In `FlipperStateMachine` both keep `&ballCount`,
   `things` and the two flipper counters in `a2`–`a5`, in a different order.
   The order of the declarations in the C does not change 4.3K's order (all
   24 orders of those four declarations give the same registers), so this
   cannot be fixed in the source.
   4.2 also keeps loop-invariant addresses in free registers when the loop
   uses them only once per pass (`RunFlippersUpdate`, the object loop of
   `RunUpdate_BonusStage`). 4.3K uses absolute addresses for those.
8. **Block order:** 4.2 sometimes places a block of a loop differently, for
   example one block of `bsearchtan`'s `for(;;)`.
9. **Empty stack frame:** 4.2 builds a frame with no locals (`link a6,#0`,
   arguments read through `a6`, no final stack pop before `unlk`) in some
   functions. 4.3K doesn't, unless forced with `-Kf`, which then gives the
   same prologue and epilogue as the ROM. The other functions in the same file
   have no frame, so `-Kf` wasn't the build setting. Only four C functions in
   the ROM do this: `Level_SetState`, `OSD_QueueMessage`, `DoAnimFlags` and
   `sub_FF64A`. The first three are large `switch` functions. The trigger is
   not known. It is not a `char` or `short` argument, and not a local
   variable that ends up in a register.

10. **16-bit multiply:** for `(long)(short)a * (long)(short)b`, 4.3K uses
    `muls.w`. 4.2 sign-extends both operands and calls the 32-bit multiply
    (`__lmul`). With only one operand cast, 4.3K also calls `__lmul`, but
    then one `ext.l` is missing. Seen in `BallPhysics`.
11. **Loop entry test:** when a loop counter starts at a constant that
    passes the loop test, 4.2 leaves out the jump to the test before the
    first pass. 4.3K does this only when the counter's set-up comes just
    before the loop. After a call, or with a comma in the `for` set-up, it
    adds `bra.s` to the test. Seen in `MakeScoreString` and `JackpotRise`.

12. **Port address temporaries:** for a write to a constant address
    (`*(short *)0xC00000 = x`), 4.2 computes `x`, loads the address into
    `a0`, stores `a0` in a stack slot and writes through `a0`. Each block of
    code has its own slot, and writes in the same block share one. 4.3K
    writes to the absolute address. A pointer variable in the C does not
    give the 4.2 form: 4.3K removes it, and with `volatile` it stores the
    address before it computes `x`. Seen in `RunUpdate_BonusStage`, where
    these slots make up the whole stack frame. Open.

13. **Struct copy with a post-increment:** for `*f = *src++` (10-byte
    structs), 4.2 copies byte by byte with a `dbf` loop. 4.3K copies two
    longs and a word, as both versions do for `*f = *src`. Seen in
    `Level_InstantiateFlippers`.

14. **Comparison result in a `char`:** for `flag = a == b ? 0 : 1;` 4.2
    sets the register with `moveq #0` or `moveq #1` in two branches. 4.3K
    uses `clr.b` for the 0 (as 4.2 also does for a plain `flag = 0;`).
    `flag = a != b;` gives `sne` and `andi.l #1` in 4.3K. Seen at the
    start of `Level_TriggerOSDMessage`.

The same list explains the main-game files done so far (the flippers and
the OSD file, see [main_engine_source.md](main_engine_source.md)), with
differences 13 and 14 added.

MCC68K 4.4 is further from the ROM than 4.3K, and 3.3K can't compile ANSI
prototypes. The 4.2 binaries haven't been found.
