; ---------------------------------------------------------------------------
; Mount Mobius cutscene effects
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Cutscene_MountMobius_Sub_Unknown:                              ; CODE XREF: Cutscene_RobotnikEscape+6E↑p
                                        ; Cutscene_RobotnikEscape+98↑p
                                        ; DATA XREF: ...

var_28          = -$28
var_A           = -$A
var_8           = -8
arg_2           =  $A
arg_6           =  $E

                link    a6,#-$C
                movem.l d2-d4/a2-a5,-(sp)
                movea.l #$FF0358,a5
                movea.l #$FF5CD4,a4
                movea.l #$FF60D4,a3
                move.w  arg_2(a6),d0
                add.w   d0,($FF0328).l
                move.w  arg_6(a6),d0
                add.w   d0,($FF032A).l
                move.w  ($FF0356).l,d0
                subq.w  #1,($FF0356).l
                tst.w   d0
                bge.s   loc_F5722
                move.l  a4,-(sp)
                pea     (off_10).w
                pea     (off_10).w
                jsr     VDP_CRAMWriteColours
                lea     $C(sp),sp

loc_F5722:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+3C↑j
                moveq   #0,d2
                movea.l #$FF02C8,a2
                move.w  var_8(a6),d4

loc_F572E:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+1D8↓j
                cmpi.w  #5,2(a2)
                ble.w   loc_F57C4
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                clr.w   2(a2)
                move.w  #6,4(a2)
                move.w  #$C000,6(a2)
                pea     (5).w
                pea     ($FFFFFFFB).w
                jsr     Util_RandomInRange
                ext.l   d0
                move.l  d0,d3
                tst.l   d3
                bge.s   loc_F576E
                subq.l  #2,d3
                bra.s   loc_F5770
; ---------------------------------------------------------------------------

loc_F576E:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+98↑j
                addq.l  #2,d3

loc_F5770:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+9C↑j
                move.w  d3,d0
                lsl.w   #4,d0
                andi.w  #$FF,d0
                or.w    d0,6(a2)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.w  ($FF032C).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF032A).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF0328).l,d0
                ext.l   d0
                move.b  7(a2),d1
                ext.w   d1
                ext.l   d1
                lsl.l   #2,d1
                add.l   d1,d0
                move.l  d0,-(sp)
                move.l  (off_9BCAE).l,-(sp)
                jsr     LoadSpriteTile
                lea     $20(sp),sp
                move.w  d0,(a2)
                bra.w   loc_F58A0
; ---------------------------------------------------------------------------

loc_F57C4:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+64↑j
                cmpi.w  #2,2(a2)
                ble.s   loc_F5806
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                clr.l   -(sp)
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  2(a2),d0
                lsl.w   #2,d0
                movea.l #off_9BCAE,a0
                move.l  (a0,d0.w),-(sp)
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                lea     $18(sp),sp
                subq.w  #1,4(a2)
                bpl.w   loc_F58A0
                bra.w   loc_F5896
; ---------------------------------------------------------------------------

loc_F5806:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+FA↑j
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     var_A(a6)
                jsr     sub_F42FE
                addq.l  #8,sp
                cmpi.w  #$C80,d4
                ble.s   loc_F5838
                move.w  #3,2(a2)
                move.w  #6,4(a2)
                pea     ($66).w ; Steam launchers
                jsr     GEMS_StartSong
                addq.l  #4,sp
                bra.s   loc_F58A0
; ---------------------------------------------------------------------------

loc_F5838:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+14C↑j
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                clr.l   -(sp)
                move.w  6(a2),d0
                ext.l   d0
                asr.l   #8,d0
                move.l  d0,-(sp)
                move.b  7(a2),d0
                ext.w   d0
                ext.l   d0
                bge.s   loc_F5858
                addq.l  #7,d0

loc_F5858:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+184↑j
                asr.l   #3,d0
                move.l  d0,-(sp)
                move.w  2(a2),d0
                lsl.w   #2,d0
                movea.l #off_9BCAE,a0
                move.l  (a0,d0.w),-(sp)
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                lea     $18(sp),sp
                addi.w  #$200,6(a2)
                subq.w  #1,4(a2)
                bpl.s   loc_F58A0
                cmpi.w  #2,2(a2)
                bne.s   loc_F5896
                clr.w   2(a2)
                bra.s   loc_F589A
; ---------------------------------------------------------------------------

loc_F5896:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+132↑j
                                        ; Cutscene_MountMobius_Sub_Unknown+1BE↑j
                addq.w  #1,2(a2)

loc_F589A:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+1C4↑j
                move.w  #6,4(a2)

loc_F58A0:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+F0↑j
                                        ; Cutscene_MountMobius_Sub_Unknown+12E↑j ...
                addq.l  #8,a2
                addq.l  #1,d2
                moveq   #$C,d0
                cmp.l   d2,d0
                bgt.w   loc_F572E
                moveq   #0,d2
                movea.l a3,a2

