/* Spinball RunUpdate_BonusStage ($FA588), written section by section.
   Section 1: set-up (round, state, VDP planes). */
#include "SPIN.H"

typedef struct {
    unsigned short  y;
    unsigned char   size;
    unsigned char   link;
    unsigned short  tile;
    unsigned short  x;
} SpriteDef;
extern SpriteDef spriteAttributes[80];  /* $FFA674 */
extern volatile union { unsigned short w; struct { char hi, lo; } b; } gamepad;
extern unsigned short prevGamepad;
extern volatile unsigned char joyPort1; extern volatile char heldButtons, prevHeldButtons;
extern short shakeState, xShake, shakeRequest, paletteTimer;
extern unsigned long depthTable[150];   /* $D1E94 */
extern long  chamberScores2[8], chamberMessages2[8];
extern short leftFlipperButton, rightFlipperButton;
extern void  GEMS_PauseAll(void), GEMS_ResumeAll(void), gemsstopall(void);
extern void  OSD_ClearMessageQueue(void), OSD_RunAnimationUpdate(void), WaitForVBlank(void);
extern void  DoCreatureCollisions(void), FlipperStateMachine(void), UpdateEyes(void);
extern void  BallPhysics(CreaturePtr), StartDebris(short, short), UpdateTableShake(void);
extern void  AnimateCreatureParts(CreaturePtr), DrawParts(void), DrawCreatures(void);
extern void  ScreenTransition_FromBlack(void), ScreenTransition_ToBlack(void), JackpotRise(long);

#define READPAD() \
    prevGamepad = gamepad.w; \
    gamepad.w = joyPort1; \
    gamepad.b.hi = (heldButtons ^ prevHeldButtons) & heldButtons

#define PART_GONE { \
    t->type = -1; \
    if(bonus_round == 2){ \
      holdEnd--; \
      AddScore(chamberScores2[chambersDestroyed++]); \
      StartMessage(chamberMessages2[chambersDestroyed]); \
    } \
  }

#define VCTRLL (*(long *)0xC00004)
#define VCTRLW (*(short *)0xC00004)
#define VDATAW (*(short *)0xC00000)
#define VDPCTRL(x) VCTRLL = (x)
#define VDPCTRLW(x) VCTRLW = (x)
#define VDPDATA(x) VDATAW = (x)

extern short osdFirstLineMode;
extern short lastMessage;             /* $FFEE7A */
extern short cluckTimer, unkFFF206, unkFF41C0, ballsInPlay, nextBall;
extern short bonusIntroTimer;
extern short extraBalls, ballsReserve;
extern long  thingCount;              /* $FF5894 */
extern short tiltTimer1, tiltTimer2;
extern short partsMoving;             /* $FF547C */
extern long  drawOrder[20];           /* $FF1054 */
extern short levelLoadFlags;
extern long  spriteCount;
extern DL    bonusParts[5];
extern long  explosionTileBase, robotTileBase;
extern short bgLayout[560], fgLayout[560];
extern char  bgTiles[], fgTiles[], tilesTrappedAlive[], tilesCluckersDefense[], tilesTheMarch[], tilesMultiball[];
extern void  memset(void *, long, long);
extern char  off_C8CD4[], off_C8CE2[], off_C8CF0[], off_C8CFE[], off_C8D0C[], off_C8D1A[];
extern char  off_C8D28[], off_C8D36[], off_C8D44[], off_C8D52[], off_C8D60[], off_C8D6E[];
extern char  off_C8D7C[], off_C8D8A[], off_C8DA0[], off_C8DBE[], off_C8E6A[], off_C8E78[];
extern char  off_C8EC2[], off_CA362[], off_CB01C[], off_CB062[], off_CB0EC[], off_CB108[];
extern char  off_CC6FA[], off_CF04E[], off_CF05C[], off_CF078[], off_CF094[], off_CF0B0[];
extern char  off_CF0CC[], off_CF0E8[], off_D0E36[], off_D0EC0[], off_D212E[], off_D2138[];
extern char  off_D219C[], off_D2296[], off_D237C[], off_D2566[], off_D2570[], off_D2584[];
extern char  off_D258E[], off_D2598[], off_D25AC[], off_D25C0[], off_D25D4[], off_D25E8[];
extern char  off_D25FC[], off_D2610[], off_D2624[], off_D2638[], off_D27DC[], off_D2836[];
extern char  off_D285E[], off_D2886[], off_D28AE[], off_D28D6[], off_D28E0[], off_D2ADE[];
extern char  off_D2AF2[], off_D2B10[], off_D2B2E[], off_D2B4C[], off_D2B6A[], off_D2B74[];
extern char  off_D2B92[], off_D2BB0[], off_D2BCE[], off_D2C32[], off_D2F8E[];
extern AnimState rom_bonus_stage_anim_chicken[];
extern short *bonusPalette;           /* $FF0364 */
extern short paletteRows[][16];
extern DL    ballParts[5], tableParts[6], headParts[8];
extern void  VDPPalette_AssignPaletteToSlot(long, long);
extern void  VDP_SetPaletteUploadRequestFlag(long);
extern void  GEMS_PlayAudio(long);
extern void  VDP_UploadOSDTileset(long, long, long);
extern void  LoadLZWTiles(long, char *);

