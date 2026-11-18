; ---------------------------------------------------------------------------
; Sequencer sprites: the 80 sprite instances at $FFF2D2, their link chain and the sprite table upload
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------



; =============== S U B R O U T I N E =======================================


Sequencer_ReplaceVDPSpriteInstancePtrAtIndex:                              ; CODE XREF: Sequencer_UpdateVDPSpriteData+20↓p
                                        ; LoadTile_RequestedFromMemoryQuestion+EC↓p
                lea     ($FFF2D2).l,a0

loc_F4056:                              ; CODE XREF: Sequencer_ReplaceVDPSpriteInstancePtrAtIndex+20↓j
                moveq   #0,d0
                move.b  $D(a0),d0
                beq.s   locret_F407A
                cmp.w   d0,d1
                beq.s   loc_F4072
                lea     ($FFF2D2).l,a0
                add.w   d0,d0
                adda.w  d0,a0
                lsl.w   #3,d0
                adda.w  d0,a0
                bra.s   loc_F4056
; ---------------------------------------------------------------------------

loc_F4072:                              ; CODE XREF: Sequencer_ReplaceVDPSpriteInstancePtrAtIndex+10↑j
                move.b  $D(a2),d0
                move.b  d0,$D(a0)

locret_F407A:                           ; CODE XREF: Sequencer_ReplaceVDPSpriteInstancePtrAtIndex+C↑j
                rts
; End of function Sequencer_ReplaceVDPSpriteInstancePtrAtIndex


; =============== S U B R O U T I N E =======================================


sub_F407C:                              ; CODE XREF: LoadSpriteTile+BA↓p
                                        ; LoadTile_RequestedFromMemoryQuestion+F0↓p
                movem.l a3-a4,-(sp)
                lea     ($FFF2D2).l,a3
                swap    d1

loc_F4088:                              ; CODE XREF: sub_F407C+30↓j
                move.b  $D(a3),d1
                beq.s   loc_F40AE
                moveq   #0,d0
                move.b  d1,d0
                add.w   d0,d0
                lea     ($FFF2D2).l,a4
                adda.w  d0,a4
                lsl.w   #3,d0
                adda.w  d0,a4
                move.w  8(a4),d0
                cmp.w   8(a2),d0
                bgt.s   loc_F40AE
                movea.l a4,a3
                bra.s   loc_F4088
; ---------------------------------------------------------------------------

loc_F40AE:                              ; CODE XREF: sub_F407C+10↑j
                                        ; sub_F407C+2C↑j
                move.b  d1,$D(a2)
                swap    d1
                move.b  d1,$D(a3)
                movem.l (sp)+,a3-a4
                rts
; End of function sub_F407C


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

LoadSpriteTile:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+5C↑p
                                        ; Cutscene_CreateTailsPlaneFrontSprites+32↑p ...

arg_0           =  8
arg_6           =  $E
arg_A           =  $12
arg_E           =  $16
arg_10          =  $18

                link    a6,#0
                movem.l d1-d2/a1-a2,-(sp)
                moveq   #$4F,d0 ; 'O'
                lea     ($FFF2D2).l,a2

loc_F40CE:                              ; CODE XREF: LoadSpriteTile+16↓j
                lea     $12(a2),a2
                tst.l   (a2)
                dbeq    d0,loc_F40CE
                cmpi.w  #$FFFF,d0
                beq.w   loc_F4182
                moveq   #$50,d1 ; 'P'
                sub.w   d0,d1
                move    #$2700,sr
                movea.l arg_0(a6),a1
                move.l  a1,(a2)
                move.b  1(a1),$C(a2)
                move.w  6(a1),$E(a2)
                move.w  arg_10(a6),d0
                andi.w  #$F8F8,d0
                eor.b   d0,$E(a2)
                clr.b   d0
                eor.w   d0,$E(a2)
                move.w  arg_6(a6),4(a2)
                move.w  arg_A(a6),6(a2)
                move.w  arg_E(a6),8(a2)
                move.b  $C(a2),d0
                andi.w  #$F,d0
                add.w   d0,d0
                add.w   d0,d0
                lea     word_F41BE(pc),a0
                move.l  (a0,d0.w),d0
                btst    #3,$E(a2)
                bne.s   loc_F4144
                move.w  2(a1),d0
                addi.w  #$80,d0
                bra.s   loc_F4148
