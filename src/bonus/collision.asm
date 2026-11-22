; ---------------------------------------------------------------------------
; Bonus stage collision code (COLLIDE.C in the Segapede source): CheckRobotnikCollision to DoCreatureCollisions
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


CheckRobotnikCollision:                              ; CODE XREF: CheckOtherCollisions+28↓p

arg_0           =  4

                movem.l d2-d7/a2-a5,-(sp)
                movea.l $28+arg_0(sp),a3
                movea.l #GEMS_StartSound,a5
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                tst.w   (a2)
                blt.w   loc_F8572
                move.l  2(a2),d3
                sub.l   2(a3),d3
                tst.l   d3
                bge.s   loc_F7ECE
                move.l  d3,d4
                neg.l   d4
                bra.s   loc_F7ED0
; ---------------------------------------------------------------------------

loc_F7ECE:                              ; CODE XREF: CheckRobotnikCollision+38↑j
                move.l  d3,d4

loc_F7ED0:                              ; CODE XREF: CheckRobotnikCollision+3E↑j
                move.l  6(a2),d5
                sub.l   6(a3),d5
                tst.l   d5
                bge.s   loc_F7EE2
                move.l  d5,d2
                neg.l   d2
                bra.s   loc_F7EE4
; ---------------------------------------------------------------------------

loc_F7EE2:                              ; CODE XREF: CheckRobotnikCollision+4C↑j
                move.l  d5,d2

loc_F7EE4:                              ; CODE XREF: CheckRobotnikCollision+52↑j
                cmp.l   d2,d4
                ble.s   loc_F7EF6
                move.l  d2,d6
                asr.l   #4,d6
                move.l  d2,d0
                asr.l   #2,d0
                add.l   d0,d6
                add.l   d4,d6
                bra.s   loc_F7F02
; ---------------------------------------------------------------------------

loc_F7EF6:                              ; CODE XREF: CheckRobotnikCollision+58↑j
                move.l  d4,d6
                asr.l   #4,d6
                move.l  d4,d0
                asr.l   #2,d0
                add.l   d0,d6
                add.l   d2,d6

loc_F7F02:                              ; CODE XREF: CheckRobotnikCollision+66↑j
                moveq   #$10,d0
                asr.l   d0,d6
                moveq   #$4C,d0 ; 'L'
                cmp.l   d6,d0
                blt.w   loc_F8572
                move.l  $A(a3),d4
                sub.l   $A(a2),d4
                move.l  $E(a3),d2
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  d4,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d2
                tst.l   d2
                ble.w   loc_F8572
                tst.l   d6
                bne.s   loc_F7F48
                moveq   #1,d6

loc_F7F48:                              ; CODE XREF: CheckRobotnikCollision+B6↑j
                move.l  d6,d0
                move.l  d6,d1
                jsr     Math_Multiply_u32
                move.l  d0,d7
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d4
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d7,d1
                jsr     Math_Divide
                move.l  d0,d2
                move.l  d4,d0
                add.l   d0,d0
                move.l  d4,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$A(a3)
                move.l  d2,d0
                add.l   d0,d0
                move.l  d2,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$E(a3)
                clr.w   $12(a3)
                tst.w   (s_bonus_stage_power_off).l
                bne.w   loc_F8572
                tst.w   (s_bonus_stage_robotnik_hit).l
                bne.w   loc_F8572
                move.w  #4,(s_bonus_stage_robotnik_hit_timer).l
                move.l  d5,-(sp)
                move.l  d3,-(sp)
                bsr.w   atan2
                addq.l  #8,sp
                ext.l   d0
                move.l  d0,d2
                moveq   #$14,d0
                cmp.l   d2,d0
                bgt.s   loc_F7FDE
                cmpi.l  #$A0,d2
                ble.s   loc_F8032

loc_F7FDE:                              ; CODE XREF: CheckRobotnikCollision+146↑j
                move.l  d3,d0
                moveq   #$A,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$A(a3)
                move.l  d5,d0
                moveq   #$A,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$E(a3)
                addi.l  #$3E8,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                pea     (off_38).w
                jsr     (a5)
                addq.l  #8,sp
                bra.w   loc_F8564
; ---------------------------------------------------------------------------

loc_F8032:                              ; CODE XREF: CheckRobotnikCollision+14E↑j
                cmpi.l  #$3C0000,d5
                bge.w   loc_F82D6
                tst.l   d3
                bge.w   loc_F8190
                cmpi.w  #2,(s_bonus_stage_robo_parts+3*$20+$12).l
                bgt.w   loc_F8136
                move.w  #$F,(s_bonus_stage_robotnik_hit_timer).l
                move.w  #1,(s_bonus_stage_robotnik_hit).l
                cmpi.w  #2,(s_bonus_stage_robo_parts+3*$20+$12).l
                bge.s   loc_F80AE
                ori.w   #$800,(s_bonus_stage_robo_parts+3*$20+$E).l
                pea     (rom_bonus_stage_anim_outer_tooth_spin).l
                pea     (s_bonus_stage_robo_parts+3*$20).l
                bsr.w   BonusStage_BeginAnimation
                addi.l  #$7D0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                pea     (1).w
                bsr.w   StartMessage
                pea     ($2A).w
                jsr     (a5)
                lea     $14(sp),sp
                move.w  #$F,(s_bonus_stage_robotnik_hit_timer).l
                bra.w   loc_F8186
; ---------------------------------------------------------------------------

loc_F80AE:                              ; CODE XREF: CheckRobotnikCollision+1D8↑j
                pea     (rom_bonus_stage_anim_outer_tooth_break).l
                pea     (s_bonus_stage_robo_parts+3*$20).l
                bsr.w   BonusStage_BeginAnimation
                move.w  (s_bonus_stage_robo_parts+3*$20+$A).l,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                move.w  (s_bonus_stage_robo_parts+3*$20+$8).l,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   StartExplosion
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                lsl.w   #2,d0
                movea.l #toothScores,a0
                move.l  (a0,d0.w),d0
                add.l   d0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                add.w   d0,d0

loc_F8100:                              ; DATA XREF: ROM:off_992F0↑o
                movea.l #toothMessages,a0
                move.w  (a0,d0.w),d1
                move.l  d1,-(sp)
                bsr.w   StartMessage
                addq.w  #1,(s_bonus_stage_teeth_destroyed).l
                pea     ($2B).w
                jsr     (a5)
                pea     ($6A).w
                jsr     (a5)
                pea     (off_2C).w
                jsr     (a5)
                lea     $24(sp),sp
                move.w  #$19,(s_bonus_stage_robotnik_hit_timer).l
                bra.s   loc_F8186
; ---------------------------------------------------------------------------

loc_F8136:                              ; CODE XREF: CheckRobotnikCollision+1BC↑j
                move.w  #1,$12(a3)
                move.l  #$FE000000,2(a3)
                move.w  #$2D,$16(a3) ; '-'
                move.w  #6,$12(a2)
                move.w  #$2D,$16(a2) ; '-'
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                lsl.w   #2,d0
                movea.l #ballInHeadScores,a0
                move.l  (a0,d0.w),d0
                add.l   d0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                pea     (5).w
                bsr.w   StartMessage
                pea     ($2D).w
                jsr     (a5)
                lea     $C(sp),sp

loc_F8186:                              ; CODE XREF: CheckRobotnikCollision+21C↑j
                                        ; CheckRobotnikCollision+2A6↑j
                addq.w  #1,(s_bonus_stage_robo_parts+3*$20+$12).l
                bra.w   loc_F8564
; ---------------------------------------------------------------------------

loc_F8190:                              ; CODE XREF: CheckRobotnikCollision+1B0↑j
                cmpi.w  #2,(s_bonus_stage_robo_parts+2*$20+$12).l
                bgt.w   loc_F827C
                move.w  #1,(s_bonus_stage_robotnik_hit).l
                cmpi.w  #2,(s_bonus_stage_robo_parts+2*$20+$12).l
                bge.s   loc_F81F4
                andi.w  #$F7FF,(s_bonus_stage_robo_parts+2*$20+$E).l
                pea     (rom_bonus_stage_anim_outer_tooth_spin).l
                pea     (s_bonus_stage_robo_parts+2*$20).l
                bsr.w   BonusStage_BeginAnimation
                addi.l  #$7D0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                pea     (1).w
                bsr.w   StartMessage
                pea     ($2A).w
                jsr     (a5)
                lea     $14(sp),sp
                move.w  #$F,(s_bonus_stage_robotnik_hit_timer).l
                bra.w   loc_F82CC
; ---------------------------------------------------------------------------

loc_F81F4:                              ; CODE XREF: CheckRobotnikCollision+31E↑j
                pea     (rom_bonus_stage_anim_outer_tooth_break).l
                pea     (s_bonus_stage_robo_parts+2*$20).l
                bsr.w   BonusStage_BeginAnimation
                move.w  (s_bonus_stage_robo_parts+2*$20+$A).l,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                move.w  (s_bonus_stage_robo_parts+2*$20+$8).l,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   StartExplosion
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                lsl.w   #2,d0
                movea.l #toothScores,a0
                move.l  (a0,d0.w),d0
                add.l   d0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                add.w   d0,d0
                movea.l #toothMessages,a0
                move.w  (a0,d0.w),d1
                move.l  d1,-(sp)
                bsr.w   StartMessage
                addq.w  #1,(s_bonus_stage_teeth_destroyed).l
                pea     ($2B).w
                jsr     (a5)
                pea     ($6A).w
                jsr     (a5)
                pea     (off_2C).w
                jsr     (a5)
                lea     $24(sp),sp
                move.w  #$19,(s_bonus_stage_robotnik_hit_timer).l
                bra.s   loc_F82CC
; ---------------------------------------------------------------------------

loc_F827C:                              ; CODE XREF: CheckRobotnikCollision+30A↑j
                move.w  #4,$12(a3)
                move.l  #$FE000000,2(a3)
                move.w  #$2D,$16(a3) ; '-'
                move.w  #4,$12(a2)
                move.w  #$2D,$16(a2) ; '-'
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                lsl.w   #2,d0
                movea.l #ballInHeadScores,a0
                move.l  (a0,d0.w),d0
                add.l   d0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                pea     (5).w
                bsr.w   StartMessage
                pea     ($2D).w
                jsr     (a5)
                lea     $C(sp),sp

loc_F82CC:                              ; CODE XREF: CheckRobotnikCollision+362↑j
                                        ; CheckRobotnikCollision+3EC↑j
                addq.w  #1,(s_bonus_stage_robo_parts+2*$20+$12).l
                bra.w   loc_F8564
; ---------------------------------------------------------------------------

loc_F82D6:                              ; CODE XREF: CheckRobotnikCollision+1AA↑j
                tst.l   d3
                bge.w   loc_F8422
                movea.l #s_bonus_stage_robo_parts+1*$20+$12,a0
                movea.l a0,a4
                cmpi.w  #2,(a0)
                bgt.w   loc_F83C8
                move.w  #1,(s_bonus_stage_robotnik_hit).l
                cmpi.w  #2,(a4)
                bge.s   loc_F8340
                ori.w   #$800,(s_bonus_stage_robo_parts+1*$20+$E).l
                pea     (rom_bonus_stage_anim_inner_tooth_spin).l
                pea     (s_bonus_stage_robo_parts+1*$20).l
                bsr.w   BonusStage_BeginAnimation
                addi.l  #$7D0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                pea     (1).w
                bsr.w   StartMessage
                pea     ($2A).w
                jsr     (a5)
                lea     $14(sp),sp
                move.w  #$F,(s_bonus_stage_robotnik_hit_timer).l
                bra.w   loc_F8418
; ---------------------------------------------------------------------------

loc_F8340:                              ; CODE XREF: CheckRobotnikCollision+46A↑j
                pea     (rom_bonus_stage_anim_inner_tooth_break).l
                pea     (s_bonus_stage_robo_parts+1*$20).l
                bsr.w   BonusStage_BeginAnimation
                move.w  (s_bonus_stage_robo_parts+1*$20+$A).l,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                move.w  (s_bonus_stage_robo_parts+1*$20+$8).l,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   StartExplosion
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                lsl.w   #2,d0
                movea.l #toothScores,a0
                move.l  (a0,d0.w),d0
                add.l   d0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                add.w   d0,d0
                movea.l #toothMessages,a0
                move.w  (a0,d0.w),d1
                move.l  d1,-(sp)
                bsr.w   StartMessage
                addq.w  #1,(s_bonus_stage_teeth_destroyed).l
                pea     ($2B).w
                jsr     (a5)
                pea     ($6A).w
                jsr     (a5)
                pea     (off_2C).w
                jsr     (a5)
                lea     $24(sp),sp
                move.w  #$19,(s_bonus_stage_robotnik_hit_timer).l
                bra.s   loc_F8418
