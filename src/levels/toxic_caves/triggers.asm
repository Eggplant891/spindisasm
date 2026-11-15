; ---------------------------------------------------------------------------
; Toxic Caves: Level_InitialisePersistentVars_ToxicCaves, RunTriggerDetection_ToxicCaves, sub_E98C0, sub_E9904 ...
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

                feature_default REGION_EU_CODE

; =============== S U B R O U T I N E =======================================


Level_InitialisePersistentVars_ToxicCaves:                              ; CODE XREF: Application_StartLevelForCurrentPlayer:loc_D410E↑p
                clr.b   ($FF02A4).l
                clr.b   ($FF02A5).l
                clr.b   ($FF02A6).l
                clr.b   ($FF02A7).l
                clr.b   ($FF02A8).l
                clr.b   ($FFEE7C).l
                clr.b   ($FF7840).l
                clr.b   ($FF9980).l
                rts
; End of function Level_InitialisePersistentVars_ToxicCaves


; =============== S U B R O U T I N E =======================================


RunTriggerDetection_ToxicCaves:                              ; CODE XREF: RunCurrentLevelUpdate+62↑p
                movem.l d2-d3/a2-a5,-(sp)
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a5
                move.b  ($FF89DC).l,d3
                ext.w   d3
                ext.l   d3
                subq.l  #1,d3
                moveq   #0,d3
                addx.l  d3,d3
                tst.w   d3
                beq.s   loc_E7620
                cmpi.w  #$24F,$26(a5)
                blt.s   loc_E7620
                cmpi.w  #$2B0,$26(a5)
                bgt.s   loc_E7620
                cmpi.w  #$509,$28(a5)
                blt.s   loc_E7620
                cmpi.w  #$528,$28(a5)
                bgt.s   loc_E7620
                move.b  $C(a5),d0
                btst    #7,d0
                bne.w   loc_E98BA
                jsr     Trigger_OnPlayerDeath
                bra.w   loc_E98BA
; ---------------------------------------------------------------------------

loc_E7620:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+32↑j
                                        ; RunTriggerDetection_ToxicCaves+3A↑j ...
                cmpi.w  #$222,(s_camera_y_pos).l
                bgt.s   loc_E7654
                tst.b   ($FF7845).l
                bne.s   loc_E764A
                pea     ($11).w
                pea     (3).w
                jsr     VDP_Palette_LoadIntoSlot
                addq.l  #8,sp
                move.b  #1,($FF846A).l

loc_E764A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+7A↑j
                move.b  #1,($FF7845).l
                bra.s   loc_E7672
; ---------------------------------------------------------------------------

loc_E7654:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+72↑j
                tst.b   ($FF7845).l
                beq.s   loc_E766C
                pea     (off_10).w
                pea     (3).w
                jsr     VDP_Palette_LoadIntoSlot
                addq.l  #8,sp

loc_E766C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+A4↑j
                clr.b   ($FF7845).l

loc_E7672:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+9C↑j
                cmpi.w  #$767,$28(a5)
                blt.s   loc_E769E
                cmpi.w  #$798,$28(a5)
                bgt.s   loc_E769E
                cmpi.w  #$80,$26(a5)
                blt.s   loc_E769E
                cmpi.w  #$1B6,$26(a5)
                bgt.s   loc_E769E
                move.b  #4,(s_lava_powerhouse_level_mode).l
                bra.w   loc_E7866
; ---------------------------------------------------------------------------

loc_E769E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+C2↑j
                                        ; RunTriggerDetection_ToxicCaves+CA↑j ...
                cmpi.w  #$767,$28(a5)
                blt.s   loc_E76CA
                cmpi.w  #$798,$28(a5)
                bgt.s   loc_E76CA
                cmpi.w  #$346,$26(a5)
                blt.s   loc_E76CA
                cmpi.w  #$798,$26(a5)
                bgt.s   loc_E76CA
                move.b  #5,(s_lava_powerhouse_level_mode).l
                bra.w   loc_E7866
; ---------------------------------------------------------------------------

loc_E76CA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+EE↑j
                                        ; RunTriggerDetection_ToxicCaves+F6↑j ...
                cmpi.w  #$540,$28(a5)
                ble.s   loc_E76F4
                cmpi.w  #$7A4,$28(a5)
                bgt.s   loc_E76F4
                cmpi.w  #$1B7,$26(a5)
                blt.s   loc_E76F4
                cmpi.w  #$347,$26(a5)
                bgt.s   loc_E76F4
                clr.b   (s_lava_powerhouse_level_mode).l
                bra.w   loc_E7866
; ---------------------------------------------------------------------------

loc_E76F4:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+11A↑j
                                        ; RunTriggerDetection_ToxicCaves+122↑j ...
                cmpi.w  #$222,$28(a5)
                ble.s   loc_E7718
                cmpi.w  #$52F,$28(a5)
                bgt.s   loc_E7718
                cmpi.w  #$1B0,$26(a5)
                bgt.s   loc_E7718
                move.b  #1,(s_lava_powerhouse_level_mode).l
                bra.w   loc_E7866
; ---------------------------------------------------------------------------

loc_E7718:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+144↑j
                                        ; RunTriggerDetection_ToxicCaves+14C↑j ...
                cmpi.w  #$222,$28(a5)
                ble.s   loc_E773C
                cmpi.w  #$52F,$28(a5)
                bgt.s   loc_E773C
                cmpi.w  #$34F,$26(a5)
                blt.s   loc_E773C
                move.b  #2,(s_lava_powerhouse_level_mode).l
                bra.w   loc_E7866
; ---------------------------------------------------------------------------

loc_E773C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+168↑j
                                        ; RunTriggerDetection_ToxicCaves+170↑j ...
                cmpi.w  #$230,$28(a5)
                bgt.s   loc_E7782
                cmpi.w  #$1CD,$26(a5)
                blt.s   loc_E7782
                cmpi.w  #$333,$26(a5)
                bgt.s   loc_E7782
                move.b  #3,(s_lava_powerhouse_level_mode).l
                tst.b   ($FF8976).l
                beq.w   loc_E7866
                cmpi.w  #4,($FF548E).l
                beq.w   loc_E7866
                pea     (off_4).w
                jsr     GEMS_PlayAudio

loc_E777C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1FC↓j
                addq.l  #4,sp
                bra.w   loc_E7866
; ---------------------------------------------------------------------------

loc_E7782:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+18C↑j
                                        ; RunTriggerDetection_ToxicCaves+194↑j ...
                cmpi.w  #$1B3,$26(a5)
                blt.s   loc_E77B4
                cmpi.w  #$34C,$26(a5)
                bgt.s   loc_E77B4
                cmpi.w  #$242,$28(a5)
                blt.s   loc_E77B4
                cmpi.w  #$4C3,$28(a5)
                bgt.s   loc_E77B4
                move.b  #8,(s_lava_powerhouse_level_mode).l
                move.l  a5,-(sp)
                jsr     RunPlayerPinballPhysics
                bra.s   loc_E777C
; ---------------------------------------------------------------------------

loc_E77B4:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1D2↑j
                                        ; RunTriggerDetection_ToxicCaves+1DA↑j ...
                cmpi.w  #$A4,$26(a5)
                blt.s   loc_E77E0
                cmpi.w  #$12C,$26(a5)
                bgt.s   loc_E77E0
                cmpi.w  #$578,$28(a5)
                blt.s   loc_E77E0
                cmpi.w  #$758,$28(a5)
                bgt.s   loc_E77E0
                move.b  #9,(s_lava_powerhouse_level_mode).l
                bra.w   loc_E7866
; ---------------------------------------------------------------------------

loc_E77E0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+204↑j
                                        ; RunTriggerDetection_ToxicCaves+20C↑j ...
                cmpi.w  #$3AC,$26(a5)
                blt.s   loc_E780A
                cmpi.w  #$45B,$26(a5)
                bgt.s   loc_E780A
                cmpi.w  #$578,$28(a5)
                blt.s   loc_E780A
                cmpi.w  #$758,$28(a5)
                bgt.s   loc_E780A
                move.b  #$A,(s_lava_powerhouse_level_mode).l
                bra.s   loc_E7866
; ---------------------------------------------------------------------------

loc_E780A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+230↑j
                                        ; RunTriggerDetection_ToxicCaves+238↑j ...
                cmpi.w  #$51,$26(a5) ; 'Q'
                blt.s   loc_E7834
                cmpi.w  #$1AF,$26(a5)
                bgt.s   loc_E7834
                cmpi.w  #$532,$28(a5)
                blt.s   loc_E7834
                cmpi.w  #$570,$28(a5)
                bgt.s   loc_E7834
                move.b  #6,(s_lava_powerhouse_level_mode).l
                bra.s   loc_E7866
; ---------------------------------------------------------------------------

loc_E7834:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+25A↑j
                                        ; RunTriggerDetection_ToxicCaves+262↑j ...
                cmpi.w  #$350,$26(a5)
                blt.s   loc_E785E
                cmpi.w  #$4AF,$26(a5)
                bgt.s   loc_E785E
                cmpi.w  #$532,$28(a5)
                blt.s   loc_E785E
                cmpi.w  #$570,$28(a5)
                bgt.s   loc_E785E
                move.b  #7,(s_lava_powerhouse_level_mode).l
                bra.s   loc_E7866
; ---------------------------------------------------------------------------

loc_E785E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+284↑j
                                        ; RunTriggerDetection_ToxicCaves+28C↑j ...
                move.b  #$B,(s_lava_powerhouse_level_mode).l

loc_E7866:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+E4↑j
                                        ; RunTriggerDetection_ToxicCaves+110↑j ...
                cmpi.w  #$792,$28(a5)
                blt.s   loc_E7890
                cmpi.w  #$7A0,$28(a5)
                bgt.s   loc_E7890
                cmpi.w  #$267,$26(a5)
                blt.s   loc_E7890
                cmpi.w  #$297,$26(a5)
                bgt.s   loc_E7890
                move.b  #1,($FFEE7C).l
                bra.s   loc_E7896
