# Source files of the USA build

Sonic Spinball was linked from many C and assembly source files. The source is
lost, but the way each call is encoded shows which functions were in the same
file. This document gives the rules, the files they prove, and the parts that
stay open. Measured November 2026 against the USA build (`sbbuilt.bin`), 485
functions.

## Rules

MCC68K and the assembler encode a call in one of three ways:

| Encoding | Bytes | Meaning |
|---|---|---|
| `bsr.w` | `6100 xxxx` | Callee is in the same file and defined **earlier**. MCC68K writes `bsr.w` only for this case. |
| `jsr (d16,pc)` + `nop` | `4EBA xxxx 4E71` | Callee is in the same file and defined **later**. The compiler writes a plain `jsr` for a callee that is not yet defined. The assembler (Microtec ASM68K with `OPT PCR`) reserves 6 bytes for it, then finds that the symbol is local, encodes it PC-relative in 4 bytes and fills the last 2 with a `nop`. |
| `jsr abs.l` | `4EB9 xxxxxxxx` | Callee is in **another** file. Only the linker can resolve it. |

The ROM is consistent with these rules everywhere:

- 667 same-file calls (427 `bsr.w`, 222 `jsr (pc)`, 18 others) and 2,234
  absolute calls. **No** absolute call goes to a function that the same-file
  calls put in the caller's file.
- **No** `bsr.w` goes forward.
- Every backward `jsr (pc)` is in hand-written code (GEMS,
  `AnimSequence_Begin`). Compiler output never has one, because the compiler
  already writes `bsr.w` for an earlier callee.
- All 157 forward `jsr (pc)` calls in compiler output have the padding `nop`.
  The 65 `jsr (pc)` calls in hand-written code have none, because there the
  programmer wrote `(pc)`. So the C files were assembled with `OPT PCR`.
  MCC68K 4.3K writes `OPT NOPCR` at the top of its output, so the original
  build either used a compiler that wrote `PCR` or set the option some other
  way.

Example: `AwardScore` (`$D3E70`) calls `GEMS_PlayJingle` and `GEMS_StartSound`
with `jsr (pc)`, so the file that holds `AwardScore` goes on to at least
`$D56E0`. In the bonus stage, `BonusStage_EventHandler` calls
`BonusStage_BeginAnimation`, which comes after it, with `jsr (pc)`. The
collision code calls the same function, which comes before it, with `bsr.w`.

The linker places each file's code as one block, in link order. So:

1. A same-file call puts every function between caller and callee in one
   file.
2. An absolute call between two functions means that at least one file
   boundary is somewhere between them. If the two functions are neighbours,
   the boundary is exactly between them.
