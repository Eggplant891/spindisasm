; Toxic Caves section of Level_TriggerOSDMessage (src/osd/level_messages.asm).
; Shares that function's registers, locals and exit labels.
                feature_default REGION_EU_CODE

Messages_TC:                            ; DATA XREF: Level_TriggerOSDMessage:off_DFC6C↑o
                move.w  d4,d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #$44,d1 ; 'D'
                cmp.l   d1,d0
                bhi.w   loc_E193E
                add.l   d0,d0
                move.w  off_DFC8C(pc,d0.l),d0
                jmp     off_DFC8C(pc,d0.w)
; ---------------------------------------------------------------------------
off_DFC8C:      dc.w m_CorkPoppingUp-*  ; DATA XREF: Level_TriggerOSDMessage+1A4↑r
                                        ; Level_TriggerOSDMessage:off_DFC8C↓o ...
                dc.w loc_DFD44-off_DFC8C
                dc.w loc_DFD74-off_DFC8C
                dc.w loc_DFD9C-off_DFC8C
                dc.w loc_DFDEA-off_DFC8C
                dc.w loc_DFE1C-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_DFE38-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_DFE92-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_DFEBE-off_DFC8C
                dc.w loc_DFEE6-off_DFC8C
                dc.w loc_DFF12-off_DFC8C
                dc.w loc_DFF40-off_DFC8C
                dc.w loc_DFF68-off_DFC8C
                dc.w loc_DFF98-off_DFC8C
                dc.w loc_DFDEA-off_DFC8C
                dc.w loc_DFE1C-off_DFC8C
                dc.w loc_DFE62-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_DFFC4-off_DFC8C
                dc.w loc_DFFE0-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E0004-off_DFC8C
                dc.w loc_E002A-off_DFC8C
                dc.w loc_E004E-off_DFC8C
                dc.w loc_E007A-off_DFC8C
                dc.w loc_E00A4-off_DFC8C
                dc.w loc_E00C6-off_DFC8C
                dc.w loc_E00F2-off_DFC8C
                dc.w loc_DFEBE-off_DFC8C
                dc.w loc_DFF98-off_DFC8C
                dc.w loc_E0126-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E0150-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E017C-off_DFC8C
                dc.w loc_E01A6-off_DFC8C
                dc.w loc_E01D0-off_DFC8C
                dc.w loc_E0200-off_DFC8C
                dc.w loc_E0222-off_DFC8C
                dc.w loc_E022C-off_DFC8C
                dc.w loc_E0254-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E0280-off_DFC8C
                dc.w loc_E0296-off_DFC8C
                dc.w loc_E02B8-off_DFC8C
                dc.w loc_E02E4-off_DFC8C
                dc.w loc_E0306-off_DFC8C
                dc.w loc_E0334-off_DFC8C
                dc.w loc_E0362-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E193E-off_DFC8C
                dc.w loc_E036C-off_DFC8C
                dc.w loc_E0394-off_DFC8C
                dc.w loc_E03A6-off_DFC8C
                dc.w loc_E03C6-off_DFC8C
                dc.w loc_E03DC-off_DFC8C
                dc.w loc_E0414-off_DFC8C
                dc.w loc_E0426-off_DFC8C
                dc.w loc_E046C-off_DFC8C
; ---------------------------------------------------------------------------

m_CorkPoppingUp:                        ; DATA XREF: Level_TriggerOSDMessage:off_DFC8C↑o
                bsr.w   OSD_ClearMessageQueue
                pea     (aCorkPoppingUp_).l ; "CORK POPPING UP..."
                clr.l   -(sp)
                pea     ($1E).w
                pea     (3).w
                clr.l   -(sp)
                pea     (2).w

loc_DFD30:                              ; CODE XREF: Level_TriggerOSDMessage+10DC↓j
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #$61A8,d2

loc_DFD3C:                              ; CODE XREF: Level_TriggerOSDMessage+DF8↓j
                pea     ($75).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_DFD44:                              ; DATA XREF: Level_TriggerOSDMessage+1AE↑o
                tst.b   d3
                beq.s   loc_DFD66
                pea     (aGoSewers___).l ; "GO SEWERS..."
                clr.l   -(sp)
                pea     (off_3C).w
                pea     (5).w
                pea     (2).w