; ---------------------------------------------------------------------------

loc_F83C8:                              ; CODE XREF: CheckRobotnikCollision+45A↑j
                move.w  #2,$12(a3)
                move.l  #$FE000000,2(a3)
                move.w  #$2D,$16(a3) ; '-'
                move.w  #6,$12(a2)
                move.w  #$2D,$16(a2) ; '-'
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                lsl.w   #2,d0
                movea.l #ballInHeadScores,a0
                move.l  (a0,d0.w),d0
                add.l   d0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                pea     (5).w
                bsr.w   StartMessage
                pea     ($2D).w
                jsr     (a5)
                lea     $C(sp),sp

loc_F8418:                              ; CODE XREF: CheckRobotnikCollision+4AE↑j
                                        ; CheckRobotnikCollision+538↑j
                addq.w  #1,(s_bonus_stage_robo_parts+1*$20+$12).l
                bra.w   loc_F8564
; ---------------------------------------------------------------------------

loc_F8422:                              ; CODE XREF: CheckRobotnikCollision+44A↑j
                movea.l #s_bonus_stage_robo_parts+$12,a0
                movea.l a0,a4
                cmpi.w  #2,(a0)
                bgt.w   loc_F850E
                move.w  #1,(s_bonus_stage_robotnik_hit).l
                cmpi.w  #2,(a4)
                bge.s   loc_F8486
                andi.w  #$F7FF,(s_bonus_stage_robo_parts+$E).l
                pea     (rom_bonus_stage_anim_inner_tooth_spin).l
                pea     (s_bonus_stage_robo_parts).l
                bsr.w   BonusStage_BeginAnimation
                addi.l  #$7D0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                pea     (1).w
                bsr.w   StartMessage
                pea     ($2A).w
                jsr     (a5)
                lea     $14(sp),sp
                move.w  #$F,(s_bonus_stage_robotnik_hit_timer).l
                bra.w   loc_F855E
; ---------------------------------------------------------------------------

loc_F8486:                              ; CODE XREF: CheckRobotnikCollision+5B0↑j
                pea     (rom_bonus_stage_anim_inner_tooth_break).l
                pea     (s_bonus_stage_robo_parts).l
                bsr.w   BonusStage_BeginAnimation
                move.w  (s_bonus_stage_robo_parts+$A).l,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                move.w  (s_bonus_stage_robo_parts+$8).l,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   StartExplosion
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                lsl.w   #2,d0
                movea.l #toothScores,a0
                move.l  (a0,d0.w),d0
                add.l   d0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                add.w   d0,d0
                movea.l #toothMessages,a0
                move.w  (a0,d0.w),d1
                move.l  d1,-(sp)
                bsr.w   StartMessage
                addq.w  #1,(s_bonus_stage_teeth_destroyed).l
                pea     ($2B).w
                jsr     (a5)
                pea     ($6A).w
                jsr     (a5)
                pea     (off_2C).w
                jsr     (a5)
                lea     $24(sp),sp
                move.w  #$19,(s_bonus_stage_robotnik_hit_timer).l
                bra.s   loc_F855E
; ---------------------------------------------------------------------------

loc_F850E:                              ; CODE XREF: CheckRobotnikCollision+5A0↑j
                move.w  #3,$12(a3)
                move.l  #$FE000000,2(a3)
                move.w  #$2D,$16(a3) ; '-'
                move.w  #4,$12(a2)
                move.w  #$2D,$16(a2) ; '-'
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                lsl.w   #2,d0
                movea.l #ballInHeadScores,a0
                move.l  (a0,d0.w),d0
                add.l   d0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                pea     (5).w
                bsr.w   StartMessage
                pea     ($2D).w
                jsr     (a5)
                lea     $C(sp),sp

loc_F855E:                              ; CODE XREF: CheckRobotnikCollision+5F4↑j
                                        ; CheckRobotnikCollision+67E↑j
                addq.w  #1,(s_bonus_stage_robo_parts+$12).l

loc_F8564:                              ; CODE XREF: CheckRobotnikCollision+1A0↑j
                                        ; CheckRobotnikCollision+2FE↑j ...
                cmpi.w  #4,(s_bonus_stage_teeth_destroyed).l
                blt.s   loc_F8572
                move.w  #$FFFF,(a3)

loc_F8572:                              ; CODE XREF: CheckRobotnikCollision+2A↑j
                                        ; CheckRobotnikCollision+7C↑j ...
                movem.l (sp)+,d2-d7/a2-a5
                rts
; End of function CheckRobotnikCollision


; =============== S U B R O U T I N E =======================================


CheckDropCollision:                              ; CODE XREF: CheckOtherCollisions+30↓p

arg_0           =  4

                movem.l d2/a2-a5,-(sp)
                movea.l $14+arg_0(sp),a2
                movea.l #GEMS_StartSound,a3
                movea.l #s_bonus_stage_targets_down,a4
                movea.l #s_bonus_stage_score,a5
                tst.w   (s_bonus_stage_power_off).l
                bne.w   loc_F8666
                cmpi.w  #$180,6(a2)
                ble.w   loc_F8666
                move.w  2(a2),d2
                addi.w  #-$92,d2
                tst.w   d2
                bge.s   loc_F85B4
                neg.w   d2

loc_F85B4:                              ; CODE XREF: CheckDropCollision+38↑j
                cmpi.w  #$23,d2 ; '#'
                bge.s   loc_F85EC
                move.w  (a4),d0
                andi.w  #1,d0
                bne.s   loc_F85EC
                pea     (rom_bonus_stage_anim_drop_target_fall).l
                pea     (s_bonus_stage_robo_parts+5*$20).l
                bsr.w   BonusStage_BeginAnimation
                pea     (off_5C).w
                jsr     (a3)
                addi.l  #$3E8,(a5)
                pea     ($2F).w
                jsr     (a3)
                lea     $10(sp),sp
                ori.w   #1,(a4)

loc_F85EC:                              ; CODE XREF: CheckDropCollision+40↑j
                                        ; CheckDropCollision+48↑j
                cmpi.w  #$41,d2 ; 'A'
                ble.s   loc_F8666
                cmpi.w  #$87,d2
                bge.s   loc_F8666
                cmpi.w  #$92,2(a2)
                ble.s   loc_F8634
                move.w  (a4),d0
                andi.w  #2,d0
                bne.s   loc_F8666
                pea     (rom_bonus_stage_anim_drop_target_fall).l
                pea     (s_bonus_stage_robo_parts+9*$20).l
                bsr.w   BonusStage_BeginAnimation
                pea     (off_5C).w
                jsr     (a3)
                addi.l  #$3E8,(a5)
                pea     ($2F).w
                jsr     (a3)
                lea     $10(sp),sp
                ori.w   #2,(a4)
                bra.s   loc_F8666
; ---------------------------------------------------------------------------

loc_F8634:                              ; CODE XREF: CheckDropCollision+86↑j
                move.w  (a4),d0
                andi.w  #4,d0
                bne.s   loc_F8666
                pea     (rom_bonus_stage_anim_drop_target_fall).l
                pea     (s_bonus_stage_robo_parts+7*$20).l
                bsr.w   BonusStage_BeginAnimation
                pea     (off_5C).w
                jsr     (a3)
                addi.l  #$3E8,(a5)
                pea     ($2F).w
                jsr     (a3)
                lea     $10(sp),sp
                ori.w   #4,(a4)

loc_F8666:                              ; CODE XREF: CheckDropCollision+20↑j
                                        ; CheckDropCollision+2A↑j ...
                movem.l (sp)+,d2/a2-a5
                rts
; End of function CheckDropCollision


; =============== S U B R O U T I N E =======================================


CheckEggCollision:                              ; CODE XREF: CheckOtherCollisions+58↓p

arg_0           =  4

                movem.l d2-d7/a2-a5,-(sp)
                movea.l $28+arg_0(sp),a3
                movea.l #s_bonus_stage_robo_parts,a5
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                tst.w   (a2)
                blt.w   loc_F89F6
                move.l  2(a2),d5
                sub.l   2(a3),d5
                tst.l   d5
                bge.s   loc_F86AC
                move.l  d5,d3
                neg.l   d3
                bra.s   loc_F86AE
; ---------------------------------------------------------------------------

loc_F86AC:                              ; CODE XREF: CheckEggCollision+38↑j
                move.l  d5,d3

loc_F86AE:                              ; CODE XREF: CheckEggCollision+3E↑j
                move.l  6(a2),d4
                sub.l   6(a3),d4
                tst.l   d4
                bge.s   loc_F86C0
                move.l  d4,d2
                neg.l   d2
                bra.s   loc_F86C2
; ---------------------------------------------------------------------------

loc_F86C0:                              ; CODE XREF: CheckEggCollision+4C↑j
                move.l  d4,d2

loc_F86C2:                              ; CODE XREF: CheckEggCollision+52↑j
                cmp.l   d2,d3
                ble.s   loc_F86D4
                move.l  d2,d6
                asr.l   #4,d6
                move.l  d2,d0
                asr.l   #2,d0
                add.l   d0,d6
                add.l   d3,d6
                bra.s   loc_F86E0
; ---------------------------------------------------------------------------

loc_F86D4:                              ; CODE XREF: CheckEggCollision+58↑j
                move.l  d3,d6
                asr.l   #4,d6
                move.l  d3,d0
                asr.l   #2,d0
                add.l   d0,d6
                add.l   d2,d6

loc_F86E0:                              ; CODE XREF: CheckEggCollision+66↑j
                moveq   #$10,d0
                asr.l   d0,d6
                moveq   #$48,d0 ; 'H'
                cmp.l   d6,d0
                blt.w   loc_F89F6
                move.l  $A(a3),d3
                move.l  $E(a3),d2
                move.l  d4,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d3,d1
                asr.l   #8,d1

loc_F870C:                              ; DATA XREF: ROM:0007F184↑o
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d2
                tst.l   d2
                ble.w   loc_F89F6
                tst.l   d6
                bne.s   loc_F8722
                moveq   #1,d6

loc_F8722:                              ; CODE XREF: CheckEggCollision+B2↑j
                move.l  d6,d0
                move.l  d6,d1
                jsr     Math_Multiply_u32
                move.l  d0,d7
                move.l  d0,-(sp)
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d3
                move.l  d4,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d7,d1
                jsr     Math_Divide
                move.l  d0,d2
                move.l  d3,d0
                add.l   d0,d0
                move.l  d3,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$A(a3)
                move.l  d2,d0
                add.l   d0,d0
                move.l  d2,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$E(a3)
                tst.w   (s_bonus_stage_power_off).l
                bne.w   loc_F89F2
                move.l  d4,-(sp)
                move.l  d5,-(sp)
                bsr.w   atan2
                ext.l   d0
                move.l  d0,d2
                moveq   #$14,d0
                cmp.l   d2,d0
                bgt.s   loc_F87A0
                cmpi.l  #$A0,d2
                ble.s   loc_F87D6

loc_F87A0:                              ; CODE XREF: CheckEggCollision+12A↑j
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                movea.l d0,a0
                move.l  d5,d0
                bge.s   loc_F87B2
                addq.l  #7,d0

loc_F87B2:                              ; CODE XREF: CheckEggCollision+142↑j
                asr.l   #3,d0
                exg     d0,a0
                add.l   a0,d0
                sub.l   d0,$A(a3)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                movea.l d0,a0
                move.l  d4,d0
                bge.s   loc_F87CE
                addq.l  #7,d0

loc_F87CE:                              ; CODE XREF: CheckEggCollision+15E↑j
                asr.l   #3,d0
                exg     d0,a0
                add.l   a0,d0
                bra.s   loc_F880A
; ---------------------------------------------------------------------------

loc_F87D6:                              ; CODE XREF: CheckEggCollision+132↑j
                move.l  d5,d0
                moveq   #$14,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$A(a3)
                move.l  d4,d0
                moveq   #$14,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0

loc_F880A:                              ; CODE XREF: CheckEggCollision+168↑j
                sub.l   d0,$E(a3)
                pea     ($35).w
                jsr     GEMS_StartSound
                lea     $C(sp),sp
                addq.w  #1,$14(a2)
                move.w  $14(a2),d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #$21,d1 ; '!'
                cmp.l   d1,d0
                bhi.w   loc_F89F2
                add.l   d0,d0
                move.w  off_F883A(pc,d0.l),d0
                jmp     off_F883A(pc,d0.w)