3. A change from compiler output to hand-written code is probably a file
   boundary. This rule depends on a classifier, so it is weaker (see
   [Compiler output or hand-written](#compiler-output-or-hand-written)).

## Results

- The same-file calls join the 485 functions into **196 groups**. 35 groups
  have two or more functions. Each group is in one file. A file can hold more
  than one group.
- **5 boundaries** are proven by calls between neighbouring groups.
  **33 more** are changes between compiler output and hand-written code.
- The absolute calls need at least 19 more boundaries (24 with the C/asm
  changes). So the code has **at least 25 files** (calls only), or **at least
  51** with the C/asm changes. The upper limit is 196.

### Files with two or more functions

These are certain. "Kind" is the classifier's result (C = compiler output).

| Range | Kind | Functions | Contents |
|---|---|---|---|
| `$D3E70`–`$D56E0` | C | 22 | `AwardScore` … `GEMS_MuteAllSounds`: start-up, main loop, level start and tally, `Level_SetState`, and the C wrappers around GEMS (`GEMS_StartSound`, `GEMS_PlayJingle`) |
| `$D574E`–`$D6560` | C | 15 | `RunAnimatedObjectsUpdate` … `AnimObj_UpdateActivationStates`: animated-object state machine and the `AnimCallback_*` functions |
| `$D656E`–`$D66AE` | asm | 4 | `AnimObj_UpdatePosition_InlineForA1` … `AnimObj_UpdateSprite` |
| `$D69B6`–`$D6A04` | asm | 3 | `Util_rand`, `Util_RandomInRange`, `Util_RandomMod` |
| `$D7B32`–`$D81D8` | C | 8 | Game-sprite linked list and VDP sprite records |
| `$D81D8`–`$D83B2` | C | 3 | `VDP_LoadSprites`, active sprite array initialisation |
| `$D84F2`–`$D857C` | C | 3 | `VDP_Initialise` and the sprite-data initialisation |
| `$D8F22`–`$DB69C` | C | 5 | `RunUpdate_ToxicCaves`, minecart, object-hit handlers |
| `$DB7CC`–`$DDE6C` | C | 22 | `SetPlayerAnimation` … `RunCameraUpdate`: the player (collision, pinball physics, `RunPlayerUpdate`) and the camera |
| `$DDF5A`–`$DE08E` | C | 2 | `Flippers_PlayAnimation`, `RunFlippersUpdate` |
| `$DE774`–`$E1956` | C | 15 | `Util_strlen` … `Level_TriggerOSDMessage`: number-to-text helpers and the OSD (message queue and animation) |
| `$E1B5A`–`$E1FC6` | C | 7 | `BonusStage_InitialiseForCurrentLevel` … `AnimObj_CreateInstance` |
| `$E2018`–`$E2F94` | C | 2 | Lava Powerhouse countdown message and `RunUpdate_LavaPowerhouse` |
| `$E2FF0`–`$E4B64` | C | 14 | Lava Powerhouse doors, switches, collision and logic |
| `$E509C`–`$E6240` | C | 4 | Lava Powerhouse steam arena and player collision |
| `$E65DA`–`$E7548` | C | 6 | Toxic Caves player collision |
| `$E7548`–`$E9D3A` | C | 11 | Toxic Caves triggers and boss destruction |
| `$E9D3A`–`$EACA6` | C | 3 | Showdown initialisation and player collision |
| `$EB0EA`–`$ED026` | C | 5 | Showdown objects and `RunUpdate_Showdown` |
| `$ED044`–`$EDB1A` | C | 9 | Showdown events, triggers, collision and logic |
| `$EDDF2`–`$EF4E8` | C | 2 | `RunUpdate_TheMachine` and its platform |
| `$EF50E`–`$F10C2` | C | 13 | The Machine power chamber, tubes, collision and logic |
| `$F2652`–`$F2C82` | C | 6 | Mount Mobius and Robotnik cutscenes |
| `$F2C82`–`$F2E26` | C | 2 | Prologue cutscene |
| `$F2E26`–`$F3148` | C | 2 | `MainMenu_Run`, `MainMenu_PaletteCyclingRoutine` |
| `$F37AA`–`$F4050` | asm | 36 | Cutscene and front-end hardware layer: `Input_ReadJoypads`, VDP register, VRAM, CRAM and VSRAM helpers, tile layouts (`src/cutscenes/helpers/vdp.asm`) |
| `$F4050`–`$F42FE` | asm | 5 | Sequencer sprite and tile loading |
| `$F4538`–`$F48FE` | asm | 2 | `AnimSequence_Begin`, `Sequencer_ExecuteCommand` and the sequencer command handlers |
| `$F5122`–`$F54F8` | C | 2 | Intro cutscene palette loading |
| `$F5A5E`–`$F5B9E` | asm | 2 | LZW decompression |
| `$F5B9E`–`$F5FA6` | C | 6 | `Application_LoadAssetsToReturnToFrontend`, `Cutscene_EndingSequence`, starfield |
| `$F5FE4`–`$F62F4` | asm | 30 | The GEMS 68k interface (`GEMS.ASM`), with `GEMS_ApplyPitchBend` and the VBlank callback code |
| `$F62F4`–`$FE376` | C | 35 | **The whole bonus stage**: state, OSD, explosions, `BonusStage_EventHandler`, the Treasure Tails animation code, `bsearchtan`/`atan2`, all of Segapede's `COLLIDE.C` functions, the flippers and `RunUpdate_BonusStage` |
| `$FED7E`–`$FF8B8` | C | 14 | Options menu, credits, high scores, globals reset |
| `$FF8E6`–`$FF9DE` | asm | 4 | Runtime division and remainder (`MCC68K*.LIB`) |

Notes:

- **Bonus stage.** Segapede has `COLLIDE.C` as a separate file. In Spinball the
  collision functions are in the middle of one file that starts at `$F62F4`
  and ends with `RunUpdate_BonusStage`. `RunUpdate_BonusStage` calls functions
  near the start of that file with `bsr.w`. So Spinball either put the
  collision code straight into the bonus-stage file or `#include`d
  `COLLIDE.C`. This matches the `bsr.w` calls to `BeginAnimation`,
  `StartMessage`, `StartExplosion` and `StartSmallExplosion` found during the
  `COLLIDE.C` comparison.
- **GEMS.** The C wrappers (`GEMS_StartSound`, `GEMS_PlayAudio`,
  `GEMS_PlayJingle`) are in the main C file at `$D3E70`, not in `GEMS.ASM`.
  `VBlank_ExecuteCallbacks` (`$F62B8`, jumped to from `IRQ_VBlank`) is in the
  same block as `GEMS.ASM`.
- **Levels.** Each level has more than one file. For example, Lava Powerhouse
  has at least three: one from `$E2018`, one from `$E2FF0` and one in
  `$E4B64`–`$E6240`.

### Boundaries that stay open

Most single-function groups have no calls to their neighbours, so the calls
can't show if they are in the same file. Areas with many open boundaries:

- `$D56E0`–`$D8F22`: small engine helpers (animation, math, palette, VDP
  helpers, screen transitions). The math and memory helpers at
  `$D656E`–`$D6A50` are mostly hand-written. They are probably one assembly
  file, but no call proves it.
- `$E1956`–`$E2018`: level initialisation helpers between the OSD file and
  Lava Powerhouse.
- `$EACA6`–`$EB0EA`: twelve small Showdown hatch and machine functions. At
  least one boundary is between them and `Showdown_OnEventTrigger`.
- `$F2554`–`$F37AA` and `$F42FE`–`$F5A5E`: cutscene effects (`Intro_Fx*`,
  sparkles, starfield).
- `$FE376`–`$FED7E`: rings and the sprite frame pool.

Other evidence can close some of these. The constant data that the C files
use (tables at about `$BF000`–`$C6300`) seems to be in the same order as the
code. If each file's constants are one block, the gaps in that data are file
boundaries too. The same can be true for the RAM variables.

## Compiler output or hand-written

A function is called hand-written if it has any of these, which MCC68K output
never has:

- an input in a register (a register is read before it is written)
- a save of `d0`, `d1`, `a0` or `a1`, or a word-size register save
- more than one `rts` (Spinball's C uses `-Oe`, a single exit), or no final
  `rts`
- `bsr.s`, a backward `jsr (pc)`, `rte`, or access to `sr`

The listing doesn't expand macros, so the `OSD_MSG_BASE` macro makes four OSD
functions look like they take `a0` as input. They are counted as C.

364 of the 485 functions look like compiler output. The classifier can be wrong
for very small functions. A hand-written function that takes stack arguments
and has one exit looks like C. For this reason the C/asm boundaries are
probable, not proven.

## Effect on matching

- Compiled output must encode same-file calls like the ROM: `bsr.w` for an
  earlier callee, `jsr name(pc)` and `nop` for a later one. In the bonus-stage
  file the later case is `BonusStage_EventHandler` calling
  `BonusStage_BeginAnimation` (`$F6CFC`, `$F77AE`). If the whole file is
  compiled at once, the compiler makes the `bsr.w` calls itself, and
  assembling with `OPT PCR` makes the `jsr (pc)` + `nop` calls.
- A matching decompilation must keep each file's functions in ROM order.
  Within a file, every `bsr.w` callee must be defined before its caller.
- A test file can compile one group at a time. Functions in different groups
  need separate files or prototypes, and they are called with an absolute
  `jsr`.

<details>
<summary>All 196 groups (* = looks hand-written; "call" = boundary proven by a call, "kind" = change between C and asm)</summary>

| # | Range | Kind | Functions | Boundary after |
|---|---|---|---|---|
| 0 | `0003E0`–`0D3D4C` | asm | `RegionLockout_PrintString`* |  |
| 1 | `0D3D4C`–`0D3DF2` | asm | `IRQ_VBlank`* |  |
| 2 | `0D3DF2`–`0D3E00` | asm | `IRQ_HBlank`* | kind |
| 3 | `0D3E00`–`0D3E10` | C | `WaitForVBlank` |  |
| 4 | `0D3E10`–`0D3E24` | C | `WaitForNFrames` |  |
| 5 | `0D3E24`–`0D3E40` | C | `WaitForAnyButtonPressedOrTimeout` | kind |
| 6 | `0D3E40`–`0D3E42` | asm | `IRQ1`* |  |
| 7 | `0D3E42`–`0D3E44` | asm | `IRQ3`* |  |
| 8 | `0D3E44`–`0D3E46` | asm | `IRQ5`* |  |
| 9 | `0D3E46`–`0D3E48` | asm | `IRQ7`* |  |
| 10 | `0D3E48`–`0D3E4A` | asm | `Error_BusError`* |  |
| 11 | `0D3E4A`–`0D3E4C` | asm | `Error_IllegalInstruction`* |  |
| 12 | `0D3E4C`–`0D3E4E` | asm | `Error_CHKException`* |  |
| 13 | `0D3E4E`–`0D3E50` | asm | `Error_TRAPVException`* |  |
| 14 | `0D3E50`–`0D3E52` | asm | `Error_PivilegeViolation`* |  |
| 15 | `0D3E52`–`0D3E54` | asm | `Error_TraceException`* |  |
| 16 | `0D3E54`–`0D3E56` | asm | `LINE1010Emulator`* |  |
| 17 | `0D3E56`–`0D3E58` | asm | `LINE1111Emulator`* |  |
| 18 | `0D3E58`–`0D3E5A` | asm | `Error`* |  |
| 19 | `0D3E5A`–`0D3E5C` | asm | `ReservedException1`* |  |
| 20 | `0D3E5C`–`0D3E5E` | asm | `ReservedException2`* |  |
| 21 | `0D3E5E`–`0D3E60` | asm | `IRQ_SpuriousException`* |  |
| 22 | `0D3E60`–`0D3E62` | asm | `Trap`* |  |
| 23 | `0D3E62`–`0D3E64` | asm | `Error_AddressError`* |  |
| 24 | `0D3E64`–`0D3E66` | asm | `IRQ2`* |  |
| 25 | `0D3E66`–`0D3E6C` | asm | `Error_ZeroDivide`* | kind |
| 26 | `0D3E6C`–`0D3E70` | C | `WaitForIRQ` |  |
| 27 | `0D3E70`–`0D56E0` | C | `AwardScore`, `Application_GoToBonusStage`, `Application_StartLevelForCurrentPlayer`, `LoadLevelTileData`, `MainMenu_StartGameForPlayer`, `RunCurrentLevelUpdate`, `RunUpdate`, `RunLevelIntro`, `MainMenu_PlayAttractDemo`, `Frontend_MainLoop`, `PlayPlayerVictoryAnimation`, `RunUpdate_TallyScoreAndEndLevel`, `Showdown_BG_Tile_Layer_Parallax`, `VDP_UpdateVisibleTileData`, `Application_MainLoop`, `Level_SetState`, `GEMS_StartSound`, `GEMS_PlayAudio`, `GEMS_PlayAudioOnceThenClearQueuedAudio`, `GEMS_PlayJingle`, `GEMS_SendJingleToZ80`, `GEMS_MuteAllSounds` |  |
| 28 | `0D56E0`–`0D56FA` | C | `LevelInitialise_AnimObjectActiveStates` |  |
| 29 | `0D56FA`–`0D574E` | C | `GameSprite_UpdateVisible` |  |
| 30 | `0D574E`–`0D6560` | C | `RunAnimatedObjectsUpdate`, `AnimObj_UpdateGameSprite`, `AnimObj_UpdateStateMachine`, `AnimObj_UpdateTemporaries`, `AnimObj_UpdateAnimation`, `AnimObj_DecodeCurrentAnimFrame`, `AnimObj_InitialiseInstance`, `AnimObj_Reset`, `sub_D617A`, `AnimCallback_ToxicCavesTeleporterTongue`, `sub_D61AC`, `sub_D61B8`, `sub_D61C4`, `sub_D61D2`, `AnimObj_UpdateActivationStates` | call |
| 31 | `0D6560`–`0D656E` | C | `AnimObj_UpdatePosition` | kind |
| 32 | `0D656E`–`0D66AE` | asm | `AnimObj_UpdatePosition_InlineForA1`*, `AnimObj_UpdateFlagsAndPositions`*, `AnimObj_UpdateFlagsAndPositions_2`*, `AnimObj_UpdateSprite`* | kind |
| 33 | `0D66AE`–`0D6724` | C | `Animation_SetFrameSpriteIndex` | kind |
| 34 | `0D6724`–`0D6796` | asm | `AnimObj_AssignAnimFrameToSlotID`* |  |
| 35 | `0D6796`–`0D67DA` | asm | `IsObjectInsideCameraActivationBorder`* | kind |
| 36 | `0D67DA`–`0D67E8` | C | `Math_CalculateParallaxOffsetForPos` |  |
| 37 | `0D67E8`–`0D67F2` | C | `Math_Multiply_s16` |  |
| 38 | `0D67F2`–`0D67FC` | C | `Math_Multiply_u16` |  |
| 39 | `0D67FC`–`0D6810` | C | `Math_Multiply_Q14_Rounded` |  |
| 40 | `0D6810`–`0D684A` | C | `Math_FixedMul32x16` |  |
| 41 | `0D684A`–`0D6888` | C | `Math_Multiply_SignedLongs` | kind |
| 42 | `0D6888`–`0D68B2` | asm | `Util_memmove8`* |  |
| 43 | `0D68B2`–`0D68DE` | asm | `Util_memmove16`* | kind |
| 44 | `0D68DE`–`0D6912` | C | `Math_Matrix2x2_Rotate` | kind |
| 45 | `0D6912`–`0D6918` | asm | `Math_cos`* |  |
| 46 | `0D6918`–`0D6966` | asm | `Math_sin`* | kind |
| 47 | `0D6966`–`0D697C` | C | `Util_ZeroMemory` | kind |
| 48 | `0D697C`–`0D69B6` | asm | `Math_CalculateReflection`* |  |
| 49 | `0D69B6`–`0D6A04` | asm | `Util_rand`*, `Util_RandomInRange`*, `Util_RandomMod`* | kind |
| 50 | `0D6A04`–`0D6A0E` | C | `Math_abs` | kind |
| 51 | `0D6A0E`–`0D6A50` | asm | `Math_CalculateVectorLength`* | kind |
| 52 | `0D6A50`–`0D6A9E` | C | `Util_sprintf` |  |
| 53 | `0D6A9E`–`0D6ACC` | C | `Math_isqrt` |  |
| 54 | `0D6ACC`–`0D6ADA` | C | `Math_Modulo_s16` |  |
| 55 | `0D6ADA`–`0D6B88` | C | `Collision_ReflectVector_question` |  |
| 56 | `0D6B88`–`0D6C2A` | C | `LoadSSCCompressedTiles` |  |
| 57 | `0D6C2A`–`0D7AB8` | C | `VDPPalette_UpdateAnimations` |  |
| 58 | `0D7AB8`–`0D7B32` | C | `Level_InitialisePersistentVars_Common` |  |
| 59 | `0D7B32`–`0D81D8` | C | `GameSprite_ConnectLinkedListEntries`, `GameSpriteList_DefragmentListQuestion`, `VDPSpriteArray_InitialiseEntry`, `GameSprite_RefreshVDPSpriteData`, `GameSprite_Update`, `VDPSprite_UnknownUpdateFunc`, `UpdateSpriteFrameData`, `GameSprite_RefreshVDPSpriteData_NullChecked` |  |
| 60 | `0D81D8`–`0D83B2` | C | `VDP_LoadSprites`, `LevelInitialise_ActiveSpriteArray`, `Initialise_ActiveSpriteArray` |  |
| 61 | `0D83B2`–`0D8404` | C | `InitialiseSpriteObj` |  |
| 62 | `0D8404`–`0D8410` | C | `sub_D8404` |  |
| 63 | `0D8410`–`0D845C` | C | `Anim_LoadSpriteTiles_Question` |  |
| 64 | `0D845C`–`0D84F2` | C | `VDP_CopyThenFlipSpriteBuffer` |  |
| 65 | `0D84F2`–`0D857C` | mixed | `VDP_Initialise`*, `VDP_InitialiseSpriteData_Internal`, `VDP_InitialiseSpriteData` |  |
| 66 | `0D857C`–`0D85A0` | C | `sub_D857C` |  |
| 67 | `0D85A0`–`0D85F4` | C | `VDP_Palette_LoadIntoSlot` |  |
| 68 | `0D85F4`–`0D861A` | C | `VDP_SetPaletteUploadRequestFlag` |  |
| 69 | `0D861A`–`0D863E` | C | `sub_D861A` |  |
| 70 | `0D863E`–`0D8674` | C | `VDPPalette_Swap_Question` |  |
| 71 | `0D8674`–`0D8688` | C | `VDPPalette_AssignPaletteToSlot` |  |
| 72 | `0D8688`–`0D8698` | C | `VDP_SetBackgroundColor` |  |
| 73 | `0D8698`–`0D86CA` | C | `ScreenTransition_FromBlack` |  |
| 74 | `0D86CA`–`0D86E6` | C | `ScreenTransition_ToBlack` |  |
| 75 | `0D86E6`–`0D8702` | C | `ScreenTransition_ToWhiteExcludingPlayer` |  |
| 76 | `0D8702`–`0D871E` | C | `ScreenTransition_FromWhite` |  |
| 77 | `0D871E`–`0D873A` | C | `ScreenTranstion_ToBlackExcludingPlayer` |  |
| 78 | `0D873A`–`0D8BB6` | C | `VDP_UpdatePaletteData` |  |
| 79 | `0D8BB6`–`0D8BCE` | C | `SetVRAMWriteAddr` |  |
| 80 | `0D8BCE`–`0D8BE2` | C | `sub_D8BCE` |  |
| 81 | `0D8BE2`–`0D8BFA` | C | `SetCRAMWriteAddr` |  |
| 82 | `0D8BFA`–`0D8C38` | C | `sub_D8BFA` |  |
| 83 | `0D8C38`–`0D8CC0` | C | `VDP_SendSpriteData` | kind |
| 84 | `0D8CC0`–`0D8D0E` | asm | `sub_D8CC0`* | kind |
| 85 | `0D8D0E`–`0D8E12` | C | `VDP_LoadTilesetToVRAM` |  |
| 86 | `0D8E12`–`0D8F22` | C | `VDP_LoadCurrentLevelBGTilesToDestinationPlane` |  |
| 87 | `0D8F22`–`0DB69C` | C | `RunUpdate_ToxicCaves`, `ToxicCaves_UpdateMinecart`, `sub_DB4A0`, `sub_DB5B8`, `sub_DB654` |  |
| 88 | `0DB69C`–`0DB744` | C | `sub_DB69C` |  |
| 89 | `0DB744`–`0DB7CC` | C | `Player_Initialise` |  |
| 90 | `0DB7CC`–`0DDE6C` | C | `SetPlayerAnimation`, `Player_UpdateFacingFlag`, `RunTrigger_PlayerFallingIntoDanger`, `ResetPlayerWaitingStates`, `ResolveCollisionWithLineSegment`, `Collision_RadialTest`, `Player_UpdateSignedPosValues`, `PlayerCollisionTest`, `SetPlayerPosition`, `Player_LaunchVertically`, `Camera_MoveToLocationAtSpeed`, `Trigger_OnPlayerDeath`, `Trigger_OnEmeraldCollected`, `Player_ApplyFlipperForce`, `RunPlayerPinballPhysics`, `Player_UpdateCollisions`, `Player_UpdateFacingIfMoving`, `Player_UpdateAnimObjFacingFlag`, `RunPlayerSurfaceCollisions`, `Player_BeginJumping`, `RunPlayerUpdate`, `RunCameraUpdate` |  |
| 91 | `0DDE6C`–`0DDF5A` | C | `Level_InstantiateFlippers` |  |
| 92 | `0DDF5A`–`0DE08E` | C | `Flippers_PlayAnimation`, `RunFlippersUpdate` |  |
| 93 | `0DE08E`–`0DE774` | C | `RunFlipperCollision` |  |
| 94 | `0DE774`–`0E1956` | C | `Util_strlen`, `Util_itoa`, `Util_NumberValueToString`, `OSD_FormatPlayerStatus`, `OSD_UpdateTilesInRAM`, `OSD_ClearMessageQueue`, `OSD_QueueMessage`, `OSD_QueuePlayerStatus`, `RunOSDUpdate`, `OSD_ProcessAnimationForMsg`, `OSD_RunAnimationUpdate`, `VDP_UploadOSDTileset`, `OSD_RenderCurrentMsg`, `VDP_UpdateOSDTileData`, `Level_TriggerOSDMessage` |  |
| 95 | `0E1956`–`0E1A48` | C | `Level_QueueLevelStartOSDMessages` |  |
| 96 | `0E1A48`–`0E1ABE` | C | `Level_InitialiseGameObjects` |  |
| 97 | `0E1ABE`–`0E1B00` | C | `AnimObj_PlayAnimation` |  |
| 98 | `0E1B00`–`0E1B5A` | C | `RunPlayerCollisionForCurrentLevel` |  |
| 99 | `0E1B5A`–`0E1FC6` | C | `BonusStage_InitialiseForCurrentLevel`, `Trigger_OnRingCollected`, `Level_BeginTransitionToMultiballStage`, `Player_UpdateCollisions_2`, `InitialiseAnimationOnGameObject`, `AnimObj_SetFlipXEnabled`, `AnimObj_CreateInstance` |  |
| 100 | `0E1FC6`–`0E1FE0` | C | `FlipNextAnimObj` |  |
| 101 | `0E1FE0`–`0E2018` | C | `sub_E1FE0` |  |
| 102 | `0E2018`–`0E2F94` | C | `sub_E2018`, `RunUpdate_LavaPowerhouse` |  |
| 103 | `0E2F94`–`0E2FB2` | C | `sub_E2F94` |  |
| 104 | `0E2FB2`–`0E2FF0` | C | `Level_InitialisePersistentVars_LavaPowerhouse` |  |
| 105 | `0E2FF0`–`0E4B64` | C | `sub_E2FF0`, `sub_E3056`, `sub_E3086`, `sub_E30B6`, `sub_E30F0`, `sub_E312A`, `RunCollisionAndLogic_LavaPowerhouse`, `sub_E482A`, `LavaPowerhouse_ActivateHipAndHop_Question`, `LavaPowerhouse_SteamArena_CluckUpdate`, `ResetStruct_Unknown1`, `sub_E4A4A`, `sub_E4A8C`, `LavaPowerhouse_BossRoomExploding_Begin` |  |
| 106 | `0E4B64`–`0E4DD0` | C | `RunBossDestruction_LavaPowerhouse` |  |
| 107 | `0E4DD0`–`0E509C` | C | `LavaPowerhouse_InitialiseGameObjectsForLevel` |  |
| 108 | `0E509C`–`0E6240` | C | `LavaPowerhouse_SteamArena_SteamBoost`, `sub_E510A`, `RunPlayerCollision_LavaPowerhouse`, `PlayerCollidesWithObjectInFF589C_LavaPowerhouse` |  |
| 109 | `0E6240`–`0E65DA` | C | `ToxicCaves_InitialiseGameObjectsForLevel` |  |
| 110 | `0E65DA`–`0E7548` | C | `RunPlayerCollision_ToxicCaves`, `Collision_ToxicCavesDoor`, `PlayerCollisionWithGameObj`, `RunPlayerCollisionOnMultiTileSprite`, `sub_E74D8`, `sub_E7510` |  |
| 111 | `0E7548`–`0E9D3A` | C | `sub_E7548`, `Level_InitialisePersistentVars_ToxicCaves`, `RunTriggerDetection_ToxicCaves`, `sub_E98C0`, `sub_E9904`, `sub_E992E`, `sub_E9968`, `ToxicCaves_BossRoomExploding_Begin`, `RunBossDestruction_ToxicCaves`, `ToxicCavesTrigger_HowAboutARide`, `ToxicCaves_BarrelObj_OnCollisionWithPlayer` |  |
| 112 | `0E9D3A`–`0EACA6` | C | `CollisionResponse_PlayAnimationOn32Objects_Showdown`, `Showdown_InitialiseGameObjectsForLevel`, `RunPlayerCollision_Showdown` | call |
| 113 | `0EACA6`–`0EACC2` | C | `sub_EACA6` |  |
| 114 | `0EACC2`–`0EACDE` | C | `sub_EACC2` |  |
| 115 | `0EACDE`–`0EAD14` | C | `sub_EACDE` |  |
| 116 | `0EAD14`–`0EAD4A` | C | `sub_EAD14` |  |
| 117 | `0EAD4A`–`0EADCC` | C | `sub_EAD4A` |  |
| 118 | `0EADCC`–`0EAE4C` | C | `sub_EADCC` |  |
| 119 | `0EAE4C`–`0EAECE` | C | `sub_EAE4C` |  |
| 120 | `0EAECE`–`0EAF4E` | C | `sub_EAECE` |  |
| 121 | `0EAF4E`–`0EAFB6` | C | `sub_EAF4E` |  |
| 122 | `0EAFB6`–`0EB01C` | C | `sub_EAFB6` |  |
| 123 | `0EB01C`–`0EB084` | C | `sub_EB01C` |  |
| 124 | `0EB084`–`0EB0EA` | C | `sub_EB084` |  |
| 125 | `0EB0EA`–`0ED026` | C | `Showdown_OnCollisionWithObject_question`, `Showdown_UpdateUnknownObject`, `Showdown_UpdateUnknownObject2`, `sub_EB6C2`, `RunUpdate_Showdown` |  |
| 126 | `0ED026`–`0ED044` | C | `Level_InitialisePersistentVars_Showdown` |  |
| 127 | `0ED044`–`0EDB1A` | C | `Showdown_OnEventTrigger`, `sub_ED1B6`, `sub_ED288`, `Showdown_TriggerSwitch_CentreArea`, `Showdown_ObjectUpdateUnknown`, `RunTrigger_ReadyToFry`, `Level_CheckOSDTrigger`, `Level_CheckOSDTrigger_SafetyLids`, `RunCollisionAndLogic_Showdown` |  |
| 128 | `0EDB1A`–`0EDBBC` | C | `Showdown_BossRoomExploding_Begin` |  |
| 129 | `0EDBBC`–`0EDDF2` | C | `RunBossDestruction_Showdown` |  |
| 130 | `0EDDF2`–`0EF4E8` | C | `RunUpdate_TheMachine`, `sub_EF45E` |  |
| 131 | `0EF4E8`–`0EF50E` | C | `Level_InitialisePersistentVars_TheMachine` |  |
| 132 | `0EF50E`–`0F10C2` | C | `sub_EF50E`, `sub_EF544`, `RunCollisionAndLogic_TheMachine`, `RunUpdate_TheMachine_GameObjUnk1`, `sub_F0948`, `sub_F0A10`, `sub_F0AF6`, `sub_F0B72`, `TheMachine_ObjectUpdate_Unknown`, `InitialiseAnimObjSprite`, `TheMachine_BossRoomExploding_Begin`, `RunBossDestruction_TheMachine`, `CollisionResponse_SomeObjInTheMachine` | call |
| 133 | `0F10C2`–`0F145E` | C | `TheMachine_InitialiseGameObjectsForLevel` |  |
| 134 | `0F145E`–`0F2554` | C | `RunPlayerCollision_TheMachine` |  |
| 135 | `0F2554`–`0F2652` | C | `IntroCutscene_SegaLogo` |  |
| 136 | `0F2652`–`0F2C82` | C | `Cutscene_MountMobius`, `Cutscene_RobotnikEscape`, `Cutscene_RobotnikFallsIntoMountMobius`, `Cutscene_CreateTailsPlaneFrontSprites`, `Sequencer_UpdateSprites_12`, `sub_F2C44` |  |
| 137 | `0F2C82`–`0F2E26` | C | `IntroCutscene_Prologue`, `Sequencer_PlayPrologueCutscene` |  |
| 138 | `0F2E26`–`0F3148` | C | `MainMenu_Run`, `MainMenu_PaletteCyclingRoutine` |  |
| 139 | `0F3148`–`0F31EA` | C | `sub_F3148` |  |
| 140 | `0F31EA`–`0F3200` | C | `VDP_Mutex` |  |
| 141 | `0F3200`–`0F3362` | C | `Sequencer_AnimatePaletteGradient_question` |  |
| 142 | `0F3362`–`0F34AE` | C | `Sequencer_FadeToBlack` |  |
| 143 | `0F34AE`–`0F360E` | C | `Cutscene_EndingSequence_MountMobus_PaletteAnimation` |  |
| 144 | `0F360E`–`0F3676` | C | `IntroCutscene_ResetTileOffsets` |  |
| 145 | `0F3676`–`0F376A` | C | `IntroCutscene_UpdateVegOFortress` |  |
| 146 | `0F376A`–`0F3774` | C | `sub_F376A` |  |
| 147 | `0F3774`–`0F37AA` | C | `Into_LoadIntroCutsceneTileLayouts` | call |
| 148 | `0F37AA`–`0F4050` | mixed | `Input_ReadJoypads`*, `VDP_SetTransferFlags_question`*, `VDP_InitialiseRegisters`*, `VBlankMutex_Lock`, `VDP_TurnDisplayOn`*, `VDP_TurnDisplayOff`*, `VDP_SetVRAMTargetOffset`*, `VDP_MainMenu_LoadUnknown_2`*, `VSRAMRead`*, `VSRAMWriteOne`*, `VDP_CRAMReadOne`*, `VDP_CRAMWriteOne`*, `sub_F39E8`, `sub_F39F4`*, `Input_GetJoypadState`*, `sub_F3A3A`, `Sequencer_UnsetFlags`*, `Sequencer_UnsetFlags_ReturnNewFlags`, `Sequencer_UploadPalleteToVDP`*, `VDP_CRAMReadColours`*, `VDP_CRAMWriteColours`*, `VDP_CRAMReadOneTo`, `VDP_CRAMWriteOneTo`, `sub_F3B3E`*, `LoadCompressedOrUncompressedTiles`*, `LoadTileLayoutToPlaneA`*, `LoadTileLayoutToPlaneB`*, `sub_F3CFE`*, `sub_F3D76`*, `sub_F3DEE`*, `sub_F3E48`*, `VDP_ConfigureModeRegister3`, `LoadToVRAM_Unknown_1`*, `VDP_LoadToVRAM_Unknown1`*, `VDP_LoadToVRAM_Unknown2`*, `sub_F3FE6`* |  |
| 149 | `0F4050`–`0F42FE` | mixed | `Sequencer_ReplaceVDPSpriteInstancePtrAtIndex`, `sub_F407C`*, `LoadSpriteTile`*, `Sequencer_UpdateVDPSpriteData`*, `LoadTile_RequestedFromMemoryQuestion`* |  |
| 150 | `0F42FE`–`0F4370` | asm | `sub_F42FE`* | kind |
| 151 | `0F4370`–`0F4396` | C | `VDP_UpdateUnknown_0x4F_tiles` | kind |
| 152 | `0F4396`–`0F43BA` | asm | `VBlankFunctionPtr_Add`* |  |
| 153 | `0F43BA`–`0F43E0` | asm | `VBlankFunctionPtr_Remove`* |  |
| 154 | `0F43E0`–`0F4430` | asm | `IntroCutscene_AnimateWater`* |  |
| 155 | `0F4430`–`0F4492` | asm | `sub_F4430`* | kind |
| 156 | `0F4492`–`0F4538` | C | `IntroCutscene_AnimateLayerPlanes` | kind |
| 157 | `0F4538`–`0F48FE` | asm | `AnimSequence_Begin`*, `Sequencer_ExecuteCommand`* | kind |
| 158 | `0F48FE`–`0F4928` | C | `sub_F48FE` | kind |
| 159 | `0F4928`–`0F49B8` | asm | `sub_F4928`* | kind |
| 160 | `0F49B8`–`0F4ABA` | C | `sub_F49B8` |  |
| 161 | `0F4ABA`–`0F4AE4` | C | `sub_F4ABA` |  |
| 162 | `0F4AE4`–`0F4C36` | C | `Intro_unknown` |  |
| 163 | `0F4C36`–`0F4D00` | C | `sub_F4C36` |  |
| 164 | `0F4D00`–`0F4D2A` | C | `sub_F4D00` |  |
| 165 | `0F4D2A`–`0F4DFE` | C | `sub_F4D2A` |  |
| 166 | `0F4DFE`–`0F4F00` | C | `sub_F4DFE` |  |
| 167 | `0F4F00`–`0F4F2A` | C | `sub_F4F00` |  |
| 168 | `0F4F2A`–`0F504A` | C | `sub_F4F2A` |  |
| 169 | `0F504A`–`0F5122` | C | `sub_F504A` |  |
| 170 | `0F5122`–`0F54F8` | C | `IntroCutscene_UnknownLoadPaletteData_SubFunc`, `IntroCutscene_UnknownLoadPaletteData_question` |  |
| 171 | `0F54F8`–`0F5522` | C | `sub_F54F8` |  |
| 172 | `0F5522`–`0F5684` | C | `IntroCutscene_MountMobius_Unknown` |  |
| 173 | `0F5684`–`0F56D0` | C | `ShowdownIntroCutscene_CleanupTileInstances` |  |
| 174 | `0F56D0`–`0F5A5E` | C | `Cutscene_MountMobius_Sub_Unknown` | kind |
| 175 | `0F5A5E`–`0F5B9E` | asm | `BonusStage_LoadLZWCompressedTiles`*, `LoadLZWCompressedTiles`* | kind |
| 176 | `0F5B9E`–`0F5FA6` | C | `Application_LoadAssetsToReturnToFrontend`, `Cutscene_EndingSequence`, `sub_F5C98`, `sub_F5D02`, `Sequencer_UnknownPaletteAnimation`, `sub_F5F82` | kind |
| 177 | `0F5FA6`–`0F5FE4` | asm | `GEMS`* |  |
| 178 | `0F5FE4`–`0F62F4` | mixed | `GEMS_DmaEnd`*, `GEMS_HoldZ80`, `GEMS_ReleaseZ80`, `GEMS_LoadZ80`*, `GEMS_StartZ80`*, `GEMS_StdSetup`*, `GEMS_StdCmdWrite`*, `GEMS_StdWrite`*, `GEMS_PutCByte`*, `GEMS_PutPtr`*, `GEMS_Init`*, `GEMS_StartSong`*, `GEMS_StopSong`*, `GEMS_SetTempo`*, `GEMS_PauseAll`*, `GEMS_ResumeAll`*, `GEMS_StopAll`*, `GEMS_LockChannel`*, `GEMS_UnlockChannel`*, `GEMS_ProgChange`*, `GEMS_NoteOn`*, `GEMS_NoteOff`*, `GEMS_SetPrio`*, `GEMS_PitchBend`*, `GEMS_SetEnv`*, `GEMS_Mute`*, `GEMS_StoreMBox`*, `GEMS_ReadMBox`*, `GEMS_SampRate`*, `GEMS_ApplyPitchBend`* | call |
| 179 | `0F62F4`–`0FE376` | C | `BonusStage_UnknownStateSetter`, `sub_F6382`, `BonusStage_Multiball_UpdateScoreString`, `BonusStage_OSD_Update_Queue`, `StartMessage`, `sub_F6A0E`, `BonusStage_AnimateObjectSub_question`, `StartExplosion`, `sub_F6ACA`, `StartSmallExplosion`, `sub_F6B92`, `BonusStage_EventHandler`, `BonusStage_AnimateCreatureParts`, `BonusStage_AnimateCreature`, `BonusStage_BeginAnimation`, `BonusStage_SortCreatures`, `BonusStage_DrawCreatures`, `BonusStage_DrawParts`, `BonusStage_BallPhysics`, `bsearchtan`, `atan2`, `CheckRobotnikCollision`, `CheckDropCollision`, `CheckEggCollision`, `CheckCluckCollisions`, `CheckChamberCollision`, `CheckThumperCollision`, `CheckSlidingThumperCollision`, `CheckSaucerCollision`, `CheckOtherCollisions`, `CheckPlayfieldCollisions`, `DoCreatureCollisions`, `BonusStage_FlipperStateMachine`, `BonusStage_JackpotRisingTick`, `RunUpdate_BonusStage` | kind |
| 180 | `0FE376`–`0FE460` | asm | `VDPPalette_UpdateAnimations_2`* | kind |
| 181 | `0FE460`–`0FE6C6` | C | `Ring_InitialiseGlobalData` |  |
| 182 | `0FE6C6`–`0FE758` | C | `Ring_CreateInstance` |  |
| 183 | `0FE758`–`0FE784` | C | `Ring_OnCollected` |  |
| 184 | `0FE784`–`0FEA76` | C | `RunUpdate_Rings` | kind |
| 185 | `0FEA76`–`0FEAB8` | asm | `GameSprite_GetMaskedSpriteIndex`* | kind |
| 186 | `0FEAB8`–`0FEB98` | C | `SpriteFramePool_ReserveNumVDPSprites` |  |
| 187 | `0FEB98`–`0FEBD0` | C | `SpriteFrame_AllocateToPool` |  |
| 188 | `0FEBD0`–`0FED1C` | C | `VDP_UpdateSpriteData` |  |
| 189 | `0FED1C`–`0FED7E` | C | `ResetOptionsConfig` |  |
| 190 | `0FED7E`–`0FF8B8` | mixed | `OptionsMenu_Initialise`, `OptionsMenu_Run`, `OptionsMenu_Start`, `Application_RunCreditsSequence`, `ResetGlobals`, `PrepareGameForUpcomingPlayer_Probably`, `VDP_LoadOptionsBackgroundTiles`, `OptionsMenu_RenderText`, `Credits_RenderText`, `sub_FF64A`, `sub_FF6B4`, `OptionsMenu_LoadTileset`, `RenderOptionsText`, `OSD_UpdateMessageQueue`* |  |
| 191 | `0FF8B8`–`0FF8E6` | asm | `Math_Multiply_u32`* |  |
| 192 | `0FF8E6`–`0FF9DE` | asm | `Math_Divide`*, `Math_Divide_Unsigned`*, `sub_FF982`*, `sub_FF9A2`* | kind |
| 193 | `0FF9DE`–`0FFA4A` | C | `Util_NumberToAsciiString` |  |
| 194 | `0FFA4A`–`0FFAAE` | C | `sub_FFA4A` | kind |
| 195 | `0FFAAE`–`100000` | asm | `Util_NumberToAsciiString_2`* |  |

</details>
