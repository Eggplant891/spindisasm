/* Spinball bonus-stage ball physics ($F7C08) and jackpot count-up ($FA536). */
#include "SPIN.H"

extern void WaitForVBlank(void);
extern void OSD_RunAnimationUpdate(void);
extern void gemsstopall(void);

#define BOUNCE(v) (-((v) * 3) / 4)

void BallPhysics(CreaturePtr t){
register long d;
  t->Yvel -= 0xC00;
  d = (long)(short)(t->Yvel >> 8) * (long)(short)(t->Yvel >> 8);
  if(t->Yvel < 0) d = -d;
  d >>= 12;
  t->Yvel -= d;
  d = (long)(short)(t->Xvel >> 8) * (long)(short)(t->Xvel >> 8) + 32;
  if(t->Xvel < 0) d = -d;
  d >>= 12;
  t->Xvel -= d;
  if(t->Xvel > 0x80000) t->Xvel = 0x80000;
  if(t->Yvel > 0x80000) t->Yvel = 0x80000;
  if(t->Xvel < -0x80000) t->Xvel = -0x80000;
  if(t->Yvel < -0x80000) t->Yvel = -0x80000;
  t->Xpos.l += t->Xvel;
  t->Ypos.l += t->Yvel;
  if(t->Ypos.w > 389 && t->Yvel > 0){
    t->Yvel = BOUNCE(t->Yvel);
    t->Ypos.w = 389;
    t->behavior = 0;
    StartSound(GEMS_AUDIO_SFX_COLLIDE);
  }
  if(t->Xpos.w > 281 && t->Xvel > 0 && t->Xvel > 0){
    t->Xvel = BOUNCE(t->Xvel);
    t->Xpos.w = 281;
    t->behavior = 0;
    StartSound(GEMS_AUDIO_SFX_COLLIDE);
  }
  if(t->Xpos.w < 11 && t->Xvel < 0 && t->Xvel < 0){
    t->Xvel = BOUNCE(t->Xvel);
    t->Xpos.w = 11;
    t->behavior = 0;
    StartSound(GEMS_AUDIO_SFX_COLLIDE);
  }
}

void JackpotRise(long amount){
register long i, j, step;
  j = 0;
  step = amount / 10;
  for(; j < 10; j++){
    AddScore(step);
    for(i = 0; i < 6; i++){
      WaitForVBlank();
      OSD_RunAnimationUpdate();
    }
    gemsstopall();
  }
}
