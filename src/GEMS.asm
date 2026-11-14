; =============== S U B R O U T I N E =======================================

GEMS:
; Segapede ASM/GEMS.ASM line 96: _gemsdmastart
GEMS_DmaStart:
                move    sr,-(sp)
                ori     #$700,sr

loc_F5FAC:                              ; CODE XREF: GEMS_DmaStart+38↓j
                move.w  #$100,($A11100).l

loc_F5FB4:                              ; CODE XREF: GEMS_DmaStart+16↓j
                btst    #0,($A11100).l
                bne.s   loc_F5FB4
                move.b  #1,($A01B20).l
                move.b  ($A01B21).l,d0
                move.w  #0,($A11100).l
                tst.b   d0
                beq.s   loc_F5FE0
                moveq   #$44,d0 ; 'D'

loc_F5FDA:                              ; CODE XREF: GEMS_DmaStart:loc_F5FDA↓j
                dbf     d0,loc_F5FDA
                bra.s   loc_F5FAC
; ---------------------------------------------------------------------------

loc_F5FE0:                              ; CODE XREF: GEMS_DmaStart+30↑j
                move    (sp)+,sr
                rts
; End of function GEMS_DmaStart


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 126: _gemsdmaend
GEMS_DmaEnd:
                move    sr,-(sp)
                ori     #$700,sr
                jsr     GEMS_HoldZ80(pc)
                move.b  #0,($A01B20).l
                jsr     GEMS_ReleaseZ80(pc)
                move    (sp)+,sr
                rts
; End of function GEMS_DmaEnd


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 142: _gemsholdz80
GEMS_HoldZ80:                         ; CODE XREF: GEMS_DmaEnd+6↑p
                                        ; GEMS_LoadZ80+10↓p ...
                move.w  #$100,($A11100).l

loc_F6006:                              ; CODE XREF: GEMS_HoldZ80+10↓j
                btst    #0,($A11100).l
                bne.s   loc_F6006
                rts
; End of function GEMS_HoldZ80


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 154: _gemsreleasez80
GEMS_ReleaseZ80:                       ; CODE XREF: GEMS_DmaEnd+12↑p
                                        ; GEMS_ReadMBox+1A↓p
                move.w  #0,($A11100).l
                rts
; End of function GEMS_ReleaseZ80


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 164: _gemsloadz80
GEMS_LoadZ80:                    ; CODE XREF: GEMS_Init+4↓p
                move.l  a1,-(sp)
                move    sr,-(sp)
                ori     #$700,sr
                move.w  #$100,($A11200).l
                jsr     GEMS_HoldZ80(pc)
                lea     (rom_GEMS_Driver).l,a0
                lea     (rom_GEMS_Instruments).l,a1
                move.l  a1,d0
                sub.l   a0,d0
                subq.w  #1,d0
                lea     ($A00000).l,a1

loc_F6048:                              ; CODE XREF: GEMS_LoadZ80+2E↓j
                move.b  (a0)+,(a1)+
                dbf     d0,loc_F6048

loc_F604E:                              ; CODE XREF: GEMS_LoadZ80+3C↓j
                move.b  #0,(a1)+
                cmpa.l  #$A02000,a1
                bne.s   loc_F604E
                move    (sp)+,sr
                movea.l (sp)+,a1
                rts
; End of function GEMS_LoadZ80


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 193: _gemsstartz80
GEMS_StartZ80:                              ; CODE XREF: GEMS_Init+8↓p
                move    sr,-(sp)
                ori     #$700,sr
                move.w  #0,($A11200).l
                moveq   #$F,d0

loc_F6070:                              ; CODE XREF: GEMS_StartZ80+12↓j
                subq.l  #1,d0
                bne.s   loc_F6070
                move.w  #0,($A11100).l
                move.w  #$100,($A11200).l
                move    (sp)+,sr
                rts