loc_DFD5C:                              ; CODE XREF: Level_TriggerOSDMessage+354↓j
                pea     (7).w
                jsr     (a3)
                lea     $18(sp),sp

loc_DFD66:                              ; CODE XREF: Level_TriggerOSDMessage+266↑j
                                        ; Level_TriggerOSDMessage+33E↓j ...
                move.l  #off_124F8,d2

loc_DFD6C:                              ; CODE XREF: Level_TriggerOSDMessage+2BA↓j
                pea     (off_5C).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_DFD74:                              ; DATA XREF: Level_TriggerOSDMessage+1B0↑o
                tst.b   d3
                beq.s   loc_DFD94
                pea     (aWastingTime?).l ; "WASTING TIME?"
                clr.l   -(sp)
                pea     ($46).w
                clr.l   -(sp)
                pea     (1).w
                pea     (2).w

loc_DFD8E:                              ; CODE XREF: Level_TriggerOSDMessage+10C0↓j
                jsr     (a3)
                lea     $18(sp),sp

loc_DFD94:                              ; CODE XREF: Level_TriggerOSDMessage+296↑j
                move.l  #$C350,d2
                bra.s   loc_DFD6C
; ---------------------------------------------------------------------------

loc_DFD9C:                              ; DATA XREF: Level_TriggerOSDMessage+1B2↑o
                bsr.w   OSD_ClearMessageQueue
                pea     (aDrainingSlime).l ; "* DRAINING SLIME *"
                pea     (off_4).w
                pea     ($5A).w
                pea     (3).w
                pea     (2).w
                pea     (7).w
                jsr     (a3)
                lea     $18(sp),sp
                pea     (aGetTheEmerald).l ; "GET THE EMERALD!"
                clr.l   -(sp)
                pea     (off_3C).w
                clr.l   -(sp)
                pea     (1).w
                pea     (1).w

loc_DFDD6:                              ; CODE XREF: Level_TriggerOSDMessage+1328↓j
                jsr     (a3)
                lea     $18(sp),sp
                if REGION_EU_CODE
                move.l  #$7A120,d2
                else
                move.l  #off_7A120,d2
                endc

loc_DFDE2:                              ; CODE XREF: Level_TriggerOSDMessage+5C0↓j
                                        ; Level_TriggerOSDMessage+B96↓j ...
                pea     ($15).w
                bra.w   loc_DFB76
; ---------------------------------------------------------------------------

loc_DFDEA:                              ; DATA XREF: Level_TriggerOSDMessage+1B4↑o
                                        ; Level_TriggerOSDMessage+1D0↑o
                tst.b   d3
                beq.s   loc_DFE0E
                pea     (aSafetyLidsOpen).l ; "SAFETY LIDS OPEN"
                pea     (6).w
                pea     ($32).w
                pea     (6).w
                pea     (2).w
                pea     (5).w
                jsr     (a3)
                lea     $18(sp),sp

loc_DFE0E:                              ; CODE XREF: Level_TriggerOSDMessage+30C↑j
                move.l  #off_124F8,d2

loc_DFE14:                              ; CODE XREF: Level_TriggerOSDMessage:loc_E0000↓j
                                        ; Level_TriggerOSDMessage+8B0↓j ...
                pea     ($12).w
                bra.w   loc_DFB76
; ---------------------------------------------------------------------------

loc_DFE1C:                              ; DATA XREF: Level_TriggerOSDMessage+1B6↑o
                                        ; Level_TriggerOSDMessage+1D2↑o
                tst.b   d3
                beq.w   loc_DFD66
                pea     (aWayToGoSonic).l ; "WAY TO GO, SONIC!"
                clr.l   -(sp)
                pea     ($46).w

loc_DFE2E:                              ; CODE XREF: Level_TriggerOSDMessage+A8E↓j
                clr.l   -(sp)
                pea     (1).w
                bra.w   loc_DFD5C
; ---------------------------------------------------------------------------

