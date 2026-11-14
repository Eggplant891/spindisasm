; Showdown section of Level_TriggerOSDMessage (src/osd/level_messages.asm).
; Shares that function's registers, locals and exit labels; falls through into its shared tail.
                feature_default REGION_EU_CODE

Messages_Show:                          ; DATA XREF: Level_TriggerOSDMessage+192↑o
                move.w  d4,d0
                ext.l   d0
                moveq   #$63,d1 ; 'c'
                cmp.l   d1,d0
                bhi.w   loc_E193E
                add.l   d0,d0
                move.w  off_E10A2(pc,d0.l),d0
                jmp     off_E10A2(pc,d0.w)
; ---------------------------------------------------------------------------
off_E10A2:      dc.w loc_E15F2-*        ; DATA XREF: Level_TriggerOSDMessage+15BA↑r
                                        ; Level_TriggerOSDMessage:off_E10A2↓o ...
                dc.w loc_E1608-off_E10A2
                dc.w loc_E163E-off_E10A2
                dc.w loc_E1672-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E116A-off_E10A2
                dc.w loc_E11C6-off_E10A2
                dc.w loc_E1200-off_E10A2
                dc.w loc_E123C-off_E10A2
                dc.w loc_E127A-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E1292-off_E10A2
                dc.w loc_E12AC-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E12BE-off_E10A2
                dc.w loc_E16BC-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E1336-off_E10A2
                dc.w loc_E1340-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E1716-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E1358-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E1392-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E1752-off_E10A2
                dc.w loc_E1752-off_E10A2
                dc.w loc_E1752-off_E10A2
                dc.w loc_E177E-off_E10A2
                dc.w loc_E1792-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E17AC-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E17C0-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E17D0-off_E10A2
                dc.w loc_E17E0-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E181A-off_E10A2
                dc.w loc_E182E-off_E10A2
off_E111A:      dc.w loc_E1836-off_E10A2
                                        ; DATA XREF: ROM:00031174↑o
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E183E-off_E10A2
                dc.w loc_E1854-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E13D0-off_E10A2
                dc.w loc_E13E6-off_E10A2
                dc.w loc_E13FE-off_E10A2
                dc.w loc_E1418-off_E10A2
                dc.w loc_E1418-off_E10A2
                dc.w loc_E1418-off_E10A2
                dc.w loc_E146E-off_E10A2
                dc.w loc_E193E-off_E10A2
                dc.w loc_E14AC-off_E10A2
                dc.w loc_E1506-off_E10A2
                dc.w loc_E151E-off_E10A2
                dc.w loc_E146E-off_E10A2
                dc.w loc_E151E-off_E10A2
                dc.w loc_E1560-off_E10A2
                dc.w loc_E157A-off_E10A2
; ---------------------------------------------------------------------------

loc_E116A:                              ; DATA XREF: Level_TriggerOSDMessage+15D0↑o
                pea     (aChimney3x).l  ; "CHIMNEY 3X"

loc_E1170:                              ; CODE XREF: Level_TriggerOSDMessage+185C↓j
                pea     (off_4).w
                pea     (off_3C).w
                clr.l   -(sp)
                pea     (2).w
                pea     (5).w
                jsr     (a3)
                pea     ($12).w
                jsr     GEMS_PlayJingle
                lea     $1C(sp),sp
                move.w  ($FF5892).l,d2
                ext.l   d2
                move.l  d2,d0
                move.l  #dword_186A0,d1
                jsr     Math_Multiply_u32

loc_E11A8:                              ; CODE XREF: Level_TriggerOSDMessage+1852↓j
                move.l  d0,d2

loc_E11AA:                              ; CODE XREF: Level_TriggerOSDMessage+1832↓j
                move.l  d2,-(sp)
                move.l  a5,-(sp)
                bsr.w   Util_itoa
                addq.l  #8,sp
                move.l  a5,-(sp)
                pea     (6).w
                pea     ($32).w
                pea     (off_4).w
                bra.w   loc_E071C
; ---------------------------------------------------------------------------

