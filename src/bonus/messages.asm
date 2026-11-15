; Bonus stage OSD messages

                feature_default FEATURE_OSD_QUEUE_EXTENDED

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
                OSD_MSG_BASE a0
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
                jsr     GEMS_StartSound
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
