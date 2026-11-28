/* Spinball enumerations, from the Ghidra project (category /Enums).
 * Names are as in Ghidra; "?" is written "Q".
 * The enum types are for reference: the code keeps the integer types that
 * the ROM uses (char, short or long, the "size" given for each enum), and
 * uses these names only for the constant values. */

#ifndef ENUMS_H
#define ENUMS_H

/* /Enums/OSD_MSG/OSD_MSG, 2 bytes */
enum OSD_MSG {
    type_1                                       = 0,
    OSD_MSG_CORK_POPPING_UP                      = 1,
    OSD_MSG_GO_SEWERS                            = 2,
    OSD_MSG_WASTING_TIME_Q                       = 3,
    OSD_MSG_GET_THE_EMERALD                      = 4,
    OSD_MSG_SAFETY_LIDS_OPEN_FLOOR_1             = 5,
    OSD_MSG_SAFETY_LIDS_ALREADY_OPEN_FLOOR_1     = 6,
    OSD_MSG_LOOP_DE_FORCE                        = 8,
    OSD_MSG_CLUCK_DESTROYED                      = 11,
    OSD_MSG_WATCH_OUT                            = 13,
    OSD_MSG_OOPS___                              = 14,
    OSD_MSG_SEWER_TIME                           = 15,
    OSD_MSG_HIT_THE_TARGETS                      = 16,
    OSD_MSG_WORM_BAGGED                          = 17,
    OSD_MSG_TARGET_DOWN                          = 18,
    OSD_MSG_SAFETY_LIDS_OPEN_FLOOR_2             = 19,
    OSD_MSG_SAFETY_LIDS_ALREADY_OPEN_FLOOR_2     = 20,
    OSD_MSG_SEWER_WARP                           = 21,
    OSD_MSG_BRIDGE_IS_UP                         = 23,
    OSD_MSG_SWITCH_LOOP_BONUS                    = 24,
    OSD_MSG_ENTRANCE_CLEAR                       = 26,
    OSD_MSG_WORM_LOOP                            = 27,
    OSD_MSG_BARREL_BUSTIN                        = 28,
    OSD_MSG_BARREL_BUSTIN_COMPLETED              = 29,
    OSD_MSG_HOW_ABOUT_A_RIDE_Q                   = 30,
    OSD_MSG_CLUCK_ALERT                          = 32,
    OSD_MSG_WATCH_OUT_2                          = 33,
    OSD_MSG_TARGET_DOWN_2                        = 34,
    OSD_MSG_SCORPIUS_ROCK_ATTACK                 = 35,
    OSD_MSG_SCORPIUS_POST_ROCK_ATTACK            = 37,
    OSD_MSG_FALL_DOWN_FROM_SCORPIUS              = 40,
    OSD_MSG_SCORPIUS_FALLING_FROM_BOSS_ROOM      = 41,
    OSD_MSG_MINECART_MOVE_IT_PROMPT              = 42,
    OSD_MSG_MINECART_BEGIN_MOVING                = 43,
    OSD_MSG_MINECART_LOOPING_BONUS               = 44,
    OSD_MSG_MINECART_FLIPPER_WHACKING_CART_1     = 45,
    OSD_MSG_MINECART_FLIPPER_WHACKING_CART_2     = 46,
    OSD_MSG_ROBOTNIKS_SHIP                       = 47,
    OSD_MSG_REXXON_JUMP_UP                       = 48,
    OSD_MSG_REXXON_THE_BUTTONS_iii               = 49,
    OSD_MSG_REXXON_GREAT_ESCAPE                  = 50,
    OSD_MSG_MUD_LAUNCHER_ACTIVATE                = 51,
    OSD_MSG_SCORPIUS_DAMAGING_BODY_AARGH         = 52,
    OSD_MSG_SCORPIUS_DAMAGING_TAIL_KEEP_IT_UP    = 53,
    OSD_MSG_AWARD_SCORE_QUESTION                 = 54,
    OSD_MSG_LOOP_DE_FORCE_BONUS                  = 62,
    OSD_MSG_USING_SHORTCUT_MUD_LAUNCHER          = 63,
    OSD_MSG_SCORPIUS_JUMPED_INTO_TRAP_SEWER_WARP = 64,
    OSD_MSG_SCORPIUS_QUICK_JUMP_INSIDE           = 65,
    OSD_MSG_RAISING_RAIL_BRIDGE                  = 66,
    OSD_MSG_MINECART_FORGOT_TO_RAISE_BRIDGE      = 67,
    OSD_MSG_SCORPIUS_TAIL_DESTROYED              = 68,
    OSD_MSG_SCORPIUS_ENTER_BOSS_ROOM             = 69,
    OSD_MSG_EMERALD_POWER                        = 100,
    OSD_MSG_ALL_EMERALDS_COLLECTED               = 101,
    OSD_MSG_SORRY_YOU_NEED_MORE_EMERALDS         = 102
};

