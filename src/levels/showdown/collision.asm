; ---------------------------------------------------------------------------
; Showdown: RunPlayerCollision_Showdown, RunPlayerCollision_Showdown_Dispatch, RunPlayerCollision_Showdown_LoopDone, sub_EACA6 ...
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

                feature_default OPT_SHOWDOWN_ZONE_LIST
                feature_default OPT_SHOWDOWN_COLUMN_GROUPS
                feature_default OPT_SHOWDOWN_COLLISION

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

RunPlayerCollision_Showdown:                              ; CODE XREF: RunPlayerCollisionForCurrentLevel+48↑p

var_38          = -$38
var_E           = -$E
var_C           = -$C
var_A           = -$A
var_8           = -8
var_2           = -2
arg_0           =  8

                link    a6,#-$10
                movem.l d2-d7/a2-a5,-(sp)
                movea.l arg_0(a6),a3
                move.w  $26(a3),d0
                addi.w  #-$C,d0
                move.w  d0,var_E(a6)
                move.w  $28(a3),d0
                addi.w  #-$C,d0
                move.w  d0,var_C(a6)
                move.w  $26(a3),d0
                addi.w  #$C,d0
                move.w  d0,var_A(a6)
                move.w  $28(a3),d0
                addi.w  #$C,d0
                move.w  d0,var_8(a6)
                cmpi.w  #$1F4,$12(a3)
                ble.w   loc_EA3B8
                cmpi.w  #$578,$12(a3)
                bge.s   loc_EA364
                cmpi.w  #$476,$E(a3)
                bge.s   loc_EA34E
                cmpi.w  #$288,$E(a3)
                ble.s   loc_EA336
                clr.w   d2
                move.w  ($FFAB9A).l,d7
                tst.b   ($FF7844).l
                ble.s   loc_EA32C
                bsr.w   CollisionResponse_PlayAnimationOn32Objects_Showdown

loc_EA32C:                              ; CODE XREF: RunPlayerCollision_Showdown+6C↑j
                clr.b   ($FF7844).l
                bra.w   loc_EA3CE
; ---------------------------------------------------------------------------

loc_EA336:                              ; CODE XREF: RunPlayerCollision_Showdown+5C↑j
                move.w  ($FFAB9A).l,d2
                move.w  ($FFAB9C).l,d7
                move.b  #1,($FF7844).l
                bra.w   loc_EA3CE
; ---------------------------------------------------------------------------

loc_EA34E:                              ; CODE XREF: RunPlayerCollision_Showdown+54↑j
                move.w  ($FFAB9C).l,d2
                move.w  ($FFAB9E).l,d7
                move.b  #2,($FF7844).l
                bra.s   loc_EA3CE
; ---------------------------------------------------------------------------

loc_EA364:                              ; CODE XREF: RunPlayerCollision_Showdown+4C↑j
                cmpi.w  #$476,$E(a3)
                bge.s   loc_EA3A2
                cmpi.w  #$288,$E(a3)
                ble.s   loc_EA38A
                move.w  ($FFABA0).l,d2
                move.w  ($FFABA2).l,d7
                move.b  #4,($FF7844).l
                bra.s   loc_EA3CE
; ---------------------------------------------------------------------------

loc_EA38A:                              ; CODE XREF: RunPlayerCollision_Showdown+B8↑j
                move.w  ($FFABA2).l,d2
                move.w  ($FFABA4).l,d7
                addq.w  #1,d7
                move.b  #5,($FF7844).l
                bra.s   loc_EA3CE
; ---------------------------------------------------------------------------

loc_EA3A2:                              ; CODE XREF: RunPlayerCollision_Showdown+B0↑j
                move.w  ($FFAB9E).l,d2
                move.w  ($FFABA0).l,d7
                move.b  #3,($FF7844).l
                bra.s   loc_EA3CE
; ---------------------------------------------------------------------------

loc_EA3B8:                              ; CODE XREF: RunPlayerCollision_Showdown+42↑j
                move.w  ($FFABA4).l,d2
                move.w  ($FFABA6).l,d7
                addq.w  #2,d7
                move.b  #6,($FF7844).l

loc_EA3CE:                              ; CODE XREF: RunPlayerCollision_Showdown+78↑j
                                        ; RunPlayerCollision_Showdown+90↑j ...
                move.w  d2,d6
                movea.l #$FF02B2,a5
                bra.w   loc_EAC94
; ---------------------------------------------------------------------------

loc_EA3DA:                              ; CODE XREF: RunPlayerCollision_Showdown+9DC↓j
                if OPT_SHOWDOWN_COLLISION
                if OPT_SHOWDOWN_ZONE_LIST
                jmp     RunPlayerCollision_Showdown_Loop_Opt2 ; zone offsets list, x tested first (src/opt/opt_end.asm)
                else
                jmp     RunPlayerCollision_Showdown_Loop_Opt ; replaces move.w d6,d0 / ext.l d0 / add.l d0,d0
                endc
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
                movea.l $1C(a2),a4
                move.l  a4,d0
                beq.w   loc_EAC92
                tst.b   8(a2)
                beq.w   loc_EAC92
                movea.l (a2),a0
                move.w  8(a0),d2
                add.w   (a4),d2
                movea.l (a2),a0
                move.w  $A(a0),d4
                add.w   2(a4),d4
                movea.l (a2),a0
                move.w  8(a0),d5
                add.w   4(a4),d5
                movea.l (a2),a0
                move.w  $A(a0),d3
                add.w   6(a4),d3
                cmp.w   d5,d2
                ble.s   loc_EA43E
                move.w  d2,d0
                bra.s   loc_EA440
; ---------------------------------------------------------------------------

loc_EA43E:                              ; CODE XREF: RunPlayerCollision_Showdown+17E↑j
                move.w  d5,d0

