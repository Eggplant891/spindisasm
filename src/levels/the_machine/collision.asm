; ---------------------------------------------------------------------------
; The Machine: RunPlayerCollision_TheMachine
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

                feature_default REGION_EU_CODE
                feature_default OPT_TM_COLLISION_LOOPS

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

RunPlayerCollision_TheMachine:                              ; CODE XREF: RunPlayerCollisionForCurrentLevel+3E↑p

var_3C          = -$3C
var_14          = -$14
var_12          = -$12
var_10          = -$10
var_E           = -$E
var_8           = -8
var_6           = -6
var_4           = -4
arg_0           =  8

                link    a6,#-$14
                movem.l d2-d7/a2-a5,-(sp)
                movea.l arg_0(a6),a4
                move.w  $26(a4),d0
                addi.w  #-$C,d0
                move.w  d0,var_14(a6)
                move.w  $28(a4),d0
                addi.w  #-$C,d0
                move.w  d0,var_12(a6)
                move.w  $26(a4),d0
                addi.w  #$C,d0
                move.w  d0,var_10(a6)
                move.w  $28(a4),d0
                addi.w  #$C,d0
                move.w  d0,var_E(a6)
                move.w  $26(a4),d0
                if REGION_EU_CODE
                andi.l  #$7FF,d0
                tst.l   d0
                bge.s   loc_F14A6
                else
                ext.l   d0
                bge.s   loc_F14A6
                endc
                moveq   #$7F,d1
                add.l   d1,d0

loc_F14A6:                              ; CODE XREF: RunPlayerCollision_TheMachine+42↑j
                asr.l   #7,d0
                move.l  d0,-(sp)
                move.w  $28(a4),d0
                if REGION_EU_CODE
                andi.l  #$7FF,d0
                tst.l   d0
                bge.s   loc_F14B6
                else
                ext.l   d0
                bge.s   loc_F14B6
                endc
                moveq   #$7F,d1
                add.l   d1,d0

loc_F14B6:                              ; CODE XREF: RunPlayerCollision_TheMachine+52↑j
                asr.l   #7,d0
                lsl.w   #4,d0
                add.l   (sp)+,d0
                add.w   d0,d0
                movea.l #rom_level_data_collision_tile_objects_the_machine,a0
                move.w  (a0,d0.w),d2
                move.w  d2,d0
                add.w   d0,d0
                movea.l #rom_level_data_collision_tile_objects_the_machine,a0
                move.w  (a0,d0.w),d7
                clr.w   d6
                movea.l #$FF02C0,a5
                move.w  d2,d0
                add.w   d6,d0
                add.w   d0,d0
                movea.l #word_C5B9E,a0
                lea     (a0,d0.w),a0
                move.l  a0,var_4(a6)
                bra.w   loc_F1CD8
; ---------------------------------------------------------------------------

loc_F14F6:                              ; CODE XREF: RunPlayerCollision_TheMachine+87C↓j
                if OPT_TM_COLLISION_LOOPS
                jmp     RunPlayerCollision_TheMachine_Loop1_Opt ; tile list loop up to the box test (src/opt/opt_end.asm)
                dc.w    $FFFF
                else
                movea.l var_4(a6),a0
                addq.l  #2,var_4(a6)
                endc
                move.w  (a0),d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a3
                movea.l $1C(a3),a2
                move.l  a2,d0
                beq.w   loc_F1CD6
                move.w  (a2),d2
                add.w   $12(a3),d2
                move.w  2(a2),d3
                add.w   $14(a3),d3
                move.w  4(a2),d5
                add.w   $12(a3),d5
                move.w  6(a2),d4
                add.w   $14(a3),d4
                cmp.w   d5,d2
                ble.s   loc_F1546
                move.w  d2,d0
                bra.s   loc_F1548
; ---------------------------------------------------------------------------

loc_F1546:                              ; CODE XREF: RunPlayerCollision_TheMachine+E2↑j
                move.w  d5,d0

