; ---------------------------------------------------------------------------
; The Machine: TheMachine_InitialiseGameObjectsForLevel
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------
                feature_default REGION_EU_CODE

; =============== S U B R O U T I N E =======================================


TheMachine_InitialiseGameObjectsForLevel:                              ; CODE XREF: Level_InitialiseGameObjects:loc_E1AAE↑p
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
                clr.w   d2
                move.w  d2,d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                lsl.w   #2,d0
                movea.l #rom_level_data_object_defs_the_machine,a0
                lea     (a0,d0.w),a0
                movea.l a0,a4

loc_F10FA:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+320↓j
                moveq   #0,d3
                move.b  1(a4),d3
                move.w  d3,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a2
                movea.l a4,a0
                lea     $E(a2),a1
                move.l  (a0)+,(a1)+
                move.l  (a0)+,(a1)+
                move.l  (a0)+,(a1)+
                move.l  (a0)+,(a1)+
                move.l  (a0)+,(a1)+
                tst.l   $18(a2)
                if REGION_EU_CODE
                beq.w   loc_F11DC
                else
                beq.s   loc_F118A
                endc
                cmpi.b  #6,$E(a2)
                bne.s   loc_F1144
                move.w  $10(a2),d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l d0,a0
                tst.l   $32(a5,a0.l)
                if REGION_EU_CODE
                bne.w   loc_F11DC
                else
                bne.s   loc_F118A
                endc

loc_F1144:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+70↑j
                moveq   #0,d0
                move.w  $20(a2),d0
                move.l  d0,-(sp)
                clr.l   -(sp)
                move.w  $14(a2),d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                move.l  $18(a2),-(sp)
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a3
                move.l  a3,(a2)
                moveq   #0,d0
                move.b  $16(a2),d0
                move.w  d0,$36(a3)
                moveq   #0,d0
                move.b  $17(a2),d0
                move.w  d0,$38(a3)

loc_F118A:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+68↑j
                                        ; TheMachine_InitialiseGameObjectsForLevel+80↑j
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$C,d1
                sub.l   d1,d0
                moveq   #$14,d1
                cmp.l   d1,d0
                bhi.s   loc_F11D0
                add.l   d0,d0
                move.w  off_F11A6(pc,d0.l),d0
                jmp     off_F11A6(pc,d0.w)
; ---------------------------------------------------------------------------
off_F11A6:      dc.w loc_F11DC-*        ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel+DC↑r
                                        ; TheMachine_InitialiseGameObjectsForLevel:off_F11A6↓o ...
                dc.w loc_F11DC-off_F11A6
                dc.w loc_F11D0-off_F11A6
                dc.w loc_F11D0-off_F11A6
                dc.w loc_F11D0-off_F11A6
                dc.w loc_F11D0-off_F11A6
                dc.w loc_F11D0-off_F11A6
                dc.w loc_F11D0-off_F11A6
                dc.w loc_F11DC-off_F11A6
                dc.w loc_F11DC-off_F11A6
                dc.w loc_F11D0-off_F11A6
                dc.w loc_F11D0-off_F11A6
                dc.w loc_F11DC-off_F11A6
                dc.w loc_F11DC-off_F11A6
                dc.w loc_F11DC-off_F11A6
                dc.w loc_F11D0-off_F11A6
                dc.w loc_F11DC-off_F11A6
                dc.w loc_F11D0-off_F11A6
                dc.w loc_F11DC-off_F11A6
                dc.w loc_F11DC-off_F11A6
                dc.w loc_F11DC-off_F11A6
; ---------------------------------------------------------------------------

loc_F11D0:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+D8↑j
                                        ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel+E8↑o ...
                andi.w  #$7FFF,$24(a3)
                ori.w   #$2000,$24(a3)

loc_F11DC:                              ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel:off_F11A6↑o
                                        ; TheMachine_InitialiseGameObjectsForLevel+E6↑o ...
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #6,d0
                moveq   #$19,d1
                cmp.l   d1,d0
                bhi.w   loc_F132C
                add.l   d0,d0
                move.w  off_F11F8(pc,d0.l),d0
                jmp     off_F11F8(pc,d0.w)
; ---------------------------------------------------------------------------
off_F11F8:      dc.w loc_F1260-*        ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel+12E↑r
                                        ; TheMachine_InitialiseGameObjectsForLevel:off_F11F8↓o ...
                dc.w loc_F132C-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F1256-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F1256-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F124E-off_F11F8
                dc.w loc_F1256-off_F11F8
                dc.w loc_F12E2-off_F11F8
                dc.w loc_F1312-off_F11F8
off_F1222:      dc.w loc_F132C-off_F11F8
                                        ; DATA XREF: ROM:0001759C↑o
                dc.w loc_F127A-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F132C-off_F11F8
                dc.w loc_F122C-off_F11F8
; ---------------------------------------------------------------------------

loc_F122C:                              ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel+168↑o
                move.b  #1,8(a2)
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_F1244
                clr.w   $C(a2)
                bra.w   loc_F132C
; ---------------------------------------------------------------------------

loc_F1244:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+178↑j
                move.w  #$5A,$C(a2) ; 'Z'
                bra.w   loc_F132C
; ---------------------------------------------------------------------------

loc_F124E:                              ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel+158↑o
                tst.w   $10(a2)
                beq.w   loc_F132C

loc_F1256:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+1AC↓j
                                        ; TheMachine_InitialiseGameObjectsForLevel+1B6↓j
                                        ; DATA XREF: ...
                move.b  #1,8(a2)
                bra.w   loc_F132C
; ---------------------------------------------------------------------------

loc_F1260:                              ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel:off_F11F8↑o
                move.w  $10(a2),d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l d0,a0
                tst.l   $32(a5,a0.l)
                bne.s   loc_F1256
                tst.w   $10(a2)
                bne.w   loc_F132C
                bra.s   loc_F1256
