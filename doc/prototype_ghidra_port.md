# Porting the USA analysis to the 1993 prototypes in Ghidra

How the USA build's Ghidra analysis (`sbbuilt.bin`) was carried over to the
three 1993 prototypes in `ghidra/spinball_decompile.gpr`, and which functions
didn't carry over. Done November 2026. See [regional_builds.md](regional_builds.md)
for the ROMs themselves.

The per-function reports, one line per USA function, are in
[prototype_ports/](prototype_ports/) (`aug_1993.txt`, `sep17_1993.txt`,
`sep22_1993.txt`).

## Results

| Program in the project | USA functions found | exact | prefix | fuzzy | moved | callsite | not found | only in this build |
|---|---|---|---|---|---|---|---|---|
| `Sonic the Hedgehog Spinball (Sep 22, 1993 build).bin` | 487 / 487 | 487 | | | | | 0 | 4 (libc tails) |
| `Sonic Spinball (Sep 17, 1993 prototype).md` | 486 / 487 | 447 | 33 | 4 | 2 | | 1 | 13 (8 in range, 5 stale) |
| `Sonic the Hedgehog Spinball (Aug 1993 prototype).md` | 394 / 487 | 232 | 69 | 50 | 33 | 10 | 93 | 52 |

What [PortSymbolsFromUSA](../ghidra_scripts/PortSymbolsFromUSA.java) then copied:

| Build | Pairs | Signatures | Plate comments | Locals | Instruction comments | ROM labels | RAM/hardware labels | Data types |
|---|---|---|---|---|---|---|---|---|
| Sep 22 | 467 | 158 | 52 | 584 | 86 | 198 | 142 | 217 |
| Sep 17 | 466 | 158 | 52 | 467 | 67 | 190 | 142 | 209 |
| Aug | 378 | 124 | 49 | 232 | 46 | 35 | 142 | 95 |

In Aug, which already had older versions of some USA types, porting created
duplicates such as `AnimatedGameObject.conflict`. Running
[MergeConflictTypes](../ghidra_scripts/MergeConflictTypes.java) afterwards
switches every use to the ported USA definition and gives it back the plain
name.

Pairs are fewer than functions found, because USA functions still called
`FUN_*` aren't paired. The "existing names left alone" in the logs (about 285
for each September build) are Ghidra's own `switchD`/`caseD_*` labels from
auto-analysis.

The match methods, in the order they run:

- **exact:** the whole function is the same, with absolute ROM/RAM addresses masked.
- **prefix:** the first 16 bytes are found once between the matched neighbours. The rest differs.
- **fuzzy:** 12-byte grams vote for a position between the matched neighbours, the entry is snapped to a likely function start, and at least 60% of the bytes line up (LCS). Unrelated Spinball functions score up to about 55%.
- **moved:** like fuzzy, but anywhere in the ROM outside earlier matches, for functions of 48+ bytes, from 65%.
- **callsite:** a matched caller's call at the same instruction names the callee.

Prefix, fuzzy, moved and callsite matches carry a Ghidra function tag
(`USA_PREFIX`, `USA_FUZZY`, `USA_CALLSITE`) so they can be found and reviewed.
Fuzzy, moved and callsite matches don't get the USA signature, since the code differs.

## Sep 22 1993 build

This is the retail USA ROM. Every byte matches `bin/spinball.bin` except the last 32 (`$FFFE0`–`$FFFFF`).
The USA pads them with `$FF`. Sep 22 has `SegaChannel` followed by spaces there, each byte XORed with `$A5`.
So it's probably a Sega Channel copy of the final build, not a prototype. All 487 functions port exactly.

Its four "only in this build" functions are tails of the libc division
helpers (`Math_Divide+18`, `Math_Divide_Unsigned+18`, `Math_Divide_Unsigned+38`,
`sub_FF9A2+1A`). Auto-analysis splits these off as functions. They're in the
USA build too, and appear in every build below.

## Sep 17 1993 prototype

This is a PAL prototype (header region `E`), nearly the final code, shifted 0x4BC–0x558 bytes earlier. Its changes are measured against the USA build. Some may be EU changes, which hasn't been checked. 447 functions are identical, and most others differ only in a few bytes.
In those, the prefix similarity is mostly 0.95–1.00. The functions that changed:

- **main/frontend:** `Application_MainLoop`, `Application_StartLevelForCurrentPlayer`, `Application_GoToBonusStage`, `LoadLevelTileData`, `RunLevelIntro`, `MainMenu_BeginNewGame`, `RunUpdate_TallyScoreAndEndLevel`, `Level_SetState`, `MainMenu_PaletteCyclingRoutine`, `IRQ_VBlank` (moved), `AwardScore` (0.92), `PlayPlayerVictoryAnimation` (0.74).
- **player and camera:** `RunPlayerPinballPhysics`, `RunPlayerUpdate`, `RunPlayerSurfaceCollisions`, `Player_UpdateFacingIfMoving`, `Player_BeginJumping`, `Trigger_OnPlayerDeath`, `ResolveCollisionWithLineSegment`, `RunCameraUpdate`, `AnimObj_UpdateActivationStates`, `Level_TriggerOSDMessage`.
- **levels:** `RunUpdate_ToxicCaves`, `RunPlayerCollision_ToxicCaves`, `RunTriggerDetection_ToxicCaves`; `RunUpdate_LavaPowerhouse`, `RunCollisionAndLogic_LavaPowerhouse` (moved), `RunPlayerCollision_LavaPowerhouse`, `PlayerCollidesWithObjectInFF589C_LavaPowerhouse`, `LavaPowerhouse_SpawnSafetyLid`, `LavaPowerhouse_ActivateHipAndHop_Question`, `LavaPowerhouse_BossRoomExploding_Begin`; `Showdown_BossRoomExploding_Begin` (0.81), `RunBossDestruction_Showdown`; `RunUpdate_TheMachine`, `RunCollisionAndLogic_TheMachine`, `RunPlayerCollision_TheMachine`, `RunUpdate_TheMachine_GameObjUnk1`; `RunUpdate_BonusStage`.
- **not found:** `LavaPowerhouse_OnDoorSwitch` (USA `$E312A`, 38 bytes). Sep 17 has no function in its slot.

Only in Sep 17:

- **`$FE04A` (252 bytes), `$FE4F4` (2):** between `Ring_InitialiseGlobalData` and `GameSprite_GetMaskedSpriteIndex`. The 252-byte one starts with code that also appears inside the USA `Ring_InitialiseGlobalData`, so it's probably a split or older version of the ring code.
- **`$FF302` (52):** code that is `OSD_UpdateMessageQueue+4E` in the USA (another split).
- **`$FF342`–`$FF43C`:** the libc division tails, plus `Math_Multiply_u32+A`.
- **`$FF5A6`–`$FFFFF`:** past the end of the linked program, a stale copy of the USA bonus-stage code from `$F7AFE` onwards (`BonusStage_AnimateObject_Question`, `BonusStage_BallPhysics`, `bsearchtan`, `atan2`, and part of `BonusStage_CheckRobotnikCollision`). It's left over in the ROM image, not called. The 5 functions auto-analysis made there aren't prototype code.

## Aug 1993 prototype

The ROM is 0x140000 bytes. The code runs from about `$D878A` past `$100000` (for example `RunUpdate_Rings` is at `$100930`), and several modules are in a different order.
The stable parts port exactly: GEMS, the VDP helpers, the animated-object code, the sequencer and the maths/libc code.

Where a USA function is missing and an Aug-only function of similar size sits in the same gap between matched neighbours, it's very likely the same function rewritten.
These pairs are listed below but haven't been applied, because the code doesn't match.

### USA functions not found in Aug (93)

The whole Options menu, Credits and High Score block (`$FED1C`–`$FF834`, 15 functions) has no Aug-only function in its slot. Aug may not have these screens yet, but this hasn't been checked in an emulator.
Most of the other missing functions are small level helpers whose Aug versions were rewritten too far to match. Some may sit among the larger Aug-only functions in the second table.