loc_E11C6:                              ; DATA XREF: Level_TriggerOSDMessage+15D2↑o
                pea     (aChimneyRamp).l ; "** CHIMNEY RAMP **"
                clr.l   -(sp)
                pea     ($32).w
                clr.l   -(sp)
                pea     (1).w
                pea     (3).w

loc_E11DC:                              ; CODE XREF: Level_TriggerOSDMessage+1874↓j
                jsr     (a3)
                lea     $18(sp),sp
                move.w  ($FF5892).l,d2
                ext.l   d2
                move.l  d2,d0
                lsl.l   #4,d2
                sub.l   d0,d2
                move.l  d2,d0
                lsl.l   #6,d2
                sub.l   d0,d2
                add.l   d2,d2
                sub.l   d0,d2

loc_E11FA:                              ; CODE XREF: Level_TriggerOSDMessage+17C8↓j
                lsl.l   #3,d2
                bra.w   loc_DFF38
; ---------------------------------------------------------------------------

loc_E1200:                              ; DATA XREF: Level_TriggerOSDMessage+15D4↑o
                bsr.w   OSD_ClearMessageQueue
                addq.w  #1,($FF5892).l
                move.w  ($FF5892).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     (aDxMultiplier_0).l ; "** %dX MULTIPLIER **"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $C(sp),sp
                move.l  a5,-(sp)
                pea     (5).w
                pea     ($1E).w
                pea     (off_4).w
                pea     (2).w
                bra.w   loc_E0D4A
; ---------------------------------------------------------------------------

loc_E123C:                              ; DATA XREF: Level_TriggerOSDMessage+15D6↑o
                pea     (aLightAllGate_0).l ; "LIGHT ALL GATES FOR EXTRA MULTIPIER"
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                clr.l   -(sp)
                pea     (7).w
                jsr     (a3)
                pea     ($37).w
                jsr     (a4)
                lea     $1C(sp),sp
                move.w  ($FF5892).l,d2
                ext.l   d2
                move.l  d2,d0
                move.l  #$C350,d1
                jsr     Math_Multiply_u32
                move.l  d0,d2
                bra.w   loc_E193E
; ---------------------------------------------------------------------------

loc_E127A:                              ; DATA XREF: Level_TriggerOSDMessage+15D8↑o
                bsr.w   OSD_ClearMessageQueue
                pea     (aHitOtherTarget).l ; "HIT OTHER TARGETS"
                clr.l   -(sp)
                pea     (off_3C).w

loc_E128A:                              ; CODE XREF: Level_TriggerOSDMessage+1CDC↓j
                                        ; Level_TriggerOSDMessage+1CEC↓j
                pea     (3).w
                bra.w   loc_E0632
; ---------------------------------------------------------------------------

loc_E1292:                              ; DATA XREF: Level_TriggerOSDMessage+15DC↑o
                move.w  ($FF5892).l,d2
                ext.l   d2
                move.l  d2,d0
                lsl.l   #2,d2
                add.l   d0,d2
                lsl.l   #3,d2
                sub.l   d0,d2
                lsl.l   #4,d2
                add.l   d0,d2
                bra.w   loc_E11FA
; ---------------------------------------------------------------------------

loc_E12AC:                              ; DATA XREF: Level_TriggerOSDMessage+15DE↑o
                pea     (aReadyToFry?).l ; "() READY TO FRY? ()"
                clr.l   -(sp)
                pea     ($A).w
                clr.l   -(sp)
                bra.w   loc_E02AE
; ---------------------------------------------------------------------------

loc_E12BE:                              ; DATA XREF: Level_TriggerOSDMessage+15E2↑o
                bsr.w   OSD_ClearMessageQueue
                pea     (aEruptionBonus).l ; "!! ERUPTION BONUS !!"
                clr.l   -(sp)
                pea     (off_28).w
                clr.l   -(sp)
                pea     (1).w
                pea     (5).w
                jsr     (a3)
                pea     ($6B).w
                jsr     (a4)
                lea     $1C(sp),sp
                move.w  ($FF5892).l,d2
                ext.l   d2
                move.l  d2,d0
                move.l  #$61A8,d1
                jsr     Math_Multiply_u32
                move.l  d0,d2
                moveq   #0,d0
                move.w  ($FFAB88).l,d0
                asr.l   #5,d0
                bne.s   loc_E1316
                moveq   #0,d0
                move.w  ($FFAB8A).l,d0
                asr.l   #5,d0
                beq.w   loc_E11AA

