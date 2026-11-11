; ---------------------------------------------------------------------------
; Lava Powerhouse: RunBossDestruction_LavaPowerhouse, LavaPowerhouse_InitialiseGameObjectsForLevel
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


RunBossDestruction_LavaPowerhouse:                              ; CODE XREF: Application_MainLoop:BossRoomExploding_LavaPowerhouse↑p
                movem.l d2-d4/a2-a5,-(sp)
                movea.l #Util_RandomInRange,a4
                movea.l #s_level_data_load_status_flags,a5
                addq.w  #1,($FFAD1E).l
                cmpi.w  #$12C,($FFAD1E).l
                bge.w   loc_E4DBE
                moveq   #0,d0
                move.w  ($FFAD1E).l,d0
                moveq   #$1E,d1
                jsr     Math_Divide
                moveq   #9,d1
                sub.w   d0,d1
                move.l  d1,-(sp)
                jsr     Util_RandomMod
                addq.l  #4,sp
                tst.w   d0
                bne.w   loc_E4D36
                pea     ($110).w
                pea     ($90).w
                jsr     (a4)
                addq.l  #8,sp
                move.w  d0,d4
                ext.l   d0
                asr.l   #3,d0
                move.w  d0,d3
                ext.l   d0
                moveq   #$1D,d1
                sub.l   d1,d0
                moveq   #5,d1
                cmp.l   d1,d0
                bhi.s   loc_E4C12
                add.l   d0,d0
                move.w  off_E4BD4(pc,d0.l),d0
                jmp     off_E4BD4(pc,d0.w)
; ---------------------------------------------------------------------------
off_E4BD4:      dc.w loc_E4BE0-*        ; DATA XREF: RunBossDestruction_LavaPowerhouse+68↑r
                                        ; RunBossDestruction_LavaPowerhouse:off_E4BD4↓o ...
                dc.w loc_E4BE0-off_E4BD4
                dc.w loc_E4BEA-off_E4BD4
                dc.w loc_E4BF4-off_E4BD4
                dc.w loc_E4BFE-off_E4BD4
                dc.w loc_E4C08-off_E4BD4
; ---------------------------------------------------------------------------

loc_E4BE0:                              ; DATA XREF: RunBossDestruction_LavaPowerhouse:off_E4BD4↑o
                                        ; RunBossDestruction_LavaPowerhouse+72↑o
                pea     (loc_340).w
                pea     (byte_2B8).w
                bra.s   loc_E4C1A
; ---------------------------------------------------------------------------

loc_E4BEA:                              ; DATA XREF: RunBossDestruction_LavaPowerhouse+74↑o
                pea     (loc_338).w
                pea     (unk_2C0).w
                bra.s   loc_E4C1A
; ---------------------------------------------------------------------------

loc_E4BF4:                              ; DATA XREF: RunBossDestruction_LavaPowerhouse+76↑o
                pea     (RegionCheck_CompareLoop).w
                pea     (unk_2D8).w
                bra.s   loc_E4C1A
; ---------------------------------------------------------------------------

loc_E4BFE:                              ; DATA XREF: RunBossDestruction_LavaPowerhouse+78↑o
                pea     (loc_310).w
                pea     (dword_2E8).w
                bra.s   loc_E4C1A
; ---------------------------------------------------------------------------

loc_E4C08:                              ; DATA XREF: RunBossDestruction_LavaPowerhouse+7A↑o
                pea     (loc_300).w
                pea     (byte_2F8).w
                bra.s   loc_E4C1A
; ---------------------------------------------------------------------------

loc_E4C12:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+64↑j
                pea     (loc_348).w
                pea     (byte_2B0).w

