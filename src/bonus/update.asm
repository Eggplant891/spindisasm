; ---------------------------------------------------------------------------
; Flipper state machine, jackpot tick and RunUpdate_BonusStage
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

                feature_default FEATURE_BONUS_MODE

; =============== S U B R O U T I N E =======================================


BonusStage_FlipperStateMachine:                              ; CODE XREF: RunUpdate_BonusStage+2370↓p
                movem.l a2-a5,-(sp)
                movea.l #s_bonus_stage_ball_count,a2
                movea.l #s_bonus_stage_things,a3
                movea.l #$FFF1EE,a4
                movea.l #$FF55A6,a5
                tst.w   ($FFAB74).l
                beq.s   loc_FA274
                tst.w   (a4)
                bne.s   loc_FA274
                move.w  #1,(a4)

loc_FA274:                              ; CODE XREF: BonusStage_FlipperStateMachine+22↑j
                                        ; BonusStage_FlipperStateMachine+26↑j
                move.w  (a4),d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #$D,d1
                cmp.l   d1,d0
                bhi.w   loc_FA3C8
                add.l   d0,d0
                move.w  off_FA28C(pc,d0.l),d0
                jmp     off_FA28C(pc,d0.w)
; ---------------------------------------------------------------------------
off_FA28C:      dc.w loc_FA2A8-*        ; DATA XREF: BonusStage_FlipperStateMachine+3C↑r
                                        ; BonusStage_FlipperStateMachine:off_FA28C↓o ...
                dc.w loc_FA2DE-off_FA28C
                dc.w loc_FA308-off_FA28C
                dc.w loc_FA332-off_FA28C
                dc.w loc_FA35A-off_FA28C
                dc.w loc_FA382-off_FA28C
                dc.w loc_FA38E-off_FA28C
                dc.w loc_FA38E-off_FA28C
                dc.w loc_FA392-off_FA28C
                dc.w loc_FA332-off_FA28C
                dc.w loc_FA308-off_FA28C
                dc.w loc_FA2DE-off_FA28C
                dc.w loc_FA2B4-off_FA28C
                dc.w loc_FA3A4-off_FA28C
; ---------------------------------------------------------------------------

loc_FA2A8:                              ; DATA XREF: BonusStage_FlipperStateMachine:off_FA28C↑o
                pea     ($4C).w
                jsr     GEMS_StartSound
                addq.l  #4,sp

loc_FA2B4:                              ; DATA XREF: BonusStage_FlipperStateMachine+5C↑o
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                lea     $A4(a3),a1
                movea.l (a1,a0.l),a0
                move.l  #off_C8DDC,$14(a0)
                addq.w  #1,(a4)
                move.w  #1,($FFF1EC).l
                bra.w   loc_FA3C8
; ---------------------------------------------------------------------------

loc_FA2DE:                              ; DATA XREF: BonusStage_FlipperStateMachine+46↑o
                                        ; BonusStage_FlipperStateMachine+5A↑o
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                lea     $A4(a3),a1
                movea.l (a1,a0.l),a0
                move.l  #off_C8DF2,$14(a0)
                addq.w  #1,(a4)
                move.w  #2,($FFF1EC).l
                bra.w   loc_FA3C8
; ---------------------------------------------------------------------------

loc_FA308:                              ; DATA XREF: BonusStage_FlipperStateMachine+48↑o
                                        ; BonusStage_FlipperStateMachine+58↑o
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                lea     $A4(a3),a1
                movea.l (a1,a0.l),a0
                move.l  #off_C8E10,$14(a0)
                addq.w  #1,(a4)
                move.w  #3,($FFF1EC).l
                bra.w   loc_FA3C8
; ---------------------------------------------------------------------------

loc_FA332:                              ; DATA XREF: BonusStage_FlipperStateMachine+4A↑o
                                        ; BonusStage_FlipperStateMachine+56↑o
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                lea     $A4(a3),a1
                movea.l (a1,a0.l),a0
                move.l  #off_C8E2E,$14(a0)
                addq.w  #1,(a4)
                move.w  #4,($FFF1EC).l
                bra.s   loc_FA3C8
; ---------------------------------------------------------------------------

loc_FA35A:                              ; DATA XREF: BonusStage_FlipperStateMachine+4C↑o
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                lea     $A4(a3),a1
                movea.l (a1,a0.l),a0
                move.l  #off_C8E4C,$14(a0)
                addq.w  #1,(a4)
                move.w  #5,($FFF1EC).l
                bra.s   loc_FA3C8
; ---------------------------------------------------------------------------

loc_FA382:                              ; DATA XREF: BonusStage_FlipperStateMachine+4E↑o
                addq.w  #1,(a4)
                move.w  #6,($FFF1EC).l
                bra.s   loc_FA3C8
; ---------------------------------------------------------------------------

loc_FA38E:                              ; CODE XREF: BonusStage_FlipperStateMachine+150↓j
                                        ; BonusStage_FlipperStateMachine+15A↓j
                                        ; DATA XREF: ...
                addq.w  #1,(a4)
                bra.s   loc_FA3C8
; ---------------------------------------------------------------------------

loc_FA392:                              ; DATA XREF: BonusStage_FlipperStateMachine+54↑o
                tst.w   (s_bonus_stage_power_off).l
                bne.s   loc_FA38E
                tst.w   ($FFAB74).l
                bne.s   loc_FA3C8
                bra.s   loc_FA38E
; ---------------------------------------------------------------------------

loc_FA3A4:                              ; DATA XREF: BonusStage_FlipperStateMachine+5E↑o
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                lea     $A4(a3),a1
                movea.l (a1,a0.l),a0
                move.l  #off_C8DBE,$14(a0)
                clr.w   (a4)
                clr.w   ($FFF1EC).l

loc_FA3C8:                              ; CODE XREF: BonusStage_FlipperStateMachine+36↑j
                                        ; BonusStage_FlipperStateMachine+92↑j ...
                clr.w   ($FFAB74).l
                tst.w   ($FF7846).l
                beq.s   loc_FA3DE
                tst.w   (a5)
                bne.s   loc_FA3DE
                move.w  #1,(a5)

loc_FA3DE:                              ; CODE XREF: BonusStage_FlipperStateMachine+18C↑j
                                        ; BonusStage_FlipperStateMachine+190↑j
                move.w  (a5),d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #$D,d1
                cmp.l   d1,d0
                bhi.w   loc_FA52A
                add.l   d0,d0
                move.w  off_FA3F6(pc,d0.l),d0
                jmp     off_FA3F6(pc,d0.w)
; ---------------------------------------------------------------------------
off_FA3F6:      dc.w loc_FA412-*        ; DATA XREF: BonusStage_FlipperStateMachine+1A6↑r
                                        ; BonusStage_FlipperStateMachine:off_FA3F6↓o ...
                dc.w loc_FA448-off_FA3F6
                dc.w loc_FA472-off_FA3F6
                dc.w loc_FA49C-off_FA3F6
                dc.w loc_FA4C4-off_FA3F6
                dc.w loc_FA4EC-off_FA3F6
                dc.w loc_FA4F8-off_FA3F6
                dc.w loc_FA4F8-off_FA3F6
                dc.w loc_FA4FC-off_FA3F6
                dc.w loc_FA49C-off_FA3F6
                dc.w loc_FA472-off_FA3F6
                dc.w loc_FA448-off_FA3F6
                dc.w loc_FA41E-off_FA3F6
                dc.w loc_FA506-off_FA3F6
; ---------------------------------------------------------------------------

loc_FA412:                              ; DATA XREF: BonusStage_FlipperStateMachine:off_FA3F6↑o
                pea     ($4C).w
                jsr     GEMS_StartSound
                addq.l  #4,sp

loc_FA41E:                              ; DATA XREF: BonusStage_FlipperStateMachine+1C6↑o
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                lea     $88(a3),a1
                movea.l (a1,a0.l),a0
                move.l  #off_C8DDC,$14(a0)
                addq.w  #1,(a5)
                move.w  #1,($FF55A4).l
                bra.w   loc_FA52A
; ---------------------------------------------------------------------------

loc_FA448:                              ; DATA XREF: BonusStage_FlipperStateMachine+1B0↑o
                                        ; BonusStage_FlipperStateMachine+1C4↑o
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                lea     $88(a3),a1
                movea.l (a1,a0.l),a0
                move.l  #off_C8DF2,$14(a0)
                addq.w  #1,(a5)
                move.w  #2,($FF55A4).l
                bra.w   loc_FA52A
; ---------------------------------------------------------------------------

loc_FA472:                              ; DATA XREF: BonusStage_FlipperStateMachine+1B2↑o
                                        ; BonusStage_FlipperStateMachine+1C2↑o
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                lea     $88(a3),a1
                movea.l (a1,a0.l),a0
                move.l  #off_C8E10,$14(a0)
                addq.w  #1,(a5)
                move.w  #3,($FF55A4).l
                bra.w   loc_FA52A
; ---------------------------------------------------------------------------

loc_FA49C:                              ; DATA XREF: BonusStage_FlipperStateMachine+1B4↑o
                                        ; BonusStage_FlipperStateMachine+1C0↑o
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                lea     $88(a3),a1
                movea.l (a1,a0.l),a0
                move.l  #off_C8E2E,$14(a0)
                addq.w  #1,(a5)
                move.w  #4,($FF55A4).l
                bra.s   loc_FA52A
; ---------------------------------------------------------------------------

loc_FA4C4:                              ; DATA XREF: BonusStage_FlipperStateMachine+1B6↑o
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                lea     $88(a3),a1
                movea.l (a1,a0.l),a0
                move.l  #off_C8E4C,$14(a0)
                addq.w  #1,(a5)
                move.w  #5,($FF55A4).l
                bra.s   loc_FA52A
; ---------------------------------------------------------------------------

loc_FA4EC:                              ; DATA XREF: BonusStage_FlipperStateMachine+1B8↑o
                addq.w  #1,(a5)
                move.w  #6,($FF55A4).l
                bra.s   loc_FA52A
; ---------------------------------------------------------------------------

loc_FA4F8:                              ; CODE XREF: BonusStage_FlipperStateMachine+2BC↓j
                                        ; DATA XREF: BonusStage_FlipperStateMachine+1BA↑o ...
                addq.w  #1,(a5)
                bra.s   loc_FA52A
; ---------------------------------------------------------------------------

loc_FA4FC:                              ; DATA XREF: BonusStage_FlipperStateMachine+1BE↑o
                tst.w   ($FF7846).l
                bne.s   loc_FA52A
                bra.s   loc_FA4F8
; ---------------------------------------------------------------------------

loc_FA506:                              ; DATA XREF: BonusStage_FlipperStateMachine+1C8↑o
                move.l  (a2),d0
                move.l  d0,d1
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #2,d0
                movea.l d0,a0
                lea     $88(a3),a1
                movea.l (a1,a0.l),a0
                move.l  #off_C8DBE,$14(a0)
                clr.w   (a5)
                clr.w   ($FF55A4).l

loc_FA52A:                              ; CODE XREF: BonusStage_FlipperStateMachine+1A0↑j
                                        ; BonusStage_FlipperStateMachine+1FC↑j ...
                clr.w   ($FF7846).l
                movem.l (sp)+,a2-a5
                rts
; End of function BonusStage_FlipperStateMachine


; =============== S U B R O U T I N E =======================================


BonusStage_JackpotRisingTick:                              ; CODE XREF: RunUpdate_BonusStage:loc_FE0D2↓p
                                        ; RunUpdate_BonusStage+3B94↓p ...

arg_0           =  4

                movem.l d2-d4,-(sp)
                move.l  $C+arg_0(sp),d2
                moveq   #0,d3
                move.l  d2,d0
                moveq   #$A,d1
                jsr     Math_Divide
                move.l  d0,d4

loc_FA54C:                              ; CODE XREF: BonusStage_JackpotRisingTick+4A↓j
                add.l   d4,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                moveq   #0,d2

loc_FA560:                              ; CODE XREF: BonusStage_JackpotRisingTick+3C↓j
                jsr     WaitForVBlank
                jsr     OSD_RunAnimationUpdate
                addq.l  #1,d2
                moveq   #6,d0
                cmp.l   d2,d0
                bgt.s   loc_FA560
                jsr     GEMS_StopAll
                addq.l  #1,d3
                moveq   #$A,d0
                cmp.l   d3,d0
                bgt.s   loc_FA54C
                movem.l (sp)+,d2-d4
                rts
; End of function BonusStage_JackpotRisingTick


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

RunUpdate_BonusStage:                              ; CODE XREF: Application_GoToBonusStage+10↑p

var_7C          = -$7C
var_58          = -$58
var_54          = -$54
var_50          = -$50
var_4C          = -$4C
var_48          = -$48
var_44          = -$44
var_40          = -$40
var_3C          = -$3C
var_38          = -$38
var_34          = -$34
var_30          = -$30
var_2C          = -$2C
var_28          = -$28
var_24          = -$24
var_20          = -$20
var_1C          = -$1C
var_18          = -$18
var_14          = -$14
var_10          = -$10
var_C           = -$C
var_8           = -8
var_4           = -4
arg_0           =  8

                link    a6,#-$58
                movem.l d2-d6/a2-a5,-(sp)
                move.l  arg_0(a6),d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.s   loc_FA5D0
                add.l   d0,d0
                move.w  off_FA5A4(pc,d0.l),d0
                jmp     off_FA5A4(pc,d0.w)
; ---------------------------------------------------------------------------
off_FA5A4:      dc.w loc_FA5AC-*        ; DATA XREF: RunUpdate_BonusStage+14↑r
                                        ; RunUpdate_BonusStage:off_FA5A4↓o ...
                dc.w loc_FA5B6-off_FA5A4
                dc.w loc_FA5C0-off_FA5A4
                dc.w loc_FA5C8-off_FA5A4
; ---------------------------------------------------------------------------

loc_FA5AC:                              ; DATA XREF: RunUpdate_BonusStage:off_FA5A4↑o
                move.w  #1,(s_bonus_stage_round).l
                bra.s   loc_FA5D0
; ---------------------------------------------------------------------------

loc_FA5B6:                              ; DATA XREF: RunUpdate_BonusStage+1E↑o
                move.w  #2,(s_bonus_stage_round).l
                bra.s   loc_FA5D0
; ---------------------------------------------------------------------------

loc_FA5C0:                              ; DATA XREF: RunUpdate_BonusStage+20↑o
                clr.w   (s_bonus_stage_round).l
                bra.s   loc_FA5D0
; ---------------------------------------------------------------------------

loc_FA5C8:                              ; DATA XREF: RunUpdate_BonusStage+22↑o
                move.w  #3,(s_bonus_stage_round).l

loc_FA5D0:                              ; CODE XREF: RunUpdate_BonusStage+10↑j
                                        ; RunUpdate_BonusStage+2C↑j ...
                move.w  #1,(s_OSD_first_line_mode).l
                clr.l   (s_bonus_stage_score).l
                clr.w   (s_bonus_stage_hold_end).l
                clr.w   ($FFEE7A).l
                clr.w   (s_bonus_stage_chambers_destroyed).l
                clr.w   (s_bonus_stage_clucks_destroyed).l
                clr.w   ($FF7794).l
                clr.w   (s_bonus_stage_teeth_destroyed).l
                clr.w   ($FFF206).l
                move.w  #$168,(s_bonus_level_intro_timer).l
                move.w  #1,($FF41C0).l
                pea     (loc_230).w
                clr.l   -(sp)
                pea     (s_bonus_stage_things).l
                jsr     sub_FFA4A
                pea     ($1E0).w
                clr.l   -(sp)
                pea     (s_bonus_stage_robo_parts).l
                jsr     sub_FFA4A
                pea     (off_A0).w
                clr.l   -(sp)
                pea     ($FF7798).l
                jsr     sub_FFA4A
                pea     (off_C0).w
                clr.l   -(sp)
                pea     ($FF3F3C).l
                jsr     sub_FFA4A
                lea     $30(sp),sp
                pea     (off_A0).w
                clr.l   -(sp)
                pea     ($FFF218).l
                jsr     sub_FFA4A
                lea     $C(sp),sp
                clr.w   ($FF573E).l
                clr.w   ($FFF1F0).l
                clr.w   (s_bonus_stage_targets_down).l
                clr.l   (s_bonus_stage_sprite_count).l
                move.w  (s_bonus_stage_round).l,d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_FA726
                add.l   d0,d0
                move.w  off_FA6AC(pc,d0.l),d0
                jmp     off_FA6AC(pc,d0.w)
; ---------------------------------------------------------------------------
off_FA6AC:      dc.w loc_FA6B4-*        ; DATA XREF: RunUpdate_BonusStage+11C↑r
                                        ; RunUpdate_BonusStage:off_FA6AC↓o ...
                dc.w loc_FA6D0-off_FA6AC
                dc.w loc_FA6EA-off_FA6AC
                dc.w loc_FA706-off_FA6AC
; ---------------------------------------------------------------------------

loc_FA6B4:                              ; DATA XREF: RunUpdate_BonusStage:off_FA6AC↑o
                moveq   #1,d0
                move.l  d0,(s_bonus_stage_ball_count).l
                move.w  #1,($FF036C).l
                move.w  #2,($FFF20C).l
                moveq   #$A,d0
                bra.s   loc_FA720
; ---------------------------------------------------------------------------

loc_FA6D0:                              ; DATA XREF: RunUpdate_BonusStage+126↑o
                moveq   #5,d0
                move.l  d0,(s_bonus_stage_ball_count).l
                move.w  #3,($FF036C).l
                clr.w   ($FFF20C).l
                moveq   #$F,d0
                bra.s   loc_FA720
; ---------------------------------------------------------------------------

loc_FA6EA:                              ; DATA XREF: RunUpdate_BonusStage+128↑o
                moveq   #1,d0
                move.l  d0,(s_bonus_stage_ball_count).l
                move.w  #1,($FF036C).l
                move.w  #2,($FFF20C).l
                moveq   #$10,d0
                bra.s   loc_FA720
; ---------------------------------------------------------------------------

loc_FA706:                              ; DATA XREF: RunUpdate_BonusStage+12A↑o
                moveq   #1,d0
                move.l  d0,(s_bonus_stage_ball_count).l
                move.w  #1,($FF036C).l
                move.w  #2,($FFF20C).l
                moveq   #$11,d0

loc_FA720:                              ; CODE XREF: RunUpdate_BonusStage+146↑j
                                        ; RunUpdate_BonusStage+160↑j ...
                move.l  d0,($FF5894).l

loc_FA726:                              ; CODE XREF: RunUpdate_BonusStage+116↑j
                clr.w   ($FF5742).l
                clr.w   ($FF5740).l
                clr.w   (s_bonus_stage_power_off).l
                clr.w   ($FF547C).l
                moveq   #0,d3
                movea.l #$FF1054,a2

loc_FA746:                              ; CODE XREF: RunUpdate_BonusStage+1C6↓j
                move.l  d3,(a2)+
                addq.l  #1,d3
                moveq   #$14,d0
                cmp.l   d3,d0
                bgt.s   loc_FA746
                clr.w   (s_level_data_load_status_flags).l
                clr.l   -(sp)
                move.l  #$C014,-(sp)
                pea     (off_28).w
                jsr     VDP_UploadOSDTileset
                movea.l #$C00004,a0
                move.l  a0,var_4(a6)
                move.l  #$40000010,(a0)
                moveq   #0,d3

loc_FA77A:                              ; CODE XREF: RunUpdate_BonusStage+208↓j
                movea.l #$C00000,a0
                move.l  a0,var_8(a6)
                move.w  ($FF547C).l,(a0)
                addq.l  #1,d3
                moveq   #$50,d0 ; 'P'
                cmp.l   d3,d0
                bgt.s   loc_FA77A
                movea.l #$C00004,a0
                move.l  a0,var_C(a6)
                move.w  #$9200,(a0)
                pea     (rom_level_data_BG_tileset_bonus_stage).l
                clr.l   -(sp)
                jsr     BonusStage_LoadLZWCompressedTiles
                move.l  #$125,($FF5484).l
                pea     (rom_level_data_FG_tileset_bonus_stage).l
                pea     (dword_24A0).w
                jsr     BonusStage_LoadLZWCompressedTiles
                lea     $1C(sp),sp
                move.l  ($FF5484).l,d0
                addi.l  #$190,d0
                move.l  d0,($FF5480).l
                move.w  (s_bonus_stage_round).l,d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.s   loc_FA82E
                add.l   d0,d0
                move.w  off_FA7F6(pc,d0.l),d0
                jmp     off_FA7F6(pc,d0.w)
