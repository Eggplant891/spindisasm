; C library: rand(), random-range helpers and abs()

                feature_default OPT_RAND

; =============== S U B R O U T I N E =======================================


Util_rand:                              ; CODE XREF: Util_RandomInRange↓p
                                        ; Util_RandomMod↓p ...
                if OPT_RAND
                jmp     Util_rand_Opt   ; the 16 steps at once (src/opt/opt_end.asm)
                dc.w    $FFFF
                else
                move.w  d2,-(sp)
                movea.l #s_rand_seed,a0
                endc
                move.l  (a0),d0
                bne.s   loc_D69CE
                movea.l #$C00008,a1
                move.w  (a1),d0
                swap    d0
                move.w  (a1),d0

loc_D69CE:                              ; CODE XREF: Util_rand+A↑j
                moveq   #$F,d2

loc_D69D0:                              ; CODE XREF: Util_rand+24↓j
                move.l  d0,d1
                rol.l   #4,d1
                eor.w   d0,d1
                roxr.w  #3,d1
                addx.l  d0,d0
                dbf     d2,loc_D69D0
                move.l  d0,(a0)
                move.w  (sp)+,d2
                rts
; End of function Util_rand


; =============== S U B R O U T I N E =======================================


Util_RandomInRange:                              ; CODE XREF: RunUpdate_ToxicCaves+1282↓p
                                        ; RunPlayerPinballPhysics+514↓p ...

arg_2           =  6
arg_6           =  $A

                bsr.s   Util_rand
                move.w  arg_6(sp),d1
                sub.w   arg_2(sp),d1
                addq.w  #1,d1
                mulu.w  d1,d0
                swap    d0
                add.w   arg_2(sp),d0
                rts
; End of function Util_RandomInRange


; =============== S U B R O U T I N E =======================================


Util_RandomMod:                              ; CODE XREF: AnimObj_UpdateAnimation+136↑p
                                        ; RunUpdate_ToxicCaves+6DC↓p ...

arg_2           =  6

                bsr.s   Util_rand
                mulu.w  arg_2(sp),d0
                swap    d0
                rts
; End of function Util_RandomMod


; =============== S U B R O U T I N E =======================================

; int Math_abs(int n);
; Returns the absolute value of n.

Math_abs:                                    ; CODE XREF: ResolveCollisionWithLineSegment+C4↓p
                                        ; ResolveCollisionWithLineSegment+27C↓p ...

abs_n           =  4

                move.l  abs_n(sp),d0
                bpl.s   locret_D6A0C
                neg.l   d0

locret_D6A0C:                           ; CODE XREF: Math_abs+4↑j
                rts
; End of function Math_abs
