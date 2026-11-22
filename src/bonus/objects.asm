; ---------------------------------------------------------------------------
; Bonus stage state, OSD messages, explosions, event handler, animation and ball physics
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


BonusStage_UnknownStateSetter:                              ; CODE XREF: RunUpdate_BonusStage+2374↓p
                movem.l a2-a4,-(sp)
                movea.l #$FF40C0,a3
                movea.l a3,a4
                lea     $88(a4),a4
                movea.l a3,a1
                addq.l  #8,a1
                movea.l #s_bonus_stage_things+$18,a0
                movea.l a0,a2
                movea.l (a0),a0
                cmpi.w  #$7D,$A(a0) ; '}'
                bge.s   loc_F6328
                move.w  #$2A,$A(a3) ; '*'
                move.w  #$2A,$8A(a3) ; '*'
                bra.s   loc_F634C
; ---------------------------------------------------------------------------

loc_F6328:                              ; CODE XREF: BonusStage_UnknownStateSetter+24↑j
                movea.l (a2),a0
                cmpi.w  #$AF,$A(a0)
                bge.s   loc_F6340
                move.w  #$2B,$A(a3) ; '+'
                move.w  #$2B,$8A(a3) ; '+'
                bra.s   loc_F634C
; ---------------------------------------------------------------------------

loc_F6340:                              ; CODE XREF: BonusStage_UnknownStateSetter+3C↑j
                move.w  #$2C,$A(a3) ; ','
                move.w  #$2C,$8A(a3) ; ','

loc_F634C:                              ; CODE XREF: BonusStage_UnknownStateSetter+32↑j
                                        ; BonusStage_UnknownStateSetter+4A↑j
                movea.l (a2),a0
                cmpi.w  #$5A,8(a0) ; 'Z'
                bge.s   loc_F6360
                move.w  #$20,(a1) ; ' '
                move.w  #$11E,(a4)
                bra.s   loc_F637C
; ---------------------------------------------------------------------------

loc_F6360:                              ; CODE XREF: BonusStage_UnknownStateSetter+60↑j
                movea.l (a2),a0
                cmpi.w  #$E6,8(a0)
                bge.s   loc_F6374
                move.w  #$21,(a1) ; '!'
                move.w  #$11F,(a4)
                bra.s   loc_F637C
; ---------------------------------------------------------------------------

loc_F6374:                              ; CODE XREF: BonusStage_UnknownStateSetter+74↑j
                move.w  #$22,(a1) ; '"'
                move.w  #$120,(a4)

loc_F637C:                              ; CODE XREF: BonusStage_UnknownStateSetter+6A↑j
                                        ; BonusStage_UnknownStateSetter+7E↑j
                movem.l (sp)+,a2-a4
                rts
; End of function BonusStage_UnknownStateSetter


; =============== S U B R O U T I N E =======================================


sub_F6382:                              ; CODE XREF: RunUpdate_BonusStage+3308↓p
                movem.l d2-d3/a2-a5,-(sp)
                movea.l #$FF5898,a3
                movea.l #$FF3CB2,a4
                movea.l #GEMS_StartSound,a5
                move.w  (a3),d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #4,d1
                cmp.l   d1,d0
                bhi.s   loc_F6416
                add.l   d0,d0
                move.w  off_F63AE(pc,d0.l),d0
                jmp     off_F63AE(pc,d0.w)
; ---------------------------------------------------------------------------
off_F63AE:      dc.w loc_F63B8-*        ; DATA XREF: sub_F6382+24↑r
                                        ; sub_F6382:off_F63AE↓o ...
                dc.w loc_F63C8-off_F63AE
                dc.w loc_F640A-off_F63AE
                dc.w loc_F6412-off_F63AE
                dc.w loc_F6416-off_F63AE
; ---------------------------------------------------------------------------

loc_F63B8:                              ; DATA XREF: sub_F6382:off_F63AE↑o
                addq.w  #1,(a3)
                move.w  #4,(a4)

loc_F63BE:                              ; CODE XREF: sub_F6382+86↓j
                                        ; sub_F6382+8E↓j
                pea     ($79).w
                jsr     (a5)
                addq.l  #4,sp
                bra.s   loc_F6416
; ---------------------------------------------------------------------------

loc_F63C8:                              ; DATA XREF: sub_F6382+2E↑o
                addq.w  #1,(a3)
                clr.w   (a4)
                moveq   #0,d2
                movea.l #s_bonus_stage_things+$A,a2
                bra.s   loc_F6400
; ---------------------------------------------------------------------------

loc_F63D6:                              ; CODE XREF: sub_F6382+84↓j
                jsr     Util_rand
                move.w  d0,d3
                tst.w   d3
                bge.s   loc_F63EA
                move.l  #$FFFF0000,d0
                bra.s   loc_F63F0
; ---------------------------------------------------------------------------

loc_F63EA:                              ; CODE XREF: sub_F6382+5E↑j
                move.l  #$10000,d0

loc_F63F0:                              ; CODE XREF: sub_F6382+66↑j
                move.w  d3,d1
                ext.l   d1
                lsl.l   #2,d1
                add.l   d1,d0
                add.l   d0,(a2)
                moveq   #$1C,d0
                adda.l  d0,a2
                addq.l  #1,d2

loc_F6400:                              ; CODE XREF: sub_F6382+52↑j
                cmp.l   (s_bonus_stage_ball_count).l,d2
                blt.s   loc_F63D6
                bra.s   loc_F63BE
; ---------------------------------------------------------------------------

loc_F640A:                              ; DATA XREF: sub_F6382+30↑o
                addq.w  #1,(a3)
                move.w  #$FFFC,(a4)
                bra.s   loc_F63BE
; ---------------------------------------------------------------------------

loc_F6412:                              ; DATA XREF: sub_F6382+32↑o
                addq.w  #1,(a3)
                clr.w   (a4)

loc_F6416:                              ; CODE XREF: sub_F6382+20↑j
                                        ; sub_F6382+44↑j
                                        ; DATA XREF: ...
                movem.l (sp)+,d2-d3/a2-a5
                rts
; End of function sub_F6382


                include "src/bonus/messages.asm"


; =============== S U B R O U T I N E =======================================


