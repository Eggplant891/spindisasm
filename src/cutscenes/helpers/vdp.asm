; ---------------------------------------------------------------------------
; Frontend helpers: joypad input, VDP registers and ports, CRAM and VSRAM access, tile and tile layout loaders
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------



; =============== S U B R O U T I N E =======================================

; (assembly) Input_ReadJoypads ( -> d0)
; Read joypad 1 pressed state into low byte of d0.w;
; joypad 2 pressed into high byte of d0.w

Input_ReadJoypads:                            ; CODE XREF: Input_GetJoypadState+4↓p
                                        ; sub_F3A3A↓p
                movem.l d1/a0,-(sp)
                moveq   #0,d0
                lea     ($A10003).l,a0
                move.b  #0,(a0)
                nop
                nop
                move.b  (a0),d0
                lsl.b   #2,d0
                andi.b  #$C0,d0
                move.b  #$40,(a0) ; '@'
                nop
                nop
                move.b  (a0),d1
                andi.b  #$3F,d1 ; '?'
                or.b    d1,d0
                not.b   d0
                swap    d0
                lea     ($A10005).l,a0
                move.b  #0,(a0)
                nop
                nop
                move.b  (a0),d0
                lsl.b   #2,d0
                andi.b  #$C0,d0
                move.b  #$40,(a0) ; '@'
                nop
                nop
                move.b  (a0),d1
                andi.b  #$3F,d1 ; '?'
                or.b    d1,d0
                not.b   d0
                move.w  d0,d1
                lsl.w   #8,d1
                swap    d0
                or.w    d1,d0
                movem.l (sp)+,d1/a0
                rts
; End of function Input_ReadJoypads


; =============== S U B R O U T I N E =======================================


VDP_SetTransferFlags_question:                              ; CODE XREF: sub_F39E8↓p
                                        ; LoadToVRAM_Unknown_1+C↓p ...
                move.b  byte_F38BF(pc),d0
                andi.w  #7,d0
                add.w   d0,d0
                add.w   d0,d0
                move.l  dword_F3822(pc,d0.w),d0
                rts
; End of function VDP_SetTransferFlags_question

; ---------------------------------------------------------------------------
dword_F3822:    dc.l $1020102           ; DATA XREF: VDP_SetTransferFlags_question+C↑r
                dc.l $1020000
                dc.l $1021C20
                dc.l $102F002
                dc.l $14020102
                dc.l $14020000
                dc.l $14021C20
                dc.l $1402F002

; =============== S U B R O U T I N E =======================================


VDP_InitialiseRegisters:                         ; CODE XREF: IntroCutscene_SegaLogo+1E↑p
                                        ; Cutscene_MountMobius+2A↑p ...
                move    #$2700,sr
                move.l  d1,-(sp)
                lea     MainVDPRegs(pc),a0
                moveq   #$13,d1
                move.w  #$8000,d0

PostMainLoadVDPRegsLoop:                ; CODE XREF: VDP_InitialiseRegisters+1C↓j
                move.b  (a0)+,d0
                move.w  d0,($C00004).l
                addi.w  #$100,d0
                dbf     d1,PostMainLoadVDPRegsLoop
                moveq   #0,d0
                movea.l d0,a0
                move.w  #$3E,d1 ; '>'
                jsr     VDP_CRAMWriteOne(pc)    ; (assembly) VDP_CRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to CRAM address a0.w
                lea     ($C00000).l,a0

PostMainClearCRAMLoop:                  ; CODE XREF: VDP_InitialiseRegisters+34↓j
                move.w  d0,(a0)
                dbf     d1,PostMainClearCRAMLoop
                moveq   #0,d0
                movea.l d0,a0
                moveq   #$26,d1 ; '&'
                jsr     VSRAMWriteOne(pc)   ; (assembly) VSRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to VSRAM address a0.w
                lea     ($C00000).l,a0

PostMainClearVSRAMLoop:                 ; CODE XREF: VDP_InitialiseRegisters+4A↓j
                move.w  d0,(a0)
                dbf     d1,PostMainClearVSRAMLoop
                moveq   #0,d0
                movea.l #$C000,a0
                move.w  #$1FFE,d1
                jsr     VDP_MainMenu_LoadUnknown_2(pc)    ; (assembly) VDP_MainMenu_LoadUnknown_2 (d0 a0 -> )
                                        ; Writes data of d0.w to VRAM address a0.w
                lea     ($C00000).l,a0

PostMainClearVRAMLoop:                  ; CODE XREF: VDP_InitialiseRegisters+66↓j
                move.w  d0,(a0)
                dbf     d1,PostMainClearVRAMLoop
                move.l  (sp)+,d1
                move    #$2500,sr
                rts
; End of function VDP_InitialiseRegisters

; ---------------------------------------------------------------------------
MainVDPRegs:    dc.b %00010100          ; DATA XREF: VDP_InitialiseRegisters+6↑o
MainVDPReg1Val: dc.b %00110100          ; DATA XREF: VDP_TurnDisplayOn+2↓r
                                        ; VDP_TurnDisplayOff+2↓r
                                        ; 1 - V28, VInt, no DMA or display
                dc.b %00110000          ; 2 - Plane A at VRAM $C000
                dc.b %00110100          ; 3 - Window at VRAM $D000
                dc.b %00000111          ; 4 - Plane B at VRAM $E000
                dc.b %01111100          ; 5 - Sprites at VRAM $F800
                dc.b %00000000          ; 6 - Always zero
                dc.b %00000000          ; 7 - Transparent color 0 palette 0
                dc.b %00000000          ; 8 - Always zero
                dc.b %00000000          ; 9 - Always zero
                dc.b %00000000          ; 10 - Something to do with HInt raster timing