/* /Enums/OSD_MSG/OSD_MSG_BONUS, 2 bytes */
enum OSD_MSG_BONUS {
    OSD_MSG_BONUS_NONE               = 0,
    OSD_MSG_BONUS_ARRGGG             = 1,
    OSD_MSG_BONUS_SONIC_JAMMIN       = 2,
    OSD_MSG_BONUS_PUMP_IT_UP         = 3,
    OSD_MSG_BONUS_JACKPOT            = 4,
    OSD_MSG_BONUS_SLAMMIN_SHOT       = 5,
    OSD_MSG_BONUS_WAY_COOL_MOVE      = 6,
    OSD_MSG_BONUS_HIP_HOP_BOUNCE     = 7,
    OSD_MSG_BONUS_IN_YOUR_FACE       = 8,
    OSD_MSG_BONUS_HEDGEHOG_WILD      = 9,
    OSD_MSG_BONUS_SLAMMIN_IT_DOWN    = 10,
    OSD_MSG_BONUS_WEAK_MOVE          = 11,
    OSD_MSG_BONUS_YOU_LOSE           = 12,
    OSD_MSG_BONUS_WEAK_SHOT          = 13,
    OSD_MSG_BONUS_HOG_WILD           = 14,
    OSD_MSG_BONUS_GRAND_SLAM         = 15,
    OSD_MSG_BONUS_SAD_MOVE_HEDGEHOG  = 16,
    OSD_MSG_BONUS_SHAKE_IT           = 17,
    OSD_MSG_BONUS_TILT               = 18,
    OSD_MSG_BONUS_READY              = 19,
    OSD_MSG_BONUS_GO                 = 20,
    OSD_MSG_BONUS_HAHAHA             = 21,
    OSD_MSG_BONUS_TOO_BAD_HOG        = 22,
    OSD_MSG_BONUS_SONIC_VICTORY      = 23,
    OSD_MSG_BONUS_GO_SONIC           = 24,
    OSD_MSG_BONUS_EXTRA_BALL         = 25,
    OSD_MSG_BONUS_ROBO_SMILE         = 26,
    OSD_MSG_BONUS_BUST_TEETH         = 27,
    OSD_MSG_BONUS_THE_MARCH          = 28,
    OSD_MSG_BONUS_OPEN_IT            = 29,
    OSD_MSG_BONUS_TRAPPED_ALIVE      = 30,
    OSD_MSG_BONUS_FREE_THEM          = 31,
    OSD_MSG_BONUS_CLUCKERS_DEFENSE   = 32,
    OSD_MSG_BONUS_NAIL_THE_CRAB      = 33,
    OSD_MSG_BONUS_ALMOST             = 34,
    OSD_MSG_BONUS_FREEDOM            = 35,
    OSD_MSG_BONUS_HEADACHE           = 36,
    OSD_MSG_BONUS_ROBOTNIK_DETHRONED = 37,
    OSD_MSG_BONUS___NO_MSG___        = 38,
    OSD_MSG_BONUS_NAILED             = 39,
    OSD_MSG_BONUS_SCORE_MOVE         = 40,
    OSD_MSG_BONUS_FACED              = 41,
    OSD_MSG_BONUS_HOG_POWER          = 42,
    OSD_MSG_BONUS_PAUSED             = 43,
    OSD_MSG_BONUS__EMPTY_            = 44,
    OSD_MSG_BONUS_BONUS_STAGE        = 45,
    OSD_MSG_BONUS_BONUS__            = 46,
    OSD_MSG_BONUS_MULTIBALL_STAGE    = 47,
    OSD_MSG_BONUS_BALL_1             = 48,
    OSD_MSG_BONUS_BALL_2             = 49,
    OSD_MSG_BONUS_BALL_3             = 50,
    OSD_MSG_BONUS_RISING_JACKPOT     = 51
};

