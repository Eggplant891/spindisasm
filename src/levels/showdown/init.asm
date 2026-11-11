; ---------------------------------------------------------------------------
; Showdown: CollisionResponse_PlayAnimationOn32Objects_Showdown, Showdown_InitialiseGameObjectsForLevel
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


CollisionResponse_PlayAnimationOn32Objects_Showdown:                              ; CODE XREF: RunPlayerCollision_Showdown+6E↓p
                movem.l d2/a2-a3,-(sp)
                clr.b   d2
                move.b  d2,d0
                ext.w   d0
                ext.l   d0
                add.l   d0,d0
                movea.l #$FFF10C,a0
                adda.l  d0,a0
                movea.l a0,a3

loc_E9D52:                              ; CODE XREF: CollisionResponse_PlayAnimationOn32Objects_Showdown+7E↓j
                addq.l  #4,a3
                move.w  -4(a3),d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a2
                movea.l (a2),a0
                cmpi.b  #1,$2E(a0)
                bne.s   loc_E9DB2
                tst.b   $A(a2)
                bne.s   loc_E9DB2
                pea     (2).w
                pea     (2).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                move.b  #1,8(a2)
                pea     (2).w
                pea     (3).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
                move.b  #1,$2A(a2)
                clr.b   $B(a2)

loc_E9DB2:                              ; CODE XREF: CollisionResponse_PlayAnimationOn32Objects_Showdown+3A↑j
                                        ; CollisionResponse_PlayAnimationOn32Objects_Showdown+40↑j
                addq.b  #2,d2
                cmpi.b  #$20,d2 ; ' '
                blt.s   loc_E9D52
                movem.l (sp)+,d2/a2-a3
                rts
; End of function CollisionResponse_PlayAnimationOn32Objects_Showdown


; =============== S U B R O U T I N E =======================================


Showdown_InitialiseGameObjectsForLevel:                              ; CODE XREF: Level_InitialiseGameObjects:loc_E1AB6↑p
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
                move.w  #$23,($FFAB9A).l ; '#'
                move.w  ($FFAB9A).l,d0
                addq.w  #6,d0
                move.w  d0,($FFAB9C).l
                addq.w  #7,d0
                move.w  d0,($FFAB9E).l
                addi.w  #$D,d0
                move.w  d0,($FFABA0).l
                addi.w  #$B,d0
                move.w  d0,($FFABA2).l
                addi.w  #$10,d0
                move.w  d0,($FFABA4).l
                addi.w  #$E,d0
                move.w  d0,($FFABA6).l
                move.w  #$23,($FFAB8C).l ; '#'
                move.w  ($FFAB8C).l,d0
                addq.w  #6,d0
                move.w  d0,($FFAB8E).l
                addq.w  #7,d0
                move.w  d0,($FFAB90).l
                addi.w  #$F,d0
                move.w  d0,($FFAB92).l
                addi.w  #$B,d0
                move.w  d0,($FFAB94).l
                addi.w  #$14,d0
                move.w  d0,($FFAB96).l
                addi.w  #$1D,d0
                move.w  d0,($FFAB98).l
                clr.w   ($FFF1E8).l
                clr.w   d3
                move.w  d3,d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                lsl.w   #2,d0
                movea.l #rom_level_data_object_defs_showdown,a0
                lea     (a0,d0.w),a0
                movea.l a0,a4

loc_E9E8A:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+48A↓j
                moveq   #0,d2
                move.b  1(a4),d2
                move.w  d2,d0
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
                beq.w   loc_E9F54
                cmpi.b  #6,$E(a2)
                bne.s   loc_E9ED6
                move.w  $10(a2),d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l d0,a0
                tst.l   $32(a5,a0.l)
                bne.s   loc_E9F1C

loc_E9ED6:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+104↑j
                moveq   #0,d0
                move.w  $20(a2),d0
                move.l  d0,-(sp)
                clr.l   -(sp)
                move.w  $14(a2),d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)

loc_E9EEC:                              ; DATA XREF: ROM:0002A544↑o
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

loc_E9F1C:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+114↑j
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$B,d1
                cmp.w   d1,d0
                beq.s   loc_E9F54
                moveq   #$D,d1
                cmp.w   d1,d0
                beq.s   loc_E9F54
                moveq   #$F,d1
                cmp.w   d1,d0
                beq.s   loc_E9F54
                moveq   #$3E,d1 ; '>'
                cmp.w   d1,d0
                beq.s   loc_E9F54
                moveq   #$40,d1 ; '@'
                cmp.w   d1,d0
                beq.s   loc_E9F54
                moveq   #6,d1
                cmp.w   d1,d0
                beq.s   loc_E9F54
                andi.w  #$7FFF,$24(a3)
                ori.w   #$2000,$24(a3)

