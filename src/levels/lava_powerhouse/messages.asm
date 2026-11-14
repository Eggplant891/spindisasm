; Lava Powerhouse section of Level_TriggerOSDMessage (src/osd/level_messages.asm).
; Shares that function's registers, locals and exit labels.
                feature_default REGION_EU_CODE

Messages_LP:                            ; DATA XREF: Level_TriggerOSDMessage+18E↑o
                move.w  d4,d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #$24,d1 ; '$'
                cmp.l   d1,d0

loc_E0490:
                bhi.w   loc_E193E
                add.l   d0,d0
                move.w  off_E049E(pc,d0.l),d0
                jmp     off_E049E(pc,d0.w)
; ---------------------------------------------------------------------------
off_E049E:      dc.w loc_E04E8-*        ; DATA XREF: Level_TriggerOSDMessage+9B6↑r
                                        ; Level_TriggerOSDMessage:off_E049E↓o ...
                dc.w loc_E050A-off_E049E
                dc.w loc_E0532-off_E049E
                dc.w loc_E055C-off_E049E
                dc.w loc_E0572-off_E049E
                dc.w Alert_TMMultiplier-off_E049E
                dc.w loc_E05EE-off_E049E
                dc.w loc_E061A-off_E049E
                dc.w loc_E063C-off_E049E
                dc.w loc_E0658-off_E049E
                dc.w loc_E067A-off_E049E
                dc.w loc_E069E-off_E049E
                dc.w loc_E06C4-off_E049E
                dc.w loc_E06DE-off_E049E
                dc.w loc_E193E-off_E049E
                dc.w loc_E0706-off_E049E
                dc.w loc_E193E-off_E049E
                dc.w loc_E0724-off_E049E
                dc.w loc_E0750-off_E049E
                dc.w loc_E077C-off_E049E
                dc.w loc_E07A2-off_E049E
                dc.w loc_E07C4-off_E049E
                dc.w loc_E07E4-off_E049E
                dc.w loc_E07FE-off_E049E
                dc.w loc_E0828-off_E049E
                dc.w loc_E0856-off_E049E
                dc.w loc_E087E-off_E049E
                dc.w loc_E089A-off_E049E
                dc.w loc_E193E-off_E049E
                dc.w loc_E08B6-off_E049E
                dc.w loc_E08DC-off_E049E
                dc.w loc_E091C-off_E049E
                dc.w loc_E0946-off_E049E
                dc.w Alert_TMMultiplier-off_E049E
                dc.w loc_E0972-off_E049E
                dc.w loc_E09C0-off_E049E
                dc.w loc_E0972-off_E049E
; ---------------------------------------------------------------------------

loc_E04E8:                              ; DATA XREF: Level_TriggerOSDMessage:off_E049E↑o
                tst.b   d3
                beq.w   loc_DFEB4
                pea     (aGotcha).l     ; "GOTCHA!"
                pea     (6).w
                pea     (off_28).w
                pea     (off_4).w
                clr.l   -(sp)
                pea     (3).w
                bra.w   loc_DFEAE
; ---------------------------------------------------------------------------

loc_E050A:                              ; DATA XREF: Level_TriggerOSDMessage+9C0↑o
                pea     (aTeleporting___).l ; "TELEPORTING..."
                pea     (off_4).w
                pea     ($5A).w
                pea     (3).w
                clr.l   -(sp)
                pea     (7).w

loc_E0522:                              ; CODE XREF: Level_TriggerOSDMessage+FF6↓j
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #off_124F8,d2
                bra.w   loc_E193E
; ---------------------------------------------------------------------------

loc_E0532:                              ; DATA XREF: Level_TriggerOSDMessage+9C2↑o
                pea     (aClosingDrainPl).l ; "CLOSING DRAIN PLUGS!"
                pea     (6).w

loc_E053C:                              ; CODE XREF: Level_TriggerOSDMessage+10A2↓j
                pea     (off_3C).w
                pea     (6).w

