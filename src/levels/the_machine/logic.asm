; ---------------------------------------------------------------------------
; The Machine: RunCollisionAndLogic_TheMachine, RunUpdate_TheMachine_GameObjUnk1, sub_F0948, sub_F0A10 ...
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


RunCollisionAndLogic_TheMachine:                              ; CODE XREF: RunCurrentLevelUpdate+8A↑p
                movem.l d2/a2-a5,-(sp)
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a5
                cmpi.w  #$230,$26(a5)
                blt.s   loc_EF620
                cmpi.w  #$38F,$26(a5)
                bgt.s   loc_EF620
                cmpi.w  #$220,$28(a5)
                bgt.s   loc_EF620
                jsr     Util_rand
                andi.l  #3,d0
                move.w  (s_frame_counter).l,d1
                andi.l  #3,d1
                cmp.l   d1,d0
                bne.s   loc_EF602
                jsr     Util_rand
                andi.w  #1,d0
                beq.s   loc_EF5F6
                move.w  #$EEE,d0
                bra.s   loc_EF5FA
; ---------------------------------------------------------------------------

loc_EF5F6:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+5E↑j
                move.w  #$888,d0

loc_EF5FA:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+64↑j
                move.w  d0,($FF4226).l
                bra.s   loc_EF60A
; ---------------------------------------------------------------------------

loc_EF602:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+52↑j
                move.w  #$E00,($FF4226).l

loc_EF60A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+70↑j
                pea     (3).w
                jsr     VDP_SetPaletteUploadRequestFlag
                addq.l  #4,sp
                move.b  #1,($FF7845).l
                bra.s   loc_EF642
; ---------------------------------------------------------------------------

loc_EF620:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+26↑j
                                        ; RunCollisionAndLogic_TheMachine+2E↑j ...
                tst.b   ($FF7845).l
                beq.s   loc_EF63C
                move.w  #$E00,($FF4226).l
                pea     (3).w
                jsr     VDP_SetPaletteUploadRequestFlag
                addq.l  #4,sp

loc_EF63C:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+96↑j
                clr.b   ($FF7845).l

loc_EF642:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+8E↑j
                cmpi.w  #$221,$28(a5)
                blt.s   loc_EF65E
                cmpi.w  #$16F,$26(a5)
                bgt.s   loc_EF65E
                move.b  #2,(s_lava_powerhouse_level_mode).l
                bra.w   loc_EF6FC
; ---------------------------------------------------------------------------

loc_EF65E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+B8↑j
                                        ; RunCollisionAndLogic_TheMachine+C0↑j
                cmpi.w  #$221,$28(a5)
                blt.s   loc_EF67A
                cmpi.w  #$471,$26(a5)
                blt.s   loc_EF67A
                move.b  #3,(s_lava_powerhouse_level_mode).l
                bra.w   loc_EF6FC
; ---------------------------------------------------------------------------

loc_EF67A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+D4↑j
                                        ; RunCollisionAndLogic_TheMachine+DC↑j
                cmpi.w  #$221,$28(a5)
                blt.s   loc_EF69A
                cmpi.w  #$16F,$26(a5)
                ble.s   loc_EF69A
                cmpi.w  #$2E0,$26(a5)
                bge.s   loc_EF69A
                clr.b   (s_lava_powerhouse_level_mode).l
                bra.s   loc_EF6FC
; ---------------------------------------------------------------------------

loc_EF69A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+F0↑j
                                        ; RunCollisionAndLogic_TheMachine+F8↑j ...
                cmpi.w  #$221,$28(a5)
                blt.s   loc_EF6BC
                cmpi.w  #$2E0,$26(a5)
                blt.s   loc_EF6BC
                cmpi.w  #$471,$26(a5)
                bge.s   loc_EF6BC
                move.b  #1,(s_lava_powerhouse_level_mode).l
                bra.s   loc_EF6FC
; ---------------------------------------------------------------------------

loc_EF6BC:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+110↑j
                                        ; RunCollisionAndLogic_TheMachine+118↑j ...
                cmpi.w  #$221,$28(a5)
                bge.s   loc_EF6F4
                cmpi.w  #$1BF,$26(a5)
                blt.s   loc_EF6F4
                cmpi.w  #$3FF,$26(a5)
                bgt.s   loc_EF6F4
                move.b  #4,(s_lava_powerhouse_level_mode).l
                cmpi.b  #4,(s_player_previous_lava_powerhouse_level_mode).l
                beq.s   loc_EF6FC
                pea     (off_4).w
                jsr     GEMS_PlayAudio
                addq.l  #4,sp
                bra.s   loc_EF6FC
; ---------------------------------------------------------------------------

loc_EF6F4:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+132↑j
                                        ; RunCollisionAndLogic_TheMachine+13A↑j ...
                move.b  #5,(s_lava_powerhouse_level_mode).l

loc_EF6FC:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+CA↑j
                                        ; RunCollisionAndLogic_TheMachine+E6↑j ...
                tst.b   (s_player_previous_lava_powerhouse_level_mode).l
                beq.s   loc_EF70E
                cmpi.b  #1,(s_player_previous_lava_powerhouse_level_mode).l
                bne.s   loc_EF728

loc_EF70E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+172↑j
                tst.b   (s_lava_powerhouse_level_mode).l
                beq.s   loc_EF728
                cmpi.b  #1,(s_lava_powerhouse_level_mode).l
                beq.s   loc_EF728
                move.b  #1,($FF10A4).l

loc_EF728:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+17C↑j
                                        ; RunCollisionAndLogic_TheMachine+184↑j ...
                tst.b   (s_player_previous_lava_powerhouse_level_mode).l
                bne.s   loc_EF73A
                cmpi.b  #1,(s_player_previous_lava_powerhouse_level_mode).l
                beq.s   loc_EF780

loc_EF73A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+19E↑j
                tst.b   (s_lava_powerhouse_level_mode).l
                beq.s   loc_EF74C
                cmpi.b  #1,(s_lava_powerhouse_level_mode).l
                bne.s   loc_EF780

loc_EF74C:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+1B0↑j
                pea     ($FF89B2).l
                jsr     InitialiseAnimObjSprite(pc)
                nop
                pea     ($FF89D4).l
                jsr     InitialiseAnimObjSprite(pc)
                nop
                pea     ($FF89F6).l
                jsr     InitialiseAnimObjSprite(pc)
                nop
                pea     ($FF8A18).l
                jsr     InitialiseAnimObjSprite(pc)
                nop
                lea     $10(sp),sp

loc_EF780:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+1A8↑j
                                        ; RunCollisionAndLogic_TheMachine+1BA↑j
                cmpi.w  #$2B0,(s_camera_y_pos).l
                bge.s   loc_EF794
                cmpi.w  #$107,(s_camera_y_pos).l
                bgt.s   loc_EF7AE

loc_EF794:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+1F8↑j
                pea     ($FF8220).l
                jsr     RunUpdate_TheMachine_GameObjUnk1(pc)
                nop
                pea     ($FF82CA).l
                jsr     RunUpdate_TheMachine_GameObjUnk1(pc)
                nop
                addq.l  #8,sp

loc_EF7AE:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+202↑j
                cmpi.b  #4,(s_lava_powerhouse_level_mode).l
                beq.s   loc_EF7D2
                cmpi.b  #4,(s_player_previous_lava_powerhouse_level_mode).l
                bne.s   loc_EF7D2
                move.w  (word_BFC94).l,d0
                move.l  d0,-(sp)
                jsr     GEMS_PlayAudio
                addq.l  #4,sp