loc_EA440:                              ; CODE XREF: RunPlayerCollision_Showdown+182↑j
                ext.l   d0
                move.w  var_E(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_EAC92
                cmp.w   d5,d2
                bge.s   loc_EA456
                move.w  d2,d0
                bra.s   loc_EA458
; ---------------------------------------------------------------------------

loc_EA456:                              ; CODE XREF: RunPlayerCollision_Showdown+196↑j
                move.w  d5,d0

loc_EA458:                              ; CODE XREF: RunPlayerCollision_Showdown+19A↑j
                ext.l   d0
                move.w  var_A(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_EAC92
                cmp.w   d3,d4
                ble.s   loc_EA46E
                move.w  d4,d0
                bra.s   loc_EA470
; ---------------------------------------------------------------------------

loc_EA46E:                              ; CODE XREF: RunPlayerCollision_Showdown+1AE↑j
                move.w  d3,d0

loc_EA470:                              ; CODE XREF: RunPlayerCollision_Showdown+1B2↑j
                ext.l   d0
                move.w  var_C(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_EAC92
                cmp.w   d3,d4
                bge.s   loc_EA486
                move.w  d4,d0
                bra.s   loc_EA488
; ---------------------------------------------------------------------------

loc_EA486:                              ; CODE XREF: RunPlayerCollision_Showdown+1C6↑j
                move.w  d3,d0

loc_EA488:                              ; CODE XREF: RunPlayerCollision_Showdown+1CA↑j
                ext.l   d0
                move.w  var_8(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_EAC92
RunPlayerCollision_Showdown_Dispatch:
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #6,d0
                moveq   #$3A,d1 ; ':'
                cmp.l   d1,d0
                bhi.w   loc_EAC92
                add.l   d0,d0
                move.w  off_EA4B2(pc,d0.l),d0
                jmp     off_EA4B2(pc,d0.w)
; ---------------------------------------------------------------------------
off_EA4B2:      dc.w loc_EA602-*        ; DATA XREF: RunPlayerCollision_Showdown+1F0↑r
                                        ; RunPlayerCollision_Showdown:off_EA4B2↓o ...
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EA528-off_EA4B2
                dc.w loc_EA55A-off_EA4B2
                dc.w loc_EA9B0-off_EA4B2
                dc.w loc_EA618-off_EA4B2
                dc.w loc_EA9D8-off_EA4B2
                dc.w loc_EA684-off_EA4B2
                dc.w loc_EA9B0-off_EA4B2
                dc.w loc_EA6A8-off_EA4B2
                dc.w loc_EA9D8-off_EA4B2
                dc.w loc_EA550-off_EA4B2
                dc.w loc_EAA38-off_EA4B2
                dc.w loc_EA6C6-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EA750-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EA550-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EA8AC-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EABDC-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EABDC-off_EA4B2
                dc.w loc_EA968-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC10-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC10-off_EA4B2
                dc.w loc_EA5F2-off_EA4B2
                dc.w loc_EAC10-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC10-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC22-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC54-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAAAE-off_EA4B2
                dc.w loc_EAC92-off_EA4B2
                dc.w loc_EAB50-off_EA4B2
; ---------------------------------------------------------------------------

loc_EA528:                              ; DATA XREF: RunPlayerCollision_Showdown+200↑o
                tst.l   $22(a3)
                bgt.s   loc_EA53A
                cmpi.w  #1,($FFAB84).l
                bne.w   loc_EAC92

loc_EA53A:                              ; CODE XREF: RunPlayerCollision_Showdown+272↑j
                moveq   #0,d0
                move.b  $F(a2),d0
                add.l   d0,d0
                movea.l #$FFAA6A,a0
                tst.w   (a0,d0.l)
                beq.w   loc_EAC92

loc_EA550:                              ; DATA XREF: RunPlayerCollision_Showdown+212↑o
                                        ; RunPlayerCollision_Showdown+21E↑o
                move.b  #1,9(a2)
                bra.w   loc_EAC92
; ---------------------------------------------------------------------------

loc_EA55A:                              ; DATA XREF: RunPlayerCollision_Showdown+202↑o
                clr.b   8(a2)
                move.b  #1,9(a2)
                tst.w   $22(a3)
                ble.s   loc_EA598
                cmpi.b  #$B,$D(a3)
                beq.s   loc_EA582
                pea     ($1E).w
                pea     (off_4).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp

loc_EA582:                              ; CODE XREF: RunPlayerCollision_Showdown+2B6↑j
                move.w  #$100B,$C(a3)
                move.w  #$3C,(s_global_timer_countdown).l ; '<'
                subi.l  #$18000,$22(a3)

loc_EA598:                              ; CODE XREF: RunPlayerCollision_Showdown+2AE↑j
                tst.w   $20(a2)
                bne.s   loc_EA5A4
                addq.w  #3,$1E(a3)
                bra.s   loc_EA5A8
; ---------------------------------------------------------------------------

loc_EA5A4:                              ; CODE XREF: RunPlayerCollision_Showdown+2E2↑j
                subq.w  #3,$1E(a3)

loc_EA5A8:                              ; CODE XREF: RunPlayerCollision_Showdown+2E8↑j
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $28(a3),d0
                move.l  d0,-(sp)
                move.w  $26(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0DC0).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                jsr     Util_rand
                andi.w  #1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                andi.w  #1,d0
                add.l   (sp)+,d0
                addi.w  #$58,d0 ; 'X'

loc_EA5E4:                              ; CODE XREF: RunPlayerCollision_Showdown+7F0↓j
                move.l  d0,-(sp)

loc_EA5E6:                              ; CODE XREF: RunPlayerCollision_Showdown+694↓j
                                        ; RunPlayerCollision_Showdown+944↓j
                jsr     Level_TriggerOSDMessage

loc_EA5EC:                              ; CODE XREF: RunPlayerCollision_Showdown+952↓j
                addq.l  #4,sp
                bra.w   loc_EAC92
; ---------------------------------------------------------------------------

loc_EA5F2:                              ; DATA XREF: RunPlayerCollision_Showdown+242↑o
                move.l  a2,-(sp)
                jsr     Level_BeginTransitionToMultiballStage

loc_EA5FA:                              ; CODE XREF: RunPlayerCollision_Showdown+35C↓j
                addq.l  #4,sp

loc_EA5FC:                              ; CODE XREF: RunPlayerCollision_Showdown+3C6↓j
                                        ; RunPlayerCollision_Showdown+588↓j
                moveq   #1,d0
                bra.w   loc_EAC9C
; ---------------------------------------------------------------------------

loc_EA602:                              ; DATA XREF: RunPlayerCollision_Showdown:off_EA4B2↑o
                clr.b   8(a2)
                movea.l (a2),a0
                ori.w   #$8000,$22(a0)
                move.l  a2,-(sp)
                jsr     Trigger_OnEmeraldCollected
                bra.s   loc_EA5FA
; ---------------------------------------------------------------------------

loc_EA618:                              ; DATA XREF: RunPlayerCollision_Showdown+206↑o
                movea.l #off_C4814,a4
                movea.l (a2),a0
                move.w  8(a0),d0
                add.w   (a4),d0
                move.w  d0,($FF02AA).l
                movea.l (a2),a0
                move.w  $A(a0),d0
                add.w   2(a4),d0
                move.w  d0,($FF02AC).l
                move.w  4(a4),($FF02AE).l
                move.w  6(a4),($FF02B0).l
                move.w  8(a4),(a5)
                pea     var_2(a6)
                move.l  a3,-(sp)
                pea     ($FF02AA).l
                jsr     Collision_RadialTest

loc_EA662:                              ; CODE XREF: RunPlayerCollision_Showdown+5EE↓j
                lea     $C(sp),sp
                move.l  d0,d2
                beq.w   loc_EAC92

loc_EA66C:                              ; CODE XREF: RunPlayerCollision_Showdown+4FC↓j
                move.l  d2,-(sp)
                pea     ($FF02AA).l
                move.l  a3,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp
                bra.w   loc_EA5FC
; ---------------------------------------------------------------------------

loc_EA684:                              ; DATA XREF: RunPlayerCollision_Showdown+20A↑o
                move.b  #1,9(a2)
                clr.l   $22(a3)
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #$1E0000,d0

loc_EA6A0:                              ; CODE XREF: RunPlayerCollision_Showdown+71A↓j
                move.l  d0,$12(a3)
                bra.w   loc_EAC92
; ---------------------------------------------------------------------------

loc_EA6A8:                              ; DATA XREF: RunPlayerCollision_Showdown+20E↑o
                cmpi.l  #$20000,$22(a3)
                bge.w   loc_EAC92
                move.b  #1,9(a2)
                clr.b   8(a2)
                clr.l   $22(a3)
                bra.w   loc_EAC92
; ---------------------------------------------------------------------------

loc_EA6C6:                              ; DATA XREF: RunPlayerCollision_Showdown+216↑o
                cmpi.b  #1,$B(a2)
                bne.w   loc_EAC92
                cmpi.w  #$380,$12(a2)
                ble.s   loc_EA6E0
                movea.l #dword_C485C,a4
                bra.s   loc_EA6E6
; ---------------------------------------------------------------------------

loc_EA6E0:                              ; CODE XREF: RunPlayerCollision_Showdown+41C↑j
                movea.l #dword_C4850,a4

loc_EA6E6:                              ; CODE XREF: RunPlayerCollision_Showdown+424↑j
                move.w  (a4),d0
                add.w   $12(a2),d0
                move.w  d0,($FF02AA).l
                move.w  2(a4),d0
                add.w   $14(a2),d0
                move.w  d0,($FF02AC).l
                move.w  4(a4),d0
                add.w   $12(a2),d0
                move.w  d0,($FF02AE).l
                move.w  6(a4),d0
                add.w   $14(a2),d0
                move.w  d0,($FF02B0).l
                move.w  8(a4),(a5)
                pea     var_2(a6)
                move.l  a3,-(sp)
                pea     ($FF02AA).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                move.l  d0,d2
                beq.w   loc_EAC92
                move.l  d2,-(sp)
                pea     ($FF02AA).l
                move.l  a3,-(sp)
                jsr     PlayerCollisionTest
                bra.w   loc_EAC8E
; ---------------------------------------------------------------------------

loc_EA750:                              ; DATA XREF: RunPlayerCollision_Showdown+21A↑o
                cmpi.b  #1,$B(a2)
                bne.s   loc_EA7BA
                movea.l #dword_C4880,a4
                move.w  (a4),d0
                add.w   $12(a2),d0
                move.w  d0,($FF02AA).l
                move.w  2(a4),d0
                add.w   $14(a2),d0
                move.w  d0,($FF02AC).l
                move.w  4(a4),d0
                add.w   $12(a2),d0
                move.w  d0,($FF02AE).l
                move.w  6(a4),d0
                add.w   $14(a2),d0
                move.w  d0,($FF02B0).l
                move.w  #$80,(a5)
                pea     var_2(a6)
                move.l  a3,-(sp)
                pea     ($FF02AA).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                tst.l   d0
                beq.w   loc_EAC92
                moveq   #1,d2
                bra.w   loc_EA66C
; ---------------------------------------------------------------------------

loc_EA7BA:                              ; CODE XREF: RunPlayerCollision_Showdown+49C↑j
                cmpi.w  #$4000,$20(a2)
                bne.s   loc_EA7CA
                movea.l #dword_C488C,a4
                bra.s   loc_EA7D0
; ---------------------------------------------------------------------------

loc_EA7CA:                              ; CODE XREF: RunPlayerCollision_Showdown+506↑j
                movea.l #dword_C48A4,a4

loc_EA7D0:                              ; CODE XREF: RunPlayerCollision_Showdown+50E↑j
                move.w  (a4),d0
                add.w   $12(a2),d0
                move.w  d0,($FF02AA).l
                move.w  2(a4),d0
                add.w   $14(a2),d0
                move.w  d0,($FF02AC).l
                move.w  4(a4),d0
                add.w   $12(a2),d0
                move.w  d0,($FF02AE).l
                move.w  6(a4),d0
                add.w   $14(a2),d0
                move.w  d0,($FF02B0).l
                move.w  #2,(a5)
                pea     var_2(a6)
                move.l  a3,-(sp)
                pea     ($FF02AA).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                move.l  d0,d2
                beq.s   loc_EA846
                move.l  d2,-(sp)
                pea     ($FF02AA).l
                move.l  a3,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp
                move.l  $1E(a3),d0
                asr.l   #4,d0
                move.l  d0,$1E(a3)
                bra.w   loc_EA5FC
; ---------------------------------------------------------------------------

loc_EA846:                              ; CODE XREF: RunPlayerCollision_Showdown+568↑j
                cmpi.w  #$4000,$20(a2)
                bne.s   loc_EA856
                movea.l #dword_C4898,a4
                bra.s   loc_EA85C
; ---------------------------------------------------------------------------

loc_EA856:                              ; CODE XREF: RunPlayerCollision_Showdown+592↑j
                movea.l #dword_C48B0,a4

loc_EA85C:                              ; CODE XREF: RunPlayerCollision_Showdown+59A↑j
                move.w  (a4),d0
                add.w   $12(a2),d0
                move.w  d0,($FF02AA).l
                move.w  2(a4),d0
                add.w   $14(a2),d0
                move.w  d0,($FF02AC).l
                move.w  4(a4),d0
                add.w   $12(a2),d0
                move.w  d0,($FF02AE).l
                move.w  6(a4),d0
                add.w   $14(a2),d0
                move.w  d0,($FF02B0).l
                move.w  8(a4),(a5)
                pea     var_2(a6)
                move.l  a3,-(sp)
                pea     ($FF02AA).l
                jsr     ResolveCollisionWithLineSegment
                bra.w   loc_EA662
; ---------------------------------------------------------------------------

loc_EA8AC:                              ; DATA XREF: RunPlayerCollision_Showdown+222↑o
                cmpi.l  #$3800000,$E(a3)
                ble.s   loc_EA8BE
                movea.l #off_C48C8,a4
                bra.s   loc_EA8C4
; ---------------------------------------------------------------------------

loc_EA8BE:                              ; CODE XREF: RunPlayerCollision_Showdown+5FA↑j
                movea.l #dword_C48D4,a4

loc_EA8C4:                              ; CODE XREF: RunPlayerCollision_Showdown+602↑j
                move.w  (a4),d0
                add.w   $12(a2),d0
                move.w  d0,($FF02AA).l
                move.w  2(a4),d0
                add.w   $14(a2),d0
                move.w  d0,($FF02AC).l
                move.w  4(a4),d0
                add.w   $12(a2),d0
                move.w  d0,($FF02AE).l
                move.w  6(a4),d0
                add.w   $14(a2),d0
                move.w  d0,($FF02B0).l
                move.w  8(a4),(a5)
                pea     var_2(a6)
                move.l  a3,-(sp)
                pea     ($FF02AA).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                move.l  d0,d2
                beq.w   loc_EAC92
                move.l  d2,-(sp)
                pea     ($FF02AA).l
                move.l  a3,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp
                move.l  $1E(a3),d0
                asr.l   #1,d0
                move.l  d0,$1E(a3)
                cmpi.b  #5,$47(a3)
                beq.s   loc_EA952
                pea     ($63).w

loc_EA944:                              ; CODE XREF: RunPlayerCollision_Showdown+77A↓j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                clr.l   -(sp)
                bra.w   loc_EA5E6
; ---------------------------------------------------------------------------

loc_EA952:                              ; CODE XREF: RunPlayerCollision_Showdown+684↑j
                clr.b   8(a2)
                cmpi.b  #3,$A(a2)
                bge.w   loc_EAC92
                addq.b  #1,$A(a2)
                bra.w   loc_EAC92
; ---------------------------------------------------------------------------

loc_EA968:                              ; DATA XREF: RunPlayerCollision_Showdown+236↑o
                clr.b   8(a2)
                addq.b  #1,$A(a2)
                clr.l   $22(a3)
                cmpi.w  #$380,$E(a3)
                ble.s   loc_EA996
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #-$D,d0
                move.w  d0,$16(a3)
                move.l  #$FFFF8000,$1E(a3)
                bra.w   loc_EAC92
; ---------------------------------------------------------------------------

loc_EA996:                              ; CODE XREF: RunPlayerCollision_Showdown+6C0↑j
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #$D,d0
                move.w  d0,$16(a3)
                move.l  #$8000,$1E(a3)
                bra.w   loc_EAC92
; ---------------------------------------------------------------------------

loc_EA9B0:                              ; DATA XREF: RunPlayerCollision_Showdown+204↑o
                                        ; RunPlayerCollision_Showdown+20C↑o
                clr.b   8(a2)
                move.b  #1,9(a2)
                clr.l   $22(a3)
                clr.l   $1E(a3)
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #$D0000,d0
                bra.w   loc_EA6A0
; ---------------------------------------------------------------------------

loc_EA9D8:                              ; DATA XREF: RunPlayerCollision_Showdown+208↑o
                                        ; RunPlayerCollision_Showdown+210↑o
                clr.l   $22(a3)
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #$D0000,d0
                move.l  d0,$1A(a3)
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
                lea     $14(sp),sp
                pea     ($42).w
                bra.w   loc_EA944
; ---------------------------------------------------------------------------

loc_EAA38:                              ; DATA XREF: RunPlayerCollision_Showdown+214↑o
                clr.b   8(a2)
                move.b  #1,9(a2)
                addq.w  #1,($FFAB7C).l
                clr.l   $22(a3)
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #$D0000,d0
                move.l  d0,$12(a3)
                move.w  #$32,($FFF1EA).l ; '2'
                pea     ($37).w
                jsr     GEMS_StartSound
                move.l  #$C350,-(sp)
                jsr     AwardScore
                addq.l  #8,sp
                jsr     sub_EACC2
                jsr     sub_EACA6
                jsr     Util_rand
                andi.w  #1,d0
                move.l  d0,-(sp)
                jsr     Util_rand
                andi.w  #1,d0
                add.l   (sp)+,d0
                addi.w  #$2C,d0 ; ','
                bra.w   loc_EA5E4
; ---------------------------------------------------------------------------

loc_EAAAE:                              ; DATA XREF: RunPlayerCollision_Showdown+268↑o
                clr.b   8(a2)
                move.b  #1,9(a2)
                tst.l   4(a2)
                beq.s   loc_EAACC
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)
                clr.l   4(a2)

loc_EAACC:                              ; CODE XREF: RunPlayerCollision_Showdown+802↑j
                clr.l   $22(a3)
                clr.l   $1E(a3)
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
                moveq   #0,d0
                move.b  d2,d0
                addi.l  #$33,d0 ; '3'
                move.l  d0,-(sp)
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (off_30).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                lea     $14(sp),sp

loc_EAB28:                              ; CODE XREF: RunPlayerCollision_Showdown+91E↓j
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
                lea     $14(sp),sp
                bra.w   loc_EAC92
; ---------------------------------------------------------------------------

loc_EAB50:                              ; DATA XREF: RunPlayerCollision_Showdown+26C↑o
                clr.b   8(a2)
                move.b  #1,9(a2)
                cmpi.w  #1,$10(a2)
                bne.s   loc_EAB68
                pea     (off_38).w
                bra.s   loc_EAB6C
; ---------------------------------------------------------------------------

loc_EAB68:                              ; CODE XREF: RunPlayerCollision_Showdown+8A6↑j
                pea     ($16).w

loc_EAB6C:                              ; CODE XREF: RunPlayerCollision_Showdown+8AC↑j
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                tst.l   4(a2)
                beq.s   loc_EAB8E
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)
                clr.l   4(a2)

loc_EAB8E:                              ; CODE XREF: RunPlayerCollision_Showdown+8C4↑j
                clr.l   $22(a3)
                clr.l   $1E(a3)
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
                moveq   #0,d0
                move.b  d2,d0
                addi.l  #$33,d0 ; '3'
                move.l  d0,-(sp)
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $14(sp),sp
                bra.w   loc_EAB28
; ---------------------------------------------------------------------------

loc_EABDC:                              ; DATA XREF: RunPlayerCollision_Showdown+228↑o
                                        ; RunPlayerCollision_Showdown+234↑o
                clr.b   8(a2)
                move.b  #2,9(a2)
                move.b  #1,$A(a2)
                clr.w   ($FFAB78).l
                cmpi.w  #$258,$12(a3)
                ble.s   loc_EAC02
                pea     ($11).w
                bra.w   loc_EA5E6
; ---------------------------------------------------------------------------

loc_EAC02:                              ; CODE XREF: RunPlayerCollision_Showdown+93E↑j
                pea     ($58).w
                jsr     GEMS_StartSound
                bra.w   loc_EA5EC
; ---------------------------------------------------------------------------

loc_EAC10:                              ; DATA XREF: RunPlayerCollision_Showdown+23C↑o
                                        ; RunPlayerCollision_Showdown+240↑o ...
                clr.b   8(a2)
                move.b  #2,9(a2)
                move.b  #1,$A(a2)
                bra.s   loc_EAC92
; ---------------------------------------------------------------------------

loc_EAC22:                              ; DATA XREF: RunPlayerCollision_Showdown+24C↑o
                clr.b   8(a2)
                move.b  #1,9(a2)
                clr.b   $A(a2)
                move.w  #1,$C(a2)
                pea     (off_34).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp
                pea     (1).w
                pea     ($23).w
                bra.s   loc_EAC84
; ---------------------------------------------------------------------------

loc_EAC54:                              ; DATA XREF: RunPlayerCollision_Showdown+250↑o
                clr.b   8(a2)
                move.b  #1,9(a2)
                clr.b   $A(a2)
                move.w  #1,$C(a2)
                pea     (off_34).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp
                pea     (1).w
                pea     (off_24).w

loc_EAC84:                              ; CODE XREF: RunPlayerCollision_Showdown+998↑j
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation

loc_EAC8E:                              ; CODE XREF: RunPlayerCollision_Showdown+492↑j
                lea     $C(sp),sp

loc_EAC92:                              ; CODE XREF: RunPlayerCollision_Showdown+14A↑j
                                        ; RunPlayerCollision_Showdown+152↑j ...
                addq.w  #1,d6

loc_EAC94:                              ; CODE XREF: RunPlayerCollision_Showdown+11C↑j
                cmp.w   d7,d6
                blt.w   loc_EA3DA
RunPlayerCollision_Showdown_LoopDone:
                moveq   #0,d0

loc_EAC9C:                              ; CODE XREF: RunPlayerCollision_Showdown+344↑j
                movem.l var_38(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function RunPlayerCollision_Showdown


; =============== S U B R O U T I N E =======================================


sub_EACA6:                              ; CODE XREF: RunPlayerCollision_Showdown+7CE↑p
                                        ; RunCollisionAndLogic_Showdown+33E↓p ...
                movea.l #$FF93CA,a0
                pea     (1).w
                pea     (off_38).w
                move.l  (a0),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                rts
; End of function sub_EACA6


; =============== S U B R O U T I N E =======================================


sub_EACC2:                              ; CODE XREF: RunPlayerCollision_Showdown+7C8↑p
                                        ; RunCollisionAndLogic_Showdown+338↓p ...
                movea.l #$FF93EC,a0
                pea     (1).w
                pea     (off_38).w
                move.l  (a0),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                rts
; End of function sub_EACC2


; =============== S U B R O U T I N E =======================================


sub_EACDE:
                move.l  a2,-(sp)
                movea.l #$FF93CA,a2
                pea     (1).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                movea.l #$FF93EC,a2
                pea     (1).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                movea.l (sp)+,a2
                rts
; End of function sub_EACDE


; =============== S U B R O U T I N E =======================================


sub_EAD14:
                move.l  a2,-(sp)
                movea.l #$FF93CA,a2
                pea     (1).w
                pea     ($2D).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                movea.l #$FF93EC,a2
                pea     (1).w
                pea     ($2D).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                movea.l (sp)+,a2
                rts
; End of function sub_EAD14


; =============== S U B R O U T I N E =======================================


sub_EAD4A:                              ; CODE XREF: RunCollisionAndLogic_Showdown:loc_EDA7E↓p
                move.l  a2,-(sp)
                movea.l #$FF9430,a2
                pea     (1).w
                pea     (off_2C).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #1,8(a2)
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #$E,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #-$18,d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.w  #$20,$36(a0) ; ' '
                movea.l 4(a2),a0
                move.w  #$20,$38(a0) ; ' '
                movea.l #$FF9452,a2
                pea     (1).w
                pea     ($25).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $2C(sp),sp
                movea.l (sp)+,a2
                rts
; End of function sub_EAD4A


; =============== S U B R O U T I N E =======================================


sub_EADCC:                              ; CODE XREF: RunCollisionAndLogic_Showdown:loc_EDA34↓p
                move.l  a2,-(sp)
                movea.l #$FF9430,a2
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.b   8(a2)
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #$E,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #-$18,d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.w  #$20,$36(a0) ; ' '
                movea.l 4(a2),a0
                move.w  #$20,$38(a0) ; ' '
                movea.l #$FF9452,a2
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $2C(sp),sp
                movea.l (sp)+,a2
                rts
; End of function sub_EADCC


; =============== S U B R O U T I N E =======================================


sub_EAE4C:                              ; CODE XREF: RunCollisionAndLogic_Showdown:loc_EDA86↓p
                move.l  a2,-(sp)
                movea.l #$FF9496,a2
                pea     (1).w
                pea     ($2B).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #1,8(a2)
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #$E,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #$18,d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.w  #$20,$36(a0) ; ' '
                movea.l 4(a2),a0
                move.w  #$20,$38(a0) ; ' '
                movea.l #$FF94B8,a2
                pea     (1).w
                pea     ($25).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $2C(sp),sp
                movea.l (sp)+,a2
                rts
; End of function sub_EAE4C


; =============== S U B R O U T I N E =======================================


sub_EAECE:                              ; CODE XREF: RunCollisionAndLogic_Showdown:loc_EDA3C↓p
                move.l  a2,-(sp)
                movea.l #$FF9496,a2
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.b   8(a2)
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #$E,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #$18,d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.w  #$20,$36(a0) ; ' '
                movea.l 4(a2),a0
                move.w  #$20,$38(a0) ; ' '
                movea.l #$FF94B8,a2
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $2C(sp),sp
                movea.l (sp)+,a2
                rts
; End of function sub_EAECE


; =============== S U B R O U T I N E =======================================


sub_EAF4E:                              ; CODE XREF: RunCollisionAndLogic_Showdown:loc_EDA58↓p
                movem.l a2-a4,-(sp)
                movea.l #AnimObj_PlayAnimation,a3
                movea.l #s_game_object_array,a4
                movea.l a4,a2
                lea     $1A6E(a2),a2
                pea     (1).w
                pea     ($21).w
                move.l  (a2),-(sp)
                jsr     (a3)
                movea.l a4,a2
                lea     $1A90(a2),a2
                move.b  #1,8(a2)
                pea     (1).w
                pea     ($1B).w
                move.l  (a2),-(sp)
                jsr     (a3)
                movea.l a4,a2
                lea     $1AB2(a2),a2
                pea     (1).w
                pea     (off_1C).w
                move.l  (a2),-(sp)
                jsr     (a3)
                movea.l a4,a2
                lea     $1AD4(a2),a2
                pea     (1).w
                pea     ($2A).w
                move.l  (a2),-(sp)
                jsr     (a3)
                lea     $30(sp),sp
                movem.l (sp)+,a2-a4
                rts
; End of function sub_EAF4E


; =============== S U B R O U T I N E =======================================


sub_EAFB6:                              ; CODE XREF: RunCollisionAndLogic_Showdown:loc_EDA44↓p
                movem.l a2-a4,-(sp)
                movea.l #AnimObj_PlayAnimation,a3
                movea.l #s_game_object_array,a4
                movea.l a4,a2
                lea     $1A6E(a2),a2
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     (a3)
                movea.l a4,a2
                lea     $1A90(a2),a2
                clr.b   8(a2)
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     (a3)
                movea.l a4,a2
                lea     $1AB2(a2),a2
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     (a3)
                movea.l a4,a2
                lea     $1AD4(a2),a2
                pea     (1).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     (a3)
                lea     $30(sp),sp
                movem.l (sp)+,a2-a4
                rts
; End of function sub_EAFB6


; =============== S U B R O U T I N E =======================================


sub_EB01C:                              ; CODE XREF: RunCollisionAndLogic_Showdown+486↓p
                movem.l a2-a4,-(sp)
                movea.l #AnimObj_PlayAnimation,a3
                movea.l #s_game_object_array,a4
                movea.l a4,a2
                lea     $1AF6(a2),a2
                pea     (1).w
                pea     ($22).w
                move.l  (a2),-(sp)
                jsr     (a3)
                movea.l a4,a2
                lea     $1B18(a2),a2
                move.b  #1,8(a2)
                pea     (1).w
                pea     ($1B).w
                move.l  (a2),-(sp)
                jsr     (a3)
                movea.l a4,a2
                lea     $1B3A(a2),a2
                pea     (1).w
                pea     (off_1C).w
                move.l  (a2),-(sp)
                jsr     (a3)
                movea.l a4,a2
                lea     $1B5C(a2),a2
                pea     (1).w
                pea     ($2A).w
                move.l  (a2),-(sp)
                jsr     (a3)
                lea     $30(sp),sp
                movem.l (sp)+,a2-a4
                rts
; End of function sub_EB01C


; =============== S U B R O U T I N E =======================================


sub_EB084:                              ; CODE XREF: RunCollisionAndLogic_Showdown+472↓p
                movem.l a2-a4,-(sp)
                movea.l #AnimObj_PlayAnimation,a3
                movea.l #s_game_object_array,a4
                movea.l a4,a2
                lea     $1AF6(a2),a2
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     (a3)
                movea.l a4,a2
                lea     $1B18(a2),a2
                clr.b   8(a2)
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     (a3)
                movea.l a4,a2
                lea     $1B3A(a2),a2
                pea     (2).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     (a3)
                movea.l a4,a2
                lea     $1B5C(a2),a2
                pea     (1).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     (a3)
                lea     $30(sp),sp
                movem.l (sp)+,a2-a4
                rts
; End of function sub_EB084


; =============== S U B R O U T I N E =======================================


Showdown_OnCollisionWithObject_question:                              ; CODE XREF: RunUpdate_Showdown+1CE↓p
                                        ; RunUpdate_Showdown+16E2↓p

arg_0           =  4

                movem.l a2-a3,-(sp)
                movea.l 8+arg_0(sp),a2
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                tst.w   d0
                beq.s   loc_EB12E
                moveq   #1,d1
                cmp.w   d1,d0
                beq.w   loc_EB228
                moveq   #2,d1
                cmp.w   d1,d0
                beq.w   loc_EB25A
                bra.w   loc_EB282
; ---------------------------------------------------------------------------

loc_EB12E:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+2E↑j
                move.b  $A(a2),d0
                subq.b  #1,$A(a2)
                tst.b   d0
                bne.w   loc_EB1C2
                move.b  #8,$A(a2)
                move.w  $E(a3),d0
                cmp.w   $12(a2),d0
                bge.s   loc_EB178
                tst.l   4(a2)
                beq.s   loc_EB16E
                movea.l 4(a2),a0
                andi.w  #$BFFF,$22(a0)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #$C,d0
                movea.l 4(a2),a0
                move.w  d0,8(a0)

loc_EB16E:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+66↑j
                movea.l (a2),a0
                andi.w  #$BFFF,$22(a0)
                bra.s   loc_EB1A2
; ---------------------------------------------------------------------------

loc_EB178:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+60↑j
                tst.l   4(a2)
                beq.s   loc_EB19A
                movea.l 4(a2),a0
                ori.w   #$4000,$22(a0)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #-$C,d0
                movea.l 4(a2),a0
                move.w  d0,8(a0)

loc_EB19A:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+92↑j
                movea.l (a2),a0
                ori.w   #$4000,$22(a0)

loc_EB1A2:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+8C↑j
                move.w  $22(a0),d0
                movea.l (a2),a0
                cmp.w   $22(a0),d0
                bne.s   loc_EB1C2
                pea     (1).w
                pea     (off_30).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_EB1C2:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+4E↑j
                                        ; Showdown_OnCollisionWithObject_question+C2↑j
                tst.b   $B(a2)
                bne.s   loc_EB1FC
                cmpi.w  #$10,$C(a2)
                bgt.s   loc_EB1EE
                addq.w  #1,$C(a2)
                movea.l (a2),a0
                subq.w  #1,8(a0)
                tst.l   4(a2)
                beq.w   loc_EB282
                movea.l 4(a2),a0
                subq.w  #1,8(a0)
                bra.w   loc_EB282
; ---------------------------------------------------------------------------

loc_EB1EE:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+E4↑j
                clr.w   $C(a2)
                move.b  #1,$B(a2)
                bra.w   loc_EB282
; ---------------------------------------------------------------------------

loc_EB1FC:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+DC↑j
                cmpi.w  #$10,$C(a2)
                bgt.s   loc_EB21E
                addq.w  #1,$C(a2)
                movea.l (a2),a0
                addq.w  #1,8(a0)
                tst.l   4(a2)
                beq.s   loc_EB282
                movea.l 4(a2),a0
                addq.w  #1,8(a0)
                bra.s   loc_EB282
; ---------------------------------------------------------------------------

loc_EB21E:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+118↑j
                clr.w   $C(a2)
                clr.b   $B(a2)
                bra.s   loc_EB282
; ---------------------------------------------------------------------------

loc_EB228:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+34↑j
                clr.w   $C(a2)
                move.b  #2,9(a2)
                cmpi.w  #$380,$12(a2)
                ble.s   loc_EB24A
                move.b  #3,$A(a2)
                movea.l (a2),a0
                andi.w  #$BFFF,$22(a0)
                bra.s   loc_EB282
; ---------------------------------------------------------------------------

loc_EB24A:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+14E↑j
                move.b  #$FD,$A(a2)
                movea.l (a2),a0
                ori.w   #$4000,$22(a0)
                bra.s   loc_EB282
; ---------------------------------------------------------------------------

loc_EB25A:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+3C↑j
                move.b  $A(a2),d0
                ext.w   d0
                movea.l (a2),a0
                add.w   d0,8(a0)
                addq.w  #1,$C(a2)
                cmpi.w  #$96,$C(a2)
                blt.s   loc_EB282
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                move.b  #3,9(a2)

loc_EB282:                              ; CODE XREF: Showdown_OnCollisionWithObject_question+40↑j
                                        ; Showdown_OnCollisionWithObject_question+F4↑j ...
                movem.l (sp)+,a2-a3
                rts
; End of function Showdown_OnCollisionWithObject_question


; =============== S U B R O U T I N E =======================================


Showdown_UpdateUnknownObject:                              ; CODE XREF: RunUpdate_Showdown+144↓p
                                        ; RunUpdate_Showdown+14E↓p ...

arg_0           =  4

                movem.l a2-a3,-(sp)
                movea.l 8+arg_0(sp),a2
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                tst.w   d0
                beq.s   loc_EB2CC
                moveq   #1,d1
                cmp.w   d1,d0
                beq.w   loc_EB3A0
                moveq   #2,d1
                cmp.w   d1,d0
                beq.w   loc_EB3D8
                bra.w   loc_EB4FE
; ---------------------------------------------------------------------------

loc_EB2CC:                              ; CODE XREF: Showdown_UpdateUnknownObject+2E↑j
                move.b  $A(a2),d0
                subq.b  #1,$A(a2)
                tst.b   d0
                bne.s   loc_EB334
                move.b  #4,$A(a2)
                move.w  $E(a3),d0
                cmp.w   $12(a2),d0
                bge.s   loc_EB30A
                movea.l (a2),a0
                ori.w   #$4000,$22(a0)
                tst.l   4(a2)
                beq.s   loc_EB334
                movea.l 4(a2),a0
                ori.w   #$4000,$22(a0)
                movea.l (a2),a0
                move.w  8(a0),d0
                addq.w  #8,d0
                bra.s   loc_EB32C
; ---------------------------------------------------------------------------

loc_EB30A:                              ; CODE XREF: Showdown_UpdateUnknownObject+5E↑j
                movea.l (a2),a0
                andi.w  #$BFFF,$22(a0)
                tst.l   4(a2)
                beq.s   loc_EB334
                movea.l 4(a2),a0
                andi.w  #$BFFF,$22(a0)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #-8,d0

loc_EB32C:                              ; CODE XREF: Showdown_UpdateUnknownObject+80↑j
                movea.l 4(a2),a0
                move.w  d0,8(a0)

loc_EB334:                              ; CODE XREF: Showdown_UpdateUnknownObject+4E↑j
                                        ; Showdown_UpdateUnknownObject+6C↑j ...
                tst.b   $B(a2)
                bne.s   loc_EB36E
                cmpi.w  #$10,$C(a2)
                bgt.s   loc_EB360
                addq.w  #1,$C(a2)
                movea.l (a2),a0
                addq.w  #1,$A(a0)
                tst.l   4(a2)
                beq.w   loc_EB4FE
                movea.l 4(a2),a0
                addq.w  #1,$A(a0)
                bra.w   loc_EB4FE
; ---------------------------------------------------------------------------

loc_EB360:                              ; CODE XREF: Showdown_UpdateUnknownObject+B8↑j
                clr.w   $C(a2)
                move.b  #1,$B(a2)
                bra.w   loc_EB4FE
; ---------------------------------------------------------------------------

loc_EB36E:                              ; CODE XREF: Showdown_UpdateUnknownObject+B0↑j
                cmpi.w  #$10,$C(a2)
                bgt.s   loc_EB394
                addq.w  #1,$C(a2)
                movea.l (a2),a0
                subq.w  #1,$A(a0)
                tst.l   4(a2)
                beq.w   loc_EB4FE
                movea.l 4(a2),a0
                subq.w  #1,$A(a0)
                bra.w   loc_EB4FE
; ---------------------------------------------------------------------------

loc_EB394:                              ; CODE XREF: Showdown_UpdateUnknownObject+EC↑j
                clr.w   $C(a2)
                clr.b   $B(a2)
                bra.w   loc_EB4FE
; ---------------------------------------------------------------------------

loc_EB3A0:                              ; CODE XREF: Showdown_UpdateUnknownObject+34↑j
                clr.w   $C(a2)
                move.b  #2,9(a2)
                move.w  $E(a3),d0
                cmp.w   $12(a2),d0
                bge.s   loc_EB3C6
                move.b  #3,$A(a2)
                movea.l (a2),a0
                andi.w  #$BFFF,$22(a0)
                bra.w   loc_EB4FE
; ---------------------------------------------------------------------------

loc_EB3C6:                              ; CODE XREF: Showdown_UpdateUnknownObject+12A↑j
                move.b  #$FD,$A(a2)
                movea.l (a2),a0
                ori.w   #$4000,$22(a0)
                bra.w   loc_EB4FE
; ---------------------------------------------------------------------------

loc_EB3D8:                              ; CODE XREF: Showdown_UpdateUnknownObject+3C↑j
                move.b  $A(a2),d0
                ext.w   d0
                movea.l (a2),a0
                add.w   d0,8(a0)
                move.w  $E(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$F0,d1
                cmp.l   d1,d0
                bgt.s   loc_EB43E
                move.w  $E(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$F0,d1
                cmp.l   d1,d0
                blt.s   loc_EB43E
                move.w  $12(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                addi.l  #$A6,d1
                cmp.l   d1,d0
                bgt.s   loc_EB43E
                move.w  $12(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                subi.l  #$A6,d1
                cmp.l   d1,d0
                bge.w   loc_EB4FE

loc_EB43E:                              ; CODE XREF: Showdown_UpdateUnknownObject+170↑j
                                        ; Showdown_UpdateUnknownObject+186↑j ...
                movea.l (a2),a0
                move.w  $12(a2),8(a0)
                movea.l (a2),a0
                move.w  $14(a2),$A(a0)
                movea.l (a2),a0
                movea.l $3A(a0),a0
                move.l  #rom_level_data_sprite_table_showdown,$A(a0)
                movea.l (a2),a0
                movea.l $3A(a0),a0
                move.w  #3,6(a0)
                pea     (1).w
                pea     ($2F).w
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
                lea     $20(sp),sp
                clr.l   -(sp)
                pea     (2).w
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-8,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #-8,d0
                move.l  d0,-(sp)
                pea     (off_C1300).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.w  #$38,$36(a0) ; '8'
                movea.l 4(a2),a0
                move.w  #$28,$38(a0) ; '('
                move.b  #1,8(a2)
                clr.b   9(a2)
                clr.b   $A(a2)
                clr.b   $B(a2)
                clr.w   $C(a2)

loc_EB4FE:                              ; CODE XREF: Showdown_UpdateUnknownObject+40↑j
                                        ; Showdown_UpdateUnknownObject+C8↑j ...
                movem.l (sp)+,a2-a3
                rts
; End of function Showdown_UpdateUnknownObject


; =============== S U B R O U T I N E =======================================


Showdown_UpdateUnknownObject2:                              ; CODE XREF: RunUpdate_Showdown+158↓p
                                        ; RunUpdate_Showdown+196↓p ...

arg_0           =  4

                movem.l d2/a2-a3,-(sp)
                movea.l $C+arg_0(sp),a2
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                move.w  $C(a2),d0
                subq.w  #1,$C(a2)
                tst.w   d0
                bne.s   loc_EB58A
                move.w  #1,$C(a2)
                cmpi.w  #$1F4,$14(a2)
                bge.s   loc_EB54E
                move.b  $A(a2),d0
                ext.w   d0
                movea.l (a2),a0
                add.w   d0,8(a0)

loc_EB54E:                              ; CODE XREF: Showdown_UpdateUnknownObject2+3C↑j
                movea.l (a2),a0
                move.w  8(a0),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                move.b  $B(a2),d2
                ext.w   d2
                ext.l   d2
                add.l   d2,d1
                cmp.l   d1,d0
                bgt.s   loc_EB586
                movea.l (a2),a0
                move.w  8(a0),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                move.b  $B(a2),d2
                ext.w   d2
                ext.l   d2
                sub.l   d2,d1
                cmp.l   d1,d0
                bge.s   loc_EB58A

loc_EB586:                              ; CODE XREF: Showdown_UpdateUnknownObject2+64↑j
                neg.b   $A(a2)

loc_EB58A:                              ; CODE XREF: Showdown_UpdateUnknownObject2+2E↑j
                                        ; Showdown_UpdateUnknownObject2+80↑j
                tst.b   9(a2)
                ble.s   loc_EB5A6
                movea.l (a2),a0
                move.w  8(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                sub.l   $16(a3),d0
                asr.l   #3,d0
                move.l  d0,$1E(a3)

loc_EB5A6:                              ; CODE XREF: Showdown_UpdateUnknownObject2+8A↑j
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$F,d1
                cmp.l   d1,d0
                bhi.w   loc_EB6BC
                add.l   d0,d0
                move.w  off_EB5C0(pc,d0.l),d0
                jmp     off_EB5C0(pc,d0.w)
; ---------------------------------------------------------------------------
off_EB5C0:      dc.w loc_EB6BC-*        ; DATA XREF: Showdown_UpdateUnknownObject2+B4↑r
                                        ; Showdown_UpdateUnknownObject2:off_EB5C0↓o ...
                dc.w loc_EB5E0-off_EB5C0
                dc.w loc_EB60C-off_EB5C0
                dc.w loc_EB5E4-off_EB5C0
                dc.w loc_EB5E4-off_EB5C0
                dc.w loc_EB5E4-off_EB5C0
                dc.w loc_EB5E4-off_EB5C0
                dc.w loc_EB5E4-off_EB5C0
                dc.w loc_EB5E4-off_EB5C0
                dc.w loc_EB61E-off_EB5C0
                dc.w loc_EB66E-off_EB5C0
                dc.w loc_EB6A8-off_EB5C0
                dc.w loc_EB6A8-off_EB5C0
                dc.w loc_EB6A8-off_EB5C0
                dc.w loc_EB6A8-off_EB5C0
                dc.w loc_EB6B2-off_EB5C0
; ---------------------------------------------------------------------------

loc_EB5E0:                              ; DATA XREF: Showdown_UpdateUnknownObject2+BE↑o
                clr.b   8(a2)

loc_EB5E4:                              ; CODE XREF: Showdown_UpdateUnknownObject2+118↓j
                                        ; DATA XREF: Showdown_UpdateUnknownObject2+C2↑o ...
                movea.l (a2),a0
                addq.w  #1,$A(a0)

loc_EB5EA:                              ; CODE XREF: Showdown_UpdateUnknownObject2+158↓j
                                        ; Showdown_UpdateUnknownObject2+166↓j
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #$1C0000,d0
                move.l  d0,$12(a3)
                clr.l   $22(a3)

loc_EB604:                              ; CODE XREF: Showdown_UpdateUnknownObject2+1AA↓j
                addq.b  #1,9(a2)
                bra.w   loc_EB6BC
; ---------------------------------------------------------------------------

loc_EB60C:                              ; DATA XREF: Showdown_UpdateUnknownObject2+C0↑o
                pea     (2).w
                pea     (off_38).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                bra.s   loc_EB5E4
; ---------------------------------------------------------------------------

loc_EB61E:                              ; DATA XREF: Showdown_UpdateUnknownObject2+CE↑o
                tst.b   $2D(a2)
                bne.s   loc_EB656
                cmpi.b  #5,$47(a3)
                beq.s   loc_EB634
                cmpi.w  #$3E8,$12(a3)
                ble.s   loc_EB656

loc_EB634:                              ; CODE XREF: Showdown_UpdateUnknownObject2+126↑j
                pea     (3).w
                pea     (off_8).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,$2D(a2)
                pea     (off_18).w
                bra.s   loc_EB662
; ---------------------------------------------------------------------------

loc_EB656:                              ; CODE XREF: Showdown_UpdateUnknownObject2+11E↑j
                                        ; Showdown_UpdateUnknownObject2+12E↑j
                cmpi.w  #$3E8,$12(a3)
                bge.s   loc_EB5EA
                pea     ($63).w

loc_EB662:                              ; CODE XREF: Showdown_UpdateUnknownObject2+150↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                bra.w   loc_EB5EA
; ---------------------------------------------------------------------------

loc_EB66E:                              ; DATA XREF: Showdown_UpdateUnknownObject2+D0↑o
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
                beq.s   loc_EB6BC
                addq.b  #1,9(a2)
                pea     (2).w
                clr.l   -(sp)
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                bra.s   loc_EB6BC
; ---------------------------------------------------------------------------

loc_EB6A8:                              ; DATA XREF: Showdown_UpdateUnknownObject2+D2↑o
                                        ; Showdown_UpdateUnknownObject2+D4↑o ...
                movea.l (a2),a0
                subq.w  #2,$A(a0)
                bra.w   loc_EB604
; ---------------------------------------------------------------------------

loc_EB6B2:                              ; DATA XREF: Showdown_UpdateUnknownObject2+DA↑o
                clr.b   9(a2)
                move.b  #1,8(a2)

loc_EB6BC:                              ; CODE XREF: Showdown_UpdateUnknownObject2+AE↑j
                                        ; Showdown_UpdateUnknownObject2+104↑j ...
                movem.l (sp)+,d2/a2-a3
                rts
; End of function Showdown_UpdateUnknownObject2


; =============== S U B R O U T I N E =======================================


sub_EB6C2:                              ; CODE XREF: RunUpdate_Showdown:loc_EB8CA↓p
                                        ; RunUpdate_Showdown+D1C↓p

arg_0           =  4

                movem.l a2-a3,-(sp)
                movea.l 8+arg_0(sp),a2
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                cmpi.b  #1,$B(a2)
                bne.s   loc_EB75E
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #$F50000,d0
                cmp.l   $16(a3),d0
                blt.s   loc_EB746
                move.w  $12(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #$F50000,d0
                cmp.l   $16(a3),d0
                bgt.s   loc_EB746
                move.w  $14(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                addi.l  #$E60000,d0
                cmp.l   $1A(a3),d0
                blt.s   loc_EB746
                move.w  $14(a2),d0
                ext.l   d0
                moveq   #$10,d1
                lsl.l   d1,d0
                subi.l  #$1050000,d0
                cmp.l   $1A(a3),d0
                ble.s   loc_EB75E

loc_EB746:                              ; CODE XREF: sub_EB6C2+40↑j
                                        ; sub_EB6C2+56↑j ...
                pea     (3).w
                pea     (9).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.b   $B(a2)

loc_EB75E:                              ; CODE XREF: sub_EB6C2+2A↑j
                                        ; sub_EB6C2+82↑j
                movem.l (sp)+,a2-a3
                rts
; End of function sub_EB6C2