loc_E1316:                              ; CODE XREF: Level_TriggerOSDMessage+1826↑j
                moveq   #0,d1
                move.w  ($FFAB88).l,d1
                moveq   #0,d0
                move.w  ($FFAB8A).l,d0
                add.l   d0,d1
                asr.l   #5,d1
                move.l  d2,d0
                jsr     Math_Multiply_u32
                bra.w   loc_E11A8
; ---------------------------------------------------------------------------

loc_E1336:                              ; DATA XREF: Level_TriggerOSDMessage+15E8↑o
                pea     (aRumblingLoop4x).l ; "RUMBLING LOOP 4X"
                bra.w   loc_E1170
; ---------------------------------------------------------------------------

loc_E1340:                              ; DATA XREF: Level_TriggerOSDMessage+15EA↑o
                pea     (aRumblingLoop).l ; "** RUMBLING LOOP **"
                clr.l   -(sp)
                pea     (off_28).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (5).w
                bra.w   loc_E11DC
; ---------------------------------------------------------------------------

loc_E1358:                              ; DATA XREF: Level_TriggerOSDMessage+15F2↑o
                pea     (aDashAway).l   ; "DASH AWAY!"
                pea     (off_4).w
                pea     (off_3C).w
                pea     (3).w
                clr.l   -(sp)
                pea     (7).w
                jsr     (a3)
                lea     $18(sp),sp
                move.w  ($FF5892).l,d2
                ext.l   d2
                move.l  d2,d0
                move.l  #$C350,d1
                jsr     Math_Multiply_u32
                move.l  d0,d2
                bra.w   loc_DFE5A
; ---------------------------------------------------------------------------

loc_E1392:                              ; DATA XREF: Level_TriggerOSDMessage+15FA↑o
                pea     (aKeepGoing___).l ; "  KEEP GOING..."
                clr.l   -(sp)
                pea     (off_14).w
                pea     (3).w
                clr.l   -(sp)
                pea     (7).w
                jsr     (a3)
                lea     $18(sp),sp
                move.w  ($FF5892).l,d2
                ext.l   d2
                move.l  d2,d0
                lsl.l   #4,d2
                sub.l   d0,d2
                move.l  d2,d0
                lsl.l   #6,d2
                sub.l   d0,d2
                add.l   d2,d2
                sub.l   d0,d2
                lsl.l   #3,d2
                pea     ($7D).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E13D0:                              ; DATA XREF: Level_TriggerOSDMessage+166C↑o
                pea     (aAlreadyLitMan_).l ; "ALREADY LIT, MAN..."
                clr.l   -(sp)
                pea     (off_3C).w
                clr.l   -(sp)
                pea     (1).w
                bra.w   loc_E0242
; ---------------------------------------------------------------------------

loc_E13E6:                              ; DATA XREF: Level_TriggerOSDMessage+166E↑o
                pea     (aAirSurfingDude).l ; "AIR SURFING, DUDE!"
                pea     (off_4).w
                pea     ($1E).w
                clr.l   -(sp)
                pea     (6).w
                bra.w   loc_E1934
; ---------------------------------------------------------------------------

loc_E13FE:                              ; DATA XREF: Level_TriggerOSDMessage+1670↑o
                pea     (aBalloonMania).l ; "* BALLOON MANIA *"
                pea     (6).w
                pea     ($1E).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (3).w
                bra.w   loc_E0320
; ---------------------------------------------------------------------------

loc_E1418:                              ; DATA XREF: Level_TriggerOSDMessage+1672↑o
                                        ; Level_TriggerOSDMessage+1674↑o ...
                bsr.w   OSD_ClearMessageQueue
                cmpi.w  #$58,d4 ; 'X'
                bne.s   loc_E142A
                pea     (aPartyTime).l  ; "* PARTY TIME *"
                bra.s   loc_E143E
; ---------------------------------------------------------------------------