loc_E0544:                              ; CODE XREF: Level_TriggerOSDMessage+12D6↓j
                pea     (2).w

loc_E0548:                              ; CODE XREF: Level_TriggerOSDMessage+12EC↓j
                pea     (5).w

loc_E054C:                              ; CODE XREF: Level_TriggerOSDMessage+1386↓j
                                        ; Level_TriggerOSDMessage+1A7C↓j
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #dword_186A0,d2
                bra.w   loc_DFE14
; ---------------------------------------------------------------------------

loc_E055C:                              ; DATA XREF: Level_TriggerOSDMessage+9C4↑o
                tst.b   d3
                beq.w   loc_DFD66
                pea     (aPlugsAreClosed).l ; "PLUGS ARE CLOSED"
                clr.l   -(sp)
                pea     ($5A).w
                bra.w   loc_DFE2E
; ---------------------------------------------------------------------------

loc_E0572:                              ; DATA XREF: Level_TriggerOSDMessage+9C6↑o
                tst.b   d3
                beq.s   loc_E0592
                pea     (aFerronAlarm).l ; "FERRON ALARM!"
                clr.l   -(sp)
                pea     ($5A).w
                clr.l   -(sp)

loc_E0584:                              ; DATA XREF: ROM:00060FD8↑o
                pea     (1).w
                pea     (2).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E0592:                              ; CODE XREF: Level_TriggerOSDMessage+A94↑j
                move.l  #$1388,d2
                bra.w   loc_E011E
; ---------------------------------------------------------------------------

Alert_TMMultiplier:                     ; DATA XREF: Level_TriggerOSDMessage+9C8↑o
                                        ; Level_TriggerOSDMessage+A00↑o
                cmpi.w  #6,d4
                bne.s   loc_E05AA
                move.b  ($FF10A4).l,d0
                bra.s   loc_E05B0
; ---------------------------------------------------------------------------

loc_E05AA:                              ; CODE XREF: Level_TriggerOSDMessage+AC0↑j
                move.b  ($FFEDAA).l,d0

loc_E05B0:                              ; CODE XREF: Level_TriggerOSDMessage+AC8↑j
                ext.w   d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     (aDxMultiplier).l ; "** %dX MULTIPLIER **"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $C(sp),sp
                move.l  a5,-(sp)
                pea     (5).w
                pea     (off_3C).w
                pea     (off_4).w
                pea     (2).w
                pea     (5).w

loc_E05DE:                              ; CODE XREF: Level_TriggerOSDMessage+EF6↓j
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #$C350,d2
                bra.w   loc_DFE14
; ---------------------------------------------------------------------------

loc_E05EE:                              ; DATA XREF: Level_TriggerOSDMessage+9CA↑o
                tst.b   d3
                beq.s   loc_E0610
                pea     (aLuckyAgain?).l ; "LUCKY AGAIN?"
                pea     (6).w
                pea     (off_28).w
                pea     (2).w
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E0610:                              ; CODE XREF: Level_TriggerOSDMessage+B10↑j
                move.l  #$3A98,d2
                bra.w   loc_DFF38
; ---------------------------------------------------------------------------

loc_E061A:                              ; DATA XREF: Level_TriggerOSDMessage+9CC↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aBogusMan___).l ; "BOGUS, MAN..."
                pea     (1).w
                pea     (off_3C).w
                pea     (5).w

loc_E0632:                              ; CODE XREF: Level_TriggerOSDMessage+DB6↓j
                                        ; Level_TriggerOSDMessage+17AE↓j ...
                clr.l   -(sp)

loc_E0634:                              ; CODE XREF: Level_TriggerOSDMessage+1B24↓j
                pea     (off_4).w
                bra.w   loc_E1938
; ---------------------------------------------------------------------------

loc_E063C:                              ; DATA XREF: Level_TriggerOSDMessage+9CE↑o
                pea     (aPressureBonus).l ; "* PRESSURE BONUS *"
                pea     (3).w
                pea     (off_28).w
                clr.l   -(sp)
                pea     (2).w
                pea     (5).w
                bra.w   loc_E1938
