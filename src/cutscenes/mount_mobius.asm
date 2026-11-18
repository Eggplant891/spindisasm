; ---------------------------------------------------------------------------
; Mount Mobius cutscenes (after the third bonus stage and in the ending), including the front view of Tails' plane
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------



; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Cutscene_MountMobius:                              ; CODE XREF: RunUpdate_TallyScoreAndEndLevel+512↑p
                                        ; Application_LoadAssetsToReturnToFrontend+9E↓p

var_10          = -$10
var_4           = -4
arg_3           =  $B

                link    a6,#-4
                movem.l d2/a2-a3,-(sp)
                lea     var_4(a6),a3
                move.l  (dword_FFAB8).l,var_4(a6)
                movea.l #s_level_tile_working_data,a2
                pea     ($FFFFFFFF).w
                jsr     VDP_Mutex
                jsr     VBlankMutex_Lock
                jsr     VDP_InitialiseRegisters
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
                move.w  (word_99386).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (word_99384).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_99388).l,-(sp)
                jsr     LoadTileLayoutToPlaneB
                move.w  (word_9939E).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (word_9939C).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_993A0).l,-(sp)
                jsr     LoadTileLayoutToPlaneA
                lea     $2C(sp),sp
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
                subq.l  #2,sp
                move.w  (word_993B4).l,-(sp)
                clr.l   -(sp)
                jsr     VDP_CRAMWriteOneTo
                clr.l   -(sp)
                clr.l   -(sp)
                jsr     VDP_ConfigureModeRegister3
                move.w  #$FFE0,(a2)
                move.w  #$18,2(a2)
                move.l  a2,-(sp)
                jsr     LoadToVRAM_Unknown_1
                move.l  a3,-(sp)
                jsr     VDP_LoadToVRAM_Unknown1
                pea     (VBlankCallback___IntroCutscene_AnimateLayerPlanes).l
                jsr     VBlankFunctionPtr_Add
                pea     (byte_F442C).l
                jsr     VBlankFunctionPtr_Add
                lea     $30(sp),sp
                jsr     VDP_TurnDisplayOn
                pea     ($49).w
                jsr     GEMS_StartSong
                addq.l  #4,sp
                moveq   #0,d0
                move.b  arg_3(a6),d0
                moveq   #1,d1
                cmp.b   d1,d0
                beq.s   loc_F2794
                moveq   #2,d1
                cmp.b   d1,d0
                beq.s   loc_F27A8
                bra.s   loc_F27C2
; ---------------------------------------------------------------------------

loc_F2794:                              ; CODE XREF: Cutscene_MountMobius+138↑j
                move.l  a3,-(sp)
                move.l  a2,-(sp)
                jsr     Cutscene_RobotnikEscape(pc)
                nop
                addq.l  #8,sp
                move.l  d0,d2
                pea     (off_10).w
                bra.s   loc_F27BA
; ---------------------------------------------------------------------------

loc_F27A8:                              ; CODE XREF: Cutscene_MountMobius+13E↑j
                move.l  a3,-(sp)
                move.l  a2,-(sp)
                jsr     Cutscene_RobotnikFallsIntoMountMobius(pc)
                nop
                addq.l  #8,sp
                move.l  d0,d2
                pea     (off_20).w

loc_F27BA:                              ; CODE XREF: Cutscene_MountMobius+154↑j
                jsr     Sequencer_FadeToBlack
                addq.l  #4,sp

loc_F27C2:                              ; CODE XREF: Cutscene_MountMobius+140↑j
                jsr     GEMS_StopAll
                jsr     VDP_TurnDisplayOff
                pea     (VBlankCallback___IntroCutscene_AnimateLayerPlanes).l
                jsr     VBlankFunctionPtr_Remove
                pea     (byte_F442C).l
                jsr     VBlankFunctionPtr_Remove
                clr.l   -(sp)
                jsr     VDP_Mutex
                lea     $C(sp),sp
                btst    #7,d2
                beq.s   loc_F27FC
                moveq   #1,d0
                bra.s   loc_F27FE