; ---------------------------------------------------------------------------

loc_F4144:                              ; CODE XREF: LoadSpriteTile+7A↑j
                sub.w   2(a1),d0

loc_F4148:                              ; CODE XREF: LoadSpriteTile+84↑j
                swap    d0
                btst    #4,$E(a2)
                bne.s   loc_F415C
                move.w  4(a1),d0
                addi.w  #$80,d0
                bra.s   loc_F4160
; ---------------------------------------------------------------------------

loc_F415C:                              ; CODE XREF: LoadSpriteTile+92↑j
                sub.w   4(a1),d0

loc_F4160:                              ; CODE XREF: LoadSpriteTile+9C↑j
                move.l  4(a2),d2
                asr.w   #4,d2
                add.w   d2,d0
                move.w  d0,$A(a2)
                swap    d0
                swap    d2
                asr.w   #4,d2
                add.w   d2,d0
                move.w  d0,$10(a2)
                bsr.w   sub_F407C
                move    #$2500,sr
                move.w  d1,d0

loc_F4182:                              ; CODE XREF: LoadSpriteTile+1E↑j
                movem.l (sp)+,d1-d2/a1-a2
                unlk    a6
                rts
; End of function LoadSpriteTile


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Sequencer_UpdateVDPSpriteData:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+146↑p
                                        ; Sequencer_UpdateSprites_12+E↑p ...

arg_2           =  $A

                link    a6,#0
                movem.l d1/a2,-(sp)
                lea     ($FFF2D2).l,a2
                move.w  arg_2(a6),d1
                move.w  d1,d0
                add.w   d0,d0
                adda.w  d0,a2
                lsl.w   #3,d0
                adda.w  d0,a2
                move    #$2700,sr
                bsr.w   Sequencer_ReplaceVDPSpriteInstancePtrAtIndex
                moveq   #0,d0
                move.l  d0,(a2)
                move    #$2500,sr
                movem.l (sp)+,d1/a2
                unlk    a6
                rts
; End of function Sequencer_UpdateVDPSpriteData

; ---------------------------------------------------------------------------
word_F41BE:     dc.w $78                ; DATA XREF: LoadSpriteTile+6C↑o
                                        ; LoadTile_RequestedFromMemoryQuestion+60↓o
                dc.l $780070, $780068, $780060, $780078, $700070, $700068
                dc.l $700060, $700078, $680070, $680068, $680060, $680078
                dc.l $600070, $600068, $600060
                dc.b 0, $60

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

LoadTile_RequestedFromMemoryQuestion:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+B2↑p
                                        ; Cutscene_RobotnikFallsIntoMountMobius+F6↑p ...

arg_2           =  $A
arg_4           =  $C
arg_A           =  $12
arg_E           =  $16
arg_12          =  $1A
arg_15          =  $1D

                link    a6,#0
                movem.l d1-d2/a1-a2,-(sp)
                move.w  arg_2(a6),d1
                move.w  d1,d0
                lea     ($FFF2D2).l,a2
                add.w   d0,d0
                adda.w  d0,a2
                lsl.w   #3,d0
                adda.w  d0,a2
                move    #$2700,sr
                move.l  arg_4(a6),d0
                beq.w   loc_F42AC
                cmp.l   (a2),d0
                bne.s   loc_F4230
                tst.b   arg_15(a6)
                beq.s   loc_F42AC

loc_F4230:                              ; CODE XREF: LoadTile_RequestedFromMemoryQuestion+2A↑j
                movea.l d0,a1
                move.l  d0,(a2)
                move.b  1(a1),$C(a2)
                move.w  6(a1),$E(a2)

loc_F4240:                              ; DATA XREF: Level_TriggerOSDMessage+DE↑o
                move.w  $1C(a6),d0
                andi.w  #$F8F8,d0
                eor.b   d0,$E(a2)
                clr.b   d0
                eor.w   d0,$E(a2)
                move.b  $C(a2),d0
                andi.w  #$F,d0
                add.w   d0,d0
                add.w   d0,d0
                lea     word_F41BE(pc),a0
                move.l  (a0,d0.w),d0
                btst    #3,$E(a2)
                bne.s   loc_F4278
                move.w  2(a1),d0
                addi.w  #$80,d0
                bra.s   loc_F427C