loc_DFE38:                              ; DATA XREF: Level_TriggerOSDMessage+1BA↑o
                pea     (aLoopDeForce).l ; "LOOP DE FORCE"
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #$61A8,d2

loc_DFE5A:                              ; CODE XREF: Level_TriggerOSDMessage+D44↓j
                                        ; Level_TriggerOSDMessage+13FC↓j ...
                pea     ($37).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_DFE62:                              ; DATA XREF: Level_TriggerOSDMessage+1D4↑o
                tst.b   d3
                beq.s   loc_DFE84
                pea     (aSewerWarp___).l ; "SEWER WARP..."
                pea     (off_4).w
                pea     ($46).w

loc_DFE74:                              ; CODE XREF: Level_TriggerOSDMessage+8C2↓j
                pea     (3).w
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp

loc_DFE84:                              ; CODE XREF: Level_TriggerOSDMessage+384↑j
                move.l  #off_124F8,d2

loc_DFE8A:                              ; CODE XREF: Level_TriggerOSDMessage:loc_E00EE↓j
                                        ; Level_TriggerOSDMessage+8E2↓j ...
                pea     (off_30).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_DFE92:                              ; DATA XREF: Level_TriggerOSDMessage+1C0↑o
                tst.b   d3
                beq.s   loc_DFEB4
                pea     (aExcellent).l  ; "EXCELLENT!"
                pea     (3).w
                pea     (off_28).w
                pea     (5).w
                clr.l   -(sp)
                pea     (off_4).w

loc_DFEAE:                              ; CODE XREF: Level_TriggerOSDMessage+56A↓j
                                        ; Level_TriggerOSDMessage+A26↓j
                jsr     (a3)
                lea     $18(sp),sp

loc_DFEB4:                              ; CODE XREF: Level_TriggerOSDMessage+3B4↑j
                                        ; Level_TriggerOSDMessage:loc_E002C↓j ...
                move.l  #$C350,d2
                bra.w   loc_E193E
; ---------------------------------------------------------------------------

loc_DFEBE:                              ; DATA XREF: Level_TriggerOSDMessage+1C4↑o
                                        ; Level_TriggerOSDMessage+1EC↑o
                tst.b   d3
                beq.s   loc_DFEDE
                pea     (aWatchOut).l   ; "WATCH OUT!!!"
                clr.l   -(sp)
                pea     (off_3C).w

loc_DFECE:                              ; CODE XREF: Level_TriggerOSDMessage+7B2↓j
                clr.l   -(sp)
                pea     (1).w

loc_DFED4:                              ; CODE XREF: Level_TriggerOSDMessage+11DA↓j
                pea     (2).w

loc_DFED8:                              ; CODE XREF: Level_TriggerOSDMessage+7D4↓j
                jsr     (a3)
                lea     $18(sp),sp

loc_DFEDE:                              ; CODE XREF: Level_TriggerOSDMessage+3E0↑j
                                        ; Level_TriggerOSDMessage+7A2↓j ...
                pea     ($11).w
                bra.w   loc_DFB76
; ---------------------------------------------------------------------------

loc_DFEE6:                              ; DATA XREF: Level_TriggerOSDMessage+1C6↑o
                tst.b   d3
                beq.s   loc_DFF08
                pea     (aOoops___).l   ; "OOOPS..."
                pea     (off_4).w
                pea     (off_28).w
                pea     (3).w

loc_DFEFC:                              ; CODE XREF: Level_TriggerOSDMessage+D1A↓j
                clr.l   -(sp)
                pea     (3).w

loc_DFF02:                              ; CODE XREF: Level_TriggerOSDMessage+BFA↓j
                jsr     (a3)
                lea     $18(sp),sp

loc_DFF08:                              ; CODE XREF: Level_TriggerOSDMessage+408↑j
                                        ; Level_TriggerOSDMessage+D06↓j ...
                move.l  #$3A98,d2
                bra.w   loc_E193E
; ---------------------------------------------------------------------------

loc_DFF12:                              ; DATA XREF: Level_TriggerOSDMessage+1C8↑o
                tst.b   d3
                beq.s   loc_DFF32
                pea     (aSewerTime).l  ; "SEWER TIME!!!"
                pea     (6).w
                pea     ($A).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp

