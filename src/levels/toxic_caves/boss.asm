; ---------------------------------------------------------------------------
; Toxic Caves: ToxicCaves_BossRoomExploding_Begin, RunBossDestruction_ToxicCaves
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


ToxicCaves_BossRoomExploding_Begin:                              ; CODE XREF: Level_SetState:SetGameState_BOSS_ROOM_EXPLODING_LEVEL_TOXIC_CAVES↑p
                movem.l d2/a2,-(sp)
                clr.w   ($FFAD1E).l
                clr.w   ($FF5234).l
                clr.w   ($FF783A).l
                movea.l #s_animated_game_object_array,a2
                clr.w   d2

loc_E99F0:                              ; CODE XREF: ToxicCaves_BossRoomExploding_Begin+5E↓j
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                move.l  (a0,d0.w),d0
                cmp.l   a2,d0
                beq.s   loc_E9A26
                clr.b   $2A(a2)
                clr.b   $2B(a2)
                move.w  $24(a2),d0
                andi.w  #$2000,d0
                beq.s   loc_E9A26
                ori.w   #$8000,$24(a2)

loc_E9A26:                              ; CODE XREF: ToxicCaves_BossRoomExploding_Begin+3A↑j
                                        ; ToxicCaves_BossRoomExploding_Begin+4C↑j
                addq.w  #1,d2
                moveq   #$40,d0 ; '@'
                adda.l  d0,a2
                cmpi.w  #$100,d2        ; Num Animations to tick in ToxicCaves_LevelCompleted
                blt.s   loc_E99F0
                pea     (off_C8).w
                pea     (off_B8).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $C(sp),sp
                move.b  #1,(s_level_completion_in_progress).l
                movem.l (sp)+,d2/a2
                rts
; End of function ToxicCaves_BossRoomExploding_Begin


; =============== S U B R O U T I N E =======================================


RunBossDestruction_ToxicCaves:                              ; CODE XREF: Application_MainLoop:BossRoomExploding_ToxicCaves↑p
                movem.l d2-d4/a2-a5,-(sp)
                movea.l #s_level_data_load_status_flags,a4
                movea.l #SetVRAMWriteAddr,a5
                addq.w  #1,($FFAD1E).l
                cmpi.w  #$12C,($FFAD1E).l       ; Time until explosion ends and triggers end level sequence
                bge.w   loc_E9C8C               ; This does not control when the particles stop spawning
                moveq   #0,d0
                move.w  ($FFAD1E).l,d0
                moveq   #$1E,d1
                jsr     Math_Divide
                moveq   #9,d1
                sub.w   d0,d1
                move.l  d1,-(sp)
                jsr     Util_RandomMod
                addq.l  #4,sp
                tst.w   d0
                bne.w   loc_E9C04
                pea     (off_C8).w
                pea     (off_98).w
                jsr     Util_RandomInRange
                move.w  d0,d3
                pea     (unk_2D0).w
                pea     (loc_230).w
                jsr     Util_RandomInRange
                move.w  d0,d2
                move.w  d3,d4
                ext.l   d4
                asr.l   #3,d4
                lsl.w   #7,d4
                move.w  d2,d0
                ext.l   d0
                asr.l   #3,d0
                add.w   d0,d0
                add.w   d0,d4
                andi.w  #$FFF,d4
                addi.w  #-$4000,d4
                move.w  ($FF5234).l,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a3
                clr.l   (a3)
                pea     (off_C0DB4).l
                move.l  a3,-(sp)
                jsr     InitialiseAnimationOnGameObject
                lea     $18(sp),sp
                tst.w   d0
                beq.s   loc_E9B3C
                movea.l (a3),a2
                move.w  #$30,$36(a2) ; '0'
                move.w  #$30,$38(a2) ; '0'
                move.w  d2,8(a2)
                move.w  d3,d0
                addi.w  #$18,d0
                move.w  d0,$A(a2)
                pea     (off_64).w
                pea     ($F).w
                jsr     Util_RandomInRange
                addq.l  #8,sp
                movea.l $3A(a2),a0
                move.w  d0,4(a0)