; ---------------------------------------------------------------------------

loc_F4278:                              ; CODE XREF: LoadTile_RequestedFromMemoryQuestion+6E↑j
                sub.w   2(a1),d0

loc_F427C:                              ; CODE XREF: LoadTile_RequestedFromMemoryQuestion+78↑j
                swap    d0
                btst    #4,$E(a2)
                bne.s   loc_F4290
                move.w  4(a1),d0
                addi.w  #$80,d0
                bra.s   loc_F4294
; ---------------------------------------------------------------------------

loc_F4290:                              ; CODE XREF: LoadTile_RequestedFromMemoryQuestion+86↑j
                sub.w   4(a1),d0

loc_F4294:                              ; CODE XREF: LoadTile_RequestedFromMemoryQuestion+90↑j
                move.l  4(a2),d2
                asr.w   #4,d2
                add.w   d2,d0
                move.w  d0,$A(a2)
                swap    d0
                swap    d2
                asr.w   #4,d2
                add.w   d2,d0
                move.w  d0,$10(a2)

loc_F42AC:                              ; CODE XREF: LoadTile_RequestedFromMemoryQuestion+24↑j
                                        ; LoadTile_RequestedFromMemoryQuestion+30↑j
                move.w  4(a2),d0
                andi.w  #$F,d0
                add.w   arg_A(a6),d0
                asr.w   #4,d0
                add.w   d0,$10(a2)
                move.w  6(a2),d0
                andi.w  #$F,d0
                add.w   arg_E(a6),d0
                asr.w   #4,d0
                add.w   d0,$A(a2)
                move.w  arg_A(a6),d0
                add.w   d0,4(a2)
                move.w  arg_E(a6),d0
                add.w   d0,6(a2)
                move.w  arg_12(a6),d0
                beq.s   loc_F42F2
                add.w   d0,8(a2)
                bsr.w   Sequencer_ReplaceVDPSpriteInstancePtrAtIndex
                bsr.w   sub_F407C

loc_F42F2:                              ; CODE XREF: LoadTile_RequestedFromMemoryQuestion+E6↑j
                move    #$2500,sr
                movem.l (sp)+,d1-d2/a1-a2
                unlk    a6
                rts
; End of function LoadTile_RequestedFromMemoryQuestion


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

sub_F42FE:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+140↓p
                                        ; sub_F5D02+28↓p

arg_0           =  8
arg_6           =  $E

                link    a6,#0
                movem.l d1/a2,-(sp)
                move.w  arg_6(a6),d1
                move.w  d1,d0
                lea     ($FFF2D2).l,a2
                add.w   d0,d0
                adda.w  d0,a2
                lsl.w   #3,d0
                adda.w  d0,a2
                movea.w (a2),a0
                move.b  $C(a2),d0
                andi.w  #$F,d0
                add.w   d0,d0
                move.w  word_F4350(pc,d0.w),d0
                movea.l arg_0(a6),a0
                move.w  d0,6(a0)
                move.w  4(a2),(a0)
                move.w  6(a2),2(a0)
                move.w  8(a2),4(a0)
                move.w  $E(a2),8(a0)
                movem.l (sp)+,d1/a2
                unlk    a6
                rts
; End of function sub_F42FE

; ---------------------------------------------------------------------------
word_F4350:     dc.w $808               ; DATA XREF: sub_F42FE+28↑r
                dc.b $10
                dc.b 8
                dc.l $18082008, $8101010, $18102010, $8181018, $18182018
                dc.l $8201020, $18202020

; =============== S U B R O U T I N E =======================================


VDP_UpdateUnknown_0x4F_tiles:                              ; CODE XREF: IRQ_VBlank+22570↓p
                lea     ($FFF2D2).l,a2
                lea     ($C00000).l,a0
                move.l  #$78000003,4(a0)
                move.w  #$4F,d0 ; 'O'

loc_F4388:                              ; CODE XREF: VDP_UpdateUnknown_0x4F_tiles+20↓j
                lea     $A(a2),a2
                move.l  (a2)+,(a0)
                move.l  (a2)+,(a0)
                dbf     d0,loc_F4388
                rts
; End of function VDP_UpdateUnknown_0x4F_tiles