loc_EF7D2:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+226↑j
                                        ; RunCollisionAndLogic_TheMachine+230↑j
                move.b  (s_lava_powerhouse_level_mode).l,(s_player_previous_lava_powerhouse_level_mode).l
                movea.l #$FF4063,a4
                clr.w   d2

loc_EF7E4:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+284↓j
                tst.b   (a4)
                beq.s   loc_EF80C
                clr.b   (a4)
                move.w  d2,d0
                addi.w  #$67,d0 ; 'g'
                move.w  d0,($FF783E).l
                move.w  #$18,(s_global_timer_used_in_level_update).l
                pea     ($2A).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                bra.s   loc_EF816
; ---------------------------------------------------------------------------

loc_EF80C:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+256↑j
                addq.w  #1,d2
                addq.l  #1,a4
                cmpi.w  #4,d2
                blt.s   loc_EF7E4

loc_EF816:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+27A↑j
                tst.b   (s_lava_powerhouse_level_mode).l
                bne.w   loc_EFC40
                movea.l #$FF872C,a4
                tst.b   8(a4)
                beq.s   loc_EF850
                clr.l   $1E(a5)
                clr.l   $22(a5)
                pea     ($FF7D7A).l
                jsr     sub_F0AF6(pc)
                nop
                clr.b   8(a4)
                pea     ($E).w
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp

loc_EF850:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+29A↑j
                tst.b   ($FF4047).l
                beq.s   loc_EF876
                pea     ($FF8A5C).l
                jsr     sub_F0948(pc)
                nop
                clr.b   ($FF4047).l
                pea     (off_14).w
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp

loc_EF876:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+2C6↑j
                tst.b   ($FF4048).l
                beq.s   loc_EF896
                clr.b   ($FF4048).l
                jsr     RunTrigger_PlayerFallingIntoDanger
                pea     ($13).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_EF896:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+2EC↑j
                tst.b   ($FF4049).l
                bne.s   loc_EF8A6
                tst.b   ($FF404A).l
                beq.s   loc_EF8E0

loc_EF8A6:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+30C↑j
                tst.b   ($FF4049).l
                beq.s   loc_EF8B8
                move.w  #$4D,($FF783E).l ; 'M'
                bra.s   loc_EF8C0
; ---------------------------------------------------------------------------

loc_EF8B8:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+31C↑j
                move.w  #$4E,($FF783E).l ; 'N'

loc_EF8C0:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+326↑j
                clr.b   ($FF4049).l
                clr.b   ($FF404A).l
                move.w  #$18,(s_global_timer_used_in_level_update).l
                pea     ($1A).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_EF8E0:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+314↑j
                jsr     TheMachine_ObjectUpdate_Unknown(pc)
                nop
                movea.l #$FF8198,a4
                movea.l #$FF87D6,a2
                cmpi.b  #1,9(a4)
                bne.s   loc_EF96A
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a3

loc_EF90E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+3A0↓j
                clr.b   8(a3)
                pea     (2).w
                pea     (3).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_EF90E
                tst.b   8(a2)
                beq.s   loc_EF93E
                pea     ($A).w
                bra.s   loc_EF95C
; ---------------------------------------------------------------------------

loc_EF93E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+3A6↑j
                move.b  #1,8(a2)
                pea     (2).w
                pea     ($25).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                pea     (9).w

loc_EF95C:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+3AC↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                clr.b   9(a4)
                bra.s   loc_EF988
; ---------------------------------------------------------------------------

loc_EF96A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+368↑j
                tst.b   9(a4)
                ble.s   loc_EF976
                subq.b  #1,9(a4)
                bra.s   loc_EF988
; ---------------------------------------------------------------------------

loc_EF976:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+3DE↑j
                tst.b   8(a4)
                beq.s   loc_EF988
                tst.b   $2A(a4)
                beq.s   loc_EF988
                move.b  #$1E,9(a4)

loc_EF988:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+3D8↑j
                                        ; RunCollisionAndLogic_TheMachine+3E4↑j ...
                pea     ($FF7D7A).l
                jsr     sub_F0B72(pc)
                nop
                pea     ($FF7D9C).l
                jsr     sub_F0B72(pc)
                nop
                addq.l  #8,sp
                jsr     sub_F0A10(pc)
                nop
                movea.l #$FF8A7E,a4
                movea.l #$FF8B06,a2
                tst.b   ($FF406B).l
                beq.s   loc_EFA00
                clr.b   ($FF406B).l
                movea.l (a4),a0
                cmpi.b  #4,$30(a0)
                beq.s   loc_EFA00
                movea.l (a4),a0
                move.b  #4,$30(a0)
                pea     (2).w
                pea     ($13).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                movea.l (a4),a0
                move.b  $30(a0),d0
                addi.b  #$1D,d0
                move.l  d0,-(sp)
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp

loc_EFA00:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+42A↑j
                                        ; RunCollisionAndLogic_TheMachine+43A↑j
                tst.b   8(a4)
                beq.w   loc_EFB9E
                tst.b   ($FFF204).l
                bne.w   loc_EFB9E
                move.b  8(a4),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_EFA34
                moveq   #2,d1
                cmp.w   d1,d0
                beq.w   loc_EFAF2
                moveq   #3,d1
                cmp.w   d1,d0
                beq.w   loc_EFB56
                bra.w   loc_EFB9E
; ---------------------------------------------------------------------------

loc_EFA34:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+48E↑j
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_EFB9E
                movea.l (a4),a0
                cmpi.b  #4,$31(a0)
                bne.w   loc_EFAE2
                tst.b   ($FF839E).l
                beq.s   loc_EFA5A
                cmpi.b  #5,$47(a5)
                bne.s   loc_EFA94

loc_EFA5A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+4C0↑j
                                        ; RunCollisionAndLogic_TheMachine+55E↓j
                movea.l (a4),a0
                move.b  #1,$30(a0)
                pea     (off_8).w
                pea     ($13).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                movea.l (a4),a0
                move.b  $30(a0),d0
                addi.b  #$1D,d0
                move.l  d0,-(sp)
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                pea     (1).w
                bra.s   loc_EFACC
; ---------------------------------------------------------------------------

loc_EFA94:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+4C8↑j
                movea.l (a4),a0
                move.b  #6,$30(a0)
                pea     (off_8).w
                pea     ($12).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                movea.l (a4),a0
                move.b  $30(a0),d0
                addi.b  #$1D,d0
                move.l  d0,-(sp)
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                pea     (2).w

loc_EFACC:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+502↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                clr.w   $C(a4)
                move.b  #2,8(a4)
                bra.w   loc_EFB9E
; ---------------------------------------------------------------------------

loc_EFAE2:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+4B6↑j
                movea.l (a4),a0
                cmpi.b  #6,$31(a0)
                bne.w   loc_EFB9E
                bra.w   loc_EFA5A
; ---------------------------------------------------------------------------