loc_DFF32:                              ; CODE XREF: Level_TriggerOSDMessage+434↑j
                move.l  #$61A8,d2

loc_DFF38:                              ; CODE XREF: Level_TriggerOSDMessage+B36↓j
                                        ; Level_TriggerOSDMessage+12C0↓j ...
                pea     ($39).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_DFF40:                              ; DATA XREF: Level_TriggerOSDMessage+1CA↑o
                tst.b   d3
                beq.s   loc_DFF60
                pea     (aHitTheTargets).l ; "HIT THE TARGETS!"
                clr.l   -(sp)
                pea     (off_3C).w
                clr.l   -(sp)
                pea     (1).w
                pea     (2).w
                jsr     (a3)
                lea     $18(sp),sp

loc_DFF60:                              ; CODE XREF: Level_TriggerOSDMessage+462↑j
                                        ; Level_TriggerOSDMessage+E62↓j
                pea     ($3E).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_DFF68:                              ; DATA XREF: Level_TriggerOSDMessage+1CC↑o
                tst.b   d3
                beq.s   loc_DFF8A
                pea     (aWormBagged).l ; "WORM BAGGED"
                pea     (2).w
                pea     ($1E).w
                pea     (2).w
                clr.l   -(sp)
                pea     (1).w
                jsr     (a3)
                lea     $18(sp),sp

loc_DFF8A:                              ; CODE XREF: Level_TriggerOSDMessage+48A↑j
                move.l  #$61A8,d2

loc_DFF90:                              ; CODE XREF: Level_TriggerOSDMessage+596↓j
                                        ; Level_TriggerOSDMessage+698↓j ...
                pea     ($6A).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_DFF98:                              ; DATA XREF: Level_TriggerOSDMessage+1CE↑o
                                        ; Level_TriggerOSDMessage+1EE↑o
                tst.b   d3
                beq.s   loc_DFFBA
                pea     (aTargetDown).l ; "TARGET DOWN!"
                pea     (off_4).w
                pea     ($1E).w
                pea     (3).w
                clr.l   -(sp)
                pea     (3).w

loc_DFFB4:                              ; CODE XREF: Level_TriggerOSDMessage+4FE↓j
                                        ; Level_TriggerOSDMessage+BBA↓j ...
                jsr     (a3)
                lea     $18(sp),sp

loc_DFFBA:                              ; CODE XREF: Level_TriggerOSDMessage+4BA↑j
                                        ; Level_TriggerOSDMessage+4E6↓j ...
                move.l  #$61A8,d2
                bra.w   loc_E193E
; ---------------------------------------------------------------------------

loc_DFFC4:                              ; DATA XREF: Level_TriggerOSDMessage+1D8↑o
                tst.b   d3
                beq.s   loc_DFFBA

loc_DFFC8:                              ; DATA XREF: ROM:off_C318E↑o
                                        ; ROM:00099CAC↑o
                pea     (aBridgeIsUp).l ; "BRIDGE IS UP"
                clr.l   -(sp)
                pea     ($46).w
                clr.l   -(sp)
                pea     (1).w

loc_DFFDA:                              ; CODE XREF: Level_TriggerOSDMessage+139C↓j
                pea     (1).w
                bra.s   loc_DFFB4
; ---------------------------------------------------------------------------

loc_DFFE0:                              ; DATA XREF: Level_TriggerOSDMessage+1DA↑o
                pea     (aSwitchLoopBonu).l ; "SWITCH LOOP BONUS"
                pea     (3).w
                pea     (off_28).w
                pea     (5).w
                pea     (2).w

loc_DFFF6:                              ; DATA XREF: ROM:00099D1C↑o
                pea     (6).w

loc_DFFFA:                              ; CODE XREF: Level_TriggerOSDMessage+126E↓j
                                        ; Level_TriggerOSDMessage+1460↓j
                jsr     (a3)
                lea     $18(sp),sp

loc_E0000:                              ; DATA XREF: ROM:0000FEB0↑o
                                        ; ROM:0000FED0↑o ...
                bra.w   loc_DFE14
