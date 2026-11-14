; The Machine section of Level_TriggerOSDMessage (src/osd/level_messages.asm).
; Shares that function's registers, locals and exit labels.
                feature_default REGION_EU_CODE

Messages_TM:                            ; DATA XREF: Level_TriggerOSDMessage+190↑o
                move.w  d4,d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #$32,d1 ; '2'
                cmp.l   d1,d0
                bhi.w   loc_E193E
                add.l   d0,d0
                move.w  off_E09F2(pc,d0.l),d0
                jmp     off_E09F2(pc,d0.w)
; ---------------------------------------------------------------------------
off_E09F2:      dc.w loc_E0A58-*        ; DATA XREF: Level_TriggerOSDMessage+F0A↑r
                                        ; Level_TriggerOSDMessage:off_E09F2↓o ...
                dc.w loc_E0A84-off_E09F2
                dc.w loc_E0A98-off_E09F2
                dc.w Alert_TMWheelStopped-off_E09F2
                dc.w loc_E0B18-off_E09F2
                dc.w loc_E0B4E-off_E09F2
                dc.w Alert_TMWheelStopped-off_E09F2
                dc.w loc_E0B18-off_E09F2
                dc.w loc_E0B56-off_E09F2
                dc.w loc_E0B86-off_E09F2
                dc.w loc_E0BA4-off_E09F2
                dc.w loc_E0B56-off_E09F2
                dc.w loc_E0BC0-off_E09F2
                dc.w loc_E0BE4-off_E09F2
                dc.w loc_E0C14-off_E09F2
                dc.w loc_E0C40-off_E09F2
                dc.w loc_E0C50-off_E09F2
                dc.w loc_E0C80-off_E09F2
                dc.w loc_E0CA8-off_E09F2
                dc.w loc_E0CBE-off_E09F2
                dc.w loc_E0CF0-off_E09F2
                dc.w loc_E0D0C-off_E09F2
                dc.w Alert_TMPistonLights-off_E09F2
                dc.w loc_E0D52-off_E09F2
                dc.w loc_E0D7A-off_E09F2
                dc.w loc_E0D9A-off_E09F2
                dc.w loc_E193E-off_E09F2
                dc.w loc_E0DA4-off_E09F2
                dc.w loc_E0DBA-off_E09F2
                dc.w loc_E0DD0-off_E09F2
                dc.w loc_E0E0C-off_E09F2
                dc.w loc_E193E-off_E09F2
                dc.w loc_E193E-off_E09F2
                dc.w loc_E0E24-off_E09F2
                dc.w loc_E0E4C-off_E09F2
                dc.w loc_E0E6A-off_E09F2
                dc.w loc_E0E80-off_E09F2
                dc.w loc_E0E90-off_E09F2
                dc.w loc_E0EA6-off_E09F2
                dc.w loc_E0EBE-off_E09F2
                dc.w loc_E0EE0-off_E09F2
                dc.w loc_E0F02-off_E09F2
                dc.w loc_E0F2A-off_E09F2
                dc.w loc_E0F44-off_E09F2
                dc.w loc_E0F6A-off_E09F2
                dc.w loc_E0F92-off_E09F2
                dc.w loc_E0FDA-off_E09F2
                dc.w loc_E1018-off_E09F2
                dc.w loc_E1034-off_E09F2
                dc.w loc_E1066-off_E09F2
                dc.w loc_E0A98-off_E09F2
; ---------------------------------------------------------------------------

loc_E0A58:                              ; DATA XREF: Level_TriggerOSDMessage:off_E09F2↑o
                pea     (aEnteringLiftSh).l ; "ENTERING LIFT SHAFT"
                pea     (off_4).w
                pea     ($32).w
                pea     (1).w

loc_E0A6A:                              ; CODE XREF: Level_TriggerOSDMessage+FB6↓j
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #$61A8,d2
                pea     ($7B).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E0A84:                              ; DATA XREF: Level_TriggerOSDMessage+F14↑o
                pea     (aFindOtherGems).l ; "FIND OTHER GEMS!"
                pea     (off_4).w
                pea     ($32).w
                pea     (2).w
                bra.s   loc_E0A6A
