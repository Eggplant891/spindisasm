; ---------------------------------------------------------------------------
; Bonus stage state, OSD messages, explosions, event handler, animation and ball physics
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


BonusStage_UnknownStateSetter:                              ; CODE XREF: RunUpdate_BonusStage+2374↓p
                movem.l a2-a4,-(sp)
                movea.l #$FF40C0,a3
                movea.l a3,a4
                lea     $88(a4),a4
                movea.l a3,a1
                addq.l  #8,a1
                movea.l #s_bonus_stage_things+$18,a0
                movea.l a0,a2
                movea.l (a0),a0
                cmpi.w  #$7D,$A(a0) ; '}'
                bge.s   loc_F6328
                move.w  #$2A,$A(a3) ; '*'
                move.w  #$2A,$8A(a3) ; '*'
                bra.s   loc_F634C
; ---------------------------------------------------------------------------

loc_F6328:                              ; CODE XREF: BonusStage_UnknownStateSetter+24↑j
                movea.l (a2),a0
                cmpi.w  #$AF,$A(a0)
                bge.s   loc_F6340
                move.w  #$2B,$A(a3) ; '+'
                move.w  #$2B,$8A(a3) ; '+'
                bra.s   loc_F634C
; ---------------------------------------------------------------------------

loc_F6340:                              ; CODE XREF: BonusStage_UnknownStateSetter+3C↑j
                move.w  #$2C,$A(a3) ; ','
                move.w  #$2C,$8A(a3) ; ','

loc_F634C:                              ; CODE XREF: BonusStage_UnknownStateSetter+32↑j
                                        ; BonusStage_UnknownStateSetter+4A↑j
                movea.l (a2),a0
                cmpi.w  #$5A,8(a0) ; 'Z'
                bge.s   loc_F6360
                move.w  #$20,(a1) ; ' '
                move.w  #$11E,(a4)
                bra.s   loc_F637C
; ---------------------------------------------------------------------------

loc_F6360:                              ; CODE XREF: BonusStage_UnknownStateSetter+60↑j
                movea.l (a2),a0
                cmpi.w  #$E6,8(a0)
                bge.s   loc_F6374
                move.w  #$21,(a1) ; '!'
                move.w  #$11F,(a4)
                bra.s   loc_F637C
; ---------------------------------------------------------------------------

loc_F6374:                              ; CODE XREF: BonusStage_UnknownStateSetter+74↑j
                move.w  #$22,(a1) ; '"'
                move.w  #$120,(a4)

loc_F637C:                              ; CODE XREF: BonusStage_UnknownStateSetter+6A↑j
                                        ; BonusStage_UnknownStateSetter+7E↑j
                movem.l (sp)+,a2-a4
                rts
; End of function BonusStage_UnknownStateSetter


; =============== S U B R O U T I N E =======================================


sub_F6382:                              ; CODE XREF: RunUpdate_BonusStage+3308↓p
                movem.l d2-d3/a2-a5,-(sp)
                movea.l #$FF5898,a3
                movea.l #$FF3CB2,a4
                movea.l #StartSound,a5
                move.w  (a3),d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #4,d1
                cmp.l   d1,d0
                bhi.s   loc_F6416
                add.l   d0,d0
                move.w  off_F63AE(pc,d0.l),d0
                jmp     off_F63AE(pc,d0.w)
; ---------------------------------------------------------------------------
off_F63AE:      dc.w loc_F63B8-*        ; DATA XREF: sub_F6382+24↑r
                                        ; sub_F6382:off_F63AE↓o ...
                dc.w loc_F63C8-off_F63AE
                dc.w loc_F640A-off_F63AE
                dc.w loc_F6412-off_F63AE
                dc.w loc_F6416-off_F63AE
; ---------------------------------------------------------------------------

loc_F63B8:                              ; DATA XREF: sub_F6382:off_F63AE↑o
                addq.w  #1,(a3)
                move.w  #4,(a4)

loc_F63BE:                              ; CODE XREF: sub_F6382+86↓j
                                        ; sub_F6382+8E↓j
                pea     ($79).w
                jsr     (a5)
                addq.l  #4,sp
                bra.s   loc_F6416
; ---------------------------------------------------------------------------

loc_F63C8:                              ; DATA XREF: sub_F6382+2E↑o
                addq.w  #1,(a3)
                clr.w   (a4)
                moveq   #0,d2
                movea.l #s_bonus_stage_things+$A,a2
                bra.s   loc_F6400
; ---------------------------------------------------------------------------

loc_F63D6:                              ; CODE XREF: sub_F6382+84↓j
                jsr     Util_rand
                move.w  d0,d3
                tst.w   d3
                bge.s   loc_F63EA
                move.l  #$FFFF0000,d0
                bra.s   loc_F63F0
; ---------------------------------------------------------------------------

loc_F63EA:                              ; CODE XREF: sub_F6382+5E↑j
                move.l  #off_10000,d0

loc_F63F0:                              ; CODE XREF: sub_F6382+66↑j
                move.w  d3,d1
                ext.l   d1
                lsl.l   #2,d1
                add.l   d1,d0
                add.l   d0,(a2)
                moveq   #$1C,d0
                adda.l  d0,a2
                addq.l  #1,d2

loc_F6400:                              ; CODE XREF: sub_F6382+52↑j
                cmp.l   (s_bonus_stage_ball_count).l,d2
                blt.s   loc_F63D6
                bra.s   loc_F63BE
; ---------------------------------------------------------------------------

loc_F640A:                              ; DATA XREF: sub_F6382+30↑o
                addq.w  #1,(a3)
                move.w  #$FFFC,(a4)
                bra.s   loc_F63BE
; ---------------------------------------------------------------------------

loc_F6412:                              ; DATA XREF: sub_F6382+32↑o
                addq.w  #1,(a3)
                clr.w   (a4)

loc_F6416:                              ; CODE XREF: sub_F6382+20↑j
                                        ; sub_F6382+44↑j
                                        ; DATA XREF: ...
                movem.l (sp)+,d2-d3/a2-a5
                rts
; End of function sub_F6382


; =============== S U B R O U T I N E =======================================


BonusStage_Multiball_UpdateScoreString:                              ; CODE XREF: OSD_RunAnimationUpdate+17A↑p
                                        ; BonusStage_OSD_Update_Queue+4C↓p

arg_0           =  4

                movem.l d2-d3/a2-a3,-(sp)
                movea.l $10+arg_0(sp),a3
                cmpi.w  #1,(s_OSD_first_line_mode).l
                bne.s   loc_F644C
                move.b  #$53,(a3) ; 'S'
                move.b  #$43,1(a3) ; 'C'
                move.b  #$4F,2(a3) ; 'O'
                move.b  #$52,3(a3) ; 'R'
                move.b  #$45,4(a3) ; 'E'
                bra.s   loc_F6468
; ---------------------------------------------------------------------------

loc_F644C:                              ; CODE XREF: BonusStage_Multiball_UpdateScoreString+10↑j
                move.b  #$42,(a3) ; 'B'
                move.b  #$4F,1(a3) ; 'O'
                move.b  #$4E,2(a3) ; 'N'
                move.b  #$55,3(a3) ; 'U'
                move.b  #$53,4(a3) ; 'S'

loc_F6468:                              ; CODE XREF: BonusStage_Multiball_UpdateScoreString+2E↑j
                clr.b   5(a3)
                pea     (2).w
                move.l  (s_bonus_stage_score).l,-(sp)
                move.l  a3,-(sp)
                jsr     Util_NumberValueToString
                lea     $C(sp),sp
                move.l  (s_bonus_stage_score).l,($FF5738).l
                cmpi.w  #3,(s_bonus_stage_round).l
                bne.s   loc_F64E6
                moveq   #$A,d2
                lea     (a3,d2.l),a2

loc_F649C:                              ; CODE XREF: BonusStage_Multiball_UpdateScoreString+8C↓j
                cmpi.b  #$20,(a2)+ ; ' '
                bne.s   loc_F64AA
                addq.l  #1,d2
                moveq   #$28,d0 ; '('
                cmp.l   d2,d0
                bgt.s   loc_F649C

loc_F64AA:                              ; CODE XREF: BonusStage_Multiball_UpdateScoreString+84↑j
                moveq   #0,d3
                lea     (a3,d2.l),a2
                bra.s   loc_F64C4
; ---------------------------------------------------------------------------

loc_F64B2:                              ; CODE XREF: BonusStage_Multiball_UpdateScoreString+B0↓j
                addq.l  #1,a2
                movea.l d2,a0
                addq.l  #1,d2
                move.b  (a3,a0.l),d0
                movea.l d3,a0
                addq.l  #1,d3
                move.b  d0,(a3,a0.l)

loc_F64C4:                              ; CODE XREF: BonusStage_Multiball_UpdateScoreString+94↑j
                tst.b   (a2)
                beq.s   loc_F64CE
                cmpi.b  #$20,(a2) ; ' '
                bne.s   loc_F64B2

loc_F64CE:                              ; CODE XREF: BonusStage_Multiball_UpdateScoreString+AA↑j
                moveq   #0,d2

loc_F64D0:                              ; CODE XREF: BonusStage_Multiball_UpdateScoreString+C4↓j
                movea.l d3,a0
                addq.l  #1,d3
                move.b  #$20,(a3,a0.l) ; ' '
                addq.l  #1,d2
                moveq   #$14,d0
                cmp.l   d2,d0
                bgt.s   loc_F64D0
                clr.b   (a3,d3.l)