; ---------------------------------------------------------------------------

loc_F27FC:                              ; CODE XREF: Cutscene_MountMobius+1A4↑j
                moveq   #0,d0

loc_F27FE:                              ; CODE XREF: Cutscene_MountMobius+1A8↑j
                movem.l var_10(a6),d2/a2-a3
                unlk    a6
                rts
; End of function Cutscene_MountMobius


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Cutscene_RobotnikEscape:                              ; CODE XREF: Cutscene_MountMobius+146↑p

var_54          = -$54
var_30          = -$30
arg_0           =  8
arg_4           =  $C

                link    a6,#-$30
                movem.l d2-d6/a2-a5,-(sp)
                movea.l arg_4(a6),a2
                movea.l arg_0(a6),a3
                lea     var_30(a6),a4
                movea.l #VBlankMutex_Lock,a5
                moveq   #3,d5
                clr.w   d4
                moveq   #0,d3
                jsr     (a5)
                move.l  a4,-(sp)
                jsr     Cutscene_CreateTailsPlaneFrontSprites(pc)
                nop
                pea     (off_B0).w
                pea     (unk_2E0).w
                pea     (unk_A00).w
                jsr     IntroCutscene_MountMobius_Unknown
                lea     $10(sp),sp
                move.l  #$420,d6

loc_F284E:                              ; CODE XREF: Cutscene_RobotnikEscape+114↓j
                add.w   d5,2(a3)
                add.w   d4,2(a2)
                tst.l   d3
                bne.s   loc_F2870
                cmpi.w  #$28,2(a2) ; '('
                bge.s   loc_F2870
                moveq   #$1E,d3
                pea     (off_50).w ; Launching robotnik ship in cutscene
                jsr     GEMS_StartSong
                addq.l  #4,sp

loc_F2870:                              ; CODE XREF: Cutscene_RobotnikEscape+50↑j
                                        ; Cutscene_RobotnikEscape+58↑j
                jsr     (a5)
                clr.l   -(sp)
                clr.l   -(sp)
                jsr     Cutscene_MountMobius_Sub_Unknown
                jsr     (a5)
                move.l  a3,-(sp)
                jsr     LoadToVRAM_Unknown_1
                move.l  a2,-(sp)
                jsr     VDP_LoadToVRAM_Unknown1
                move.w  d4,d0
                ext.l   d0
                neg.l   d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                move.w  d5,d0
                ext.l   d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                jsr     Cutscene_MountMobius_Sub_Unknown
                lea     $18(sp),sp
                tst.l   d3
                beq.s   loc_F28DA
                neg.w   d4
                subq.l  #1,d3
                bgt.s   loc_F28D6
                addq.l  #1,d2
                moveq   #$20,d0 ; ' '
                cmp.l   d2,d0
                bge.s   loc_F28BE
                moveq   #$20,d2 ; ' '

loc_F28BE:                              ; CODE XREF: Cutscene_RobotnikEscape+B2↑j
                move.l  d2,d0
                neg.l   d0
                move.l  d0,-(sp)
                clr.l   -(sp)
                move.l  a4,-(sp)
                jsr     sub_F2C44(pc)
                nop
                lea     $C(sp),sp
                moveq   #$FFFFFFFF,d3
                bra.s   loc_F2912
; ---------------------------------------------------------------------------

loc_F28D6:                              ; CODE XREF: Cutscene_RobotnikEscape+AA↑j
                moveq   #$FFFFFFF4,d2
                bra.s   loc_F2912
; ---------------------------------------------------------------------------

loc_F28DA:                              ; CODE XREF: Cutscene_RobotnikEscape+A4↑j
                pea     (1).w
                pea     ($FFFFFFFE).w
                jsr     Util_RandomInRange
                ext.l   d0
                bge.s   loc_F28EE
                addq.l  #1,d0