; ---------------------------------------------------------------------------

loc_E0A98:                              ; DATA XREF: Level_TriggerOSDMessage+F16↑o
                                        ; Level_TriggerOSDMessage+F76↑o
                cmpi.w  #$33,d4 ; '3'
                bne.s   loc_E0AA6
                move.b  ($FF5751).l,d0
                bra.s   loc_E0AAC
; ---------------------------------------------------------------------------

loc_E0AA6:                              ; CODE XREF: Level_TriggerOSDMessage+FBC↑j
                move.b  ($FF5752).l,d0

loc_E0AAC:                              ; CODE XREF: Level_TriggerOSDMessage+FC4↑j
                ext.w   d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     (aPowerChamberDx).l ; "POWER CHAMBER %dX"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $C(sp),sp
                move.l  a5,-(sp)
                clr.l   -(sp)
                pea     ($5A).w
                clr.l   -(sp)
                pea     (1).w
                pea     (5).w
                bra.w   loc_E0522
; ---------------------------------------------------------------------------

Alert_TMWheelStopped:                   ; DATA XREF: Level_TriggerOSDMessage+F18↑o
                                        ; Level_TriggerOSDMessage+F1E↑o
                cmpi.w  #4,d4
                bne.s   loc_E0AE8
                pea     (aLeft).l       ; "LEFT"
                bra.s   loc_E0AEE
; ---------------------------------------------------------------------------

loc_E0AE8:                              ; CODE XREF: Level_TriggerOSDMessage+FFE↑j
                pea     (aRight).l      ; "RIGHT"

loc_E0AEE:                              ; CODE XREF: Level_TriggerOSDMessage+1006↑j
                pea     (aSWheelStopped).l ; "* %s WHEEL STOPPED *"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $C(sp),sp
                move.l  a5,-(sp)
                clr.l   -(sp)
                pea     ($5A).w
                pea     (3).w
                pea     (1).w
                pea     (7).w
                bra.w   loc_E0670
; ---------------------------------------------------------------------------

loc_E0B18:                              ; DATA XREF: Level_TriggerOSDMessage+F1A↑o
                                        ; Level_TriggerOSDMessage+F20↑o
                cmpi.w  #5,d4
                bne.s   loc_E0B26
                pea     (aLeft).l       ; "LEFT"
                bra.s   loc_E0B2C
; ---------------------------------------------------------------------------

loc_E0B26:                              ; CODE XREF: Level_TriggerOSDMessage+103C↑j
                pea     (aRight).l      ; "RIGHT"

loc_E0B2C:                              ; CODE XREF: Level_TriggerOSDMessage+1044↑j
                pea     (aSpinningSWheel).l ; "SPINNING %s WHEEL..."
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $C(sp),sp
                move.l  a5,-(sp)

loc_E0B40:                              ; CODE XREF: Level_TriggerOSDMessage+1074↓j
                clr.l   -(sp)
                pea     ($5A).w
                pea     (3).w
                bra.w   loc_E03D4
; ---------------------------------------------------------------------------

loc_E0B4E:                              ; DATA XREF: Level_TriggerOSDMessage+F1C↑o
                pea     (aShortCircuit).l ; "!!! SHORT CIRCUIT !!!"
                bra.s   loc_E0B40
; ---------------------------------------------------------------------------

loc_E0B56:                              ; DATA XREF: Level_TriggerOSDMessage+F22↑o
                                        ; Level_TriggerOSDMessage+F28↑o
                cmpi.w  #9,d4
                bne.s   loc_E0B64
                pea     (aLeft).l       ; "LEFT"
                bra.s   loc_E0B6A
; ---------------------------------------------------------------------------

loc_E0B64:                              ; CODE XREF: Level_TriggerOSDMessage+107A↑j
                pea     (aRight).l      ; "RIGHT"

