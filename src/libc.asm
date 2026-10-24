; C runtime library: 32-bit multiply, divide and modulo helpers, integer-to-ASCII conversion, memset

; ---------------------------------------------------------------------------
                move.l  (a0),d1

; =============== S U B R O U T I N E =======================================


Math_Multiply_u32:                              ; CODE XREF: AwardScore+62↑p
                                        ; ResolveCollisionWithLineSegment+72↑p ...
                movem.l d0/d2,-(sp)
                move.l  d0,d2
                mulu.w  d1,d0
                clr.w   d2
                swap    d2
                beq.s   loc_FF8CE
                mulu.w  d1,d2
                swap    d2
                clr.w   d2
                add.l   d2,d0

loc_FF8CE:                              ; CODE XREF: Math_Multiply_u32+C↑j
                move.l  (sp)+,d2
                clr.w   d1
                swap    d1
                beq.s   loc_FF8DE
                mulu.w  d1,d2
                swap    d2
                clr.w   d2
                add.l   d2,d0

loc_FF8DE:                              ; CODE XREF: Math_Multiply_u32+1C↑j
                move.l  (sp)+,d2
                rts
; End of function Math_Multiply_u32

; ---------------------------------------------------------------------------
                move.l  (a0),d1
                exg     d0,d1

; =============== S U B R O U T I N E =======================================


Math_Divide:                              ; CODE XREF: AwardScore+82↑p
                                        ; AwardScore+94↑p ...
                cmpi.l  #$7FFF,d1
                bgt.s   loc_FF8FE
                cmpi.l  #$FFFF8000,d1
                blt.s   loc_FF8FE
                divs.w  d1,d0
                bvs.s   loc_FF8FE
                ext.l   d0
                rts
; ---------------------------------------------------------------------------

loc_FF8FE:                              ; CODE XREF: Math_Divide+6↑j
                                        ; Math_Divide+E↑j ...
                move.l  d2,-(sp)
                clr.b   d2
                tst.l   d0
                bge.s   loc_FF90A
                neg.l   d0
                not.b   d2

loc_FF90A:                              ; CODE XREF: Math_Divide+1E↑j
                tst.l   d1
                bge.s   loc_FF912
                neg.l   d1
                not.b   d2

loc_FF912:                              ; CODE XREF: Math_Divide+26↑j
                bsr.s   Math_Divide_Unsigned
                tst.b   d2
                beq.s   loc_FF91A
                neg.l   d0

loc_FF91A:                              ; CODE XREF: Math_Divide+30↑j
                move.l  (sp)+,d2
                rts
; End of function Math_Divide

; ---------------------------------------------------------------------------
                move.l  (a0),d1
                exg     d0,d1

; =============== S U B R O U T I N E =======================================


Math_Divide_Unsigned:                              ; CODE XREF: Math_Divide:loc_FF912↑p
                                        ; sub_FF982:loc_FF998↓p ...
                cmpi.l  #off_10000,d1
                bcc.s   loc_FF95A
                divu.w  d1,d0
                bvs.s   loc_FF93A
                moveq   #0,d1
                move.w  d0,d1
                clr.w   d0
                swap    d0
                exg     d0,d1
                rts
; ---------------------------------------------------------------------------

loc_FF93A:                              ; CODE XREF: Math_Divide_Unsigned+A↑j
                move.l  d2,-(sp)
                move.l  d1,d2
                move.l  d0,d1
                clr.w   d0
                swap    d0
                divu.w  d2,d0
                swap    d0
                swap    d1
                move.w  d0,d1
                swap    d1
                divu.w  d2,d1
                move.w  d1,d0
                clr.w   d1
                swap    d1
                move.l  (sp)+,d2
                rts
; ---------------------------------------------------------------------------

loc_FF95A:                              ; CODE XREF: Math_Divide_Unsigned+6↑j
                movem.l d2-d3,-(sp)
                move.l  d1,d3
                move.l  d0,d1
                swap    d0
                clr.w   d0
                clr.w   d1
                swap    d1
                moveq   #$F,d2