; ---------------------------------------------------------------------------
off_F883A:      dc.w loc_F887E-*        ; DATA XREF: CheckEggCollision+1C6↑r
                                        ; CheckEggCollision:off_F883A↓o ...
                dc.w loc_F887E-off_F883A
                dc.w loc_F887E-off_F883A
                dc.w loc_F887E-off_F883A
                dc.w loc_F887E-off_F883A
                dc.w loc_F887E-off_F883A
                dc.w loc_F887E-off_F883A
                dc.w loc_F887E-off_F883A
                dc.w loc_F887E-off_F883A
                dc.w loc_F889C-off_F883A
                dc.w loc_F88C6-off_F883A
                dc.w loc_F88C6-off_F883A
                dc.w loc_F88C6-off_F883A
                dc.w loc_F88C6-off_F883A
                dc.w loc_F88C6-off_F883A
                dc.w loc_F88D4-off_F883A
                dc.w loc_F88E2-off_F883A
                dc.w loc_F88E2-off_F883A
                dc.w loc_F88E2-off_F883A
                dc.w loc_F88F0-off_F883A
                dc.w loc_F88FE-off_F883A
                dc.w loc_F88FE-off_F883A
                dc.w loc_F88FE-off_F883A
                dc.w loc_F8918-off_F883A
                dc.w loc_F8930-off_F883A
                dc.w loc_F8930-off_F883A
                dc.w loc_F893E-off_F883A
                dc.w loc_F89F2-off_F883A
                dc.w loc_F89F2-off_F883A
                dc.w loc_F89F2-off_F883A
                dc.w loc_F89F2-off_F883A
                dc.w loc_F89F2-off_F883A
                dc.w loc_F89F2-off_F883A
                dc.w loc_F896C-off_F883A
; ---------------------------------------------------------------------------

loc_F887E:                              ; DATA XREF: CheckEggCollision:off_F883A↑o
                                        ; CheckEggCollision+1D0↑o ...
                move.l  #rom_bonus_stage_anim_egg_shard1,$B8(a5)
                clr.w   $B0(a5)

loc_F888A:                              ; CODE XREF: CheckEggCollision+266↓j
                                        ; CheckEggCollision+282↓j
                addi.l  #$BB8,(s_bonus_stage_score).l

loc_F8894:                              ; CODE XREF: CheckEggCollision+2A8↓j
                pea     ($2F).w
                bra.w   loc_F89EA
; ---------------------------------------------------------------------------

loc_F889C:                              ; DATA XREF: CheckEggCollision+1E0↑o
                move.l  #rom_bonus_stage_anim_cage1,$B8(a5)
                clr.w   $B0(a5)

loc_F88A8:                              ; CODE XREF: CheckEggCollision+274↓j
                                        ; CheckEggCollision+290↓j
                addi.l  #$BB8,(s_bonus_stage_score).l

loc_F88B2:                              ; CODE XREF: CheckEggCollision+2C2↓j
                pea     ($2F).w
                jsr     GEMS_StartSound

loc_F88BC:                              ; CODE XREF: CheckEggCollision+2FC↓j
                addq.l  #4,sp
                pea     ($6A).w
                bra.w   loc_F89EA
; ---------------------------------------------------------------------------

loc_F88C6:                              ; DATA XREF: CheckEggCollision+1E2↑o
                                        ; CheckEggCollision+1E4↑o ...
                move.l  #rom_bonus_stage_anim_egg_shard2,$98(a5)
                clr.w   $90(a5)
                bra.s   loc_F888A
; ---------------------------------------------------------------------------

loc_F88D4:                              ; DATA XREF: CheckEggCollision+1EC↑o
                move.l  #rom_bonus_stage_anim_cage2,$98(a5)
                clr.w   $90(a5)
                bra.s   loc_F88A8
; ---------------------------------------------------------------------------

loc_F88E2:                              ; DATA XREF: CheckEggCollision+1EE↑o
                                        ; CheckEggCollision+1F0↑o ...
                move.l  #rom_bonus_stage_anim_egg_shard3,$78(a5)
                clr.w   $70(a5)
                bra.s   loc_F888A
; ---------------------------------------------------------------------------

loc_F88F0:                              ; DATA XREF: CheckEggCollision+1F4↑o
                move.l  #rom_bonus_stage_anim_cage3,$78(a5)
                clr.w   $70(a5)
                bra.s   loc_F88A8
; ---------------------------------------------------------------------------

loc_F88FE:                              ; DATA XREF: CheckEggCollision+1F6↑o
                                        ; CheckEggCollision+1F8↑o ...
                move.l  #rom_bonus_stage_anim_egg_shard4,$58(a5)
                clr.w   $50(a5)

loc_F890A:                              ; CODE XREF: CheckEggCollision+2D0↓j
                addi.l  #$1F40,(s_bonus_stage_score).l
                bra.w   loc_F8894
; ---------------------------------------------------------------------------

loc_F8918:                              ; DATA XREF: CheckEggCollision+1FC↑o
                move.l  #rom_bonus_stage_anim_cage4,$58(a5)
                clr.w   $50(a5)
                addi.l  #$1F40,(s_bonus_stage_score).l
                bra.s   loc_F88B2
; ---------------------------------------------------------------------------

loc_F8930:                              ; DATA XREF: CheckEggCollision+1FE↑o
                                        ; CheckEggCollision+200↑o
                move.l  #rom_bonus_stage_anim_egg_shard5,$38(a5)
                clr.w   $30(a5)
                bra.s   loc_F890A
; ---------------------------------------------------------------------------

loc_F893E:                              ; DATA XREF: CheckEggCollision+202↑o
                move.l  #rom_bonus_stage_anim_cage5,$38(a5)
                clr.w   $30(a5)
                addi.l  #$4E20,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                pea     ($22).w
                bsr.w   StartMessage
                bra.w   loc_F88BC
; ---------------------------------------------------------------------------

loc_F896C:                              ; DATA XREF: CheckEggCollision+210↑o
                movea.l a5,a0
                moveq   #$20,d0 ; ' '
                adda.l  d0,a0
                movea.l a0,a4
                clr.l   (a0)
                moveq   #0,d2
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2

loc_F8992:                              ; CODE XREF: CheckEggCollision+334↓j
                move.w  #$FFFF,(a2)
                moveq   #$1C,d0
                adda.l  d0,a2
                addq.l  #1,d2
                moveq   #8,d0
                cmp.l   d2,d0
                bgt.s   loc_F8992
                move.w  #$FFFF,(a3)
                pea     (rom_bonus_stage_anim_egg_wrecked).l
                move.l  a4,-(sp)
                bsr.w   BonusStage_BeginAnimation
                addi.l  #$493E0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     GEMS_StartSound
                pea     ($23).w
                bsr.w   StartMessage
                pea     ($6B).w
                jsr     GEMS_StartSound
                pea     ($41).w
                jsr     GEMS_StartSound
                lea     $18(sp),sp
                pea     ($41).w

loc_F89EA:                              ; CODE XREF: CheckEggCollision+22C↑j
                                        ; CheckEggCollision+256↑j
                jsr     GEMS_StartSound
                addq.l  #4,sp

loc_F89F2:                              ; CODE XREF: CheckEggCollision+116↑j
                                        ; CheckEggCollision+1C0↑j
                                        ; DATA XREF: ...
                clr.w   $12(a3)

loc_F89F6:                              ; CODE XREF: CheckEggCollision+2A↑j
                                        ; CheckEggCollision+7C↑j ...
                movem.l (sp)+,d2-d7/a2-a5
                rts
; End of function CheckEggCollision


; =============== S U B R O U T I N E =======================================


CheckCluckCollisions:                              ; CODE XREF: CheckOtherCollisions+60↓p

arg_0           =  4

                movem.l d2-d7/a2-a5,-(sp)
                movea.l $28+arg_0(sp),a3
                movea.l #GEMS_StartSound,a4
                movea.l #s_bonus_stage_clucks_destroyed,a5
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                moveq   #0,d7

loc_F8A2C:                              ; CODE XREF: CheckCluckCollisions+246↓j
                tst.w   (a2)
                blt.w   loc_F8C38
                move.l  2(a2),d6
                sub.l   2(a3),d6
                tst.l   d6
                bge.s   loc_F8A44
                move.l  d6,d3
                neg.l   d3
                bra.s   loc_F8A46
; ---------------------------------------------------------------------------

loc_F8A44:                              ; CODE XREF: CheckCluckCollisions+40↑j
                move.l  d6,d3

loc_F8A46:                              ; CODE XREF: CheckCluckCollisions+46↑j
                move.l  6(a2),d5
                sub.l   6(a3),d5
                tst.l   d5
                bge.s   loc_F8A58
                move.l  d5,d2
                neg.l   d2
                bra.s   loc_F8A5A
; ---------------------------------------------------------------------------

loc_F8A58:                              ; CODE XREF: CheckCluckCollisions+54↑j
                move.l  d5,d2

loc_F8A5A:                              ; CODE XREF: CheckCluckCollisions+5A↑j
                cmp.l   d2,d3
                ble.s   loc_F8A6C
                move.l  d2,d4
                asr.l   #4,d4
                move.l  d2,d0
                asr.l   #2,d0
                add.l   d0,d4
                add.l   d3,d4
                bra.s   loc_F8A78
; ---------------------------------------------------------------------------

loc_F8A6C:                              ; CODE XREF: CheckCluckCollisions+60↑j
                move.l  d3,d4
                asr.l   #4,d4
                move.l  d3,d0
                asr.l   #2,d0
                add.l   d0,d4
                add.l   d2,d4

loc_F8A78:                              ; CODE XREF: CheckCluckCollisions+6E↑j
                moveq   #$10,d0
                asr.l   d0,d4
                moveq   #$15,d0
                cmp.l   d4,d0
                blt.w   loc_F8C38
                move.l  $A(a3),d3
                sub.l   $A(a2),d3
                move.l  $E(a3),d2
                sub.l   $E(a2),d2
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d6,d0
                asr.l   #8,d0
                move.l  d3,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d2
                tst.l   d2
                ble.w   loc_F8C38
                tst.l   d4
                bne.s   loc_F8AC2
                moveq   #1,d4

loc_F8AC2:                              ; CODE XREF: CheckCluckCollisions+C2↑j
                move.l  d4,d0
                move.l  d4,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d6,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d3
                move.l  d4,d0
                move.l  d4,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d2
                move.l  d3,d0
                add.l   d0,d0
                move.l  d3,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$A(a3)
                move.l  d2,d0
                add.l   d0,d0
                move.l  d2,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$E(a3)
                tst.w   (s_bonus_stage_power_off).l
                bne.w   loc_F8C34
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                movea.l d0,a0
                move.l  d6,d0
                bge.s   loc_F8B42
                addq.l  #7,d0

loc_F8B42:                              ; CODE XREF: CheckCluckCollisions+142↑j
                asr.l   #3,d0
                exg     d0,a0
                add.l   a0,d0
                sub.l   d0,$A(a3)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                movea.l d0,a0
                move.l  d5,d0
                bge.s   loc_F8B5E
                addq.l  #7,d0

loc_F8B5E:                              ; CODE XREF: CheckCluckCollisions+15E↑j
                asr.l   #3,d0
                exg     d0,a0
                add.l   a0,d0
                sub.l   d0,$E(a3)
                addq.w  #1,$14(a2)
                cmpi.w  #4,$14(a2)
                bne.s   loc_F8BEC
                movea.l $18(a2),a0
                move.w  $A(a0),d0
                addi.w  #$71,d0 ; 'q'
                move.l  d0,-(sp)
                movea.l $18(a2),a0
                move.w  8(a0),d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   StartExplosion
                move.w  #$FFFF,(a2)
                pea     (off_78).w
                jsr     (a4)
                pea     ($6A).w
                jsr     (a4)
                move.w  (a5),d0
                add.w   d0,d0
                movea.l #cluckDestroyedScore,a0
                move.w  (a0,d0.w),d0
                ext.l   d0
                add.l   d0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a4)
                move.w  (a5),d0
                addq.w  #1,(a5)
                add.w   d0,d0
                movea.l #cluckDestroyedMessage,a0
                move.w  (a0,d0.w),d1
                move.l  d1,-(sp)
                bsr.w   StartMessage
                lea     $18(sp),sp
                cmpi.w  #8,(a5)
                bne.s   loc_F8C34
                pea     ($61).w
                jsr     GEMS_StopSong
                bra.s   loc_F8C32
; ---------------------------------------------------------------------------