; ---------------------------------------------------------------------------

loc_E7890:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+2B6↑j
                                        ; RunTriggerDetection_ToxicCaves+2BE↑j ...
                clr.b   ($FFEE7C).l

loc_E7896:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+2D8↑j
                move.b  ($FF89BB).l,d0
                ext.w   d0
                ext.l   d0
                moveq   #$FFFFFFFF,d1
                cmp.l   d0,d1
                bne.s   loc_E78FC
                cmpi.b  #9,(s_player_previous_lava_powerhouse_level_mode).l
                beq.s   loc_E78BA
                cmpi.b  #$A,(s_player_previous_lava_powerhouse_level_mode).l
                bne.s   loc_E78CE

loc_E78BA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+2F8↑j
                cmpi.b  #4,(s_lava_powerhouse_level_mode).l
                beq.s   loc_E78F6
                cmpi.b  #5,(s_lava_powerhouse_level_mode).l
                beq.s   loc_E78F6

loc_E78CE:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+302↑j
                cmpi.b  #1,(s_player_previous_lava_powerhouse_level_mode).l
                bne.s   loc_E78E2
                cmpi.b  #1,(s_lava_powerhouse_level_mode).l
                bne.s   loc_E78F6

loc_E78E2:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+320↑j
                cmpi.b  #2,(s_player_previous_lava_powerhouse_level_mode).l
                bne.s   loc_E78FC
                cmpi.b  #2,(s_lava_powerhouse_level_mode).l
                beq.s   loc_E78FC

loc_E78F6:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+30C↑j
                                        ; RunTriggerDetection_ToxicCaves+316↑j ...
                jsr     sub_DB69C

loc_E78FC:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+2EE↑j
                                        ; RunTriggerDetection_ToxicCaves+334↑j ...
                movea.l #$FF8594,a3
                cmpi.w  #$501,(s_camera_y_pos).l
                bgt.s   loc_E7920
                cmpi.w  #$3F9,(s_camera_y_pos).l
                blt.s   loc_E7920
                cmpi.w  #$255,(s_camera_x_pos).l
                ble.s   loc_E792E

loc_E7920:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+354↑j
                                        ; RunTriggerDetection_ToxicCaves+35E↑j
                move.l  a5,-(sp)
                move.l  a3,-(sp)
                jsr     ToxicCaves_BarrelObj_OnCollisionWithPlayer(pc)
                nop
                addq.l  #8,sp
                bra.s   loc_E7934
; ---------------------------------------------------------------------------

loc_E792E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+368↑j
                andi.b  #$7F,$B(a3)

loc_E7934:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+376↑j
                movea.l #$FF85D8,a3
                cmpi.w  #$501,(s_camera_y_pos).l
                bgt.s   loc_E7958
                cmpi.w  #$3F9,(s_camera_y_pos).l
                blt.s   loc_E7958
                cmpi.w  #$16F,(s_camera_x_pos).l
                bge.s   loc_E7966

loc_E7958:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+38C↑j
                                        ; RunTriggerDetection_ToxicCaves+396↑j
                move.l  a5,-(sp)
                move.l  a3,-(sp)
                jsr     ToxicCaves_BarrelObj_OnCollisionWithPlayer(pc)
                nop
                addq.l  #8,sp
                bra.s   loc_E796C
; ---------------------------------------------------------------------------

loc_E7966:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+3A0↑j
                andi.b  #$7F,$B(a3)

loc_E796C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+3AE↑j
                tst.b   ($FF9980).l
                beq.s   loc_E7994
                cmpi.w  #$53C,$28(a5)
                bgt.s   loc_E798E
                cmpi.w  #$474,$28(a5)
                blt.s   loc_E798E
                move.b  $C(a5),d0
                btst    #7,d0
                beq.s   loc_E7994

loc_E798E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+3C4↑j
                                        ; RunTriggerDetection_ToxicCaves+3CC↑j
                clr.b   ($FF9980).l

loc_E7994:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+3BC↑j
                                        ; RunTriggerDetection_ToxicCaves+3D6↑j
                cmpi.b  #1,(s_lava_powerhouse_level_mode).l
                bne.s   loc_E79C0
                cmpi.w  #$8A,(s_camera_x_pos).l
                bgt.s   loc_E79B2
                cmpi.w  #$2E1,(s_camera_y_pos).l
                ble.s   loc_E79C0

loc_E79B2:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+3F0↑j
                pea     ($FF861C).l
                jsr     sub_E992E(pc)
                nop
                addq.l  #4,sp

loc_E79C0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+3E6↑j
                                        ; RunTriggerDetection_ToxicCaves+3FA↑j
                cmpi.b  #2,(s_lava_powerhouse_level_mode).l
                bne.s   loc_E79EC
                cmpi.w  #$342,(s_camera_x_pos).l
                blt.s   loc_E79DE
                cmpi.w  #$2E1,(s_camera_y_pos).l
                ble.s   loc_E79EC

loc_E79DE:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+41C↑j
                pea     ($FF8660).l
                jsr     sub_E992E(pc)
                nop
                addq.l  #4,sp

loc_E79EC:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+412↑j
                                        ; RunTriggerDetection_ToxicCaves+426↑j
                move.b  (s_lava_powerhouse_level_mode).l,(s_player_previous_lava_powerhouse_level_mode).l
                tst.b   (s_lava_powerhouse_level_mode).l
                bne.w   loc_E8148
                tst.b   ($FF4019).l
                bne.s   loc_E7A10
                tst.b   ($FF4018).l
                beq.s   loc_E7A28

loc_E7A10:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+450↑j
                clr.b   ($FF4019).l
                clr.b   ($FF4018).l
                pea     ($F).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E7A28:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+458↑j
                tst.b   ($FF4024).l
                bne.s   loc_E7A38
                tst.b   ($FF4027).l
                beq.s   loc_E7A62

loc_E7A38:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+478↑j
                clr.b   ($FF4024).l
                clr.b   ($FF4027).l
                jsr     RunTrigger_PlayerFallingIntoDanger
                tst.b   ($FF7E70).l
                beq.s   loc_E7A56
                moveq   #$D,d0
                bra.s   loc_E7A58
; ---------------------------------------------------------------------------

loc_E7A56:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+49A↑j
                moveq   #$E,d0