sub_F6A0E:                              ; CODE XREF: StartExplosion+C↓p
                                        ; sub_F6ACA+C↓p ...
                movem.l d2-d3,-(sp)
                move.w  #$1F4,d3
                clr.w   d2
                move.w  d2,d0
                add.w   d0,d0
                movea.l #$FFF2B8,a0
                lea     (a0,d0.w),a0
                movea.l a0,a1

loc_F6A28:                              ; CODE XREF: sub_F6A0E+32↓j
                tst.w   (a1)
                bne.s   loc_F6A30
                move.w  d2,d0
                bra.s   loc_F6A44
; ---------------------------------------------------------------------------

loc_F6A30:                              ; CODE XREF: sub_F6A0E+1C↑j
                cmp.w   (a1),d3
                ble.s   loc_F6A38
                move.w  (a1),d3
                move.w  d2,d1

loc_F6A38:                              ; CODE XREF: sub_F6A0E+24↑j
                addq.l  #2,a1
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_F6A28
                move.w  d1,d0

loc_F6A44:                              ; CODE XREF: sub_F6A0E+20↑j
                ext.l   d0
                movem.l (sp)+,d2-d3
                rts
; End of function sub_F6A0E


; =============== S U B R O U T I N E =======================================


BonusStage_AnimateObjectSub_question:                              ; CODE XREF: BonusStage_DrawParts+8↓p
                moveq   #0,d1
                movea.l #$FFF2B8,a0

loc_F6A54:                              ; CODE XREF: BonusStage_AnimateObjectSub_question+16↓j
                tst.w   (a0)
                beq.s   loc_F6A5A
                subq.w  #1,(a0)

loc_F6A5A:                              ; CODE XREF: BonusStage_AnimateObjectSub_question+A↑j
                addq.l  #2,a0
                addq.l  #1,d1
                moveq   #5,d0
                cmp.l   d1,d0
                bgt.s   loc_F6A54
                rts
; End of function BonusStage_AnimateObjectSub_question


; =============== S U B R O U T I N E =======================================


StartExplosion:                              ; CODE XREF: BonusStage_EventHandler+17A↓p
                                        ; CheckRobotnikCollision+248↓p ...

arg_0           =  4
arg_4           =  8

                movem.l d2-d4/a2,-(sp)
                move.l  $10+arg_4(sp),d3
                move.l  $10+arg_0(sp),d4
                bsr.w   sub_F6A0E
                move.l  d0,d2
                add.w   d0,d0
                movea.l #$FFF2B8,a0
                move.w  #$15,(a0,d0.w)
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  d2,d1
                lsl.w   #5,d1
                movea.l #$FFF218,a0
                lea     (a0,d1.w),a0
                movea.l a0,a2
                move.w  d0,$E(a0)
                move.l  #off_C8EEC,$14(a2)
                move.w  d4,8(a2)
                move.w  d3,$A(a2)
                clr.w   $10(a2)
                clr.w   $12(a2)
                move.l  #off_D2E94,$18(a2)
                movem.l (sp)+,d2-d4/a2
                rts
; End of function StartExplosion


; =============== S U B R O U T I N E =======================================


sub_F6ACA:

arg_0           =  4
arg_4           =  8

                movem.l d2-d4/a2,-(sp)
                move.l  $10+arg_4(sp),d3
                move.l  $10+arg_0(sp),d4
                bsr.w   sub_F6A0E
                move.l  d0,d2
                add.w   d0,d0
                movea.l #$FFF2B8,a0
                move.w  #7,(a0,d0.w)
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  d2,d1
                lsl.w   #5,d1
                movea.l #$FFF218,a0
                lea     (a0,d1.w),a0
                movea.l a0,a2
                move.w  d0,$E(a0)
                move.l  #off_C8EEC,$14(a2)
                move.w  d4,8(a2)
                move.w  d3,$A(a2)
                clr.w   $10(a2)
                clr.w   $12(a2)
                move.l  #off_D2EE4,$18(a2)
                movem.l (sp)+,d2-d4/a2
                rts
; End of function sub_F6ACA


; =============== S U B R O U T I N E =======================================


StartSmallExplosion:                              ; CODE XREF: CheckCluckCollisions+20C↓p
                                        ; CheckThumperCollision+1F6↓p ...

arg_0           =  4
arg_4           =  8

                movem.l d2-d4/a2,-(sp)
                move.l  $10+arg_4(sp),d3
                move.l  $10+arg_0(sp),d4
                bsr.w   sub_F6A0E
                move.l  d0,d2
                add.w   d0,d0
                movea.l #$FFF2B8,a0
                move.w  #9,(a0,d0.w)
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  d2,d1
                lsl.w   #5,d1
                movea.l #$FFF218,a0
                lea     (a0,d1.w),a0
                movea.l a0,a2
                move.w  d0,$E(a0)
                move.l  #off_C8EEC,$14(a2)
                move.w  d4,8(a2)
                move.w  d3,$A(a2)
                clr.w   $10(a2)
                clr.w   $12(a2)
                move.l  #off_D2F34,$18(a2)
                movem.l (sp)+,d2-d4/a2
                rts
; End of function StartSmallExplosion


; =============== S U B R O U T I N E =======================================


sub_F6B92:                              ; CODE XREF: RunUpdate_BonusStage+282A↓p

arg_0           =  4
arg_4           =  8

                movem.l d2-d4/a2,-(sp)
                move.l  $10+arg_4(sp),d3
                move.l  $10+arg_0(sp),d4
                bsr.w   sub_F6A0E
                move.l  d0,d2
                add.w   d0,d0
                movea.l #$FFF2B8,a0
                move.w  #$C,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d2,d1
                lsl.w   #5,d1
                movea.l #$FFF218,a0
                lea     (a0,d1.w),a0
                movea.l a0,a2
                move.w  d0,$E(a0)
                move.l  #off_CB08C,$14(a2)
                move.w  d4,8(a2)
                move.w  d3,$A(a2)
                clr.w   $10(a2)
                clr.w   $12(a2)
                move.l  #off_D2F5C,$18(a2)
                movem.l (sp)+,d2-d4/a2
                rts
; End of function sub_F6B92


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