loc_FF96C:                              ; CODE XREF: Math_Divide_Unsigned:loc_FF978↓j
                add.l   d0,d0
                addx.l  d1,d1
                cmp.l   d3,d1
                bcs.s   loc_FF978
                sub.l   d3,d1
                addq.b  #1,d0

loc_FF978:                              ; CODE XREF: Math_Divide_Unsigned+50↑j
                dbf     d2,loc_FF96C
                movem.l (sp)+,d2-d3
                rts
; End of function Math_Divide_Unsigned


; =============== S U B R O U T I N E =======================================


sub_FF982:
                move.l  (a0),d1
                exg     d0,d1
                cmpi.l  #off_10000,d1
                bcc.s   loc_FF998
                divu.w  d1,d0
                bvs.s   loc_FF998
                clr.w   d0
                swap    d0
                rts
; ---------------------------------------------------------------------------

loc_FF998:                              ; CODE XREF: sub_FF982+A↑j
                                        ; sub_FF982+E↑j
                bsr.s   Math_Divide_Unsigned
                move.l  d1,d0
                rts
; End of function sub_FF982

; ---------------------------------------------------------------------------

loc_FF99E:                              ; DATA XREF: ROM:000289E8↑o
                move.l  (a0),d1
                exg     d0,d1

; =============== S U B R O U T I N E =======================================


sub_FF9A2:                              ; CODE XREF: Util_itoa+48↑p
                                        ; MainMenu_PaletteCyclingRoutine+146↑p ...
                cmpi.l  #$7FFF,d1
                bgt.s   loc_FF9BC
                cmpi.l  #$FFFF8000,d1
                blt.s   loc_FF9BC
                divs.w  d1,d0
                bvs.s   loc_FF9BC
                swap    d0
                ext.l   d0
                rts
; ---------------------------------------------------------------------------

loc_FF9BC:                              ; CODE XREF: sub_FF9A2+6↑j
                                        ; sub_FF9A2+E↑j ...
                move.l  d2,-(sp)
                clr.l   d2
                tst.l   d1
                bge.s   loc_FF9C6
                neg.l   d1

loc_FF9C6:                              ; CODE XREF: sub_FF9A2+20↑j
                tst.l   d0
                bge.s   loc_FF9CE
                neg.l   d0
                addq.b  #1,d2

loc_FF9CE:                              ; CODE XREF: sub_FF9A2+26↑j
                bsr.w   Math_Divide_Unsigned
                move.l  d1,d0
                tst.b   d2
                beq.s   loc_FF9DA
                neg.l   d0

loc_FF9DA:                              ; CODE XREF: sub_FF9A2+34↑j
                move.l  (sp)+,d2
                rts
; End of function sub_FF9A2


; =============== S U B R O U T I N E =======================================


Util_NumberToAsciiString:                      ; CODE XREF: Util_NumberToAsciiString_2↓j

sp_intValue     =  4
sp_intDestination=  8

                move.l  d2,-(sp)
                movea.l 4+sp_intDestination(sp),a0
                move.l  4+sp_intValue(sp),d0
                bpl.s   sp_intIsPositive
                neg.l   d0
                move.b  #$2D,(a0)+ ; '-'

sp_intIsPositive:                       ; CODE XREF: Util_NumberToAsciiString+A↑j
                move.b  #0,-(sp)

sp_testLong:                            ; CODE XREF: Util_NumberToAsciiString+54↓j
                cmpi.l  #$FFFF,d0
                bhi.s   sp_doLong
                moveq   #$A,d1

sp_wordByteLoop:                        ; CODE XREF: Util_NumberToAsciiString+34↓j
                cmp.l   d1,d0
                bcs.s   sp_prepareWrite
                divu.w  d1,d0
                swap    d0
                addi.b  #$30,d0 ; '0'
                move.b  d0,-(sp)
                andi.b  #0,d0
                swap    d0
                bra.s   sp_wordByteLoop
; ---------------------------------------------------------------------------

sp_doLong:                              ; CODE XREF: Util_NumberToAsciiString+1C↑j
                moveq   #0,d1
                moveq   #$1F,d2