byte_F38BF:     dc.b %00000011          ; DATA XREF: VDP_SetTransferFlags_question↑r
                                        ; 11 - Line H Scroll, Full V Scroll, no external interrupts
                dc.b %10000001          ; 12 - H40, no interlace, no shadow/highlight
                dc.b %00111111          ; 13 - Plane B Scroll at VRAM $FC00
                dc.b %00000000          ; 14 - Always zero
                dc.b %00000010          ; 15 - Auto increment by 2
byte_F38C4:     dc.b %00000001          ; DATA XREF: LoadTileLayoutToPlaneA+12↓r
                                        ; LoadTileLayoutToPlaneB+12↓r ...
                                        ; 16 - HScroll 64 cells, VScroll 32 cells
                dc.b %00000000          ; 17 - Window at extreme left of screen
                dc.b %00000000          ; 18 - Window at extreme top of screen
                dc.b %11111111          ; 19 - DMA Length |= $FF

; =============== S U B R O U T I N E =======================================


VBlankMutex_Lock:                          ; CODE XREF: IntroCutscene_SegaLogo+18↑p
                                        ; Cutscene_MountMobius+24↑p ...
                tst.b   (s_wait_for_next_vblank).l
                bne.s   VBlankMutex_Lock
                not.b   (s_wait_for_next_vblank).l
                rts
; End of function VBlankMutex_Lock


; =============== S U B R O U T I N E =======================================


VDP_TurnDisplayOn:                          ; CODE XREF: IntroCutscene_SegaLogo+8E↑p
                                        ; Cutscene_MountMobius+11C↑p ...
                bsr.s   VBlankMutex_Lock
                move.b  MainVDPReg1Val(pc),d0
                bset    #6,d0
                andi.w  #$FF,d0
                ori.w   #$8100,d0
                move.b  d0,d0
                move.w  d0,($C00004).l
                rts
; End of function VDP_TurnDisplayOn


; =============== S U B R O U T I N E =======================================


VDP_TurnDisplayOff:                         ; CODE XREF: IntroCutscene_SegaLogo+DA↑p
                                        ; Cutscene_MountMobius+176↑p ...
                bsr.s   VBlankMutex_Lock
                move.b  MainVDPReg1Val(pc),d0
                bclr    #6,d0
                andi.w  #$FF,d0
                ori.w   #$8100,d0
                move.b  d0,d0
                move.w  d0,($C00004).l
                rts
; End of function VDP_TurnDisplayOff


; =============== S U B R O U T I N E =======================================


VDP_SetVRAMTargetOffset:                            ; CODE XREF: VDP_LoadToVRAM_Unknown2+2A↓p
                                        ; Sequencer_ExecuteCommand+2DA↓p ...
                move.l  a0,-(sp)
                move.w  a0,d0
                lsl.l   #2,d0
                lsr.w   #2,d0
                swap    d0
                andi.w  #3,d0
                move.l  d0,($C00004).l
                move.w  ($C00000).l,d0
                movea.l (sp)+,a0
                rts
; End of function VDP_SetVRAMTargetOffset


; =============== S U B R O U T I N E =======================================

; (assembly) VDP_MainMenu_LoadUnknown_2 (d0 a0 -> )
; Writes data of d0.w to VRAM address a0.w

VDP_MainMenu_LoadUnknown_2:                           ; CODE XREF: VDP_InitialiseRegisters+5A↑p
                                        ; LoadCompressedOrUncompressedTiles+2C↓p ...
                movem.l d0/a0,-(sp)
                exg     d0,a0
                lsl.l   #2,d0
                lsr.w   #2,d0
                ori.w   #$4000,d0
                swap    d0
                andi.w  #3,d0
                move.l  d0,($C00004).l
                move.w  a0,($C00000).l
                movem.l (sp)+,d0/a0
                rts
; End of function VDP_MainMenu_LoadUnknown_2


; =============== S U B R O U T I N E =======================================


VSRAMRead:                              ; CODE XREF: sub_F3FE6+2C↓p
                                        ; Sequencer_ExecuteCommand+2F0↓p
                move.l  a0,-(sp)
                move.w  a0,d0
                lsl.l   #2,d0
                lsr.w   #2,d0
                swap    d0
                andi.w  #3,d0
                ori.w   #$10,d0
                move.l  d0,($C00004).l
                move.w  ($C00000).l,d0
                movea.l (sp)+,a0
                rts
; End of function VSRAMRead


; =============== S U B R O U T I N E =======================================

; (assembly) VSRAMWriteOne (d0 a0 -> )
; Writes data of d0.w to VSRAM address a0.w