; ---------------------------------------------------------------------------

loc_E0004:                              ; DATA XREF: Level_TriggerOSDMessage+1DE↑o
                pea     (aEntranceClear).l ; "ENTRANCE CLEAR"

loc_E000A:                              ; CODE XREF: Level_TriggerOSDMessage+748↓j
                                        ; DATA XREF: ROM:off_7EBE4↑o ...
                pea     (6).w

loc_E000E:                              ; DATA XREF: ROM:00029FDC↑o
                                        ; ROM:off_392D6↑o ...
                pea     ($A).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (5).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #dword_186A0,d2
                bra.w   loc_E193E
; ---------------------------------------------------------------------------

loc_E002A:                              ; DATA XREF: Level_TriggerOSDMessage+1E0↑o
                tst.b   d3

loc_E002C:                              ; DATA XREF: ROM:rom_palette_anim2_row_1_swatch_c↑o
                beq.w   loc_DFEB4
                pea     (aWormLoop).l   ; "() WORM LOOP ()"
                pea     (off_4).w
                pea     (off_3C).w
                pea     (5).w
                pea     (2).w

loc_E0046:                              ; CODE XREF: Level_TriggerOSDMessage+13DA↓j
                pea     (6).w
                bra.w   loc_DFEAE
; ---------------------------------------------------------------------------

loc_E004E:                              ; DATA XREF: Level_TriggerOSDMessage+1E2↑o
                tst.b   d3
                beq.s   loc_E0070
                pea     (aBarrelBustin).l ; "BARREL BUSTIN'"
                pea     (6).w
                pea     ($A).w
                pea     (3).w
                clr.l   -(sp)
                pea     (7).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E0070:                              ; CODE XREF: Level_TriggerOSDMessage+570↑j
                                        ; DATA XREF: ROM:0004CFEC↑o
                move.l  #$3A98,d2
                bra.w   loc_DFF90
; ---------------------------------------------------------------------------

loc_E007A:                              ; DATA XREF: Level_TriggerOSDMessage+1E4↑o
                pea     (aCleanupComplet).l ; "CLEANUP COMPLETE"

loc_E0080:                              ; DATA XREF: ROM:000C8DE4↑o
                pea     (5).w
                pea     ($46).w
                pea     (6).w
                pea     (2).w
                pea     (5).w
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #dword_186A0,d2
                bra.w   loc_DFDE2
; ---------------------------------------------------------------------------

loc_E00A4:                              ; DATA XREF: Level_TriggerOSDMessage+1E6↑o
                tst.b   d3

loc_E00A6:                              ; DATA XREF: ROM:00060914↑o
                beq.w   loc_E193E
                pea     (aHowAboutARide?).l ; "HOW ABOUT A RIDE?"
                pea     (5).w
                pea     ($46).w
                pea     (5).w
                clr.l   -(sp)
                pea     (1).w
                bra.w   loc_E1938
; ---------------------------------------------------------------------------

loc_E00C6:                              ; DATA XREF: Level_TriggerOSDMessage+1E8↑o
                tst.b   d3
                beq.s   loc_E00E8
                pea     (aWrongMove___).l ; "WRONG MOVE..."
                pea     (off_4).w
                pea     ($46).w
                pea     (3).w
                clr.l   -(sp)
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E00E8:                              ; CODE XREF: Level_TriggerOSDMessage+5E8↑j
                move.l  #$3A98,d2

loc_E00EE:                              ; DATA XREF: ROM:0002A028↑o
                bra.w   loc_DFE8A
; ---------------------------------------------------------------------------

loc_E00F2:                              ; DATA XREF: Level_TriggerOSDMessage+1EA↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aCluckAlert).l ; "CLUCK ALERT!"
                pea     (6).w
                pea     ($A).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (2).w
                jsr     (a3)
                pea     ($77).w
                jsr     GEMS_StopSong
                lea     $1C(sp),sp

