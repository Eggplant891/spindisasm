; ---------------------------------------------------------------------------
; The Machine: RunUpdate_TheMachine, sub_EF45E, Level_InitialisePersistentVars_TheMachine, sub_EF50E ...
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

                feature_default REGION_EU_CODE
                feature_default OPT_OBJECT_OFFSETS

                feature_default OPT_LEVEL_DISPATCH

                feature_default OPT_TM_OBJECT_LOOP

                feature_default OPT_TM_VISIBILITY

                feature_default OPT_OBJECT_ADDRESSES
                feature_default OPT_TM_HANDLERS

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

RunUpdate_TheMachine:                              ; CODE XREF: RunCurrentLevelUpdate:loc_D4492↑p

var_34          = -$34
var_A           = -$A
var_6           = -6
var_4           = -4
var_2           = -2

                link    a6,#-$C
                movem.l d2-d7/a2-a5,-(sp)
                move.w  (s_current_player_index).l,d0

loc_EDE00:                              ; DATA XREF: ROM:00010D14↑o
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a4
                move.w  (s_camera_y_pos).l,d0
                addi.w  #-4,d0
                move.w  d0,var_6(a6)
                move.w  (s_camera_y_pos).l,d7
                addi.w  #$FC,d7
                move.w  (s_camera_x_pos).l,d0
                addi.w  #-$1C,d0
                move.w  d0,var_2(a6)
                move.w  (s_camera_x_pos).l,d0
                addi.w  #$15C,d0
                move.w  d0,var_4(a6)
                if OPT_TM_OBJECT_LOOP
                if OPT_TM_HANDLERS
                jmp     RunUpdate_TheMachine_LoopStart_Opt3 ; as _Opt2, and makes sure the handler table is there
                elseif OPT_OBJECT_ADDRESSES
                jmp     RunUpdate_TheMachine_LoopStart_Opt2 ; d3 walks the list of object addresses
                else
                jmp     RunUpdate_TheMachine_LoopStart_Opt ; d3 walks the object list (src/opt/opt_end.asm)
                endc
                else
                clr.w   d3
                bra.w   loc_EF44A
                endc
; ---------------------------------------------------------------------------

loc_EDE50:                              ; CODE XREF: RunUpdate_TheMachine+165E↓j
; Optimised object dispatch (src/opt/opt.asm): word arithmetic and a
; zero-extended type replace the long ext/shift sequence, same registers
; on entry to each handler (a0 = a2 = object, a3 = (a2), d1 = max type).
                if OPT_TM_OBJECT_LOOP=0
                move.w  d3,d0
                endc
                if OPT_TM_HANDLERS
                ; Each object's handler (its jump table entry) from the table kept
                ; at a fixed distance before OBJ_LIST (src/opt/opt_end.asm); the
                ; same registers on entry to each handler as below
                movea.l d3,a0
                move.w  -$1FE(a0),d0                    ; TMH_TABLE entry (low word)
                movea.l (a0),a0
                movea.l a0,a2
                movea.l (a2),a3
                moveq   #$1E,d1
                jmp     off_EDE92(pc,d0.w)
                dcb.w   24,$FFFF                        ; keeps off_EDE92 where it was
                else
                if OPT_LEVEL_DISPATCH
                if OPT_TM_OBJECT_LOOP
                movea.l d3,a0                           ; d3 = the object's entry in the update list
                if OPT_OBJECT_ADDRESSES
                movea.l (a0),a0                         ; the list holds object addresses
                else
                move.w  (a0),d0
                endc
                else
                add.w   d0,d0
                movea.l #s_game_object_id_array,a0
                move.w  (a0,d0.w),d0
                endc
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
                subq.w  #3,d0
                moveq   #$1E,d1
                cmp.w   d1,d0
                bhi.w   loc_EF448
                add.w   d0,d0
                move.w  off_EDE92(pc,d0.w),d0
                jmp     off_EDE92(pc,d0.w)
                if OPT_TM_OBJECT_LOOP
                dcb.w   5,$FFFF                         ; for the shorter list read above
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
                subq.l  #3,d0
                moveq   #$1E,d1
                cmp.l   d1,d0
                bhi.w   loc_EF448
                add.l   d0,d0
                move.w  off_EDE92(pc,d0.l),d0
                jmp     off_EDE92(pc,d0.w)
                endc
; ---------------------------------------------------------------------------
                endc
off_EDE92:      dc.w loc_EEC3E-*        ; DATA XREF: RunUpdate_TheMachine+98↑r
                                        ; RunUpdate_TheMachine:off_EDE92↓o ...
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF3B2-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF2B0-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF252-off_EDE92
                dc.w loc_EF184-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EEFD4-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EF448-off_EDE92
                dc.w loc_EEE1E-off_EDE92
                dc.w loc_EEB6E-off_EDE92
                dc.w loc_EE790-off_EDE92
                dc.w loc_EE9DA-off_EDE92
                dc.w loc_EDFEA-off_EDE92
                dc.w loc_EE350-off_EDE92
                dc.w loc_EDED0-off_EDE92
; ---------------------------------------------------------------------------

loc_EDED0:                              ; DATA XREF: RunUpdate_TheMachine+DC↑o
                tst.b   9(a2)
                beq.w   loc_EF448
                cmpi.w  #$2A9,$26(a4)
                blt.w   loc_EDFBE
                cmpi.w  #$316,$26(a4)
                bgt.w   loc_EDFBE
                cmpi.w  #$8F,$28(a4)
                blt.w   loc_EDFBE
                cmpi.w  #$D7,$28(a4)
                bgt.w   loc_EDFBE
                tst.l   8(a4)
                beq.w   loc_EF448
                pea     (2).w
                pea     ($2F).w
                jsr     SetPlayerAnimation
                move.w  #$A,($FFF1EA).l
                pea     ($31).w
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp
                addq.w  #1,$C(a2)
                cmpi.w  #$32,$C(a2) ; '2'
                bne.s   loc_EDF52
                pea     (off_4).w
                jsr     Level_SetState
                addq.l  #4,sp
                move.b  #6,$C(a4)
                clr.l   $1E(a4)
                clr.l   $22(a4)

loc_EDF52:                              ; CODE XREF: RunUpdate_TheMachine+144↑j
                addq.b  #1,$A(a2)
                cmpi.b  #5,$A(a2)
                bne.w   loc_EF448
                clr.b   $A(a2)
                pea     ($32).w
                jsr     Level_TriggerOSDMessage
                jsr     Util_rand
                andi.w  #1,d0
                beq.s   loc_EDF82
                move.l  #$4000,-(sp)
                bra.s   loc_EDF84
; ---------------------------------------------------------------------------

loc_EDF82:                              ; CODE XREF: RunUpdate_TheMachine+186↑j
                clr.l   -(sp)

loc_EDF84:                              ; CODE XREF: RunUpdate_TheMachine+18E↑j
                clr.l   -(sp)
                pea     ($D7).w
                pea     ($B2).w
                jsr     Util_RandomInRange
                addq.l  #8,sp
                move.l  d0,-(sp)
                pea     ($30E).w
                pea     (byte_2B2).w
                jsr     Util_RandomInRange
                addq.l  #8,sp
                move.l  d0,-(sp)
                pea     (off_C1198).l
                jsr     AnimObj_InitialiseInstance
                lea     $18(sp),sp
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EDFBE:                              ; CODE XREF: RunUpdate_TheMachine+EC↑j
                                        ; RunUpdate_TheMachine+F6↑j ...
                movea.l (a4),a0
                cmpi.b  #$2F,$2E(a0) ; '/'
                beq.s   loc_EDFD4
                movea.l (a4),a0
                cmpi.b  #$2E,$2E(a0) ; '.'
                bne.w   loc_EF448

loc_EDFD4:                              ; CODE XREF: RunUpdate_TheMachine+1D4↑j
                jsr     Player_UpdateFacingFlag
                pea     ($5B).w

loc_EDFDE:                              ; CODE XREF: RunUpdate_TheMachine+BE4↓j
                                        ; RunUpdate_TheMachine+1402↓j
                jsr     GEMS_StopSong

loc_EDFE4:                              ; CODE XREF: RunUpdate_TheMachine+99A↓j
                                        ; RunUpdate_TheMachine+15BC↓j
                addq.l  #4,sp
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EDFEA:                              ; DATA XREF: RunUpdate_TheMachine+D8↑o
                tst.b   8(a2)
                beq.w   loc_EF448
                movea.l a2,a5
                moveq   #$22,d0 ; '"'
                adda.l  d0,a5
                move.b  8(a2),d0
                ext.w   d0
                ext.l   d0

loc_EE000:                              ; DATA XREF: ROM:00010A8C↑o
                                        ; ROM:00010AE0↑o ...
                subq.l  #1,d0
                moveq   #6,d1
                cmp.l   d1,d0
                bhi.w   loc_EF448
                add.l   d0,d0

loc_EE00C:                              ; DATA XREF: ROM:00029C54↑o
                move.w  off_EE014(pc,d0.l),d0
                jmp     off_EE014(pc,d0.w)