| USA | Size | Function | Aug-only function of similar size in the same gap |
|---|---|---|---|
| 0003E0 | 46 | RegionLockout_PrintString |  |
| 0D3E70 | 238 | AwardScore |  |
| 0D3F5E | 78 | Application_GoToBonusStage |  |
| 0D46FE | 224 | MainMenu_BeginNewGame |  |
| 0D47DE | 82 | Frontend_MainLoop | FUN_0d8f3e, FUN_0d901e |
| 0D4830 | 178 | PlayPlayerVictoryAnimation |  |
| 0D48E2 | 1564 | RunUpdate_TallyScoreAndEndLevel | FUN_0d9064 |
| 0D5230 | 664 | Application_MainLoop | FUN_0d9974 |
| 0D562C | 50 | GEMS_PlayAudio |  |
| 0D565E | 32 | GEMS_PlayAudioOnceThenClearQueuedAudio |  |
| 0D567E | 42 | GEMS_PlayJingle |  |
| 0D56A8 | 32 | GEMS_SendJingleToZ80 |  |
| 0D56C8 | 24 | GEMS_MuteAllSounds |  |
| 0D7AB8 | 122 | Level_InitialisePersistentVars_Common |  |
| 0D835A | 88 | Initialise_ActiveSpriteArray |  |
| 0D863E | 54 | VDPPalette_Swap_Question |  |
| 0D8F22 | 8978 | RunUpdate_ToxicCaves | FUN_0dd7d8 |
| 0DB836 | 74 | Player_UpdateFacingFlag |  |
| 0DCDFE | 66 | Player_UpdateFacingIfMoving |  |
| 0DCF8C | 52 | Player_BeginJumping |  |
| 0DF85A | 66 | OSD_RenderCurrentMsg |  |
| 0E1B5A | 100 | BonusStage_InitialiseForCurrentLevel |  |
| 0E1BBE | 240 | Trigger_OnRingCollected |  |
| 0E1CAE | 98 | Level_BeginTransitionToMultiballStage |  |
| 0E1FE0 | 56 | SetPlayerPositionToGameObject | FUN_0e55a6 |
| 0E2018 | 82 | LavaPowerhouse_ShowCountdownMessage |  |
| 0E206A | 3882 | RunUpdate_LavaPowerhouse | FUN_0e55d6 |
| 0E3056 | 48 | GameObj_SetState3Anim8 |  |
| 0E3086 | 48 | GameObj_SetState1Anim10 |  |
| 0E30F0 | 58 | LavaPowerhouse_SwitchDoorPairB |  |
| 0E312A | 38 | LavaPowerhouse_OnDoorSwitch |  |
| 0E496E | 172 | LavaPowerhouse_SteamArena_CluckUpdate |  |
| 0E509C | 110 | LavaPowerhouse_SteamArena_SteamBoost |  |
| 0E510A | 46 | LavaPowerhouse_OnBouncerHit |  |
| 0E74D8 | 56 | Collision_IsInObjectList8 |  |
| 0E7510 | 56 | Collision_IsInObjectList4 |  |
| 0E7584 | 50 | Level_InitialisePersistentVars_ToxicCaves | FUN_0eab62, FUN_0eab9a |
| 0E75B6 | 8970 | RunTriggerDetection_ToxicCaves | FUN_0eabc0 |
| 0E9C9E | 74 | ToxicCavesTrigger_HowAboutARide |  |
| 0E9D3A | 134 | CollisionResponse_PlayAnimationOn32Objects_Showdown |  |
| 0EACA6 | 28 | Showdown_AnimateObjectFF93CA |  |
| 0EACC2 | 28 | Showdown_AnimateObjectFF93EC |  |
| 0EAD14 | 54 | Showdown_AnimateObjectPairFF93CA |  |
| 0EB084 | 102 | Showdown_DeactivateMachineB |  |
| 0EB0EA | 414 | Showdown_OnCollisionWithObject_question |  |
| 0EB288 | 636 | Showdown_UpdateUnknownObject |  |
| 0EB504 | 446 | Showdown_UpdateUnknownObject2 |  |
| 0EB764 | 6338 | RunUpdate_Showdown |  |
| 0ED026 | 30 | Level_InitialisePersistentVars_Showdown |  |
| 0ED044 | 370 | Showdown_OnEventTrigger |  |
| 0ED288 | 58 | Level_ConsumeSegmentTrigger |  |
| 0EDB1A | 162 | Showdown_BossRoomExploding_Begin |  |
| 0EDDF2 | 5740 | RunUpdate_TheMachine |  |
| 0EF45E | 138 | TheMachine_MovePlatform |  |
| 0EF4E8 | 38 | Level_InitialisePersistentVars_TheMachine |  |
| 0EF50E | 54 | TheMachine_StartPowerChamber |  |
| 0EF544 | 76 | TheMachine_StopPowerChamber |  |
| 0EF590 | 4944 | RunCollisionAndLogic_TheMachine |  |
| 0F0E5A | 526 | RunBossDestruction_TheMachine |  |
| 0F1068 | 90 | CollisionResponse_SomeObjInTheMachine |  |
| 0F34AE | 342 | Cutscene_EndingSequence_MountMobus_PaletteAnimation |  |
| 0F3842 | 114 | VDP_InitialiseRegisters |  |
| 0F39E8 | 12 | VDP_GetTransferFlags |  |
| 0F3A3A | 10 | Input_ReadJoypadsMasked |  |
| 0F4430 | 94 | Cutscene_MountMobius_CyclePalette |  |
| 0F46D2 | 4 | Sequencer_Command_Nop5 |  |
| 0F46D6 | 4 | Sequencer_Command_Nop6 |  |
| 0F478E | 44 | Sequencer_Command_WaitFrames |  |
| 0F47BA | 24 | Sequencer_Command_CallSequence |  |
| 0F4928 | 144 | Intro_UpdateScrollDeformation | FUN_0f6fa4 |
| 0F628C | 44 | GEMS_ApplyPitchBend |  |
| 0F6382 | 154 | BonusStage_UpdateTableShake |  |
| 0F641C | 208 | BonusStage_Multiball_UpdateScoreString |  |
| 0F64EC | 182 | BonusStage_OSD_Update_Queue |  |
| 0F90C4 | 718 | BonusStage_CheckSlidingThumperCollision |  |
| 0F9392 | 602 | BonusStage_CheckSaucerCollision |  |
| 0FA536 | 82 | BonusStage_JackpotRisingTick |  |
| 0FA588 | 15854 | RunUpdate_BonusStage | FUN_0fc44a |
| 0FED1C | 98 | ResetOptionsConfig |  |
| 0FED7E | 428 | OptionsMenu_Initialise |  |
| 0FEF2A | 586 | OptionsMenu_Run |  |
| 0FF174 | 124 | OptionsMenu_Start |  |
| 0FF1F0 | 182 | Application_RunCreditsSequence |  |
| 0FF2A6 | 240 | ResetGlobals |  |
| 0FF396 | 176 | PrepareGameForUpcomingPlayer_Probably |  |
| 0FF446 | 110 | VDP_LoadOptionsBackgroundTiles |  |
| 0FF4B4 | 240 | OptionsMenu_RenderText |  |
| 0FF5A4 | 166 | Credits_RenderText |  |
| 0FF64A | 106 | HighScore_FormatEntry |  |
| 0FF6B4 | 138 | OptionsMenu_ShowHighScores |  |
| 0FF73E | 178 | OptionsMenu_LoadTileset |  |
| 0FF7F0 | 68 | RenderOptionsText |  |
| 0FF834 | 130 | OSD_UpdateMessageQueue |  |