loc_E142A:                              ; CODE XREF: Level_TriggerOSDMessage+1940↑j
                cmpi.w  #$59,d4 ; 'Y'
                bne.s   loc_E1438
                pea     (aDemolition).l ; "*()* DEMOLITION"
                bra.s   loc_E143E
; ---------------------------------------------------------------------------

loc_E1438:                              ; CODE XREF: Level_TriggerOSDMessage+194E↑j
                pea     (aRockNRoll_0).l ; "* ROCK N' ROLL *"

loc_E143E:                              ; CODE XREF: Level_TriggerOSDMessage+1948↑j
                                        ; Level_TriggerOSDMessage+1956↑j
                clr.l   -(sp)
                pea     ($23).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp
                move.w  ($FF5892).l,d2
                ext.l   d2
                move.l  d2,d0
                lsl.l   #2,d2
                add.l   d0,d2
                lsl.l   #3,d2
                sub.l   d0,d2
                lsl.l   #4,d2
                add.l   d0,d2
                lsl.l   #3,d2
                bra.w   loc_E032C
; ---------------------------------------------------------------------------

loc_E146E:                              ; DATA XREF: Level_TriggerOSDMessage+1678↑o
                                        ; Level_TriggerOSDMessage+1682↑o
                bsr.w   OSD_ClearMessageQueue
                cmpi.w  #$5B,d4 ; '['
                bne.s   loc_E1482
                moveq   #0,d0
                move.w  ($FFAB88).l,d0
                bra.s   loc_E148A
; ---------------------------------------------------------------------------

loc_E1482:                              ; CODE XREF: Level_TriggerOSDMessage+1996↑j
                moveq   #0,d0
                move.w  ($FFAB8A).l,d0

loc_E148A:                              ; CODE XREF: Level_TriggerOSDMessage+19A0↑j
                asr.l   #5,d0
                move.l  d0,-(sp)
                pea     (aEruptionTimerD).l ; "ERUPTION TIMER: %d"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $C(sp),sp
                move.l  a5,-(sp)
                clr.l   -(sp)
                pea     ($F).w
                bra.w   loc_E0480
; ---------------------------------------------------------------------------

loc_E14AC:                              ; DATA XREF: Level_TriggerOSDMessage+167C↑o
                pea     (aRockIt).l     ; "ROCK IT !!"
                clr.l   -(sp)
                pea     (off_14).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                move.w  ($FF5892).l,d2
                ext.l   d2
                move.l  d2,d0
                move.l  #$C350,d1
                jsr     Math_Multiply_u32
                move.l  d0,d2
                move.l  d2,-(sp)
                move.l  a5,-(sp)
                bsr.w   Util_itoa
                lea     $20(sp),sp
                move.l  a5,-(sp)
                pea     (6).w
                pea     ($32).w
                pea     (off_4).w
                pea     (2).w

loc_E14F8:                              ; CODE XREF: Level_TriggerOSDMessage+1B5A↓j
                pea     (7).w
                jsr     (a3)
                lea     $18(sp),sp
                bra.w   loc_DFF90
; ---------------------------------------------------------------------------

loc_E1506:                              ; DATA XREF: Level_TriggerOSDMessage+167E↑o
                pea     (aNailedIt).l   ; "NAILED IT !"
                clr.l   -(sp)
                pea     ($F).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (6).w
                bra.w   loc_E08CC
; ---------------------------------------------------------------------------

loc_E151E:                              ; DATA XREF: Level_TriggerOSDMessage+1680↑o
                                        ; Level_TriggerOSDMessage+1684↑o
                bsr.w   OSD_ClearMessageQueue
                cmpi.w  #$5F,d4 ; '_'
                bne.s   loc_E1530
                pea     (aLeft).l       ; "LEFT"
                bra.s   loc_E1536
; ---------------------------------------------------------------------------

loc_E1530:                              ; CODE XREF: Level_TriggerOSDMessage+1A46↑j
                pea     (aRight).l      ; "RIGHT"

loc_E1536:                              ; CODE XREF: Level_TriggerOSDMessage+1A4E↑j
                pea     (aSRockWillShoot).l ; "%s ROCK WILL SHOOT"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $C(sp),sp
                move.l  a5,-(sp)
                pea     (6).w
                pea     ($1E).w
                pea     (5).w
                clr.l   -(sp)
                pea     (off_4).w
                bra.w   loc_E054C