VSRAMWriteOne:                          ; CODE XREF: VDP_InitialiseRegisters+3E↑p
                                        ; VDP_LoadToVRAM_Unknown1+2E↓p ...
                movem.l d0/a0,-(sp)
                exg     d0,a0
                lsl.l   #2,d0
                lsr.w   #2,d0
                ori.w   #$4000,d0
                swap    d0
                andi.w  #3,d0
                ori.w   #$10,d0
                move.l  d0,($C00004).l
                move.w  a0,($C00000).l
                movem.l (sp)+,d0/a0
                rts
; End of function VSRAMWriteOne


; =============== S U B R O U T I N E =======================================


VDP_CRAMReadOne:                            ; CODE XREF: VDP_CRAMReadColours+1A↓p
                                        ; VDP_CRAMReadOneTo+6↓p ...
                move.l  a0,-(sp)
                move.w  a0,d0
                lsl.l   #2,d0
                lsr.w   #2,d0
                swap    d0
                andi.w  #3,d0
                ori.w   #$20,d0 ; ' '
                move.l  d0,($C00004).l
                move.w  ($C00000).l,d0
                movea.l (sp)+,a0
                rts
; End of function VDP_CRAMReadOne


; =============== S U B R O U T I N E =======================================

; (assembly) VDP_CRAMWriteOne (d0 a0 -> )
; Writes data of d0.w to CRAM address a0.w

VDP_CRAMWriteOne:                           ; CODE XREF: VDP_InitialiseRegisters+28↑p
                                        ; Sequencer_UploadPalleteToVDP+18↓p ...
                movem.l d0/a0,-(sp)
                exg     d0,a0
                lsl.l   #2,d0
                lsr.w   #2,d0
                ori.w   #$C000,d0
                swap    d0
                andi.w  #3,d0
                move.l  d0,($C00004).l
                move.w  a0,($C00000).l
                movem.l (sp)+,d0/a0
                rts
; End of function VDP_CRAMWriteOne


; =============== S U B R O U T I N E =======================================


sub_F39E8:

arg_0           =  4

                bsr.w   VDP_SetTransferFlags_question
                movea.l arg_0(sp),a0
                move.l  d0,(a0)
                rts
; End of function sub_F39E8


; =============== S U B R O U T I N E =======================================


sub_F39F4:

arg_3           =  7

                andi.w  #$FF,d0
                ori.w   #$8F00,d0
                move.b  arg_3(sp),d0
                move.w  d0,($C00004).l
                rts
; End of function sub_F39F4


; =============== S U B R O U T I N E =======================================

; void Input_GetJoypadState(void)
; Grabs the current joypad state into global variables JoypadsPressed and JoypadsHeld.

Input_GetJoypadState:                         ; CODE XREF: IRQ_VBlank+22576↓p
                movem.l d0-d1,-(sp)
                bsr.w   Input_ReadJoypads     ; (assembly) Input_ReadJoypads ( -> d0)
                                        ; Read joypad 1 pressed state into low byte of d0.w;
                                        ; joypad 2 pressed into high byte of d0.w
                move.l  ($FFF2CA).l,d1
                move.l  d0,($FFF2CA).l
                move.l  (s_sequencer_flags).l,d0
                eor.l   d1,d0
                not.l   d0
                move.l  ($FFF2CA).l,d1
                and.l   d1,d0
                move.l  d0,(s_sequencer_flags).l
                movem.l (sp)+,d0-d1
                rts
; End of function Input_GetJoypadState


; =============== S U B R O U T I N E =======================================


sub_F3A3A:

arg_0           =  4

                bsr.w   Input_ReadJoypads     ; (assembly) Input_ReadJoypads ( -> d0)
                                        ; Read joypad 1 pressed state into low byte of d0.w;
                                        ; joypad 2 pressed into high byte of d0.w
                and.l   arg_0(sp),d0
                rts
; End of function sub_F3A3A


; =============== S U B R O U T I N E =======================================


Sequencer_UnsetFlags:                        ; CODE XREF: MainMenu_PaletteCyclingRoutine+A6↑p
                                        ; MainMenu_PaletteCyclingRoutine+190↑p ...

arg_0           =  4

                move.l  d1,-(sp)
                move.l  4+arg_0(sp),d1
                move.l  (s_sequencer_flags).l,d0
                and.l   d1,d0
                not.l   d1
                and.l   d1,(s_sequencer_flags).l
                move.l  (sp)+,d1
                rts
; End of function Sequencer_UnsetFlags


; =============== S U B R O U T I N E =======================================


Sequencer_UnsetFlags_ReturnNewFlags:                      ; CODE XREF: IntroCutscene_SegaLogo+AA↑p
                                        ; IntroCutscene_Prologue+122↑p ...

arg_0           =  4

                move.l  arg_0(sp),d0
                not.l   d0
                and.l   d0,(s_sequencer_flags).l
                rts
; End of function Sequencer_UnsetFlags_ReturnNewFlags


; =============== S U B R O U T I N E =======================================

; void Sequencer_UploadPalleteToVDP(short *palette);
; Loads a palette to the base of CRAM.
; palette[0] is the # of bytes; palette[1..palette[0]] is the actual palette.
; Attributes: bp-based frame

Sequencer_UploadPalleteToVDP:                            ; CODE XREF: IntroCutscene_SegaLogo+74↑p
                                        ; Cutscene_MountMobius+C6↑p ...