loc_F8BEC:                              ; CODE XREF: CheckCluckCollisions+176↑j
                movea.l $18(a2),a0
                move.w  $A(a0),d0
                addi.w  #$71,d0 ; 'q'
                move.l  d0,-(sp)
                movea.l $18(a2),a0
                move.w  8(a0),d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   StartSmallExplosion
                pea     ($75).w
                jsr     (a4)
                lea     $C(sp),sp
                move.w  (a5),d0
                add.w   d0,d0
                movea.l #cluckHitScore,a0
                move.w  (a0,d0.w),d0
                ext.l   d0
                add.l   d0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a4)

loc_F8C32:                              ; CODE XREF: CheckCluckCollisions+1EE↑j
                addq.l  #4,sp

loc_F8C34:                              ; CODE XREF: CheckCluckCollisions+130↑j
                                        ; CheckCluckCollisions+1E2↑j
                clr.w   $12(a3)

loc_F8C38:                              ; CODE XREF: CheckCluckCollisions+32↑j
                                        ; CheckCluckCollisions+84↑j ...
                addq.l  #1,d7
                moveq   #$1C,d0
                adda.l  d0,a2
                moveq   #8,d0
                cmp.l   d7,d0
                bgt.w   loc_F8A2C
                movem.l (sp)+,d2-d7/a2-a5
                rts
; End of function CheckCluckCollisions


; =============== S U B R O U T I N E =======================================

; DID NOT SOFTLOCK HERE

CheckChamberCollision:                              ; CODE XREF: CheckOtherCollisions+48↓p

arg_0           =  4

                movem.l d2-d7/a2-a5,-(sp)
                movea.l $28+arg_0(sp),a3
                movea.l #GEMS_StartSound,a5
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                moveq   #0,d7
                movea.l #ChamberCreatures,a4
                bra.w   loc_F8EA0
; ---------------------------------------------------------------------------

loc_F8C80:                              ; CODE XREF: CheckChamberCollision+258↓j
                tst.w   (a2)
                blt.w   loc_F8E98
                tst.w   $12(a2)
                bne.w   loc_F8E98
                move.l  2(a2),d6
                sub.l   2(a3),d6
                tst.l   d6
                bge.s   loc_F8CA0
                move.l  d6,d3
                neg.l   d3
                bra.s   loc_F8CA2
; ---------------------------------------------------------------------------

loc_F8CA0:                              ; CODE XREF: CheckChamberCollision+4C↑j
                move.l  d6,d3

loc_F8CA2:                              ; CODE XREF: CheckChamberCollision+52↑j
                move.l  6(a2),d5
                sub.l   6(a3),d5
                tst.l   d5
                bge.s   loc_F8CB4
                move.l  d5,d2
                neg.l   d2
                bra.s   loc_F8CB6
; ---------------------------------------------------------------------------

loc_F8CB4:                              ; CODE XREF: CheckChamberCollision+60↑j
                move.l  d5,d2

loc_F8CB6:                              ; CODE XREF: CheckChamberCollision+66↑j
                cmp.l   d2,d3
                ble.s   loc_F8CC8
                move.l  d2,d4
                asr.l   #4,d4
                move.l  d2,d0
                asr.l   #2,d0
                add.l   d0,d4
                add.l   d3,d4
                bra.s   loc_F8CD4
; ---------------------------------------------------------------------------

loc_F8CC8:                              ; CODE XREF: CheckChamberCollision+6C↑j
                move.l  d3,d4
                asr.l   #4,d4
                move.l  d3,d0
                asr.l   #2,d0
                add.l   d0,d4
                add.l   d2,d4

loc_F8CD4:                              ; CODE XREF: CheckChamberCollision+7A↑j
                moveq   #$10,d0
                asr.l   d0,d4
                moveq   #$15,d0
                cmp.l   d4,d0
                blt.w   loc_F8E98
                move.l  $A(a3),d3
                move.l  $E(a3),d2
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d6,d0
                asr.l   #8,d0
                move.l  d3,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d2
                tst.l   d2
                ble.w   loc_F8E98
                tst.l   d4
                bne.s   loc_F8D16
                moveq   #1,d4

loc_F8D16:                              ; CODE XREF: CheckChamberCollision+C6↑j
                move.l  d4,d0
                move.l  d4,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d6,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d3
                move.l  d4,d0
                move.l  d4,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d2
                move.l  d3,d0
                add.l   d0,d0
                move.l  d3,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$A(a3)
                move.l  d2,d0
                add.l   d0,d0
                move.l  d2,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$E(a3)
                clr.w   $12(a3)
                tst.w   (s_bonus_stage_power_off).l
                bne.w   loc_F8E98
                move.l  d6,d0
                moveq   #$A,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$A(a3)
                move.l  d5,d0
                moveq   #$A,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$E(a3)
                addi.l  #$3E8,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                pea     ($79).w
                jsr     (a5)
                addq.l  #8,sp
                movea.l $18(a2),a0
                addq.w  #1,$12(a0)
                move.w  $12(a0),d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_F8DFC
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_F8E10
                moveq   #3,d1
                cmp.w   d1,d0
                beq.s   loc_F8E18
                bra.w   loc_F8E98
; ---------------------------------------------------------------------------

loc_F8DFC:                              ; CODE XREF: CheckChamberCollision+19E↑j
                pea     (rom_bonus_stage_anim_chamber_first_hit).l

loc_F8E02:                              ; CODE XREF: CheckChamberCollision+1CA↓j
                move.l  $18(a2),-(sp)
                bsr.w   BonusStage_BeginAnimation
                addq.l  #8,sp
                bra.w   loc_F8E98
; ---------------------------------------------------------------------------

loc_F8E10:                              ; CODE XREF: CheckChamberCollision+1A4↑j
                pea     (rom_bonus_stage_anim_chamber_third_hit).l
                bra.s   loc_F8E02
; ---------------------------------------------------------------------------

loc_F8E18:                              ; CODE XREF: CheckChamberCollision+1AA↑j
                movea.l $18(a2),a0
                move.w  $A(a0),d0
                addi.w  #$71,d0 ; 'q'
                move.l  d0,-(sp)
                movea.l $18(a2),a0
                move.w  8(a0),d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   StartExplosion
                move.l  (a4),-(sp)
                move.l  $18(a2),-(sp)
                bsr.w   BonusStage_BeginAnimation
                addq.w  #1,(s_bonus_stage_hold_end).l
                pea     ($6A).w
                jsr     (a5)
                pea     ($41).w
                jsr     (a5)
                move.w  (s_bonus_stage_chambers_destroyed).l,d0
                add.w   d0,d0
                movea.l #ChamberMessages,a0
                move.w  (a0,d0.w),d1
                move.l  d1,-(sp)
                bsr.w   StartMessage
                move.w  (s_bonus_stage_chambers_destroyed).l,d0
                add.w   d0,d0
                movea.l #ChamberScores,a0
                move.w  (a0,d0.w),d0
                ext.l   d0
                add.l   d0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a5)
                lea     $20(sp),sp
                move.w  d7,d0
                addq.w  #1,d0
                move.w  d0,$12(a2)

loc_F8E98:                              ; CODE XREF: CheckChamberCollision+36↑j
                                        ; CheckChamberCollision+3E↑j ...
                addq.l  #4,a4
                addq.l  #1,d7
                moveq   #$1C,d0
                adda.l  d0,a2

loc_F8EA0:                              ; CODE XREF: CheckChamberCollision+30↑j
                moveq   #7,d0
                cmp.l   d7,d0
                bgt.w   loc_F8C80
                movem.l (sp)+,d2-d7/a2-a5
                rts
; End of function CheckChamberCollision


; =============== S U B R O U T I N E =======================================


CheckThumperCollision:                              ; CODE XREF: CheckOtherCollisions+38↓p

arg_0           =  4

                movem.l d2-d7/a2-a5,-(sp)
                movea.l $28+arg_0(sp),a3
                movea.l #Util_rand,a4
                movea.l #GEMS_StartSound,a5
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                moveq   #0,d7

loc_F8EDE:                              ; CODE XREF: CheckThumperCollision+20C↓j
                tst.w   (a2)
                blt.w   loc_F90B0
                move.l  2(a2),d5
                sub.l   2(a3),d5
                tst.l   d5
                bge.s   loc_F8EF6
                move.l  d5,d3
                neg.l   d3
                bra.s   loc_F8EF8
; ---------------------------------------------------------------------------

loc_F8EF6:                              ; CODE XREF: CheckThumperCollision+40↑j
                move.l  d5,d3

loc_F8EF8:                              ; CODE XREF: CheckThumperCollision+46↑j
                move.l  6(a2),d4
                sub.l   6(a3),d4
                tst.l   d4
                bge.s   loc_F8F0A
                move.l  d4,d2
                neg.l   d2
                bra.s   loc_F8F0C
; ---------------------------------------------------------------------------

loc_F8F0A:                              ; CODE XREF: CheckThumperCollision+54↑j
                move.l  d4,d2

loc_F8F0C:                              ; CODE XREF: CheckThumperCollision+5A↑j
                cmp.l   d2,d3
                ble.s   loc_F8F1E
                move.l  d2,d6
                asr.l   #4,d6
                move.l  d2,d0
                asr.l   #2,d0
                add.l   d0,d6
                add.l   d3,d6
                bra.s   loc_F8F2A
; ---------------------------------------------------------------------------

loc_F8F1E:                              ; CODE XREF: CheckThumperCollision+60↑j
                move.l  d3,d6
                asr.l   #4,d6
                move.l  d3,d0
                asr.l   #2,d0
                add.l   d0,d6
                add.l   d2,d6

loc_F8F2A:                              ; CODE XREF: CheckThumperCollision+6E↑j
                moveq   #$10,d0
                asr.l   d0,d6
                moveq   #$2B,d0 ; '+'
                cmp.l   d6,d0
                blt.w   loc_F90B0
                move.l  $A(a3),d3
                move.l  $E(a3),d2
                move.l  d4,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d3,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d2
                tst.l   d2
                ble.w   loc_F90B0
                tst.l   d6
                bne.s   loc_F8F6C
                moveq   #1,d6

loc_F8F6C:                              ; CODE XREF: CheckThumperCollision+BA↑j
                move.l  d6,d0
                move.l  d6,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d3
                move.l  d6,d0
                move.l  d6,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d4,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d2
                move.l  d3,d0
                add.l   d0,d0
                move.l  d3,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$A(a3)
                move.l  d2,d0
                add.l   d0,d0
                move.l  d2,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$E(a3)
                tst.w   (s_bonus_stage_power_off).l
                bne.w   loc_F90AC
                move.l  d4,-(sp)
                move.l  d5,-(sp)
                bsr.w   atan2
                ext.l   d0
                move.l  d0,d2
                moveq   #$14,d0
                cmp.l   d2,d0
                bgt.s   loc_F8FF4
                cmpi.l  #$A0,d2
                ble.s   loc_F9012

loc_F8FF4:                              ; CODE XREF: CheckThumperCollision+13C↑j
                move.l  d5,d0
                moveq   #$A,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     (a4)
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$A(a3)
                move.l  d4,d0
                moveq   #$A,d1
                bra.s   loc_F902E
; ---------------------------------------------------------------------------

loc_F9012:                              ; CODE XREF: CheckThumperCollision+144↑j
                move.l  d5,d0
                moveq   #$14,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     (a4)
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$A(a3)
                move.l  d4,d0
                moveq   #$14,d1

loc_F902E:                              ; CODE XREF: CheckThumperCollision+162↑j
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     (a4)
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$E(a3)
                addq.w  #1,$14(a2)
                move.w  $14(a2),d0
                ext.l   d0
                moveq   #3,d1
                jsr     sub_FF9A2
                tst.l   d0
                beq.s   loc_F9064
                addi.l  #$BB8,(s_bonus_stage_score).l
                bra.s   loc_F906E
; ---------------------------------------------------------------------------

loc_F9064:                              ; CODE XREF: CheckThumperCollision+1A8↑j
                addi.l  #$1388,(s_bonus_stage_score).l

loc_F906E:                              ; CODE XREF: CheckThumperCollision+1B4↑j
                pea     ($2F).w
                jsr     (a5)
                pea     (off_34).w
                jsr     (a5)
                pea     (rom_bonus_stage_anim_chicken).l
                move.l  $18(a2),-(sp)
                bsr.w   BonusStage_BeginAnimation
                movea.l $18(a3),a0
                move.w  $A(a0),d0
                addi.w  #$79,d0 ; 'y'
                move.l  d0,-(sp)
                movea.l $18(a3),a0
                move.w  8(a0),d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   StartSmallExplosion
                lea     $20(sp),sp

