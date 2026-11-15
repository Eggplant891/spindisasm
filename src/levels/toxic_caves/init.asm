; ---------------------------------------------------------------------------
; Toxic Caves: ToxicCaves_InitialiseGameObjectsForLevel
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

                feature_default REGION_EU_CODE
                feature_default TEST_ONE_CAVE_DRIP

; =============== S U B R O U T I N E =======================================


ToxicCaves_InitialiseGameObjectsForLevel:                              ; CODE XREF: Level_InitialiseGameObjects:loc_E1A9E↑p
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
                movea.l #rom_level_data_object_defs_toxic_caves,a0
                lea     (a0,d0.w),a0
                movea.l a0,a4

loc_E6278:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+2A6↓j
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
                beq.w   loc_E636C
                cmpi.b  #6,$E(a2)
                bne.s   loc_E62C4
                move.w  $10(a2),d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l d0,a0
                tst.l   $32(a5,a0.l)
                if REGION_EU_CODE
                bne.w   loc_E636C
                else
                bne.s   loc_E630A
                endc

loc_E62C4:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+72↑j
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

loc_E630A:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+82↑j
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$B,d1
                sub.l   d1,d0
                moveq   #$1C,d1
                cmp.l   d1,d0
                bhi.s   loc_E6360
                add.l   d0,d0
                move.w  off_E6326(pc,d0.l),d0
                jmp     off_E6326(pc,d0.w)
; ---------------------------------------------------------------------------
off_E6326:      dc.w loc_E636C-*        ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+DE↑r
                                        ; ToxicCaves_InitialiseGameObjectsForLevel:off_E6326↓o ...
                dc.w loc_E636C-off_E6326
                dc.w loc_E636C-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E636C-off_E6326
                dc.w loc_E636C-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E636C-off_E6326
                dc.w loc_E636C-off_E6326
                dc.w loc_E636C-off_E6326
                dc.w loc_E636C-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E636C-off_E6326
                dc.w loc_E636C-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E636C-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E6360-off_E6326
                dc.w loc_E636C-off_E6326
; ---------------------------------------------------------------------------

loc_E6360:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+DA↑j
                                        ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+EC↑o ...
                andi.w  #$7FFF,$24(a3)
                ori.w   #$2000,$24(a3)

loc_E636C:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+68↑j
                                        ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel:off_E6326↑o ...
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$26,d1 ; '&'
                cmp.l   d1,d0
                bhi.s   loc_E63E6
                lea     off_E63A8(pc),a0
                nop
                moveq   #9,d1

loc_E6382:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+144↓j
                cmp.b   (a0)+,d0
                dbls    d1,loc_E6382
                bne.s   loc_E63E6
                add.l   d1,d1
                move.w  off_E6394(pc,d1.l),d0
                jmp     off_E6394(pc,d0.w)
; ---------------------------------------------------------------------------
off_E6394:      dc.w loc_E63C2-*        ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+14C↑r
                                        ; ToxicCaves_InitialiseGameObjectsForLevel:off_E6394↓o ...
                dc.w loc_E63C2-off_E6394
                dc.w loc_E63C2-off_E6394
                dc.w loc_E63C2-off_E6394
                dc.w loc_E63C2-off_E6394
                dc.w loc_E63C2-off_E6394
                dc.w loc_E63D2-off_E6394
                dc.w loc_E63B2-off_E6394
                dc.w loc_E63CA-off_E6394
                dc.w loc_E63DA-off_E6394
off_E63A8:      dc.b $00,$03,$06,$14    ; the switch's case values (IDA took them for dword_30614); DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+13A↑o
; ---------------------------------------------------------------------------
                move.b  (a0)+,-(a2)
                move.b  (a3)+,d5
                move.l  -(a6),-(a2)

loc_E63B2:                              ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+162↑o
                move.w  $10(a2),d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l d0,a0
                tst.l   $32(a5,a0.l)

loc_E63C0:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+198↓j
                beq.s   loc_E63E6

loc_E63C2:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+190↓j
                                        ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel:off_E6394↑o ...
                move.b  #1,8(a2)
                bra.s   loc_E63E6
; ---------------------------------------------------------------------------

loc_E63CA:                              ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+164↑o
                tst.w   $10(a2)
                bne.s   loc_E63E6
                bra.s   loc_E63C2
; ---------------------------------------------------------------------------

loc_E63D2:                              ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+160↑o
                cmpa.l  #$FF896E,a2
                bra.s   loc_E63C0
; ---------------------------------------------------------------------------

loc_E63DA:                              ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+166↑o
                movea.l (a2),a0
                movea.l $3A(a0),a0
                move.w  #$F,4(a0)