; ---------------------------------------------------------------------------

loc_E1560:                              ; DATA XREF: Level_TriggerOSDMessage+1686↑o
                pea     (aTargetsReset).l ; "TARGETS RESET"
                clr.l   -(sp)
                pea     (off_3C).w
                pea     (3).w
                clr.l   -(sp)
                pea     (2).w
                bra.w   loc_E0246
; ---------------------------------------------------------------------------

loc_E157A:                              ; DATA XREF: Level_TriggerOSDMessage+1688↑o
                pea     (aNotEnoughEmera).l ; "NOT ENOUGH EMERALDS"
                clr.l   -(sp)
                pea     ($32).w
                pea     (off_4).w
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #$FF579F,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                ext.l   d0
                move.w  (s_current_level).l,d1
                movea.l #rom_level_data_num_emeralds_array,a0
                move.b  (a0,d1.w),d1
                ext.w   d1
                ext.l   d1
                sub.l   d0,d1
                move.l  d1,-(sp)
                pea     (aGetDMore).l   ; "GET %d MORE!"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $24(sp),sp
                move.l  a5,-(sp)
                pea     (6).w
                pea     (off_3C).w
                pea     (off_4).w
                clr.l   -(sp)
                pea     (6).w
                bra.w   loc_E0198
; ---------------------------------------------------------------------------

loc_E15F2:                              ; DATA XREF: Level_TriggerOSDMessage:off_E10A2↑o
                pea     (unk_BEEBC).l
                clr.l   -(sp)
                pea     (off_14).w
                clr.l   -(sp)
                pea     (1).w
                bra.w   loc_E0634
; ---------------------------------------------------------------------------

loc_E1608:                              ; DATA XREF: Level_TriggerOSDMessage+15C4↑o
                bsr.w   OSD_ClearMessageQueue
                pea     (aBlockDestroyed).l ; "BLOCK DESTROYED !"
                clr.l   -(sp)
                pea     ($A).w
                pea     (5).w
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp
                pea     (aHitTriggerAgai).l ; "HIT TRIGGER AGAIN"
                pea     (6).w
                pea     ($A).w
                clr.l   -(sp)
                clr.l   -(sp)
                bra.w   loc_E14F8
; ---------------------------------------------------------------------------

loc_E163E:                              ; DATA XREF: Level_TriggerOSDMessage+15C6↑o
                pea     (aRampOpen).l   ; "RAMP OPEN !!"
                pea     (5).w
                pea     (off_50).w
                pea     (6).w
                pea     (2).w
                pea     (5).w
                jsr     (a3)
                pea     ($12).w
                jsr     GEMS_PlayJingle
                lea     $1C(sp),sp
                if REGION_EU_CODE
                move.l  #$7A120,d2
                else
                move.l  #off_7A120,d2
                endc
                bra.w   loc_E193E
; ---------------------------------------------------------------------------

loc_E1672:                              ; DATA XREF: Level_TriggerOSDMessage+15C8↑o
                movea.l #aTrigger,a0    ; "TRIGGER "
                movea.l a5,a1
                move.l  (a0)+,(a1)+
                move.l  (a0)+,(a1)+
                move.b  (a0)+,(a1)+
                move.w  ($FF5892).l,d2
                ext.l   d2
                move.l  d2,d0
                move.l  #$C350,d1
                jsr     Math_Multiply_u32
                move.l  d0,d2
                move.l  d2,-(sp)
                move.l  a5,d0
                addq.l  #8,d0
                move.l  d0,-(sp)
                bsr.w   Util_itoa
                addq.l  #8,sp
                move.l  a5,-(sp)
                clr.l   -(sp)
                pea     (off_3C).w
                clr.l   -(sp)
                pea     (1).w
                pea     (1).w
                bra.w   loc_E0ED6
; ---------------------------------------------------------------------------