loc_F28EE:                              ; CODE XREF: Cutscene_RobotnikEscape+E2↑j
                asr.l   #1,d0
                move.w  d0,d4
                move.w  d4,d2
                ext.l   d2
                lsl.l   #4,d2
                move.l  d2,d0
                neg.l   d0
                move.l  d0,-(sp)
                move.w  d5,d0
                ext.l   d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                move.l  a4,-(sp)
                jsr     sub_F2C44(pc)
                nop
                lea     $14(sp),sp

loc_F2912:                              ; CODE XREF: Cutscene_RobotnikEscape+CC↑j
                                        ; Cutscene_RobotnikEscape+D0↑j
                sub.l   d2,d6
                neg.w   d5
                cmpi.l  #$FFFFFC40,d6
                bgt.w   loc_F284E
                jsr     (a5)
                jsr     ShowdownIntroCutscene_CleanupTileInstances
                move.l  a4,-(sp)
                jsr     Sequencer_UpdateSprites_12(pc)
                nop
                pea     (off_50).w
                jsr     GEMS_StopSong
                moveq   #0,d0
                movem.l var_54(a6),d2-d6/a2-a5
                unlk    a6
                rts
; End of function Cutscene_RobotnikEscape


; =============== S U B R O U T I N E =======================================


Cutscene_RobotnikFallsIntoMountMobius:                              ; CODE XREF: Cutscene_MountMobius+15A↑p

arg_0           =  4
arg_4           =  8

                movem.l d2-d7/a2-a5,-(sp)
                movea.l $28+arg_4(sp),a2
                movea.l $28+arg_0(sp),a3
                movea.l #VBlankMutex_Lock,a4
                movea.l #Cutscene_MountMobius_Sub_Unknown,a5
                moveq   #3,d3
                clr.w   d5
                move.l  #$FFFFFEC0,d4
                move.w  #$28,2(a2) ; '('
                jsr     (a4)
                move.l  a2,-(sp)
                jsr     VDP_LoadToVRAM_Unknown1
                pea     ($A).w
                pea     (off_420).w
                pea     (unk_A00).w
                jsr     IntroCutscene_MountMobius_Unknown
                subq.l  #2,sp
                move.w  (rom_sprite_flags_none).l,-(sp)
                pea     (off_A0).w
                move.l  d4,-(sp)
                pea     (unk_A00).w
                pea     (off_A17BC).l
                jsr     LoadSpriteTile
                move.l  d0,d6
                pea     ($33).w ; Falling down
                jsr     GEMS_StartSong
                lea     $28(sp),sp
                moveq   #0,d2
                move.w  d5,d7
                ext.l   d7
                neg.l   d7
                lsl.l   #4,d7
                bra.w   loc_F2A4E
; ---------------------------------------------------------------------------

loc_F29C6:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+10E↓j
                add.w   d3,2(a3)
                jsr     (a4)
                clr.l   -(sp)
                clr.l   -(sp)
                jsr     (a5)
                subq.l  #2,sp
                move.w  (rom_sprite_flags_none).l,-(sp)
                clr.l   -(sp)
                pea     (off_8).w
                clr.l   -(sp)
                btst    #1,d2
                beq.s   loc_F29F0
                pea     (off_A17C4).l
                bra.s   loc_F29F6
; ---------------------------------------------------------------------------

loc_F29F0:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+A0↑j
                pea     (off_A17BC).l

loc_F29F6:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+A8↑j
                move.l  d6,-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                jsr     (a4)
                move.l  a3,-(sp)
                jsr     LoadToVRAM_Unknown_1
                move.l  a2,-(sp)
                jsr     VDP_LoadToVRAM_Unknown1
                move.l  d7,-(sp)
                move.w  d3,d0
                ext.l   d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                jsr     (a5)
                lea     $30(sp),sp
                subq.l  #2,sp
                move.w  (rom_sprite_flags_none).l,-(sp)
                clr.l   -(sp)
                pea     (off_8).w
                clr.l   -(sp)
                btst    #1,d2
                pea     (off_A17BC).l
                move.l  d6,-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                lea     $18(sp),sp
                moveq   #$10,d0
                add.l   d0,d4
                neg.w   d3
                addq.l  #1,d2