loc_F64E6:                              ; CODE XREF: BonusStage_Multiball_UpdateScoreString+78↑j
                movem.l (sp)+,d2-d3/a2-a3
                rts
; End of function BonusStage_Multiball_UpdateScoreString


; =============== S U B R O U T I N E =======================================


BonusStage_OSD_Update_Queue:                              ; CODE XREF: RunOSDUpdate+C4↑p
                movem.l d2/a2,-(sp)
                clr.w   d2
                move.w  d2,d0
                move.w  d0,d1
                lsl.w   #3,d0
                add.w   d1,d0
                lsl.w   #3,d0
                movea.l #s_OSD_msg_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2

loc_F6508:                              ; CODE XREF: BonusStage_OSD_Update_Queue+AC↓j
                tst.l   (a2)
                bne.w   loc_F658E
                moveq   #4,d0
                move.l  d0,(a2)
                moveq   #3,d0
                move.l  d0,4(a2)
                clr.l   8(a2)
                clr.w   $C(a2)
                clr.w   $44(a2)
                clr.w   $46(a2)
                clr.w   $42(a2)
                clr.l   $E(a2)
                move.l  a2,d0
                moveq   #$12,d1
                add.l   d1,d0
                move.l  d0,-(sp)
                bsr.w   BonusStage_Multiball_UpdateScoreString
                clr.l   $3A(a2)
                move.l  a2,d0
                moveq   #$12,d1
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_strlen
                addq.l  #8,sp
                move.w  d0,$3E(a2)
                move.w  (s_OSD_msg_width_in_tiles).l,d0
                ext.l   d0
                move.w  $3E(a2),d1
                ext.l   d1
                sub.l   d1,d0
                asr.l   #1,d0
                move.w  d0,$40(a2)
                clr.w   ($FF9982).l
                clr.w   ($FF5734).l
                move.b  #1,(s_is_osd_message_in_progress).l
                move.w  d2,(s_OSD_current_msg_id).l
                moveq   #$FFFFFFFF,d0
                move.l  d0,($FF5738).l
                bra.s   loc_F659C
; ---------------------------------------------------------------------------

loc_F658E:                              ; CODE XREF: BonusStage_OSD_Update_Queue+1E↑j
                moveq   #$48,d0 ; 'H'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #3,d2
                blt.w   loc_F6508

loc_F659C:                              ; CODE XREF: BonusStage_OSD_Update_Queue+A0↑j
                movem.l (sp)+,d2/a2
                rts
; End of function BonusStage_OSD_Update_Queue


; =============== S U B R O U T I N E =======================================


StartMessage:                     ; CODE XREF: BonusStage_EventHandler+19A↓p
                                        ; BonusStage_EventHandler+B90↓p ...

pbsm_MessageNo  =  4

                movem.l d2/a2,-(sp)
                move.l  8+pbsm_MessageNo(sp),d2
                movea.l #OSD_QueueMessage,a2
                cmpi.w  #$C,d2
                bne.s   loc_F65C0
                tst.w   ($FF547C).l
                bne.w   loc_F6A08

loc_F65C0:                              ; CODE XREF: StartMessage+12↑j
                cmpi.w  #$12,($FFEE7A).l
                beq.w   loc_F6A08
                move.w  d2,($FFEE7A).l
                jsr     OSD_ClearMessageQueue
                pea     ($7A).w
                jsr     StartSound
                addq.l  #4,sp
                move.w  d2,d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #$32,d1 ; '2'
                cmp.l   d1,d0
                bhi.w   loc_F6A08
                add.l   d0,d0
                move.w  off_F65FC(pc,d0.l),d0
                jmp     off_F65FC(pc,d0.w)
; ---------------------------------------------------------------------------
off_F65FC:      dc.w loc_F6662-*        ; DATA XREF: StartMessage+52↑r
                                        ; StartMessage:off_F65FC↓o ...
                dc.w loc_F667E-off_F65FC
                dc.w loc_F6696-off_F65FC
                dc.w loc_F66B2-off_F65FC
                dc.w loc_F66D0-off_F65FC
                dc.w loc_F66EC-off_F65FC
                dc.w loc_F6706-off_F65FC
                dc.w loc_F671E-off_F65FC
                dc.w loc_F6734-off_F65FC
                dc.w loc_F674A-off_F65FC
                dc.w loc_F6768-off_F65FC
                dc.w loc_F6776-off_F65FC
                dc.w loc_F6790-off_F65FC
                dc.w loc_F67AA-off_F65FC
                dc.w loc_F67C4-off_F65FC
                dc.w loc_F67D8-off_F65FC
                dc.w loc_F67EC-off_F65FC
                dc.w loc_F6806-off_F65FC
                dc.w loc_F6818-off_F65FC
                dc.w loc_F682E-off_F65FC
                dc.w loc_F6842-off_F65FC
                dc.w loc_F6858-off_F65FC
                dc.w loc_F686C-off_F65FC
                dc.w loc_F6880-off_F65FC
                dc.w loc_F688A-off_F65FC
                dc.w loc_F6894-off_F65FC
                dc.w loc_F68AC-off_F65FC
                dc.w loc_F68C4-off_F65FC
                dc.w loc_F68CC-off_F65FC
                dc.w loc_F68D8-off_F65FC
                dc.w loc_F68E0-off_F65FC
                dc.w loc_F68F8-off_F65FC
                dc.w loc_F6900-off_F65FC
                dc.w loc_F6908-off_F65FC
                dc.w loc_F6912-off_F65FC
                dc.w loc_F692A-off_F65FC
                dc.w loc_F693E-off_F65FC
                dc.w loc_F6A08-off_F65FC
                dc.w loc_F6952-off_F65FC
                dc.w loc_F6960-off_F65FC
                dc.w loc_F696A-off_F65FC
                dc.w loc_F6974-off_F65FC
                dc.w loc_F6982-off_F65FC
                dc.w loc_F6992-off_F65FC
                dc.w loc_F69A2-off_F65FC
                dc.w loc_F69B4-off_F65FC
                dc.w loc_F69BC-off_F65FC
                dc.w loc_F69C4-off_F65FC
                dc.w loc_F69D8-off_F65FC
                dc.w loc_F69E0-off_F65FC
                dc.w loc_F69E8-off_F65FC
; ---------------------------------------------------------------------------

loc_F6662:                              ; DATA XREF: StartMessage:off_F65FC↑o
                pea     (aArrggg___).l  ; "  ARRGGG. . .                     "
                pea     (6).w
                pea     (off_78).w
                pea     (off_4).w

loc_F6674:                              ; CODE XREF: StartMessage+29C↓j
                clr.l   -(sp)

loc_F6676:                              ; CODE XREF: StartMessage+1EA↓j
                                        ; StartMessage+352↓j
                pea     (2).w
                bra.w   loc_F6A02
; ---------------------------------------------------------------------------

loc_F667E:                              ; DATA XREF: StartMessage+5C↑o
                pea     (aSonicJammin).l ; "     SONIC          JAMMIN'    "
                pea     (1).w
                pea     (off_78).w
                clr.l   -(sp)
                pea     (2).w
                bra.w   loc_F69FE
; ---------------------------------------------------------------------------

loc_F6696:                              ; DATA XREF: StartMessage+5E↑o
                pea     (aPumpItUp).l   ; "  PUMP IT UP                     "
                pea     (3).w
                pea     (off_78).w
                pea     (off_4).w
                clr.l   -(sp)

loc_F66AA:                              ; CODE XREF: StartMessage+204↓j
                                        ; StartMessage+260↓j ...
                pea     (1).w
                bra.w   loc_F6A02
; ---------------------------------------------------------------------------

loc_F66B2:                              ; DATA XREF: StartMessage+60↑o
                pea     (aJackpot).l    ; "   JACKPOT                       "
                pea     (off_4).w
                pea     (off_78).w
                pea     (3).w

loc_F66C4:                              ; CODE XREF: StartMessage+232↓j
                pea     (2).w

loc_F66C8:                              ; CODE XREF: StartMessage+17A↓j
                pea     (7).w
                bra.w   loc_F6A02
; ---------------------------------------------------------------------------

loc_F66D0:                              ; DATA XREF: StartMessage+62↑o
                pea     (aSlamminShot).l ; "   SLAMMIN'         SHOT      "
                pea     (6).w
                pea     (off_78).w
                clr.l   -(sp)
                pea     (1).w

loc_F66E4:                              ; CODE XREF: StartMessage+190↓j
                pea     (5).w
                bra.w   loc_F6A02
; ---------------------------------------------------------------------------

loc_F66EC:                              ; DATA XREF: StartMessage+64↑o
                pea     (aWayCoolMove).l ; "  WAY COOL         MOVE      "
                pea     (2).w

loc_F66F6:                              ; CODE XREF: StartMessage+3BA↓j
                pea     (off_78).w
                clr.l   -(sp)
                clr.l   -(sp)

loc_F66FE:                              ; CODE XREF: StartMessage+1A6↓j
                                        ; StartMessage+21E↓j ...
                pea     (3).w
                bra.w   loc_F6A02
; ---------------------------------------------------------------------------

loc_F6706:                              ; DATA XREF: StartMessage+66↑o
                pea     (aHipHopBounce).l ; "    HIP HOP        BOUNCE    "

