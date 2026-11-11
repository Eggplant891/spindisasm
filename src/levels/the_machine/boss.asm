; ---------------------------------------------------------------------------
; The Machine: TheMachine_BossRoomExploding_Begin, RunBossDestruction_TheMachine, CollisionResponse_SomeObjInTheMachine
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


TheMachine_BossRoomExploding_Begin:                              ; CODE XREF: Level_SetState:SetGameState_BOSS_ROOM_EXPLODING_LEVEL_THE_MACHINE↑p
                movem.l d2/a2,-(sp)
                clr.w   ($FFAD1E).l
                clr.w   ($FF5234).l
                clr.w   ($FF783A).l
                movea.l #s_animated_game_object_array,a2
                clr.w   d2

loc_F0DF4:                              ; CODE XREF: TheMachine_BossRoomExploding_Begin+5E↓j
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                move.l  (a0,d0.w),d0
                cmp.l   a2,d0
                beq.s   loc_F0E2A
                clr.b   $2A(a2)
                clr.b   $2B(a2)
                move.w  $24(a2),d0
                andi.w  #$2000,d0
                beq.s   loc_F0E2A
                ori.w   #$8000,$24(a2)

loc_F0E2A:                              ; CODE XREF: TheMachine_BossRoomExploding_Begin+3A↑j
                                        ; TheMachine_BossRoomExploding_Begin+4C↑j
                addq.w  #1,d2
                moveq   #$40,d0 ; '@'
                adda.l  d0,a2
                cmpi.w  #$100,d2        ; Num Animations to tick TheMachine_LevelCompleted
                blt.s   loc_F0DF4
                pea     (off_C8).w
                pea     (off_B8).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $C(sp),sp
                move.b  #1,(s_level_completion_in_progress).l
                movem.l (sp)+,d2/a2
                rts
; End of function TheMachine_BossRoomExploding_Begin


; =============== S U B R O U T I N E =======================================


RunBossDestruction_TheMachine:                              ; CODE XREF: Application_MainLoop:BossRoomExploding_TheMachine↑p
                movem.l d2-d4/a2-a5,-(sp)
                movea.l #s_level_data_load_status_flags,a4
                movea.l #$FF783A,a5
                addq.w  #1,($FFAD1E).l
                cmpi.w  #$12C,($FFAD1E).l
                bge.w   loc_F1056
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
                bne.w   loc_F0FD2
                pea     ($D8).w
                pea     ($88).w
                jsr     Util_RandomInRange
                move.w  d0,d3
                pea     ($318).w
                pea     (InitialVDPRegisterSettings).w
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
                addi.w  #-$2000,d4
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
                beq.s   loc_F0F40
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

loc_F0F40:                              ; CODE XREF: RunBossDestruction_TheMachine+B0↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                clr.l   (a3)
                pea     (off_C11B0).l
                move.l  a3,-(sp)
                jsr     InitialiseAnimationOnGameObject
                tst.w   d0
                beq.s   loc_F0F88
                movea.l (a3),a2
                move.w  #$20,$36(a2) ; ' '
                move.w  #$20,$38(a2) ; ' '
                move.w  d2,8(a2)
                move.w  d3,d0
                addi.w  #$10,d0
                move.w  d0,$A(a2)
                move.b  #1,8(a3)
                jsr     Util_rand
                andi.b  #1,d0
                move.b  d0,9(a3)

loc_F0F88:                              ; CODE XREF: RunBossDestruction_TheMachine+FC↑j
                addq.w  #2,($FF5234).l
                move.w  ($FF5234).l,d0
                cmpi.w  #$FA,d0
                blt.s   loc_F0FA6
                clr.w   ($FF5234).l
                move.w  #$FA,(a5)
                bra.s   loc_F0FB2
; ---------------------------------------------------------------------------

loc_F0FA6:                              ; CODE XREF: RunBossDestruction_TheMachine+13E↑j
                cmpi.w  #$FA,(a5)
                bge.s   loc_F0FB2
                move.w  ($FF5234).l,(a5)

