; ---------------------------------------------------------------------------
; Showdown: ShowdownIntroCutscene_CleanupTileInstances
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


ShowdownIntroCutscene_CleanupTileInstances:                              ; CODE XREF: Cutscene_RobotnikEscape+11A↑p
                                        ; Cutscene_RobotnikFallsIntoMountMobius+22C↑p
                movem.l d2/a2-a3,-(sp)
                movea.l #$FF60D4,a3
                moveq   #0,d2
                movea.l #$FF02C8,a2

loc_F5696:                              ; CODE XREF: ShowdownIntroCutscene_CleanupTileInstances+28↓j
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                addq.l  #4,sp
                addq.l  #8,a2
                addq.l  #1,d2
                moveq   #$C,d0
                cmp.l   d2,d0
                bgt.s   loc_F5696
                moveq   #0,d2
                movea.l a3,a2

loc_F56B2:                              ; CODE XREF: ShowdownIntroCutscene_CleanupTileInstances+44↓j
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                addq.l  #4,sp
                addq.l  #8,a2
                addq.l  #1,d2
                moveq   #$A,d0
                cmp.l   d2,d0
                bgt.s   loc_F56B2
                movem.l (sp)+,d2/a2-a3
                rts
; End of function ShowdownIntroCutscene_CleanupTileInstances