; ---------------------------------------------------------------------------
off_FA7F6:      dc.w loc_FA7FE-*        ; DATA XREF: RunUpdate_BonusStage+266↑r
                                        ; RunUpdate_BonusStage:off_FA7F6↓o ...
                dc.w loc_FA806-off_FA7F6
                dc.w loc_FA80E-off_FA7F6
                dc.w loc_FA816-off_FA7F6
; ---------------------------------------------------------------------------

loc_FA7FE:                              ; DATA XREF: RunUpdate_BonusStage:off_FA7F6↑o
                pea     (rom_tileset_trapped_alive).l
                bra.s   loc_FA81C
; ---------------------------------------------------------------------------

loc_FA806:                              ; DATA XREF: RunUpdate_BonusStage+270↑o
                pea     (rom_tileset_cluckers_defense).l
                bra.s   loc_FA81C
; ---------------------------------------------------------------------------

loc_FA80E:                              ; DATA XREF: RunUpdate_BonusStage+272↑o
                pea     (rom_tileset_the_march).l
                bra.s   loc_FA81C
; ---------------------------------------------------------------------------

loc_FA816:                              ; DATA XREF: RunUpdate_BonusStage+274↑o
                pea     (rom_tileset_multiball_stage).l

loc_FA81C:                              ; CODE XREF: RunUpdate_BonusStage+27C↑j
                                        ; RunUpdate_BonusStage+284↑j ...
                move.l  ($FF5480).l,d0
                lsl.l   #5,d0
                move.l  d0,-(sp)
                jsr     BonusStage_LoadLZWCompressedTiles
                addq.l  #8,sp

loc_FA82E:                              ; CODE XREF: RunUpdate_BonusStage+262↑j
                movea.l #$C00004,a0
                move.l  a0,var_C(a6)
                move.l  #$40000003,(a0)
                moveq   #0,d3
                moveq   #0,d4

loc_FA842:                              ; CODE XREF: RunUpdate_BonusStage+396↓j
                moveq   #0,d2
                move.w  d3,d0
                add.w   d0,d0
                movea.l #rom_level_data_BG_tile_layout_bonus_stage,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3

loc_FA854:                              ; CODE XREF: RunUpdate_BonusStage+2E6↓j
                move.w  (a3)+,d0
                addi.w  #-$6000,d0
                movea.l #$C00000,a0
                move.l  a0,var_10(a6)
                move.w  d0,(a0)
                addq.l  #1,d3
                addq.l  #1,d2
                moveq   #8,d0
                cmp.l   d2,d0
                bgt.s   loc_FA854
                move.w  d3,d0
                add.w   d0,d0
                movea.l #rom_level_data_BG_tile_layout_bonus_stage,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                bra.s   loc_FA898
; ---------------------------------------------------------------------------

loc_FA882:                              ; CODE XREF: RunUpdate_BonusStage+314↓j
                move.w  (a3)+,d0
                addi.w  #$2000,d0
                movea.l #$C00000,a0
                move.l  a0,var_14(a6)
                move.w  d0,(a0)
                addq.l  #1,d3
                addq.l  #1,d2

loc_FA898:                              ; CODE XREF: RunUpdate_BonusStage+2F8↑j
                moveq   #$14,d0
                cmp.l   d2,d0
                bgt.s   loc_FA882
                moveq   #1,d2
                move.w  d3,d0
                add.w   d0,d0
                movea.l #word_C6EEE,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3

loc_FA8B0:                              ; CODE XREF: RunUpdate_BonusStage+344↓j
                move.w  (a3),d0
                move.w  #$2800,d1
                eor.w   d1,d0
                movea.l #$C00000,a0
                move.l  a0,var_18(a6)
                move.w  d0,(a0)
                subq.l  #2,a3
                addq.l  #1,d2
                moveq   #$D,d0
                cmp.l   d2,d0
                bgt.s   loc_FA8B0
                move.w  d3,d0
                sub.w   d2,d0
                add.w   d0,d0
                movea.l #rom_level_data_BG_tile_layout_bonus_stage,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                bra.s   loc_FA8FA
; ---------------------------------------------------------------------------

loc_FA8E2:                              ; CODE XREF: RunUpdate_BonusStage+376↓j
                move.w  (a3),d0
                move.w  #$A800,d1
                eor.w   d1,d0
                movea.l #$C00000,a0
                move.l  a0,var_1C(a6)
                move.w  d0,(a0)
                subq.l  #2,a3
                addq.l  #1,d2

loc_FA8FA:                              ; CODE XREF: RunUpdate_BonusStage+358↑j
                moveq   #$15,d0
                cmp.l   d2,d0
                bgt.s   loc_FA8E2
                moveq   #$28,d2 ; '('

loc_FA902:                              ; CODE XREF: RunUpdate_BonusStage+38E↓j
                movea.l #$C00000,a0
                move.l  a0,var_20(a6)
                move.w  #1,(a0)
                addq.l  #1,d2
                moveq   #$40,d0 ; '@'
                cmp.l   d2,d0
                bgt.s   loc_FA902
                addq.l  #1,d4
                moveq   #$13,d0
                cmp.l   d4,d0
                bgt.w   loc_FA842
                bra.w   loc_FA9F8
; ---------------------------------------------------------------------------

loc_FA926:                              ; CODE XREF: RunUpdate_BonusStage+474↓j
                moveq   #0,d2
                move.w  d3,d0
                add.w   d0,d0
                movea.l #rom_level_data_BG_tile_layout_bonus_stage,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3

loc_FA938:                              ; CODE XREF: RunUpdate_BonusStage+3CA↓j
                move.w  (a3)+,d0
                addi.w  #-$8000,d0
                movea.l #$C00000,a0
                move.l  a0,var_24(a6)
                move.w  d0,(a0)
                addq.l  #1,d3
                addq.l  #1,d2
                moveq   #$C,d0
                cmp.l   d2,d0
                bgt.s   loc_FA938
                move.w  d3,d0
                add.w   d0,d0
                movea.l #rom_level_data_BG_tile_layout_bonus_stage,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                bra.s   loc_FA976
; ---------------------------------------------------------------------------

loc_FA966:                              ; CODE XREF: RunUpdate_BonusStage+3F2↓j
                movea.l #$C00000,a0
                move.l  a0,var_28(a6)
                move.w  (a3)+,(a0)
                addq.l  #1,d3
                addq.l  #1,d2

loc_FA976:                              ; CODE XREF: RunUpdate_BonusStage+3DC↑j
                moveq   #$14,d0
                cmp.l   d2,d0
                bgt.s   loc_FA966
                moveq   #1,d2
                move.w  d3,d0
                add.w   d0,d0
                movea.l #word_C6EEE,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3

loc_FA98E:                              ; CODE XREF: RunUpdate_BonusStage+422↓j
                move.w  (a3),d0
                move.w  #$800,d1
                eor.w   d1,d0
                movea.l #$C00000,a0
                move.l  a0,var_2C(a6)
                move.w  d0,(a0)
                subq.l  #2,a3
                addq.l  #1,d2
                moveq   #9,d0
                cmp.l   d2,d0
                bgt.s   loc_FA98E
                move.w  d3,d0
                sub.w   d2,d0
                add.w   d0,d0
                movea.l #rom_level_data_BG_tile_layout_bonus_stage,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                bra.s   loc_FA9D8
; ---------------------------------------------------------------------------

loc_FA9C0:                              ; CODE XREF: RunUpdate_BonusStage+454↓j
                move.w  (a3),d0
                move.w  #$8800,d1
                eor.w   d1,d0
                movea.l #$C00000,a0
                move.l  a0,var_30(a6)
                move.w  d0,(a0)
                subq.l  #2,a3
                addq.l  #1,d2

loc_FA9D8:                              ; CODE XREF: RunUpdate_BonusStage+436↑j
                moveq   #$15,d0
                cmp.l   d2,d0
                bgt.s   loc_FA9C0
                moveq   #$28,d2 ; '('

loc_FA9E0:                              ; CODE XREF: RunUpdate_BonusStage+46C↓j
                movea.l #$C00000,a0
                move.l  a0,var_34(a6)
                move.w  #1,(a0)
                addq.l  #1,d2
                moveq   #$40,d0 ; '@'
                cmp.l   d2,d0
                bgt.s   loc_FA9E0
                addq.l  #1,d4

loc_FA9F8:                              ; CODE XREF: RunUpdate_BonusStage+39A↑j
                moveq   #$1C,d0
                cmp.l   d4,d0
                bgt.w   loc_FA926
                movea.l #$C00004,a0
                move.l  a0,var_38(a6)
                move.l  #$60000003,(a0)
                moveq   #0,d3
                moveq   #0,d4

loc_FAA14:                              ; CODE XREF: RunUpdate_BonusStage+502↓j
                moveq   #0,d2
                move.w  d3,d0
                add.w   d0,d0
                movea.l #rom_level_data_FG_tile_layout_bonus_stage,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3

loc_FAA26:                              ; CODE XREF: RunUpdate_BonusStage+4B2↓j
                movea.l #$C00000,a0
                move.l  a0,var_3C(a6)
                move.w  (a3)+,(a0)
                addq.l  #1,d3
                addq.l  #1,d2
                moveq   #$14,d0
                cmp.l   d2,d0
                bgt.s   loc_FAA26
                moveq   #1,d2
                move.w  d3,d0
                add.w   d0,d0
                movea.l #word_C734E,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3

loc_FAA4E:                              ; CODE XREF: RunUpdate_BonusStage+4E2↓j
                move.w  (a3),d0
                move.w  #$800,d1
                eor.w   d1,d0
                movea.l #$C00000,a0
                move.l  a0,var_40(a6)
                move.w  d0,(a0)
                subq.l  #2,a3
                addq.l  #1,d2
                moveq   #$15,d0
                cmp.l   d2,d0
                bgt.s   loc_FAA4E
                moveq   #$28,d2 ; '('

loc_FAA6E:                              ; CODE XREF: RunUpdate_BonusStage+4FA↓j
                movea.l #$C00000,a0
                move.l  a0,var_44(a6)
                move.w  #1,(a0)
                addq.l  #1,d2
                moveq   #$40,d0 ; '@'
                cmp.l   d2,d0
                bgt.s   loc_FAA6E
                addq.l  #1,d4
                moveq   #$1C,d0
                cmp.l   d4,d0
                bgt.s   loc_FAA14
                move.w  (s_bonus_stage_round).l,d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_FABAA
                add.l   d0,d0
                move.w  off_FAAA6(pc,d0.l),d0
                jmp     off_FAAA6(pc,d0.w)
; ---------------------------------------------------------------------------
off_FAAA6:      dc.w loc_FAAAE-*        ; DATA XREF: RunUpdate_BonusStage+516↑r
                                        ; RunUpdate_BonusStage:off_FAAA6↓o ...
                dc.w loc_FAAEC-off_FAAA6
                dc.w loc_FAB28-off_FAAA6
                dc.w loc_FAB64-off_FAAA6
; ---------------------------------------------------------------------------

loc_FAAAE:                              ; DATA XREF: RunUpdate_BonusStage:off_FAAA6↑o
                move.l  #$11DC,($FF0364).l
                pea     ($1F).w
                clr.l   -(sp)
                jsr     VDPPalette_AssignPaletteToSlot
                pea     (off_20).w
                pea     (1).w
                jsr     VDPPalette_AssignPaletteToSlot
                pea     ($21).w
                pea     (2).w
                jsr     VDPPalette_AssignPaletteToSlot
                lea     $18(sp),sp
                pea     ($22).w
                bra.w   loc_FAB9E
; ---------------------------------------------------------------------------

loc_FAAEC:                              ; DATA XREF: RunUpdate_BonusStage+520↑o
                move.l  #$125C,($FF0364).l
                pea     ($23).w
                clr.l   -(sp)
                jsr     VDPPalette_AssignPaletteToSlot
                pea     (off_24).w
                pea     (1).w
                jsr     VDPPalette_AssignPaletteToSlot
                pea     ($25).w
                pea     (2).w
                jsr     VDPPalette_AssignPaletteToSlot
                lea     $18(sp),sp
                pea     ($26).w
                bra.s   loc_FAB9E
; ---------------------------------------------------------------------------

loc_FAB28:                              ; DATA XREF: RunUpdate_BonusStage+522↑o
                move.l  #$12DC,($FF0364).l
                pea     ($27).w
                clr.l   -(sp)
                jsr     VDPPalette_AssignPaletteToSlot
                pea     (off_28).w
                pea     (1).w
                jsr     VDPPalette_AssignPaletteToSlot
                pea     ($29).w
                pea     (2).w
                jsr     VDPPalette_AssignPaletteToSlot
                lea     $18(sp),sp
                pea     ($2A).w
                bra.s   loc_FAB9E
; ---------------------------------------------------------------------------

loc_FAB64:                              ; DATA XREF: RunUpdate_BonusStage+524↑o
                move.l  #$135C,($FF0364).l
                pea     ($2B).w
                clr.l   -(sp)
                jsr     VDPPalette_AssignPaletteToSlot
                pea     (off_2C).w
                pea     (1).w
                jsr     VDPPalette_AssignPaletteToSlot
                pea     ($2D).w
                pea     (2).w
                jsr     VDPPalette_AssignPaletteToSlot
                lea     $18(sp),sp
                pea     ($2E).w

loc_FAB9E:                              ; CODE XREF: RunUpdate_BonusStage+560↑j
                                        ; RunUpdate_BonusStage+59E↑j ...
                pea     (3).w
                jsr     VDPPalette_AssignPaletteToSlot
                addq.l  #8,sp

loc_FABAA:                              ; CODE XREF: RunUpdate_BonusStage+510↑j
                clr.w   d4
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                lsl.l   #5,d0
                movea.l #s_palette_colour_data_array,a0

loc_FABBA:                              ; DATA XREF: ROM:00017530↑o
                adda.l  d0,a0
                movea.l a0,a4

loc_FABBE:                              ; CODE XREF: RunUpdate_BonusStage+678↓j
                clr.w   d3
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a3
                movea.l ($FF0364).l,a2

loc_FABD2:                              ; CODE XREF: RunUpdate_BonusStage+65E↓j
                move.l  d4,d0
                addq.w  #1,d4
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  (a2,a0.l),(a3)+
                addq.w  #1,d3
                cmpi.w  #$10,d3
                blt.s   loc_FABD2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     VDP_SetPaletteUploadRequestFlag
                addq.l  #4,sp
                moveq   #$20,d0 ; ' '
                adda.l  d0,a4
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_FABBE
                move.w  #$FFFF,(s_bonus_stage_things).l
                move.l  #$300000,(s_bonus_stage_things+$6).l
                move.l  #$1130000,(s_bonus_stage_things+$2).l
                jsr     Util_rand
                ext.l   d0
                addi.l  #$80000,d0
                move.l  d0,(s_bonus_stage_things+$E).l
                move.l  #$FF7798,(s_bonus_stage_things+$18).l
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  d0,($FF77A6).l
                moveq   #2,d0
                cmp.l   (s_bonus_stage_ball_count).l,d0
                bgt.s   loc_FACA0
                move.w  #$FFFF,(s_bonus_stage_things+1*$1C).l
                move.l  #$200000,(s_bonus_stage_things+1*$1C+$6).l
                move.l  #$1130000,(s_bonus_stage_things+1*$1C+$2).l
                jsr     Util_rand
                ext.l   d0
                addi.l  #$80000,d0
                move.l  d0,(s_bonus_stage_things+1*$1C+$E).l
                move.l  #$FF77B8,(s_bonus_stage_things+1*$1C+$18).l
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  d0,($FF77C6).l

loc_FACA0:                              ; CODE XREF: RunUpdate_BonusStage+6CC↑j
                moveq   #3,d0
                cmp.l   (s_bonus_stage_ball_count).l,d0
                bgt.s   loc_FACF4
                move.w  #$FFFF,(s_bonus_stage_things+2*$1C).l
                move.l  #$100000,(s_bonus_stage_things+2*$1C+$6).l
                move.l  #$1130000,(s_bonus_stage_things+2*$1C+$2).l
                jsr     Util_rand
                ext.l   d0
                addi.l  #$80000,d0
                move.l  d0,(s_bonus_stage_things+2*$1C+$E).l
                move.l  #$FF77D8,(s_bonus_stage_things+2*$1C+$18).l
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  d0,($FF77E6).l

loc_FACF4:                              ; CODE XREF: RunUpdate_BonusStage+720↑j
                moveq   #4,d0
                cmp.l   (s_bonus_stage_ball_count).l,d0
                bgt.s   loc_FAD48
                move.w  #$FFFF,(s_bonus_stage_things+3*$1C).l
                move.l  #$100000,(s_bonus_stage_things+3*$1C+$6).l
                move.l  #$1130000,(s_bonus_stage_things+3*$1C+$2).l
                jsr     Util_rand
                ext.l   d0
                addi.l  #$80000,d0
                move.l  d0,(s_bonus_stage_things+3*$1C+$E).l
                move.l  #$FF77F8,(s_bonus_stage_things+3*$1C+$18).l
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  d0,($FF7806).l

loc_FAD48:                              ; CODE XREF: RunUpdate_BonusStage+774↑j
                moveq   #5,d0
                cmp.l   (s_bonus_stage_ball_count).l,d0
                bgt.s   loc_FAD9C
                move.w  #$FFFF,(s_bonus_stage_things+4*$1C).l
                move.l  #$100000,(s_bonus_stage_things+4*$1C+$6).l
                move.l  #$1130000,(s_bonus_stage_things+4*$1C+$2).l
                jsr     Util_rand
                ext.l   d0
                addi.l  #$80000,d0
                move.l  d0,(s_bonus_stage_things+4*$1C+$E).l
                move.l  #$FF7818,(s_bonus_stage_things+4*$1C+$18).l
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  d0,($FF7826).l

loc_FAD9C:                              ; CODE XREF: RunUpdate_BonusStage+7C8↑j
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things,a0
                move.w  #1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+$6,a0
                move.l  #$893D71,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+$18,a0
                move.l  #$FF3F3C,(a0,d0.w)
                move.w  #$3C,($FF3F44).l ; '<'
                move.w  #$7D,($FF3F46).l ; '}'
                move.l  ($FF5484).l,d0
                move.l  d0,d5
                addi.w  #$4000,d0
                move.w  d0,($FF3F4A).l
                move.l  #off_C8D8A,($FF3F50).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+1*$1C,a0
                move.w  #1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+1*$1C+$6,a0
                move.l  #$3D51EC,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+1*$1C+$18,a0
                move.l  #$FF3F5C,(a0,d0.w)
                move.w  #$4B,($FF3F64).l ; 'K'
                move.w  #$97,($FF3F66).l
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  d0,($FF3F6A).l
                move.l  #off_C8DA0,($FF3F70).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+2*$1C,a0
                move.w  #1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+2*$1C+$6,a0
                move.l  #$893D71,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+2*$1C+$18,a0
                move.l  #$FF3F7C,(a0,d0.w)
                move.w  #$104,($FF3F84).l
                move.w  #$7D,($FF3F86).l ; '}'
                move.w  ($FF5486).l,d0
                addi.w  #$4800,d0
                move.w  d0,($FF3F8A).l
                move.l  #off_C8D8A,($FF3F90).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+3*$1C,a0
                move.w  #1,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+3*$1C+$6,a0
                move.l  #$3D51EC,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+3*$1C+$18,a0
                move.l  #$FF3F9C,(a0,d0.w)
                move.w  #$F5,($FF3FA4).l
                move.w  #$97,($FF3FA6).l
                move.w  ($FF5486).l,d0
                addi.w  #$4800,d0
                move.w  d0,($FF3FAA).l
                move.l  #off_C8DA0,($FF3FB0).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+4*$1C,a0
                move.w  #2,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+4*$1C+$18,a0
                move.l  #$FF3FBC,(a0,d0.w)
                move.w  #$6E,($FF3FC4).l ; 'n'
                move.w  #$C9,($FF3FC6).l
                move.w  ($FF5486).l,d0
                addi.w  #-$4000,d0
                move.w  d0,($FF3FCA).l
                move.l  #off_C8DBE,($FF3FD0).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+5*$1C,a0
                move.w  #2,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+5*$1C+$18,a0
                move.l  #$FF3FDC,(a0,d0.w)
                move.w  #$D2,($FF3FE4).l
                move.w  #$C9,($FF3FE6).l
                move.w  ($FF5486).l,d0
                addi.w  #-$3800,d0
                move.w  d0,($FF3FEA).l
                move.l  #off_C8DBE,($FF3FF0).l
                move.w  (s_bonus_stage_round).l,d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_FC42A
                add.l   d0,d0
                move.w  off_FB068(pc,d0.l),d0
                jmp     off_FB068(pc,d0.w)
