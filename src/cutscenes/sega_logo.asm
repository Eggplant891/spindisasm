; ---------------------------------------------------------------------------
; Sega logo intro cutscene
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

IntroCutscene_SegaLogo:                              ; CODE XREF: Frontend_MainLoop+2↑p

var_4           = -4

                link    a6,#-4
                move.l  d2,-(sp)
                move.l  (dword_FFAB4).l,var_4(a6)
                pea     ($FFFFFFFF).w
                jsr     VDP_Mutex
                jsr     VBlankMutex_Lock
                jsr     VDP_InitialiseRegisters
                clr.l   -(sp)
                clr.l   -(sp)
                jsr     VDP_ConfigureModeRegister3
                pea     var_4(a6)
                jsr     LoadToVRAM_Unknown_1
                pea     var_4(a6)
                jsr     VDP_LoadToVRAM_Unknown1
                pea     (rom_intro_tileset).l
                jsr     LoadCompressedOrUncompressedTiles
                move.w  (word_99366).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (word_99364).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_99368).l,-(sp)
                jsr     LoadTileLayoutToPlaneA
                pea     (rom_intro_cutscenes_palette_set_offset).l
                jsr     Sequencer_UploadPalleteToVDP     ; void Sequencer_UploadPalleteToVDP(short *palette);
                                        ; Loads a palette to the base of CRAM.
                                        ; palette[0] is the # of bytes; palette[1..palette[0]] is the actual palette.
                lea     $28(sp),sp
                clr.l   -(sp)
                pea     (rom_intro_sega_logo_palette_question).l
                clr.l   -(sp)
                jsr     Sequencer_AnimatePaletteGradient_question
                jsr     VDP_TurnDisplayOn
                pea     ($19).w
                pea     (off_993FA).l
                clr.l   -(sp)
                jsr     Sequencer_AnimatePaletteGradient_question
                pea     ($FFFFFFFF).w
                jsr     Sequencer_UnsetFlags_ReturnNewFlags
                pea     ($F0).w
                pea     (rom_sequence_sega_logo).l
                jsr     AnimSequence_Begin
                move.l  d0,d2
                beq.s   loc_F2624
                jsr     sub_F4ABA
                jsr     GEMS_StopAll

loc_F2624:                              ; CODE XREF: IntroCutscene_SegaLogo+C2↑j
                pea     (off_10).w
                jsr     Sequencer_FadeToBlack
                jsr     VDP_TurnDisplayOff
                clr.l   -(sp)
                jsr     VDP_Mutex
                lea     $2C(sp),sp
                btst    #7,d2
                beq.s   loc_F264A
                moveq   #1,d0
                bra.s   loc_F264C
; ---------------------------------------------------------------------------

loc_F264A:                              ; CODE XREF: IntroCutscene_SegaLogo+F0↑j
                moveq   #0,d0

loc_F264C:                              ; CODE XREF: IntroCutscene_SegaLogo+F4↑j
                move.l  (sp)+,d2
                unlk    a6
                rts
; End of function IntroCutscene_SegaLogo
