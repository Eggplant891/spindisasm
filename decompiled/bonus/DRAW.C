/* Treasure Tails DrawCreatures (ANIM.W) / Segapede DrawCreatures (DRAW.C),
   rebuilt for Spinball's two bonus-stage sprite builders. */
#include "SPIN.H"

typedef struct {
    unsigned short  vp;
    unsigned char   size;
    unsigned char   link;
    unsigned short  cell;
    unsigned short  hp;
} SpriteDef, *SpriteDefPtr;

extern SpriteDef spriteAttributes[80];
extern long sprite;
extern long drawOrder[16];
extern long thingCount;
extern short xShake;
extern DL bonusParts[5];

extern void AnimateBonusParts(void);
extern void AnimateCreature(DLPtr t);

void SortCreatures(){
register CreaturePtr th;
register long *o;
long i, swapped;
long last, nextToLast;

  th = things;
  o = drawOrder;
  last = thingCount - 1;
  nextToLast = thingCount - 2;
  do {
    swapped = 0;
    for(i = 0; i < last; i++){
      if(th[o[i]].Ypos.l > th[o[i+1]].Ypos.l){
        swapped = o[i+1];
        o[i+1] = o[i];
        o[i] = swapped;
        swapped = 1;
      }
    }
    if(!swapped)
      break;
    swapped = 0;
    for(i = nextToLast; i >= 0; i--){
      if(th[o[i]].Ypos.l > th[o[i+1]].Ypos.l){
        swapped = o[i+1];
        o[i+1] = o[i];
        o[i] = swapped;
        swapped = 1;
      }
    }
  } while(swapped);
}

void DrawCreatures(){
short ty, tx;
short i, y;
short n;
short xoff, yoff;
register DLPtr t;
register short *st;
register SpriteDefPtr sp;

  SortCreatures();
  sp = &spriteAttributes[sprite];
  for(i = 0; i < thingCount; i++){
    if(things[drawOrder[i]].type < 0)
      continue;
    t = things[drawOrder[i]].dl;
    do {
      st = (short *)t->frame;
      yoff = st[2];
      xoff = st[1];
      ty = t->screenY - yoff + 128;
      if((ty > 32) && (ty < 380)){
        n = 3;
        tx = t->screenX + 128;
        for(y = 0; y < st[0]; y++){
          sp->vp = ty + st[n];
          sp->cell = t->chBase + st[n+2];
          sp->size = st[n+1];
          sp->link = sprite + 1;
          if(t->chBase & HFlip){
            sp->hp = tx - (st[n+3] - xoff) - (((sp->size << 1) & 0x18) + 8) + xShake;
          } else {
            sp->hp = tx + st[n+3] - xoff + xShake;
          }
          if(!(sp->hp & 0x1ff)) continue;     /* don't let it sit at 0 */
          sprite++;
          sp++;
          n += 4;
        }
      }
    } while(t = t->next);
  }
  /* terminate sprite list */
  sp = &spriteAttributes[sprite - 1];
  sp->link = 0;
}

void DrawBonusParts(){
short ty, tx;
short i, y;
short n;
short xoff, yoff;
register DLPtr t;
register short *st;
register SpriteDefPtr sp;

  AnimateBonusParts();
  sp = &spriteAttributes[sprite];
  for(i = 0; i < 5; i++){
    if(!bonusParts[i].screenX)
      continue;
    AnimateCreature(&bonusParts[i]);
    t = &bonusParts[i];
    st = (short *)t->frame;
    yoff = st[2];
    xoff = st[1];
    ty = t->screenY - yoff;
    if((ty > 32) && (ty < 380)){
      n = 3;
      tx = t->screenX;
      for(y = 0; y < st[0]; y++){
        sp->vp = ty + st[n];
        sp->cell = t->chBase + st[n+2];
        sp->size = st[n+1];
        sp->link = sprite + 1;
        sp->hp = tx + st[n+3] - xoff + xShake;
        if(!(sp->hp & 0x1ff)) continue;     /* don't let it sit at 0 */
        sprite++;
        sp++;
        n += 4;
      }
    }
  }
}
