; ---------------------------------------------------------------------------
; Ending cutscene and the intro starfield
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------



; =============== S U B R O U T I N E =======================================


Cutscene_EndingSequence:                              ; CODE XREF: Application_LoadAssetsToReturnToFrontend+88↑p
                move.l  d2,-(sp)
                jsr     VBlankMutex_Lock
                jsr     sub_F5C98(pc)
                nop
                clr.l   -(sp)
                pea     (rom_sequence_ending_airplane_rescure).l
                jsr     AnimSequence_Begin
                addq.l  #8,sp
                move.l  d0,d2
                jsr     sub_F5F82(pc)
                nop
                jsr     GEMS_StopAll
                move.l  d2,d0
                move.l  (sp)+,d2
                rts
; End of function Cutscene_EndingSequence


; =============== S U B R O U T I N E =======================================


sub_F5C98:                              ; CODE XREF: Cutscene_EndingSequence+8↑p
                movem.l d2/a2-a3,-(sp)
                movea.l #Util_RandomInRange,a3
                moveq   #0,d2
                movea.l #s_level_tile_working_data,a2

loc_F5CAA:                              ; CODE XREF: sub_F5C98+62↓j
                subq.l  #2,sp
                move.w  (word_A8816).l,-(sp)
                pea     ($1E0).w
                pea     ($DF).w
                clr.l   -(sp)
                jsr     (a3)
                addq.l  #8,sp
                lsl.l   #4,d0
                move.l  d0,-(sp)
                pea     ($13F).w
                clr.l   -(sp)
                jsr     (a3)
                addq.l  #8,sp
                lsl.l   #4,d0
                move.l  d0,-(sp)
                pea     (2).w
                clr.l   -(sp)
                jsr     (a3)
                addq.l  #8,sp
                lsl.w   #2,d0
                movea.l #off_A881E,a0
                move.l  (a0,d0.w),-(sp)
                jsr     LoadSpriteTile
                lea     $14(sp),sp
                move.l  d0,(a2)+
                addq.l  #1,d2
                moveq   #$28,d0 ; '('
                cmp.l   d2,d0
                bgt.s   loc_F5CAA
                movem.l (sp)+,d2/a2-a3
                rts
; End of function sub_F5C98


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

sub_F5D02:                              ; CODE XREF: Sequencer_UnknownPaletteAnimation+30↓p
                                        ; DATA XREF: ROM:0009B484↑o ...

var_34          = -$34
var_A           = -$A
var_8           = -8
arg_0           =  8
arg_4           =  $C

                link    a6,#-$C
                movem.l d2-d7/a2-a5,-(sp)
                move.l  arg_4(a6),d7
                movea.l #Util_RandomInRange,a4
                lea     arg_0(a6),a5
                moveq   #0,d6
                movea.l #s_level_tile_working_data,a2
                lea     var_8(a6),a3

loc_F5D24:                              ; CODE XREF: sub_F5D02+FE↓j
                move.l  (a2),-(sp)
                pea     var_A(a6)
                jsr     sub_F42FE
                addq.l  #8,sp
                tst.w   var_A(a6)
                blt.s   loc_F5D4C
                cmpi.w  #$1400,var_A(a6)
                bgt.s   loc_F5D4C
                tst.w   (a3)
                blt.s   loc_F5D4C
                cmpi.w  #$E00,(a3)
                ble.w   loc_F5DDC

loc_F5D4C:                              ; CODE XREF: sub_F5D02+34↑j
                                        ; sub_F5D02+3C↑j ...
                move.l  (a2),-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                tst.l   (a5)
                ble.s   loc_F5D5E
                moveq   #0,d5
                moveq   #0,d4
                bra.s   loc_F5D74
; ---------------------------------------------------------------------------

loc_F5D5E:                              ; CODE XREF: sub_F5D02+54↑j
                tst.l   (a5)
                bge.s   loc_F5D6C
                move.l  #$13F,d5
                move.l  d5,d4
                bra.s   loc_F5D74
; ---------------------------------------------------------------------------

loc_F5D6C:                              ; CODE XREF: sub_F5D02+5E↑j
                moveq   #0,d5
                move.l  #$13F,d4

loc_F5D74:                              ; CODE XREF: sub_F5D02+5A↑j
                                        ; sub_F5D02+68↑j
                tst.l   d7
                ble.s   loc_F5D7E
                moveq   #0,d3
                moveq   #0,d2
                bra.s   loc_F5D94
; ---------------------------------------------------------------------------

loc_F5D7E:                              ; CODE XREF: sub_F5D02+74↑j
                tst.l   d7
                bge.s   loc_F5D8C
                move.l  #$DF,d3
                move.l  d3,d2
                bra.s   loc_F5D94
; ---------------------------------------------------------------------------

loc_F5D8C:                              ; CODE XREF: sub_F5D02+7E↑j
                moveq   #0,d3
                move.l  #$DF,d2

loc_F5D94:                              ; CODE XREF: sub_F5D02+7A↑j
                                        ; sub_F5D02+88↑j
                subq.l  #2,sp
                move.w  (word_A8816).l,-(sp)
                pea     ($1E0).w
                move.l  d2,-(sp)
                move.l  d3,-(sp)
                jsr     (a4)
                addq.l  #8,sp
                lsl.l   #4,d0
                move.l  d0,-(sp)
                move.l  d4,-(sp)
                move.l  d5,-(sp)
                jsr     (a4)
                addq.l  #8,sp
                lsl.l   #4,d0
                move.l  d0,-(sp)
                pea     (2).w
                clr.l   -(sp)
                jsr     (a4)
                addq.l  #8,sp
                lsl.w   #2,d0
                movea.l #off_A881E,a0
                move.l  (a0,d0.w),-(sp)
                jsr     LoadSpriteTile
                lea     $18(sp),sp
                move.l  d0,(a2)
                bra.s   loc_F5DF8