loc_EFAF2:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+494↑j
                addq.w  #1,$C(a4)
                cmpi.w  #$50,$C(a4) ; 'P'
                bne.w   loc_EFB9E
                move.b  #3,8(a4)
                clr.w   $C(a4)
                clr.b   $C(a5)
                movea.l (a4),a0
                move.b  $30(a0),d0
                andi.l  #$FF,d0
                add.w   d0,d0
                movea.l #unk_C5A0C,a0
                move.w  (a0,d0.w),$2E(a5)
                movea.l (a4),a0
                cmpi.b  #6,$30(a0)
                bne.s   loc_EFB48
                pea     (6).w
                jsr     Player_ApplyFlipperForce
                addq.l  #4,sp
                move.w  #$1E,($FFEDA4).l
                bra.s   loc_EFB9E
; ---------------------------------------------------------------------------

loc_EFB48:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+5A0↑j
                pea     (3).w
                jsr     Player_ApplyFlipperForce
                addq.l  #4,sp
                bra.s   loc_EFB9E
; ---------------------------------------------------------------------------

loc_EFB56:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+49C↑j
                addq.w  #1,$C(a4)
                cmpi.w  #$78,$C(a4) ; 'x'
                bne.s   loc_EFB9E
                clr.b   8(a4)
                clr.w   $C(a4)
                movea.l (a4),a0
                move.b  #6,$30(a0)
                pea     (off_8).w
                pea     ($13).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                movea.l (a4),a0
                move.b  $30(a0),d0
                addi.b  #$1D,d0
                move.l  d0,-(sp)
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp

loc_EFB9E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+474↑j
                                        ; RunCollisionAndLogic_TheMachine+47E↑j ...
                movea.l #$FF850C,a4
                cmpi.w  #$207,$26(a5)
                blt.s   loc_EFBF4
                cmpi.w  #$248,$26(a5)
                bgt.s   loc_EFBF4
                cmpi.w  #$620,$28(a5)
                blt.s   loc_EFBF4
                cmpi.w  #$669,$28(a5)
                bgt.s   loc_EFBF4
                tst.b   9(a4)
                bne.s   loc_EFBF8
                move.b  #1,8(a4)
                move.b  #1,9(a4)
                ori.b   #4,$C(a5)
                pea     (off_14).w
                pea     ($AA).w
                pea     (off_A0).w

loc_EFBE8:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+B3A↓j
                jsr     Camera_MoveToLocationAtSpeed
                lea     $C(sp),sp
                bra.s   loc_EFBF8
; ---------------------------------------------------------------------------

loc_EFBF4:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+61A↑j
                                        ; RunCollisionAndLogic_TheMachine+622↑j ...
                clr.b   9(a4)

loc_EFBF8:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+638↑j
                                        ; RunCollisionAndLogic_TheMachine+662↑j ...
                tst.b   8(a4)
                beq.w   loc_F08DA
                move.b  8(a4),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_EFC18
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_EFC2C
                bra.w   loc_F08DA
; ---------------------------------------------------------------------------

loc_EFC18:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+67C↑j
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_F08DA
                move.l  a4,-(sp)
                bsr.w   sub_EF50E
                bra.w   loc_F08D8
; ---------------------------------------------------------------------------

loc_EFC2C:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+682↑j
                tst.w   ($FFF1EA).l
                bne.w   loc_F08DA
                move.l  a4,-(sp)
                bsr.w   sub_EF544
                bra.w   loc_F08D8
; ---------------------------------------------------------------------------

loc_EFC40:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+28C↑j
                cmpi.b  #1,(s_lava_powerhouse_level_mode).l
                bne.w   loc_F00CE
                movea.l #$FF86C6,a4
                movea.l #$FF7B5A,a2
                tst.b   8(a4)
                beq.s   loc_EFCC0
                clr.l   $1E(a5)
                clr.l   $22(a5)
                clr.b   8(a4)
                pea     ($E).w
                jsr     Level_TriggerOSDMessage
                move.w  $14(a2),d0
                addi.w  #-$10,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                clr.w   $C(a2)
                move.b  #5,8(a2)
                pea     (2).w
                pea     ($D).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #6,$C(a5)
                pea     (off_50).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $24(sp),sp

loc_EFCC0:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+6CC↑j
                movea.l #$FF874E,a4
                tst.b   8(a4)
                beq.s   loc_EFCF0
                clr.l   $1E(a5)
                clr.l   $22(a5)
                pea     ($FF7B16).l
                jsr     sub_F0AF6(pc)
                nop
                clr.b   8(a4)
                pea     ($E).w
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp

loc_EFCF0:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+73A↑j
                tst.b   ($FF404E).l
                beq.s   loc_EFD16
                pea     ($FF8A3A).l
                jsr     sub_F0948(pc)
                nop
                clr.b   ($FF404E).l
                pea     (off_14).w
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp

loc_EFD16:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+766↑j
                tst.b   ($FF404D).l
                beq.s   loc_EFD36
                clr.b   ($FF404D).l
                jsr     RunTrigger_PlayerFallingIntoDanger
                pea     ($13).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_EFD36:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+78C↑j
                tst.b   ($FF404B).l
                bne.s   loc_EFD46
                tst.b   ($FF404C).l
                beq.s   loc_EFD80

loc_EFD46:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+7AC↑j
                tst.b   ($FF404B).l
                beq.s   loc_EFD58
                move.w  #$4F,($FF783E).l ; 'O'
                bra.s   loc_EFD60
; ---------------------------------------------------------------------------

loc_EFD58:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+7BC↑j
                move.w  #$50,($FF783E).l ; 'P'

loc_EFD60:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+7C6↑j
                clr.b   ($FF404B).l
                clr.b   ($FF404C).l
                move.w  #$18,(s_global_timer_used_in_level_update).l
                pea     ($1A).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_EFD80:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+7B4↑j
                jsr     TheMachine_ObjectUpdate_Unknown(pc)
                nop
                movea.l #$FF81DC,a4
                movea.l #$FF87F8,a2
                cmpi.b  #1,9(a4)
                bne.s   loc_EFE12
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a3

loc_EFDAE:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+848↓j
                clr.b   8(a3)
                pea     (2).w
                tst.w   d2
                beq.s   loc_EFDBE
                moveq   #5,d0
                bra.s   loc_EFDC0
; ---------------------------------------------------------------------------

loc_EFDBE:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+828↑j
                moveq   #3,d0

loc_EFDC0:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+82C↑j
                move.l  d0,-(sp)
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_EFDAE
                tst.b   8(a2)
                beq.s   loc_EFDE6
                pea     ($A).w
                bra.s   loc_EFE04
; ---------------------------------------------------------------------------

loc_EFDE6:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+84E↑j
                move.b  #1,8(a2)
                pea     (2).w
                pea     ($25).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                pea     (off_C).w

loc_EFE04:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+854↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                clr.b   9(a4)
                bra.s   loc_EFE30
; ---------------------------------------------------------------------------

loc_EFE12:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+808↑j
                tst.b   9(a4)
                ble.s   loc_EFE1E
                subq.b  #1,9(a4)
                bra.s   loc_EFE30
; ---------------------------------------------------------------------------

loc_EFE1E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+886↑j
                tst.b   8(a4)
                beq.s   loc_EFE30
                tst.b   $2A(a4)
                beq.s   loc_EFE30
                move.b  #$1E,9(a4)