; End of function GEMS_StartZ80


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 215: stdsetup
GEMS_StdSetup:                        ; CODE XREF: GEMS_PutCByte↓p
                                        ; GEMS_PutPtr↓p ...
                movea.l (sp)+,a0
                link    a6,#0
                movem.l d1/a1,-(sp)
                move    sr,-(sp)
                move.l  a0,-(sp)
                lea     ($A00036).l,a0
                lea     ($A01B40).l,a1
                ori     #$700,sr
                move.w  #$100,($A11100).l

loc_F60AE:                              ; CODE XREF: GEMS_StdSetup+2E↓j
                btst    #0,($A11100).l
                bne.s   loc_F60AE
                move.b  (a0),d1
                ext.w   d1
                rts
; End of function GEMS_StdSetup

; ---------------------------------------------------------------------------
; START OF FUNCTION CHUNK FOR GEMS_PutCByte

; Segapede ASM/GEMS.ASM line 240: stdcleanup
GEMS_StdCleanup:                        ; CODE XREF: GEMS_PutCByte+C↓j
                                        ; GEMS_PutPtr+18↓j ...
                move.w  #0,($A11100).l
                move    (sp)+,sr
                movem.l (sp)+,d1/a1
                unlk    a6
                rts
; END OF FUNCTION CHUNK FOR GEMS_PutCByte

; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 254: stdcmdwrite
GEMS_StdCmdWrite:                       ; CODE XREF: GEMS_StartSong:GEMS_Com1Arg↓p
                                        ; GEMS_PauseAll+6↓p ...
                move.b  #$FF,(a1,d1.w)
                addq.b  #1,d1
                andi.b  #$3F,d1 ; '?'   ; Fall through to GEMS_StdWrite
; End of function GEMS_StdCmdWrite


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 268: stdwrite
GEMS_StdWrite:                          ; CODE XREF: GEMS_PutCByte+8↓p
                                        ; GEMS_PutPtr+8↓p ...
                move.b  d0,(a1,d1.w)
                addq.b  #1,d1
                andi.b  #$3F,d1 ; '?'
                move.b  d1,(a0)
                rts
; End of function GEMS_StdWrite


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 289: _gemsputcbyte
GEMS_PutCByte:                          ; CODE XREF: GEMS_Init+10↓p
                                        ; GEMS_Init+18↓p

; FUNCTION CHUNK AT ROM:000F60BE SIZE 00000012 BYTES

                jsr     GEMS_StdSetup(pc)
                move.w  $A(a6),d0
                jsr     GEMS_StdWrite(pc)
                jmp     GEMS_StdCleanup(pc)
; End of function GEMS_PutCByte


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 309: _gemsputptr
GEMS_PutPtr:                            ; CODE XREF: GEMS_Init+22↓p
                                        ; GEMS_Init+2C↓p ...
                jsr     GEMS_StdSetup(pc)
                move.l  8(a6),d0        ; Send lowest eight bits of address
                jsr     GEMS_StdWrite(pc)
                asr.w   #8,d0           ; Send middle eight bits
                jsr     GEMS_StdWrite(pc)
                swap    d0              ; Send high eight bits
                jsr     GEMS_StdWrite(pc)
                jmp     GEMS_StdCleanup(pc)
; End of function GEMS_PutPtr


; =============== S U B R O U T I N E =======================================

; void GEMS_Init(void);
; Initializes GEMS.
; Attributes: bp-based frame

; Segapede ASM/GEMS.ASM line 341: _gemsinit
GEMS_Init:                               ; CODE XREF: ROM:loc_6EE↑p
                link    a6,#0
                jsr     GEMS_LoadZ80(pc)
                jsr     GEMS_StartZ80(pc)
                moveq   #$FFFFFFFF,d0
                move.l  d0,-(sp)
                jsr     GEMS_PutCByte(pc)
                moveq   #$B,d0
                move.l  d0,-(sp)
                jsr     GEMS_PutCByte(pc)
                move.l  #rom_GEMS_Instruments,-(sp)
                jsr     GEMS_PutPtr(pc)
                move.l  #rom_GEMS_Envelopes,-(sp)
                jsr     GEMS_PutPtr(pc)
                move.l  #rom_GEMS_Sequences,-(sp)
                jsr     GEMS_PutPtr(pc)
                move.l  #rom_GEMS_Samples,-(sp)
                jsr     GEMS_PutPtr(pc)
                unlk    a6
                rts
