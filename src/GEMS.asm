; =============== S U B R O U T I N E =======================================

GEMS:
gemsdmastart:
                move    sr,-(sp)
                ori     #$700,sr

loc_F5FAC:                              ; CODE XREF: gemsdmastart+38↓j
                move.w  #$100,($A11100).l

loc_F5FB4:                              ; CODE XREF: gemsdmastart+16↓j
                btst    #0,($A11100).l
                bne.s   loc_F5FB4
                move.b  #1,($A01B20).l
                move.b  ($A01B21).l,d0
                move.w  #0,($A11100).l
                tst.b   d0
                beq.s   loc_F5FE0
                moveq   #$44,d0 ; 'D'

loc_F5FDA:                              ; CODE XREF: gemsdmastart:loc_F5FDA↓j
                dbf     d0,loc_F5FDA
                bra.s   loc_F5FAC
; ---------------------------------------------------------------------------

loc_F5FE0:                              ; CODE XREF: gemsdmastart+30↑j
                move    (sp)+,sr
                rts
; End of function gemsdmastart


; =============== S U B R O U T I N E =======================================


gemsdmaend:
                move    sr,-(sp)
                ori     #$700,sr
                jsr     gemsholdz80(pc)
                move.b  #0,($A01B20).l
                jsr     gemsreleasez80(pc)
                move    (sp)+,sr
                rts
; End of function gemsdmaend


; =============== S U B R O U T I N E =======================================


gemsholdz80:                         ; CODE XREF: gemsdmaend+6↑p
                                        ; gemsloadz80+10↓p ...
                move.w  #$100,($A11100).l

loc_F6006:                              ; CODE XREF: gemsholdz80+10↓j
                btst    #0,($A11100).l
                bne.s   loc_F6006
                rts
; End of function gemsholdz80


; =============== S U B R O U T I N E =======================================


gemsreleasez80:                       ; CODE XREF: gemsdmaend+12↑p
                                        ; gemsreadmbox+1A↓p
                move.w  #0,($A11100).l
                rts
; End of function gemsreleasez80


; =============== S U B R O U T I N E =======================================


gemsloadz80:                    ; CODE XREF: gemsinit+4↓p
                move.l  a1,-(sp)
                move    sr,-(sp)
                ori     #$700,sr
                move.w  #$100,($A11200).l
                jsr     gemsholdz80(pc)
                lea     (rom_GEMS_Driver).l,a0
                lea     (rom_GEMS_Instruments).l,a1
                move.l  a1,d0
                sub.l   a0,d0
                subq.w  #1,d0
                lea     ($A00000).l,a1

loc_F6048:                              ; CODE XREF: gemsloadz80+2E↓j
                move.b  (a0)+,(a1)+
                dbf     d0,loc_F6048

loc_F604E:                              ; CODE XREF: gemsloadz80+3C↓j
                move.b  #0,(a1)+
                cmpa.l  #$A02000,a1
                bne.s   loc_F604E
                move    (sp)+,sr
                movea.l (sp)+,a1
                rts
; End of function gemsloadz80


; =============== S U B R O U T I N E =======================================


gemsstartz80:                              ; CODE XREF: gemsinit+8↓p
                move    sr,-(sp)
                ori     #$700,sr
                move.w  #0,($A11200).l
                moveq   #$F,d0

loc_F6070:                              ; CODE XREF: gemsstartz80+12↓j
                subq.l  #1,d0
                bne.s   loc_F6070
                move.w  #0,($A11100).l
                move.w  #$100,($A11200).l
                move    (sp)+,sr
                rts
; End of function gemsstartz80


; =============== S U B R O U T I N E =======================================


stdsetup:                        ; CODE XREF: gemsputcbyte↓p
                                        ; gemsputptr↓p ...
                movea.l (sp)+,a0
                link    a6,#0
                movem.l d1/a1,-(sp)
                move    sr,-(sp)
                move.l  a0,-(sp)
                lea     ($A00036).l,a0
                lea     ($A01B40).l,a1
                ori     #$700,sr
                move.w  #$100,($A11100).l

loc_F60AE:                              ; CODE XREF: stdsetup+2E↓j
                btst    #0,($A11100).l
                bne.s   loc_F60AE
                move.b  (a0),d1
                ext.w   d1
                rts
; End of function stdsetup

; ---------------------------------------------------------------------------
; START OF FUNCTION CHUNK FOR gemsputcbyte

stdcleanup:                        ; CODE XREF: gemsputcbyte+C↓j
                                        ; gemsputptr+18↓j ...
                move.w  #0,($A11100).l
                move    (sp)+,sr
                movem.l (sp)+,d1/a1
                unlk    a6
                rts
; END OF FUNCTION CHUNK FOR gemsputcbyte

