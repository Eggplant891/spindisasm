; ---------------------------------------------------------------------------
; Lava Powerhouse: RunUpdate_LavaPowerhouse, LavaPowerhouse_EscapedFromChain, sub_E2F94, Level_InitialisePersistentVars_LavaPowerhouse ...
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

                feature_default REGION_EU_CODE
                feature_default OPT_OBJECT_OFFSETS

                feature_default OPT_LEVEL_DISPATCH

                feature_default OPT_LP_OBJECT_LOOP

                feature_default OPT_OBJECT_ADDRESSES
                feature_default OPT_LP_HANDLERS

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

RunUpdate_LavaPowerhouse:                              ; CODE XREF: RunCurrentLevelUpdate:loc_D447E↑p

var_34          = -$34
var_A           = -$A
var_8           = -8
var_6           = -6
var_4           = -4
var_2           = -2

                link    a6,#-$C
                movem.l d2-d7/a2-a5,-(sp)
                move.w  (s_camera_y_pos).l,d0
                addi.w  #-4,d0
                move.w  d0,var_8(a6)
                move.w  (s_camera_y_pos).l,d0
                addi.w  #$FC,d0
                move.w  d0,var_A(a6)
                move.w  (s_camera_x_pos).l,d0
                addi.w  #-$28,d0
                move.w  d0,var_4(a6)
                move.w  (s_camera_x_pos).l,d0
                addi.w  #$15C,d0
                move.w  d0,var_6(a6)
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a4
                tst.l   ($FF74E0).l
                beq.s   loc_E211E
                movea.l ($FF74E0).l,a0
                tst.w   $C(a0)
                beq.s   loc_E20E6
                movea.l ($FF74E0).l,a0
                subq.w  #1,$C(a0)
                bra.s   loc_E211E
; ---------------------------------------------------------------------------

loc_E20E6:                              ; CODE XREF: RunUpdate_LavaPowerhouse+6E↑j
                move.b  $C(a4),d0
                btst    #0,d0
                bne.s   loc_E211E
                movea.l ($FF74E0).l,a0
                movea.l (a0),a0
                tst.b   $2F(a0)
                beq.s   loc_E211E
                pea     (2).w
                pea     ($B).w
                movea.l ($FF74E0).l,a0
                move.l  (a0),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.l   ($FF74E0).l

loc_E211E:                              ; CODE XREF: RunUpdate_LavaPowerhouse+62↑j
                                        ; RunUpdate_LavaPowerhouse+7A↑j ...
                if OPT_LP_OBJECT_LOOP
                if OPT_OBJECT_ADDRESSES
                if OPT_LP_HANDLERS
                jmp     RunUpdate_LavaPowerhouse_LoopStart_Opt4 ; as _Opt3, and makes sure the handler table is there
                else
                jmp     RunUpdate_LavaPowerhouse_LoopStart_Opt3 ; a5 walks the list of object addresses
                endc
                else
                jmp     RunUpdate_LavaPowerhouse_LoopStart_Opt2 ; a5 walks the object list (src/opt/opt_end.asm)
                endc
                nop                             ; keeps the size of the two below
                else
                clr.w   var_2(a6)
                bra.w   loc_E2F7C
                endc
; ---------------------------------------------------------------------------

loc_E2126:                              ; CODE XREF: RunUpdate_LavaPowerhouse+F1C↓j
; Optimised object dispatch (src/opt/opt.asm): word arithmetic and a
; zero-extended type replace the long ext/shift sequence, same registers
; on entry to each handler (a0 = a2 = object, a3 = (a2), d1 = max type).
                if OPT_LP_OBJECT_LOOP=0
                move.w  var_2(a6),d0
                endc
                if OPT_LP_HANDLERS
                ; Each object's handler from the table kept at a fixed distance
                ; before OBJ_LIST (LVH_TABLE, src/opt/opt_end.asm); the same
                ; registers on entry to each handler as below
                movea.l (a5)+,a0
RunUpdate_LavaPowerhouse_HaveObject:                    ; (only the unused RunUpdate_LavaPowerhouse_Next_Opt)
                move.w  -$202(a5),d0                    ; LVH_TABLE entry (low word) of the entry just read
                movea.l a0,a2
                movea.l (a2),a3
                moveq   #$14,d1
                jmp     off_E216A(pc,d0.w)
                dcb.w   26,$FFFF                    ; keeps off_E216A where it was
                else
                if OPT_LEVEL_DISPATCH
                if OPT_LP_OBJECT_LOOP
                if OPT_OBJECT_ADDRESSES
                movea.l (a5)+,a0                        ; the list holds object addresses
                else
                move.w  (a5)+,d0                        ; a5 = the object's entry in the update list
                endc
                else
                add.w   d0,d0
                movea.l #s_game_object_id_array,a0
                move.w  (a0,d0.w),d0
                endc
RunUpdate_LavaPowerhouse_HaveObject:                    ; d0 = the object's entry in the update list
                if OPT_OBJECT_OFFSETS=0
                move.w  d0,d1
                lsl.w   #4,d0
                add.w   d1,d0
                add.w   d0,d0                           ; * sizeof(GameObject) ($22)
                endc                                    ; (OPT_OBJECT_OFFSETS: the list holds the offsets)
                if OPT_OBJECT_ADDRESSES=0
                movea.l #s_game_object_array,a0
                adda.w  d0,a0
                endc
                movea.l a0,a2
                movea.l (a2),a3
                moveq   #0,d0
                move.b  $E(a2),d0
                subq.w  #7,d0
                moveq   #$14,d1
                cmp.w   d1,d0
                bhi.w   loc_E2F78
                add.w   d0,d0
                move.w  off_E216A(pc,d0.w),d0
                jmp     off_E216A(pc,d0.w)
                if OPT_LP_OBJECT_LOOP
                dcb.w   7,$FFFF                         ; for the shorter list read above
                endc
                if OPT_OBJECT_ADDRESSES
                dcb.w   4,$FFFF                         ; for the base add left out above
                endc
                if OPT_OBJECT_OFFSETS
                dcb.w   7,$FFFF
                else
                dcb.w   3,$FFFF
                endc
                else
                ext.l   d0
                add.l   d0,d0
                movea.l #s_game_object_id_array,a0
                move.w  (a0,d0.l),d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a2
                movea.l (a2),a3
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #7,d0
                moveq   #$14,d1
                cmp.l   d1,d0
                bhi.w   loc_E2F78
                add.l   d0,d0
                move.w  off_E216A(pc,d0.l),d0
                jmp     off_E216A(pc,d0.w)
                endc
; ---------------------------------------------------------------------------
                endc