; End of function GEMS_Init


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 377: _gemsstartsong
GEMS_StartSong:                          ; CODE XREF: GEMS_StartSound+12↑p
                                        ; GEMS_PlayAudio+20↑p ...
                jsr     GEMS_StdSetup(pc)
                moveq   #16,d0

; Segapede ASM/GEMS.ASM line 382: com1arg
GEMS_Com1Arg:                              ; CODE XREF: GEMS_StopSong+6↓j
                                        ; GEMS_SetTempo+6↓j ...
                jsr     GEMS_StdCmdWrite(pc)
                move.w  $A(a6),d0
                jsr     GEMS_StdWrite(pc)
                jmp     GEMS_StdCleanup(pc)
; End of function GEMS_StartSong


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 402: _gemsstopsong
GEMS_StopSong:                           ; CODE XREF: RunUpdate_TallyScoreAndEndLevel+F8↑p
                                        ; GEMS_PlayAudioOnceThenClearQueuedAudio+10↑p ...
                jsr     GEMS_StdSetup(pc)
                moveq   #18,d0
                bra.s   GEMS_Com1Arg
; End of function GEMS_StopSong


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 420: _gemssettempo
GEMS_SetTempo:
                jsr     GEMS_StdSetup(pc)
                moveq   #5,d0
                bra.s   GEMS_Com1Arg
; End of function GEMS_SetTempo


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 436: _gemspauseall
GEMS_PauseAll:                           ; CODE XREF: Application_MainLoop+EC↑p
                                        ; RunUpdate_BonusStage+20F0↓p
                jsr     GEMS_StdSetup(pc)
                moveq   #12,d0
                jsr     GEMS_StdCmdWrite(pc)
                jmp     GEMS_StdCleanup(pc)
; End of function GEMS_PauseAll


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 454: _gemsresumeall
GEMS_ResumeAll:                          ; CODE XREF: Application_MainLoop+DE↑p
                                        ; RunUpdate_BonusStage+21F2↓p
                jsr     GEMS_StdSetup(pc)
                moveq   #13,d0
                jsr     GEMS_StdCmdWrite(pc)
                jmp     GEMS_StdCleanup(pc)
; End of function GEMS_ResumeAll


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 473: _gemsstopall
GEMS_StopAll:                            ; CODE XREF: GEMS_MuteAllSounds↑p
                                        ; IntroCutscene_SegaLogo+CA↑p ...
                jsr     GEMS_StdSetup(pc)
                moveq   #22,d0
                jsr     GEMS_StdCmdWrite(pc)
                jmp     GEMS_StdCleanup(pc)
; End of function GEMS_StopAll


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 494: _gemslockchannel
GEMS_LockChannel:
                jsr     GEMS_StdSetup(pc)
                moveq   #$1C,d0
                bra.s   GEMS_Com1Arg
; End of function GEMS_LockChannel


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 512: _gemsunlockchannel
GEMS_UnlockChannel:
                jsr     GEMS_StdSetup(pc)
                moveq   #$1D,d0
                bra.s   GEMS_Com1Arg
; End of function GEMS_UnlockChannel


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 532: _gemsprogchange
GEMS_ProgChange:
                jsr     GEMS_StdSetup(pc)
                moveq   #2,d0

; Segapede ASM/GEMS.ASM line 537: com2arg
GEMS_Com2Arg:                              ; CODE XREF: GEMS_NoteOn+6↓j
                                        ; GEMS_NoteOff+6↓j ...
                jsr     GEMS_StdCmdWrite(pc)
                move.w  $A(a6),d0
                jsr     GEMS_StdWrite(pc)
                move.w  $E(a6),d0
                jsr     GEMS_StdWrite(pc)
                jmp     GEMS_StdCleanup(pc)
; End of function GEMS_ProgChange


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 562: _gemsnoteon
GEMS_NoteOn:
                jsr     GEMS_StdSetup(pc)
                moveq   #0,d0
                bra.s   GEMS_Com2Arg