; ---------------------------------------------------------------------------

loc_E0658:                              ; DATA XREF: Level_TriggerOSDMessage+9D0↑o
                pea     (aCoolingDownBon).l ; "** COOLING DOWN BONUS **"
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w

loc_E0668:                              ; CODE XREF: Level_TriggerOSDMessage+119C↓j
                pea     (2).w
                pea     (5).w

loc_E0670:                              ; CODE XREF: Level_TriggerOSDMessage+1034↓j
                jsr     (a3)
                lea     $18(sp),sp
                bra.w   loc_DFDE2
; ---------------------------------------------------------------------------

loc_E067A:                              ; DATA XREF: Level_TriggerOSDMessage+9D2↑o
                tst.b   d3
                beq.w   loc_DFFBA
                pea     (aSteamArena).l ; "() STEAM ARENA ()"
                pea     (off_4).w
                pea     (off_3C).w
                pea     (5).w
                pea     (2).w
                pea     (6).w
                bra.w   loc_DFFB4
; ---------------------------------------------------------------------------

loc_E069E:                              ; DATA XREF: Level_TriggerOSDMessage+9D4↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aClucksAreComin).l ; "CLUCKS ARE COMING!"
                clr.l   -(sp)
                pea     (off_8C).w
                clr.l   -(sp)
                pea     (1).w
                pea     (2).w
                jsr     (a3)
                lea     $18(sp),sp
                bra.w   loc_E011E
; ---------------------------------------------------------------------------

loc_E06C4:                              ; DATA XREF: Level_TriggerOSDMessage+9D6↑o
                pea     (aBustingDoor___).l ; "BUSTING DOOR..."
                pea     (6).w
                pea     (1).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (6).w
                bra.w   loc_DFF02
; ---------------------------------------------------------------------------

loc_E06DE:                              ; DATA XREF: Level_TriggerOSDMessage+9D8↑o
                tst.b   d3
                beq.w   loc_E0362
                pea     (aGoingDown?).l ; "() GOING DOWN? ()"
                pea     (2).w
                pea     (off_3C).w
                pea     (off_4).w
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp
                bra.w   loc_E0362
; ---------------------------------------------------------------------------

loc_E0706:                              ; DATA XREF: Level_TriggerOSDMessage+9DC↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aDestroyTheEvil).l ; "DESTROY THE EVIL ROBOILER!"
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w

loc_E071C:                              ; CODE XREF: Level_TriggerOSDMessage+16E2↓j
                pea     (2).w
                bra.w   loc_E02FE
; ---------------------------------------------------------------------------

loc_E0724:                              ; DATA XREF: Level_TriggerOSDMessage+9E0↑o
                tst.b   d3
                beq.s   loc_E0746
                pea     (aGettingScared?).l ; "GETTING SCARED?"
                pea     (3).w
                pea     (off_3C).w

loc_E0736:                              ; CODE XREF: Level_TriggerOSDMessage+123A↓j
                pea     (off_4).w
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E0746:                              ; CODE XREF: Level_TriggerOSDMessage+C46↑j
                move.l  #$3A98,d2
                bra.w   loc_E019E
; ---------------------------------------------------------------------------

loc_E0750:                              ; DATA XREF: Level_TriggerOSDMessage+9E2↑o
                tst.b   d3
                beq.s   loc_E0772
                pea     (aGoingDown?_0).l ; "() GOING DOWN? ()"
                pea     (3).w
                pea     (off_78).w
                pea     (off_4).w
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E0772:                              ; CODE XREF: Level_TriggerOSDMessage+C72↑j
                move.l  #$1388,d2
                bra.w   loc_E019E
; ---------------------------------------------------------------------------

loc_E077C:                              ; DATA XREF: Level_TriggerOSDMessage+9E4↑o
                pea     (aOhNoooOO___).l ; "OH, NOOO O O..."
                pea     (5).w
                pea     ($5A).w
                pea     (off_4).w
                clr.l   -(sp)
                pea     (off_4).w
                jsr     (a3)
                lea     $18(sp),sp
                pea     ($5F).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E07A2:                              ; DATA XREF: Level_TriggerOSDMessage+9E6↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aGotHim).l     ; "GOT HIM!"
                pea     (3).w
                pea     (off_28).w
                pea     (off_4).w