lp_Palette      =  8

                link    a6,#0           ;
                                        ;
                movem.l d1/a1,-(sp)
                movea.l lp_Palette(a6),a1
                move.w  (a1)+,d1
                move.w  (a1)+,d0
                movea.w #0,a0
                move    #$2700,sr
                bsr.w   VDP_CRAMWriteOne    ; (assembly) VDP_CRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to CRAM address a0.w
                subq.w  #2,d1
                blt.s   loc_F3A98
                lea     ($C00000).l,a0

loc_F3A92:                              ; CODE XREF: Sequencer_UploadPalleteToVDP+28↓j
                move.w  (a1)+,(a0)
                dbf     d1,loc_F3A92

loc_F3A98:                              ; CODE XREF: Sequencer_UploadPalleteToVDP+1E↑j
                move    #$2500,sr
                movem.l (sp)+,d1/a1
                unlk    a6
                rts
; End of function Sequencer_UploadPalleteToVDP


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

VDP_CRAMReadColours:                            ; CODE XREF: Sequencer_AnimatePaletteGradient_question+28↑p
                                        ; Sequencer_FadeToBlack+22↑p ...

arg_0           =  8
arg_4           =  $C
arg_8           =  $10

                link    a6,#0
                movem.l d1/a1,-(sp)
                movea.l arg_0(a6),a0
                move.l  arg_4(a6),d1
                movea.l arg_8(a6),a1
                adda.w  a0,a0
                move    #$2700,sr
                bsr.w   VDP_CRAMReadOne
                move.w  d0,(a1)+
                subq.w  #2,d1
                bmi.s   loc_F3AD4
                lea     ($C00000).l,a0

loc_F3ACE:                              ; CODE XREF: VDP_CRAMReadColours+2C↓j
                move.w  (a0),(a1)+
                dbf     d1,loc_F3ACE

loc_F3AD4:                              ; CODE XREF: VDP_CRAMReadColours+22↑j
                move    #$2500,sr
                movem.l (sp)+,d1/a1
                unlk    a6
                rts
; End of function VDP_CRAMReadColours


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

VDP_CRAMWriteColours:                          ; CODE XREF: Sequencer_AnimatePaletteGradient_question+132↑p
                                        ; Sequencer_AnimatePaletteGradient_question+152↑p ...

arg_0           =  8
arg_4           =  $C
arg_8           =  $10

                link    a6,#0
                movem.l d1/a1,-(sp)
                movea.l arg_0(a6),a0
                move.l  arg_4(a6),d1
                movea.l arg_8(a6),a1
                adda.w  a0,a0
                move.w  (a1)+,d0
                move    #$2700,sr
                bsr.w   VDP_CRAMWriteOne    ; (assembly) VDP_CRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to CRAM address a0.w
                subq.w  #2,d1
                bmi.s   loc_F3B10
                lea     ($C00000).l,a0

loc_F3B0A:                              ; CODE XREF: VDP_CRAMWriteColours+2C↓j
                move.w  (a1)+,(a0)
                dbf     d1,loc_F3B0A

loc_F3B10:                              ; CODE XREF: VDP_CRAMWriteColours+22↑j
                move    #$2500,sr
                movem.l (sp)+,d1/a1
                unlk    a6
                rts
; End of function VDP_CRAMWriteColours


; =============== S U B R O U T I N E =======================================


VDP_CRAMReadOneTo:                          ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_question+30↓p

arg_0           =  4
arg_4           =  8

                movea.l arg_4(sp),a0
                adda.w  a0,a0
                bsr.w   VDP_CRAMReadOne
                movea.l arg_0(sp),a0
                move.w  d0,(a0)
                rts
; End of function VDP_CRAMReadOneTo


; =============== S U B R O U T I N E =======================================


VDP_CRAMWriteOneTo:                         ; CODE XREF: Cutscene_MountMobius+D6↑p
                                        ; IntroCutscene_Prologue+EC↑p ...

arg_0           =  4
arg_4           =  8

                movea.l arg_0(sp),a0
                adda.w  a0,a0
                move.w  arg_4(sp),d0
                bsr.w   VDP_CRAMWriteOne    ; (assembly) VDP_CRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to CRAM address a0.w
                rts
; End of function VDP_CRAMWriteOneTo


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

sub_F3B3E:

var_A           = -$A
arg_0           =  8
arg_4           =  $C
arg_8           =  $10

                link    a6,#0
                movem.l d1/a1-a2,-(sp)
                move.l  arg_4(a6),d1
                suba.w  d1,sp
                suba.w  d1,sp
                movea.l sp,a1
                movea.l arg_0(a6),a0
                adda.w  a0,a0
                lea     ($C00000).l,a2
                move    #$2700,sr
                bsr.w   VDP_CRAMReadOne
                move.w  d0,(a1)+
                subq.w  #2,d1
                bmi.s   loc_F3BA4

loc_F3B6A:                              ; CODE XREF: sub_F3B3E+2E↓j
                move.w  (a2),(a1)+
                dbf     d1,loc_F3B6A
                move.l  arg_4(a6),d1
                btst    #7,arg_8(a6)
                bne.s   loc_F3B8E
                move.w  -(a1),d0
                bsr.w   VDP_CRAMWriteOne    ; (assembly) VDP_CRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to CRAM address a0.w
                subq.w  #2,d1
                movea.l sp,a1