off_E216A:      dc.w loc_E2A5E-*        ; DATA XREF: RunUpdate_LavaPowerhouse+F8↑r
                                        ; RunUpdate_LavaPowerhouse:off_E216A↓o ...
                dc.w loc_E2F78-off_E216A
                dc.w loc_E2F78-off_E216A
                dc.w loc_E2F78-off_E216A
                dc.w loc_E222C-off_E216A
                dc.w loc_E2F78-off_E216A
                dc.w loc_E251E-off_E216A
                dc.w loc_E2B28-off_E216A
                dc.w loc_E2F78-off_E216A
                dc.w loc_E2F78-off_E216A
                dc.w loc_E2F78-off_E216A
                dc.w loc_E2F78-off_E216A
                dc.w loc_E2F78-off_E216A
                dc.w loc_E2194-off_E216A
                dc.w loc_E2E1A-off_E216A
                dc.w loc_E26E8-off_E216A
                dc.w loc_E2C96-off_E216A
                dc.w loc_E2B66-off_E216A
                dc.w loc_E2E28-off_E216A
                dc.w loc_E2F78-off_E216A
                dc.w loc_E2358-off_E216A
; ---------------------------------------------------------------------------

loc_E2194:                              ; DATA XREF: RunUpdate_LavaPowerhouse+11A↑o
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.w   loc_E2F78
                move.w  8(a3),d2
                addi.w  #-$40,d2
                move.w  8(a3),d3
                addi.w  #$40,d3 ; '@'
                move.w  $A(a3),d7
                addi.w  #-$68,d7
                move.w  $A(a3),d6
                cmp.w   var_4(a6),d3
                blt.s   loc_E21D4
                cmp.w   var_6(a6),d2
                bgt.s   loc_E21D4
                cmp.w   var_8(a6),d6
                blt.s   loc_E21D4
                cmp.w   var_A(a6),d7
                ble.s   loc_E2200

loc_E21D4:                              ; CODE XREF: RunUpdate_LavaPowerhouse+156↑j
                                        ; RunUpdate_LavaPowerhouse+15C↑j ...
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a2,d0.l),a0
                movea.l a0,a3

loc_E21E8:                              ; CODE XREF: RunUpdate_LavaPowerhouse+190↓j
                movea.l (a3),a0
                andi.w  #$7FFF,$24(a0)
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_E21E8
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2200:                              ; CODE XREF: RunUpdate_LavaPowerhouse+168↑j
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a2,d0.l),a0
                movea.l a0,a3

loc_E2214:                              ; CODE XREF: RunUpdate_LavaPowerhouse+1BC↓j
                movea.l (a3),a0
                ori.w   #$8000,$24(a0)
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_E2214
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E222C:                              ; DATA XREF: RunUpdate_LavaPowerhouse+108↑o
                cmpi.b  #6,(s_lava_powerhouse_level_mode).l
                if REGION_EU_CODE
                bne.w   loc_E22C4
                else
                bne.w   loc_E2F78
                endc
                tst.w   $10(a2)
                bne.w   loc_E22C4
                cmpi.b  #5,$A(a2)
                bge.s   loc_E2288
                tst.b   9(a2)
                ble.s   loc_E226A
                addq.w  #1,$12(a2)
                addq.w  #1,8(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$38,$C(a2) ; '8'
                blt.s   loc_E2288
                move.b  #$FF,9(a2)
                bra.s   loc_E2288
; ---------------------------------------------------------------------------

loc_E226A:                              ; CODE XREF: RunUpdate_LavaPowerhouse+1E2↑j
                subq.w  #1,$12(a2)
                subq.w  #1,8(a3)
                subq.w  #1,$C(a2)
                move.w  $C(a2),d0
                ext.l   d0
                moveq   #$FFFFFFC8,d1
                cmp.l   d0,d1
                blt.s   loc_E2288
                move.b  #1,9(a2)

loc_E2288:                              ; CODE XREF: RunUpdate_LavaPowerhouse+1DC↑j
                                        ; RunUpdate_LavaPowerhouse+1F6↑j ...
                if OPT_LP_OBJECT_LOOP
                jmp     RunUpdate_LavaPowerhouse_E2288_Opt ; the same, keeping a5 (the object list pointer)
                else
                movea.l #$FF8EE0,a5
                endc
                addq.w  #1,$C(a5)
                cmpi.w  #$C8,$C(a5)
                blt.s   loc_E22C4
                clr.w   $C(a5)
                pea     (2).w
                pea     ($F).w
                move.l  (a5),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     ($F).w
                move.l  $22(a5),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp

loc_E22C4:                              ; CODE XREF: RunUpdate_LavaPowerhouse+1D2↑j
                                        ; RunUpdate_LavaPowerhouse+22E↑j
                move.b  $A(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #5,d1
                cmp.w   d1,d0
                beq.s   loc_E22DC
                moveq   #6,d1
                cmp.w   d1,d0
                beq.s   loc_E22FA
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E22DC:                              ; CODE XREF: RunUpdate_LavaPowerhouse+266↑j
                tst.w   ($FFF1EA).l
                bne.w   loc_E2F78
                clr.w   $C(a2)
                move.b  #6,$A(a2)
                ori.w   #$8000,$24(a3)
                if REGION_EU_CODE
                move.w  #$50,$38(a3)
                bra.w   loc_E2F78
                else
                bra.w   loc_E2F78
                endc
; ---------------------------------------------------------------------------

loc_E22FA:                              ; CODE XREF: RunUpdate_LavaPowerhouse+26C↑j
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,8(a3)
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,$A(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$64,$C(a2) ; 'd'
                blt.w   loc_E2F78
                if REGION_EU_CODE
                pea     ($1).w
                pea     ($12).w
                move.l  a3,-(a7)
                jsr     AnimObj_PlayAnimation
                lea     $C(a7),a7
                else
                ori.w   #$8000,$22(a3)
                endc
                move.b  #7,$A(a2)
                cmpi.b  #4,($FFF1F8).l
                bne.w   loc_E2F78
                pea     (off_4).w
                jsr     Level_SetState
                addq.l  #4,sp
                bra.w   loc_E2F8A
; ---------------------------------------------------------------------------

loc_E2358:                              ; DATA XREF: RunUpdate_LavaPowerhouse+128↑o
                tst.b   8(a2)
                beq.w   loc_E2F78
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_E2F78
                add.l   d0,d0
                move.w  off_E237A(pc,d0.l),d0
                jmp     off_E237A(pc,d0.w)
; ---------------------------------------------------------------------------
off_E237A:      dc.w loc_E2382-*        ; DATA XREF: RunUpdate_LavaPowerhouse+308↑r
                                        ; RunUpdate_LavaPowerhouse:off_E237A↓o ...
                dc.w loc_E241C-off_E237A
                dc.w loc_E24B4-off_E237A
                dc.w loc_E24E4-off_E237A
; ---------------------------------------------------------------------------

loc_E2382:                              ; DATA XREF: RunUpdate_LavaPowerhouse:off_E237A↑o
                cmpi.w  #2,$10(a2)
                bge.s   loc_E23E8
                move.b  $B(a2),d0
                ext.w   d0
                sub.w   d0,8(a3)
                tst.l   4(a2)
                beq.s   loc_E23A8
                move.b  $B(a2),d0
                ext.w   d0
                movea.l 4(a2),a0
                sub.w   d0,8(a0)

loc_E23A8:                              ; CODE XREF: RunUpdate_LavaPowerhouse+32E↑j
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$40,d1 ; '@'
                cmp.l   d1,d0
                bgt.w   loc_E2F78
                move.w  #$4000,d0
                eor.w   d0,$22(a3)
                tst.l   4(a2)
                beq.s   loc_E23DA
                movea.l 4(a2),a0
                move.w  #$4000,d0
                eor.w   d0,$22(a0)

loc_E23DA:                              ; CODE XREF: RunUpdate_LavaPowerhouse+362↑j
                moveq   #1,d0
                move.b  d0,$B(a2)
                move.b  d0,9(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E23E8:                              ; CODE XREF: RunUpdate_LavaPowerhouse+31E↑j
                addq.w  #1,$A(a3)
                tst.l   4(a2)
                beq.s   loc_E23FA
                movea.l 4(a2),a0
                addq.w  #1,$A(a0)

loc_E23FA:                              ; CODE XREF: RunUpdate_LavaPowerhouse+386↑j
                move.w  $A(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                addi.l  #$10,d1
                cmp.l   d1,d0
                bne.w   loc_E2F78
                move.b  #1,9(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E241C:                              ; DATA XREF: RunUpdate_LavaPowerhouse+312↑o
                cmpi.w  #2,$10(a2)
                bge.s   loc_E2482
                move.b  $B(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                tst.l   4(a2)
                beq.s   loc_E2442
                move.b  $B(a2),d0
                ext.w   d0
                movea.l 4(a2),a0
                add.w   d0,8(a0)

loc_E2442:                              ; CODE XREF: RunUpdate_LavaPowerhouse+3C8↑j
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$40,d1 ; '@'
                cmp.l   d1,d0
                blt.w   loc_E2F78
                move.w  #$4000,d0
                eor.w   d0,$22(a3)
                tst.l   4(a2)
                beq.s   loc_E2474
                movea.l 4(a2),a0
                move.w  #$4000,d0
                eor.w   d0,$22(a0)

loc_E2474:                              ; CODE XREF: RunUpdate_LavaPowerhouse+3FC↑j
                clr.b   9(a2)
                move.b  #1,$B(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2482:                              ; CODE XREF: RunUpdate_LavaPowerhouse+3B8↑j
                subq.w  #1,$A(a3)
                tst.l   4(a2)
                beq.s   loc_E2494
                movea.l 4(a2),a0
                subq.w  #1,$A(a0)

loc_E2494:                              ; CODE XREF: RunUpdate_LavaPowerhouse+420↑j
                move.w  $A(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                subi.l  #$10,d1
                cmp.l   d1,d0

loc_E24A8:                              ; CODE XREF: RunUpdate_LavaPowerhouse+DBA↓j
                bne.w   loc_E2F78
                clr.b   9(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E24B4:                              ; DATA XREF: RunUpdate_LavaPowerhouse+314↑o
                clr.w   $C(a2)
                move.b  #3,9(a2)
                tst.l   $1E(a4)
                bge.s   loc_E24D4
                move.b  #$FD,$A(a2)

loc_E24CA:                              ; CODE XREF: RunUpdate_LavaPowerhouse+656↓j
                ori.w   #$4000,$22(a3)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E24D4:                              ; CODE XREF: RunUpdate_LavaPowerhouse+458↑j
                move.b  #3,$A(a2)

loc_E24DA:                              ; CODE XREF: RunUpdate_LavaPowerhouse+64E↓j
                andi.w  #$BFFF,$22(a3)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E24E4:                              ; DATA XREF: RunUpdate_LavaPowerhouse+316↑o
                move.b  $A(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                addq.w  #1,$C(a2)
                move.w  $C(a2),d0
                ext.l   d0
                cmpi.b  #2,8(a2)
                bne.s   loc_E2504
                moveq   #$50,d1 ; 'P'
                bra.s   loc_E250A
; ---------------------------------------------------------------------------

loc_E2504:                              ; CODE XREF: RunUpdate_LavaPowerhouse+494↑j
                move.l  #$96,d1

loc_E250A:                              ; CODE XREF: RunUpdate_LavaPowerhouse+498↑j
                cmp.l   d1,d0
                blt.w   loc_E2F78
                move.l  a2,-(sp)
                jsr     LavaPowerhouse_ActivateHipAndHop_Question

loc_E2518:                              ; CODE XREF: RunUpdate_LavaPowerhouse+67A↓j
                                        ; RunUpdate_LavaPowerhouse+99C↓j ...
                addq.l  #4,sp
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E251E:                              ; DATA XREF: RunUpdate_LavaPowerhouse+10C↑o
                tst.b   8(a2)
                beq.w   loc_E2F78
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_E2F78
                add.l   d0,d0
                move.w  off_E2540(pc,d0.l),d0
                jmp     off_E2540(pc,d0.w)
; ---------------------------------------------------------------------------
off_E2540:      dc.w loc_E2548-*        ; DATA XREF: RunUpdate_LavaPowerhouse+4CE↑r
                                        ; RunUpdate_LavaPowerhouse:off_E2540↓o ...
                dc.w loc_E25AA-off_E2540
                dc.w loc_E2690-off_E2540
                dc.w loc_E26C4-off_E2540
; ---------------------------------------------------------------------------

loc_E2548:                              ; DATA XREF: RunUpdate_LavaPowerhouse:off_E2540↑o
                move.b  #1,9(a2)
                pea     (3).w
                pea     (1).w
                jsr     Util_RandomInRange
                move.b  d0,$A(a2)
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                bne.s   loc_E256E
                neg.b   $A(a2)

loc_E256E:                              ; CODE XREF: RunUpdate_LavaPowerhouse+4FE↑j
                pea     (3).w
                pea     (1).w
                jsr     Util_RandomInRange
                move.w  d0,d2
                tst.b   $B(a2)
                ble.s   loc_E258A
                move.b  d2,d0
                neg.b   d0
                bra.s   loc_E258C
; ---------------------------------------------------------------------------

loc_E258A:                              ; CODE XREF: RunUpdate_LavaPowerhouse+518↑j
                move.b  d2,d0

loc_E258C:                              ; CODE XREF: RunUpdate_LavaPowerhouse+51E↑j
                move.b  d0,$B(a2)
                pea     ($32).w
                pea     (off_14).w
                jsr     Util_RandomInRange
                lea     $18(sp),sp
                move.w  d0,$C(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E25AA:                              ; DATA XREF: RunUpdate_LavaPowerhouse+4D8↑o
                cmpi.w  #$5DC,$A(a3)
                ble.s   loc_E25B8
                move.w  #$612,d6
                bra.s   loc_E25BC
; ---------------------------------------------------------------------------

loc_E25B8:                              ; CODE XREF: RunUpdate_LavaPowerhouse+546↑j
                move.w  #$2DA,d6

loc_E25BC:                              ; CODE XREF: RunUpdate_LavaPowerhouse+54C↑j
                move.w  d6,d7
                addi.w  #$28,d6 ; '('
                move.b  $B(a2),d0
                ext.w   d0
                add.w   d0,$A(a3)
                subq.w  #1,$C(a2)
                beq.s   loc_E25DE
                cmp.w   $A(a3),d7
                bgt.s   loc_E25DE
                cmp.w   $A(a3),d6
                bge.s   loc_E262C

loc_E25DE:                              ; CODE XREF: RunUpdate_LavaPowerhouse+566↑j
                                        ; RunUpdate_LavaPowerhouse+56C↑j
                cmp.w   $A(a3),d7
                ble.s   loc_E25EA
                move.w  d7,$A(a3)
                bra.s   loc_E25F4
; ---------------------------------------------------------------------------

loc_E25EA:                              ; CODE XREF: RunUpdate_LavaPowerhouse+578↑j
                cmp.w   $A(a3),d6
                bge.s   loc_E25F4
                move.w  d6,$A(a3)

loc_E25F4:                              ; CODE XREF: RunUpdate_LavaPowerhouse+57E↑j
                                        ; RunUpdate_LavaPowerhouse+584↑j
                pea     (3).w
                pea     (1).w
                jsr     Util_RandomInRange
                move.w  d0,d2
                tst.b   $B(a2)
                ble.s   loc_E2610
                move.b  d2,d0
                neg.b   d0
                bra.s   loc_E2612
; ---------------------------------------------------------------------------

loc_E2610:                              ; CODE XREF: RunUpdate_LavaPowerhouse+59E↑j
                move.b  d2,d0

loc_E2612:                              ; CODE XREF: RunUpdate_LavaPowerhouse+5A4↑j
                move.b  d0,$B(a2)
                pea     ($32).w
                pea     (off_14).w
                jsr     Util_RandomInRange
                lea     $10(sp),sp
                move.w  d0,$C(a2)

loc_E262C:                              ; CODE XREF: RunUpdate_LavaPowerhouse+572↑j
                move.b  $A(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                move.w  8(a3),d0
                cmpi.w  #$400,d0
                bgt.s   loc_E264A
                cmpi.w  #$200,8(a3)
                bge.w   loc_E2F78

loc_E264A:                              ; CODE XREF: RunUpdate_LavaPowerhouse+5D4↑j
                cmpi.w  #$200,8(a3)
                bge.s   loc_E2658
                move.w  #$200,d0
                bra.s   loc_E265C
; ---------------------------------------------------------------------------

loc_E2658:                              ; CODE XREF: RunUpdate_LavaPowerhouse+5E6↑j
                move.w  #$400,d0

loc_E265C:                              ; CODE XREF: RunUpdate_LavaPowerhouse+5EC↑j
                move.w  d0,8(a3)
                pea     (3).w
                pea     (1).w
                jsr     Util_RandomInRange
                addq.l  #8,sp
                move.b  d0,$A(a2)
                move.w  #$4000,d0
                eor.w   d0,$22(a3)
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                bne.w   loc_E2F78
                neg.b   $A(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2690:                              ; DATA XREF: RunUpdate_LavaPowerhouse+4DA↑o
                clr.w   $C(a2)
                move.b  #3,9(a2)
                pea     (5).w
                pea     (3).w
                jsr     Util_RandomInRange
                addq.l  #8,sp
                move.b  d0,$A(a2)
                jsr     Util_rand
                andi.w  #1,d0
                beq.w   loc_E24DA
                neg.b   $A(a2)
                bra.w   loc_E24CA
; ---------------------------------------------------------------------------

loc_E26C4:                              ; DATA XREF: RunUpdate_LavaPowerhouse+4DC↑o
                move.b  $A(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$6E,$C(a2) ; 'n'
                blt.w   loc_E2F78
                move.l  a2,-(sp)
                jsr     ResetStruct_Unknown1
                bra.w   loc_E2518
; ---------------------------------------------------------------------------

loc_E26E8:                              ; DATA XREF: RunUpdate_LavaPowerhouse+11E↑o
                tst.b   8(a2)
                beq.w   loc_E2F78
                move.b  8(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #7,d1
                cmp.l   d1,d0
                bhi.w   loc_E2F78
                add.l   d0,d0
                move.w  off_E270C(pc,d0.l),d0
                jmp     off_E270C(pc,d0.w)
; ---------------------------------------------------------------------------
off_E270C:      dc.w loc_E271C-*        ; DATA XREF: RunUpdate_LavaPowerhouse+69A↑r
                                        ; RunUpdate_LavaPowerhouse:off_E270C↓o ...
                dc.w loc_E275E-off_E270C
                dc.w loc_E27BE-off_E270C
                dc.w loc_E284E-off_E270C
                dc.w loc_E286E-off_E270C
                dc.w loc_E28D6-off_E270C
                dc.w LavaPowerhouse_EscapedFromChain-off_E270C
                dc.w loc_E2A0A-off_E270C
; ---------------------------------------------------------------------------

loc_E271C:                              ; DATA XREF: RunUpdate_LavaPowerhouse:off_E270C↑o
                pea     (1).w
                pea     ($35).w
                jsr     SetPlayerAnimation
                move.b  #2,8(a2)
                clr.l   -(sp)
                pea     (off_10).w
                pea     (off_10).w
                pea     (unk_740).w
                pea     (loc_300).w
                pea     (off_C0DFC).l
                move.l  a2,d0
                moveq   #$22,d1 ; '"'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $24(sp),sp
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E275E:                              ; DATA XREF: RunUpdate_LavaPowerhouse+6A4↑o
                movea.l (a4),a0
                cmpi.b  #1,$2F(a0)
                bne.w   loc_E2F78
                pea     (aChainUnstable).l ; "!!! CHAIN UNSTABLE !!!"
                pea     (6).w
                pea     (off_28).w
                pea     (off_4).w
                clr.l   -(sp)
                pea     (6).w
                jsr     OSD_QueueMessage
                pea     (aQuickGetOff___).l ; "QUICK, GET OFF..."
                clr.l   -(sp)
                pea     (off_3C).w
                pea     (3).w
                pea     (1).w
                pea     (2).w
                jsr     OSD_QueueMessage
                lea     $30(sp),sp
                move.b  #3,8(a2)
                move.b  #5,9(a2)
                clr.w   $C(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E27BE:                              ; DATA XREF: RunUpdate_LavaPowerhouse+6A6↑o
                move.w  (s_gamepad_input).l,d0
                andi.w  #$70,d0 ; 'p'
                bne.w   LavaPowerhouse_EscapedFromChain
                move.w  (s_gamepad_input).l,d0
                andi.w  #$C,d0
                beq.s   loc_E27E2

loc_E27D8:                              ; CODE XREF: RunUpdate_LavaPowerhouse+800↓j
                move.b  #5,8(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E27E2:                              ; CODE XREF: RunUpdate_LavaPowerhouse+76C↑j
                addq.w  #1,$C(a2)
                cmpi.w  #$96,$C(a2)
                blt.w   loc_E2F78
                pea     (unk_4080).w
                clr.l   -(sp)
                move.w  $14(a2),d0
                addi.w  #-$20,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                addi.w  #-$20,d0
                move.l  d0,-(sp)
                pea     (off_C0FB8).l
                jsr     AnimObj_InitialiseInstance
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $14(a2),d0
                addi.w  #-$20,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                addi.w  #$20,d0 ; ' '
                move.l  d0,-(sp)
                pea     (off_C0FB8).l
                jsr     AnimObj_InitialiseInstance
                lea     $28(sp),sp
                move.w  #$78,$C(a2) ; 'x'
                move.b  #4,8(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E284E:                              ; DATA XREF: RunUpdate_LavaPowerhouse+6A8↑o
                move.w  (s_gamepad_input).l,d0
                andi.w  #$70,d0 ; 'p'
                bne.w   LavaPowerhouse_EscapedFromChain
                move.w  (s_gamepad_input).l,d0
                andi.w  #$C,d0
                beq.w   loc_E2948
                bra.w   loc_E27D8
; ---------------------------------------------------------------------------

loc_E286E:                              ; DATA XREF: RunUpdate_LavaPowerhouse+6AA↑o
                move.w  (s_gamepad_input).l,d0
                andi.w  #$70,d0 ; 'p'
                bne.w   LavaPowerhouse_EscapedFromChain
                move.w  (s_gamepad_input).l,d0
                andi.w  #8,d0
                beq.s   loc_E28A2
                pea     (1).w
                pea     ($37).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                pea     (1).w
                pea     ($23).w
                bra.s   loc_E28BA
; ---------------------------------------------------------------------------

loc_E28A2:                              ; CODE XREF: RunUpdate_LavaPowerhouse+81C↑j
                pea     (1).w
                pea     ($36).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                pea     (1).w
                pea     ($22).w

loc_E28BA:                              ; CODE XREF: RunUpdate_LavaPowerhouse+836↑j
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.w   (s_camera_move_timer_remaining).l
                move.b  #6,8(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E28D6:                              ; DATA XREF: RunUpdate_LavaPowerhouse+6AC↑o
                move.w  (s_gamepad_input).l,d0
                andi.w  #$70,d0 ; 'p'
                bne.w   LavaPowerhouse_EscapedFromChain
                cmpi.b  #1,$2F(a3)
                bne.s   loc_E292C
                tst.b   $A(a2)
                blt.s   loc_E292C
                moveq   #0,d0
                move.w  (s_gamepad_input).l,d0
                move.b  $A(a2),d1
                ext.w   d1
                andi.w  #1,d1
                beq.s   loc_E290A
                moveq   #8,d1
                bra.s   loc_E290C
; ---------------------------------------------------------------------------

loc_E290A:                              ; CODE XREF: RunUpdate_LavaPowerhouse+89A↑j
                moveq   #4,d1

loc_E290C:                              ; CODE XREF: RunUpdate_LavaPowerhouse+89E↑j
                and.l   d1,d0
                beq.s   loc_E2942
                move.b  #1,$30(a3)
                movea.l (a4),a0
                move.b  #1,$30(a0)
                moveq   #1,d0
                eor.b   d0,$A(a2)
                ori.b   #$80,$A(a2)
                bra.s   loc_E2942
; ---------------------------------------------------------------------------

loc_E292C:                              ; CODE XREF: RunUpdate_LavaPowerhouse+880↑j
                                        ; RunUpdate_LavaPowerhouse+886↑j
                tst.b   $2F(a3)
                bne.s   loc_E2942
                andi.b  #$7F,$A(a2)
                clr.b   $30(a3)
                movea.l (a4),a0
                clr.b   $30(a0)

loc_E2942:                              ; CODE XREF: RunUpdate_LavaPowerhouse+8A4↑j
                                        ; RunUpdate_LavaPowerhouse+8C0↑j ...
                clr.w   (s_camera_move_timer_remaining).l

loc_E2948:                              ; CODE XREF: RunUpdate_LavaPowerhouse+7FC↑j
                addq.w  #1,$C(a2)
                cmpi.w  #$78,$C(a2) ; 'x'
                blt.w   loc_E2F78
                move.l  a2,-(sp)
                bsr.w   sub_E2018
                addq.l  #4,sp
                subq.b  #1,9(a2)
                bpl.w   loc_E2F78

LavaPowerhouse_EscapedFromChain:                              ; CODE XREF: RunUpdate_LavaPowerhouse+75E↑j
                                        ; RunUpdate_LavaPowerhouse+7EE↑j ...
                tst.b   $31(a3)
                beq.s   loc_E29B0
                move.l  #byte_20000,$1E(a4)
                cmpi.w  #$300,$26(a4)
                bge.s   loc_E2980
                neg.l   $1E(a4)

loc_E2980:                              ; CODE XREF: RunUpdate_LavaPowerhouse+910↑j
                move.l  #$FFFE8000,$22(a4)
                jsr     OSD_ClearMessageQueue
                pea     (aWhoaThatWasClo).l ; "WHOA! THAT WAS CLOSE, DUDE..."
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                pea     (2).w
                pea     (1).w
                jsr     OSD_QueueMessage
                lea     $18(sp),sp

loc_E29B0:                              ; CODE XREF: RunUpdate_LavaPowerhouse+900↑j
                movea.l (a4),a0
                clr.b   $30(a0)
                jsr     Player_UpdateFacingFlag
                tst.b   $B(a2)
                bne.s   loc_E29DC
                pea     (2).w
                pea     ($21).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.b   8(a2)
                bra.s   loc_E29F4
; ---------------------------------------------------------------------------

loc_E29DC:                              ; CODE XREF: RunUpdate_LavaPowerhouse+956↑j
                move.b  #8,8(a2)
                clr.w   $C(a2)
                clr.b   $2A(a3)
                clr.b   $2B(a3)
                ori.w   #$8000,$24(a3)

loc_E29F4:                              ; CODE XREF: RunUpdate_LavaPowerhouse+970↑j
                addq.b  #1,$B(a2)
                move.l  a2,d0
                moveq   #$22,d1 ; '"'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     FlipNextAnimObj
                bra.w   loc_E2518
; ---------------------------------------------------------------------------

loc_E2A0A:                              ; DATA XREF: RunUpdate_LavaPowerhouse+6B0↑o
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,8(a3)
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,$A(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$64,$C(a2) ; 'd'
                blt.w   loc_E2F78
                pea     (2).w
                pea     ($12).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #9,8(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2A5E:                              ; DATA XREF: RunUpdate_LavaPowerhouse:off_E216A↑o
                tst.b   8(a2)
                beq.w   loc_E2F78
                tst.l   4(a2)
                bne.s   loc_E2A76
                cmpi.b  #2,8(a2)
                ble.w   loc_E2B18

loc_E2A76:                              ; CODE XREF: RunUpdate_LavaPowerhouse+A00↑j
                move.b  8(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_E2A8E
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_E2ACA
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2A8E:                              ; CODE XREF: RunUpdate_LavaPowerhouse+A18↑j
                movea.l 4(a2),a0
                cmpi.b  #1,$2F(a0)
                bne.w   loc_E2F78
                pea     (3).w
                pea     (3).w
                move.l  4(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     ($17).w
                jsr     SetPlayerAnimation
                lea     $14(sp),sp

loc_E2AC0:                              ; CODE XREF: RunUpdate_LavaPowerhouse+B6C↓j
                                        ; RunUpdate_LavaPowerhouse+C98↓j
                move.b  #2,8(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2ACA:                              ; CODE XREF: RunUpdate_LavaPowerhouse+A1E↑j
                movea.l 4(a2),a0
                cmpi.b  #2,$2F(a0)
                bne.w   loc_E2F78
                tst.b   $47(a4)
                bne.s   loc_E2B04
                jsr     Player_UpdateFacingFlag
                move.b  #3,8(a2)
                pea     (1).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                movea.l 4(a2),a0
                move.b  #1,$30(a0)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2B04:                              ; CODE XREF: RunUpdate_LavaPowerhouse+A72↑j
                move.b  #4,8(a2)
                pea     (2).w

loc_E2B0E:                              ; CODE XREF: RunUpdate_LavaPowerhouse+D9C↓j
                jsr     Level_TriggerOSDMessage
                bra.w   loc_E2518
; ---------------------------------------------------------------------------

loc_E2B18:                              ; CODE XREF: RunUpdate_LavaPowerhouse+A08↑j
                jsr     Player_UpdateFacingFlag
                move.b  #3,8(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2B28:                              ; DATA XREF: RunUpdate_LavaPowerhouse+10E↑o
                tst.b   8(a2)
                bne.w   loc_E2F78
                tst.w   $C(a2)
                beq.w   loc_E2F78
                subq.w  #1,$C(a2)
                bne.w   loc_E2F78
                cmpi.b  #5,9(a2)
                bne.s   loc_E2B54
                move.l  a2,-(sp)
                jsr     sub_E3056
                bra.w   loc_E2518
; ---------------------------------------------------------------------------

loc_E2B54:                              ; CODE XREF: RunUpdate_LavaPowerhouse+ADC↑j
                cmpi.b  #3,9(a2)
                bne.w   loc_E2F78
                clr.b   $A(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2B66:                              ; DATA XREF: RunUpdate_LavaPowerhouse+122↑o
                tst.b   8(a2)
                beq.w   loc_E2F78
                move.b  8(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #5,d1
                cmp.l   d1,d0
                bhi.w   loc_E2C8C
                add.l   d0,d0
                move.w  off_E2B8A(pc,d0.l),d0
                jmp     off_E2B8A(pc,d0.w)
; ---------------------------------------------------------------------------
off_E2B8A:      dc.w loc_E2B96-*        ; DATA XREF: RunUpdate_LavaPowerhouse+B18↑r
                                        ; RunUpdate_LavaPowerhouse:off_E2B8A↓o ...
                dc.w loc_E2BDA-off_E2B8A
                dc.w loc_E2BDA-off_E2B8A
                dc.w loc_E2BEE-off_E2B8A
                dc.w loc_E2BEE-off_E2B8A
                dc.w loc_E2BFC-off_E2B8A
; ---------------------------------------------------------------------------

loc_E2B96:                              ; DATA XREF: RunUpdate_LavaPowerhouse:off_E2B8A↑o
                movea.l $22(a2),a0
                addq.w  #1,$A(a0)
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_E2BB2
                movea.l $22(a2),a0
                subq.w  #1,8(a0)
                bra.s   loc_E2BBA
; ---------------------------------------------------------------------------

loc_E2BB2:                              ; CODE XREF: RunUpdate_LavaPowerhouse+B3C↑j
                movea.l $22(a2),a0
                addq.w  #1,8(a0)

loc_E2BBA:                              ; CODE XREF: RunUpdate_LavaPowerhouse+B46↑j
                movea.l $22(a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                move.w  $A(a3),d1
                ext.l   d1
                addi.l  #$A,d1
                cmp.l   d1,d0
                blt.w   loc_E2F78
                bra.w   loc_E2AC0
; ---------------------------------------------------------------------------

loc_E2BDA:                              ; DATA XREF: RunUpdate_LavaPowerhouse+B22↑o
                                        ; RunUpdate_LavaPowerhouse+B24↑o
                addq.w  #2,$A(a3)
                movea.l $22(a2),a0
                addq.w  #2,$A(a0)

loc_E2BE6:                              ; CODE XREF: RunUpdate_LavaPowerhouse+B90↓j
                addq.b  #1,8(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2BEE:                              ; DATA XREF: RunUpdate_LavaPowerhouse+B26↑o
                                        ; RunUpdate_LavaPowerhouse+B28↑o
                subq.w  #2,$A(a3)
                movea.l $22(a2),a0
                subq.w  #2,$A(a0)
                bra.s   loc_E2BE6
; ---------------------------------------------------------------------------

loc_E2BFC:                              ; DATA XREF: RunUpdate_LavaPowerhouse+B2A↑o
                movea.l $22(a2),a0
                move.w  $A(a3),$A(a0)
                movea.l $22(a2),a0
                move.w  8(a3),8(a0)
                move.w  $10(a2),d0
                ext.l   d0
                moveq   #4,d1
                cmp.l   d1,d0
                bhi.s   loc_E2C5C
                add.l   d0,d0
                move.w  off_E2C26(pc,d0.l),d0
                jmp     off_E2C26(pc,d0.w)
; ---------------------------------------------------------------------------
off_E2C26:      dc.w loc_E2C30-*        ; DATA XREF: RunUpdate_LavaPowerhouse+BB4↑r
                                        ; RunUpdate_LavaPowerhouse:off_E2C26↓o ...
                dc.w loc_E2C3A-off_E2C26
                dc.w loc_E2C40-off_E2C26
                dc.w loc_E2C4A-off_E2C26
                dc.w loc_E2C54-off_E2C26
; ---------------------------------------------------------------------------

loc_E2C30:                              ; DATA XREF: RunUpdate_LavaPowerhouse:off_E2C26↑o
                move.w  #$12C,d5
                move.w  #$2000,d4
                bra.s   loc_E2C5C
; ---------------------------------------------------------------------------

loc_E2C3A:                              ; DATA XREF: RunUpdate_LavaPowerhouse+BBE↑o
                move.w  #$12C,d5
                bra.s   loc_E2C58
; ---------------------------------------------------------------------------

loc_E2C40:                              ; DATA XREF: RunUpdate_LavaPowerhouse+BC0↑o
                move.w  #$258,d5
                move.w  #$5F49,d4
                bra.s   loc_E2C5C
; ---------------------------------------------------------------------------

loc_E2C4A:                              ; DATA XREF: RunUpdate_LavaPowerhouse+BC2↑o
                move.w  #$258,d5
                move.w  #$238E,d4
                bra.s   loc_E2C5C
; ---------------------------------------------------------------------------

loc_E2C54:                              ; DATA XREF: RunUpdate_LavaPowerhouse+BC4↑o
                move.w  #$C8,d5

loc_E2C58:                              ; CODE XREF: RunUpdate_LavaPowerhouse+BD4↑j
                move.w  #$6000,d4

loc_E2C5C:                              ; CODE XREF: RunUpdate_LavaPowerhouse+BB0↑j
                                        ; RunUpdate_LavaPowerhouse+BCE↑j ...
                move.w  d4,d0
                move.l  d0,-(sp)
                move.w  d5,d0
                move.l  d0,-(sp)
                jsr     Player_LaunchVertically
                addq.l  #8,sp
                addq.b  #1,8(a2)
                move.w  #$1200,$C(a4)
                move.w  #$A,(s_global_timer_countdown).l
                pea     ($6A).w

loc_E2C82:                              ; CODE XREF: RunUpdate_LavaPowerhouse+CBC↓j
                                        ; RunUpdate_LavaPowerhouse+D24↓j
                jsr     GEMS_StartSound
                bra.w   loc_E2518
; ---------------------------------------------------------------------------

loc_E2C8C:                              ; CODE XREF: RunUpdate_LavaPowerhouse+B12↑j
                move.b  #7,8(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2C96:                              ; DATA XREF: RunUpdate_LavaPowerhouse+120↑o
                tst.b   8(a2)
                beq.w   loc_E2F78
                move.b  8(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #5,d1
                cmp.l   d1,d0
                bhi.w   loc_E2F78
                add.l   d0,d0
                move.w  off_E2CBA(pc,d0.l),d0
                jmp     off_E2CBA(pc,d0.w)
; ---------------------------------------------------------------------------
off_E2CBA:      dc.w loc_E2CC6-*        ; DATA XREF: RunUpdate_LavaPowerhouse+C48↑r
                                        ; RunUpdate_LavaPowerhouse:off_E2CBA↓o ...
                dc.w loc_E2D06-off_E2CBA
                dc.w loc_E2D2A-off_E2CBA
                dc.w loc_E2D92-off_E2CBA
                dc.w loc_E2DD6-off_E2CBA
                dc.w loc_E2E0A-off_E2CBA
; ---------------------------------------------------------------------------

loc_E2CC6:                              ; DATA XREF: RunUpdate_LavaPowerhouse:off_E2CBA↑o
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_E2F78
                tst.w   $10(a2)
                bne.s   loc_E2CE0
                pea     (off_4).w
                pea     (off_4).w
                bra.s   loc_E2CE8
; ---------------------------------------------------------------------------

loc_E2CE0:                              ; CODE XREF: RunUpdate_LavaPowerhouse+C6A↑j
                pea     (off_4).w
                pea     (5).w

loc_E2CE8:                              ; CODE XREF: RunUpdate_LavaPowerhouse+C74↑j
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #$32,9(a2) ; '2'
                clr.l   $1E(a4)
                clr.l   $22(a4)
                bra.w   loc_E2AC0
; ---------------------------------------------------------------------------

loc_E2D06:                              ; DATA XREF: RunUpdate_LavaPowerhouse+C52↑o
                subq.b  #1,9(a2)
                bgt.w   loc_E2F78
                move.b  #3,8(a2)
                move.b  #$22,9(a2) ; '"'
                move.w  #$1E,($FFF1EA).l
                pea     ($69).w
                bra.w   loc_E2C82
; ---------------------------------------------------------------------------

loc_E2D2A:                              ; DATA XREF: RunUpdate_LavaPowerhouse+C54↑o
                subq.b  #1,9(a2)
                bgt.w   loc_E2F78
                clr.w   $C(a4)
                move.l  #$FFF30000,$22(a4)
                clr.l   $1E(a4)
                move.b  #$78,9(a2) ; 'x'
                move.b  #6,8(a2)
                tst.w   $10(a2)
                bne.s   loc_E2D78
                cmpi.b  #$8A,$F(a2)
                beq.s   loc_E2D64
                cmpi.b  #$8D,$F(a2)
                bne.s   loc_E2D7E

loc_E2D64:                              ; CODE XREF: RunUpdate_LavaPowerhouse+CF0↑j
                jsr     sub_E4A4A
                pea     (off_10).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                bra.s   loc_E2D7E
; ---------------------------------------------------------------------------

loc_E2D78:                              ; CODE XREF: RunUpdate_LavaPowerhouse+CE8↑j
                jsr     sub_E4A4A

loc_E2D7E:                              ; CODE XREF: RunUpdate_LavaPowerhouse+CF8↑j
                                        ; RunUpdate_LavaPowerhouse+D0C↑j
                pea     ($69).w
                jsr     GEMS_StopSong
                addq.l  #4,sp
                pea     ($6D).w
                bra.w   loc_E2C82
; ---------------------------------------------------------------------------

loc_E2D92:                              ; DATA XREF: RunUpdate_LavaPowerhouse+C56↑o
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_E2F78
                pea     (off_4).w
                pea     ($19).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #$32,9(a2) ; '2'
                clr.l   $1E(a4)
                clr.l   $22(a4)
                move.b  #5,8(a2)
                move.w  #$1E,($FFF1EA).l
                jsr     sub_E4A4A
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2DD6:                              ; DATA XREF: RunUpdate_LavaPowerhouse+C58↑o
                subq.b  #1,9(a2)
                bgt.w   loc_E2F78
                clr.w   $C(a4)
                move.l  #unk_40000,$22(a4)
                clr.l   $1E(a4)
                move.b  #$78,9(a2) ; 'x'
                move.b  #6,8(a2)
                move.b  #1,($FF8CA6).l
                pea     ($66).w
                bra.w   loc_E2B0E
; ---------------------------------------------------------------------------

loc_E2E0A:                              ; DATA XREF: RunUpdate_LavaPowerhouse+C5A↑o
                subq.b  #1,9(a2)
                bgt.w   loc_E2F78
                clr.b   8(a2)
                bra.w   loc_E2F78
; ---------------------------------------------------------------------------

loc_E2E1A:                              ; DATA XREF: RunUpdate_LavaPowerhouse+11C↑o
                move.w  (s_gamepad_input).l,d0
                andi.w  #$7070,d0
                bra.w   loc_E24A8
; ---------------------------------------------------------------------------

loc_E2E28:                              ; DATA XREF: RunUpdate_LavaPowerhouse+124↑o
                tst.b   8(a2)
                beq.w   loc_E2F78
                cmpi.b  #3,9(a2)
                bne.w   loc_E2F04
                tst.w   $C(a2)
                bne.s   loc_E2E74
                movea.l $3A(a3),a0
                move.w  #4,6(a0)
                ori.w   #$8000,$24(a3)
                movea.l $22(a2),a0
                movea.l $3A(a0),a0
                move.w  #4,6(a0)
                pea     (2).w
                pea     ($12).w
                move.l  $44(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E2E74:                              ; CODE XREF: RunUpdate_LavaPowerhouse+DD4↑j
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,8(a3)
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,$A(a3)
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                movea.l $22(a2),a0
                sub.w   d0,8(a0)
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                movea.l $22(a2),a0
                add.w   d0,$A(a0)
                addq.w  #1,$C(a2)
                cmpi.w  #$64,$C(a2) ; 'd'
                blt.s   loc_E2F04
                pea     (2).w
                pea     ($12).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     ($12).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                move.b  #4,9(a2)

loc_E2F04:                              ; CODE XREF: RunUpdate_LavaPowerhouse+DCC↑j
                                        ; RunUpdate_LavaPowerhouse+E6C↑j
                cmpi.b  #3,9(a2)
                blt.s   loc_E2F78
                move.b  $C(a4),d0
                btst    #1,d0
                beq.s   loc_E2F78
                move.w  $56(a2),d2
                addi.w  #$10,d2
                move.w  $56(a2),d3
                addi.w  #-$10,d3
                cmp.w   d3,d2
                ble.s   loc_E2F2E
                move.w  d2,d0
                bra.s   loc_E2F30
; ---------------------------------------------------------------------------

loc_E2F2E:                              ; CODE XREF: RunUpdate_LavaPowerhouse+EBE↑j
                move.w  d3,d0

loc_E2F30:                              ; CODE XREF: RunUpdate_LavaPowerhouse+EC2↑j
                ext.l   d0
                move.w  $26(a4),d1
                ext.l   d1
                cmp.l   d1,d0
                ble.s   loc_E2F78
                cmp.w   d3,d2
                bge.s   loc_E2F44
                move.w  d2,d0
                bra.s   loc_E2F46
; ---------------------------------------------------------------------------

loc_E2F44:                              ; CODE XREF: RunUpdate_LavaPowerhouse+ED4↑j
                move.w  d3,d0

loc_E2F46:                              ; CODE XREF: RunUpdate_LavaPowerhouse+ED8↑j
                ext.l   d0
                move.w  $26(a4),d1
                ext.l   d1
                cmp.l   d1,d0
                bge.s   loc_E2F78
                cmpi.w  #$47E,$28(a4)
                bge.s   loc_E2F78
                cmpi.w  #$41A,$28(a4)
                ble.s   loc_E2F6C
                move.l  (s_gravity).l,d0
                add.l   d0,$22(a4)

loc_E2F6C:                              ; CODE XREF: RunUpdate_LavaPowerhouse+EF6↑j
                cmpi.w  #$474,$28(a4)
                blt.s   loc_E2F78
                clr.w   $C(a4)

loc_E2F78:                              ; CODE XREF: RunUpdate_LavaPowerhouse+F2↑j
                                        ; RunUpdate_LavaPowerhouse+132↑j ...
                if OPT_LP_OBJECT_LOOP
                cmpa.l  (sp),a5                         ; the end of the list (pushed at the start)
                blt.w   loc_E2126
                addq.l  #4,sp
                bra.s   loc_E2F8A
loc_E2F7C:                                      ; (no longer reached)
                dcb.w   4,$FFFF                         ; keeps the size of the original
                else
                addq.w  #1,var_2(a6)

loc_E2F7C:                              ; CODE XREF: RunUpdate_LavaPowerhouse+B8↑j
                move.w  var_2(a6),d0
                cmp.w   (s_level_num_game_objs_to_update).l,d0
                blt.w   loc_E2126
                endc

loc_E2F8A:                              ; CODE XREF: RunUpdate_LavaPowerhouse+2EA↑j
                movem.l var_34(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function RunUpdate_LavaPowerhouse


; =============== S U B R O U T I N E =======================================


sub_E2F94:                              ; DATA XREF: ROM:00000ADA↑o
                                        ; ROM:00000BC0↑o ...

arg_0           =  4

                movea.l arg_0(sp),a0
                move.w  $A(a0),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                move.w  8(a0),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                rts
; End of function sub_E2F94


; =============== S U B R O U T I N E =======================================


Level_InitialisePersistentVars_LavaPowerhouse:                              ; CODE XREF: Application_StartLevelForCurrentPlayer:loc_D4116↑p
                clr.b   ($FF027E).l
                clr.b   ($FF027F).l
                clr.b   ($FF0280).l
                clr.b   ($FF0281).l
                clr.b   ($FF0282).l
                clr.b   ($FF0283).l
                clr.b   ($FF0284).l
                clr.b   ($FFF1F8).l
                clr.b   ($FF7845).l
                clr.b   ($FF559C).l
                rts
; End of function Level_InitialisePersistentVars_LavaPowerhouse


; =============== S U B R O U T I N E =======================================


sub_E2FF0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+69E↓p
                                        ; RunCollisionAndLogic_LavaPowerhouse+70E↓p ...

arg_0           =  4

                movem.l d2/a2,-(sp)
                move.l  8+arg_0(sp),d2
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                jsr     Player_UpdateFacingFlag
                move.l  #$FFFDB000,$22(a2)
                pea     (off_8).w
                pea     ($17).w
                move.l  d2,d0
                lsl.l   #4,d0
                add.l   d2,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                move.l  (a0,d0.l),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (off_60).w
                jsr     GEMS_StartSound
                lea     $10(sp),sp
                movem.l (sp)+,d2/a2
                rts
; End of function sub_E2FF0


; =============== S U B R O U T I N E =======================================


sub_E3056:                              ; CODE XREF: RunUpdate_LavaPowerhouse+AE0↑p
                                        ; RunCollisionAndLogic_LavaPowerhouse+14CE↓p ...

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                clr.w   $C(a2)
                cmpi.b  #3,9(a2)
                beq.s   loc_E3082
                move.b  #3,9(a2)
                pea     (2).w
                pea     (off_8).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E3082:                              ; CODE XREF: sub_E3056+10↑j
                movea.l (sp)+,a2
                rts
; End of function sub_E3056


; =============== S U B R O U T I N E =======================================


sub_E3086:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+126E↓p
                                        ; RunCollisionAndLogic_LavaPowerhouse+1278↓p ...

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                clr.b   $B(a2)
                cmpi.b  #1,9(a2)
                beq.s   loc_E30B2
                move.b  #1,9(a2)
                pea     (2).w
                pea     ($A).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E30B2:                              ; CODE XREF: sub_E3086+10↑j
                movea.l (sp)+,a2
                rts
; End of function sub_E3086


; =============== S U B R O U T I N E =======================================


sub_E30B6:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+5F8↓p
                                        ; RunCollisionAndLogic_LavaPowerhouse+B12↓p ...

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                pea     (2).w
                pea     ($16).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.w  #$4000,$20(a2)
                pea     (2).w
                pea     ($15).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                clr.w   $42(a2)
                movea.l (sp)+,a2
                rts
; End of function sub_E30B6


; =============== S U B R O U T I N E =======================================


sub_E30F0:                              ; CODE XREF: sub_E312A+1C↓p
                                        ; RunBossDestruction_LavaPowerhouse+4E6↓p ...

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                pea     (2).w
                pea     ($15).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.w   $20(a2)
                pea     (2).w
                pea     ($16).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                move.w  #$4000,$42(a2)
                movea.l (sp)+,a2
                rts
; End of function sub_E30F0


; =============== S U B R O U T I N E =======================================


sub_E312A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+25E↓p
                                        ; RunCollisionAndLogic_LavaPowerhouse+77E↓p ...

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                tst.w   $20(a2)
                beq.s   loc_E313A
                moveq   #3,d0
                bra.s   loc_E313C
; ---------------------------------------------------------------------------

loc_E313A:                              ; CODE XREF: sub_E312A+A↑j
                moveq   #4,d0

loc_E313C:                              ; CODE XREF: sub_E312A+E↑j
                move.l  d0,-(sp)
                jsr     Level_TriggerOSDMessage
                move.l  a2,-(sp)
                bsr.w   sub_E30F0
                addq.l  #8,sp
                movea.l (sp)+,a2
                rts
; End of function sub_E312A