; ---------------------------------------------------------------------------
off_EE014:      dc.w loc_EE022-*        ; DATA XREF: RunUpdate_TheMachine:loc_EE00C↑r
                                        ; RunUpdate_TheMachine:off_EE014↓o ...
                dc.w loc_EE0D4-off_EE014
                dc.w loc_EE0FE-off_EE014
                dc.w loc_EE17C-off_EE014
                dc.w loc_EE244-off_EE014
                dc.w loc_EE27A-off_EE014
                dc.w loc_EE2E4-off_EE014
; ---------------------------------------------------------------------------

loc_EE022:                              ; DATA XREF: RunUpdate_TheMachine:off_EE014↑o
                addq.w  #1,$C(a2)
                cmpi.w  #$B4,$C(a2)
                blt.w   loc_EF448
                clr.w   d2

loc_EE032:                              ; CODE XREF: RunUpdate_TheMachine+2DA↓j
                tst.b   8(a5)
                bne.w   loc_EE0C2
                move.b  #1,8(a5)
                jsr     Util_rand
                andi.w  #3,d0
                move.w  d0,d2
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_EE06E
                movea.l (a5),a0
                move.w  #$392,8(a0)
                movea.l (a5),a0
                ori.w   #$4000,$22(a0)
                move.b  #1,$A(a5)
                bra.s   loc_EE082
; ---------------------------------------------------------------------------

loc_EE06E:                              ; CODE XREF: RunUpdate_TheMachine+262↑j
                movea.l (a5),a0
                move.w  #$22E,8(a0)
                movea.l (a5),a0
                andi.w  #$BFFF,$22(a0)
                clr.b   $A(a5)