; ---------------------------------------------------------------------------
off_FB068:      dc.w loc_FB070-*        ; DATA XREF: RunUpdate_BonusStage+AD8↑r
                                        ; RunUpdate_BonusStage:off_FB068↓o ...
                dc.w loc_FB36C-off_FB068
                dc.w loc_FB526-off_FB068
                dc.w loc_FBB00-off_FB068
; ---------------------------------------------------------------------------

loc_FB070:                              ; DATA XREF: RunUpdate_BonusStage:off_FB068↑o
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                move.w  #3,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$2,a0
                move.l  #$920000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$6,a0
                move.l  #$FA0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+$E).l
                move.l  #off_CB062,(s_bonus_stage_robo_parts+$14).l
                move.l  #s_bonus_stage_robo_parts+1*$20,(s_bonus_stage_robo_parts).l
                move.l  #off_D2296,(s_bonus_stage_robo_parts+$18).l
                move.w  ($FF5482).l,d0
                addi.w  #$6800,d0
                move.w  d0,(s_bonus_stage_robo_parts+1*$20+$E).l
                move.l  #off_CB062,(s_bonus_stage_robo_parts+1*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+2*$20,(s_bonus_stage_robo_parts+1*$20).l
                move.l  #s_bonus_stage_robo_parts,(s_bonus_stage_robo_parts+1*$20+$4).l
                move.l  #off_D2296,(s_bonus_stage_robo_parts+1*$20+$18).l
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+2*$20+$E).l
                move.l  #off_CB01C,(s_bonus_stage_robo_parts+2*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+3*$20,(s_bonus_stage_robo_parts+2*$20).l
                move.l  #s_bonus_stage_robo_parts+1*$20,(s_bonus_stage_robo_parts+2*$20+$4).l
                move.l  #off_D219C,(s_bonus_stage_robo_parts+2*$20+$18).l
                move.w  ($FF5482).l,d0
                addi.w  #$6800,d0
                move.w  d0,(s_bonus_stage_robo_parts+3*$20+$E).l
                move.l  #off_CB01C,(s_bonus_stage_robo_parts+3*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+4*$20,(s_bonus_stage_robo_parts+3*$20).l
                move.l  #s_bonus_stage_robo_parts+2*$20,(s_bonus_stage_robo_parts+3*$20+$4).l
                move.l  #off_D219C,(s_bonus_stage_robo_parts+3*$20+$18).l
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+4*$20+$E).l
                move.l  #off_CA362,(s_bonus_stage_robo_parts+4*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+3*$20,(s_bonus_stage_robo_parts+4*$20+$4).l
                move.l  #off_D237C,(s_bonus_stage_robo_parts+4*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                move.w  #$D,(a0,d0.w)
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
                move.l  #$18E0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+5*$20,(a0,d0.w)
                move.w  ($FF5482).l,(s_bonus_stage_robo_parts+5*$20+$E).l
                move.l  #off_CB0EC,(s_bonus_stage_robo_parts+5*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+6*$20,(s_bonus_stage_robo_parts+5*$20).l
                move.l  #off_D212E,(s_bonus_stage_robo_parts+5*$20+$18).l
                move.w  ($FF5482).l,(s_bonus_stage_robo_parts+6*$20+$E).l
                move.l  #off_CB108,(s_bonus_stage_robo_parts+6*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+7*$20,(s_bonus_stage_robo_parts+6*$20).l
                move.l  #s_bonus_stage_robo_parts+5*$20,(s_bonus_stage_robo_parts+6*$20+$4).l
                move.l  #off_D2138,(s_bonus_stage_robo_parts+6*$20+$18).l
                move.w  ($FF5482).l,(s_bonus_stage_robo_parts+7*$20+$E).l
                move.l  #off_CB0EC,(s_bonus_stage_robo_parts+7*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+8*$20,(s_bonus_stage_robo_parts+7*$20).l
                move.l  #s_bonus_stage_robo_parts+6*$20,(s_bonus_stage_robo_parts+7*$20+$4).l
                move.l  #off_D212E,(s_bonus_stage_robo_parts+7*$20+$18).l
                move.w  ($FF5482).l,(s_bonus_stage_robo_parts+8*$20+$E).l
                move.l  #off_CB108,(s_bonus_stage_robo_parts+8*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+9*$20,(s_bonus_stage_robo_parts+8*$20).l
                move.l  #s_bonus_stage_robo_parts+7*$20,(s_bonus_stage_robo_parts+8*$20+$4).l
                move.l  #off_D2138,(s_bonus_stage_robo_parts+8*$20+$18).l
                move.w  ($FF5482).l,(s_bonus_stage_robo_parts+9*$20+$E).l
                move.l  #off_CB0EC,(s_bonus_stage_robo_parts+9*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+10*$20,(s_bonus_stage_robo_parts+9*$20).l
                move.l  #s_bonus_stage_robo_parts+8*$20,(s_bonus_stage_robo_parts+9*$20+$4).l
                move.l  #off_D212E,(s_bonus_stage_robo_parts+9*$20+$18).l
                move.w  ($FF5482).l,(s_bonus_stage_robo_parts+10*$20+$E).l
                move.l  #off_CB108,(s_bonus_stage_robo_parts+10*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+9*$20,(s_bonus_stage_robo_parts+10*$20+$4).l
                move.l  #off_D2138,(s_bonus_stage_robo_parts+10*$20+$18).l
                bra.w   loc_FC42A
; ---------------------------------------------------------------------------

loc_FB36C:                              ; DATA XREF: RunUpdate_BonusStage+AE2↑o
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                move.w  #$B,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$2,a0
                move.l  #$920000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$6,a0
                move.l  #$15F0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+$E).l
                move.l  #off_D0EC0,(s_bonus_stage_robo_parts+$14).l
                move.l  #off_D2F8E,(s_bonus_stage_robo_parts+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                move.w  #$A,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$2,a0
                move.l  #$510000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$6,a0
                move.l  #$B90000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+1*$20,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+1*$20+$E).l
                move.l  #off_D0E36,(s_bonus_stage_robo_parts+1*$20+$14).l
                move.l  #rom_bonus_stage_anim_chicken,(s_bonus_stage_robo_parts+1*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C,a0
                move.w  #$C,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$2,a0
                move.l  #$920000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$6,a0
                move.l  #$1040000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+2*$20,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+2*$20+$E).l
                move.l  #off_D0E36,(s_bonus_stage_robo_parts+2*$20+$14).l
                move.l  #rom_bonus_stage_anim_chicken,(s_bonus_stage_robo_parts+2*$20+$18).l
                bra.w   loc_FC42A
; ---------------------------------------------------------------------------

loc_FB526:                              ; DATA XREF: RunUpdate_BonusStage+AE4↑o
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                move.w  #9,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$2,a0
                move.l  #$920000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$6,a0
                move.l  #$C80000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+8*$20,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+8*$20+$E).l
                move.l  #off_CC6FA,(s_bonus_stage_robo_parts+8*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+7*$20,(s_bonus_stage_robo_parts+8*$20).l
                move.l  #off_D2ADE,(s_bonus_stage_robo_parts+8*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+8*$20+$1C).l
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+7*$20+$E).l
                move.l  #off_CC6FA,(s_bonus_stage_robo_parts+7*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+8*$20,(s_bonus_stage_robo_parts+7*$20+$4).l
                move.l  #off_D2B6A,(s_bonus_stage_robo_parts+7*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+7*$20+$1C).l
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
                move.l  #$1840000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+$E).l
                move.l  #off_CC6FA,(s_bonus_stage_robo_parts+$14).l
                move.l  #off_D28E0,(s_bonus_stage_robo_parts+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+$1C).l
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
                move.l  #$530000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$6,a0
                move.l  #$1840000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+1*$20,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+1*$20+$E).l
                move.l  #off_CC6FA,(s_bonus_stage_robo_parts+1*$20+$14).l
                move.l  #off_D28E0,(s_bonus_stage_robo_parts+1*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+1*$20+$1C).l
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
                move.l  #$D10000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$6,a0
                move.l  #$1840000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+2*$20,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+2*$20+$E).l
                move.l  #off_CC6FA,(s_bonus_stage_robo_parts+2*$20+$14).l
                move.l  #off_D28E0,(s_bonus_stage_robo_parts+2*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+2*$20+$1C).l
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
                move.l  #$140000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$6,a0
                move.l  #$1840000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+3*$20,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+3*$20+$E).l
                move.l  #off_CC6FA,(s_bonus_stage_robo_parts+3*$20+$14).l
                move.l  #off_D28E0,(s_bonus_stage_robo_parts+3*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+3*$20+$1C).l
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
                move.l  #$1100000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$6,a0
                move.l  #$1840000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+4*$20,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+4*$20+$E).l
                move.l  #off_CC6FA,(s_bonus_stage_robo_parts+4*$20+$14).l
                move.l  #off_D28E0,(s_bonus_stage_robo_parts+4*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+4*$20+$1C).l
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
                move.l  #$1100000,(a0,d0.w)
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
                movea.l #s_bonus_stage_things+13*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+5*$20,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+5*$20+$E).l
                move.l  #off_CC6FA,(s_bonus_stage_robo_parts+5*$20+$14).l
                move.l  #off_D28E0,(s_bonus_stage_robo_parts+5*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+5*$20+$1C).l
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
                move.l  #$140000,(a0,d0.w)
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
                movea.l #s_bonus_stage_things+14*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+6*$20,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+6*$20+$E).l
                move.l  #off_CC6FA,(s_bonus_stage_robo_parts+6*$20+$14).l
                move.l  #off_D28E0,(s_bonus_stage_robo_parts+6*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+6*$20+$1C).l
                bra.w   loc_FC42A
; ---------------------------------------------------------------------------

loc_FBB00:                              ; DATA XREF: RunUpdate_BonusStage+AE6↑o
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                move.w  #6,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$2,a0
                move.l  #$920000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$6,a0
                move.l  #$12A0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+1*$20,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+$E).l
                move.l  #off_CF04E,(s_bonus_stage_robo_parts+$14).l
                move.l  #s_bonus_stage_robo_parts+14*$20,(s_bonus_stage_robo_parts+$4).l
                move.l  #off_D2638,(s_bonus_stage_robo_parts+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+$1C).l

loc_FBBBA:                              ; DATA XREF: ROM:00025678↑o
                                        ; ROM:000256F4↑o ...
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+1*$20+$E).l
                move.l  #off_CF05C,(s_bonus_stage_robo_parts+1*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+2*$20,(s_bonus_stage_robo_parts+1*$20).l
                move.l  #off_D28D6,(s_bonus_stage_robo_parts+1*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+1*$20+$1C).l
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+2*$20+$E).l
                move.l  #off_CF078,(s_bonus_stage_robo_parts+2*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+3*$20,(s_bonus_stage_robo_parts+2*$20).l
                move.l  #s_bonus_stage_robo_parts+1*$20,(s_bonus_stage_robo_parts+2*$20+$4).l
                move.l  #off_D28AE,(s_bonus_stage_robo_parts+2*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+2*$20+$1C).l
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+3*$20+$E).l
                move.l  #off_CF094,(s_bonus_stage_robo_parts+3*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+4*$20,(s_bonus_stage_robo_parts+3*$20).l
                move.l  #s_bonus_stage_robo_parts+2*$20,(s_bonus_stage_robo_parts+3*$20+$4).l
                move.l  #off_D2886,(s_bonus_stage_robo_parts+3*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+3*$20+$1C).l
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+4*$20+$E).l
                move.l  #off_CF0B0,(s_bonus_stage_robo_parts+4*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+5*$20,(s_bonus_stage_robo_parts+4*$20).l
                move.l  #s_bonus_stage_robo_parts+3*$20,(s_bonus_stage_robo_parts+4*$20+$4).l
                move.l  #off_D285E,(s_bonus_stage_robo_parts+4*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+4*$20+$1C).l
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+5*$20+$E).l
                move.l  #off_CF0CC,(s_bonus_stage_robo_parts+5*$20+$14).l
                move.l  #s_bonus_stage_robo_parts+14*$20,(s_bonus_stage_robo_parts+5*$20).l
                move.l  #s_bonus_stage_robo_parts+4*$20,(s_bonus_stage_robo_parts+5*$20+$4).l
                move.l  #off_D2836,(s_bonus_stage_robo_parts+5*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+5*$20+$1C).l
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+14*$20+$E).l
                move.l  #off_CF04E,(s_bonus_stage_robo_parts+14*$20+$14).l
                move.l  #s_bonus_stage_robo_parts,(s_bonus_stage_robo_parts+14*$20).l
                move.l  #s_bonus_stage_robo_parts+5*$20,(s_bonus_stage_robo_parts+14*$20+$4).l
                move.l  #off_D27DC,(s_bonus_stage_robo_parts+14*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+14*$20+$1C).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                move.w  #7,(a0,d0.w)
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
                move.l  #$17F0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+6*$20,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+6*$20+$E).l
                move.l  #off_CF0E8,(s_bonus_stage_robo_parts+6*$20+$14).l
                move.w  #$C,(s_bonus_stage_robo_parts+6*$20+$10).l
                move.l  #off_D2598,(s_bonus_stage_robo_parts+6*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+6*$20+$1C).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C,a0
                move.w  #7,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$2,a0
                move.l  #$3D0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$6,a0
                move.l  #$12A0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+7*$20,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$12,a0
                move.w  #2,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+7*$20+$E).l
                move.l  #off_CF0E8,(s_bonus_stage_robo_parts+7*$20+$14).l
                move.w  #$C,(s_bonus_stage_robo_parts+7*$20+$10).l
                move.l  #off_D25C0,(s_bonus_stage_robo_parts+7*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+7*$20+$1C).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C,a0
                move.w  #7,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$2,a0
                move.l  #$920000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$6,a0
                move.l  #$D50000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+8*$20,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C+$12,a0
                move.w  #4,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+8*$20+$E).l
                move.l  #off_CF0E8,(s_bonus_stage_robo_parts+8*$20+$14).l
                move.w  #$C,(s_bonus_stage_robo_parts+8*$20+$10).l
                move.l  #off_D25E8,(s_bonus_stage_robo_parts+8*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+10*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+8*$20+$1C).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C,a0
                move.w  #7,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$2,a0
                move.l  #$E70000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$6,a0
                move.l  #$12A0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+9*$20,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C+$12,a0
                move.w  #6,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+9*$20+$E).l
                move.l  #off_CF0E8,(s_bonus_stage_robo_parts+9*$20+$14).l
                move.w  #$C,(s_bonus_stage_robo_parts+9*$20+$10).l
                move.l  #off_D2610,(s_bonus_stage_robo_parts+9*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+11*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+9*$20+$1C).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C,a0
                move.w  #7,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$2,a0
                move.l  #$4F0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$6,a0
                move.l  #$16D0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+10*$20,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C+$12,a0
                move.w  #1,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+10*$20+$E).l
                move.l  #off_CF0E8,(s_bonus_stage_robo_parts+10*$20+$14).l
                move.w  #$C,(s_bonus_stage_robo_parts+10*$20+$10).l
                move.l  #off_D25AC,(s_bonus_stage_robo_parts+10*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+12*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+10*$20+$1C).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C,a0
                move.w  #7,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$2,a0
                move.l  #$4F0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$6,a0
                move.l  #$E70000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+11*$20,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C+$12,a0
                move.w  #3,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+11*$20+$E).l
                move.l  #off_CF0E8,(s_bonus_stage_robo_parts+11*$20+$14).l
                move.w  #$C,(s_bonus_stage_robo_parts+11*$20+$10).l
                move.l  #off_D25D4,(s_bonus_stage_robo_parts+11*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+13*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+11*$20+$1C).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C,a0
                move.w  #7,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$2,a0
                move.l  #$D50000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$6,a0
                move.l  #$E70000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+12*$20,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C+$12,a0
                move.w  #5,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+12*$20+$E).l
                move.l  #off_CF0E8,(s_bonus_stage_robo_parts+12*$20+$14).l
                move.w  #$C,(s_bonus_stage_robo_parts+12*$20+$10).l
                move.l  #off_D25FC,(s_bonus_stage_robo_parts+12*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+14*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+12*$20+$1C).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+15*$1C,a0
                move.w  #7,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+15*$1C+$2,a0
                move.l  #$D50000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+15*$1C+$6,a0
                move.l  #$16D0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+15*$1C+$18,a0
                move.l  #s_bonus_stage_robo_parts+13*$20,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+15*$1C+$12,a0
                move.w  #7,(a0,d0.w)
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                move.w  d0,(s_bonus_stage_robo_parts+13*$20+$E).l
                move.l  #off_CF0E8,(s_bonus_stage_robo_parts+13*$20+$14).l
                move.w  #$C,(s_bonus_stage_robo_parts+13*$20+$10).l
                move.l  #off_D2624,(s_bonus_stage_robo_parts+13*$20+$18).l
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+15*$1C,a0
                lea     (a0,d0.w),a0
                move.l  a0,(s_bonus_stage_robo_parts+13*$20+$1C).l

loc_FC42A:                              ; CODE XREF: RunUpdate_BonusStage+AD2↑j
                                        ; RunUpdate_BonusStage+DE0↑j ...
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+7*$1C,a0
                move.w  #4,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+7*$1C+$2,a0
                move.l  #$920000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+7*$1C+$6,a0
                move.l  #$12A0000,(a0,d0.w)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+7*$1C+$18,a0
                move.l  #$FF40C0,(a0,d0.w)
                move.w  d5,d0
                addi.w  #$2000,d0
                move.w  d0,($FF40CE).l
                move.l  #off_C8E6A,($FF40D4).l
                move.w  #$22,($FF40C8).l ; '"'
                move.w  #$2C,($FF40CA).l ; ','
                move.l  #$FF4100,($FF40C0).l
                move.w  d5,d0
                addi.w  #-$4000,d0
                move.w  d0,($FF410E).l
                move.l  #off_C8E78,($FF4114).l
                move.w  #$B0,($FF410A).l
                move.l  #$FF4120,($FF4100).l
                move.l  #$FF40C0,($FF4104).l
                move.w  d5,d0
                addi.w  #$2000,d0
                move.w  d0,($FF412E).l
                move.l  #off_C8EC2,($FF4134).l
                move.w  #$50,($FF412A).l ; 'P'
                move.l  #$FF4140,($FF4120).l
                move.l  #$FF4100,($FF4124).l
                move.l  d5,d0
                addi.l  #$2800,d0
                move.l  d0,d6
                move.w  d0,($FF414E).l
                move.l  #off_C8E6A,($FF4154).l
                move.w  #$11E,($FF4148).l
                move.w  #$2C,($FF414A).l ; ','
                move.l  #$FF4180,($FF4140).l
                move.l  #$FF4120,($FF4144).l
                move.w  d5,d0
                addi.w  #-$3800,d0
                move.w  d0,($FF418E).l
                move.l  #off_C8E78,($FF4194).l
                move.w  #$140,($FF4188).l
                move.w  #$B0,($FF418A).l
                move.l  #$FF41A0,($FF4180).l
                move.l  #$FF4140,($FF4184).l
                move.w  d6,($FF41AE).l
                move.l  #off_C8EC2,($FF41B4).l
                move.w  #$140,($FF41A8).l
                move.w  #$50,($FF41AA).l ; 'P'
                move.l  #$FF4180,($FF41A4).l
                if FEATURE_BONUS_MODE
                jmp     bonus_stage_fade_up
                endc