loc_E0B6A:                              ; CODE XREF: Level_TriggerOSDMessage+1082↑j
                pea     (aSDrainPlugOn).l ; "%s DRAIN PLUG ON"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $C(sp),sp
                move.l  a5,-(sp)
                pea     (5).w
                bra.w   loc_E053C
; ---------------------------------------------------------------------------

loc_E0B86:                              ; DATA XREF: Level_TriggerOSDMessage+F24↑o
                pea     (aRadicalShootin).l ; "RADICAL SHOOTIN'"
                pea     (6).w
                pea     ($32).w
                pea     (off_4).w
                pea     (2).w
                pea     (7).w
                bra.w   loc_DFD8E
; ---------------------------------------------------------------------------

loc_E0BA4:                              ; DATA XREF: Level_TriggerOSDMessage+F26↑o
                pea     (aRightOnTarget).l ; "RIGHT ON TARGET!"
                pea     (off_4).w
                pea     ($1E).w
                pea     (3).w
                clr.l   -(sp)
                pea     (off_4).w
                bra.w   loc_DFD30
; ---------------------------------------------------------------------------

loc_E0BC0:                              ; DATA XREF: Level_TriggerOSDMessage+F2A↑o
                pea     (aPlugBusted).l ; "PLUG BUSTED!"
                pea     (6).w
                pea     (1).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (2).w
                jsr     (a3)
                lea     $18(sp),sp
                pea     ($2A).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E0BE4:                              ; DATA XREF: Level_TriggerOSDMessage+F2C↑o
                pea     (aRapidTransport).l ; "RAPID TRANSPORT..."
                pea     (off_4).w
                pea     (off_3C).w

loc_E0BF2:                              ; CODE XREF: Level_TriggerOSDMessage+116E↓j
                pea     (3).w
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #off_124F8,d2

loc_E0C08:                              ; CODE XREF: Level_TriggerOSDMessage+1296↓j
                pea     (off_60).w
                jsr     (a4)
                addq.l  #4,sp
                bra.w   loc_DFE8A
; ---------------------------------------------------------------------------

loc_E0C14:                              ; DATA XREF: Level_TriggerOSDMessage+F2E↑o
                pea     (aSorryGoingNowh).l ; "SORRY, GOING NOWHERE"
                pea     (5).w
                pea     (off_3C).w
                pea     (5).w
                clr.l   -(sp)
                pea     (2).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #$3A98,d2

loc_E0C38:                              ; CODE XREF: Level_TriggerOSDMessage+12B6↓j
                pea     (off_60).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E0C40:                              ; DATA XREF: Level_TriggerOSDMessage+F30↑o
                pea     (aFindHiddenEmer).l ; "FIND HIDDEN EMERALD"
                pea     (off_4).w
                pea     ($32).w
                bra.s   loc_E0BF2
; ---------------------------------------------------------------------------

loc_E0C50:                              ; DATA XREF: Level_TriggerOSDMessage+F32↑o
                move.b  ($FF10A4).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     (aDxMultiplier).l ; "** %dX MULTIPLIER **"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $C(sp),sp
                move.l  a5,-(sp)
                pea     (off_4).w
                pea     (off_3C).w
                pea     (off_4).w
                bra.w   loc_E0668
; ---------------------------------------------------------------------------

loc_E0C80:                              ; DATA XREF: Level_TriggerOSDMessage+F34↑o
                pea     (aTotalMega_looo).l ; "TOTAL MEGA_LOOO OO O P..."
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                pea     (2).w
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #dword_30D40,d2
                bra.w   loc_E084E
; ---------------------------------------------------------------------------

loc_E0CA8:                              ; DATA XREF: Level_TriggerOSDMessage+F36↑o
                pea     (aBigMistake).l ; "() BIG MISTAKE ()"
                pea     (6).w
                pea     (1).w
                clr.l   -(sp)
                clr.l   -(sp)
                bra.w   loc_DFED4
; ---------------------------------------------------------------------------