sp_doLongLoop:                          ; CODE XREF: Util_NumberToAsciiString:loc_FFA28↓j
                lsl.l   #1,d0
                roxl.l  #1,d1
                cmpi.b  #$A,d1
                bcs.s   loc_FFA28
                subi.b  #$A,d1
                addq.b  #1,d0

loc_FFA28:                              ; CODE XREF: Util_NumberToAsciiString+42↑j
                dbf     d2,sp_doLongLoop
                addi.b  #$30,d1 ; '0'
                move.b  d1,-(sp)
                bra.s   sp_testLong
; ---------------------------------------------------------------------------

sp_prepareWrite:                        ; CODE XREF: Util_NumberToAsciiString+22↑j
                addi.b  #$30,d0 ; '0'
                move.b  d0,(a0)+

sp_writeInteger:                        ; CODE XREF: Util_NumberToAsciiString+5E↓j
                move.b  (sp)+,(a0)+
                bne.s   sp_writeInteger
                move.l  a0,d0
                subq.l  #1,d0
                sub.l   4+sp_intDestination(sp),d0
                move.l  (sp)+,d2
                rts
; End of function Util_NumberToAsciiString


; =============== S U B R O U T I N E =======================================


sub_FFA4A:                              ; CODE XREF: Sequencer_FadeToBlack+12C↑p
                                        ; Cutscene_EndingSequence_MountMobus_PaletteAnimation+140↑p ...

arg_0           =  4
arg_7           =  $B
arg_8           =  $C

                move.l  d2,-(sp)
                movea.l 4+arg_0(sp),a0
                move.b  4+arg_7(sp),d0
                move.l  4+arg_8(sp),d1
                movea.l a0,a1
                move.w  d1,d2
                cmpi.l  #7,d1
                bls.s   loc_FFAA4
                move.b  d0,d2
                lsl.l   #8,d2
                move.b  d0,d2
                move.w  d2,d0
                swap    d0
                move.w  d2,d0
                move.w  a0,d2
                andi.w  #3,d2
                beq.s   loc_FFA82
                bra.s   loc_FFA7E
; ---------------------------------------------------------------------------

loc_FFA7A:                              ; CODE XREF: sub_FFA4A:loc_FFA7E↓j
                move.b  d0,(a0)+
                subq.l  #1,d1

loc_FFA7E:                              ; CODE XREF: sub_FFA4A+2E↑j
                dbf     d2,loc_FFA7A

loc_FFA82:                              ; CODE XREF: sub_FFA4A+2C↑j
                move.w  d1,d2
                andi.w  #3,d2
                lsr.l   #2,d1
                bra.s   loc_FFA8E
; ---------------------------------------------------------------------------

loc_FFA8C:                              ; CODE XREF: sub_FFA4A:loc_FFA8E↓j
                                        ; sub_FFA4A+54↓j
                move.l  d0,(a0)+

loc_FFA8E:                              ; CODE XREF: sub_FFA4A+40↑j
                dbf     d1,loc_FFA8C
                subi.l  #off_10000,d1
                cmpi.l  #$FFFFFFFF,d1
                bne.s   loc_FFA8C
                bra.s   loc_FFAA4
; ---------------------------------------------------------------------------

loc_FFAA2:                              ; CODE XREF: sub_FFA4A:loc_FFAA4↓j
                move.b  d0,(a0)+

loc_FFAA4:                              ; CODE XREF: sub_FFA4A+18↑j
                                        ; sub_FFA4A+56↑j
                dbf     d2,loc_FFAA2
                move.l  (sp)+,d2
                move.l  a1,d0
                rts
; End of function sub_FFA4A


; =============== S U B R O U T I N E =======================================

; why does this subroutine have to jump over that block
; Attributes: thunk

Util_NumberToAsciiString_2:                           ; CODE XREF: Util_sprintf+3A↑p
                                        ; Util_itoa+26↑p
                jmp     Util_NumberToAsciiString
; End of function Util_NumberToAsciiString_2
