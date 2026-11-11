; ---------------------------------------------------------------------------
; Showdown: RunUpdate_Showdown, Level_InitialisePersistentVars_Showdown, Showdown_OnEventTrigger, sub_ED1B6 ...
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


RunUpdate_Showdown:                              ; CODE XREF: RunCurrentLevelUpdate:loc_D44A6↑p
                movem.l d2-d5/a2-a5,-(sp)
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                cmpi.l  #$3C0000,$16(a3)
                bge.s   loc_EB7B2
                tst.l   $1E(a3)
                bge.s   loc_EB7B2
                move.l  $1E(a3),d0
                asr.l   #3,d0
                sub.l   d0,$1E(a3)
                cmpi.l  #$120000,$16(a3)
                bge.s   loc_EB7B2
                tst.l   $1E(a3)
                bge.s   loc_EB7B2
                clr.l   $1E(a3)

loc_EB7B2:                              ; CODE XREF: RunUpdate_Showdown+28↑j
                                        ; RunUpdate_Showdown+2E↑j ...
                cmpi.l  #$6C80000,$16(a3)
                ble.s   loc_EB7E0
                tst.l   $1E(a3)
                ble.s   loc_EB7E0
                move.l  $1E(a3),d0
                asr.l   #3,d0
                sub.l   d0,$1E(a3)
                cmpi.l  #$6F20000,$16(a3)
                ble.s   loc_EB7E0
                tst.l   $1E(a3)
                ble.s   loc_EB7E0
                clr.l   $1E(a3)

loc_EB7E0:                              ; CODE XREF: RunUpdate_Showdown+56↑j
                                        ; RunUpdate_Showdown+5C↑j ...
                cmpi.l  #$140000,$1A(a3)
                bge.s   loc_EB80E
                tst.l   $22(a3)
                bge.s   loc_EB80E
                move.l  $22(a3),d0
                asr.l   #5,d0
                sub.l   d0,$22(a3)
                cmpi.l  #byte_C0000,$1A(a3)
                bge.s   loc_EB80E
                tst.l   $22(a3)
                bge.s   loc_EB80E
                clr.l   $22(a3)

loc_EB80E:                              ; CODE XREF: RunUpdate_Showdown+84↑j
                                        ; RunUpdate_Showdown+8A↑j ...
                cmpi.l  #$4000,$22(a3)
                ble.s   loc_EB85A
                cmpi.w  #$4B0,$12(a3)
                bge.s   loc_EB85A
                addq.w  #1,($FFABC2).l
                cmpi.w  #$37,($FFABC2).l ; '7'
                bls.s   loc_EB860
                pea     (3).w
                pea     ($39).w
                jsr     SetPlayerAnimation
                move.w  #$100B,$C(a3)
                move.w  #$1E,(s_global_timer_countdown).l
                pea     ($56).w
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp

loc_EB85A:                              ; CODE XREF: RunUpdate_Showdown+B2↑j
                                        ; RunUpdate_Showdown+BA↑j
                clr.w   ($FFABC2).l

loc_EB860:                              ; CODE XREF: RunUpdate_Showdown+CA↑j
                move.b  ($FF7844).l,d0
                ext.w   d0
                ext.l   d0
                moveq   #6,d1
                cmp.l   d1,d0
                bhi.w   loc_EB9A0
                add.l   d0,d0
                move.w  off_EB87C(pc,d0.l),d0
                jmp     off_EB87C(pc,d0.w)
; ---------------------------------------------------------------------------
off_EB87C:      dc.w loc_EB88A-*        ; DATA XREF: RunUpdate_Showdown+110↑r
                                        ; RunUpdate_Showdown:off_EB87C↓o ...
                dc.w loc_EB896-off_EB87C
                dc.w loc_EB8D4-off_EB87C
                dc.w loc_EB90A-off_EB87C
                dc.w loc_EB938-off_EB87C
                dc.w loc_EB962-off_EB87C
                dc.w loc_EB990-off_EB87C
; ---------------------------------------------------------------------------

loc_EB88A:                              ; DATA XREF: RunUpdate_Showdown:off_EB87C↑o
                clr.w   d2
                move.w  ($FFAB8C).l,d5
                bra.w   loc_EB9A0
; ---------------------------------------------------------------------------

loc_EB896:                              ; DATA XREF: RunUpdate_Showdown+11A↑o
                move.w  ($FFAB8C).l,d2
                move.w  ($FFAB8E).l,d5
                pea     ($FF95C8).l
                bsr.w   Showdown_UpdateUnknownObject
                pea     ($FF95EA).l
                bsr.w   Showdown_UpdateUnknownObject
                pea     ($FF98B4).l
                bsr.w   Showdown_UpdateUnknownObject2
                lea     $C(sp),sp
                pea     ($FF98D6).l

loc_EB8CA:                              ; CODE XREF: RunUpdate_Showdown+1A4↓j
                bsr.w   sub_EB6C2

loc_EB8CE:                              ; CODE XREF: RunUpdate_Showdown+1D2↓j
                                        ; RunUpdate_Showdown+1FA↓j
                addq.l  #4,sp
                bra.w   loc_EB9A0
; ---------------------------------------------------------------------------

loc_EB8D4:                              ; DATA XREF: RunUpdate_Showdown+11C↑o
                move.w  ($FFAB8E).l,d2
                move.w  ($FFAB90).l,d5
                pea     ($FF95C8).l
                bsr.w   Showdown_UpdateUnknownObject
                pea     ($FF95EA).l
                bsr.w   Showdown_UpdateUnknownObject
                pea     ($FF9870).l
                bsr.w   Showdown_UpdateUnknownObject2
                lea     $C(sp),sp
                pea     ($FF9892).l
                bra.s   loc_EB8CA
; ---------------------------------------------------------------------------

loc_EB90A:                              ; DATA XREF: RunUpdate_Showdown+11E↑o
                move.w  ($FFAB90).l,d2
                move.w  ($FFAB92).l,d5
                pea     ($FF95C8).l
                bsr.w   Showdown_UpdateUnknownObject
                pea     ($FF95EA).l
                bsr.w   Showdown_UpdateUnknownObject
                addq.l  #8,sp
                pea     ($FF96D8).l
                bsr.w   Showdown_OnCollisionWithObject_question
                bra.s   loc_EB8CE
; ---------------------------------------------------------------------------

loc_EB938:                              ; DATA XREF: RunUpdate_Showdown+120↑o
                move.w  ($FFAB92).l,d2
                addi.w  #-3,d2
                move.w  ($FFAB94).l,d5
                pea     ($FF95C8).l
                bsr.w   Showdown_UpdateUnknownObject
                addq.l  #4,sp
                pea     ($FF95EA).l

loc_EB95A:                              ; CODE XREF: RunUpdate_Showdown+22A↓j
                bsr.w   Showdown_UpdateUnknownObject
                bra.w   loc_EB8CE
; ---------------------------------------------------------------------------

loc_EB962:                              ; DATA XREF: RunUpdate_Showdown+122↑o
                move.w  ($FFAB94).l,d2
                addi.w  #-2,d2
                move.w  ($FFAB96).l,d5
                pea     ($FF95C8).l
                bsr.w   Showdown_UpdateUnknownObject
                pea     ($FF95EA).l
                bsr.w   Showdown_UpdateUnknownObject
                addq.l  #8,sp
                pea     ($FF96B6).l
                bra.s   loc_EB95A
; ---------------------------------------------------------------------------

loc_EB990:                              ; DATA XREF: RunUpdate_Showdown+124↑o
                move.w  ($FFAB96).l,d2
                addi.w  #-6,d2
                move.w  ($FFAB98).l,d5

loc_EB9A0:                              ; CODE XREF: RunUpdate_Showdown+10A↑j
                                        ; RunUpdate_Showdown+12E↑j ...
                move.w  d2,d4
                movea.l #$FFABB4,a5
                bra.w   loc_ED01A
; ---------------------------------------------------------------------------

loc_EB9AC:                              ; CODE XREF: RunUpdate_Showdown+18B8↓j
                move.w  d4,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #s_game_object_id_array,a0
                move.w  (a0,d0.l),d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a2
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$A,d1
                sub.l   d1,d0
                moveq   #$36,d1 ; '6'
                cmp.l   d1,d0
                bhi.w   loc_ED018
                add.l   d0,d0
                move.w  off_EB9EE(pc,d0.l),d0
                jmp     off_EB9EE(pc,d0.w)
; ---------------------------------------------------------------------------
off_EB9EE:      dc.w loc_EBA5C-*        ; DATA XREF: RunUpdate_Showdown+282↑r
                                        ; RunUpdate_Showdown:off_EB9EE↓o ...
                dc.w loc_EBC46-off_EB9EE
                dc.w loc_EC88C-off_EB9EE
                dc.w loc_EBD1E-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_EBF12-off_EB9EE
                dc.w loc_ECB0C-off_EB9EE
                dc.w loc_EC158-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_EC264-off_EB9EE
                dc.w loc_ECC0C-off_EB9EE
                dc.w loc_EC340-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_EC47E-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_EC160-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_EC488-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ECC90-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ECD82-off_EB9EE
                dc.w loc_EC636-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ECE4E-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ECF3A-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ECE3A-off_EB9EE
                dc.w loc_ED018-off_EB9EE
                dc.w loc_ECE44-off_EB9EE
; ---------------------------------------------------------------------------

loc_EBA5C:                              ; DATA XREF: RunUpdate_Showdown:off_EB9EE↑o
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                tst.w   d0
                beq.s   loc_EBA7C
                moveq   #2,d1
                cmp.w   d1,d0
                beq.w   loc_ED018
                moveq   #1,d1
                cmp.w   d1,d0
                beq.w   loc_EBB26
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EBA7C:                              ; CODE XREF: RunUpdate_Showdown+302↑j
                movea.l (a2),a0
                move.w  $A(a0),d0
                cmp.w   $14(a2),d0
                ble.w   loc_EBB0E
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                movea.l (a2),a0
                move.w  $14(a2),$A(a0)
                clr.b   $B(a2)
                clr.w   $C(a2)
                move.b  #2,9(a2)
                clr.w   ($FFAB84).l
                movea.l (a2),a0
                cmpi.w  #$4B0,$A(a0)
                bge.s   loc_EBADC
                moveq   #0,d0
                move.b  $F(a2),d0
                add.l   d0,d0
                movea.l #$FFAA6A,a0
                move.w  #2,(a0,d0.l)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EBADC:                              ; CODE XREF: RunUpdate_Showdown+35E↑j
                moveq   #0,d0
                move.b  $F(a2),d0
                add.l   d0,d0
                movea.l #$FFAA6A,a0
                clr.w   (a0,d0.l)
                cmpi.w  #$380,$12(a2)
                ble.s   loc_EBAFE
                movea.l #$FF8110,a4
                bra.s   loc_EBB04