### Functions only in Aug (52)

These are functions auto-analysis found in the Aug ROM that no USA function
matched. **Bold** marks the one unmatched USA function of similar size in the
same gap, the likely counterpart. Four are the libc division tails seen in
every build.

| Aug | Size | Between (matched neighbours) | Unmatched USA functions in the same gap |
|---|---|---|---|
| 0D8C8E | 74 | MainMenu_StartGameForPlayer – RunCurrentLevelUpdate | — |
| 0D8F3E | 74 | RunLevelIntro – VDP_UpdateVisibleTileData | MainMenu_BeginNewGame, **Frontend_MainLoop**, PlayPlayerVictoryAnimation, RunUpdate_TallyScoreAndEndLevel |
| 0D8F90 | 142 | RunLevelIntro – VDP_UpdateVisibleTileData | MainMenu_BeginNewGame, Frontend_MainLoop, PlayPlayerVictoryAnimation, RunUpdate_TallyScoreAndEndLevel |
| 0D901E | 70 | RunLevelIntro – VDP_UpdateVisibleTileData | MainMenu_BeginNewGame, **Frontend_MainLoop**, PlayPlayerVictoryAnimation, RunUpdate_TallyScoreAndEndLevel |
| 0D9064 | 1136 | RunLevelIntro – VDP_UpdateVisibleTileData | MainMenu_BeginNewGame, Frontend_MainLoop, PlayPlayerVictoryAnimation, **RunUpdate_TallyScoreAndEndLevel** |
| 0D993C | 56 | VDP_UpdateVisibleTileData – Level_SetState | Application_MainLoop |
| 0D9974 | 708 | VDP_UpdateVisibleTileData – Level_SetState | **Application_MainLoop** |
| 0D9D8C | 86 | Level_SetState – GEMS_StartSound | — |
| 0D9E00 | 38 | GEMS_StartSound – LevelInitialise_AnimObjectActiveStates | GEMS_PlayAudio, GEMS_PlayAudioOnceThenClearQueuedAudio, GEMS_PlayJingle, GEMS_SendJingleToZ80, GEMS_MuteAllSounds |
| 0DA8B8 | 58 | AnimObj_Reset – AnimCallback_SetBBoxFromParams | — |
| 0DA8F2 | 52 | AnimObj_Reset – AnimCallback_SetBBoxFromParams | — |
| 0DA97E | 66 | AnimCallback_ToggleFlipX – AnimCallback_StopIfCountReached | — |
| 0DCFA2 | 28 | ScreenTranstion_ToBlackExcludingPlayer – VDP_UpdatePaletteData | — |
| 0DD592 | 42 | VDP_SendSpriteData – VDP_LoadTilesetToVRAM | — |
| 0DD7D8 | 7964 | VDP_LoadCurrentLevelBGTilesToDestinationPlane – ToxicCaves_UpdateMinecart | **RunUpdate_ToxicCaves** |
| 0DFD98 | 34 | SetPlayerAnimation – RunTrigger_PlayerFallingIntoDanger | Player_UpdateFacingFlag |
| 0E3AFA | 38 | VDP_UploadOSDTileset – VDP_UpdateOSDTileData | OSD_RenderCurrentMsg |
| 0E55A6 | 48 | FlipNextAnimObj – SetPlayerPositionToGameObjectPtr | **SetPlayerPositionToGameObject**, LavaPowerhouse_ShowCountdownMessage, RunUpdate_LavaPowerhouse |
| 0E55D6 | 3894 | FlipNextAnimObj – SetPlayerPositionToGameObjectPtr | SetPlayerPositionToGameObject, LavaPowerhouse_ShowCountdownMessage, **RunUpdate_LavaPowerhouse** |
| 0E659C | 6 | SetPlayerPositionToGameObjectPtr – Level_InitialisePersistentVars_LavaPowerhouse | — |
| 0E65E0 | 100 | Level_InitialisePersistentVars_LavaPowerhouse – RunCollisionAndLogic_LavaPowerhouse | GameObj_SetState3Anim8, GameObj_SetState1Anim10, LavaPowerhouse_SwitchDoorPairB, LavaPowerhouse_OnDoorSwitch |
| 0E6644 | 52 | Level_InitialisePersistentVars_LavaPowerhouse – RunCollisionAndLogic_LavaPowerhouse | GameObj_SetState3Anim8, GameObj_SetState1Anim10, LavaPowerhouse_SwitchDoorPairB, LavaPowerhouse_OnDoorSwitch |
| 0E6678 | 50 | Level_InitialisePersistentVars_LavaPowerhouse – RunCollisionAndLogic_LavaPowerhouse | GameObj_SetState3Anim8, GameObj_SetState1Anim10, LavaPowerhouse_SwitchDoorPairB, LavaPowerhouse_OnDoorSwitch |
| 0E7F88 | 58 | RunCollisionAndLogic_LavaPowerhouse – LavaPowerhouse_SwitchDoorPairA | LavaPowerhouse_SwitchDoorPairB, LavaPowerhouse_OnDoorSwitch |
| 0EAB62 | 56 | GameObj_ActivatePair – Showdown_TriggerCluckAlert | **Level_InitialisePersistentVars_ToxicCaves**, RunTriggerDetection_ToxicCaves |
| 0EAB9A | 38 | GameObj_ActivatePair – Showdown_TriggerCluckAlert | **Level_InitialisePersistentVars_ToxicCaves**, RunTriggerDetection_ToxicCaves |
| 0EABC0 | 9106 | GameObj_ActivatePair – Showdown_TriggerCluckAlert | Level_InitialisePersistentVars_ToxicCaves, **RunTriggerDetection_ToxicCaves** |
| 0EE15C | 4 | Showdown_ResetObjectPairFF93CA – Showdown_OpenLeftHatch | Showdown_AnimateObjectPairFF93CA |
| 0EE160 | 28 | Showdown_ResetObjectPairFF93CA – Showdown_OpenLeftHatch | Showdown_AnimateObjectPairFF93CA |
| 0EE17C | 28 | Showdown_ResetObjectPairFF93CA – Showdown_OpenLeftHatch | Showdown_AnimateObjectPairFF93CA |
| 0EE198 | 28 | Showdown_ResetObjectPairFF93CA – Showdown_OpenLeftHatch | Showdown_AnimateObjectPairFF93CA |
| 0EE1B4 | 28 | Showdown_ResetObjectPairFF93CA – Showdown_OpenLeftHatch | Showdown_AnimateObjectPairFF93CA |
| 0EE3FC | 104 | Showdown_CloseRightHatch – Showdown_ActivateMachineB | — |
| 0EE5AC | 5808 | Showdown_DeactivateMachineA – ToxicCaves_BarrelObj_OnCollisionWithPlayer | CollisionResponse_PlayAnimationOn32Objects_Showdown, Showdown_AnimateObjectFF93CA, Showdown_AnimateObjectFF93EC, Showdown_AnimateObjectPairFF93CA |
| 0EFDB8 | 2 | ToxicCaves_BarrelObj_OnCollisionWithPlayer – GameObj_ResetWhenPlayerLeaves | CollisionResponse_PlayAnimationOn32Objects_Showdown, Showdown_AnimateObjectFF93CA, Showdown_AnimateObjectFF93EC, Showdown_AnimateObjectPairFF93CA, Showdown_DeactivateMachineB, Showdown_OnCollisionWithObject_question, Showdown_UpdateUnknownObject, Showdown_UpdateUnknownObject2 |
| 0EFF50 | 256 | Showdown_CheckTargetTrio – Showdown_TriggerSwitch_CentreArea | Level_ConsumeSegmentTrigger |
| 0F06B6 | 5590 | RunCollisionAndLogic_Showdown – RunUpdate_TheMachine_GameObjUnk1 | Showdown_BossRoomExploding_Begin, RunUpdate_TheMachine, TheMachine_MovePlatform, Level_InitialisePersistentVars_TheMachine, TheMachine_StartPowerChamber, TheMachine_StopPowerChamber, RunCollisionAndLogic_TheMachine |
| 0F1D16 | 90 | RunCollisionAndLogic_Showdown – RunUpdate_TheMachine_GameObjUnk1 | Showdown_BossRoomExploding_Begin, RunUpdate_TheMachine, TheMachine_MovePlatform, Level_InitialisePersistentVars_TheMachine, TheMachine_StartPowerChamber, TheMachine_StopPowerChamber, RunCollisionAndLogic_TheMachine |
| 0F1D70 | 92 | RunCollisionAndLogic_Showdown – RunUpdate_TheMachine_GameObjUnk1 | Showdown_BossRoomExploding_Begin, RunUpdate_TheMachine, TheMachine_MovePlatform, Level_InitialisePersistentVars_TheMachine, TheMachine_StartPowerChamber, TheMachine_StopPowerChamber, RunCollisionAndLogic_TheMachine |
| 0F1DCC | 40 | RunCollisionAndLogic_Showdown – RunUpdate_TheMachine_GameObjUnk1 | Showdown_BossRoomExploding_Begin, RunUpdate_TheMachine, TheMachine_MovePlatform, Level_InitialisePersistentVars_TheMachine, TheMachine_StartPowerChamber, TheMachine_StopPowerChamber, RunCollisionAndLogic_TheMachine |
| 0F1DF4 | 5104 | RunCollisionAndLogic_Showdown – RunUpdate_TheMachine_GameObjUnk1 | Showdown_BossRoomExploding_Begin, RunUpdate_TheMachine, TheMachine_MovePlatform, Level_InitialisePersistentVars_TheMachine, TheMachine_StartPowerChamber, TheMachine_StopPowerChamber, RunCollisionAndLogic_TheMachine |
| 0F4CA8 | 260 | RunPlayerCollision_TheMachine – IntroCutscene_SegaLogo | — |
| 0F64F8 | 86 | VDP_FillVRAM – VDP_FillVRAM_Unused | — |
| 0F6FA4 | 152 | Intro_InitScrollDeformation – Intro_SpawnSegaLogoSparkles | **Intro_UpdateScrollDeformation** |
| 0F892A | 816 | BonusStage_DisplayOSDMessage – BonusStage_FindExplosionSlot | — |
| 0FA7A2 | 678 | BonusStage_CheckDropCollision – BonusStage_CheckEggCollision | — |
| 0FAA7C | 558 | BonusStage_CheckDropCollision – BonusStage_CheckEggCollision | — |
| 0FC44A | 16388 | BonusStage_FlipperStateMachine – VDPPalette_UpdateAnimations | BonusStage_JackpotRisingTick, **RunUpdate_BonusStage** |
| 100F08 | 32 | | Tail of Math_Divide+18 (libc division helper, not new code) |
| 100F44 | 32 | | Tail of Math_Divide_Unsigned+18 (libc division helper, not new code) |
| 100F64 | 40 | | Tail of Math_Divide_Unsigned+38 (libc division helper, not new code) |
| 100FC6 | 34 | | Tail of sub_FF9A2+1A (libc division helper, not new code) |

