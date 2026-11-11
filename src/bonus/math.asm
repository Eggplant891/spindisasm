; ---------------------------------------------------------------------------
; bsearchtan and atan2 (MATH.C in the Segapede source)
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


bsearchtan:                              ; DATA XREF: atan2+C↓o

arg_0           =  4

                movem.l d2-d5,-(sp)
                move.l  $10+arg_0(sp),d5
                moveq   #$5A,d4 ; 'Z'
                clr.w   d3
                bra.s   loc_F7D9E
; ---------------------------------------------------------------------------

loc_F7D9C:                              ; CODE XREF: bsearchtan+40↓j
                move.w  d2,d3

loc_F7D9E:                              ; CODE XREF: bsearchtan+C↑j
                                        ; bsearchtan+44↓j
                move.w  d4,d0
                ext.l   d0
                move.w  d3,d1
                ext.l   d1
                add.l   d1,d0
                bge.s   loc_F7DAC
                addq.l  #1,d0

loc_F7DAC:                              ; CODE XREF: bsearchtan+1A↑j
                asr.l   #1,d0
                move.w  d0,d2
                move.w  d4,d0
                ext.l   d0
                move.w  d3,d1
                ext.l   d1
                addq.l  #1,d1
                cmp.l   d1,d0
                ble.s   loc_F7DD4
                move.w  d2,d0
                lsl.w   #2,d0
                movea.l #tanTable,a0
                move.l  (a0,d0.w),d0
                cmp.l   d5,d0
                blt.s   loc_F7D9C
                move.w  d2,d4
                bra.s   loc_F7D9E
; ---------------------------------------------------------------------------

loc_F7DD4:                              ; CODE XREF: bsearchtan+2E↑j
                move.w  d2,d0
                movem.l (sp)+,d2-d5
                rts
; End of function bsearchtan


; =============== S U B R O U T I N E =======================================


atan2:                              ; CODE XREF: CheckRobotnikCollision+138↓p
                                        ; CheckEggCollision+11E↓p ...

arg_0           =  4
arg_4           =  8

                movem.l d2-d3/a2,-(sp)
                move.l  $C+arg_0(sp),d2
                move.l  $C+arg_4(sp),d3
                movea.l #bsearchtan,a2
                tst.l   d2
                bge.s   loc_F7DF8
                addi.l  #$FF,d2

loc_F7DF8:                              ; CODE XREF: atan2+14↑j
                asr.l   #8,d2
                tst.l   d2
                bge.s   loc_F7E3E
                tst.l   d3
                bge.s   loc_F7E18
                move.l  d3,d0
                move.l  d2,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     (a2)
                addq.l  #4,sp
                addi.w  #$B4,d0
                bra.s   loc_F7E84
; ---------------------------------------------------------------------------

loc_F7E18:                              ; CODE XREF: atan2+24↑j
                tst.l   d3
                bne.s   loc_F7E22
                move.w  #$B4,d0
                bra.s   loc_F7E88
; ---------------------------------------------------------------------------

loc_F7E22:                              ; CODE XREF: atan2+3E↑j
                move.l  d3,d0
                neg.l   d0
                move.l  d2,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     (a2)
                addq.l  #4,sp
                move.w  #$B4,d1

loc_F7E38:                              ; CODE XREF: atan2+86↓j
                sub.w   d0,d1
                move.w  d1,d2
                bra.s   loc_F7E86
; ---------------------------------------------------------------------------

loc_F7E3E:                              ; CODE XREF: atan2+20↑j
                tst.l   d3
                bge.s   loc_F7E64
                tst.l   d2
                bne.s   loc_F7E4C
                move.w  #$10E,d0
                bra.s   loc_F7E88
; ---------------------------------------------------------------------------

loc_F7E4C:                              ; CODE XREF: atan2+68↑j
                move.l  d3,d0
                neg.l   d0
                move.l  d2,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     (a2)
                addq.l  #4,sp
                move.w  #$168,d1
                bra.s   loc_F7E38
; ---------------------------------------------------------------------------

loc_F7E64:                              ; CODE XREF: atan2+64↑j
                tst.l   d3
                bne.s   loc_F7E6C
                moveq   #0,d0
                bra.s   loc_F7E88
; ---------------------------------------------------------------------------

loc_F7E6C:                              ; CODE XREF: atan2+8A↑j
                tst.l   d2
                bne.s   loc_F7E74
                moveq   #$5A,d0 ; 'Z'
                bra.s   loc_F7E88
; ---------------------------------------------------------------------------

loc_F7E74:                              ; CODE XREF: atan2+92↑j
                move.l  d3,d0
                move.l  d2,d1
                jsr     Math_Divide
                move.l  d0,-(sp)
                jsr     (a2)
                addq.l  #4,sp

loc_F7E84:                              ; CODE XREF: atan2+3A↑j
                move.w  d0,d2

loc_F7E86:                              ; CODE XREF: atan2+60↑j
                move.w  d2,d0

loc_F7E88:                              ; CODE XREF: atan2+44↑j
                                        ; atan2+6E↑j ...
                movem.l (sp)+,d2-d3/a2
                rts
; End of function atan2