loc_E9F54:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+FA↑j
                                        ; Showdown_InitialiseGameObjectsForLevel+168↑j ...
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #6,d0
                moveq   #$3A,d1 ; ':'
                cmp.l   d1,d0
                bhi.w   loc_EA240
                add.l   d0,d0
                move.w  off_E9F70(pc,d0.l),d0
                jmp     off_E9F70(pc,d0.w)
; ---------------------------------------------------------------------------
off_E9F70:      dc.w loc_E9FE6-*        ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1A8↑r
                                        ; Showdown_InitialiseGameObjectsForLevel:off_E9F70↓o ...
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA000-off_E9F70
                dc.w loc_EA016-off_E9F70
                dc.w loc_EA074-off_E9F70
                dc.w loc_EA026-off_E9F70
                dc.w loc_EA206-off_E9F70
                dc.w loc_EA206-off_E9F70
                dc.w loc_EA084-off_E9F70
                dc.w loc_EA206-off_E9F70
                dc.w loc_EA206-off_E9F70
                dc.w loc_EA036-off_E9F70
                dc.w loc_EA094-off_E9F70
                dc.w loc_EA046-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA206-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA058-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA206-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA0BE-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA0BE-off_E9F70
                dc.w loc_EA206-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA206-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA206-off_E9F70
                dc.w loc_EA20C-off_E9F70
                dc.w loc_EA0CE-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA0CE-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA206-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA206-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA0CE-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA0EE-off_E9F70
                dc.w loc_EA240-off_E9F70
                dc.w loc_EA176-off_E9F70
; ---------------------------------------------------------------------------

loc_E9FE6:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel:off_E9F70↑o
                move.w  $10(a2),d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l d0,a0
                tst.l   $32(a5,a0.l)
                beq.w   loc_EA206
                clr.b   8(a2)
                bra.w   loc_EA20C
; ---------------------------------------------------------------------------

loc_EA000:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1B8↑o
                move.b  #1,8(a2)
                move.b  #2,9(a2)
                move.b  #$14,$A(a2)
                bra.w   loc_EA20C
; ---------------------------------------------------------------------------

loc_EA016:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1BA↑o
                move.b  #1,8(a2)
                move.b  #$40,$A(a2) ; '@'
                bra.w   loc_EA20C
; ---------------------------------------------------------------------------

loc_EA026:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1BE↑o
                move.b  #1,8(a2)
                move.w  #2,$C(a2)
                bra.w   loc_EA20C
; ---------------------------------------------------------------------------

loc_EA036:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1CA↑o
                move.b  #1,8(a2)
                move.b  #1,$A(a2)
                bra.w   loc_EA20C
; ---------------------------------------------------------------------------

loc_EA046:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1CE↑o
                move.b  #1,8(a2)
                move.w  #7,($FFAB82).l
                bra.w   loc_EA20C
; ---------------------------------------------------------------------------

loc_EA058:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1D6↑o
                move.b  #1,8(a2)
                move.b  #1,$A(a2)
                move.b  #$32,$B(a2) ; '2'
                move.w  #1,$C(a2)
                bra.w   loc_EA20C
; ---------------------------------------------------------------------------

loc_EA074:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1BC↑o
                move.b  #1,8(a2)
                clr.w   ($FFABB4).l
                bra.w   loc_EA20C
; ---------------------------------------------------------------------------

loc_EA084:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1C4↑o
                move.b  #1,8(a2)
                clr.w   ($FFABB6).l
                bra.w   loc_EA20C
; ---------------------------------------------------------------------------

loc_EA094:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1CC↑o
                move.b  #1,8(a2)
                clr.w   ($FFAB7A).l
                clr.w   ($FFAB7C).l
                clr.w   ($FFAB7E).l
                clr.w   ($FFABB8).l
                move.w  #$A,($FFABBA).l
                bra.w   loc_EA20C
; ---------------------------------------------------------------------------

loc_EA0BE:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1E0↑o
                                        ; Showdown_InitialiseGameObjectsForLevel+1EC↑o
                move.b  #1,8(a2)
                clr.w   ($FFAB78).l
                bra.w   loc_EA20C
