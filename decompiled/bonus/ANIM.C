/* Treasure Tails ANIM.W routines, rewritten for Spinball's bonus-stage types */
#include "SPIN.H"

void DoAnimFlags(char f, DLPtr t){
  switch(f){
    case 0:
      break;
    default:
      break;
  }
}

void AnimateCreatureParts(CreaturePtr c){
register DLPtr t;
register AnimStatePtr a;
  for(t = c->dl; t; t = t->next){
    if(!(t->anim_time--)){
      a = t->anim_next;
      t->anim_time = a->duration;
      t->frame = a->frame;
      t->anim_next = a->next;
      DoAnimFlags(a->event, t);
    }
  }
}

void AnimateCreature(DLPtr t){
register AnimStatePtr a;
  if(!(t->anim_time--)){
    a = t->anim_next;
    t->anim_time = a->duration;
    t->frame = a->frame;
    t->anim_next = a->next;
    DoAnimFlags(a->event, t);
  }
}

void BeginAnimation(DLPtr t, AnimStatePtr a){
  t->anim_time = a->duration;
  t->frame = a->frame;
  t->anim_next = a->next;
  DoAnimFlags(a->event, t);
}