actually_start_bonus:
                jsr     GEMS_StopAll
                pea     (9).w
                jsr     GEMS_PlayAudio
                addq.l  #4,sp

loc_FC5E0:                              ; CODE XREF: RunUpdate_BonusStage+3976↓j
                                        ; RunUpdate_BonusStage+3980↓j ...
                cmpi.w  #3,(s_bonus_stage_round).l
                bne.s   loc_FC610
                cmpi.w  #8,(s_bonus_stage_clucks_destroyed).l
                bge.s   loc_FC610
                subq.w  #1,($FF7794).l
                bgt.s   loc_FC610
                move.w  #$1E,($FF7794).l
                pea     ($61).w
                jsr     GEMS_StartSound
                addq.l  #4,sp

loc_FC610:                              ; CODE XREF: RunUpdate_BonusStage+2060↑j
                                        ; RunUpdate_BonusStage+206A↑j ...
                move.w  (s_gamepad_input).l,(s_previous_gamepad_input).l
                moveq   #0,d0
                move.b  (s_joystick_port_1).l,d0
                move.w  d0,(s_gamepad_input).l
                move.b  ($FF573D).l,d0
                move.b  (s_previous_held_buttons).l,d1
                eor.b   d1,d0
                and.b   ($FF573D).l,d0
                move.b  d0,(s_gamepad_input).l
                tst.w   (s_bonus_stage_power_off).l
                bne.w   loc_FC8D6
                tst.w   ($FF5742).l
                beq.s   loc_FC65A
                subq.w  #1,($FF5742).l

loc_FC65A:                              ; CODE XREF: RunUpdate_BonusStage+20CA↑j
                tst.w   ($FF5740).l
                beq.s   loc_FC668
                subq.w  #1,($FF5740).l

loc_FC668:                              ; CODE XREF: RunUpdate_BonusStage+20D8↑j
                moveq   #0,d2
                move.w  (s_gamepad_input).l,d2
                btst    #7,d2
                beq.w   loc_FC780
                jsr     GEMS_PauseAll
                jsr     OSD_ClearMessageQueue
                pea     ($2B).w
                bsr.w   StartMessage
                jsr     OSD_RunAnimationUpdate
                jsr     WaitForVBlank
                bra.s   loc_FC6D4
; ---------------------------------------------------------------------------

loc_FC69A:                              ; CODE XREF: RunUpdate_BonusStage+2150↓j
                move.w  (s_gamepad_input).l,(s_previous_gamepad_input).l
                moveq   #0,d0
                move.b  (s_joystick_port_1).l,d0
                move.w  d0,(s_gamepad_input).l
                move.b  ($FF573D).l,d0
                move.b  (s_previous_held_buttons).l,d1
                eor.b   d1,d0
                and.b   ($FF573D).l,d0
                move.b  d0,(s_gamepad_input).l
                moveq   #0,d2
                move.w  (s_gamepad_input).l,d2

loc_FC6D4:                              ; CODE XREF: RunUpdate_BonusStage+2110↑j
                btst    #7,d2
                bne.s   loc_FC69A
                bra.s   loc_FC716
; ---------------------------------------------------------------------------

loc_FC6DC:                              ; CODE XREF: RunUpdate_BonusStage+2192↓j
                move.w  (s_gamepad_input).l,(s_previous_gamepad_input).l
                moveq   #0,d0
                move.b  (s_joystick_port_1).l,d0
                move.w  d0,(s_gamepad_input).l
                move.b  ($FF573D).l,d0
                move.b  (s_previous_held_buttons).l,d1
                eor.b   d1,d0
                and.b   ($FF573D).l,d0
                move.b  d0,(s_gamepad_input).l
                moveq   #0,d2
                move.w  (s_gamepad_input).l,d2

loc_FC716:                              ; CODE XREF: RunUpdate_BonusStage+2152↑j
                btst    #7,d2
                beq.s   loc_FC6DC
                bra.s   loc_FC758
; ---------------------------------------------------------------------------

loc_FC71E:                              ; CODE XREF: RunUpdate_BonusStage+21D4↓j
                move.w  (s_gamepad_input).l,(s_previous_gamepad_input).l
                moveq   #0,d0
                move.b  (s_joystick_port_1).l,d0
                move.w  d0,(s_gamepad_input).l
                move.b  ($FF573D).l,d0
                move.b  (s_previous_held_buttons).l,d1
                eor.b   d1,d0
                and.b   ($FF573D).l,d0
                move.b  d0,(s_gamepad_input).l
                moveq   #0,d2
                move.w  (s_gamepad_input).l,d2

loc_FC758:                              ; CODE XREF: RunUpdate_BonusStage+2194↑j
                btst    #7,d2
                bne.s   loc_FC71E
                jsr     OSD_ClearMessageQueue
                pea     (off_2C).w
                bsr.w   StartMessage
                addq.l  #8,sp
                jsr     OSD_RunAnimationUpdate
                jsr     WaitForVBlank
                jsr     GEMS_ResumeAll

loc_FC780:                              ; CODE XREF: RunUpdate_BonusStage+20EC↑j
                moveq   #$70,d0 ; 'p'
                and.l   d2,d0
                moveq   #$70,d1 ; 'p'
                cmp.l   d0,d1
                bne.s   loc_FC7E6
                tst.w   ($FF5898).l
                bne.w   loc_FC8D6
                tst.w   ($FF5742).l
                bne.s   loc_FC7AA
                move.w  #$78,($FF5742).l ; 'x'

loc_FC7A4:                              ; CODE XREF: RunUpdate_BonusStage+2232↓j
                pea     ($11).w
                bra.s   loc_FC7D4
; ---------------------------------------------------------------------------

loc_FC7AA:                              ; CODE XREF: RunUpdate_BonusStage+2212↑j
                tst.w   ($FF5740).l
                bne.s   loc_FC7BC
                move.w  #$78,($FF5740).l ; 'x'
                bra.s   loc_FC7A4
; ---------------------------------------------------------------------------

loc_FC7BC:                              ; CODE XREF: RunUpdate_BonusStage+2228↑j
                move.w  #1,(s_bonus_stage_power_off).l
                pea     ($77).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                pea     ($12).w

loc_FC7D4:                              ; CODE XREF: RunUpdate_BonusStage+2220↑j
                bsr.w   StartMessage
                addq.l  #4,sp
                move.w  #1,($FFAD22).l
                bra.w   loc_FC8D6
; ---------------------------------------------------------------------------

loc_FC7E6:                              ; CODE XREF: RunUpdate_BonusStage+2200↑j
                cmpi.w  #5,($FF5898).l
                bne.s   loc_FC7F6
                clr.w   ($FF5898).l

loc_FC7F6:                              ; CODE XREF: RunUpdate_BonusStage+2266↑j
                tst.w   (s_bonus_stage_power_off).l
                bne.s   loc_FC82E
                btst    #6,d2
                beq.s   loc_FC80C
                move.w  #1,($FF7846).l

loc_FC80C:                              ; CODE XREF: RunUpdate_BonusStage+227A↑j
                btst    #5,d2
                beq.s   loc_FC820
                moveq   #1,d0
                move.w  d0,($FFAB74).l
                move.w  d0,($FF7846).l

loc_FC820:                              ; CODE XREF: RunUpdate_BonusStage+2288↑j
                btst    #4,d2
                beq.s   loc_FC82E
                move.w  #1,($FFAB74).l

loc_FC82E:                              ; CODE XREF: RunUpdate_BonusStage+2274↑j
                                        ; RunUpdate_BonusStage+229C↑j
                tst.w   ($FF7846).l
                bne.s   loc_FC85E
                move.l  ($FF4114).l,d0
                cmpi.l  #off_C8E78,d0
                bne.s   loc_FC856
                pea     (off_D2570).l
                pea     ($FF4100).l
                bsr.w   BonusStage_BeginAnimation
                addq.l  #8,sp

loc_FC856:                              ; CODE XREF: RunUpdate_BonusStage+22BA↑j
                pea     (off_D258E).l
                bra.s   loc_FC876
; ---------------------------------------------------------------------------

loc_FC85E:                              ; CODE XREF: RunUpdate_BonusStage+22AC↑j
                pea     (off_D2566).l
                pea     ($FF4100).l
                bsr.w   BonusStage_BeginAnimation
                addq.l  #8,sp
                pea     (off_D2584).l

loc_FC876:                              ; CODE XREF: RunUpdate_BonusStage+22D4↑j
                pea     ($FF4120).l
                bsr.w   BonusStage_BeginAnimation
                addq.l  #8,sp
                tst.w   ($FFAB74).l
                bne.s   loc_FC8B2
                move.l  ($FF4194).l,d0
                cmpi.l  #off_C8E78,d0
                bne.s   loc_FC8AA
                pea     (off_D2570).l
                pea     ($FF4180).l
                bsr.w   BonusStage_BeginAnimation
                addq.l  #8,sp

loc_FC8AA:                              ; CODE XREF: RunUpdate_BonusStage+230E↑j
                pea     (off_D258E).l
                bra.s   loc_FC8CA
; ---------------------------------------------------------------------------

loc_FC8B2:                              ; CODE XREF: RunUpdate_BonusStage+2300↑j
                pea     (off_D2566).l
                pea     ($FF4180).l
                bsr.w   BonusStage_BeginAnimation
                addq.l  #8,sp
                pea     (off_D2584).l

loc_FC8CA:                              ; CODE XREF: RunUpdate_BonusStage+2328↑j
                pea     ($FF41A0).l
                bsr.w   BonusStage_BeginAnimation
                addq.l  #8,sp

loc_FC8D6:                              ; CODE XREF: RunUpdate_BonusStage+20C0↑j
                                        ; RunUpdate_BonusStage+2208↑j ...
                tst.w   ($FFAD22).l
                beq.s   loc_FC8EE
                tst.w   ($FF5898).l
                bne.s   loc_FC8EE
                move.w  #1,($FF5898).l

loc_FC8EE:                              ; CODE XREF: RunUpdate_BonusStage+2354↑j
                                        ; RunUpdate_BonusStage+235C↑j
                clr.w   ($FFAD22).l
                bsr.w   DoCreatureCollisions
                bsr.w   BonusStage_FlipperStateMachine
                bsr.w   BonusStage_UnknownStateSetter
                moveq   #0,d3
                movea.l #s_bonus_stage_things,a2
                movea.l #s_bonus_stage_robo_parts+8*$20,a4
                movea.l #s_bonus_stage_robo_parts+7*$20,a5
                bra.w   loc_FD886
; ---------------------------------------------------------------------------

loc_FC918:                              ; CODE XREF: RunUpdate_BonusStage+3304↓j
                tst.w   (a2)
                blt.w   loc_FD880
                tst.l   6(a2)
                bge.s   loc_FC954
                tst.w   (a2)
                blt.w   loc_FD880
                move.w  #$FFFF,(a2)
                subq.w  #1,($FF573E).l
                clr.w   (s_bonus_level_intro_timer).l
                pea     ($C).w
                bsr.w   StartMessage
                addq.l  #4,sp
                pea     ($11).w

loc_FC948:                              ; CODE XREF: RunUpdate_BonusStage+3000↓j
                                        ; RunUpdate_BonusStage+3178↓j
                jsr     GEMS_StartSound

loc_FC94E:                              ; CODE XREF: RunUpdate_BonusStage+2B92↓j
                addq.l  #4,sp
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FC954:                              ; CODE XREF: RunUpdate_BonusStage+239A↑j
                cmpi.w  #1,(a2)
                beq.w   loc_FC9EE
                cmpi.w  #2,(a2)
                beq.w   loc_FC9EE
                cmpi.w  #4,(a2)
                beq.w   loc_FC9EE
                move.l  #$96,d2
                moveq   #0,d4
                movea.l a2,a3
                addq.l  #6,a3

loc_FC978:                              ; CODE XREF: RunUpdate_BonusStage+2418↓j
                                        ; RunUpdate_BonusStage+241C↓j
                move.l  d2,d0
                add.l   d4,d0
                bge.s   loc_FC980
                addq.l  #1,d0

loc_FC980:                              ; CODE XREF: RunUpdate_BonusStage+23F4↑j
                asr.l   #1,d0
                move.l  d0,d5
                move.l  d4,d0
                addq.l  #1,d0
                cmp.l   d2,d0
                bge.s   loc_FC9A6
                move.w  d5,d0
                lsl.w   #2,d0
                movea.l #dword_D1E94,a0
                move.l  (a0,d0.w),d0
                cmp.l   (a3),d0
                bcs.s   loc_FC9A2
                move.l  d5,d2
                bra.s   loc_FC978
; ---------------------------------------------------------------------------

loc_FC9A2:                              ; CODE XREF: RunUpdate_BonusStage+2414↑j
                move.l  d5,d4
                bra.s   loc_FC978
; ---------------------------------------------------------------------------

loc_FC9A6:                              ; CODE XREF: RunUpdate_BonusStage+2402↑j
                move.w  #$E0,d0
                sub.w   d5,d0
                movea.l $18(a2),a0
                move.w  d0,$A(a0)
                move.w  2(a2),d2
                ext.l   d2
                subi.l  #$92,d2
                move.l  d5,d0
                lsl.l   #3,d0
                sub.l   d5,d0
                lsl.l   #5,d0
                move.l  #$10000,d4
                sub.l   d0,d4
                move.l  d4,d1
                move.l  d2,d0
                jsr     Math_Multiply_u32
                move.l  d0,d2
                moveq   #$10,d1
                asr.l   d1,d0
                move.l  d0,d2
                addi.w  #$A0,d0
                movea.l $18(a2),a0
                move.w  d0,8(a0)

loc_FC9EE:                              ; CODE XREF: RunUpdate_BonusStage+23D0↑j
                                        ; RunUpdate_BonusStage+23D8↑j ...
                move.w  (a2),d0
                ext.l   d0
                moveq   #$D,d1
                cmp.l   d1,d0
                bhi.w   loc_FD880
                add.l   d0,d0
                move.w  off_FCA04(pc,d0.l),d0
                jmp     off_FCA04(pc,d0.w)
; ---------------------------------------------------------------------------
off_FCA04:      dc.w loc_FCA20-*        ; DATA XREF: RunUpdate_BonusStage+2474↑r
                                        ; RunUpdate_BonusStage:off_FCA04↓o ...
                dc.w loc_FD880-off_FCA04
                dc.w loc_FD880-off_FCA04
                dc.w loc_FCD6A-off_FCA04
                dc.w loc_FD880-off_FCA04
                dc.w loc_FD880-off_FCA04
                dc.w loc_FCF5A-off_FCA04
                dc.w loc_FCFD6-off_FCA04
                dc.w loc_FD042-off_FCA04
                dc.w loc_FD224-off_FCA04
                dc.w loc_FD58C-off_FCA04
                dc.w loc_FD642-off_FCA04
                dc.w loc_FD752-off_FCA04
                dc.w loc_FD804-off_FCA04
; ---------------------------------------------------------------------------

loc_FCA20:                              ; DATA XREF: RunUpdate_BonusStage:off_FCA04↑o
                tst.w   $12(a2)
                beq.w   loc_FCC1E
                cmpi.w  #7,$12(a2)
                beq.w   loc_FCC1E
                movea.l $18(a2),a0
                clr.w   $A(a0)
                cmpi.w  #4,$12(a2)
                bgt.s   loc_FCA50
                move.w  $16(a2),d0
                subq.w  #1,$16(a2)
                tst.w   d0
                bne.w   loc_FD880

loc_FCA50:                              ; CODE XREF: RunUpdate_BonusStage+24B8↑j
                move.w  $12(a2),d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #6,d1
                cmp.l   d1,d0
                bhi.w   loc_FD880
                add.l   d0,d0
                move.w  off_FCA6A(pc,d0.l),d0
                jmp     off_FCA6A(pc,d0.w)
; ---------------------------------------------------------------------------
off_FCA6A:      dc.w loc_FCA78-*        ; DATA XREF: RunUpdate_BonusStage+24DA↑r
                                        ; RunUpdate_BonusStage:off_FCA6A↓o ...
                dc.w loc_FCAEE-off_FCA6A
                dc.w loc_FCB52-off_FCA6A
                dc.w loc_FCBB8-off_FCA6A
                dc.w loc_FD880-off_FCA6A
                dc.w loc_FD880-off_FCA6A
                dc.w loc_FD880-off_FCA6A
; ---------------------------------------------------------------------------

loc_FCA78:                              ; DATA XREF: RunUpdate_BonusStage:off_FCA6A↑o
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$6,a0
                move.l  (a0,d0.w),d0
                subi.l  #$200000,d0
                move.l  d0,6(a2)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$2,a0
                move.l  (a0,d0.w),d0
                addi.l  #$200000,d0
                move.l  d0,2(a2)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$A,a0
                move.l  (a0,d0.w),d0
                addi.l  #$40000,d0

loc_FCADA:                              ; CODE XREF: RunUpdate_BonusStage+25C8↓j
                                        ; RunUpdate_BonusStage+262C↓j ...
                move.l  d0,$A(a2)
                move.l  #$FFFC0000,$E(a2)