loc_E4C1A:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+84↑j
                                        ; RunBossDestruction_LavaPowerhouse+8E↑j ...
                jsr     (a4)
                move.w  d0,d2
                move.w  d3,d0
                lsl.w   #7,d0
                move.w  d2,d1
                ext.l   d1
                asr.l   #3,d1
                add.w   d1,d1
                add.w   d1,d0
                andi.w  #$FFF,d0
                addi.w  #-$2000,d0
                move.w  d0,d3
                move.w  ($FF5234).l,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a3
                clr.l   (a3)
                pea     (off_C0DB4).l
                move.l  a3,-(sp)
                jsr     InitialiseAnimationOnGameObject
                lea     $10(sp),sp
                tst.w   d0
                beq.s   loc_E4C98
                movea.l (a3),a2
                move.w  #$30,$36(a2) ; '0'
                move.w  #$30,$38(a2) ; '0'
                move.w  d2,8(a2)
                move.w  d4,d0
                addi.w  #$18,d0
                move.w  d0,$A(a2)
                pea     (off_64).w
                pea     ($F).w
                jsr     (a4)
                addq.l  #8,sp
                movea.l $3A(a2),a0
                move.w  d0,4(a0)

loc_E4C98:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+102↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                clr.l   (a3)
                pea     (off_C0D9C).l
                move.l  a3,-(sp)
                jsr     InitialiseAnimationOnGameObject
                tst.w   d0
                beq.s   loc_E4CE0
                movea.l (a3),a2
                move.w  #$20,$36(a2) ; ' '
                move.w  #$20,$38(a2) ; ' '
                move.w  d2,8(a2)
                move.w  d4,d0
                addi.w  #$10,d0
                move.w  d0,$A(a2)
                move.b  #1,8(a3)
                jsr     Util_rand
                andi.b  #1,d0
                move.b  d0,9(a3)

loc_E4CE0:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+14A↑j
                addq.w  #2,($FF5234).l
                move.w  ($FF5234).l,d0
                cmpi.w  #$FA,d0
                blt.s   loc_E4D02
                clr.w   ($FF5234).l
                move.w  #$FA,($FF783A).l
                bra.s   loc_E4D16
; ---------------------------------------------------------------------------

loc_E4D02:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+18C↑j
                cmpi.w  #$FA,($FF783A).l
                bge.s   loc_E4D16
                move.w  ($FF5234).l,($FF783A).l

loc_E4D16:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+19C↑j
                                        ; RunBossDestruction_LavaPowerhouse+1A6↑j
                move.w  (a5),d2
                clr.w   (a5)
                move.w  d3,d0
                move.l  d0,-(sp)
                jsr     SetVRAMWriteAddr
                lea     $C(sp),sp
                move.w  (a5),($C00000).l
                move.w  d2,(a5)
                addq.w  #6,($FFF1EA).l

loc_E4D36:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+42↑j
                moveq   #1,d3
                move.w  d3,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                movea.l a0,a2
                bra.s   loc_E4DB4
; ---------------------------------------------------------------------------

loc_E4D50:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+256↓j
                tst.b   8(a2)
                beq.s   loc_E4DAE
                tst.l   (a2)
                beq.s   loc_E4DAE
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d2
                ext.w   d2
                tst.b   9(a2)
                beq.s   loc_E4D74
                move.w  d2,d0
                bra.s   loc_E4D78
; ---------------------------------------------------------------------------

loc_E4D74:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+20A↑j
                move.w  d2,d0
                neg.w   d0

loc_E4D78:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+20E↑j
                movea.l (a2),a0
                add.w   d0,8(a0)
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                movea.l (a2),a0
                add.w   d0,$A(a0)
                addq.w  #1,$C(a2)
                cmpi.w  #$32,$C(a2) ; '2'
                blt.s   loc_E4DAE
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                clr.b   8(a2)

loc_E4DAE:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+1F0↑j
                                        ; RunBossDestruction_LavaPowerhouse+1F4↑j ...
                moveq   #$44,d0 ; 'D'
                adda.l  d0,a2
                addq.w  #2,d3

loc_E4DB4:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+1EA↑j
                cmp.w   ($FF783A).l,d3
                blt.s   loc_E4D50
                bra.s   loc_E4DCA
