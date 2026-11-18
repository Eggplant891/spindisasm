; ---------------------------------------------------------------------------
; Application_LoadAssetsToReturnToFrontend
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------



; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Application_LoadAssetsToReturnToFrontend:                              ; CODE XREF: RunUpdate_TallyScoreAndEndLevel:loc_D4E1C↑p

var_C           = -$C
var_8           = -8
var_4           = -4

                link    a6,#-8
                move.l  d2,-(sp)
                move.l  (dword_FFAC8).l,var_4(a6)
                move.l  (dword_FFACC).l,var_8(a6)
                pea     ($FFFFFFFF).w
                jsr     VDP_Mutex
                jsr     VBlankMutex_Lock
                jsr     VDP_InitialiseRegisters
                pea     (rom_intro_tileset).l
                jsr     LoadCompressedOrUncompressedTiles
                pea     (rom_intro_cutscenes_palette_set_offset).l
                jsr     Sequencer_UploadPalleteToVDP     ; void Sequencer_UploadPalleteToVDP(short *palette);
                                        ; Loads a palette to the base of CRAM.
                                        ; palette[0] is the # of bytes; palette[1..palette[0]] is the actual palette.
                subq.l  #2,sp
                move.w  (word_993B6).l,-(sp)
                pea     ($F).w
                jsr     VDP_CRAMWriteOneTo
                clr.l   -(sp)
                clr.l   -(sp)
                jsr     VDP_ConfigureModeRegister3
                pea     var_4(a6)
                jsr     LoadToVRAM_Unknown_1
                pea     var_8(a6)
                jsr     VDP_LoadToVRAM_Unknown1
                jsr     VDP_TurnDisplayOn
                pea     ($FFFFFFFF).w
                jsr     Sequencer_UnsetFlags_ReturnNewFlags
                lea     $28(sp),sp
                jsr     Cutscene_EndingSequence(pc)
                nop
                move.l  d0,d2
                jsr     GEMS_StopAll
                tst.l   d2
                bne.s   loc_F5C46
                pea     (2).w
                jsr     Cutscene_MountMobius
                addq.l  #4,sp
                bra.s   loc_F5C52
; ---------------------------------------------------------------------------

loc_F5C46:                              ; CODE XREF: Application_LoadAssetsToReturnToFrontend+98↑j
                btst    #7,d2
                beq.s   loc_F5C50
                moveq   #1,d0
                bra.s   loc_F5C52
; ---------------------------------------------------------------------------

loc_F5C50:                              ; CODE XREF: Application_LoadAssetsToReturnToFrontend+AC↑j
                moveq   #0,d0

loc_F5C52:                              ; CODE XREF: Application_LoadAssetsToReturnToFrontend+A6↑j
                                        ; Application_LoadAssetsToReturnToFrontend+B0↑j
                move.l  d0,d2
                clr.l   -(sp)
                jsr     VDP_Mutex
                move.l  d2,d0
                move.l  var_C(a6),d2
                unlk    a6
                rts
; End of function Cutscene_EndingSequence