loc_F90AC:                              ; CODE XREF: CheckThumperCollision+128↑j
                clr.w   $12(a3)

loc_F90B0:                              ; CODE XREF: CheckThumperCollision+32↑j
                                        ; CheckThumperCollision+84↑j ...
                addq.l  #1,d7
                moveq   #$1C,d0
                adda.l  d0,a2
                moveq   #2,d0
                cmp.l   d7,d0
                bgt.w   loc_F8EDE
                movem.l (sp)+,d2-d7/a2-a5
                rts
; End of function CheckThumperCollision


; =============== S U B R O U T I N E =======================================


CheckSlidingThumperCollision:                              ; CODE XREF: CheckOtherCollisions+40↓p

arg_0           =  4

                movem.l d2-d6/a2-a5,-(sp)
                movea.l $24+arg_0(sp),a3
                movea.l #GEMS_StartSound,a4
                movea.l #BonusStage_BeginAnimation,a5
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                tst.w   (a2)
                blt.w   loc_F938C
                move.l  2(a2),d5
                sub.l   2(a3),d5
                tst.l   d5
                bge.s   loc_F910A
                move.l  d5,d3
                neg.l   d3
                bra.s   loc_F910C
; ---------------------------------------------------------------------------

loc_F910A:                              ; CODE XREF: CheckSlidingThumperCollision+3E↑j
                move.l  d5,d3

loc_F910C:                              ; CODE XREF: CheckSlidingThumperCollision+44↑j
                move.l  6(a2),d4
                sub.l   6(a3),d4
                tst.l   d4
                bge.s   loc_F911E
                move.l  d4,d2
                neg.l   d2
                bra.s   loc_F9120
; ---------------------------------------------------------------------------

loc_F911E:                              ; CODE XREF: CheckSlidingThumperCollision+52↑j
                move.l  d4,d2

loc_F9120:                              ; CODE XREF: CheckSlidingThumperCollision+58↑j
                cmp.l   d2,d3
                ble.s   loc_F9132
                move.l  d2,d6
                asr.l   #4,d6
                move.l  d2,d0
                asr.l   #2,d0
                add.l   d0,d6
                add.l   d3,d6
                bra.s   loc_F913E
; ---------------------------------------------------------------------------

loc_F9132:                              ; CODE XREF: CheckSlidingThumperCollision+5E↑j
                move.l  d3,d6
                asr.l   #4,d6
                move.l  d3,d0
                asr.l   #2,d0
                add.l   d0,d6
                add.l   d2,d6

loc_F913E:                              ; CODE XREF: CheckSlidingThumperCollision+6C↑j
                moveq   #$10,d0
                asr.l   d0,d6
                moveq   #$31,d0 ; '1'
                cmp.l   d6,d0
                blt.w   loc_F938C
                move.l  $A(a3),d3
                move.l  $E(a3),d2
                move.l  d4,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d3,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d2
                tst.l   d2
                ble.w   loc_F938C
                tst.l   d6
                bne.s   loc_F9180
                moveq   #1,d6

loc_F9180:                              ; CODE XREF: CheckSlidingThumperCollision+B8↑j
                move.l  d6,d0
                move.l  d6,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d3
                move.l  d6,d0
                move.l  d6,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d4,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d2
                move.l  d3,d0
                add.l   d0,d0
                move.l  d3,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$A(a3)
                move.l  d2,d0
                add.l   d0,d0
                move.l  d2,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$E(a3)
                tst.w   (s_bonus_stage_power_off).l
                bne.w   loc_F9388
                move.l  d4,-(sp)
                move.l  d5,-(sp)
                bsr.w   atan2
                ext.l   d0
                move.l  d0,d2
                moveq   #$14,d0
                cmp.l   d2,d0
                bgt.s   loc_F9208
                cmpi.l  #$A0,d2
                ble.s   loc_F922A

loc_F9208:                              ; CODE XREF: CheckSlidingThumperCollision+13A↑j
                move.l  d5,d0
                moveq   #$A,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$A(a3)
                move.l  d4,d0
                moveq   #$A,d1
                bra.s   loc_F924A
; ---------------------------------------------------------------------------

loc_F922A:                              ; CODE XREF: CheckSlidingThumperCollision+142↑j
                move.l  d5,d0
                moveq   #$14,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$A(a3)
                move.l  d4,d0
                moveq   #$14,d1

loc_F924A:                              ; CODE XREF: CheckSlidingThumperCollision+164↑j
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$E(a3)
                movea.l $18(a3),a0
                move.w  $A(a0),d0
                addi.w  #$79,d0 ; 'y'
                move.l  d0,-(sp)
                movea.l $18(a3),a0
                move.w  8(a0),d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   StartSmallExplosion
                lea     $10(sp),sp
                cmpi.w  #$2F,$14(a2) ; '/'
                blt.s   loc_F92E8
                addq.w  #1,$14(a2)
                pea     (rom_bonus_stage_anim_crab_die).l
                move.l  $18(a2),-(sp)
                jsr     (a5)
                addi.l  #$493E0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a4)
                pea     (off_78).w
                jsr     (a4)
                pea     (off_4).w
                bsr.w   StartMessage
                lea     $14(sp),sp
                moveq   #0,d2
                movea.l #s_bonus_stage_things,a2
                move.l  (s_bonus_stage_ball_count).l,d3
                bra.s   loc_F92DA
; ---------------------------------------------------------------------------

loc_F92D0:                              ; CODE XREF: CheckSlidingThumperCollision+218↓j
                move.w  #$FFFF,(a2)
                moveq   #$1C,d0
                adda.l  d0,a2
                addq.l  #1,d2

loc_F92DA:                              ; CODE XREF: CheckSlidingThumperCollision+20A↑j
                cmp.l   d3,d2
                blt.s   loc_F92D0
                clr.w   ($FFF20C).l
                bra.w   loc_F9388
; ---------------------------------------------------------------------------

loc_F92E8:                              ; CODE XREF: CheckSlidingThumperCollision+1C8↑j
                tst.w   $12(a3)
                beq.s   loc_F9338
                cmpi.w  #$2D,$14(a2) ; '-'
                bge.s   loc_F930A
                addq.w  #3,$14(a2)
                pea     (rom_bonus_stage_anim_crab_hit).l
                move.l  $18(a2),-(sp)
                jsr     (a5)
                addq.l  #8,sp
                bra.s   loc_F932C
; ---------------------------------------------------------------------------

loc_F930A:                              ; CODE XREF: CheckSlidingThumperCollision+230↑j
                move.w  #$2F,$14(a2) ; '/'
                pea     (rom_bonus_stage_anim_crab_hit_noshield).l
                move.l  $18(a2),-(sp)
                jsr     (a5)
                pea     ($6A).w
                jsr     (a4)
                pea     ($41).w
                jsr     (a4)
                lea     $10(sp),sp

loc_F932C:                              ; CODE XREF: CheckSlidingThumperCollision+244↑j
                pea     ($F).w
                bsr.w   StartMessage

loc_F9334:                              ; CODE XREF: CheckSlidingThumperCollision+29C↓j
                addq.l  #4,sp
                bra.s   loc_F9370
; ---------------------------------------------------------------------------

loc_F9338:                              ; CODE XREF: CheckSlidingThumperCollision+228↑j
                addq.w  #1,$14(a2)
                cmpi.w  #$2F,$14(a2) ; '/'
                bne.s   loc_F9362
                pea     (rom_bonus_stage_anim_crab_flinch_noshield).l
                move.l  $18(a2),-(sp)
                jsr     (a5)
                pea     ($6A).w
                jsr     (a4)
                lea     $C(sp),sp
                pea     ($41).w
                jsr     (a4)
                bra.s   loc_F9334
; ---------------------------------------------------------------------------

loc_F9362:                              ; CODE XREF: CheckSlidingThumperCollision+27E↑j
                pea     (rom_bonus_stage_anim_crab_flinch).l
                move.l  $18(a2),-(sp)
                jsr     (a5)
                addq.l  #8,sp

loc_F9370:                              ; CODE XREF: CheckSlidingThumperCollision+272↑j
                pea     ($35).w
                jsr     (a4)
                addi.l  #$2710,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     (a4)
                addq.l  #8,sp

loc_F9388:                              ; CODE XREF: CheckSlidingThumperCollision+126↑j
                                        ; CheckSlidingThumperCollision+220↑j
                clr.w   $12(a3)

loc_F938C:                              ; CODE XREF: CheckSlidingThumperCollision+30↑j
                                        ; CheckSlidingThumperCollision+82↑j ...
                movem.l (sp)+,d2-d6/a2-a5
                rts
; End of function CheckSlidingThumperCollision


; =============== S U B R O U T I N E =======================================


CheckSaucerCollision:                              ; CODE XREF: CheckOtherCollisions+50↓p

arg_0           =  4

                movem.l d2-d7/a2-a5,-(sp)
                movea.l $28+arg_0(sp),a3
                movea.l #s_bonus_stage_robo_parts,a4
                movea.l #BonusStage_BeginAnimation,a5
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                tst.w   (a2)
                blt.w   loc_F95E6
                move.l  2(a2),d5
                sub.l   2(a3),d5
                tst.l   d5
                bge.s   loc_F93D8
                move.l  d5,d3
                neg.l   d3
                bra.s   loc_F93DA
; ---------------------------------------------------------------------------

loc_F93D8:                              ; CODE XREF: CheckSaucerCollision+3E↑j
                move.l  d5,d3

loc_F93DA:                              ; CODE XREF: CheckSaucerCollision+44↑j
                move.l  6(a2),d4
                sub.l   6(a3),d4
                tst.l   d4
                bge.s   loc_F93EC
                move.l  d4,d2
                neg.l   d2
                bra.s   loc_F93EE
; ---------------------------------------------------------------------------

loc_F93EC:                              ; CODE XREF: CheckSaucerCollision+52↑j
                move.l  d4,d2

loc_F93EE:                              ; CODE XREF: CheckSaucerCollision+58↑j
                cmp.l   d2,d3
                ble.s   loc_F9400
                move.l  d2,d6
                asr.l   #4,d6
                move.l  d2,d0
                asr.l   #2,d0
                add.l   d0,d6
                add.l   d3,d6
                bra.s   loc_F940C
; ---------------------------------------------------------------------------

loc_F9400:                              ; CODE XREF: CheckSaucerCollision+5E↑j
                move.l  d3,d6
                asr.l   #4,d6
                move.l  d3,d0
                asr.l   #2,d0
                add.l   d0,d6
                add.l   d2,d6

loc_F940C:                              ; CODE XREF: CheckSaucerCollision+6C↑j
                moveq   #$10,d0
                asr.l   d0,d6
                moveq   #$31,d0 ; '1'
                cmp.l   d6,d0
                blt.w   loc_F95E6
                move.l  $A(a3),d3
                sub.l   $A(a2),d3
                move.l  $E(a3),d2
                sub.l   $E(a2),d2
                move.l  d4,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d3,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d2
                tst.l   d2
                ble.w   loc_F95E6
                tst.l   d6
                bne.s   loc_F9456
                moveq   #1,d6

loc_F9456:                              ; CODE XREF: CheckSaucerCollision+C0↑j
                move.l  d6,d0
                move.l  d6,d1
                jsr     Math_Multiply_u32
                move.l  d0,d7
                move.l  d0,-(sp)
                move.l  d5,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d3
                move.l  d4,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d7,d1
                jsr     Math_Divide
                move.l  d0,d2
                move.l  d3,d0
                add.l   d0,d0
                move.l  d3,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$A(a3)
                move.l  d2,d0
                add.l   d0,d0
                move.l  d2,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$E(a3)
                pea     ($35).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                tst.w   (s_bonus_stage_power_off).l
                bne.w   loc_F95E2
                move.l  d4,-(sp)
                move.l  d5,-(sp)
                bsr.w   atan2
                addq.l  #8,sp
                move.w  d0,d2
                cmpi.w  #$14,d2
                blt.s   loc_F94DE
                cmpi.w  #$A0,d2
                ble.s   loc_F9516

loc_F94DE:                              ; CODE XREF: CheckSaucerCollision+144↑j
                move.l  d5,d0
                moveq   #$A,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$A(a3)
                move.l  d4,d0
                moveq   #$A,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                add.l   (sp)+,d0
                sub.l   d0,$E(a3)