loc_F670C:                              ; CODE XREF: StartMessage+3C4↓j
                pea     (6).w
                pea     (off_78).w
                pea     (6).w
                pea     (1).w
                bra.s   loc_F66C8
; ---------------------------------------------------------------------------

loc_F671E:                              ; DATA XREF: StartMessage+68↑o
                pea     (aInYourFace).l ; "    IN YOUR          FACE      "

loc_F6724:                              ; CODE XREF: StartMessage+3CE↓j
                pea     (off_4).w
                pea     (off_78).w
                pea     (6).w

loc_F6730:                              ; CODE XREF: StartMessage+40E↓j
                clr.l   -(sp)
                bra.s   loc_F66E4
; ---------------------------------------------------------------------------

loc_F6734:                              ; DATA XREF: StartMessage+6A↑o
                pea     (aHedgehogWild).l ; "  HEDGEHOG        WILD       "
                pea     (2).w

loc_F673E:                              ; CODE XREF: StartMessage+3DC↓j
                pea     (off_78).w
                clr.l   -(sp)
                pea     (2).w
                bra.s   loc_F66FE
; ---------------------------------------------------------------------------

loc_F674A:                              ; DATA XREF: StartMessage+6C↑o
                pea     (aSlamminItDown).l ; "   SLAMMIN'       IT DOWN    "
                pea     (3).w
                pea     (off_78).w
                pea     (6).w
                pea     (2).w

loc_F6760:                              ; CODE XREF: StartMessage+384↓j
                                        ; StartMessage+432↓j
                pea     (6).w
                bra.w   loc_F6A02
; ---------------------------------------------------------------------------

loc_F6768:                              ; DATA XREF: StartMessage+6E↑o
                pea     (aWeakMove).l   ; "  WEAK MOVE                     "
                pea     (3).w
                bra.w   loc_F69F2
; ---------------------------------------------------------------------------

loc_F6776:                              ; DATA XREF: StartMessage+70↑o
                pea     (aYouLose).l    ; "  YOU LOSE                       "
                pea     (5).w
                pea     (off_3C).w

loc_F6784:                              ; CODE XREF: StartMessage+272↓j
                pea     (off_4).w

loc_F6788:                              ; CODE XREF: StartMessage+398↓j
                pea     (1).w
                bra.w   loc_F6676
; ---------------------------------------------------------------------------

loc_F6790:                              ; DATA XREF: StartMessage+72↑o
                pea     (aWeakShot).l   ; "  WEAK SHOT                     "
                pea     (6).w
                pea     (off_78).w
                pea     (5).w
                pea     (2).w
                bra.w   loc_F66AA
; ---------------------------------------------------------------------------

loc_F67AA:                              ; DATA XREF: StartMessage+74↑o
                pea     (aHogWild).l    ; "   HOG WILD                       "
                pea     (5).w
                pea     (off_78).w
                pea     (off_4).w

loc_F67BC:                              ; CODE XREF: StartMessage+248↓j
                                        ; StartMessage+2B2↓j
                pea     (1).w
                bra.w   loc_F66FE
; ---------------------------------------------------------------------------

loc_F67C4:                              ; DATA XREF: StartMessage+76↑o
                pea     (aGrandSlam).l  ; "GRAND SLAM                     "

loc_F67CA:                              ; CODE XREF: StartMessage+2E4↓j
                pea     (6).w
                pea     (off_78).w
                clr.l   -(sp)
                bra.w   loc_F66C4
; ---------------------------------------------------------------------------

loc_F67D8:                              ; DATA XREF: StartMessage+78↑o
                pea     (aSadMoveHedgeho).l ; "  SAD MOVE,    HEDGEHOG  "

loc_F67DE:                              ; CODE XREF: StartMessage+2EE↓j
                pea     (off_4).w
                pea     (off_78).w
                pea     (3).w
                bra.s   loc_F67BC
; ---------------------------------------------------------------------------

loc_F67EC:                              ; DATA XREF: StartMessage+7A↑o
                pea     (aShakeIt).l    ; "   SHAKE IT                       "
                pea     (5).w
                pea     (off_78).w
                pea     (off_4).w

loc_F67FE:                              ; CODE XREF: StartMessage+2C8↓j
                                        ; StartMessage+3AC↓j
                pea     (1).w
                bra.w   loc_F66AA
; ---------------------------------------------------------------------------

loc_F6806:                              ; DATA XREF: StartMessage+7C↑o
                pea     (aTilt).l       ; "       TILT                          "
                pea     (6).w
                pea     (dword_2EE0).w
                bra.w   loc_F6784
; ---------------------------------------------------------------------------

loc_F6818:                              ; DATA XREF: StartMessage+7E↑o
                pea     (aReady?).l     ; "    READY?                        "
                pea     (1).w
                pea     (off_50).w

loc_F6826:                              ; CODE XREF: StartMessage+3EC↓j
                                        ; StartMessage+3FC↓j
                clr.l   -(sp)

loc_F6828:                              ; CODE XREF: StartMessage+2DC↓j
                clr.l   -(sp)
                bra.w   loc_F69FE
; ---------------------------------------------------------------------------

loc_F682E:                              ; DATA XREF: StartMessage+80↑o
                pea     (aGo).l         ; "       GO!                            "
                pea     (1).w
                pea     ($1E).w
                clr.l   -(sp)
                bra.w   loc_F6674
; ---------------------------------------------------------------------------

loc_F6842:                              ; DATA XREF: StartMessage+82↑o
                pea     (aHaHaHa).l     ; "   HA HA HA                       "
                pea     (6).w
                pea     (off_78).w
                pea     (5).w
                bra.w   loc_F67BC
; ---------------------------------------------------------------------------

loc_F6858:                              ; DATA XREF: StartMessage+84↑o
                pea     (aTooBadHog).l  ; "TOO BAD HOG                    "
                pea     (6).w
                pea     (off_78).w
                pea     (5).w
                bra.s   loc_F67FE
; ---------------------------------------------------------------------------

loc_F686C:                              ; DATA XREF: StartMessage+86↑o
                pea     (aSonicVictory).l ; "     SONIC         VICTORY    "
                pea     (6).w
                pea     (off_78).w
                pea     (5).w
                bra.s   loc_F6828
; ---------------------------------------------------------------------------

loc_F6880:                              ; DATA XREF: StartMessage+88↑o
                pea     (aGoSonic).l    ; "   GO SONIC                       "
                bra.w   loc_F67CA
; ---------------------------------------------------------------------------

loc_F688A:                              ; DATA XREF: StartMessage+8A↑o
                pea     (aExtraBall_0).l ; " EXTRA BALL                    "
                bra.w   loc_F67DE
; ---------------------------------------------------------------------------

loc_F6894:                              ; DATA XREF: StartMessage+8C↑o
                pea     (aRoboSmile).l  ; " ROBO SMILE                     "

loc_F689A:                              ; CODE XREF: StartMessage+328↓j
                                        ; StartMessage+33C↓j ...
                pea     (off_4).w

loc_F689E:                              ; CODE XREF: StartMessage+334↓j
                                        ; StartMessage+36E↓j
                pea     (off_78).w
                clr.l   -(sp)
                pea     (off_4).w
                bra.w   loc_F66FE
; ---------------------------------------------------------------------------

loc_F68AC:                              ; DATA XREF: StartMessage+8E↑o
                pea     (aBustTeeth).l  ; "BUST TEETH                     "
                pea     (off_4).w
                pea     (off_78).w
                clr.l   -(sp)
                pea     (off_4).w
                bra.w   loc_F66AA
; ---------------------------------------------------------------------------

loc_F68C4:                              ; DATA XREF: StartMessage+90↑o
                pea     (aTheMarch).l   ; " THE MARCH                      "
                bra.s   loc_F689A
; ---------------------------------------------------------------------------

loc_F68CC:                              ; DATA XREF: StartMessage+92↑o
                pea     (aOpenIt).l     ; "OPEN IT                    "
                pea     (6).w
                bra.s   loc_F689E
; ---------------------------------------------------------------------------

loc_F68D8:                              ; DATA XREF: StartMessage+94↑o
                pea     (aTrappedAlive).l ; "   TRAPPED         ALIVE     "
                bra.s   loc_F689A
; ---------------------------------------------------------------------------

loc_F68E0:                              ; DATA XREF: StartMessage+96↑o
                pea     (aFreeThem).l   ; " FREE THEM                      "
                pea     (6).w
                pea     (off_78).w
                clr.l   -(sp)
                pea     (off_4).w
                bra.w   loc_F6676
; ---------------------------------------------------------------------------

loc_F68F8:                              ; DATA XREF: StartMessage+98↑o
                pea     (aCluckerSDefens).l ; " CLUCKER'S     DEFENSE   "
                bra.s   loc_F689A
; ---------------------------------------------------------------------------

loc_F6900:                              ; DATA XREF: StartMessage+9A↑o
                pea     (aNailTheCrab).l ; "   NAIL THE         CRAB      "
                bra.s   loc_F689A
; ---------------------------------------------------------------------------

loc_F6908:                              ; DATA XREF: StartMessage+9C↑o
                pea     (aAlmost).l     ; "ALMOST                    "
                clr.l   -(sp)
                bra.s   loc_F689E
; ---------------------------------------------------------------------------