loc_E16BC:                              ; DATA XREF: Level_TriggerOSDMessage+15E4↑o
                bsr.w   OSD_ClearMessageQueue
                moveq   #0,d0
                addq.w  #1,($FFABB8).l
                move.w  ($FFABB8).l,d0
                move.l  d0,-(sp)
                pea     (aRobotnikBonusX).l ; "ROBOTNIK BONUS X %d"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                move.l  a5,-(sp)
                clr.l   -(sp)
                pea     ($46).w
                pea     (3).w
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                lea     $24(sp),sp
                move.w  ($FF5892).l,d2
                ext.l   d2
                move.l  d2,d0
                move.l  #$C350,d1
                jsr     Math_Multiply_u32
                move.l  d0,d2
                pea     ($58).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E1716:                              ; DATA XREF: Level_TriggerOSDMessage+15EE↑o
                bsr.w   OSD_ClearMessageQueue
                pea     (aGotHim_0).l   ; "GOT HIM !!"
                pea     (6).w
                pea     ($1E).w
                clr.l   -(sp)

loc_E172A:                              ; CODE XREF: Level_TriggerOSDMessage+1CC8↓j
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp
                move.w  ($FF5892).l,d2
                ext.l   d2
                move.l  d2,d0
                move.l  #$C350,d1
                jsr     Math_Multiply_u32
                move.l  d0,d2
                bra.w   loc_E09B8
; ---------------------------------------------------------------------------

loc_E1752:                              ; DATA XREF: Level_TriggerOSDMessage+161A↑o
                                        ; Level_TriggerOSDMessage+161C↑o ...
                bsr.w   OSD_ClearMessageQueue
                cmpi.w  #$2C,d4 ; ','
                bne.s   loc_E1764
                pea     (aEerrr___click).l ; "EERRR...CLICK !"
                bra.s   loc_E1778
; ---------------------------------------------------------------------------

loc_E1764:                              ; CODE XREF: Level_TriggerOSDMessage+1C7A↑j
                cmpi.w  #$2D,d4 ; '-'
                bne.s   loc_E1772
                pea     (asc_BEF2A).l   ; "!! * () * !!"
                bra.s   loc_E1778
; ---------------------------------------------------------------------------

loc_E1772:                              ; CODE XREF: Level_TriggerOSDMessage+1C88↑j
                pea     (asc_BEF38).l   ; "()()()()()()()()()()"

loc_E1778:                              ; CODE XREF: Level_TriggerOSDMessage+1C82↑j
                                        ; Level_TriggerOSDMessage+1C90↑j
                clr.l   -(sp)
                bra.w   loc_E041E
; ---------------------------------------------------------------------------

loc_E177E:                              ; DATA XREF: Level_TriggerOSDMessage+1620↑o
                bsr.w   OSD_ClearMessageQueue
                pea     (aRobotnikSShip).l ; " ()ROBOTNIK'S SHIP()"
                clr.l   -(sp)
                pea     ($5A).w
                bra.w   loc_E192E
; ---------------------------------------------------------------------------

loc_E1792:                              ; DATA XREF: Level_TriggerOSDMessage+1622↑o
                bsr.w   OSD_ClearMessageQueue
                pea     (aBustBlocksFirs).l ; "BUST BLOCKS FIRST!"
                pea     (3).w
                pea     (off_28).w
                pea     (off_4).w
                bra.w   loc_E172A
; ---------------------------------------------------------------------------

loc_E17AC:                              ; DATA XREF: Level_TriggerOSDMessage+1626↑o
                bsr.w   OSD_ClearMessageQueue
                pea     (aSmellMySocks).l ; "SMELL MY SOCKS !!"
                clr.l   -(sp)
                pea     ($5A).w
                bra.w   loc_E128A
; ---------------------------------------------------------------------------

loc_E17C0:                              ; DATA XREF: Level_TriggerOSDMessage+162A↑o
                pea     (aIGotYou).l    ; "I GOT YOU !!"
                clr.l   -(sp)
                pea     ($46).w
                bra.w   loc_E128A
; ---------------------------------------------------------------------------

loc_E17D0:                              ; DATA XREF: Level_TriggerOSDMessage+1630↑o
                pea     (aNotMuchTime).l ; "NOT MUCH TIME !!"
                clr.l   -(sp)
                pea     (off_50).w
                bra.w   loc_E192E
; ---------------------------------------------------------------------------