loc_F9516:                              ; CODE XREF: CheckSaucerCollision+14A↑j
                cmpi.w  #7,$12(a3)
                bne.w   loc_F95C8
                addq.w  #3,$14(a2)
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #7,d1
                cmp.l   d1,d0
                bhi.w   loc_F95CC
                add.l   d0,d0
                move.w  off_F953C(pc,d0.l),d0
                jmp     off_F953C(pc,d0.w)
; ---------------------------------------------------------------------------
off_F953C:      dc.w loc_F954C-*        ; DATA XREF: CheckSaucerCollision+1A2↑r
                                        ; CheckSaucerCollision:off_F953C↓o ...
                dc.w loc_F954C-off_F953C
                dc.w loc_F958E-off_F953C
                dc.w loc_F958E-off_F953C
                dc.w loc_F954C-off_F953C
                dc.w loc_F95CC-off_F953C
                dc.w loc_F954C-off_F953C
                dc.w loc_F958E-off_F953C
; ---------------------------------------------------------------------------

loc_F954C:                              ; DATA XREF: CheckSaucerCollision:off_F953C↑o
                                        ; CheckSaucerCollision+1AC↑o ...
                pea     (rom_bonus_stage_anim_ship_spin_left).l
                move.l  a4,d0
                addi.l  #$E0,d0
                move.l  d0,-(sp)
                jsr     (a5)
                pea     (rom_bonus_stage_anim_pilot_spin).l
                move.l  a4,d0
                addi.l  #$100,d0
                move.l  d0,-(sp)
                jsr     (a5)
                lea     $10(sp),sp
                move.w  #$3C,$16(a2) ; '<'
                move.w  #5,$12(a2)
                pea     (off_2C).w

loc_F9584:                              ; CODE XREF: CheckSaucerCollision+234↓j
                jsr     GEMS_StartSound
                addq.l  #4,sp
                bra.s   loc_F95CC
; ---------------------------------------------------------------------------

loc_F958E:                              ; DATA XREF: CheckSaucerCollision+1AE↑o
                                        ; CheckSaucerCollision+1B0↑o ...
                pea     (rom_bonus_stage_anim_ship_spin_right).l
                move.l  a4,d0
                addi.l  #$E0,d0
                move.l  d0,-(sp)
                jsr     (a5)
                pea     (rom_bonus_stage_anim_pilot_spin).l
                move.l  a4,d0
                addi.l  #$100,d0
                move.l  d0,-(sp)
                jsr     (a5)
                lea     $10(sp),sp
                move.w  #$3C,$16(a2) ; '<'
                move.w  #5,$12(a2)
                pea     ($76).w
                bra.s   loc_F9584
; ---------------------------------------------------------------------------

loc_F95C8:                              ; CODE XREF: CheckSaucerCollision+18A↑j
                addq.w  #1,$14(a2)

loc_F95CC:                              ; CODE XREF: CheckSaucerCollision+19C↑j
                                        ; CheckSaucerCollision+1FA↑j
                                        ; DATA XREF: ...
                addi.l  #$BB8,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     GEMS_StartSound
                addq.l  #4,sp

loc_F95E2:                              ; CODE XREF: CheckSaucerCollision+130↑j
                clr.w   $12(a3)

loc_F95E6:                              ; CODE XREF: CheckSaucerCollision+30↑j
                                        ; CheckSaucerCollision+82↑j ...
                movem.l (sp)+,d2-d7/a2-a5
                rts
; End of function CheckSaucerCollision


; =============== S U B R O U T I N E =======================================


CheckOtherCollisions:                              ; CODE XREF: DoCreatureCollisions+220↓p

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                move.w  (s_bonus_stage_round).l,d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.s   loc_F9652
                add.l   d0,d0
                move.w  off_F960A(pc,d0.l),d0
                jmp     off_F960A(pc,d0.w)
; ---------------------------------------------------------------------------
off_F960A:      dc.w loc_F9612-*        ; DATA XREF: CheckOtherCollisions+16↑r
                                        ; CheckOtherCollisions:off_F960A↓o ...
                dc.w loc_F9622-off_F960A
                dc.w loc_F9632-off_F960A
                dc.w loc_F9642-off_F960A
; ---------------------------------------------------------------------------

loc_F9612:                              ; DATA XREF: CheckOtherCollisions:off_F960A↑o
                move.l  a2,-(sp)
                bsr.w   CheckRobotnikCollision
                addq.l  #4,sp
                move.l  a2,-(sp)
                bsr.w   CheckDropCollision
                bra.s   loc_F9650
; ---------------------------------------------------------------------------

loc_F9622:                              ; DATA XREF: CheckOtherCollisions+20↑o
                move.l  a2,-(sp)
                bsr.w   CheckThumperCollision
                addq.l  #4,sp
                move.l  a2,-(sp)
                bsr.w   CheckSlidingThumperCollision
                bra.s   loc_F9650
; ---------------------------------------------------------------------------

loc_F9632:                              ; DATA XREF: CheckOtherCollisions+22↑o
                move.l  a2,-(sp)
                bsr.w   CheckChamberCollision
                addq.l  #4,sp
                move.l  a2,-(sp)
                bsr.w   CheckSaucerCollision
                bra.s   loc_F9650
; ---------------------------------------------------------------------------

loc_F9642:                              ; DATA XREF: CheckOtherCollisions+24↑o
                move.l  a2,-(sp)
                bsr.w   CheckEggCollision
                addq.l  #4,sp
                move.l  a2,-(sp)
                bsr.w   CheckCluckCollisions

loc_F9650:                              ; CODE XREF: CheckOtherCollisions+34↑j
                                        ; CheckOtherCollisions+44↑j ...
                addq.l  #4,sp

loc_F9652:                              ; CODE XREF: CheckOtherCollisions+12↑j
                movea.l (sp)+,a2
                rts
; End of function CheckOtherCollisions


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

CheckPlayfieldCollisions:                              ; CODE XREF: DoCreatureCollisions+21A↓p

var_34          = -$34
var_C           = -$C
var_8           = -8
var_4           = -4
arg_0           =  8

                link    a6,#-$C
                movem.l d2-d7/a2-a5,-(sp)
                movea.l arg_0(a6),a2
                clr.l   var_C(a6)
                cmpi.w  #$AA,6(a2)
                bgt.w   loc_F9FF6
                cmpi.w  #$23,6(a2) ; '#'
                bge.w   loc_F9C7A
                moveq   #0,d5
                movea.l #word_D393E,a3

loc_F9682:                              ; CODE XREF: CheckPlayfieldCollisions+3A2↓j
                cmpi.w  #$92,2(a2)
                bgt.s   loc_F968E
                moveq   #0,d4
                bra.s   loc_F9690
; ---------------------------------------------------------------------------

loc_F968E:                              ; CODE XREF: CheckPlayfieldCollisions+32↑j
                moveq   #1,d4

loc_F9690:                              ; CODE XREF: CheckPlayfieldCollisions+36↑j
                tst.l   d4
                bne.s   loc_F969C
                move.w  ($FF55A4).l,d2
                bra.s   loc_F96A2
; ---------------------------------------------------------------------------

loc_F969C:                              ; CODE XREF: CheckPlayfieldCollisions+3C↑j
                move.w  ($FFF1EC).l,d2

loc_F96A2:                              ; CODE XREF: CheckPlayfieldCollisions+44↑j
                ext.l   d2
                add.l   d2,d2
                add.l   d5,d2
                move.w  d2,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                move.w  d4,d1
                mulu.w  #$16C,d1
                add.w   d0,d1
                move.l  d1,d0
                movea.l #rom_bonus_stage_flipper_line_list,a0
                move.l  (a0,d0.w),d3
                sub.l   2(a2),d3
                move.w  d2,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                move.w  d4,d1
                mulu.w  #$16C,d1
                add.w   d0,d1
                move.l  d1,d0
                movea.l #off_D37D6,a0
                move.l  (a0,d0.w),d6
                sub.l   6(a2),d6
                move.w  d2,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                move.w  d4,d1
                mulu.w  #$16C,d1
                add.w   d0,d1
                movea.l #off_D37E2,a0
                lea     (a0,d1.w),a0
                movea.l a0,a5
                move.l  (a0),d0
                asr.l   #8,d0
                move.l  d6,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.w  d2,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                move.w  d4,d1
                mulu.w  #$16C,d1
                add.w   d0,d1
                movea.l #word_D37E6,a0
                lea     (a0,d1.w),a0
                movea.l a0,a4
                move.l  (a0),d0
                asr.l   #8,d0
                move.l  d3,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                sub.l   (sp)+,d0
                move.l  d0,var_4(a6)
                cmpi.l  #$B0000,var_4(a6)
                bge.w   loc_F99F2
                cmpi.l  #$FFF50000,var_4(a6)
                blt.w   loc_F99F2
                move.l  d6,d0
                asr.l   #8,d0
                move.l  (a4),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  (a5),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,var_8(a6)
                tst.l   var_8(a6)
                bge.w   loc_F99F2
                move.w  d2,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                move.w  d4,d1
                mulu.w  #$16C,d1
                add.w   d0,d1
                move.l  d1,d0
                movea.l #word_D37DA,a0
                move.l  (a0,d0.w),d3
                sub.l   2(a2),d3
                move.w  d2,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                move.w  d4,d1
                mulu.w  #$16C,d1
                add.w   d0,d1
                move.l  d1,d0
                movea.l #word_D37DE,a0
                move.l  (a0,d0.w),d6
                sub.l   6(a2),d6
                move.l  d6,d0
                asr.l   #8,d0
                move.l  (a4),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  (a5),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d3
                tst.l   d3
                ble.w   loc_F99F2
                move.l  $E(a2),d0
                asr.l   #8,d0
                move.l  (a5),d1
                neg.l   d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  $A(a2),d0
                asr.l   #8,d0
                move.l  (a4),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d7
                asr.l   #8,d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                move.l  (a4),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                tst.l   d0
                bge.s   loc_F9848
                addq.l  #3,d0

loc_F9848:                              ; CODE XREF: CheckPlayfieldCollisions+1EE↑j
                asr.l   #2,d0
                sub.l   d0,$A(a2)
                move.l  d7,d0
                asr.l   #8,d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                move.l  (a5),d1
                neg.l   d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                tst.l   d0
                bge.s   loc_F986A
                addq.l  #3,d0

loc_F986A:                              ; CODE XREF: CheckPlayfieldCollisions+210↑j
                asr.l   #2,d0
                sub.l   d0,$E(a2)
                tst.l   d4
                bne.s   loc_F987E
                cmpi.w  #9,($FF55A6).l
                blt.s   loc_F9890

loc_F987E:                              ; CODE XREF: CheckPlayfieldCollisions+21C↑j
                tst.l   d4
                beq.w   loc_F999C
                cmpi.w  #9,($FFF1EE).l
                bge.w   loc_F999C

loc_F9890:                              ; CODE XREF: CheckPlayfieldCollisions+226↑j
                move.w  d2,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                move.w  d4,d1
                mulu.w  #$16C,d1
                add.w   d0,d1
                move.l  d1,d0
                movea.l #off_D37EA,a0
                tst.w   (a0,d0.w)
                beq.w   loc_F999C
                move.w  #7,$12(a2)
                tst.l   d4
                bne.s   loc_F9934
                move.w  d2,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #word_D37E6,a0
                move.l  (a0,d0.w),d0
                move.l  var_8(a6),d1
                movea.l d7,a0
                moveq   #$11,d7
                asr.l   d7,d1
                exg     d7,a0
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #4,d0
                add.l   (sp)+,d0
                add.l   d0,$A(a2)
                move.w  d2,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #off_D37E2,a0
                move.l  (a0,d0.w),d0
                move.l  var_8(a6),d1
                movea.l d7,a0
                moveq   #$11,d7
                asr.l   d7,d1
                exg     d7,a0
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #4,d0
                add.l   (sp)+,d0
                sub.l   d0,$E(a2)
                bra.s   loc_F999C
; ---------------------------------------------------------------------------

loc_F9934:                              ; CODE XREF: CheckPlayfieldCollisions+266↑j
                move.l  d2,d0
                move.l  d0,d1
                add.l   d1,d1
                add.l   d1,d0
                lsl.l   #3,d0
                add.l   d1,d0
                movea.l d0,a0
                move.l  $14(a3,a0.l),d0
                move.l  d3,d1
                movea.l d7,a0
                moveq   #$11,d7
                asr.l   d7,d1
                exg     d7,a0
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #4,d0
                add.l   (sp)+,d0
                sub.l   d0,$A(a2)
                move.l  d2,d0
                move.l  d0,d1
                add.l   d1,d1
                add.l   d1,d0
                lsl.l   #3,d0
                add.l   d1,d0
                movea.l d0,a0
                move.l  $10(a3,a0.l),d0
                move.l  d3,d1
                movea.l d7,a0
                moveq   #$11,d7
                asr.l   d7,d1
                exg     d7,a0
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                asr.l   #4,d0
                add.l   (sp)+,d0
                add.l   d0,$E(a2)