loc_F6912:                              ; DATA XREF: StartMessage+9E↑o
                pea     (aFreedom).l    ; "FREEDOM!                    "
                pea     (6).w
                pea     (off_78).w
                clr.l   -(sp)
                pea     (1).w
                bra.w   loc_F6760
; ---------------------------------------------------------------------------

loc_F692A:                              ; DATA XREF: StartMessage+A0↑o
                pea     (aHeadache).l   ; "HEADACHE!                    "
                pea     (6).w
                pea     (off_78).w
                clr.l   -(sp)
                bra.w   loc_F6788
; ---------------------------------------------------------------------------

loc_F693E:                              ; DATA XREF: StartMessage+A2↑o
                pea     (aRobotnikDethro).l ; "  ROBOTNIK    DETHRONED "
                pea     (6).w
                pea     (off_78).w
                clr.l   -(sp)
                bra.w   loc_F67FE
; ---------------------------------------------------------------------------

loc_F6952:                              ; DATA XREF: StartMessage+A6↑o
                pea     (aNailed).l     ; "NAILED!                    "
                pea     (1).w
                bra.w   loc_F66F6
; ---------------------------------------------------------------------------

loc_F6960:                              ; DATA XREF: StartMessage+A8↑o
                pea     (aScoreMove).l  ; "SCORE MOVE                     "
                bra.w   loc_F670C
; ---------------------------------------------------------------------------

loc_F696A:                              ; DATA XREF: StartMessage+AA↑o
                pea     (aFaced).l      ; "FACED!!!                    "
                bra.w   loc_F6724
; ---------------------------------------------------------------------------

loc_F6974:                              ; DATA XREF: StartMessage+AC↑o
                pea     (aHogPower).l   ; "HOG POWER                    "
                pea     (1).w
                bra.w   loc_F673E
; ---------------------------------------------------------------------------

loc_F6982:                              ; DATA XREF: StartMessage+AE↑o
                pea     (aPaused).l     ; "PAUSED                    "
                clr.l   -(sp)
                pea     (off_78).w
                bra.w   loc_F6826
; ---------------------------------------------------------------------------

loc_F6992:                              ; DATA XREF: StartMessage+B0↑o
                pea     (unk_BF6C6).l
                clr.l   -(sp)
                pea     ($A).w
                bra.w   loc_F6826
; ---------------------------------------------------------------------------

loc_F69A2:                              ; DATA XREF: StartMessage+B2↑o
                pea     (aBonusStage).l ; "     BONUS          STAGE     "

loc_F69A8:                              ; CODE XREF: StartMessage+418↓j
                                        ; StartMessage+420↓j
                clr.l   -(sp)
                pea     (off_3C).w
                clr.l   -(sp)
                bra.w   loc_F6730
; ---------------------------------------------------------------------------

loc_F69B4:                              ; DATA XREF: StartMessage+B4↑o
                pea     (aBonus).l      ; "BONUS                    "
                bra.s   loc_F69A8
; ---------------------------------------------------------------------------

loc_F69BC:                              ; DATA XREF: StartMessage+B6↑o
                pea     (aMultiBallStage).l ; " MULTI BALL      STAGE     "
                bra.s   loc_F69A8
; ---------------------------------------------------------------------------

loc_F69C4:                              ; DATA XREF: StartMessage+B8↑o
                pea     (aBall1).l      ; "BALL 1                    "

loc_F69CA:                              ; CODE XREF: StartMessage+43C↓j
                                        ; StartMessage+444↓j
                clr.l   -(sp)
                pea     (off_3C).w
                clr.l   -(sp)
                clr.l   -(sp)
                bra.w   loc_F6760
; ---------------------------------------------------------------------------

loc_F69D8:                              ; DATA XREF: StartMessage+BA↑o
                pea     (aBall2).l      ; "BALL 2                    "
                bra.s   loc_F69CA
; ---------------------------------------------------------------------------

loc_F69E0:                              ; DATA XREF: StartMessage+BC↑o
                pea     (aBall3).l      ; "BALL 3                    "
                bra.s   loc_F69CA
; ---------------------------------------------------------------------------

loc_F69E8:                              ; DATA XREF: StartMessage+BE↑o
                pea     (aRisingJackpot).l ; "  RISING        JACKPOT"
                pea     (6).w

loc_F69F2:                              ; CODE XREF: StartMessage+1D0↑j
                pea     (off_78).w
                pea     (off_4).w
                pea     (1).w

loc_F69FE:                              ; CODE XREF: StartMessage+F0↑j
                                        ; StartMessage+288↑j
                pea     (off_4).w

loc_F6A02:                              ; CODE XREF: StartMessage+D8↑j
                                        ; StartMessage+10C↑j ...
                jsr     (a2)
                lea     $18(sp),sp

loc_F6A08:                              ; CODE XREF: StartMessage+1A↑j
                                        ; StartMessage+26↑j ...
                movem.l (sp)+,d2/a2
                rts
; End of function StartMessage


; =============== S U B R O U T I N E =======================================


sub_F6A0E:                              ; CODE XREF: StartExplosion+C↓p
                                        ; sub_F6ACA+C↓p ...
                movem.l d2-d3,-(sp)
                move.w  #$1F4,d3
                clr.w   d2
                move.w  d2,d0
                add.w   d0,d0
                movea.l #$FFF2B8,a0
                lea     (a0,d0.w),a0
                movea.l a0,a1

loc_F6A28:                              ; CODE XREF: sub_F6A0E+32↓j
                tst.w   (a1)
                bne.s   loc_F6A30
                move.w  d2,d0
                bra.s   loc_F6A44
; ---------------------------------------------------------------------------

loc_F6A30:                              ; CODE XREF: sub_F6A0E+1C↑j
                cmp.w   (a1),d3
                ble.s   loc_F6A38
                move.w  (a1),d3
                move.w  d2,d1

loc_F6A38:                              ; CODE XREF: sub_F6A0E+24↑j
                addq.l  #2,a1
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_F6A28
                move.w  d1,d0

loc_F6A44:                              ; CODE XREF: sub_F6A0E+20↑j
                ext.l   d0
                movem.l (sp)+,d2-d3
                rts
; End of function sub_F6A0E


; =============== S U B R O U T I N E =======================================


BonusStage_AnimateObjectSub_question:                              ; CODE XREF: BonusStage_AnimateObject_Question+8↓p
                moveq   #0,d1
                movea.l #$FFF2B8,a0

loc_F6A54:                              ; CODE XREF: BonusStage_AnimateObjectSub_question+16↓j
                tst.w   (a0)
                beq.s   loc_F6A5A
                subq.w  #1,(a0)

loc_F6A5A:                              ; CODE XREF: BonusStage_AnimateObjectSub_question+A↑j
                addq.l  #2,a0
                addq.l  #1,d1
                moveq   #5,d0
                cmp.l   d1,d0
                bgt.s   loc_F6A54
                rts
; End of function BonusStage_AnimateObjectSub_question


; =============== S U B R O U T I N E =======================================


StartExplosion:                              ; CODE XREF: BonusStage_EventHandler+17A↓p
                                        ; CheckRobotnikCollision+248↓p ...

arg_0           =  4
arg_4           =  8

                movem.l d2-d4/a2,-(sp)
                move.l  $10+arg_4(sp),d3
                move.l  $10+arg_0(sp),d4
                bsr.w   sub_F6A0E
                move.l  d0,d2
                add.w   d0,d0
                movea.l #$FFF2B8,a0
                move.w  #$15,(a0,d0.w)
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  d2,d1
                lsl.w   #5,d1
                movea.l #$FFF218,a0
                lea     (a0,d1.w),a0
                movea.l a0,a2
                move.w  d0,$E(a0)
                move.l  #off_C8EEC,$14(a2)
                move.w  d4,8(a2)
                move.w  d3,$A(a2)
                clr.w   $10(a2)
                clr.w   $12(a2)
                move.l  #off_D2E94,$18(a2)
                movem.l (sp)+,d2-d4/a2
                rts
; End of function StartExplosion


; =============== S U B R O U T I N E =======================================


sub_F6ACA:

arg_0           =  4
arg_4           =  8

                movem.l d2-d4/a2,-(sp)
                move.l  $10+arg_4(sp),d3
                move.l  $10+arg_0(sp),d4
                bsr.w   sub_F6A0E
                move.l  d0,d2
                add.w   d0,d0
                movea.l #$FFF2B8,a0
                move.w  #7,(a0,d0.w)
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  d2,d1
                lsl.w   #5,d1
                movea.l #$FFF218,a0
                lea     (a0,d1.w),a0
                movea.l a0,a2
                move.w  d0,$E(a0)
                move.l  #off_C8EEC,$14(a2)
                move.w  d4,8(a2)
                move.w  d3,$A(a2)
                clr.w   $10(a2)
                clr.w   $12(a2)
                move.l  #off_D2EE4,$18(a2)
                movem.l (sp)+,d2-d4/a2
                rts
; End of function sub_F6ACA


; =============== S U B R O U T I N E =======================================


StartSmallExplosion:                              ; CODE XREF: CheckCluckCollisions+20C↓p
                                        ; CheckThumperCollision+1F6↓p ...

