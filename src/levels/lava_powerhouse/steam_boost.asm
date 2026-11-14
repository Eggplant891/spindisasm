; ---------------------------------------------------------------------------
; Lava Powerhouse: LavaPowerhouse_SteamArena_SteamBoost, sub_E510A
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


LavaPowerhouse_SteamArena_SteamBoost:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+474↓p
                                        ; PlayerCollidesWithObjectInFF589C_LavaPowerhouse+1E4↓p

arg_0           =  4

                movem.l a2-a3,-(sp)
                movea.l 8+arg_0(sp),a3
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                cmpi.b  #$A,$D(a2)
                beq.s   loc_E5104
                move.w  #$180A,$C(a2)
                pea     (off_14).w
                pea     (off_C).w
                jsr     SetPlayerAnimation
                move.w  #$1E,(s_global_timer_countdown).l
                clr.l   $1E(a2)
                move.l  #$FFF48000,$22(a2)
                move.b  #1,8(a3)
                pea     ($66).w
                jsr     GEMS_StartSound
                lea     $C(sp),sp

loc_E5104:                              ; CODE XREF: LavaPowerhouse_SteamArena_SteamBoost+2A↑j
                movem.l (sp)+,a2-a3
                rts
; End of function LavaPowerhouse_SteamArena_SteamBoost


; =============== S U B R O U T I N E =======================================


sub_E510A:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+4B4↓p
                                        ; PlayerCollidesWithObjectInFF589C_LavaPowerhouse+13A↓p

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                pea     (2).w
                pea     (off_C).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     ($7D).w
                jsr     GEMS_StartSound
                lea     $10(sp),sp
                move.l  a2,($FF74E0).l
                movea.l (sp)+,a2
                rts
; End of function sub_E510A