loc_F999C:                              ; CODE XREF: CheckPlayfieldCollisions+22A↑j
                                        ; CheckPlayfieldCollisions+236↑j ...
                cmpi.l  #$A0000,var_4(a6)
                bge.s   loc_F99EE
                move.w  d2,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                move.w  d4,d1
                mulu.w  #$16C,d1
                add.w   d0,d1
                move.l  d1,d0
                movea.l #word_D37E6,a0
                move.l  (a0,d0.w),d0
                sub.l   d0,2(a2)
                move.w  d2,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                move.w  d4,d1
                mulu.w  #$16C,d1
                add.w   d0,d1
                move.l  d1,d0
                movea.l #off_D37E2,a0
                move.l  (a0,d0.w),d0
                add.l   d0,6(a2)

loc_F99EE:                              ; CODE XREF: CheckPlayfieldCollisions+34E↑j
                tst.l   d2
                beq.s   loc_F99FC

loc_F99F2:                              ; CODE XREF: CheckPlayfieldCollisions+106↑j
                                        ; CheckPlayfieldCollisions+112↑j ...
                addq.l  #1,d5
                moveq   #2,d0
                cmp.l   d5,d0
                bgt.w   loc_F9682

loc_F99FC:                              ; CODE XREF: CheckPlayfieldCollisions+39A↑j
                cmpi.w  #$92,2(a2)
                blt.s   loc_F9A08
                moveq   #0,d4
                bra.s   loc_F9A0A
; ---------------------------------------------------------------------------

loc_F9A08:                              ; CODE XREF: CheckPlayfieldCollisions+3AC↑j
                moveq   #1,d4

loc_F9A0A:                              ; CODE XREF: CheckPlayfieldCollisions+3B0↑j
                move.w  d4,d0
                lsl.w   #3,d0
                movea.l #rom_bonus_stage_flipper_base_list,a0
                move.l  (a0,d0.w),d3
                sub.l   2(a2),d3
                move.w  d4,d0
                lsl.w   #3,d0
                movea.l #off_D3B1E,a0
                move.l  (a0,d0.w),d6
                sub.l   6(a2),d6
                tst.l   d3
                bge.s   loc_F9A38
                move.l  d3,d2
                neg.l   d2
                bra.s   loc_F9A3A
; ---------------------------------------------------------------------------

loc_F9A38:                              ; CODE XREF: CheckPlayfieldCollisions+3DA↑j
                move.l  d3,d2

loc_F9A3A:                              ; CODE XREF: CheckPlayfieldCollisions+3E0↑j
                tst.l   d6
                bge.s   loc_F9A44
                move.l  d6,d5
                neg.l   d5
                bra.s   loc_F9A46
; ---------------------------------------------------------------------------

loc_F9A44:                              ; CODE XREF: CheckPlayfieldCollisions+3E6↑j
                move.l  d6,d5

loc_F9A46:                              ; CODE XREF: CheckPlayfieldCollisions+3EC↑j
                cmp.l   d5,d2
                ble.s   loc_F9A58
                move.l  d5,d0
                asr.l   #4,d0
                move.l  d5,d1
                asr.l   #2,d1
                add.l   d1,d0
                add.l   d2,d0
                bra.s   loc_F9A64
; ---------------------------------------------------------------------------

loc_F9A58:                              ; CODE XREF: CheckPlayfieldCollisions+3F2↑j
                move.l  d2,d0
                asr.l   #4,d0
                move.l  d2,d1
                asr.l   #2,d1
                add.l   d1,d0
                add.l   d5,d0

loc_F9A64:                              ; CODE XREF: CheckPlayfieldCollisions+400↑j
                moveq   #$10,d1
                asr.l   d1,d0
                move.l  d0,d5
                moveq   #$11,d0
                cmp.l   d5,d0
                blt.w   loc_F9B24
                move.l  d6,d0
                asr.l   #8,d0
                move.l  $E(a2),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  $A(a2),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d7
                tst.l   d7
                blt.w   loc_F9B24
                tst.l   d5
                bne.s   loc_F9AA4
                moveq   #1,d5

loc_F9AA4:                              ; CODE XREF: CheckPlayfieldCollisions+44A↑j
                move.l  d5,d0
                move.l  d5,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  d7,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d2
                move.l  d5,d0
                move.l  d5,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d6,d0
                asr.l   #8,d0
                move.l  d7,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d3
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                move.l  d2,d1
                add.l   d1,d1
                add.l   d1,d0
                move.l  d2,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$A(a2)
                jsr     Util_rand
                ext.l   d0
                asr.l   #8,d0
                move.l  d3,d1
                add.l   d1,d1
                add.l   d1,d0
                move.l  d3,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$E(a2)
                clr.w   $12(a2)

loc_F9B24:                              ; CODE XREF: CheckPlayfieldCollisions+418↑j
                                        ; CheckPlayfieldCollisions+444↑j
                cmpi.w  #$92,2(a2)
                blt.s   loc_F9B30
                moveq   #0,d4
                bra.s   loc_F9B32
; ---------------------------------------------------------------------------

loc_F9B30:                              ; CODE XREF: CheckPlayfieldCollisions+4D4↑j
                moveq   #1,d4

loc_F9B32:                              ; CODE XREF: CheckPlayfieldCollisions+4D8↑j
                tst.l   d4
                bne.s   loc_F9B3E
                move.w  ($FF55A4).l,d2
                bra.s   loc_F9B44
; ---------------------------------------------------------------------------

loc_F9B3E:                              ; CODE XREF: CheckPlayfieldCollisions+4DE↑j
                move.w  ($FFF1EC).l,d2

loc_F9B44:                              ; CODE XREF: CheckPlayfieldCollisions+4E6↑j
                ext.l   d2
                move.w  d4,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #3,d0
                move.w  d2,d1
                lsl.w   #3,d1
                add.w   d1,d0
                movea.l #rom_bonus_stage_flipper_point_list,a0
                move.l  (a0,d0.w),d3
                sub.l   2(a2),d3
                move.w  d4,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #3,d0
                move.w  d2,d1
                lsl.w   #3,d1
                add.w   d1,d0
                movea.l #word_D3AAE,a0
                move.l  (a0,d0.w),d6
                sub.l   6(a2),d6
                tst.l   d3
                bge.s   loc_F9B8C
                move.l  d3,d2
                neg.l   d2
                bra.s   loc_F9B8E
; ---------------------------------------------------------------------------

loc_F9B8C:                              ; CODE XREF: CheckPlayfieldCollisions+52E↑j
                move.l  d3,d2

loc_F9B8E:                              ; CODE XREF: CheckPlayfieldCollisions+534↑j
                tst.l   d6
                bge.s   loc_F9B98
                move.l  d6,d5
                neg.l   d5
                bra.s   loc_F9B9A
; ---------------------------------------------------------------------------

loc_F9B98:                              ; CODE XREF: CheckPlayfieldCollisions+53A↑j
                move.l  d6,d5

loc_F9B9A:                              ; CODE XREF: CheckPlayfieldCollisions+540↑j
                cmp.l   d5,d2
                ble.s   loc_F9BAC
                move.l  d5,d0
                asr.l   #4,d0
                move.l  d5,d1
                asr.l   #2,d1
                add.l   d1,d0
                add.l   d2,d0
                bra.s   loc_F9BB8
; ---------------------------------------------------------------------------

loc_F9BAC:                              ; CODE XREF: CheckPlayfieldCollisions+546↑j
                move.l  d2,d0
                asr.l   #4,d0
                move.l  d2,d1
                asr.l   #2,d1
                add.l   d1,d0
                add.l   d5,d0

loc_F9BB8:                              ; CODE XREF: CheckPlayfieldCollisions+554↑j
                moveq   #$10,d1
                asr.l   d1,d0
                move.l  d0,d5
                moveq   #$F,d0
                cmp.l   d5,d0
                blt.w   loc_F9C7A
                move.l  d6,d0
                asr.l   #8,d0
                move.l  $E(a2),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  $A(a2),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d7
                tst.l   d7
                blt.w   loc_F9C7A
                tst.l   d5
                bne.s   loc_F9BF8
                moveq   #1,d5

loc_F9BF8:                              ; CODE XREF: CheckPlayfieldCollisions+59E↑j
                move.l  d5,d0
                move.l  d5,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  d7,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d2
                move.l  d5,d0
                move.l  d5,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d6,d0
                asr.l   #8,d0
                move.l  d7,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d3
                jsr     Util_rand
                ext.l   d0
                asr.l   #6,d0
                move.l  d2,d1
                add.l   d1,d1
                add.l   d1,d0
                move.l  d2,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$A(a2)
                jsr     Util_rand
                ext.l   d0
                asr.l   #6,d0
                move.l  d3,d1
                add.l   d1,d1
                add.l   d1,d0
                move.l  d3,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$E(a2)
                move.w  #7,$12(a2)

loc_F9C7A:                              ; CODE XREF: CheckPlayfieldCollisions+20↑j
                                        ; CheckPlayfieldCollisions+56C↑j ...
                cmpi.w  #$52,2(a2) ; 'R'
                ble.s   loc_F9C8C
                cmpi.w  #$D2,2(a2)
                blt.w   loc_F9FF6

loc_F9C8C:                              ; CODE XREF: CheckPlayfieldCollisions+62A↑j
                cmpi.w  #$92,2(a2)
                bge.s   loc_F9C98
                moveq   #0,d4
                bra.s   loc_F9C9A
; ---------------------------------------------------------------------------

loc_F9C98:                              ; CODE XREF: CheckPlayfieldCollisions+63C↑j
                moveq   #9,d4

loc_F9C9A:                              ; CODE XREF: CheckPlayfieldCollisions+640↑j
                cmpi.w  #$92,2(a2)
                bge.s   loc_F9CA6
                moveq   #9,d2
                bra.s   loc_F9CA8
; ---------------------------------------------------------------------------

loc_F9CA6:                              ; CODE XREF: CheckPlayfieldCollisions+64A↑j
                moveq   #$12,d2

loc_F9CA8:                              ; CODE XREF: CheckPlayfieldCollisions+64E↑j
                move.w  d4,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #rom_bonus_stage_line_list,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                bra.w   loc_F9EEA
; ---------------------------------------------------------------------------

loc_F9CC4:                              ; CODE XREF: CheckPlayfieldCollisions+896↓j
                move.l  (a3),d3
                sub.l   2(a2),d3
                move.l  4(a3),d6
                sub.l   6(a2),d6
                move.l  $10(a3),d0
                asr.l   #8,d0
                move.l  d6,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  $14(a3),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                sub.l   (sp)+,d0
                move.l  d0,var_4(a6)
                cmpi.l  #$B0000,var_4(a6)
                bge.w   loc_F9EE4
                tst.l   var_4(a6)
                blt.w   loc_F9EE4
                move.l  d6,d0
                asr.l   #8,d0
                move.l  $14(a3),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  $10(a3),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d7
                tst.l   d7
                bge.w   loc_F9EE4
                move.l  8(a3),d3
                sub.l   2(a2),d3
                move.l  $C(a3),d6
                sub.l   6(a2),d6
                move.l  d6,d0
                asr.l   #8,d0
                move.l  $14(a3),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  $10(a3),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d7
                tst.l   d7
                ble.w   loc_F9EE4
                move.w  d4,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #word_D360E,a0
                move.l  (a0,d0.w),d0
                neg.l   d0
                asr.l   #8,d0
                move.l  $E(a2),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.w  d4,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #word_D3612,a0
                move.l  (a0,d0.w),d0
                asr.l   #8,d0
                move.l  $A(a2),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d7
                asr.l   #8,d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                move.l  d0,-(sp)
                move.w  d4,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #word_D3612,a0
                move.l  (a0,d0.w),d0
                asr.l   #8,d0
                move.l  (sp)+,d1
                jsr     Math_Multiply_u32
                tst.l   d0
                bge.s   loc_F9DF6
                addq.l  #3,d0

loc_F9DF6:                              ; CODE XREF: CheckPlayfieldCollisions+79C↑j
                asr.l   #2,d0
                sub.l   d0,$A(a2)
                move.l  d7,d0
                asr.l   #8,d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                move.l  d0,-(sp)
                move.w  d4,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #word_D360E,a0
                move.l  (a0,d0.w),d0
                neg.l   d0
                asr.l   #8,d0
                move.l  (sp)+,d1
                jsr     Math_Multiply_u32
                tst.l   d0
                bge.s   loc_F9E30
                addq.l  #3,d0