; ---------------------------------------------------------------------------

loc_EBAFE:                              ; CODE XREF: RunUpdate_Showdown+390↑j
                movea.l #$FF80AA,a4

loc_EBB04:                              ; CODE XREF: RunUpdate_Showdown+398↑j
                move.b  #$A,9(a4)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EBB0E:                              ; CODE XREF: RunUpdate_Showdown+322↑j
                addq.b  #1,$B(a2)
                move.b  $B(a2),d0
                ext.w   d0
                ext.l   d0
                asr.l   #2,d0
                movea.l (a2),a0
                add.w   d0,$A(a0)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EBB26:                              ; CODE XREF: RunUpdate_Showdown+310↑j
                clr.b   9(a2)
                move.w  $C(a2),d0
                addq.w  #1,$C(a2)
                move.b  $A(a2),d1
                ext.w   d1
                cmp.w   d1,d0
                bgt.w   loc_ED018
                cmpi.w  #1,$C(a2)
                bne.s   loc_EBB9E
                pea     (2).w
                pea     (7).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                tst.w   ($FFABC4).l
                bne.s   loc_EBB6E
                pea     ($5D).w
                jsr     Level_TriggerOSDMessage
                bra.s   loc_EBB7E
; ---------------------------------------------------------------------------

loc_EBB6E:                              ; CODE XREF: RunUpdate_Showdown+3FC↑j
                clr.w   ($FFABC4).l
                pea     ($6A).w
                jsr     StartSound

loc_EBB7E:                              ; CODE XREF: RunUpdate_Showdown+408↑j
                addq.l  #4,sp
                move.w  #1,($FFAB84).l
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                sub.l   $16(a3),d0
                asr.l   #4,d0
                neg.l   d0
                move.l  d0,$1E(a3)

loc_EBB9E:                              ; CODE XREF: RunUpdate_Showdown+3E0↑j
                movea.l (a2),a0
                subi.w  #9,$A(a0)
                move.l  #$FFF70000,$22(a3)
                cmpi.b  #$B,$D(a3)
                beq.s   loc_EBBC6
                pea     ($A).w
                pea     (off_4).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp

loc_EBBC6:                              ; CODE XREF: RunUpdate_Showdown+450↑j
                move.w  #$100B,$C(a3)
                move.w  #$1E,(s_global_timer_countdown).l
                move.w  $C(a2),d0
                andi.l  #1,d0
                beq.s   loc_EBBE4
                moveq   #0,d0
                bra.s   loc_EBBE6
; ---------------------------------------------------------------------------

loc_EBBE4:                              ; CODE XREF: RunUpdate_Showdown+47A↑j
                moveq   #1,d0

loc_EBBE6:                              ; CODE XREF: RunUpdate_Showdown+47E↑j
                cmpi.w  #$D,$C(a2)
                blt.s   loc_EBBF2
                moveq   #0,d1
                bra.s   loc_EBBF4
; ---------------------------------------------------------------------------

loc_EBBF2:                              ; CODE XREF: RunUpdate_Showdown+488↑j
                moveq   #1,d1

loc_EBBF4:                              ; CODE XREF: RunUpdate_Showdown+48C↑j
                ext.l   d1
                and.l   d1,d0
                beq.w   loc_ED018
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #$14,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.w  #$20,$36(a0) ; ' '
                movea.l 4(a2),a0
                move.w  #$20,$38(a0) ; ' '
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EBC46:                              ; DATA XREF: RunUpdate_Showdown+28C↑o
                cmpi.b  #1,9(a2)
                bne.w   loc_ED018
                addq.b  #1,$B(a2)
                move.b  $B(a2),d0
                ext.w   d0
                ext.l   d0
                asr.l   #3,d0
                movea.l (a2),a0
                add.w   d0,$A(a0)
                subq.b  #1,$A(a2)
                tst.w   $20(a2)
                bne.s   loc_EBC80
                move.b  $A(a2),d0
                ext.w   d0
                ext.l   d0
                asr.l   #4,d0
                movea.l (a2),a0
                sub.w   d0,8(a0)
                bra.s   loc_EBC90
; ---------------------------------------------------------------------------

loc_EBC80:                              ; CODE XREF: RunUpdate_Showdown+508↑j
                move.b  $A(a2),d0
                ext.w   d0
                ext.l   d0
                asr.l   #4,d0
                movea.l (a2),a0
                add.w   d0,8(a0)

