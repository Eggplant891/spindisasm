; ---------------------------------------------------------------------------
; Lava Powerhouse: RunPlayerCollision_LavaPowerhouse, PlayerCollidesWithObjectInFF589C_LavaPowerhouse
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

                feature_default REGION_EU_CODE
                feature_default OPT_LP_COLLISION_LOOP
                feature_default OPT_LP_RADIAL_LOOP

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

RunPlayerCollision_LavaPowerhouse:                              ; CODE XREF: RunPlayerCollisionForCurrentLevel+34↑p

var_3C          = -$3C
var_12          = -$12
var_10          = -$10
var_E           = -$E
var_C           = -$C
var_6           = -6
var_4           = -4
arg_0           =  8

                link    a6,#-$14
                movem.l d2-d7/a2-a5,-(sp)
                movea.l arg_0(a6),a5
                move.w  $26(a5),d0
                addi.w  #-$C,d0
                move.w  d0,var_12(a6)
                move.w  $28(a5),d0
                addi.w  #-$C,d0
                move.w  d0,var_10(a6)
                move.w  $26(a5),d0
                addi.w  #$C,d0
                move.w  d0,var_E(a6)
                move.w  $28(a5),d0
                addi.w  #$C,d0
                move.w  d0,var_C(a6)
                move.w  $26(a5),d0
                if REGION_EU_CODE
                andi.l  #$7FF,d0
                tst.l   d0
                bge.s   loc_E5180
                else
                ext.l   d0
                bge.s   loc_E5180
                endc
                moveq   #$7F,d1
                add.l   d1,d0

loc_E5180:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+42↑j
                asr.l   #7,d0
                move.l  d0,-(sp)
                move.w  $28(a5),d0
                if REGION_EU_CODE
                andi.l  #$7FF,d0
                tst.l   d0
                bge.s   loc_E5190
                else
                ext.l   d0
                bge.s   loc_E5190
                endc
                moveq   #$7F,d1
                add.l   d1,d0

loc_E5190:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+52↑j
                asr.l   #7,d0
                lsl.w   #4,d0
                add.l   (sp)+,d0
                add.w   d0,d0
                movea.l #rom_level_data_collision_tile_objects_lava_powerhouse,a0
                move.w  (a0,d0.w),d2
                move.w  d2,d0
                add.w   d0,d0
                movea.l #rom_level_data_collision_tile_objects_lava_powerhouse,a0
                move.w  (a0,d0.w),d7
                if REGION_EU_CODE
                clr.w   d3
                else
                clr.w   d4
                endc
                move.w  d2,d0
                if REGION_EU_CODE
                add.w   d3,d0
                else
                add.w   d4,d0
                endc
                add.w   d0,d0
                movea.l #word_C1766,a0
                lea     (a0,d0.w),a0
                move.l  a0,var_4(a6)
                bra.w   loc_E5E26
; ---------------------------------------------------------------------------

loc_E51CA:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+CF0↓j
                if OPT_LP_COLLISION_LOOP
                jmp     RunPlayerCollision_LavaPowerhouse_Loop1_Opt ; tile list loop up to the box test (src/opt/opt_end.asm)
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
                movea.l a0,a2
                movea.l $1C(a2),a3
                move.l  a3,d0
                beq.w   loc_E5E24
                move.w  (a3),d2
                add.w   $12(a2),d2
                if REGION_EU_CODE
                move.w  $2(a3),d5
                else
                move.w  2(a3),d6
                add.w   $14(a2),d6
                move.w  4(a3),d3
                add.w   $12(a2),d3
                move.w  6(a3),d5
                endc
                add.w   $14(a2),d5
                if REGION_EU_CODE
                move.w  $4(a3),d6
                add.w   $12(a2),d6
                move.w  $6(a3),d4
                add.w   $14(a2),d4
                cmp.w   d6,d2
                ble.s   loc_E521A
                else
                cmp.w   d3,d2
                ble.s   loc_E521A
                endc
                move.w  d2,d0
                if REGION_EU_CODE
                bra.s   loc_E521C
loc_E521A:
                move.w  d6,d0
                else
                bra.s   loc_E521C
; ---------------------------------------------------------------------------

loc_E521A:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+DC↑j
                move.w  d3,d0
                endc