loc_E0CBE:                              ; DATA XREF: Level_TriggerOSDMessage+F38↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aUltraCoolSlide).l ; "* ULTRA COOL SLIDE *"
                pea     (2).w
                pea     (off_28).w
                pea     (5).w
                clr.l   -(sp)
                pea     (1).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #dword_186A0,d2
                pea     ($41).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E0CF0:                              ; DATA XREF: Level_TriggerOSDMessage+F3A↑o
                pea     (aBusterBusted).l ; "BUSTER BUSTED!"
                pea     (1).w
                pea     (off_28).w
                pea     (6).w
                clr.l   -(sp)
                pea     (off_4).w
                if REGION_EU_CODE
eu_0E0628:
                jsr     (a3)
                lea     $18(a7),a7
                move.l  #$C350,d2
                bra.w   loc_E09B8
                else
                bra.w   loc_E09AC
                endc
; ---------------------------------------------------------------------------

loc_E0D0C:                              ; DATA XREF: Level_TriggerOSDMessage+F3C↑o
                pea     (aDoTheFlipperCa).l ; "DO THE FLIPPER CATCH!"
                pea     (6).w
                pea     ($A).w
                bra.w   loc_E0736
; ---------------------------------------------------------------------------

Alert_TMPistonLights:                   ; DATA XREF: Level_TriggerOSDMessage+F3E↑o
                move.w  ($FF5756).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     (aPistonLightsDx).l ; "PISTON LIGHTS %dX"
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $C(sp),sp
                move.l  a5,-(sp)
                pea     (6).w
                pea     (off_28).w
                pea     (off_4).w
                clr.l   -(sp)

loc_E0D4A:                              ; CODE XREF: Level_TriggerOSDMessage+1758↓j
                pea     (5).w
                bra.w   loc_DFFFA
; ---------------------------------------------------------------------------

loc_E0D52:                              ; DATA XREF: Level_TriggerOSDMessage+F40↑o
                pea     (aBadMoveBro___).l ; "BAD MOVE, BRO..."
                pea     (1).w
                pea     (off_28).w
                pea     (1).w
                clr.l   -(sp)
                pea     (2).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #$1388,d2
                bra.w   loc_E0C08
; ---------------------------------------------------------------------------

loc_E0D7A:                              ; DATA XREF: Level_TriggerOSDMessage+F42↑o
                pea     (aFlipperUp).l  ; "FLIPPER UP!"
                pea     (6).w
                pea     (1).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (1).w
                jsr     (a3)
                lea     $18(sp),sp
                bra.w   loc_E0C38
; ---------------------------------------------------------------------------

loc_E0D9A:                              ; DATA XREF: Level_TriggerOSDMessage+F44↑o
                move.l  #$1388,d2
                bra.w   loc_DFF38
; ---------------------------------------------------------------------------

loc_E0DA4:                              ; DATA XREF: Level_TriggerOSDMessage+F48↑o
                pea     (aCellOpen).l   ; "* CELL OPEN *"
                pea     (2).w
                pea     (off_28).w
                pea     (5).w
                bra.w   loc_E0544
; ---------------------------------------------------------------------------

loc_E0DBA:                              ; DATA XREF: Level_TriggerOSDMessage+F4A↑o
                pea     (aEmeraldRelease).l ; "EMERALD RELEASED"
                pea     (6).w
                pea     (1).w
                clr.l   -(sp)
                clr.l   -(sp)
                bra.w   loc_E0548
; ---------------------------------------------------------------------------

loc_E0DD0:                              ; DATA XREF: Level_TriggerOSDMessage+F4C↑o
                pea     (aAllCellsOpen).l ; "ALL CELLS OPEN"
                pea     (off_4).w
                pea     (off_28).w
                pea     (3).w
                pea     (2).w
                pea     (5).w
                jsr     (a3)
                lea     $18(sp),sp
                pea     (a500000_1).l   ; "** 500,000 **"
                pea     (6).w
                pea     (1).w
                clr.l   -(sp)

loc_E0E00:                              ; DATA XREF: ROM:0002A814↑o
                                        ; ROM:0002A8B8↑o
                pea     (2).w
                pea     (7).w
                bra.w   loc_DFDD6