long RunUpdate_BonusStage(long stage){
register long i, j, row;
register short *p;
register long base, base2;
register short c, n, k;
register CreaturePtr t;
register long hi, lo, mid, x, y, buttons;
  switch(stage){
    case 0: bonus_round = 1; break;
    case 1: bonus_round = 2; break;
    case 2: bonus_round = 0; break;
    case 3: bonus_round = 3; break;
  }
  osdFirstLineMode = 1;
  bonusScore = 0;
  holdEnd = 0;
  lastMessage = 0;
  chambersDestroyed = 0;
  clucksDestroyed = 0;
  cluckTimer = 0;
  teethDestroyed = 0;
  unkFFF206 = 0;
  bonusIntroTimer = 360;
  unkFF41C0 = 1;
  memset(things, 0, sizeof(things));
  memset(roboParts, 0, sizeof(roboParts));
  memset(ballParts, 0, sizeof(ballParts));
  memset(tableParts, 0, sizeof(tableParts));
  memset(bonusParts, 0, sizeof(bonusParts));
  ballsInPlay = 0;
  nextBall = 0;
  targetsDown = 0;
  spriteCount = 0;
  switch(bonus_round){
    case 0:
      ballCount = 1;
      extraBalls = 1;
      ballsReserve = 2;
      thingCount = 10;
      break;
    case 1:
      ballCount = 5;
      extraBalls = 3;
      ballsReserve = 0;
      thingCount = 15;
      break;
    case 2:
      ballCount = 1;
      extraBalls = 1;
      ballsReserve = 2;
      thingCount = 16;
      break;
    case 3:
      ballCount = 1;
      extraBalls = 1;
      ballsReserve = 2;
      thingCount = 17;
      break;
  }
  tiltTimer1 = 0;
  tiltTimer2 = 0;
  powerOff = 0;
  partsMoving = 0;
  for(i = 0; i < 20; i++)
    drawOrder[i] = i;
  levelLoadFlags = 0;
  VDP_UploadOSDTileset(40, 0xC014, 0);
  VDPCTRL(0x40000010);
  for(i = 0; i < 80; i++)
    VDPDATA(partsMoving);
  VDPCTRLW(0x9200);
  LoadLZWTiles(0, bgTiles);
  explosionTileBase = 0x125;
  LoadLZWTiles(0x24A0, fgTiles);
  robotTileBase = explosionTileBase + 400;
  switch(bonus_round){
    case 0: LoadLZWTiles(robotTileBase << 5, tilesTrappedAlive); break;
    case 1: LoadLZWTiles(robotTileBase << 5, tilesCluckersDefense); break;
    case 2: LoadLZWTiles(robotTileBase << 5, tilesTheMarch); break;
    case 3: LoadLZWTiles(robotTileBase << 5, tilesMultiball); break;
  }
  VDPCTRL(0x40000003);
  for(i = 0, row = 0; row < 19; row++){
    for(j = 0, p = &bgLayout[i]; j < 8; i++, j++)
      VDPDATA(*p++ - 0x6000);
    for(p = &bgLayout[i]; j < 20; i++, j++)
      VDPDATA(*p++ + 0x2000);
    for(j = 1, p = &bgLayout[i - j]; j < 13; j++, p--)
      VDPDATA(*p ^ 0x2800);
    for(p = &bgLayout[i - j]; j < 21; j++, p--)
      VDPDATA(*p ^ 0xA800);
    for(j = 40; j < 64; j++)
      VDPDATA(1);
  }
  for(; row < 28; row++){
    for(j = 0, p = &bgLayout[i]; j < 12; i++, j++)
      VDPDATA(*p++ - 0x8000);
    for(p = &bgLayout[i]; j < 20; i++, j++)
      VDPDATA(*p++);
    for(j = 1, p = &bgLayout[i - j]; j < 9; j++, p--)
      VDPDATA(*p ^ 0x800);
    for(p = &bgLayout[i - j]; j < 21; j++, p--)
      VDPDATA(*p ^ 0x8800);
    for(j = 40; j < 64; j++)
      VDPDATA(1);
  }
  VDPCTRL(0x60000003);
  for(i = 0, row = 0; row < 28; row++){
    for(j = 0, p = &fgLayout[i]; j < 20; i++, j++)
      VDPDATA(*p++);
    for(j = 1, p = &fgLayout[i - j]; j < 21; j++, p--)
      VDPDATA(*p ^ 0x800);
    for(j = 40; j < 64; j++)
      VDPDATA(1);
  }
  switch(bonus_round){
    case 0:
      bonusPalette = (short *)0x11DC;
      VDPPalette_AssignPaletteToSlot(0, 31);
      VDPPalette_AssignPaletteToSlot(1, 32);
      VDPPalette_AssignPaletteToSlot(2, 33);
      VDPPalette_AssignPaletteToSlot(3, 34);
      break;
    case 1:
      bonusPalette = (short *)0x125C;
      VDPPalette_AssignPaletteToSlot(0, 35);
      VDPPalette_AssignPaletteToSlot(1, 36);
      VDPPalette_AssignPaletteToSlot(2, 37);
      VDPPalette_AssignPaletteToSlot(3, 38);
      break;
    case 2:
      bonusPalette = (short *)0x12DC;
      VDPPalette_AssignPaletteToSlot(0, 39);
      VDPPalette_AssignPaletteToSlot(1, 40);
      VDPPalette_AssignPaletteToSlot(2, 41);
      VDPPalette_AssignPaletteToSlot(3, 42);
      break;
    case 3:
      bonusPalette = (short *)0x135C;
      VDPPalette_AssignPaletteToSlot(0, 43);
      VDPPalette_AssignPaletteToSlot(1, 44);
      VDPPalette_AssignPaletteToSlot(2, 45);
      VDPPalette_AssignPaletteToSlot(3, 46);
      break;
  }
  k = 0;
  for(n = 0; n < 4; n++){
    for(c = 0; c < 16; c++)
      paletteRows[n][c] = bonusPalette[k++];
    VDP_SetPaletteUploadRequestFlag(n);
  }
  things[0].type = -1;
  things[0].Ypos.l = 0x300000;
  things[0].Xpos.l = 0x1130000;
  things[0].Yvel = Random + 0x80000;
  things[0].dl = &ballParts[0];
  ballParts[0].chBase = explosionTileBase + 0x4000;
  if(ballCount >= 2){
    things[1].type = -1;
    things[1].Ypos.l = 0x200000;
    things[1].Xpos.l = 0x1130000;
    things[1].Yvel = Random + 0x80000;
    things[1].dl = &ballParts[1];
    ballParts[1].chBase = explosionTileBase + 0x4000;
  }
  if(ballCount >= 3){
    things[2].type = -1;
    things[2].Ypos.l = 0x100000;
    things[2].Xpos.l = 0x1130000;
    things[2].Yvel = Random + 0x80000;
    things[2].dl = &ballParts[2];
    ballParts[2].chBase = explosionTileBase + 0x4000;
  }
  if(ballCount >= 4){
    things[3].type = -1;
    things[3].Ypos.l = 0x100000;
    things[3].Xpos.l = 0x1130000;
    things[3].Yvel = Random + 0x80000;
    things[3].dl = &ballParts[3];
    ballParts[3].chBase = explosionTileBase + 0x4000;
  }
  if(ballCount >= 5){
    things[4].type = -1;
    things[4].Ypos.l = 0x100000;
    things[4].Xpos.l = 0x1130000;
    things[4].Yvel = Random + 0x80000;
    things[4].dl = &ballParts[4];
    ballParts[4].chBase = explosionTileBase + 0x4000;
  }
  things[ballCount + 0].type = 1;
  things[ballCount + 0].Ypos.l = 0x893D71;
  things[ballCount + 0].dl = &tableParts[0];
  tableParts[0].screenX = 0x3C;
  tableParts[0].screenY = 0x7D;
  tableParts[0].chBase = (base = explosionTileBase) + 0x4000;
  tableParts[0].frame = off_C8D8A;
  things[ballCount + 1].type = 1;
  things[ballCount + 1].Ypos.l = 0x3D51EC;
  things[ballCount + 1].dl = &tableParts[1];
  tableParts[1].screenX = 0x4B;
  tableParts[1].screenY = 0x97;
  tableParts[1].chBase = explosionTileBase + 0x4000;
  tableParts[1].frame = off_C8DA0;
  things[ballCount + 2].type = 1;
  things[ballCount + 2].Ypos.l = 0x893D71;
  things[ballCount + 2].dl = &tableParts[2];
  tableParts[2].screenX = 0x104;
  tableParts[2].screenY = 0x7D;
  tableParts[2].chBase = explosionTileBase + 0x4800;
  tableParts[2].frame = off_C8D8A;
  things[ballCount + 3].type = 1;
  things[ballCount + 3].Ypos.l = 0x3D51EC;
  things[ballCount + 3].dl = &tableParts[3];
  tableParts[3].screenX = 0xF5;
  tableParts[3].screenY = 0x97;
  tableParts[3].chBase = explosionTileBase + 0x4800;
  tableParts[3].frame = off_C8DA0;
  things[ballCount + 4].type = 2;
  things[ballCount + 4].dl = &tableParts[4];
  tableParts[4].screenX = 0x6E;
  tableParts[4].screenY = 0xC9;
  tableParts[4].chBase = explosionTileBase - 0x4000;
  tableParts[4].frame = off_C8DBE;
  things[ballCount + 5].type = 2;
  things[ballCount + 5].dl = &tableParts[5];
  tableParts[5].screenX = 0xD2;
  tableParts[5].screenY = 0xC9;
  tableParts[5].chBase = explosionTileBase - 0x3800;
  tableParts[5].frame = off_C8DBE;
  switch(bonus_round){
    case 0:
      things[ballCount + 6].type = 3;
      things[ballCount + 6].Xpos.l = 0x920000;
      things[ballCount + 6].Ypos.l = 0xFA0000;
      things[ballCount + 6].dl = &roboParts[0];
      roboParts[0].chBase = robotTileBase + 0x6000;
      roboParts[0].frame = off_CB062;
      roboParts[0].next = &roboParts[1];
      roboParts[0].anim_next = (AnimStatePtr)off_D2296;
      roboParts[1].chBase = robotTileBase + 0x6800;
      roboParts[1].frame = off_CB062;
      roboParts[1].next = &roboParts[2];
      roboParts[1].prev = &roboParts[0];
      roboParts[1].anim_next = (AnimStatePtr)off_D2296;
      roboParts[2].chBase = robotTileBase + 0x6000;
      roboParts[2].frame = off_CB01C;
      roboParts[2].next = &roboParts[3];
      roboParts[2].prev = &roboParts[1];
      roboParts[2].anim_next = (AnimStatePtr)off_D219C;
      roboParts[3].chBase = robotTileBase + 0x6800;
      roboParts[3].frame = off_CB01C;
      roboParts[3].next = &roboParts[4];
      roboParts[3].prev = &roboParts[2];
      roboParts[3].anim_next = (AnimStatePtr)off_D219C;
      roboParts[4].chBase = robotTileBase + 0x6000;
      roboParts[4].frame = off_CA362;
      roboParts[4].prev = &roboParts[3];
      roboParts[4].anim_next = (AnimStatePtr)off_D237C;
      things[ballCount + 8].type = 0xD;
      things[ballCount + 8].Xpos.l = 0x920000;
      things[ballCount + 8].Ypos.l = 0x18E0000;
      things[ballCount + 8].dl = &roboParts[5];
      roboParts[5].chBase = (short)robotTileBase;
      roboParts[5].frame = off_CB0EC;
      roboParts[5].next = &roboParts[6];
      roboParts[5].anim_next = (AnimStatePtr)off_D212E;
      roboParts[6].chBase = (short)robotTileBase;
      roboParts[6].frame = off_CB108;
      roboParts[6].next = &roboParts[7];
      roboParts[6].prev = &roboParts[5];
      roboParts[6].anim_next = (AnimStatePtr)off_D2138;
      roboParts[7].chBase = (short)robotTileBase;
      roboParts[7].frame = off_CB0EC;
      roboParts[7].next = &roboParts[8];
      roboParts[7].prev = &roboParts[6];
      roboParts[7].anim_next = (AnimStatePtr)off_D212E;
      roboParts[8].chBase = (short)robotTileBase;
      roboParts[8].frame = off_CB108;
      roboParts[8].next = &roboParts[9];
      roboParts[8].prev = &roboParts[7];
      roboParts[8].anim_next = (AnimStatePtr)off_D2138;
      roboParts[9].chBase = (short)robotTileBase;
      roboParts[9].frame = off_CB0EC;
      roboParts[9].next = &roboParts[10];
      roboParts[9].prev = &roboParts[8];
      roboParts[9].anim_next = (AnimStatePtr)off_D212E;
      roboParts[10].chBase = (short)robotTileBase;
      roboParts[10].frame = off_CB108;
      roboParts[10].prev = &roboParts[9];
      roboParts[10].anim_next = (AnimStatePtr)off_D2138;
      break;
    case 1:
      things[ballCount + 6].type = 0xB;
      things[ballCount + 6].Xpos.l = 0x920000;
      things[ballCount + 6].Ypos.l = 0x15F0000;
      things[ballCount + 6].dl = &roboParts[0];
      roboParts[0].chBase = robotTileBase + 0x6000;
      roboParts[0].frame = off_D0EC0;
      roboParts[0].anim_next = (AnimStatePtr)off_D2F8E;
      things[ballCount + 8].type = 0xA;
      things[ballCount + 8].Xpos.l = 0x510000;
      things[ballCount + 8].Ypos.l = 0xB90000;
      things[ballCount + 8].dl = &roboParts[1];
      roboParts[1].chBase = robotTileBase + 0x6000;
      roboParts[1].frame = off_D0E36;
      roboParts[1].anim_next = rom_bonus_stage_anim_chicken;
      things[ballCount + 9].type = 0xC;
      things[ballCount + 9].Xpos.l = 0x920000;
      things[ballCount + 9].Ypos.l = 0x1040000;
      things[ballCount + 9].dl = &roboParts[2];
      roboParts[2].chBase = robotTileBase + 0x6000;
      roboParts[2].frame = off_D0E36;
      roboParts[2].anim_next = rom_bonus_stage_anim_chicken;
      break;
    case 2:
      things[ballCount + 6].type = 9;
      things[ballCount + 6].Xpos.l = 0x920000;
      things[ballCount + 6].Ypos.l = 0xC80000;
      things[ballCount + 6].dl = &roboParts[8];
      roboParts[8].chBase = robotTileBase + 0x6000;
      roboParts[8].frame = off_CC6FA;
      roboParts[8].next = &roboParts[7];
      roboParts[8].anim_next = (AnimStatePtr)off_D2ADE;
      roboParts[8].creature = &things[ballCount + 6];
      roboParts[7].chBase = robotTileBase + 0x6000;
      roboParts[7].frame = off_CC6FA;
      roboParts[7].prev = &roboParts[8];
      roboParts[7].anim_next = (AnimStatePtr)off_D2B6A;
      roboParts[7].creature = &things[ballCount + 6];
      things[ballCount + 8].type = 8;
      things[ballCount + 8].Xpos.l = 0x920000;
      things[ballCount + 8].Ypos.l = 0x1840000;
      things[ballCount + 8].dl = &roboParts[0];
      roboParts[0].chBase = robotTileBase + 0x6000;
      roboParts[0].frame = off_CC6FA;
      roboParts[0].anim_next = (AnimStatePtr)off_D28E0;
      roboParts[0].creature = &things[ballCount + 8];
      things[ballCount + 9].type = 8;
      things[ballCount + 9].Xpos.l = 0x530000;
      things[ballCount + 9].Ypos.l = 0x1840000;
      things[ballCount + 9].dl = &roboParts[1];
      roboParts[1].chBase = robotTileBase + 0x6000;
      roboParts[1].frame = off_CC6FA;
      roboParts[1].anim_next = (AnimStatePtr)off_D28E0;
      roboParts[1].creature = &things[ballCount + 9];
      things[ballCount + 10].type = 8;
      things[ballCount + 10].Xpos.l = 0xD10000;
      things[ballCount + 10].Ypos.l = 0x1840000;
      things[ballCount + 10].dl = &roboParts[2];
      roboParts[2].chBase = robotTileBase + 0x6000;
      roboParts[2].frame = off_CC6FA;
      roboParts[2].anim_next = (AnimStatePtr)off_D28E0;
      roboParts[2].creature = &things[ballCount + 10];
      things[ballCount + 11].type = 8;
      things[ballCount + 11].Xpos.l = 0x140000;
      things[ballCount + 11].Ypos.l = 0x1840000;
      things[ballCount + 11].dl = &roboParts[3];
      roboParts[3].chBase = robotTileBase + 0x6000;
      roboParts[3].frame = off_CC6FA;
      roboParts[3].anim_next = (AnimStatePtr)off_D28E0;
      roboParts[3].creature = &things[ballCount + 11];
      things[ballCount + 12].type = 8;
      things[ballCount + 12].Xpos.l = 0x1100000;
      things[ballCount + 12].Ypos.l = 0x1840000;
      things[ballCount + 12].dl = &roboParts[4];
      roboParts[4].chBase = robotTileBase + 0x6000;
      roboParts[4].frame = off_CC6FA;
      roboParts[4].anim_next = (AnimStatePtr)off_D28E0;
      roboParts[4].creature = &things[ballCount + 12];
      things[ballCount + 13].type = 8;
      things[ballCount + 13].Xpos.l = 0x1100000;
      things[ballCount + 13].Ypos.l = 0x12C0000;
      things[ballCount + 13].dl = &roboParts[5];
      roboParts[5].chBase = robotTileBase + 0x6000;
      roboParts[5].frame = off_CC6FA;
      roboParts[5].anim_next = (AnimStatePtr)off_D28E0;
      roboParts[5].creature = &things[ballCount + 13];
      things[ballCount + 14].type = 8;
      things[ballCount + 14].Xpos.l = 0x140000;
      things[ballCount + 14].Ypos.l = 0x12C0000;
      things[ballCount + 14].dl = &roboParts[6];
      roboParts[6].chBase = robotTileBase + 0x6000;
      roboParts[6].frame = off_CC6FA;
      roboParts[6].anim_next = (AnimStatePtr)off_D28E0;
      roboParts[6].creature = &things[ballCount + 14];
      break;
    case 3:
      things[ballCount + 6].type = 6;
      things[ballCount + 6].Xpos.l = 0x920000;
      things[ballCount + 6].Ypos.l = 0x12A0000;
      things[ballCount + 6].dl = &roboParts[1];
      roboParts[0].chBase = robotTileBase + 0x6000;
      roboParts[0].frame = off_CF04E;
      roboParts[0].prev = &roboParts[14];
      roboParts[0].anim_next = (AnimStatePtr)off_D2638;
      roboParts[0].creature = &things[ballCount + 6];
      roboParts[1].chBase = robotTileBase + 0x6000;
      roboParts[1].frame = off_CF05C;
      roboParts[1].next = &roboParts[2];
      roboParts[1].anim_next = (AnimStatePtr)off_D28D6;
      roboParts[1].creature = &things[ballCount + 6];
      roboParts[2].chBase = robotTileBase + 0x6000;
      roboParts[2].frame = off_CF078;
      roboParts[2].next = &roboParts[3];
      roboParts[2].prev = &roboParts[1];
      roboParts[2].anim_next = (AnimStatePtr)off_D28AE;
      roboParts[2].creature = &things[ballCount + 6];
      roboParts[3].chBase = robotTileBase + 0x6000;
      roboParts[3].frame = off_CF094;
      roboParts[3].next = &roboParts[4];
      roboParts[3].prev = &roboParts[2];
      roboParts[3].anim_next = (AnimStatePtr)off_D2886;
      roboParts[3].creature = &things[ballCount + 6];
      roboParts[4].chBase = robotTileBase + 0x6000;
      roboParts[4].frame = off_CF0B0;
      roboParts[4].next = &roboParts[5];
      roboParts[4].prev = &roboParts[3];
      roboParts[4].anim_next = (AnimStatePtr)off_D285E;
      roboParts[4].creature = &things[ballCount + 6];
      roboParts[5].chBase = robotTileBase + 0x6000;
      roboParts[5].frame = off_CF0CC;
      roboParts[5].next = &roboParts[14];
      roboParts[5].prev = &roboParts[4];
      roboParts[5].anim_next = (AnimStatePtr)off_D2836;
      roboParts[5].creature = &things[ballCount + 6];
      roboParts[14].chBase = robotTileBase + 0x6000;
      roboParts[14].frame = off_CF04E;
      roboParts[14].next = &roboParts[0];
      roboParts[14].prev = &roboParts[5];
      roboParts[14].anim_next = (AnimStatePtr)off_D27DC;
      roboParts[14].creature = &things[ballCount + 6];
      things[ballCount + 8].type = 7;
      things[ballCount + 8].Xpos.l = 0x920000;
      things[ballCount + 8].Ypos.l = 0x17F0000;
      things[ballCount + 8].dl = &roboParts[6];
      roboParts[6].chBase = robotTileBase + 0x6000;
      roboParts[6].frame = off_CF0E8;
      roboParts[6].anim_time = 0xC;
      roboParts[6].anim_next = (AnimStatePtr)off_D2598;
      roboParts[6].creature = &things[ballCount + 8];
      things[ballCount + 9].type = 7;
      things[ballCount + 9].Xpos.l = 0x3D0000;
      things[ballCount + 9].Ypos.l = 0x12A0000;
      things[ballCount + 9].dl = &roboParts[7];
      things[ballCount + 9].behavior = 2;
      roboParts[7].chBase = robotTileBase + 0x6000;
      roboParts[7].frame = off_CF0E8;
      roboParts[7].anim_time = 0xC;
      roboParts[7].anim_next = (AnimStatePtr)off_D25C0;
      roboParts[7].creature = &things[ballCount + 9];
      things[ballCount + 10].type = 7;
      things[ballCount + 10].Xpos.l = 0x920000;
      things[ballCount + 10].Ypos.l = 0xD50000;
      things[ballCount + 10].dl = &roboParts[8];
      things[ballCount + 10].behavior = 4;
      roboParts[8].chBase = robotTileBase + 0x6000;
      roboParts[8].frame = off_CF0E8;
      roboParts[8].anim_time = 0xC;
      roboParts[8].anim_next = (AnimStatePtr)off_D25E8;
      roboParts[8].creature = &things[ballCount + 10];
      things[ballCount + 11].type = 7;
      things[ballCount + 11].Xpos.l = 0xE70000;
      things[ballCount + 11].Ypos.l = 0x12A0000;
      things[ballCount + 11].dl = &roboParts[9];
      things[ballCount + 11].behavior = 6;
      roboParts[9].chBase = robotTileBase + 0x6000;
      roboParts[9].frame = off_CF0E8;
      roboParts[9].anim_time = 0xC;
      roboParts[9].anim_next = (AnimStatePtr)off_D2610;
      roboParts[9].creature = &things[ballCount + 11];
      things[ballCount + 12].type = 7;
      things[ballCount + 12].Xpos.l = 0x4F0000;
      things[ballCount + 12].Ypos.l = 0x16D0000;
      things[ballCount + 12].dl = &roboParts[10];
      things[ballCount + 12].behavior = 1;
      roboParts[10].chBase = robotTileBase + 0x6000;
      roboParts[10].frame = off_CF0E8;
      roboParts[10].anim_time = 0xC;
      roboParts[10].anim_next = (AnimStatePtr)off_D25AC;
      roboParts[10].creature = &things[ballCount + 12];
      things[ballCount + 13].type = 7;
      things[ballCount + 13].Xpos.l = 0x4F0000;
      things[ballCount + 13].Ypos.l = 0xE70000;
      things[ballCount + 13].dl = &roboParts[11];
      things[ballCount + 13].behavior = 3;
      roboParts[11].chBase = robotTileBase + 0x6000;
      roboParts[11].frame = off_CF0E8;
      roboParts[11].anim_time = 0xC;
      roboParts[11].anim_next = (AnimStatePtr)off_D25D4;
      roboParts[11].creature = &things[ballCount + 13];
      things[ballCount + 14].type = 7;
      things[ballCount + 14].Xpos.l = 0xD50000;
      things[ballCount + 14].Ypos.l = 0xE70000;
      things[ballCount + 14].dl = &roboParts[12];
      things[ballCount + 14].behavior = 5;
      roboParts[12].chBase = robotTileBase + 0x6000;
      roboParts[12].frame = off_CF0E8;
      roboParts[12].anim_time = 0xC;
      roboParts[12].anim_next = (AnimStatePtr)off_D25FC;
      roboParts[12].creature = &things[ballCount + 14];
      things[ballCount + 15].type = 7;
      things[ballCount + 15].Xpos.l = 0xD50000;
      things[ballCount + 15].Ypos.l = 0x16D0000;
      things[ballCount + 15].dl = &roboParts[13];
      things[ballCount + 15].behavior = 7;
      roboParts[13].chBase = robotTileBase + 0x6000;
      roboParts[13].frame = off_CF0E8;
      roboParts[13].anim_time = 0xC;
      roboParts[13].anim_next = (AnimStatePtr)off_D2624;
      roboParts[13].creature = &things[ballCount + 15];
      
  }
  things[ballCount + 7].type = 4;
  things[ballCount + 7].Xpos.l = 0x920000;
  things[ballCount + 7].Ypos.l = 0x12A0000;
  things[ballCount + 7].dl = &headParts[0];
  headParts[0].chBase = base + 0x2000;
  headParts[0].frame = off_C8E6A;
  headParts[0].screenX = 0x22;
  headParts[0].screenY = 0x2C;
  headParts[0].next = &headParts[2];
  headParts[2].chBase = base - 0x4000;
  headParts[2].frame = off_C8E78;
  headParts[2].screenY = 0xB0;
  headParts[2].next = &headParts[3];
  headParts[2].prev = &headParts[0];
  headParts[3].chBase = base + 0x2000;
  headParts[3].frame = off_C8EC2;
  headParts[3].screenY = 0x50;
  headParts[3].next = &headParts[4];
  headParts[3].prev = &headParts[2];
  headParts[4].chBase = base2 = base + 0x2800;
  headParts[4].frame = off_C8E6A;
  headParts[4].screenX = 0x11E;
  headParts[4].screenY = 0x2C;
  headParts[4].next = &headParts[6];
  headParts[4].prev = &headParts[3];
  headParts[6].chBase = base - 0x3800;
  headParts[6].frame = off_C8E78;
  headParts[6].screenX = 0x140;
  headParts[6].screenY = 0xB0;
  headParts[6].next = &headParts[7];
  headParts[6].prev = &headParts[4];
  headParts[7].chBase = base2;
  headParts[7].frame = off_C8EC2;
  headParts[7].screenX = 0x140;
  headParts[7].screenY = 0x50;
  headParts[7].prev = &headParts[6];
  gemsstopall();
  GEMS_PlayAudio(9);
  for(;;){
    if(bonus_round == 3 && clucksDestroyed < 8 && --cluckTimer <= 0){
      cluckTimer = 30;
      StartSound(GEMS_AUDIO_SFX_CLUCK);
    }
    READPAD();
    if(!powerOff){
      if(tiltTimer1) tiltTimer1--;
      if(tiltTimer2) tiltTimer2--;
      buttons = gamepad.w;
      if(buttons & 0x80){
        GEMS_PauseAll();
        OSD_ClearMessageQueue();
        StartMessage(OSD_MSG_BONUS_PAUSED);
        OSD_RunAnimationUpdate();
        WaitForVBlank();
        while(buttons & 0x80){
          READPAD();
          buttons = gamepad.w;
        }
        while(!(buttons & 0x80)){
          READPAD();
          buttons = gamepad.w;
        }
        while(buttons & 0x80){
          READPAD();
          buttons = gamepad.w;
        }
        OSD_ClearMessageQueue();
        StartMessage(OSD_MSG_BONUS__EMPTY_);
        OSD_RunAnimationUpdate();
        WaitForVBlank();
        GEMS_ResumeAll();
      }
      if((buttons & 0x70) == 0x70){
        if(!shakeState){
          if(!tiltTimer1){
            tiltTimer1 = 120;
            StartMessage(OSD_MSG_BONUS_SHAKE_IT);
          }
          else if(!tiltTimer2){
            tiltTimer2 = 120;
            StartMessage(OSD_MSG_BONUS_SHAKE_IT);
          }
          else{
            powerOff = 1;
            StartSound(GEMS_AUDIO_SFX_CLUCK_FERRON_ALERT);
            StartMessage(OSD_MSG_BONUS_TILT);
          }
          shakeRequest = 1;
        }
      }
      else{
        if(shakeState == 5) shakeState = 0;
        if(!powerOff){
          if(buttons & 0x40) leftFlipperButton = 1;
          if(buttons & 0x20) leftFlipperButton = rightFlipperButton = 1;
          if(buttons & 0x10) rightFlipperButton = 1;
        }
        if(!leftFlipperButton){
          if(headParts[2].frame == off_C8E78) BeginAnimation(&headParts[2], (AnimStatePtr)off_D2570);
          BeginAnimation(&headParts[3], (AnimStatePtr)off_D258E);
        }
        else{
          BeginAnimation(&headParts[2], (AnimStatePtr)off_D2566);
          BeginAnimation(&headParts[3], (AnimStatePtr)off_D2584);
        }
        if(!rightFlipperButton){
          if(headParts[6].frame == off_C8E78) BeginAnimation(&headParts[6], (AnimStatePtr)off_D2570);
          BeginAnimation(&headParts[7], (AnimStatePtr)off_D258E);
        }
        else{
          BeginAnimation(&headParts[6], (AnimStatePtr)off_D2566);
          BeginAnimation(&headParts[7], (AnimStatePtr)off_D2584);
        }
      }
    }
    if(shakeRequest && !shakeState) shakeState = 1;
    shakeRequest = 0;
    DoCreatureCollisions();
    FlipperStateMachine();
    UpdateEyes();
    for(i = 0, t = things; i < thingCount; t++, i++){
      if(t->type < 0) continue;
      if(t->Ypos.l < 0){
        if(t->type < 0) continue;
        t->type = -1;
        ballsInPlay--;
        bonusIntroTimer = 0;
        StartMessage(OSD_MSG_BONUS_YOU_LOSE);
        StartSound(GEMS_AUDIO_EVENT_DANGER);
        continue;
      }
      if(t->type != 1 && t->type != 2 && t->type != 4){
        hi = 150;
        lo = 0;
        for(;;){
          mid = (hi + lo) / 2;
          if(lo + 1 >= hi) break;
          if(depthTable[mid] >= (unsigned long)t->Ypos.l) hi = mid;
          else lo = mid;
        }
        t->dl->screenY = 224 - mid;
        x = t->Xpos.w - 146;
        y = 0x10000 - mid * 224;
        x = x * y;
        x >>= 16;
        t->dl->screenX = x + 160;
      }
      switch(t->type){
        case 0:
          if(t->behavior && t->behavior != 7){
            t->dl->screenY = 0;
            if(t->behavior <= 4 && t->control_timer--) break;
            switch(t->behavior){
              case 1:
                t->Ypos.l = things[ballCount + 6].Ypos.l - 0x200000;
                t->Xpos.l = things[ballCount + 6].Xpos.l + 0x200000;
                t->Xvel = things[ballCount + 6].Xvel + 0x40000;
                t->Yvel = -0x40000;
                t->behavior = 0;
                break;
              case 2:
                t->Ypos.l = things[ballCount + 6].Ypos.l - 0x200000;
                t->Xpos.l = things[ballCount + 6].Xpos.l + 0x100000;
                t->Xvel = things[ballCount + 6].Xvel + 0x60000;
                t->Yvel = -0x40000;
                t->behavior = 0;
                break;
              case 3:
                t->Ypos.l = things[ballCount + 6].Ypos.l - 0x300000;
                t->Xpos.l = things[ballCount + 6].Xpos.l - 0x100000;
                t->Xvel = things[ballCount + 6].Xvel - 0x60000;
                t->Yvel = -0x40000;
                t->behavior = 0;
                break;
              case 4:
                t->Ypos.l = things[ballCount + 6].Ypos.l - 0x200000;
                t->Xpos.l = things[ballCount + 6].Xpos.l - 0x200000;
                t->Xvel = things[ballCount + 6].Xvel - 0x40000;
                t->Yvel = -0x40000;
                t->behavior = 0;
                break;
              case 7:
                break;
            }
          }
          else{
            BallPhysics(t);
            if(t->Ypos.w < 215){
              if(t->Ypos.w < 113){
                if(t->Ypos.w < 62){
                  if(t->Ypos.w < 37) t->dl->frame = off_C8D7C;
                  else t->dl->frame = off_C8D6E;
                }
                else{
                  if(t->Ypos.w < 88) t->dl->frame = off_C8D60;
                  else t->dl->frame = off_C8D52;
                }
              }
              else{
                if(t->Ypos.w < 164){
                  if(t->Ypos.w < 139) t->dl->frame = off_C8D44;
                  else t->dl->frame = off_C8D36;
                }
                else{
                  if(t->Ypos.w < 190) t->dl->frame = off_C8D28;
                  else t->dl->frame = off_C8D1A;
                }
              }
            }
            else{
              if(t->Ypos.w < 317){
                if(t->Ypos.w < 266){
                  if(t->Ypos.w < 241) t->dl->frame = off_C8D0C;
                  else t->dl->frame = off_C8D0C;
                }
                else{
                  if(t->Ypos.w < 292) t->dl->frame = off_C8CFE;
                  else t->dl->frame = off_C8CFE;
                }
              }
              else{
                if(t->Ypos.w < 368){
                  if(t->Ypos.w < 342) t->dl->frame = off_C8CF0;
                  else t->dl->frame = off_C8CE2;
                }
                else{
                  if(t->Ypos.w < 393) t->dl->frame = off_C8CD4;
                  else t->dl->frame = off_C8CD4;
                }
              }
            }
          }
          break;
        case 3:
          if(robotnikHit){
            t->Xvel = 0;
          }
          else{
            if(t->behavior >= 4 && t->behavior <= 7 && (t->control_timer & 31) == 1){
              StartDebris(roboParts[4].screenX + 128, roboParts[4].screenY + 96);
              StartSound(GEMS_AUDIO_SFX_DUSTY_THUD);
            }
            switch(t->behavior){
              case 0:
                if(t->Xpos.w > 70) t->Xpos.w--;
                else{
                  t->behavior = 1;
                  t->control_timer = 4;
                  t->Xvel = 0;
                }
                break;
              case 1:
                if(!t->control_timer--){
                  t->behavior = 2;
                  t->Xvel = 0x10000;
                }
                break;
              case 2:
                if(t->Xpos.w < 222) t->Xpos.w++;
                else{
                  t->behavior = 3;
                  t->control_timer = 4;
                  t->Xvel = 0;
                }
                break;
              case 3:
                if(!t->control_timer--){
                  t->behavior = 0;
                  t->Xvel = -0x10000;
                }
                break;
              case 4:
                t->Xpos.w += 4;
                t->control_timer--;
                if(t->control_timer <= 1){
                  t->behavior = 8;
                  StartSound(GEMS_AUDIO_SFX_PISTON_CHUTE_DESCEND);
                }
                else t->behavior = 5;
                break;
              case 5:
                robotnikHitTimer = 8;
                t->control_timer--;
                if(t->control_timer <= 1){
                  t->behavior = 8;
                  StartSound(GEMS_AUDIO_SFX_PISTON_CHUTE_DESCEND);
                }
                else t->behavior = 6;
                break;
              case 6:
                t->Xpos.w -= 4;
                t->control_timer--;
                if(t->control_timer <= 1){
                  t->behavior = 8;
                  StartSound(GEMS_AUDIO_SFX_PISTON_CHUTE_DESCEND);
                }
                else t->behavior = 7;
                break;
              case 7:
                t->control_timer--;
                if(t->control_timer <= 1){
                  t->behavior = 8;
                  StartSound(GEMS_AUDIO_SFX_PISTON_CHUTE_DESCEND);
                }
                else t->behavior = 4;
                break;
              case 8:
                t->Xvel = 0;
                if(!--t->control_timer){
                  t->behavior = 0;
                  robotnikHit = 0;
                }
                break;
              case 9:
                break;
              default:
                t->behavior = 0;
                t->Xvel = -0x10000;
                break;
            }
          }
          x = t->dl->screenX;
          y = t->dl->screenY;
          roboParts[4].screenX = x;
          roboParts[4].screenY = y;
          roboParts[3].screenX = x + 24;
          roboParts[3].screenY = y;
          roboParts[2].screenX = x - 24;
          roboParts[2].screenY = y;
          roboParts[1].screenX = x + 8;
          roboParts[1].screenY = y;
          roboParts[0].screenX = x - 8;
          roboParts[0].screenY = y;
          break;
        case 6:
          roboParts[0].screenX = roboParts[1].screenX;
          roboParts[0].screenY = roboParts[1].screenY;
          roboParts[2].screenX = roboParts[1].screenX;
          roboParts[2].screenY = roboParts[1].screenY;
          roboParts[3].screenX = roboParts[1].screenX;
          roboParts[3].screenY = roboParts[1].screenY;
          roboParts[4].screenX = roboParts[1].screenX;
          roboParts[4].screenY = roboParts[1].screenY;
          roboParts[5].screenX = roboParts[1].screenX;
          roboParts[5].screenY = roboParts[1].screenY;
          roboParts[14].screenX = roboParts[1].screenX;
          roboParts[14].screenY = roboParts[1].screenY;
          break;
        case 7:
          switch(t->behavior){
            case 0: t->Xpos.w -= 3; break;
            case 1: t->Xpos.w -= 2; t->Ypos.w -= 2; break;
            case 2: t->Ypos.w -= 3; break;
            case 3: t->Xpos.w += 2; t->Ypos.w -= 2; break;
            case 4: t->Xpos.w += 3; break;
            case 5: t->Xpos.w += 2; t->Ypos.w += 2; break;
            case 6: t->Ypos.w += 3; break;
            case 7: t->Xpos.w -= 2; t->Ypos.w += 2; break;
          }
          break;
        case 8:
          switch(t->behavior){
            case 0:
              t->control_timer = 0;
              break;
            case 1:
              t->dl->chBase = robotTileBase + 0x6000;
              t->control_timer++;
              if(t->control_timer < 20){
                t->dl->screenY -= t->control_timer;
                break;
              }
              if(t->control_timer > 80){
                t->dl->screenY -= t->control_timer - 60;
                if(t->control_timer > 200) PART_GONE;
              }
              else t->dl->screenY -= 20;
              break;
            case 2:
              t->dl->chBase = robotTileBase + 0x6000;
              t->dl->screenY -= ++t->control_timer;
              t->dl->screenX -= t->control_timer / 4;
              if(t->control_timer > 100) PART_GONE;
              break;
            case 3:
              t->dl->chBase = robotTileBase + 0x6000;
              t->dl->screenY -= ++t->control_timer;
              t->dl->screenX += t->control_timer / 4;
              if(t->control_timer > 100) PART_GONE;
              break;
            case 4:
              t->dl->screenY -= ++t->control_timer;
              t->dl->screenX -= t->control_timer / 3;
              if(t->control_timer > 100) PART_GONE;
              break;
            case 5:
              t->dl->screenY -= ++t->control_timer;
              t->dl->screenX += t->control_timer / 3;
              if(t->control_timer > 100) PART_GONE;
              break;
            case 6:
              t->dl->screenY -= ++t->control_timer;
              t->dl->screenX += t->control_timer / 2;
              if(t->control_timer > 100) PART_GONE;
              break;
            case 7:
              t->dl->screenY -= ++t->control_timer;
              t->dl->screenX -= t->control_timer / 2;
              if(t->control_timer > 100) PART_GONE;
              break;
          }
          break;
        case 9:
          roboParts[7].screenX = roboParts[8].screenX;
          roboParts[7].screenY = roboParts[8].screenY;
          if(chambersDestroyed == 7){
            holdEnd++;
            if(t->damage){
              t->damage = 0;
              t->behavior = 8;
              t->control_timer = 0;
              BeginAnimation(&roboParts[8], (AnimStatePtr)off_D2C32);
              StartExplosion(roboParts[8].screenX + 128, roboParts[8].screenY + 128);
              StartSound(GEMS_AUDIO_SFX_ERUPTION_BONUS);
            }
          }
          else t->damage = 0;
          switch(t->behavior){
            case 0:
              t->Xvel = 0;
              if(--t->control_timer > 0) break;
              if(Random & 0x8000){
                t->behavior = 1;
                t->control_timer = 50;
                BeginAnimation(&roboParts[7], (AnimStatePtr)off_D2BCE);
                BeginAnimation(&roboParts[8], (AnimStatePtr)off_D2B4C);
              }
              else{
                t->behavior = 2;
                t->control_timer = 50;
                BeginAnimation(&roboParts[7], (AnimStatePtr)off_D2BB0);
                BeginAnimation(&roboParts[8], (AnimStatePtr)off_D2B2E);
              }
              break;
            case 1:
              if(--t->control_timer <= 0){
                t->control_timer = 15;
                BeginAnimation(&roboParts[7], (AnimStatePtr)off_D2B74);
                BeginAnimation(&roboParts[8], (AnimStatePtr)off_D2AF2);
                if(t->Xpos.w < 100) t->behavior = 3;
                else t->behavior = 0;
              }
              else{
                t->Xpos.w -= 2;
                t->Xvel = -0x20000;
              }
              break;
            case 2:
              if(--t->control_timer <= 0){
                t->control_timer = 15;
                BeginAnimation(&roboParts[7], (AnimStatePtr)off_D2B92);
                BeginAnimation(&roboParts[8], (AnimStatePtr)off_D2B10);
                if(t->Xpos.w > 200) t->behavior = 4;
                else t->behavior = 0;
              }
              else{
                t->Xpos.w += 2;
                t->Xvel = 0x20000;
              }
              break;
            case 3:
              t->Xvel = 0;
              if(--t->control_timer > 0) break;
              BeginAnimation(&roboParts[7], (AnimStatePtr)off_D2BB0);
              BeginAnimation(&roboParts[8], (AnimStatePtr)off_D2B2E);
              if(Random & 0x8000){
                t->behavior = 2;
                t->control_timer = 50;
              }
              else{
                t->behavior = 2;
                t->control_timer = 100;
              }
              break;
            case 4:
              t->Xvel = 0;
              if(--t->control_timer > 0) break;
              BeginAnimation(&roboParts[7], (AnimStatePtr)off_D2BCE);
              BeginAnimation(&roboParts[8], (AnimStatePtr)off_D2B4C);
              if(Random & 0x8000){
                t->behavior = 1;
                t->control_timer = 50;
              }
              else{
                t->behavior = 1;
                t->control_timer = 100;
              }
              break;
            case 5:
              t->Xvel = 0;
              if(--t->control_timer > 0) break;
              if(t->Xpos.w > 146){
                BeginAnimation(&roboParts[7], (AnimStatePtr)off_D2BCE);
                BeginAnimation(&roboParts[8], (AnimStatePtr)off_D2B4C);
                t->behavior = 6;
              }
              else if(t->Xpos.w >= 146) t->behavior = 0;
              else{
                BeginAnimation(&roboParts[7], (AnimStatePtr)off_D2BB0);
                BeginAnimation(&roboParts[8], (AnimStatePtr)off_D2B2E);
                t->behavior = 7;
              }
              break;
            case 6:
              if(t->Xpos.w > 146){
                t->Xpos.w -= 2;
                t->Xvel = -0x20000;
              }
              else{
                t->control_timer = 0;
                t->behavior = 1;
              }
              break;
            case 7:
              if(t->Xpos.w < 146){
                t->Xpos.w += 2;
                t->Xvel = 0x20000;
              }
              else{
                t->control_timer = 0;
                t->behavior = 2;
              }
              break;
            case 8:
              t->Xvel = 0;
              roboParts[7].screenX = 0;
              roboParts[7].screenY = 0;
              t->control_timer++;
              if(t->control_timer == 5) StartExplosion(roboParts[8].screenX + 120, roboParts[8].screenY + 120);
              if(t->control_timer == 10) StartExplosion(roboParts[8].screenX + 136, roboParts[8].screenY + 120);
              if(t->control_timer == 12) StartSound(GEMS_AUDIO_SFX_OH_NOOOOOOO);
              if(t->control_timer == 23) StartSound(GEMS_AUDIO_SFX_COLLIDE);
              if(t->control_timer == 98) StartSound(GEMS_AUDIO_SFX_PISTON_CHUTE_DESCEND);
              break;
          }
          break;
        case 10:
          switch(t->behavior){
            case 0:
              if(t->Xpos.w > 43){
                t->Xpos.l -= 0x18000;
                t->dl->chBase &= ~HFlip;
              }
              else{
                t->behavior = 1;
                t->control_timer = 4;
                t->Xvel = 0;
              }
              break;
            case 1:
              if(!t->control_timer--){
                t->behavior = 2;
                t->Xvel = 0x18000;
              }
              break;
            case 2:
              if(t->Xpos.w < 249){
                t->Xpos.l += 0x18000;
                t->dl->chBase |= HFlip;
              }
              else{
                t->behavior = 3;
                t->control_timer = 4;
                t->Xvel = 0;
              }
              break;
            case 3:
              if(!t->control_timer--){
                t->behavior = 0;
                t->Xvel = -0x18000;
              }
              break;
          }
          break;
        case 11:
          if(t->damage >= 10 && ballsInPlay < 3 && nextBall == 3){
            extraBalls++;
            AddScore(5000);
            StartMessage(OSD_MSG_BONUS_EXTRA_BALL);
          }
          if(t->damage >= 18 && ballsInPlay < 3 && nextBall == 4){
            extraBalls++;
            AddScore(5000);
            StartMessage(OSD_MSG_BONUS_EXTRA_BALL);
          }
          switch(t->behavior){
            case 0:
              if(t->Xpos.w > 43){
                t->Xpos.w--;
                if(!(t->Xpos.w & 31)) StartSound(GEMS_AUDIO_EMPTY_31);
              }
              else{
                t->behavior = 1;
                t->control_timer = 4;
                t->Xvel = 0;
              }
              break;
            case 1:
              if(!t->control_timer--){
                t->behavior = 2;
                t->Xvel = 0x10000;
              }
              break;
            case 2:
              if(t->Xpos.w < 249){
                t->Xpos.w++;
                if(!(t->Xpos.w & 31)) StartSound(GEMS_AUDIO_EMPTY_31);
              }
              else{
                t->behavior = 3;
                t->control_timer = 4;
                t->Xvel = 0;
              }
              break;
            case 3:
              if(!t->control_timer--){
                t->behavior = 0;
                t->Xvel = -0x10000;
              }
              break;
          }
          break;
        case 12:
          switch(t->behavior){
            case 0:
              t->Xvel = 0;
              if(--t->control_timer > 0) break;
              if(Random & 0x8000){
                t->behavior = 1;
                t->control_timer = 50;
                t->dl->chBase &= ~HFlip;
              }
              else{
                t->behavior = 2;
                t->control_timer = 50;
                t->dl->chBase |= HFlip;
              }
              break;
            case 1:
              if(--t->control_timer <= 0){
                t->control_timer = 15;
                if(t->Xpos.w < 100) t->behavior = 3;
                else t->behavior = 0;
              }
              else{
                t->Xpos.w -= 2;
                t->Xvel = -0x20000;
              }
              break;
            case 2:
              if(--t->control_timer <= 0){
                t->control_timer = 15;
                if(t->Xpos.w > 200) t->behavior = 4;
                else t->behavior = 0;
              }
              else{
                t->Xpos.w += 2;
                t->Xvel = 0x20000;
              }
              break;
            case 3:
              t->Xvel = 0;
              if(--t->control_timer > 0) break;
              t->dl->chBase |= HFlip;
              if(Random & 0x8000){
                t->behavior = 2;
                t->control_timer = 50;
              }
              else{
                t->behavior = 2;
                t->control_timer = 100;
              }
              break;
            case 4:
              t->Xvel = 0;
              if(--t->control_timer > 0) break;
              t->dl->chBase &= ~HFlip;
              if(Random & 0x8000){
                t->behavior = 1;
                t->control_timer = 50;
              }
              else{
                t->behavior = 1;
                t->control_timer = 100;
              }
              break;
          }
          break;
        case 13:
          roboParts[6].screenX = roboParts[5].screenX;
          roboParts[6].screenY = roboParts[5].screenY;
          roboParts[7].screenX = roboParts[5].screenX - 50;
          roboParts[7].screenY = roboParts[5].screenY;
          roboParts[8].screenX = roboParts[5].screenX - 50;
          roboParts[8].screenY = roboParts[5].screenY;
          roboParts[9].screenX = roboParts[5].screenX + 50;
          roboParts[9].screenY = roboParts[5].screenY;
          roboParts[10].screenX = roboParts[5].screenX + 50;
          roboParts[10].screenY = roboParts[5].screenY;
          break;
      }
    }
    UpdateTableShake();
    AnimateCreatureParts(&things[ballCount + 6]);
    switch(bonus_round){
      case 0:
        AnimateCreatureParts(&things[ballCount + 8]);
        break;
      case 1:
        for(i = 0; i < 2; i++)
          if(things[ballCount + i + 8].type >= 0)
            AnimateCreatureParts(&things[ballCount + i + 8]);
        break;
      case 2:
        for(i = 0; i < 7; i++)
          if(things[ballCount + i + 8].type >= 0)
            AnimateCreatureParts(&things[ballCount + i + 8]);
        break;
      case 3:
        for(i = 0; i < 8; i++)
          if(things[ballCount + i + 8].type >= 0)
            AnimateCreatureParts(&things[ballCount + i + 8]);
        break;
    }
    DrawParts();
    DrawCreatures();
    WaitForVBlank();
    VDPCTRL(0x7C000003);
    VDPDATA(xShake);
    VDPDATA(xShake);
    VDPCTRL(0x78000003);
    for(i = 0; i < 80; i++){
      VDPDATA(spriteAttributes[i].y);
      VDPDATA(((unsigned char)spriteAttributes[i].size << 8) + (unsigned char)spriteAttributes[i].link);
      VDPDATA(spriteAttributes[i].tile);
      VDPDATA(spriteAttributes[i].x);
    }
    spriteCount = 0;
    levelLoadFlags = 9;
    OSD_RunAnimationUpdate();
    if(unkFF41C0){
      ScreenTransition_FromBlack();
      unkFF41C0 = 0;
      k = 0;
      for(n = 0; n < 4; n++){
        for(c = 0; c < 16; c++)
          paletteRows[n][c] = bonusPalette[k++];
        VDP_SetPaletteUploadRequestFlag(n);
      }
    }
    if(--paletteTimer <= 0){
      paletteTimer = 6;
      y = (unsigned short)paletteRows[0][13];
      paletteRows[0][13] = paletteRows[0][14];
      paletteRows[0][14] = paletteRows[0][15];
      paletteRows[0][15] = y;
      VDP_SetPaletteUploadRequestFlag(0);
    }
    if(robotnikHitTimer){
      robotnikHitTimer--;
      if(!robotnikHitTimer) robotnikHit = 0;
      if(robotnikHitTimer >= 10 || (robotnikHitTimer <= 5 && robotnikHitTimer > 0)){
        paletteRows[3][1] = 0xEEE;
        paletteRows[3][2] = 0xEEE;
        paletteRows[3][3] = 0xEEE;
        paletteRows[3][4] = 0xEEE;
        paletteRows[3][5] = 0xEEE;
        paletteRows[3][6] = 0xEEE;
        paletteRows[3][7] = 0xEEE;
        paletteRows[3][8] = 0xEEE;
      }
      else{
        paletteRows[3][1] = bonusPalette[49];
        paletteRows[3][2] = bonusPalette[50];
        paletteRows[3][3] = bonusPalette[51];
        paletteRows[3][4] = bonusPalette[52];
        paletteRows[3][5] = bonusPalette[53];
        paletteRows[3][6] = bonusPalette[54];
        paletteRows[3][7] = bonusPalette[55];
        paletteRows[3][8] = bonusPalette[56];
      }
      VDP_SetPaletteUploadRequestFlag(3);
    }
    if(!ballsInPlay && chambersDestroyed == 7) holdEnd = 0;
    if(!holdEnd && (ballsInPlay + ballsReserve + extraBalls <= 0 || partsMoving)) break;
    if(extraBalls){
      if(bonusIntroTimer == 340){
        switch(bonus_round){
          case 0: StartMessage(OSD_MSG_BONUS_BONUS_STAGE); break;
          case 1: StartMessage(OSD_MSG_BONUS_MULTIBALL_STAGE); break;
          case 2: StartMessage(OSD_MSG_BONUS_BONUS_STAGE); break;
          case 3: StartMessage(OSD_MSG_BONUS_BONUS__); break;
        }
      }
      if(bonusIntroTimer == 280){
        switch(bonus_round){
          case 0: StartMessage(OSD_MSG_BONUS_ROBO_SMILE); break;
          case 1: StartMessage(OSD_MSG_BONUS_CLUCKERS_DEFENSE); break;
          case 2: StartMessage(OSD_MSG_BONUS_TRAPPED_ALIVE); break;
          case 3: StartMessage(OSD_MSG_BONUS_THE_MARCH); break;
        }
      }
      if(bonusIntroTimer == 200){
        switch(bonus_round){
          case 0: StartMessage(OSD_MSG_BONUS_BUST_TEETH); break;
          case 1: StartMessage(OSD_MSG_BONUS_NAIL_THE_CRAB); break;
          case 2: StartMessage(OSD_MSG_BONUS_FREE_THEM); break;
          case 3: StartMessage(OSD_MSG_BONUS_OPEN_IT); break;
        }
      }
      if(bonusIntroTimer == 120){
        if(bonus_round == 1) bonusIntroTimer = 60;
        else StartMessage(50 - ballsReserve);
      }
      if(bonusIntroTimer == 60) StartMessage(OSD_MSG_BONUS_READY);
      if(!bonusIntroTimer){
        if(!nextBall) StartMessage(OSD_MSG_BONUS_GO);
        things[nextBall].type = 0;
        things[nextBall].Ypos.l = 0x300000;
        things[nextBall].Xpos.l = (nextBall & 1) ? 0x110000 : 0x1130000;
        things[nextBall].Xvel = 0;
        things[nextBall].Yvel = Random + 0x70000;
        things[nextBall].dl = &ballParts[nextBall];
        things[nextBall].behavior = 0;
        ballParts[nextBall].chBase = explosionTileBase + 0x4000;
        ballParts[nextBall].next = NULL;
        ballsInPlay++;
        nextBall++;
        extraBalls--;
        StartSound(GEMS_AUDIO_SFX_PLAYER_BALL_ENTER);
        if(extraBalls) bonusIntroTimer = 45;
      }
      else bonusIntroTimer--;
    }
    if(!(ballsInPlay | extraBalls) && !holdEnd){
      if(!bonusIntroTimer){
        bonusIntroTimer = 120;
        lastMessage = 0;
        OSD_ClearMessageQueue();
      }
      else{
        if(bonusIntroTimer == 60) StartMessage(51 - ballsReserve);
        if(!--bonusIntroTimer){
          StartMessage(OSD_MSG_BONUS_GO);
          StartSound(GEMS_AUDIO_SFX_PLAYER_BALL_ENTER);
          ballsInPlay++;
          ballsReserve--;
          things[0].type = 0;
          things[0].Ypos.l = 0x300000;
          things[0].Xpos.l = 0x1130000;
          things[0].Xvel = 0;
          things[0].Yvel = Random + 0x80000;
          things[0].dl = &ballParts[0];
          things[0].behavior = 0;
          powerOff = 0;
          tiltTimer1 = 0;
          tiltTimer2 = 0;
          xShake = 0;
          shakeState = 0;
          shakeRequest = 0;
        }
      }
    }
  }
  osdFirstLineMode = 2;
  DrawCreatures();
  lastMessage = 0;
  OSD_ClearMessageQueue();
  StartMessage(OSD_MSG_BONUS__EMPTY_);
  OSD_RunAnimationUpdate();
  WaitForVBlank();
  VDPCTRL(0x78000003);
  for(i = 0; i < 80; i++){
    VDPDATA(spriteAttributes[i].y);
    VDPDATA(((unsigned char)spriteAttributes[i].size << 8) + (unsigned char)spriteAttributes[i].link);
    VDPDATA(spriteAttributes[i].tile);
    VDPDATA(spriteAttributes[i].x);
  }
  spriteCount = 0;
  spriteCount = 0;
  switch(bonus_round){
    case 0:
      switch(teethDestroyed){
        case 0: break;
        case 1: JackpotRise(3000); break;
        case 2: JackpotRise(8000); break;
        case 3: JackpotRise(20000); break;
        case 4: JackpotRise(3000000); break;
      }
      JackpotRise(unkFFF206 * 2000L);
      break;
    case 1:
      JackpotRise(things[ballCount + 8].damage * 3000L);
      JackpotRise(things[ballCount + 9].damage * 3000L);
      JackpotRise(things[ballCount + 6].damage * 5000L);
      JackpotRise((ballsInPlay + ballsReserve) * 300000L);
      break;
    case 2:
      switch(chambersDestroyed){
        case 0: case 1: break;
        case 2: case 3: case 4: case 5: case 6:
          JackpotRise(chambersDestroyed * 50000L);
          break;
        case 7:
          if(things[ballCount + 6].type == -1) JackpotRise(3000000);
          else JackpotRise(350000);
          break;
      }
      break;
    case 3:
      switch(clucksDestroyed){
        case 0: case 1: break;
        case 2: JackpotRise(4000); break;
        case 3: JackpotRise(6000); break;
        case 4: JackpotRise(8000); break;
        case 5: JackpotRise(25000); break;
        case 6: JackpotRise(60000); break;
        case 7: JackpotRise(300000); break;
        case 8: JackpotRise(clucksDestroyed * 300000L); break;
      }
      break;
  }
  gemsstopall();
  if(!partsMoving){
    switch(bonus_round){
      case 0: StartMessage(OSD_MSG_BONUS_YOU_LOSE); break;
      case 1: StartMessage(OSD_MSG_BONUS_WEAK_SHOT); break;
      case 2: StartMessage(OSD_MSG_BONUS_YOU_LOSE); break;
      case 3: StartMessage(OSD_MSG_BONUS_IN_YOUR_FACE); break;
    }
    StartSound(GEMS_AUDIO_SFX_DEFEAT);
    j = 240;
  }
  else{
    StartMessage(OSD_MSG_BONUS_RISING_JACKPOT);
    StartSound(GEMS_AUDIO_MUSIC_THEME_SONG);
    j = 500;
  }
  for(i = 0; i < j && !(gamepad.w & 0xFF00); i++){
    WaitForVBlank();
    READPAD();
    OSD_RunAnimationUpdate();
  }
  ScreenTransition_ToBlack();
  VDPCTRLW(0x9203);
  osdFirstLineMode = 0;
  if(partsMoving) bonusScore = -bonusScore;
  gemsstopall();
  return bonusScore;
}