loc_E7A58:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+49E↑j
                move.l  d0,-(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E7A62:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+480↑j
                movea.l #$FF89D4,a2
                tst.b   8(a2)
                beq.s   loc_E7A80
                cmpi.b  #5,9(a2)
                bne.s   loc_E7A80
                move.b  #6,9(a2)
                clr.w   $C(a5)

loc_E7A80:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+4B6↑j
                                        ; RunTriggerDetection_ToxicCaves+4BE↑j
                tst.b   ($FF4025).l
                beq.s   loc_E7AAA
                tst.b   ($FF4026).l
                beq.s   loc_E7AAA
                clr.b   ($FF4025).l
                clr.b   ($FF4026).l
                pea     ($FF86E8).l
                jsr     sub_E98C0(pc)
                nop
                addq.l  #4,sp

loc_E7AAA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+4D0↑j
                                        ; RunTriggerDetection_ToxicCaves+4D8↑j
                movea.l #$FF7C48,a3
                cmpi.b  #1,9(a3)
                bne.s   loc_E7B22
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a4

loc_E7ACC:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+538↓j
                clr.b   8(a4)
                pea     (2).w
                pea     ($17).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a4
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_E7ACC
                tst.b   ($FF7E70).l
                beq.s   loc_E7B04
                pea     (6).w
                jsr     Level_TriggerOSDMessage
                bra.s   loc_E7B1A
; ---------------------------------------------------------------------------

loc_E7B04:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+540↑j
                pea     (5).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                pea     ($FF7E68).l
                bsr.w   sub_E7548

loc_E7B1A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+54C↑j
                addq.l  #4,sp
                clr.b   9(a3)
                bra.s   loc_E7B40
; ---------------------------------------------------------------------------

loc_E7B22:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+500↑j
                tst.b   9(a3)
                ble.s   loc_E7B2E
                subq.b  #1,9(a3)
                bra.s   loc_E7B40
; ---------------------------------------------------------------------------

loc_E7B2E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+570↑j
                tst.b   8(a3)
                beq.s   loc_E7B40
                tst.b   $2A(a3)
                beq.s   loc_E7B40
                move.b  #$1E,9(a3)

loc_E7B40:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+56A↑j
                                        ; RunTriggerDetection_ToxicCaves+576↑j ...
                movea.l #$FF7CAE,a3
                cmpi.b  #1,9(a3)
                bne.s   loc_E7B92
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E7B62:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+5D2↓j
                clr.b   8(a2)
                clr.b   $A(a2)
                pea     (2).w
                pea     ($15).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$44,d0 ; 'D'
                adda.l  d0,a2
                addq.w  #2,d2
                cmpi.w  #3,d2
                blt.s   loc_E7B62
                clr.b   9(a3)
                bra.w   loc_E7C52
; ---------------------------------------------------------------------------

loc_E7B92:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+596↑j
                tst.b   9(a3)
                ble.s   loc_E7BA0
                subq.b  #1,9(a3)
                bra.w   loc_E7C52
; ---------------------------------------------------------------------------

loc_E7BA0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+5E0↑j
                tst.b   8(a3)
                beq.s   loc_E7C02
                tst.b   $4C(a3)
                beq.s   loc_E7C02
                move.b  #$1E,9(a3)
                tst.b   8(a2)
                bne.s   loc_E7BF0
                move.b  #1,8(a2)
                move.b  #6,$C(a5)
                clr.l   $1E(a5)
                clr.l   $22(a5)
                pea     ($1E).w
                pea     ($96).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $C(sp),sp
                pea     (off_4).w

loc_E7BE6:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+64A↓j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                bra.s   loc_E7C52
; ---------------------------------------------------------------------------

loc_E7BF0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+600↑j
                tst.b   ($FF8536).l
                beq.s   loc_E7BFC
                moveq   #3,d0
                bra.s   loc_E7BFE
; ---------------------------------------------------------------------------

loc_E7BFC:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+640↑j
                moveq   #2,d0

loc_E7BFE:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+644↑j
                move.l  d0,-(sp)
                bra.s   loc_E7BE6
; ---------------------------------------------------------------------------

loc_E7C02:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+5EE↑j
                                        ; RunTriggerDetection_ToxicCaves+5F4↑j
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a4

loc_E7C16:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+69A↓j
                tst.b   8(a4)
                beq.s   loc_E7C46
                tst.b   $A(a4)
                bne.s   loc_E7C46
                move.b  #1,$A(a4)
                tst.b   $2A(a2)
                bne.s   loc_E7C46
                tst.b   $B(a2)
                bne.s   loc_E7C46
                move.b  #1,$B(a2)
                pea     (1).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E7C46:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+664↑j
                                        ; RunTriggerDetection_ToxicCaves+66A↑j ...
                moveq   #$44,d0 ; 'D'
                adda.l  d0,a4
                addq.w  #2,d2
                cmpi.w  #3,d2
                blt.s   loc_E7C16

loc_E7C52:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+5D8↑j
                                        ; RunTriggerDetection_ToxicCaves+5E6↑j ...
                movea.l #$FF8BB0,a3
                movea.l #$FF79C2,a2
                tst.b   8(a3)
                beq.s   loc_E7C9A
                move.w  $14(a2),d0
                addi.w  #-$12,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($32).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp
                move.b  #1,$B(a2)
                clr.b   8(a3)

loc_E7C9A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+6AC↑j
                movea.l #$FF8A18,a3
                movea.l #$FF7CD0,a2
                movea.l #$FF7C8C,a4
                clr.w   d2

loc_E7CAE:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+7C0↓j
                cmpi.b  #1,8(a3)
                bne.s   loc_E7D2C
                tst.w   d3
                beq.s   loc_E7CC2
                move.w  $14(a2),d0
                addq.w  #8,d0
                bra.s   loc_E7CCA
; ---------------------------------------------------------------------------

loc_E7CC2:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+702↑j
                move.w  $14(a2),d0
                addi.w  #$C,d0

loc_E7CCA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+70A↑j
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.w  #3,$10(a2)
                clr.w   $C(a2)
                pea     ($A).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp
                move.b  #2,8(a3)
                tst.b   9(a4)
                bne.s   loc_E7D64
                tst.w   d3
                beq.s   loc_E7D64
                pea     (off_4).w
                pea     (off_18).w
                move.l  (a4),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,9(a4)
                clr.b   $A(a4)
                clr.w   $C(a4)
                bra.s   loc_E7D64
; ---------------------------------------------------------------------------

loc_E7D2C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+6FE↑j
                cmpi.b  #2,8(a3)
                bne.s   loc_E7D64
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E7D64
                clr.b   8(a3)
                move.l  #$FFFD0000,$22(a5)
                tst.w   d2
                beq.s   loc_E7D54
                move.l  #$FFF40000,d0
                bra.s   loc_E7D5A
; ---------------------------------------------------------------------------

loc_E7D54:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+794↑j
                move.l  #$C0000,d0

loc_E7D5A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+79C↑j
                move.l  d0,$1E(a5)
                jsr     Player_UpdateFacingFlag

loc_E7D64:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+74C↑j
                                        ; RunTriggerDetection_ToxicCaves+750↑j ...
                movea.l #$FF8A3A,a3
                movea.l #$FF80AA,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_E7CAE
                movea.l #$FF80AA,a3
                movea.l #$FF8A3A,a2
                clr.w   d2

loc_E7D88:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+910↓j
                cmpi.b  #1,8(a3)
                bne.w   loc_E7E8E
                move.w  $14(a2),d0
                addi.w  #$C,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($1E).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp
                move.b  #2,8(a3)
                movea.l #s_the_machine_anim_obj_location,a4
                move.b  ($FF02A4).l,d0
                ext.w   d0
                ext.l   d0
                tst.w   d0
                beq.s   loc_E7DE8
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_E7E24
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_E7E4A
                bra.w   loc_E7EB4
; ---------------------------------------------------------------------------

loc_E7DE8:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+820↑j
                pea     (off_C0D60).l
                move.l  a4,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                pea     (off_C0D60).l
                move.l  a4,d0
                moveq   #$66,d1 ; 'f'
                add.l   d1,d0

loc_E7E04:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+892↓j
                move.l  d0,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                addq.b  #1,($FF02A4).l
                pea     (off_8).w

loc_E7E18:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+8D6↓j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                bra.w   loc_E7EB4
; ---------------------------------------------------------------------------

loc_E7E24:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+826↑j
                pea     (off_C0D60).l
                move.l  a4,d0
                moveq   #$22,d1 ; '"'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                pea     (off_C0D60).l
                move.l  a4,d0
                addi.l  #$88,d0
                bra.s   loc_E7E04
; ---------------------------------------------------------------------------

loc_E7E4A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+82C↑j
                pea     (off_C0D60).l
                move.l  a4,d0
                moveq   #$44,d1 ; 'D'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     InitialiseAnimationOnGameObject
                pea     (off_C0D60).l
                move.l  a4,d0
                addi.l  #$AA,d0
                move.l  d0,-(sp)
                jsr     InitialiseAnimationOnGameObject
                lea     $10(sp),sp
                clr.w   $C(a4)
                move.b  #1,9(a4)
                addq.b  #1,($FF02A4).l
                pea     ($3E).w
                bra.s   loc_E7E18
; ---------------------------------------------------------------------------

loc_E7E8E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+7D8↑j
                cmpi.b  #2,8(a3)
                bne.s   loc_E7EB4
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E7EB4
                clr.b   8(a3)
                clr.l   $22(a5)
                move.l  #unk_40000,$22(a5)
                jsr     Player_UpdateFacingFlag

loc_E7EB4:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+82E↑j
                                        ; RunTriggerDetection_ToxicCaves+86A↑j ...
                movea.l #$FF7CD0,a3
                movea.l #$FF8A18,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_E7D88
                movea.l #$FF7CD0,a3
                movea.l #$FF7C8C,a2
                clr.w   d2

loc_E7ED8:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+988↓j
                cmpi.w  #3,$10(a3)
                bne.s   loc_E7F32
                addq.w  #1,$C(a3)
                cmpi.w  #$1E,$C(a3)
                bne.s   loc_E7F32
                clr.w   $10(a3)
                tst.b   9(a2)
                beq.s   loc_E7F32
                pea     (2).w
                pea     ($1B).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,8(a2)
                clr.b   9(a2)
                clr.b   $A(a2)
                tst.b   $B(a2)
                beq.s   loc_E7F32
                tst.l   4(a2)
                beq.s   loc_E7F32
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)
                clr.b   $B(a2)

loc_E7F32:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+928↑j
                                        ; RunTriggerDetection_ToxicCaves+934↑j ...
                movea.l #$FF80AA,a3
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_E7ED8
                movea.l #s_the_machine_anim_obj_location,a3
                tst.b   9(a3)
                beq.s   loc_E7F8C
                addq.w  #1,$C(a3)
                cmpi.w  #$5A,$C(a3) ; 'Z'
                bne.s   loc_E7F8C
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E7F6C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+9CA↓j
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #6,d2
                blt.s   loc_E7F6C
                clr.b   9(a3)
                clr.b   ($FF02A4).l

loc_E7F8C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+994↑j
                                        ; RunTriggerDetection_ToxicCaves+9A0↑j
                movea.l #$FF79C2,a3
                tst.b   $B(a3)
                beq.s   loc_E7FC6
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E7FC6
                clr.b   $B(a3)
                jsr     Player_UpdateFacingFlag
                clr.l   $1E(a5)
                clr.l   $22(a5)
                pea     (off_4).w
                pea     (1).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E7FC6:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+9E0↑j
                                        ; RunTriggerDetection_ToxicCaves+9E8↑j
                cmpi.w  #$1DF,$26(a5)
                blt.w   loc_E8050
                cmpi.w  #$25F,$26(a5)
                bgt.s   loc_E8050
                cmpi.w  #$540,$28(a5)
                blt.s   loc_E8050
                cmpi.w  #$5A6,$28(a5)
                bgt.s   loc_E8050
                movea.l #$FF7B38,a3
                tst.b   9(a3)
                bne.s   loc_E8004
                tst.w   d3
                beq.s   loc_E8004
                pea     (off_10).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E8004:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+A3C↑j
                                        ; RunTriggerDetection_ToxicCaves+A40↑j
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E8018:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+A94↓j
                tst.b   9(a2)
                bne.s   loc_E8040
                pea     (off_4).w
                pea     (off_18).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,9(a2)
                clr.b   $A(a2)
                clr.w   $C(a2)

loc_E8040:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+A66↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #3,d2
                blt.s   loc_E8018
                bra.w   loc_E8148
; ---------------------------------------------------------------------------

loc_E8050:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+A16↑j
                                        ; RunTriggerDetection_ToxicCaves+A20↑j ...
                cmpi.w  #$29F,$26(a5)
                blt.w   loc_E80D8
                cmpi.w  #$321,$26(a5)
                bgt.s   loc_E80D8
                cmpi.w  #$540,$28(a5)
                blt.s   loc_E80D8
                cmpi.w  #$5CF,$28(a5)
                bgt.s   loc_E80D8
                movea.l #$FF7B9E,a3
                tst.b   9(a3)
                bne.s   loc_E808E
                tst.w   d3
                beq.s   loc_E808E
                pea     (off_10).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E808E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+AC6↑j
                                        ; RunTriggerDetection_ToxicCaves+ACA↑j
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E80A2:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+B1E↓j
                tst.b   9(a2)
                bne.s   loc_E80CA
                pea     (off_4).w
                pea     (off_18).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,9(a2)
                clr.b   $A(a2)
                clr.w   $C(a2)

