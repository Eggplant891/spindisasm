; ---------------------------------------------------------------------------
; Lava Powerhouse: LavaPowerhouse_BossRoomExploding_Begin
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


LavaPowerhouse_BossRoomExploding_Begin:                              ; CODE XREF: Level_SetState:SetGameState_BOSS_ROOM_EXPLODING_LEVEL_LAVA_POWERHOUSE↑p
                movem.l d2/a2-a3,-(sp)
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                pea     ($FF7D14).l
                bsr.w   LavaPowerhouse_ActivateHipAndHop_Question
                clr.w   ($FFAD1E).l
                clr.w   ($FF5234).l
                clr.w   ($FF783A).l
                movea.l #s_animated_game_object_array,a2
                clr.w   d2

loc_E4B0A:                              ; CODE XREF: LavaPowerhouse_BossRoomExploding_Begin+6A↓j
                cmpa.l  (a3),a2
                beq.s   loc_E4B26
                clr.b   $2A(a2)
                clr.b   $2B(a2)
                move.w  $24(a2),d0
                andi.w  #$2000,d0
                beq.s   loc_E4B26
                ori.w   #$8000,$24(a2)

loc_E4B26:                              ; CODE XREF: LavaPowerhouse_BossRoomExploding_Begin+46↑j
                                        ; LavaPowerhouse_BossRoomExploding_Begin+58↑j
                addq.w  #1,d2
                moveq   #$40,d0 ; '@'
                adda.l  d0,a2
                cmpi.w  #$100,d2        ; Num Animations to tick in LavaPowerhouse_LevelCompleted
                blt.s   loc_E4B0A
                move.w  #$110,$28(a3)
                pea     (off_C8).w
                pea     ($D6).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                move.l  a3,-(sp)
                jsr     Player_UpdateSignedPosValues
                lea     $14(sp),sp
                move.b  #1,(s_level_completion_in_progress).l
                movem.l (sp)+,d2/a2-a3
                rts
; End of function LavaPowerhouse_BossRoomExploding_Begin