BonusStage_EventHandler:                              ; CODE XREF: BonusStage_AnimateCreatureParts+3A↓p
                                        ; BonusStage_AnimateCreature+34↓p ...

var_18          = -$18
arg_3           =  $B
arg_4           =  $C

                link    a6,#0
                movem.l d2-d3/a2-a5,-(sp)
                movea.l arg_4(a6),a2
                movea.l #s_bonus_stage_robo_parts,a5
                move.b  arg_3(a6),d0
                ext.w   d0
                ext.l   d0
                moveq   #$22,d1 ; '"'
                cmp.l   d1,d0
                bhi.w   loc_F7804
                add.l   d0,d0
                move.w  off_F6C22(pc,d0.l),d0
                jmp     off_F6C22(pc,d0.w)
; ---------------------------------------------------------------------------
off_F6C22:      dc.w loc_F7804-*        ; DATA XREF: BonusStage_EventHandler+24↑r
                                        ; BonusStage_EventHandler:off_F6C22↓o ...
                dc.w loc_F6C68-off_F6C22
                dc.w loc_F6C74-off_F6C22
                dc.w loc_F6D0C-off_F6C22
                dc.w loc_F6D18-off_F6C22
                dc.w loc_F6D7A-off_F6C22
                dc.w loc_F6D8C-off_F6C22
                dc.w loc_F6DA0-off_F6C22
                dc.w loc_F6D98-off_F6C22
                dc.w loc_F6E18-off_F6C22
                dc.w loc_F6E10-off_F6C22
                dc.w loc_F6E3E-off_F6C22
                dc.w loc_F6E46-off_F6C22
                dc.w loc_F6E50-off_F6C22
                dc.w loc_F6E5A-off_F6C22
                dc.w loc_F6E64-off_F6C22
                dc.w loc_F6E64-off_F6C22
                dc.w loc_F6E64-off_F6C22
                dc.w loc_F6E64-off_F6C22
                dc.w loc_F6E64-off_F6C22
                dc.w loc_F6E84-off_F6C22
                dc.w loc_F6E8E-off_F6C22
                dc.w loc_F6E98-off_F6C22
                dc.w loc_F6EA4-off_F6C22
                dc.w loc_F6EB0-off_F6C22
                dc.w loc_F6EC0-off_F6C22
                dc.w loc_F6F08-off_F6C22
                dc.w loc_F76FE-off_F6C22
                dc.w loc_F7746-off_F6C22
                dc.w loc_F7804-off_F6C22
                dc.w loc_F7804-off_F6C22
                dc.w loc_F7804-off_F6C22
                dc.w loc_F776C-off_F6C22
                dc.w loc_F77E8-off_F6C22
                dc.w loc_F77F0-off_F6C22
; ---------------------------------------------------------------------------