loc_E80CA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+AF0↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #3,d2
                blt.s   loc_E80A2
                bra.s   loc_E8148
; ---------------------------------------------------------------------------

loc_E80D8:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+AA0↑j
                                        ; RunTriggerDetection_ToxicCaves+AAA↑j ...
                cmpi.w  #$60E,$28(a5)
                ble.s   loc_E8148
                movea.l #$FF7B38,a3
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E80FA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+B90↓j
                tst.b   9(a2)
                beq.s   loc_E813C

loc_E8100:                              ; DATA XREF: ROM:off_98F6A↑o
                pea     (2).w
                pea     ($1B).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,8(a2)
                clr.b   9(a2)
                clr.b   $A(a2)
                tst.b   $B(a2)
                beq.s   loc_E813C
                tst.l   4(a2)
                beq.s   loc_E813C
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)
                clr.b   $B(a2)

loc_E813C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+B48↑j
                                        ; RunTriggerDetection_ToxicCaves+B70↑j ...
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #6,d2
                blt.s   loc_E80FA

loc_E8148:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+446↑j
                                        ; RunTriggerDetection_ToxicCaves+A96↑j ...
                cmpi.b  #1,(s_lava_powerhouse_level_mode).l
                bne.w   loc_E8826
                tst.b   ($FF402A).l
                beq.s   loc_E816E
                clr.b   ($FF402A).l
                pea     ($F).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E816E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+BA4↑j
                jsr     ToxicCavesTrigger_HowAboutARide(pc)
                nop
                movea.l #$FF8BD2,a3
                tst.b   8(a3)
                beq.s   loc_E81A6
                pea     ((aCcCc+3)).w   ; "cc>"
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($A).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp

loc_E81A6:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+BC8↑j
                movea.l #$FF8BF4,a3
                tst.b   8(a3)
                beq.s   loc_E81D8
                pea     ((aCcCc+3)).w   ; "cc>"
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($A).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp

loc_E81D8:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+BFA↑j
                pea     ($FF8A5C).l
                jsr     sub_E9968(pc)
                nop
                pea     ($FF8AA0).l
                jsr     sub_E9968(pc)
                nop
                pea     ($FF8A7E).l
                jsr     sub_E9968(pc)
                nop
                pea     ($FF8AC2).l
                jsr     sub_E9968(pc)
                nop
                lea     $10(sp),sp
                movea.l #$FF8DD0,a3
                tst.b   ($FF4097).l
                beq.s   loc_E828E
                clr.b   ($FF4097).l
                move.w  #$9B,($FF783E).l
                move.w  #$18,(s_global_timer_used_in_level_update).l
                move.b  ($FF02A5).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l d0,a0
                tst.l   (a3,a0.l)
                bne.s   loc_E8288
                pea     (off_C0D60).l
                move.b  ($FF02A5).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                pea     (a3,d0.l)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                move.b  ($FF02A5).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l d0,a0
                move.b  #1,8(a3,a0.l)

loc_E8288:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+C92↑j
                addq.b  #1,($FF02A5).l

loc_E828E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+C62↑j
                tst.b   9(a3)
                beq.s   loc_E82CA
                subq.b  #1,9(a3)
                bne.s   loc_E82F2
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E82AE:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+D10↓j
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                clr.b   8(a2)
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_E82AE
                bra.s   loc_E82F2
; ---------------------------------------------------------------------------

loc_E82CA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+CDC↑j
                cmpi.b  #5,($FF02A5).l
                bne.s   loc_E82F2
                move.b  #$3C,9(a3) ; '<'
                clr.b   ($FF02A5).l
                addq.w  #1,($FF5756).l
                pea     (off_18).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E82F2:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+CE2↑j
                                        ; RunTriggerDetection_ToxicCaves+D12↑j ...
                movea.l #$FF874E,a3
                movea.l #$FF786E,a2
                tst.b   $B(a2)
                beq.s   loc_E831C
                tst.b   ($FF404B).l
                beq.s   loc_E831C
                clr.b   ($FF404B).l
                move.l  a3,-(sp)
                jsr     sub_E98C0(pc)
                nop
                addq.l  #4,sp

loc_E831C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+D4C↑j
                                        ; RunTriggerDetection_ToxicCaves+D54↑j
                movea.l #$FF872C,a3
                tst.b   ($FF02A7).l
                bne.s   loc_E8342
                tst.b   ($FF404C).l
                beq.s   loc_E8342
                clr.b   ($FF404C).l
                move.l  a3,-(sp)
                jsr     sub_E98C0(pc)
                nop
                addq.l  #4,sp

loc_E8342:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+D72↑j
                                        ; RunTriggerDetection_ToxicCaves+D7A↑j
                movea.l #$FF861C,a3
                tst.b   ($FF4095).l
                bne.s   loc_E8358
                tst.b   ($FF4021).l
                beq.s   loc_E8390

loc_E8358:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+D98↑j
                clr.b   ($FF4095).l
                clr.b   ($FF4021).l
                move.b  #1,9(a3)
                pea     (2).w
                pea     ($2A).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     ($2A).w
                move.l  $22(a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp

loc_E8390:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+DA0↑j
                tst.b   ($FF404A).l
                bne.s   loc_E83A0
                tst.b   ($FF404D).l
                beq.s   loc_E83BE

loc_E83A0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+DE0↑j
                clr.b   ($FF404A).l
                clr.b   ($FF404D).l
                jsr     RunTrigger_PlayerFallingIntoDanger
                pea     ($21).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E83BE:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+DE8↑j
                movea.l #$FF8000,a3
                cmpi.b  #1,9(a3)
                bne.s   loc_E8436
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E83E0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+E4C↓j
                clr.b   8(a2)
                pea     (2).w
                pea     ($17).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_E83E0
                tst.b   ($FF7EF8).l
                beq.s   loc_E8418
                pea     (off_14).w
                jsr     Level_TriggerOSDMessage
                bra.s   loc_E842E
; ---------------------------------------------------------------------------

loc_E8418:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+E54↑j
                pea     ($13).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                pea     ($FF7EF0).l
                bsr.w   sub_E7548

loc_E842E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+E60↑j
                addq.l  #4,sp
                clr.b   9(a3)
                bra.s   loc_E8454
; ---------------------------------------------------------------------------

loc_E8436:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+E14↑j
                tst.b   9(a3)
                ble.s   loc_E8442
                subq.b  #1,9(a3)
                bra.s   loc_E8454
; ---------------------------------------------------------------------------

loc_E8442:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+E84↑j
                tst.b   8(a3)
                beq.s   loc_E8454
                tst.b   $2A(a3)
                beq.s   loc_E8454
                move.b  #$1E,9(a3)

loc_E8454:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+E7E↑j
                                        ; RunTriggerDetection_ToxicCaves+E8A↑j ...
                movea.l #$FF786E,a3
                movea.l #$FF7890,a2
                clr.w   d2

loc_E8462:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+F98↓j
                move.b  #1,9(a3)
                tst.w   $10(a3)
                beq.s   loc_E849C
                addq.w  #1,$C(a3)
                cmpi.w  #$3C,$C(a3) ; '<'
                blt.s   loc_E849C
                clr.w   $10(a3)
                pea     (2).w
                pea     ($39).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.w   $C(a3)
                move.b  #1,$B(a3)

loc_E849C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+EB6↑j
                                        ; RunTriggerDetection_ToxicCaves+EC2↑j
                cmpi.b  #4,8(a3)
                bne.s   loc_E850A
                pea     ($15).w
                jsr     Level_TriggerOSDMessage
                move.w  $14(a2),d0
                addi.w  #-$12,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.w  #1,$10(a2)
                clr.w   $C(a2)
                pea     (2).w
                pea     ($3A).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #6,$C(a5)
                pea     ($1E).w
                movea.l (a5),a0
                movea.l $3A(a0),a0
                move.w  2(a0),d0
                move.l  d0,-(sp)
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $24(sp),sp
                move.b  #5,8(a3)
                bra.s   loc_E853C
; ---------------------------------------------------------------------------

loc_E850A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+EEC↑j
                cmpi.b  #5,8(a3)
                bne.s   loc_E853C
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E853C
                clr.b   8(a3)
                clr.b   9(a3)
                jsr     Player_UpdateFacingFlag
                pea     (off_4).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E853C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+F52↑j
                                        ; RunTriggerDetection_ToxicCaves+F5A↑j ...
                movea.l #$FF7890,a3
                movea.l #$FF786E,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_E8462
                movea.l #$FF78B2,a3
                movea.l #$FF786E,a2
                move.b  #1,9(a3)
                cmpi.b  #4,8(a3)
                bne.s   loc_E85CA
                pea     ($1F).w
                jsr     Level_TriggerOSDMessage
                move.w  $14(a2),d0
                addi.w  #-$12,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.w  #1,$10(a2)
                clr.w   $C(a2)
                pea     (2).w
                pea     ($3A).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #6,$C(a5)
                pea     ($32).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $24(sp),sp
                move.b  #5,8(a3)
                bra.s   loc_E8600
; ---------------------------------------------------------------------------

loc_E85CA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+FB4↑j
                cmpi.b  #5,8(a3)
                bne.s   loc_E8600
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E8600
                clr.b   8(a3)
                clr.b   9(a3)
                clr.w   $C(a2)
                jsr     Player_UpdateFacingFlag
                pea     (off_4).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E8600:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1012↑j
                                        ; RunTriggerDetection_ToxicCaves+101A↑j ...
                movea.l #$FF841E,a3
                movea.l #$FF8220,a2
                movea.l #$FF81DC,a4
                cmpi.w  #$324,$28(a5)
                ble.s   loc_E8674
                tst.b   9(a2)
                beq.s   loc_E8674
                clr.w   d2

loc_E8622:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+10B8↓j
                pea     (2).w
                pea     ($1B).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,8(a2)
                clr.b   9(a2)
                clr.b   $A(a2)
                tst.b   $B(a2)
                beq.s   loc_E865E
                tst.l   4(a2)
                beq.s   loc_E865E
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)
                clr.b   $B(a2)