loc_F1548:                              ; CODE XREF: RunPlayerCollision_TheMachine+E6↑j
                ext.l   d0
                move.w  var_14(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_F1CD6
                cmp.w   d5,d2
                bge.s   loc_F155E
                move.w  d2,d0
                bra.s   loc_F1560
; ---------------------------------------------------------------------------

loc_F155E:                              ; CODE XREF: RunPlayerCollision_TheMachine+FA↑j
                move.w  d5,d0

loc_F1560:                              ; CODE XREF: RunPlayerCollision_TheMachine+FE↑j
                ext.l   d0
                move.w  var_10(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_F1CD6
                cmp.w   d4,d3
                ble.s   loc_F1576
                move.w  d3,d0
                bra.s   loc_F1578
; ---------------------------------------------------------------------------

loc_F1576:                              ; CODE XREF: RunPlayerCollision_TheMachine+112↑j
                move.w  d4,d0

loc_F1578:                              ; CODE XREF: RunPlayerCollision_TheMachine+116↑j
                ext.l   d0
                move.w  var_12(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_F1CD6
                cmp.w   d4,d3
                bge.s   loc_F158E
                move.w  d3,d0
                bra.s   loc_F1590
; ---------------------------------------------------------------------------

loc_F158E:                              ; CODE XREF: RunPlayerCollision_TheMachine+12A↑j
                move.w  d4,d0

loc_F1590:                              ; CODE XREF: RunPlayerCollision_TheMachine+12E↑j
                ext.l   d0
                move.w  var_E(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_F1CD6
RunPlayerCollision_TheMachine_Hit1:                     ; a box overlaps (OPT_TM_COLLISION_LOOPS)
                move.b  $E(a3),d0
                ext.w   d0
                ext.l   d0
                moveq   #$21,d1 ; '!'
                cmp.w   d1,d0
                beq.s   loc_F15E8
                moveq   #9,d1
                cmp.w   d1,d0
                beq.w   loc_F1664
                moveq   #2,d1
                cmp.w   d1,d0
                beq.w   loc_F1744
                moveq   #$E,d1
                cmp.w   d1,d0
                beq.w   loc_F1756
                moveq   #$19,d1
                cmp.w   d1,d0
                beq.w   loc_F17DC
                moveq   #$17,d1
                cmp.w   d1,d0
                beq.w   loc_F19BE
                moveq   #$A,d1
                cmp.w   d1,d0
                beq.w   loc_F1C7E
                moveq   #6,d1
                cmp.w   d1,d0
                beq.w   loc_F1C9E
                bra.w   loc_F1CD6
; ---------------------------------------------------------------------------

loc_F15E8:                              ; CODE XREF: RunPlayerCollision_TheMachine+14C↑j
                movea.l #dword_C5B90,a2
                move.w  (a2),d0
                add.w   $12(a3),d0
                move.w  d0,($FF02B8).l
                move.w  2(a2),d0
                add.w   $14(a3),d0
                move.w  d0,($FF02BA).l
                move.w  4(a2),d0
                add.w   $12(a3),d0
                move.w  d0,($FF02BC).l
                move.w  6(a2),d0
                add.w   $14(a3),d0
                move.w  d0,($FF02BE).l
                clr.w   (a5)
                pea     var_8(a6)
                move.l  a4,-(sp)
                pea     ($FF02B8).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                move.l  d0,d3
                beq.w   loc_F1CD6
                tst.b   9(a3)
                bne.w   loc_F1CBE

loc_F164A:                              ; CODE XREF: RunPlayerCollision_TheMachine+37A↓j
                move.l  d3,-(sp)
                pea     ($FF02B8).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp

loc_F165E:                              ; CODE XREF: RunPlayerCollision_TheMachine+2E2↓j
                                        ; RunPlayerCollision_TheMachine+55C↓j ...
                moveq   #1,d0
                bra.w   loc_F254A
; ---------------------------------------------------------------------------

loc_F1664:                              ; CODE XREF: RunPlayerCollision_TheMachine+152↑j
                tst.b   8(a3)
                beq.w   loc_F1CD6
                move.w  $20(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_F167E
                movea.l #off_C5B54,a2
                bra.s   loc_F1684
; ---------------------------------------------------------------------------

loc_F167E:                              ; CODE XREF: RunPlayerCollision_TheMachine+216↑j
                movea.l #off_C5B48,a2

loc_F1684:                              ; CODE XREF: RunPlayerCollision_TheMachine+21E↑j
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   (a2),d0
                move.w  d0,($FF02B8).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   2(a2),d0
                move.w  d0,($FF02BA).l
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   4(a2),d0
                move.w  d0,($FF02BC).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   6(a2),d0
                move.w  d0,($FF02BE).l
                move.w  8(a2),(a5)
                pea     var_8(a6)
                move.l  a4,-(sp)
                pea     ($FF02B8).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                move.l  d0,d3
                beq.w   loc_F1CD6
                move.l  d3,-(sp)
                pea     ($FF02B8).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                pea     (3).w
                jsr     Player_ApplyFlipperForce
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $14(a3),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0BA4).l
                jsr     AnimObj_InitialiseInstance
                clr.b   8(a3)
                pea     (2).w
                pea     (6).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $30(sp),sp
                pea     ($D).w

loc_F1738:                              ; CODE XREF: RunPlayerCollision_TheMachine+680↓j
                                        ; RunPlayerCollision_TheMachine+744↓j ...
                jsr     Level_TriggerOSDMessage

loc_F173E:                              ; CODE XREF: RunPlayerCollision_TheMachine+2F6↓j
                                        ; RunPlayerCollision_TheMachine+85C↓j
                addq.l  #4,sp
                bra.w   loc_F165E
; ---------------------------------------------------------------------------

loc_F1744:                              ; CODE XREF: RunPlayerCollision_TheMachine+15A↑j
                tst.b   8(a3)
                beq.w   loc_F1CD6
                move.l  a3,-(sp)
                jsr     Level_BeginTransitionToMultiballStage
                bra.s   loc_F173E
; ---------------------------------------------------------------------------

loc_F1756:                              ; CODE XREF: RunPlayerCollision_TheMachine+162↑j
                tst.b   9(a3)
                bne.s   loc_F1764
                movea.l #dword_C5B0C,a2
                bra.s   loc_F177A
; ---------------------------------------------------------------------------

loc_F1764:                              ; CODE XREF: RunPlayerCollision_TheMachine+2FC↑j
                cmpi.b  #1,9(a3)
                bne.s   loc_F1774
                movea.l #off_C5B18,a2
                bra.s   loc_F177A
; ---------------------------------------------------------------------------

loc_F1774:                              ; CODE XREF: RunPlayerCollision_TheMachine+30C↑j
                movea.l #dword_C5B24,a2

loc_F177A:                              ; CODE XREF: RunPlayerCollision_TheMachine+304↑j
                                        ; RunPlayerCollision_TheMachine+314↑j
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   (a2),d0
                move.w  d0,($FF02B8).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   2(a2),d0
                move.w  d0,($FF02BA).l
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   4(a2),d0
                move.w  d0,($FF02BC).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   6(a2),d0
                move.w  d0,($FF02BE).l
                move.w  8(a2),(a5)
                pea     var_8(a6)
                move.l  a4,-(sp)
                pea     ($FF02B8).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                move.l  d0,d3
                beq.w   loc_F1CD6
                bra.w   loc_F164A
; ---------------------------------------------------------------------------

loc_F17DC:                              ; CODE XREF: RunPlayerCollision_TheMachine+16A↑j
                tst.b   8(a3)
                bne.w   loc_F1CD6
                movea.l #off_C5B00,a2
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   (a2),d0
                move.w  d0,($FF02B8).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   2(a2),d0
                move.w  d0,($FF02BA).l
                move.w  4(a2),($FF02BC).l
                move.w  8(a2),(a5)
                pea     var_8(a6)
                move.l  a4,-(sp)
                pea     ($FF02B8).l
                jsr     Collision_RadialTest
                lea     $C(sp),sp
                tst.l   d0
                beq.w   loc_F1CD6
                move.l  a3,d0
                subi.l  #$FF8A7E,d0
                moveq   #$22,d1 ; '"'
                jsr     Math_Divide
                move.w  d0,d2
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.s   loc_F18B0
                add.l   d0,d0
                move.w  off_F1854(pc,d0.l),d0
                jmp     off_F1854(pc,d0.w)
; ---------------------------------------------------------------------------
off_F1854:      dc.w loc_F185C-*        ; DATA XREF: RunPlayerCollision_TheMachine+3EE↑r
                                        ; RunPlayerCollision_TheMachine:off_F1854↓o ...
                dc.w loc_F1890-off_F1854
                dc.w loc_F189A-off_F1854
                dc.w loc_F18A4-off_F1854
; ---------------------------------------------------------------------------

loc_F185C:                              ; DATA XREF: RunPlayerCollision_TheMachine:off_F1854↑o
                movea.l (a3),a0
                move.w  $A(a0),d0
                ext.l   d0
                subi.l  #$5A,d0 ; 'Z'
                move.w  $28(a4),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.s   loc_F1886
                movea.l (a3),a0
                cmpi.b  #4,$2F(a0)

loc_F187C:                              ; CODE XREF: RunPlayerCollision_TheMachine+430↓j
                                        ; RunPlayerCollision_TheMachine+43A↓j
                beq.s   loc_F1882
                moveq   #0,d0
                bra.s   loc_F18AC
; ---------------------------------------------------------------------------

loc_F1882:                              ; CODE XREF: RunPlayerCollision_TheMachine:loc_F187C↑j
                moveq   #1,d0
                bra.s   loc_F18AC
; ---------------------------------------------------------------------------

loc_F1886:                              ; CODE XREF: RunPlayerCollision_TheMachine+414↑j
                movea.l (a3),a0
                cmpi.b  #6,$2F(a0)
                bra.s   loc_F187C
; ---------------------------------------------------------------------------

loc_F1890:                              ; DATA XREF: RunPlayerCollision_TheMachine+3F8↑o
                movea.l (a3),a0
                cmpi.b  #1,$2F(a0)
                bra.s   loc_F187C
; ---------------------------------------------------------------------------

loc_F189A:                              ; DATA XREF: RunPlayerCollision_TheMachine+3FA↑o
                moveq   #0,d0
                move.b  ($FF40BD).l,d0
                bra.s   loc_F18AC
; ---------------------------------------------------------------------------

loc_F18A4:                              ; DATA XREF: RunPlayerCollision_TheMachine+3FC↑o
                moveq   #0,d0
                move.b  ($FF40BE).l,d0

loc_F18AC:                              ; CODE XREF: RunPlayerCollision_TheMachine+422↑j
                                        ; RunPlayerCollision_TheMachine+426↑j ...
                move.w  d0,var_6(a6)

loc_F18B0:                              ; CODE XREF: RunPlayerCollision_TheMachine+3EA↑j
                tst.w   var_6(a6)
                beq.w   loc_F1980
                move.b  #4,$C(a4)
                clr.l   $1E(a4)
                clr.l   $22(a4)
                movea.l (a3),a0
                move.w  $A(a0),d0
                addi.w  #-$38,d0
                move.l  d0,-(sp)
                movea.l (a3),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.b  #1,8(a3)
                pea     ($1E).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp
                movea.l (a3),a0
                move.b  $2F(a0),d0
                movea.l (a3),a0
                move.b  d0,$31(a0)
                clr.b   ($FF40BD).l
                clr.b   ($FF40BE).l
                movea.l #$FF8A3A,a2
                tst.w   d2
                bne.s   loc_F1950
                tst.b   8(a2)
                beq.s   loc_F1950
                clr.b   8(a2)
                pea     (2).w
                pea     (6).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                tst.l   4(a2)
                beq.s   loc_F1950
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)
                clr.l   4(a2)

loc_F1950:                              ; CODE XREF: RunPlayerCollision_TheMachine+4BE↑j
                                        ; RunPlayerCollision_TheMachine+4C4↑j ...
                tst.b   ($FF83E2).l
                bne.s   loc_F195C
                tst.w   d2
                beq.s   loc_F196A

loc_F195C:                              ; CODE XREF: RunPlayerCollision_TheMachine+4F8↑j
                tst.b   ($FF8404).l
                bne.s   loc_F1976
                cmpi.w  #1,d2
                bne.s   loc_F1976

loc_F196A:                              ; CODE XREF: RunPlayerCollision_TheMachine+4FC↑j
                move.b  #1,($FFF204).l
                bra.w   loc_F2548
; ---------------------------------------------------------------------------

loc_F1976:                              ; CODE XREF: RunPlayerCollision_TheMachine+504↑j
                                        ; RunPlayerCollision_TheMachine+50A↑j
                ori.b   #2,$C(a4)
                bra.w   loc_F2548
; ---------------------------------------------------------------------------

loc_F1980:                              ; CODE XREF: RunPlayerCollision_TheMachine+456↑j
                pea     (3).w
                pea     ($FF02B8).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                pea     (unk_2CCC).w
                move.l  $1E(a4),-(sp)
                jsr     Math_FixedMul32x16
                move.l  d0,$1E(a4)
                pea     (unk_2CCC).w
                move.l  $22(a4),-(sp)
                jsr     Math_FixedMul32x16
                lea     $1C(sp),sp

loc_F19B6:                              ; CODE XREF: RunPlayerCollision_TheMachine+B0C↓j
                                        ; RunPlayerCollision_TheMachine+BB0↓j
                move.l  d0,$22(a4)
                bra.w   loc_F165E
; ---------------------------------------------------------------------------

loc_F19BE:                              ; CODE XREF: RunPlayerCollision_TheMachine+172↑j
                tst.b   8(a3)
                beq.w   loc_F1CD6
                cmpi.w  #2,$10(a3)
                bne.s   loc_F19E2
                pea     (off_4).w
                pea     (off_2C).w

loc_F19D6:                              ; CODE XREF: RunPlayerCollision_TheMachine+83C↓j
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                bra.w   loc_F165E
; ---------------------------------------------------------------------------

loc_F19E2:                              ; CODE XREF: RunPlayerCollision_TheMachine+56E↑j
                movea.l #dword_C5ADC,a2
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   (a2),d0
                move.w  d0,($FF02B8).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   2(a2),d0
                move.w  d0,($FF02BA).l
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   4(a2),d0
                move.w  d0,($FF02BC).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   6(a2),d0
                move.w  d0,($FF02BE).l
                clr.w   (a5)
                pea     var_8(a6)
                move.l  a4,-(sp)
                pea     ($FF02B8).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                move.l  d0,d3
                beq.w   loc_F1CD6
                move.l  d3,-(sp)
                pea     ($FF02B8).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                pea     (unk_71C).w
                pea     ($FFFFF8E4).w
                jsr     Util_RandomInRange
                add.w   d0,$2E(a4)
                cmpi.w  #1,$10(a3)
                bne.s   loc_F1A84
                tst.b   ($FF8426).l
                bne.s   loc_F1A84
                tst.b   ($FF848C).l
                bne.s   loc_F1A84
                pea     (6).w
                bra.s   loc_F1A88
; ---------------------------------------------------------------------------

loc_F1A84:                              ; CODE XREF: RunPlayerCollision_TheMachine+60E↑j
                                        ; RunPlayerCollision_TheMachine+616↑j ...
                pea     (off_C).w

loc_F1A88:                              ; CODE XREF: RunPlayerCollision_TheMachine+624↑j
                jsr     Player_ApplyFlipperForce
                pea     (off_4).w
                pea     (off_2C).w
                jsr     SetPlayerAnimation
                lea     $20(sp),sp
                tst.b   $A(a3)
                bne.w   loc_F165E
                tst.w   $10(a3)
                bne.w   loc_F165E
                move.b  #1,$A(a3)
                cmpi.w  #$2E0,$12(a3)
                bge.w   loc_F1BB4
                cmpi.w  #$358,$14(a3)
                ble.w   loc_F1B8E
                addq.b  #1,($FF5752).l
                cmpi.b  #3,($FF5752).l
                bge.s   loc_F1AE2
                pea     (3).w
                bra.w   loc_F1738
; ---------------------------------------------------------------------------

loc_F1AE2:                              ; CODE XREF: RunPlayerCollision_TheMachine+67A↑j
                movea.l #$FF8A7E,a2
                movea.l #$FF8B06,a3
                movea.l (a2),a0
                cmpi.b  #8,$30(a0)
                bne.s   loc_F1B32
                movea.l (a2),a0
                move.b  #6,$30(a0)
                pea     (2).w
                movea.l (a2),a0
                move.b  $30(a0),d0
                addi.b  #$1D,d0
                move.l  d0,-(sp)
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     ($A).w
                pea     ($13).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                pea     (off_4).w
                bra.s   loc_F1B7C
; ---------------------------------------------------------------------------

loc_F1B32:                              ; CODE XREF: RunPlayerCollision_TheMachine+698↑j
                tst.b   ($FF83E2).l
                bne.s   loc_F1B78
                movea.l (a2),a0
                move.b  #8,$30(a0)
                movea.l (a2),a0
                move.b  $2F(a0),d0
                movea.l (a3),a0
                move.b  d0,$2F(a0)
                pea     ($5A).w
                pea     ($12).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     ($5A).w
                pea     (off_14).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                pea     (5).w
                bra.s   loc_F1B7C
; ---------------------------------------------------------------------------

loc_F1B78:                              ; CODE XREF: RunPlayerCollision_TheMachine+6DA↑j
                pea     (6).w

loc_F1B7C:                              ; CODE XREF: RunPlayerCollision_TheMachine+6D2↑j
                                        ; RunPlayerCollision_TheMachine+718↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                clr.b   ($FF5752).l
                bra.w   loc_F1C74
; ---------------------------------------------------------------------------

loc_F1B8E:                              ; CODE XREF: RunPlayerCollision_TheMachine+668↑j
                movea.l #$FF8770,a2
                tst.w   $10(a2)
                beq.s   loc_F1BA6
                clr.w   $10(a2)
                pea     ($26).w
                bra.w   loc_F1738
; ---------------------------------------------------------------------------

loc_F1BA6:                              ; CODE XREF: RunPlayerCollision_TheMachine+73A↑j
                move.w  #2,$10(a2)
                pea     ($27).w
                bra.w   loc_F1738
; ---------------------------------------------------------------------------

loc_F1BB4:                              ; CODE XREF: RunPlayerCollision_TheMachine+65E↑j
                addq.b  #1,($FF5751).l
                cmpi.b  #3,($FF5751).l
                bge.s   loc_F1BCC
                pea     ($33).w
                bra.w   loc_F1738
; ---------------------------------------------------------------------------

loc_F1BCC:                              ; CODE XREF: RunPlayerCollision_TheMachine+764↑j
                movea.l #$FF8AA0,a2
                movea.l #$FF8B28,a3
                movea.l (a2),a0
                cmpi.b  #8,$30(a0)
                bne.s   loc_F1C1C
                movea.l (a2),a0
                move.b  #1,$30(a0)
                pea     (2).w
                movea.l (a2),a0
                move.b  $30(a0),d0
                addi.b  #$1D,d0
                move.l  d0,-(sp)
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (off_8).w
                pea     ($12).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                pea     (7).w
                bra.s   loc_F1C66
; ---------------------------------------------------------------------------

loc_F1C1C:                              ; CODE XREF: RunPlayerCollision_TheMachine+782↑j
                tst.b   ($FF8404).l
                bne.s   loc_F1C62
                movea.l (a2),a0
                move.b  #8,$30(a0)
                movea.l (a2),a0
                move.b  $2F(a0),d0
                movea.l (a3),a0
                move.b  d0,$2F(a0)
                pea     ($5A).w
                pea     ($12).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     ($5A).w
                pea     (off_14).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                pea     (off_8).w
                bra.s   loc_F1C66
; ---------------------------------------------------------------------------

loc_F1C62:                              ; CODE XREF: RunPlayerCollision_TheMachine+7C4↑j
                pea     (6).w

loc_F1C66:                              ; CODE XREF: RunPlayerCollision_TheMachine+7BC↑j
                                        ; RunPlayerCollision_TheMachine+802↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                clr.b   ($FF5751).l

loc_F1C74:                              ; CODE XREF: RunPlayerCollision_TheMachine+72C↑j
                addq.w  #1,($FFF1FC).l
                bra.w   loc_F165E
; ---------------------------------------------------------------------------

loc_F1C7E:                              ; CODE XREF: RunPlayerCollision_TheMachine+17A↑j
                move.b  #1,8(a3)
                clr.l   $1E(a4)
                clr.l   $22(a4)
                move.b  #6,$C(a4)
                pea     (2).w
                pea     ($17).w
                bra.w   loc_F19D6
; ---------------------------------------------------------------------------

loc_F1C9E:                              ; CODE XREF: RunPlayerCollision_TheMachine+182↑j
                tst.b   8(a3)
                bne.s   loc_F1CD6
                move.b  #1,8(a3)
                movea.l (a3),a0
                ori.w   #$8000,$22(a0)
                move.l  a3,-(sp)
                jsr     Trigger_OnEmeraldCollected
                bra.w   loc_F173E
; ---------------------------------------------------------------------------

loc_F1CBE:                              ; CODE XREF: RunPlayerCollision_TheMachine+1E8↑j
                pea     (2).w
                pea     ($2E).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                move.w  #$1E,($FFF1EA).l

loc_F1CD6:                              ; CODE XREF: RunPlayerCollision_TheMachine+BE↑j
                                        ; RunPlayerCollision_TheMachine+F4↑j ...
                addq.w  #1,d6

loc_F1CD8:                              ; CODE XREF: RunPlayerCollision_TheMachine+94↑j
                cmp.w   d7,d6
                blt.w   loc_F14F6
RunPlayerCollision_TheMachine_Loop1Done:                ; (OPT_TM_COLLISION_LOOPS)
                clr.w   d6
                bra.w   loc_F253E
; ---------------------------------------------------------------------------

loc_F1CE4:                              ; CODE XREF: RunPlayerCollision_TheMachine+10E6↓j
                if OPT_TM_COLLISION_LOOPS
                jmp     RunPlayerCollision_TheMachine_Loop2_Opt ; $FFF10C list loop up to the box test (src/opt/opt_end.asm)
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
                movea.l a0,a3
                movea.l $1C(a3),a2
                move.l  a2,d0
                beq.w   loc_F253C
                tst.b   8(a3)
                beq.w   loc_F253C
                movea.l (a3),a0
                move.w  8(a0),d2
                add.w   (a2),d2
                movea.l (a3),a0
                move.w  $A(a0),d3
                add.w   2(a2),d3
                movea.l (a3),a0
                move.w  8(a0),d5
                add.w   4(a2),d5
                movea.l (a3),a0
                move.w  $A(a0),d4
                add.w   6(a2),d4
                cmp.w   d5,d2
                ble.s   loc_F1D48
                move.w  d2,d0
                bra.s   loc_F1D4A
; ---------------------------------------------------------------------------

loc_F1D48:                              ; CODE XREF: RunPlayerCollision_TheMachine+8E4↑j
                move.w  d5,d0

loc_F1D4A:                              ; CODE XREF: RunPlayerCollision_TheMachine+8E8↑j
                ext.l   d0
                move.w  var_14(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_F253C
                cmp.w   d5,d2
                bge.s   loc_F1D60
                move.w  d2,d0
                bra.s   loc_F1D62
; ---------------------------------------------------------------------------

loc_F1D60:                              ; CODE XREF: RunPlayerCollision_TheMachine+8FC↑j
                move.w  d5,d0

loc_F1D62:                              ; CODE XREF: RunPlayerCollision_TheMachine+900↑j
                ext.l   d0
                move.w  var_10(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_F253C
                cmp.w   d4,d3
                ble.s   loc_F1D78
                move.w  d3,d0
                bra.s   loc_F1D7A
; ---------------------------------------------------------------------------

loc_F1D78:                              ; CODE XREF: RunPlayerCollision_TheMachine+914↑j
                move.w  d4,d0

loc_F1D7A:                              ; CODE XREF: RunPlayerCollision_TheMachine+918↑j
                ext.l   d0
                move.w  var_12(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_F253C
                cmp.w   d4,d3
                bge.s   loc_F1D90
                move.w  d3,d0
                bra.s   loc_F1D92
; ---------------------------------------------------------------------------

loc_F1D90:                              ; CODE XREF: RunPlayerCollision_TheMachine+92C↑j
                move.w  d4,d0

loc_F1D92:                              ; CODE XREF: RunPlayerCollision_TheMachine+930↑j
                ext.l   d0
                move.w  var_E(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_F253C
RunPlayerCollision_TheMachine_Hit2:                     ; a box overlaps (OPT_TM_COLLISION_LOOPS)
                move.b  $E(a3),d0
                ext.w   d0
                ext.l   d0
                moveq   #$18,d1
                cmp.w   d1,d0
                beq.s   loc_F1DE2
                moveq   #$15,d1
                cmp.w   d1,d0
                beq.w   loc_F1F82
                moveq   #$1F,d1
                cmp.w   d1,d0
                beq.w   loc_F2026
                moveq   #$20,d1 ; ' '
                cmp.w   d1,d0
                beq.w   loc_F2228
                moveq   #$1E,d1
                cmp.w   d1,d0
                beq.w   loc_F237E
                moveq   #$1C,d1
                cmp.w   d1,d0
                beq.w   loc_F237E
                moveq   #$D,d1
                cmp.w   d1,d0
                beq.w   loc_F237E
                bra.w   loc_F253C
; ---------------------------------------------------------------------------

loc_F1DE2:                              ; CODE XREF: RunPlayerCollision_TheMachine+94E↑j
                tst.b   9(a3)
                bne.w   loc_F253C
                tst.l   $22(a4)
                blt.s   loc_F1DFC
                cmpi.l  #$20000,$22(a4)
                ble.w   loc_F1ED0

loc_F1DFC:                              ; CODE XREF: RunPlayerCollision_TheMachine+990↑j
                movea.l #dword_C5B30,a2
                clr.w   d2
                movea.l #$FF02C0,a5

loc_F1E0A:                              ; CODE XREF: RunPlayerCollision_TheMachine+A6E↓j
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   (a2),d0
                move.w  d0,($FF02B8).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   2(a2),d0
                move.w  d0,($FF02BA).l
                move.w  4(a2),($FF02BC).l
                move.w  8(a2),(a5)
                pea     var_8(a6)
                move.l  a4,-(sp)
                pea     ($FF02B8).l
                jsr     Collision_RadialTest
                lea     $C(sp),sp
                move.l  d0,d3
                beq.s   loc_F1EC0
                move.l  d3,-(sp)
                pea     ($FF02B8).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                clr.l   $1E(a4)
                clr.l   $22(a4)
                move.w  #$507,$C(a4)
                pea     (off_4).w
                pea     ($13).w
                jsr     SetPlayerAnimation
                move.w  ($FF02C0).l,d0
                andi.w  #7,d0
                beq.s   loc_F1E90
                movea.l (a4),a0
                ori.w   #$4000,$22(a0)
                bra.s   loc_F1E98
; ---------------------------------------------------------------------------

loc_F1E90:                              ; CODE XREF: RunPlayerCollision_TheMachine+A26↑j
                movea.l (a4),a0
                andi.w  #$BFFF,$22(a0)

loc_F1E98:                              ; CODE XREF: RunPlayerCollision_TheMachine+A30↑j
                move.w  ($FF02BA).l,d0
                addi.w  #$1C,d0
                move.l  d0,-(sp)
                move.w  ($FF02B8).l,d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                lea     $1C(sp),sp

loc_F1EB6:                              ; CODE XREF: RunPlayerCollision_TheMachine+AF8↓j
                move.b  #1,9(a3)
                bra.w   loc_F165E
; ---------------------------------------------------------------------------

loc_F1EC0:                              ; CODE XREF: RunPlayerCollision_TheMachine+9EE↑j
                movea.l #dword_C5B3C,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_F1E0A

loc_F1ED0:                              ; CODE XREF: RunPlayerCollision_TheMachine+99A↑j
                movea.l #dword_C5AE8,a2
                clr.w   d2
                movea.l #$FF02C0,a5

loc_F1EDE:                              ; CODE XREF: RunPlayerCollision_TheMachine+B1C↓j
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   (a2),d0
                move.w  d0,($FF02B8).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   2(a2),d0
                move.w  d0,($FF02BA).l
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   4(a2),d0
                move.w  d0,($FF02BC).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   6(a2),d0
                move.w  d0,($FF02BE).l
                move.w  8(a2),(a5)
                pea     var_8(a6)
                move.l  a4,-(sp)
                pea     ($FF02B8).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                if REGION_EU_CODE
                tst.l   d0
                else
                move.l  d0,d3
                endc
                beq.s   loc_F1F6E
                if REGION_EU_CODE
                pea     ($1).w
                else
                move.l  d3,-(sp)
                endc
                pea     ($FF02B8).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp
                cmpi.w  #$80,($FF02C0).l
                beq.w   loc_F1EB6
                move.l  $1E(a4),d0
                asr.l   #2,d0
                move.l  d0,$1E(a4)
                move.l  $22(a4),d0
                asr.l   #2,d0
                bra.w   loc_F19B6
; ---------------------------------------------------------------------------

loc_F1F6E:                              ; CODE XREF: RunPlayerCollision_TheMachine+ADA↑j
                movea.l #dword_C5AF4,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_F1EDE
                bra.w   loc_F253C
; ---------------------------------------------------------------------------

loc_F1F82:                              ; CODE XREF: RunPlayerCollision_TheMachine+954↑j
                movea.l #dword_C5AC4,a2
                clr.w   d2
                movea.l #$FF02C0,a5

loc_F1F90:                              ; CODE XREF: RunPlayerCollision_TheMachine+BC0↓j
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   (a2),d0
                move.w  d0,($FF02B8).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   2(a2),d0
                move.w  d0,($FF02BA).l
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   4(a2),d0
                move.w  d0,($FF02BC).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   6(a2),d0
                move.w  d0,($FF02BE).l
                clr.w   (a5)
                pea     var_8(a6)
                move.l  a4,-(sp)
                pea     ($FF02B8).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                move.l  d0,d3
                beq.s   loc_F2012
                move.l  d3,-(sp)
                pea     ($FF02B8).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp
                move.l  $1E(a4),d0
                asr.l   #1,d0
                move.l  d0,$1E(a4)
                move.l  $22(a4),d0
                asr.l   #1,d0
                bra.w   loc_F19B6
; ---------------------------------------------------------------------------

loc_F2012:                              ; CODE XREF: RunPlayerCollision_TheMachine+B8A↑j
                movea.l #dword_C5AD0,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_F1F90
                bra.w   loc_F253C
; ---------------------------------------------------------------------------

loc_F2026:                              ; CODE XREF: RunPlayerCollision_TheMachine+95C↑j
                move.w  $20(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_F2038
                movea.l #off_C5B6C,a2
                bra.s   loc_F203E
; ---------------------------------------------------------------------------

loc_F2038:                              ; CODE XREF: RunPlayerCollision_TheMachine+BD0↑j
                movea.l #dword_C5B60,a2

loc_F203E:                              ; CODE XREF: RunPlayerCollision_TheMachine+BD8↑j
                clr.w   d2
                movea.l #$FF02C0,a5

loc_F2046:                              ; CODE XREF: RunPlayerCollision_TheMachine+DC2↓j
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   (a2),d0
                move.w  d0,($FF02B8).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   2(a2),d0
                move.w  d0,($FF02BA).l
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   4(a2),d0
                move.w  d0,($FF02BC).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   6(a2),d0
                move.w  d0,($FF02BE).l
                clr.w   (a5)
                pea     var_8(a6)
                move.l  a4,-(sp)
                pea     ($FF02B8).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                move.l  d0,d3
                beq.w   loc_F2202
                move.l  d3,-(sp)
                pea     ($FF02B8).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp
                tst.w   d2
                beq.s   loc_F20E4
                pea     (unk_2CCC).w
                move.l  $1E(a4),-(sp)
                jsr     Math_FixedMul32x16
                move.l  d0,$1E(a4)
                pea     (unk_2CCC).w
                move.l  $22(a4),-(sp)
                jsr     Math_FixedMul32x16
                lea     $10(sp),sp
                move.l  d0,$22(a4)
                bra.s   loc_F20F0
; ---------------------------------------------------------------------------

loc_F20E4:                              ; CODE XREF: RunPlayerCollision_TheMachine+C5A↑j
                pea     (off_C).w
                jsr     Player_ApplyFlipperForce
                addq.l  #4,sp

loc_F20F0:                              ; CODE XREF: RunPlayerCollision_TheMachine+C84↑j
                addq.b  #1,9(a3)
                cmpi.b  #$A,9(a3)
                bge.w   loc_F2178
                pea     ($2D).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                tst.w   d2
                beq.s   loc_F2134
                move.w  $20(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_F2122
                move.w  $26(a4),d2
                addi.w  #-$C,d2
                bra.s   loc_F212A
; ---------------------------------------------------------------------------

loc_F2122:                              ; CODE XREF: RunPlayerCollision_TheMachine+CB8↑j
                move.w  $26(a4),d2
                addi.w  #$C,d2

loc_F212A:                              ; CODE XREF: RunPlayerCollision_TheMachine+CC2↑j
                move.w  $28(a4),d3
                addi.w  #-$C,d3
                bra.s   loc_F2158
; ---------------------------------------------------------------------------

loc_F2134:                              ; CODE XREF: RunPlayerCollision_TheMachine+CAE↑j
                move.w  $20(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_F2148
                move.w  $26(a4),d2
                addi.w  #$C,d2
                bra.s   loc_F2150
; ---------------------------------------------------------------------------

loc_F2148:                              ; CODE XREF: RunPlayerCollision_TheMachine+CDE↑j
                move.w  $26(a4),d2
                addi.w  #-$C,d2

loc_F2150:                              ; CODE XREF: RunPlayerCollision_TheMachine+CE8↑j
                move.w  $28(a4),d3
                addi.w  #$C,d3

loc_F2158:                              ; CODE XREF: RunPlayerCollision_TheMachine+CD4↑j
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  d3,d0
                move.l  d0,-(sp)
                move.w  d2,d0
                move.l  d0,-(sp)
                pea     (off_C0BA4).l

loc_F216A:                              ; CODE XREF: RunPlayerCollision_TheMachine+10DA↓j
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                bra.w   loc_F165E
; ---------------------------------------------------------------------------

loc_F2178:                              ; CODE XREF: RunPlayerCollision_TheMachine+C9C↑j
                move.b  #2,8(a3)
                clr.l   $1E(a4)
                clr.l   $22(a4)
                ori.b   #6,$C(a4)
                pea     ($1E).w
                pea     (off_70).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                clr.l   -(sp)
                pea     (off_30).w
                pea     (off_30).w
                move.w  $14(a3),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0DA8).l
                move.l  a3,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $28(sp),sp
                cmpa.l  #$FF841E,a3
                bne.s   loc_F21E2
                tst.b   ($FF848C).l
                beq.s   loc_F21EA

loc_F21DA:                              ; CODE XREF: RunPlayerCollision_TheMachine+D8A↓j
                pea     ($2F).w
                bra.w   loc_F1738
; ---------------------------------------------------------------------------

loc_F21E2:                              ; CODE XREF: RunPlayerCollision_TheMachine+D72↑j
                tst.b   ($FF8426).l
                bne.s   loc_F21DA

loc_F21EA:                              ; CODE XREF: RunPlayerCollision_TheMachine+D7A↑j
                pea     ($2E).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                move.b  #1,($FF817F).l
                bra.w   loc_F165E
; ---------------------------------------------------------------------------

loc_F2202:                              ; CODE XREF: RunPlayerCollision_TheMachine+C40↑j
                move.w  $20(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_F2214
                movea.l #dword_C5B84,a2
                bra.s   loc_F221A
; ---------------------------------------------------------------------------

loc_F2214:                              ; CODE XREF: RunPlayerCollision_TheMachine+DAC↑j
                movea.l #dword_C5B78,a2

loc_F221A:                              ; CODE XREF: RunPlayerCollision_TheMachine+DB4↑j
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_F2046
                bra.w   loc_F253C
; ---------------------------------------------------------------------------

loc_F2228:                              ; CODE XREF: RunPlayerCollision_TheMachine+964↑j
                cmpi.b  #5,8(a3)
                blt.s   loc_F2238
                cmpi.b  #7,8(a3)
                ble.s   loc_F2242

loc_F2238:                              ; CODE XREF: RunPlayerCollision_TheMachine+DD0↑j
                cmpi.b  #$A,8(a3)
                bne.w   loc_F253C

loc_F2242:                              ; CODE XREF: RunPlayerCollision_TheMachine+DD8↑j
                                        ; DATA XREF: ROM:000177A0↑o
                cmpi.w  #$278,$26(a4)
                blt.w   loc_F253C
                cmpi.w  #$344,$26(a4)
                bgt.w   loc_F253C
                movea.l #off_C5AB8,a2
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   (a2),d0
                move.w  d0,($FF02B8).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   2(a2),d0
                move.w  d0,($FF02BA).l
                move.w  4(a2),($FF02BC).l
                move.w  8(a2),($FF02C0).l
                pea     var_8(a6)
                move.l  a4,-(sp)
                pea     ($FF02B8).l
                jsr     Collision_RadialTest
                lea     $C(sp),sp
                tst.l   d0
                beq.w   loc_F253C
                pea     (3).w
                pea     ($FF02B8).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                tst.l   $22(a4)
                ble.s   loc_F22D2
                move.l  $1E(a4),d0
                asr.l   #2,d0
                move.l  d0,$1E(a4)
                move.l  $22(a4),d0
                asr.l   #2,d0
                move.l  d0,$22(a4)

loc_F22D2:                              ; CODE XREF: RunPlayerCollision_TheMachine+E5E↑j
                jsr     Util_rand
                andi.w  #3,d0
                move.w  d0,d2
                movea.l (a3),a0
                movea.l $3A(a0),a0
                move.l  #rom_level_data_sprite_table_global,$A(a0)
                movea.l (a3),a0
                movea.l $3A(a0),a0
                move.w  #6,6(a0)
                pea     (6).w
                move.b  d2,d0
                addq.b  #7,d0
                move.l  d0,-(sp)
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                cmpi.b  #1,9(a3)
                bgt.s   loc_F2326
                tst.l   4(a3)
                beq.s   loc_F2326
                move.l  a3,-(sp)
                jsr     FlipNextAnimObj
                addq.l  #4,sp

loc_F2326:                              ; CODE XREF: RunPlayerCollision_TheMachine+EB6↑j
                                        ; RunPlayerCollision_TheMachine+EBC↑j
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a3),a0
                move.w  $A(a0),d0
                move.l  d0,-(sp)
                movea.l (a3),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                move.b  #8,8(a3)
                addq.b  #1,($FFEDAB).l
                cmpi.b  #3,($FFEDAB).l
                if REGION_EU_CODE
                blt.s   loc_F2376
                tst.b   ($FF8426).l
                bne.s   loc_F2360
                tst.b   ($FF848C).l
                beq.s   loc_F2376
                else
                bne.s   loc_F2376
                endc
loc_F2360:
                pea     (off_30).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                clr.b   ($FFEDAB).l
                bra.w   loc_F165E
; ---------------------------------------------------------------------------

loc_F2376:                              ; CODE XREF: RunPlayerCollision_TheMachine+F00↑j
                pea     ($15).w
                bra.w   loc_F1738
; ---------------------------------------------------------------------------

loc_F237E:                              ; CODE XREF: RunPlayerCollision_TheMachine+96C↑j
                                        ; RunPlayerCollision_TheMachine+974↑j ...
                cmpi.b  #2,9(a3)
                bge.w   loc_F253C
                movea.l #off_C5AB8,a2
                movea.l (a3),a0
                move.w  8(a0),d0
                add.w   (a2),d0
                move.w  d0,($FF02B8).l
                movea.l (a3),a0
                move.w  $A(a0),d0
                add.w   2(a2),d0
                move.w  d0,($FF02BA).l
                move.w  4(a2),($FF02BC).l
                move.w  8(a2),($FF02C0).l
                pea     var_8(a6)
                move.l  a4,-(sp)
                pea     ($FF02B8).l
                jsr     Collision_RadialTest
                lea     $C(sp),sp
                tst.l   d0
                beq.w   loc_F253C
                pea     (3).w
                pea     ($FF02B8).l
                move.l  a4,-(sp)
                jsr     PlayerCollisionTest
                tst.l   $22(a4)
                ble.s   loc_F2404
                move.l  $1E(a4),d0
                asr.l   #2,d0
                move.l  d0,$1E(a4)
                move.l  $22(a4),d0
                asr.l   #2,d0
                move.l  d0,$22(a4)

loc_F2404:                              ; CODE XREF: RunPlayerCollision_TheMachine+F90↑j
                move.b  #2,9(a3)
                jsr     Util_rand
                andi.w  #3,d0
                move.w  d0,d2
                movea.l (a3),a0
                movea.l $3A(a0),a0
                move.l  #rom_level_data_sprite_table_global,$A(a0)
                movea.l (a3),a0
                movea.l $3A(a0),a0
                move.w  #6,6(a0)
                pea     (6).w
                move.b  d2,d0
                addq.b  #7,d0
                move.l  d0,-(sp)
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                cmpi.b  #$1E,$E(a3)
                bne.s   loc_F246E
                tst.l   4(a3)
                beq.s   loc_F2462
                movea.l 4(a3),a0
                ori.w   #$8000,$22(a0)
                clr.l   4(a3)

loc_F2462:                              ; CODE XREF: RunPlayerCollision_TheMachine+FF4↑j
                pea     ($15).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_F246E:                              ; CODE XREF: RunPlayerCollision_TheMachine+FEE↑j
                cmpi.b  #$1C,$E(a3)
                bne.w   loc_F251E
                tst.l   4(a3)
                beq.s   loc_F248C
                movea.l 4(a3),a0
                ori.w   #$8000,$22(a0)
                clr.l   4(a3)

loc_F248C:                              ; CODE XREF: RunPlayerCollision_TheMachine+101E↑j
                tst.w   $10(a3)
                bne.w   loc_F2512
                pea     (2).w
                pea     (6).w
                move.l  $22(a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                movea.l (a3),a0
                move.w  $22(a0),d0
                andi.w  #$4000,d0
                beq.s   loc_F24DA
                tst.b   -$5D(a3)
                bne.s   loc_F2506
                pea     (2).w
                pea     ($19).w
                move.l  -$66(a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,-$5D(a3)
                bra.s   loc_F2506
; ---------------------------------------------------------------------------

loc_F24DA:                              ; CODE XREF: RunPlayerCollision_TheMachine+1056↑j
                tst.b   -$19(a3)
                bne.s   loc_F2506
                pea     (2).w
                pea     ($19).w
                move.l  -$22(a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                movea.l -$22(a3),a0
                ori.w   #$4000,$22(a0)
                move.b  #2,-$19(a3)

loc_F2506:                              ; CODE XREF: RunPlayerCollision_TheMachine+105C↑j
                                        ; RunPlayerCollision_TheMachine+107A↑j ...
                pea     ($78).w
                jsr     GEMS_StartSound
                bra.s   loc_F251C
; ---------------------------------------------------------------------------

loc_F2512:                              ; CODE XREF: RunPlayerCollision_TheMachine+1032↑j
                pea     ($15).w
                jsr     Level_TriggerOSDMessage

loc_F251C:                              ; CODE XREF: RunPlayerCollision_TheMachine+10B2↑j
                addq.l  #4,sp

loc_F251E:                              ; CODE XREF: RunPlayerCollision_TheMachine+1016↑j
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a3),a0
                move.w  $A(a0),d0
                move.l  d0,-(sp)
                movea.l (a3),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                bra.w   loc_F216A
; ---------------------------------------------------------------------------

loc_F253C:                              ; CODE XREF: RunPlayerCollision_TheMachine+8B0↑j
                                        ; RunPlayerCollision_TheMachine+8B8↑j ...
                addq.w  #1,d6

loc_F253E:                              ; CODE XREF: RunPlayerCollision_TheMachine+882↑j
                cmp.w   ($FFF1E8).l,d6
                blt.w   loc_F1CE4

loc_F2548:                              ; CODE XREF: RunPlayerCollision_TheMachine+514↑j
                                        ; RunPlayerCollision_TheMachine+51E↑j
                moveq   #0,d0

loc_F254A:                              ; CODE XREF: RunPlayerCollision_TheMachine+202↑j
                movem.l var_3C(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function RunPlayerCollision_TheMachine
