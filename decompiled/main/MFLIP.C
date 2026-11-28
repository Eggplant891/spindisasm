#include "ENUMS.H"
/* Spinball main-game flippers ($DDE6C-$DE08D): three functions; the last
   two are one source file (Flippers_PlayAnimation is called with bsr.w). */

typedef struct {
    short          *anim;               /* +$00 */
    char            pad04[0x1E];
    unsigned short  flags;              /* +$22 */
    char            pad24[6];
    char            unk2a;              /* +$2A */
    char            unk2b;              /* +$2B */
    char            pad2c[2];
    unsigned char   animId;             /* +$2E */
    char            pad2f[7];
    short           unk36;              /* +$36 */
    short           unk38;              /* +$38 */
    char            pad3a[6];
} AnimObj;                              /* $40 bytes */

typedef struct {
    AnimObj        *obj;                /* +0 */
    short           x;                  /* +4 */
    short           y;                  /* +6 */
    unsigned short  flags;              /* +8 */
} FlipperInstance;                      /* 10 bytes */

typedef struct {
    char            pad00[12];
    unsigned char   flags;              /* +$0C */
    char            pad0d[0x3F];
} PlayerData;                           /* $4C bytes */

extern short currentLevel;
extern short currentPlayer;
extern short numFlippers;
extern unsigned short gamepad;
extern unsigned short showdownState;        /* $FFAB82 */
extern short showdownFlippersEnabled;
extern PlayerData players[2];                /* $FF5758 */
extern FlipperInstance flipperTable[16];
extern FlipperInstance *showdownFlippers[4];   /* $FF74CC */
extern AnimObj animObjs[256];
extern FlipperInstance *levelFlippers[5];
extern short levelFlipperCounts[5];
extern void *levelFlipperObjs[5];
extern short **flipperAnimations[5];
extern long AnimObj_InitialiseInstance(void *, short, short, long, long);
extern void StartSound(int);

void Level_InstantiateFlippers(void){
register short i;
register FlipperInstance *f, *src;
register AnimObj *o;
  if(currentLevel == LEVEL_SHOWDOWN){
    f = flipperTable;
    src = levelFlippers[currentLevel];
    *f = *src;
    showdownFlippers[0] = f++;
    showdownFlippers[1] = f++;
    showdownFlippers[2] = f++;
    showdownFlippers[3] = f;
  }
  numFlippers = levelFlipperCounts[currentLevel];
  f = flipperTable;
  src = levelFlippers[currentLevel];
  for(i = 0; i < numFlippers; i++){
    *f = *src++;
    o = &animObjs[AnimObj_InitialiseInstance(levelFlipperObjs[currentLevel], f->x, f->y, 0, f->flags)];
    f->obj = o;
    o->unk36 = 0x30;
    o->unk38 = 0x38;
    f++;
  }
}

void Flippers_PlayAnimation(FlipperInstance *f, unsigned char anim){
register AnimObj *o;
  o = f->obj;
  o->animId = anim;
  o->unk2b = 2;
  o->unk2a = 0;
  o->anim = flipperAnimations[currentLevel][anim] - 1;
  o->flags |= 0x80;
}

void RunFlippersUpdate(void){
register short i;
register FlipperInstance *f;
register short upMask, downMask;
register char locked, sound;
  sound = 0;
  locked = players[currentPlayer].flags & 1;
  for(f = flipperTable, i = 0; i < numFlippers; f++, i++){
    if(f->flags & 0x4000){
      upMask = INPUT_EVENT_FLAG_B_PRESSED | INPUT_EVENT_FLAG_C_PRESSED;
      downMask = INPUT_POLL_FLAG_B | INPUT_POLL_FLAG_C;
    }
    else{
      upMask = INPUT_EVENT_FLAG_C_PRESSED | INPUT_EVENT_FLAG_A_PRESSED;
      downMask = INPUT_POLL_FLAG_C | INPUT_POLL_FLAG_A;
    }
    if(currentLevel != LEVEL_SHOWDOWN || showdownState < 2 || showdownFlippersEnabled){
      if(f->obj->animId != FLIPPER_ANIM_HOLD_UP && (gamepad & upMask) && !locked){
        Flippers_PlayAnimation(f, FLIPPER_ANIM_UP);
        if(f->obj->flags & 2) sound = 1;
      }
    }
    if(f->obj->animId == FLIPPER_ANIM_HOLD_UP && (locked || !(gamepad & downMask)))
      Flippers_PlayAnimation(f, FLIPPER_ANIM_DOWN);
  }
  if(sound) StartSound(GEMS_AUDIO_SFX_FLIPPER_TRIGGER);
}
