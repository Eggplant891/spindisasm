; ---------------------------------------------------------------------------
; Toxic Caves: RunPlayerCollision_ToxicCaves, Collision_ToxicCavesDoor, PlayerCollisionWithGameObj, RunPlayerCollisionOnMultiTileSprite ...
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

                feature_default REGION_EU_CODE
                feature_default OPT_TC_COLLISION_LOOPS

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

RunPlayerCollision_ToxicCaves:                              ; CODE XREF: RunPlayerCollisionForCurrentLevel+2A↑p

var_38          = -$38
var_10          = -$10
var_E           = -$E
var_C           = -$C
var_A           = -$A
var_4           = -4
var_2           = -2
arg_0           =  8

                link    a6,#-$10
                movem.l d2-d7/a2-a5,-(sp)
                movea.l arg_0(a6),a4
                move.w  $26(a4),d0
                addi.w  #-$C,d0
                if REGION_EU_CODE
                move.w  d0,-$e(a6)
                else
                move.w  d0,var_10(a6)
                endc
                move.w  $28(a4),d0
                addi.w  #-$C,d0
                if REGION_EU_CODE
                move.w  d0,-$c(a6)
                else
                move.w  d0,var_E(a6)
                endc
                move.w  $26(a4),d0
                addi.w  #$C,d0
                if REGION_EU_CODE
                move.w  d0,-$a(a6)
                else
                move.w  d0,var_C(a6)
                endc
                move.w  $28(a4),d0
                addi.w  #$C,d0
                if REGION_EU_CODE
                move.w  d0,-$8(a6)
                else
                move.w  d0,var_A(a6)
                endc
                move.w  $26(a4),d0
                if REGION_EU_CODE
                andi.l  #$7FF,d0
                tst.l   d0
                bge.s   loc_E6622
                else
                ext.l   d0
                bge.s   loc_E6622
                endc
                moveq   #$7F,d1
                add.l   d1,d0

loc_E6622:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+42↑j
                asr.l   #7,d0
                move.l  d0,-(sp)
                move.w  $28(a4),d0
                if REGION_EU_CODE
                andi.l  #$7FF,d0
                tst.l   d0
                bge.s   loc_E6632
                else
                ext.l   d0
                bge.s   loc_E6632
                endc
                moveq   #$7F,d1
                add.l   d1,d0

loc_E6632:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+52↑j
                asr.l   #7,d0
                lsl.w   #4,d0
                add.l   (sp)+,d0
                add.w   d0,d0
                movea.l #rom_level_data_collision_tile_objects_toxic_caves,a0
                move.w  (a0,d0.w),d2
                move.w  d2,d0
                add.w   d0,d0
                movea.l #rom_level_data_collision_tile_objects_toxic_caves,a0
                if REGION_EU_CODE
                move.w  (a0,d0.w),d7
                else
                move.w  (a0,d0.w),var_4(a6)
                endc
                clr.w   d6
                move.w  d2,d0
                add.w   d6,d0
                add.w   d0,d0
                movea.l #dword_C3270,a0
                lea     (a0,d0.w),a0
                movea.l a0,a5
                bra.w   loc_E6C1A
; ---------------------------------------------------------------------------

loc_E666C:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+644↓j
                if OPT_TC_COLLISION_LOOPS
                jmp     RunPlayerCollision_ToxicCaves_Loop1_Opt ; tile list loop up to the box test (src/opt/opt_end.asm)
                else
                move.w  (a5)+,d2
                move.w  d2,d0
                ext.l   d0
                endc
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a2
                movea.l $1C(a2),a3
                move.l  a3,d0
                beq.w   loc_E6C18
                move.w  (a3),d2
                add.w   $12(a2),d2
                if REGION_EU_CODE
                move.w  $2(a3),d5
                else
                move.w  2(a3),d3
                add.w   $14(a2),d3
                move.w  4(a3),d4
                add.w   $12(a2),d4
                move.w  6(a3),d5
                endc
                add.w   $14(a2),d5
                if REGION_EU_CODE
                move.w  $4(a3),d3
                add.w   $12(a2),d3
                move.w  $6(a3),d4
                add.w   $14(a2),d4
                cmp.w   d3,d2
                else
                cmp.w   d4,d2
                endc
                ble.s   loc_E66B4
                move.w  d2,d0
                bra.s   loc_E66B6
; ---------------------------------------------------------------------------

loc_E66B4:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+D4↑j
                if REGION_EU_CODE
                move.w  d3,d0
                else
                move.w  d4,d0
                endc

loc_E66B6:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+D8↑j
                ext.l   d0
                if REGION_EU_CODE
                move.w  -$e(a6),d1
                else
                move.w  var_10(a6),d1
                endc
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_E6C18
                if REGION_EU_CODE
                cmp.w   d3,d2
                else
                cmp.w   d4,d2
                endc
                bge.s   loc_E66CC
                move.w  d2,d0
                if REGION_EU_CODE
                bra.s   eu_0E603E
                else
                bra.s   loc_E66CE
                endc
; ---------------------------------------------------------------------------

loc_E66CC:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+EC↑j
                if REGION_EU_CODE
                move.w  d3,d0