/* /Enums/OSD_MSG/OSD_ENTER_ANIM, 4 bytes */
enum OSD_ENTER_ANIM {
    OSD_ENTER_ANIM_NONE              = 0,
    OSD_ENTER_ANIM_SCROLL_FROM_RIGHT = 1,
    OSD_ENTER_ANIM_SCROLL_FROM_LEFT  = 2,
    OSD_ENTER_ANIM_SPLIT_TEXT        = 3,
    OSD_ENTER_ANIM_NONE_PERSISTENT   = 4,
    OSD_ENTER_ANIM_SWIPE_FROM_LEFT   = 5,
    OSD_ENTER_ANIM_FOLDING_LETTERS   = 6
};

/* /Enums/OSD_MSG/OSD_EXIT_ANIM, 4 bytes */
enum OSD_EXIT_ANIM {
    OSD_EXIT_ANIM_NONE               = 0,
    OSD_EXIT_ANIM_SCROLL_TO_LEFT     = 1,
    OSD_EXIT_ANIM_SCROLL_TO_RIGHT    = 2,
    OSD_EXIT_ANIM_SPLIT_TEXT         = 3,
    OSD_EXIT_ANIM_SWIPE_UP           = 4,
    OSD_EXIT_ANIM_CLIP_BOX_TO_MIDDLE = 5,
    OSD_EXIT_ANIM_FLASH_TEXT_OUT     = 6
};

/* /Enums/OSD_MSG/OSD_MSG_COLOUR_ANIM, 4 bytes */
enum OSD_MSG_COLOUR_ANIM {
    OSD_MSG_COLOUR_ANIM_FLASHING          = 1,
    OSD_MSG_COLOUR_ANIM_PALETTE_CYCLING   = 2,
    OSD_MSG_COLOUR_ANIM_STATIC_PERSISTENT = 3,
    OSD_MSG_COLOUR_ANIM_STATIC_TIMED      = 4
};

/* /Enums/OSD_MSG/OSD_MSG_COLOUR_PRESET, 4 bytes */
enum OSD_MSG_COLOUR_PRESET {
    OSD_MSG_COLOUR_INVISIBLE   = 0,
    OSD_MSG_COLOUR_FLAT_GREEN  = 1,
    OSD_MSG_COLOUR_FLAT_RED    = 2,
    OSD_MSG_COLOUR_FLAT_CYAN   = 3,
    OSD_MSG_COLOUR_FLAT_YELLOW = 4,
    OSD_MSG_COLOUR_RAINBOW     = 5,
    OSD_MSG_COLOUR_FIERY_RED   = 6,
    OSD_MSG_COLOUR_TOXIC_GREEN = 7
};

