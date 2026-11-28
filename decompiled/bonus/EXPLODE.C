/* Spinball bonus-stage explosion slots (ROM $F6A0E-$F6BF5).
   Five DLs at $FFF218 (bonusParts) are shared by all explosions; each has a
   countdown at $FFF2B8. A new explosion takes a free slot, or else the one
   with the least time left. */
#include "SPIN.H"

extern short explosionTimer[5];        /* $FFF2B8 */
extern DL    bonusParts[5];            /* $FFF218 */
extern long  explosionTileBase;        /* $FF5484 */
extern long  robotTileBase;            /* $FF5480 */
extern char  ExplosionFrame[], DebrisFrame[];     /* $C8EEC, $CB08C */
extern AnimState ExplosionAnim[], ShortExplosionAnim[], SmallExplosionAnim[], DebrisAnim[];
                                       /* $D2E94, $D2EE4, $D2F34, $D2F5C */

int FindExplosionSlot(void){
register short i, best, slot;
  best = 500;
  for(i = 0; i < 5; i++){
    if(!explosionTimer[i]) return i;
    if(explosionTimer[i] < best){
      best = explosionTimer[i];
      slot = i;
    }
  }
  return slot;
}

void UpdateExplosionTimers(void){
register long i;
  for(i = 0; i < 5; i++)
    if(explosionTimer[i]) explosionTimer[i]--;
}

#define START(time, base, fr, an) \
register int n; \
register DLPtr t; \
  n = FindExplosionSlot(); \
  explosionTimer[n] = time; \
  (t = &bonusParts[n])->chBase = base; \
  t->frame = fr; \
  t->screenX = x; \
  t->screenY = y; \
  t->anim_time = 0; \
  t->state = 0; \
  t->anim_next = an;

void StartExplosion(short x, short y){
  START(21, explosionTileBase + 0x4000, ExplosionFrame, ExplosionAnim)
}

void StartShortExplosion(short x, short y){
  START(7, explosionTileBase + 0x4000, ExplosionFrame, ShortExplosionAnim)
}

void StartSmallExplosion(short x, short y){
  START(9, explosionTileBase + 0x4000, ExplosionFrame, SmallExplosionAnim)
}

void StartDebris(short x, short y){
  START(12, robotTileBase + 0x6000, DebrisFrame, DebrisAnim)
}