loc_F2A4E:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+7C↑j
                cmpi.l  #$780,d4
                blt.w   loc_F29C6
                move.w  (word_9937E).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (word_9937C).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_99380).l,-(sp)
                jsr     LoadTileLayoutToPlaneB
                pea     ($1B).w
                clr.l   -(sp)
                pea     (word_9933E).l
                jsr     sub_F3D76
                move.l  d6,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                pea     ($2B).w ; Boss taking damage
                jsr     GEMS_StartSong
                lea     $20(sp),sp
                moveq   #0,d2
                bra.w   loc_F2B52
; ---------------------------------------------------------------------------

loc_F2AA6:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+216↓j
                add.w   d3,2(a3)
                add.w   d5,2(a2)
                jsr     (a4)
                clr.l   -(sp)
                clr.l   -(sp)
                jsr     (a5)
                jsr     (a4)
                move.l  a3,-(sp)
                jsr     LoadToVRAM_Unknown_1
                move.l  a2,-(sp)
                jsr     VDP_LoadToVRAM_Unknown1
                move.w  d5,d0
                ext.l   d0
                neg.l   d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                move.w  d3,d0
                ext.l   d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                jsr     (a5)
                pea     (1).w
                pea     ($FFFFFFFD).w
                jsr     Util_RandomInRange
                lea     $20(sp),sp
                move.w  d0,d5
                moveq   #1,d0
                cmp.l   d2,d0
                bne.s   loc_F2B1A
                move.w  2(a2),d0
                ext.l   d0
                moveq   #$FFFFFFB8,d1
                cmp.l   d0,d1
                ble.s   loc_F2B1A
                pea     ($11).w
                clr.l   -(sp)
                pea     (word_9933E).l
                jsr     sub_F3D76
                lea     $C(sp),sp
                bra.s   loc_F2B4E
; ---------------------------------------------------------------------------

loc_F2B1A:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+1AE↑j
                                        ; Cutscene_RobotnikFallsIntoMountMobius+1BA↑j
                tst.l   d2
                bne.s   loc_F2B50
                move.w  2(a2),d0
                ext.l   d0
                moveq   #$FFFFFFE0,d1
                cmp.l   d0,d1
                ble.s   loc_F2B50
                pea     ($16).w
                clr.l   -(sp)
                pea     (word_9933E).l
                jsr     sub_F3D76
                lea     $C(sp),sp
                tst.w   d3
                bge.s   loc_F2B4A
                move.w  #$FFFB,d0
                bra.s   loc_F2B4C
; ---------------------------------------------------------------------------

loc_F2B4A:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+1FC↑j
                moveq   #5,d0

loc_F2B4C:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+202↑j
                move.w  d0,d3

loc_F2B4E:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+1D2↑j
                addq.l  #1,d2

loc_F2B50:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+1D6↑j
                                        ; Cutscene_RobotnikFallsIntoMountMobius+1E2↑j
                neg.w   d3

loc_F2B52:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+15C↑j
                move.w  2(a2),d0
                ext.l   d0
                moveq   #$FFFFFFA0,d1
                cmp.l   d0,d1
                blt.w   loc_F2AA6
                jsr     (a4)
                jsr     GEMS_StopAll
                pea     ($6B).w ; Eruption bonus or boss destruction
                jsr     GEMS_StartSong
                jsr     ShowdownIntroCutscene_CleanupTileInstances
                pea     (VBlankCallback___IntroCutscene_AnimateLayerPlanes).l
                jsr     VBlankFunctionPtr_Remove
                pea     (byte_F442C).l
                jsr     VBlankFunctionPtr_Remove
                pea     (off_10).w
                jsr     Cutscene_EndingSequence_MountMobus_PaletteAnimation
                lea     $10(sp),sp
                moveq   #0,d2