loc_E521C:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+E0↑j
                ext.l   d0
                move.w  var_12(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_E5E24
                if REGION_EU_CODE
                cmp.w   d6,d2
                bge.s   loc_E5232
                else
                cmp.w   d3,d2
                bge.s   loc_E5232
                endc
                move.w  d2,d0
                if REGION_EU_CODE
                bra.s   loc_E5234
loc_E5232:
                move.w  d6,d0
                else
                bra.s   loc_E5234
; ---------------------------------------------------------------------------

loc_E5232:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+F4↑j
                move.w  d3,d0
                endc

loc_E5234:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+F8↑j
                ext.l   d0
                move.w  var_E(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_E5E24
                if REGION_EU_CODE
                cmp.w   d4,d5
                ble.s   eu_0E4B96
                else
                cmp.w   d5,d6
                ble.s   loc_E524A
                move.w  d6,d0
                bra.s   loc_E524C
                endc
; ---------------------------------------------------------------------------

loc_E524A:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+10C↑j
                move.w  d5,d0

loc_E524C:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+110↑j
                if REGION_EU_CODE
                bra.s   eu_0E4B98
eu_0E4B96:
                move.w  d4,d0
eu_0E4B98:
                ext.l   d0
                else
                ext.l   d0
                endc
                move.w  var_10(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_E5E24
                if REGION_EU_CODE
                cmp.w   d4,d5
                bge.s   eu_0E4BAE
                else
                cmp.w   d5,d6
                bge.s   loc_E5262
                move.w  d6,d0
                bra.s   loc_E5264
                endc
; ---------------------------------------------------------------------------

loc_E5262:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+124↑j
                move.w  d5,d0

loc_E5264:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+128↑j
                if REGION_EU_CODE
                bra.s   eu_0E4BB0
eu_0E4BAE:
                move.w  d4,d0
eu_0E4BB0:
                ext.l   d0
                else
                ext.l   d0
                endc
                move.w  var_C(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_E5E24
RunPlayerCollision_LavaPowerhouse_Hit1:                 ; a box overlaps (OPT_LP_COLLISION_LOOP)
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #2,d0
                moveq   #$1C,d1
                cmp.l   d1,d0
                bhi.w   loc_E5E24
                add.l   d0,d0
                move.w  off_E528E(pc,d0.l),d0
                jmp     off_E528E(pc,d0.w)
; ---------------------------------------------------------------------------
off_E528E:      dc.w loc_E52C8-*        ; DATA XREF: RunPlayerCollision_LavaPowerhouse+14E↑r
                                        ; RunPlayerCollision_LavaPowerhouse:off_E528E↓o ...
                dc.w loc_E5E24-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E5706-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E5482-off_E528E
                dc.w loc_E52F8-off_E528E
                dc.w loc_E5332-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E599C-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E55A0-off_E528E
                dc.w loc_E5768-off_E528E
                dc.w loc_E555C-off_E528E
                dc.w loc_E56A6-off_E528E
                dc.w loc_E5656-off_E528E
                dc.w loc_E5D22-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E5E24-off_E528E
                dc.w loc_E592A-off_E528E
                dc.w loc_E55B4-off_E528E
                dc.w loc_E52E0-off_E528E
; ---------------------------------------------------------------------------

loc_E52C8:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse:off_E528E↑o
                tst.b   8(a2)
                beq.w   loc_E5E24
                move.l  a2,-(sp)
                jsr     Level_BeginTransitionToMultiballStage

loc_E52D8:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+31A↓j
                                        ; RunPlayerCollision_LavaPowerhouse+346↓j ...
                addq.l  #4,sp

loc_E52DA:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+1BE↓j
                                        ; RunPlayerCollision_LavaPowerhouse+1F8↓j ...
                moveq   #1,d0
                bra.w   loc_E6034
; ---------------------------------------------------------------------------

loc_E52E0:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+18E↑o
                tst.w   ($FFAB7C).l
                beq.w   loc_E5E24
                clr.l   $1E(a5)
                move.l  #$FFFB0000,$22(a5)
                bra.s   loc_E52DA
; ---------------------------------------------------------------------------

loc_E52F8:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+166↑o
                move.b  #1,8(a2)
                clr.l   $1E(a5)
                clr.l   $22(a5)
                move.b  #6,$C(a5)
                move.w  $28(a5),d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                pea     (2).w
                pea     ($17).w

loc_E5328:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+7D6↓j
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                bra.s   loc_E52DA
; ---------------------------------------------------------------------------

loc_E5332:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+168↑o
                movea.l (a2),a0
                cmpi.b  #4,$2F(a0)
                bcs.w   loc_E5E24
                tst.w   ($FFAB7E).l
                bne.w   loc_E5E24
                tst.b   8(a2)
                bne.w   loc_E5E24
                movea.l #off_C1728,a3
                movea.l (a2),a0
                move.w  8(a0),d0
                add.w   (a3),d0
                move.w  d0,($FF0288).l
                movea.l (a2),a0
                move.w  $A(a0),d0
                add.w   2(a3),d0
                move.w  d0,($FF028A).l
                move.w  4(a3),($FF028C).l
                move.w  8(a3),($FF0290).l
                pea     var_6(a6)
                move.l  a5,-(sp)
                pea     ($FF0288).l
                jsr     Collision_RadialTest
                lea     $C(sp),sp
                tst.l   d0
                beq.w   loc_E5E24
                pea     (3).w
                pea     ($FF0288).l
                move.l  a5,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp
                addq.b  #1,$A(a2)
                cmpi.b  #5,$A(a2)
                beq.s   loc_E53CE
                cmpi.b  #3,($FFF1F8).l
                bne.w   loc_E5456

loc_E53CE:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+288↑j
                pea     ($21).w
                jsr     Level_TriggerOSDMessage
                pea     (2).w
                pea     ($11).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $10(sp),sp
                move.b  #2,$C(a5)
                clr.l   $1E(a5)
                clr.l   $22(a5)
                move.w  #$3C,($FFF1EA).l ; '<'
                move.w  #1,($FFAB7E).l
                move.b  #1,8(a2)
                addq.b  #1,($FFF1F8).l
                cmpi.b  #4,($FFF1F8).l
                bne.s   loc_E5428
                move.b  #5,$A(a2)
                bra.s   loc_E5448
; ---------------------------------------------------------------------------

loc_E5428:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+2E6↑j
                movea.l #$FF9166,a2
                clr.w   d2

loc_E5430:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+30E↓j
                cmpi.b  #5,$A(a2)
                bge.s   loc_E543C
                clr.b   $A(a2)

loc_E543C:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+2FE↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_E5430

loc_E5448:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+2EE↑j
                pea     ($53).w

loc_E544C:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+860↓j
                                        ; RunPlayerCollision_LavaPowerhouse+9E2↓j ...
                jsr     GEMS_StartSound
                bra.w   loc_E52D8
; ---------------------------------------------------------------------------

loc_E5456:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+292↑j
                pea     (off_C).w
                jsr     Player_ApplyFlipperForce
                pea     (3).w
                pea     (off_10).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $10(sp),sp
                pea     (off_20).w

loc_E5478:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+A34↓j
                                        ; RunPlayerCollision_LavaPowerhouse+B76↓j ...
                jsr     Level_TriggerOSDMessage
                bra.w   loc_E52D8
; ---------------------------------------------------------------------------

loc_E5482:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+164↑o
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_E5494
                movea.l #off_C174C,a3
                bra.s   loc_E549A
; ---------------------------------------------------------------------------

loc_E5494:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+352↑j
                movea.l #dword_C1734,a3

loc_E549A:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+35A↑j
                clr.w   d2
                movea.l #$FF0290,a4

loc_E54A2:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+41C↓j
                movea.l (a2),a0
                move.w  8(a0),d0
                add.w   (a3),d0
                move.w  d0,($FF0288).l
                movea.l (a2),a0
                move.w  $A(a0),d0
                add.w   2(a3),d0
                move.w  d0,($FF028A).l
                movea.l (a2),a0
                move.w  8(a0),d0
                add.w   4(a3),d0
                move.w  d0,($FF028C).l
                movea.l (a2),a0
                move.w  $A(a0),d0
                add.w   6(a3),d0
                move.w  d0,($FF028E).l
                move.w  8(a3),(a4)
                pea     var_6(a6)
                move.l  a5,-(sp)
                pea     ($FF0288).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                if REGION_EU_CODE
                tst.l   d0
                else
                move.l  d0,d3
                endc
                beq.s   loc_E5536
                if REGION_EU_CODE
                pea     ($1).w
                else
                move.l  d3,-(sp)
                endc
                pea     ($FF0288).l
                move.l  a5,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp
                move.b  $C(a5),d0
                btst    #3,d0
                bne.w   loc_E52DA
                move.l  $1E(a5),d0
                asr.l   #4,d0
                sub.l   d0,$1E(a5)
                move.l  $22(a5),d0
                asr.l   #4,d0
                sub.l   d0,$22(a5)
                bra.w   loc_E52DA
; ---------------------------------------------------------------------------

loc_E5536:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+3C4↑j
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_E5548
                movea.l #dword_C1758,a3
                bra.s   loc_E554E
; ---------------------------------------------------------------------------

loc_E5548:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+406↑j
                movea.l #dword_C1740,a3

loc_E554E:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+40E↑j
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_E54A2
                bra.w   loc_E5E24
; ---------------------------------------------------------------------------

loc_E555C:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+17E↑o
                tst.b   8(a2)
                bne.w   loc_E5E24
                move.b  #1,8(a2)
                clr.b   $A(a2)
                ori.b   #2,$C(a5)
                movea.l (a5),a0
                andi.w  #$BFFF,$22(a0)
                move.w  $14(a2),d0
                addi.w  #-$50,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                clr.l   $1E(a5)
                clr.l   $22(a5)
                bra.w   loc_E52DA
; ---------------------------------------------------------------------------

loc_E55A0:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+17A↑o
                movea.l (a2),a0
                tst.b   $31(a0)
                beq.w   loc_E5E24
                move.l  a2,-(sp)
                bsr.w   LavaPowerhouse_SteamArena_SteamBoost
                bra.w   loc_E52D8
; ---------------------------------------------------------------------------

loc_E55B4:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+18C↑o
                movea.l $44(a2),a0
                tst.b   $2F(a0)
                bne.w   loc_E5E24
                tst.l   $22(a5)
                ble.w   loc_E5E24
                move.w  $12(a2),d2
                sub.w   $26(a5),d2
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_E55DC
                neg.w   d2

loc_E55DC:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+4A0↑j
                cmpi.w  #$10,d2
                bge.s   loc_E564A
                movea.l (a2),a0
                tst.b   $2F(a0)
                bne.s   loc_E5618
                move.l  a2,-(sp)
                bsr.w   sub_E510A
                move.w  #$A,$C(a2)
                pea     (aHipHop).l     ; "* HIP * HOP *"
                pea     (off_4).w
                pea     ($32).w
                pea     (off_4).w
                clr.l   -(sp)
                pea     (1).w
                jsr     OSD_QueueMessage
                lea     $1C(sp),sp

loc_E5618:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+4B0↑j
                pea     (2).w
                pea     ($D).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                movea.l $44(a2),a0
                move.b  #1,$2F(a0)
                pea     (2).w
                pea     ($E).w
                move.l  $44(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp

loc_E564A:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+4A8↑j
                movea.l $44(a2),a0
                clr.b   $30(a0)
                bra.w   loc_E5E24
; ---------------------------------------------------------------------------

loc_E5656:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+182↑o
                tst.b   8(a2)
                bne.w   loc_E6032
                move.b  #1,8(a2)
                move.b  #6,$C(a5)
                move.w  $14(a2),d0
                addi.w  #-$12,d0
                move.l  d0,-(sp)
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_E5684
                move.w  #$FFF7,d0
                bra.s   loc_E5686
; ---------------------------------------------------------------------------

loc_E5684:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+544↑j
                moveq   #9,d0

loc_E5686:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+54A↑j
                add.w   $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                clr.l   $1E(a5)
                clr.l   $22(a5)
                move.l  a2,($FF0294).l
                bra.w   loc_E52DA
; ---------------------------------------------------------------------------

loc_E56A6:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+180↑o
                tst.b   8(a2)
                bne.w   loc_E6032
                tst.w   $10(a2)
                beq.s   loc_E56BA
                tst.b   $A(a2)
                beq.s   loc_E56FC

loc_E56BA:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+57A↑j
                move.b  #1,8(a2)
                move.b  #6,$C(a5)
                move.w  $14(a2),d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                clr.l   $1E(a5)
                clr.l   $22(a5)
                pea     ($32).w
                pea     (off_A8).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed

loc_E56F4:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+62E↓j
                                        ; RunPlayerCollision_LavaPowerhouse+B92↓j
                lea     $C(sp),sp
                bra.w   loc_E52DA
; ---------------------------------------------------------------------------

loc_E56FC:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+580↑j
                move.w  #1,$C(a2)
                bra.w   loc_E6032
; ---------------------------------------------------------------------------

loc_E5706:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+15E↑o
                tst.b   8(a2)
                bne.w   loc_E5E24
                move.b  #1,8(a2)
                movea.l (a2),a0
                ori.w   #$8000,$22(a0)
                move.l  a2,-(sp)
                jsr     Trigger_OnEmeraldCollected
                addq.l  #4,sp
                tst.w   $10(a2)
                beq.w   loc_E52DA
                cmpi.w  #1,$10(a2)
                bne.s   loc_E574C
                clr.b   ($FF927E).l
                pea     (2).w
                pea     (off_18).w
                move.l  ($FF92BA).l,-(sp)
                bra.s   loc_E5760
; ---------------------------------------------------------------------------

loc_E574C:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+5FC↑j
                clr.b   ($FF9306).l
                pea     (2).w
                pea     (off_18).w
                move.l  ($FF9342).l,-(sp)

loc_E5760:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+612↑j
                jsr     AnimObj_PlayAnimation
                bra.s   loc_E56F4
; ---------------------------------------------------------------------------

loc_E5768:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+17C↑o
                tst.b   9(a2)
                bne.s   loc_E577A
                move.w  (s_gamepad_input).l,d3
                andi.w  #$7070,d3
                bne.s   loc_E577E

loc_E577A:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+634↑j
                moveq   #0,d3
                bra.s   loc_E5780
; ---------------------------------------------------------------------------

loc_E577E:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+640↑j
                moveq   #1,d3

loc_E5780:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+644↑j
                tst.w   ($FFAB7A).l
                beq.s   loc_E579A
                cmpi.w  #2,($FFAB7A).l
                bne.w   loc_E52DA
                tst.b   d3
                beq.w   loc_E52DA

loc_E579A:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+64E↑j
                tst.b   d3
                bne.s   loc_E57B6
                move.w  $28(a5),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                subi.l  #$24,d1 ; '$'
                cmp.l   d1,d0
                blt.w   loc_E6032

loc_E57B6:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+664↑j
                move.w  $26(a5),d2
                andi.w  #$7FE0,d2
                cmpi.w  #$240,d2
                bge.s   loc_E57D8
                cmpi.w  #$230,$26(a5)
                blt.s   loc_E57D2
                move.w  #$240,d2
                bra.s   loc_E57F0
; ---------------------------------------------------------------------------

loc_E57D2:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+692↑j
                move.w  #$1F3,d2
                bra.s   loc_E57F0
; ---------------------------------------------------------------------------

loc_E57D8:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+68A↑j
                cmpi.w  #$3C0,d2
                blt.s   loc_E57F0
                cmpi.w  #$3D0,$26(a5)
                bge.s   loc_E57EC
                move.w  #$3A0,d2
                bra.s   loc_E57F0
; ---------------------------------------------------------------------------

loc_E57EC:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+6AC↑j
                move.w  #$3ED,d2

loc_E57F0:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+698↑j
                                        ; RunPlayerCollision_LavaPowerhouse+69E↑j ...
                if REGION_EU_CODE
                clr.w   d4
                else
                clr.w   d5
                endc
                movea.l #off_C0CA0,a3
                if REGION_EU_CODE
                moveq   #$38,d6
                moveq   #$30,d5
                else
                moveq   #$38,d4 ; '8'
                moveq   #$30,d6 ; '0'
                endc
                tst.b   d3
                beq.s   loc_E5820
                cmpi.w  #$240,d2
                bge.s   loc_E5820
                move.w  #$1D6,d2
                if REGION_EU_CODE
                move.w  #$4000,d4
                else
                move.w  #$4000,d5
                endc
                pea     (dword_6000).w

loc_E5812:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+6FA↓j
                pea     ($82).w
                jsr     Player_LaunchVertically
                addq.l  #8,sp
                bra.s   loc_E5886
; ---------------------------------------------------------------------------

loc_E5820:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+6C6↑j
                                        ; RunPlayerCollision_LavaPowerhouse+6CC↑j
                tst.b   d3
                beq.s   loc_E5834
                cmpi.w  #$3A0,d2
                ble.s   loc_E5834
                move.w  #$40A,d2
                pea     (unk_2000).w
                bra.s   loc_E5812
; ---------------------------------------------------------------------------

loc_E5834:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+6EA↑j
                                        ; RunPlayerCollision_LavaPowerhouse+6F0↑j
                if REGION_EU_CODE
                moveq   #$20,d6
                moveq   #$40,d5
                else
                moveq   #$20,d4 ; ' '
                moveq   #$40,d6 ; '@'
                endc
                tst.b   d3
                beq.s   loc_E5878
                movea.l #off_C0C94,a3
                move.w  $28(a5),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                sub.l   d1,d0
                move.l  d0,d1
                lsl.l   #2,d0
                add.l   d1,d0
                add.l   d0,d0
                add.l   d1,d0
                lsl.l   #8,d0
                lsl.l   #7,d0
                neg.l   d0
                subi.l  #$4A40000,d0
                move.l  #$B4,d1
                jsr     Math_Divide
                move.l  d0,$22(a5)
                bra.s   loc_E5886
; ---------------------------------------------------------------------------

loc_E5878:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+702↑j
                movea.l #off_C0C88,a3
                move.l  #$FFFE0000,$22(a5)

loc_E5886:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+6E6↑j
                                        ; RunPlayerCollision_LavaPowerhouse+73E↑j
                if REGION_EU_CODE
                move.w  d4,d0
                else
                move.w  d5,d0
                endc
                ori.w   #$80,d0
                move.l  d0,-(sp)
                if REGION_EU_CODE
                move.w  d5,d0
                move.l  d0,-(a7)
                move.w  d6,d0
                else
                move.w  d6,d0
                endc
                if REGION_EU_CODE
                else
                move.l  d0,-(sp)
                move.w  d4,d0
                endc
                move.l  d0,-(sp)
                move.w  $14(a2),d0
                addi.w  #-$E,d0
                move.l  d0,-(sp)
                move.w  d2,d0
                move.l  d0,-(sp)
                move.l  a3,-(sp)
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $1C(sp),sp
                if REGION_EU_CODE
                move.w  d4,d0
                else
                move.w  d5,d0
                endc
                ori.w   #$80,d0
                move.l  d0,-(sp)
                if REGION_EU_CODE
                move.w  d5,d0
                move.l  d0,-(a7)
                move.w  d6,d0
                else
                move.w  d6,d0
                endc
                if REGION_EU_CODE
                else
                move.l  d0,-(sp)
                move.w  d4,d0
                endc
                move.l  d0,-(sp)
                move.w  $14(a2),d0
                addi.w  #-$E,d0
                move.l  d0,-(sp)
                move.w  d2,d0
                addi.w  #$20,d0 ; ' '
                move.l  d0,-(sp)
                move.l  a3,-(sp)
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $1C(sp),sp
                cmpa.l  #off_C0C88,a3
                beq.s   loc_E58F6
                pea     ($66).w
                jsr     GEMS_StartSound
                addq.l  #4,sp

loc_E58F6:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+7B0↑j
                tst.b   d3
                bne.s   loc_E5912
                movea.l (a5),a0
                cmpi.b  #4,$2E(a0)
                beq.w   loc_E52DA
                pea     (off_8).w
                pea     (off_4).w
                bra.w   loc_E5328
; ---------------------------------------------------------------------------

loc_E5912:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+7C0↑j
                movea.l (a5),a0
                tst.b   $2E(a0)
                beq.s   loc_E5920
                jsr     Player_UpdateFacingFlag

loc_E5920:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+7E0↑j
                move.b  #1,9(a2)
                bra.w   loc_E52DA
; ---------------------------------------------------------------------------

loc_E592A:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+18A↑o
                tst.w   ($FFAB7A).l
                bne.w   loc_E52DA
                move.w  (s_gamepad_input).l,d0
                andi.w  #$7000,d0
                beq.w   loc_E52DA
                tst.w   $10(a2)
                beq.s   loc_E5962
                move.l  $1E(a5),d0
                asr.l   #1,d0
                move.l  d0,$1E(a5)
                move.l  #$20000,d2
                move.l  #$FFFD6000,$22(a5)
                bra.s   loc_E5970
; ---------------------------------------------------------------------------

loc_E5962:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+80E↑j
                move.l  #$20000,d2
                move.l  #$FFFA8000,$22(a5)

loc_E5970:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+828↑j
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_E597C
                neg.l   d2

loc_E597C:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+840↑j
                add.l   d2,$1E(a5)
                pea     (2).w
                pea     (6).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                pea     ($66).w
                bra.w   loc_E544C
; ---------------------------------------------------------------------------

loc_E599C:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+16E↑o
                clr.w   d2
                movea.l #$FF028E,a4

loc_E59A4:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+BE2↓j
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_E59C0
                moveq   #3,d1
                cmp.w   d1,d0
                beq.s   loc_E59D4
                moveq   #5,d1
                cmp.w   d1,d0
                beq.s   loc_E59E8
                bra.s   loc_E59D4
; ---------------------------------------------------------------------------

loc_E59C0:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+878↑j
                tst.w   d2
                bne.s   loc_E59CC
                movea.l #dword_C16E0,a3
                bra.s   loc_E59FA
; ---------------------------------------------------------------------------

loc_E59CC:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+88A↑j
                movea.l #dword_C16EC,a3
                bra.s   loc_E59FA
; ---------------------------------------------------------------------------

loc_E59D4:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+87E↑j
                                        ; RunPlayerCollision_LavaPowerhouse+886↑j
                tst.w   d2
                bne.s   loc_E59E0
                movea.l #dword_C16F8,a3
                bra.s   loc_E59FA
; ---------------------------------------------------------------------------

loc_E59E0:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+89E↑j
                movea.l #dword_C1704,a3
                bra.s   loc_E59FA
; ---------------------------------------------------------------------------

loc_E59E8:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+884↑j
                tst.w   d2
                bne.s   loc_E59F4
                movea.l #off_C1710,a3
                bra.s   loc_E59FA
; ---------------------------------------------------------------------------

loc_E59F4:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+8B2↑j
                movea.l #dword_C171C,a3

loc_E59FA:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+892↑j
                                        ; RunPlayerCollision_LavaPowerhouse+89A↑j ...
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_E5A32
                move.w  $12(a2),d0
                sub.w   4(a3),d0
                move.w  d0,($FF0288).l
                move.w  6(a3),d0
                add.w   $14(a2),d0
                move.w  d0,($FF028A).l
                move.w  $12(a2),d0
                sub.w   (a3),d0
                move.w  d0,($FF028C).l
                move.w  2(a3),d0
                bra.s   loc_E5A5E
; ---------------------------------------------------------------------------

loc_E5A32:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+8CA↑j
                move.w  (a3),d0
                add.w   $12(a2),d0
                move.w  d0,($FF0288).l
                move.w  2(a3),d0
                add.w   $14(a2),d0
                move.w  d0,($FF028A).l
                move.w  4(a3),d0
                add.w   $12(a2),d0
                move.w  d0,($FF028C).l
                move.w  6(a3),d0

loc_E5A5E:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+8F8↑j
                add.w   $14(a2),d0
                move.w  d0,(a4)
                clr.w   ($FF0290).l
                pea     var_6(a6)
                move.l  a5,-(sp)
                pea     ($FF0288).l
                jsr     ResolveCollisionWithLineSegment
                lea     $C(sp),sp
                tst.l   d0
                beq.w   loc_E5D14
                moveq   #1,d3
                cmpi.b  #1,9(a2)
                bne.s   loc_E5AA4
                tst.l   $22(a5)
                ble.s   loc_E5AA4
                move.w  #$100,($FF0290).l
                ori.b   #8,$C(a5)

loc_E5AA4:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+956↑j
                                        ; RunPlayerCollision_LavaPowerhouse+95C↑j
                tst.b   8(a2)
                bne.w   loc_E5CCE
                tst.l   $22(a5)
                ble.w   loc_E5B70
                cmpi.b  #3,9(a2)
                bne.w   loc_E5B70
                tst.b   $A(a2)
                beq.s   loc_E5B1E
                cmpi.l  #$20000,$22(a5)
                ble.s   loc_E5B1E
                move.l  d3,-(sp)
                pea     ($FF0288).l
                move.l  a5,-(sp)
                jsr     PlayerCollisionTest
                move.l  $1E(a5),d0
                asr.l   #3,d0
                move.l  d0,$1E(a5)
                move.l  $22(a5),d0
                asr.l   #3,d0
                move.l  d0,$22(a5)
                move.l  a2,-(sp)
                jsr     sub_E3086
                clr.b   $A(a2)
                clr.w   $C(a2)
                jsr     Player_UpdateFacingFlag
                pea     (dword_3A98).w
                jsr     AwardScore
                lea     $14(sp),sp
                pea     ($7B).w
                bra.w   loc_E544C
; ---------------------------------------------------------------------------

loc_E5B1E:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+98A↑j
                                        ; RunPlayerCollision_LavaPowerhouse+994↑j
                move.l  d3,-(sp)
                pea     ($FF0288).l
                move.l  a5,-(sp)
                jsr     PlayerCollisionTest
                pea     (2).w
                pea     (off_8).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                move.w  #$80,($FF0290).l
                tst.b   $A(a2)
                bne.w   loc_E52DA
                move.b  #1,$A(a2)
                move.w  #$12C,$C(a2)
                tst.w   $10(a2)
                beq.s   loc_E5B68
                moveq   #$1B,d0
                bra.s   loc_E5B6A
; ---------------------------------------------------------------------------

loc_E5B68:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+A2A↑j
                moveq   #$1C,d0

loc_E5B6A:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+A2E↑j
                move.l  d0,-(sp)
                bra.w   loc_E5478
; ---------------------------------------------------------------------------

loc_E5B70:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+978↑j
                                        ; RunPlayerCollision_LavaPowerhouse+982↑j
                tst.l   $22(a5)
                bge.w   loc_E5CBA
                tst.w   d2
                beq.w   loc_E5CBA
                cmpi.b  #3,9(a2)
                bne.w   loc_E5C42
                move.w  $12(a2),d2
                sub.w   $26(a5),d2
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_E5B9C
                neg.w   d2

loc_E5B9C:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+A60↑j
                cmpi.l  #$FFFD0000,$22(a5)
                bge.s   loc_E5BF0
                move.w  d2,d0
                ext.l   d0
                moveq   #0,d1
                move.b  $16(a2),d1
                lsr.l   #2,d1
                cmp.l   d1,d0
                bge.s   loc_E5BF0
                pea     (2).w
                pea     (9).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #5,9(a2)
                move.w  #$A,$C(a2)
                move.l  #off_124F8,-(sp)
                jsr     AwardScore
                pea     ($7B).w
                jsr     GEMS_StartSound
                lea     $14(sp),sp
                bra.w   loc_E6032
; ---------------------------------------------------------------------------

loc_E5BF0:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+A6C↑j
                                        ; RunPlayerCollision_LavaPowerhouse+A7C↑j
                move.l  d3,-(sp)
                pea     ($FF0288).l
                move.l  a5,-(sp)
                jsr     PlayerCollisionTest
                pea     (2).w
                pea     (7).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $28(a5),d0
                addi.w  #-8,d0
                move.l  d0,-(sp)
                move.w  $26(a5),d0
                move.l  d0,-(sp)
                pea     (off_C0BA4).l
                jsr     AnimObj_InitialiseInstance
                pea     (byte_1388).w
                jsr     AwardScore
                lea     $30(sp),sp
                bra.w   loc_E5D0C
; ---------------------------------------------------------------------------

loc_E5C42:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+A4C↑j
                move.l  d3,-(sp)
                pea     ($FF0288).l
                move.l  a5,-(sp)
                jsr     PlayerCollisionTest
                move.l  $1E(a5),d0
                asr.l   #2,d0
                move.l  d0,$1E(a5)
                move.l  $22(a5),d0
                asr.l   #2,d0
                move.l  d0,$22(a5)
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $28(a5),d0
                addi.w  #-8,d0
                move.l  d0,-(sp)
                move.w  $26(a5),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                pea     ($5E).w
                jsr     GEMS_StartSound
                lea     $24(sp),sp
                addq.b  #1,$B(a2)
                cmpi.b  #3,$B(a2)
                bne.s   loc_E5CB2
                move.l  a2,-(sp)
                jsr     sub_E3056
                addq.l  #4,sp
                pea     (off_24).w
                bra.w   loc_E5478
; ---------------------------------------------------------------------------

loc_E5CB2:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+B66↑j
                pea     ($D).w
                bra.w   loc_E5478
; ---------------------------------------------------------------------------

loc_E5CBA:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+A3C↑j
                                        ; RunPlayerCollision_LavaPowerhouse+A42↑j
                move.l  d3,-(sp)
                pea     ($FF0288).l
                move.l  a5,-(sp)
                jsr     PlayerCollisionTest
                bra.w   loc_E56F4
; ---------------------------------------------------------------------------

loc_E5CCE:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+970↑j
                move.l  d3,-(sp)
                pea     ($FF0288).l
                move.l  a5,-(sp)
                jsr     PlayerCollisionTest
                lea     $C(sp),sp
                tst.w   d2
                beq.w   loc_E52DA
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $28(a5),d0
                addi.w  #-8,d0
                move.l  d0,-(sp)
                move.w  $26(a5),d0
                move.l  d0,-(sp)
                pea     (off_C0BA4).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp

loc_E5D0C:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+B06↑j
                pea     ($79).w
                bra.w   loc_E544C
; ---------------------------------------------------------------------------

loc_E5D14:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+94A↑j
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_E59A4
                bra.w   loc_E5E24
; ---------------------------------------------------------------------------

loc_E5D22:                              ; DATA XREF: RunPlayerCollision_LavaPowerhouse+184↑o
                tst.b   8(a2)
                beq.w   loc_E5E24
                tst.l   $22(a5)
                blt.w   loc_E5E24
                cmpi.b  #3,9(a2)
                bge.w   loc_E5DF0
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                subi.l  #$3C,d0 ; '<'
                move.w  $28(a5),d1
                ext.l   d1
                cmp.l   d1,d0
                bgt.w   loc_E6032
                clr.l   -(sp)
                pea     (off_30).w
                pea     (off_10).w
                move.w  $7A(a2),d0
                addi.w  #-$18,d0
                move.l  d0,-(sp)
                move.w  $78(a2),d0
                move.l  d0,-(sp)
                pea     (off_C0C7C).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                movea.l (a2),a0
                addi.w  #$10,$A(a0)
                movea.l $22(a2),a0
                addi.w  #$10,$A(a0)
                addq.b  #1,9(a2)
                clr.w   $C(a2)
                move.w  $28(a5),d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                addq.w  #8,d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                lea     $24(sp),sp
                clr.l   $1E(a5)
                cmpi.b  #3,9(a2)
                beq.s   loc_E5DD2
                pea     ($1E).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                move.l  #$FFF88000,$22(a5)
                bra.s   loc_E5DE6
; ---------------------------------------------------------------------------

loc_E5DD2:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+C82↑j
                pea     ($1F).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                move.l  #$FFFE0000,$22(a5)

loc_E5DE6:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+C98↑j
                ori.b   #8,$C(a5)
                bra.w   loc_E52DA
; ---------------------------------------------------------------------------

loc_E5DF0:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+C00↑j
                clr.l   $1E(a5)
                if REGION_EU_CODE
                cmpi.l  #$80000,$22(a5)
                else
                cmpi.l  #$80000,$22(a5)
                endc
                ble.s   loc_E5E06
                if REGION_EU_CODE
                move.l  #$80000,$22(a5)
                else
                move.l  #$80000,$22(a5)
                endc

loc_E5E06:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+CC4↑j
                move.w  $28(a5),d0
                move.l  d0,-(sp)
                move.w  $56(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                ori.b   #2,$C(a5)
                bra.w   loc_E52DA
; ---------------------------------------------------------------------------

loc_E5E24:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+B8↑j
                                        ; RunPlayerCollision_LavaPowerhouse+EE↑j ...
                if REGION_EU_CODE
                addq.w  #$1,d3
loc_E5E26:
                cmp.w   d7,d3
                blt.w   loc_E51CA
                else
                addq.w  #1,d4

loc_E5E26:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+8E↑j
                cmp.w   d7,d4
                blt.w   loc_E51CA
                endc
RunPlayerCollision_LavaPowerhouse_Loop1Done:            ; (OPT_LP_COLLISION_LOOP)
                tst.l   ($FF0294).l
                beq.s   loc_E5E4C
                movea.l ($FF0294).l,a0
                cmpi.b  #7,8(a0)
                bne.s   loc_E5E4C
                movea.l ($FF0294).l,a0
                clr.b   8(a0)

loc_E5E4C:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+CFA↑j
                                        ; RunPlayerCollision_LavaPowerhouse+D08↑j
                if REGION_EU_CODE
                clr.w   d3
                move.w  d3,d0
                else
                clr.w   d4
                move.w  d4,d0
                endc
                ext.l   d0
                add.l   d0,d0
                movea.l #$FFF10C,a0
                adda.l  d0,a0
                movea.l a0,a4
                bra.w   loc_E6028
; ---------------------------------------------------------------------------

loc_E5E62:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+EF6↓j
                if OPT_LP_RADIAL_LOOP
                jmp     RunPlayerCollision_LavaPowerhouse_Loop2_Opt ; $FFF10C list loop up to the radial test call (src/opt/opt_end.asm)
                else
                move.w  (a4)+,d0
                ext.l   d0
                move.l  d0,d1
                endc
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a2
                movea.l $1C(a2),a3
                move.l  a3,d0
                if REGION_EU_CODE
                beq.w   eu_0E598A
                else
                beq.w   loc_E6026
                endc
                tst.b   8(a2)
                if REGION_EU_CODE
                beq.w   eu_0E598A
                else
                beq.w   loc_E6026
                endc
                cmpi.b  #2,9(a2)
                if REGION_EU_CODE
                bge.w   eu_0E598A
                else
                bge.w   loc_E6026
                endc
                movea.l (a2),a0
                move.w  8(a0),d0
                add.w   (a3),d0
                move.w  d0,($FF0288).l
                movea.l (a2),a0
                move.w  $A(a0),d0
                add.w   2(a3),d0
                move.w  d0,($FF028A).l
                move.w  4(a3),($FF028C).l
                move.w  8(a3),($FF0290).l
RunPlayerCollision_LavaPowerhouse_Radial:               ; (OPT_LP_RADIAL_LOOP)
                pea     var_6(a6)
                move.l  a5,-(sp)
                pea     ($FF0288).l
                jsr     Collision_RadialTest
                lea     $C(sp),sp
                tst.l   d0
                if REGION_EU_CODE
                beq.w   eu_0E598A
                else
                beq.w   loc_E6026
                endc
                move.l  $22(a5),d2
                pea     (3).w
                pea     ($FF0288).l
                move.l  a5,-(sp)
                jsr     PlayerCollisionTest
                cmpi.b  #$D,$E(a2)
                bne.s   loc_E5F14
                tst.l   d2
                blt.s   loc_E5F14
                tst.l   $22(a5)
                bgt.s   loc_E5F14
                clr.l   $1E(a5)
                move.l  #$FFFB0000,$22(a5)
                bra.s   loc_E5F2E
; ---------------------------------------------------------------------------

loc_E5F14:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+DC2↑j
                                        ; RunPlayerCollision_LavaPowerhouse+DC6↑j ...
                tst.l   $22(a5)
                ble.s   loc_E5F2E
                move.l  $1E(a5),d0
                asr.l   #2,d0
                move.l  d0,$1E(a5)
                move.l  $22(a5),d0
                asr.l   #2,d0
                move.l  d0,$22(a5)

loc_E5F2E:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+DDA↑j
                                        ; RunPlayerCollision_LavaPowerhouse+DE0↑j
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
                addi.b  #$1A,d0
                move.l  d0,-(sp)
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                cmpi.b  #$1B,$E(a2)
                if REGION_EU_CODE
                bne.w   loc_E5FF0
                else
                bne.s   loc_E5FF0
                endc
                move.l  a2,-(sp)
                jsr     FlipNextAnimObj
                cmpi.w  #2,$10(a2)
                bne.s   loc_E5F90
                tst.b   $47(a5)
                beq.s   loc_E5FB4

loc_E5F90:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+E50↑j
                cmpi.w  #3,$10(a2)
                bne.s   loc_E5FA2
                cmpi.b  #3,($FF927F).l
                blt.s   loc_E5FB4

loc_E5FA2:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+E5E↑j
                cmpi.w  #4,$10(a2)
                bne.s   loc_E5FCC
                cmpi.b  #3,($FF9307).l
                bge.s   loc_E5FCC

loc_E5FB4:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+E56↑j
                                        ; RunPlayerCollision_LavaPowerhouse+E68↑j
                move.b  #2,8(a2)
                cmpi.w  #2,$10(a2)
                bne.s   loc_E5FC6
                moveq   #$23,d0 ; '#'
                bra.s   loc_E5FC8
; ---------------------------------------------------------------------------

loc_E5FC6:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+E88↑j
                moveq   #$25,d0 ; '%'

loc_E5FC8:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+E8C↑j
                move.l  d0,-(sp)
                bra.s   loc_E5FD0
; ---------------------------------------------------------------------------

loc_E5FCC:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+E70↑j
                                        ; RunPlayerCollision_LavaPowerhouse+E7A↑j
                pea     ($15).w

loc_E5FD0:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+E92↑j
                jsr     Level_TriggerOSDMessage
                if REGION_EU_CODE
                addq.l  #$8,a7
                cmpi.w  #$3,$10(a2)
                blt.s   eu_0E593A
                move.w  $28(a5),d0
                cmp.w   $14(a2),d0
                blt.s   eu_0E5948
eu_0E593A:
                move.l  #$C350,-(a7)
                else
                move.l  #$C350,-(sp)
                endc
                jsr     AwardScore
                if REGION_EU_CODE
                addq.l  #$4,a7
eu_0E5948:
                pea     ($77).w
                else
                pea     ($77).w
                endc
                jsr     GEMS_StopSong
                if REGION_EU_CODE
                addq.l  #$4,a7
                else
                lea     $10(sp),sp
                endc

loc_E5FF0:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+E40↑j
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
                pea     (off_78).w
                jsr     GEMS_StartSound
                lea     $18(sp),sp
                pea     ($6A).w
                bra.w   loc_E544C
; ---------------------------------------------------------------------------

loc_E6026:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+D46↑j
                                        ; RunPlayerCollision_LavaPowerhouse+D4E↑j ...
                if REGION_EU_CODE
eu_0E598A:
                addq.w  #$1,d3
loc_E6028:
                cmp.w   ($FFF1E8).l,d3
                else
                addq.w  #1,d4

loc_E6028:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+D26↑j
                cmp.w   ($FFF1E8).l,d4
                endc
                blt.w   loc_E5E62

loc_E6032:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+522↑j
                                        ; RunPlayerCollision_LavaPowerhouse+572↑j ...
                moveq   #0,d0

loc_E6034:                              ; CODE XREF: RunPlayerCollision_LavaPowerhouse+1A4↑j
                movem.l var_3C(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function RunPlayerCollision_LavaPowerhouse


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

PlayerCollidesWithObjectInFF589C_LavaPowerhouse:                              ; CODE XREF: Player_UpdateCollisions_2+34↑p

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
                bra.w   loc_E622A
; ---------------------------------------------------------------------------

loc_E6090:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+1F2↓j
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
                beq.w   loc_E6228
                move.w  (a3),d2
                add.w   $12(a2),d2
                move.w  2(a3),d4
                add.w   $14(a2),d4
                move.w  4(a3),d5
                add.w   $12(a2),d5
                move.w  6(a3),d3
                add.w   $14(a2),d3
                cmp.w   d5,d2
                ble.s   loc_E60D6
                move.w  d2,d0
                bra.s   loc_E60D8
; ---------------------------------------------------------------------------

loc_E60D6:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+92↑j
                move.w  d5,d0

loc_E60D8:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+96↑j
                ext.l   d0
                move.w  var_C(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_E6228
                cmp.w   d5,d2
                bge.s   loc_E60EE
                move.w  d2,d0
                bra.s   loc_E60F0
; ---------------------------------------------------------------------------

loc_E60EE:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+AA↑j
                move.w  d5,d0

loc_E60F0:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+AE↑j
                ext.l   d0
                move.w  var_8(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_E6228
                cmp.w   d3,d4
                ble.s   loc_E6106
                move.w  d4,d0
                bra.s   loc_E6108
; ---------------------------------------------------------------------------

loc_E6106:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+C2↑j
                move.w  d3,d0

loc_E6108:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+C6↑j
                ext.l   d0
                move.w  var_A(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.w   loc_E6228
                cmp.w   d3,d4
                bge.s   loc_E611E
                move.w  d4,d0
                bra.s   loc_E6120
; ---------------------------------------------------------------------------

loc_E611E:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+DA↑j
                move.w  d3,d0

loc_E6120:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+DE↑j
                ext.l   d0
                move.w  var_6(a6),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.w   loc_E6228
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$1D,d1
                cmp.w   d1,d0
                beq.s   loc_E6148
                moveq   #$14,d1
                cmp.w   d1,d0
                beq.w   loc_E6218
                bra.w   loc_E6228
; ---------------------------------------------------------------------------

loc_E6148:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+FC↑j
                move.w  $12(a2),d2
                sub.w   $26(a5),d2
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_E615C
                neg.w   d2

loc_E615C:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+11A↑j
                cmpi.w  #$10,d2
                bgt.s   loc_E6166
                moveq   #0,d0
                bra.s   loc_E6168
; ---------------------------------------------------------------------------

loc_E6166:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+122↑j
                moveq   #1,d0

loc_E6168:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+126↑j
                move.b  d0,d2
                movea.l (a2),a0
                tst.b   $2F(a0)
                bne.s   loc_E6180
                tst.b   d2
                bne.s   loc_E6180
                move.l  a2,-(sp)
                bsr.w   sub_E510A
                addq.l  #4,sp
                bra.s   loc_E61A0
; ---------------------------------------------------------------------------

loc_E6180:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+132↑j
                                        ; PlayerCollidesWithObjectInFF589C_LavaPowerhouse+136↑j
                movea.l (a2),a0
                tst.b   $2F(a0)
                beq.s   loc_E61A0
                tst.b   d2
                beq.s   loc_E61A0
                pea     (2).w
                pea     ($B).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E61A0:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+140↑j
                                        ; PlayerCollidesWithObjectInFF589C_LavaPowerhouse+148↑j ...
                movea.l $44(a2),a0
                tst.b   $30(a0)
                beq.w   loc_E6228
                movea.l $44(a2),a0
                clr.b   $30(a0)
                movea.l (a2),a0
                tst.b   $2F(a0)
                beq.s   loc_E61D0
                pea     (2).w
                pea     ($B).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E61D0:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+17C↑j
                move.w  #$180A,$C(a5)
                pea     (off_14).w
                pea     (off_C).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                move.w  #$1E,(s_global_timer_countdown).l
                clr.l   $1E(a5)
                tst.b   d2
                beq.s   loc_E6200
                move.l  #$FFF60000,$22(a5)
                bra.s   loc_E6208
; ---------------------------------------------------------------------------

loc_E6200:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+1B6↑j
                move.l  #$FFFC0000,$22(a5)

loc_E6208:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+1C0↑j
                pea     ($66).w
                jsr     GEMS_StartSound

loc_E6212:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+1E8↓j
                addq.l  #4,sp
                moveq   #1,d0
                bra.s   loc_E6236
; ---------------------------------------------------------------------------

loc_E6218:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+102↑j
                movea.l (a2),a0
                tst.b   $31(a0)
                beq.s   loc_E6228
                move.l  a2,-(sp)
                bsr.w   LavaPowerhouse_SteamArena_SteamBoost
                bra.s   loc_E6212
; ---------------------------------------------------------------------------

loc_E6228:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+6E↑j
                                        ; PlayerCollidesWithObjectInFF589C_LavaPowerhouse+A4↑j ...
                addq.w  #1,d6

loc_E622A:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+4E↑j
                cmp.w   ($FF5688).l,d6
                blt.w   loc_E6090
                moveq   #0,d0

loc_E6236:                              ; CODE XREF: PlayerCollidesWithObjectInFF589C_LavaPowerhouse+1D8↑j
                movem.l var_30(a6),d2-d6/a2-a5
                unlk    a6
                rts
; End of function PlayerCollidesWithObjectInFF589C_LavaPowerhouse
