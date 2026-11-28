/* Start of Spinball's bonus-stage C file (ROM $F62F4-$F65A1). */
#include "SPIN.H"

typedef struct {
    long            colourPreset;   /* +$00 OSD_MSG_COLOUR_PRESET; 0 = slot free */
    long            colourAnim;     /* +$04 OSD_MSG_COLOUR_ANIM */
    long            enterAnim;      /* +$08 OSD_ENTER_ANIM */
    short           displayTime;    /* +$0C */
    long            exitAnim;       /* +$0E OSD_EXIT_ANIM */
    char            text[40];       /* +$12 */
    long            unk3a;
    short           length;         /* +$3E */
    short           x;              /* +$40 */
    short           unk42, unk44, unk46;
} OSDMessage;                       /* $48 bytes */

extern DL headParts[8];             /* $FF40C0 */
extern short shakeState;            /* $FF5898 */
extern short xShake;                /* $FF3CB2 */
extern short osdFirstLineMode;
extern short osdWidth;
extern char  osdInProgress;
extern short osdCurrentMsg;
extern OSDMessage osdMessages[3];
extern long  lastScore;             /* $FF5738 */
extern short unkFF9982, unkFF5734;
extern void  NumberValueToString(char *, long, long);
extern short strlen(char *);

void UpdateEyes(void){
  if(things[0].dl->screenY < 125){
    headParts[0].screenY = 42;
    headParts[4].screenY = 42;
  }
  else if(things[0].dl->screenY < 175){
    headParts[0].screenY = 43;
    headParts[4].screenY = 43;
  }
  else{
    headParts[0].screenY = 44;
    headParts[4].screenY = 44;
  }
  if(things[0].dl->screenX < 90){
    headParts[0].screenX = 32;
    headParts[4].screenX = 286;
  }
  else if(things[0].dl->screenX < 230){
    headParts[0].screenX = 33;
    headParts[4].screenX = 287;
  }
  else{
    headParts[0].screenX = 34;
    headParts[4].screenX = 288;
  }
}

void UpdateTableShake(void){
register long i;
register short r;
  switch(shakeState){
    case 1:
      shakeState++;
      xShake = 4;
      StartSound(GEMS_AUDIO_SFX_COLLIDE);
      break;
    case 2:
      shakeState++;
      xShake = 0;
      for(i = 0; i < ballCount; i++){
        r = Random;
        things[i].Xvel += (r < 0 ? -0x10000L : 0x10000L) + r * 4;
      }
      StartSound(GEMS_AUDIO_SFX_COLLIDE);
      break;
    case 3:
      shakeState++;
      xShake = -4;
      StartSound(GEMS_AUDIO_SFX_COLLIDE);
      break;
    case 4:
      shakeState++;
      xShake = 0;
      break;
    case 5:
      break;
  }
}

void MakeScoreString(char *s){
register long i, j;
register char *p;
  if(osdFirstLineMode == 1){
    s[0] = 'S'; s[1] = 'C'; s[2] = 'O'; s[3] = 'R'; s[4] = 'E';
  }
  else{
    s[0] = 'B'; s[1] = 'O'; s[2] = 'N'; s[3] = 'U'; s[4] = 'S';
  }
  s[5] = 0;
  NumberValueToString(s, bonusScore, 2);
  lastScore = bonusScore;
  if(bonus_round == 3){
    for(i = 10, p = &s[i]; i < 40; i++)
      if(*p++ != ' ') break;
    for(j = 0, p = &s[i]; *p && *p != ' '; ){
      p++;
      s[j++] = s[i++];
    }
    for(i = 0; i < 20; i++)
      s[j++] = ' ';
    s[j] = 0;
  }
}

void QueueScoreMessage(void){
register short i;
register OSDMessage *m;
  for(i = 0; i < 3; i++){
    m = &osdMessages[i];
    if(!m->colourPreset){
      m->colourPreset = OSD_MSG_COLOUR_FLAT_YELLOW;
      m->colourAnim = OSD_MSG_COLOUR_ANIM_STATIC_PERSISTENT;
      m->enterAnim = OSD_ENTER_ANIM_NONE;
      m->displayTime = 0;
      m->unk44 = 0;
      m->unk46 = 0;
      m->unk42 = 0;
      m->exitAnim = OSD_EXIT_ANIM_NONE;
      MakeScoreString(m->text);
      m->unk3a = 0;
      m->length = strlen(m->text);
      m->x = (osdWidth - m->length) >> 1;
      unkFF9982 = 0;
      unkFF5734 = 0;
      osdInProgress = 1;
      osdCurrentMsg = i;
      lastScore = -1;
      break;
    }
  }
}