loc_E011E:                              ; CODE XREF: Level_TriggerOSDMessage+AB8↓j
                                        ; Level_TriggerOSDMessage+BE0↓j ...
                pea     ($77).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E0126:                              ; DATA XREF: Level_TriggerOSDMessage+1F0↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aRockNRoll).l  ; "* ROCK N' ROLL *"
                pea     (6).w
                pea     ($A).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp
                pea     ($49).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E0150:                              ; DATA XREF: Level_TriggerOSDMessage+1F4↑o
                tst.b   d3
                beq.s   loc_E0172
                pea     (aRadicalDamage).l ; "RADICAL DAMAGE!!!"
                pea     (1).w
                pea     ($32).w

loc_E0162:                              ; DATA XREF: ROM:0007A890↑o
                pea     (2).w
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E0172:                              ; CODE XREF: Level_TriggerOSDMessage+672↑j
                move.l  #dword_30D40,d2
                bra.w   loc_DFF90
; ---------------------------------------------------------------------------

loc_E017C:                              ; DATA XREF: Level_TriggerOSDMessage+1FA↑o
                tst.b   d3
                beq.s   loc_E019E
                pea     (aGoingAnywhere?).l ; "GOING ANYWHERE?"
                pea     (3).w
                pea     ($1E).w
                pea     (off_4).w
                clr.l   -(sp)
                pea     (3).w

loc_E0198:                              ; CODE XREF: Level_TriggerOSDMessage+1B0E↓j
                jsr     (a3)
                lea     $18(sp),sp

loc_E019E:                              ; CODE XREF: Level_TriggerOSDMessage+69E↑j
                                        ; Level_TriggerOSDMessage+C6C↓j ...
                pea     (off_40).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E01A6:                              ; DATA XREF: Level_TriggerOSDMessage+1FC↑o
                tst.b   d3
                beq.s   loc_E01C8
                pea     (aAaaaaAaaAaAAA_).l ; "AAAAA AAA AA A A  A..."
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                pea     (2).w

loc_E01BE:                              ; DATA XREF: ROM:000619E4↑o
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E01C8:                              ; CODE XREF: Level_TriggerOSDMessage+6C8↑j
                                        ; Level_TriggerOSDMessage+1486↓j
                pea     ($33).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E01D0:                              ; DATA XREF: Level_TriggerOSDMessage+1FE↑o
                tst.b   d3
                beq.s   loc_E01F2
                pea     (aMoveIt).l     ; "MOVE IT!"
                pea     (off_4).w
                pea     ($A).w
                pea     (6).w
                clr.l   -(sp)
                pea     (off_4).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E01F2:                              ; CODE XREF: Level_TriggerOSDMessage+6F2↑j
                move.l  #$3A98,d2
                pea     ($D).w
                bra.w   loc_DFB76
; ---------------------------------------------------------------------------

loc_E0200:                              ; DATA XREF: Level_TriggerOSDMessage+200↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aHangOnSonic).l ; "HANG ON, SONIC!"
                pea     (6).w
                pea     (off_28).w
                pea     (3).w
                clr.l   -(sp)
                pea     (2).w
                bra.w   loc_E1938
; ---------------------------------------------------------------------------

loc_E0222:                              ; DATA XREF: Level_TriggerOSDMessage+202↑o
                pea     (aDetour100000).l ; "DETOUR 100,000"
                bra.w   loc_E000A
; ---------------------------------------------------------------------------

loc_E022C:                              ; DATA XREF: Level_TriggerOSDMessage+204↑o
                tst.b   d3
                beq.s   loc_E024C
                pea     (aRoughRide?).l ; "ROUGH RIDE?"
                pea     (6).w
                pea     ($A).w
                clr.l   -(sp)
                clr.l   -(sp)

loc_E0242:                              ; CODE XREF: Level_TriggerOSDMessage+1902↓j
                pea     (off_4).w

loc_E0246:                              ; CODE XREF: Level_TriggerOSDMessage+1A96↓j
                jsr     (a3)
                lea     $18(sp),sp