; ---------------------------------------------------------------------------

loc_EA0CE:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1FC↑o
                                        ; Showdown_InitialiseGameObjectsForLevel+200↑o ...
                move.b  #1,8(a2)
                move.w  (s_level_num_game_objs_to_update).l,d0
                addq.w  #1,(s_level_num_game_objs_to_update).l
                ext.l   d0
                add.l   d0,d0
                movea.l #s_game_object_id_array,a0
                bra.w   loc_EA23C
; ---------------------------------------------------------------------------

loc_EA0EE:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+220↑o
                move.b  #1,8(a2)
                move.w  #3,($FFABBE).l
                cmpi.w  #$4000,$20(a2)
                bne.s   loc_EA122
                pea     (unk_4000).w
                pea     (2).w
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-8,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addq.w  #8,d0
                bra.s   loc_EA13E
; ---------------------------------------------------------------------------

loc_EA122:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+342↑j
                clr.l   -(sp)
                pea     (2).w
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-8,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #-8,d0

loc_EA13E:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+360↑j
                move.l  d0,-(sp)
                pea     (off_C1300).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)

loc_EA15E:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+404↓j
                                        ; Showdown_InitialiseGameObjectsForLevel+442↓j
                movea.l 4(a2),a0
                move.w  #$38,$36(a0) ; '8'
                movea.l 4(a2),a0
                move.w  #$28,$38(a0) ; '('
                bra.w   loc_EA20C
; ---------------------------------------------------------------------------

loc_EA176:                              ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+224↑o
                move.b  #1,8(a2)
                cmpi.w  #$4000,$20(a2)
                bne.s   loc_EA1C6
                pea     (unk_4000).w
                pea     (1).w
                movea.l (a2),a0
                move.w  $A(a0),d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                pea     (off_C12F4).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                move.b  #1,$B(a2)
                bra.s   loc_EA15E
; ---------------------------------------------------------------------------

loc_EA1C6:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+3C2↑j
                clr.l   -(sp)
                pea     (1).w
                movea.l (a2),a0
                move.w  $A(a0),d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                addi.w  #$C,d0
                move.l  d0,-(sp)
                pea     (off_C12F4).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,4(a2)
                clr.b   $B(a2)
                bra.w   loc_EA15E
; ---------------------------------------------------------------------------

loc_EA206:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+234↑j
                                        ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1C0↑o ...
                move.b  #1,8(a2)

loc_EA20C:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+23C↑j
                                        ; Showdown_InitialiseGameObjectsForLevel+252↑j ...
                move.w  (s_level_num_game_objs_to_update).l,d0
                addq.w  #1,(s_level_num_game_objs_to_update).l
                ext.l   d0
                add.l   d0,d0
                movea.l #s_game_object_id_array,a0
                move.w  d2,(a0,d0.l)
                move.w  ($FFF1E8).l,d0
                addq.w  #1,($FFF1E8).l
                ext.l   d0
                add.l   d0,d0
                movea.l #$FFF10C,a0

loc_EA23C:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+32A↑j
                move.w  d2,(a0,d0.l)

loc_EA240:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+1A2↑j
                                        ; DATA XREF: Showdown_InitialiseGameObjectsForLevel+1B2↑o ...
                moveq   #$14,d0
                adda.l  d0,a4
                addq.w  #1,d3
                cmpi.w  #$BA,d3
                blt.w   loc_E9E8A
                movea.l #rom_level_data_rings_showdown,a2
                clr.w   d3

loc_EA256:                              ; CODE XREF: Showdown_InitialiseGameObjectsForLevel+4BA↓j
                move.w  4(a2),d0
                move.l  d0,-(sp)
                move.w  2(a2),d0
                move.l  d0,-(sp)
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Ring_CreateInstance
                lea     $C(sp),sp
                addq.w  #1,d3
                addq.l  #6,a2
                cmpi.w  #$3E,d3 ; '>'
                blt.s   loc_EA256
                clr.w   ($FFABA8).l
                clr.w   ($FFABAA).l
                clr.w   ($FFABAC).l
                clr.w   ($FFABAE).l
                clr.w   ($FFABB0).l
                move.w  #1,($FFABB2).l
                clr.w   (s_showdown_flippers_enabled).l
                clr.w   ($FFAB88).l
                clr.w   ($FFAB8A).l
                movem.l (sp)+,d2-d3/a2-a5
                rts
; End of function Showdown_InitialiseGameObjectsForLevel