loc_F3B86:                              ; CODE XREF: sub_F3B3E+4A↓j
                move.w  (a1)+,(a2)
                dbf     d1,loc_F3B86
                bra.s   loc_F3BA4
; ---------------------------------------------------------------------------

loc_F3B8E:                              ; CODE XREF: sub_F3B3E+3C↑j
                lea     $C+var_A(sp),a1
                move.w  (a1)+,d0
                bsr.w   VDP_CRAMWriteOne    ; (assembly) VDP_CRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to CRAM address a0.w
                subq.w  #3,d1
                bmi.s   loc_F3BA2

loc_F3B9C:                              ; CODE XREF: sub_F3B3E+60↓j
                move.w  (a1)+,(a2)
                dbf     d1,loc_F3B9C

loc_F3BA2:                              ; CODE XREF: sub_F3B3E+5C↑j
                move.w  (sp),(a2)

loc_F3BA4:                              ; CODE XREF: sub_F3B3E+2A↑j
                                        ; sub_F3B3E+4E↑j
                move    #$2500,sr
                move.l  arg_4(a6),d1
                adda.w  d1,sp
                adda.w  d1,sp
                movem.l (sp)+,d1/a1-a2
                unlk    a6
                rts
; End of function sub_F3B3E


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

LoadCompressedOrUncompressedTiles:                    ; CODE XREF: IntroCutscene_SegaLogo+48↑p
                                        ; Cutscene_MountMobius+36↑p ...

arg_0           =  8

                link    a6,#0
                movem.l d1/a1,-(sp)
                movea.l #0,a0
                movea.l arg_0(a6),a1
                move.w  (a1)+,d1
                bgt.s   luc2_LoadUncompressed
                jsr     LoadLZWCompressedTiles
                movem.l (sp)+,d1/a1
                unlk    a6
                rts
; ---------------------------------------------------------------------------

luc2_LoadUncompressed:                  ; CODE XREF: LoadCompressedOrUncompressedTiles+14↑j
                lsl.l   #3,d1
                move.w  (a1)+,d0
                move    #$2700,sr
                bsr.w   VDP_MainMenu_LoadUnknown_2    ; (assembly) VDP_MainMenu_LoadUnknown_2 (d0 a0 -> )
                                        ; Writes data of d0.w to VRAM address a0.w
                lea     ($C00000).l,a0
                move.w  (a1)+,(a0)
                subq.w  #2,d1
                blt.s   loc_F3BFA

loc_F3BF4:                              ; CODE XREF: LoadCompressedOrUncompressedTiles+3E↓j
                move.l  (a1)+,(a0)
                dbf     d1,loc_F3BF4

loc_F3BFA:                              ; CODE XREF: LoadCompressedOrUncompressedTiles+3A↑j
                move    #$2500,sr
                movem.l (sp)+,d1/a1
                unlk    a6
                rts
; End of function LoadCompressedOrUncompressedTiles


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

LoadTileLayoutToPlaneA:                              ; CODE XREF: IntroCutscene_SegaLogo+68↑p
                                        ; Cutscene_MountMobius+96↑p ...

arg_0           =  8
arg_4           =  $C
arg_8           =  $10

                link    a6,#0
                movem.l d1-d3/a1-a3,-(sp)
                cmpi.l  #0,arg_0(a6)
                beq.s   loc_F3C7A
                move.b  byte_F38C4(pc),d3
                andi.w  #3,d3
                lea     sub_F3DEE(pc),a0
                move.b  (a0,d3.w),d3
                movea.l arg_0(a6),a1
                lea     4(a1),a2
                move.l  arg_8(a6),d0
                lsl.w   d3,d0
                add.l   arg_4(a6),d0
                add.l   arg_4(a6),d0
                movea.l #49152,a3
                adda.w  d0,a3
                moveq   #1,d0
                lsl.w   d3,d0
                move.w  d0,d3
                move.w  2(a1),d1
                subq.w  #1,d1

loc_F3C52:                              ; CODE XREF: LoadTileLayoutToPlaneA+70↓j
                move.w  (a1),d2
                move.w  (a2)+,d0
                movea.l a3,a0
                move    #$2700,sr
                bsr.w   VDP_MainMenu_LoadUnknown_2    ; (assembly) VDP_MainMenu_LoadUnknown_2 (d0 a0 -> )
                                        ; Writes data of d0.w to VRAM address a0.w
                subq.w  #2,d2
                blt.s   loc_F3C70
                lea     ($C00000).l,a0

loc_F3C6A:                              ; CODE XREF: LoadTileLayoutToPlaneA+66↓j
                move.w  (a2)+,(a0)
                dbf     d2,loc_F3C6A

loc_F3C70:                              ; CODE XREF: LoadTileLayoutToPlaneA+5C↑j
                move    #$2500,sr
                adda.w  d3,a3
                dbf     d1,loc_F3C52

loc_F3C7A:                              ; CODE XREF: LoadTileLayoutToPlaneA+10↑j
                movem.l (sp)+,d1-d3/a1-a3
                unlk    a6
                rts
; End of function LoadTileLayoutToPlaneA


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

LoadTileLayoutToPlaneB:                              ; CODE XREF: Cutscene_MountMobius+56↑p
                                        ; Cutscene_MountMobius+76↑p ...