loc_FCAE6:                              ; CODE XREF: RunUpdate_BonusStage+2DCE↓j
                                        ; RunUpdate_BonusStage+2E1A↓j ...
                clr.w   $12(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCAEE:                              ; DATA XREF: RunUpdate_BonusStage+24E4↑o
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$6,a0
                move.l  (a0,d0.w),d0
                subi.l  #$200000,d0
                move.l  d0,6(a2)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$2,a0
                move.l  (a0,d0.w),d0
                addi.l  #$100000,d0
                move.l  d0,2(a2)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$A,a0
                move.l  (a0,d0.w),d0
                addi.l  #$60000,d0
                bra.s   loc_FCADA
; ---------------------------------------------------------------------------

loc_FCB52:                              ; DATA XREF: RunUpdate_BonusStage+24E6↑o
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$6,a0
                move.l  (a0,d0.w),d0
                subi.l  #$300000,d0
                move.l  d0,6(a2)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$2,a0
                move.l  (a0,d0.w),d0
                subi.l  #$100000,d0
                move.l  d0,2(a2)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$A,a0
                move.l  (a0,d0.w),d0
                subi.l  #$60000,d0
                bra.w   loc_FCADA
; ---------------------------------------------------------------------------

loc_FCBB8:                              ; DATA XREF: RunUpdate_BonusStage+24E8↑o
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$6,a0
                move.l  (a0,d0.w),d0
                subi.l  #$200000,d0
                move.l  d0,6(a2)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$2,a0
                move.l  (a0,d0.w),d0
                subi.l  #$200000,d0
                move.l  d0,2(a2)
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$A,a0
                move.l  (a0,d0.w),d0
                subi.l  #$40000,d0
                bra.w   loc_FCADA
; ---------------------------------------------------------------------------

loc_FCC1E:                              ; CODE XREF: RunUpdate_BonusStage+249C↑j
                                        ; RunUpdate_BonusStage+24A6↑j
                move.l  a2,-(sp)
                bsr.w   BonusStage_BallPhysics
                addq.l  #4,sp
                cmpi.w  #$D7,6(a2)
                bge.w   loc_FCCE8
                cmpi.w  #$71,6(a2) ; 'q'
                bge.s   loc_FCC90
                cmpi.w  #$3E,6(a2) ; '>'
                bge.s   loc_FCC68
                cmpi.w  #$25,6(a2) ; '%'
                bge.s   loc_FCC58
                movea.l $18(a2),a0
                move.l  #off_C8D7C,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCC58:                              ; CODE XREF: RunUpdate_BonusStage+26BE↑j
                movea.l $18(a2),a0
                move.l  #off_C8D6E,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCC68:                              ; CODE XREF: RunUpdate_BonusStage+26B6↑j
                cmpi.w  #$58,6(a2) ; 'X'
                bge.s   loc_FCC80
                movea.l $18(a2),a0
                move.l  #off_C8D60,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCC80:                              ; CODE XREF: RunUpdate_BonusStage+26E6↑j
                movea.l $18(a2),a0
                move.l  #off_C8D52,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCC90:                              ; CODE XREF: RunUpdate_BonusStage+26AE↑j
                cmpi.w  #$A4,6(a2)
                bge.s   loc_FCCC0
                cmpi.w  #$8B,6(a2)
                bge.s   loc_FCCB0
                movea.l $18(a2),a0
                move.l  #off_C8D44,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCCB0:                              ; CODE XREF: RunUpdate_BonusStage+2716↑j
                movea.l $18(a2),a0
                move.l  #off_C8D36,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCCC0:                              ; CODE XREF: RunUpdate_BonusStage+270E↑j
                cmpi.w  #$BE,6(a2)
                bge.s   loc_FCCD8
                movea.l $18(a2),a0
                move.l  #off_C8D28,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCCD8:                              ; CODE XREF: RunUpdate_BonusStage+273E↑j
                movea.l $18(a2),a0
                move.l  #off_C8D1A,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCCE8:                              ; CODE XREF: RunUpdate_BonusStage+26A4↑j
                cmpi.w  #$13D,6(a2)
                bge.s   loc_FCD24
                cmpi.w  #$10A,6(a2)
                bge.s   loc_FCD0E
                cmpi.w  #$F1,6(a2)
                movea.l $18(a2),a0
                move.l  #off_C8D0C,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCD0E:                              ; CODE XREF: RunUpdate_BonusStage+276E↑j
                cmpi.w  #$124,6(a2)
                movea.l $18(a2),a0
                move.l  #off_C8CFE,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCD24:                              ; CODE XREF: RunUpdate_BonusStage+2766↑j
                cmpi.w  #$170,6(a2)
                bge.s   loc_FCD54
                cmpi.w  #$156,6(a2)
                bge.s   loc_FCD44
                movea.l $18(a2),a0
                move.l  #off_C8CF0,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCD44:                              ; CODE XREF: RunUpdate_BonusStage+27AA↑j
                movea.l $18(a2),a0
                move.l  #off_C8CE2,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCD54:                              ; CODE XREF: RunUpdate_BonusStage+27A2↑j
                cmpi.w  #$189,6(a2)
                movea.l $18(a2),a0
                move.l  #off_C8CD4,$14(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCD6A:                              ; DATA XREF: RunUpdate_BonusStage+2482↑o
                tst.w   (s_bonus_stage_robotnik_hit).l
                beq.s   loc_FCD7A

loc_FCD72:                              ; CODE XREF: RunUpdate_BonusStage+2884↓j
                clr.l   $A(a2)
                bra.w   loc_FCEF0
; ---------------------------------------------------------------------------

loc_FCD7A:                              ; CODE XREF: RunUpdate_BonusStage+27E8↑j
                cmpi.w  #4,$12(a2)
                blt.s   loc_FCDC4
                cmpi.w  #7,$12(a2)
                bgt.s   loc_FCDC4
                move.w  $16(a2),d0
                andi.l  #$1F,d0
                moveq   #1,d1
                cmp.l   d0,d1
                bne.s   loc_FCDC4
                move.w  (s_bonus_stage_robo_parts+4*$20+$A).l,d0
                addi.w  #$60,d0 ; '`'
                move.l  d0,-(sp)
                move.w  (s_bonus_stage_robo_parts+4*$20+$8).l,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   sub_F6B92
                pea     ($63).w
                jsr     GEMS_StartSound
                lea     $C(sp),sp

loc_FCDC4:                              ; CODE XREF: RunUpdate_BonusStage+27F8↑j
                                        ; RunUpdate_BonusStage+2800↑j ...
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #9,d1
                cmp.l   d1,d0
                bhi.w   loc_FCEE4
                add.l   d0,d0
                move.w  off_FCDDC(pc,d0.l),d0
                jmp     off_FCDDC(pc,d0.w)
; ---------------------------------------------------------------------------
off_FCDDC:      dc.w loc_FCDF0-*        ; DATA XREF: RunUpdate_BonusStage+284C↑r
                                        ; RunUpdate_BonusStage:off_FCDDC↓o ...
                dc.w loc_FCE10-off_FCDDC
                dc.w loc_FCE30-off_FCDDC
                dc.w loc_FCE48-off_FCDDC
                dc.w loc_FCE5A-off_FCDDC
                dc.w loc_FCE86-off_FCDDC
                dc.w loc_FCEA2-off_FCDDC
                dc.w loc_FCEBA-off_FCDDC
                dc.w loc_FCECE-off_FCDDC
                dc.w loc_FCEF0-off_FCDDC
; ---------------------------------------------------------------------------

loc_FCDF0:                              ; DATA XREF: RunUpdate_BonusStage:off_FCDDC↑o
                cmpi.w  #$46,2(a2) ; 'F'
                ble.s   loc_FCE00
                subq.w  #1,2(a2)
                bra.w   loc_FCEF0
; ---------------------------------------------------------------------------

loc_FCE00:                              ; CODE XREF: RunUpdate_BonusStage+286E↑j
                move.w  #1,$12(a2)

loc_FCE06:                              ; CODE XREF: RunUpdate_BonusStage+28BE↓j
                move.w  #4,$16(a2)
                bra.w   loc_FCD72
; ---------------------------------------------------------------------------

loc_FCE10:                              ; DATA XREF: RunUpdate_BonusStage+2856↑o
                move.w  $16(a2),d0
                subq.w  #1,$16(a2)
                tst.w   d0
                bne.w   loc_FCEF0
                move.w  #2,$12(a2)
                move.l  #$10000,$A(a2)
                bra.w   loc_FCEF0
; ---------------------------------------------------------------------------

loc_FCE30:                              ; DATA XREF: RunUpdate_BonusStage+2858↑o
                cmpi.w  #$DE,2(a2)
                bge.s   loc_FCE40
                addq.w  #1,2(a2)
                bra.w   loc_FCEF0
; ---------------------------------------------------------------------------

loc_FCE40:                              ; CODE XREF: RunUpdate_BonusStage+28AE↑j
                move.w  #3,$12(a2)
                bra.s   loc_FCE06
; ---------------------------------------------------------------------------

loc_FCE48:                              ; DATA XREF: RunUpdate_BonusStage+285A↑o
                move.w  $16(a2),d0
                subq.w  #1,$16(a2)
                tst.w   d0
                bne.w   loc_FCEF0
                bra.w   loc_FCEE4
; ---------------------------------------------------------------------------

loc_FCE5A:                              ; DATA XREF: RunUpdate_BonusStage+285C↑o
                addq.w  #4,2(a2)
                subq.w  #1,$16(a2)
                cmpi.w  #1,$16(a2)
                bgt.s   loc_FCE7E

loc_FCE6A:                              ; CODE XREF: RunUpdate_BonusStage+2910↓j
                                        ; RunUpdate_BonusStage+2928↓j ...
                move.w  #8,$12(a2)
                pea     ($40).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                bra.s   loc_FCEF0
; ---------------------------------------------------------------------------

loc_FCE7E:                              ; CODE XREF: RunUpdate_BonusStage+28E0↑j
                move.w  #5,$12(a2)
                bra.s   loc_FCEF0
; ---------------------------------------------------------------------------

loc_FCE86:                              ; DATA XREF: RunUpdate_BonusStage+285E↑o
                move.w  #8,(s_bonus_stage_robotnik_hit_timer).l
                subq.w  #1,$16(a2)
                cmpi.w  #1,$16(a2)
                ble.s   loc_FCE6A
                move.w  #6,$12(a2)
                bra.s   loc_FCEF0
; ---------------------------------------------------------------------------

loc_FCEA2:                              ; DATA XREF: RunUpdate_BonusStage+2860↑o
                subq.w  #4,2(a2)
                subq.w  #1,$16(a2)
                cmpi.w  #1,$16(a2)
                ble.s   loc_FCE6A
                move.w  #7,$12(a2)
                bra.s   loc_FCEF0
; ---------------------------------------------------------------------------

loc_FCEBA:                              ; DATA XREF: RunUpdate_BonusStage+2862↑o
                subq.w  #1,$16(a2)
                cmpi.w  #1,$16(a2)
                ble.s   loc_FCE6A
                move.w  #4,$12(a2)
                bra.s   loc_FCEF0
; ---------------------------------------------------------------------------

loc_FCECE:                              ; DATA XREF: RunUpdate_BonusStage+2864↑o
                clr.l   $A(a2)
                subq.w  #1,$16(a2)
                bne.s   loc_FCEF0
                clr.w   $12(a2)
                clr.w   (s_bonus_stage_robotnik_hit).l
                bra.s   loc_FCEF0
; ---------------------------------------------------------------------------

loc_FCEE4:                              ; CODE XREF: RunUpdate_BonusStage+2846↑j
                                        ; RunUpdate_BonusStage+28CE↑j
                clr.w   $12(a2)
                move.l  #$FFFF0000,$A(a2)

loc_FCEF0:                              ; CODE XREF: RunUpdate_BonusStage+27EE↑j
                                        ; RunUpdate_BonusStage+2874↑j ...
                movea.l $18(a2),a0
                move.w  8(a0),d2
                ext.l   d2
                movea.l $18(a2),a0
                move.w  $A(a0),d4
                ext.l   d4
                move.w  d2,(s_bonus_stage_robo_parts+4*$20+$8).l
                move.w  d4,(s_bonus_stage_robo_parts+4*$20+$A).l
                move.w  d2,d0
                addi.w  #$18,d0
                move.w  d0,(s_bonus_stage_robo_parts+3*$20+$8).l
                move.w  d4,(s_bonus_stage_robo_parts+3*$20+$A).l
                move.w  d2,d0
                addi.w  #-$18,d0
                move.w  d0,(s_bonus_stage_robo_parts+2*$20+$8).l
                move.w  d4,(s_bonus_stage_robo_parts+2*$20+$A).l
                move.w  d2,d0
                addq.w  #8,d0
                move.w  d0,(s_bonus_stage_robo_parts+1*$20+$8).l
                move.w  d4,(s_bonus_stage_robo_parts+1*$20+$A).l
                move.w  d2,d0
                addi.w  #-8,d0
                move.w  d0,(s_bonus_stage_robo_parts+$8).l
                move.w  d4,(s_bonus_stage_robo_parts+$A).l
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCF5A:                              ; DATA XREF: RunUpdate_BonusStage+2488↑o
                move.w  (s_bonus_stage_robo_parts+1*$20+$8).l,(s_bonus_stage_robo_parts+$8).l
                move.w  (s_bonus_stage_robo_parts+1*$20+$A).l,(s_bonus_stage_robo_parts+$A).l
                move.w  (s_bonus_stage_robo_parts+1*$20+$8).l,(s_bonus_stage_robo_parts+2*$20+$8).l
                move.w  (s_bonus_stage_robo_parts+1*$20+$A).l,(s_bonus_stage_robo_parts+2*$20+$A).l
                move.w  (s_bonus_stage_robo_parts+1*$20+$8).l,(s_bonus_stage_robo_parts+3*$20+$8).l
                move.w  (s_bonus_stage_robo_parts+1*$20+$A).l,(s_bonus_stage_robo_parts+3*$20+$A).l
                move.w  (s_bonus_stage_robo_parts+1*$20+$8).l,(s_bonus_stage_robo_parts+4*$20+$8).l
                move.w  (s_bonus_stage_robo_parts+1*$20+$A).l,(s_bonus_stage_robo_parts+4*$20+$A).l
                move.w  (s_bonus_stage_robo_parts+1*$20+$8).l,(s_bonus_stage_robo_parts+5*$20+$8).l
                move.w  (s_bonus_stage_robo_parts+1*$20+$A).l,(s_bonus_stage_robo_parts+5*$20+$A).l
                move.w  (s_bonus_stage_robo_parts+1*$20+$8).l,(s_bonus_stage_robo_parts+14*$20+$8).l
                move.w  (s_bonus_stage_robo_parts+1*$20+$A).l,(s_bonus_stage_robo_parts+14*$20+$A).l
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FCFD6:                              ; DATA XREF: RunUpdate_BonusStage+248A↑o
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #7,d1
                cmp.l   d1,d0
                bhi.w   loc_FD880
                add.l   d0,d0
                move.w  off_FCFEE(pc,d0.l),d0
                jmp     off_FCFEE(pc,d0.w)
; ---------------------------------------------------------------------------
off_FCFEE:      dc.w loc_FCFFE-*        ; DATA XREF: RunUpdate_BonusStage+2A5E↑r
                                        ; RunUpdate_BonusStage:off_FCFEE↓o ...
                dc.w loc_FD006-off_FCFEE
                dc.w loc_FD012-off_FCFEE
                dc.w loc_FD01A-off_FCFEE
                dc.w loc_FD020-off_FCFEE
                dc.w loc_FD028-off_FCFEE
                dc.w loc_FD034-off_FCFEE
                dc.w loc_FD03C-off_FCFEE
; ---------------------------------------------------------------------------

loc_FCFFE:                              ; DATA XREF: RunUpdate_BonusStage:off_FCFEE↑o
                subq.w  #3,2(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD006:                              ; DATA XREF: RunUpdate_BonusStage+2A68↑o
                subq.w  #2,2(a2)

loc_FD00A:                              ; CODE XREF: RunUpdate_BonusStage+2A96↓j
                subq.w  #2,6(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD012:                              ; DATA XREF: RunUpdate_BonusStage+2A6A↑o
                subq.w  #3,6(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD01A:                              ; DATA XREF: RunUpdate_BonusStage+2A6C↑o
                addq.w  #2,2(a2)
                bra.s   loc_FD00A
; ---------------------------------------------------------------------------

loc_FD020:                              ; DATA XREF: RunUpdate_BonusStage+2A6E↑o
                addq.w  #3,2(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD028:                              ; DATA XREF: RunUpdate_BonusStage+2A70↑o
                addq.w  #2,2(a2)

loc_FD02C:                              ; CODE XREF: RunUpdate_BonusStage+2AB8↓j
                addq.w  #2,6(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD034:                              ; DATA XREF: RunUpdate_BonusStage+2A72↑o
                addq.w  #3,6(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD03C:                              ; DATA XREF: RunUpdate_BonusStage+2A74↑o
                subq.w  #2,2(a2)
                bra.s   loc_FD02C
; ---------------------------------------------------------------------------

loc_FD042:                              ; DATA XREF: RunUpdate_BonusStage+248C↑o
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #7,d1
                cmp.l   d1,d0
                bhi.w   loc_FD880
                add.l   d0,d0
                move.w  off_FD05A(pc,d0.l),d0
                jmp     off_FD05A(pc,d0.w)
; ---------------------------------------------------------------------------
off_FD05A:      dc.w loc_FD06A-*        ; DATA XREF: RunUpdate_BonusStage+2ACA↑r
                                        ; RunUpdate_BonusStage:off_FD05A↓o ...
                dc.w loc_FD072-off_FD05A
                dc.w loc_FD12C-off_FD05A
                dc.w loc_FD15E-off_FD05A
                dc.w loc_FD198-off_FD05A
                dc.w loc_FD1B8-off_FD05A
                dc.w loc_FD1D8-off_FD05A
                dc.w loc_FD1F6-off_FD05A
; ---------------------------------------------------------------------------

loc_FD06A:                              ; DATA XREF: RunUpdate_BonusStage:off_FD05A↑o
                clr.w   $16(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD072:                              ; DATA XREF: RunUpdate_BonusStage+2AD4↑o
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                movea.l $18(a2),a0
                move.w  d0,$E(a0)
                addq.w  #1,$16(a2)
                cmpi.w  #$14,$16(a2)
                bge.s   loc_FD0A0
                movea.l $18(a2),a0
                move.w  $16(a2),d0
                sub.w   d0,$A(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD0A0:                              ; CODE XREF: RunUpdate_BonusStage+2B06↑j
                cmpi.w  #$50,$16(a2) ; 'P'
                ble.s   loc_FD11E
                move.w  $16(a2),d0
                addi.w  #-$3C,d0
                movea.l $18(a2),a0
                sub.w   d0,$A(a0)
                cmpi.w  #$C8,$16(a2)

loc_FD0BE:                              ; CODE XREF: RunUpdate_BonusStage+2C98↓j
                ble.w   loc_FD880
                move.w  #$FFFF,(a2)
                cmpi.w  #2,(s_bonus_stage_round).l
                bne.w   loc_FD880
                subq.w  #1,(s_bonus_stage_hold_end).l
                move.w  (s_bonus_stage_chambers_destroyed).l,d0
                addq.w  #1,(s_bonus_stage_chambers_destroyed).l
                lsl.w   #2,d0
                movea.l #off_D20F0,a0
                move.l  (a0,d0.w),d0
                add.l   d0,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                move.w  (s_bonus_stage_chambers_destroyed).l,d0
                lsl.w   #2,d0
                movea.l #word_D210E,a0
                move.w  (a0,d0.w),d1
                move.l  d1,-(sp)
                bsr.w   StartMessage
                bra.w   loc_FC94E
; ---------------------------------------------------------------------------

loc_FD11E:                              ; CODE XREF: RunUpdate_BonusStage+2B1E↑j
                movea.l $18(a2),a0
                subi.w  #$14,$A(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD12C:                              ; DATA XREF: RunUpdate_BonusStage+2AD6↑o
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                movea.l $18(a2),a0
                move.w  d0,$E(a0)
                movea.l $18(a2),a0
                addq.w  #1,$16(a2)
                move.w  $16(a2),d0
                sub.w   d0,$A(a0)
                move.w  $16(a2),d0
                ext.l   d0
                bge.s   loc_FD158
                addq.l  #3,d0

loc_FD158:                              ; CODE XREF: RunUpdate_BonusStage+2BCC↑j
                asr.l   #2,d0
                bra.w   loc_FD212
; ---------------------------------------------------------------------------

loc_FD15E:                              ; DATA XREF: RunUpdate_BonusStage+2AD8↑o
                move.w  ($FF5482).l,d0
                addi.w  #$6000,d0
                movea.l $18(a2),a0
                move.w  d0,$E(a0)
                movea.l $18(a2),a0
                addq.w  #1,$16(a2)
                move.w  $16(a2),d0
                sub.w   d0,$A(a0)
                move.w  $16(a2),d0
                ext.l   d0
                bge.s   loc_FD18A
                addq.l  #3,d0

loc_FD18A:                              ; CODE XREF: RunUpdate_BonusStage+2BFE↑j
                asr.l   #2,d0

loc_FD18C:                              ; CODE XREF: RunUpdate_BonusStage+2C4E↓j
                                        ; RunUpdate_BonusStage+2C6C↓j
                movea.l $18(a2),a0
                add.w   d0,8(a0)
                bra.w   loc_FD21A
; ---------------------------------------------------------------------------

loc_FD198:                              ; DATA XREF: RunUpdate_BonusStage+2ADA↑o
                movea.l $18(a2),a0
                addq.w  #1,$16(a2)
                move.w  $16(a2),d0
                sub.w   d0,$A(a0)
                move.w  $16(a2),d0
                ext.l   d0
                moveq   #3,d1
                jsr     Math_Divide
                bra.s   loc_FD212
; ---------------------------------------------------------------------------

loc_FD1B8:                              ; DATA XREF: RunUpdate_BonusStage+2ADC↑o
                movea.l $18(a2),a0
                addq.w  #1,$16(a2)
                move.w  $16(a2),d0
                sub.w   d0,$A(a0)
                move.w  $16(a2),d0
                ext.l   d0
                moveq   #3,d1
                jsr     Math_Divide
                bra.s   loc_FD18C
; ---------------------------------------------------------------------------

loc_FD1D8:                              ; DATA XREF: RunUpdate_BonusStage+2ADE↑o
                movea.l $18(a2),a0
                addq.w  #1,$16(a2)
                move.w  $16(a2),d0
                sub.w   d0,$A(a0)
                move.w  $16(a2),d0
                ext.l   d0
                bge.s   loc_FD1F2
                addq.l  #1,d0

loc_FD1F2:                              ; CODE XREF: RunUpdate_BonusStage+2C66↑j
                asr.l   #1,d0
                bra.s   loc_FD18C
; ---------------------------------------------------------------------------

loc_FD1F6:                              ; DATA XREF: RunUpdate_BonusStage+2AE0↑o
                movea.l $18(a2),a0
                addq.w  #1,$16(a2)
                move.w  $16(a2),d0
                sub.w   d0,$A(a0)
                move.w  $16(a2),d0
                ext.l   d0
                bge.s   loc_FD210
                addq.l  #1,d0

loc_FD210:                              ; CODE XREF: RunUpdate_BonusStage+2C84↑j
                asr.l   #1,d0

loc_FD212:                              ; CODE XREF: RunUpdate_BonusStage+2BD2↑j
                                        ; RunUpdate_BonusStage+2C2E↑j
                movea.l $18(a2),a0
                sub.w   d0,8(a0)

loc_FD21A:                              ; CODE XREF: RunUpdate_BonusStage+2C0C↑j
                cmpi.w  #$64,$16(a2) ; 'd'
                bra.w   loc_FD0BE
; ---------------------------------------------------------------------------

loc_FD224:                              ; DATA XREF: RunUpdate_BonusStage+248E↑o
                move.w  (s_bonus_stage_robo_parts+8*$20+$8).l,(s_bonus_stage_robo_parts+7*$20+$8).l
                move.w  (s_bonus_stage_robo_parts+8*$20+$A).l,(s_bonus_stage_robo_parts+7*$20+$A).l
                cmpi.w  #7,(s_bonus_stage_chambers_destroyed).l
                bne.s   loc_FD294
                addq.w  #1,(s_bonus_stage_hold_end).l
                tst.w   $14(a2)
                beq.s   loc_FD298
                clr.w   $14(a2)
                move.w  #8,$12(a2)
                clr.w   $16(a2)
                pea     (off_D2C32).l
                move.l  a4,-(sp)
                bsr.w   BonusStage_BeginAnimation
                move.w  (s_bonus_stage_robo_parts+8*$20+$A).l,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                move.w  (s_bonus_stage_robo_parts+8*$20+$8).l,d0
                addi.w  #$80,d0
                move.l  d0,-(sp)
                bsr.w   StartExplosion
                pea     ($6B).w
                jsr     GEMS_StartSound
                lea     $14(sp),sp
                bra.s   loc_FD298
; ---------------------------------------------------------------------------

loc_FD294:                              ; CODE XREF: RunUpdate_BonusStage+2CB8↑j
                clr.w   $14(a2)

loc_FD298:                              ; CODE XREF: RunUpdate_BonusStage+2CC4↑j
                                        ; RunUpdate_BonusStage+2D0A↑j
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #8,d1
                cmp.l   d1,d0
                bhi.w   loc_FD880
                add.l   d0,d0
                move.w  off_FD2B0(pc,d0.l),d0
                jmp     off_FD2B0(pc,d0.w)
; ---------------------------------------------------------------------------
off_FD2B0:      dc.w loc_FD2C2-*        ; DATA XREF: RunUpdate_BonusStage+2D20↑r
                                        ; RunUpdate_BonusStage:off_FD2B0↓o ...
                dc.w loc_FD328-off_FD2B0
                dc.w loc_FD374-off_FD2B0
                dc.w loc_FD3C0-off_FD2B0
                dc.w loc_FD414-off_FD2B0
                dc.w loc_FD458-off_FD2B0
                dc.w loc_FD4C2-off_FD2B0
                dc.w loc_FD4DA-off_FD2B0
                dc.w loc_FD4F2-off_FD2B0
; ---------------------------------------------------------------------------

loc_FD2C2:                              ; DATA XREF: RunUpdate_BonusStage:off_FD2B0↑o
                clr.l   $A(a2)
                subq.w  #1,$16(a2)
                bgt.w   loc_FD880
                jsr     Util_rand
                andi.w  #$8000,d0
                beq.s   loc_FD306
                move.w  #1,$12(a2)
                move.w  #$32,$16(a2) ; '2'
                pea     (off_D2BCE).l
                move.l  a5,-(sp)
                bsr.w   BonusStage_BeginAnimation
                addq.l  #8,sp
                pea     (off_D2B4C).l

loc_FD2FA:                              ; CODE XREF: RunUpdate_BonusStage+2D9E↓j
                move.l  a4,-(sp)
                bsr.w   BonusStage_BeginAnimation
                addq.l  #8,sp
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD306:                              ; CODE XREF: RunUpdate_BonusStage+2D50↑j
                move.w  #2,$12(a2)
                move.w  #$32,$16(a2) ; '2'
                pea     (off_D2BB0).l
                move.l  a5,-(sp)
                bsr.w   BonusStage_BeginAnimation
                addq.l  #8,sp
                pea     (off_D2B2E).l
                bra.s   loc_FD2FA
; ---------------------------------------------------------------------------

loc_FD328:                              ; DATA XREF: RunUpdate_BonusStage+2D2A↑o
                subq.w  #1,$16(a2)
                bgt.s   loc_FD364
                move.w  #$F,$16(a2)
                pea     (off_D2B74).l
                move.l  a5,-(sp)
                bsr.w   BonusStage_BeginAnimation
                pea     (off_D2AF2).l
                move.l  a4,-(sp)
                bsr.w   BonusStage_BeginAnimation
                lea     $10(sp),sp

loc_FD350:                              ; CODE XREF: RunUpdate_BonusStage+3232↓j
                cmpi.w  #$64,2(a2) ; 'd'
                bge.w   loc_FCAE6
                move.w  #3,$12(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD364:                              ; CODE XREF: RunUpdate_BonusStage+2DA4↑j
                                        ; RunUpdate_BonusStage+2F40↓j ...
                subq.w  #2,2(a2)
                move.l  #$FFFE0000,$A(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD374:                              ; DATA XREF: RunUpdate_BonusStage+2D2C↑o
                subq.w  #1,$16(a2)
                bgt.s   loc_FD3B0
                move.w  #$F,$16(a2)
                pea     (off_D2B92).l
                move.l  a5,-(sp)
                bsr.w   BonusStage_BeginAnimation
                pea     (off_D2B10).l
                move.l  a4,-(sp)
                bsr.w   BonusStage_BeginAnimation
                lea     $10(sp),sp

loc_FD39C:                              ; CODE XREF: RunUpdate_BonusStage+3244↓j
                cmpi.w  #$C8,2(a2)
                ble.w   loc_FCAE6
                move.w  #4,$12(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD3B0:                              ; CODE XREF: RunUpdate_BonusStage+2DF0↑j
                                        ; RunUpdate_BonusStage+2F58↓j ...
                addq.w  #2,2(a2)
                move.l  #$20000,$A(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD3C0:                              ; DATA XREF: RunUpdate_BonusStage+2D2E↑o
                clr.l   $A(a2)
                subq.w  #1,$16(a2)
                bgt.w   loc_FD880
                pea     (off_D2BB0).l
                move.l  a5,-(sp)
                bsr.w   BonusStage_BeginAnimation
                pea     (off_D2B2E).l
                move.l  a4,-(sp)
                bsr.w   BonusStage_BeginAnimation
                lea     $10(sp),sp

loc_FD3E8:                              ; CODE XREF: RunUpdate_BonusStage+325E↓j
                jsr     Util_rand
                andi.w  #$8000,d0
                beq.s   loc_FD404
                move.w  #2,$12(a2)

loc_FD3FA:                              ; CODE XREF: RunUpdate_BonusStage+2EC6↓j
                move.w  #$32,$16(a2) ; '2'
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD404:                              ; CODE XREF: RunUpdate_BonusStage+2E6A↑j
                move.w  #2,$12(a2)

loc_FD40A:                              ; CODE XREF: RunUpdate_BonusStage+2ECE↓j
                move.w  #$64,$16(a2) ; 'd'
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD414:                              ; DATA XREF: RunUpdate_BonusStage+2D30↑o
                clr.l   $A(a2)
                subq.w  #1,$16(a2)
                bgt.w   loc_FD880
                pea     (off_D2BCE).l
                move.l  a5,-(sp)
                bsr.w   BonusStage_BeginAnimation
                pea     (off_D2B4C).l
                move.l  a4,-(sp)
                bsr.w   BonusStage_BeginAnimation
                lea     $10(sp),sp

loc_FD43C:                              ; CODE XREF: RunUpdate_BonusStage+3278↓j
                jsr     Util_rand
                andi.w  #$8000,d0
                beq.s   loc_FD450
                move.w  #1,$12(a2)
                bra.s   loc_FD3FA
; ---------------------------------------------------------------------------

loc_FD450:                              ; CODE XREF: RunUpdate_BonusStage+2EBE↑j
                move.w  #1,$12(a2)
                bra.s   loc_FD40A
; ---------------------------------------------------------------------------

loc_FD458:                              ; DATA XREF: RunUpdate_BonusStage+2D32↑o
                clr.l   $A(a2)
                subq.w  #1,$16(a2)
                bgt.w   loc_FD880
                cmpi.w  #$92,2(a2)
                ble.s   loc_FD492
                pea     (off_D2BCE).l
                move.l  a5,-(sp)
                bsr.w   BonusStage_BeginAnimation
                pea     (off_D2B4C).l
                move.l  a4,-(sp)
                bsr.w   BonusStage_BeginAnimation
                lea     $10(sp),sp
                move.w  #6,$12(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD492:                              ; CODE XREF: RunUpdate_BonusStage+2EE2↑j
                cmpi.w  #$92,2(a2)
                bge.w   loc_FCAE6
                pea     (off_D2BB0).l
                move.l  a5,-(sp)
                bsr.w   BonusStage_BeginAnimation
                pea     (off_D2B2E).l
                move.l  a4,-(sp)
                bsr.w   BonusStage_BeginAnimation
                lea     $10(sp),sp
                move.w  #7,$12(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD4C2:                              ; DATA XREF: RunUpdate_BonusStage+2D34↑o
                cmpi.w  #$92,2(a2)
                bgt.w   loc_FD364
                clr.w   $16(a2)
                move.w  #1,$12(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD4DA:                              ; DATA XREF: RunUpdate_BonusStage+2D36↑o
                cmpi.w  #$92,2(a2)
                blt.w   loc_FD3B0
                clr.w   $16(a2)
                move.w  #2,$12(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD4F2:                              ; DATA XREF: RunUpdate_BonusStage+2D38↑o
                clr.l   $A(a2)
                clr.w   (s_bonus_stage_robo_parts+7*$20+$8).l
                clr.w   (s_bonus_stage_robo_parts+7*$20+$A).l
                addq.w  #1,$16(a2)
                cmpi.w  #5,$16(a2)
                bne.s   loc_FD52C
                move.w  (s_bonus_stage_robo_parts+8*$20+$A).l,d0
                addi.w  #$78,d0 ; 'x'
                move.l  d0,-(sp)
                move.w  (s_bonus_stage_robo_parts+8*$20+$8).l,d0
                addi.w  #$78,d0 ; 'x'
                move.l  d0,-(sp)
                bsr.w   StartExplosion
                addq.l  #8,sp

loc_FD52C:                              ; CODE XREF: RunUpdate_BonusStage+2F84↑j
                cmpi.w  #$A,$16(a2)
                bne.s   loc_FD552
                move.w  (s_bonus_stage_robo_parts+8*$20+$A).l,d0
                addi.w  #$78,d0 ; 'x'
                move.l  d0,-(sp)
                move.w  (s_bonus_stage_robo_parts+8*$20+$8).l,d0
                addi.w  #$88,d0
                move.l  d0,-(sp)
                bsr.w   StartExplosion
                addq.l  #8,sp

loc_FD552:                              ; CODE XREF: RunUpdate_BonusStage+2FAA↑j
                cmpi.w  #$C,$16(a2)
                bne.s   loc_FD566
                pea     ($5F).w
                jsr     GEMS_StartSound
                addq.l  #4,sp

loc_FD566:                              ; CODE XREF: RunUpdate_BonusStage+2FD0↑j
                cmpi.w  #$17,$16(a2)
                bne.s   loc_FD57A
                pea     ($79).w
                jsr     GEMS_StartSound
                addq.l  #4,sp

loc_FD57A:                              ; CODE XREF: RunUpdate_BonusStage+2FE4↑j
                cmpi.w  #$62,$16(a2) ; 'b'
                bne.w   loc_FD880
                pea     (off_40).w
                bra.w   loc_FC948
; ---------------------------------------------------------------------------

loc_FD58C:                              ; DATA XREF: RunUpdate_BonusStage+2490↑o
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_FD880
                add.l   d0,d0
                move.w  off_FD5A4(pc,d0.l),d0
                jmp     off_FD5A4(pc,d0.w)
; ---------------------------------------------------------------------------
off_FD5A4:      dc.w loc_FD5AC-*        ; DATA XREF: RunUpdate_BonusStage+3014↑r
                                        ; RunUpdate_BonusStage:off_FD5A4↓o ...
                dc.w loc_FD5DE-off_FD5A4
                dc.w loc_FD5FE-off_FD5A4
                dc.w loc_FD624-off_FD5A4
; ---------------------------------------------------------------------------

loc_FD5AC:                              ; DATA XREF: RunUpdate_BonusStage:off_FD5A4↑o
                cmpi.w  #$2B,2(a2) ; '+'
                ble.s   loc_FD5CA
                subi.l  #$18000,2(a2)

loc_FD5BC:                              ; CODE XREF: RunUpdate_BonusStage+3210↓j
                movea.l $18(a2),a0
                andi.w  #$F7FF,$E(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD5CA:                              ; CODE XREF: RunUpdate_BonusStage+302A↑j
                                        ; RunUpdate_BonusStage+3160↓j
                move.w  #1,$12(a2)

loc_FD5D0:                              ; CODE XREF: RunUpdate_BonusStage+309A↓j
                move.w  #4,$16(a2)
                clr.l   $A(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD5DE:                              ; DATA XREF: RunUpdate_BonusStage+301E↑o
                move.w  $16(a2),d0
                subq.w  #1,$16(a2)
                tst.w   d0
                bne.w   loc_FD880
                move.w  #2,$12(a2)
                move.l  #$18000,$A(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD5FE:                              ; DATA XREF: RunUpdate_BonusStage+3020↑o
                cmpi.w  #$F9,2(a2)
                bge.s   loc_FD61C
                addi.l  #$18000,2(a2)

loc_FD60E:                              ; CODE XREF: RunUpdate_BonusStage+3220↓j
                movea.l $18(a2),a0
                ori.w   #$800,$E(a0)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD61C:                              ; CODE XREF: RunUpdate_BonusStage+307C↑j
                                        ; RunUpdate_BonusStage+31A2↓j
                move.w  #3,$12(a2)
                bra.s   loc_FD5D0
; ---------------------------------------------------------------------------

loc_FD624:                              ; DATA XREF: RunUpdate_BonusStage+3022↑o
                move.w  $16(a2),d0
                subq.w  #1,$16(a2)
                tst.w   d0
                bne.w   loc_FD880
                clr.w   $12(a2)
                move.l  #$FFFE8000,$A(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD642:                              ; DATA XREF: RunUpdate_BonusStage+2492↑o
                cmpi.w  #$A,$14(a2)
                blt.s   loc_FD682
                cmpi.w  #3,($FF573E).l
                bge.s   loc_FD682
                cmpi.w  #3,($FFF1F0).l
                bne.s   loc_FD682
                addq.w  #1,($FF036C).l
                addi.l  #$1388,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     GEMS_StartSound
                pea     ($19).w
                bsr.w   StartMessage
                addq.l  #8,sp

loc_FD682:                              ; CODE XREF: RunUpdate_BonusStage+30C0↑j
                                        ; RunUpdate_BonusStage+30CA↑j ...
                cmpi.w  #$12,$14(a2)
                blt.s   loc_FD6C2
                cmpi.w  #3,($FF573E).l
                bge.s   loc_FD6C2
                cmpi.w  #4,($FFF1F0).l
                bne.s   loc_FD6C2
                addq.w  #1,($FF036C).l
                addi.l  #$1388,(s_bonus_stage_score).l
                pea     ($2F).w
                jsr     GEMS_StartSound
                pea     ($19).w
                bsr.w   StartMessage
                addq.l  #8,sp

loc_FD6C2:                              ; CODE XREF: RunUpdate_BonusStage+3100↑j
                                        ; RunUpdate_BonusStage+310A↑j ...
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_FD880
                add.l   d0,d0
                move.w  off_FD6DA(pc,d0.l),d0
                jmp     off_FD6DA(pc,d0.w)
; ---------------------------------------------------------------------------
off_FD6DA:      dc.w loc_FD6E2-*        ; DATA XREF: RunUpdate_BonusStage+314A↑r
                                        ; RunUpdate_BonusStage:off_FD6DA↓o ...
                dc.w loc_FD704-off_FD6DA
                dc.w loc_FD724-off_FD6DA
                dc.w loc_FD734-off_FD6DA
; ---------------------------------------------------------------------------

loc_FD6E2:                              ; DATA XREF: RunUpdate_BonusStage:off_FD6DA↑o
                cmpi.w  #$2B,2(a2) ; '+'
                ble.w   loc_FD5CA
                subq.w  #1,2(a2)

loc_FD6F0:                              ; CODE XREF: RunUpdate_BonusStage+31AA↓j
                move.w  2(a2),d0
                andi.w  #$1F,d0
                bne.w   loc_FD880
                pea     ($31).w
                bra.w   loc_FC948
; ---------------------------------------------------------------------------

loc_FD704:                              ; DATA XREF: RunUpdate_BonusStage+3154↑o
                move.w  $16(a2),d0
                subq.w  #1,$16(a2)
                tst.w   d0
                bne.w   loc_FD880
                move.w  #2,$12(a2)
                move.l  #$10000,$A(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD724:                              ; DATA XREF: RunUpdate_BonusStage+3156↑o
                cmpi.w  #$F9,2(a2)
                bge.w   loc_FD61C
                addq.w  #1,2(a2)
                bra.s   loc_FD6F0
; ---------------------------------------------------------------------------

loc_FD734:                              ; DATA XREF: RunUpdate_BonusStage+3158↑o
                move.w  $16(a2),d0
                subq.w  #1,$16(a2)
                tst.w   d0
                bne.w   loc_FD880
                clr.w   $12(a2)
                move.l  #$FFFF0000,$A(a2)
                bra.w   loc_FD880
; ---------------------------------------------------------------------------

loc_FD752:                              ; DATA XREF: RunUpdate_BonusStage+2494↑o
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #4,d1
                cmp.l   d1,d0
                bhi.w   loc_FD880
                add.l   d0,d0
                move.w  off_FD76A(pc,d0.l),d0
                jmp     off_FD76A(pc,d0.w)
; ---------------------------------------------------------------------------
off_FD76A:      dc.w loc_FD774-*        ; DATA XREF: RunUpdate_BonusStage+31DA↑r
                                        ; RunUpdate_BonusStage:off_FD76A↓o ...
                dc.w loc_FD7AC-off_FD76A
                dc.w loc_FD7BE-off_FD76A
                dc.w loc_FD7D0-off_FD76A
                dc.w loc_FD7EA-off_FD76A
; ---------------------------------------------------------------------------

loc_FD774:                              ; DATA XREF: RunUpdate_BonusStage:off_FD76A↑o
                clr.l   $A(a2)
                subq.w  #1,$16(a2)
                bgt.w   loc_FD880
                jsr     Util_rand
                andi.w  #$8000,d0
                beq.s   loc_FD79C
                move.w  #1,$12(a2)
                move.w  #$32,$16(a2) ; '2'
                bra.w   loc_FD5BC
; ---------------------------------------------------------------------------

loc_FD79C:                              ; CODE XREF: RunUpdate_BonusStage+3202↑j
                move.w  #2,$12(a2)
                move.w  #$32,$16(a2) ; '2'
                bra.w   loc_FD60E
; ---------------------------------------------------------------------------

loc_FD7AC:                              ; DATA XREF: RunUpdate_BonusStage+31E4↑o
                subq.w  #1,$16(a2)
                bgt.w   loc_FD364
                move.w  #$F,$16(a2)
                bra.w   loc_FD350
; ---------------------------------------------------------------------------

loc_FD7BE:                              ; DATA XREF: RunUpdate_BonusStage+31E6↑o
                subq.w  #1,$16(a2)
                bgt.w   loc_FD3B0
                move.w  #$F,$16(a2)
                bra.w   loc_FD39C
; ---------------------------------------------------------------------------

loc_FD7D0:                              ; DATA XREF: RunUpdate_BonusStage+31E8↑o
                clr.l   $A(a2)
                subq.w  #1,$16(a2)
                bgt.w   loc_FD880
                movea.l $18(a2),a0
                ori.w   #$800,$E(a0)
                bra.w   loc_FD3E8
; ---------------------------------------------------------------------------

loc_FD7EA:                              ; DATA XREF: RunUpdate_BonusStage+31EA↑o
                clr.l   $A(a2)
                subq.w  #1,$16(a2)
                bgt.w   loc_FD880
                movea.l $18(a2),a0
                andi.w  #$F7FF,$E(a0)
                bra.w   loc_FD43C
; ---------------------------------------------------------------------------

loc_FD804:                              ; DATA XREF: RunUpdate_BonusStage+2496↑o
                move.w  (s_bonus_stage_robo_parts+5*$20+$8).l,(s_bonus_stage_robo_parts+6*$20+$8).l
                move.w  (s_bonus_stage_robo_parts+5*$20+$A).l,(s_bonus_stage_robo_parts+6*$20+$A).l
                move.w  (s_bonus_stage_robo_parts+5*$20+$8).l,d0
                addi.w  #-$32,d0
                move.w  d0,(s_bonus_stage_robo_parts+7*$20+$8).l
                move.w  (s_bonus_stage_robo_parts+5*$20+$A).l,(s_bonus_stage_robo_parts+7*$20+$A).l
                move.w  (s_bonus_stage_robo_parts+5*$20+$8).l,d0
                addi.w  #-$32,d0
                move.w  d0,(s_bonus_stage_robo_parts+8*$20+$8).l
                move.w  (s_bonus_stage_robo_parts+5*$20+$A).l,(s_bonus_stage_robo_parts+8*$20+$A).l
                move.w  (s_bonus_stage_robo_parts+5*$20+$8).l,d0
                addi.w  #$32,d0 ; '2'
                move.w  d0,(s_bonus_stage_robo_parts+9*$20+$8).l
                move.w  (s_bonus_stage_robo_parts+5*$20+$A).l,(s_bonus_stage_robo_parts+9*$20+$A).l
                move.w  (s_bonus_stage_robo_parts+5*$20+$8).l,d0
                addi.w  #$32,d0 ; '2'
                move.w  d0,(s_bonus_stage_robo_parts+10*$20+$8).l
                move.w  (s_bonus_stage_robo_parts+5*$20+$A).l,(s_bonus_stage_robo_parts+10*$20+$A).l

loc_FD880:                              ; CODE XREF: RunUpdate_BonusStage+2392↑j
                                        ; RunUpdate_BonusStage+239E↑j ...
                moveq   #$1C,d0
                adda.l  d0,a2
                addq.l  #1,d3

loc_FD886:                              ; CODE XREF: RunUpdate_BonusStage+238C↑j
                cmp.l   ($FF5894).l,d3
                blt.w   loc_FC918
                bsr.w   sub_F6382
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                pea     (a0,d0.w)
                bsr.w   BonusStage_AnimateCreatureParts
                addq.l  #4,sp
                move.w  (s_bonus_stage_round).l,d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_FD9CE
                add.l   d0,d0
                move.w  off_FD8CC(pc,d0.l),d0
                jmp     off_FD8CC(pc,d0.w)
; ---------------------------------------------------------------------------
off_FD8CC:      dc.w loc_FD8D4-*        ; DATA XREF: RunUpdate_BonusStage+333C↑r
                                        ; RunUpdate_BonusStage:off_FD8CC↓o ...
                dc.w loc_FD8F6-off_FD8CC
                dc.w loc_FD940-off_FD8CC
                dc.w loc_FD988-off_FD8CC
; ---------------------------------------------------------------------------

loc_FD8D4:                              ; DATA XREF: RunUpdate_BonusStage:off_FD8CC↑o
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                pea     (a0,d0.w)
                bsr.w   BonusStage_AnimateCreatureParts
                addq.l  #4,sp
                bra.w   loc_FD9CE
; ---------------------------------------------------------------------------

loc_FD8F6:                              ; DATA XREF: RunUpdate_BonusStage+3346↑o
                moveq   #0,d3

loc_FD8F8:                              ; CODE XREF: RunUpdate_BonusStage+33B2↓j
                move.w  (s_bonus_stage_ball_count+2).l,d0
                add.w   d3,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                tst.w   (a0,d0.w)
                blt.s   loc_FD934
                move.w  (s_bonus_stage_ball_count+2).l,d0
                add.w   d3,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                pea     (a0,d0.w)
                bsr.w   BonusStage_AnimateCreatureParts
                addq.l  #4,sp

loc_FD934:                              ; CODE XREF: RunUpdate_BonusStage+338A↑j
                addq.l  #1,d3
                moveq   #2,d0
                cmp.l   d3,d0
                bgt.s   loc_FD8F8
                bra.w   loc_FD9CE
; ---------------------------------------------------------------------------

loc_FD940:                              ; DATA XREF: RunUpdate_BonusStage+3348↑o
                moveq   #0,d3

loc_FD942:                              ; CODE XREF: RunUpdate_BonusStage+33FC↓j
                move.w  (s_bonus_stage_ball_count+2).l,d0
                add.w   d3,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                tst.w   (a0,d0.w)
                blt.s   loc_FD97E
                move.w  (s_bonus_stage_ball_count+2).l,d0
                add.w   d3,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                pea     (a0,d0.w)
                bsr.w   BonusStage_AnimateCreatureParts
                addq.l  #4,sp

loc_FD97E:                              ; CODE XREF: RunUpdate_BonusStage+33D4↑j
                addq.l  #1,d3
                moveq   #7,d0
                cmp.l   d3,d0
                bgt.s   loc_FD942
                bra.s   loc_FD9CE
; ---------------------------------------------------------------------------

loc_FD988:                              ; DATA XREF: RunUpdate_BonusStage+334A↑o
                moveq   #0,d3

loc_FD98A:                              ; CODE XREF: RunUpdate_BonusStage+3444↓j
                move.w  (s_bonus_stage_ball_count+2).l,d0
                add.w   d3,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                tst.w   (a0,d0.w)
                blt.s   loc_FD9C6
                move.w  (s_bonus_stage_ball_count+2).l,d0
                add.w   d3,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C,a0
                pea     (a0,d0.w)
                bsr.w   BonusStage_AnimateCreatureParts
                addq.l  #4,sp

loc_FD9C6:                              ; CODE XREF: RunUpdate_BonusStage+341C↑j
                addq.l  #1,d3
                moveq   #8,d0
                cmp.l   d3,d0
                bgt.s   loc_FD98A

loc_FD9CE:                              ; CODE XREF: RunUpdate_BonusStage+3336↑j
                                        ; RunUpdate_BonusStage+336A↑j ...
                bsr.w   BonusStage_DrawParts
                bsr.w   BonusStage_DrawCreatures
                jsr     WaitForVBlank
                movea.l #$C00004,a0
                move.l  a0,var_48(a6)
                move.l  #$7C000003,(a0)
                movea.l #$C00000,a0
                move.l  a0,var_48(a6)
                move.w  ($FF3CB2).l,(a0)
                movea.l #$C00000,a0
                move.l  a0,var_48(a6)
                move.w  ($FF3CB2).l,(a0)
                movea.l #$C00004,a0
                move.l  a0,var_48(a6)
                move.l  #$78000003,(a0)
                moveq   #0,d3
                movea.l #$FFA674,a2

loc_FDA24:                              ; CODE XREF: RunUpdate_BonusStage+34E8↓j
                movea.l #$C00000,a0
                move.l  a0,var_4C(a6)
                move.w  (a2),(a0)
                moveq   #0,d0
                move.b  2(a2),d0
                lsl.w   #8,d0
                moveq   #0,d1
                move.b  3(a2),d1
                add.w   d1,d0
                movea.l #$C00000,a0
                move.l  a0,var_4C(a6)
                move.w  d0,(a0)
                movea.l #$C00000,a0
                move.l  a0,var_4C(a6)
                move.w  4(a2),(a0)
                movea.l #$C00000,a0
                move.l  a0,var_4C(a6)
                move.w  6(a2),(a0)
                addq.l  #8,a2
                addq.l  #1,d3
                moveq   #$50,d0 ; 'P'
                cmp.l   d3,d0
                bgt.s   loc_FDA24
                clr.l   (s_bonus_stage_sprite_count).l
                move.w  #9,(s_level_data_load_status_flags).l
                jsr     OSD_RunAnimationUpdate
                tst.w   ($FF41C0).l
                beq.s   loc_FDAF2
                jsr     ScreenTransition_FromBlack
                clr.w   ($FF41C0).l
                clr.w   d4
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                lsl.l   #5,d0
                movea.l #s_palette_colour_data_array,a0
                adda.l  d0,a0
                movea.l a0,a4

loc_FDAAE:                              ; CODE XREF: RunUpdate_BonusStage+3568↓j
                clr.w   d3
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a3
                movea.l ($FF0364).l,a2

loc_FDAC2:                              ; CODE XREF: RunUpdate_BonusStage+354E↓j
                move.l  d4,d0
                addq.w  #1,d4
                ext.l   d0
                add.l   d0,d0
                movea.l d0,a0
                move.w  (a2,a0.l),(a3)+
                addq.w  #1,d3
                cmpi.w  #$10,d3
                blt.s   loc_FDAC2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     VDP_SetPaletteUploadRequestFlag
                addq.l  #4,sp
                moveq   #$20,d0 ; ' '
                adda.l  d0,a4
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_FDAAE

loc_FDAF2:                              ; CODE XREF: RunUpdate_BonusStage+3504↑j
                subq.w  #1,($FF588E).l
                bgt.s   loc_FDB2E
                move.w  #6,($FF588E).l
                moveq   #0,d4
                move.w  ($FF41DE).l,d4
                move.w  ($FF41E0).l,($FF41DE).l
                move.w  ($FF41E2).l,($FF41E0).l
                move.w  d4,($FF41E2).l
                clr.l   -(sp)
                jsr     VDP_SetPaletteUploadRequestFlag
                addq.l  #4,sp

loc_FDB2E:                              ; CODE XREF: RunUpdate_BonusStage+3570↑j
                tst.w   (s_bonus_stage_robotnik_hit_timer).l
                beq.w   loc_FDC26
                subq.w  #1,(s_bonus_stage_robotnik_hit_timer).l
                tst.w   (s_bonus_stage_robotnik_hit_timer).l
                bne.s   loc_FDB4C
                clr.w   (s_bonus_stage_robotnik_hit).l

loc_FDB4C:                              ; CODE XREF: RunUpdate_BonusStage+35BC↑j
                cmpi.w  #$A,(s_bonus_stage_robotnik_hit_timer).l
                bge.s   loc_FDB68
                cmpi.w  #5,(s_bonus_stage_robotnik_hit_timer).l
                bgt.s   loc_FDBAA
                tst.w   (s_bonus_stage_robotnik_hit_timer).l
                ble.s   loc_FDBAA

loc_FDB68:                              ; CODE XREF: RunUpdate_BonusStage+35CC↑j
                move.w  #$EEE,($FF4226).l
                move.w  #$EEE,($FF4228).l
                move.w  #$EEE,($FF422A).l
                move.w  #$EEE,($FF422C).l
                move.w  #$EEE,($FF422E).l
                move.w  #$EEE,($FF4230).l
                move.w  #$EEE,($FF4232).l
                move.w  #$EEE,($FF4234).l
                bra.s   loc_FDC1A
; ---------------------------------------------------------------------------

loc_FDBAA:                              ; CODE XREF: RunUpdate_BonusStage+35D6↑j
                                        ; RunUpdate_BonusStage+35DE↑j
                movea.l ($FF0364).l,a0
                move.w  $62(a0),($FF4226).l
                movea.l ($FF0364).l,a0
                move.w  $64(a0),($FF4228).l
                movea.l ($FF0364).l,a0
                move.w  $66(a0),($FF422A).l
                movea.l ($FF0364).l,a0
                move.w  $68(a0),($FF422C).l
                movea.l ($FF0364).l,a0
                move.w  $6A(a0),($FF422E).l
                movea.l ($FF0364).l,a0
                move.w  $6C(a0),($FF4230).l
                movea.l ($FF0364).l,a0
                move.w  $6E(a0),($FF4232).l
                movea.l ($FF0364).l,a0
                move.w  $70(a0),($FF4234).l

loc_FDC1A:                              ; CODE XREF: RunUpdate_BonusStage+3620↑j
                pea     (3).w
                jsr     VDP_SetPaletteUploadRequestFlag
                addq.l  #4,sp

loc_FDC26:                              ; CODE XREF: RunUpdate_BonusStage+35AC↑j
                tst.w   ($FF573E).l
                bne.s   loc_FDC3E
                cmpi.w  #7,(s_bonus_stage_chambers_destroyed).l
                bne.s   loc_FDC3E
                clr.w   (s_bonus_stage_hold_end).l

loc_FDC3E:                              ; CODE XREF: RunUpdate_BonusStage+36A4↑j
                                        ; RunUpdate_BonusStage+36AE↑j
                tst.w   (s_bonus_stage_hold_end).l
                bne.s   loc_FDC70
                move.w  ($FF573E).l,d0
                ext.l   d0
                move.w  ($FFF20C).l,d1
                ext.l   d1
                add.l   d1,d0
                move.w  ($FF036C).l,d1
                ext.l   d1
                add.l   d1,d0
                ble.w   loc_FDFDC
                tst.w   ($FF547C).l
                bne.w   loc_FDFDC

loc_FDC70:                              ; CODE XREF: RunUpdate_BonusStage+36BC↑j
                tst.w   ($FF036C).l
                beq.w   loc_FDEF2
                cmpi.w  #$154,(s_bonus_level_intro_timer).l
                bne.s   loc_FDCBA
                move.w  (s_bonus_stage_round).l,d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.s   loc_FDCBA
                add.l   d0,d0
                move.w  off_FDC9C(pc,d0.l),d0
                jmp     off_FDC9C(pc,d0.w)
; ---------------------------------------------------------------------------
off_FDC9C:      dc.w loc_FDCA4-*        ; DATA XREF: RunUpdate_BonusStage+370C↑r
                                        ; RunUpdate_BonusStage:off_FDC9C↓o ...
                dc.w loc_FDCAA-off_FDC9C
                dc.w loc_FDCA4-off_FDC9C
                dc.w loc_FDCB0-off_FDC9C
; ---------------------------------------------------------------------------

loc_FDCA4:                              ; DATA XREF: RunUpdate_BonusStage:off_FDC9C↑o
                                        ; RunUpdate_BonusStage+3718↑o
                pea     ($2D).w
                bra.s   loc_FDCB4
; ---------------------------------------------------------------------------

loc_FDCAA:                              ; DATA XREF: RunUpdate_BonusStage+3716↑o
                pea     ($2F).w
                bra.s   loc_FDCB4
; ---------------------------------------------------------------------------

loc_FDCB0:                              ; DATA XREF: RunUpdate_BonusStage+371A↑o
                pea     ($2E).w

loc_FDCB4:                              ; CODE XREF: RunUpdate_BonusStage+3720↑j
                                        ; RunUpdate_BonusStage+3726↑j
                bsr.w   StartMessage
                addq.l  #4,sp

loc_FDCBA:                              ; CODE XREF: RunUpdate_BonusStage+36FA↑j
                                        ; RunUpdate_BonusStage+3708↑j
                cmpi.w  #$118,(s_bonus_level_intro_timer).l
                bne.s   loc_FDD00
                move.w  (s_bonus_stage_round).l,d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.s   loc_FDD00
                add.l   d0,d0
                move.w  off_FDCDC(pc,d0.l),d0
                jmp     off_FDCDC(pc,d0.w)
; ---------------------------------------------------------------------------
off_FDCDC:      dc.w loc_FDCE4-*        ; DATA XREF: RunUpdate_BonusStage+374C↑r
                                        ; RunUpdate_BonusStage:off_FDCDC↓o ...
                dc.w loc_FDCEA-off_FDCDC
                dc.w loc_FDCF0-off_FDCDC
                dc.w loc_FDCF6-off_FDCDC
; ---------------------------------------------------------------------------

loc_FDCE4:                              ; DATA XREF: RunUpdate_BonusStage:off_FDCDC↑o
                pea     ($1A).w
                bra.s   loc_FDCFA
; ---------------------------------------------------------------------------

loc_FDCEA:                              ; DATA XREF: RunUpdate_BonusStage+3756↑o
                pea     (off_20).w
                bra.s   loc_FDCFA
; ---------------------------------------------------------------------------

loc_FDCF0:                              ; DATA XREF: RunUpdate_BonusStage+3758↑o
                pea     ($1E).w
                bra.s   loc_FDCFA
; ---------------------------------------------------------------------------

loc_FDCF6:                              ; DATA XREF: RunUpdate_BonusStage+375A↑o
                pea     (off_1C).w

loc_FDCFA:                              ; CODE XREF: RunUpdate_BonusStage+3760↑j
                                        ; RunUpdate_BonusStage+3766↑j ...
                bsr.w   StartMessage
                addq.l  #4,sp

loc_FDD00:                              ; CODE XREF: RunUpdate_BonusStage+373A↑j
                                        ; RunUpdate_BonusStage+3748↑j
                cmpi.w  #$C8,(s_bonus_level_intro_timer).l
                bne.s   loc_FDD46
                move.w  (s_bonus_stage_round).l,d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.s   loc_FDD46
                add.l   d0,d0
                move.w  off_FDD22(pc,d0.l),d0
                jmp     off_FDD22(pc,d0.w)
; ---------------------------------------------------------------------------
off_FDD22:      dc.w loc_FDD2A-*        ; DATA XREF: RunUpdate_BonusStage+3792↑r
                                        ; RunUpdate_BonusStage:off_FDD22↓o ...
                dc.w loc_FDD30-off_FDD22
                dc.w loc_FDD36-off_FDD22
                dc.w loc_FDD3C-off_FDD22
; ---------------------------------------------------------------------------

loc_FDD2A:                              ; DATA XREF: RunUpdate_BonusStage:off_FDD22↑o
                pea     ($1B).w
                bra.s   loc_FDD40
; ---------------------------------------------------------------------------

loc_FDD30:                              ; DATA XREF: RunUpdate_BonusStage+379C↑o
                pea     ($21).w
                bra.s   loc_FDD40
; ---------------------------------------------------------------------------

loc_FDD36:                              ; DATA XREF: RunUpdate_BonusStage+379E↑o
                pea     ($1F).w
                bra.s   loc_FDD40
; ---------------------------------------------------------------------------

loc_FDD3C:                              ; DATA XREF: RunUpdate_BonusStage+37A0↑o
                pea     ($1D).w

loc_FDD40:                              ; CODE XREF: RunUpdate_BonusStage+37A6↑j
                                        ; RunUpdate_BonusStage+37AC↑j ...
                bsr.w   StartMessage
                addq.l  #4,sp

loc_FDD46:                              ; CODE XREF: RunUpdate_BonusStage+3780↑j
                                        ; RunUpdate_BonusStage+378E↑j
                cmpi.w  #$78,(s_bonus_level_intro_timer).l ; 'x'
                bne.s   loc_FDD74
                cmpi.w  #1,(s_bonus_stage_round).l
                bne.s   loc_FDD64
                move.w  #$3C,(s_bonus_level_intro_timer).l ; '<'
                bra.s   loc_FDD74
; ---------------------------------------------------------------------------

loc_FDD64:                              ; CODE XREF: RunUpdate_BonusStage+37D0↑j
                moveq   #$32,d0 ; '2'
                sub.w   ($FFF20C).l,d0
                move.l  d0,-(sp)
                bsr.w   StartMessage
                addq.l  #4,sp

loc_FDD74:                              ; CODE XREF: RunUpdate_BonusStage+37C6↑j
                                        ; RunUpdate_BonusStage+37DA↑j
                cmpi.w  #$3C,(s_bonus_level_intro_timer).l ; '<'
                bne.s   loc_FDD88
                pea     ($13).w
                bsr.w   StartMessage
                addq.l  #4,sp

loc_FDD88:                              ; CODE XREF: RunUpdate_BonusStage+37F4↑j
                tst.w   (s_bonus_level_intro_timer).l
                bne.w   loc_FDEEC
                tst.w   ($FFF1F0).l
                bne.s   loc_FDDA4
                pea     (off_14).w
                bsr.w   StartMessage
                addq.l  #4,sp

loc_FDDA4:                              ; CODE XREF: RunUpdate_BonusStage+3810↑j
                move.w  ($FFF1F0).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things,a0
                clr.w   (a0,d0.w)
                move.w  ($FFF1F0).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+$6,a0
                move.l  #$300000,(a0,d0.w)
                move.w  ($FFF1F0).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.w  ($FFF1F0).l,d1
                andi.w  #1,d1
                beq.s   loc_FDDFA
                move.l  #$110000,d1
                bra.s   loc_FDE00
; ---------------------------------------------------------------------------

loc_FDDFA:                              ; CODE XREF: RunUpdate_BonusStage+3868↑j
                move.l  #$1130000,d1

loc_FDE00:                              ; CODE XREF: RunUpdate_BonusStage+3870↑j
                movea.l #s_bonus_stage_things+$2,a0
                move.l  d1,(a0,d0.w)
                move.w  ($FFF1F0).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+$A,a0
                clr.l   (a0,d0.w)
                jsr     Util_rand
                ext.l   d0
                addi.l  #$70000,d0
                move.l  d0,-(sp)
                move.w  ($FFF1F0).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.l  (sp)+,d1
                movea.l #s_bonus_stage_things+$E,a0
                move.l  d1,(a0,d0.w)
                move.w  ($FFF1F0).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                move.w  ($FFF1F0).l,d1
                lsl.w   #5,d1
                movea.l #$FF7798,a0
                lea     (a0,d1.w),a0
                movea.l #s_bonus_stage_things+$18,a1
                move.l  a0,(a1,d0.w)
                move.w  ($FFF1F0).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+$12,a0
                clr.w   (a0,d0.w)
                move.w  ($FF5486).l,d0
                addi.w  #$4000,d0
                move.w  ($FFF1F0).l,d1
                lsl.w   #5,d1
                movea.l #$FF77A6,a0
                move.w  d0,(a0,d1.w)
                move.w  ($FFF1F0).l,d0
                lsl.w   #5,d0
                movea.l #$FF7798,a0
                clr.l   (a0,d0.w)
                addq.w  #1,($FF573E).l
                addq.w  #1,($FFF1F0).l
                subq.w  #1,($FF036C).l
                pea     ($2E).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                tst.w   ($FF036C).l
                beq.s   loc_FDEF2
                move.w  #$2D,(s_bonus_level_intro_timer).l ; '-'
                bra.s   loc_FDEF2
; ---------------------------------------------------------------------------

loc_FDEEC:                              ; CODE XREF: RunUpdate_BonusStage+3806↑j
                subq.w  #1,(s_bonus_level_intro_timer).l

loc_FDEF2:                              ; CODE XREF: RunUpdate_BonusStage+36EE↑j
                                        ; RunUpdate_BonusStage+3958↑j ...
                move.w  ($FF573E).l,d0
                or.w    ($FF036C).l,d0
                bne.w   loc_FC5E0
                tst.w   (s_bonus_stage_hold_end).l
                bne.w   loc_FC5E0
                tst.w   (s_bonus_level_intro_timer).l
                bne.s   loc_FDF2C
                move.w  #$78,(s_bonus_level_intro_timer).l ; 'x'
                clr.w   ($FFEE7A).l
                jsr     OSD_ClearMessageQueue
                bra.w   loc_FC5E0
; ---------------------------------------------------------------------------

loc_FDF2C:                              ; CODE XREF: RunUpdate_BonusStage+398A↑j
                cmpi.w  #$3C,(s_bonus_level_intro_timer).l ; '<'
                bne.s   loc_FDF46
                moveq   #$33,d0 ; '3'
                sub.w   ($FFF20C).l,d0
                move.l  d0,-(sp)
                bsr.w   StartMessage
                addq.l  #4,sp

loc_FDF46:                              ; CODE XREF: RunUpdate_BonusStage+39AC↑j
                subq.w  #1,(s_bonus_level_intro_timer).l
                bne.w   loc_FC5E0
                pea     ($14).w
                bsr.w   StartMessage
                pea     ($2E).w
                jsr     GEMS_StartSound
                addq.l  #8,sp
                addq.w  #1,($FF573E).l
                subq.w  #1,($FFF20C).l
                clr.w   (s_bonus_stage_things).l
                move.l  #$300000,(s_bonus_stage_things+$6).l
                move.l  #$1130000,(s_bonus_stage_things+$2).l
                clr.l   (s_bonus_stage_things+$A).l
                jsr     Util_rand
                ext.l   d0
                addi.l  #$80000,d0
                move.l  d0,(s_bonus_stage_things+$E).l
                move.l  #$FF7798,(s_bonus_stage_things+$18).l
                clr.w   (s_bonus_stage_things+$12).l
                clr.w   (s_bonus_stage_power_off).l
                clr.w   ($FF5742).l
                clr.w   ($FF5740).l
                clr.w   ($FF3CB2).l
                clr.w   ($FF5898).l
                clr.w   ($FFAD22).l
                bra.w   loc_FC5E0
; ---------------------------------------------------------------------------

loc_FDFDC:                              ; CODE XREF: RunUpdate_BonusStage+36DA↑j
                                        ; RunUpdate_BonusStage+36E4↑j
                move.w  #2,(s_OSD_first_line_mode).l
                bsr.w   BonusStage_DrawCreatures
                clr.w   ($FFEE7A).l
                jsr     OSD_ClearMessageQueue
                pea     (off_2C).w
                bsr.w   StartMessage
                addq.l  #4,sp
                jsr     OSD_RunAnimationUpdate
                jsr     WaitForVBlank
                movea.l #$C00004,a0
                move.l  a0,var_50(a6)
                move.l  #$78000003,(a0)
                moveq   #0,d3
                movea.l #$FFA674,a2

loc_FE022:                              ; CODE XREF: RunUpdate_BonusStage+3AE6↓j
                movea.l #$C00000,a0
                move.l  a0,var_54(a6)
                move.w  (a2),(a0)
                moveq   #0,d0
                move.b  2(a2),d0
                lsl.w   #8,d0
                moveq   #0,d1
                move.b  3(a2),d1
                add.w   d1,d0
                movea.l #$C00000,a0
                move.l  a0,var_54(a6)
                move.w  d0,(a0)
                movea.l #$C00000,a0
                move.l  a0,var_54(a6)
                move.w  4(a2),(a0)
                movea.l #$C00000,a0
                move.l  a0,var_54(a6)
                move.w  6(a2),(a0)
                addq.l  #8,a2
                addq.l  #1,d3
                moveq   #$50,d0 ; 'P'
                cmp.l   d3,d0
                bgt.s   loc_FE022
                clr.l   (s_bonus_stage_sprite_count).l
                move.w  (s_bonus_stage_round).l,d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_FE274
                add.l   d0,d0
                move.w  off_FE090(pc,d0.l),d0
                jmp     off_FE090(pc,d0.w)
; ---------------------------------------------------------------------------
off_FE090:      dc.w loc_FE098-*        ; DATA XREF: RunUpdate_BonusStage+3B00↑r
                                        ; RunUpdate_BonusStage:off_FE090↓o ...
                dc.w loc_FE0F0-off_FE090
                dc.w loc_FE19A-off_FE090
                dc.w loc_FE206-off_FE090
; ---------------------------------------------------------------------------

loc_FE098:                              ; DATA XREF: RunUpdate_BonusStage:off_FE090↑o
                move.w  (s_bonus_stage_teeth_destroyed).l,d0
                ext.l   d0
                moveq   #4,d1
                cmp.l   d1,d0
                bhi.s   loc_FE0D8
                add.l   d0,d0
                move.w  off_FE0B0(pc,d0.l),d0
                jmp     off_FE0B0(pc,d0.w)
; ---------------------------------------------------------------------------
off_FE0B0:      dc.w loc_FE0D8-*        ; DATA XREF: RunUpdate_BonusStage+3B20↑r
                                        ; RunUpdate_BonusStage:off_FE0B0↓o ...
                dc.w loc_FE0BA-off_FE0B0
                dc.w loc_FE0C0-off_FE0B0
                dc.w loc_FE0C6-off_FE0B0
                dc.w loc_FE0CC-off_FE0B0
; ---------------------------------------------------------------------------

loc_FE0BA:                              ; DATA XREF: RunUpdate_BonusStage+3B2A↑o
                pea     (byte_BB8).w
                bra.s   loc_FE0D2
; ---------------------------------------------------------------------------

loc_FE0C0:                              ; DATA XREF: RunUpdate_BonusStage+3B2C↑o
                pea     (unk_1F40).w
                bra.s   loc_FE0D2
; ---------------------------------------------------------------------------

loc_FE0C6:                              ; DATA XREF: RunUpdate_BonusStage+3B2E↑o
                pea     (unk_4E20).w
                bra.s   loc_FE0D2
; ---------------------------------------------------------------------------

loc_FE0CC:                              ; DATA XREF: RunUpdate_BonusStage+3B30↑o
                move.l  #$2DC6C0,-(sp)

loc_FE0D2:                              ; CODE XREF: RunUpdate_BonusStage+3B36↑j
                                        ; RunUpdate_BonusStage+3B3C↑j ...
                bsr.w   BonusStage_JackpotRisingTick
                addq.l  #4,sp

loc_FE0D8:                              ; CODE XREF: RunUpdate_BonusStage+3B1C↑j
                                        ; DATA XREF: RunUpdate_BonusStage:off_FE0B0↑o
                move.w  ($FFF206).l,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #6,d0
                sub.l   d1,d0
                add.l   d0,d0
                sub.l   d1,d0
                lsl.l   #4,d0
                bra.w   loc_FE26C
; ---------------------------------------------------------------------------

loc_FE0F0:                              ; DATA XREF: RunUpdate_BonusStage+3B0A↑o
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+8*$1C+$14,a0
                move.w  (a0,d0.w),d0
                ext.l   d0
                move.l  d0,d1
                add.l   d0,d0
                add.l   d1,d0
                lsl.l   #4,d0
                sub.l   d1,d0
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #3,d0
                move.l  d0,-(sp)
                bsr.w   BonusStage_JackpotRisingTick
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+9*$1C+$14,a0
                move.w  (a0,d0.w),d0
                ext.l   d0
                move.l  d0,d1
                add.l   d0,d0
                add.l   d1,d0
                lsl.l   #4,d0
                sub.l   d1,d0
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #3,d0
                move.l  d0,-(sp)
                bsr.w   BonusStage_JackpotRisingTick
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C+$14,a0
                move.w  (a0,d0.w),d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #2,d0
                add.l   d1,d0
                lsl.l   #3,d0
                sub.l   d1,d0
                lsl.l   #4,d0
                add.l   d1,d0
                lsl.l   #3,d0
                move.l  d0,-(sp)
                bsr.w   BonusStage_JackpotRisingTick
                lea     $C(sp),sp
                move.w  ($FF573E).l,d0
                ext.l   d0
                move.w  ($FFF20C).l,d1
                ext.l   d1
                add.l   d1,d0
                bra.w   loc_FE260
; ---------------------------------------------------------------------------

loc_FE19A:                              ; DATA XREF: RunUpdate_BonusStage+3B0C↑o
                move.w  (s_bonus_stage_chambers_destroyed).l,d0
                ext.l   d0
                moveq   #7,d1
                cmp.l   d1,d0
                bhi.w   loc_FE274
                add.l   d0,d0
                move.w  off_FE1B4(pc,d0.l),d0
                jmp     off_FE1B4(pc,d0.w)
; ---------------------------------------------------------------------------
off_FE1B4:      dc.w loc_FE274-*        ; DATA XREF: RunUpdate_BonusStage+3C24↑r
                                        ; RunUpdate_BonusStage:off_FE1B4↓o ...
                dc.w loc_FE274-off_FE1B4
                dc.w loc_FE1C4-off_FE1B4
                dc.w loc_FE1C4-off_FE1B4
                dc.w loc_FE1C4-off_FE1B4
                dc.w loc_FE1C4-off_FE1B4
                dc.w loc_FE1C4-off_FE1B4
                dc.w loc_FE1D6-off_FE1B4
; ---------------------------------------------------------------------------

loc_FE1C4:                              ; DATA XREF: RunUpdate_BonusStage+3C30↑o
                                        ; RunUpdate_BonusStage+3C32↑o ...
                move.w  (s_bonus_stage_chambers_destroyed).l,d0
                ext.l   d0
                move.l  #$C350,d1
                bra.w   loc_FE266
; ---------------------------------------------------------------------------

loc_FE1D6:                              ; DATA XREF: RunUpdate_BonusStage+3C3A↑o
                move.w  (s_bonus_stage_ball_count+2).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                sub.w   d1,d0
                lsl.w   #2,d0
                movea.l #s_bonus_stage_things+6*$1C,a0
                move.w  (a0,d0.w),d0
                ext.l   d0
                moveq   #$FFFFFFFF,d1
                cmp.l   d0,d1
                bne.s   loc_FE1FE
                move.l  #$2DC6C0,-(sp)
                bra.s   loc_FE26E
; ---------------------------------------------------------------------------

loc_FE1FE:                              ; CODE XREF: RunUpdate_BonusStage+3C6C↑j
                move.l  #$55730,-(sp)
                bra.s   loc_FE26E
; ---------------------------------------------------------------------------

loc_FE206:                              ; DATA XREF: RunUpdate_BonusStage+3B0E↑o
                move.w  (s_bonus_stage_clucks_destroyed).l,d0
                ext.l   d0
                moveq   #8,d1
                cmp.l   d1,d0
                bhi.s   loc_FE274
                add.l   d0,d0
                move.w  off_FE21E(pc,d0.l),d0
                jmp     off_FE21E(pc,d0.w)
; ---------------------------------------------------------------------------
off_FE21E:      dc.w loc_FE274-*        ; DATA XREF: RunUpdate_BonusStage+3C8E↑r
                                        ; RunUpdate_BonusStage:off_FE21E↓o ...
                dc.w loc_FE274-off_FE21E
                dc.w loc_FE230-off_FE21E
                dc.w loc_FE236-off_FE21E
                dc.w loc_FE23C-off_FE21E
                dc.w loc_FE242-off_FE21E
                dc.w loc_FE248-off_FE21E
                dc.w loc_FE250-off_FE21E
                dc.w loc_FE258-off_FE21E
; ---------------------------------------------------------------------------

loc_FE230:                              ; DATA XREF: RunUpdate_BonusStage+3C9A↑o
                pea     (dword_FA0).w
                bra.s   loc_FE26E
; ---------------------------------------------------------------------------

loc_FE236:                              ; DATA XREF: RunUpdate_BonusStage+3C9C↑o
                pea     (unk_1770).w
                bra.s   loc_FE26E
; ---------------------------------------------------------------------------

loc_FE23C:                              ; DATA XREF: RunUpdate_BonusStage+3C9E↑o
                pea     (unk_1F40).w
                bra.s   loc_FE26E
; ---------------------------------------------------------------------------

loc_FE242:                              ; DATA XREF: RunUpdate_BonusStage+3CA0↑o
                pea     (dword_61A8).w
                bra.s   loc_FE26E
; ---------------------------------------------------------------------------

loc_FE248:                              ; DATA XREF: RunUpdate_BonusStage+3CA2↑o
                move.l  #$EA60,-(sp)
                bra.s   loc_FE26E
; ---------------------------------------------------------------------------

loc_FE250:                              ; DATA XREF: RunUpdate_BonusStage+3CA4↑o
                move.l  #$493E0,-(sp)
                bra.s   loc_FE26E
; ---------------------------------------------------------------------------

loc_FE258:                              ; DATA XREF: RunUpdate_BonusStage+3CA6↑o
                move.w  (s_bonus_stage_clucks_destroyed).l,d0
                ext.l   d0

loc_FE260:                              ; CODE XREF: RunUpdate_BonusStage+3C0E↑j
                move.l  #$493E0,d1

loc_FE266:                              ; CODE XREF: RunUpdate_BonusStage+3C4A↑j
                jsr     Math_Multiply_u32

loc_FE26C:                              ; CODE XREF: RunUpdate_BonusStage+3B64↑j
                move.l  d0,-(sp)

loc_FE26E:                              ; CODE XREF: RunUpdate_BonusStage+3C74↑j
                                        ; RunUpdate_BonusStage+3C7C↑j ...
                bsr.w   BonusStage_JackpotRisingTick
                addq.l  #4,sp

loc_FE274:                              ; CODE XREF: RunUpdate_BonusStage+3AFA↑j
                                        ; RunUpdate_BonusStage+3C1E↑j ...
                jsr     GEMS_StopAll
                tst.w   ($FF547C).l
                bne.s   loc_FE2CC
                move.w  (s_bonus_stage_round).l,d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.s   loc_FE2B8
                add.l   d0,d0
                move.w  off_FE29A(pc,d0.l),d0
                jmp     off_FE29A(pc,d0.w)
; ---------------------------------------------------------------------------
off_FE29A:      dc.w loc_FE2A2-*        ; DATA XREF: RunUpdate_BonusStage+3D0A↑r
                                        ; RunUpdate_BonusStage:off_FE29A↓o ...
                dc.w loc_FE2A8-off_FE29A
                dc.w loc_FE2A2-off_FE29A
                dc.w loc_FE2AE-off_FE29A
; ---------------------------------------------------------------------------

loc_FE2A2:                              ; DATA XREF: RunUpdate_BonusStage:off_FE29A↑o
                                        ; RunUpdate_BonusStage+3D16↑o
                pea     (off_C).w
                bra.s   loc_FE2B2
; ---------------------------------------------------------------------------

loc_FE2A8:                              ; DATA XREF: RunUpdate_BonusStage+3D14↑o
                pea     ($D).w
                bra.s   loc_FE2B2
; ---------------------------------------------------------------------------

loc_FE2AE:                              ; DATA XREF: RunUpdate_BonusStage+3D18↑o
                pea     (8).w

loc_FE2B2:                              ; CODE XREF: RunUpdate_BonusStage+3D1E↑j
                                        ; RunUpdate_BonusStage+3D24↑j
                bsr.w   StartMessage
                addq.l  #4,sp

loc_FE2B8:                              ; CODE XREF: RunUpdate_BonusStage+3D06↑j
                pea     ($45).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                move.l  #$F0,d2
                bra.s   loc_FE2E4
; ---------------------------------------------------------------------------

loc_FE2CC:                              ; CODE XREF: RunUpdate_BonusStage+3CF8↑j
                pea     ($33).w
                bsr.w   StartMessage
                pea     ($10).w
                jsr     GEMS_StartSound
                move.l  #$1F4,d2

loc_FE2E4:                              ; CODE XREF: RunUpdate_BonusStage+3D42↑j
                moveq   #0,d3
                bra.s   loc_FE328
; ---------------------------------------------------------------------------

loc_FE2E8:                              ; CODE XREF: RunUpdate_BonusStage+3DAE↓j
                jsr     WaitForVBlank
                move.w  (s_gamepad_input).l,(s_previous_gamepad_input).l
                moveq   #0,d0
                move.b  (s_joystick_port_1).l,d0
                move.w  d0,(s_gamepad_input).l
                move.b  ($FF573D).l,d0
                move.b  (s_previous_held_buttons).l,d1
                eor.b   d1,d0
                and.b   ($FF573D).l,d0
                move.b  d0,(s_gamepad_input).l
                jsr     OSD_RunAnimationUpdate
                addq.l  #1,d3

loc_FE328:                              ; CODE XREF: RunUpdate_BonusStage+3D5E↑j
                cmp.l   d2,d3
                bge.s   loc_FE338
                move.w  (s_gamepad_input).l,d0
                andi.w  #$FF00,d0
                beq.s   loc_FE2E8

loc_FE338:                              ; CODE XREF: RunUpdate_BonusStage+3DA2↑j
                jsr     ScreenTransition_ToBlack
                movea.l #$C00004,a0
                move.l  a0,var_58(a6)
                move.w  #$9203,(a0)
                clr.w   (s_OSD_first_line_mode).l
                tst.w   ($FF547C).l
                beq.s   loc_FE360
                neg.l   (s_bonus_stage_score).l

loc_FE360:                              ; CODE XREF: RunUpdate_BonusStage+3DD0↑j
                jsr     GEMS_StopAll
                move.l  (s_bonus_stage_score).l,d0
                movem.l var_7C(a6),d2-d6/a2-a5
                unlk    a6
                rts
; End of function RunUpdate_BonusStage