loc_F58B0:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+294↓j
                cmpi.w  #2,2(a2)
                ble.s   loc_F591E
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                clr.w   2(a2)
                move.w  #6,4(a2)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.w  ($FF032C).l,d0
                ext.l   d0
                addi.l  #$20,d0 ; ' '
                move.l  d0,-(sp)
                pea     (dword_AA0).w
                pea     (off_64).w
                pea     ($FFFFFF9C).w
                jsr     Util_RandomInRange
                addq.l  #8,sp
                ext.l   d0
                lsl.l   #4,d0
                move.w  ($FF0328).l,d1
                ext.l   d1
                add.l   d1,d0
                move.l  d0,-(sp)
                move.l  (off_9BCC6).l,-(sp)
                jsr     LoadSpriteTile
                lea     $18(sp),sp
                move.w  d0,(a2)
                bra.s   loc_F595C
; ---------------------------------------------------------------------------

loc_F591E:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+1E6↑j
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                clr.l   -(sp)
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  2(a2),d0
                lsl.w   #2,d0
                movea.l #off_9BCC6,a0
                move.l  (a0,d0.w),-(sp)
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                lea     $18(sp),sp
                subq.w  #1,4(a2)
                bpl.s   loc_F595C
                addq.w  #1,2(a2)
                move.w  #6,4(a2)

loc_F595C:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+24C↑j
                                        ; Cutscene_MountMobius_Sub_Unknown+280↑j
                addq.l  #8,a2
                addq.l  #1,d2
                moveq   #$A,d0
                cmp.l   d2,d0
                bgt.w   loc_F58B0
                tst.w   ($FF0356).l
                bge.w   loc_F5A54
                tst.w   (a5)
                ble.w   loc_F59F6
                moveq   #0,d2
                movea.l #dword_A13A8,a2
                movea.l a4,a3

loc_F5982:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+2FE↓j
                move.w  (a2),(a3)
                move.b  1(a2),d0
                andi.l  #$F,d0
                moveq   #$F,d1
                sub.l   d0,d1
                move.l  d1,d0
                move.w  (a5),d1
                ext.l   d1
                jsr     Math_Multiply_u32
                tst.l   d0
                bge.s   loc_F59A6
                moveq   #$1F,d1
                add.l   d1,d0

loc_F59A6:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+2D0↑j
                asr.l   #5,d0
                move.b  1(a2),d1
                andi.l  #$F,d1
                add.l   d1,d0
                andi.l  #$F,d0
                andi.b  #$F0,1(a3)
                or.b    d0,1(a3)
                addq.l  #2,a3
                addq.l  #2,a2
                addq.l  #1,d2
                moveq   #$10,d0
                cmp.l   d2,d0
                bgt.s   loc_F5982
                subq.w  #1,(a5)
                bne.w   loc_F5A54
                move.w  #$FFE0,(a5)
                move.w  ($FF032A).l,d0
                ext.l   d0
                bge.s   loc_F59E8
                moveq   #$F,d1
                add.l   d1,d0

loc_F59E8:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+312↑j
                asr.l   #4,d0
                moveq   #$78,d1 ; 'x'
                sub.w   d0,d1
                move.w  d1,($FF0356).l
                bra.s   loc_F5A54
; ---------------------------------------------------------------------------

loc_F59F6:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+2A4↑j
                tst.w   (a5)
                bge.s   loc_F5A54
                moveq   #0,d2
                movea.l #dword_A13A8,a2
                movea.l a4,a3

loc_F5A04:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+37A↓j
                move.w  (a2),(a3)
                move.b  1(a2),d0
                andi.l  #$F,d0
                moveq   #$F,d1
                sub.l   d0,d1
                move.l  d1,d0
                move.w  (a5),d1
                ext.l   d1
                jsr     Math_Multiply_u32
                tst.l   d0
                bge.s   loc_F5A28
                moveq   #$1F,d1
                add.l   d1,d0

loc_F5A28:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+352↑j
                asr.l   #5,d0
                addi.l  #$F,d0
                andi.l  #$F,d0
                andi.b  #$F0,1(a3)
                or.b    d0,1(a3)
                addq.l  #2,a3
                addq.l  #2,a2
                addq.l  #1,d2
                moveq   #$10,d0
                cmp.l   d2,d0
                bgt.s   loc_F5A04
                addq.w  #1,(a5)
                bne.s   loc_F5A54
                move.w  #$20,(a5) ; ' '

loc_F5A54:                              ; CODE XREF: Cutscene_MountMobius_Sub_Unknown+29E↑j
                                        ; Cutscene_MountMobius_Sub_Unknown+302↑j ...
                movem.l var_28(a6),d2-d4/a2-a5
                unlk    a6
                rts
; End of function Cutscene_MountMobius_Sub_Unknown