loc_F0FB2:                              ; CODE XREF: RunBossDestruction_TheMachine+14A↑j
                                        ; RunBossDestruction_TheMachine+150↑j
                move.w  (a4),d2
                clr.w   (a4)
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     SetVRAMWriteAddr
                lea     $C(sp),sp
                move.w  (a4),($C00000).l
                move.w  d2,(a4)
                addq.w  #6,($FFF1EA).l

loc_F0FD2:                              ; CODE XREF: RunBossDestruction_TheMachine+42↑j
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
                bra.s   loc_F1050
; ---------------------------------------------------------------------------

loc_F0FEC:                              ; CODE XREF: RunBossDestruction_TheMachine+1F8↓j
                tst.b   8(a2)
                beq.s   loc_F104A
                tst.l   (a2)
                beq.s   loc_F104A
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d3
                ext.w   d3
                tst.b   9(a2)
                beq.s   loc_F1010
                move.w  d3,d0
                bra.s   loc_F1014
; ---------------------------------------------------------------------------

loc_F1010:                              ; CODE XREF: RunBossDestruction_TheMachine+1B0↑j
                move.w  d3,d0
                neg.w   d0

loc_F1014:                              ; CODE XREF: RunBossDestruction_TheMachine+1B4↑j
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
                blt.s   loc_F104A
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                clr.b   8(a2)

loc_F104A:                              ; CODE XREF: RunBossDestruction_TheMachine+196↑j
                                        ; RunBossDestruction_TheMachine+19A↑j ...
                moveq   #$44,d0 ; 'D'
                adda.l  d0,a2
                addq.w  #2,d2

loc_F1050:                              ; CODE XREF: RunBossDestruction_TheMachine+190↑j
                cmp.w   (a5),d2
                blt.s   loc_F0FEC
                bra.s   loc_F1062
; ---------------------------------------------------------------------------

loc_F1056:                              ; CODE XREF: RunBossDestruction_TheMachine+1E↑j
                pea     (5).w
                jsr     Level_SetState
                addq.l  #4,sp

loc_F1062:                              ; CODE XREF: RunBossDestruction_TheMachine+1FA↑j
                movem.l (sp)+,d2-d4/a2-a5
                rts
; End of function RunBossDestruction_TheMachine


; =============== S U B R O U T I N E =======================================


CollisionResponse_SomeObjInTheMachine:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+1044↑p
                                        ; RunCollisionAndLogic_TheMachine+1342↑p

arg_0           =  4

                movea.l arg_0(sp),a1
                tst.l   8(a1)
                beq.s   locret_F10C0
                movea.l 8(a1),a0
                move.w  8(a0),d0
                andi.w  #$800,d0
                beq.s   locret_F10C0
                movea.l 8(a1),a0
                cmpi.w  #$35,$A(a0) ; '5'
                beq.s   loc_F1098
                movea.l 8(a1),a0
                cmpi.w  #$38,$A(a0) ; '8'
                bne.s   loc_F10A0

loc_F1098:                              ; CODE XREF: CollisionResponse_SomeObjInTheMachine+22↑j
                move.w  #$78,($FFEDA4).l ; 'x'

loc_F10A0:                              ; CODE XREF: CollisionResponse_SomeObjInTheMachine+2E↑j
                movea.l 8(a1),a0
                cmpi.w  #$36,$A(a0) ; '6'
                beq.s   loc_F10B8
                movea.l 8(a1),a0
                cmpi.w  #$39,$A(a0) ; '9'
                bne.s   locret_F10C0

loc_F10B8:                              ; CODE XREF: CollisionResponse_SomeObjInTheMachine+42↑j
                move.w  #$1E,($FFEDA4).l

locret_F10C0:                           ; CODE XREF: CollisionResponse_SomeObjInTheMachine+8↑j
                                        ; CollisionResponse_SomeObjInTheMachine+16↑j ...
                rts
; End of function CollisionResponse_SomeObjInTheMachine