; ---------------------------------------------------------------------------

loc_E0E0C:                              ; DATA XREF: Level_TriggerOSDMessage+F4E↑o
                tst.b   d3
                beq.w   loc_DFF08
                pea     (aUnlocking___).l ; "UNLOCKING..."
                pea     (6).w
                pea     (1).w
                bra.w   loc_E07F8
; ---------------------------------------------------------------------------

loc_E0E24:                              ; DATA XREF: Level_TriggerOSDMessage+F54↑o
                pea     (aDestroyTheVeg_).l ; "DESTROY THE VEG_O MACHINE!!!"
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                pea     (2).w
                pea     (5).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #$C350,d2
                bra.w   loc_DFDE2
; ---------------------------------------------------------------------------

loc_E0E4C:                              ; DATA XREF: Level_TriggerOSDMessage+F56↑o
                pea     (aSurgeActivated).l ; "SURGE ACTIVATED"
                pea     (off_4).w
                pea     ($32).w
                pea     (6).w
                pea     (2).w
                pea     (7).w
                bra.w   loc_E054C
; ---------------------------------------------------------------------------

loc_E0E6A:                              ; DATA XREF: Level_TriggerOSDMessage+F58↑o
                pea     (aCMonLetSDoIt).l ; "C'MON, LET'S DO IT!"
                pea     (6).w
                pea     (1).w
                clr.l   -(sp)
                clr.l   -(sp)
                bra.w   loc_DFFDA
; ---------------------------------------------------------------------------

loc_E0E80:                              ; DATA XREF: Level_TriggerOSDMessage+F5A↑o
                pea     (aNeverGiveUp).l ; "NEVER GIVE UP!"
                clr.l   -(sp)
                pea     (off_28).w
                bra.w   loc_E0892
; ---------------------------------------------------------------------------

loc_E0E90:                              ; DATA XREF: Level_TriggerOSDMessage+F5C↑o
                pea     (aPlatformStoppe).l ; "PLATFORM STOPPED"
                pea     (1).w
                pea     (off_28).w
                pea     (1).w
                bra.w   loc_E09D0
; ---------------------------------------------------------------------------

loc_E0EA6:                              ; DATA XREF: Level_TriggerOSDMessage+F5E↑o
                pea     (aPlatformStarte).l ; "PLATFORM STARTED"
                pea     (1).w
                pea     (off_28).w
                pea     (1).w
                clr.l   -(sp)
                bra.w   loc_E0046
; ---------------------------------------------------------------------------

loc_E0EBE:                              ; DATA XREF: Level_TriggerOSDMessage+F60↑o
                pea     (aLoopOfDeceptio).l ; "LOOP OF DECEPTION"
                pea     (off_4).w
                pea     (off_28).w
                pea     (5).w
                clr.l   -(sp)
                pea     (2).w

loc_E0ED6:                              ; CODE XREF: Level_TriggerOSDMessage+1BD8↓j
                jsr     (a3)
                lea     $18(sp),sp
                bra.w   loc_DFE5A
; ---------------------------------------------------------------------------

loc_E0EE0:                              ; DATA XREF: ROM:0002A038↑o
                                        ; Level_TriggerOSDMessage+F62↑o
                pea     (aWrongWay?).l  ; "WRONG WAY?"
                pea     (off_4).w
                pea     ($1E).w
                pea     (3).w
                clr.l   -(sp)
                pea     (2).w
                jsr     (a3)
                lea     $18(sp),sp
                bra.w   loc_DFF38
; ---------------------------------------------------------------------------

loc_E0F02:                              ; DATA XREF: Level_TriggerOSDMessage+F64↑o
                pea     (aAnimalPrison).l ; "() ANIMAL PRISON ()"
                pea     (5).w
                pea     (off_3C).w
                pea     (5).w
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #$3A98,d2
                bra.w   loc_E011E
; ---------------------------------------------------------------------------