arg_0           =  8
arg_4           =  $C
arg_8           =  $10

                link    a6,#0
                movem.l d1-d3/a1-a3,-(sp)
                cmpi.l  #0,arg_0(a6)
                beq.s   loc_F3CF6
                move.b  byte_F38C4(pc),d3
                andi.w  #3,d3
                lea     sub_F3DEE(pc),a0
                move.b  (a0,d3.w),d3
                movea.l arg_0(a6),a1
                lea     4(a1),a2
                move.l  arg_8(a6),d0
                lsl.w   d3,d0
                add.l   arg_4(a6),d0
                add.l   arg_4(a6),d0
                movea.l #$E000,a3
                adda.w  d0,a3
                moveq   #1,d0
                lsl.w   d3,d0
                move.w  d0,d3
                move.w  2(a1),d1
                subq.w  #1,d1

loc_F3CCE:                              ; CODE XREF: LoadTileLayoutToPlaneB+70↓j
                move.w  (a1),d2
                move.w  (a2)+,d0
                movea.l a3,a0
                move    #$2700,sr
                bsr.w   VDP_MainMenu_LoadUnknown_2    ; (assembly) VDP_MainMenu_LoadUnknown_2 (d0 a0 -> )
                                        ; Writes data of d0.w to VRAM address a0.w
                subq.w  #2,d2
                blt.s   loc_F3CEC
                lea     ($C00000).l,a0

loc_F3CE6:                              ; CODE XREF: LoadTileLayoutToPlaneB+66↓j
                move.w  (a2)+,(a0)
                dbf     d2,loc_F3CE6

loc_F3CEC:                              ; CODE XREF: LoadTileLayoutToPlaneB+5C↑j
                move    #$2500,sr
                adda.w  d3,a3
                dbf     d1,loc_F3CCE

loc_F3CF6:                              ; CODE XREF: LoadTileLayoutToPlaneB+10↑j
                movem.l (sp)+,d1-d3/a1-a3
                unlk    a6
                rts
; End of function LoadTileLayoutToPlaneB


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

sub_F3CFE:

arg_0           =  8
arg_4           =  $C
arg_8           =  $10

                link    a6,#0
                movem.l d1-d3/a1/a3,-(sp)
                cmpi.l  #0,arg_0(a6)
                beq.s   loc_F3D6E
                move.b  byte_F38C4(pc),d3
                andi.w  #3,d3
                lea     sub_F3DEE(pc),a0
                move.b  (a0,d3.w),d3
                movea.l arg_0(a6),a1
                move.l  arg_8(a6),d0
                lsl.w   d3,d0
                add.l   arg_4(a6),d0
                add.l   arg_4(a6),d0
                movea.l #$C000,a3
                adda.w  d0,a3
                moveq   #1,d0
                lsl.w   d3,d0
                move.w  d0,d3
                move.w  2(a1),d1
                subq.w  #1,d1

loc_F3D46:                              ; CODE XREF: sub_F3CFE+6C↓j
                move.w  (a1),d2
                moveq   #0,d0
                movea.l a3,a0
                move    #$2700,sr
                bsr.w   VDP_MainMenu_LoadUnknown_2    ; (assembly) VDP_MainMenu_LoadUnknown_2 (d0 a0 -> )
                                        ; Writes data of d0.w to VRAM address a0.w
                subq.w  #2,d2
                blt.s   loc_F3D64
                lea     ($C00000).l,a0

loc_F3D5E:                              ; CODE XREF: sub_F3CFE+62↓j
                move.w  d0,(a0)
                dbf     d2,loc_F3D5E

loc_F3D64:                              ; CODE XREF: sub_F3CFE+58↑j
                move    #$2500,sr
                adda.w  d3,a3
                dbf     d1,loc_F3D46

loc_F3D6E:                              ; CODE XREF: sub_F3CFE+10↑j
                movem.l (sp)+,d1-d3/a1/a3
                unlk    a6
                rts
; End of function sub_F3CFE


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

sub_F3D76:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+13E↑p
                                        ; Cutscene_RobotnikFallsIntoMountMobius+1C8↑p ...

arg_0           =  8
arg_4           =  $C
arg_8           =  $10

                link    a6,#0
                movem.l d1-d3/a1/a3,-(sp)
                cmpi.l  #0,arg_0(a6)
                beq.s   loc_F3DE6
                move.b  byte_F38C4(pc),d3
                andi.w  #3,d3
                lea     sub_F3DEE(pc),a0
                move.b  (a0,d3.w),d3
                movea.l arg_0(a6),a1
                move.l  arg_8(a6),d0
                lsl.w   d3,d0
                add.l   arg_4(a6),d0
                add.l   arg_4(a6),d0
                movea.l #$E000,a3
                adda.w  d0,a3
                moveq   #1,d0
                lsl.w   d3,d0
                move.w  d0,d3
                move.w  2(a1),d1
                subq.w  #1,d1

loc_F3DBE:                              ; CODE XREF: sub_F3D76+6C↓j
                move.w  (a1),d2
                moveq   #0,d0
                movea.l a3,a0
                move    #$2700,sr
                bsr.w   VDP_MainMenu_LoadUnknown_2    ; (assembly) VDP_MainMenu_LoadUnknown_2 (d0 a0 -> )
                                        ; Writes data of d0.w to VRAM address a0.w
                subq.w  #2,d2
                blt.s   loc_F3DDC
                lea     ($C00000).l,a0