/* /Enums/GEMS_AUDIO_BANK, 2 bytes */
enum GEMS_AUDIO_BANK {
    GEMS_AUDIO_MUSIC_THE_MACHINE                = 0,
    GEMS_AUDIO_EMPTY_01                         = 1,
    GEMS_AUDIO_MUSIC_OPTIONS                    = 2,
    GEMS_AUDIO_EMPTY_03                         = 3,
    GEMS_AUDIO_MUSIC_BOSS                       = 4,
    GEMS_AUDIO_EMPTY_05                         = 5,
    GEMS_AUDIO_EMPTY_06                         = 6,
    GEMS_AUDIO_MUSIC_LAVA_POWERHOUSE            = 7,
    GEMS_AUDIO_MUSIC_SHOWDOWN                   = 8,
    GEMS_AUDIO_MUSIC_BONUS_STAGE                = 9,
    GEMS_AUDIO_EMPTY_0A                         = 10,
    GEMS_AUDIO_MUSIC_TOXIC_CAVES                = 11,
    GEMS_AUDIO_EMPTY_0C                         = 12,
    GEMS_AUDIO_EMPTY_OD                         = 13,
    GEMS_AUDIO_EVENT_EMERALD_COLLECTED          = 14,
    GEMS_AUDIO_EMPTY_0F                         = 15,
    GEMS_AUDIO_MUSIC_THEME_SONG                 = 16,
    GEMS_AUDIO_EVENT_DANGER                     = 17,
    GEMS_AUDIO_EVENT_SUCCESS_JINGLE             = 18,
    GEMS_AUDIO_MUSIC_GAME_OVER                  = 19,
    GEMS_AUDIO_MUSIC_SEGA_LOGO                  = 20,
    GEMS_AUDIO_EVENT_UNLOCKED_JINGLE            = 21,
    GEMS_AUDIO_MUSIC_INTRO_CUTSCENE             = 22,
    GEMS_AUDIO_EVENT_EXTRA_BALL                 = 23,
    GEMS_AUDIO_EMPTY_18                         = 24,
    GEMS_AUDIO_EMPTY_19                         = 25,
    GEMS_AUDIO_EMPTY_1A                         = 26,
    GEMS_AUDIO_EMPTY_1B                         = 27,
    GEMS_AUDIO_EMPTY_1C                         = 28,
    GEMS_AUDIO_EMPTY_1D                         = 29,
    GEMS_AUDIO_EMPTY_1E                         = 30,
    GEMS_AUDIO_EMPTY_1F                         = 31,
    GEMS_AUDIO_EMPTY_20                         = 32,
    GEMS_AUDIO_SFX_SCORE_TICK_UP                = 33,
    GEMS_AUDIO_SFX_BOSS_DEFEATED                = 34,
    GEMS_AUDIO_EMPTY_23                         = 35,
    GEMS_AUDIO_EMPTY_24                         = 36,
    GEMS_AUDIO_SFX_TELEPORT_TOXIC_CAVES         = 37,
    GEMS_AUDIO_SFX_COMPUTER_BEEPS               = 38,
    GEMS_AUDIO_SFX_DOOR_CREAKING                = 39,
    GEMS_AUDIO_SFX_JACKPOT_TICK_UP              = 40,
    GEMS_AUDIO_SFX_HIT_STAR_BUMPER              = 41,
    GEMS_AUDIO_SFX_UNK_DEEP_WOBBLE              = 42,
    GEMS_AUDIO_SFX_BOSS_TAKEN_DAMAGE            = 43,
    GEMS_AUDIO_SFX_SHORT_WHISTLE_UP             = 44,
    GEMS_AUDIO_SFX_RUMBLE_WOBBLE                = 45,
    GEMS_AUDIO_SFX_PLAYER_BALL_ENTER            = 46,
    GEMS_AUDIO_SFX_BONUS_SCORE_TICK             = 47,
    GEMS_AUDIO_SFX_TELEPORT_THE_MACHINE         = 48,
    GEMS_AUDIO_EMPTY_31                         = 49,
    GEMS_AUDIO_EMPTY_32                         = 50,
    GEMS_AUDIO_SFX_FALLING_WHISTLE              = 51,
    GEMS_AUDIO_SFX_BONUS_CLUCK_HIT              = 52,
    GEMS_AUDIO_SFX_HEAVY_METAL_COLLIDE          = 53,
    GEMS_AUDIO_SFX_MUD_LAUNCHER                 = 54,
    GEMS_AUDIO_SFX_SWITCH_OR_LOOP_DE_FORCE      = 55,
    GEMS_AUDIO_SFX_SLINGSHOT_BUMPER_HIT         = 56,
    GEMS_AUDIO_SFX_THROUGH_CHUTE_UP             = 57,
    GEMS_AUDIO_SFX_GLASS_DAMAGE                 = 58,
    GEMS_AUDIO_SFX_UNK_SHORT_COMPUTER_BUZZ      = 59,
    GEMS_AUDIO_SFX_SLIME_EMPTYING_LOOP          = 60,
    GEMS_AUDIO_EMPTY_3D                         = 61,
    GEMS_AUDIO_SFX_WORMS_APPEAR                 = 62,
    GEMS_AUDIO_SFX_FAN_SPINNING                 = 63,
    GEMS_AUDIO_SFX_PISTON_CHUTE_DESCEND         = 64,
    GEMS_AUDIO_SFX_ULTRA_COOL_SLIDE             = 65,
    GEMS_AUDIO_EMPTY_42                         = 66,
    GEMS_AUDIO_EMPTY_43                         = 67,
    GEMS_AUDIO_EMPTY_44                         = 68,
    GEMS_AUDIO_SFX_DEFEAT                       = 69,
    GEMS_AUDIO_EMPTY_46                         = 70,
    GEMS_AUDIO_EMPTY_47                         = 71,
    GEMS_AUDIO_EMPTY_48                         = 72,
    GEMS_AUDIO_SFX_PINBALL_FORTRESS_RUMBLE_LOOP = 73,
    GEMS_AUDIO_SFX_FLIPPER_CATCH_LOOP           = 74,
    GEMS_AUDIO_SFX_MINE_CART_LOOP               = 75,
    GEMS_AUDIO_SFX_FLIPPER_TRIGGER              = 76,
    GEMS_AUDIO_SFX_POSITIVE_COMPUTER_BEEPS      = 77,
    GEMS_AUDIO_SFX_POSITIVE_COMPUTER_BEEPS_2    = 78,
    GEMS_AUDIO_EMPTY_4F                         = 79,
    GEMS_AUDIO_SFX_ROBOTNIK_SHIP_LAUNCH         = 80,
    GEMS_AUDIO_EMPTY_51                         = 81,
    GEMS_AUDIO_EMPTY_52                         = 82,
    GEMS_AUDIO_SFX_LOW_BUBBLE                   = 83,
    GEMS_AUDIO_SFX_POWER_CHAMBER_LOOP           = 84,
    GEMS_AUDIO_EMPTY_55                         = 85,
    GEMS_AUDIO_EMPTY_56                         = 86,
    GEMS_AUDIO_EMPTY_57                         = 87,
    GEMS_AUDIO_SFX_SOCK_LAUNCH                  = 88,
    GEMS_AUDIO_EMPTY_59                         = 89,
    GEMS_AUDIO_EMPTY_5A                         = 90,
    GEMS_AUDIO_SFX_VEG_O_MACHINE_DAMAGE         = 91,
    GEMS_AUDIO_SFX_WAY_TO_GO_SONIC              = 92,
    GEMS_AUDIO_SFX_THUD_LOOP                    = 93,
    GEMS_AUDIO_SFX_CHAIN_CREAK                  = 94,
    GEMS_AUDIO_SFX_OH_NOOOOOOO                  = 95,
    GEMS_AUDIO_TELEPORT_ENTER_THE_MACHINE       = 96,
    GEMS_AUDIO_SFX_CLUCK                        = 97,
    GEMS_AUDIO_SFX_SHORT_BEEP                   = 98,
    GEMS_AUDIO_SFX_DUSTY_THUD                   = 99,
    GEMS_AUDIO_EMPTY_64                         = 100,
    GEMS_AUDIO_SFX_LIGHT_FLIPPER                = 101,
    GEMS_AUDIO_SFX_STEAM_BLAST                  = 102,
    GEMS_AUDIO_SFX_QUIET_GARGLE                 = 103,
    GEMS_AUDIO_SFX_MINECART_FASTER_LOOP         = 104,
    GEMS_AUDIO_SFX_STEAM_EXHAUST_LOOP           = 105,
    GEMS_AUDIO_SFX_BIG_OBJECT_DESTROYED         = 106,
    GEMS_AUDIO_SFX_ERUPTION_BONUS               = 107,
    GEMS_AUDIO_EMPTY_6C                         = 108,
    GEMS_AUDIO_SFX_DUSTY_SLIDE                  = 109,
    GEMS_AUDIO_SFX_INTRO_AIRPLANE_SPARKLE_LOOP  = 110,
    GEMS_AUDIO_SFX_SPINDASH_CHARGE              = 111,
    GEMS_AUDIO_SFX_SPINDASH_LAUNCH              = 112,
    GEMS_AUDIO_EMPTY_71                         = 113,
    GEMS_AUDIO_EMPTY_72                         = 114,
    GEMS_AUDIO_SFX_SLOWDOWN_SKID                = 115,
    GEMS_AUDIO_EMPTY_74                         = 116,
    GEMS_AUDIO_SFX_SWITCH_HIT                   = 117,
    GEMS_AUDIO_SFX_LEDGE_GRAB                   = 118,
    GEMS_AUDIO_SFX_CLUCK_FERRON_ALERT           = 119,
    GEMS_AUDIO_SFX_ENEMY_DESTROYED              = 120,
    GEMS_AUDIO_SFX_COLLIDE                      = 121,
    GEMS_AUDIO_SFX_MENU_SCROLL                  = 122,
    GEMS_AUDIO_SFX_GEAR_GRIND                   = 123,
    GEMS_AUDIO_SFX_RING_COLLECT                 = 124,
    GEMS_AUDIO_SFX_PLAYER_JUMP                  = 125,
    GEMS_AUDIO_EMPTY_7E_CORRUPT_MUSIC           = 126,
    GEMS_AUDIO_EMPTY_7F_CORRUPT_MUSIC           = 127
};

