; ---------------------------------------------------------------------------
; Prologue cutscene played before the attract demo
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------



; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

IntroCutscene_Prologue:                              ; CODE XREF: Frontend_MainLoop:loc_D4810↑p

var_4           = -4

                link    a6,#-4
                move.l  d2,-(sp)
                move.l  (dword_FFABC).l,var_4(a6)
                pea     ($FFFFFFFF).w
                jsr     VDP_Mutex
                jsr     VBlankMutex_Lock
                jsr     VDP_InitialiseRegisters
                clr.l   -(sp)
                pea     (3).w
                jsr     VDP_ConfigureModeRegister3
                pea     var_4(a6)
                jsr     VDP_LoadToVRAM_Unknown1
                jsr     IntroCutscene_ResetTileOffsets
                pea     (rom_intro_tileset).l
                jsr     LoadCompressedOrUncompressedTiles
                move.w  (word_9937E).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (word_9937C).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_99380).l,-(sp)
                jsr     LoadTileLayoutToPlaneB
                move.w  (word_9938E).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (word_9938C).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_99390).l,-(sp)
                jsr     LoadTileLayoutToPlaneB
                lea     $2C(sp),sp
                move.w  (word_9939E).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (word_9939C).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_993A0).l,-(sp)
                jsr     LoadTileLayoutToPlaneA
                move.w  (word_99396).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (word_99394).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_99398).l,-(sp)
                jsr     LoadTileLayoutToPlaneA
                pea     (rom_intro_cutscenes_palette_set_offset).l
                jsr     Sequencer_UploadPalleteToVDP     ; void Sequencer_UploadPalleteToVDP(short *palette);
                                        ; Loads a palette to the base of CRAM.
                                        ; palette[0] is the # of bytes; palette[1..palette[0]] is the actual palette.
                jsr     VBlankMutex_Lock
                subq.l  #2,sp
                move.w  (word_993B4).l,-(sp)
                clr.l   -(sp)
                jsr     VDP_CRAMWriteOneTo
                pea     (VBlankCallback___IntroCutscene_AnimateWater).l
                jsr     VBlankFunctionPtr_Add
                pea     (VBlankCallback___IntroCutscene_AnimateLayerPlanes).l
                jsr     VBlankFunctionPtr_Add
                pea     ($16).w ; Intro sequence music
                jsr     GEMS_StartSong
                lea     $30(sp),sp
                jsr     VDP_TurnDisplayOn
                pea     ($FFFFFFFF).w
                jsr     Sequencer_UnsetFlags_ReturnNewFlags
                jsr     Sequencer_PlayPrologueCutscene(pc)
                nop
                move.l  d0,d2
                beq.s   loc_F2DCC
                jsr     sub_F4F00
                jsr     sub_F4D00
                jsr     sub_F54F8
                jsr     GEMS_StopAll

loc_F2DCC:                              ; CODE XREF: IntroCutscene_Prologue+130↑j
                pea     ($1E).w
                jsr     Sequencer_FadeToBlack
                jsr     VDP_TurnDisplayOff
                pea     (VBlankCallback___IntroCutscene_AnimateLayerPlanes).l
                jsr     VBlankFunctionPtr_Remove
                pea     (VBlankCallback___IntroCutscene_AnimateWater).l
                jsr     VBlankFunctionPtr_Remove
                clr.l   -(sp)
                jsr     VDP_Mutex
                lea     $14(sp),sp
                btst    #7,d2
                beq.s   loc_F2E0A
                moveq   #1,d0
                bra.s   loc_F2E0C
; ---------------------------------------------------------------------------

loc_F2E0A:                              ; CODE XREF: IntroCutscene_Prologue+182↑j
                moveq   #0,d0

loc_F2E0C:                              ; CODE XREF: IntroCutscene_Prologue+186↑j
                move.l  (sp)+,d2
                unlk    a6
                rts
; End of function IntroCutscene_Prologue


; =============== S U B R O U T I N E =======================================


Sequencer_PlayPrologueCutscene:                              ; CODE XREF: IntroCutscene_Prologue+128↑p
                pea     ($F0).w
                pea     (rom_intro_sequences_begin).l
                jsr     AnimSequence_Begin
                addq.l  #8,sp
                rts
; End of function Sequencer_PlayPrologueCutscene