loc_EFE30:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+880↑j
                                        ; RunCollisionAndLogic_TheMachine+88C↑j ...
                pea     ($FF7D9C).l
                jsr     sub_F0B72(pc)
                nop
                addq.l  #4,sp
                movea.l #$FF7B16,a4
                movea.l #$FF7B5A,a2
                cmpi.b  #4,8(a4)
                bne.w   loc_EFEDE
                tst.b   ($FF8404).l
                beq.s   loc_EFEBA
                tst.b   ($FF83E2).l
                beq.s   loc_EFEBA
                tst.b   ($FF839E).l
                beq.s   loc_EFEBA
                clr.b   8(a4)
                pea     ($E).w
                jsr     Level_TriggerOSDMessage
                move.w  $14(a2),d0
                addi.w  #-$10,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                lea     $C(sp),sp
                move.b  #5,8(a2)
                move.b  #6,$C(a5)
                pea     ($1E).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed

loc_EFEB2:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+97C↓j
                lea     $C(sp),sp
                bra.w   loc_EFF3C
; ---------------------------------------------------------------------------

loc_EFEBA:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+8CA↑j
                                        ; RunCollisionAndLogic_TheMachine+8D2↑j ...
                jsr     Player_UpdateFacingFlag
                move.b  #3,8(a4)
                movea.l 4(a4),a0
                move.b  #1,$30(a0)
                pea     ($F).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                bra.s   loc_EFF3C
; ---------------------------------------------------------------------------

loc_EFEDE:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+8C0↑j
                cmpi.b  #5,8(a4)
                bne.s   loc_EFF0E
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_EFF0E
                clr.b   8(a4)
                clr.w   $C(a4)
                jsr     Player_UpdateFacingFlag
                pea     (off_8).w
                pea     (1).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                bra.s   loc_EFEB2
; ---------------------------------------------------------------------------

loc_EFF0E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+954↑j
                                        ; RunCollisionAndLogic_TheMachine+95C↑j
                tst.w   $10(a4)
                beq.s   loc_EFF3C
                addq.w  #1,$C(a4)
                cmpi.w  #$3C,$C(a4) ; '<'
                blt.s   loc_EFF3C
                clr.w   $10(a4)
                pea     (2).w
                pea     (off_C).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.w   $C(a4)

loc_EFF3C:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+926↑j
                                        ; RunCollisionAndLogic_TheMachine+94C↑j ...
                jsr     sub_F0A10(pc)
                nop
                movea.l #$FF8AA0,a4
                movea.l #$FF8B28,a2
                tst.b   8(a4)
                beq.w   loc_F0076
                tst.b   ($FFF204).l
                bne.w   loc_F0076
                move.b  8(a4),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_EFF80
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_EFFE2
                moveq   #3,d1
                cmp.w   d1,d0
                beq.w   loc_F002E
                bra.w   loc_F0076
; ---------------------------------------------------------------------------

loc_EFF80:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+9DC↑j
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_F0076
                movea.l (a4),a0
                cmpi.b  #1,$31(a0)
                bne.w   loc_F0076
                movea.l (a4),a0
                move.b  #6,$30(a0)
                pea     (off_8).w
                pea     ($12).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                movea.l (a4),a0
                move.b  $30(a0),d0
                addi.b  #$1D,d0
                move.l  d0,-(sp)
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (1).w
                jsr     Level_TriggerOSDMessage
                lea     $1C(sp),sp
                clr.w   $C(a4)
                move.b  #2,8(a4)
                bra.w   loc_F0076
; ---------------------------------------------------------------------------

loc_EFFE2:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+9E2↑j
                addq.w  #1,$C(a4)
                cmpi.w  #$50,$C(a4) ; 'P'
                bne.w   loc_F0076
                move.b  #3,8(a4)
                clr.w   $C(a4)
                clr.b   $C(a5)
                movea.l (a4),a0

loc_F0000:                              ; DATA XREF: ROM:off_FFF8↑o
                                        ; ROM:00010038↑o ...
                move.b  $30(a0),d0

loc_F0004:                              ; DATA XREF: ROM:00091A24↑o
                andi.l  #$FF,d0
                add.w   d0,d0

loc_F000C:                              ; DATA XREF: ROM:0005586C↑o
                                        ; ROM:000D357A↑o ...
                movea.l #unk_C5A0C,a0

loc_F0012:                              ; DATA XREF: ROM:000D3234↑o
                                        ; ROM:000D32BA↑o
                move.w  (a0,d0.w),$2E(a5)
                pea     (6).w
                jsr     Player_ApplyFlipperForce

loc_F0022:                              ; DATA XREF: ROM:00036408↑o
                addq.l  #4,sp
                move.w  #$14,($FFEDA4).l
                bra.s   loc_F0076
; ---------------------------------------------------------------------------

loc_F002E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+9E8↑j
                                        ; DATA XREF: ROM:000D0E5C↑o
                addq.w  #1,$C(a4)
                cmpi.w  #$78,$C(a4) ; 'x'
                bne.s   loc_F0076
                clr.b   8(a4)
                clr.w   $C(a4)
                movea.l (a4),a0
                move.b  #1,$30(a0)
                pea     (off_8).w
                pea     ($13).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                movea.l (a4),a0
                move.b  $30(a0),d0
                addi.b  #$1D,d0
                move.l  d0,-(sp)
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp

loc_F0076:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+9C2↑j
                                        ; RunCollisionAndLogic_TheMachine+9CC↑j ...
                movea.l #$FF852E,a4
                cmpi.w  #$377,$26(a5)
                blt.w   loc_EFBF4
                cmpi.w  #$3B8,$26(a5)

loc_F008C:                              ; DATA XREF: ROM:000D0EC8↑o
                                        ; ROM:000D0FC0↑o ...
                bgt.w   loc_EFBF4
                cmpi.w  #$620,$28(a5)
                blt.w   loc_EFBF4
                cmpi.w  #$669,$28(a5)
                bgt.w   loc_EFBF4
                tst.b   9(a4)
                bne.w   loc_EFBF8
                move.b  #1,8(a4)
                move.b  #1,9(a4)
                ori.b   #4,$C(a5)
                pea     (off_14).w
                pea     ($4A).w
                pea     (off_78).w
                bra.w   loc_EFBE8
; ---------------------------------------------------------------------------

loc_F00CE:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+6B8↑j
                cmpi.b  #2,(s_lava_powerhouse_level_mode).l
                bne.w   loc_F03E8
                tst.b   ($FF405C).l
                beq.s   loc_F00F4
                clr.b   ($FF405C).l
                pea     ($29).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_F00F4:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+B50↑j
                tst.b   ($FF405B).l
                beq.s   loc_F010E

loc_F00FC:                              ; DATA XREF: ROM:00035F64↑o
                                        ; ROM:000361E8↑o
                clr.b   ($FF405B).l
                pea     (off_28).w

loc_F0106:                              ; DATA XREF: ROM:00062380↑o
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_F010E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+B6A↑j
                                        ; DATA XREF: ROM:00061426↑o
                movea.l #$FF8880,a4
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a2
                movea.l #$FF4058,a0
                lea     (a0,d2.w),a0
                movea.l a0,a3

loc_F0134:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+BDC↓j
                tst.b   (a3)
                beq.s   loc_F0160
                clr.b   (a3)
                tst.l   (a2)
                bne.s   loc_F0160
                pea     (off_C0D60).l
                move.l  a2,-(sp)
                jsr     InitialiseAnimationOnGameObject
                move.b  #1,8(a2)
                pea     ($16).w
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp

loc_F0160:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+BA6↑j
                                        ; RunCollisionAndLogic_TheMachine+BAC↑j
                addq.l  #1,a3
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #3,d2
                blt.s   loc_F0134
                tst.b   9(a4)
                beq.s   loc_F01AA