; ---------------------------------------------------------------------------

loc_F127A:                              ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel+162↑o
                tst.w   $10(a2)
                bne.w   loc_F132C
                move.b  #1,8(a2)
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_F12C4
                pea     (unk_4000).w
                pea     (off_10).w
                pea     (off_10).w
                move.w  $14(a2),d0
                addi.w  #-5,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                addq.w  #8,d0

loc_F12AE:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+21E↓j
                move.l  d0,-(sp)
                pea     (off_C112C).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $1C(sp),sp
                bra.s   loc_F132C
; ---------------------------------------------------------------------------

loc_F12C4:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+1CE↑j
                clr.l   -(sp)
                pea     (off_10).w
                pea     (off_10).w
                move.w  $14(a2),d0
                addi.w  #-5,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                addi.w  #-8,d0
                bra.s   loc_F12AE
; ---------------------------------------------------------------------------

loc_F12E2:                              ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel+15C↑o
                tst.w   $10(a2)
                bne.s   loc_F1300
                movea.l (a2),a0
                clr.b   $2F(a0)
                movea.l (a2),a0
                move.b  #8,$30(a0)
                pea     ($5A).w
                pea     ($12).w
                bra.s   loc_F1320
; ---------------------------------------------------------------------------

loc_F1300:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+224↑j
                movea.l (a2),a0
                move.b  $11(a2),d0
                move.b  d0,$30(a0)
                movea.l (a2),a0
                move.b  d0,$2F(a0)
                bra.s   loc_F132C
; ---------------------------------------------------------------------------

loc_F1312:                              ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel+15E↑o
                movea.l (a2),a0
                clr.b   $2F(a0)
                pea     ($5A).w
                pea     (off_14).w

loc_F1320:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+23C↑j
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_F132C:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+128↑j
                                        ; TheMachine_InitialiseGameObjectsForLevel+17E↑j ...
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #3,d0
                moveq   #$1E,d1
                cmp.l   d1,d0
                bhi.w   loc_F13D8
                add.l   d0,d0
                move.w  off_F1348(pc,d0.l),d0
                jmp     off_F1348(pc,d0.w)
; ---------------------------------------------------------------------------
off_F1348:      dc.w loc_F1386-*        ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel+27E↑r
                                        ; TheMachine_InitialiseGameObjectsForLevel:off_F1348↓o ...
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F138C-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13A4-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F138C-off_F1348
                dc.w loc_F13A4-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13A4-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F13D8-off_F1348
                dc.w loc_F138C-off_F1348
                dc.w loc_F13A4-off_F1348
                dc.w loc_F138C-off_F1348
                dc.w loc_F13A4-off_F1348
                dc.w loc_F13A4-off_F1348
                dc.w loc_F13A4-off_F1348
                dc.w loc_F138C-off_F1348
; ---------------------------------------------------------------------------

loc_F1386:                              ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel:off_F1348↑o
                tst.w   $10(a2)
                bne.s   loc_F13D8

loc_F138C:                              ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel+28E↑o
                                        ; TheMachine_InitialiseGameObjectsForLevel+2A8↑o ...
                move.w  (s_level_num_game_objs_to_update).l,d0
                addq.w  #1,(s_level_num_game_objs_to_update).l
                ext.l   d0
                add.l   d0,d0
                movea.l #s_game_object_id_array,a0
                bra.s   loc_F13D4
; ---------------------------------------------------------------------------

loc_F13A4:                              ; DATA XREF: TheMachine_InitialiseGameObjectsForLevel+29A↑o
                                        ; TheMachine_InitialiseGameObjectsForLevel+2AA↑o ...
                move.w  (s_level_num_game_objs_to_update).l,d0
                addq.w  #1,(s_level_num_game_objs_to_update).l
                ext.l   d0
                add.l   d0,d0
                movea.l #s_game_object_id_array,a0
                move.w  d3,(a0,d0.l)
                move.w  ($FFF1E8).l,d0
                addq.w  #1,($FFF1E8).l
                ext.l   d0
                add.l   d0,d0
                movea.l #$FFF10C,a0

loc_F13D4:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+2E0↑j
                move.w  d3,(a0,d0.l)

loc_F13D8:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+278↑j
                                        ; TheMachine_InitialiseGameObjectsForLevel+2C8↑j
                                        ; DATA XREF: ...
                moveq   #$14,d0
                adda.l  d0,a4
                addq.w  #1,d2
                cmpi.w  #$9E,d2
                blt.w   loc_F10FA
                movea.l #rom_level_data_rings_the_machine,a2
                clr.w   d2

loc_F13EE:                              ; CODE XREF: TheMachine_InitialiseGameObjectsForLevel+350↓j
                move.w  4(a2),d0
                move.l  d0,-(sp)
                move.w  2(a2),d0
                move.l  d0,-(sp)
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Ring_CreateInstance
                lea     $C(sp),sp
                addq.w  #1,d2
                addq.l  #6,a2
                cmpi.w  #$51,d2 ; 'Q'
                blt.s   loc_F13EE
                move.b  #1,($FF7B1F).l
                move.b  #1,($FF7943).l
                pea     ($FF89B2).l
                jsr     InitialiseAnimObjSprite
                pea     ($FF89D4).l
                jsr     InitialiseAnimObjSprite
                pea     ($FF89F6).l
                jsr     InitialiseAnimObjSprite
                pea     ($FF8A18).l
                jsr     InitialiseAnimObjSprite
                lea     $10(sp),sp
                movem.l (sp)+,d2-d3/a2-a5
                rts
; End of function TheMachine_InitialiseGameObjectsForLevel