loc_F9E30:                              ; CODE XREF: CheckPlayfieldCollisions+7D6↑j
                asr.l   #2,d0
                sub.l   d0,$E(a2)
                clr.w   $12(a2)
                tst.w   (s_bonus_stage_power_off).l
                bne.s   loc_F9E9E
                move.w  d4,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #word_D3616,a0
                tst.w   (a0,d0.w)
                beq.s   loc_F9E9E
                move.w  d4,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #word_D3612,a0
                move.l  (a0,d0.w),d0
                lsl.l   #2,d0
                sub.l   d0,$A(a2)
                move.w  d4,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #word_D360E,a0
                move.l  (a0,d0.w),d0
                lsl.l   #2,d0
                add.l   d0,$E(a2)
                pea     ($29).w
                jsr     GEMS_StartSound
                addq.l  #4,sp

loc_F9E9E:                              ; CODE XREF: CheckPlayfieldCollisions+7EA↑j
                                        ; CheckPlayfieldCollisions+802↑j
                cmpi.l  #$A0000,var_4(a6)
                bge.s   loc_F9EDC
                move.w  d4,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #word_D3612,a0
                move.l  (a0,d0.w),d0
                sub.l   d0,2(a2)
                move.w  d4,d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #word_D360E,a0
                move.l  (a0,d0.w),d0
                add.l   d0,6(a2)

loc_F9EDC:                              ; CODE XREF: CheckPlayfieldCollisions+850↑j
                moveq   #1,d0
                move.l  d0,var_C(a6)
                bra.s   loc_F9EF0
; ---------------------------------------------------------------------------

loc_F9EE4:                              ; CODE XREF: CheckPlayfieldCollisions+6AC↑j
                                        ; CheckPlayfieldCollisions+6B4↑j ...
                moveq   #$1A,d0
                adda.l  d0,a3
                addq.l  #1,d4

loc_F9EEA:                              ; CODE XREF: CheckPlayfieldCollisions+66A↑j
                cmp.l   d2,d4
                blt.w   loc_F9CC4

loc_F9EF0:                              ; CODE XREF: CheckPlayfieldCollisions+88C↑j
                tst.l   var_C(a6)
                bne.w   loc_F9FF6
                moveq   #0,d4
                movea.l #pointList,a3

loc_F9F00:                              ; CODE XREF: CheckPlayfieldCollisions+99C↓j
                move.l  (a3),d3
                sub.l   2(a2),d3
                move.l  4(a3),d6
                sub.l   6(a2),d6
                tst.l   d3
                bge.s   loc_F9F18
                move.l  d3,d2
                neg.l   d2
                bra.s   loc_F9F1A
; ---------------------------------------------------------------------------

loc_F9F18:                              ; CODE XREF: CheckPlayfieldCollisions+8BA↑j
                move.l  d3,d2

loc_F9F1A:                              ; CODE XREF: CheckPlayfieldCollisions+8C0↑j
                tst.l   d6
                bge.s   loc_F9F24
                move.l  d6,d5
                neg.l   d5
                bra.s   loc_F9F26
; ---------------------------------------------------------------------------

loc_F9F24:                              ; CODE XREF: CheckPlayfieldCollisions+8C6↑j
                move.l  d6,d5

loc_F9F26:                              ; CODE XREF: CheckPlayfieldCollisions+8CC↑j
                cmp.l   d5,d2
                ble.s   loc_F9F38
                move.l  d5,d0
                asr.l   #4,d0
                move.l  d5,d1
                asr.l   #2,d1
                add.l   d1,d0
                add.l   d2,d0
                bra.s   loc_F9F44
; ---------------------------------------------------------------------------

loc_F9F38:                              ; CODE XREF: CheckPlayfieldCollisions+8D2↑j
                move.l  d2,d0
                asr.l   #4,d0
                move.l  d2,d1
                asr.l   #2,d1
                add.l   d1,d0
                add.l   d5,d0

loc_F9F44:                              ; CODE XREF: CheckPlayfieldCollisions+8E0↑j
                moveq   #$10,d1
                asr.l   d1,d0
                move.l  d0,d5
                moveq   #$B,d0
                cmp.l   d5,d0
                blt.w   loc_F9FEA
                move.l  d6,d0
                asr.l   #8,d0
                move.l  $E(a2),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  $A(a2),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d7
                tst.l   d7
                blt.s   loc_F9FEA
                tst.l   d5
                bne.s   loc_F9F82
                moveq   #1,d5

loc_F9F82:                              ; CODE XREF: CheckPlayfieldCollisions+928↑j
                move.l  d5,d0
                move.l  d5,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d3,d0
                asr.l   #8,d0
                move.l  d7,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d2
                move.l  d5,d0
                move.l  d5,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d6,d0
                asr.l   #8,d0
                move.l  d7,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d3
                move.l  d2,d0
                add.l   d0,d0
                move.l  d2,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$A(a2)
                move.l  d3,d0
                add.l   d0,d0
                move.l  d3,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$E(a2)
                clr.w   $12(a2)

loc_F9FEA:                              ; CODE XREF: CheckPlayfieldCollisions+8F8↑j
                                        ; CheckPlayfieldCollisions+924↑j
                addq.l  #8,a3
                addq.l  #1,d4
                moveq   #$E,d0
                cmp.l   d4,d0
                bhi.w   loc_F9F00

loc_F9FF6:                              ; CODE XREF: CheckPlayfieldCollisions+16↑j
                                        ; CheckPlayfieldCollisions+632↑j ...
                movem.l var_34(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function CheckPlayfieldCollisions


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

DoCreatureCollisions:                              ; CODE XREF: RunUpdate_BonusStage+236C↓p

var_34          = -$34
var_C           = -$C
var_8           = -8
var_4           = -4
var_2           = -2

                link    a6,#-$C
                movem.l d2-d7/a2-a5,-(sp)
                clr.w   var_2(a6)
                movea.l #s_bonus_stage_things,a5
                bra.w   loc_FA22E
; ---------------------------------------------------------------------------

loc_FA016:                              ; CODE XREF: DoCreatureCollisions+23A↓j
                movea.l a5,a2
                tst.w   (a2)
                blt.w   loc_FA226
                move.w  var_2(a6),d0
                addq.w  #1,d0
                move.w  d0,var_4(a6)
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things,a0
                lea     (a0,d0.w),a0
                movea.l a0,a4
                bra.w   loc_FA208
; ---------------------------------------------------------------------------

loc_FA040:                              ; CODE XREF: DoCreatureCollisions+214↓j
                movea.l a4,a3
                tst.w   (a3)
                blt.w   loc_FA200
                move.l  2(a3),d7
                sub.l   2(a2),d7
                tst.l   d7
                bge.s   loc_FA05A
                move.l  d7,d4
                neg.l   d4
                bra.s   loc_FA05C
; ---------------------------------------------------------------------------

loc_FA05A:                              ; CODE XREF: DoCreatureCollisions+52↑j
                move.l  d7,d4

loc_FA05C:                              ; CODE XREF: DoCreatureCollisions+58↑j
                move.l  6(a3),d6
                sub.l   6(a2),d6
                tst.l   d6
                bge.s   loc_FA06E
                move.l  d6,d3
                neg.l   d3
                bra.s   loc_FA070
; ---------------------------------------------------------------------------

loc_FA06E:                              ; CODE XREF: DoCreatureCollisions+66↑j
                move.l  d6,d3

loc_FA070:                              ; CODE XREF: DoCreatureCollisions+6C↑j
                cmp.l   d3,d4
                ble.s   loc_FA082
                move.l  d3,d5
                asr.l   #4,d5
                move.l  d3,d0
                asr.l   #2,d0
                add.l   d0,d5
                add.l   d4,d5
                bra.s   loc_FA08E
; ---------------------------------------------------------------------------

loc_FA082:                              ; CODE XREF: DoCreatureCollisions+72↑j
                move.l  d4,d5
                asr.l   #4,d5
                move.l  d4,d0
                asr.l   #2,d0
                add.l   d0,d5
                add.l   d3,d5

loc_FA08E:                              ; CODE XREF: DoCreatureCollisions+80↑j
                moveq   #$10,d0
                asr.l   d0,d5
                moveq   #$16,d0
                cmp.l   d5,d0
                blt.w   loc_FA200
                move.l  $A(a2),d0
                add.l   $A(a3),d0
                bge.s   loc_FA0A6
                addq.l  #1,d0

loc_FA0A6:                              ; CODE XREF: DoCreatureCollisions+A2↑j
                asr.l   #1,d0
                move.l  d0,d4
                move.l  $E(a2),d0
                add.l   $E(a3),d0
                bge.s   loc_FA0B6
                addq.l  #1,d0

loc_FA0B6:                              ; CODE XREF: DoCreatureCollisions+B2↑j
                asr.l   #1,d0
                move.l  d0,d3
                move.l  $A(a2),d0
                sub.l   d4,d0
                move.l  d0,var_8(a6)
                move.l  $E(a2),d2
                sub.l   d3,d2
                move.l  $A(a3),d0
                sub.l   d4,d0
                move.l  d0,d4
                move.l  $E(a3),d0
                sub.l   d3,d0
                move.l  d0,d3
                move.l  d6,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d7,d0
                asr.l   #8,d0
                move.l  var_8(a6),d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d2
                tst.l   d2
                blt.w   loc_FA200
                tst.l   d5
                bne.s   loc_FA10A
                moveq   #1,d5

loc_FA10A:                              ; CODE XREF: DoCreatureCollisions+106↑j
                move.l  d5,d0
                move.l  d5,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d7,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,var_C(a6)
                move.l  d5,d0
                move.l  d5,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d6,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  (sp)+,d1
                jsr     Math_Divide
                move.l  d0,d2
                move.l  var_C(a6),d0
                add.l   d0,d0
                move.l  var_C(a6),d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$A(a2)
                move.l  d2,d0
                add.l   d0,d0
                move.l  d2,d1
                asr.l   #4,d1
                sub.l   d1,d0
                sub.l   d0,$E(a2)
                clr.w   $12(a2)
                move.l  d6,d0
                neg.l   d0
                asr.l   #8,d0
                move.l  d3,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  d0,-(sp)
                move.l  d7,d0
                neg.l   d0
                asr.l   #8,d0
                move.l  d4,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                add.l   (sp)+,d0
                move.l  d0,d2
                tst.l   d2
                blt.s   loc_FA200
                move.l  d7,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  #$1E4,d1
                jsr     Math_Divide
                move.l  d0,var_C(a6)
                move.l  d6,d0
                asr.l   #8,d0
                move.l  d2,d1
                asr.l   #8,d1
                jsr     Math_Multiply_u32
                move.l  #$1E4,d1
                jsr     Math_Divide
                move.l  d0,d2
                move.l  var_C(a6),d0
                add.l   d0,d0
                move.l  var_C(a6),d1
                asr.l   #4,d1
                sub.l   d1,d0
                add.l   d0,$A(a3)
                move.l  d2,d0
                add.l   d0,d0
                move.l  d2,d1
                asr.l   #4,d1
                sub.l   d1,d0
                add.l   d0,$E(a3)
                clr.w   $12(a3)

loc_FA200:                              ; CODE XREF: DoCreatureCollisions+44↑j
                                        ; DoCreatureCollisions+96↑j ...
                moveq   #$1C,d0
                adda.l  d0,a4
                addq.w  #1,var_4(a6)

loc_FA208:                              ; CODE XREF: DoCreatureCollisions+3C↑j
                move.w  var_4(a6),d0
                ext.l   d0
                cmp.l   (s_bonus_stage_ball_count).l,d0
                blt.w   loc_FA040
                move.l  a2,-(sp)
                bsr.w   CheckPlayfieldCollisions
                move.l  a2,-(sp)
                bsr.w   CheckOtherCollisions
                addq.l  #8,sp

loc_FA226:                              ; CODE XREF: DoCreatureCollisions+1A↑j
                moveq   #$1C,d0
                adda.l  d0,a5
                addq.w  #1,var_2(a6)

loc_FA22E:                              ; CODE XREF: DoCreatureCollisions+12↑j
                move.w  var_2(a6),d0
                ext.l   d0
                cmp.l   (s_bonus_stage_ball_count).l,d0
                blt.w   loc_FA016
                movem.l var_34(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function DoCreatureCollisions