/* /Enums/LEVEL, 2 bytes */
enum LEVEL {
    LEVEL_TOXIC_CAVES      = 0,
    LEVEL_LAVA_POWERHOUSE  = 1,
    LEVEL_THE_MACHINE      = 2,
    LEVEL_SHOWDOWN         = 3,
    LEVEL_CREDITS_SEQUENCE = 4
};

/* /Enums/CURRENT_GAME_STATE, 4 bytes */
enum CURRENT_GAME_STATE {
    MAIN_MENU_RUNNING                  = 0,
    LEVEL_INTRO_RUNNING                = 1,
    NORMAL_LEVEL_RUNNING               = 2,
    RING_PORTAL_BONUS_STAGE_TRANSITION = 3,
    BOSS_ROOM_EXPLODING                = 4,
    LEVEL_COMPLETE_OUTRO               = 5,
    END_LEVEL_SCORE_TALLY_RUNNING      = 6
};

/* /Enums/FLIPPER_ANIMATION, 1 byte */
enum FLIPPER_ANIMATION {
    FLIPPER_ANIM_IDLE    = 0,
    FLIPPER_ANIM_UP      = 1,
    FLIPPER_ANIM_HOLD_UP = 2,
    FLIPPER_ANIM_DOWN    = 3
};

/* /Enums/PALETTE_FADE, 4 bytes */
enum PALETTE_FADE {
    PALETTE_FADE_NONE               = 0,
    PALETTE_FADE_FROM_BLACK         = 4,
    PALETTE_FADE_TO_BLACK           = 5,
    PALETTE_FADE_TO_WHITE_NOT_ROW_3 = 6,
    PALETTE_FADE_FROM_WHITE         = 7,
    PALETTE_FADE_TO_BLACK_NOT_ROW_3 = 8
};

