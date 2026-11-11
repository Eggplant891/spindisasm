; ---------------------------------------------------------------------------
; Options configuration reset (ResetOptionsConfig)
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


ResetOptionsConfig:                              ; CODE XREF: Application_MainLoop+3A↑p
                movem.l d2-d3/a2-a3,-(sp)
                move.b  #1,(s_number_of_players_playing).l
                move.b  #1,(s_music_enabled).l
                clr.b   (s_flipper_controls_mode).l
                move.w  #$E,(s_flipper_force_value).l
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                add.l   d0,d0
                add.l   d1,d0
                add.l   d0,d0
                move.l  d0,d3
                movea.l #dword_D3CEC,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                movea.l #$FFF8DA,a0
                lea     (a0,d3.w),a2

loc_FED64:                              ; CODE XREF: ResetOptionsConfig+5A↓j
                movea.l a3,a0
                movea.l a2,a1
                move.l  (a0)+,(a1)+
                move.w  (a0)+,(a1)+
                addq.l  #6,a2
                addq.l  #6,a3
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_FED64
                movem.l (sp)+,d2-d3/a2-a3
                rts
; End of function ResetOptionsConfig