loc_F3DD6:                              ; CODE XREF: sub_F3D76+62↓j
                move.w  d0,(a0)
                dbf     d2,loc_F3DD6

loc_F3DDC:                              ; CODE XREF: sub_F3D76+58↑j
                move    #$2500,sr
                adda.w  d3,a3
                dbf     d1,loc_F3DBE

loc_F3DE6:                              ; CODE XREF: sub_F3D76+10↑j
                movem.l (sp)+,d1-d3/a1/a3
                unlk    a6
                rts
; End of function sub_F3D76


; =============== S U B R O U T I N E =======================================


sub_F3DEE:                              ; DATA XREF: LoadTileLayoutToPlaneA+1A↑o
                                        ; LoadTileLayoutToPlaneB+1A↑o ...
                addi.b  #8,d7
                move.l  d1,-(sp)
                moveq   #1,d1
                move.b  byte_F38C4(pc),d0
                andi.w  #3,d0
                lea     sub_F3DEE(pc),a0
                move.b  (a0,d0.w),d0
                subq.w  #1,d0
                lsl.w   d0,d1
                move.b  byte_F38C4(pc),d0
                lsr.w   #2,d0
                andi.w  #3,d0
                lea     sub_F3DEE(pc),a0
                move.b  (a0,d0.w),d0
                subq.w  #1,d0
                lsl.w   d0,d1
                moveq   #0,d0
                movea.l #$C000,a0
                move    #$2700,sr
                bsr.w   VDP_MainMenu_LoadUnknown_2    ; (assembly) VDP_MainMenu_LoadUnknown_2 (d0 a0 -> )
                                        ; Writes data of d0.w to VRAM address a0.w
                subq.w  #2,d1
                blt.s   loc_F3E40
                lea     ($C00000).l,a0

loc_F3E3A:                              ; CODE XREF: sub_F3DEE+4E↓j
                move.w  d0,(a0)
                dbf     d1,loc_F3E3A

loc_F3E40:                              ; CODE XREF: sub_F3DEE+44↑j
                move    #$2500,sr
                move.l  (sp)+,d1
                rts
; End of function sub_F3DEE


; =============== S U B R O U T I N E =======================================


sub_F3E48:
                move.l  d1,-(sp)
                moveq   #1,d1
                move.b  byte_F38C4(pc),d0
                andi.w  #3,d0
                lea     sub_F3DEE(pc),a0
                move.b  (a0,d0.w),d0
                subq.w  #1,d0
                lsl.w   d0,d1
                move.b  byte_F38C4(pc),d0
                lsr.w   #2,d0
                andi.w  #3,d0
                lea     sub_F3DEE(pc),a0
                move.b  (a0,d0.w),d0
                subq.w  #1,d0
                lsl.w   d0,d1
                moveq   #0,d0
                movea.l #$E000,a0
                move    #$2700,sr
                bsr.w   VDP_MainMenu_LoadUnknown_2    ; (assembly) VDP_MainMenu_LoadUnknown_2 (d0 a0 -> )
                                        ; Writes data of d0.w to VRAM address a0.w
                subq.w  #2,d1
                blt.s   loc_F3E96
                lea     ($C00000).l,a0

loc_F3E90:                              ; CODE XREF: sub_F3E48+4A↓j
                move.w  d0,(a0)
                dbf     d1,loc_F3E90

loc_F3E96:                              ; CODE XREF: sub_F3E48+40↑j
                move    #$2500,sr
                move.l  (sp)+,d1
                rts
; End of function sub_F3E48


; =============== S U B R O U T I N E =======================================


VDP_ConfigureModeRegister3:                          ; CODE XREF: IntroCutscene_SegaLogo+28↑p
                                        ; Cutscene_MountMobius+E0↑p ...

arg_0           =  4
arg_4           =  8

                move.l  arg_0(sp),d0
                add.l   arg_4(sp),d0
                andi.w  #$FF,d0
                ori.w   #$8B00,d0
                move.b  d0,d0
                move.w  d0,($C00004).l
                rts
; End of function VDP_ConfigureModeRegister3


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

LoadToVRAM_Unknown_1:                              ; CODE XREF: IntroCutscene_SegaLogo+32↑p
                                        ; Cutscene_MountMobius+F2↑p ...

arg_0           =  8

                link    a6,#0
                movem.l d1/a1,-(sp)
                move    #$2700,sr
                bsr.w   VDP_SetTransferFlags_question
                move.w  d0,d1
                andi.w  #$FF,d0
                ori.w   #$8F00,d0
                move.b  d0,d0
                move.w  d0,($C00004).l
                movea.l arg_0(a6),a1
                move.w  (a1)+,d0
                movea.w #$FC00,a0
                bsr.w   VDP_MainMenu_LoadUnknown_2    ; (assembly) VDP_MainMenu_LoadUnknown_2 (d0 a0 -> )
                                        ; Writes data of d0.w to VRAM address a0.w
                lea     ($C00000).l,a0
                move.w  (a1)+,(a0)
                lsr.w   #8,d1
                subq.w  #2,d1
                blt.s   loc_F3EFC