loc_E0F2A:                              ; DATA XREF: Level_TriggerOSDMessage+F66↑o
                pea     (aYeaahSonic).l ; "YEAAH, SONIC!"
                pea     (6).w
                pea     (1).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (off_4).w
                bra.w   loc_DFFFA
; ---------------------------------------------------------------------------

loc_E0F44:                              ; DATA XREF: Level_TriggerOSDMessage+F68↑o
                pea     (aGoingDoooOOWN_).l ; "GOING DOOO O O W N..."
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #$3A98,d2
                bra.w   loc_E01C8
; ---------------------------------------------------------------------------

loc_E0F6A:                              ; DATA XREF: Level_TriggerOSDMessage+F6A↑o
                pea     (aSmashing).l   ; "SMASHING!!!"
                pea     (6).w
                pea     (1).w
                pea     (3).w
                clr.l   -(sp)
                pea     (2).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #$3A98,d2
                bra.w   loc_E024C
; ---------------------------------------------------------------------------

loc_E0F92:                              ; DATA XREF: Level_TriggerOSDMessage+F6C↑o
                pea     (aBothTubesBuste).l ; "BOTH TUBES BUSTED... ALL ANIMALS FREE!!"...
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                pea     (2).w
                pea     (7).w
                jsr     (a3)
                pea     (aNowShootInside).l ; "NOW, SHOOT INSIDE!"
                clr.l   -(sp)
                pea     (off_3C).w
                clr.l   -(sp)
                pea     (1).w
                pea     (2).w
                jsr     (a3)
                lea     $30(sp),sp
                if REGION_EU_CODE
                move.l  #$7A120,d2
loc_E0FCE:
                pea     ($6B).w
                else
                move.l  #off_7A120,d2

loc_E0FCE:                              ; CODE XREF: Level_TriggerOSDMessage+1536↓j
                pea     ($6A).w
                endc
                jsr     (a4)
                addq.l  #4,sp
                bra.w   loc_DFDE2
; ---------------------------------------------------------------------------

loc_E0FDA:                              ; DATA XREF: Level_TriggerOSDMessage+F6E↑o
                pea     (aInfluxTubeDest).l ; "INFLUX TUBE DESTROYED..."
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                pea     (2).w
                pea     (6).w
                jsr     (a3)
                pea     (aGetTheOtherOne).l ; "GET THE OTHER ONE!"
                clr.l   -(sp)
                pea     (off_3C).w
                clr.l   -(sp)
                pea     (1).w
                pea     (1).w
                jsr     (a3)
                lea     $30(sp),sp
                move.l  #dword_186A0,d2
                bra.s   loc_E0FCE
; ---------------------------------------------------------------------------

loc_E1018:                              ; DATA XREF: Level_TriggerOSDMessage+F70↑o
                pea     (aBustTubesFirst).l ; "BUST TUBES FIRST!"
                pea     (off_4).w
                pea     (off_3C).w
                pea     (3).w
                clr.l   -(sp)
                pea     (2).w
                if REGION_EU_CODE
                bra.w   eu_0E0628
                else
                bra.w   loc_E09AC
                endc
; ---------------------------------------------------------------------------

loc_E1034:                              ; DATA XREF: Level_TriggerOSDMessage+F72↑o
                tst.b   d3
                beq.s   loc_E105A
                pea     (aYeahYeahYeah).l ; "YEAH! YEAH! YEAH!"
                pea     (6).w
                pea     (1).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                pea     ($5B).w
                jsr     (a4)
                lea     $1C(sp),sp

loc_E105A:                              ; CODE XREF: Level_TriggerOSDMessage+1556↑j
                pea     (off_38).w
                jsr     (a4)
                addq.l  #4,sp
                bra.w   loc_DFF08
; ---------------------------------------------------------------------------

loc_E1066:                              ; DATA XREF: Level_TriggerOSDMessage+F74↑o
                pea     (aOverheating).l ; "! OVERHEATING !"
                clr.l   -(sp)
                pea     (off_3C).w
                clr.l   -(sp)
                pea     (1).w
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #$61A8,d2
                bra.w   loc_E011E
; ---------------------------------------------------------------------------