loc_E63E6:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+138↑j
                                        ; ToxicCaves_InitialiseGameObjectsForLevel+148↑j ...
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$27,d1 ; '''
                cmp.l   d1,d0
                bhi.w   loc_E64DC
                add.l   d0,d0
                move.w  off_E6400(pc,d0.l),d0
                jmp     off_E6400(pc,d0.w)
; ---------------------------------------------------------------------------
off_E6400:      dc.w loc_E6458-*        ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+1B8↑r
                                        ; ToxicCaves_InitialiseGameObjectsForLevel:off_E6400↓o ...
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E6450-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E6458-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E6470-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E6470-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E6458-off_E6400
                dc.w loc_E6458-off_E6400
                dc.w loc_E6458-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E648A-off_E6400
                dc.w loc_E6470-off_E6400
                dc.w loc_E6470-off_E6400
                dc.w loc_E6470-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E6458-off_E6400
                dc.w loc_E64A2-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E6458-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E64DC-off_E6400
                dc.w loc_E6458-off_E6400
; ---------------------------------------------------------------------------

loc_E6450:                              ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+1C6↑o
                tst.w   $10(a2)
                bne.w   loc_E64DC

loc_E6458:                              ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel:off_E6400↑o
                                        ; ToxicCaves_InitialiseGameObjectsForLevel+1CE↑o ...
                move.w  (s_level_num_game_objs_to_update).l,d0
                addq.w  #1,(s_level_num_game_objs_to_update).l
                ext.l   d0
                add.l   d0,d0
                movea.l #s_game_object_id_array,a0
                bra.s   loc_E64D8
; ---------------------------------------------------------------------------

loc_E6470:                              ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+1D6↑o
                                        ; ToxicCaves_InitialiseGameObjectsForLevel+1DA↑o ...
                move.w  (s_level_num_game_objs_to_update).l,d0
                addq.w  #1,(s_level_num_game_objs_to_update).l
                ext.l   d0
                add.l   d0,d0
                movea.l #s_game_object_id_array,a0
                move.w  d3,(a0,d0.l)

loc_E648A:                              ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+1F0↑o
                move.w  ($FFF1E8).l,d0
                addq.w  #1,($FFF1E8).l
                ext.l   d0
                add.l   d0,d0
                movea.l #$FFF10C,a0
                bra.s   loc_E64D8
; ---------------------------------------------------------------------------

loc_E64A2:                              ; DATA XREF: ToxicCaves_InitialiseGameObjectsForLevel+1FE↑o
                move.w  (s_level_num_game_objs_to_update).l,d0
                addq.w  #1,(s_level_num_game_objs_to_update).l
                ext.l   d0
                add.l   d0,d0
                movea.l #s_game_object_id_array,a0
                move.w  d3,(a0,d0.l)
                tst.l   $1C(a2)
                beq.s   loc_E64DC
                move.w  ($FF5688).l,d0
                addq.w  #1,($FF5688).l
                ext.l   d0
                add.l   d0,d0
                movea.l #$FF589C,a0

loc_E64D8:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+22E↑j
                                        ; ToxicCaves_InitialiseGameObjectsForLevel+260↑j
                move.w  d3,(a0,d0.l)

loc_E64DC:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+1B2↑j
                                        ; ToxicCaves_InitialiseGameObjectsForLevel+214↑j ...
                moveq   #$14,d0
                adda.l  d0,a4
                addq.w  #1,d2
                cmpi.w  #$AD,d2
                blt.w   loc_E6278
                movea.l #$FF852E,a2
                move.w  $10(a2),d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l d0,a0
                tst.l   $32(a5,a0.l)
                beq.s   loc_E655E
                movea.l #$FF89D4,a2
                move.b  #2,8(a2)
                move.b  #5,9(a2)
                movea.l (a2),a0
                ori.w   #$8000,$22(a0)
                jsr     WaitForVBlank
                move.w  #$8286,($FFA670).l
                jsr     sub_DB654
                movea.l $22(a2),a0
                ori.w   #$8000,$22(a0)
                move.b  #1,$2A(a2)
                movea.l #$FF7D14,a2
                clr.b   8(a2)
                clr.b   $2A(a2)
                movea.l (a2),a0
                ori.w   #$8000,$22(a0)
                movea.l $22(a2),a0
                ori.w   #$8000,$22(a0)

loc_E655E:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+2BE↑j
                movea.l #rom_level_data_rings_toxic_caves,a2
                clr.w   d2

loc_E6566:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+34A↓j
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
                cmpi.w  #$3A,d2         ; Number of Rings to create (Original: $3A)
                blt.s   loc_E6566
                movea.l #rom_level_data_cave_drips_toxic_caves,a2
                clr.w   d2

loc_E6594:                              ; CODE XREF: ToxicCaves_InitialiseGameObjectsForLevel+392↓j
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  2(a2),d0
                move.l  d0,-(sp)
                move.w  (a2),d0
                move.l  d0,-(sp)
                pea     (off_C0FE8).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a3
                move.w  #8,$36(a3)
                move.w  #$18,$38(a3)
                addq.w  #1,d2
                addq.l  #4,a2
                if TEST_ONE_CAVE_DRIP
                cmpi.w  #$1,d2         ; Number of Cave "drip" animations to create (Original: $1B)
                else
                cmpi.w  #$1B,d2         ; Number of Cave "drip" animations to create (Original: $1B)
                endc
                blt.s   loc_E6594
                movem.l (sp)+,d2-d3/a2-a5
                rts
; End of function ToxicCaves_InitialiseGameObjectsForLevel
