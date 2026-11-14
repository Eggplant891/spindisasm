; Game-side sound helpers that wrap the GEMS driver (src/GEMS.asm)

; =============== S U B R O U T I N E =======================================


; Segapede name: StartSound (called 52 times from COLLIDE.C, first at line 192; not defined in the Segapede source)
GEMS_StartSound:                               ; CODE XREF: AwardScore+DE↑p
                                        ; RunLevelIntro+19E↑p ...

arg_0           =  4

                move.l  d2,-(sp)
                move.l  4+arg_0(sp),d2
                tst.b   (s_can_play_audio).l
                beq.s   loc_D5628
                move.w  d2,d0
                move.l  d0,-(sp)
                jsr     GEMS_StartSong
                addq.l  #4,sp

loc_D5628:                              ; CODE XREF: GEMS_StartSound+C↑j
                move.l  (sp)+,d2
                rts
; End of function GEMS_StartSound


; =============== S U B R O U T I N E =======================================


GEMS_PlayAudio:                              ; CODE XREF: Application_StartLevelForCurrentPlayer+246↑p
                                        ; LoadLevelTileData+158↑p ...

arg_0           =  4

                move.l  d2,-(sp)
                move.l  4+arg_0(sp),d2
                tst.b   (s_can_play_audio).l
                beq.s   loc_D565A
                tst.b   (s_music_enabled).l
                beq.s   loc_D565A
                jsr     GEMS_PlayAudioOnceThenClearQueuedAudio(pc)
                nop
                move.w  d2,d0
                move.l  d0,-(sp)
                jsr     GEMS_StartSong
                addq.l  #4,sp
                move.w  d2,($FF548E).l

loc_D565A:                              ; CODE XREF: GEMS_PlayAudio+C↑j
                                        ; GEMS_PlayAudio+14↑j
                move.l  (sp)+,d2
                rts
; End of function GEMS_PlayAudio


; =============== S U B R O U T I N E =======================================


GEMS_PlayAudioOnceThenClearQueuedAudio:                              ; CODE XREF: GEMS_PlayAudio+16↑p
                move.l  a2,-(sp)
                movea.l #$FF548E,a2
                tst.w   (a2)
                blt.s   loc_D567A
                move.w  (a2),d0
                move.l  d0,-(sp)
                jsr     GEMS_StopSong
                addq.l  #4,sp
                move.w  #$FFFF,(a2)

loc_D567A:                              ; CODE XREF: GEMS_PlayAudioOnceThenClearQueuedAudio+A↑j
                movea.l (sp)+,a2
                rts
; End of function GEMS_PlayAudioOnceThenClearQueuedAudio


; =============== S U B R O U T I N E =======================================


GEMS_PlayJingle:                              ; CODE XREF: AwardScore+D4↑p
                                        ; PlayPlayerVictoryAnimation+60↑p ...

arg_0           =  4

                move.l  d2,-(sp)
                move.l  4+arg_0(sp),d2
                tst.b   (s_can_play_audio).l
                beq.s   loc_D56A4
                jsr     GEMS_SendJingleToZ80(pc)
                nop
                move.w  d2,d0
                move.l  d0,-(sp)
                jsr     GEMS_StartSong
                addq.l  #4,sp
                move.w  d2,(s_current_jingle_playing).l

loc_D56A4:                              ; CODE XREF: GEMS_PlayJingle+C↑j
                move.l  (sp)+,d2
                rts
; End of function GEMS_PlayJingle


; =============== S U B R O U T I N E =======================================


GEMS_SendJingleToZ80:                              ; CODE XREF: GEMS_PlayJingle+E↑p
                move.l  a2,-(sp)
                movea.l #s_current_jingle_playing,a2
                tst.w   (a2)
                blt.s   loc_D56C4
                move.w  (a2),d0
                move.l  d0,-(sp)
                jsr     GEMS_StopSong
                addq.l  #4,sp
                move.w  #$FFFF,(a2)

loc_D56C4:                              ; CODE XREF: GEMS_SendJingleToZ80+A↑j
                movea.l (sp)+,a2
                rts
; End of function GEMS_SendJingleToZ80


; =============== S U B R O U T I N E =======================================


GEMS_MuteAllSounds:                              ; CODE XREF: Application_GoToBonusStage:loc_D3F96↑p
                                        ; Application_StartLevelForCurrentPlayer+10↑p ...
                jsr     GEMS_StopAll
                move.w  #$FFFF,($FF548E).l
                move.w  #$FFFF,(s_current_jingle_playing).l
                rts
; End of function GEMS_MuteAllSounds