loc_E865E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1092↑j
                                        ; RunTriggerDetection_ToxicCaves+1098↑j
                clr.w   ($FFEDA4).l
                addq.w  #1,d2
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                cmpi.w  #2,d2
                blt.s   loc_E8622
                moveq   #$44,d0 ; 'D'
                suba.l  d0,a2

loc_E8674:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1062↑j
                                        ; RunTriggerDetection_ToxicCaves+1068↑j
                cmpi.b  #3,($FF02A7).l
                blt.s   loc_E86BA
                addq.w  #1,$C(a3)
                cmpi.w  #$1E,$C(a3)
                blt.s   loc_E86BA
                tst.b   9(a2)
                bne.s   loc_E86BA
                tst.b   $2B(a2)
                bne.s   loc_E86BA
                clr.b   ($FF02A7).l
                addq.w  #1,($FFF1FC).l
                clr.w   $C(a3)
                pea     (2).w
                pea     ($2D).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E86BA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+10C6↑j
                                        ; RunTriggerDetection_ToxicCaves+10D2↑j ...
                tst.b   ($FF4028).l
                bne.s   loc_E86CC
                tst.b   ($FF4029).l
                beq.w   loc_E98BA

loc_E86CC:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+110A↑j
                tst.b   ($FF4028).l
                beq.s   loc_E86E4
                move.w  #$2C,($FF783E).l ; ','
                clr.b   ($FF4028).l
                bra.s   loc_E86F2
; ---------------------------------------------------------------------------

loc_E86E4:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+111C↑j
                move.w  #$2D,($FF783E).l ; '-'
                clr.b   ($FF4029).l

loc_E86F2:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+112C↑j
                move.w  #$18,(s_global_timer_used_in_level_update).l
                tst.b   9(a2)
                beq.s   loc_E8708
                tst.b   $2B(a2)
                bne.w   loc_E98BA

loc_E8708:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1148↑j
                cmpi.b  #3,($FF02A7).l
                bge.s   loc_E8764
                cmpi.b  #3,$47(a5)
                bge.s   loc_E8764
                pea     ($4E).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                clr.w   d2

loc_E8728:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+11AC↓j
                tst.b   9(a2)
                bne.s   loc_E8758
                pea     (off_4).w
                pea     (off_18).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,9(a2)
                clr.b   $A(a2)
                clr.w   $C(a2)
                move.w  #$28,($FFEDA4).l ; '('

loc_E8758:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1176↑j
                addq.w  #1,d2
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                cmpi.w  #2,d2
                blt.s   loc_E8728

loc_E8764:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+115A↑j
                                        ; RunTriggerDetection_ToxicCaves+1162↑j
                addq.b  #1,($FF02A7).l
                move.b  ($FF02A7).l,d0
                ext.w   d0
                andi.l  #3,d0
                moveq   #1,d1
                cmp.l   d1,d0
                beq.s   loc_E878E
                moveq   #2,d1
                cmp.l   d1,d0
                beq.s   loc_E87A6
                moveq   #3,d1
                cmp.l   d1,d0
                beq.s   loc_E87B0
                bra.w   loc_E98BA
; ---------------------------------------------------------------------------

loc_E878E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+11C6↑j
                                        ; RunTriggerDetection_ToxicCaves+18A4↓j
                pea     (2).w
                pea     ($2E).w

loc_E8796:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+11F8↓j
                                        ; RunTriggerDetection_ToxicCaves+1A04↓j
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                bra.w   loc_E98BA
; ---------------------------------------------------------------------------

loc_E87A6:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+11CC↑j
                                        ; RunTriggerDetection_ToxicCaves+18AC↓j
                pea     (2).w
                pea     ($2F).w
                bra.s   loc_E8796
; ---------------------------------------------------------------------------

loc_E87B0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+11D2↑j
                                        ; RunTriggerDetection_ToxicCaves+18B8↓j
                pea     (2).w
                pea     (off_30).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                tst.b   8(a4)
                bne.s   loc_E881E
                pea     ($1A).w
                jsr     Level_TriggerOSDMessage
                moveq   #1,d0
                move.b  d0,$A(a4)
                move.b  d0,8(a4)
                clr.l   -(sp)
                pea     (off_30).w
                pea     (off_30).w
                move.w  $14(a4),d0
                move.l  d0,-(sp)
                movea.l (a4),a0
                move.w  $22(a0),d0
                andi.w  #$4000,d0
                beq.s   loc_E8800
                move.w  #$FFEC,d0
                bra.s   loc_E8802
; ---------------------------------------------------------------------------

loc_E8800:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1242↑j
                moveq   #$14,d0

loc_E8802:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1248↑j
                add.w   $12(a4),d0
                move.l  d0,-(sp)
                pea     (off_C0DA8).l
                move.l  a4,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $20(sp),sp
                bra.w   loc_E98BA
; ---------------------------------------------------------------------------

loc_E881E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1212↑j
                pea     ($1B).w
                bra.w   loc_E98B2
; ---------------------------------------------------------------------------

loc_E8826:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+B9A↑j
                cmpi.b  #2,(s_lava_powerhouse_level_mode).l
                bne.w   loc_E8E72
                tst.b   ($FF402D).l
                beq.s   loc_E884C
                clr.b   ($FF402D).l
                pea     ($F).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E884C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1282↑j
                jsr     ToxicCavesTrigger_HowAboutARide(pc)
                nop
                movea.l #$FF8C16,a3
                tst.b   8(a3)
                beq.s   loc_E8884
                pea     ((aCcCc+3)).w   ; "cc>"
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($A).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp

loc_E8884:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+12A6↑j
                movea.l #$FF8C38,a3
                tst.b   8(a3)
                beq.s   loc_E88B6
                pea     ((aCcCc+3)).w   ; "cc>"
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($A).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp

loc_E88B6:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+12D8↑j
                pea     ($FF8B06).l
                jsr     sub_E9968(pc)
                nop
                pea     ($FF8B4A).l
                jsr     sub_E9968(pc)
                nop
                pea     ($FF8B28).l
                jsr     sub_E9968(pc)
                nop
                pea     ($FF8B6C).l
                jsr     sub_E9968(pc)
                nop
                lea     $10(sp),sp
                movea.l #$FF8E7A,a3
                tst.b   ($FF4098).l
                beq.s   loc_E896C
                clr.b   ($FF4098).l
                move.w  #$9C,($FF783E).l
                move.w  #$18,(s_global_timer_used_in_level_update).l
                move.b  ($FF02A6).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l d0,a0
                tst.l   (a3,a0.l)
                bne.s   loc_E8966
                pea     (off_C0D60).l
                move.b  ($FF02A6).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                pea     (a3,d0.l)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                move.b  ($FF02A6).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l d0,a0
                move.b  #1,8(a3,a0.l)

loc_E8966:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1370↑j
                addq.b  #1,($FF02A6).l

loc_E896C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1340↑j
                tst.b   9(a3)
                beq.s   loc_E89A8
                subq.b  #1,9(a3)
                bne.s   loc_E89D0
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E898C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+13EE↓j
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                clr.b   8(a2)
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_E898C
                bra.s   loc_E89D0
; ---------------------------------------------------------------------------

loc_E89A8:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+13BA↑j
                cmpi.b  #5,($FF02A6).l
                bne.s   loc_E89D0
                move.b  #$3C,9(a3) ; '<'
                clr.b   ($FF02A6).l
                addq.w  #1,($FF5756).l
                pea     (off_18).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E89D0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+13C0↑j
                                        ; RunTriggerDetection_ToxicCaves+13F0↑j ...
                movea.l #$FF8770,a3
                movea.l #$FF795C,a2
                tst.b   $B(a2)
                beq.s   loc_E89FA
                tst.b   ($FF4033).l
                beq.s   loc_E89FA
                clr.b   ($FF4033).l
                move.l  a3,-(sp)
                jsr     sub_E98C0(pc)
                nop
                addq.l  #4,sp

loc_E89FA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+142A↑j
                                        ; RunTriggerDetection_ToxicCaves+1432↑j
                movea.l #$FF8792,a3
                tst.b   ($FF02A8).l
                bne.s   loc_E8A20
                tst.b   ($FF4030).l
                beq.s   loc_E8A20
                clr.b   ($FF4030).l
                move.l  a3,-(sp)
                jsr     sub_E98C0(pc)
                nop
                addq.l  #4,sp

loc_E8A20:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1450↑j
                                        ; RunTriggerDetection_ToxicCaves+1458↑j
                movea.l #$FF8660,a3
                tst.b   ($FF4096).l
                bne.s   loc_E8A36
                tst.b   ($FF4040).l
                beq.s   loc_E8A6E

