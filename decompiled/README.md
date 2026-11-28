# Decompiled C

C source reconstructed from the USA ROM, for a matching decompilation.
Each file compiles with Microtec MCC68K to the code in the ROM, or close to
it. The ROM was built with MCC68K 4.2. These files were checked with 4.3K,
the nearest version available, with the options `-Og -Oe`.

The differences between the two compiler versions, and what the code shows
about the original source, are in the documents in `doc/`:

- [bonus_stage_source.md](../doc/bonus_stage_source.md): the bonus-stage
  source file, function by function.
- [main_engine_source.md](../doc/main_engine_source.md): the main-game
  source files.
- [shared_source.md](../doc/shared_source.md): code shared with Segapede and
  Treasure Tails, and the list of compiler differences.
- [source_files.md](../doc/source_files.md): the source-file boundaries in
  the ROM.

## `ENUMS.H`

The enumerations from the Ghidra project (`/Enums`), with the same names
(a `?` in a Ghidra name is written `Q`). Both folders use them. Sound and
jingle numbers use `GEMS_AUDIO_BANK`. The arguments of `OSD_QueueMessage`
use the OSD colour and animation enums. Bonus-stage messages use
`OSD_MSG_BONUS`. The Toxic Caves and emerald message ids use `OSD_MSG`.
Levels, game states, flipper animations and button masks use their own
enums.

Only the constant names come from the enums. Variables keep the integer
type that the ROM uses (`char`, `short` or `long`), so the compiled code
does not change. A value that has no name in Ghidra stays a number. For
example, the Lava Powerhouse, The Machine and Showdown message ids use
other numbers than `OSD_MSG` gives, so they stay numbers.

## `bonus/`

The bonus-stage source file (`$F62F4`–`$FE375`). The original was one file.
Here it is in parts, in ROM order:

| File | ROM range | Contents |
|---|---|---|
| `BSTART.C` | `$F62F4`–`$F65A1` | Bonus-stage state, OSD queue and score message |
| `STARTMSG.C` | `$F65A2` | `StartMessage` |
| `EXPLODE.C` | `$F6A0E`–`$F6BF5` | Explosion slots |
| `EVENT.C` | `$F6BF6` | `DoAnimFlags` (the bonus-stage event handler) |
| `ANIM.C` | `$F780E`–`$F78C5` | Treasure Tails animation code (its empty `DoAnimFlags` is replaced by `EVENT.C`) |
| `DRAW.C` | `$F78C6`–`$F7C07` | Object sorting and sprite building |
| `BPHYS.C` | `$F7C08`, `$FA536` | `BallPhysics` and `JackpotRise` |
| `FLIPPER.C` | `$FA248` | `FlipperStateMachine` |
| `RUNUPD.C` | `$FA588` | `RunUpdate_BonusStage` |
| `SPIN.H` | | Types, globals and constants for all the parts |

The collision code between `BPHYS.C`'s two functions is Segapede's
`COLLIDE.C` (with `bsearchtan` and `atan2` from `MATH.C`). It compiles
unchanged with `SPIN.H` and is not in this folder.

## `main/`

| File | ROM range | Contents |
|---|---|---|
| `MFLIP.C` | `$DDE6C`–`$DE08D` | Main-game flippers |
| `OSD.C` | `$DE774`–`$E1955` | Message queue, OSD animation and the level event messages |

## Notes

- File names are 8.3 and in capitals, because MCC68K is a DOS program.
- RAM variables and ROM tables are `extern` declarations. Their names are
  not the original names. The disassembly labels give their addresses.
- Some parts were written to fit the ROM code. They can contain forms that
  only make the compiler produce the same code.