loc_E024C:                              ; CODE XREF: Level_TriggerOSDMessage+74E↑j
                                        ; Level_TriggerOSDMessage+14AE↓j
                pea     ($35).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E0254:                              ; DATA XREF: Level_TriggerOSDMessage+206↑o
                tst.b   d3
                beq.s   loc_E0278
                pea     (aHeyCutItOut).l ; "HEY, CUT IT OUT!"
                pea     (5).w
                pea     ($32).w
                pea     (3).w
                pea     (2).w
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E0278:                              ; CODE XREF: Level_TriggerOSDMessage+776↑j
                pea     ($73).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E0280:                              ; DATA XREF: Level_TriggerOSDMessage+20A↑o
                tst.b   d3
                beq.w   loc_DFEDE
                pea     (aJumpUp___).l  ; "JUMP UP..."
                clr.l   -(sp)
                pea     ($32).w
                bra.w   loc_DFECE
; ---------------------------------------------------------------------------

loc_E0296:                              ; DATA XREF: Level_TriggerOSDMessage+20C↑o
                tst.b   d3
                beq.w   loc_DFEDE
                pea     (aTheButtons).l ; "THE BUTTONS!!!"
                pea     (6).w
                pea     ($A).w
                pea     (3).w

loc_E02AE:                              ; CODE XREF: Level_TriggerOSDMessage+17DA↓j
                clr.l   -(sp)
                pea     (6).w
                bra.w   loc_DFED8
; ---------------------------------------------------------------------------

loc_E02B8:                              ; DATA XREF: Level_TriggerOSDMessage+20E↑o
                tst.b   d3
                beq.s   loc_E02DA
                pea     (aGreatEscape).l ; "* GREAT ESCAPE *"

loc_E02C2:                              ; DATA XREF: ROM:00098280↑o
                pea     (off_4).w
                pea     (off_28).w
                pea     (5).w

loc_E02CE:                              ; DATA XREF: ROM:00060614↑o
                clr.l   -(sp)
                pea     (1).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E02DA:                              ; CODE XREF: Level_TriggerOSDMessage+7DA↑j
                move.l  #$3A98,d2
                bra.w   loc_DFBC4
; ---------------------------------------------------------------------------

loc_E02E4:                              ; DATA XREF: Level_TriggerOSDMessage+210↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aLaunchingUp).l ; "LAUNCHING UP"
                pea     (3).w
                pea     ($1E).w
                pea     (off_4).w

loc_E02FC:                              ; CODE XREF: Level_TriggerOSDMessage+1D36↓j
                clr.l   -(sp)

loc_E02FE:                              ; CODE XREF: Level_TriggerOSDMessage+C40↓j
                pea     (7).w
                bra.w   loc_E1938
; ---------------------------------------------------------------------------

loc_E0306:                              ; DATA XREF: Level_TriggerOSDMessage+212↑o
                tst.b   d3
                beq.s   loc_E0326
                pea     (aArghhH).l     ; "() ARGHH H ()"
                clr.l   -(sp)
                pea     (off_28).w
                clr.l   -(sp)
                pea     (1).w
                pea     (off_4).w

loc_E0320:                              ; CODE XREF: Level_TriggerOSDMessage+1934↓j
                jsr     (a3)
                lea     $18(sp),sp

loc_E0326:                              ; CODE XREF: Level_TriggerOSDMessage+828↑j
                                        ; DATA XREF: ROM:0004F3F0↑o
                move.l  #$3A98,d2

loc_E032C:                              ; CODE XREF: Level_TriggerOSDMessage+198A↓j
                pea     (off_38).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E0334:                              ; DATA XREF: Level_TriggerOSDMessage+214↑o
                tst.b   d3
                beq.s   loc_E0354
                pea     (aKeepItUp).l   ; "KEEP IT UP!!!"
                clr.l   -(sp)
                pea     (off_28).w
                clr.l   -(sp)
                pea     (1).w
                pea     (3).w
                jsr     (a3)
                lea     $18(sp),sp

loc_E0354:                              ; CODE XREF: Level_TriggerOSDMessage+856↑j
                move.l  #$3A98,d2
                pea     ($2B).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E0362:                              ; CODE XREF: Level_TriggerOSDMessage+C00↓j
                                        ; Level_TriggerOSDMessage+C22↓j
                                        ; DATA XREF: ...
                move.l  #$1388,d2
                bra.w   loc_E193E