/* /Enums/INPUT_EVENT_FLAGS, 2 bytes */
enum INPUT_EVENT_FLAGS {
    INPUT_EVENT_FLAG_NONE           = 0,
    INPUT_EVENT_FLAG_UP_RELEASED    = 0x0001,
    INPUT_EVENT_FLAG_DOWN_RELEASED  = 0x0002,
    INPUT_EVENT_FLAG_LEFT_RELEASED  = 0x0004,
    INPUT_EVENT_FLAG_RIGHT_RELEASED = 0x0008,
    INPUT_EVENT_FLAG_B_RELEASED     = 0x0010,
    INPUT_EVENT_FLAG_C_RELEASED     = 0x0020,
    INPUT_EVENT_FLAG_A_RELEASED     = 0x0040,
    INPUT_EVENT_FLAG_START_RELEASED = 0x0080,
    INPUT_EVENT_FLAG_UP_PRESSED     = 0x0100,
    INPUT_EVENT_FLAG_DOWN_PRESSED   = 0x0200,
    INPUT_EVENT_FLAG_LEFT_PRESSED   = 0x0400,
    INPUT_EVENT_FLAG_RIGHT_PRESSED  = 0x0800,
    INPUT_EVENT_FLAG_B_PRESSED      = 0x1000,
    INPUT_EVENT_FLAG_C_PRESSED      = 0x2000,
    INPUT_EVENT_FLAG_A_PRESSED      = 0x4000,
    INPUT_EVENT_FLAG_START_PRESSED  = 0x8000
};