## Not ported

- **Oct 19 1993** (`Sonic Spinball (Prototype - Oct 19, 1993) (BROKEN).7z`): five 128 KB byte-split EPROM dumps.
  Matched against the USA ROM's even and odd bytes, they are:

  | Chip file | ROM range | Half |
  |---|---|---|
  | `Spinball 2 1910.bin` | `$00000`–`$3FFFF` | odd |
  | `Spinball 3 1915.bin` | `$40000`–`$7FFFF` | even |
  | `Spinball _ 19-10.bin` | `$40000`–`$7FFFF` | odd |
  | `Spinball 6 19.bin` | `$80000`–`$BFFFF` | odd |
  | `Spinball 8 19-10.bin` | `$C0000`–`$FFFFF` | odd |

  Only `$40000`–`$7FFFF` has both halves, and that range is graphics data. The code in `$C0000`+ has no even half, so there's nothing to disassemble.
- **Mar–May 1994 prototypes** (`Sonic Spinball (Prototype 0307 ... 0531).rar`): these are Game Gear ROMs (`.gg`, Z80), a different game.

## Re-running

Ghidra must be closed: headless needs the project unlocked. Older copies of
the port scripts in `~/ghidra_scripts` take priority over `-scriptPath`, so
either update them or point `user.home` elsewhere:

```
G=/opt/ghidra/support/analyzeHeadless
P=ghidra   # project folder
OPTS="-scriptPath ghidra_scripts -preScript SetupBuildFromUSA.java \
      -postScript PortFunctionsFromUSA.java <report.txt> -postScript PortSymbolsFromUSA.java"

# Existing program
JAVA_TOOL_OPTIONS=-Duser.home=/tmp/ghidra-home $G $P spinball_decompile \
    -process "Sonic the Hedgehog Spinball (Aug 1993 prototype).md" $OPTS

# New import
JAVA_TOOL_OPTIONS=-Duser.home=/tmp/ghidra-home $G $P spinball_decompile \
    -import "<rom>" -processor 68000:BE:32:default -loader BinaryLoader $OPTS
```

[SetupBuildFromUSA](../ghidra_scripts/SetupBuildFromUSA.java) renames the ROM block to `rom`, adds the Z80, I/O, VDP and RAM blocks from `sbbuilt.bin`, and sets the `mcc68k` compiler spec.
In November 2026 the spec couldn't be set, because the Ghidra 12.2 package update removed the `mcc68k` line from `68000.ldefs`.
The prototypes, like the other programs, use the default spec until that line is back. Then re-run `SetupBuildFromUSA` on each.
