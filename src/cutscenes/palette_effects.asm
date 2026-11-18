; ---------------------------------------------------------------------------
; Cutscene palette effects (gradients, fades, the Mount Mobius ending palette)
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------



; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Sequencer_AnimatePaletteGradient_question:                              ; CODE XREF: IntroCutscene_SegaLogo+88↑p
                                        ; IntroCutscene_SegaLogo+A0↑p ...

var_64          = -$64
var_40          = -$40
var_20          = -$20
arg_0           =  8
arg_4           =  $C
arg_8           =  $10

                link    a6,#-$40
                movem.l d2-d6/a2-a5,-(sp)
                move.l  arg_0(a6),d3
                move.l  arg_8(a6),d4
                movea.l arg_4(a6),a5
                jsr     VBlankMutex_Lock
                pea     var_20(a6)
                pea     (off_10).w
                move.l  d3,d6
                lsl.l   #4,d6
                move.l  d6,-(sp)
                jsr     VDP_CRAMReadColours
                lea     $C(sp),sp
                moveq   #1,d2
                move.l  d3,d5
                lsl.l   #4,d5
                bra.w   loc_F333E
; ---------------------------------------------------------------------------

loc_F323C:                              ; CODE XREF: Sequencer_AnimatePaletteGradient_question+140↓j
                moveq   #0,d3
                lea     var_20(a6),a2
                lea     var_40(a6),a4
                movea.l a5,a3

loc_F3248:                              ; CODE XREF: Sequencer_AnimatePaletteGradient_question+11E↓j
                move.b  1(a3),d0
                andi.l  #$F,d0
                move.b  1(a2),d1
                andi.l  #$F,d1
                sub.l   d1,d0
                move.l  d2,d1
                jsr     Math_Multiply_u32
                move.l  d4,d1
                jsr     Math_Divide
                move.b  1(a2),d1
                andi.l  #$F,d1
                add.l   d1,d0
                andi.l  #$F,d0
                andi.b  #$F0,1(a4)
                or.b    d0,1(a4)
                moveq   #0,d0
                move.b  1(a3),d0
                lsr.l   #4,d0
                andi.l  #$F,d0
                moveq   #0,d1
                move.b  1(a2),d1
                lsr.l   #4,d1
                andi.l  #$F,d1
                sub.l   d1,d0
                move.l  d2,d1
                jsr     Math_Multiply_u32
                move.l  d4,d1
                jsr     Math_Divide
                moveq   #0,d1
                move.b  1(a2),d1
                lsr.l   #4,d1
                andi.l  #$F,d1
                add.l   d1,d0
                andi.l  #$F,d0
                lsl.l   #4,d0
                andi.b  #$F,1(a4)
                or.b    d0,1(a4)
                move.b  (a3),d0
                andi.l  #$F,d0
                move.b  (a2),d1
                andi.l  #$F,d1
                sub.l   d1,d0
                move.l  d2,d1
                jsr     Math_Multiply_u32
                move.l  d4,d1
                jsr     Math_Divide
                move.b  (a2),d1
                andi.l  #$F,d1
                add.l   d1,d0
                andi.l  #$F,d0
                andi.b  #$F0,(a4)
                or.b    d0,(a4)
                addq.l  #2,a3
                addq.l  #2,a4
                addq.l  #2,a2
                addq.l  #1,d3
                moveq   #$10,d0
                cmp.l   d3,d0
                bgt.w   loc_F3248
                jsr     VBlankMutex_Lock
                pea     var_40(a6)
                pea     (off_10).w
                move.l  d5,-(sp)
                jsr     VDP_CRAMWriteColours
                lea     $C(sp),sp
                addq.l  #1,d2

loc_F333E:                              ; CODE XREF: Sequencer_AnimatePaletteGradient_question+38↑j
                cmp.l   d4,d2
                blt.w   loc_F323C
                jsr     VBlankMutex_Lock
                move.l  a5,-(sp)
                pea     (off_10).w
                move.l  d6,-(sp)
                jsr     VDP_CRAMWriteColours
                movem.l var_64(a6),d2-d6/a2-a5
                unlk    a6
                rts
; End of function Sequencer_AnimatePaletteGradient_question


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Sequencer_FadeToBlack:                              ; CODE XREF: IntroCutscene_SegaLogo+D4↑p
                                        ; Cutscene_MountMobius:loc_F27BA↑p ...

var_11C         = -$11C
var_100         = -$100
var_80          = -$80
arg_0           =  8

                link    a6,#-$100
                movem.l d2-d4/a2-a5,-(sp)
                move.l  arg_0(a6),d4
                lea     var_100(a6),a4
                movea.l #VBlankMutex_Lock,a5
                jsr     (a5)
                pea     var_80(a6)
                pea     (off_40).w
                clr.l   -(sp)
                jsr     VDP_CRAMReadColours
                lea     $C(sp),sp
                moveq   #1,d2
                bra.w   loc_F3480
; ---------------------------------------------------------------------------

loc_F3394:                              ; CODE XREF: Sequencer_FadeToBlack+120↓j
                clr.w   d3
                move.w  d3,d0
                add.w   d0,d0
                lea     var_80(a6,d0.w),a0
                movea.l a0,a2
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a3