loc_F6C68:                              ; DATA XREF: BonusStage_EventHandler+2E↑o
                move.w  #$800,d0
                eor.w   d0,$E(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6C74:                              ; CODE XREF: BonusStage_EventHandler+1DC↓j
                                        ; BonusStage_EventHandler+20E↓j
                                        ; DATA XREF: ...
                tst.l   (a2)
                beq.s   loc_F6C80
                movea.l (a2),a0
                move.l  4(a2),4(a0)

loc_F6C80:                              ; CODE XREF: BonusStage_EventHandler+80↑j
                tst.l   4(a2)
                beq.s   loc_F6C8E
                movea.l 4(a2),a0
                move.l  (a2),(a0)
                bra.s   loc_F6CA6
; ---------------------------------------------------------------------------

loc_F6C8E:                              ; CODE XREF: BonusStage_EventHandler+8E↑j
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$18,a0
                move.l  (a2),(a0,d0.w)

loc_F6CA6:                              ; CODE XREF: BonusStage_EventHandler+96↑j
                clr.l   (a2)
                clr.l   4(a2)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$18,a0
                move.l  (a0,d0.w),d0
                move.l  a5,d1
                addi.l  #$80,d1
                cmp.l   d1,d0
                bne.w   loc_F7804
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$12,a0
                move.w  #9,(a0,d0.w)
                pea     (off_D2390).l
                move.l  a5,d0
                addi.l  #$80,d0
                move.l  d0,-(sp)
                jsr     BonusStage_BeginAnimation(pc)
                nop
                addq.l  #8,sp
                pea     ($6B).w
                bra.w   loc_F77FE
; ---------------------------------------------------------------------------

loc_F6D0C:                              ; DATA XREF: BonusStage_EventHandler+32↑o
                move.w  #1,($FF547C).l
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6D18:                              ; DATA XREF: BonusStage_EventHandler+34↑o
                pea     ($5C).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                add.w   $8A(a5),d0
                add.l   (sp)+,d0
                addi.w  #$67,d0 ; 'g'
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                add.w   $88(a5),d0

loc_F6D68:                              ; CODE XREF: BonusStage_EventHandler+30E↓j
                                        ; BonusStage_EventHandler+B4C↓j
                add.l   (sp)+,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   StartExplosion

loc_F6D74:                              ; CODE XREF: BonusStage_EventHandler+BEE↓j
                addq.l  #8,sp
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6D7A:                              ; DATA XREF: BonusStage_EventHandler+36↑o
                addi.l  #$493E0,(s_bonus_stage_score).l
                pea     ($2F).w
                bra.w   loc_F77FE
; ---------------------------------------------------------------------------

loc_F6D8C:                              ; DATA XREF: BonusStage_EventHandler+38↑o
                pea     (off_24).w
                bsr.w   StartMessage
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6D98:                              ; DATA XREF: BonusStage_EventHandler+3C↑o
                move.w  #$800,d0
                eor.w   d0,$E(a2)

loc_F6DA0:                              ; CODE XREF: BonusStage_EventHandler+256↓j
                                        ; DATA XREF: BonusStage_EventHandler+3A↑o
                cmpa.l  a5,a2
                bne.s   loc_F6DD6
                move.w  $C(a2),d0
                add.w   d0,d0
                movea.l #off_D3164,a0

loc_F6DB0:                              ; CODE XREF: BonusStage_EventHandler+238↓j
                move.w  (a0,d0.w),d0
                sub.w   d0,8(a2)
                move.w  $C(a2),d0
                add.w   d0,d0
                movea.l #off_D32B2,a0
                move.w  (a0,d0.w),d0
                sub.w   d0,$A(a2)
                tst.w   8(a2)
                bge.s   loc_F6E08
                bra.w   loc_F6C74
; ---------------------------------------------------------------------------

loc_F6DD6:                              ; CODE XREF: BonusStage_EventHandler+1AC↑j
                move.w  $C(a2),d0
                add.w   d0,d0
                movea.l #off_D3164,a0

loc_F6DE2:                              ; CODE XREF: BonusStage_EventHandler+246↓j
                move.w  (a0,d0.w),d0
                add.w   d0,8(a2)
                move.w  $C(a2),d0
                add.w   d0,d0
                movea.l #off_D32B2,a0
                move.w  (a0,d0.w),d0
                sub.w   d0,$A(a2)
                cmpi.w  #$140,8(a2)
                bgt.w   loc_F6C74

loc_F6E08:                              ; CODE XREF: BonusStage_EventHandler+1DA↑j
                addq.w  #1,$C(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6E10:                              ; DATA XREF: BonusStage_EventHandler+40↑o
                move.w  #$800,d0
                eor.w   d0,$E(a2)

loc_F6E18:                              ; CODE XREF: BonusStage_EventHandler+24E↓j
                                        ; DATA XREF: BonusStage_EventHandler+3E↑o
                move.l  a5,d0
                moveq   #$40,d1 ; '@'
                add.l   d1,d0
                cmp.l   a2,d0
                bne.s   loc_F6E30
                move.w  $C(a2),d0
                add.w   d0,d0
                movea.l #off_D322C,a0
                bra.s   loc_F6DB0
; ---------------------------------------------------------------------------

loc_F6E30:                              ; CODE XREF: BonusStage_EventHandler+22A↑j
                move.w  $C(a2),d0
                add.w   d0,d0
                movea.l #off_D322C,a0
                bra.s   loc_F6DE2
; ---------------------------------------------------------------------------

loc_F6E3E:                              ; DATA XREF: BonusStage_EventHandler+42↑o
                ori.w   #$8000,$E(a2)
                bra.s   loc_F6E18
; ---------------------------------------------------------------------------

loc_F6E46:                              ; DATA XREF: BonusStage_EventHandler+44↑o
                ori.w   #$8000,$E(a2)
                bra.w   loc_F6DA0
; ---------------------------------------------------------------------------

loc_F6E50:                              ; DATA XREF: BonusStage_EventHandler+46↑o
                andi.w  #$9FFF,$E(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6E5A:                              ; DATA XREF: BonusStage_EventHandler+48↑o
                ori.w   #$6000,$E(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6E64:                              ; DATA XREF: BonusStage_EventHandler+4A↑o
                                        ; BonusStage_EventHandler+4C↑o ...
                movea.l $1C(a2),a0
                addq.w  #1,$12(a0)
                move.w  $12(a0),d0
                cmpi.w  #7,d0
                ble.w   loc_F7804
                movea.l $1C(a2),a0
                clr.w   $12(a0)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6E84:                              ; DATA XREF: BonusStage_EventHandler+54↑o
                ori.w   #$800,$E(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6E8E:                              ; DATA XREF: BonusStage_EventHandler+56↑o
                andi.w  #$F7FF,$E(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6E98:                              ; CODE XREF: BonusStage_EventHandler+2C8↓j
                                        ; DATA XREF: BonusStage_EventHandler+58↑o
                movea.l $1C(a2),a0
                move.w  #$FFFF,(a0)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6EA4:                              ; DATA XREF: BonusStage_EventHandler+5A↑o
                clr.w   8(a2)
                clr.w   $A(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6EB0:                              ; DATA XREF: BonusStage_EventHandler+5C↑o
                clr.w   (s_bonus_stage_hold_end).l
                move.w  #1,($FF547C).l
                bra.s   loc_F6E98
; ---------------------------------------------------------------------------

loc_F6EC0:                              ; DATA XREF: BonusStage_EventHandler+5E↑o
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                add.w   $2A(a5),d0
                add.l   (sp)+,d0
                addi.w  #$67,d0 ; 'g'
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                add.w   $28(a5),d0
                bra.w   loc_F6D68
; ---------------------------------------------------------------------------

loc_F6F08:                              ; DATA XREF: BonusStage_EventHandler+60↑o
                moveq   #0,d2
                movea.l #dword_132C+$10,a2
                movea.l #$FF4224,a3

loc_F6F16:                              ; CODE XREF: BonusStage_EventHandler+328↓j
                move.w  (a2)+,(a3)+
                addq.l  #1,d2
                moveq   #$10,d0
                cmp.l   d2,d0
                bgt.s   loc_F6F16
                pea     (3).w
                jsr     VDP_SetPaletteUploadRequestFlag
                addq.l  #4,sp
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$2,a0
                move.l  #$920000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                moveq   #$40,d3 ; '@'
                add.l   d3,d1
                movea.l d1,a4
                movea.l #s_bonus_stage_things+8*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$12,a0
                move.w  #1,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$4E(a5)
                move.l  #off_CF2A2,$54(a5)
                clr.l   (a4)
                clr.l   $44(a5)
                clr.w   $50(a5)
                clr.w   $52(a5)
                move.l  #off_D2E80,$58(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$5C(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$2,a0
                move.l  #$960000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                moveq   #$60,d3 ; '`'
                add.l   d3,d1
                movea.l #s_bonus_stage_things+9*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$12,a0
                move.w  #2,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$6E(a5)
                move.l  #off_CF28C,$74(a5)
                clr.l   $60(a5)
                clr.l   $64(a5)
                clr.w   $70(a5)
                clr.w   $72(a5)
                move.l  #off_D2E76,$78(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$7C(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$2,a0
                move.l  #$8A0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                addi.l  #$80,d1
                movea.l #s_bonus_stage_things+10*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$12,a0
                move.w  #3,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$8E(a5)
                move.l  #off_CF234,$94(a5)
                clr.l   $80(a5)
                clr.l   $84(a5)
                clr.w   $90(a5)
                clr.w   $92(a5)
                move.l  #off_D2E4E,$98(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$9C(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$2,a0
                move.l  #$960000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                addi.l  #$A0,d1
                movea.l #s_bonus_stage_things+11*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$12,a0
                move.w  #4,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$AE(a5)
                move.l  #off_CF24A,$B4(a5)
                clr.l   $A0(a5)
                clr.l   $A4(a5)
                clr.w   $B0(a5)
                clr.w   $B2(a5)
                move.l  #off_D2E58,$B8(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$BC(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$2,a0
                move.l  #$800000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                addi.l  #$C0,d1
                movea.l #s_bonus_stage_things+12*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$12,a0
                move.w  #5,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$CE(a5)
                move.l  #off_CF260,$D4(a5)
                clr.l   $C0(a5)
                clr.l   $C4(a5)
                clr.w   $D0(a5)
                clr.w   $D2(a5)
                move.l  #off_D2E62,$D8(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$DC(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$2,a0
                move.l  #$AA0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                addi.l  #$E0,d1
                movea.l #s_bonus_stage_things+13*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$12,a0
                move.w  #6,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$EE(a5)
                move.l  #off_CF27E,$F4(a5)
                clr.l   $E0(a5)
                clr.l   $E4(a5)
                clr.w   $F0(a5)
                clr.w   $F2(a5)
                move.l  #off_D2E6C,$F8(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$FC(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$2,a0
                move.l  #$760000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                addi.l  #$100,d1
                movea.l #s_bonus_stage_things+14*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$12,a0
                move.w  #7,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$10E(a5)
                move.l  #off_CF21E,$114(a5)
                clr.l   $100(a5)
                clr.l   $104(a5)
                clr.w   $110(a5)
                clr.w   $112(a5)
                move.l  #off_D2E44,$118(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$11C(a5)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F76FE:                              ; DATA XREF: BonusStage_EventHandler+62↑o
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                add.w   $A(a5),d0
                add.l   (sp)+,d0
                addi.w  #$67,d0 ; 'g'
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                add.w   8(a5),d0
                bra.w   loc_F6D68
; ---------------------------------------------------------------------------

loc_F7746:                              ; DATA XREF: BonusStage_EventHandler+64↑o
                andi.w  #$F7FF,$E(a2)
                move.w  #$FFFF,(s_bonus_stage_things).l
                clr.w   ($FFF20C).l
                clr.w   ($FF036C).l
                move.w  #1,(s_bonus_stage_hold_end).l
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F776C:                              ; DATA XREF: BonusStage_EventHandler+6C↑o
                cmpi.w  #7,(s_bonus_stage_targets_down).l
                bne.w   loc_F7804
                pea     ($41).w
                jsr     GEMS_StartSound
                pea     ($18).w
                bsr.w   StartMessage
                addi.l  #$7D0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     GEMS_StartSound
                pea     (off_D217E).l
                move.l  a5,d0
                addi.l  #$A0,d0
                move.l  d0,-(sp)
                jsr     BonusStage_BeginAnimation(pc)
                nop
                pea     (off_D217E).l
                move.l  a5,d0
                addi.l  #$E0,d0
                move.l  d0,-(sp)
                jsr     BonusStage_BeginAnimation(pc)
                nop
                lea     $1C(sp),sp
                pea     (off_D217E).l
                move.l  a5,d0
                addi.l  #$120,d0
                move.l  d0,-(sp)
                jsr     BonusStage_BeginAnimation(pc)
                nop
                bra.w   loc_F6D74
; ---------------------------------------------------------------------------

loc_F77E8:                              ; DATA XREF: BonusStage_EventHandler+6E↑o
                clr.w   (s_bonus_stage_targets_down).l
                bra.s   loc_F7804
; ---------------------------------------------------------------------------

loc_F77F0:                              ; DATA XREF: BonusStage_EventHandler+70↑o
                cmpi.w  #7,(s_bonus_stage_targets_down).l
                bne.s   loc_F7804
                pea     ($12).w

loc_F77FE:                              ; CODE XREF: BonusStage_EventHandler+112↑j
                                        ; BonusStage_EventHandler+192↑j
                jsr     GEMS_StartSound

loc_F7804:                              ; CODE XREF: BonusStage_EventHandler+1E↑j
                                        ; BonusStage_EventHandler+7A↑j ...
                movem.l var_18(a6),d2-d3/a2-a5
                unlk    a6
                rts
; End of function BonusStage_EventHandler


; =============== S U B R O U T I N E =======================================

; Runs the BonusStage_AnimateCreature body on every DL in a creature's display
; list (Creature.dl). Working C name: AnimateCreatureParts (a guess; Treasure
; Tails has no such function).
BonusStage_AnimateCreatureParts:                              ; CODE XREF: RunUpdate_BonusStage+3324↓p
                                        ; RunUpdate_BonusStage+3364↓p ...

arg_0           =  4

                movem.l a2-a3,-(sp)
                movea.l 8+arg_0(sp),a2
                movea.l $18(a2),a2
                bra.s   loc_F7850
; ---------------------------------------------------------------------------

loc_F781C:                              ; CODE XREF: BonusStage_AnimateCreatureParts+44↓j
                move.w  $10(a2),d0
                subq.w  #1,$10(a2)
                tst.w   d0
                bne.s   loc_F784E
                movea.l $18(a2),a3
                move.b  4(a3),d0
                ext.w   d0
                move.w  d0,$10(a2)
                move.l  (a3),$14(a2)
                move.l  6(a3),$18(a2)
                move.l  a2,-(sp)
                move.b  5(a3),d0
                move.l  d0,-(sp)
                bsr.w   BonusStage_EventHandler
                addq.l  #8,sp

loc_F784E:                              ; CODE XREF: BonusStage_AnimateCreatureParts+18↑j
                movea.l (a2),a2

loc_F7850:                              ; CODE XREF: BonusStage_AnimateCreatureParts+C↑j
                move.l  a2,d0
                bne.s   loc_F781C
                movem.l (sp)+,a2-a3
                rts
; End of function BonusStage_AnimateCreatureParts


; =============== S U B R O U T I N E =======================================

; Original name: AnimateCreature (Treasure Tails ANIM.W). When anim_time runs
; out, step to the next AnimState and call DoAnimFlags (BonusStage_EventHandler).
BonusStage_AnimateCreature:                              ; CODE XREF: BonusStage_DrawParts+44↓p

arg_0           =  4

                movem.l a2-a3,-(sp)
                movea.l 8+arg_0(sp),a3
                move.w  $10(a3),d0
                subq.w  #1,$10(a3)
                tst.w   d0
                bne.s   loc_F7894
                movea.l $18(a3),a2
                move.b  4(a2),d0
                ext.w   d0
                move.w  d0,$10(a3)
                move.l  (a2),$14(a3)
                move.l  6(a2),$18(a3)
                move.l  a3,-(sp)
                move.b  5(a2),d0
                move.l  d0,-(sp)
                bsr.w   BonusStage_EventHandler
                addq.l  #8,sp

loc_F7894:                              ; CODE XREF: BonusStage_AnimateCreature+12↑j
                movem.l (sp)+,a2-a3
                rts
; End of function BonusStage_AnimateCreature


; =============== S U B R O U T I N E =======================================

; Original name: BeginAnimation (as called from Segapede COLLIDE.C). Sets up
; a DL's animation and calls DoAnimFlags (BonusStage_EventHandler).
BonusStage_BeginAnimation:                              ; CODE XREF: BonusStage_EventHandler+106↑p
                                        ; BonusStage_EventHandler+BB8↑p ...

arg_0           =  4
arg_4           =  8

                movea.l arg_4(sp),a1
                movea.l arg_0(sp),a0
                move.b  4(a1),d0
                ext.w   d0
                move.w  d0,$10(a0)
                move.l  (a1),$14(a0)
                move.l  6(a1),$18(a0)
                move.l  a0,-(sp)
                move.b  5(a1),d0
                move.l  d0,-(sp)
                bsr.w   BonusStage_EventHandler
                addq.l  #8,sp
                rts
; End of function BonusStage_BeginAnimation


; =============== S U B R O U T I N E =======================================

; Sorts drawOrder (long thing indices at $FF1054, count at $FF5894) by
; things[].Ypos.l with a two-way bubble sort. Working C name: SortCreatures
; (a guess).
BonusStage_SortCreatures:                              ; CODE XREF: BonusStage_DrawCreatures+4↓p
                movem.l d2-d5/a2-a4,-(sp)
                movea.l #s_bonus_stage_things,a4
                movea.l #$FF1054,a1
                move.l  ($FF5894).l,d5
                subq.l  #1,d5
                move.l  ($FF5894).l,d4
                subq.l  #2,d4

loc_F78E6:                              ; CODE XREF: BonusStage_SortCreatures+BA↓j
                moveq   #0,d2
                moveq   #0,d3
                movea.l a1,a3
                addq.l  #4,a3
                movea.l a1,a2
                bra.s   loc_F7924
; ---------------------------------------------------------------------------

loc_F78F2:                              ; CODE XREF: BonusStage_SortCreatures+60↓j
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                move.l  6(a4,a0.l),-(sp)
                move.l  (a3),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                move.l  (sp)+,d0
                cmp.l   6(a4,a0.l),d0
                ble.s   loc_F791E
                move.l  (a3),d2
                move.l  (a2),(a3)
                move.l  d2,(a2)
                moveq   #1,d2

loc_F791E:                              ; CODE XREF: BonusStage_SortCreatures+4E↑j
                addq.l  #4,a2
                addq.l  #4,a3
                addq.l  #1,d3

loc_F7924:                              ; CODE XREF: BonusStage_SortCreatures+2A↑j
                cmp.l   d5,d3
                blt.s   loc_F78F2
                tst.l   d2
                beq.s   loc_F7984
                moveq   #0,d2
                move.l  d4,d3
                move.l  d4,d0
                lsl.l   #2,d0
                lea     (a1,d0.l),a0
                addq.l  #4,a0
                movea.l a0,a3
                move.l  d4,d0
                lsl.l   #2,d0
                lea     (a1,d0.l),a0
                movea.l a0,a2
                bra.s   loc_F797A
; ---------------------------------------------------------------------------

loc_F7948:                              ; CODE XREF: BonusStage_SortCreatures+B6↓j
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                move.l  6(a4,a0.l),-(sp)
                move.l  (a3),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                move.l  (sp)+,d0
                cmp.l   6(a4,a0.l),d0
                ble.s   loc_F7974
                move.l  (a3),d2
                move.l  (a2),(a3)
                move.l  d2,(a2)
                moveq   #1,d2

loc_F7974:                              ; CODE XREF: BonusStage_SortCreatures+A4↑j
                subq.l  #4,a2
                subq.l  #4,a3
                subq.l  #1,d3

loc_F797A:                              ; CODE XREF: BonusStage_SortCreatures+80↑j
                tst.l   d3
                bge.s   loc_F7948
                tst.l   d2
                bne.w   loc_F78E6

loc_F7984:                              ; CODE XREF: BonusStage_SortCreatures+64↑j
                movem.l (sp)+,d2-d5/a2-a4
                rts
; End of function BonusStage_SortCreatures


; =============== S U B R O U T I N E =======================================

; Original name: DrawCreatures (Treasure Tails ANIM.W, Segapede DRAW.C). Builds
; sprites for every thing in drawOrder, walking each thing's DL list; handles
; HFlip like Segapede.
BonusStage_DrawCreatures:                              ; CODE XREF: RunUpdate_BonusStage+344A↓p
                                        ; RunUpdate_BonusStage+3A5C↓p
                movem.l d2-d7/a2-a5,-(sp)
                bsr.w   BonusStage_SortCreatures
                move.w  (s_bonus_stage_sprite_count+2).l,d0
                lsl.w   #3,d0
                movea.l #$FFA674,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                clr.w   d7
                bra.w   loc_F7AD2
; ---------------------------------------------------------------------------

loc_F79AC:                              ; CODE XREF: BonusStage_DrawCreatures+152↓j
                move.w  d7,d0
                lsl.w   #2,d0
                movea.l #$FF1056,a0
                move.w  (a0,d0.w),d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things,a0
                tst.w   (a0,d0.w)
                blt.w   loc_F7AD0
                move.w  d7,d0
                lsl.w   #2,d0
                movea.l #$FF1056,a0
                move.w  (a0,d0.w),d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+$18,a0
                movea.l (a0,d0.w),a3

loc_F79F0:                              ; CODE XREF: BonusStage_DrawCreatures+142↓j
                movea.l $14(a3),a4
                move.w  4(a4),d2
                move.w  2(a4),d5
                move.w  $A(a3),d4
                sub.w   d2,d4
                addi.w  #$80,d4
                cmpi.w  #$20,d4 ; ' '
                ble.w   loc_F7AC8
                cmpi.w  #$17C,d4
                bge.w   loc_F7AC8
                moveq   #3,d2
                move.w  8(a3),d6
                addi.w  #$80,d6
                clr.w   d3
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                addq.l  #6,a0
                movea.l a0,a5
                bra.w   loc_F7AC2
; ---------------------------------------------------------------------------

loc_F7A34:                              ; CODE XREF: BonusStage_DrawCreatures+13A↓j
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  (a4,a0.l),d0
                add.w   d4,d0
                move.w  d0,(a2)
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  4(a4,a0.l),d0
                add.w   $E(a3),d0
                move.w  d0,4(a2)
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  2(a4,a0.l),d0
                move.b  d0,2(a2)
                move.b  (s_bonus_stage_sprite_count+3).l,d0
                addq.b  #1,d0
                move.b  d0,3(a2)
                move.w  $E(a3),d0
                andi.w  #$800,d0
                beq.s   loc_F7A9E
                move.w  d6,d0
                sub.w   (a5),d0
                add.w   d5,d0
                moveq   #0,d1
                move.b  2(a2),d1
                add.w   d1,d1
                andi.w  #$18,d1
                sub.w   d1,d0
                add.w   ($FF3CB2).l,d0
                addi.w  #-8,d0
                bra.s   loc_F7AAA
; ---------------------------------------------------------------------------

loc_F7A9E:                              ; CODE XREF: BonusStage_DrawCreatures+F2↑j
                move.w  d6,d0
                add.w   (a5),d0
                sub.w   d5,d0
                add.w   ($FF3CB2).l,d0

loc_F7AAA:                              ; CODE XREF: BonusStage_DrawCreatures+112↑j
                move.w  d0,6(a2)
                andi.w  #$1FF,d0
                beq.s   loc_F7AC0
                addq.l  #1,(s_bonus_stage_sprite_count).l
                addq.l  #8,a2
                addq.l  #8,a5
                addq.w  #4,d2

loc_F7AC0:                              ; CODE XREF: BonusStage_DrawCreatures+128↑j
                addq.w  #1,d3

loc_F7AC2:                              ; CODE XREF: BonusStage_DrawCreatures+A6↑j
                cmp.w   (a4),d3
                blt.w   loc_F7A34

loc_F7AC8:                              ; CODE XREF: BonusStage_DrawCreatures+80↑j
                                        ; BonusStage_DrawCreatures+88↑j
                movea.l (a3),a3
                move.l  a3,d0
                bne.w   loc_F79F0

loc_F7AD0:                              ; CODE XREF: BonusStage_DrawCreatures+42↑j
                addq.w  #1,d7

loc_F7AD2:                              ; CODE XREF: BonusStage_DrawCreatures+1E↑j
                move.w  d7,d0
                ext.l   d0
                cmp.l   ($FF5894).l,d0
                blt.w   loc_F79AC
                move.w  (s_bonus_stage_sprite_count+2).l,d0
                lsl.w   #3,d0
                movea.l #$FFA66C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                clr.b   3(a2)
                movem.l (sp)+,d2-d7/a2-a5
                rts
; End of function BonusStage_DrawCreatures


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame
; DrawCreatures variant for the five DLs at $FFF218: animates each active one
; with BonusStage_AnimateCreature, then builds its sprites (no HFlip). Working
; C name: DrawBonusParts (a guess).
BonusStage_DrawParts:                              ; CODE XREF: RunUpdate_BonusStage:loc_FD9CE↓p

var_2C          = -$2C
var_4           = -4

                link    a6,#-4
                movem.l d2-d7/a2-a5,-(sp)
                bsr.w   BonusStage_AnimateObjectSub_question
                move.w  (s_bonus_stage_sprite_count+2).l,d0
                lsl.w   #3,d0
                movea.l #$FFA674,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                clr.w   d5
                move.w  d5,d0
                lsl.w   #5,d0
                movea.l #$FFF218,a0
                lea     (a0,d0.w),a0
                move.l  a0,var_4(a6)

loc_F7B32:                              ; CODE XREF: BonusStage_DrawParts+FC↓j
                movea.l var_4(a6),a0
                tst.w   8(a0)
                beq.w   loc_F7BEE
                move.l  var_4(a6),-(sp)
                bsr.w   BonusStage_AnimateCreature
                addq.l  #4,sp
                movea.l var_4(a6),a4
                movea.l $14(a4),a3
                move.w  4(a3),d2
                move.w  2(a3),d6
                move.w  $A(a4),d4
                sub.w   d2,d4
                cmpi.w  #$20,d4 ; ' '
                ble.w   loc_F7BEE
                cmpi.w  #$17C,d4
                bge.w   loc_F7BEE
                moveq   #3,d2
                move.w  8(a4),d7
                clr.w   d3
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                addq.l  #6,a0
                movea.l a0,a5
                bra.s   loc_F7BEA
; ---------------------------------------------------------------------------

loc_F7B86:                              ; CODE XREF: BonusStage_DrawParts+EE↓j
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  (a3,a0.l),d0
                add.w   d4,d0
                move.w  d0,(a2)
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  4(a3,a0.l),d0
                add.w   $E(a4),d0
                move.w  d0,4(a2)
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  2(a3,a0.l),d0
                move.b  d0,2(a2)
                move.b  (s_bonus_stage_sprite_count+3).l,d0
                addq.b  #1,d0
                move.b  d0,3(a2)
                move.w  d7,d0
                add.w   (a5),d0
                sub.w   d6,d0
                add.w   ($FF3CB2).l,d0
                move.w  d0,6(a2)
                andi.w  #$1FF,d0
                beq.s   loc_F7BE8
                addq.l  #1,(s_bonus_stage_sprite_count).l
                addq.l  #8,a2
                addq.l  #8,a5
                addq.w  #4,d2

loc_F7BE8:                              ; CODE XREF: BonusStage_DrawParts+DC↑j
                addq.w  #1,d3

loc_F7BEA:                              ; CODE XREF: BonusStage_DrawParts+86↑j
                cmp.w   (a3),d3
                blt.s   loc_F7B86

loc_F7BEE:                              ; CODE XREF: BonusStage_DrawParts+3C↑j
                                        ; BonusStage_DrawParts+64↑j ...
                moveq   #$20,d0 ; ' '
                add.l   d0,var_4(a6)
                addq.w  #1,d5
                cmpi.w  #5,d5
                blt.w   loc_F7B32
                movem.l var_2C(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function BonusStage_DrawParts


; =============== S U B R O U T I N E =======================================


BonusStage_BallPhysics:                              ; CODE XREF: RunUpdate_BonusStage+2698↓p

arg_0           =  4

                movem.l d2/a2-a3,-(sp)
                movea.l $C+arg_0(sp),a2
                movea.l #GEMS_StartSound,a3
                subi.l  #$C00,$E(a2)
                move.l  $E(a2),d0
                asr.l   #8,d0
                ext.l   d0
                move.l  $E(a2),d1
                asr.l   #8,d1
                ext.l   d1
                jsr     Math_Multiply_u32
                move.l  d0,d2
                tst.l   $E(a2)
                bge.s   loc_F7C3E
                neg.l   d2

loc_F7C3E:                              ; CODE XREF: BonusStage_BallPhysics+32↑j
                move.l  d2,d0
                moveq   #$C,d1
                asr.l   d1,d0
                move.l  d0,d2
                sub.l   d2,$E(a2)
                move.l  $A(a2),d0
                asr.l   #8,d0
                ext.l   d0
                move.l  $A(a2),d1
                asr.l   #8,d1
                ext.l   d1
                jsr     Math_Multiply_u32
                addi.l  #$20,d0 ; ' '
                move.l  d0,d2
                tst.l   $A(a2)
                bge.s   loc_F7C70
                neg.l   d2

loc_F7C70:                              ; CODE XREF: BonusStage_BallPhysics+64↑j
                move.l  d2,d0
                moveq   #$C,d1
                asr.l   d1,d0
                move.l  d0,d2
                sub.l   d2,$A(a2)
                cmpi.l  #$80000,$A(a2)
                ble.s   loc_F7C8E
                move.l  #$80000,$A(a2)

loc_F7C8E:                              ; CODE XREF: BonusStage_BallPhysics+7C↑j
                cmpi.l  #$80000,$E(a2)
                ble.s   loc_F7CA0
                move.l  #$80000,$E(a2)

loc_F7CA0:                              ; CODE XREF: BonusStage_BallPhysics+8E↑j
                cmpi.l  #$FFF80000,$A(a2)
                bge.s   loc_F7CB2
                move.l  #$FFF80000,$A(a2)

loc_F7CB2:                              ; CODE XREF: BonusStage_BallPhysics+A0↑j
                cmpi.l  #$FFF80000,$E(a2)
                bge.s   loc_F7CC4
                move.l  #$FFF80000,$E(a2)

loc_F7CC4:                              ; CODE XREF: BonusStage_BallPhysics+B2↑j
                move.l  $A(a2),d0
                add.l   d0,2(a2)
                move.l  $E(a2),d0
                add.l   d0,6(a2)
                cmpi.w  #$185,6(a2)
                ble.s   loc_F7D0C
                tst.l   $E(a2)
                ble.s   loc_F7D0C
                move.l  $E(a2),d0
                move.l  d0,d1
                add.l   d0,d0
                add.l   d1,d0
                neg.l   d0
                tst.l   d0
                bge.s   loc_F7CF4
                addq.l  #3,d0

loc_F7CF4:                              ; CODE XREF: BonusStage_BallPhysics+E8↑j
                asr.l   #2,d0
                move.l  d0,$E(a2)
                move.w  #$185,6(a2)
                clr.w   $12(a2)
                pea     ($79).w
                jsr     (a3)
                addq.l  #4,sp

loc_F7D0C:                              ; CODE XREF: BonusStage_BallPhysics+D2↑j
                                        ; BonusStage_BallPhysics+D8↑j
                cmpi.w  #$119,2(a2)
                ble.s   loc_F7D4A
                tst.l   $A(a2)
                ble.s   loc_F7D4A
                tst.l   $A(a2)
                ble.s   loc_F7D4A
                move.l  $A(a2),d0
                move.l  d0,d1
                add.l   d0,d0
                add.l   d1,d0
                neg.l   d0
                tst.l   d0
                bge.s   loc_F7D32
                addq.l  #3,d0

loc_F7D32:                              ; CODE XREF: BonusStage_BallPhysics+126↑j
                asr.l   #2,d0
                move.l  d0,$A(a2)
                move.w  #$119,2(a2)
                clr.w   $12(a2)
                pea     ($79).w
                jsr     (a3)
                addq.l  #4,sp

loc_F7D4A:                              ; CODE XREF: BonusStage_BallPhysics+10A↑j
                                        ; BonusStage_BallPhysics+110↑j ...
                cmpi.w  #$B,2(a2)
                bge.s   loc_F7D88
                tst.l   $A(a2)
                bge.s   loc_F7D88
                tst.l   $A(a2)
                bge.s   loc_F7D88
                move.l  $A(a2),d0
                move.l  d0,d1
                add.l   d0,d0
                add.l   d1,d0
                neg.l   d0
                tst.l   d0
                bge.s   loc_F7D70
                addq.l  #3,d0

loc_F7D70:                              ; CODE XREF: BonusStage_BallPhysics+164↑j
                asr.l   #2,d0
                move.l  d0,$A(a2)
                move.w  #$B,2(a2)
                clr.w   $12(a2)
                pea     ($79).w
                jsr     (a3)
                addq.l  #4,sp

loc_F7D88:                              ; CODE XREF: BonusStage_BallPhysics+148↑j
                                        ; BonusStage_BallPhysics+14E↑j ...
                movem.l (sp)+,d2/a2-a3
                rts
; End of function BonusStage_BallPhysics