loc_E07BA:                              ; CODE XREF: Level_TriggerOSDMessage+DD2↓j
                clr.l   -(sp)
                pea     (3).w
                bra.w   loc_E1938
; ---------------------------------------------------------------------------

loc_E07C4:                              ; DATA XREF: Level_TriggerOSDMessage+9E8↑o
                tst.b   d3
                beq.w   loc_DFFBA
                pea     (aRightOnSonic).l ; "RIGHT ON, SONIC!"
                pea     (6).w
                pea     (off_28).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (off_4).w
                bra.w   loc_DFFB4
; ---------------------------------------------------------------------------

loc_E07E4:                              ; DATA XREF: Level_TriggerOSDMessage+9EA↑o
                if REGION_EU_CODE
                bsr.w   OSD_ClearMessageQueue
                else
                tst.b   d3
                beq.w   loc_DFF08
                endc
                pea     (aTotalAction).l ; "** TOTAL ACTION **"
                pea     (6).w
                pea     (off_28).w

loc_E07F8:                              ; CODE XREF: Level_TriggerOSDMessage+1340↓j
                clr.l   -(sp)
                bra.w   loc_DFEFC
; ---------------------------------------------------------------------------

loc_E07FE:                              ; DATA XREF: Level_TriggerOSDMessage+9EC↑o
                tst.b   d3
                beq.s   loc_E081E

loc_E0802:                              ; DATA XREF: ROM:00058FDC↑o
                pea     (aLightAllGatesF).l ; "LIGHT ALL GATES FOR EXTRA MULTIPLIER"
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E081E:                              ; CODE XREF: Level_TriggerOSDMessage+D20↑j
                move.l  #$C350,d2
                bra.w   loc_DFE5A
; ---------------------------------------------------------------------------

loc_E0828:                              ; DATA XREF: Level_TriggerOSDMessage+9EE↑o
                tst.b   d3
                beq.s   loc_E0848
                pea     (aCoolLoop).l   ; "** COOL LOOP **"
                clr.l   -(sp)
                pea     ($5A).w
                clr.l   -(sp)
                pea     (1).w
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E0848:                              ; CODE XREF: Level_TriggerOSDMessage+D4A↑j
                move.l  #$61A8,d2

loc_E084E:                              ; CODE XREF: Level_TriggerOSDMessage+D9C↓j
                                        ; Level_TriggerOSDMessage+11C4↓j
                pea     ($4E).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E0856:                              ; DATA XREF: Level_TriggerOSDMessage+9F0↑o
                tst.b   d3
                beq.s   loc_E0876
                pea     (aYeaah).l      ; "YEAAH!!"
                pea     (3).w
                pea     ($1E).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (1).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E0876:                              ; CODE XREF: Level_TriggerOSDMessage+D78↑j
                move.l  #$C350,d2
                bra.s   loc_E084E
; ---------------------------------------------------------------------------

loc_E087E:                              ; DATA XREF: Level_TriggerOSDMessage+9F2↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aJumpToDropDown).l ; "JUMP TO DROP DOWN"
                pea     (5).w
                pea     ($5A).w

loc_E0892:                              ; CODE XREF: Level_TriggerOSDMessage+13AC↓j
                pea     (6).w
                bra.w   loc_E0632
; ---------------------------------------------------------------------------

loc_E089A:                              ; DATA XREF: Level_TriggerOSDMessage+9F4↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aJumpInsideRobo).l ; "JUMP INSIDE ROBOILER!"
                pea     (off_4).w
                pea     ($32).w
                pea     (6).w
                bra.w   loc_E07BA
; ---------------------------------------------------------------------------

