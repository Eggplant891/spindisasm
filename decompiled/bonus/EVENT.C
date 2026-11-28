/* Spinball bonus-stage DoAnimFlags (BonusStage_EventHandler, ROM $F6BF6).
   Treasure Tails has the same signature with an empty body. */
#include "SPIN.H"

extern short partsMoving;              /* $FF547C */
extern long  robotTileBase;            /* $FF5480 */
extern short unkFFF20C, unkFF036C;
extern short eruptionPalette[16];      /* ROM $133C */
extern short paletteRAM[64];           /* $FF41C4 */
extern short slideX1[100], slideX2[67], slideY[64];   /* $D3164, $D322C, $D32B2 */
extern AnimState HeadErupt[];          /* $D2390 */
extern AnimState TargetsFlash[];       /* $D217E */
extern char  partFrame2[], partFrame3[], partFrame4[], partFrame5[], partFrame6[], partFrame7[], partFrame8[];
extern AnimState partAnim2[], partAnim3[], partAnim4[], partAnim5[], partAnim6[], partAnim7[], partAnim8[];
extern void VDP_SetPaletteUploadRequestFlag(long);

#define RandomOffset (Random >> 11)

#define RemovePart(t) { \
    if(t->next) t->next->prev = t->prev; \
    if(t->prev) t->prev->next = t->next; \
    else things[ballCount + 6].dl = t->next; \
    t->next = NULL; \
    t->prev = NULL; \
    if(things[ballCount + 6].dl == &roboParts[4]){ \
      things[ballCount + 6].behavior = 9; \
      BeginAnimation(&roboParts[4], HeadErupt); \
      StartSound(GEMS_AUDIO_SFX_ERUPTION_BONUS); \
    } \
  }

#define Explode(p) \
    StartExplosion(roboParts[p].screenX + RandomOffset + RandomOffset + 128, \
                   roboParts[p].screenY + RandomOffset + RandomOffset + 103)

#define LaunchPart(n, p, x, beh, fr, an) \
    things[ballCount + n].type = 8; \
    things[ballCount + n].Xpos.l = (long)(x) << 16; \
    things[ballCount + n].Ypos.l = 300L << 16; \
    things[ballCount + n].Xvel = 0; \
    things[ballCount + n].Yvel = 0; \
    things[ballCount + n].dl = &roboParts[p]; \
    things[ballCount + n].control_timer = 0; \
    things[ballCount + n].behavior = beh; \
    roboParts[p].chBase = robotTileBase + 0x6000; \
    roboParts[p].frame = fr; \
    roboParts[p].next = NULL; \
    roboParts[p].prev = NULL; \
    roboParts[p].anim_time = 0; \
    roboParts[p].state = 0; \
    roboParts[p].anim_next = an; \
    roboParts[p].creature = &things[ballCount + n]

void DoAnimFlags(char f, DLPtr t){
register long i;
register short *s, *d;
  switch(f){
    case 0:
      break;
    case 1:
      t->chBase ^= HFlip;
      break;
    case 2:
    remove:
      RemovePart(t);
      break;
    case 3:
      partsMoving = 1;
      break;
    case 4:
      StartSound(GEMS_AUDIO_SFX_WAY_TO_GO_SONIC);
      Explode(4);
      break;
    case 5:
      AddScore(JACKPOT);
      break;
    case 6:
      StartMessage(OSD_MSG_BONUS_HEADACHE);
      break;
    case 8:
      t->chBase ^= HFlip;
    case 7:
    slide1:
      if(t == &roboParts[0]){
        t->screenX -= slideX1[t->step];
        t->screenY -= slideY[t->step];
        if(t->screenX < 0)
          goto remove;
      }
      else{
        t->screenX += slideX1[t->step];
        t->screenY -= slideY[t->step];
        if(t->screenX > 320)
          goto remove;
      }
      t->step++;
      break;
    case 10:
      t->chBase ^= HFlip;
    case 9:
    slide2:
      if(t == &roboParts[2]){
        t->screenX -= slideX2[t->step];
        t->screenY -= slideY[t->step];
        if(t->screenX < 0)
          goto remove;
      }
      else{
        t->screenX += slideX2[t->step];
        t->screenY -= slideY[t->step];
        if(t->screenX > 320)
          goto remove;
      }
      t->step++;
      break;
    case 11:
      t->chBase |= 0x8000;
      goto slide2;
    case 12:
      t->chBase |= 0x8000;
      goto slide1;
    case 13:
      t->chBase &= 0x9FFF;
      break;
    case 14:
      t->chBase |= 0x6000;
      break;
    case 15:
    case 16:
    case 17:
    case 18:
    case 19:
      if(++t->creature->behavior > 7)
        t->creature->behavior = 0;
      break;
    case 20:
      t->chBase |= HFlip;
      break;
    case 21:
      t->chBase &= ~HFlip;
      break;
    case 22:
      t->creature->type = -1;
      break;
    case 23:
      t->screenX = 0;
      t->screenY = 0;
      break;
    case 24:
      holdEnd = 0;
      partsMoving = 1;
      t->creature->type = -1;
      break;
    case 25:
      Explode(1);
      break;
    case 26:
      i = 0;
      s = eruptionPalette;
      d = &paletteRAM[48];
      do{
        *d++ = *s++;
        i++;
      }while(i < 16);
      VDP_SetPaletteUploadRequestFlag(3);
      LaunchPart(8, 2, 146, 1, partFrame2, partAnim2);
      LaunchPart(9, 3, 150, 2, partFrame3, partAnim3);
      LaunchPart(10, 4, 138, 3, partFrame4, partAnim4);
      LaunchPart(11, 5, 150, 4, partFrame5, partAnim5);
      LaunchPart(12, 6, 128, 5, partFrame6, partAnim6);
      LaunchPart(13, 7, 170, 6, partFrame7, partAnim7);
      LaunchPart(14, 8, 118, 7, partFrame8, partAnim8);
      break;
    case 27:
      Explode(0);
      break;
    case 28:
      t->chBase &= ~HFlip;
      things[0].type = -1;
      unkFFF20C = 0;
      unkFF036C = 0;
      holdEnd = 1;
      break;
    case 32:
      if(targetsDown == 7){
        StartSound(GEMS_AUDIO_SFX_ULTRA_COOL_SLIDE);
        StartMessage(OSD_MSG_BONUS_GO_SONIC);
        AddScore(LOWSCORE_1);
        BeginAnimation(&roboParts[5], TargetsFlash);
        BeginAnimation(&roboParts[7], TargetsFlash);
        BeginAnimation(&roboParts[9], TargetsFlash);
      }
      break;
    case 33:
      targetsDown = 0;
      break;
    case 34:
      if(targetsDown == 7)
        StartSound(GEMS_AUDIO_EVENT_SUCCESS_JINGLE);
      break;
  }
}
