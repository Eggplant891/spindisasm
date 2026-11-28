/* Reconstructed Spinball bonus-stage declarations for COLLIDE.C */
#include "ENUMS.H"
typedef union { short w; long l; } FixedPoint;

typedef struct {
    void           *frame;
    char            duration;
    unsigned char   event;
    struct AnimState_s *next;
} AnimState, *AnimStatePtr;

struct Creature_s;

typedef struct DL {
    struct DL      *next;
    struct DL      *prev;           /* back link (DoAnimFlags unlinks parts) */
    short           screenX;
    short           screenY;
    short           step;           /* index into the slide tables */
    unsigned short  chBase;
    short           anim_time;
    short           state;
    void           *frame;
    AnimStatePtr    anim_next;
    struct Creature_s *creature;    /* owner thing */
} DL, *DLPtr;

typedef struct Creature_s {
    short           type;
    FixedPoint      Xpos;
    FixedPoint      Ypos;
    long            Xvel;
    long            Yvel;
    short           behavior;
    short           damage;
    short           control_timer;
    DLPtr           dl;
} Creature, *CreaturePtr;

#define NULL 0
#define HFlip 0x800
#define BALL_RADIUS 11
#define BALL_RADIUS_SQUARED (BALL_RADIUS * BALL_RADIUS)
#define ROBOTNIK_RADIUS 65
#define EGG_RADIUS 61
#define CLUCK_COUNT 8
#define worldLength 400

#define MINSCORE   1000
#define LOWSCORE_1 2000
#define LOWSCORE_2 3000
#define MEDSCORE_1 5000
#define MEDSCORE_2 8000
#define HISCORE_1  10000
#define HISCORE_2  20000
#define BONUS_1    50000
#define BONUS_2    100000
#define JACKPOT    300000

extern Creature things[20];     /* sized: MCC68K only uses 16-bit index maths for arrays of known size */
extern DL roboParts[15];
extern long ballCount;
extern short powerOff;
extern short robotnikHit, robotnikHitTimer, teethDestroyed;
extern short targetsDown, clucksDestroyed, chambersDestroyed, holdEnd;
extern short bonus_round, ballsRemaining;
extern short leftFlipperPhase, rightFlipperPhase, leftFlipperCounter, rightFlipperCounter;
extern long bonusScore;

extern AnimState OuterToothSpin[], OuterToothBreak[], InnerToothSpin[], InnerToothBreak[];
extern AnimState DropTargetFall[], EggWrecked[];
extern AnimState EggShard1[], EggShard2[], EggShard3[], EggShard4[], EggShard5[];
extern AnimState Cage1[], Cage2[], Cage3[], Cage4[], Cage5[];
extern AnimState ChamberFirstHit[], ChamberSecondHit[], ChamberThirdHit[], ChamberFourthHit[];
extern AnimState Tails[], Saru[], Flicky[], Muttski[], Rotor[], Sally[], Bunny[];
extern AnimState Chicken[], CrabDie[], CrabHit[], CrabHitNoshield[], CrabFlinch[], CrabFlinchNoshield[];
extern AnimState ShipSpinLeft[], ShipSpinRight[], PilotSpin[];

extern short rand(void);
#define Random rand()
extern void StartSound(int);
extern void StartMessage(short);
extern void BeginAnimation(DLPtr, AnimStatePtr);
extern void StartExplosion(short, short);
extern void StartSmallExplosion(short, short);
extern void gemsstopsong(int);
#define AddScore(x) { bonusScore += (x); StartSound(GEMS_AUDIO_SFX_BONUS_SCORE_TICK); }
#define abs(x) ((x) < 0 ? -(x) : (x))
#define Distance(a, b) ((a) > (b) ? (a) + ((b) >> 2) + ((b) >> 4) : (b) + ((a) >> 2) + ((a) >> 4))