loc_E17E0:                              ; DATA XREF: Level_TriggerOSDMessage+1632↑o
                pea     (off_78).w
                jsr     (a4)
                bsr.w   OSD_ClearMessageQueue
                pea     (aRobotnikIsGett).l ; "() ROBOTNIK IS GETTING AWAY..."
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                lea     $1C(sp),sp
                pea     (aGoGetHim).l   ; "GO GET HIM !!"
                pea     (6).w
                pea     (off_14).w
                clr.l   -(sp)
                bra.w   loc_E02FC
; ---------------------------------------------------------------------------

loc_E181A:                              ; DATA XREF: Level_TriggerOSDMessage+1636↑o
                pea     (aStrike3YerOut).l ; "STRIKE 3 YER OUT !"

loc_E1820:                              ; CODE XREF: Level_TriggerOSDMessage+1D54↓j
                                        ; Level_TriggerOSDMessage+1D5C↓j
                pea     (off_4).w
                pea     (off_3C).w
                clr.l   -(sp)
                bra.w   loc_E0632
; ---------------------------------------------------------------------------

loc_E182E:                              ; DATA XREF: Level_TriggerOSDMessage+1638↑o
                pea     (aStrike1).l    ; "STRIKE 1 !"
                bra.s   loc_E1820
; ---------------------------------------------------------------------------

loc_E1836:                              ; DATA XREF: Level_TriggerOSDMessage:off_E111A↑o
                pea     (aStrike2).l    ; "STRIKE 2 !"
                bra.s   loc_E1820
; ---------------------------------------------------------------------------

loc_E183E:                              ; DATA XREF: Level_TriggerOSDMessage+1646↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aOuch).l       ; "OUCH !"
                clr.l   -(sp)
                pea     ($1E).w
                bra.w   loc_E0480
; ---------------------------------------------------------------------------

loc_E1854:                              ; DATA XREF: Level_TriggerOSDMessage+1648↑o
                bsr.w   OSD_ClearMessageQueue
                movea.l #$FFABB8,a0
                movea.l a0,a2
                move.w  (a0),d2
                move.w  d2,d3
                andi.l  #$FFFF,d2
                move.l  d2,d0
                move.l  #$C350,d1
                jsr     Math_Multiply_u32
                move.l  d0,d2
                add.l   d2,d2
                move.l  d2,-(sp)
                moveq   #0,d0
                move.w  d3,d0
                move.l  d0,-(sp)
                pea     (aDX100kD).l    ; "%d X 100K =  %d"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $10(sp),sp
                tst.w   (a2)
                beq.s   loc_E18B2
                move.l  a5,-(sp)
                clr.l   -(sp)
                pea     (off_28).w
                pea     (3).w
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E18B2:                              ; CODE XREF: Level_TriggerOSDMessage+1DB8↑j
                movea.l #$FFABBA,a0
                movea.l a0,a2
                tst.w   (a0)
                beq.s   loc_E18DA
                moveq   #0,d0
                move.w  (a2),d0
                move.l  d0,-(sp)
                pea     (aDMoreToGo).l  ; "%d MORE TO GO !"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $C(sp),sp
                move.l  a5,-(sp)
                bra.s   loc_E1928
; ---------------------------------------------------------------------------

loc_E18DA:                              ; CODE XREF: Level_TriggerOSDMessage+1DDC↑j
                bsr.w   OSD_ClearMessageQueue
                pea     (aTotalRobotnikB).l ; "() TOTAL ROBOTNIK BONUS ADDED..."
                clr.l   -(sp)
                pea     ($5A).w
                pea     (3).w
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                move.l  d2,d0
                lsl.l   #2,d0
                add.l   d2,d0
                add.l   d0,d0
                move.l  d0,-(sp)
                move.l  a5,-(sp)
                bsr.w   Util_itoa
                lea     $20(sp),sp
                move.l  a5,-(sp)
                clr.l   -(sp)
                pea     ($5A).w
                pea     (3).w
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp
                pea     (aGoodbyeRobotni).l ; "GOODBYE ROBOTNIK !"

loc_E1928:                              ; CODE XREF: Level_TriggerOSDMessage+1DF8↑j
                clr.l   -(sp)
                pea     ($46).w