; =============== S U B R O U T I N E =======================================


stdcmdwrite:                       ; CODE XREF: gemsstartsong:com1arg↓p
                                        ; gemspauseall+6↓p ...
                move.b  #$FF,(a1,d1.w)
                addq.b  #1,d1
                andi.b  #$3F,d1 ; '?'   ; Fall through to stdwrite
; End of function stdcmdwrite


; =============== S U B R O U T I N E =======================================


stdwrite:                          ; CODE XREF: gemsputcbyte+8↓p
                                        ; gemsputptr+8↓p ...
                move.b  d0,(a1,d1.w)
                addq.b  #1,d1
                andi.b  #$3F,d1 ; '?'
                move.b  d1,(a0)
                rts
; End of function stdwrite


; =============== S U B R O U T I N E =======================================


gemsputcbyte:                          ; CODE XREF: gemsinit+10↓p
                                        ; gemsinit+18↓p

; FUNCTION CHUNK AT ROM:000F60BE SIZE 00000012 BYTES

                jsr     stdsetup(pc)
                move.w  $A(a6),d0
                jsr     stdwrite(pc)
                jmp     stdcleanup(pc)
; End of function gemsputcbyte


; =============== S U B R O U T I N E =======================================


gemsputptr:                            ; CODE XREF: gemsinit+22↓p
                                        ; gemsinit+2C↓p ...
                jsr     stdsetup(pc)
                move.l  8(a6),d0        ; Send lowest eight bits of address
                jsr     stdwrite(pc)
                asr.w   #8,d0           ; Send middle eight bits
                jsr     stdwrite(pc)
                swap    d0              ; Send high eight bits
                jsr     stdwrite(pc)
                jmp     stdcleanup(pc)
; End of function gemsputptr


; =============== S U B R O U T I N E =======================================

; void gemsinit(void);
; Initializes GEMS.
; Attributes: bp-based frame

gemsinit:                               ; CODE XREF: ROM:loc_6EE↑p
                link    a6,#0
                jsr     gemsloadz80(pc)
                jsr     gemsstartz80(pc)
                moveq   #$FFFFFFFF,d0
                move.l  d0,-(sp)
                jsr     gemsputcbyte(pc)
                moveq   #$B,d0
                move.l  d0,-(sp)
                jsr     gemsputcbyte(pc)
                move.l  #rom_GEMS_Instruments,-(sp)
                jsr     gemsputptr(pc)
                move.l  #rom_GEMS_Envelopes,-(sp)
                jsr     gemsputptr(pc)
                move.l  #rom_GEMS_Sequences,-(sp)
                jsr     gemsputptr(pc)
                move.l  #rom_GEMS_Samples,-(sp)
                jsr     gemsputptr(pc)
                unlk    a6
                rts
; End of function gemsinit


; =============== S U B R O U T I N E =======================================


gemsstartsong:                          ; CODE XREF: StartSound+12↑p
                                        ; GEMS_PlayAudio+20↑p ...
                jsr     stdsetup(pc)
                moveq   #16,d0

com1arg:                              ; CODE XREF: gemsstopsong+6↓j
                                        ; gemssettempo+6↓j ...
                jsr     stdcmdwrite(pc)
                move.w  $A(a6),d0
                jsr     stdwrite(pc)
                jmp     stdcleanup(pc)
; End of function gemsstartsong


; =============== S U B R O U T I N E =======================================


gemsstopsong:                           ; CODE XREF: RunUpdate_TallyScoreAndEndLevel+F8↑p
                                        ; GEMS_PlayAudioOnceThenClearQueuedAudio+10↑p ...
                jsr     stdsetup(pc)
                moveq   #18,d0
                bra.s   com1arg
; End of function gemsstopsong


; =============== S U B R O U T I N E =======================================


gemssettempo:
                jsr     stdsetup(pc)
                moveq   #5,d0
                bra.s   com1arg
; End of function gemssettempo


; =============== S U B R O U T I N E =======================================


gemspauseall:                           ; CODE XREF: Application_MainLoop+EC↑p
                                        ; RunUpdate_BonusStage+20F0↓p
                jsr     stdsetup(pc)
                moveq   #12,d0
                jsr     stdcmdwrite(pc)
                jmp     stdcleanup(pc)
; End of function gemspauseall


; =============== S U B R O U T I N E =======================================


gemsresumeall:                          ; CODE XREF: Application_MainLoop+DE↑p
                                        ; RunUpdate_BonusStage+21F2↓p
                jsr     stdsetup(pc)
                moveq   #13,d0
                jsr     stdcmdwrite(pc)
                jmp     stdcleanup(pc)
; End of function gemsresumeall


; =============== S U B R O U T I N E =======================================