loc_F3EF6:                              ; CODE XREF: LoadToVRAM_Unknown_1+40↓j
                move.l  (a1)+,(a0)
                dbf     d1,loc_F3EF6

loc_F3EFC:                              ; CODE XREF: LoadToVRAM_Unknown_1+3C↑j
                andi.w  #$FF,d0
                ori.w   #$8F00,d0
                move.b  #2,d0
                move.w  d0,($C00004).l
                move    #$2500,sr
                movem.l (sp)+,d1/a1
                unlk    a6
                rts
; End of function LoadToVRAM_Unknown_1


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

VDP_LoadToVRAM_Unknown1:                              ; CODE XREF: IntroCutscene_SegaLogo+3C↑p
                                        ; Cutscene_MountMobius+FA↑p ...

arg_0           =  8

                link    a6,#0
                movem.l d1/a1,-(sp)
                move    #$2700,sr
                bsr.w   VDP_SetTransferFlags_question
                swap    d0
                move.w  d0,d1
                andi.w  #$FF,d0
                ori.w   #$8F00,d0
                move.b  d0,d0
                move.w  d0,($C00004).l
                movea.l arg_0(a6),a1
                move.w  (a1)+,d0
                movea.w #0,a0
                bsr.w   VSRAMWriteOne   ; (assembly) VSRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to VSRAM address a0.w
                lea     ($C00000).l,a0
                move.w  (a1)+,(a0)
                lsr.w   #8,d1
                subq.w  #2,d1
                blt.s   loc_F3F60

loc_F3F5A:                              ; CODE XREF: VDP_LoadToVRAM_Unknown1+42↓j
                move.l  (a1)+,(a0)
                dbf     d1,loc_F3F5A

loc_F3F60:                              ; CODE XREF: VDP_LoadToVRAM_Unknown1+3E↑j
                andi.w  #$FF,d0
                ori.w   #$8F00,d0
                move.b  #2,d0
                move.w  d0,($C00004).l
                move    #$2500,sr
                movem.l (sp)+,d1/a1
                unlk    a6
                rts
; End of function VDP_LoadToVRAM_Unknown1


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

VDP_LoadToVRAM_Unknown2:                              ; CODE XREF: sub_F48FE+14↓p
                                        ; sub_F4DFE+20↓p
                                        ; DATA XREF: ...

arg_0           =  8

                link    a6,#0
                movem.l d1/a1,-(sp)
                move    #$2700,sr
                bsr.w   VDP_SetTransferFlags_question
                move.w  d0,d1
                andi.w  #$FF,d0
                ori.w   #$8F00,d0
                move.b  d0,d0
                move.w  d0,($C00004).l
                movea.l arg_0(a6),a1
                movea.w #$FC00,a0
                bsr.w   VDP_SetVRAMTargetOffset
                move.w  d0,(a1)+
                lea     ($C00000).l,a0
                move.w  (a0),(a1)+
                lsr.w   #8,d1
                move.w  d1,d0
                subq.w  #2,d0
                bmi.s   loc_F3FC4

loc_F3FBE:                              ; CODE XREF: VDP_LoadToVRAM_Unknown2+42↓j
                move.l  (a0),(a1)+
                dbf     d0,loc_F3FBE

loc_F3FC4:                              ; CODE XREF: VDP_LoadToVRAM_Unknown2+3E↑j
                andi.w  #$FF,d0
                ori.w   #$8F00,d0
                move.b  #2,d0
                move.w  d0,($C00004).l
                move    #$2500,sr
                moveq   #0,d0
                move.w  d1,d0
                movem.l (sp)+,d1/a1
                unlk    a6
                rts
; End of function VDP_LoadToVRAM_Unknown2


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

sub_F3FE6:                              ; CODE XREF: IntroCutscene_UpdateVegOFortress+44↑p
                                        ; sub_F48FE+20↓p ...

arg_0           =  8

                link    a6,#0
                movem.l d1/a1,-(sp)
                move    #$2700,sr
                bsr.w   VDP_SetTransferFlags_question
                swap    d0
                move.w  d0,d1
                andi.w  #$FF,d0
                ori.w   #$8F00,d0
                move.b  d0,d0
                move.w  d0,($C00004).l
                movea.l arg_0(a6),a1
                movea.w #0,a0
                bsr.w   VSRAMRead
                move.w  d0,(a1)+

loc_F4018:                              ; DATA XREF: ROM:000AAFF0↑o
                lea     ($C00000).l,a0
                move.w  (a0),(a1)+
                lsr.w   #8,d1
                move.w  d1,d0
                subq.w  #2,d0
                bmi.s   loc_F402E

loc_F4028:                              ; CODE XREF: sub_F3FE6+44↓j
                move.l  (a0),(a1)+
                dbf     d0,loc_F4028

loc_F402E:                              ; CODE XREF: sub_F3FE6+40↑j
                andi.w  #$FF,d0
                ori.w   #$8F00,d0
                move.b  #2,d0
                move.w  d0,($C00004).l
                move    #$2500,sr
                moveq   #0,d0
                move.w  d1,d0
                movem.l (sp)+,d1/a1
                unlk    a6
                rts
; End of function sub_F3FE6