loc_F0174:                              ; DATA XREF: ROM:00094C84↑o
                subq.b  #1,9(a4)
                bne.s   loc_F01D4
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a2

loc_F018E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+C16↓j
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                clr.b   8(a2)
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #3,d2
                blt.s   loc_F018E
                bra.s   loc_F01D4
; ---------------------------------------------------------------------------

loc_F01AA:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+BE2↑j
                tst.b   8(a4)
                beq.s   loc_F01D4
                tst.b   $2A(a4)
                beq.s   loc_F01D4
                tst.b   $4C(a4)
                beq.s   loc_F01D4
                move.b  #$3C,9(a4) ; '<'
                addq.w  #1,($FF5756).l
                pea     ($17).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_F01D4:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+BE8↑j
                                        ; RunCollisionAndLogic_TheMachine+C18↑j ...
                movea.l #$FF79C2,a4
                movea.l #$FF7D9C,a2
                movea.l #$FF8374,a3
                move.b  #1,9(a4)
                cmpi.b  #4,8(a4)
                bne.s   loc_F0270
                tst.b   9(a3)
                beq.s   loc_F0206
                tst.b   9(a3)
                beq.s   loc_F024E
                tst.b   8(a3)
                bne.s   loc_F024E

loc_F0206:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+C68↑j
                clr.b   8(a4)
                pea     (off_10).w
                jsr     Level_TriggerOSDMessage
                move.w  $14(a2),d0
                addi.w  #-$10,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.b  #5,8(a2)
                move.b  #6,$C(a5)
                pea     ($1E).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $18(sp),sp
                bra.s   loc_F0270
; ---------------------------------------------------------------------------

loc_F024E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+C6E↑j
                                        ; RunCollisionAndLogic_TheMachine+C74↑j
                jsr     Player_UpdateFacingFlag
                move.b  #3,8(a4)
                movea.l 4(a4),a0
                move.b  #1,$30(a0)
                pea     ($F).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_F0270:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+C62↑j
                                        ; RunCollisionAndLogic_TheMachine+CBC↑j
                                        ; DATA XREF: ...
                movea.l #$FF79A0,a4

loc_F0276:                              ; DATA XREF: ROM:000609AC↑o
                move.b  #1,9(a4)
                tst.w   $10(a4)
                beq.s   loc_F02AA
                addq.w  #1,$C(a4)
                cmpi.w  #$3C,$C(a4) ; '<'
                blt.s   loc_F02AA
                clr.w   $10(a4)
                pea     (2).w
                pea     (off_C).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.w   $C(a4)

loc_F02AA:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+CF0↑j
                                        ; RunCollisionAndLogic_TheMachine+CFC↑j
                cmpi.b  #4,8(a4)
                bne.s   loc_F02CE
                clr.b   8(a4)
                pea     ($FF7D7A).l
                jsr     sub_F0AF6(pc)
                nop
                pea     (off_18).w
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp

loc_F02CE:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+D20↑j
                move.l  a4,-(sp)
                jsr     sub_F0B72(pc)
                nop
                pea     ($FF795C).l
                jsr     sub_F0B72(pc)
                nop
                addq.l  #8,sp
                movea.l #$FF86E8,a4
                tst.b   8(a4)
                beq.s   loc_F0314
                clr.l   $1E(a5)
                clr.l   $22(a5)
                pea     ($FF795C).l
                jsr     sub_F0AF6(pc)
                nop
                clr.b   8(a4)
                pea     ($19).w

loc_F030C:                              ; DATA XREF: ROM:0004CF24↑o
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp

loc_F0314:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+D5E↑j
                movea.l #$FF84EA,a4
                cmpi.w  #$87,$26(a5)
                blt.s   loc_F036A
                cmpi.w  #$C8,$26(a5)
                bgt.s   loc_F036A
                cmpi.w  #$2C0,$28(a5)
                blt.s   loc_F036A
                cmpi.w  #$30F,$28(a5)
                bgt.s   loc_F036A
                tst.b   9(a4)
                bne.s   loc_F036E
                move.b  #1,8(a4)
                move.b  #1,9(a4)
                ori.b   #4,$C(a5)
                pea     (off_14).w
                pea     (off_64).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $C(sp),sp
                bra.s   loc_F036E
; ---------------------------------------------------------------------------

loc_F036A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+D90↑j
                                        ; RunCollisionAndLogic_TheMachine+D98↑j ...
                clr.b   9(a4)

loc_F036E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+DAE↑j
                                        ; RunCollisionAndLogic_TheMachine+DD8↑j
                tst.b   8(a4)
                beq.s   loc_F03AA
                move.b  8(a4),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_F038A
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_F039A
                bra.s   loc_F03AA
; ---------------------------------------------------------------------------

loc_F038A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+DF0↑j
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_F03AA
                move.l  a4,-(sp)
                bsr.w   sub_EF50E
                bra.s   loc_F03A8
; ---------------------------------------------------------------------------

loc_F039A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+DF6↑j
                tst.w   ($FFF1EA).l
                bne.s   loc_F03AA
                move.l  a4,-(sp)
                bsr.w   sub_EF544

loc_F03A8:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+E08↑j
                addq.l  #4,sp

loc_F03AA:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+DE2↑j
                                        ; RunCollisionAndLogic_TheMachine+DF8↑j ...
                movea.l #$FF863E,a4
                cmpi.w  #$714,$28(a5)
                blt.w   loc_F08DA
                movea.l (a4),a0
                move.w  $A(a0),d0
                cmp.w   $14(a4),d0
                beq.w   loc_F08DA
                movea.l (a4),a0
                move.w  $14(a4),$A(a0)
                movea.l ($FF7524).l,a0
                move.w  #$64A,d0
                move.w  d0,$A(a0)
                move.w  d0,($FF752A).l
                bra.w   loc_F08DA
; ---------------------------------------------------------------------------

loc_F03E8:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+B46↑j
                cmpi.b  #3,(s_lava_powerhouse_level_mode).l
                bne.w   loc_F05C6
                tst.b   ($FF4060).l
                bne.s   loc_F0404
                tst.b   ($FF4061).l
                beq.s   loc_F041C

loc_F0404:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+E6A↑j
                clr.b   ($FF4060).l
                clr.b   ($FF4061).l
                pea     (off_2C).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_F041C:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+E72↑j
                tst.b   ($FF4062).l
                beq.s   loc_F0454
                move.w  #$66,($FF783E).l ; 'f'
                clr.b   ($FF4062).l
                move.w  #$18,(s_global_timer_used_in_level_update).l
                tst.b   ($FF83C0).l
                bne.s   loc_F0448
                pea     ($2B).w
                bra.s   loc_F044C
; ---------------------------------------------------------------------------

loc_F0448:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+EB0↑j
                pea     ($29).w

loc_F044C:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+EB6↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_F0454:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+E92↑j
                movea.l #$FF881A,a4
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a2
                movea.l #$FF405D,a0
                lea     (a0,d2.w),a0
                movea.l a0,a3

loc_F047A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+F22↓j
                tst.b   (a3)
                beq.s   loc_F04A6
                clr.b   (a3)
                tst.l   (a2)
                bne.s   loc_F04A6
                pea     (off_C0D60).l
                move.l  a2,-(sp)
                jsr     InitialiseAnimationOnGameObject
                move.b  #1,8(a2)
                pea     ($16).w
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp

loc_F04A6:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+EEC↑j
                                        ; RunCollisionAndLogic_TheMachine+EF2↑j
                addq.l  #1,a3
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #3,d2
                blt.s   loc_F047A
                tst.b   9(a4)
                beq.s   loc_F04F0
                subq.b  #1,9(a4)

loc_F04BE:                              ; DATA XREF: ROM:0009633C↑o
                bne.s   loc_F051A
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a2

loc_F04D4:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+F5C↓j
                                        ; DATA XREF: ROM:0007B3F0↑o
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                clr.b   8(a2)
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #3,d2
                blt.s   loc_F04D4
                bra.s   loc_F051A
; ---------------------------------------------------------------------------

loc_F04F0:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+F28↑j
                tst.b   8(a4)
                beq.s   loc_F051A
                tst.b   $2A(a4)
                beq.s   loc_F051A
                tst.b   $4C(a4)
                beq.s   loc_F051A
                move.b  #$3C,9(a4) ; '<'
                addq.w  #1,($FF5756).l
                pea     ($17).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_F051A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine:loc_F04BE↑j
                                        ; RunCollisionAndLogic_TheMachine+F5E↑j ...
                movea.l #$FF7B38,a4
                move.b  #1,9(a4)
                cmpi.b  #4,8(a4)
                bne.s   loc_F054A
                clr.b   8(a4)
                pea     ($FF7B16).l
                jsr     sub_F0AF6(pc)
                nop
                pea     (off_18).w
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp

loc_F054A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+F9C↑j
                pea     ($FF7B5A).l
                jsr     sub_F0B72(pc)
                nop
                addq.l  #4,sp
                movea.l #$FF870A,a4
                tst.b   8(a4)
                beq.s   loc_F0588
                clr.l   $1E(a5)
                clr.l   $22(a5)
                pea     ($FF7B5A).l
                jsr     sub_F0AF6(pc)
                nop
                clr.b   8(a4)
                pea     ($19).w
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp

loc_F0588:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+FD2↑j
                movea.l #$FF8660,a4
                cmpi.w  #$714,$28(a5)
                blt.w   loc_F08DA
                movea.l (a4),a0
                move.w  $A(a0),d0
                cmp.w   $14(a4),d0
                beq.w   loc_F08DA

loc_F05A6:                              ; DATA XREF: ROM:000643F8↑o
                movea.l (a4),a0
                move.w  $14(a4),$A(a0)
                movea.l ($FF752E).l,a0
                move.w  #$602,d0
                move.w  d0,$A(a0)
                move.w  d0,($FF7534).l
                bra.w   loc_F08DA
; ---------------------------------------------------------------------------

loc_F05C6:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+E60↑j
                cmpi.b  #4,(s_lava_powerhouse_level_mode).l
                bne.w   loc_F08C6
                move.l  a5,-(sp)
                jsr     CollisionResponse_SomeObjInTheMachine(pc)
                nop
                addq.l  #4,sp
                movea.l #$FF8AC2,a4
                movea.l #$FF861C,a2
                tst.b   8(a4)
                beq.w   loc_F06EE
                move.b  8(a4),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_F0610
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_F067C
                moveq   #3,d1
                cmp.w   d1,d0
                beq.w   loc_F06BE
                bra.w   loc_F06EE
; ---------------------------------------------------------------------------

loc_F0610:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+106C↑j
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_F06EE
                cmpi.b  #5,$47(a5)
                beq.s   loc_F0648
                move.b  #1,8(a2)
                movea.l (a4),a0
                clr.b   $30(a0)
                pea     (off_8).w
                pea     ($12).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                pea     ($66).w
                bra.s   loc_F0668
; ---------------------------------------------------------------------------

loc_F0648:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+1090↑j
                movea.l (a4),a0
                move.b  #7,$30(a0)
                pea     (off_8).w
                pea     ($12).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                pea     ($22).w

loc_F0668:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+10B6↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                clr.w   $C(a4)
                move.b  #2,8(a4)
                bra.s   loc_F06EE
; ---------------------------------------------------------------------------

loc_F067C:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+1072↑j
                addq.w  #1,$C(a4)
                cmpi.w  #$78,$C(a4) ; 'x'
                bne.s   loc_F06EE
                move.b  #3,8(a4)
                clr.w   $C(a4)
                clr.b   $C(a5)
                movea.l (a4),a0
                move.b  $30(a0),d0
                andi.l  #$FF,d0
                add.w   d0,d0
                movea.l #unk_C5A0C,a0
                move.w  (a0,d0.w),$2E(a5)
                pea     (3).w
                jsr     Player_ApplyFlipperForce
                addq.l  #4,sp
                bra.s   loc_F06EE
; ---------------------------------------------------------------------------

loc_F06BE:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+1078↑j
                addq.w  #1,$C(a4)
                cmpi.w  #$78,$C(a4) ; 'x'
                bne.s   loc_F06EE
                clr.b   8(a4)
                clr.w   $C(a4)
                movea.l (a4),a0
                move.b  #1,$30(a0)
                pea     (2).w
                pea     ($12).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_F06EE:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+105C↑j
                                        ; RunCollisionAndLogic_TheMachine+107C↑j ...
                movea.l #$FF8AE4,a4
                tst.b   8(a4)
                beq.w   loc_F07FA
                move.b  8(a4),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_F071C
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_F0788
                moveq   #3,d1
                cmp.w   d1,d0
                beq.w   loc_F07CA
                bra.w   loc_F07FA
; ---------------------------------------------------------------------------

loc_F071C:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+1178↑j
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_F07FA
                cmpi.b  #5,$47(a5)
                beq.s   loc_F0754
                move.b  #1,8(a2)
                movea.l (a4),a0
                clr.b   $30(a0)
                pea     (off_8).w
                pea     ($13).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                pea     ($66).w
                bra.s   loc_F0774
; ---------------------------------------------------------------------------

loc_F0754:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+119C↑j
                movea.l (a4),a0
                move.b  #1,$30(a0)
                pea     (off_8).w
                pea     ($13).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                pea     ($22).w

loc_F0774:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+11C2↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                clr.w   $C(a4)
                move.b  #2,8(a4)
                bra.s   loc_F07FA
; ---------------------------------------------------------------------------

loc_F0788:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+117E↑j
                addq.w  #1,$C(a4)
                cmpi.w  #$78,$C(a4) ; 'x'
                bne.s   loc_F07FA
                move.b  #3,8(a4)
                clr.w   $C(a4)
                clr.b   $C(a5)
                movea.l (a4),a0
                move.b  $30(a0),d0
                andi.l  #$FF,d0
                add.w   d0,d0
                movea.l #unk_C5A0C,a0
                move.w  (a0,d0.w),$2E(a5)
                pea     (3).w
                jsr     Player_ApplyFlipperForce
                addq.l  #4,sp
                bra.s   loc_F07FA
; ---------------------------------------------------------------------------

loc_F07CA:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+1184↑j
                addq.w  #1,$C(a4)
                cmpi.w  #$78,$C(a4) ; 'x'
                bne.s   loc_F07FA
                clr.b   8(a4)
                clr.w   $C(a4)
                movea.l (a4),a0
                move.b  #7,$30(a0)
                pea     (2).w
                pea     ($12).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_F07FA:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+1168↑j
                                        ; RunCollisionAndLogic_TheMachine+1188↑j ...
                movea.l #$FF8682,a4
                movea.l #$FF861C,a2
                cmpi.b  #1,9(a4)
                bne.s   loc_F085E
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a4,d0.l),a0
                movea.l a0,a5