loc_F2BA0:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+262↓j
                jsr     (a4)
                addq.l  #1,d2
                moveq   #$68,d0 ; 'h'
                cmp.l   d2,d0
                bgt.s   loc_F2BA0
                moveq   #0,d0
                movem.l (sp)+,d2-d7/a2-a5
                rts
; End of function Cutscene_RobotnikFallsIntoMountMobius


; =============== S U B R O U T I N E =======================================


Cutscene_CreateTailsPlaneFrontSprites:                              ; CODE XREF: Cutscene_RobotnikEscape+24↑p

arg_0           =  4

                movem.l d2-d3/a2-a5,-(sp)
                movea.l $18+arg_0(sp),a5
                moveq   #0,d2
                moveq   #6,d3
                movea.l #rom_tails_plane_front_sprites,a2
                movea.l a5,a4
                moveq   #$18,d0
                adda.l  d0,a4
                movea.l a5,a3
                bra.s   loc_F2C14
; ---------------------------------------------------------------------------

loc_F2BCE:                              ; CODE XREF: Cutscene_CreateTailsPlaneFrontSprites+66↓j
                subq.l  #2,sp
                move.w  (rom_sprite_flags_none).l,-(sp)
                pea     (off_A0).w
                pea     (off_420).w
                pea     (unk_A00).w
                move.l  (a2),-(sp)
                jsr     LoadSpriteTile
                move.l  d0,(a3)+
                subq.l  #2,sp
                move.w  (rom_sprite_flags_hflip).l,-(sp)
                pea     (off_A0).w
                pea     (off_420).w
                pea     (unk_A00).w
                move.l  (a2),-(sp)
                jsr     LoadSpriteTile
                lea     $28(sp),sp
                move.l  d0,(a4)+
                addq.l  #4,a2
                addq.l  #1,d2
                addq.l  #1,d3

loc_F2C14:                              ; CODE XREF: Cutscene_CreateTailsPlaneFrontSprites+1A↑j
                moveq   #6,d0
                cmp.l   d2,d0
                bgt.s   loc_F2BCE
                movem.l (sp)+,d2-d3/a2-a5
                rts
; End of function Cutscene_CreateTailsPlaneFrontSprites


; =============== S U B R O U T I N E =======================================


Sequencer_UpdateSprites_12:                              ; CODE XREF: Cutscene_RobotnikEscape+122↑p

arg_0           =  4

                movem.l d2/a2-a3,-(sp)
                movea.l $C+arg_0(sp),a3
                moveq   #0,d2
                movea.l a3,a2

loc_F2C2C:                              ; CODE XREF: Sequencer_UpdateSprites_12+1C↓j
                move.l  (a2)+,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                addq.l  #4,sp
                addq.l  #1,d2
                moveq   #$C,d0
                cmp.l   d2,d0
                bgt.s   loc_F2C2C
                movem.l (sp)+,d2/a2-a3
                rts
; End of function Sequencer_UpdateSprites_12


; =============== S U B R O U T I N E =======================================


sub_F2C44:                              ; CODE XREF: Cutscene_RobotnikEscape+C0↑p
                                        ; Cutscene_RobotnikEscape+100↑p

arg_0           =  4
arg_4           =  8
arg_8           =  $C

                movem.l d2-d4/a2-a3,-(sp)
                move.l  $14+arg_8(sp),d3
                move.l  $14+arg_4(sp),d4
                movea.l $14+arg_0(sp),a3
                moveq   #0,d2
                movea.l a3,a2

loc_F2C58:                              ; CODE XREF: sub_F2C44+36↓j
                subq.l  #2,sp
                move.w  (rom_sprite_flags_none).l,-(sp)
                clr.l   -(sp)
                move.l  d3,-(sp)
                move.l  d4,-(sp)
                clr.l   -(sp)
                move.l  (a2)+,-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                lea     $18(sp),sp
                addq.l  #1,d2
                moveq   #$C,d0
                cmp.l   d2,d0
                bgt.s   loc_F2C58
                movem.l (sp)+,d2-d4/a2-a3
                rts
; End of function sub_F2C44