/* /Enums/INPUT_POLL_FLAGS, 1 byte */
enum INPUT_POLL_FLAGS {
    INPUT_POLL_FLAG_NONE  = 0,
    INPUT_POLL_FLAG_UP    = 0x0001,
    INPUT_POLL_FLAG_DOWN  = 0x0002,
    INPUT_POLL_FLAG_LEFT  = 0x0004,
    INPUT_POLL_FLAG_RIGHT = 0x0008,
    INPUT_POLL_FLAG_B     = 0x0010,
    INPUT_POLL_FLAG_C     = 0x0020,
    INPUT_POLL_FLAG_A     = 0x0040,
    INPUT_POLL_FLAG_START = 0x0080
};

/* /Enums/ANIM_OBJ_FLAGS, 2 bytes */
enum ANIM_OBJ_FLAGS {
    ANIM_IS_WITHIN_SCREEN_BOUNDS  = 0x0002,
    ANIM_FLAG_FLIP_X              = 0x0040,
    ANIM_FLAG_ACTIVE_OR_ANIMATING = 0x0080,
    ANIM_FLAG_COMPLETE            = 0x0800,
    ANIM_FLAG_IN_PROGRESS         = 0x4000,
    ANIM_OBJ_FLAG_UNKNOWN         = 0x8000
};

/* /Enums/ANIM_OBJ_ACTIVE_FLAGS, 2 bytes */
enum ANIM_OBJ_ACTIVE_FLAGS {
    ANIM_OBJ_ACTIVE_FLAG_ACTIVE = 0x8000
};

/* /Enums/ANIM_FRAME_CMD, 2 bytes */
enum ANIM_FRAME_CMD {
    ANIM_FRAME_CMD_TYPE_NORMAL                         = 0,
    ANIM_FRAME_CMD_TYPE__SKIP_FRAME_OR_PAUSE_ANIM      = 1,
    ANIM_FRAME_CMD_TYPE_DO_NOTHING                     = 2,
    ANIM_FRAME_CMD_TYPE_GOTO_PREVIOUS_FRAME            = 3,
    ANIM_FRAME_CMD_TYPE_LOOP_COUNTER_CHECKPOINT        = 4,
    ANIM_FRAME_CMD_TYPE_RELATIVE_JUMP                  = 6,
    ANIM_FRAME_CMD_TYPE_DECREMENT_REMAINING_FRAME_TIME = 7,
    ANIM_FRAME_CMD_TYPE_SET_REMAINING_FRAME_TIME       = 8,
    ANIM_FRAME_CMD_TYPE_SET_ANIM_TICKS_PER_FRAME       = 11,
    ANIM_FRAME_CMD_TYPE_CREATE_ANIM_OBJ                = 12,
    ANIM_FRAME_CMD_TYPE_END                            = 13,
    ANIM_FRAME_CMD_TYPE_RESTART_ANIMATION              = 14,
    ANIM_FRAME_CMD_TYPE_JUMP_TO_FRAME_QUESTION         = 15,
    ANIM_FRAME_CMD_TYPE_EXECUTE_AS_FUNCTION_PTR        = 16,
    ANIM_FRAME_CMD_TYPE_PLAY_EXCLUSIVE_AUDIO           = 17,
    ANIM_FRAME_CMD_TILED_OBJ_THING                     = 19,
    ANIM_FRAME_CMD_TYPE_SET_HORIZONTAL_SPEED           = 20,
    ANIM_FRAME_CMD_TYPE_PLAY_AUDIO                     = 21,
    ANIM_FRAME_CMD_TYPE_MASK                           = 31,
    ANIM_FRAME_ADD_X_OFFSET                            = 32,
    ANIM_FRAME_CMD_ADD_Y_OFFSET                        = 33,
    ANIM_FRAME_CMD_SET_X_OFFSET                        = 37,
    ANIM_FRAME_CMD_SET_Y_OFFSET                        = 38,
    ANIM_FRAME_CMD_TYPE_FRAME_JUMP                     = 16384
};