loc_F0822:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+12B4↓j
                clr.b   8(a5)
                pea     (2).w
                pea     (3).w
                move.l  (a5),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a5
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_F0822
                move.b  #1,8(a2)
                pea     ($23).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                clr.b   9(a4)
                bra.s   loc_F087C
; ---------------------------------------------------------------------------

loc_F085E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+127C↑j
                tst.b   9(a4)
                ble.s   loc_F086A
                subq.b  #1,9(a4)
                bra.s   loc_F087C
; ---------------------------------------------------------------------------

loc_F086A:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+12D2↑j
                tst.b   8(a4)
                beq.s   loc_F087C
                tst.b   $2A(a4)
                beq.s   loc_F087C
                move.b  #$1E,9(a4)

loc_F087C:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+12CC↑j
                                        ; RunCollisionAndLogic_TheMachine+12D8↑j ...
                tst.b   ($FF4069).l
                bne.s   loc_F088C
                tst.b   ($FF406A).l
                beq.s   loc_F08DA

loc_F088C:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+12F2↑j
                tst.b   ($FF4069).l
                beq.s   loc_F089E
                move.w  #$6D,($FF783E).l ; 'm'
                bra.s   loc_F08A6
; ---------------------------------------------------------------------------

loc_F089E:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+1302↑j
                move.w  #$6E,($FF783E).l ; 'n'

loc_F08A6:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+130C↑j
                clr.b   ($FF4069).l
                clr.b   ($FF406A).l
                move.w  #$18,(s_global_timer_used_in_level_update).l
                pea     ($1A).w
                jsr     Level_TriggerOSDMessage
                bra.s   loc_F08D8
; ---------------------------------------------------------------------------

loc_F08C6:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+103E↑j
                cmpi.b  #5,(s_lava_powerhouse_level_mode).l
                bne.s   loc_F08DA
                move.l  a5,-(sp)
                jsr     CollisionResponse_SomeObjInTheMachine(pc)
                nop

loc_F08D8:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+698↑j
                                        ; RunCollisionAndLogic_TheMachine+6AC↑j ...
                addq.l  #4,sp

loc_F08DA:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+66C↑j
                                        ; RunCollisionAndLogic_TheMachine+684↑j ...
                movem.l (sp)+,d2/a2-a5
                rts
; End of function RunCollisionAndLogic_TheMachine


; =============== S U B R O U T I N E =======================================


RunUpdate_TheMachine_GameObjUnk1:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+20A↑p
                                        ; RunCollisionAndLogic_TheMachine+216↑p

arg_0           =  4

                movem.l d2/a2,-(sp)
                movea.l 8+arg_0(sp),a2
                tst.b   9(a2)
                beq.s   loc_F0942
                clr.b   9(a2)
                pea     (2).w
                pea     (off_18).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                movea.l (a2),a0
                andi.w  #$BFFF,$22(a0)
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                clr.w   d2

loc_F0914:                              ; CODE XREF: RunUpdate_TheMachine_GameObjUnk1+60↓j
                clr.b   8(a2)
                move.l  a2,-(sp)
                jsr     sub_F0948(pc)
                nop
                pea     (2).w
                pea     ($1A).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $10(sp),sp
                moveq   #$44,d0 ; 'D'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_F0914

loc_F0942:                              ; CODE XREF: RunUpdate_TheMachine_GameObjUnk1+C↑j
                movem.l (sp)+,d2/a2
                rts
; End of function RunUpdate_TheMachine_GameObjUnk1


; =============== S U B R O U T I N E =======================================


sub_F0948:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+2CE↑p
                                        ; RunCollisionAndLogic_TheMachine+76E↑p ...

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                tst.b   8(a2)
                bne.w   loc_F0A0C
                move.b  #1,8(a2)
                clr.b   9(a2)
                movea.l (a2),a0
                move.w  $12(a2),8(a0)
                movea.l (a2),a0
                move.w  $14(a2),$A(a0)
                movea.l (a2),a0
                move.w  $20(a2),$22(a0)
                movea.l (a2),a0
                movea.l $3A(a0),a0
                move.l  #rom_level_data_sprite_table_the_machine,$A(a0)
                movea.l (a2),a0
                movea.l $3A(a0),a0
                move.w  #3,6(a0)
                pea     (off_C).w
                pea     ($1B).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                tst.l   4(a2)
                bne.s   loc_F0A0C
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_F09D8
                pea     (unk_4000).w
                pea     (off_10).w
                pea     (off_10).w
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-5,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addq.w  #8,d0
                bra.s   loc_F09F8
; ---------------------------------------------------------------------------

loc_F09D8:                              ; CODE XREF: sub_F0948+6C↑j
                clr.l   -(sp)
                pea     (off_10).w
                pea     (off_10).w
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-5,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #-8,d0

loc_F09F8:                              ; CODE XREF: sub_F0948+8E↑j
                move.l  d0,-(sp)
                pea     (off_C112C).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $1C(sp),sp

loc_F0A0C:                              ; CODE XREF: sub_F0948+A↑j
                                        ; sub_F0948+62↑j
                movea.l (sp)+,a2
                rts
; End of function sub_F0948


; =============== S U B R O U T I N E =======================================


sub_F0A10:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+412↑p
                                        ; RunCollisionAndLogic_TheMachine:loc_EFF3C↑p
                movem.l a2-a5,-(sp)
                movea.l #s_game_object_array,a5
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0

loc_F0A2A:                              ; DATA XREF: ROM:000CC6D4↑o
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                movea.l a5,a4
                lea     $EE(a4),a4
                movea.l a5,a3
                lea     $B28(a3),a3
                cmpi.b  #4,8(a4)
                bne.w   loc_F0AF0
                move.b  #3,8(a4)
                move.w  $2E(a2),d0
                ext.l   d0
                cmpi.l  #$FFFFC000,d0
                bne.s   loc_F0AB0
                tst.b   $B96(a5)
                beq.s   loc_F0AD2
                tst.b   $BB8(a5)
                beq.s   loc_F0AD2
                tst.b   9(a3)
                beq.s   loc_F0AA0
                tst.b   8(a3)
                bne.s   loc_F0AA0
                move.l  a5,d0
                addi.l  #$550,d0

loc_F0A80:                              ; CODE XREF: sub_F0A10+9E↓j
                move.l  d0,-(sp)
                jsr     sub_F0AF6(pc)
                nop
                addq.l  #4,sp
                move.w  $10(a3),d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l d0,a0
                tst.l   $32(a2,a0.l)
                bne.s   loc_F0AF0
                pea     (off_10).w
                bra.s   loc_F0AE8
; ---------------------------------------------------------------------------

loc_F0AA0:                              ; CODE XREF: sub_F0A10+60↑j
                                        ; sub_F0A10+66↑j
                tst.b   $B52(a5)
                bne.s   loc_F0AD2
                move.l  a5,d0
                addi.l  #$154,d0
                bra.s   loc_F0A80
; ---------------------------------------------------------------------------