loc_EE082:                              ; CODE XREF: RunUpdate_TheMachine+27A↑j
                movea.l (a5),a0
                move.w  #$E,$A(a0)
                movea.l (a5),a0
                movea.l $3A(a0),a0
                move.l  #rom_level_data_sprite_table_global,$A(a0)
                movea.l (a5),a0
                movea.l $3A(a0),a0
                move.w  #2,6(a0)
                pea     (6).w
                move.b  d2,d0
                addq.b  #7,d0
                move.l  d0,-(sp)
                move.l  (a5),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_EE0BA:                              ; CODE XREF: RunUpdate_TheMachine+2F8↓j
                clr.w   $C(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE0C2:                              ; CODE XREF: RunUpdate_TheMachine+244↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a5
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_EE032
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE0D4:                              ; DATA XREF: RunUpdate_TheMachine+224↑o
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_EE0EC
                move.w  #$14,($FFF1EA).l
                move.b  #3,8(a2)
                bra.s   loc_EE0BA
; ---------------------------------------------------------------------------

loc_EE0EC:                              ; CODE XREF: RunUpdate_TheMachine+2E8↑j
                clr.l   $1E(a4)
                clr.l   $22(a4)
                andi.b  #$F7,$C(a4)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE0FE:                              ; DATA XREF: RunUpdate_TheMachine+226↑o
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_EE11E
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,8(a3)
                bra.s   loc_EE132
; ---------------------------------------------------------------------------

loc_EE11E:                              ; CODE XREF: RunUpdate_TheMachine+314↑j
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                sub.w   d0,8(a3)

loc_EE132:                              ; CODE XREF: RunUpdate_TheMachine+32A↑j
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,$A(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$64,$C(a2) ; 'd'
                blt.s   loc_EE170
                pea     (2).w
                pea     (6).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #4,8(a2)
                clr.b   $B(a2)

loc_EE170:                              ; CODE XREF: RunUpdate_TheMachine+35E↑j
                                        ; RunUpdate_TheMachine+470↓j ...
                clr.l   $1E(a4)
                clr.l   $22(a4)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE17C:                              ; DATA XREF: RunUpdate_TheMachine+228↑o
                jsr     Util_rand
                andi.w  #3,d0
                move.w  d0,d2
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_EE1A6
                move.w  #$392,8(a3)
                ori.w   #$4000,$22(a3)
                move.b  #1,$A(a2)
                bra.s   loc_EE1B6
; ---------------------------------------------------------------------------

loc_EE1A6:                              ; CODE XREF: RunUpdate_TheMachine+39E↑j
                move.w  #$22E,8(a3)
                andi.w  #$BFFF,$22(a3)
                clr.b   $A(a2)

loc_EE1B6:                              ; CODE XREF: RunUpdate_TheMachine+3B2↑j
                move.w  #$E,$A(a3)
                movea.l $3A(a3),a0
                move.l  #rom_level_data_sprite_table_global,$A(a0)
                movea.l $3A(a3),a0
                move.w  #2,6(a0)
                pea     (6).w
                move.b  d2,d0
                addq.b  #7,d0
                move.l  d0,-(sp)
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                move.w  $22(a3),d0
                move.l  d0,-(sp)
                pea     (off_20).w
                pea     (off_20).w
                move.w  $A(a3),d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0EBC).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $28(sp),sp
                tst.l   4(a2)
                beq.s   loc_EE23A
                jsr     Util_rand
                andi.w  #3,d0
                move.w  d0,d2
                pea     (6).w
                move.b  d2,d0
                addq.b  #7,d0
                move.l  d0,-(sp)
                move.l  4(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_EE23A:                              ; CODE XREF: RunUpdate_TheMachine+422↑j
                move.b  #5,8(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE244:                              ; DATA XREF: RunUpdate_TheMachine+22A↑o
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_EE254
                if REGION_EU_CODE
                subq.w  #$6,$8(a3)
                else
                subq.w  #4,8(a3)
                endc
                bra.s   loc_EE258
; ---------------------------------------------------------------------------

loc_EE254:                              ; CODE XREF: RunUpdate_TheMachine+45A↑j
                if REGION_EU_CODE
                addq.w  #$6,$8(a3)
loc_EE258:
                addq.w  #$6,$A(a3)
                else
                addq.w  #4,8(a3)

loc_EE258:                              ; CODE XREF: RunUpdate_TheMachine+460↑j
                addq.w  #4,$A(a3)
                endc
                cmpi.w  #$74,$A(a3) ; 't'
                blt.w   loc_EE170
                move.b  #6,8(a2)
                movea.l $3A(a3),a0
                ori.w   #4,6(a0)
                bra.w   loc_EE170
; ---------------------------------------------------------------------------

loc_EE27A:                              ; DATA XREF: RunUpdate_TheMachine+22C↑o
                tst.l   4(a2)
                beq.s   loc_EE2C8
                movea.l 4(a2),a0
                move.w  $22(a0),d0
                andi.w  #$4000,d0
                beq.s   loc_EE298
                movea.l 4(a2),a0
                if REGION_EU_CODE
                subq.w  #$6,$8(a0)
                else
                subq.w  #4,8(a0)
                endc
                bra.s   loc_EE2A0
; ---------------------------------------------------------------------------

loc_EE298:                              ; CODE XREF: RunUpdate_TheMachine+49A↑j
                movea.l 4(a2),a0
                if REGION_EU_CODE
                addq.w  #$6,$8(a0)
                else
                addq.w  #4,8(a0)
                endc

loc_EE2A0:                              ; CODE XREF: RunUpdate_TheMachine+4A4↑j
                movea.l 4(a2),a0
                if REGION_EU_CODE
                addq.w  #$6,$A(a0)
                else
                addq.w  #4,$A(a0)
                endc
                movea.l 4(a2),a0
                cmpi.w  #$74,$A(a0) ; 't'
                blt.s   loc_EE2C8
                movea.l 4(a2),a0
                movea.l $3A(a0),a0
                ori.w   #4,6(a0)
                move.b  #7,8(a2)

loc_EE2C8:                              ; CODE XREF: RunUpdate_TheMachine+48C↑j
                                        ; RunUpdate_TheMachine+4C0↑j
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_EE2D8
                if REGION_EU_CODE
                subq.w  #$6,$8(a3)
                else
                subq.w  #4,8(a3)
                endc
                bra.s   loc_EE2DC
; ---------------------------------------------------------------------------

loc_EE2D8:                              ; CODE XREF: RunUpdate_TheMachine+4DE↑j
                if REGION_EU_CODE
                addq.w  #$6,$8(a3)
loc_EE2DC:
                subq.w  #$6,$A(a3)
                else
                addq.w  #4,8(a3)

loc_EE2DC:                              ; CODE XREF: RunUpdate_TheMachine+4E4↑j
                subq.w  #4,$A(a3)
                endc
                bra.w   loc_EE170
; ---------------------------------------------------------------------------

loc_EE2E4:                              ; DATA XREF: RunUpdate_TheMachine+22E↑o
                tst.l   4(a2)
                beq.w   loc_EF448
                movea.l 4(a2),a0
                move.w  $22(a0),d0
                andi.w  #$4000,d0
                beq.s   loc_EE304
                movea.l 4(a2),a0
                if REGION_EU_CODE
                subq.w  #$6,$8(a0)
                else
                subq.w  #4,8(a0)
                endc
                bra.s   loc_EE30C
; ---------------------------------------------------------------------------

loc_EE304:                              ; CODE XREF: RunUpdate_TheMachine+506↑j
                movea.l 4(a2),a0
                if REGION_EU_CODE
                addq.w  #$6,$8(a0)
                else
                addq.w  #4,8(a0)
                endc

loc_EE30C:                              ; CODE XREF: RunUpdate_TheMachine+510↑j
                movea.l 4(a2),a0
                if REGION_EU_CODE
                subq.w  #$6,$A(a0)
                else
                subq.w  #4,$A(a0)
                endc
                movea.l 4(a2),a0
                cmpi.w  #$14,$A(a0)
                bgt.w   loc_EF448
                move.l  a2,-(sp)
                jsr     FlipNextAnimObj
                addq.l  #4,sp
                addq.b  #1,$B(a2)
                cmpi.b  #3,$B(a2)
                bne.s   loc_EE346
                clr.b   8(a2)
                jsr     Player_UpdateFacingFlag
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE346:                              ; CODE XREF: RunUpdate_TheMachine+544↑j
                                        ; RunUpdate_TheMachine+162E↓j
                move.b  #4,8(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE350:                              ; DATA XREF: RunUpdate_TheMachine+DA↑o
                tst.b   8(a2)
                beq.w   loc_EF448
                move.b  8(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #$13,d1
                cmp.l   d1,d0
                bhi.w   loc_EF448
                add.l   d0,d0
                move.w  off_EE374(pc,d0.l),d0
                jmp     off_EE374(pc,d0.w)
; ---------------------------------------------------------------------------
off_EE374:      dc.w loc_EE39C-*        ; DATA XREF: RunUpdate_TheMachine+57A↑r
                                        ; RunUpdate_TheMachine:off_EE374↓o ...
                dc.w loc_EE3F2-off_EE374
                dc.w loc_EE420-off_EE374
                dc.w loc_EE44C-off_EE374
                dc.w loc_EE582-off_EE374
                dc.w loc_EE5CE-off_EE374
                dc.w loc_EE646-off_EE374
                dc.w loc_EE6A0-off_EE374
                dc.w loc_EE6E2-off_EE374
                dc.w loc_EE702-off_EE374
                dc.w loc_EF448-off_EE374
                dc.w loc_EF448-off_EE374
                dc.w loc_EF448-off_EE374
                dc.w loc_EF448-off_EE374
                dc.w loc_EF448-off_EE374
                dc.w loc_EF448-off_EE374
                dc.w loc_EF448-off_EE374
                dc.w loc_EF448-off_EE374
                dc.w loc_EF448-off_EE374
                dc.w loc_EE762-off_EE374
; ---------------------------------------------------------------------------

loc_EE39C:                              ; DATA XREF: RunUpdate_TheMachine:off_EE374↑o
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_EE3AC
                subq.w  #2,8(a3)
                bra.s   loc_EE3B0
; ---------------------------------------------------------------------------

loc_EE3AC:                              ; CODE XREF: RunUpdate_TheMachine+5B2↑j
                addq.w  #2,8(a3)

loc_EE3B0:                              ; CODE XREF: RunUpdate_TheMachine+5B8↑j
                addq.w  #2,$A(a3)
                cmpi.w  #$96,$A(a3)
                blt.w   loc_EF448
                movea.l $3A(a3),a0
                move.l  #rom_level_data_sprite_table_the_machine,$A(a0)
                movea.l $3A(a3),a0
                move.w  #4,6(a0)
                pea     (1).w
                pea     ($27).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_EE3E8:                              ; CODE XREF: RunUpdate_TheMachine+161A↓j
                move.b  #2,8(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE3F2:                              ; DATA XREF: RunUpdate_TheMachine+584↑o
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_EE402
                subq.w  #1,8(a3)
                bra.s   loc_EE406
; ---------------------------------------------------------------------------

loc_EE402:                              ; CODE XREF: RunUpdate_TheMachine+608↑j
                addq.w  #1,8(a3)

loc_EE406:                              ; CODE XREF: RunUpdate_TheMachine+60E↑j
                addq.w  #1,$A(a3)
                cmpi.w  #$2E0,8(a3)
                bne.w   loc_EF448
                movea.l $3A(a3),a0
                clr.w   6(a0)
                bra.w   loc_EF442
; ---------------------------------------------------------------------------

loc_EE420:                              ; DATA XREF: RunUpdate_TheMachine+586↑o
                addq.w  #1,$A(a3)
                cmpi.w  #$EC,$A(a3)
                bne.w   loc_EF448
                move.b  #4,8(a2)

loc_EE434:                              ; CODE XREF: RunUpdate_TheMachine+90C↓j
                pea     (2).w
                pea     (6).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation

loc_EE444:                              ; CODE XREF: RunUpdate_TheMachine+13E4↓j
                lea     $C(sp),sp
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE44C:                              ; DATA XREF: RunUpdate_TheMachine+588↑o
                addq.w  #1,$A(a3)
                cmpi.w  #$FF,$A(a3)
                bne.w   loc_EF448
                move.b  #5,8(a2)
                jsr     Util_rand
                andi.w  #3,d0
                move.w  d0,d2
                move.b  d2,9(a2)
                move.w  d2,d0
                add.w   d0,d0
                movea.l #off_C59E8,a0
                move.w  (a0,d0.w),d0
                movea.l $3A(a3),a0
                move.w  d0,6(a0)
                move.w  d2,d0
                add.w   d0,d0
                movea.l #off_C59F0,a0
                move.w  (a0,d0.w),d0
                eor.w   d0,$22(a3)
                move.w  d2,d0
                lsl.w   #2,d0
                movea.l #off_C59FC,a0
                move.l  (a0,d0.w),d0
                movea.l $3A(a3),a0
                move.l  d0,$A(a0)
                pea     (6).w
                movea.l #dword_C59F8,a0
                move.b  (a0,d2.w),d0
                move.l  d0,-(sp)
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                tst.w   d2
                bne.s   loc_EE52A
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_EE50C
                pea     (unk_4000).w
                pea     (off_10).w
                pea     (off_10).w
                move.w  $A(a3),d0
                addi.w  #-5,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                addq.w  #8,d0

loc_EE4F4:                              ; CODE XREF: RunUpdate_TheMachine+736↓j
                move.l  d0,-(sp)
                pea     (off_C112C).l

loc_EE4FC:                              ; CODE XREF: RunUpdate_TheMachine+770↓j
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $1C(sp),sp
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE50C:                              ; CODE XREF: RunUpdate_TheMachine+6E4↑j
                clr.l   -(sp)
                pea     (off_10).w
                pea     (off_10).w
                move.w  $A(a3),d0
                addi.w  #-5,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                addi.w  #-8,d0
                bra.s   loc_EE4F4
; ---------------------------------------------------------------------------

loc_EE52A:                              ; CODE XREF: RunUpdate_TheMachine+6DA↑j
                cmpi.w  #1,d2
                bne.w   loc_EF448
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_EE564
                pea     (unk_4000).w
                pea     (off_10).w
                pea     (off_20).w
                move.w  $A(a3),d0
                addi.w  #-$1C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                addi.w  #$A,d0

loc_EE55A:                              ; CODE XREF: RunUpdate_TheMachine+78E↓j
                move.l  d0,-(sp)
                pea     (off_C1180).l
                bra.s   loc_EE4FC
; ---------------------------------------------------------------------------

loc_EE564:                              ; CODE XREF: RunUpdate_TheMachine+748↑j
                clr.l   -(sp)
                pea     (off_10).w
                pea     (off_20).w
                move.w  $A(a3),d0
                addi.w  #-$1C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                addi.w  #-$A,d0
                bra.s   loc_EE55A
; ---------------------------------------------------------------------------

loc_EE582:                              ; DATA XREF: RunUpdate_TheMachine+58A↑o
                addq.w  #2,$A(a3)
                cmpi.b  #1,9(a2)
                bgt.s   loc_EE59C
                tst.l   4(a2)
                beq.s   loc_EE59C
                movea.l 4(a2),a0
                addq.w  #2,$A(a0)

loc_EE59C:                              ; CODE XREF: RunUpdate_TheMachine+79A↑j
                                        ; RunUpdate_TheMachine+7A0↑j
                cmpi.w  #$128,$A(a3)
                blt.w   loc_EF448
                movea.l $3A(a3),a0
                ori.w   #4,6(a0)
                tst.l   4(a2)
                beq.s   loc_EE5C4
                movea.l 4(a2),a0
                movea.l $3A(a0),a0
                ori.w   #4,6(a0)

loc_EE5C4:                              ; CODE XREF: RunUpdate_TheMachine+7C2↑j
                move.b  #6,8(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE5CE:                              ; DATA XREF: RunUpdate_TheMachine+58C↑o
                tst.b   $A(a2)
                beq.s   loc_EE61A
                addq.w  #3,8(a3)
                cmpi.b  #1,9(a2)
                bgt.s   loc_EE5EE
                tst.l   4(a2)
                beq.s   loc_EE5EE
                movea.l 4(a2),a0
                addq.w  #3,8(a0)

loc_EE5EE:                              ; CODE XREF: RunUpdate_TheMachine+7EC↑j
                                        ; RunUpdate_TheMachine+7F2↑j
                cmpi.w  #$2F0,8(a3)
                blt.w   loc_EF448
                movea.l #$FF8484,a5

loc_EE5FE:                              ; CODE XREF: RunUpdate_TheMachine+852↓j
                cmpi.b  #1,8(a5)
                bne.s   loc_EE610
                move.b  #7,8(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE610:                              ; CODE XREF: RunUpdate_TheMachine+812↑j
                move.b  #$A,8(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE61A:                              ; CODE XREF: RunUpdate_TheMachine+7E0↑j
                subq.w  #3,8(a3)
                cmpi.b  #1,9(a2)
                bgt.s   loc_EE634
                tst.l   4(a2)
                beq.s   loc_EE634
                movea.l 4(a2),a0
                subq.w  #3,8(a0)

loc_EE634:                              ; CODE XREF: RunUpdate_TheMachine+832↑j
                                        ; RunUpdate_TheMachine+838↑j
                cmpi.w  #$2D0,8(a3)
                bgt.w   loc_EF448
                movea.l #$FF841E,a5
                bra.s   loc_EE5FE
; ---------------------------------------------------------------------------

loc_EE646:                              ; DATA XREF: RunUpdate_TheMachine+58E↑o
                tst.b   $A(a2)
                beq.s   loc_EE67A
                subq.w  #3,8(a3)
                cmpi.b  #1,9(a2)
                bgt.s   loc_EE666
                tst.l   4(a2)
                beq.s   loc_EE666
                movea.l 4(a2),a0
                subq.w  #3,8(a0)

loc_EE666:                              ; CODE XREF: RunUpdate_TheMachine+864↑j
                                        ; RunUpdate_TheMachine+86A↑j
                cmpi.w  #$1E6,8(a3)
                bgt.w   loc_EF448

loc_EE670:                              ; CODE XREF: RunUpdate_TheMachine+8AC↓j
                move.b  #$14,8(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE67A:                              ; CODE XREF: RunUpdate_TheMachine+858↑j
                addq.w  #3,8(a3)
                cmpi.b  #1,9(a2)
                bgt.s   loc_EE694
                tst.l   4(a2)
                beq.s   loc_EE694
                movea.l 4(a2),a0
                addq.w  #3,8(a0)

loc_EE694:                              ; CODE XREF: RunUpdate_TheMachine+892↑j
                                        ; RunUpdate_TheMachine+898↑j
                cmpi.w  #$3DA,8(a3)
                blt.w   loc_EF448
                bra.s   loc_EE670
; ---------------------------------------------------------------------------

loc_EE6A0:                              ; DATA XREF: RunUpdate_TheMachine+590↑o
                clr.w   $C(a2)
                move.b  #9,8(a2)

loc_EE6AA:                              ; CODE XREF: RunUpdate_TheMachine+D3E↓j
                pea     (5).w
                pea     (3).w
                jsr     Util_RandomInRange
                addq.l  #8,sp
                move.b  d0,$A(a2)
                jsr     Util_rand
                andi.w  #1,d0
                beq.s   loc_EE6D8
                neg.b   $A(a2)

loc_EE6CE:                              ; CODE XREF: RunUpdate_TheMachine+1318↓j
                                        ; RunUpdate_TheMachine+1598↓j
                ori.w   #$4000,$22(a3)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE6D8:                              ; CODE XREF: RunUpdate_TheMachine+8D6↑j
                                        ; RunUpdate_TheMachine+12EE↓j ...
                andi.w  #$BFFF,$22(a3)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE6E2:                              ; DATA XREF: RunUpdate_TheMachine+592↑o
                move.b  $A(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$6E,$C(a2) ; 'n'
                blt.w   loc_EF448
                clr.b   8(a2)
                bra.w   loc_EE434
; ---------------------------------------------------------------------------

loc_EE702:                              ; DATA XREF: RunUpdate_TheMachine+594↑o
                tst.b   $A(a2)
                beq.s   loc_EE734
                subq.w  #3,8(a3)
                cmpi.b  #1,9(a2)
                bgt.s   loc_EE722
                tst.l   4(a2)
                beq.s   loc_EE722
                movea.l 4(a2),a0
                subq.w  #3,8(a0)

loc_EE722:                              ; CODE XREF: RunUpdate_TheMachine+920↑j
                                        ; RunUpdate_TheMachine+926↑j
                cmpi.w  #$2C0,8(a3)
                bgt.w   loc_EF448
                clr.b   $A(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE734:                              ; CODE XREF: RunUpdate_TheMachine+914↑j
                addq.w  #3,8(a3)
                cmpi.b  #1,9(a2)
                bgt.s   loc_EE74E
                tst.l   4(a2)
                beq.s   loc_EE74E
                movea.l 4(a2),a0
                addq.w  #3,8(a0)

loc_EE74E:                              ; CODE XREF: RunUpdate_TheMachine+94C↑j
                                        ; RunUpdate_TheMachine+952↑j
                cmpi.w  #$300,8(a3)
                blt.w   loc_EF448
                move.b  #1,$A(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE762:                              ; DATA XREF: RunUpdate_TheMachine+5A8↑o
                clr.b   8(a2)
                pea     (2).w
                pea     (6).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                cmpi.b  #1,9(a2)
                bgt.w   loc_EF448
                move.l  a2,-(sp)
                jsr     FlipNextAnimObj
                bra.w   loc_EDFE4
; ---------------------------------------------------------------------------

loc_EE790:                              ; DATA XREF: RunUpdate_TheMachine+D4↑o
                tst.b   ($FF403D).l
                beq.w   loc_EE844
                tst.b   8(a2)
                beq.w   loc_EE844
                tst.b   $B(a2)
                bne.w   loc_EE844
                move.b  #1,9(a2)
                clr.w   $C(a2)
                move.b  #1,$B(a2)
                clr.l   $1E(a4)
                clr.l   $22(a4)
                move.b  #6,$C(a4)
                movea.l (a4),a0
                move.b  #2,$2B(a0)
                move.w  $A(a3),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                move.w  $26(a4),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                clr.l   -(sp)
                pea     (off_20).w
                pea     (off_30).w
                move.w  $28(a4),d0
                addi.w  #$10,d0
                move.l  d0,-(sp)
                move.w  $26(a4),d0
                move.l  d0,-(sp)
                pea     (off_C1138).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                pea     (1).w
                pea     (off_1C).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $30(sp),sp
                pea     (off_14).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                pea     (off_54).w
                jsr     GEMS_StartSound
                lea     $10(sp),sp
                bra.s   loc_EE84A
; ---------------------------------------------------------------------------

loc_EE844:                              ; CODE XREF: RunUpdate_TheMachine+9A4↑j
                                        ; RunUpdate_TheMachine+9AC↑j ...
                clr.b   ($FF403D).l

loc_EE84A:                              ; CODE XREF: RunUpdate_TheMachine+A50↑j
                tst.b   9(a2)
                beq.w   loc_EF448
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_EF448
                add.l   d0,d0
                move.w  off_EE86E(pc,d0.l),d0
                jmp     off_EE86E(pc,d0.w)
; ---------------------------------------------------------------------------
off_EE86E:      dc.w loc_EE876-*        ; DATA XREF: RunUpdate_TheMachine+A74↑r
                                        ; RunUpdate_TheMachine:off_EE86E↓o ...
                dc.w loc_EE914-off_EE86E
                dc.w loc_EE950-off_EE86E
                dc.w loc_EE982-off_EE86E
; ---------------------------------------------------------------------------

loc_EE876:                              ; DATA XREF: RunUpdate_TheMachine:off_EE86E↑o
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_EF448
                addq.w  #1,$C(a2)
                cmpi.w  #$1E,$C(a2)
                bne.w   loc_EF448
                cmpi.b  #5,$47(a4)
                bne.s   loc_EE8A2
                move.b  #1,$A(a2)
                pea     (off_24).w
                bra.s   loc_EE8CA
; ---------------------------------------------------------------------------

loc_EE8A2:                              ; CODE XREF: RunUpdate_TheMachine+AA2↑j
                move.w  $2E(a4),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Math_abs             ; int Math_abs(int n);
                                        ; Returns the absolute value of n.
                addq.l  #4,sp
                cmpi.l  #$4000,d0
                bhi.s   loc_EE8C2
                move.b  #2,$A(a2)
                bra.s   loc_EE8C6
; ---------------------------------------------------------------------------

loc_EE8C2:                              ; CODE XREF: RunUpdate_TheMachine+AC6↑j
                clr.b   $A(a2)

loc_EE8C6:                              ; CODE XREF: RunUpdate_TheMachine+ACE↑j
                pea     ($25).w

loc_EE8CA:                              ; CODE XREF: RunUpdate_TheMachine+AAE↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                tst.b   $A(a2)
                bne.s   loc_EE8E0
                move.w  #$2A0,$C(a2)
                bra.s   loc_EE8F6
; ---------------------------------------------------------------------------

loc_EE8E0:                              ; CODE XREF: RunUpdate_TheMachine+AE4↑j
                cmpi.b  #1,$A(a2)
                bne.s   loc_EE8F0
                move.w  #$2E0,$C(a2)
                bra.s   loc_EE8F6
; ---------------------------------------------------------------------------

loc_EE8F0:                              ; CODE XREF: RunUpdate_TheMachine+AF4↑j
                move.w  #$320,$C(a2)

loc_EE8F6:                              ; CODE XREF: RunUpdate_TheMachine+AEC↑j
                                        ; RunUpdate_TheMachine+AFC↑j
                move.w  $26(a4),d0
                cmp.w   $C(a2),d0
                ble.s   loc_EE90A

loc_EE900:                              ; DATA XREF: ROM:0002A39C↑o
                move.b  #2,9(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE90A:                              ; CODE XREF: RunUpdate_TheMachine+B0C↑j
                                        ; RunUpdate_TheMachine+1156↓j
                move.b  #3,9(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE914:                              ; DATA XREF: RunUpdate_TheMachine+A7E↑o
                move.w  $28(a4),d0
                move.l  d0,-(sp)
                move.w  $26(a4),d0
                addi.w  #-2,d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                tst.l   4(a2)
                beq.s   loc_EE93A
                movea.l 4(a2),a0
                subq.w  #2,8(a0)

loc_EE93A:                              ; CODE XREF: RunUpdate_TheMachine+B3E↑j
                move.w  $26(a4),d0
                cmp.w   $C(a2),d0
                bgt.w   loc_EF448

loc_EE946:                              ; CODE XREF: RunUpdate_TheMachine+B8E↓j
                move.b  #4,9(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EE950:                              ; DATA XREF: RunUpdate_TheMachine+A80↑o
                move.w  $28(a4),d0
                move.l  d0,-(sp)
                move.w  $26(a4),d0
                addq.w  #2,d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                tst.l   4(a2)
                beq.s   loc_EE974
                movea.l 4(a2),a0
                addq.w  #2,8(a0)

loc_EE974:                              ; CODE XREF: RunUpdate_TheMachine+B78↑j
                move.w  $26(a4),d0
                cmp.w   $C(a2),d0
                blt.w   loc_EF448
                bra.s   loc_EE946
; ---------------------------------------------------------------------------

loc_EE982:                              ; DATA XREF: RunUpdate_TheMachine+A82↑o
                tst.l   4(a2)
                beq.s   loc_EE996
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)
                clr.l   4(a2)

loc_EE996:                              ; CODE XREF: RunUpdate_TheMachine+B94↑j
                jsr     Player_UpdateFacingFlag
                pea     (2).w
                pea     (6).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.b   ($FF403D).l
                move.w  #$41,($FF783E).l ; 'A'
                move.w  #$C,(s_global_timer_used_in_level_update).l
                clr.b   9(a2)

loc_EE9CA:                              ; DATA XREF: ROM:00028C14↑o
                clr.b   $B(a2)
                clr.b   8(a2)
                pea     (off_54).w
                bra.w   loc_EDFDE
; ---------------------------------------------------------------------------

loc_EE9DA:                              ; DATA XREF: RunUpdate_TheMachine+D6↑o
                tst.b   8(a2)
                beq.w   loc_EF448
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                tst.w   d0
                beq.s   loc_EEA02
                moveq   #2,d1
                cmp.w   d1,d0
                beq.w   loc_EEB26
                moveq   #3,d1
                cmp.w   d1,d0
                beq.w   loc_EEB34
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EEA02:                              ; CODE XREF: RunUpdate_TheMachine+BFA↑j
                tst.w   $10(a2)
                bne.s   loc_EEA74
                tst.b   $B(a2)
                bne.s   loc_EEA42
                subq.w  #1,$A(a3)
                tst.l   4(a2)
                beq.s   loc_EEA20
                movea.l 4(a2),a0
                subq.w  #1,$A(a0)

loc_EEA20:                              ; CODE XREF: RunUpdate_TheMachine+C24↑j
                move.w  $A(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                subi.l  #$32,d1 ; '2'

loc_EEA32:                              ; CODE XREF: RunUpdate_TheMachine+DDA↓j
                cmp.l   d1,d0
                bgt.w   loc_EF448
                move.b  #1,$B(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EEA42:                              ; CODE XREF: RunUpdate_TheMachine+C1A↑j
                addq.w  #1,$A(a3)
                tst.l   4(a2)
                beq.s   loc_EEA54
                movea.l 4(a2),a0
                addq.w  #1,$A(a0)

loc_EEA54:                              ; CODE XREF: RunUpdate_TheMachine+C58↑j
                move.w  $A(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                addi.l  #$32,d1 ; '2'

loc_EEA66:                              ; CODE XREF: RunUpdate_TheMachine+E0A↓j
                cmp.l   d1,d0
                blt.w   loc_EF448
                clr.b   $B(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EEA74:                              ; CODE XREF: RunUpdate_TheMachine+C14↑j
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                bne.s   loc_EEAD4
                subq.w  #1,8(a3)
                tst.l   4(a2)
                beq.s   loc_EEA90
                movea.l 4(a2),a0
                subq.w  #1,8(a0)

loc_EEA90:                              ; CODE XREF: RunUpdate_TheMachine+C94↑j
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$20,d1 ; ' '
                cmp.l   d1,d0
                bgt.w   loc_EF448
                ori.w   #$4080,$22(a3)
                tst.l   4(a2)
                beq.w   loc_EF448
                movea.l 4(a2),a0
                ori.w   #$4000,$22(a0)
                move.w  8(a3),d0
                addi.w  #$A,d0

loc_EEAC8:                              ; CODE XREF: RunUpdate_TheMachine+D32↓j
                movea.l 4(a2),a0
                move.w  d0,8(a0)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EEAD4:                              ; CODE XREF: RunUpdate_TheMachine+C8A↑j
                addq.w  #1,8(a3)
                tst.l   4(a2)
                beq.s   loc_EEAE6
                movea.l 4(a2),a0
                addq.w  #1,8(a0)

loc_EEAE6:                              ; CODE XREF: RunUpdate_TheMachine+CEA↑j
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$20,d1 ; ' '
                cmp.l   d1,d0
                blt.w   loc_EF448
                andi.w  #$BFFF,$22(a3)
                ori.w   #$80,$22(a3)
                tst.l   4(a2)
                beq.w   loc_EF448
                movea.l 4(a2),a0
                andi.w  #$BFFF,$22(a0)
                move.w  8(a3),d0
                addi.w  #-$A,d0
                bra.s   loc_EEAC8
; ---------------------------------------------------------------------------

loc_EEB26:                              ; CODE XREF: RunUpdate_TheMachine+C00↑j
                                        ; RunUpdate_TheMachine+D94↓j ...
                clr.w   $C(a2)
                move.b  #3,9(a2)
                bra.w   loc_EE6AA
; ---------------------------------------------------------------------------

loc_EEB34:                              ; CODE XREF: RunUpdate_TheMachine+C08↑j
                move.b  $A(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$6E,$C(a2) ; 'n'
                blt.w   loc_EF448
                move.b  #4,9(a2)
                pea     (2).w
                pea     (6).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_EEB66:                              ; CODE XREF: RunUpdate_TheMachine+E48↓j
                clr.b   8(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EEB6E:                              ; DATA XREF: RunUpdate_TheMachine+D2↑o
                tst.b   8(a2)
                beq.w   loc_EF448
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                tst.w   d0
                beq.s   loc_EEB92
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_EEB26
                moveq   #3,d1
                cmp.w   d1,d0
                beq.s   loc_EEC00
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EEB92:                              ; CODE XREF: RunUpdate_TheMachine+D8E↑j
                tst.w   $10(a2)
                beq.w   loc_EF448
                tst.b   $B(a2)
                bne.s   loc_EEBD0
                move.w  (s_main_loop_tick).l,d0
                andi.w  #3,d0
                bne.s   loc_EEBBE
                subq.w  #1,$A(a3)
                tst.l   4(a2)
                beq.s   loc_EEBBE
                movea.l 4(a2),a0
                subq.w  #1,$A(a0)

loc_EEBBE:                              ; CODE XREF: RunUpdate_TheMachine+DB8↑j
                                        ; RunUpdate_TheMachine+DC2↑j
                move.w  $A(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                subq.l  #4,d1
                bra.w   loc_EEA32
; ---------------------------------------------------------------------------

loc_EEBD0:                              ; CODE XREF: RunUpdate_TheMachine+DAC↑j
                move.w  (s_main_loop_tick).l,d0
                andi.w  #3,d0
                bne.s   loc_EEBEE
                addq.w  #1,$A(a3)
                tst.l   4(a2)
                beq.s   loc_EEBEE
                movea.l 4(a2),a0
                addq.w  #1,$A(a0)

loc_EEBEE:                              ; CODE XREF: RunUpdate_TheMachine+DE8↑j
                                        ; RunUpdate_TheMachine+DF2↑j
                move.w  $A(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                addq.l  #4,d1
                bra.w   loc_EEA66
; ---------------------------------------------------------------------------

loc_EEC00:                              ; CODE XREF: RunUpdate_TheMachine+D9A↑j
                move.b  $A(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$6E,$C(a2) ; 'n'
                blt.w   loc_EF448
                move.b  #4,9(a2)
                pea     (2).w
                pea     (6).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                tst.w   $10(a2)
                beq.w   loc_EF448
                bra.w   loc_EEB66
; ---------------------------------------------------------------------------

loc_EEC3E:                              ; DATA XREF: RunUpdate_TheMachine:off_EDE92↑o
                tst.b   $2F(a3)
                beq.w   loc_EEDE8
                tst.b   9(a2)
                beq.s   loc_EEC50
                moveq   #$29,d0 ; ')'
                bra.s   loc_EEC52
; ---------------------------------------------------------------------------

loc_EEC50:                              ; CODE XREF: RunUpdate_TheMachine+E58↑j
                moveq   #$38,d0 ; '8'

loc_EEC52:                              ; CODE XREF: RunUpdate_TheMachine+E5C↑j
                move.l  d0,-(sp)
                jsr     GEMS_StartSound
                addq.l  #4,sp
                clr.b   $2F(a3)
                addq.b  #1,$A(a2)
                cmpi.b  #3,$A(a2)
                bne.w   loc_EEDD6
                clr.b   $A(a2)
                move.b  #1,9(a2)
                move.l  a2,d0
                subi.l  #$FF7BC0,d0
                moveq   #$22,d1 ; '"'
                jsr     Math_Divide
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #$FF8B4A,a0
                adda.l  d0,a0
                movea.l a0,a5
                move.l  #$FF8374,var_A(a6)
                tst.b   8(a5)
                bne.w   loc_EEDE8
                addq.b  #1,($FFF208).l
                cmpi.b  #$D,($FFF208).l
                bne.s   loc_EECC6
                pea     ($1E).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_EECC6:                              ; CODE XREF: RunUpdate_TheMachine+EC6↑j
                move.b  #1,9(a5)
                move.b  #1,8(a5)
                clr.l   -(sp)
                pea     (off_20).w
                pea     (off_20).w
                move.w  $A(a3),d0
                addi.w  #-$2C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                pea     (2).w
                pea     ($16).w
                move.l  (a5),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $28(sp),sp
                cmpa.l  #$FF7C8C,a2
                beq.w   loc_EEDB8
                pea     (off_1C).w
                jsr     Level_TriggerOSDMessage
                jsr     Util_rand
                andi.w  #3,d0
                move.w  d0,d2
                clr.l   -(sp)
                pea     (off_20).w
                pea     (off_20).w
                move.w  $A(a3),d0
                addi.w  #-$2C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0EBC).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $20(sp),sp
                tst.l   4(a2)
                beq.w   loc_EEDE8
                pea     (6).w
                move.b  d2,d0
                addq.b  #7,d0
                move.l  d0,-(sp)
                move.l  4(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (5).w
                pea     (3).w
                jsr     Util_RandomInRange
                lea     $14(sp),sp
                move.b  d0,$B(a2)
                clr.w   $C(a2)
                jsr     Util_rand
                andi.w  #1,d0
                beq.s   loc_EEDAC
                neg.b   $B(a2)
                movea.l 4(a2),a0
                ori.w   #$4000,$22(a0)
                bra.s   loc_EEDE8
; ---------------------------------------------------------------------------

loc_EEDAC:                              ; CODE XREF: RunUpdate_TheMachine+FA8↑j
                movea.l 4(a2),a0
                andi.w  #$BFFF,$22(a0)
                bra.s   loc_EEDE8
; ---------------------------------------------------------------------------

loc_EEDB8:                              ; CODE XREF: RunUpdate_TheMachine+F22↑j
                clr.l   4(a2)
                movea.l var_A(a6),a0
                move.w  $10(a0),d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l d0,a0
                tst.l   $32(a4,a0.l)
                bne.s   loc_EEDE8
                pea     ($1D).w
                bra.s   loc_EEDE0
; ---------------------------------------------------------------------------

loc_EEDD6:                              ; CODE XREF: RunUpdate_TheMachine+E78↑j
                tst.b   9(a2)
                bne.s   loc_EEDE8

loc_EEDDC:                              ; DATA XREF: ROM:0002BD4C↑o
                                        ; ROM:0002BF04↑o
                pea     ($1F).w

loc_EEDE0:                              ; CODE XREF: RunUpdate_TheMachine+FE2↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_EEDE8:                              ; CODE XREF: RunUpdate_TheMachine+E50↑j
                                        ; RunUpdate_TheMachine+EB4↑j ...
                tst.l   4(a2)

loc_EEDEC:                              ; DATA XREF: ROM:0002BDEC↑o
                beq.w   loc_EF448
                move.b  $B(a2),d0
                ext.w   d0
                movea.l 4(a2),a0
                add.w   d0,8(a0)

loc_EEDFE:                              ; DATA XREF: ROM:00029FE0↑o
                                        ; ROM:0002A050↑o
                addq.w  #1,$C(a2)
                cmpi.w  #$6E,$C(a2) ; 'n'
                blt.w   loc_EF448

loc_EEE0C:                              ; DATA XREF: ROM:00029AF4↑o
                                        ; ROM:0002A048↑o
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)
                clr.l   4(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EEE1E:                              ; DATA XREF: RunUpdate_TheMachine+D0↑o
                tst.b   8(a2)
                beq.w   loc_EF448
                tst.b   9(a2)
                beq.w   loc_EF448
                move.l  #$FF8374,var_A(a6)
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_EEE58
                moveq   #2,d1
                cmp.w   d1,d0
                beq.w   loc_EEF4C
                moveq   #3,d1
                cmp.w   d1,d0
                beq.w   loc_EEF78
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EEE58:                              ; CODE XREF: RunUpdate_TheMachine+1050↑j
                tst.w   $10(a2)
                bne.w   loc_EEF06
                jsr     Util_rand
                andi.w  #3,d0
                move.w  d0,d2
                clr.l   -(sp)
                pea     (off_20).w
                pea     (off_20).w
                move.w  $A(a3),d0
                addi.w  #-$2C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0EBC).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $1C(sp),sp
                tst.l   4(a2)
                beq.s   loc_EEEFE

loc_EEE9E:                              ; DATA XREF: ROM:0002A4BC↑o
                                        ; ROM:0002A59C↑o
                pea     (6).w
                move.b  d2,d0
                addq.b  #7,d0
                move.l  d0,-(sp)
                move.l  4(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (5).w
                pea     (3).w
                jsr     Util_RandomInRange
                lea     $14(sp),sp
                move.b  d0,$B(a2)
                clr.w   $C(a2)
                move.b  #2,9(a2)
                jsr     Util_rand
                andi.w  #1,d0

loc_EEEDC:                              ; DATA XREF: ROM:0002C1F8↑o
                beq.s   loc_EEEF0
                neg.b   $B(a2)
                movea.l 4(a2),a0
                ori.w   #$4000,$22(a0)

loc_EEEEC:                              ; DATA XREF: ROM:00029F38↑o
                                        ; ROM:0002A148↑o ...
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EEEF0:                              ; CODE XREF: RunUpdate_TheMachine:loc_EEEDC↑j
                movea.l 4(a2),a0
                andi.w  #$BFFF,$22(a0)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EEEFE:                              ; CODE XREF: RunUpdate_TheMachine+10AA↑j
                                        ; RunUpdate_TheMachine+1184↓j
                clr.b   9(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EEF06:                              ; CODE XREF: RunUpdate_TheMachine+106A↑j
                movea.l var_A(a6),a0
                move.w  $10(a0),d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l d0,a0
                tst.l   $32(a4,a0.l)
                bne.w   loc_EF448
                clr.l   -(sp)
                pea     (off_20).w
                pea     (off_20).w
                move.w  $A(a3),d0
                addi.w  #-$2C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0CE8).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $1C(sp),sp
                bra.w   loc_EE90A
; ---------------------------------------------------------------------------

loc_EEF4C:                              ; CODE XREF: RunUpdate_TheMachine+1056↑j
                move.b  $B(a2),d0
                ext.w   d0
                movea.l 4(a2),a0
                add.w   d0,8(a0)
                addq.w  #1,$C(a2)
                cmpi.w  #$6E,$C(a2) ; 'n'
                blt.w   loc_EF448
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)
                clr.l   4(a2)
                bra.s   loc_EEEFE
; ---------------------------------------------------------------------------

loc_EEF78:                              ; CODE XREF: RunUpdate_TheMachine+105E↑j
                movea.l 4(a2),a0
                addq.w  #4,$A(a0)
                movea.l 4(a2),a0
                cmpi.w  #$55A,$A(a0)
                blt.w   loc_EF448
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)
                clr.l   4(a2)
                clr.b   9(a2)
                movea.l #$FF8374,a5
                clr.b   8(a5)
                move.b  #1,9(a5)
                pea     (2).w
                pea     ($17).w
                move.l  (a5),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                movea.l (a5),a0
                movea.l $3A(a0),a0
                move.w  #$14,4(a0)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EEFD4:                              ; DATA XREF: RunUpdate_TheMachine+CA↑o
                tst.b   9(a2)
                beq.s   loc_EEFE8
                move.b  $C(a4),d0
                btst    #0,d0
                bne.s   loc_EEFE8
                clr.b   9(a2)

loc_EEFE8:                              ; CODE XREF: RunUpdate_TheMachine+11E6↑j
                                        ; RunUpdate_TheMachine+11F0↑j
                tst.b   8(a2)
                beq.w   loc_EF448
                tst.w   $C(a2)
                bne.w   loc_EF17C
                move.w  $10(a2),d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_EF448
                add.l   d0,d0
                move.w  off_EF010(pc,d0.l),d0
                jmp     off_EF010(pc,d0.w)
; ---------------------------------------------------------------------------
off_EF010:      dc.w loc_EF018-*        ; DATA XREF: RunUpdate_TheMachine+1216↑r
                                        ; RunUpdate_TheMachine:off_EF010↓o ...
                dc.w loc_EF042-off_EF010
                dc.w loc_EF0B0-off_EF010
                dc.w loc_EF10E-off_EF010
; ---------------------------------------------------------------------------

loc_EF018:                              ; DATA XREF: RunUpdate_TheMachine:off_EF010↑o
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$5C,d1 ; '\'
                cmp.l   d1,d0
                ble.w   loc_EF448
                pea     ($FFFFFFFE).w
                move.l  a2,-(sp)
                jsr     sub_EF45E(pc)
                nop
                addq.l  #8,sp
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EF042:                              ; DATA XREF: RunUpdate_TheMachine+1220↑o
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_EF082
                pea     (2).w
                move.l  a2,-(sp)
                jsr     sub_EF45E(pc)
                nop
                addq.l  #8,sp
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$D8,d1
                cmp.l   d1,d0
                blt.w   loc_EF448
                andi.w  #$BFFF,$22(a3)

loc_EF078:                              ; CODE XREF: RunUpdate_TheMachine+12BC↓j
                move.w  #$8C,$C(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EF082:                              ; CODE XREF: RunUpdate_TheMachine+1258↑j
                pea     ($FFFFFFFE).w
                move.l  a2,-(sp)
                jsr     sub_EF45E(pc)
                nop
                addq.l  #8,sp
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$10E,d1
                cmp.l   d1,d0
                bgt.w   loc_EF448
                ori.w   #$4000,$22(a3)
                bra.s   loc_EF078
; ---------------------------------------------------------------------------

loc_EF0B0:                              ; DATA XREF: RunUpdate_TheMachine+1222↑o
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_EF0E4
                pea     (2).w
                move.l  a2,-(sp)
                jsr     sub_EF45E(pc)
                nop
                addq.l  #8,sp
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$50,d1 ; 'P'

loc_EF0DA:                              ; CODE XREF: RunUpdate_TheMachine+1520↓j
                cmp.l   d1,d0
                blt.w   loc_EF448
                bra.w   loc_EE6D8
; ---------------------------------------------------------------------------

loc_EF0E4:                              ; CODE XREF: RunUpdate_TheMachine+12C6↑j
                pea     ($FFFFFFFE).w
                move.l  a2,-(sp)
                jsr     sub_EF45E(pc)
                nop
                addq.l  #8,sp
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$64,d1 ; 'd'

loc_EF104:                              ; CODE XREF: RunUpdate_TheMachine+154E↓j
                cmp.l   d1,d0
                bgt.w   loc_EF448
                bra.w   loc_EE6CE
; ---------------------------------------------------------------------------

loc_EF10E:                              ; DATA XREF: RunUpdate_TheMachine+1224↑o
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_EF14E
                pea     (2).w
                move.l  a2,-(sp)
                jsr     sub_EF45E(pc)
                nop
                addq.l  #8,sp
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$3C,d1 ; '<'
                cmp.l   d1,d0
                blt.w   loc_EF448
                andi.w  #$BFFF,$22(a3)

loc_EF144:                              ; CODE XREF: RunUpdate_TheMachine+1388↓j
                move.w  #$3C,$C(a2) ; '<'
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EF14E:                              ; CODE XREF: RunUpdate_TheMachine+1324↑j
                pea     ($FFFFFFFE).w
                move.l  a2,-(sp)
                jsr     sub_EF45E(pc)
                nop
                addq.l  #8,sp
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$3C,d1 ; '<'
                cmp.l   d1,d0
                bgt.w   loc_EF448
                ori.w   #$4000,$22(a3)
                bra.s   loc_EF144
; ---------------------------------------------------------------------------

loc_EF17C:                              ; CODE XREF: RunUpdate_TheMachine+1202↑j
                subq.w  #1,$C(a2)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EF184:                              ; DATA XREF: RunUpdate_TheMachine+C4↑o
                tst.b   9(a2)
                bne.s   loc_EF1DA
                tst.b   (s_player_is_motionless).l
                beq.w   loc_EF448
                move.b  ($FF5744).l,d0
                ext.w   d0
                cmp.w   $10(a2),d0
                bne.w   loc_EF448
                move.b  #1,9(a2)
                ori.b   #2,$C(a4)
                clr.l   $1E(a4)
                clr.l   $22(a4)
                pea     ($4A).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                pea     (off_14).w

loc_EF1C8:                              ; CODE XREF: RunUpdate_TheMachine+1456↓j
                pea     ($C3).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                bra.w   loc_EE444
; ---------------------------------------------------------------------------

loc_EF1DA:                              ; CODE XREF: RunUpdate_TheMachine+1396↑j
                move.w  (s_gamepad_input).l,d0
                andi.w  #$60,d0 ; '`'
                bne.s   loc_EF1F8
                clr.b   9(a2)
                andi.b  #$FD,$C(a4)

loc_EF1F0:                              ; CODE XREF: RunUpdate_TheMachine+145E↓j
                pea     ($4A).w
                bra.w   loc_EDFDE
; ---------------------------------------------------------------------------

loc_EF1F8:                              ; CODE XREF: RunUpdate_TheMachine+13F2↑j
                move.w  $10(a2),d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #2,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_flipper_instance_ptr_table,a0
                adda.l  d0,a0
                movea.l a0,a5
                cmpi.w  #6,$10(a2)
                bne.s   loc_EF21E
                move.w  #$3FF,d2
                bra.s   loc_EF222
; ---------------------------------------------------------------------------

loc_EF21E:                              ; CODE XREF: RunUpdate_TheMachine+1424↑j
                move.w  #$51E,d2

loc_EF222:                              ; CODE XREF: RunUpdate_TheMachine+142A↑j
                subq.w  #1,$A(a3)
                move.w  $A(a3),d0
                cmp.w   d2,d0
                ble.s   loc_EF24C
                move.w  $A(a3),d0
                addi.w  #$18,d0
                movea.l (a5),a0
                move.w  d0,$A(a0)
                move.w  d0,6(a5)
                subq.w  #1,$12(a4)
                pea     ($A).w
                bra.w   loc_EF1C8
; ---------------------------------------------------------------------------

loc_EF24C:                              ; CODE XREF: RunUpdate_TheMachine+143A↑j
                move.w  d2,$A(a3)
                bra.s   loc_EF1F0
; ---------------------------------------------------------------------------

loc_EF252:                              ; DATA XREF: RunUpdate_TheMachine+C2↑o
                if OPT_TM_VISIBILITY
                ; the same tests, each coordinate loaded once (d2, d4-d6 are not
                ; read again before they are set: they are free here)
                move.w  8(a3),d0
                move.w  d0,d1
                addi.w  #$18,d1                         ; right
                cmp.w   var_2(a6),d1
                blt.s   loc_EF288
                subi.w  #$30,d1                         ; left
                cmp.w   var_4(a6),d1
                bgt.s   loc_EF288
                move.w  $A(a3),d0
                move.w  d0,d1
                addi.w  #$20,d1                         ; bottom
                cmp.w   var_6(a6),d1
                blt.s   loc_EF288
                subi.w  #$38,d1                         ; top
                cmp.w   d7,d1
                ble.s   loc_EF29C
                bra.s   loc_EF288
                dc.w    $FFFF                           ; keeps the size of the original
                else
                move.w  8(a3),d2
                addi.w  #-$18,d2
                move.w  8(a3),d5
                addi.w  #$18,d5
                move.w  $A(a3),d6
                addi.w  #-$18,d6
                move.w  $A(a3),d4
                addi.w  #$20,d4 ; ' '
                cmp.w   var_2(a6),d5
                blt.s   loc_EF288
                cmp.w   var_4(a6),d2
                bgt.s   loc_EF288
                cmp.w   var_6(a6),d4
                blt.s   loc_EF288
                cmp.w   d7,d6
                ble.s   loc_EF29C
                endc

loc_EF288:                              ; CODE XREF: RunUpdate_TheMachine+1484↑j
                                        ; RunUpdate_TheMachine+148A↑j ...
                andi.w  #$7FFF,$24(a3)
                movea.l $22(a2),a0
                andi.w  #$7FFF,$24(a0)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EF29C:                              ; CODE XREF: RunUpdate_TheMachine+1494↑j
                ori.w   #$8000,$24(a3)
                movea.l $22(a2),a0
                ori.w   #$8000,$24(a0)
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EF2B0:                              ; DATA XREF: RunUpdate_TheMachine+B4↑o
                tst.b   8(a2)
                beq.w   loc_EF448
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                tst.w   d0
                beq.s   loc_EF2D8
                moveq   #2,d1
                cmp.w   d1,d0
                beq.w   loc_EEB26
                moveq   #3,d1
                cmp.w   d1,d0
                beq.w   loc_EF38E
                bra.w   loc_EF448
; ---------------------------------------------------------------------------

loc_EF2D8:                              ; CODE XREF: RunUpdate_TheMachine+14D0↑j
                tst.w   $10(a2)
                bne.s   loc_EF344
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_EF316
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_EF2F8
                subq.w  #1,$A(a3)
                bra.s   loc_EF2FC
; ---------------------------------------------------------------------------

loc_EF2F8:                              ; CODE XREF: RunUpdate_TheMachine+14FE↑j
                addq.w  #1,$A(a3)

loc_EF2FC:                              ; CODE XREF: RunUpdate_TheMachine+1504↑j
                addq.w  #1,8(a3)
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$14,d1
                bra.w   loc_EF0DA
; ---------------------------------------------------------------------------

loc_EF316:                              ; CODE XREF: RunUpdate_TheMachine+14F4↑j
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_EF326
                addq.w  #1,$A(a3)
                bra.s   loc_EF32A
; ---------------------------------------------------------------------------

loc_EF326:                              ; CODE XREF: RunUpdate_TheMachine+152C↑j
                subq.w  #1,$A(a3)

loc_EF32A:                              ; CODE XREF: RunUpdate_TheMachine+1532↑j
                subq.w  #1,8(a3)
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$14,d1
                bra.w   loc_EF104
; ---------------------------------------------------------------------------

loc_EF344:                              ; CODE XREF: RunUpdate_TheMachine+14EA↑j
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_EF36E
                subq.w  #1,8(a3)
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$28,d1 ; '('
                cmp.l   d1,d0
                bgt.w   loc_EF448
                bra.w   loc_EE6D8
; ---------------------------------------------------------------------------

loc_EF36E:                              ; CODE XREF: RunUpdate_TheMachine+155A↑j
                addq.w  #1,8(a3)
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$28,d1 ; '('
                cmp.l   d1,d0
                blt.w   loc_EF448
                bra.w   loc_EE6CE
; ---------------------------------------------------------------------------

loc_EF38E:                              ; CODE XREF: RunUpdate_TheMachine+14DE↑j
                move.b  $A(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$6E,$C(a2) ; 'n'
                blt.w   loc_EF448
                move.l  a2,-(sp)
                jsr     sub_E9904
                bra.w   loc_EDFE4
; ---------------------------------------------------------------------------

loc_EF3B2:                              ; DATA XREF: RunUpdate_TheMachine+A8↑o
                tst.b   8(a2)
                beq.w   loc_EF448
                tst.l   4(a2)
                bne.s   loc_EF3C8
                cmpi.b  #2,8(a2)
                ble.s   loc_EF43C

loc_EF3C8:                              ; CODE XREF: RunUpdate_TheMachine+15CC↑j
                move.b  8(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_EF3DE
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_EF410
                bra.s   loc_EF448
; ---------------------------------------------------------------------------

loc_EF3DE:                              ; CODE XREF: RunUpdate_TheMachine+15E2↑j
                movea.l 4(a2),a0
                cmpi.b  #1,$2F(a0)
                bne.s   loc_EF448
                pea     (2).w
                clr.l   -(sp)
                move.l  4(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     ($17).w
                jsr     SetPlayerAnimation
                lea     $14(sp),sp
                bra.w   loc_EE3E8
; ---------------------------------------------------------------------------

loc_EF410:                              ; CODE XREF: RunUpdate_TheMachine+15E8↑j
                movea.l 4(a2),a0
                cmpi.b  #2,$2F(a0)
                bne.s   loc_EF448
                tst.b   9(a2)
                bne.w   loc_EE346
                jsr     Player_UpdateFacingFlag
                move.b  #3,8(a2)
                movea.l 4(a2),a0
                move.b  #1,$30(a0)
                bra.s   loc_EF448
; ---------------------------------------------------------------------------

loc_EF43C:                              ; CODE XREF: RunUpdate_TheMachine+15D4↑j
                jsr     Player_UpdateFacingFlag

loc_EF442:                              ; CODE XREF: RunUpdate_TheMachine+62A↑j
                move.b  #3,8(a2)

loc_EF448:                              ; CODE XREF: RunUpdate_TheMachine+92↑j
                                        ; RunUpdate_TheMachine+E2↑j ...
                if OPT_TM_OBJECT_LOOP
                if OPT_OBJECT_ADDRESSES
                addq.l  #4,d3                           ; the next entry
                else
                addq.l  #2,d3                           ; the next entry
                endc
loc_EF44A:
                cmp.l   (sp),d3                         ; the end of the list (pushed at the start)
                blt.w   loc_EDE50
                addq.l  #4,sp
                nop
                else
                addq.w  #1,d3

loc_EF44A:                              ; CODE XREF: RunUpdate_TheMachine+5A↑j
                cmp.w   (s_level_num_game_objs_to_update).l,d3
                blt.w   loc_EDE50
                endc
                movem.l var_34(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function RunUpdate_TheMachine


; =============== S U B R O U T I N E =======================================


sub_EF45E:                              ; CODE XREF: RunUpdate_TheMachine+1244↑p
                                        ; RunUpdate_TheMachine+1260↑p ...

arg_0           =  4
arg_4           =  8

                movem.l d2/a2-a3,-(sp)
                move.l  $C+arg_4(sp),d2
                movea.l $C+arg_0(sp),a3
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                tst.b   9(a3)
                beq.s   loc_EF4AC
                cmpi.b  #2,$D(a2)
                beq.s   loc_EF4E2
                cmpi.b  #3,$D(a2)
                beq.s   loc_EF4E2
                cmpi.b  #7,$D(a2)
                beq.s   loc_EF4E2
                cmpi.b  #4,$D(a2)
                beq.s   loc_EF4E2

loc_EF4AC:                              ; CODE XREF: sub_EF45E+2C↑j
                movea.l (a3),a0
                add.w   d2,8(a0)
                tst.b   9(a3)
                beq.s   loc_EF4E2
                move.w  $28(a2),d0
                move.l  d0,-(sp)
                move.w  $26(a2),d0
                add.w   d2,d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                movea.l 8(a2),a0
                add.w   d2,(a0)
                movea.l 8(a2),a0
                add.w   d2,4(a0)
                clr.w   (s_camera_move_timer_remaining).l

loc_EF4E2:                              ; CODE XREF: sub_EF45E+34↑j
                                        ; sub_EF45E+3C↑j ...
                movem.l (sp)+,d2/a2-a3
                rts
; End of function sub_EF45E


; =============== S U B R O U T I N E =======================================


Level_InitialisePersistentVars_TheMachine:                              ; CODE XREF: Application_StartLevelForCurrentPlayer:loc_D411E↑p
                clr.b   ($FF5752).l
                clr.b   ($FF5751).l
                clr.b   ($FF02B6).l
                clr.b   ($FFF208).l
                clr.b   ($FFEDAB).l
                clr.b   ($FFF204).l
                rts
; End of function Level_InitialisePersistentVars_TheMachine


; =============== S U B R O U T I N E =======================================


sub_EF50E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+694↓p
                                        ; RunCollisionAndLogic_TheMachine+E04↓p

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                move.b  #2,8(a2)
                pea     (1).w
                pea     ($11).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.w  #$3C,($FFF1EA).l ; '<'
                pea     (off_54).w
                jsr     GEMS_StartSound
                lea     $10(sp),sp
                movea.l (sp)+,a2
                rts
; End of function sub_EF50E


; =============== S U B R O U T I N E =======================================


sub_EF544:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+6A8↓p
                                        ; RunCollisionAndLogic_TheMachine+E14↓p

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                clr.b   8(a2)
                pea     (2).w
                pea     (6).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #$FF5764,a0
                andi.b  #$FB,(a0,d0.w)
                clr.b   $A(a2)
                pea     (off_54).w
                jsr     GEMS_StopSong
                lea     $10(sp),sp
                movea.l (sp)+,a2
                rts
; End of function sub_EF544