loc_F33AC:                              ; CODE XREF: Sequencer_FadeToBlack+104↓j
                move.w  d2,d0
                ext.l   d0
                move.b  1(a2),d1
                andi.l  #$F,d1
                jsr     Math_Multiply_u32
                move.w  d4,d1
                ext.l   d1
                jsr     Math_Divide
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
                move.w  d2,d1
                ext.l   d1
                jsr     Math_Multiply_u32
                move.w  d4,d1
                ext.l   d1
                jsr     Math_Divide
                moveq   #0,d1
                move.b  1(a2),d1
                lsr.l   #4,d1
                andi.l  #$F,d1
                sub.l   d0,d1
                andi.l  #$F,d1
                lsl.l   #4,d1
                andi.b  #$F,1(a3)
                or.b    d1,1(a3)
                move.w  d2,d0
                ext.l   d0
                move.b  (a2),d1
                andi.l  #$F,d1
                jsr     Math_Multiply_u32
                move.w  d4,d1
                ext.l   d1
                jsr     Math_Divide
                move.b  (a2),d1
                andi.l  #$F,d1
                sub.l   d0,d1
                andi.l  #$F,d1
                andi.b  #$F0,(a3)
                or.b    d1,(a3)
                addq.l  #2,a3
                addq.l  #2,a2
                addq.w  #1,d3
                cmpi.w  #$40,d3 ; '@'
                blt.w   loc_F33AC
                jsr     (a5)
                move.l  a4,-(sp)
                pea     (off_40).w
                clr.l   -(sp)
                jsr     VDP_CRAMWriteColours
                lea     $C(sp),sp
                addq.w  #1,d2

loc_F3480:                              ; CODE XREF: Sequencer_FadeToBlack+2E↑j
                cmp.w   d4,d2
                blt.w   loc_F3394
                pea     (off_80).w
                clr.l   -(sp)
                move.l  a4,-(sp)
                jsr     sub_FFA4A
                jsr     (a5)
                move.l  a4,-(sp)
                pea     (off_40).w
                clr.l   -(sp)
                jsr     VDP_CRAMWriteColours
                movem.l var_11C(a6),d2-d4/a2-a5
                unlk    a6
                rts
; End of function Sequencer_FadeToBlack


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Cutscene_EndingSequence_MountMobus_PaletteAnimation:                              ; CODE XREF: Cutscene_RobotnikFallsIntoMountMobius+24E↑p

var_11C         = -$11C
var_100         = -$100
var_80          = -$80
arg_0           =  8

                link    a6,#-$100
                movem.l d2-d4/a2-a5,-(sp)
                move.l  arg_0(a6),d4
                lea     var_100(a6),a4
                movea.l #VBlankMutex_Lock,a5
                jsr     (a5)
                pea     var_80(a6)
                pea     (off_40).w
                clr.l   -(sp)
                jsr     VDP_CRAMReadColours
                lea     $C(sp),sp
                moveq   #1,d2
                bra.w   loc_F35DE
; ---------------------------------------------------------------------------

loc_F34E0:                              ; CODE XREF: Cutscene_EndingSequence_MountMobus_PaletteAnimation+132↓j
                clr.w   d3
                move.w  d3,d0
                add.w   d0,d0
                lea     var_80(a6,d0.w),a0
                movea.l a0,a2
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a3

loc_F34F8:                              ; CODE XREF: Cutscene_EndingSequence_MountMobus_PaletteAnimation+116↓j
                move.b  1(a2),d0
                andi.l  #$F,d0
                moveq   #7,d1
                sub.l   d0,d1
                move.l  d1,d0
                move.w  d2,d1
                ext.l   d1
                jsr     Math_Multiply_u32
                move.w  d4,d1
                ext.l   d1
                jsr     Math_Divide
                move.b  1(a2),d1
                andi.l  #$F,d1
                add.l   d1,d0
                andi.l  #$F,d0
                andi.b  #$F0,1(a3)
                or.b    d0,1(a3)
                moveq   #0,d0
                move.b  1(a2),d0
                lsr.l   #4,d0
                andi.l  #$F,d0
                moveq   #7,d1
                sub.l   d0,d1
                move.l  d1,d0
                move.w  d2,d1
                ext.l   d1
                jsr     Math_Multiply_u32
                move.w  d4,d1
                ext.l   d1
                jsr     Math_Divide
                moveq   #0,d1
                move.b  1(a2),d1
                lsr.l   #4,d1
                andi.l  #$F,d1
                add.l   d1,d0
                andi.l  #$F,d0
                lsl.l   #4,d0
                andi.b  #$F,1(a3)
                or.b    d0,1(a3)
                move.b  (a2),d0
                andi.l  #$F,d0
                moveq   #7,d1
                sub.l   d0,d1
                move.l  d1,d0
                move.w  d2,d1
                ext.l   d1
                jsr     Math_Multiply_u32
                move.w  d4,d1
                ext.l   d1
                jsr     Math_Divide
                move.b  (a2),d1
                andi.l  #$F,d1
                add.l   d1,d0
                andi.l  #$F,d0
                andi.b  #$F0,(a3)
                or.b    d0,(a3)
                addq.l  #2,a3
                addq.l  #2,a2
                addq.w  #1,d3
                cmpi.w  #$40,d3 ; '@'
                blt.w   loc_F34F8
                jsr     (a5)
                move.l  a4,-(sp)
                pea     (off_40).w
                clr.l   -(sp)
                jsr     VDP_CRAMWriteColours
                lea     $C(sp),sp
                addq.w  #1,d2

loc_F35DE:                              ; CODE XREF: Cutscene_EndingSequence_MountMobus_PaletteAnimation+2E↑j
                cmp.w   d4,d2
                blt.w   loc_F34E0
                pea     (off_80).w
                pea     ($FF).w
                move.l  a4,-(sp)
                jsr     sub_FFA4A
                jsr     (a5)
                move.l  a4,-(sp)
                pea     (off_40).w
                clr.l   -(sp)
                jsr     VDP_CRAMWriteColours
                movem.l var_11C(a6),d2-d4/a2-a5
                unlk    a6
                rts
; End of function Cutscene_EndingSequence_MountMobus_PaletteAnimation