; End of function GEMS_NoteOn


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 582: _gemsnoteoff
GEMS_NoteOff:
                jsr     GEMS_StdSetup(pc)
                moveq   #1,d0
                bra.s   GEMS_Com2Arg
; End of function GEMS_NoteOff


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 602: _gemssetprio
GEMS_SetPrio:
                jsr     GEMS_StdSetup(pc)
                moveq   #$14,d0
                bra.s   GEMS_Com2Arg
; End of function GEMS_SetPrio


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 622: _gemspitchbend
GEMS_PitchBend:
                jsr     GEMS_StdSetup(pc)
                moveq   #5,d0
                jsr     GEMS_StdCmdWrite(pc)
                move.w  $A(a6),d0
                jsr     GEMS_StdWrite(pc)
                move.w  $E(a6),d0
                jsr     GEMS_StdWrite(pc)
                asr.w   #8,d0
                jsr     GEMS_StdWrite(pc)
                jmp     GEMS_StdCleanup(pc)
; End of function GEMS_PitchBend


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 653: _gemssetenv
GEMS_SetEnv:
                jsr     GEMS_StdSetup(pc)
                moveq   #6,d0
                bra.s   GEMS_Com2Arg
; End of function GEMS_SetEnv

; ---------------------------------------------------------------------------
; Segapede ASM/GEMS.ASM line 673: _gemsretrigenv
GEMS_RetrigEnv:
                jsr     GEMS_StdSetup(pc) ; TODO these subroutines generate bad bra.s???
                moveq   #7,d0
                bra.s   GEMS_Com2Arg
; ---------------------------------------------------------------------------
; Segapede ASM/GEMS.ASM line 693: _gemssustain
GEMS_Sustain:
                jsr     GEMS_StdSetup(pc)
                moveq   #$E,d0
                bra.s   GEMS_Com2Arg

; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 715: _gemsmute
GEMS_Mute:
                jsr     GEMS_StdSetup(pc)
                moveq   #$17,d0
                jsr     GEMS_StdCmdWrite(pc)
                move.w  $A(a6),d0
                jsr     GEMS_StdWrite(pc)
                move.w  $E(a6),d0
                jsr     GEMS_StdWrite(pc)
                move.w  $12(a6),d0
                jsr     GEMS_StdWrite(pc)
                jmp     GEMS_StdCleanup(pc)
; End of function GEMS_Mute


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 748: _gemsstorembox
GEMS_StoreMBox:
                jsr     GEMS_StdSetup(pc)
                moveq   #$1B,d0
                bra.w   GEMS_Com2Arg
; End of function GEMS_StoreMBox


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 767: _gemsreadmbox
GEMS_ReadMBox:

arg_5           =  9

                move    sr,-(sp)
                ori     #$700,sr
                jsr     GEMS_HoldZ80(pc)
                moveq   #0,d0
                move.b  2+arg_5(sp),d0
                lea     ($A01B22).l,a0
                move.b  (a0,d0.w),d0
                jsr     GEMS_ReleaseZ80(pc)
                move    (sp)+,sr
                rts
; End of function GEMS_ReadMBox


; =============== S U B R O U T I N E =======================================


; Segapede ASM/GEMS.ASM line 798: _gemssamprate
GEMS_SampRate:
                jsr     GEMS_StdSetup(pc)
                moveq   #26,d0
                bra.w   GEMS_Com2Arg
; End of function GEMS_SampRate


; =============== S U B R O U T I N E =======================================


GEMS_ApplyPitchBend:                              ; CODE XREF: RunPlayerUpdate+47C↑p
                jsr     GEMS_StdSetup(pc)
                moveq   #$1E,d0
                jsr     GEMS_StdCmdWrite(pc)
                move.w  $A(a6),d0
                jsr     GEMS_StdWrite(pc)
                move.w  $E(a6),d0
                jsr     GEMS_StdWrite(pc)
                move.w  $12(a6),d0
                jsr     GEMS_StdWrite(pc)
                asr.w   #8,d0
                jsr     GEMS_StdWrite(pc)
                jmp     GEMS_StdCleanup(pc)
; End of function GEMS_ApplyPitchBend