loc_E8A36:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1476↑j
                clr.b   ($FF4096).l
                clr.b   ($FF4040).l
                move.b  #1,9(a3)
                pea     (2).w
                pea     ($2A).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     ($2A).w
                move.l  $22(a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp

loc_E8A6E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+147E↑j
                tst.b   ($FF4031).l
                bne.s   loc_E8A7E
                tst.b   ($FF4032).l
                beq.s   loc_E8A9C

loc_E8A7E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+14BE↑j
                clr.b   ($FF4031).l
                clr.b   ($FF4032).l
                jsr     RunTrigger_PlayerFallingIntoDanger
                pea     ($21).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E8A9C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+14C6↑j
                movea.l #$FF7FBC,a3
                cmpi.b  #1,9(a3)
                bne.s   loc_E8B14
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E8ABE:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+152A↓j
                clr.b   8(a2)
                pea     (2).w
                pea     ($17).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_E8ABE
                tst.b   ($FF7F3C).l
                beq.s   loc_E8AF6
                pea     (off_14).w
                jsr     Level_TriggerOSDMessage
                bra.s   loc_E8B0C
; ---------------------------------------------------------------------------

loc_E8AF6:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1532↑j
                pea     ($13).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                pea     ($FF7F34).l
                bsr.w   sub_E7548

loc_E8B0C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+153E↑j
                addq.l  #4,sp
                clr.b   9(a3)
                bra.s   loc_E8B32
; ---------------------------------------------------------------------------

loc_E8B14:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+14F2↑j
                tst.b   9(a3)
                ble.s   loc_E8B20
                subq.b  #1,9(a3)
                bra.s   loc_E8B32
; ---------------------------------------------------------------------------

loc_E8B20:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1562↑j
                tst.b   8(a3)
                beq.s   loc_E8B32
                tst.b   $2A(a3)
                beq.s   loc_E8B32
                move.b  #$1E,9(a3)

loc_E8B32:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+155C↑j
                                        ; RunTriggerDetection_ToxicCaves+1568↑j ...
                movea.l #$FF795C,a3
                movea.l #$FF797E,a2
                clr.w   d2

loc_E8B40:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1676↓j
                move.b  #1,9(a3)
                tst.w   $10(a3)
                beq.s   loc_E8B7A
                addq.w  #1,$C(a3)
                cmpi.w  #$3C,$C(a3) ; '<'
                blt.s   loc_E8B7A
                clr.w   $10(a3)
                pea     (2).w
                pea     ($39).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.w   $C(a3)
                move.b  #1,$B(a3)

loc_E8B7A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1594↑j
                                        ; RunTriggerDetection_ToxicCaves+15A0↑j
                cmpi.b  #4,8(a3)
                bne.s   loc_E8BE8
                pea     ($15).w
                jsr     Level_TriggerOSDMessage
                move.w  $14(a2),d0
                addi.w  #-$12,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.w  #1,$10(a2)
                clr.w   $C(a2)
                pea     (2).w
                pea     ($3A).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #6,$C(a5)
                pea     ($1E).w
                movea.l (a5),a0
                movea.l $3A(a0),a0
                move.w  2(a0),d0
                move.l  d0,-(sp)
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $24(sp),sp
                move.b  #5,8(a3)
                bra.s   loc_E8C1A
; ---------------------------------------------------------------------------

loc_E8BE8:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+15CA↑j
                cmpi.b  #5,8(a3)
                bne.s   loc_E8C1A
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E8C1A
                clr.b   8(a3)
                clr.b   9(a3)
                jsr     Player_UpdateFacingFlag
                pea     (off_4).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E8C1A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1630↑j
                                        ; RunTriggerDetection_ToxicCaves+1638↑j ...
                movea.l #$FF797E,a3
                movea.l #$FF795C,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_E8B40
                movea.l #$FF79A0,a3
                if REGION_EU_CODE
                movea.l #$FF797E,a2
                else
                movea.l #$FF795C,a2
                endc
                move.b  #1,9(a3)
                cmpi.b  #4,8(a3)
                bne.s   loc_E8CA8
                pea     ($1F).w
                jsr     Level_TriggerOSDMessage
                move.w  $14(a2),d0
                addi.w  #-$12,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.w  #1,$10(a2)
                clr.w   $C(a2)
                pea     (2).w
                pea     ($3A).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #6,$C(a5)
                pea     ($32).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $24(sp),sp
                move.b  #5,8(a3)
                bra.s   loc_E8CDE
; ---------------------------------------------------------------------------

loc_E8CA8:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1692↑j
                cmpi.b  #5,8(a3)
                bne.s   loc_E8CDE
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E8CDE
                clr.b   8(a3)
                clr.b   9(a3)
                clr.w   $C(a2)
                jsr     Player_UpdateFacingFlag
                pea     (off_4).w
                pea     (1).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E8CDE:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+16F0↑j
                                        ; RunTriggerDetection_ToxicCaves+16F8↑j ...
                movea.l #$FF8440,a3
                movea.l #$FF8264,a2
                movea.l #$FF81FE,a4
                cmpi.w  #$324,$28(a5)
                ble.s   loc_E8D52
                tst.b   9(a2)
                beq.s   loc_E8D52
                clr.w   d2

loc_E8D00:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1796↓j
                pea     (2).w
                pea     ($1B).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,8(a2)
                clr.b   9(a2)
                clr.b   $A(a2)
                tst.b   $B(a2)
                beq.s   loc_E8D3C
                tst.l   4(a2)
                beq.s   loc_E8D3C
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)
                clr.b   $B(a2)

loc_E8D3C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1770↑j
                                        ; RunTriggerDetection_ToxicCaves+1776↑j
                clr.w   ($FFEDA4).l
                addq.w  #1,d2
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                cmpi.w  #2,d2
                blt.s   loc_E8D00
                moveq   #$44,d0 ; 'D'
                suba.l  d0,a2

loc_E8D52:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1740↑j
                                        ; RunTriggerDetection_ToxicCaves+1746↑j
                cmpi.b  #3,($FF02A8).l
                blt.s   loc_E8D98
                addq.w  #1,$C(a3)
                cmpi.w  #$1E,$C(a3)
                blt.s   loc_E8D98
                tst.b   9(a2)
                bne.s   loc_E8D98
                tst.b   $2B(a2)
                bne.s   loc_E8D98
                clr.b   ($FF02A8).l
                addq.w  #1,($FFF1FC).l
                clr.w   $C(a3)
                pea     (2).w
                pea     ($2D).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E8D98:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+17A4↑j
                                        ; RunTriggerDetection_ToxicCaves+17B0↑j ...
                tst.b   ($FF402E).l
                bne.s   loc_E8DAA
                tst.b   ($FF402F).l
                beq.w   loc_E98BA

loc_E8DAA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+17E8↑j
                tst.b   ($FF402E).l
                beq.s   loc_E8DC2
                move.w  #$32,($FF783E).l ; '2'
                clr.b   ($FF402E).l
                bra.s   loc_E8DD0
; ---------------------------------------------------------------------------

loc_E8DC2:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+17FA↑j
                move.w  #$33,($FF783E).l ; '3'
                clr.b   ($FF402F).l

loc_E8DD0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+180A↑j
                move.w  #$18,(s_global_timer_used_in_level_update).l
                tst.b   9(a2)
                beq.s   loc_E8DE6
                tst.b   $2B(a2)
                bne.w   loc_E98BA

loc_E8DE6:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1826↑j
                cmpi.b  #3,($FF02A8).l
                bge.s   loc_E8E42
                cmpi.b  #3,$47(a5)
                bge.s   loc_E8E42
                pea     ($4E).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                clr.w   d2

loc_E8E06:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+188A↓j
                tst.b   9(a2)
                bne.s   loc_E8E36
                pea     (off_4).w
                pea     (off_18).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,9(a2)
                clr.b   $A(a2)
                clr.w   $C(a2)
                move.w  #$28,($FFEDA4).l ; '('

loc_E8E36:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1854↑j
                addq.w  #1,d2
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                cmpi.w  #2,d2
                blt.s   loc_E8E06

loc_E8E42:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1838↑j
                                        ; RunTriggerDetection_ToxicCaves+1840↑j
                addq.b  #1,($FF02A8).l
                move.b  ($FF02A8).l,d0
                ext.w   d0
                andi.l  #3,d0
                moveq   #1,d1
                cmp.l   d1,d0
                beq.w   loc_E878E
                moveq   #2,d1
                cmp.l   d1,d0
                beq.w   loc_E87A6
                moveq   #3,d1
                cmp.l   d1,d0
                bne.w   loc_E98BA
                bra.w   loc_E87B0
; ---------------------------------------------------------------------------

loc_E8E72:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1278↑j
                cmpi.b  #9,(s_lava_powerhouse_level_mode).l
                bne.s   loc_E8EF6
                movea.l 8(a5),a0
                move.w  8(a0),d0
                andi.w  #$800,d0
                beq.s   loc_E8EB2
                movea.l 8(a5),a0
                cmpi.w  #$42,$A(a0) ; 'B'
                bne.s   loc_E8EB2
                pea     (dword_714).w
                pea     ($118).w
                jsr     SetPlayerPosition
                addq.l  #8,sp
                clr.l   $1E(a5)
                move.l  #$FFFC0000,$22(a5)

loc_E8EB2:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+18D2↑j
                                        ; RunTriggerDetection_ToxicCaves+18DE↑j
                movea.l #$FF8AE4,a3
                tst.b   8(a3)
                beq.w   loc_E98BA
                clr.b   8(a3)
                pea     (off_78A).w
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     (off_14).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp
                move.b  #1,($FF79EF).l
                bra.w   loc_E98BA
; ---------------------------------------------------------------------------

loc_E8EF6:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+18C4↑j
                cmpi.b  #$A,(s_lava_powerhouse_level_mode).l
                bne.s   loc_E8F7A
                movea.l 8(a5),a0
                move.w  8(a0),d0
                andi.w  #$800,d0
                beq.s   loc_E8F36
                movea.l 8(a5),a0
                cmpi.w  #$9F,$A(a0)
                bne.s   loc_E8F36
                pea     (dword_714).w
                pea     (loc_3E8).w
                jsr     SetPlayerPosition
                addq.l  #8,sp
                clr.l   $1E(a5)
                move.l  #$FFFC0000,$22(a5)

loc_E8F36:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1956↑j
                                        ; RunTriggerDetection_ToxicCaves+1962↑j
                movea.l #$FF8B8E,a3
                tst.b   8(a3)
                beq.w   loc_E98BA
                clr.b   8(a3)
                pea     (off_78A).w
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     (off_14).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp
                move.b  #1,($FF7A11).l
                bra.w   loc_E98BA
; ---------------------------------------------------------------------------

loc_E8F7A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1948↑j
                cmpi.b  #4,(s_lava_powerhouse_level_mode).l
                bne.s   loc_E8FBE
                movea.l #$FF79E4,a3
                tst.b   $B(a3)
                beq.w   loc_E98BA
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_E98BA
                clr.b   $B(a3)