arg_0           =  4
arg_4           =  8

                movem.l d2-d4/a2,-(sp)
                move.l  $10+arg_4(sp),d3
                move.l  $10+arg_0(sp),d4
                bsr.w   sub_F6A0E
                move.l  d0,d2
                add.w   d0,d0
                movea.l #$FFF2B8,a0
                move.w  #9,(a0,d0.w)
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  d2,d1
                lsl.w   #5,d1
                movea.l #$FFF218,a0
                lea     (a0,d1.w),a0
                movea.l a0,a2
                move.w  d0,$E(a0)
                move.l  #off_C8EEC,$14(a2)
                move.w  d4,8(a2)
                move.w  d3,$A(a2)
                clr.w   $10(a2)
                clr.w   $12(a2)
                move.l  #off_D2F34,$18(a2)
                movem.l (sp)+,d2-d4/a2
                rts
; End of function StartSmallExplosion


; =============== S U B R O U T I N E =======================================


sub_F6B92:                              ; CODE XREF: RunUpdate_BonusStage+282A↓p

arg_0           =  4
arg_4           =  8

                movem.l d2-d4/a2,-(sp)
                move.l  $10+arg_4(sp),d3
                move.l  $10+arg_0(sp),d4
                bsr.w   sub_F6A0E
                move.l  d0,d2
                add.w   d0,d0
                movea.l #$FFF2B8,a0
                move.w  #$C,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d2,d1
                lsl.w   #5,d1
                movea.l #$FFF218,a0
                lea     (a0,d1.w),a0
                movea.l a0,a2
                move.w  d0,$E(a0)
                move.l  #off_CB08C,$14(a2)
                move.w  d4,8(a2)
                move.w  d3,$A(a2)
                clr.w   $10(a2)
                clr.w   $12(a2)
                move.l  #off_D2F5C,$18(a2)
                movem.l (sp)+,d2-d4/a2
                rts
; End of function sub_F6B92


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

BonusStage_EventHandler:                              ; CODE XREF: sub_F780E+3A↓p
                                        ; sub_F785A+34↓p ...

var_18          = -$18
arg_3           =  $B
arg_4           =  $C

                link    a6,#0
                movem.l d2-d3/a2-a5,-(sp)
                movea.l arg_4(a6),a2
                movea.l #s_bonus_stage_robo_parts,a5
                move.b  arg_3(a6),d0
                ext.w   d0
                ext.l   d0
                moveq   #$22,d1 ; '"'
                cmp.l   d1,d0
                bhi.w   loc_F7804
                add.l   d0,d0
                move.w  off_F6C22(pc,d0.l),d0
                jmp     off_F6C22(pc,d0.w)
; ---------------------------------------------------------------------------
off_F6C22:      dc.w loc_F7804-*        ; DATA XREF: BonusStage_EventHandler+24↑r
                                        ; BonusStage_EventHandler:off_F6C22↓o ...
                dc.w loc_F6C68-off_F6C22
                dc.w loc_F6C74-off_F6C22
                dc.w loc_F6D0C-off_F6C22
                dc.w loc_F6D18-off_F6C22
                dc.w loc_F6D7A-off_F6C22
                dc.w loc_F6D8C-off_F6C22
                dc.w loc_F6DA0-off_F6C22
                dc.w loc_F6D98-off_F6C22
                dc.w loc_F6E18-off_F6C22
                dc.w loc_F6E10-off_F6C22
                dc.w loc_F6E3E-off_F6C22
                dc.w loc_F6E46-off_F6C22
                dc.w loc_F6E50-off_F6C22
                dc.w loc_F6E5A-off_F6C22
                dc.w loc_F6E64-off_F6C22
                dc.w loc_F6E64-off_F6C22
                dc.w loc_F6E64-off_F6C22
                dc.w loc_F6E64-off_F6C22
                dc.w loc_F6E64-off_F6C22
                dc.w loc_F6E84-off_F6C22
                dc.w loc_F6E8E-off_F6C22
                dc.w loc_F6E98-off_F6C22
                dc.w loc_F6EA4-off_F6C22
                dc.w loc_F6EB0-off_F6C22
                dc.w loc_F6EC0-off_F6C22
                dc.w loc_F6F08-off_F6C22
                dc.w loc_F76FE-off_F6C22
                dc.w loc_F7746-off_F6C22
                dc.w loc_F7804-off_F6C22
                dc.w loc_F7804-off_F6C22
                dc.w loc_F7804-off_F6C22
                dc.w loc_F776C-off_F6C22
                dc.w loc_F77E8-off_F6C22
                dc.w loc_F77F0-off_F6C22
; ---------------------------------------------------------------------------