gemsstopall:                            ; CODE XREF: GEMS_MuteAllSounds↑p
                                        ; IntroCutscene_SegaLogo+CA↑p ...
                jsr     stdsetup(pc)
                moveq   #22,d0
                jsr     stdcmdwrite(pc)
                jmp     stdcleanup(pc)
; End of function gemsstopall


; =============== S U B R O U T I N E =======================================


gemslockchannel:
                jsr     stdsetup(pc)
                moveq   #$1C,d0
                bra.s   com1arg
; End of function gemslockchannel


; =============== S U B R O U T I N E =======================================


gemsunlockchannel:
                jsr     stdsetup(pc)
                moveq   #$1D,d0
                bra.s   com1arg
; End of function gemsunlockchannel


; =============== S U B R O U T I N E =======================================


gemsprogchange:
                jsr     stdsetup(pc)
                moveq   #2,d0

com2arg:                              ; CODE XREF: gemsnoteon+6↓j
                                        ; gemsnoteoff+6↓j ...
                jsr     stdcmdwrite(pc)
                move.w  $A(a6),d0
                jsr     stdwrite(pc)
                move.w  $E(a6),d0
                jsr     stdwrite(pc)
                jmp     stdcleanup(pc)
; End of function gemsprogchange


; =============== S U B R O U T I N E =======================================


gemsnoteon:
                jsr     stdsetup(pc)
                moveq   #0,d0
                bra.s   com2arg
; End of function gemsnoteon


; =============== S U B R O U T I N E =======================================


gemsnoteoff:
                jsr     stdsetup(pc)
                moveq   #1,d0
                bra.s   com2arg
; End of function gemsnoteoff


; =============== S U B R O U T I N E =======================================


gemssetprio:
                jsr     stdsetup(pc)
                moveq   #$14,d0
                bra.s   com2arg
; End of function gemssetprio


; =============== S U B R O U T I N E =======================================


gemspitchbend:
                jsr     stdsetup(pc)
                moveq   #5,d0
                jsr     stdcmdwrite(pc)
                move.w  $A(a6),d0
                jsr     stdwrite(pc)
                move.w  $E(a6),d0
                jsr     stdwrite(pc)
                asr.w   #8,d0
                jsr     stdwrite(pc)
                jmp     stdcleanup(pc)
; End of function gemspitchbend


; =============== S U B R O U T I N E =======================================


gemssetenv:
                jsr     stdsetup(pc)
                moveq   #6,d0
                bra.s   com2arg
; End of function gemssetenv

; ---------------------------------------------------------------------------
gemsretrigenv:
                jsr     stdsetup(pc) ; TODO these subroutines generate bad bra.s???
                moveq   #7,d0
                bra.s   com2arg
; ---------------------------------------------------------------------------
gemssustain:
                jsr     stdsetup(pc)
                moveq   #$E,d0
                bra.s   com2arg

; =============== S U B R O U T I N E =======================================


gemsmute:
                jsr     stdsetup(pc)
                moveq   #$17,d0
                jsr     stdcmdwrite(pc)
                move.w  $A(a6),d0
                jsr     stdwrite(pc)
                move.w  $E(a6),d0
                jsr     stdwrite(pc)
                move.w  $12(a6),d0
                jsr     stdwrite(pc)
                jmp     stdcleanup(pc)
; End of function gemsmute


; =============== S U B R O U T I N E =======================================


gemsstorembox:
                jsr     stdsetup(pc)
                moveq   #$1B,d0
                bra.w   com2arg
; End of function gemsstorembox


; =============== S U B R O U T I N E =======================================


gemsreadmbox:

arg_5           =  9

                move    sr,-(sp)
                ori     #$700,sr
                jsr     gemsholdz80(pc)
                moveq   #0,d0
                move.b  2+arg_5(sp),d0
                lea     ($A01B22).l,a0
                move.b  (a0,d0.w),d0
                jsr     gemsreleasez80(pc)
                move    (sp)+,sr
                rts
; End of function gemsreadmbox


; =============== S U B R O U T I N E =======================================


gemssamprate:
                jsr     stdsetup(pc)
                moveq   #26,d0
                bra.w   com2arg
; End of function gemssamprate


; =============== S U B R O U T I N E =======================================


GEMS_ApplyPitchBend:                              ; CODE XREF: RunPlayerUpdate+47C↑p
                jsr     stdsetup(pc)
                moveq   #$1E,d0
                jsr     stdcmdwrite(pc)
                move.w  $A(a6),d0
                jsr     stdwrite(pc)
                move.w  $E(a6),d0
                jsr     stdwrite(pc)
                move.w  $12(a6),d0
                jsr     stdwrite(pc)
                asr.w   #8,d0
                jsr     stdwrite(pc)
                jmp     stdcleanup(pc)
; End of function GEMS_ApplyPitchBend