loc_EBC90:                              ; CODE XREF: RunUpdate_Showdown+51A↑j
                movea.l (a2),a0
                cmpi.w  #$7F8,$A(a0)
                blt.w   loc_ED018
                clr.b   $B(a2)
                move.b  #$40,$A(a2) ; '@'
                move.w  $E(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$125,d1
                cmp.l   d1,d0
                bgt.s   loc_EBD00
                move.w  $E(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$125,d1
                cmp.l   d1,d0
                blt.s   loc_EBD00
                move.w  $12(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                addi.l  #$DC,d1
                cmp.l   d1,d0
                bgt.s   loc_EBD00
                move.w  $12(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                subi.l  #$A6,d1
                cmp.l   d1,d0
                bge.w   loc_ED018

loc_EBD00:                              ; CODE XREF: RunUpdate_Showdown+556↑j
                                        ; RunUpdate_Showdown+56C↑j ...
                movea.l (a2),a0
                move.w  $12(a2),8(a0)
                movea.l (a2),a0
                move.w  $14(a2),$A(a0)
                move.b  #1,8(a2)

loc_EBD16:                              ; DATA XREF: RunUpdate_Showdown+B52↓o
                clr.b   9(a2)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EBD1E:                              ; DATA XREF: RunUpdate_Showdown+290↑o
                tst.b   9(a2)
                ble.s   loc_EBD28
                subq.b  #1,9(a2)

loc_EBD28:                              ; CODE XREF: RunUpdate_Showdown+5BE↑j
                move.b  $A(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #6,d1
                cmp.l   d1,d0
                bhi.w   loc_ED018
                add.l   d0,d0
                move.w  off_EBD42(pc,d0.l),d0
                jmp     off_EBD42(pc,d0.w)
; ---------------------------------------------------------------------------
off_EBD42:      dc.w loc_EBD50-*        ; DATA XREF: RunUpdate_Showdown+5D6↑r
                                        ; RunUpdate_Showdown:off_EBD42↓o ...
                dc.w loc_EBDCE-off_EBD42
                dc.w loc_EBE22-off_EBD42
                dc.w loc_EBE1A-off_EBD42
                dc.w loc_EBE9E-off_EBD42
                dc.w loc_EBE1A-off_EBD42
                dc.w loc_EBED4-off_EBD42
; ---------------------------------------------------------------------------

loc_EBD50:                              ; DATA XREF: RunUpdate_Showdown:off_EBD42↑o
                move.w  $C(a2),d0
                subq.w  #1,$C(a2)
                tst.w   d0
                bne.w   loc_ED018
                move.w  #2,$C(a2)
                movea.l $22(a2),a0
                addq.w  #1,$A(a0)
                cmpi.w  #1,$10(a2)
                bne.s   loc_EBD7A
                move.w  #$476,d2
                bra.s   loc_EBD7E
; ---------------------------------------------------------------------------

loc_EBD7A:                              ; CODE XREF: RunUpdate_Showdown+60E↑j
                move.w  #$4BA,d2

loc_EBD7E:                              ; CODE XREF: RunUpdate_Showdown+614↑j
                movea.l (a2),a0
                move.w  $A(a0),d0
                addq.w  #1,$A(a0)
                cmp.w   d2,d0
                blt.w   loc_ED018
                tst.b   $2B(a2)
                bne.w   loc_ED018
                move.b  #1,$A(a2)
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.b   8(a2)
                pea     (2).w
                pea     (1).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                clr.b   $2A(a2)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EBDCE:                              ; DATA XREF: RunUpdate_Showdown+5E0↑o
                tst.b   $B(a2)
                bne.s   loc_EBE1A
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-2,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C133C).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.w  #$30,$36(a0) ; '0'
                movea.l 4(a2),a0
                move.w  #$30,$38(a0) ; '0'

loc_EBE1A:                              ; CODE XREF: RunUpdate_Showdown+66E↑j
                                        ; RunUpdate_Showdown+736↓j ...
                addq.b  #1,$A(a2)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EBE22:                              ; DATA XREF: RunUpdate_Showdown+5E2↑o
                tst.b   $B(a2)
                bne.s   loc_EBE6E
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-8,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.w  #$20,$36(a0) ; ' '
                movea.l 4(a2),a0
                move.w  #$20,$38(a0) ; ' '

loc_EBE6E:                              ; CODE XREF: RunUpdate_Showdown+6C2↑j
                movea.l (a2),a0
                move.w  $A(a0),d0
                sub.w   $12(a3),d0
                addi.w  #$8D,d0
                movea.l (a2),a0
                sub.w   d0,$A(a0)
                movea.l $22(a2),a0
                move.w  $A(a0),d0
                sub.w   $12(a3),d0
                addi.w  #$8D,d0
                movea.l $22(a2),a0
                sub.w   d0,$A(a0)
                bra.w   loc_EBE1A
; ---------------------------------------------------------------------------

loc_EBE9E:                              ; DATA XREF: RunUpdate_Showdown+5E6↑o
                pea     (2).w
                pea     (2).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #1,8(a2)
                pea     (2).w
                pea     (3).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                move.b  #1,$2A(a2)
                bra.w   loc_EBE1A
; ---------------------------------------------------------------------------

loc_EBED4:                              ; DATA XREF: RunUpdate_Showdown+5EA↑o
                cmpi.w  #1,$10(a2)
                bne.s   loc_EBEF0
                movea.l (a2),a0
                move.w  #$2E0,$A(a0)
                movea.l $22(a2),a0
                move.w  #$2C2,$A(a0)
                bra.s   loc_EBF02
; ---------------------------------------------------------------------------

loc_EBEF0:                              ; CODE XREF: RunUpdate_Showdown+776↑j
                movea.l (a2),a0
                move.w  #$214,$A(a0)
                movea.l $22(a2),a0
                move.w  #$1F6,$A(a0)

loc_EBF02:                              ; CODE XREF: RunUpdate_Showdown+78A↑j
                clr.b   $B(a2)
                clr.b   $A(a2)
                clr.w   $2E(a2)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EBF12:                              ; DATA XREF: RunUpdate_Showdown+294↑o
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                tst.w   d0
                beq.w   loc_ED018
                moveq   #1,d1
                cmp.w   d1,d0
                bne.w   loc_ED018
                clr.b   9(a2)
                move.w  $C(a2),d0
                ext.l   d0
                moveq   #$15,d1
                cmp.l   d1,d0
                bhi.w   loc_EC150
                add.l   d0,d0
                move.w  off_EBF44(pc,d0.l),d0
                jmp     off_EBF44(pc,d0.w)
; ---------------------------------------------------------------------------
off_EBF44:      dc.w loc_EBF70-*        ; DATA XREF: RunUpdate_Showdown+7D8↑r
                                        ; RunUpdate_Showdown:off_EBF44↓o ...
                dc.w loc_EBF70-off_EBF44
                dc.w loc_EBF70-off_EBF44
                dc.w loc_EC150-off_EBF44
                dc.w loc_EBF9A-off_EBF44
                dc.w loc_EBF9A-off_EBF44
                dc.w loc_EBFA2-off_EBF44
                dc.w loc_EBFAA-off_EBF44
                dc.w loc_EBFE4-off_EBF44
                dc.w loc_EC034-off_EBF44
                dc.w loc_EC044-off_EBF44
                dc.w loc_EC09E-off_EBF44
                dc.w loc_EC0FA-off_EBF44
                dc.w loc_EC0FA-off_EBF44
                dc.w loc_EC0FA-off_EBF44
                dc.w loc_EC0FA-off_EBF44
                dc.w loc_EC102-off_EBF44
                dc.w loc_EC0FA-off_EBF44
                dc.w loc_EC0FA-off_EBF44
                dc.w loc_EC0FA-off_EBF44
                dc.w loc_EC0FA-off_EBF44
                dc.w loc_EC130-off_EBF44
; ---------------------------------------------------------------------------

loc_EBF70:                              ; DATA XREF: RunUpdate_Showdown:off_EBF44↑o
                                        ; RunUpdate_Showdown+7E2↑o ...
                move.l  $1E(a3),d0
                asr.l   #1,d0
                sub.l   d0,$1E(a3)
                movea.l (a2),a0
                addq.w  #3,$A(a0)

loc_EBF80:                              ; CODE XREF: RunUpdate_Showdown+83C↓j
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #$1E0000,d0
                move.l  d0,$12(a3)
                bra.w   loc_EC150
; ---------------------------------------------------------------------------

loc_EBF9A:                              ; CODE XREF: RunUpdate_Showdown+844↓j
                                        ; DATA XREF: RunUpdate_Showdown+7E8↑o ...
                movea.l (a2),a0
                subq.w  #4,$A(a0)
                bra.s   loc_EBF80
; ---------------------------------------------------------------------------

loc_EBFA2:                              ; DATA XREF: RunUpdate_Showdown+7EC↑o
                move.b  #1,9(a2)
                bra.s   loc_EBF9A
; ---------------------------------------------------------------------------

loc_EBFAA:                              ; DATA XREF: RunUpdate_Showdown+7EE↑o
                move.b  #1,9(a2)
                move.l  #$FFFB0000,$22(a3)
                movea.l (a2),a0
                addq.w  #2,$A(a0)
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #$1E0000,d0
                move.l  d0,$12(a3)
                pea     (off_1C).w
                jsr     Level_TriggerOSDMessage

loc_EBFDE:                              ; CODE XREF: RunUpdate_Showdown+992↓j
                addq.l  #4,sp
                bra.w   loc_EC150
; ---------------------------------------------------------------------------

loc_EBFE4:                              ; DATA XREF: RunUpdate_Showdown+7F0↑o
                move.b  #1,-$17(a2)
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l -$22(a2),a0
                move.w  $A(a0),d0
                addi.w  #-2,d0
                move.l  d0,-(sp)
                movea.l -$22(a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C133C).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.w  #$30,$36(a0) ; '0'
                movea.l 4(a2),a0
                move.w  #$30,$38(a0) ; '0'

loc_EC034:                              ; DATA XREF: RunUpdate_Showdown+7F2↑o
                move.b  #1,9(a2)
                movea.l (a2),a0
                addq.w  #2,$A(a0)
                bra.w   loc_EC150
; ---------------------------------------------------------------------------

loc_EC044:                              ; DATA XREF: RunUpdate_Showdown+7F4↑o
                move.b  #1,9(a2)
                movea.l (a2),a0
                subq.w  #3,$A(a0)
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l -$22(a2),a0
                move.w  $A(a0),d0
                addi.w  #-8,d0
                move.l  d0,-(sp)
                movea.l -$22(a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.w  #$20,$36(a0) ; ' '
                movea.l 4(a2),a0
                move.w  #$20,$38(a0) ; ' '
                bra.w   loc_EC150
; ---------------------------------------------------------------------------

loc_EC09E:                              ; DATA XREF: RunUpdate_Showdown+7F6↑o
                move.b  #1,9(a2)
                clr.b   -$1A(a2)
                clr.b   8(a2)
                movea.l -$22(a2),a0
                move.w  $A(a0),d0
                sub.b   $13(a3),d0
                addi.b  #-$4D,d0
                move.b  d0,$A(a2)
                movea.l (a2),a0
                move.w  $A(a0),d0
                sub.b   $13(a3),d0
                addi.b  #-$4D,d0
                move.b  d0,$B(a2)
                move.b  $A(a2),d0
                ext.w   d0
                movea.l -$22(a2),a0
                sub.w   d0,$A(a0)
                move.b  $B(a2),d0
                ext.w   d0
                movea.l (a2),a0
                sub.w   d0,$A(a0)
                pea     ($6A).w
                jsr     StartSound
                bra.w   loc_EBFDE
; ---------------------------------------------------------------------------

loc_EC0FA:                              ; DATA XREF: RunUpdate_Showdown+7F8↑o
                                        ; RunUpdate_Showdown+7FA↑o ...
                move.b  #1,9(a2)
                bra.s   loc_EC150
; ---------------------------------------------------------------------------

loc_EC102:                              ; DATA XREF: RunUpdate_Showdown+800↑o
                move.b  #1,9(a2)
                pea     (2).w
                pea     (1).w
                move.l  -$22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                bra.s   loc_EC150
; ---------------------------------------------------------------------------

loc_EC130:                              ; DATA XREF: RunUpdate_Showdown+80A↑o
                move.b  $A(a2),d0
                ext.w   d0
                movea.l -$22(a2),a0
                add.w   d0,$A(a0)
                move.b  $B(a2),d0
                ext.w   d0
                movea.l (a2),a0
                add.w   d0,$A(a0)
                move.w  #$FFFF,$C(a2)

loc_EC150:                              ; CODE XREF: RunUpdate_Showdown+7D2↑j
                                        ; RunUpdate_Showdown+832↑j ...
                addq.w  #1,$C(a2)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EC158:                              ; DATA XREF: RunUpdate_Showdown+298↑o
                cmpi.b  #5,$47(a3)
                beq.s   loc_EC16C

loc_EC160:                              ; DATA XREF: RunUpdate_Showdown+2A8↑o
                move.l  a2,-(sp)
                bsr.w   Showdown_UpdateUnknownObject2

loc_EC166:                              ; CODE XREF: RunUpdate_Showdown+D20↓j
                                        ; RunUpdate_Showdown+DEA↓j ...
                addq.l  #4,sp
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EC16C:                              ; CODE XREF: RunUpdate_Showdown+9FA↑j
                tst.b   9(a2)
                ble.s   loc_EC186
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                sub.l   $16(a3),d0
                asr.l   #2,d0
                move.l  d0,$1E(a3)

loc_EC186:                              ; CODE XREF: RunUpdate_Showdown+A0C↑j
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$1C,d1
                cmp.l   d1,d0
                bhi.w   loc_ED018
                add.l   d0,d0
                move.w  off_EC1A0(pc,d0.l),d0
                jmp     off_EC1A0(pc,d0.w)
; ---------------------------------------------------------------------------
off_EC1A0:      dc.w loc_ED018-*        ; DATA XREF: RunUpdate_Showdown+A34↑r
                                        ; RunUpdate_Showdown:off_EC1A0↓o ...
                dc.w loc_EC1DA-off_EC1A0
                dc.w loc_EC206-off_EC1A0
                dc.w loc_EC1DE-off_EC1A0
                dc.w loc_EC1DE-off_EC1A0
                dc.w loc_EC1DE-off_EC1A0
                dc.w loc_EC1DE-off_EC1A0
                dc.w loc_EC1DE-off_EC1A0
                dc.w loc_EC1DE-off_EC1A0
                dc.w loc_EC218-off_EC1A0
                dc.w loc_EC218-off_EC1A0
                dc.w loc_EC218-off_EC1A0
                dc.w loc_EC218-off_EC1A0
                dc.w loc_EC228-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC1FE-off_EC1A0
                dc.w loc_EC256-off_EC1A0
; ---------------------------------------------------------------------------

loc_EC1DA:                              ; DATA XREF: RunUpdate_Showdown+A3E↑o
                                        ; RunUpdate_Showdown+B36↓o
                clr.b   8(a2)

loc_EC1DE:                              ; CODE XREF: RunUpdate_Showdown+AB2↓j
                                        ; DATA XREF: RunUpdate_Showdown+A42↑o ...
                movea.l (a2),a0
                addq.w  #1,$A(a0)

loc_EC1E4:                              ; CODE XREF: RunUpdate_Showdown+B62↓j
                                        ; RunUpdate_Showdown+B8C↓j
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #$1C0000,d0
                move.l  d0,$12(a3)
                clr.l   $22(a3)

loc_EC1FE:                              ; CODE XREF: RunUpdate_Showdown+AC2↓j
                                        ; RunUpdate_Showdown+AF0↓j
                                        ; DATA XREF: ...
                addq.b  #1,9(a2)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EC206:                              ; DATA XREF: RunUpdate_Showdown+A40↑o
                                        ; RunUpdate_Showdown+B38↓o
                pea     (2).w
                pea     (off_38).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                bra.s   loc_EC1DE
; ---------------------------------------------------------------------------

loc_EC218:                              ; DATA XREF: RunUpdate_Showdown+A4E↑o
                                        ; RunUpdate_Showdown+A50↑o ...
                move.l  #$FFFE0000,$22(a3)

loc_EC220:                              ; DATA XREF: RunUpdate_Showdown+B4A↓o
                                        ; RunUpdate_Showdown+B4C↓o ...
                movea.l (a2),a0
                subq.w  #2,$A(a0)
                bra.s   loc_EC1FE
; ---------------------------------------------------------------------------

loc_EC228:                              ; DATA XREF: RunUpdate_Showdown+A56↑o
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #$1C0000,d0
                move.l  d0,$12(a3)
                move.l  #$FFF72000,$22(a3)
                pea     (2).w
                clr.l   -(sp)
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                bra.s   loc_EC1FE
; ---------------------------------------------------------------------------

loc_EC256:                              ; DATA XREF: RunUpdate_Showdown+A74↑o
                clr.b   9(a2)

loc_EC25A:                              ; CODE XREF: RunUpdate_Showdown+161A↓j
                move.b  #1,8(a2)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EC264:                              ; DATA XREF: RunUpdate_Showdown+29C↑o
                tst.b   9(a2)
                ble.s   loc_EC27E
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                sub.l   $16(a3),d0
                asr.l   #3,d0
                move.l  d0,$1E(a3)

loc_EC27E:                              ; CODE XREF: RunUpdate_Showdown+B04↑j
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$F,d1
                cmp.l   d1,d0
                bhi.w   loc_ED018
                add.l   d0,d0
                move.w  off_EC298(pc,d0.l),d0
                jmp     off_EC298(pc,d0.w)
; ---------------------------------------------------------------------------
off_EC298:      dc.w loc_EC2B8-*        ; DATA XREF: RunUpdate_Showdown+B2C↑r
                                        ; RunUpdate_Showdown:off_EC298↓o ...
                dc.w loc_EC1DA+$10000-off_EC298
                dc.w loc_EC206+$10000-off_EC298
                dc.w loc_EC1DE+$10000-off_EC298
                dc.w loc_EC1DE+$10000-off_EC298
                dc.w loc_EC1DE+$10000-off_EC298
                dc.w loc_EC1DE+$10000-off_EC298
                dc.w loc_EC1DE+$10000-off_EC298
                dc.w loc_EC1DE+$10000-off_EC298
                dc.w loc_EC2C2-off_EC298
                dc.w loc_EC2F4-off_EC298
                dc.w loc_EC220+$10000-off_EC298
                dc.w loc_EC220+$10000-off_EC298
                dc.w loc_EC220+$10000-off_EC298
                dc.w loc_EC220+$10000-off_EC298
                dc.w loc_EBD16+$10000-off_EC298
; ---------------------------------------------------------------------------

loc_EC2B8:                              ; DATA XREF: RunUpdate_Showdown:off_EC298↑o
                move.b  $A(a2),8(a2)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EC2C2:                              ; DATA XREF: RunUpdate_Showdown+B46↑o
                tst.b   $2D(a2)
                bne.w   loc_EC1E4
                pea     (3).w
                pea     (6).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #1,$2D(a2)
                pea     ($37).w
                jsr     StartSound
                lea     $10(sp),sp
                bra.w   loc_EC1E4
; ---------------------------------------------------------------------------

loc_EC2F4:                              ; DATA XREF: RunUpdate_Showdown+B48↑o
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #$1C0000,d0
                move.l  d0,$12(a3)
                clr.l   $22(a3)
                move.w  (s_gamepad_input).l,d0
                andi.w  #$7000,d0
                beq.w   loc_ED018
                tst.w   ($FFAB82).l
                bne.w   loc_ED018
                addq.b  #1,9(a2)
                pea     (2).w
                clr.l   -(sp)
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                clr.b   $A(a2)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EC340:                              ; DATA XREF: RunUpdate_Showdown+2A0↑o
                cmpi.b  #1,$B(a2)
                bne.s   loc_EC3C6
                move.w  $E(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$125,d1
                cmp.l   d1,d0
                bgt.s   loc_EC3A0
                move.w  $E(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$125,d1
                cmp.l   d1,d0
                blt.s   loc_EC3A0
                move.w  $12(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                addi.l  #$86,d1
                cmp.l   d1,d0
                bgt.s   loc_EC3A0
                move.w  $12(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                subi.l  #$A6,d1
                cmp.l   d1,d0
                bge.s   loc_EC3C6

loc_EC3A0:                              ; CODE XREF: RunUpdate_Showdown+BF8↑j
                                        ; RunUpdate_Showdown+C0E↑j ...
                move.b  #1,-$18(a2)
                pea     (3).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.w  #7,($FFAB82).l
                clr.b   $B(a2)

loc_EC3C6:                              ; CODE XREF: RunUpdate_Showdown+BE2↑j
                                        ; RunUpdate_Showdown+C3A↑j
                moveq   #0,d2
                move.b  $F(a2),d2
                subi.l  #$B4,d2
                asr.l   #1,d2
                cmpi.w  #$380,$12(a2)
                ble.s   loc_EC3F6
                movea.l (a2),a0
                move.w  8(a0),d3
                move.w  ($FFAB82).l,d0
                add.w   d0,d0
                movea.l #dword_C59C8,a0
                sub.w   (a0,d0.w),d3
                bra.s   loc_EC40E
; ---------------------------------------------------------------------------

loc_EC3F6:                              ; CODE XREF: RunUpdate_Showdown+C76↑j
                movea.l (a2),a0
                move.w  8(a0),d3
                move.w  ($FFAB82).l,d0
                add.w   d0,d0
                movea.l #dword_C59C8,a0
                add.w   (a0,d0.w),d3

loc_EC40E:                              ; CODE XREF: RunUpdate_Showdown+C90↑j
                move.w  d2,d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l #$FF74CC,a1
                movea.l (a1,d0.l),a0
                movea.l (a0),a0
                move.w  d3,8(a0)
                move.w  d2,d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l #$FF74CC,a1
                movea.l (a1,d0.l),a0
                move.w  d3,4(a0)
                movea.l (a2),a0
                move.w  $A(a0),d3
                move.w  ($FFAB82).l,d0
                add.w   d0,d0
                movea.l #dword_C59D8,a0
                add.w   (a0,d0.w),d3
                move.w  d2,d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l #$FF74CC,a1
                movea.l (a1,d0.l),a0
                movea.l (a0),a0
                move.w  d3,$A(a0)
                move.w  d2,d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l #$FF74CC,a1
                movea.l (a1,d0.l),a0
                move.w  d3,6(a0)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EC47E:                              ; DATA XREF: RunUpdate_Showdown+2A4↑o
                move.l  a2,-(sp)
                bsr.w   sub_EB6C2
                bra.w   loc_EC166
; ---------------------------------------------------------------------------

loc_EC488:                              ; DATA XREF: RunUpdate_Showdown+2AC↑o
                tst.b   9(a2)
                ble.s   loc_EC4F2
                move.w  $E(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$125,d1
                cmp.l   d1,d0
                bgt.s   loc_EC4E6
                move.w  $E(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$125,d1
                cmp.l   d1,d0
                blt.s   loc_EC4E6
                move.w  $12(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                addi.l  #$DC,d1
                cmp.l   d1,d0
                bgt.s   loc_EC4E6
                move.w  $12(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                subi.l  #$A6,d1
                cmp.l   d1,d0
                bge.s   loc_EC4F2

loc_EC4E6:                              ; CODE XREF: RunUpdate_Showdown+D3E↑j
                                        ; RunUpdate_Showdown+D54↑j ...
                clr.b   9(a2)
                clr.b   $A(a2)
                clr.b   8(a2)

loc_EC4F2:                              ; CODE XREF: RunUpdate_Showdown+D28↑j
                                        ; RunUpdate_Showdown+D80↑j
                tst.b   8(a2)
                bne.w   loc_ED018
                move.b  #1,8(a2)
                move.b  $A(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_ED018
                add.l   d0,d0
                move.w  off_EC51A(pc,d0.l),d0
                jmp     off_EC51A(pc,d0.w)
; ---------------------------------------------------------------------------
off_EC51A:      dc.w loc_EC522-*        ; DATA XREF: RunUpdate_Showdown+DAE↑r
                                        ; RunUpdate_Showdown:off_EC51A↓o ...
                dc.w loc_EC530-off_EC51A
                dc.w loc_EC552-off_EC51A
                dc.w loc_EC55C-off_EC51A
; ---------------------------------------------------------------------------

loc_EC522:                              ; DATA XREF: RunUpdate_Showdown:off_EC51A↑o
                                        ; RunUpdate_Showdown:off_EC6C8↓o
                pea     (2).w
                pea     ($A).w
                move.l  (a2),-(sp)
                bra.w   loc_ED00E
; ---------------------------------------------------------------------------

loc_EC530:                              ; DATA XREF: RunUpdate_Showdown+DB8↑o
                pea     (2).w
                pea     ($B).w

loc_EC538:                              ; CODE XREF: RunUpdate_Showdown+DF6↓j
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_EC544:                              ; CODE XREF: RunUpdate_Showdown+ECE↓j
                                        ; RunUpdate_Showdown+FCE↓j
                pea     ($3A).w
                jsr     StartSound
                bra.w   loc_EC166
; ---------------------------------------------------------------------------

loc_EC552:                              ; DATA XREF: RunUpdate_Showdown+DBA↑o
                pea     (2).w
                pea     (off_C).w
                bra.s   loc_EC538
; ---------------------------------------------------------------------------

loc_EC55C:                              ; DATA XREF: RunUpdate_Showdown+DBC↑o
                clr.l   -(sp)
                pea     (off_4).w
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-8,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.w  #$20,$36(a0) ; ' '
                movea.l 4(a2),a0
                move.w  #$20,$38(a0) ; ' '
                move.w  $14(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #$1A0000,d0
                move.l  d0,$12(a3)
                move.l  #$FFFB0000,$22(a3)
                cmpi.l  #$3800000,$E(a3)
                ble.s   loc_EC5FC
                pea     (2).w
                pea     ($D).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #unk_40000,d0
                move.l  d0,$E(a3)
                move.l  #$FFFC0000,$1E(a3)
                bra.s   loc_EC62C
; ---------------------------------------------------------------------------

loc_EC5FC:                              ; CODE XREF: RunUpdate_Showdown+E64↑j
                pea     (2).w
                pea     ($E).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #unk_40000,d0
                move.l  d0,$E(a3)
                move.l  #unk_40000,$1E(a3)

loc_EC62C:                              ; CODE XREF: RunUpdate_Showdown+E96↑j
                move.b  #$64,9(a2) ; 'd'
                bra.w   loc_EC544
; ---------------------------------------------------------------------------

loc_EC636:                              ; DATA XREF: RunUpdate_Showdown+2C0↑o
                tst.b   9(a2)
                ble.s   loc_EC6A0
                move.w  $E(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$125,d1
                cmp.l   d1,d0
                bgt.s   loc_EC694
                move.w  $E(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$125,d1
                cmp.l   d1,d0
                blt.s   loc_EC694
                move.w  $12(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                addi.l  #$DC,d1
                cmp.l   d1,d0
                bgt.s   loc_EC694
                move.w  $12(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                subi.l  #$A6,d1
                cmp.l   d1,d0
                bge.s   loc_EC6A0

loc_EC694:                              ; CODE XREF: RunUpdate_Showdown+EEC↑j
                                        ; RunUpdate_Showdown+F02↑j ...
                clr.b   9(a2)
                clr.b   $A(a2)
                clr.b   8(a2)

loc_EC6A0:                              ; CODE XREF: RunUpdate_Showdown+ED6↑j
                                        ; RunUpdate_Showdown+F2E↑j
                tst.b   8(a2)
                bne.w   loc_ED018
                move.b  #1,8(a2)
                move.b  $A(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_ED018
                add.l   d0,d0
                move.w  off_EC6C8(pc,d0.l),d0
                jmp     off_EC6C8(pc,d0.w)
; ---------------------------------------------------------------------------
off_EC6C8:      dc.w loc_EC522+$10000-* ; DATA XREF: RunUpdate_Showdown+F5C↑r
                                        ; RunUpdate_Showdown:off_EC6C8↓o ...
                dc.w loc_EC6D0-off_EC6C8
                dc.w loc_EC736-off_EC6C8
                dc.w loc_EC78A-off_EC6C8
; ---------------------------------------------------------------------------

loc_EC6D0:                              ; DATA XREF: RunUpdate_Showdown+F66↑o
                pea     (2).w
                pea     ($B).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $28(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                add.l   d1,d0
                subi.l  #$10,d0
                asr.l   #1,d0
                move.l  d0,-(sp)
                move.w  $26(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                add.l   d1,d0
                asr.l   #1,d0
                move.l  d0,-(sp)
                pea     (off_C0DCC).l
                jsr     AnimObj_InitialiseInstance
                lea     $20(sp),sp
                pea     ($3B).w

loc_EC722:                              ; CODE XREF: RunUpdate_Showdown+1024↓j
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp
                bra.w   loc_EC544
; ---------------------------------------------------------------------------

loc_EC736:                              ; DATA XREF: RunUpdate_Showdown+F68↑o
                pea     (2).w
                pea     (off_C).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $28(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                add.l   d1,d0
                subi.l  #$10,d0
                asr.l   #1,d0
                move.l  d0,-(sp)
                move.w  $26(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                add.l   d1,d0
                asr.l   #1,d0
                move.l  d0,-(sp)
                pea     (off_C0DCC).l
                jsr     AnimObj_InitialiseInstance
                lea     $20(sp),sp
                pea     (off_3C).w
                bra.s   loc_EC722
; ---------------------------------------------------------------------------

loc_EC78A:                              ; DATA XREF: RunUpdate_Showdown+F6A↑o
                clr.l   -(sp)
                pea     (6).w
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-8,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.w  #$20,$36(a0) ; ' '
                movea.l 4(a2),a0
                move.w  #$20,$38(a0) ; ' '
                cmpi.w  #$380,$E(a3)
                ble.s   loc_EC80C
                pea     (2).w
                pea     ($E).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #$1E0000,d0
                move.l  d0,$E(a3)
                move.l  #unk_70000,$1E(a3)
                bra.s   loc_EC83C
; ---------------------------------------------------------------------------

loc_EC80C:                              ; CODE XREF: RunUpdate_Showdown+1074↑j
                pea     (2).w
                pea     ($D).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #$1E0000,d0
                move.l  d0,$E(a3)
                move.l  #$FFF90000,$1E(a3)

loc_EC83C:                              ; CODE XREF: RunUpdate_Showdown+10A6↑j
                pea     ($3A).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                pea     (off_4).w
                pea     ($39).w
                jsr     SetPlayerAnimation
                move.w  #$100B,$C(a3)
                move.w  #$5A,(s_global_timer_countdown).l ; 'Z'
                pea     ($3A).w
                jsr     StartSound
                pea     ($33).w
                jsr     StartSound
                lea     $18(sp),sp
                move.b  #$64,9(a2) ; 'd'
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EC88C:                              ; DATA XREF: RunUpdate_Showdown+28E↑o
                cmpi.b  #1,9(a2)
                bne.w   loc_ED018
                cmpi.b  #9,$B(a2)
                bgt.s   loc_EC8CA

loc_EC89E:                              ; CODE XREF: RunUpdate_Showdown+13B8↓j
                addq.b  #1,$B(a2)
                movea.l (a2),a0
                subq.w  #1,$A(a0)
                clr.l   $22(a3)
                clr.l   $1E(a3)

loc_EC8B0:                              ; CODE XREF: RunUpdate_Showdown+14C8↓j
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #unk_D0000,d0
                move.l  d0,$12(a3)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_EC8CA:                              ; CODE XREF: RunUpdate_Showdown+1138↑j
                moveq   #0,d0
                move.w  (a5),d0
                moveq   #5,d1
                cmp.l   d1,d0
                bhi.w   loc_ECAD4
                add.l   d0,d0
                move.w  off_EC8E0(pc,d0.l),d0
                jmp     off_EC8E0(pc,d0.w)
; ---------------------------------------------------------------------------
off_EC8E0:      dc.w loc_EC8EC-*        ; DATA XREF: RunUpdate_Showdown+1174↑r
                                        ; RunUpdate_Showdown:off_EC8E0↓o ...
                dc.w loc_EC93E-off_EC8E0
                dc.w loc_EC95A-off_EC8E0
                dc.w loc_EC976-off_EC8E0
                dc.w loc_ECA6A-off_EC8E0
                dc.w loc_ECAA0-off_EC8E0
; ---------------------------------------------------------------------------

loc_EC8EC:                              ; DATA XREF: RunUpdate_Showdown:off_EC8E0↑o
                pea     (1).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp
                movea.l #$FF8E7A,a4

loc_EC906:                              ; CODE XREF: RunUpdate_Showdown+11F4↓j
                                        ; RunUpdate_Showdown+1210↓j
                addq.w  #1,(a5)

loc_EC908:                              ; CODE XREF: RunUpdate_Showdown+13FE↓j
                movea.l (a4),a0
                movea.l $3A(a0),a0
                move.l  #$E47A,$A(a0)
                movea.l (a4),a0
                movea.l $3A(a0),a0
                move.w  #2,6(a0)
                pea     (off_4).w
                pea     (5).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.b   8(a4)
                bra.w   loc_ECAD4
; ---------------------------------------------------------------------------

loc_EC93E:                              ; DATA XREF: RunUpdate_Showdown+117E↑o
                pea     (1).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp
                movea.l #$FF8E9C,a4
                bra.s   loc_EC906
; ---------------------------------------------------------------------------

loc_EC95A:                              ; DATA XREF: RunUpdate_Showdown+1180↑o
                pea     (1).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp
                movea.l #$FF8EBE,a4
                bra.s   loc_EC906
; ---------------------------------------------------------------------------

loc_EC976:                              ; DATA XREF: RunUpdate_Showdown+1182↑o
                pea     (2).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                movea.l #$FF8EE0,a4
                addq.w  #1,(a5)
                movea.l (a4),a0
                movea.l $3A(a0),a0
                move.l  #$E47A,$A(a0)
                movea.l (a4),a0
                movea.l $3A(a0),a0
                move.w  #2,6(a0)
                pea     (off_4).w
                pea     (5).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.b   8(a4)
                subq.w  #1,($FFABBE).l
                movea.l #$FF95C8,a4
                movea.l (a4),a0
                movea.l $3A(a0),a0
                move.l  #$E47A,$A(a0)
                movea.l (a4),a0
                movea.l $3A(a0),a0
                move.w  #2,6(a0)
                pea     (6).w
                pea     (off_4).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $20(sp),sp
                clr.b   8(a4)
                move.b  #3,9(a4)
                tst.l   4(a4)
                beq.s   loc_ECA16
                movea.l 4(a4),a0
                ori.w   #$8000,$22(a0)
                clr.l   4(a4)

loc_ECA16:                              ; CODE XREF: RunUpdate_Showdown+12A2↑j
                movea.l #$FF95EA,a4

loc_ECA1C:                              ; CODE XREF: RunUpdate_Showdown+147A↓j
                movea.l (a4),a0
                movea.l $3A(a0),a0
                move.l  #$E47A,$A(a0)
                movea.l (a4),a0
                movea.l $3A(a0),a0
                move.w  #2,6(a0)
                pea     (6).w
                pea     (off_4).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.b   8(a4)
                move.b  #3,9(a4)
                tst.l   4(a4)
                beq.s   loc_ECAD4
                movea.l 4(a4),a0
                ori.w   #$8000,$22(a0)
                clr.l   4(a4)
                bra.s   loc_ECAD4
; ---------------------------------------------------------------------------

loc_ECA6A:                              ; DATA XREF: RunUpdate_Showdown+1184↑o
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $28(a3),d0
                move.l  d0,-(sp)
                move.w  $26(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0DC0).l
                jsr     AnimObj_InitialiseInstance
                pea     (3).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                lea     $1C(sp),sp
                addq.w  #1,(a5)
                bra.s   loc_ECAD4
; ---------------------------------------------------------------------------

loc_ECAA0:                              ; DATA XREF: RunUpdate_Showdown+1186↑o
                                        ; RunUpdate_Showdown+13DC↓o
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $28(a3),d0
                move.l  d0,-(sp)
                move.w  $26(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0DC0).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp

loc_ECAC0:                              ; CODE XREF: RunUpdate_Showdown+14A4↓j
                pea     (3).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp

loc_ECAD4:                              ; CODE XREF: RunUpdate_Showdown+116E↑j
                                        ; RunUpdate_Showdown+11D6↑j ...
                movea.l (a2),a0
                move.w  $12(a2),8(a0)
                movea.l (a2),a0
                move.w  $14(a2),$A(a0)
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #unk_D0000,d0
                move.l  d0,$12(a3)
                move.b  #1,8(a2)
                clr.b   9(a2)
                clr.b   $B(a2)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_ECB0C:                              ; DATA XREF: RunUpdate_Showdown+296↑o
                cmpi.b  #1,9(a2)
                bne.w   loc_ED018
                cmpi.b  #9,$B(a2)
                ble.w   loc_EC89E
                moveq   #0,d0
                move.w  ($FFABB6).l,d0
                moveq   #4,d1
                cmp.l   d1,d0
                bhi.s   loc_ECAD4
                add.l   d0,d0
                move.w  off_ECB38(pc,d0.l),d0
                jmp     off_ECB38(pc,d0.w)
; ---------------------------------------------------------------------------
off_ECB38:      dc.w loc_ECB42-*        ; DATA XREF: RunUpdate_Showdown+13CC↑r
                                        ; RunUpdate_Showdown:off_ECB38↓o ...
                dc.w loc_ECB66-off_ECB38
                dc.w loc_ECB82-off_ECB38
                dc.w loc_ECBE2-off_ECB38
                dc.w loc_ECAA0+$10000-off_ECB38
; ---------------------------------------------------------------------------

loc_ECB42:                              ; DATA XREF: RunUpdate_Showdown:off_ECB38↑o
                pea     (1).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp
                movea.l #$FF8F24,a4

loc_ECB5C:                              ; CODE XREF: RunUpdate_Showdown+141C↓j
                addq.w  #1,($FFABB6).l
                bra.w   loc_EC908
; ---------------------------------------------------------------------------

loc_ECB66:                              ; DATA XREF: RunUpdate_Showdown+13D6↑o
                pea     (1).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp
                movea.l #$FF8F46,a4
                bra.s   loc_ECB5C
; ---------------------------------------------------------------------------

loc_ECB82:                              ; DATA XREF: RunUpdate_Showdown+13D8↑o
                pea     (2).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                movea.l #$FF8F68,a4
                addq.w  #1,($FFABB6).l
                movea.l (a4),a0
                movea.l $3A(a0),a0
                move.l  #$E47A,$A(a0)
                movea.l (a4),a0
                movea.l $3A(a0),a0
                move.w  #2,6(a0)
                pea     (off_4).w
                pea     (5).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $14(sp),sp
                clr.b   8(a4)
                subq.w  #2,($FFABBE).l
                movea.l #$FF96B6,a4
                bra.w   loc_ECA1C
; ---------------------------------------------------------------------------

loc_ECBE2:                              ; DATA XREF: RunUpdate_Showdown+13DA↑o
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $28(a3),d0
                move.l  d0,-(sp)
                move.w  $26(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0DC0).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                addq.w  #1,($FFABB6).l
                bra.w   loc_ECAC0
; ---------------------------------------------------------------------------

loc_ECC0C:                              ; DATA XREF: RunUpdate_Showdown+29E↑o
                cmpi.b  #1,9(a2)
                bne.w   loc_ED018
                cmpi.b  #$C,$B(a2)
                bgt.s   loc_ECC30
                addq.b  #1,$B(a2)
                movea.l (a2),a0
                subq.w  #1,$A(a0)
                clr.l   $22(a3)
                bra.w   loc_EC8B0
; ---------------------------------------------------------------------------

loc_ECC30:                              ; CODE XREF: RunUpdate_Showdown+14B8↑j
                move.w  #1,($FFAB7A).l
                movea.l (a2),a0
                move.w  $12(a2),8(a0)
                movea.l (a2),a0
                move.w  $14(a2),$A(a0)
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #unk_D0000,d0
                move.l  d0,$12(a3)
                move.b  #1,8(a2)
                clr.b   9(a2)
                clr.b   $B(a2)
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $28(a3),d0
                move.l  d0,-(sp)
                move.w  $26(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0DC0).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_ECC90:                              ; DATA XREF: RunUpdate_Showdown+2B2↑o
                cmpi.b  #1,9(a2)
                blt.w   loc_ED018
                cmpi.b  #2,9(a2)
                bne.s   loc_ECCCA
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #$1C0000,d0
                move.l  d0,$E(a3)
                move.w  $14(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #$190000,d0
                move.l  d0,$12(a3)

loc_ECCCA:                              ; CODE XREF: RunUpdate_Showdown+153C↑j
                cmpi.b  #1,$A(a2)
                bne.s   loc_ECCEA
                pea     (1).w
                pea     ($17).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.b   $A(a2)

loc_ECCEA:                              ; CODE XREF: RunUpdate_Showdown+156C↑j
                moveq   #0,d0
                move.w  ($FFAB78).l,d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_ECD08
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_ECD28
                moveq   #3,d1
                cmp.w   d1,d0
                beq.s   loc_ECD4A
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_ECD08:                              ; CODE XREF: RunUpdate_Showdown+1592↑j
                pea     (1).w
                pea     (off_18).w

loc_ECD10:                              ; CODE XREF: RunUpdate_Showdown+15E4↓j
                                        ; RunUpdate_Showdown+169E↓j ...
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.w   ($FFAB78).l
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_ECD28:                              ; CODE XREF: RunUpdate_Showdown+1598↑j
                move.b  #1,9(a2)
                move.b  #2,$C(a3)
                move.l  #$FFF90000,$1E(a3)
                clr.l   $22(a3)
                pea     (1).w
                pea     ($1F).w
                bra.s   loc_ECD10
; ---------------------------------------------------------------------------

loc_ECD4A:                              ; CODE XREF: RunUpdate_Showdown+159E↑j
                clr.b   $C(a3)
                pea     (1).w
                pea     ($1D).w

loc_ECD56:                              ; CODE XREF: RunUpdate_Showdown+16D2↓j
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (1).w
                pea     (off_1C).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                clr.b   9(a2)
                clr.w   ($FFAB78).l
                bra.w   loc_EC25A
; ---------------------------------------------------------------------------

loc_ECD82:                              ; DATA XREF: RunUpdate_Showdown+2BE↑o
                cmpi.b  #1,9(a2)
                blt.w   loc_ED018
                cmpi.b  #2,9(a2)
                bne.s   loc_ECDBC
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #$1D0000,d0
                move.l  d0,$E(a3)
                move.w  $14(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #$190000,d0
                move.l  d0,$12(a3)

loc_ECDBC:                              ; CODE XREF: RunUpdate_Showdown+162E↑j
                cmpi.b  #1,$A(a2)
                bne.s   loc_ECDDC
                pea     (1).w
                pea     ($19).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.b   $A(a2)

loc_ECDDC:                              ; CODE XREF: RunUpdate_Showdown+165E↑j
                moveq   #0,d0
                move.w  ($FFAB78).l,d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_ECDFA
                moveq   #2,d1
                cmp.w   d1,d0

loc_ECDEE:                              ; DATA XREF: ROM:000117E8↑o
                beq.s   loc_ECE06
                moveq   #3,d1
                cmp.w   d1,d0
                beq.s   loc_ECE2A
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_ECDFA:                              ; CODE XREF: RunUpdate_Showdown+1684↑j
                pea     (1).w

loc_ECDFE:                              ; DATA XREF: ROM:off_FF00↑o
                                        ; ROM:00010A40↑o ...
                pea     ($1A).w
                bra.w   loc_ECD10
; ---------------------------------------------------------------------------

loc_ECE06:                              ; CODE XREF: RunUpdate_Showdown:loc_ECDEE↑j
                move.b  #1,9(a2)
                move.b  #2,$C(a3)
                move.l  #unk_70000,$1E(a3)
                clr.l   $22(a3)
                pea     (1).w
                pea     (off_20).w
                bra.w   loc_ECD10
; ---------------------------------------------------------------------------

loc_ECE2A:                              ; CODE XREF: RunUpdate_Showdown+1690↑j
                clr.b   $C(a3)
                pea     (1).w
                pea     ($1E).w
                bra.w   loc_ECD56
; ---------------------------------------------------------------------------

loc_ECE3A:                              ; DATA XREF: RunUpdate_Showdown+2F2↑o
                move.l  a2,-(sp)
                bsr.w   Showdown_UpdateUnknownObject
                bra.w   loc_EC166
; ---------------------------------------------------------------------------

loc_ECE44:                              ; DATA XREF: RunUpdate_Showdown+2F6↑o
                move.l  a2,-(sp)
                bsr.w   Showdown_OnCollisionWithObject_question
                bra.w   loc_EC166
; ---------------------------------------------------------------------------

loc_ECE4E:                              ; DATA XREF: RunUpdate_Showdown+2D6↑o
                cmpi.b  #1,9(a2)
                bne.w   loc_ED018
                move.b  $A(a2),d0
                ext.w   d0
                ext.l   d0
                tst.w   d0
                beq.s   loc_ECE78
                moveq   #1,d1
                cmp.w   d1,d0
                beq.w   loc_ECEF4
                moveq   #2,d1
                cmp.w   d1,d0
                beq.w   loc_ECF16
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_ECE78:                              ; CODE XREF: RunUpdate_Showdown+16FE↑j
                movea.l $22(a2),a0
                move.w  8(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #byte_20000,d0
                move.l  d0,$E(a3)
                movea.l $22(a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #$190000,d0
                move.l  d0,$12(a3)
                clr.l   $22(a3)
                clr.l   $1E(a3)
                move.b  $B(a2),d0
                addq.b  #1,$B(a2)
                cmpi.b  #5,d0
                blt.w   loc_ED018
                move.b  #2,$C(a3)
                movea.l (a2),a0
                subq.w  #1,8(a0)
                movea.l $22(a2),a0
                subq.w  #1,8(a0)

loc_ECED4:                              ; CODE XREF: RunUpdate_Showdown+185C↓j
                cmpi.b  #$32,$B(a2) ; '2'
                bne.w   loc_ED018
                clr.b   $B(a2)
                move.b  #1,$A(a2)
                pea     (1).w
                pea     ($26).w
                bra.w   loc_ED00A
; ---------------------------------------------------------------------------

loc_ECEF4:                              ; CODE XREF: RunUpdate_Showdown+1704↑j
                                        ; RunUpdate_Showdown+17F0↓j
                clr.b   $C(a3)
                move.b  $B(a2),d0
                addq.b  #1,$B(a2)
                cmpi.b  #$A,d0
                bne.w   loc_ED018
                clr.b   $B(a2)
                move.b  #2,$A(a2)
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_ECF16:                              ; CODE XREF: RunUpdate_Showdown+170C↑j
                move.w  $C(a2),d0
                subq.w  #1,$C(a2)
                tst.w   d0
                bne.w   loc_ED018
                clr.w   $C(a2)
                movea.l (a2),a0
                addq.w  #1,8(a0)
                movea.l $22(a2),a0
                addq.w  #1,8(a0)
                bra.w   loc_ECFE2
; ---------------------------------------------------------------------------

loc_ECF3A:                              ; DATA XREF: RunUpdate_Showdown+2DA↑o
                cmpi.b  #1,9(a2)
                bne.w   loc_ED018
                move.b  $A(a2),d0
                ext.w   d0
                ext.l   d0
                tst.w   d0
                beq.s   loc_ECF60
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_ECEF4
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_ECFC4
                bra.w   loc_ED018
; ---------------------------------------------------------------------------

loc_ECF60:                              ; CODE XREF: RunUpdate_Showdown+17EA↑j
                movea.l $22(a2),a0
                move.w  8(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #byte_20000,d0
                move.l  d0,$E(a3)
                movea.l $22(a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #$190000,d0
                move.l  d0,$12(a3)
                clr.l   $22(a3)
                clr.l   $1E(a3)
                move.b  $B(a2),d0
                addq.b  #1,$B(a2)
                cmpi.b  #5,d0
                blt.s   loc_ED018
                move.w  #1,$C(a2)
                move.b  #2,$C(a3)
                movea.l (a2),a0
                addq.w  #1,8(a0)
                movea.l $22(a2),a0
                addq.w  #1,8(a0)
                bra.w   loc_ECED4
; ---------------------------------------------------------------------------

loc_ECFC4:                              ; CODE XREF: RunUpdate_Showdown+17F6↑j
                move.w  $C(a2),d0
                subq.w  #1,$C(a2)
                tst.w   d0
                bne.s   loc_ED018
                clr.w   $C(a2)
                movea.l (a2),a0
                subq.w  #1,8(a0)
                movea.l $22(a2),a0
                subq.w  #1,8(a0)

loc_ECFE2:                              ; CODE XREF: RunUpdate_Showdown+17D2↑j
                move.b  $B(a2),d0
                addq.b  #1,$B(a2)
                cmpi.b  #$2C,d0 ; ','
                bne.s   loc_ED018
                clr.b   $B(a2)
                clr.b   $A(a2)
                clr.b   9(a2)
                move.b  #1,8(a2)
                pea     (1).w
                pea     ($25).w

loc_ED00A:                              ; CODE XREF: RunUpdate_Showdown+178C↑j
                move.l  $22(a2),-(sp)

loc_ED00E:                              ; CODE XREF: RunUpdate_Showdown+DC8↑j
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_ED018:                              ; CODE XREF: RunUpdate_Showdown+27C↑j
                                        ; RunUpdate_Showdown+308↑j ...
                addq.w  #1,d4

loc_ED01A:                              ; CODE XREF: RunUpdate_Showdown+244↑j
                cmp.w   d5,d4
                blt.w   loc_EB9AC
                movem.l (sp)+,d2-d5/a2-a5
                rts
; End of function RunUpdate_Showdown


; =============== S U B R O U T I N E =======================================


Level_InitialisePersistentVars_Showdown:                              ; CODE XREF: Application_StartLevelForCurrentPlayer:loc_D4126↑p
                movea.l #$FFAB78,a0
                move.w  #1,($FF5892).l
                clr.w   $4A(a0)
                move.w  #1,$4C(a0)
                clr.w   $4E(a0)
                rts
; End of function Level_InitialisePersistentVars_Showdown


; =============== S U B R O U T I N E =======================================


Showdown_OnEventTrigger:                              ; CODE XREF: RunCollisionAndLogic_Showdown+CA↓p
                                        ; RunCollisionAndLogic_Showdown+E0↓p

arg_0           =  4
arg_4           =  8
arg_8           =  $C
arg_C           =  $10

                movem.l d2-d3/a2-a5,-(sp)
                move.l  $18+arg_4(sp),d2
                move.l  $18+arg_8(sp),d3
                movea.l $18+arg_0(sp),a2
                movea.l $18+arg_C(sp),a4
                movea.l #Level_TriggerOSDMessage,a5
                tst.b   $A(a2)
                bne.s   loc_ED092
                move.b  8(a2),d0
                or.b    $2A(a2),d0
                or.b    $4C(a2),d0
                beq.s   loc_ED092
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #$FFAB78,a0
                move.w  #$1A4,(a0,d0.l)
                move.b  #1,$A(a2)
                pea     ($B).w
                jsr     (a5)
                addq.l  #4,sp

loc_ED092:                              ; CODE XREF: Showdown_OnEventTrigger+1E↑j
                                        ; Showdown_OnEventTrigger+2C↑j
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #$FFAB78,a0
                adda.l  d0,a0
                movea.l a0,a3
                cmpi.w  #1,(a0)
                bls.s   loc_ED0F8
                move.w  (a3),d0
                subq.w  #1,(a3)
                cmpi.w  #2,d0
                bne.s   loc_ED0C8
                move.b  #5,9(a2)
                cmpi.b  #4,($FF7844).l
                beq.s   loc_ED0F8
                pea     ($62).w
                bra.s   loc_ED0F4
; ---------------------------------------------------------------------------

loc_ED0C8:                              ; CODE XREF: Showdown_OnEventTrigger+6C↑j
                move.w  $12(a4),d0
                cmp.w   $14(a2),d0
                ble.s   loc_ED0F8
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #$FFAB78,a0
                cmpi.w  #$15E,(a0,d0.l)
                bcc.s   loc_ED0F8
                cmpi.b  #4,($FF7844).l
                beq.s   loc_ED0F8
                move.w  d3,d0
                move.l  d0,-(sp)

loc_ED0F4:                              ; CODE XREF: Showdown_OnEventTrigger+82↑j
                jsr     (a5)
                addq.l  #4,sp

loc_ED0F8:                              ; CODE XREF: Showdown_OnEventTrigger+62↑j
                                        ; Showdown_OnEventTrigger+7C↑j ...
                cmpi.b  #1,8(a2)
                bne.s   loc_ED13C
                tst.b   9(a2)
                bne.s   loc_ED13C
                cmpi.b  #1,$2A(a2)
                bne.s   loc_ED13C
                cmpi.b  #1,$4C(a2)
                bne.s   loc_ED13C
                move.w  #$50,($FFF1EA).l ; 'P'
                pea     (off_10).w
                jsr     (a5)
                addq.l  #4,sp
                move.b  #$F,9(a2)
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #$FFAB78,a0
                clr.w   (a0,d0.l)

loc_ED13C:                              ; CODE XREF: Showdown_OnEventTrigger+BA↑j
                                        ; Showdown_OnEventTrigger+C0↑j ...
                cmpi.b  #1,9(a2)
                ble.s   loc_ED19A
                move.b  9(a2),d0
                subq.b  #1,9(a2)
                cmpi.b  #2,d0
                bne.s   loc_ED19A
                clr.b   9(a2)
                clr.b   8(a2)
                clr.b   $2A(a2)
                clr.b   $4C(a2)
                pea     (2).w
                pea     ($12).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     (off_14).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     (off_14).w
                move.l  $44(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $24(sp),sp

loc_ED19A:                              ; CODE XREF: Showdown_OnEventTrigger+FE↑j
                                        ; Showdown_OnEventTrigger+10C↑j
                tst.b   8(a2)
                bne.s   loc_ED1B0
                tst.b   $2A(a2)
                bne.s   loc_ED1B0
                tst.b   $4C(a2)
                bne.s   loc_ED1B0
                clr.b   $A(a2)

loc_ED1B0:                              ; CODE XREF: Showdown_OnEventTrigger+15A↑j
                                        ; Showdown_OnEventTrigger+160↑j ...
                movem.l (sp)+,d2-d3/a2-a5
                rts
; End of function Showdown_OnEventTrigger


; =============== S U B R O U T I N E =======================================


sub_ED1B6:                              ; CODE XREF: RunCollisionAndLogic_Showdown+148↓p
                                        ; RunCollisionAndLogic_Showdown+16C↓p

arg_0           =  4
arg_4           =  8
arg_8           =  $C

                movem.l d2-d3/a2-a3,-(sp)
                move.l  $10+arg_4(sp),d2
                move.l  $10+arg_8(sp),d3
                movea.l $10+arg_0(sp),a2
                movea.l #AnimObj_PlayAnimation,a3
                cmpi.b  #1,8(a2)
                bne.s   loc_ED20C
                tst.b   9(a2)
                bne.s   loc_ED20C
                cmpi.b  #1,$2A(a2)
                bne.s   loc_ED20C
                cmpi.b  #1,$4C(a2)
                bne.s   loc_ED20C
                move.b  #1,9(a2)
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #$FFAB78,a0
                addq.w  #1,(a0,d0.l)
                move.w  d3,d0
                move.l  d0,-(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_ED20C:                              ; CODE XREF: sub_ED1B6+1C↑j
                                        ; sub_ED1B6+22↑j ...
                cmpi.b  #1,9(a2)
                ble.s   loc_ED282
                move.b  9(a2),d0
                subq.b  #1,9(a2)
                cmpi.b  #2,d0
                bne.s   loc_ED282
                clr.b   9(a2)
                cmpi.w  #$1D,d2
                bne.s   loc_ED246
                pea     (2).w
                pea     ($16).w
                move.l  (a2),-(sp)
                jsr     (a3)
                lea     $C(sp),sp
                pea     (2).w
                pea     (off_14).w
                bra.s   loc_ED25E
; ---------------------------------------------------------------------------

loc_ED246:                              ; CODE XREF: sub_ED1B6+74↑j
                pea     (2).w
                pea     (off_14).w
                move.l  (a2),-(sp)
                jsr     (a3)
                lea     $C(sp),sp
                pea     (2).w
                pea     ($16).w

loc_ED25E:                              ; CODE XREF: sub_ED1B6+8E↑j
                move.l  $22(a2),-(sp)
                jsr     (a3)
                pea     (2).w
                pea     ($16).w
                move.l  $44(a2),-(sp)
                jsr     (a3)
                lea     $18(sp),sp
                clr.b   8(a2)
                clr.b   $2A(a2)
                clr.b   $4C(a2)

loc_ED282:                              ; CODE XREF: sub_ED1B6+5C↑j
                                        ; sub_ED1B6+6A↑j
                movem.l (sp)+,d2-d3/a2-a3
                rts
; End of function sub_ED1B6


; =============== S U B R O U T I N E =======================================


sub_ED288:                              ; CODE XREF: RunCollisionAndLogic_Showdown+158↓p
                                        ; RunCollisionAndLogic_Showdown+178↓p

arg_0           =  4
arg_6           =  $A

                move.l  arg_0(sp),d1
                movea.l #$FF3FFC,a0
                lea     (a0,d1.w),a0
                movea.l a0,a1
                cmpi.b  #1,(a0)
                bne.s   locret_ED2C0
                clr.b   (a1)
                move.w  d1,($FF783E).l
                move.w  #$18,(s_global_timer_used_in_level_update).l
                move.w  arg_6(sp),d0
                ext.l   d0
                add.l   d0,d0
                movea.l #$FFAB78,a0
                addq.w  #1,(a0,d0.l)

locret_ED2C0:                           ; CODE XREF: sub_ED288+14↑j
                rts
; End of function sub_ED288


; =============== S U B R O U T I N E =======================================


Showdown_TriggerSwitch_CentreArea:                              ; CODE XREF: RunCollisionAndLogic_Showdown+F4↓p
                                        ; RunCollisionAndLogic_Showdown+10C↓p ...

arg_0           =  4
arg_4           =  8
arg_8           =  $C

                movem.l d2-d3/a2-a4,-(sp)
                move.l  $14+arg_4(sp),d2
                move.l  $14+arg_8(sp),d3
                movea.l $14+arg_0(sp),a2
                movea.l #$FFAB78,a4
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a3
                cmpi.w  #2,(a0)
                bne.s   loc_ED31A
                clr.b   8(a2)
                pea     (2).w
                pea     ($16).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.b   $2A(a2)
                pea     (2).w
                pea     ($16).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                clr.w   (a3)

loc_ED31A:                              ; CODE XREF: Showdown_TriggerSwitch_CentreArea+26↑j
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                tst.w   (a4,a0.l)
                bne.s   loc_ED352
                cmpi.b  #1,8(a2)
                bne.s   loc_ED352
                cmpi.b  #1,$2A(a2)
                bne.s   loc_ED352
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  #1,(a4,a0.l)
                move.w  d3,d0
                move.l  d0,-(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_ED352:                              ; CODE XREF: Showdown_TriggerSwitch_CentreArea+64↑j
                                        ; Showdown_TriggerSwitch_CentreArea+6C↑j ...
                movem.l (sp)+,d2-d3/a2-a4
                rts
; End of function Showdown_TriggerSwitch_CentreArea


; =============== S U B R O U T I N E =======================================


Showdown_ObjectUpdateUnknown:                              ; CODE XREF: RunCollisionAndLogic_Showdown+218↓p
                                        ; RunCollisionAndLogic_Showdown+220↓p

arg_0           =  4

                movem.l d2-d4/a2-a5,-(sp)
                move.l  $1C+arg_0(sp),d3
                movea.l #$FF3FFC,a5
                move.w  d3,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                addi.l  #$13CA,d0
                move.l  d0,d4
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a2
                tst.b   9(a2)
                ble.s   loc_ED3D2
                move.b  9(a2),d0
                subq.b  #1,9(a2)
                cmpi.b  #1,d0
                bne.s   loc_ED3D2
                movea.w d3,a0
                clr.b   (a5,a0.w)
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                movea.w d3,a0
                clr.b   1(a5,a0.w)
                move.l  a2,d0
                moveq   #$22,d1 ; '"'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                movea.w d3,a0
                clr.b   2(a5,a0.w)
                move.l  a2,d0
                moveq   #$44,d1 ; 'D'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                lea     $C(sp),sp

loc_ED3D2:                              ; CODE XREF: Showdown_ObjectUpdateUnknown+30↑j
                                        ; Showdown_ObjectUpdateUnknown+3E↑j
                move.w  d3,d2
                lea     (a5,d3.w),a0
                movea.l a0,a2
                move.w  d3,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #$FF8C16,a0
                adda.l  d0,a0
                movea.l a0,a3
                movea.l #$FF783E,a4
                bra.s   loc_ED438
; ---------------------------------------------------------------------------

loc_ED3F8:                              ; CODE XREF: Showdown_ObjectUpdateUnknown+EC↓j
                cmpi.b  #1,(a2)
                bne.s   loc_ED430
                clr.b   (a2)
                move.w  d2,(a4)
                move.w  #$18,(s_global_timer_used_in_level_update).l
                tst.l   (a3)
                bne.s   loc_ED424
                pea     (off_C0D60).l
                move.l  a3,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                pea     ($A).w
                bra.s   loc_ED428
; ---------------------------------------------------------------------------

loc_ED424:                              ; CODE XREF: Showdown_ObjectUpdateUnknown+B4↑j
                pea     ($55).w

loc_ED428:                              ; CODE XREF: Showdown_ObjectUpdateUnknown+CA↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_ED430:                              ; CODE XREF: Showdown_ObjectUpdateUnknown+A4↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                addq.l  #1,a2
                addq.w  #1,d2

loc_ED438:                              ; CODE XREF: Showdown_ObjectUpdateUnknown+9E↑j
                move.w  d2,d0
                ext.l   d0
                move.w  d3,d1
                ext.l   d1
                addq.l  #3,d1
                cmp.l   d1,d0
                blt.s   loc_ED3F8
                movea.l #s_game_object_array,a0
                lea     (a0,d4.l),a2
                tst.b   9(a2)
                bne.s   loc_ED478
                tst.l   (a2)
                beq.s   loc_ED478
                tst.l   $22(a2)
                beq.s   loc_ED478
                tst.l   $44(a2)
                beq.s   loc_ED478
                move.b  #$F,9(a2)
                pea     (9).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_ED478:                              ; CODE XREF: Showdown_ObjectUpdateUnknown+FC↑j
                                        ; Showdown_ObjectUpdateUnknown+100↑j ...
                movem.l (sp)+,d2-d4/a2-a5
                rts
; End of function Showdown_ObjectUpdateUnknown


; =============== S U B R O U T I N E =======================================


RunTrigger_ReadyToFry:                              ; CODE XREF: RunCollisionAndLogic_Showdown+22C↓p
                                        ; RunCollisionAndLogic_Showdown+238↓p

arg_0           =  4
arg_4           =  8

                movem.l d2-d3/a2,-(sp)
                move.l  $C+arg_4(sp),d2
                move.l  $C+arg_0(sp),d3
                movea.l #$FF3FFC,a0
                lea     (a0,d3.w),a0
                movea.l a0,a2
                tst.b   (a0)
                beq.s   loc_ED4C0
                clr.b   (a2)
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #$FFAB78,a0
                tst.w   (a0,d0.l)
                bne.s   loc_ED4C0
                jsr     RunTrigger_PlayerFallingIntoDanger
                pea     ($E).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_ED4C0:                              ; CODE XREF: RunTrigger_ReadyToFry+1A↑j
                                        ; RunTrigger_ReadyToFry+2E↑j
                movem.l (sp)+,d2-d3/a2
                rts
; End of function RunTrigger_ReadyToFry


; =============== S U B R O U T I N E =======================================


Level_CheckOSDTrigger:                              ; CODE XREF: RunCollisionAndLogic_Showdown+244↓p
                                        ; RunCollisionAndLogic_Showdown+250↓p ...

arg_0           =  4
arg_4           =  8

                movem.l d2-d3/a2,-(sp)
                move.l  $C+arg_0(sp),d2
                move.l  $C+arg_4(sp),d3
                movea.l #$FF3FFC,a0
                lea     (a0,d2.w),a0
                movea.l a0,a2
                cmpi.b  #1,(a0)
                bne.s   loc_ED500
                clr.b   (a2)
                move.w  d2,($FF783E).l
                move.w  #$18,(s_global_timer_used_in_level_update).l
                move.w  d3,d0
                move.l  d0,-(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_ED500:                              ; CODE XREF: Level_CheckOSDTrigger+1C↑j
                movem.l (sp)+,d2-d3/a2
                rts
; End of function Level_CheckOSDTrigger


; =============== S U B R O U T I N E =======================================


Level_CheckOSDTrigger_SafetyLids:                              ; CODE XREF: RunCollisionAndLogic_Showdown+2B4↓p
                                        ; RunCollisionAndLogic_Showdown+2C8↓p ...

arg_0           =  4
arg_4           =  8
arg_8           =  $C

                movem.l d2-d3/a2-a5,-(sp)
                move.l  $18+arg_8(sp),d2
                move.l  $18+arg_4(sp),d3
                movea.l $18+arg_0(sp),a2
                movea.l #Level_TriggerOSDMessage,a4
                movea.l #AnimObj_SetFlipXEnabled,a5
                movea.l #$FF3FFC,a0
                lea     (a0,d3.w),a0
                movea.l a0,a3
                cmpi.b  #1,(a0)
                bne.w   loc_ED5D2
                clr.b   (a3)
                move.w  d3,($FF783E).l
                move.w  #$18,(s_global_timer_used_in_level_update).l
                cmp.b   9(a2),d2
                ble.s   loc_ED592
                pea     (off_C0D60).l
                moveq   #0,d0
                move.b  $F(a2),d0
                move.b  9(a2),d1
                ext.w   d1
                ext.l   d1
                add.l   d1,d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                pea     (a0,d0.l)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                addq.b  #1,9(a2)
                cmpi.b  #3,d2
                bne.s   loc_ED58C
                pea     (off_14).w
                bra.s   loc_ED5CE
; ---------------------------------------------------------------------------

loc_ED58C:                              ; CODE XREF: Level_CheckOSDTrigger_SafetyLids+7E↑j
                pea     (off_8).w
                bra.s   loc_ED5CE
; ---------------------------------------------------------------------------

loc_ED592:                              ; CODE XREF: Level_CheckOSDTrigger_SafetyLids+44↑j
                clr.b   9(a2)
                move.l  a2,-(sp)
                jsr     (a5)
                move.l  a2,d0
                moveq   #$22,d1 ; '"'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     (a5)
                addq.l  #8,sp
                cmpi.b  #3,d2
                bne.s   loc_ED5C4
                move.l  a2,d0
                moveq   #$44,d1 ; 'D'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     (a5)
                addq.l  #4,sp
                addq.w  #1,($FFF1FC).l
                pea     ($13).w
                bra.s   loc_ED5CE
; ---------------------------------------------------------------------------

loc_ED5C4:                              ; CODE XREF: Level_CheckOSDTrigger_SafetyLids+A4↑j
                addq.w  #1,($FF5756).l
                pea     (7).w

loc_ED5CE:                              ; CODE XREF: Level_CheckOSDTrigger_SafetyLids+84↑j
                                        ; Level_CheckOSDTrigger_SafetyLids+8A↑j ...
                jsr     (a4)
                addq.l  #4,sp

loc_ED5D2:                              ; CODE XREF: Level_CheckOSDTrigger_SafetyLids+2C↑j
                movem.l (sp)+,d2-d3/a2-a5
                rts
; End of function Level_CheckOSDTrigger_SafetyLids