eu_0E603E:
                ext.l   d0
                move.w  -$a(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_E6C18
                cmp.w   d4,d5
                ble.s   eu_0E6054
                move.w  d5,d0
                bra.s   loc_E66CE
eu_0E6054:
                move.w  d4,d0
                else
                move.w  d4,d0
                endc

loc_E66CE:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+F0↑j
                ext.l   d0
                move.w  var_C(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                if REGION_EU_CODE
                ble.w   loc_E6C18
                cmp.w   d4,d5
                bge.s   eu_0E606C
                else
                bge.w   loc_E6C18
                cmp.w   d5,d3
                ble.s   loc_E66E4
                move.w  d3,d0
                bra.s   loc_E66E6
                endc
; ---------------------------------------------------------------------------

loc_E66E4:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+104↑j
                move.w  d5,d0

loc_E66E6:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+108↑j
                if REGION_EU_CODE
                bra.s   eu_0E606E
eu_0E606C:
                move.w  d4,d0
eu_0E606E:
                ext.l   d0
                else
                ext.l   d0
                endc
                if REGION_EU_CODE
                move.w  -$8(a6),d1
                else
                move.w  var_E(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_E6C18
                cmp.w   d5,d3
                bge.s   loc_E66FC
                move.w  d3,d0
                bra.s   loc_E66FE
; ---------------------------------------------------------------------------

loc_E66FC:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+11C↑j
                move.w  d5,d0

loc_E66FE:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+120↑j
                ext.l   d0
                move.w  var_A(a6),d1
                endc
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_E6C18
RunPlayerCollision_ToxicCaves_Hit1:                     ; a box overlaps (OPT_TC_COLLISION_LOOPS)
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$26,d1 ; '&'
                cmp.l   d1,d0
                bhi.w   loc_E6C18
                lea     loc_E674C(pc),a0
                nop
                moveq   #9,d1

loc_E6724:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+14C↓j
                cmp.b   (a0)+,d0
                dbls    d1,loc_E6724
                bne.w   loc_E6C18
                add.l   d1,d1
                move.w  off_E6738(pc,d1.l),d0
                jmp     off_E6738(pc,d0.w)
; ---------------------------------------------------------------------------
off_E6738:      dc.w loc_E6756-*        ; DATA XREF: RunPlayerCollision_ToxicCaves+156↑r
                                        ; RunPlayerCollision_ToxicCaves:off_E6738↓o ...
                dc.w loc_E6806-off_E6738
                dc.w loc_E6AFC-off_E6738
                dc.w loc_E6B12-off_E6738
                dc.w loc_E6898-off_E6738
                dc.w loc_E6918-off_E6738
                dc.w loc_E696A-off_E6738
                dc.w loc_E69CC-off_E6738
                dc.w loc_E6BE8-off_E6738
                dc.w loc_E67F4-off_E6738
; ---------------------------------------------------------------------------
; Ghidra seems to strongly disagree with IDA Pro on where this jump table ends, and where the function begins. Ghidra believes the loc_E6756 is the entry point
; Going with Ghidra's assessment as the andi.b #A,a6 assembly doesn't seem to compile consistently
loc_E674C:                              ; DATA XREF: RunPlayerCollision_ToxicCaves+142↑o
                                        ; XREF[2]:     FUN_000e65da:000e671c(*),
                                        ; FUN_000e65da:000e6724(R)
                dc.b $02
loc_E674D:                              ; XREF[1]:     FUN_000e65da:000e6724(R)
                dc.b $06
                dc.b $09
                dc.b $0a
                dc.b $14
                dc.b $15
                dc.b $1c
                dc.b $1f
                dc.b $25
                dc.b $26
loc_E6756:                              ; DATA XREF: RunPlayerCollision_ToxicCaves:off_E6738↑o
                tst.b   8(a2)
                beq.w   loc_E6C18
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_E6770
                movea.l #word_C31D6,a3
                bra.s   loc_E6776
; ---------------------------------------------------------------------------

loc_E6770:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+18C↑j
                movea.l #word_C31CA,a3

loc_E6776:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+194↑j
                move.w  (a3),d0
                add.w   $12(a2),d0
                move.w  d0,($FF0298).l
                move.w  2(a3),d0
                add.w   $14(a2),d0
                move.w  d0,($FF029A).l
                move.w  4(a3),d0
                add.w   $12(a2),d0
                move.w  d0,($FF029C).l
                move.w  6(a3),d0
                add.w   $14(a2),d0
                move.w  d0,($FF029E).l
                clr.w   ($FF02A0).l
                pea     var_2(a6)
                move.l  a4,-(sp)
                pea     ($FF0298).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                if REGION_EU_CODE
                move.l  d0,d2
                else
                move.l  d0,d3
                endc
                beq.w   loc_E6C18
                if REGION_EU_CODE
                move.l  d2,-(a7)
                else
                move.l  d3,-(sp)
                endc
                pea     ($FF0298).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp
                pea     ($35).w

loc_E67E6:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+38C↓j
                                        ; RunPlayerCollision_ToxicCaves+84E↓j
                jsr     GEMS_StartSound

loc_E67EC:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+22A↓j
                                        ; RunPlayerCollision_ToxicCaves+2BA↓j ...
                addq.l  #4,sp

loc_E67EE:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+3EE↓j
                                        ; RunPlayerCollision_ToxicCaves+47C↓j ...
                moveq   #1,d0
                bra.w   loc_E713C
; ---------------------------------------------------------------------------

loc_E67F4:                              ; DATA XREF: RunPlayerCollision_ToxicCaves+170↑o
                tst.b   8(a2)
                beq.w   loc_E6C18
                move.l  a2,-(sp)
                jsr     Level_BeginTransitionToMultiballStage
                bra.s   loc_E67EC
; ---------------------------------------------------------------------------

loc_E6806:                              ; DATA XREF: RunPlayerCollision_ToxicCaves+160↑o
                tst.b   8(a2)
                beq.w   loc_E6C18
                movea.l #off_C31BE,a3
                movea.l (a2),a0
                move.w  8(a0),d0
                add.w   (a3),d0
                move.w  d0,($FF0298).l
                movea.l (a2),a0
                move.w  $A(a0),d0
                add.w   2(a3),d0
                move.w  d0,($FF029A).l
                move.w  4(a3),($FF029C).l
                move.w  8(a3),($FF02A0).l
                pea     var_2(a6)
                move.l  a4,-(sp)
                pea     ($FF0298).l
                jsr     Collision_RadialTest
                lea     $C(sp),sp
                tst.l   d0
                beq.w   loc_E6C18
                pea     (3).w
                pea     ($FF0298).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp
                move.b  #$16,$C(a4)
                clr.l   $1E(a4)
                clr.l   $22(a4)
                move.w  #$3C,(s_global_timer_countdown).l ; '<'
                pea     ($66).w

loc_E688E:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+33A↓j
                                        ; RunPlayerCollision_ToxicCaves+5DC↓j ...
                jsr     Level_TriggerOSDMessage
                bra.w   loc_E67EC
; ---------------------------------------------------------------------------

loc_E6898:                              ; DATA XREF: RunPlayerCollision_ToxicCaves+166↑o
                tst.b   8(a2)
                beq.w   loc_E6C18
                move.b  #6,$C(a4)
                clr.l   $1E(a4)
                clr.l   $22(a4)
                clr.b   8(a2)
                move.b  #1,9(a2)
                clr.w   $C(a2)
                movea.l (a4),a0
                ori.w   #$4000,$22(a0)
                movea.l (a4),a0
                movea.l $3A(a0),a0
                ori.w   #4,6(a0)
                movea.l (a4),a0
                clr.b   $2F(a0)
                pea     (2).w
                pea     (5).w
                jsr     SetPlayerAnimation
                move.w  $14(a2),d0
                addi.w  #-$20,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($1E).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $1C(sp),sp
                pea     ($2A).w
                bra.w   loc_E688E
; ---------------------------------------------------------------------------

loc_E6918:                              ; DATA XREF: RunPlayerCollision_ToxicCaves+168↑o
                tst.b   8(a2)
                beq.w   loc_E6C18
                move.b  #6,$C(a4)
                clr.l   $1E(a4)
                clr.l   $22(a4)
                clr.b   8(a2)
                move.b  #1,9(a2)
                pea     (off_8).w
                pea     (off_4).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.w  $14(a2),d0
                addi.w  #-$24,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                lea     $14(sp),sp
                pea     ($36).w
                bra.w   loc_E67E6
; ---------------------------------------------------------------------------

loc_E696A:                              ; DATA XREF: RunPlayerCollision_ToxicCaves+16A↑o
                tst.w   $10(a2)
                beq.s   loc_E6994
                cmpi.w  #1,$10(a2)
                bne.s   loc_E6980
                tst.b   ($FF8558).l
                bne.s   loc_E6994

loc_E6980:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+39C↑j
                cmpi.w  #2,$10(a2)
                bne.w   loc_E6C18
                tst.b   ($FF857A).l
                beq.w   loc_E6C18

loc_E6994:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+394↑j
                                        ; RunPlayerCollision_ToxicCaves+3A4↑j
                move.l  a2,-(sp)
                jsr     sub_E74D8(pc)
                nop
                addq.l  #4,sp
                tst.w   d0
                bne.w   loc_E6C18
                move.b  #1,8(a2)
                clr.l   $1E(a4)
                clr.l   $22(a4)
                move.b  #6,$C(a4)
                pea     (2).w
                pea     ($17).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                bra.w   loc_E67EE
; ---------------------------------------------------------------------------

loc_E69CC:                              ; DATA XREF: RunPlayerCollision_ToxicCaves+16C↑o
                tst.b   8(a2)
                bne.w   loc_E6A5A
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_E69E6
                movea.l #word_C3056,a3
                bra.s   loc_E69EC
; ---------------------------------------------------------------------------

loc_E69E6:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+402↑j
                movea.l #word_C303E,a3

loc_E69EC:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+40A↑j
                move.w  (a3),d0
                add.w   $12(a2),d0
                move.w  d0,($FF0298).l
                move.w  2(a3),d0
                add.w   $14(a2),d0
                move.w  d0,($FF029A).l
                move.w  4(a3),d0
                add.w   $12(a2),d0
                move.w  d0,($FF029C).l
                move.w  6(a3),d0
                add.w   $14(a2),d0
                move.w  d0,($FF029E).l
                clr.w   ($FF02A0).l
                pea     var_2(a6)
                move.l  a4,-(sp)
                pea     ($FF0298).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                if REGION_EU_CODE
                move.l  d0,d2
                else
                move.l  d0,d3
                endc
                beq.s   loc_E6A5A
                if REGION_EU_CODE
                move.l  d2,-(a7)
                else
                move.l  d3,-(sp)
                endc
                pea     ($FF0298).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest

loc_E6A52:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+A8E↓j
                lea     $C(sp),sp
                bra.w   loc_E67EE
; ---------------------------------------------------------------------------

loc_E6A5A:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+3F6↑j
                                        ; RunPlayerCollision_ToxicCaves+466↑j
                move.l  a2,-(sp)
                jsr     sub_E7510(pc)
                nop
                addq.l  #4,sp
                tst.w   d0
                bne.w   loc_E6C18
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_E6A7C
                movea.l #word_C3062,a3
                bra.s   loc_E6A82
; ---------------------------------------------------------------------------

loc_E6A7C:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+498↑j
                movea.l #word_C304A,a3

loc_E6A82:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+4A0↑j
                move.w  (a3),d0
                add.w   $12(a2),d0
                move.w  d0,($FF0298).l
                move.w  2(a3),d0
                add.w   $14(a2),d0
                move.w  d0,($FF029A).l
                move.w  4(a3),d0
                add.w   $12(a2),d0
                move.w  d0,($FF029C).l
                move.w  6(a3),d0
                add.w   $14(a2),d0
                move.w  d0,($FF029E).l
                clr.w   ($FF02A0).l
                pea     var_2(a6)
                move.l  a4,-(sp)
                pea     ($FF0298).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                tst.l   d0
                beq.w   loc_E6C18
                tst.b   8(a2)
                bne.s   loc_E6AF4
                pea     (2).w
                pea     ($21).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E6AF4:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+504↑j
                clr.b   8(a2)
                bra.w   loc_E6C18
; ---------------------------------------------------------------------------

loc_E6AFC:                              ; DATA XREF: RunPlayerCollision_ToxicCaves+162↑o
                move.l  a4,-(sp)
                move.l  a2,-(sp)
                jsr     PlayerCollisionWithGameObj(pc)
                nop
                addq.l  #8,sp
                tst.w   d0
                beq.w   loc_E6C18
                bra.w   loc_E67EE
; ---------------------------------------------------------------------------

loc_E6B12:                              ; DATA XREF: RunPlayerCollision_ToxicCaves+164↑o
                tst.b   8(a2)
                bne.w   loc_E6BBA
                move.b  #1,8(a2)
                pea     (2).w
                pea     ($29).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                tst.w   $10(a2)
                beq.s   loc_E6B3E
                movea.l #$FF7F9A,a3
                bra.s   loc_E6B44
; ---------------------------------------------------------------------------

loc_E6B3E:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+55A↑j
                movea.l #$FF7F78,a3

loc_E6B44:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+562↑j
                move.b  #1,8(a3)
                pea     (off_8).w
                pea     ($26).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (off_28).w
                pea     ($2A).w
                jsr     SetPlayerAnimation
                move.b  #$16,$C(a4)
                move.w  #$78,(s_global_timer_countdown).l ; 'x'
                clr.l   $1E(a4)
                clr.l   $22(a4)
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #$C,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                lea     $28(sp),sp
                pea     ($E).w
                pea     (off_70).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $C(sp),sp
                pea     ($42).w
                bra.w   loc_E688E
; ---------------------------------------------------------------------------

loc_E6BBA:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+53C↑j
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                move.w  $28(a4),d1
                ext.l   d1
                sub.l   d1,d0
                move.l  d0,-(sp)
                jsr     Math_abs             ; int Math_abs(int n);
                                        ; Returns the absolute value of n.
                addq.l  #4,sp
                moveq   #$E,d1
                cmp.l   d0,d1
                bcs.s   loc_E6C18
                pea     ($17).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                bra.s   loc_E6C18
; ---------------------------------------------------------------------------

loc_E6BE8:                              ; DATA XREF: RunPlayerCollision_ToxicCaves+16E↑o
                tst.b   8(a2)
                bne.s   loc_E6C18
                cmpa.l  #$FF852E,a2
                bne.s   loc_E6BFE
                tst.b   ($FF89DC).l
                beq.s   loc_E6C18

loc_E6BFE:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+61A↑j
                move.b  #1,8(a2)
                movea.l (a2),a0
                ori.w   #$8000,$22(a0)
                move.l  a2,-(sp)
                jsr     Trigger_OnEmeraldCollected
                bra.w   loc_E67EC
; ---------------------------------------------------------------------------

loc_E6C18:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+B0↑j
                                        ; RunPlayerCollision_ToxicCaves+E6↑j ...
                addq.w  #1,d6

loc_E6C1A:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+8E↑j
                if REGION_EU_CODE
                cmp.w   d7,d6
                else
                cmp.w   var_4(a6),d6
                endc
                blt.w   loc_E666C
RunPlayerCollision_ToxicCaves_Loop1Done:                ; (OPT_TC_COLLISION_LOOPS)
                clr.w   d6
                bra.w   loc_E7130
; ---------------------------------------------------------------------------

loc_E6C28:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+B5C↓j
                if OPT_TC_COLLISION_LOOPS
                jmp     RunPlayerCollision_ToxicCaves_Loop2_Opt ; $FFF10C list loop up to the box test (src/opt/opt_end.asm)
                else
                move.w  d6,d0
                ext.l   d0
                add.l   d0,d0
                endc
                movea.l #$FFF10C,a0
                move.w  (a0,d0.l),d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a2
                movea.l $1C(a2),a3
                move.l  a3,d0
                beq.w   loc_E712E
                tst.b   8(a2)
                beq.w   loc_E712E
                movea.l (a2),a0
                move.w  8(a0),d2
                add.w   (a3),d2
                movea.l (a2),a0
                if REGION_EU_CODE
                move.w  $A(a0),d5
                add.w   $2(a3),d5
                else
                move.w  $A(a0),d3
                add.w   2(a3),d3
                endc
                movea.l (a2),a0
                if REGION_EU_CODE
                move.w  $8(a0),d3
                add.w   $4(a3),d3
                else
                move.w  8(a0),d4
                add.w   4(a3),d4
                endc
                movea.l (a2),a0
                if REGION_EU_CODE
                move.w  $A(a0),d4
                add.w   $6(a3),d4
                cmp.w   d3,d2
                else
                move.w  $A(a0),d5
                add.w   6(a3),d5
                cmp.w   d4,d2
                endc
                ble.s   loc_E6C8C
                move.w  d2,d0
                bra.s   loc_E6C8E
; ---------------------------------------------------------------------------

loc_E6C8C:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+6AC↑j
                if REGION_EU_CODE
                move.w  d3,d0
                else
                move.w  d4,d0
                endc

loc_E6C8E:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+6B0↑j
                ext.l   d0
                if REGION_EU_CODE
                move.w  -$e(a6),d1
                else
                move.w  var_10(a6),d1
                endc
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_E712E
                if REGION_EU_CODE
                cmp.w   d3,d2
                else
                cmp.w   d4,d2
                endc
                bge.s   loc_E6CA4
                move.w  d2,d0
                if REGION_EU_CODE
                bra.s   eu_0E6614
                else
                bra.s   loc_E6CA6
                endc
; ---------------------------------------------------------------------------

loc_E6CA4:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+6C4↑j
                if REGION_EU_CODE
                move.w  d3,d0
eu_0E6614:
                ext.l   d0
                move.w  -$a(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_E712E
                cmp.w   d4,d5
                ble.s   eu_0E662A
                move.w  d5,d0
                bra.s   loc_E6CA6
eu_0E662A:
                move.w  d4,d0
                else
                move.w  d4,d0
                endc

loc_E6CA6:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+6C8↑j
                ext.l   d0
                move.w  var_C(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                if REGION_EU_CODE
                ble.w   loc_E712E
                cmp.w   d4,d5
                bge.s   eu_0E6642
                else
                bge.w   loc_E712E
                cmp.w   d5,d3
                ble.s   loc_E6CBC
                move.w  d3,d0
                bra.s   loc_E6CBE
                endc
; ---------------------------------------------------------------------------

loc_E6CBC:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+6DC↑j
                move.w  d5,d0

loc_E6CBE:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+6E0↑j
                if REGION_EU_CODE
                bra.s   eu_0E6644
eu_0E6642:
                move.w  d4,d0
eu_0E6644:
                ext.l   d0
                else
                ext.l   d0
                endc
                if REGION_EU_CODE
                move.w  -$8(a6),d1
                else
                move.w  var_E(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_E712E
                cmp.w   d5,d3
                bge.s   loc_E6CD4
                move.w  d3,d0
                bra.s   loc_E6CD6
; ---------------------------------------------------------------------------

loc_E6CD4:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+6F4↑j
                move.w  d5,d0

loc_E6CD6:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+6F8↑j
                ext.l   d0
                move.w  var_A(a6),d1
                endc
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_E712E
RunPlayerCollision_ToxicCaves_Hit2:                     ; a box overlaps (OPT_TC_COLLISION_LOOPS)
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$D,d1
                cmp.w   d1,d0
                beq.s   loc_E6D1E
                moveq   #$B,d1
                cmp.w   d1,d0
                beq.w   loc_E6E2C
                moveq   #$18,d1
                cmp.w   d1,d0
                beq.w   loc_E6EFE
                moveq   #$19,d1
                cmp.w   d1,d0
                beq.w   loc_E6F7C
                moveq   #$1B,d1
                cmp.w   d1,d0
                beq.w   loc_E6F98
                moveq   #$1A,d1
                cmp.w   d1,d0
                beq.w   loc_E706C
                bra.w   loc_E712E
; ---------------------------------------------------------------------------

loc_E6D1E:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+716↑j
                cmpi.b  #2,9(a2)
                bge.w   loc_E712E
                movea.l #off_C3182,a3
                movea.l (a2),a0
                move.w  8(a0),d0
                add.w   (a3),d0
                move.w  d0,($FF0298).l
                movea.l (a2),a0
                move.w  $A(a0),d0
                add.w   2(a3),d0
                move.w  d0,($FF029A).l
                move.w  4(a3),($FF029C).l
                move.w  8(a3),($FF02A0).l
                pea     var_2(a6)
                move.l  a4,-(sp)
                pea     ($FF0298).l
                jsr     Collision_RadialTest
                lea     $C(sp),sp
                tst.l   d0
                beq.w   loc_E712E
                pea     ($77).w
                jsr     GEMS_StopSong
                pea     (3).w
                pea     ($FF0298).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                tst.l   $22(a4)
                ble.s   loc_E6DAE
                move.l  $1E(a4),d0
                asr.l   #2,d0
                move.l  d0,$1E(a4)
                move.l  $22(a4),d0
                asr.l   #2,d0
                move.l  d0,$22(a4)

loc_E6DAE:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+7BE↑j
                move.b  #2,9(a2)
                jsr     Util_rand
                andi.w  #3,d0
                move.w  d0,d2
                movea.l (a2),a0
                movea.l $3A(a0),a0
                move.l  #rom_level_data_sprite_table_global,$A(a0)
                movea.l (a2),a0
                movea.l $3A(a0),a0
                move.w  #6,6(a0)
                pea     (6).w
                move.b  d2,d0
                addi.b  #$1C,d0
                move.l  d0,-(sp)
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a2),a0
                move.w  $A(a0),d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lea     $30(sp),sp
                tst.w   $10(a2)
                bne.s   loc_E6E24
                pea     ($B).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E6E24:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+83C↑j
                pea     (off_78).w
                bra.w   loc_E67E6
; ---------------------------------------------------------------------------

loc_E6E2C:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+71C↑j
                moveq   #0,d0
                movea.l d0,a5
                if REGION_EU_CODE
                move.w  #$7FFF,d3
                else
                move.w  #$7FFF,d4
                endc
                clr.w   d2

loc_E6E36:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+894↓j
                move.w  d2,d0
                lsl.w   #2,d0
                movea.l #off_C3226,a0
                movea.l (a0,d0.w),a3
                pea     var_2(a6)
                move.l  a4,-(sp)
                move.l  a3,-(sp)
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                if REGION_EU_CODE
                tst.l   d0
                beq.s   loc_E6E68
                cmp.w   -$2(a6),d3
                ble.s   loc_E6E68
                move.w  -$2(a6),d3
                else
                move.l  d0,d3
                beq.s   loc_E6E68
                cmp.w   var_2(a6),d4
                ble.s   loc_E6E68
                move.w  var_2(a6),d4
                move.l  d3,d7
                endc
                movea.l a3,a5

loc_E6E68:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+87E↑j
                                        ; RunPlayerCollision_ToxicCaves+884↑j
                addq.w  #1,d2
                cmpi.w  #6,d2
                blt.s   loc_E6E36
                move.l  a5,d0
                beq.w   loc_E712E
                if REGION_EU_CODE
                pea     ($1).w
                else
                move.l  d7,-(sp)
                endc
                move.l  a5,-(sp)
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                pea     (off_C).w
                jsr     Player_ApplyFlipperForce
                lea     $10(sp),sp
                tst.b   ($FF84AE).l
                bne.s   loc_E6E9C
                addq.b  #1,$B(a2)

loc_E6E9C:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+8BC↑j
                tst.b   $A(a2)
                bne.w   loc_E67EE
                move.b  #3,$A(a2)
                pea     ($12).w
                pea     (3).w
                jsr     VDP_Palette_LoadIntoSlot
                addq.l  #8,sp
                tst.l   4(a2)
                bne.s   loc_E6EF0
                clr.l   -(sp)
                pea     (off_20).w
                pea     (off_30).w
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #$11,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C0FD0).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $1C(sp),sp

loc_E6EF0:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+8E4↑j
                move.w  #4,$2E(a2)
                pea     ($35).w
                bra.w   loc_E688E
; ---------------------------------------------------------------------------

loc_E6EFE:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+724↑j
                clr.l   -(sp)
                pea     (7).w
                pea     (off_C31E2).l
                move.l  a4,-(sp)
                move.l  a2,-(sp)
                jsr     RunPlayerCollisionOnMultiTileSprite(pc)
                nop
                lea     $14(sp),sp
                tst.w   d0
                bne.w   loc_E67EE
                pea     (1).w
                pea     (6).w
                pea     (off_C31FE).l
                move.l  a4,-(sp)
                move.l  a2,-(sp)
                jsr     RunPlayerCollisionOnMultiTileSprite(pc)
                nop
                lea     $14(sp),sp
                tst.w   d0
                bne.w   loc_E67EE
                movea.l $22(a2),a0
                tst.b   $2F(a0)
                beq.s   loc_E6F52
                move.l  #off_C3216,d0
                bra.s   loc_E6F58
; ---------------------------------------------------------------------------

loc_E6F52:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+96E↑j
                move.l  #off_C321E,d0

loc_E6F58:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+976↑j
                movea.l d0,a5
                pea     (1).w
                pea     (2).w
                move.l  a5,-(sp)
                move.l  a4,-(sp)
                move.l  a2,-(sp)
                jsr     RunPlayerCollisionOnMultiTileSprite(pc)
                nop
                lea     $14(sp),sp
                tst.w   d0
                beq.w   loc_E712E
                bra.w   loc_E67EE
; ---------------------------------------------------------------------------

loc_E6F7C:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+72C↑j
                pea     (5).w
                pea     ($25).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                neg.l   $22(a4)
                bra.w   loc_E67EE
; ---------------------------------------------------------------------------

loc_E6F98:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+734↑j
                move.b  $B(a2),d0
                ext.w   d0
                andi.w  #$7F,d0
                bne.w   loc_E712E
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.b  #7,$C(a4)
                move.b  #1,$D(a4)
                movea.l (a2),a0
                move.w  $22(a0),d0
                andi.w  #$4000,d0
                beq.s   loc_E6FE2
                movea.l (a4),a0
                ori.w   #$4000,$22(a0)
                bra.s   loc_E6FEA
; ---------------------------------------------------------------------------

loc_E6FE2:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+9FC↑j
                movea.l (a4),a0
                andi.w  #$BFFF,$22(a0)

loc_E6FEA:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+A06↑j
                clr.l   $1E(a4)
                clr.l   $22(a4)
                movea.l (a4),a0
                movea.l $3A(a0),a0
                ori.w   #4,6(a0)
                pea     (2).w
                pea     ($25).w
                jsr     SetPlayerAnimation
                pea     (2).w
                pea     ($32).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.b   8(a2)
                clr.b   9(a2)
                ori.b   #1,$B(a2)
                move.b  #1,($FF9980).l
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a2),a0
                move.w  $A(a0),d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (rom_obj_ToxicCaves_Rexxon).l
                jsr     AnimObj_InitialiseInstance
                lea     $30(sp),sp
                pea     ($1E).w
                pea     (off_A0).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                bra.w   loc_E6A52
; ---------------------------------------------------------------------------

loc_E706C:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+73C↑j
                tst.b   9(a2)
                bne.w   loc_E712E
                move.b  #1,9(a2)
                clr.w   $C(a2)
                cmpa.l  #$FF8088,a2
                beq.s   loc_E708E
                cmpa.l  #$FF8110,a2
                bne.s   loc_E7094

loc_E708E:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+AAA↑j
                pea     ($1D).w
                bra.s   loc_E7098
; ---------------------------------------------------------------------------

loc_E7094:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+AB2↑j
                pea     (off_1C).w

loc_E7098:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+AB8↑j
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a2),a0
                move.w  $A(a0),d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                movea.l a2,a3
                clr.w   d2

loc_E70C2:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+B12↓j
                cmpi.w  #$280,$12(a3)
                bge.s   loc_E70D2
                move.l  #$FF80AA,d0
                bra.s   loc_E70D8
; ---------------------------------------------------------------------------

loc_E70D2:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+AEE↑j
                move.l  #$FF8132,d0

loc_E70D8:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+AF6↑j
                moveq   #$22,d1 ; '"'
                adda.l  d1,a2
                cmp.l   a2,d0
                beq.s   loc_E70EE
                move.b  #1,$A(a2)
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_E70C2

loc_E70EE:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+B04↑j
                move.b  #$16,$C(a4)
                move.w  #$3C,(s_global_timer_countdown).l ; '<'
                pea     ($336).w
                move.w  $26(a4),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($1E).w
                pea     (off_70).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $2C(sp),sp
                clr.l   $1E(a4)
                clr.l   $22(a4)
                bra.w   loc_E67EE
; ---------------------------------------------------------------------------

loc_E712E:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+678↑j
                                        ; RunPlayerCollision_ToxicCaves+680↑j ...
                addq.w  #1,d6

loc_E7130:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+64A↑j
                cmp.w   ($FFF1E8).l,d6
                blt.w   loc_E6C28
RunPlayerCollision_ToxicCaves_Loop2Done:                ; (OPT_TC_COLLISION_LOOPS)
                moveq   #0,d0

loc_E713C:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+216↑j
                movem.l var_38(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function RunPlayerCollision_ToxicCaves


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Collision_ToxicCavesDoor:                              ; CODE XREF: Player_UpdateCollisions_2+2A↑p

var_30          = -$30
var_C           = -$C
var_A           = -$A
var_8           = -8
var_6           = -6
arg_0           =  8

                link    a6,#-$C
                movem.l d2-d6/a2-a5,-(sp)
                movea.l arg_0(a6),a5
                move.w  $26(a5),d0
                addi.w  #-$C,d0
                move.w  d0,var_C(a6)
                move.w  $28(a5),d0
                addi.w  #-$C,d0
                move.w  d0,var_A(a6)
                move.w  $26(a5),d0
                addi.w  #$C,d0
                move.w  d0,var_8(a6)
                move.w  $28(a5),d0
                addi.w  #$C,d0
                move.w  d0,var_6(a6)
                clr.w   d6
                move.w  d6,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #$FF589C,a0
                adda.l  d0,a0
                movea.l a0,a4
                bra.w   loc_E7252
; ---------------------------------------------------------------------------

loc_E7198:                              ; CODE XREF: Collision_ToxicCavesDoor+112↓j
                move.w  (a4)+,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a2
                movea.l $1C(a2),a3
                move.l  a3,d0
                beq.w   loc_E7250
                move.w  (a3),d5
                add.w   $12(a2),d5
                move.w  2(a3),d3
                add.w   $14(a2),d3
                move.w  4(a3),d4
                add.w   $12(a2),d4
                move.w  6(a3),d2
                add.w   $14(a2),d2
                cmp.w   d4,d5
                ble.s   loc_E71DE
                move.w  d5,d0
                bra.s   loc_E71E0
; ---------------------------------------------------------------------------

loc_E71DE:                              ; CODE XREF: Collision_ToxicCavesDoor+92↑j
                move.w  d4,d0

loc_E71E0:                              ; CODE XREF: Collision_ToxicCavesDoor+96↑j
                ext.l   d0
                move.w  var_C(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.s   loc_E7250
                cmp.w   d4,d5
                bge.s   loc_E71F4
                move.w  d5,d0
                bra.s   loc_E71F6
; ---------------------------------------------------------------------------

loc_E71F4:                              ; CODE XREF: Collision_ToxicCavesDoor+A8↑j
                move.w  d4,d0

loc_E71F6:                              ; CODE XREF: Collision_ToxicCavesDoor+AC↑j
                ext.l   d0
                move.w  var_8(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.s   loc_E7250
                cmp.w   d2,d3
                ble.s   loc_E720A
                move.w  d3,d0
                bra.s   loc_E720C
; ---------------------------------------------------------------------------

loc_E720A:                              ; CODE XREF: Collision_ToxicCavesDoor+BE↑j
                move.w  d2,d0

loc_E720C:                              ; CODE XREF: Collision_ToxicCavesDoor+C2↑j
                ext.l   d0
                move.w  var_A(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.s   loc_E7250
                cmp.w   d2,d3
                bge.s   loc_E7220
                move.w  d3,d0
                bra.s   loc_E7222
; ---------------------------------------------------------------------------

loc_E7220:                              ; CODE XREF: Collision_ToxicCavesDoor+D4↑j
                move.w  d2,d0

loc_E7222:                              ; CODE XREF: Collision_ToxicCavesDoor+D8↑j
                ext.l   d0
                move.w  var_6(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.s   loc_E7250
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$1F,d1
                cmp.w   d1,d0
                bne.s   loc_E7250
                move.l  a5,-(sp)
                move.l  a2,-(sp)
                jsr     PlayerCollisionWithGameObj(pc)
                nop
                addq.l  #8,sp
                tst.w   d0
                beq.s   loc_E7250
                moveq   #1,d0
                bra.s   loc_E725E
; ---------------------------------------------------------------------------

loc_E7250:                              ; CODE XREF: Collision_ToxicCavesDoor+6E↑j
                                        ; Collision_ToxicCavesDoor+A4↑j ...
                addq.w  #1,d6

loc_E7252:                              ; CODE XREF: Collision_ToxicCavesDoor+4E↑j
                cmp.w   ($FF5688).l,d6
                blt.w   loc_E7198
                moveq   #0,d0

loc_E725E:                              ; CODE XREF: Collision_ToxicCavesDoor+108↑j
                movem.l var_30(a6),d2-d6/a2-a5
                unlk    a6
                rts
; End of function Collision_ToxicCavesDoor


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

PlayerCollisionWithGameObj:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+526↑p
                                        ; Collision_ToxicCavesDoor+FA↑p

var_28          = -$28
var_E           = -$E
var_C           = -$C
var_A           = -$A
var_8           = -8
var_6           = -6
var_2           = -2
arg_0           =  8
arg_4           =  $C

                link    a6,#-$10
                movem.l d2-d3/a2-a5,-(sp)
                movea.l arg_0(a6),a3
                movea.l arg_4(a6),a4
                tst.b   8(a3)
                bne.w   loc_E7380
                tst.b   9(a3)
                bne.w   loc_E737A
                move.w  $20(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_E729A
                movea.l #word_C31A6,a2
                bra.s   loc_E72A0
; ---------------------------------------------------------------------------

loc_E729A:                              ; CODE XREF: PlayerCollisionWithGameObj+28↑j
                movea.l #off_C318E,a2

loc_E72A0:                              ; CODE XREF: PlayerCollisionWithGameObj+30↑j
                clr.w   d2
                lea     var_6(a6),a5

loc_E72A6:                              ; CODE XREF: PlayerCollisionWithGameObj+10C↓j
                move.w  (a2),d0
                add.w   $12(a3),d0
                move.w  d0,var_E(a6)
                move.w  2(a2),d0
                add.w   $14(a3),d0
                move.w  d0,var_C(a6)
                move.w  4(a2),d0
                add.w   $12(a3),d0
                move.w  d0,var_A(a6)
                move.w  6(a2),d0
                add.w   $14(a3),d0
                move.w  d0,var_8(a6)
                clr.w   (a5)
                pea     var_2(a6)
                move.l  a4,-(sp)
                pea     var_E(a6)
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                move.l  d0,d3
                beq.s   loc_E7356
                move.w  $20(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_E7322
                move.w  $E(a4),d0
                ext.l   d0
                move.w  $12(a3),d1
                ext.l   d1
                subi.l  #$14,d1
                cmp.l   d1,d0
                blt.s   loc_E7338

loc_E730E:                              ; CODE XREF: PlayerCollisionWithGameObj+CE↓j
                move.l  d3,-(sp)
                pea     var_E(a6)
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp
                bra.s   loc_E7352
; ---------------------------------------------------------------------------

loc_E7322:                              ; CODE XREF: PlayerCollisionWithGameObj+8E↑j
                move.w  $E(a4),d0
                ext.l   d0
                move.w  $12(a3),d1
                ext.l   d1
                addi.l  #$14,d1
                cmp.l   d1,d0
                ble.s   loc_E730E

loc_E7338:                              ; CODE XREF: PlayerCollisionWithGameObj+A4↑j
                pea     (5).w
                pea     ($2B).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,9(a3)

loc_E7352:                              ; CODE XREF: PlayerCollisionWithGameObj+B8↑j
                                        ; PlayerCollisionWithGameObj+110↓j
                moveq   #1,d0
                bra.s   loc_E7382
; ---------------------------------------------------------------------------

loc_E7356:                              ; CODE XREF: PlayerCollisionWithGameObj+84↑j
                move.w  $20(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_E7368
                movea.l #word_C31B2,a2
                bra.s   loc_E736E
; ---------------------------------------------------------------------------

loc_E7368:                              ; CODE XREF: PlayerCollisionWithGameObj+F6↑j
                movea.l #word_C319A,a2

loc_E736E:                              ; CODE XREF: PlayerCollisionWithGameObj+FE↑j
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_E72A6
                bra.s   loc_E7352
; ---------------------------------------------------------------------------

loc_E737A:                              ; CODE XREF: PlayerCollisionWithGameObj+1C↑j
                move.w  #$1E,$C(a3)

loc_E7380:                              ; CODE XREF: PlayerCollisionWithGameObj+14↑j
                moveq   #0,d0

loc_E7382:                              ; CODE XREF: PlayerCollisionWithGameObj+EC↑j
                movem.l var_28(a6),d2-d3/a2-a5
                unlk    a6
                rts
; End of function PlayerCollisionWithGameObj


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

RunPlayerCollisionOnMultiTileSprite:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+934↑p
                                        ; RunPlayerCollision_ToxicCaves+956↑p ...

var_40          = -$40
var_1A          = -$1A
var_E           = -$E
var_C           = -$C
var_A           = -$A
var_8           = -8
var_6           = -6
var_2           = -2
arg_0           =  8
arg_4           =  $C
arg_8           =  $10
arg_C           =  $14
arg_12          =  $1A

                link    a6,#-$1C
                if REGION_EU_CODE
                movem.l d2-d4/a2-a5,-(a7)
                move.l  $14(a6),d4
                else
                movem.l d2-d6/a2-a5,-(sp)
                move.l  arg_C(a6),d6
                endc
                movea.l arg_0(a6),a2
                movea.l arg_4(a6),a5
                move.w  #$7FFF,d3
                moveq   #0,d0
                movea.l d0,a4
                clr.w   d2
                bra.w   loc_E746E
; ---------------------------------------------------------------------------

loc_E73AE:                              ; CODE XREF: RunPlayerCollisionOnMultiTileSprite+E4↓j
                move.w  d2,d0
                ext.l   d0
                lsl.l   #2,d0
                add.l   arg_8(a6),d0
                movea.l d0,a0
                movea.l (a0),a3
                movea.l (a2),a0
                move.w  $22(a0),d0
                andi.w  #$4000,d0
                beq.s   loc_E73FC
                movea.l (a2),a0
                move.w  8(a0),d0
                sub.w   4(a3),d0
                move.w  d0,var_E(a6)
                movea.l (a2),a0
                move.w  $A(a0),d0
                add.w   6(a3),d0
                move.w  d0,var_C(a6)
                movea.l (a2),a0
                move.w  8(a0),d0
                sub.w   (a3),d0
                move.w  d0,var_A(a6)
                movea.l (a2),a0
                move.w  $A(a0),d0
                add.w   2(a3),d0
                bra.s   loc_E742E
; ---------------------------------------------------------------------------

loc_E73FC:                              ; CODE XREF: RunPlayerCollisionOnMultiTileSprite+3A↑j
                movea.l (a2),a0
                move.w  8(a0),d0
                add.w   (a3),d0
                move.w  d0,var_E(a6)
                movea.l (a2),a0
                move.w  $A(a0),d0
                add.w   2(a3),d0
                move.w  d0,var_C(a6)
                movea.l (a2),a0
                move.w  8(a0),d0
                add.w   4(a3),d0
                move.w  d0,var_A(a6)
                movea.l (a2),a0
                move.w  $A(a0),d0
                add.w   6(a3),d0

loc_E742E:                              ; CODE XREF: RunPlayerCollisionOnMultiTileSprite+6E↑j
                move.w  d0,var_8(a6)
                clr.w   var_6(a6)
                pea     var_2(a6)
                move.l  a5,-(sp)
                pea     var_E(a6)
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                if REGION_EU_CODE
                tst.l   d0
                else
                move.l  d0,d4
                endc
                beq.s   loc_E746C
                cmp.w   var_2(a6),d3
                ble.s   loc_E746C
                move.w  var_2(a6),d3
                if REGION_EU_CODE
                else
                move.l  d4,d5
                endc
                lea     var_E(a6),a0
                lea     var_1A(a6),a1
                move.l  (a0)+,(a1)+
                move.l  (a0)+,(a1)+
                move.l  (a0)+,(a1)+
                lea     var_1A(a6),a4

loc_E746C:                              ; CODE XREF: RunPlayerCollisionOnMultiTileSprite+C0↑j
                                        ; RunPlayerCollisionOnMultiTileSprite+C6↑j
                addq.w  #1,d2

loc_E746E:                              ; CODE XREF: RunPlayerCollisionOnMultiTileSprite+1E↑j
                if REGION_EU_CODE
                cmp.w   d4,d2
                else
                cmp.w   d6,d2
                endc
                blt.w   loc_E73AE
                move.l  a4,d0
                beq.s   loc_E74CC
                if REGION_EU_CODE
                pea     ($1).w
                else
                move.l  d5,-(sp)
                endc
                move.l  a4,-(sp)
                move.l  a5,-(sp)
                jsr     PlayerCollisionTest
                tst.w   arg_12(a6)
                bne.s   loc_E7490
                pea     (off_C).w
                bra.s   loc_E7494
; ---------------------------------------------------------------------------

loc_E7490:                              ; CODE XREF: RunPlayerCollisionOnMultiTileSprite+FC↑j
                pea     (off_8).w

loc_E7494:                              ; CODE XREF: RunPlayerCollisionOnMultiTileSprite+102↑j
                jsr     Player_ApplyFlipperForce
                pea     (off_34).w
                jsr     Level_TriggerOSDMessage
                lea     $14(sp),sp
                tst.b   $A(a2)
                bne.s   loc_E74C4
                move.b  #3,$A(a2)
                pea     ($12).w
                pea     (3).w
                jsr     VDP_Palette_LoadIntoSlot
                addq.l  #8,sp

loc_E74C4:                              ; CODE XREF: RunPlayerCollisionOnMultiTileSprite+120↑j
                addq.w  #1,$C(a2)
                moveq   #1,d0
                bra.s   loc_E74CE
; ---------------------------------------------------------------------------

loc_E74CC:                              ; CODE XREF: RunPlayerCollisionOnMultiTileSprite+EA↑j
                moveq   #0,d0

loc_E74CE:                              ; CODE XREF: RunPlayerCollisionOnMultiTileSprite+13E↑j
                if REGION_EU_CODE
                movem.l -$38(a6),d2-d4/a2-a5
                else
                movem.l var_40(a6),d2-d6/a2-a5
                endc
                unlk    a6
                rts
; End of function RunPlayerCollisionOnMultiTileSprite


; =============== S U B R O U T I N E =======================================


sub_E74D8:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+3BC↑p

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a1
                tst.b   ($FF9980).l
                beq.s   loc_E750A
                clr.w   d1
                move.w  d1,d0
                lsl.w   #2,d0
                movea.l #word_C323E,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2

loc_E74F8:                              ; CODE XREF: sub_E74D8+30↓j
                move.l  (a2)+,d0
                cmp.l   a1,d0
                bne.s   loc_E7502
                moveq   #1,d0
                bra.s   loc_E750C
; ---------------------------------------------------------------------------

loc_E7502:                              ; CODE XREF: sub_E74D8+24↑j
                addq.w  #1,d1
                cmpi.w  #8,d1
                blt.s   loc_E74F8

loc_E750A:                              ; CODE XREF: sub_E74D8+C↑j
                moveq   #0,d0

loc_E750C:                              ; CODE XREF: sub_E74D8+28↑j
                movea.l (sp)+,a2
                rts
; End of function sub_E74D8


; =============== S U B R O U T I N E =======================================


sub_E7510:                              ; CODE XREF: RunPlayerCollision_ToxicCaves+482↑p

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a1
                tst.b   ($FF9980).l
                beq.s   loc_E7542
                clr.w   d1
                move.w  d1,d0
                lsl.w   #2,d0
                movea.l #word_C325E,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2

loc_E7530:                              ; CODE XREF: sub_E7510+30↓j
                move.l  (a2)+,d0
                cmp.l   a1,d0
                bne.s   loc_E753A
                moveq   #1,d0
                bra.s   loc_E7544
; ---------------------------------------------------------------------------

loc_E753A:                              ; CODE XREF: sub_E7510+24↑j
                addq.w  #1,d1
                cmpi.w  #4,d1
                blt.s   loc_E7530

loc_E7542:                              ; CODE XREF: sub_E7510+C↑j
                moveq   #0,d0

loc_E7544:                              ; CODE XREF: sub_E7510+28↑j
                movea.l (sp)+,a2
                rts
; End of function sub_E7510


; =============== S U B R O U T I N E =======================================


sub_E7548:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+560↓p
                                        ; RunTriggerDetection_ToxicCaves+E74↓p ...

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                pea     (2).w
                pea     (off_20).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #1,8(a2)
                pea     (2).w
                pea     (off_20).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                move.b  #1,$2A(a2)
                movea.l (sp)+,a2
                rts
; End of function sub_E7548