; ---------------------------------------------------------------------------

loc_E4DBE:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+1E↑j
                pea     (5).w
                jsr     Level_SetState
                addq.l  #4,sp

loc_E4DCA:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+258↑j
                movem.l (sp)+,d2-d4/a2-a5
                rts
; ---------------------------------------------------------------------------

LavaPowerhouse_InitialiseGameObjectsForLevel:                              ; CODE XREF: Level_InitialiseGameObjects:loc_E1AA6↑p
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
                clr.w   d3
                move.w  d3,d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                lsl.w   #2,d0
                movea.l #rom_level_data_object_defs_lava_powerhouse,a0
                lea     (a0,d0.w),a0
                movea.l a0,a4

loc_E4E08:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+48A↓j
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
                beq.s   loc_E4EA4
                cmpi.b  #6,$E(a2)
                bne.s   loc_E4E52
                move.w  $10(a2),d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l d0,a0
                tst.l   $32(a5,a0.l)
                bne.s   loc_E4EA4

loc_E4E52:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+2DC↑j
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
                andi.w  #$7FFF,$24(a3)
                ori.w   #$2000,$24(a3)

loc_E4EA4:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+2D4↑j
                                        ; RunBossDestruction_LavaPowerhouse+2EC↑j
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #6,d1
                cmp.w   d1,d0
                beq.s   loc_E4EC6
                moveq   #$19,d1
                cmp.w   d1,d0
                beq.s   loc_E4ED6
                moveq   #$E,d1
                cmp.w   d1,d0
                beq.s   loc_E4EDE
                moveq   #$1D,d1
                cmp.w   d1,d0
                beq.s   loc_E4F00
                bra.s   loc_E4F16
; ---------------------------------------------------------------------------

loc_E4EC6:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+34C↑j
                move.w  $10(a2),d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l d0,a0
                tst.l   $32(a5,a0.l)
                beq.s   loc_E4F16

loc_E4ED6:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+352↑j
                                        ; RunBossDestruction_LavaPowerhouse+392↓j
                move.b  #1,8(a2)
                bra.s   loc_E4F16
; ---------------------------------------------------------------------------

loc_E4EDE:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+358↑j
                tst.w   $10(a2)
                beq.s   loc_E4EF8
                move.l  a2,-(sp)
                jsr     sub_E3086
                addq.l  #4,sp
                cmpi.w  #2,$10(a2)
                bne.s   loc_E4F16
                bra.s   loc_E4ED6
; ---------------------------------------------------------------------------

loc_E4EF8:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+37E↑j
                move.b  #3,9(a2)
                bra.s   loc_E4F16
; ---------------------------------------------------------------------------

loc_E4F00:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+35E↑j
                tst.l   $1C(a2)
                bne.s   loc_E4F16
                cmpi.w  #$300,$12(a2)
                bge.s   loc_E4F16
                movea.l (a2),a0
                move.b  #1,$2F(a0)