; ---------------------------------------------------------------------------

loc_F5DDC:                              ; CODE XREF: sub_F5D02+46↑j
                subq.l  #2,sp
                move.w  (word_A8816).l,-(sp)
                clr.l   -(sp)
                move.l  d7,-(sp)
                move.l  (a5),-(sp)
                clr.l   -(sp)
                move.l  (a2),-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                lea     $18(sp),sp

loc_F5DF8:                              ; CODE XREF: sub_F5D02+D8↑j
                addq.l  #4,a2
                addq.l  #1,d6
                moveq   #$28,d0 ; '('
                cmp.l   d6,d0
                bgt.w   loc_F5D24
                movem.l var_34(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function sub_F5D02


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Sequencer_UnknownPaletteAnimation:

var_120         = -$120
var_100         = -$100
var_80          = -$80
arg_0           =  8
arg_4           =  $C

                link    a6,#-$100
                movem.l d2-d5/a2-a5,-(sp)
                move.l  arg_4(a6),d4
                move.l  arg_0(a6),d5
                lea     var_100(a6),a4
                movea.l #VBlankMutex_Lock,a5
                jsr     (a5)
                pea     var_80(a6)
                pea     (off_40).w
                clr.l   -(sp)
                jsr     VDP_CRAMReadColours
                move.l  d4,-(sp)
                move.l  d5,-(sp)
                bsr.w   sub_F5D02
                lea     $14(sp),sp
                moveq   #1,d3

loc_F5E48:                              ; CODE XREF: Sequencer_UnknownPaletteAnimation+148↓j
                clr.w   d2
                move.w  d2,d0
                add.w   d0,d0
                lea     var_80(a6,d0.w),a0
                movea.l a0,a2
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a3

loc_F5E60:                              ; CODE XREF: Sequencer_UnknownPaletteAnimation+F4↓j
                move.w  d3,d0
                ext.l   d0
                move.b  1(a2),d1
                andi.l  #$F,d1
                jsr     Math_Multiply_u32
                asr.l   #5,d0
                move.b  1(a2),d1
                andi.l  #$F,d1
                sub.l   d0,d1
                andi.l  #$F,d1
                andi.b  #$F0,1(a3)
                or.b    d1,1(a3)
                moveq   #0,d0
                move.b  1(a2),d0
                lsr.l   #4,d0
                andi.l  #$F,d0
                move.w  d3,d1
                ext.l   d1
                jsr     Math_Multiply_u32
                asr.l   #5,d0
                moveq   #0,d1
                move.b  1(a2),d1
                lsr.l   #4,d1
                andi.l  #$F,d1
                sub.l   d0,d1
                andi.l  #$F,d1
                lsl.l   #4,d1
                andi.b  #$F,1(a3)
                or.b    d1,1(a3)
                move.w  d3,d0
                ext.l   d0
                move.b  (a2),d1
                andi.l  #$F,d1
                jsr     Math_Multiply_u32
                asr.l   #5,d0
                move.b  (a2),d1
                andi.l  #$F,d1
                sub.l   d0,d1
                andi.l  #$F,d1
                andi.b  #$F0,(a3)
                or.b    d1,(a3)
                addq.l  #2,a3
                addq.l  #2,a2
                addq.w  #1,d2
                cmpi.w  #$40,d2 ; '@'
                blt.w   loc_F5E60
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l #s_level_tile_working_data,a0
                adda.l  d0,a0
                movea.l a0,a2

loc_F5F18:                              ; CODE XREF: Sequencer_UnknownPaletteAnimation+12C↓j
                subq.l  #2,sp
                move.w  (word_A8816).l,-(sp)
                clr.l   -(sp)
                move.l  d4,-(sp)
                move.l  d5,-(sp)
                clr.l   -(sp)
                move.l  (a2)+,-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                lea     $18(sp),sp
                addq.w  #1,d2
                cmpi.w  #$28,d2 ; '('
                blt.s   loc_F5F18
                jsr     (a5)
                move.l  a4,-(sp)
                pea     (off_40).w
                clr.l   -(sp)
                jsr     VDP_CRAMWriteColours
                lea     $C(sp),sp
                addq.w  #1,d3
                cmpi.w  #$20,d3 ; ' '
                blt.w   loc_F5E48
                pea     (off_80).w
                clr.l   -(sp)
                move.l  a4,-(sp)
                jsr     sub_FFA4A
                jsr     (a5)
                move.l  a4,-(sp)
                pea     (off_40).w
                clr.l   -(sp)
                jsr     VDP_CRAMWriteColours
                movem.l var_120(a6),d2-d5/a2-a5
                unlk    a6
                rts
; End of function Sequencer_UnknownPaletteAnimation


; =============== S U B R O U T I N E =======================================


sub_F5F82:                              ; CODE XREF: Cutscene_EndingSequence+20↑p
                movem.l d2/a2,-(sp)
                moveq   #0,d2
                movea.l #s_level_tile_working_data,a2

loc_F5F8E:                              ; CODE XREF: sub_F5F82+1C↓j
                move.l  (a2)+,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                addq.l  #4,sp
                addq.l  #1,d2
                moveq   #$28,d0 ; '('
                cmp.l   d2,d0
                bgt.s   loc_F5F8E
                movem.l (sp)+,d2/a2
                rts
; End of function sub_F5F82