loc_F6C68:                              ; DATA XREF: BonusStage_EventHandler+2E↑o
                move.w  #$800,d0
                eor.w   d0,$E(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6C74:                              ; CODE XREF: BonusStage_EventHandler+1DC↓j
                                        ; BonusStage_EventHandler+20E↓j
                                        ; DATA XREF: ...
                tst.l   (a2)
                beq.s   loc_F6C80
                movea.l (a2),a0
                move.l  4(a2),4(a0)

loc_F6C80:                              ; CODE XREF: BonusStage_EventHandler+80↑j
                tst.l   4(a2)
                beq.s   loc_F6C8E
                movea.l 4(a2),a0
                move.l  (a2),(a0)
                bra.s   loc_F6CA6
; ---------------------------------------------------------------------------

loc_F6C8E:                              ; CODE XREF: BonusStage_EventHandler+8E↑j
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$18,a0
                move.l  (a2),(a0,d0.w)

loc_F6CA6:                              ; CODE XREF: BonusStage_EventHandler+96↑j
                clr.l   (a2)
                clr.l   4(a2)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$18,a0
                move.l  (a0,d0.w),d0
                move.l  a5,d1
                addi.l  #$80,d1
                cmp.l   d1,d0
                bne.w   loc_F7804
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$12,a0
                move.w  #9,(a0,d0.w)
                pea     (off_D2390).l
                move.l  a5,d0
                addi.l  #$80,d0
                move.l  d0,-(sp)
                jsr     BeginAnimation(pc)
                nop
                addq.l  #8,sp
                pea     ($6B).w
                bra.w   loc_F77FE
; ---------------------------------------------------------------------------

loc_F6D0C:                              ; DATA XREF: BonusStage_EventHandler+32↑o
                move.w  #1,($FF547C).l
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6D18:                              ; DATA XREF: BonusStage_EventHandler+34↑o
                pea     ($5C).w
                jsr     StartSound
                addq.l  #4,sp
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                add.w   $8A(a5),d0
                add.l   (sp)+,d0
                addi.w  #$67,d0 ; 'g'
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                add.w   $88(a5),d0

loc_F6D68:                              ; CODE XREF: BonusStage_EventHandler+30E↓j
                                        ; BonusStage_EventHandler+B4C↓j
                add.l   (sp)+,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   StartExplosion

loc_F6D74:                              ; CODE XREF: BonusStage_EventHandler+BEE↓j
                addq.l  #8,sp
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6D7A:                              ; DATA XREF: BonusStage_EventHandler+36↑o
                addi.l  #unk_493E0,(s_bonus_stage_score).l
                pea     ($2F).w
                bra.w   loc_F77FE
; ---------------------------------------------------------------------------

loc_F6D8C:                              ; DATA XREF: BonusStage_EventHandler+38↑o
                pea     (off_24).w
                bsr.w   StartMessage
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6D98:                              ; DATA XREF: BonusStage_EventHandler+3C↑o
                move.w  #$800,d0
                eor.w   d0,$E(a2)

loc_F6DA0:                              ; CODE XREF: BonusStage_EventHandler+256↓j
                                        ; DATA XREF: BonusStage_EventHandler+3A↑o
                cmpa.l  a5,a2
                bne.s   loc_F6DD6
                move.w  $C(a2),d0
                add.w   d0,d0
                movea.l #off_D3164,a0

loc_F6DB0:                              ; CODE XREF: BonusStage_EventHandler+238↓j
                move.w  (a0,d0.w),d0
                sub.w   d0,8(a2)
                move.w  $C(a2),d0
                add.w   d0,d0
                movea.l #off_D32B2,a0
                move.w  (a0,d0.w),d0
                sub.w   d0,$A(a2)
                tst.w   8(a2)
                bge.s   loc_F6E08
                bra.w   loc_F6C74
; ---------------------------------------------------------------------------

loc_F6DD6:                              ; CODE XREF: BonusStage_EventHandler+1AC↑j
                move.w  $C(a2),d0
                add.w   d0,d0
                movea.l #off_D3164,a0

loc_F6DE2:                              ; CODE XREF: BonusStage_EventHandler+246↓j
                move.w  (a0,d0.w),d0
                add.w   d0,8(a2)
                move.w  $C(a2),d0
                add.w   d0,d0
                movea.l #off_D32B2,a0
                move.w  (a0,d0.w),d0
                sub.w   d0,$A(a2)
                cmpi.w  #$140,8(a2)
                bgt.w   loc_F6C74

loc_F6E08:                              ; CODE XREF: BonusStage_EventHandler+1DA↑j
                addq.w  #1,$C(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6E10:                              ; DATA XREF: BonusStage_EventHandler+40↑o
                move.w  #$800,d0
                eor.w   d0,$E(a2)

loc_F6E18:                              ; CODE XREF: BonusStage_EventHandler+24E↓j
                                        ; DATA XREF: BonusStage_EventHandler+3E↑o
                move.l  a5,d0
                moveq   #$40,d1 ; '@'
                add.l   d1,d0
                cmp.l   a2,d0
                bne.s   loc_F6E30
                move.w  $C(a2),d0
                add.w   d0,d0
                movea.l #off_D322C,a0
                bra.s   loc_F6DB0
; ---------------------------------------------------------------------------

loc_F6E30:                              ; CODE XREF: BonusStage_EventHandler+22A↑j
                move.w  $C(a2),d0
                add.w   d0,d0
                movea.l #off_D322C,a0
                bra.s   loc_F6DE2
; ---------------------------------------------------------------------------

loc_F6E3E:                              ; DATA XREF: BonusStage_EventHandler+42↑o
                ori.w   #$8000,$E(a2)
                bra.s   loc_F6E18
; ---------------------------------------------------------------------------

loc_F6E46:                              ; DATA XREF: BonusStage_EventHandler+44↑o
                ori.w   #$8000,$E(a2)
                bra.w   loc_F6DA0
; ---------------------------------------------------------------------------

loc_F6E50:                              ; DATA XREF: BonusStage_EventHandler+46↑o
                andi.w  #$9FFF,$E(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6E5A:                              ; DATA XREF: BonusStage_EventHandler+48↑o
                ori.w   #$6000,$E(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6E64:                              ; DATA XREF: BonusStage_EventHandler+4A↑o
                                        ; BonusStage_EventHandler+4C↑o ...
                movea.l $1C(a2),a0
                addq.w  #1,$12(a0)
                move.w  $12(a0),d0
                cmpi.w  #7,d0
                ble.w   loc_F7804
                movea.l $1C(a2),a0
                clr.w   $12(a0)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6E84:                              ; DATA XREF: BonusStage_EventHandler+54↑o
                ori.w   #$800,$E(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6E8E:                              ; DATA XREF: BonusStage_EventHandler+56↑o
                andi.w  #$F7FF,$E(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6E98:                              ; CODE XREF: BonusStage_EventHandler+2C8↓j
                                        ; DATA XREF: BonusStage_EventHandler+58↑o
                movea.l $1C(a2),a0
                move.w  #$FFFF,(a0)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6EA4:                              ; DATA XREF: BonusStage_EventHandler+5A↑o
                clr.w   8(a2)
                clr.w   $A(a2)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F6EB0:                              ; DATA XREF: BonusStage_EventHandler+5C↑o
                clr.w   (s_bonus_stage_hold_end).l
                move.w  #1,($FF547C).l
                bra.s   loc_F6E98
; ---------------------------------------------------------------------------

loc_F6EC0:                              ; DATA XREF: BonusStage_EventHandler+5E↑o
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                add.w   $2A(a5),d0
                add.l   (sp)+,d0
                addi.w  #$67,d0 ; 'g'
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                add.w   $28(a5),d0
                bra.w   loc_F6D68
; ---------------------------------------------------------------------------

loc_F6F08:                              ; DATA XREF: BonusStage_EventHandler+60↑o
                moveq   #0,d2
                movea.l #$133C,a2
                movea.l #$FF4224,a3

loc_F6F16:                              ; CODE XREF: BonusStage_EventHandler+328↓j
                move.w  (a2)+,(a3)+
                addq.l  #1,d2
                moveq   #$10,d0
                cmp.l   d2,d0
                bgt.s   loc_F6F16
                pea     (3).w
                jsr     VDP_SetPaletteUploadRequestFlag
                addq.l  #4,sp
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$2,a0
                move.l  #$920000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                moveq   #$40,d3 ; '@'
                add.l   d3,d1
                movea.l d1,a4
                movea.l #s_bonus_stage_things+8*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$12,a0
                move.w  #1,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$4E(a5)
                move.l  #off_CF2A2,$54(a5)
                clr.l   (a4)
                clr.l   $44(a5)
                clr.w   $50(a5)
                clr.w   $52(a5)
                move.l  #off_D2E80,$58(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$5C(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$2,a0
                move.l  #$960000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                moveq   #$60,d3 ; '`'
                add.l   d3,d1
                movea.l #s_bonus_stage_things+9*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$12,a0
                move.w  #2,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$6E(a5)
                move.l  #off_CF28C,$74(a5)
                clr.l   $60(a5)
                clr.l   $64(a5)
                clr.w   $70(a5)
                clr.w   $72(a5)
                move.l  #off_D2E76,$78(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$7C(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$2,a0
                move.l  #$8A0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                addi.l  #$80,d1
                movea.l #s_bonus_stage_things+10*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$12,a0
                move.w  #3,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$8E(a5)
                move.l  #off_CF234,$94(a5)
                clr.l   $80(a5)
                clr.l   $84(a5)
                clr.w   $90(a5)
                clr.w   $92(a5)
                move.l  #off_D2E4E,$98(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$9C(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$2,a0
                move.l  #$960000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                addi.l  #$A0,d1
                movea.l #s_bonus_stage_things+11*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$12,a0
                move.w  #4,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$AE(a5)
                move.l  #off_CF24A,$B4(a5)
                clr.l   $A0(a5)
                clr.l   $A4(a5)
                clr.w   $B0(a5)
                clr.w   $B2(a5)
                move.l  #off_D2E58,$B8(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$BC(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$2,a0
                move.l  #$800000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                addi.l  #$C0,d1
                movea.l #s_bonus_stage_things+12*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$12,a0
                move.w  #5,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$CE(a5)
                move.l  #off_CF260,$D4(a5)
                clr.l   $C0(a5)
                clr.l   $C4(a5)
                clr.w   $D0(a5)
                clr.w   $D2(a5)
                move.l  #off_D2E62,$D8(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$DC(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$2,a0
                move.l  #$AA0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                addi.l  #$E0,d1
                movea.l #s_bonus_stage_things+13*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$12,a0
                move.w  #6,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$EE(a5)
                move.l  #off_CF27E,$F4(a5)
                clr.l   $E0(a5)
                clr.l   $E4(a5)
                clr.w   $F0(a5)
                clr.w   $F2(a5)
                move.l  #off_D2E6C,$F8(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$FC(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C,a0
                move.w  #8,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$2,a0
                move.l  #$760000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$6,a0
                move.l  #$12C0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$A,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$E,a0
                clr.l   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  a5,d1
                addi.l  #$100,d1
                movea.l #s_bonus_stage_things+14*$1C+$18,a0
                move.l  d1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$16,a0
                clr.w   (a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$12,a0
                move.w  #7,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,$10E(a5)
                move.l  #off_CF21E,$114(a5)
                clr.l   $100(a5)
                clr.l   $104(a5)
                clr.w   $110(a5)
                clr.w   $112(a5)
                move.l  #off_D2E44,$118(a5)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,$11C(a5)
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F76FE:                              ; DATA XREF: BonusStage_EventHandler+62↑o
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                add.w   $A(a5),d0
                add.l   (sp)+,d0
                addi.w  #$67,d0 ; 'g'
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                ext.l   d0
                moveq   #$B,d1
                asr.l   d1,d0
                add.w   8(a5),d0
                bra.w   loc_F6D68
; ---------------------------------------------------------------------------

loc_F7746:                              ; DATA XREF: BonusStage_EventHandler+64↑o
                andi.w  #$F7FF,$E(a2)
                move.w  #$FFFF,(s_bonus_stage_things).l
                clr.w   ($FFF20C).l
                clr.w   ($FF036C).l
                move.w  #1,(s_bonus_stage_hold_end).l
                bra.w   loc_F7804
; ---------------------------------------------------------------------------

loc_F776C:                              ; DATA XREF: BonusStage_EventHandler+6C↑o
                cmpi.w  #7,(s_bonus_stage_targets_down).l
                bne.w   loc_F7804
                pea     ($41).w
                jsr     StartSound
                pea     ($18).w
                bsr.w   StartMessage
                addi.l  #$7D0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     StartSound
                pea     (off_D217E).l
                move.l  a5,d0
                addi.l  #$A0,d0
                move.l  d0,-(sp)
                jsr     BeginAnimation(pc)
                nop
                pea     (off_D217E).l
                move.l  a5,d0
                addi.l  #$E0,d0
                move.l  d0,-(sp)
                jsr     BeginAnimation(pc)
                nop
                lea     $1C(sp),sp
                pea     (off_D217E).l
                move.l  a5,d0
                addi.l  #$120,d0
                move.l  d0,-(sp)
                jsr     BeginAnimation(pc)
                nop
                bra.w   loc_F6D74
; ---------------------------------------------------------------------------

loc_F77E8:                              ; DATA XREF: BonusStage_EventHandler+6E↑o
                clr.w   (s_bonus_stage_targets_down).l
                bra.s   loc_F7804
; ---------------------------------------------------------------------------

loc_F77F0:                              ; DATA XREF: BonusStage_EventHandler+70↑o
                cmpi.w  #7,(s_bonus_stage_targets_down).l
                bne.s   loc_F7804
                pea     ($12).w

loc_F77FE:                              ; CODE XREF: BonusStage_EventHandler+112↑j
                                        ; BonusStage_EventHandler+192↑j
                jsr     StartSound

loc_F7804:                              ; CODE XREF: BonusStage_EventHandler+1E↑j
                                        ; BonusStage_EventHandler+7A↑j ...
                movem.l var_18(a6),d2-d3/a2-a5
                unlk    a6
                rts
; End of function BonusStage_EventHandler


; =============== S U B R O U T I N E =======================================


sub_F780E:                              ; CODE XREF: RunUpdate_BonusStage+3324↓p
                                        ; RunUpdate_BonusStage+3364↓p ...

arg_0           =  4

                movem.l a2-a3,-(sp)
                movea.l 8+arg_0(sp),a2
                movea.l $18(a2),a2
                bra.s   loc_F7850
; ---------------------------------------------------------------------------

loc_F781C:                              ; CODE XREF: sub_F780E+44↓j
                move.w  $10(a2),d0
                subq.w  #1,$10(a2)
                tst.w   d0
                bne.s   loc_F784E
                movea.l $18(a2),a3
                move.b  4(a3),d0
                ext.w   d0
                move.w  d0,$10(a2)
                move.l  (a3),$14(a2)
                move.l  6(a3),$18(a2)
                move.l  a2,-(sp)
                move.b  5(a3),d0
                move.l  d0,-(sp)
                bsr.w   BonusStage_EventHandler
                addq.l  #8,sp

loc_F784E:                              ; CODE XREF: sub_F780E+18↑j
                movea.l (a2),a2

loc_F7850:                              ; CODE XREF: sub_F780E+C↑j
                move.l  a2,d0
                bne.s   loc_F781C
                movem.l (sp)+,a2-a3
                rts
; End of function sub_F780E


; =============== S U B R O U T I N E =======================================


sub_F785A:                              ; CODE XREF: BonusStage_AnimateObject_Question+44↓p

arg_0           =  4

                movem.l a2-a3,-(sp)
                movea.l 8+arg_0(sp),a3
                move.w  $10(a3),d0
                subq.w  #1,$10(a3)
                tst.w   d0
                bne.s   loc_F7894
                movea.l $18(a3),a2
                move.b  4(a2),d0
                ext.w   d0
                move.w  d0,$10(a3)
                move.l  (a2),$14(a3)
                move.l  6(a2),$18(a3)
                move.l  a3,-(sp)
                move.b  5(a2),d0
                move.l  d0,-(sp)
                bsr.w   BonusStage_EventHandler
                addq.l  #8,sp

loc_F7894:                              ; CODE XREF: sub_F785A+12↑j
                movem.l (sp)+,a2-a3
                rts
; End of function sub_F785A


; =============== S U B R O U T I N E =======================================


BeginAnimation:                              ; CODE XREF: BonusStage_EventHandler+106↑p
                                        ; BonusStage_EventHandler+BB8↑p ...

arg_0           =  4
arg_4           =  8

                movea.l arg_4(sp),a1
                movea.l arg_0(sp),a0
                move.b  4(a1),d0
                ext.w   d0
                move.w  d0,$10(a0)
                move.l  (a1),$14(a0)
                move.l  6(a1),$18(a0)
                move.l  a0,-(sp)
                move.b  5(a1),d0
                move.l  d0,-(sp)
                bsr.w   BonusStage_EventHandler
                addq.l  #8,sp
                rts
; End of function BeginAnimation


; =============== S U B R O U T I N E =======================================


BonusStage_Unknown1_Sub:                              ; CODE XREF: BonusStage_Unknown1+4↓p
                movem.l d2-d5/a2-a4,-(sp)
                movea.l #s_bonus_stage_things,a4
                movea.l #$FF1054,a1
                move.l  ($FF5894).l,d5
                subq.l  #1,d5
                move.l  ($FF5894).l,d4
                subq.l  #2,d4

loc_F78E6:                              ; CODE XREF: BonusStage_Unknown1_Sub+BA↓j
                moveq   #0,d2
                moveq   #0,d3
                movea.l a1,a3
                addq.l  #4,a3
                movea.l a1,a2
                bra.s   loc_F7924
; ---------------------------------------------------------------------------

loc_F78F2:                              ; CODE XREF: BonusStage_Unknown1_Sub+60↓j
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                move.l  6(a4,a0.l),-(sp)
                move.l  (a3),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                move.l  (sp)+,d0
                cmp.l   6(a4,a0.l),d0
                ble.s   loc_F791E
                move.l  (a3),d2
                move.l  (a2),(a3)
                move.l  d2,(a2)
                moveq   #1,d2

loc_F791E:                              ; CODE XREF: BonusStage_Unknown1_Sub+4E↑j
                addq.l  #4,a2
                addq.l  #4,a3
                addq.l  #1,d3

loc_F7924:                              ; CODE XREF: BonusStage_Unknown1_Sub+2A↑j
                cmp.l   d5,d3
                blt.s   loc_F78F2
                tst.l   d2
                beq.s   loc_F7984
                moveq   #0,d2
                move.l  d4,d3
                move.l  d4,d0
                lsl.l   #2,d0
                lea     (a1,d0.l),a0
                addq.l  #4,a0
                movea.l a0,a3
                move.l  d4,d0
                lsl.l   #2,d0
                lea     (a1,d0.l),a0
                movea.l a0,a2
                bra.s   loc_F797A
; ---------------------------------------------------------------------------

loc_F7948:                              ; CODE XREF: BonusStage_Unknown1_Sub+B6↓j
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                move.l  6(a4,a0.l),-(sp)
                move.l  (a3),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                move.l  (sp)+,d0
                cmp.l   6(a4,a0.l),d0
                ble.s   loc_F7974
                move.l  (a3),d2
                move.l  (a2),(a3)
                move.l  d2,(a2)
                moveq   #1,d2

loc_F7974:                              ; CODE XREF: BonusStage_Unknown1_Sub+A4↑j
                subq.l  #4,a2
                subq.l  #4,a3
                subq.l  #1,d3

loc_F797A:                              ; CODE XREF: BonusStage_Unknown1_Sub+80↑j
                tst.l   d3
                bge.s   loc_F7948
                tst.l   d2
                bne.w   loc_F78E6

loc_F7984:                              ; CODE XREF: BonusStage_Unknown1_Sub+64↑j
                movem.l (sp)+,d2-d5/a2-a4
                rts
; End of function BonusStage_Unknown1_Sub


; =============== S U B R O U T I N E =======================================


BonusStage_Unknown1:                              ; CODE XREF: RunUpdate_BonusStage+344A↓p
                                        ; RunUpdate_BonusStage+3A5C↓p
                movem.l d2-d7/a2-a5,-(sp)
                bsr.w   BonusStage_Unknown1_Sub
                move.w  ($FFA8F6).l,d0
                lsl.w   #3,d0
                movea.l #$FFA674,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                clr.w   d7
                bra.w   loc_F7AD2
; ---------------------------------------------------------------------------

loc_F79AC:                              ; CODE XREF: BonusStage_Unknown1+152↓j
                move.w  d7,d0
                lsl.w   #2,d0
                movea.l #$FF1056,a0
                move.w  (a0,d0.w),d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things,a0
                tst.w   (a0,d0.w)
                blt.w   loc_F7AD0
                move.w  d7,d0
                lsl.w   #2,d0
                movea.l #$FF1056,a0
                move.w  (a0,d0.w),d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+$18,a0
                movea.l (a0,d0.w),a3

loc_F79F0:                              ; CODE XREF: BonusStage_Unknown1+142↓j
                movea.l $14(a3),a4
                move.w  4(a4),d2
                move.w  2(a4),d5
                move.w  $A(a3),d4
                sub.w   d2,d4
                addi.w  #$80,d4
                cmpi.w  #$20,d4 ; ' '
                ble.w   loc_F7AC8
                cmpi.w  #$17C,d4
                bge.w   loc_F7AC8
                moveq   #3,d2
                move.w  8(a3),d6
                addi.w  #$80,d6
                clr.w   d3
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                addq.l  #6,a0
                movea.l a0,a5
                bra.w   loc_F7AC2
; ---------------------------------------------------------------------------

loc_F7A34:                              ; CODE XREF: BonusStage_Unknown1+13A↓j
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  (a4,a0.l),d0
                add.w   d4,d0
                move.w  d0,(a2)
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  4(a4,a0.l),d0
                add.w   $E(a3),d0
                move.w  d0,4(a2)
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  2(a4,a0.l),d0
                move.b  d0,2(a2)
                move.b  ($FFA8F7).l,d0
                addq.b  #1,d0
                move.b  d0,3(a2)
                move.w  $E(a3),d0
                andi.w  #$800,d0
                beq.s   loc_F7A9E
                move.w  d6,d0
                sub.w   (a5),d0
                add.w   d5,d0
                moveq   #0,d1
                move.b  2(a2),d1
                add.w   d1,d1
                andi.w  #$18,d1
                sub.w   d1,d0
                add.w   ($FF3CB2).l,d0
                addi.w  #-8,d0
                bra.s   loc_F7AAA
; ---------------------------------------------------------------------------

loc_F7A9E:                              ; CODE XREF: BonusStage_Unknown1+F2↑j
                move.w  d6,d0
                add.w   (a5),d0
                sub.w   d5,d0
                add.w   ($FF3CB2).l,d0

loc_F7AAA:                              ; CODE XREF: BonusStage_Unknown1+112↑j
                move.w  d0,6(a2)
                andi.w  #$1FF,d0
                beq.s   loc_F7AC0
                addq.l  #1,(s_loaded_vdp_sprites).l
                addq.l  #8,a2
                addq.l  #8,a5
                addq.w  #4,d2

loc_F7AC0:                              ; CODE XREF: BonusStage_Unknown1+128↑j
                addq.w  #1,d3

loc_F7AC2:                              ; CODE XREF: BonusStage_Unknown1+A6↑j
                cmp.w   (a4),d3
                blt.w   loc_F7A34

loc_F7AC8:                              ; CODE XREF: BonusStage_Unknown1+80↑j
                                        ; BonusStage_Unknown1+88↑j
                movea.l (a3),a3
                move.l  a3,d0
                bne.w   loc_F79F0

loc_F7AD0:                              ; CODE XREF: BonusStage_Unknown1+42↑j
                addq.w  #1,d7

loc_F7AD2:                              ; CODE XREF: BonusStage_Unknown1+1E↑j
                move.w  d7,d0
                ext.l   d0
                cmp.l   ($FF5894).l,d0
                blt.w   loc_F79AC
                move.w  ($FFA8F6).l,d0
                lsl.w   #3,d0
                movea.l #$FFA66C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                clr.b   3(a2)
                movem.l (sp)+,d2-d7/a2-a5
                rts
; End of function BonusStage_Unknown1


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

BonusStage_AnimateObject_Question:                              ; CODE XREF: RunUpdate_BonusStage:loc_FD9CE↓p

var_2C          = -$2C
var_4           = -4

                link    a6,#-4
                movem.l d2-d7/a2-a5,-(sp)
                bsr.w   BonusStage_AnimateObjectSub_question
                move.w  ($FFA8F6).l,d0
                lsl.w   #3,d0
                movea.l #$FFA674,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                clr.w   d5
                move.w  d5,d0
                lsl.w   #5,d0
                movea.l #$FFF218,a0
                lea     (a0,d0.w),a0
                move.l  a0,var_4(a6)

loc_F7B32:                              ; CODE XREF: BonusStage_AnimateObject_Question+FC↓j
                movea.l var_4(a6),a0
                tst.w   8(a0)
                beq.w   loc_F7BEE
                move.l  var_4(a6),-(sp)
                bsr.w   sub_F785A
                addq.l  #4,sp
                movea.l var_4(a6),a4
                movea.l $14(a4),a3
                move.w  4(a3),d2
                move.w  2(a3),d6
                move.w  $A(a4),d4
                sub.w   d2,d4
                cmpi.w  #$20,d4 ; ' '
                ble.w   loc_F7BEE
                cmpi.w  #$17C,d4
                bge.w   loc_F7BEE
                moveq   #3,d2
                move.w  8(a4),d7
                clr.w   d3
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                addq.l  #6,a0
                movea.l a0,a5
                bra.s   loc_F7BEA
; ---------------------------------------------------------------------------

loc_F7B86:                              ; CODE XREF: BonusStage_AnimateObject_Question+EE↓j
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  (a3,a0.l),d0
                add.w   d4,d0
                move.w  d0,(a2)
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  4(a3,a0.l),d0
                add.w   $E(a4),d0
                move.w  d0,4(a2)
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  2(a3,a0.l),d0
                move.b  d0,2(a2)
                move.b  ($FFA8F7).l,d0
                addq.b  #1,d0
                move.b  d0,3(a2)
                move.w  d7,d0
                add.w   (a5),d0
                sub.w   d6,d0
                add.w   ($FF3CB2).l,d0
                move.w  d0,6(a2)
                andi.w  #$1FF,d0
                beq.s   loc_F7BE8
                addq.l  #1,(s_loaded_vdp_sprites).l
                addq.l  #8,a2
                addq.l  #8,a5
                addq.w  #4,d2

loc_F7BE8:                              ; CODE XREF: BonusStage_AnimateObject_Question+DC↑j
                addq.w  #1,d3

loc_F7BEA:                              ; CODE XREF: BonusStage_AnimateObject_Question+86↑j
                cmp.w   (a3),d3
                blt.s   loc_F7B86

loc_F7BEE:                              ; CODE XREF: BonusStage_AnimateObject_Question+3C↑j
                                        ; BonusStage_AnimateObject_Question+64↑j ...
                moveq   #$20,d0 ; ' '
                add.l   d0,var_4(a6)
                addq.w  #1,d5
                cmpi.w  #5,d5
                blt.w   loc_F7B32
                movem.l var_2C(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function BonusStage_AnimateObject_Question


; =============== S U B R O U T I N E =======================================


BonusStage_BallPhysics:                              ; CODE XREF: RunUpdate_BonusStage+2698↓p

arg_0           =  4

                movem.l d2/a2-a3,-(sp)
                movea.l $C+arg_0(sp),a2
                movea.l #StartSound,a3
                subi.l  #$C00,$E(a2)
                move.l  $E(a2),d0
                asr.l   #8,d0
                ext.l   d0
                move.l  $E(a2),d1
                asr.l   #8,d1
                ext.l   d1
                jsr     Math_Multiply_u32
                move.l  d0,d2
                tst.l   $E(a2)
                bge.s   loc_F7C3E
                neg.l   d2

loc_F7C3E:                              ; CODE XREF: BonusStage_BallPhysics+32↑j
                move.l  d2,d0
                moveq   #$C,d1
                asr.l   d1,d0
                move.l  d0,d2
                sub.l   d2,$E(a2)
                move.l  $A(a2),d0
                asr.l   #8,d0
                ext.l   d0
                move.l  $A(a2),d1
                asr.l   #8,d1
                ext.l   d1
                jsr     Math_Multiply_u32
                addi.l  #$20,d0 ; ' '
                move.l  d0,d2
                tst.l   $A(a2)
                bge.s   loc_F7C70
                neg.l   d2

loc_F7C70:                              ; CODE XREF: BonusStage_BallPhysics+64↑j
                move.l  d2,d0
                moveq   #$C,d1
                asr.l   d1,d0
                move.l  d0,d2
                sub.l   d2,$A(a2)
                cmpi.l  #dword_80000,$A(a2)
                ble.s   loc_F7C8E
                move.l  #dword_80000,$A(a2)

loc_F7C8E:                              ; CODE XREF: BonusStage_BallPhysics+7C↑j
                cmpi.l  #dword_80000,$E(a2)
                ble.s   loc_F7CA0
                move.l  #dword_80000,$E(a2)

loc_F7CA0:                              ; CODE XREF: BonusStage_BallPhysics+8E↑j
                cmpi.l  #$FFF80000,$A(a2)
                bge.s   loc_F7CB2
                move.l  #$FFF80000,$A(a2)

loc_F7CB2:                              ; CODE XREF: BonusStage_BallPhysics+A0↑j
                cmpi.l  #$FFF80000,$E(a2)
                bge.s   loc_F7CC4
                move.l  #$FFF80000,$E(a2)

loc_F7CC4:                              ; CODE XREF: BonusStage_BallPhysics+B2↑j
                move.l  $A(a2),d0
                add.l   d0,2(a2)
                move.l  $E(a2),d0
                add.l   d0,6(a2)
                cmpi.w  #$185,6(a2)
                ble.s   loc_F7D0C
                tst.l   $E(a2)
                ble.s   loc_F7D0C
                move.l  $E(a2),d0
                move.l  d0,d1
                add.l   d0,d0
                add.l   d1,d0
                neg.l   d0
                tst.l   d0
                bge.s   loc_F7CF4
                addq.l  #3,d0

loc_F7CF4:                              ; CODE XREF: BonusStage_BallPhysics+E8↑j
                asr.l   #2,d0
                move.l  d0,$E(a2)
                move.w  #$185,6(a2)
                clr.w   $12(a2)
                pea     ($79).w
                jsr     (a3)
                addq.l  #4,sp

loc_F7D0C:                              ; CODE XREF: BonusStage_BallPhysics+D2↑j
                                        ; BonusStage_BallPhysics+D8↑j
                cmpi.w  #$119,2(a2)
                ble.s   loc_F7D4A
                tst.l   $A(a2)
                ble.s   loc_F7D4A
                tst.l   $A(a2)
                ble.s   loc_F7D4A
                move.l  $A(a2),d0
                move.l  d0,d1
                add.l   d0,d0
                add.l   d1,d0
                neg.l   d0
                tst.l   d0
                bge.s   loc_F7D32
                addq.l  #3,d0

loc_F7D32:                              ; CODE XREF: BonusStage_BallPhysics+126↑j
                asr.l   #2,d0
                move.l  d0,$A(a2)
                move.w  #$119,2(a2)
                clr.w   $12(a2)
                pea     ($79).w
                jsr     (a3)
                addq.l  #4,sp

loc_F7D4A:                              ; CODE XREF: BonusStage_BallPhysics+10A↑j
                                        ; BonusStage_BallPhysics+110↑j ...
                cmpi.w  #$B,2(a2)
                bge.s   loc_F7D88
                tst.l   $A(a2)
                bge.s   loc_F7D88
                tst.l   $A(a2)
                bge.s   loc_F7D88
                move.l  $A(a2),d0
                move.l  d0,d1
                add.l   d0,d0
                add.l   d1,d0
                neg.l   d0
                tst.l   d0
                bge.s   loc_F7D70
                addq.l  #3,d0

loc_F7D70:                              ; CODE XREF: BonusStage_BallPhysics+164↑j
                asr.l   #2,d0
                move.l  d0,$A(a2)
                move.w  #$B,2(a2)
                clr.w   $12(a2)
                pea     ($79).w
                jsr     (a3)
                addq.l  #4,sp

loc_F7D88:                              ; CODE XREF: BonusStage_BallPhysics+148↑j
                                        ; BonusStage_BallPhysics+14E↑j ...
                movem.l (sp)+,d2/a2-a3
                rts
; End of function BonusStage_BallPhysics