loc_E4F16:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+360↑j
                                        ; RunBossDestruction_LavaPowerhouse+370↑j ...
                move.b  $E(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #7,d0
                moveq   #$16,d1
                cmp.l   d1,d0
                bhi.w   loc_E4FE4
                add.l   d0,d0
                move.w  off_E4F32(pc,d0.l),d0
                jmp     off_E4F32(pc,d0.w)
; ---------------------------------------------------------------------------
off_E4F32:      dc.w loc_E4F60-*        ; DATA XREF: RunBossDestruction_LavaPowerhouse+3C6↑r
                                        ; RunBossDestruction_LavaPowerhouse:off_E4F32↓o ...
                dc.w loc_E4FE4-off_E4F32
                dc.w loc_E4FE4-off_E4F32
                dc.w loc_E4FE4-off_E4F32
                dc.w loc_E4F60-off_E4F32
                dc.w loc_E4FE4-off_E4F32
                dc.w loc_E4F78-off_E4F32
                dc.w loc_E4F60-off_E4F32
                dc.w loc_E4FE4-off_E4F32
                dc.w loc_E4FE4-off_E4F32
                dc.w loc_E4FE4-off_E4F32
                dc.w loc_E4FE4-off_E4F32
                dc.w loc_E4FE4-off_E4F32
                dc.w loc_E4FAA-off_E4F32
                dc.w loc_E4F60-off_E4F32
                dc.w loc_E4F60-off_E4F32
                dc.w loc_E4F60-off_E4F32
                dc.w loc_E4F60-off_E4F32
                dc.w loc_E4F60-off_E4F32
                dc.w loc_E4FE4-off_E4F32
                dc.w loc_E4F78-off_E4F32
                dc.w loc_E4FE4-off_E4F32
                dc.w loc_E4FC4-off_E4F32
; ---------------------------------------------------------------------------

loc_E4F60:                              ; DATA XREF: RunBossDestruction_LavaPowerhouse:off_E4F32↑o
                                        ; RunBossDestruction_LavaPowerhouse+3D6↑o ...
                move.w  (s_level_num_game_objs_to_update).l,d0
                addq.w  #1,(s_level_num_game_objs_to_update).l
                ext.l   d0
                add.l   d0,d0
                movea.l #s_game_object_id_array,a0
                bra.s   loc_E4FE0
; ---------------------------------------------------------------------------

loc_E4F78:                              ; DATA XREF: RunBossDestruction_LavaPowerhouse+3DA↑o
                                        ; RunBossDestruction_LavaPowerhouse+3F6↑o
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
                bra.s   loc_E4FE0
; ---------------------------------------------------------------------------

loc_E4FAA:                              ; DATA XREF: RunBossDestruction_LavaPowerhouse+3E8↑o
                move.w  (s_level_num_game_objs_to_update).l,d0
                addq.w  #1,(s_level_num_game_objs_to_update).l
                ext.l   d0
                add.l   d0,d0
                movea.l #s_game_object_id_array,a0
                move.w  d2,(a0,d0.l)

loc_E4FC4:                              ; DATA XREF: RunBossDestruction_LavaPowerhouse+3FA↑o
                tst.l   $1C(a2)
                beq.s   loc_E4FE4
                move.w  ($FF5688).l,d0
                addq.w  #1,($FF5688).l
                ext.l   d0
                add.l   d0,d0
                movea.l #$FF589C,a0

loc_E4FE0:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+412↑j
                                        ; RunBossDestruction_LavaPowerhouse+444↑j
                move.w  d2,(a0,d0.l)

loc_E4FE4:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+3C0↑j
                                        ; RunBossDestruction_LavaPowerhouse+464↑j
                                        ; DATA XREF: ...
                moveq   #$14,d0
                adda.l  d0,a4
                addq.w  #1,d3
                cmpi.w  #$D3,d3
                blt.w   loc_E4E08
                movea.l #rom_level_data_rings_lava_powerhouse,a2
                clr.w   d3

loc_E4FFA:                              ; CODE XREF: RunBossDestruction_LavaPowerhouse+4BA↓j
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
                cmpi.w  #$43,d3 ; 'C'
                blt.s   loc_E4FFA
                pea     ($FF9430).l
                jsr     sub_E30B6
                pea     ($FF9474).l
                jsr     sub_E30B6
                pea     ($FF94B8).l
                jsr     sub_E30B6
                pea     ($FF94FC).l
                jsr     sub_E30F0
                pea     ($FF9540).l
                jsr     sub_E30F0
                pea     ($FF7D58).l
                jsr     sub_E482A
                pea     ($FF7D7A).l
                jsr     sub_E482A
                pea     ($FF7D9C).l
                jsr     sub_E482A
                pea     ($FF7DBE).l
                jsr     sub_E482A
                lea     $24(sp),sp
                clr.l   ($FF74E0).l
                movem.l (sp)+,d2-d3/a2-a5
                rts
; End of function RunBossDestruction_LavaPowerhouse