; ---------------------------------------------------------------------------

loc_E036C:                              ; DATA XREF: Level_TriggerOSDMessage+226↑o
                pea     (aBonus200000).l ; "* BONUS 200,000 *"
                clr.l   -(sp)
                pea     (off_28).w
                pea     (5).w
                pea     (2).w
                pea     (5).w

loc_E0384:                              ; CODE XREF: Level_TriggerOSDMessage+930↓j
                jsr     (a3)
                lea     $18(sp),sp
                move.l  #dword_30D40,d2
                bra.w   loc_DFE14
; ---------------------------------------------------------------------------

loc_E0394:                              ; DATA XREF: Level_TriggerOSDMessage+228↑o
                pea     (aMovingUp___).l ; "MOVING UP..."
                pea     (off_4).w
                pea     (off_28).w
                bra.w   loc_DFE74
; ---------------------------------------------------------------------------

loc_E03A6:                              ; DATA XREF: Level_TriggerOSDMessage+22A↑o
                pea     (aOops___Oops___).l ; "OOPS... OOPS... OOPS..."
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                clr.l   -(sp)
                pea     (2).w
                jsr     (a3)
                lea     $18(sp),sp
                bra.w   loc_DFE8A
; ---------------------------------------------------------------------------

loc_E03C6:                              ; DATA XREF: Level_TriggerOSDMessage+22C↑o
                pea     (aQuickJumpInsid).l ; "QUICK, JUMP INSIDE!"
                clr.l   -(sp)
                if REGION_EU_CODE
                pea     ($F).w
                else
                pea     ($1E).w
                endc
                clr.l   -(sp)

loc_E03D4:                              ; CODE XREF: Level_TriggerOSDMessage+106A↓j
                pea     (1).w
                bra.w   loc_E1934
; ---------------------------------------------------------------------------

loc_E03DC:                              ; DATA XREF: Level_TriggerOSDMessage+22E↑o
                pea     (aRaisingRailBri).l ; "RAISING RAIL BRIDGE..."
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                pea     (2).w
                pea     (5).w
                jsr     (a3)
                lea     $18(sp),sp
                pea     (aGoForTheCart).l ; "GO FOR THE CART!"
                pea     (6).w
                pea     ($1E).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (7).w
                bra.w   loc_E0384
; ---------------------------------------------------------------------------

loc_E0414:                              ; DATA XREF: Level_TriggerOSDMessage+230↑o
                pea     (aPullSwitchFirs).l ; "PULL SWITCH FIRST!"
                pea     (6).w

loc_E041E:                              ; CODE XREF: Level_TriggerOSDMessage+1C9A↓j
                pea     (off_28).w
                bra.w   loc_E192E
; ---------------------------------------------------------------------------

loc_E0426:                              ; DATA XREF: Level_TriggerOSDMessage+232↑o
                pea     (aTailDestroyed).l ; "TAIL DESTROYED"
                pea     (off_4).w
                pea     (off_3C).w
                pea     (off_4).w
                pea     (2).w
                pea     (5).w
                jsr     (a3)
                pea     (aFinishScorpius).l ; "FINISH SCORPIUS!!!"
                clr.l   -(sp)
                pea     (off_3C).w
                clr.l   -(sp)
                pea     (1).w
                pea     (7).w
                jsr     (a3)
                lea     $30(sp),sp
                move.l  #dword_186A0,d2
                pea     ($6B).w
                bra.w   loc_DFC4C
; ---------------------------------------------------------------------------

loc_E046C:                              ; DATA XREF: Level_TriggerOSDMessage+234↑o
                tst.b   d3
                beq.w   loc_E193E
                pea     (aDestroyScorpiu).l ; "DESTROY SCORPIUS!!!"
                pea     (6).w
                pea     (1).w

loc_E0480:                              ; CODE XREF: Level_TriggerOSDMessage+19C8↓j
                                        ; Level_TriggerOSDMessage+1D70↓j
                clr.l   -(sp)
                bra.w   loc_E1932
; ---------------------------------------------------------------------------