/* /Enums/ANIM_FRAME_SIZE, 2 bytes */
enum ANIM_FRAME_SIZE {
    ANIM_FRAME_SIZE_ONE_BYTE   = 0,
    ANIM_FRAME_SIZE_TWO_BYTES  = 0x2000,
    ANIM_FRAME_SIZE_FOUR_BYTES = 0x4000,
    ANIM_FRAME_SIZE_MASK       = 0x6000
};

/* /Enums/COLLISION_OBJ_FLAGS, 2 bytes */
enum COLLISION_OBJ_FLAGS {
    COLLISION_OBJ_FLAGS_WALKABLE   = 0x0080,
    COLLISION_OBJ_FLAGS_SLIPPERY   = 0x0100,
    COLLISION_OBJ_FLAGS_TELEPORTER = 0x1000,
    COLLISION_OBJ_FLAGS_RING       = 0x2000,
    COLLISION_OBJ_FLAGS_BUMPER     = 0x4000,
    COLLISION_OBJ_FLAGS_RADIAL     = 0x8000
};

/* /Enums/GAME_OBJ_TYPE, 1 byte */
enum GAME_OBJ_TYPE {
    GAME_OBJ_TYPE_FLIPPER              = 0,
    GAME_OBJ_TYPE_EMERALD              = 6,
    GAME_OBJ_TYPE_GENERIC_FLYING_ENEMY = 13,
    GAME_OBJ_TYPE_SCORPIUS_MAYBE_BODY  = 24,
    GAME_OBJ_TYPE_TOXIC_CAVES_DOOR     = 31,
    GAME_OBJ_TYPE_COUNT                = 39
};

/* /Enums/GAME_OPTIONS, 2 bytes */
enum GAME_OPTIONS {
    GAME_OPTION_PLAYERS       = 0,
    GAME_OPTION_SPEED         = 1,
    GAME_OPTION_MUSIC_ENABLED = 2,
    GAME_OPTION_CONTROLS      = 3
};

/* /Enums/Player/BONUS_STAGE_EVENT, 2 bytes */
enum BONUS_STAGE_EVENT {
    BONUS_STAGE_EVENT_HEADACHE = 6
};

/* /Enums/Player/PLAYER_ANIM, 1 byte */
enum PLAYER_ANIM {
    PLAYER_ANIM_NONE                = 0,
    PLAYER_ANIM_LOOK_UP             = 6,
    PLAYER_ANIM_WAITING_FOOT_TAP    = 7,
    PLAYER_ANIM_DUCK_DOWN           = 13,
    PLAYER_ANIM_PRE_JUMP            = 16,
    PLAYER_ANIM_STAND               = 21,
    PLAYER_ANIM_FALLING_INTO_DANGER = 40,
    PLAYER_ANIM_BALL_ENTER          = 50,
    PLAYER_ANIM_SHAKING_OFF_WATER   = 52
};

/* /Enums/Player/PLAYER_STATE, 1 byte */
enum PLAYER_STATE {
    PLAYER_STATE_BEGIN_JUMP          = 10,
    PLAYER_STATE_LAYING_DOWN_WAITING = 15
};

/* /Enums/VBLANK_MUTEX, 1 byte */
enum VBLANK_MUTEX {
    VBLANK_MUTEX_LOCKED   = -1,
    VBLANK_MUTEX_UNLOCKED = 0
};

/* /Enums/VDP_MUTEX_SET, 4 bytes */
enum VDP_MUTEX_SET {
    VDP_MUTEX_SET_LOCK   = -1,
    VDP_MUTEX_SET_UNLOCK = 0
};

/* /Enums/VDP_MUTEX_STATUS, 1 byte */
enum VDP_MUTEX_STATUS {
    VDP_MUTEX_LOCKED   = -1,
    VDP_MUTEX_UNLOCKED = 0
};

#endif