loc_E08B6:                              ; DATA XREF: Level_TriggerOSDMessage+9F8↑o
                pea     (aHitItAgain___).l ; "HIT IT AGAIN..."
                pea     (6).w
                pea     (off_28).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (1).w

loc_E08CC:                              ; CODE XREF: Level_TriggerOSDMessage+1A3A↓j
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #$1388,d2
                bra.w   loc_DFD3C
; ---------------------------------------------------------------------------

loc_E08DC:                              ; DATA XREF: Level_TriggerOSDMessage+9FA↑o
                pea     (a500000_0).l   ; "500,000"
                pea     (6).w
                pea     ($A).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (2).w
                jsr     (a3)
                pea     (aEmeraldShaft).l ; "* EMERALD SHAFT *"
                pea     (5).w
                pea     (off_3C).w
                pea     (3).w
                clr.l   -(sp)
                pea     (1).w
                jsr     (a3)
                lea     $30(sp),sp
                if REGION_EU_CODE
                move.l  #$7A120,d2
                else
                move.l  #off_7A120,d2
                endc
                bra.w   loc_DFE14
; ---------------------------------------------------------------------------

loc_E091C:                              ; DATA XREF: Level_TriggerOSDMessage+9FC↑o
                tst.b   d3
                beq.s   loc_E093C
                pea     (aLetSBoogie___).l ; "LET'S BOOGIE..."
                clr.l   -(sp)
                pea     (off_14).w
                clr.l   -(sp)
                pea     (1).w
                pea     (off_4).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E093C:                              ; CODE XREF: Level_TriggerOSDMessage+E3E↑j
                move.l  #$3A98,d2
                bra.w   loc_DFF60
; ---------------------------------------------------------------------------

loc_E0946:                              ; DATA XREF: Level_TriggerOSDMessage+9FE↑o
                tst.b   d3
                beq.s   loc_E0968
                pea     (aRoboheadDown).l ; "ROBOHEAD DOWN!"
                pea     (2).w
                pea     ($1E).w
                pea     (5).w
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E0968:                              ; CODE XREF: Level_TriggerOSDMessage+E68↑j
                move.l  #off_124F8,d2
                bra.w   loc_DFF90
; ---------------------------------------------------------------------------

loc_E0972:                              ; DATA XREF: Level_TriggerOSDMessage+A02↑o
                                        ; Level_TriggerOSDMessage+A06↑o
                cmpi.w  #$23,d4 ; '#'
                bne.s   loc_E0980
                pea     (aDoor).l       ; "DOOR"
                bra.s   loc_E0986
; ---------------------------------------------------------------------------

loc_E0980:                              ; CODE XREF: Level_TriggerOSDMessage+E96↑j
                pea     (aCork).l       ; "CORK"

loc_E0986:                              ; CODE XREF: Level_TriggerOSDMessage+E9E↑j
                pea     (aBustSFirst___).l ; "BUST %s FIRST..."
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                if REGION_EU_CODE
                else
                lea     $C(sp),sp
                endc
                move.l  a5,-(sp)
                pea     (6).w
                pea     (off_14).w
                pea     (off_4).w
                clr.l   -(sp)
                pea     (3).w

loc_E09AC:                              ; CODE XREF: Level_TriggerOSDMessage+1228↓j
                                        ; Level_TriggerOSDMessage+1550↓j
                jsr     (a3)
                if REGION_EU_CODE
                lea     $24(a7),a7
                else
                lea     $18(sp),sp
                move.l  #$C350,d2
                endc

loc_E09B8:                              ; CODE XREF: Level_TriggerOSDMessage+1C6E↓j
                pea     (off_78).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E09C0:                              ; DATA XREF: Level_TriggerOSDMessage+A04↑o
                pea     (aDoorOpen).l   ; "DOOR OPEN!"
                pea     (6).w
                pea     ($A).w
                clr.l   -(sp)

loc_E09D0:                              ; CODE XREF: Level_TriggerOSDMessage+13C2↓j
                clr.l   -(sp)
                pea     (7).w
                bra.w   loc_E05DE
; ---------------------------------------------------------------------------