loc_E8FA0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1BB8↓j
                jsr     Player_UpdateFacingFlag
                move.l  #$FFFE0000,$1E(a5)

loc_E8FAE:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1A3C↓j
                clr.l   $22(a5)
                pea     (off_4).w
                pea     (1).w
                bra.w   loc_E8796
; ---------------------------------------------------------------------------

loc_E8FBE:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+19CC↑j
                cmpi.b  #5,(s_lava_powerhouse_level_mode).l
                bne.s   loc_E8FF4
                movea.l #$FF7A06,a3
                tst.b   $B(a3)
                beq.w   loc_E98BA
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_E98BA
                clr.b   $B(a3)
                jsr     Player_UpdateFacingFlag
                move.l  #byte_20000,$1E(a5)
                bra.s   loc_E8FAE
; ---------------------------------------------------------------------------

loc_E8FF4:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1A10↑j
                cmpi.b  #6,(s_lava_powerhouse_level_mode).l
                bne.w   loc_E9172
                movea.l #$FF8BD2,a3
                tst.b   8(a3)
                beq.s   loc_E901E
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E901E
                clr.b   8(a3)
                jsr     Player_UpdateFacingFlag

loc_E901E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1A54↑j
                                        ; RunTriggerDetection_ToxicCaves+1A5C↑j
                movea.l #$FF8BF4,a3
                tst.b   8(a3)
                beq.s   loc_E903C
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E903C
                clr.b   8(a3)
                jsr     Player_UpdateFacingFlag

loc_E903C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1A72↑j
                                        ; RunTriggerDetection_ToxicCaves+1A7A↑j
                movea.l #$FF8A5C,a3
                tst.b   8(a3)
                beq.s   loc_E906E
                pea     (unk_4F6).w
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($A).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp

loc_E906E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1A90↑j
                movea.l #$FF8AA0,a3
                tst.b   8(a3)
                beq.s   loc_E90A0
                pea     (unk_4F6).w
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($A).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp

loc_E90A0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1AC2↑j
                movea.l #$FF850C,a3

loc_E90A6:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1C6E↓j
                movea.l #$FF79C2,a2
                tst.w   $10(a3)
                bne.s   loc_E9104
                cmpi.b  #4,8(a3)
                bne.s   loc_E9104
                pea     ($15).w
                jsr     Level_TriggerOSDMessage
                move.w  $14(a2),d0
                addi.w  #-$12,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.b  #1,$B(a2)
                clr.w   $C(a2)
                move.b  #6,$C(a5)
                pea     ($32).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $18(sp),sp
                clr.b   8(a3)

loc_E9104:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1AFA↑j
                                        ; RunTriggerDetection_ToxicCaves+1B02↑j
                addq.w  #1,$C(a3)
                cmpi.w  #$3C,$C(a3) ; '<'
                blt.s   loc_E9154
                clr.w   $C(a3)
                moveq   #1,d0
                eor.w   d0,$10(a3)
                tst.w   $10(a3)
                bne.s   loc_E9140
                pea     (2).w
                pea     ($39).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,9(a3)
                clr.b   $B(a3)
                bra.s   loc_E9154
; ---------------------------------------------------------------------------

loc_E9140:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1B68↑j
                pea     (2).w
                pea     ($3A).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E9154:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1B58↑j
                                        ; RunTriggerDetection_ToxicCaves+1B88↑j
                tst.b   $B(a3)
                beq.w   loc_E98BA
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_E98BA
                clr.b   $B(a3)
                clr.w   $C(a3)
                bra.w   loc_E8FA0
; ---------------------------------------------------------------------------

loc_E9172:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1A46↑j
                cmpi.b  #7,(s_lava_powerhouse_level_mode).l
                bne.w   loc_E9228
                movea.l #$FF8C16,a3
                tst.b   8(a3)
                beq.s   loc_E919C
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E919C
                clr.b   8(a3)
                jsr     Player_UpdateFacingFlag

loc_E919C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1BD2↑j
                                        ; RunTriggerDetection_ToxicCaves+1BDA↑j
                movea.l #$FF8C38,a3
                tst.b   8(a3)
                beq.s   loc_E91BA
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E91BA
                clr.b   8(a3)
                jsr     Player_UpdateFacingFlag

loc_E91BA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1BF0↑j
                                        ; RunTriggerDetection_ToxicCaves+1BF8↑j
                movea.l #$FF8B06,a3
                tst.b   8(a3)
                beq.s   loc_E91EC
                pea     (unk_4F6).w
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($A).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp

loc_E91EC:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1C0E↑j
                movea.l #$FF8B4A,a3
                tst.b   8(a3)
                beq.s   loc_E921E
                pea     (unk_4F6).w
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($A).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp

loc_E921E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1C40↑j
                movea.l #$FF8330,a3
                bra.w   loc_E90A6
; ---------------------------------------------------------------------------

loc_E9228:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1BC4↑j
                cmpi.b  #$B,(s_lava_powerhouse_level_mode).l
                bne.w   loc_E931E
                movea.l #$FF8A7E,a3
                tst.b   8(a3)
                beq.s   loc_E9266
                pea     (unk_4F6).w
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     (off_14).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp

loc_E9266:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1C88↑j
                movea.l #$FF8B28,a3
                tst.b   8(a3)
                beq.s   loc_E9298
                pea     (unk_4F6).w
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     (off_14).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp

loc_E9298:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1CBA↑j
                movea.l #$FF8AC2,a3
                tst.b   8(a3)
                beq.s   loc_E92CA
                pea     (unk_4F6).w
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     (off_14).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp

loc_E92CA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1CEC↑j
                movea.l #$FF8B6C,a3
                tst.b   8(a3)
                beq.s   loc_E92FC
                pea     (unk_4F6).w
                move.w  $12(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     (off_14).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $14(sp),sp

loc_E92FC:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1D1E↑j
                tst.b   ($FF4059).l
                beq.w   loc_E98BA
                clr.b   ($FF4059).l
                tst.b   ($FF89BA).l
                bne.w   loc_E98BA
                pea     ($29).w
                bra.w   loc_E98B2
; ---------------------------------------------------------------------------

loc_E931E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1C7A↑j
                cmpi.b  #3,(s_lava_powerhouse_level_mode).l
                bne.w   loc_E98BA
                tst.b   ($FF4043).l
                bne.s   loc_E933A
                tst.b   ($FF4044).l
                beq.s   loc_E9360

loc_E933A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1D7A↑j
                clr.b   ($FF4043).l
                clr.b   ($FF4044).l
                cmpi.b  #3,$47(a5)
                bne.s   loc_E9354
                pea     ($45).w
                bra.s   loc_E9358
; ---------------------------------------------------------------------------

loc_E9354:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1D96↑j
                pea     ($F).w

loc_E9358:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1D9C↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E9360:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1D82↑j
                movea.l #$FF896E,a3
                tst.b   $B(a3)
                bne.s   loc_E93D8
                cmpi.b  #3,$47(a5)
                bne.s   loc_E93D8
                moveq   #1,d0
                move.b  d0,$B(a3)
                move.b  d0,8(a3)
                clr.b   9(a3)
                pea     (2).w
                pea     (6).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     (7).w
                move.l  $22(a3),-(sp)
                jsr     AnimObj_PlayAnimation
                movea.l #$FF8C5A,a3
                clr.b   8(a3)
                pea     (2).w
                pea     ($1B).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.b   $2A(a3)
                pea     (2).w
                pea     ($1B).w
                move.l  $22(a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $30(sp),sp

loc_E93D8:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1DB4↑j
                                        ; RunTriggerDetection_ToxicCaves+1DBC↑j
                movea.l #$FF83DA,a3
                cmpi.b  #1,9(a3)
                bne.s   loc_E9450
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E93FA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1E66↓j
                clr.b   8(a2)
                pea     (2).w
                pea     ($17).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_E93FA
                tst.b   ($FF7E70).l
                beq.s   loc_E9432
                pea     (6).w
                jsr     Level_TriggerOSDMessage
                bra.s   loc_E9448
; ---------------------------------------------------------------------------

loc_E9432:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1E6E↑j
                pea     (5).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                pea     ($FF7E68).l
                bsr.w   sub_E7548

loc_E9448:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1E7A↑j
                addq.l  #4,sp
                clr.b   9(a3)
                bra.s   loc_E946E
; ---------------------------------------------------------------------------

loc_E9450:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1E2E↑j
                tst.b   9(a3)
                ble.s   loc_E945C
                subq.b  #1,9(a3)
                bra.s   loc_E946E
; ---------------------------------------------------------------------------

loc_E945C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1E9E↑j
                tst.b   8(a3)
                beq.s   loc_E946E
                tst.b   $2A(a3)
                beq.s   loc_E946E
                move.b  #$1E,9(a3)

loc_E946E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1E98↑j
                                        ; RunTriggerDetection_ToxicCaves+1EA4↑j ...
                movea.l #$FF8352,a3
                cmpi.b  #1,9(a3)
                bne.s   loc_E94C0
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E9490:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1F00↓j
                clr.b   8(a2)
                clr.b   $A(a2)
                pea     (2).w
                pea     ($15).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_E9490
                clr.b   9(a3)
                bra.w   loc_E95C0
; ---------------------------------------------------------------------------

loc_E94C0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1EC4↑j
                tst.b   9(a3)
                ble.s   loc_E94CE
                subq.b  #1,9(a3)
                bra.w   loc_E95C0
; ---------------------------------------------------------------------------

loc_E94CE:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1F0E↑j
                tst.b   8(a3)
                beq.w   loc_E957A
                tst.b   $2A(a3)
                beq.w   loc_E957A
                tst.b   $4C(a3)
                beq.w   loc_E957A
                tst.b   $6E(a3)
                beq.w   loc_E957A
                move.b  #$1E,9(a3)
                clr.w   d2

loc_E94F6:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1F98↓j
                move.w  d2,d0
                add.w   d0,d0
                movea.l #rom_radical_damage_rock_ids_toxic_caves,a0
                move.w  (a0,d0.w),d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a2
                move.b  #1,8(a2)
                pea     (2).w
                pea     (off_3C).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #$16,$C(a5)
                move.w  #$118,(s_global_timer_countdown).l
                clr.l   $1E(a5)
                clr.l   $22(a5)
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_E94F6
                move.w  #$78,($FFF1EA).l ; 'x'
                pea     ($23).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                tst.b   ($FF84AE).l
                bne.s   loc_E95C0
                pea     ($25).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                bra.s   loc_E95C0
; ---------------------------------------------------------------------------

loc_E957A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1F1C↑j
                                        ; RunTriggerDetection_ToxicCaves+1F24↑j ...
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E958E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+2008↓j
                tst.b   8(a2)
                beq.s   loc_E95B4
                tst.b   $A(a2)
                bne.s   loc_E95B4
                move.b  #1,$A(a2)
                move.w  #$A,($FFF1EA).l
                pea     ($22).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E95B4:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1FDC↑j
                                        ; RunTriggerDetection_ToxicCaves+1FE2↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_E958E

loc_E95C0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+1F06↑j
                                        ; RunTriggerDetection_ToxicCaves+1F14↑j ...
                movea.l #$FF793A,a3
                tst.b   ($FF84AE).l
                bne.s   loc_E961E
                subq.w  #1,$C(a3)
                bgt.s   loc_E961E
                tst.w   $10(a3)
                move.w  #$3C,$C(a3) ; '<'
                moveq   #1,d0
                eor.w   d0,$10(a3)
                tst.w   $10(a3)
                bne.s   loc_E960A
                pea     (2).w
                pea     ($39).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,9(a3)
                clr.b   $B(a3)
                bra.s   loc_E961E
; ---------------------------------------------------------------------------

loc_E960A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+2032↑j
                pea     (2).w
                pea     ($3A).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E961E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+2016↑j
                                        ; RunTriggerDetection_ToxicCaves+201C↑j ...
                tst.w   $10(a3)
                bne.w   loc_E96B0
                cmpi.b  #4,8(a3)
                bne.w   loc_E96B0
                tst.b   $A(a3)
                bne.s   loc_E9644
                move.b  #1,$A(a3)
                movea.l #$FF78D4,a2
                bra.s   loc_E964E
; ---------------------------------------------------------------------------

loc_E9644:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+207E↑j
                clr.b   $A(a3)
                movea.l #$FF78F6,a2

loc_E964E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+208C↑j
                move.w  $14(a2),d0
                addi.w  #-$12,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.w  #1,$10(a2)
                clr.w   $C(a2)
                move.b  #6,8(a2)
                move.b  #6,$C(a5)
                pea     ($32).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                pea     (2).w
                pea     ($3A).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.b   8(a3)
                pea     (off_40).w
                jsr     Level_TriggerOSDMessage
                lea     $24(sp),sp
                bra.s   loc_E96EA
; ---------------------------------------------------------------------------

loc_E96B0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+206C↑j
                                        ; RunTriggerDetection_ToxicCaves+2076↑j
                tst.b   $B(a3)
                beq.s   loc_E96EA
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E96EA
                clr.b   $B(a3)
                jsr     Player_UpdateFacingFlag
                clr.l   $1E(a5)
                clr.l   $22(a5)
                move.w  #$78,$C(a3) ; 'x'
                pea     (off_4).w
                pea     (1).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E96EA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+20F8↑j
                                        ; RunTriggerDetection_ToxicCaves+20FE↑j ...
                movea.l #$FF7918,a3
                move.b  #1,9(a3)
                movea.l #$FF793A,a2
                cmpi.b  #4,8(a3)
                bne.s   loc_E9766
                move.w  $14(a2),d0
                addi.w  #-$12,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.b  #1,$B(a2)
                move.w  #1,$10(a2)
                move.w  #$3C,$C(a2) ; '<'
                pea     (2).w
                pea     ($3A).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #6,$C(a5)
                pea     ($1E).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                clr.b   8(a3)
                pea     ($3F).w
                jsr     Level_TriggerOSDMessage
                lea     $24(sp),sp

loc_E9766:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+214C↑j
                movea.l #$FF78D4,a3
                movea.l #$FF78F6,a2
                clr.w   d2

loc_E9774:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+22B6↓j
                move.b  #1,9(a3)
                tst.w   $10(a3)
                beq.s   loc_E97AE
                addq.w  #1,$C(a3)
                cmpi.w  #$3C,$C(a3) ; '<'
                blt.s   loc_E97AE
                clr.w   $10(a3)
                pea     (2).w
                pea     ($39).w
                move.l  (a3),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.w   $C(a3)
                move.b  #1,$B(a3)

loc_E97AE:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+21C8↑j
                                        ; RunTriggerDetection_ToxicCaves+21D4↑j
                cmpi.b  #4,8(a3)
                bne.s   loc_E981C
                pea     ($15).w
                jsr     Level_TriggerOSDMessage
                move.w  $14(a2),d0
                addi.w  #-$12,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.w  #1,$10(a2)
                clr.w   $C(a2)
                pea     (2).w
                pea     ($3A).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #6,$C(a5)
                pea     ($1E).w
                movea.l (a5),a0
                movea.l $3A(a0),a0
                move.w  2(a0),d0
                move.l  d0,-(sp)
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $24(sp),sp
                move.b  #5,8(a3)
                bra.s   loc_E985A
; ---------------------------------------------------------------------------

loc_E981C:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+21FE↑j
                cmpi.b  #5,8(a3)
                blt.s   loc_E985A
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E985A
                pea     (off_4).w
                pea     (1).w
                cmpi.b  #5,8(a3)
                bne.s   loc_E9840
                move.l  (a2),-(sp)
                bra.s   loc_E9842
; ---------------------------------------------------------------------------

loc_E9840:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+2284↑j
                move.l  (a3),-(sp)

loc_E9842:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+2288↑j
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.b   8(a3)
                clr.b   9(a3)
                jsr     Player_UpdateFacingFlag

loc_E985A:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+2264↑j
                                        ; RunTriggerDetection_ToxicCaves+226C↑j ...
                movea.l #$FF78F6,a3
                movea.l #$FF78D4,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.w   loc_E9774
                tst.b   ($FF4055).l
                bne.s   loc_E9880
                tst.b   ($FF4057).l
                beq.s   loc_E9892

loc_E9880:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+22C0↑j
                clr.b   ($FF4055).l
                clr.b   ($FF4057).l
                jsr     RunTrigger_PlayerFallingIntoDanger

loc_E9892:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+22C8↑j
                tst.b   ($FF405A).l
                bne.s   loc_E98A2
                tst.b   ($FF405B).l
                beq.s   loc_E98BA

loc_E98A2:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+22E2↑j
                clr.b   ($FF405A).l
                clr.b   ($FF405B).l
                pea     (off_28).w

loc_E98B2:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+126C↑j
                                        ; RunTriggerDetection_ToxicCaves+1D64↑j
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E98BA:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+5C↑j
                                        ; RunTriggerDetection_ToxicCaves+66↑j ...
                movem.l (sp)+,d2-d3/a2-a5
                rts
; End of function RunTriggerDetection_ToxicCaves


; =============== S U B R O U T I N E =======================================


sub_E98C0:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+4EC↑p
                                        ; RunTriggerDetection_ToxicCaves+D5E↑p ...

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                tst.b   8(a2)
                bne.s   loc_E98F4
                pea     (off_C0D84).l
                move.l  a2,-(sp)
                jsr     InitialiseAnimationOnGameObject
                move.b  #1,8(a2)
                pea     (6).w
                pea     (off_38).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $14(sp),sp

loc_E98F4:                              ; CODE XREF: sub_E98C0+A↑j
                pea     (off_20).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                movea.l (sp)+,a2
                rts
; End of function sub_E98C0


; =============== S U B R O U T I N E =======================================


sub_E9904:                              ; CODE XREF: RunUpdate_ToxicCaves+12BE↑p
                                        ; RunUpdate_TheMachine+15B6↓p

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                tst.b   8(a2)
                beq.s   loc_E992A
                clr.b   8(a2)
                clr.b   9(a2)
                clr.b   $A(a2)
                clr.w   $C(a2)
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp

loc_E992A:                              ; CODE XREF: sub_E9904+A↑j
                movea.l (sp)+,a2
                rts
; End of function sub_E9904


; =============== S U B R O U T I N E =======================================


sub_E992E:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+402↑p
                                        ; RunTriggerDetection_ToxicCaves+42E↑p

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                tst.b   9(a2)
                beq.s   loc_E9964
                clr.b   9(a2)
                pea     (2).w
                pea     ($3B).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     ($3B).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp

loc_E9964:                              ; CODE XREF: sub_E992E+A↑j
                movea.l (sp)+,a2
                rts
; End of function sub_E992E


; =============== S U B R O U T I N E =======================================


sub_E9968:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+C28↑p
                                        ; RunTriggerDetection_ToxicCaves+C34↑p ...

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
                tst.b   8(a2)
                beq.s   loc_E99CC
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E99CC
                clr.b   8(a2)

loc_E999E:                              ; DATA XREF: ROM:0002A13C↑o
                move.w  #$100A,$C(a3)
                pea     (off_14).w
                pea     (off_C).w
                jsr     SetPlayerAnimation
                pea     (unk_4000).w
                pea     ($1E0).w
                jsr     Player_LaunchVertically
                lea     $10(sp),sp
                move.w  #$1E,(s_global_timer_countdown).l

loc_E99CC:                              ; CODE XREF: sub_E9968+28↑j
                                        ; sub_E9968+30↑j
                                        ; DATA XREF: ...
                movem.l (sp)+,a2-a3
                rts
; End of function sub_E9968