loc_E9B3C:                              ; CODE XREF: RunBossDestruction_ToxicCaves+B0↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                clr.l   (a3)
                pea     (off_C1000).l
                move.l  a3,-(sp)
                jsr     InitialiseAnimationOnGameObject
                tst.w   d0
                beq.s   loc_E9B84
                movea.l (a3),a2
                move.w  #$18,$36(a2)
                move.w  #$20,$38(a2) ; ' '
                move.w  d2,8(a2)
                move.w  d3,d0
                addi.w  #$10,d0
                move.w  d0,$A(a2)
                move.b  #1,8(a3)
                jsr     Util_rand
                andi.b  #1,d0
                move.b  d0,9(a3)

loc_E9B84:                              ; CODE XREF: RunBossDestruction_ToxicCaves+FC↑j
                addq.w  #2,($FF5234).l
                move.w  ($FF5234).l,d0
                cmpi.w  #$FA,d0
                blt.s   loc_E9BA6
                clr.w   ($FF5234).l
                move.w  #$FA,($FF783A).l
                bra.s   loc_E9BBA
; ---------------------------------------------------------------------------

loc_E9BA6:                              ; CODE XREF: RunBossDestruction_ToxicCaves+13E↑j
                cmpi.w  #$FA,($FF783A).l
                bge.s   loc_E9BBA
                move.w  ($FF5234).l,($FF783A).l

loc_E9BBA:                              ; CODE XREF: RunBossDestruction_ToxicCaves+14E↑j
                                        ; RunBossDestruction_ToxicCaves+158↑j
                move.w  (a4),d2
                clr.w   (a4)
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     (a5)
                move.w  (a4),($C00000).l
                move.w  d4,d0
                addq.w  #2,d0
                move.l  d0,-(sp)
                jsr     (a5)
                move.w  (a4),($C00000).l
                move.w  d4,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                jsr     (a5)
                move.w  (a4),($C00000).l
                move.w  d4,d0
                addi.w  #$82,d0
                move.l  d0,-(sp)
                jsr     (a5)
                lea     $18(sp),sp
                move.w  (a4),($C00000).l
                move.w  d2,(a4)
                addq.w  #6,($FFF1EA).l

loc_E9C04:                              ; CODE XREF: RunBossDestruction_ToxicCaves+42↑j
                moveq   #1,d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a2
                bra.s   loc_E9C82
; ---------------------------------------------------------------------------

loc_E9C1E:                              ; CODE XREF: RunBossDestruction_ToxicCaves+232↓j
                tst.b   8(a2)
                beq.s   loc_E9C7C
                tst.l   (a2)
                beq.s   loc_E9C7C
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d3
                ext.w   d3
                tst.b   9(a2)
                beq.s   loc_E9C42
                move.w  d3,d0
                bra.s   loc_E9C46
; ---------------------------------------------------------------------------

loc_E9C42:                              ; CODE XREF: RunBossDestruction_ToxicCaves+1E6↑j
                move.w  d3,d0
                neg.w   d0

loc_E9C46:                              ; CODE XREF: RunBossDestruction_ToxicCaves+1EA↑j
                movea.l (a2),a0
                add.w   d0,8(a0)
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                movea.l (a2),a0
                add.w   d0,$A(a0)
                addq.w  #1,$C(a2)
                cmpi.w  #$32,$C(a2) ; '2'
                blt.s   loc_E9C7C
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                clr.b   8(a2)

loc_E9C7C:                              ; CODE XREF: RunBossDestruction_ToxicCaves+1CC↑j
                                        ; RunBossDestruction_ToxicCaves+1D0↑j ...
                moveq   #$44,d0 ; 'D'
                adda.l  d0,a2
                addq.w  #2,d2

loc_E9C82:                              ; CODE XREF: RunBossDestruction_ToxicCaves+1C6↑j
                cmp.w   ($FF783A).l,d2
                blt.s   loc_E9C1E
                bra.s   loc_E9C98
; ---------------------------------------------------------------------------

loc_E9C8C:                              ; CODE XREF: RunBossDestruction_ToxicCaves+1E↑j
                pea     (5).w
                jsr     Level_SetState
                addq.l  #4,sp

loc_E9C98:                              ; CODE XREF: RunBossDestruction_ToxicCaves+234↑j
                movem.l (sp)+,d2-d4/a2-a5
                rts
; End of function RunBossDestruction_ToxicCaves