loc_F0AB0:                              ; CODE XREF: sub_F0A10+4E↑j
                move.w  $2E(a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Math_abs             ; int Math_abs(int n);
                                        ; Returns the absolute value of n.
                addq.l  #4,sp
                cmpi.l  #$4000,d0
                bls.s   loc_F0AD2
                move.l  a5,d0
                addi.l  #$52E,d0
                bra.s   loc_F0ADA
; ---------------------------------------------------------------------------

loc_F0AD2:                              ; CODE XREF: sub_F0A10+54↑j
                                        ; sub_F0A10+5A↑j ...
                move.l  a5,d0
                addi.l  #$2CA,d0

loc_F0ADA:                              ; CODE XREF: sub_F0A10+C0↑j
                move.l  d0,-(sp)
                jsr     sub_F0AF6(pc)
                nop
                addq.l  #4,sp
                pea     ($E).w

loc_F0AE8:                              ; CODE XREF: sub_F0A10+8E↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_F0AF0:                              ; CODE XREF: sub_F0A10+38↑j
                                        ; sub_F0A10+88↑j
                movem.l (sp)+,a2-a5
                rts
; End of function sub_F0A10


; =============== S U B R O U T I N E =======================================


sub_F0AF6:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+2AA↑p
                                        ; RunCollisionAndLogic_TheMachine+74A↑p ...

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
                move.w  $14(a2),d0
                addi.w  #-$10,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.w  #1,$10(a2)
                clr.w   $C(a2)
                move.b  #5,8(a2)
                pea     (2).w
                pea     ($D).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #6,$C(a3)
                pea     ($1E).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $20(sp),sp
                movem.l (sp)+,a2-a3
                rts
; End of function sub_F0AF6


; =============== S U B R O U T I N E =======================================


sub_F0B72:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+3FE↑p
                                        ; RunCollisionAndLogic_TheMachine+40A↑p ...

arg_0           =  4

                movem.l a2-a3,-(sp)
                movea.l 8+arg_0(sp),a2
                cmpi.b  #5,8(a2)
                bne.s   loc_F0BCC
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_F0BCC
                clr.b   8(a2)
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                clr.l   $1E(a3)
                clr.l   $22(a3)
                jsr     Player_UpdateFacingFlag
                pea     (off_8).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_F0BCC:                              ; CODE XREF: sub_F0B72+E↑j
                                        ; sub_F0B72+16↑j
                movem.l (sp)+,a2-a3
                rts
; End of function sub_F0B72


; =============== S U B R O U T I N E =======================================


TheMachine_ObjectUpdate_Unknown:                              ; CODE XREF: RunCollisionAndLogic_TheMachine:loc_EF8E0↑p
                                        ; RunCollisionAndLogic_TheMachine:loc_EFD80↑p
                movem.l d2/a2-a5,-(sp)
                movea.l #$FF02B6,a4
                movea.l #$FF3FFC,a5
                movea.l #$FF88E6,a3
                tst.b   $4A(a5)
                bne.s   loc_F0BF6
                tst.b   $53(a5)
                beq.w   loc_F0CB4

loc_F0BF6:                              ; CODE XREF: TheMachine_ObjectUpdate_Unknown+1A↑j
                tst.b   $4A(a5)
                beq.s   loc_F0C06
                move.w  #$4A,($FF783E).l ; 'J'
                bra.s   loc_F0C0E
; ---------------------------------------------------------------------------

loc_F0C06:                              ; CODE XREF: TheMachine_ObjectUpdate_Unknown+28↑j
                move.w  #$53,($FF783E).l ; 'S'

loc_F0C0E:                              ; CODE XREF: TheMachine_ObjectUpdate_Unknown+32↑j
                clr.b   $4A(a5)
                clr.b   $53(a5)
                move.w  #$18,(s_global_timer_used_in_level_update).l
                move.b  (a4),d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2
                tst.l   (a0)
                bne.s   loc_F0C5C
                pea     (off_C0D60).l
                move.l  a2,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                move.b  (a4),d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l d0,a0
                move.b  #1,8(a3,a0.l)

loc_F0C5C:                              ; CODE XREF: TheMachine_ObjectUpdate_Unknown+62↑j
                move.b  (a4),d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                add.l   a3,d0
                addi.l  #$66,d0 ; 'f'
                movea.l d0,a2
                movea.l d0,a0
                tst.l   (a0)
                bne.s   loc_F0CA0
                pea     (off_C0D60).l
                move.l  a2,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                move.b  (a4),d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l d0,a0
                move.b  #1,$6E(a3,a0.l)

loc_F0CA0:                              ; CODE XREF: TheMachine_ObjectUpdate_Unknown+A6↑j
                addq.b  #1,(a4)
                cmpi.b  #3,(a4)
                beq.s   loc_F0CB4
                pea     ($12).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_F0CB4:                              ; CODE XREF: TheMachine_ObjectUpdate_Unknown+20↑j
                                        ; TheMachine_ObjectUpdate_Unknown+D4↑j
                tst.b   9(a3)
                beq.s   loc_F0CF0
                subq.b  #1,9(a3)
                bne.s   loc_F0D10
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_F0CD4:                              ; CODE XREF: TheMachine_ObjectUpdate_Unknown+11A↓j
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                clr.b   8(a2)
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #6,d2
                blt.s   loc_F0CD4
                bra.s   loc_F0D10
; ---------------------------------------------------------------------------

loc_F0CF0:                              ; CODE XREF: TheMachine_ObjectUpdate_Unknown+E6↑j
                cmpi.b  #3,(a4)
                bne.s   loc_F0D10
                move.b  #$3C,9(a3) ; '<'
                clr.b   (a4)
                addq.b  #1,($FF10A4).l
                pea     ($11).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_F0D10:                              ; CODE XREF: TheMachine_ObjectUpdate_Unknown+EC↑j
                                        ; TheMachine_ObjectUpdate_Unknown+11C↑j ...
                movem.l (sp)+,d2/a2-a5
                rts
; End of function TheMachine_ObjectUpdate_Unknown


; =============== S U B R O U T I N E =======================================


InitialiseAnimObjSprite:                              ; CODE XREF: RunCollisionAndLogic_TheMachine+1C2↑p
                                        ; RunCollisionAndLogic_TheMachine+1CE↑p ...

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                tst.b   8(a2)
                bne.w   loc_F0DD2
                move.b  #1,8(a2)
                clr.b   9(a2)
                movea.l (a2),a0
                move.w  $12(a2),8(a0)
                movea.l (a2),a0
                move.w  $14(a2),$A(a0)
                movea.l (a2),a0
                move.w  $20(a2),$22(a0)
                movea.l (a2),a0
                movea.l $3A(a0),a0
                move.l  #rom_level_data_sprite_table_the_machine,$A(a0)
                movea.l (a2),a0
                movea.l $3A(a0),a0
                move.w  #3,6(a0)
                pea     (2).w
                pea     ($26).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_F0D9E
                pea     (unk_4000).w
                pea     (off_10).w
                pea     (off_20).w
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-$1C,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #$A,d0
                bra.s   loc_F0DBE
; ---------------------------------------------------------------------------

loc_F0D9E:                              ; CODE XREF: InitialiseAnimObjSprite+62↑j
                clr.l   -(sp)
                pea     (off_10).w
                pea     (off_20).w
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-$1C,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #-$A,d0

loc_F0DBE:                              ; CODE XREF: InitialiseAnimObjSprite+86↑j
                move.l  d0,-(sp)
                pea     (off_C1180).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $28(sp),sp

loc_F0DD2:                              ; CODE XREF: InitialiseAnimObjSprite+A↑j
                movea.l (sp)+,a2
                rts
; End of function InitialiseAnimObjSprite
