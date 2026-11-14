; ---------------------------------------------------------------------------
; Toxic Caves: RunUpdate_ToxicCaves, rom_boss_scorpius_hit_count_check, ToxicCaves_UpdateMinecart, sub_DB4A0
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

                feature_default REGION_EU_CODE
                feature_default OPT_OBJECT_OFFSETS

                feature_default OPT_LEVEL_DISPATCH
                feature_default OPT_TC_OBJECT_LOOP
                feature_default OPT_OBJECT_ADDRESSES
                feature_default OPT_TC_HANDLERS

; =============== S U B R O U T I N E =======================================


RunUpdate_ToxicCaves:                              ; CODE XREF: RunCurrentLevelUpdate:loc_D446A↑p
                movem.l d2-d4/a2-a5,-(sp)
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a4
                if OPT_TC_OBJECT_LOOP
                if OPT_OBJECT_ADDRESSES
                if OPT_TC_HANDLERS
                jmp     RunUpdate_ToxicCaves_LoopStart_Opt3 ; as _Opt2, and makes sure the handler table is there
                else
                jmp     RunUpdate_ToxicCaves_LoopStart_Opt2 ; d4 walks the list of object addresses
                endc
                else
                jmp     RunUpdate_ToxicCaves_LoopStart_Opt ; d4 walks the object list (src/opt/opt_end.asm)
                endc
                else
                clr.w   d4
                bra.w   loc_DB224
                endc
; ---------------------------------------------------------------------------

loc_D8F48:                              ; CODE XREF: RunUpdate_ToxicCaves+2308↓j
; Optimised object dispatch (src/opt/opt.asm): word arithmetic and a
; zero-extended type replace the long ext/shift sequence, same registers
; on entry to each handler (a0 = a2 = object, a3 = (a2), d1 = max type).
                if OPT_TC_OBJECT_LOOP=0
                move.w  d4,d0
                endc
                if OPT_TC_HANDLERS
                ; Each object's handler from the table kept at a fixed distance
                ; before OBJ_LIST (LVH_TABLE, src/opt/opt_end.asm); the same
                ; registers on entry to each handler as below
                movea.l d4,a0
                move.w  -$1FE(a0),d0                    ; LVH_TABLE entry (low word)
                movea.l (a0),a0
                movea.l a0,a2
                movea.l (a2),a3
                moveq   #$27,d1
                jmp     off_D8F88(pc,d0.w)
                dcb.w   23,$FFFF                        ; keeps off_D8F88 where it was
                else
                if OPT_LEVEL_DISPATCH
                if OPT_TC_OBJECT_LOOP
                movea.l d4,a0                           ; d4 = the object's entry in the update list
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
                moveq   #$27,d1
                cmp.w   d1,d0
                bhi.w   loc_DB222
                add.w   d0,d0
                move.w  off_D8F88(pc,d0.w),d0
                jmp     off_D8F88(pc,d0.w)
                if OPT_TC_OBJECT_LOOP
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
                moveq   #$27,d1 ; '''
                cmp.l   d1,d0
                bhi.w   loc_DB222
                add.l   d0,d0
                move.w  off_D8F88(pc,d0.l),d0
                jmp     off_D8F88(pc,d0.w)
                endc
; ---------------------------------------------------------------------------
                endc
off_D8F88:      dc.w loc_DB1AE-*        ; DATA XREF: RunUpdate_ToxicCaves+5E↑r
                                        ; RunUpdate_ToxicCaves:off_D8F88↓o ...
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_D9D9A-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB104-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_D97A6-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DA116-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DAFDC-off_D8F88
                dc.w loc_DA698-off_D8F88
                dc.w loc_D9F06-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_D9D66-off_D8F88
                dc.w loc_DA5FC-off_D8F88
                dc.w loc_DA238-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DA1EA-off_D8F88
                dc.w loc_D915E-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_D91F8-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_DB222-off_D8F88
                dc.w loc_D8FD8-off_D8F88
; ---------------------------------------------------------------------------

loc_D8FD8:                              ; DATA XREF: RunUpdate_ToxicCaves+B4↑o
                tst.b   8(a2)
                beq.w   loc_DB222
                movea.l #$FF84A6,a5
                move.b  8(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_D9006
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_D902C
                moveq   #3,d1
                cmp.w   d1,d0
                beq.w   loc_D90CE
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D9006:                              ; CODE XREF: RunUpdate_ToxicCaves+D0↑j
                move.w  $10(a2),d0
                movea.l #word_C02B2,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                addq.w  #1,$C(a2)
                cmp.w   $C(a2),d0
                bne.w   loc_DB222

loc_D9022:                              ; CODE XREF: RunUpdate_ToxicCaves+412↓j
                                        ; RunUpdate_ToxicCaves+420↓j ...
                move.b  #2,8(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D902C:                              ; CODE XREF: RunUpdate_ToxicCaves+D6↑j
                movea.l (a2),a0
                addq.w  #4,$A(a0)
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                tst.b   8(a5)
                beq.s   loc_D9044
                moveq   #$7C,d1 ; '|'
                bra.s   loc_D904A
; ---------------------------------------------------------------------------

loc_D9044:                              ; CODE XREF: RunUpdate_ToxicCaves+11C↑j
                move.l  #$B4,d1

loc_D904A:                              ; CODE XREF: RunUpdate_ToxicCaves+120↑j
                cmp.l   d1,d0
                blt.w   loc_DB222
                clr.l   -(sp)
                pea     (off_20).w
                pea     (off_20).w
                move.w  $A(a3),d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $1C(sp),sp
                tst.b   $A(a5)
                bne.s   loc_D9094
                move.b  #3,$A(a5)
                pea     ($12).w
                pea     (3).w
                jsr     VDP_Palette_LoadIntoSlot
                addq.l  #8,sp

loc_D9094:                              ; CODE XREF: RunUpdate_ToxicCaves+15A↑j
                move.b  #3,8(a2)
                clr.w   $C(a2)
                tst.w   $10(a2)
                bne.w   loc_DB222
                tst.b   8(a5)
                beq.s   loc_D90B6
                addi.w  #$A,$C(a5)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D90B6:                              ; CODE XREF: RunUpdate_ToxicCaves+188↑j
                movea.l #$FF8462,a5
                cmpi.b  #2,$B(a5)
                bgt.w   loc_DB222
                addq.b  #2,$B(a5)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D90CE:                              ; CODE XREF: RunUpdate_ToxicCaves+DC↑j
                cmpi.w  #$280,$12(a2)
                bge.s   loc_D90EC
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                sub.w   d0,8(a3)
                bra.s   loc_D9100
; ---------------------------------------------------------------------------

loc_D90EC:                              ; CODE XREF: RunUpdate_ToxicCaves+1B2↑j
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,8(a3)

loc_D9100:                              ; CODE XREF: RunUpdate_ToxicCaves+1C8↑j
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,$A(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$64,$C(a2) ; 'd'
                blt.w   loc_DB222
                pea     (2).w
                pea     ($1B).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.b   8(a2)
                clr.w   $C(a2)
                movea.l (a2),a0
                move.w  $12(a2),8(a0)
                movea.l (a2),a0
                move.w  $14(a2),$A(a0)
                pea     ($49).w

loc_D9152:                              ; CODE XREF: RunUpdate_ToxicCaves+11F0↓j
                jsr     GEMS_StopSong

loc_D9158:                              ; CODE XREF: RunUpdate_ToxicCaves+530↓j
                                        ; RunUpdate_ToxicCaves+1100↓j ...
                addq.l  #4,sp
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D915E:                              ; DATA XREF: RunUpdate_ToxicCaves+A4↑o
                tst.b   8(a2)
                bne.s   loc_D918E
                tst.b   9(a2)
                beq.s   loc_D918E
                tst.w   $C(a2)
                beq.s   loc_D918E
                subq.w  #1,$C(a2)
                bne.s   loc_D918E
                pea     (5).w
                pea     (off_2C).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.b   9(a2)

loc_D918E:                              ; CODE XREF: RunUpdate_ToxicCaves+240↑j
                                        ; RunUpdate_ToxicCaves+246↑j ...
                tst.b   $A(a2)
                beq.w   loc_DB222
                cmpi.w  #$280,$12(a2)
                bge.s   loc_D91B4
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                sub.w   d0,8(a3)
                bra.s   loc_D91C8
; ---------------------------------------------------------------------------

loc_D91B4:                              ; CODE XREF: RunUpdate_ToxicCaves+27A↑j
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,8(a3)

loc_D91C8:                              ; CODE XREF: RunUpdate_ToxicCaves+290↑j
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,$A(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$64,$C(a2) ; 'd'
                blt.w   loc_DB222
                ori.w   #$8000,$22(a3)
                clr.b   $A(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D91F8:                              ; DATA XREF: RunUpdate_ToxicCaves+AE↑o
                movea.l 8(a4),a0
                move.w  8(a0),d0
                andi.l  #$7F,d0
                moveq   #9,d1
                cmp.l   d0,d1
                bne.s   loc_D9268
                cmpi.w  #$7BC,$28(a4)
                ble.s   loc_D9268
                movea.l (a2),a0
                tst.b   $30(a0)
                bne.s   loc_D9268
                moveq   #2,d0
                cmp.l   (s_current_game_state).l,d0
                bne.s   loc_D9268
                pea     (2).w
                pea     ($17).w
                jsr     SetPlayerAnimation
                clr.l   $1E(a4)
                clr.l   $22(a4)
                ori.b   #2,$C(a4)
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (unk_7D8).w
                move.w  $26(a4),d0
                move.l  d0,-(sp)
                pea     (rom_obj_ToxicCaves_Rexxon).l
                jsr     AnimObj_InitialiseInstance
                lea     $1C(sp),sp
                movea.l (a2),a0
                move.b  #1,$30(a0)

loc_D9268:                              ; CODE XREF: RunUpdate_ToxicCaves+2E8↑j
                                        ; RunUpdate_ToxicCaves+2F0↑j ...
                tst.b   8(a2)
                blt.w   loc_DB222
                move.b  8(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #$15,d1
                cmp.l   d1,d0
                bhi.w   loc_DB222
                add.l   d0,d0
                move.w  off_D928A(pc,d0.l),d0
                jmp     off_D928A(pc,d0.w)
; ---------------------------------------------------------------------------
off_D928A:      dc.w loc_D92B6-*        ; DATA XREF: RunUpdate_ToxicCaves+360↑r
                                        ; RunUpdate_ToxicCaves:off_D928A↓o ...
                dc.w loc_D932A-off_D928A
                dc.w loc_D9346-off_D928A
                dc.w loc_D9378-off_D928A
                dc.w loc_D939A-off_D928A
                dc.w loc_D93FC-off_D928A
                dc.w loc_D9456-off_D928A
                dc.w loc_D946E-off_D928A
                dc.w loc_D94F4-off_D928A
                dc.w loc_D95E4-off_D928A
                dc.w loc_D9654-off_D928A
                dc.w loc_DB222-off_D928A
                dc.w loc_DB222-off_D928A
                dc.w loc_DB222-off_D928A
                dc.w loc_DB222-off_D928A
                dc.w loc_D9698-off_D928A
                dc.w loc_DB222-off_D928A
                dc.w loc_DB222-off_D928A
                dc.w loc_DB222-off_D928A
                dc.w loc_DB222-off_D928A
                dc.w loc_D96BA-off_D928A
                dc.w loc_D96DA-off_D928A
; ---------------------------------------------------------------------------

loc_D92B6:                              ; DATA XREF: RunUpdate_ToxicCaves:off_D928A↑o
                cmpi.b  #4,(s_lava_powerhouse_level_mode).l
                beq.s   loc_D92D2
                cmpi.b  #5,(s_lava_powerhouse_level_mode).l
                beq.s   loc_D92D2
                movea.l (a2),a0
                tst.b   $30(a0)
                beq.s   loc_D930C

loc_D92D2:                              ; CODE XREF: RunUpdate_ToxicCaves+39C↑j
                                        ; RunUpdate_ToxicCaves+3A6↑j
                move.b  #1,8(a2)
                clr.w   $C(a2)
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_D92FA
                move.b  #1,9(a2)
                move.b  #$EC,$A(a2)
                andi.w  #$BFFF,$22(a3)
                bra.s   loc_D930C
; ---------------------------------------------------------------------------

loc_D92FA:                              ; CODE XREF: RunUpdate_ToxicCaves+3C2↑j
                move.b  #$FF,9(a2)
                move.b  #$14,$A(a2)
                ori.w   #$4000,$22(a3)

loc_D930C:                              ; CODE XREF: RunUpdate_ToxicCaves+3AE↑j
                                        ; RunUpdate_ToxicCaves+3D6↑j
                tst.b   ($FFEE7C).l
                beq.w   loc_DB222
                movea.l (a2),a0
                tst.b   $30(a0)
                bne.w   loc_DB222
                move.b  #5,8(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D932A:                              ; DATA XREF: RunUpdate_ToxicCaves+36A↑o
                addq.w  #1,$C(a2)
                cmpi.w  #$78,$C(a2) ; 'x'
                beq.w   loc_D9022
                movea.l (a2),a0
                tst.b   $30(a0)
                beq.w   loc_DB222
                bra.w   loc_D9022
; ---------------------------------------------------------------------------

loc_D9346:                              ; DATA XREF: RunUpdate_ToxicCaves+36C↑o
                pea     (2).w
                pea     (off_34).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  $A(a2),d0
                ext.w   d0
                add.w   $26(a4),d0
                move.w  d0,8(a3)
                move.w  #$7F8,$A(a3)

loc_D936E:                              ; CODE XREF: RunUpdate_ToxicCaves+2288↓j
                move.b  #3,8(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D9378:                              ; DATA XREF: RunUpdate_ToxicCaves+36E↑o
                move.b  9(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                subq.w  #1,$A(a3)
                cmpi.w  #$7DE,$A(a3)
                bne.w   loc_DB222

loc_D9390:                              ; CODE XREF: RunUpdate_ToxicCaves+2260↓j
                move.b  #4,8(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D939A:                              ; DATA XREF: RunUpdate_ToxicCaves+370↑o
                move.b  9(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                addq.w  #1,$A(a3)
                cmpi.w  #$7F8,$A(a3)
                bne.w   loc_DB222
                clr.b   8(a2)
                pea     (2).w
                pea     ($1B).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                movea.l (a2),a0
                tst.b   $30(a0)
                beq.w   loc_DB222

loc_D93D4:                              ; CODE XREF: RunUpdate_ToxicCaves+840↓j
                move.w  $A(a3),d0
                addi.w  #-$32,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                jsr     Trigger_OnPlayerDeath
                move.b  #$FF,8(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D93FC:                              ; DATA XREF: RunUpdate_ToxicCaves+372↑o
                cmpi.w  #$280,$26(a4)
                bgt.s   loc_D9422
                move.b  #1,9(a2)
                move.b  #$EC,$A(a2)
                andi.w  #$BFFF,$22(a3)
                movea.l $22(a2),a0
                andi.w  #$BFFF,$22(a0)
                bra.s   loc_D943E
; ---------------------------------------------------------------------------

loc_D9422:                              ; CODE XREF: RunUpdate_ToxicCaves+4E0↑j
                move.b  #$FF,9(a2)
                move.b  #$14,$A(a2)
                ori.w   #$4000,$22(a3)
                movea.l $22(a2),a0
                ori.w   #$4000,$22(a0)

loc_D943E:                              ; CODE XREF: RunUpdate_ToxicCaves+4FE↑j
                move.b  #6,8(a2)
                clr.w   $C(a2)
                pea     (off_30).w
                jsr     Level_TriggerOSDMessage
                bra.w   loc_D9158
; ---------------------------------------------------------------------------

loc_D9456:                              ; DATA XREF: RunUpdate_ToxicCaves+374↑o
                addq.w  #1,$C(a2)
                cmpi.w  #$1E,$C(a2)
                bne.w   loc_DB222
                move.b  #7,8(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D946E:                              ; DATA XREF: RunUpdate_ToxicCaves+376↑o
                move.b  $A(a2),d0
                ext.w   d0
                add.w   $26(a4),d0
                move.w  d0,8(a3)
                move.w  #$7F8,$A(a3)
                move.w  $A(a3),d0
                addi.w  #-$20,d0
                movea.l $22(a2),a0
                move.w  d0,$A(a0)
                movea.l $22(a2),a0
                move.w  8(a3),8(a0)
                pea     (2).w
                pea     ($35).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (6).w
                pea     ($36).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                movea.l $22(a2),a0
                movea.l $3A(a0),a0
                ori.w   #4,6(a0)
                move.b  #8,8(a2)
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (unk_7D8).w
                move.w  8(a3),d0
                move.l  d0,-(sp)
                pea     (rom_obj_ToxicCaves_Rexxon).l
                jsr     AnimObj_InitialiseInstance
                lea     $2C(sp),sp
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D94F4:                              ; DATA XREF: RunUpdate_ToxicCaves+378↑o
                move.b  9(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                movea.l $22(a2),a0
                move.w  8(a3),8(a0)
                subq.w  #1,$A(a3)
                movea.l $22(a2),a0
                subq.w  #1,$A(a0)
                cmpi.w  #$7DC,$A(a3)
                bne.w   loc_DB222
                tst.b   ($FFEE7C).l
                bne.s   loc_D9530

loc_D9526:                              ; CODE XREF: RunUpdate_ToxicCaves+772↓j
                move.b  #$14,8(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D9530:                              ; CODE XREF: RunUpdate_ToxicCaves+602↑j
                pea     ($31).w
                jsr     Level_TriggerOSDMessage
                move.b  #9,8(a2)
                clr.b   $B(a2)
                clr.w   $C(a2)
                pea     (6).w
                pea     ($36).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (6).w
                pea     ($27).w
                jsr     SetPlayerAnimation
                clr.l   $1E(a4)
                clr.l   $22(a4)
                ori.b   #6,$C(a4)
                movea.l (a4),a0
                movea.l $3A(a0),a0
                ori.w   #4,6(a0)
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_D95A8
                movea.l (a4),a0
                ori.w   #$4000,$22(a0)
                move.w  $A(a3),d0
                addi.w  #-$4A,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                addi.w  #-$A,d0
                bra.s   loc_D95C2
; ---------------------------------------------------------------------------

loc_D95A8:                              ; CODE XREF: RunUpdate_ToxicCaves+668↑j
                movea.l (a4),a0
                andi.w  #$BFFF,$22(a0)
                move.w  $A(a3),d0
                addi.w  #-$4A,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                addi.w  #$A,d0

loc_D95C2:                              ; CODE XREF: RunUpdate_ToxicCaves+684↑j
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                lea     $20(sp),sp
                pea     (off_14).w
                pea     (off_70).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                bra.w   loc_DB21E
; ---------------------------------------------------------------------------

loc_D95E4:                              ; DATA XREF: RunUpdate_ToxicCaves+37A↑o
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_DB222
                move.w  (s_gamepad_input).l,d0
                andi.w  #$7000,d0
                beq.s   loc_D962A
                pea     (off_64).w
                jsr     Util_RandomMod
                addq.l  #4,sp
                cmpi.w  #$21,d0 ; '!'
                bcc.s   loc_D962A
                addq.b  #1,$B(a2)
                cmpi.b  #4,$B(a2)
                blt.s   loc_D962A
                move.b  #$A,8(a2)
                pea     ($32).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_D962A:                              ; CODE XREF: RunUpdate_ToxicCaves+6D6↑j
                                        ; RunUpdate_ToxicCaves+6E8↑j ...
                addq.w  #1,$C(a2)
                cmpi.w  #$96,$C(a2)
                bne.w   loc_DB222
                cmpi.b  #6,$B(a2)
                blt.s   loc_D964A
                move.b  #$A,8(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D964A:                              ; CODE XREF: RunUpdate_ToxicCaves+71C↑j
                move.b  #$F,8(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D9654:                              ; DATA XREF: RunUpdate_ToxicCaves+37C↑o
                movea.l (a4),a0
                movea.l $3A(a0),a0
                andi.w  #$FFFB,6(a0)
                move.w  #$100A,$C(a4)
                ori.b   #2,$C(a4)
                pea     (off_14).w
                pea     (off_C).w
                jsr     SetPlayerAnimation
                pea     (unk_4000).w
                pea     ($BE).w
                jsr     Player_LaunchVertically
                lea     $10(sp),sp
                move.w  #$1E,(s_global_timer_countdown).l
                bra.w   loc_D9526
; ---------------------------------------------------------------------------

loc_D9698:                              ; DATA XREF: RunUpdate_ToxicCaves+386↑o
                pea     (2).w
                pea     ($17).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                move.b  #$14,8(a2)
                movea.l (a2),a0
                move.b  #2,$30(a0)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D96BA:                              ; DATA XREF: RunUpdate_ToxicCaves+390↑o
                pea     (2).w
                pea     ($37).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #$15,8(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D96DA:                              ; DATA XREF: RunUpdate_ToxicCaves+392↑o
                move.b  9(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                movea.l $22(a2),a0
                move.w  8(a3),8(a0)
                addq.w  #2,$A(a3)
                movea.l $22(a2),a0
                addq.w  #2,$A(a0)
                cmpi.w  #$7FA,$A(a3)
                bne.s   loc_D9710
                movea.l $22(a2),a0
                movea.l $3A(a0),a0
                andi.w  #$FFFB,6(a0)

loc_D9710:                              ; CODE XREF: RunUpdate_ToxicCaves+7DE↑j
                cmpi.w  #$830,$A(a3)
                bne.w   loc_DB222
                pea     (2).w
                pea     ($1B).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     ($1B).w
                move.l  $22(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (unk_7D8).w
                move.w  8(a3),d0
                move.l  d0,-(sp)
                pea     (rom_obj_ToxicCaves_Rexxon).l
                jsr     AnimObj_InitialiseInstance
                lea     $2C(sp),sp
                movea.l (a2),a0
                cmpi.b  #2,$30(a0)
                beq.w   loc_D93D4
                move.b  #1,8(a2)
                clr.w   $C(a2)
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_D9790
                move.b  #1,9(a2)
                move.b  #$EC,$A(a2)

loc_D9786:                              ; CODE XREF: RunUpdate_ToxicCaves+124C↓j
                                        ; RunUpdate_ToxicCaves+1298↓j
                andi.w  #$BFFF,$22(a3)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D9790:                              ; CODE XREF: RunUpdate_ToxicCaves+856↑j
                move.b  #$FF,9(a2)
                move.b  #$14,$A(a2)

loc_D979C:                              ; CODE XREF: RunUpdate_ToxicCaves+126C↓j
                                        ; RunUpdate_ToxicCaves+12A0↓j
                ori.w   #$4000,$22(a3)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D97A6:                              ; DATA XREF: RunUpdate_ToxicCaves+7C↑o
                cmpi.b  #3,(s_lava_powerhouse_level_mode).l
                bne.w   loc_DB222
                move.b  $C(a4),d0
                btst    #0,d0
                beq.s   loc_D9836
                cmpi.b  #3,8(a2)
                bge.s   loc_D9836
                tst.b   $4C(a2)
                beq.w   loc_D9852
                movea.l $44(a2),a0
                move.w  $22(a0),d2
                andi.w  #$4000,d2
                cmpi.w  #$280,$26(a4)
                bge.s   loc_D97E4
                tst.w   d2
                bne.s   loc_D97F0

loc_D97E4:                              ; CODE XREF: RunUpdate_ToxicCaves+8BC↑j
                cmpi.w  #$280,$26(a4)
                ble.s   loc_D97F8
                tst.w   d2
                bne.s   loc_D97F8

loc_D97F0:                              ; CODE XREF: RunUpdate_ToxicCaves+8C0↑j
                move.b  #4,8(a2)
                bra.s   loc_D9814
; ---------------------------------------------------------------------------

loc_D97F8:                              ; CODE XREF: RunUpdate_ToxicCaves+8C8↑j
                                        ; RunUpdate_ToxicCaves+8CC↑j
                movea.l $44(a2),a0
                move.b  #1,$2F(a0)
                move.b  #5,8(a2)
                pea     ($41).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_D9814:                              ; CODE XREF: RunUpdate_ToxicCaves+8D4↑j
                movea.l $66(a2),a0
                move.b  #1,$2F(a0)
                pea     (off_4).w
                pea     ($23).w
                move.l  $66(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                bra.s   loc_D984E
; ---------------------------------------------------------------------------

loc_D9836:                              ; CODE XREF: RunUpdate_ToxicCaves+898↑j
                                        ; RunUpdate_ToxicCaves+8A0↑j
                move.b  $C(a4),d0
                btst    #0,d0
                bne.s   loc_D9852
                cmpi.b  #5,8(a2)
                ble.s   loc_D9852
                move.b  #1,8(a2)

loc_D984E:                              ; CODE XREF: RunUpdate_ToxicCaves+912↑j
                clr.w   $C(a2)

loc_D9852:                              ; CODE XREF: RunUpdate_ToxicCaves+8A6↑j
                                        ; RunUpdate_ToxicCaves+91C↑j ...
                move.b  8(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #5,d1
                cmp.l   d1,d0
                bhi.w   loc_D9A64
                add.l   d0,d0
                move.w  off_D986E(pc,d0.l),d0
                jmp     off_D986E(pc,d0.w)
; ---------------------------------------------------------------------------
off_D986E:      dc.w loc_D987A-*        ; DATA XREF: RunUpdate_ToxicCaves+944↑r
                                        ; RunUpdate_ToxicCaves:off_D986E↓o ...
                dc.w loc_D98B4-off_D986E
                dc.w loc_D9908-off_D986E
                dc.w loc_D9974-off_D986E
                dc.w loc_D99C0-off_D986E
                dc.w loc_D9A3C-off_D986E
; ---------------------------------------------------------------------------

loc_D987A:                              ; DATA XREF: RunUpdate_ToxicCaves:off_D986E↑o
                addq.w  #1,$C(a2)
                cmpi.w  #$F0,$C(a2)
                bne.w   loc_D9A64
                tst.b   $4C(a2)
                beq.w   loc_D9A64
                pea     (off_4).w
                pea     ($23).w
                move.l  $66(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #2,8(a2)
                clr.w   $C(a2)
                bra.w   loc_D9A64
; ---------------------------------------------------------------------------

loc_D98B4:                              ; DATA XREF: RunUpdate_ToxicCaves+94E↑o
                movea.l $66(a2),a0
                tst.b   $2F(a0)
                bne.w   loc_D9A64
                move.w  #$4000,d0
                eor.w   d0,$22(a3)
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_D98DA
                move.w  #$28A,8(a3)
                bra.s   loc_D98E0
; ---------------------------------------------------------------------------

loc_D98DA:                              ; CODE XREF: RunUpdate_ToxicCaves+9AE↑j
                move.w  #$276,8(a3)

loc_D98E0:                              ; CODE XREF: RunUpdate_ToxicCaves+9B6↑j
                pea     (5).w
                pea     ($22).w
                move.l  $44(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                movea.l $44(a2),a0
                clr.b   $2F(a0)
                move.b  #3,8(a2)
                bra.w   loc_D9A64
; ---------------------------------------------------------------------------

loc_D9908:                              ; DATA XREF: RunUpdate_ToxicCaves+950↑o
                movea.l $44(a2),a0
                tst.b   $2F(a0)
                beq.w   loc_D9A64
                movea.l $44(a2),a0
                clr.b   $2F(a0)
                pea     (off_4).w
                pea     (off_24).w
                move.l  $66(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                movea.l $44(a2),a0
                move.w  $22(a0),d0
                andi.w  #$4000,d0
                bne.s   loc_D9956
                movea.l $66(a2),a0
                move.w  #$24C,8(a0)
                movea.l $66(a2),a0
                andi.w  #$BFFF,$22(a0)
                bra.s   loc_D996A
; ---------------------------------------------------------------------------

loc_D9956:                              ; CODE XREF: RunUpdate_ToxicCaves+A1C↑j
                movea.l $66(a2),a0
                move.w  #$2AE,8(a0)
                movea.l $66(a2),a0
                ori.w   #$4000,$22(a0)

loc_D996A:                              ; CODE XREF: RunUpdate_ToxicCaves+A32↑j
                move.b  #1,8(a2)
                bra.w   loc_D9A64
; ---------------------------------------------------------------------------

loc_D9974:                              ; DATA XREF: RunUpdate_ToxicCaves+952↑o
                movea.l $66(a2),a0
                tst.b   $2F(a0)
                bne.w   loc_D9A64
                move.w  #$4000,d0
                eor.w   d0,$22(a3)
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_D999A
                move.w  #$28A,8(a3)
                bra.s   loc_D99A0
; ---------------------------------------------------------------------------

loc_D999A:                              ; CODE XREF: RunUpdate_ToxicCaves+A6E↑j
                move.w  #$276,8(a3)

loc_D99A0:                              ; CODE XREF: RunUpdate_ToxicCaves+A76↑j
                pea     (5).w
                pea     ($22).w
                move.l  $44(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #5,8(a2)
                bra.w   loc_D9A64
; ---------------------------------------------------------------------------

loc_D99C0:                              ; DATA XREF: RunUpdate_ToxicCaves+954↑o
                movea.l $44(a2),a0
                tst.b   $2F(a0)
                beq.w   loc_D9A64
                movea.l $44(a2),a0
                clr.b   $2F(a0)
                movea.l $44(a2),a0
                move.w  $22(a0),d0
                andi.w  #$4000,d0
                bne.s   loc_D99F8
                movea.l $66(a2),a0
                move.w  #$24C,8(a0)
                movea.l $66(a2),a0
                andi.w  #$BFFF,$22(a0)
                bra.s   loc_D9A0C
; ---------------------------------------------------------------------------

loc_D99F8:                              ; CODE XREF: RunUpdate_ToxicCaves+ABE↑j
                movea.l $66(a2),a0
                move.w  #$2AE,8(a0)
                movea.l $66(a2),a0
                ori.w   #$4000,$22(a0)

loc_D9A0C:                              ; CODE XREF: RunUpdate_ToxicCaves+AD4↑j
                pea     (2).w
                pea     ($3D).w
                move.l  $66(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #6,8(a2)
                tst.b   $4C(a2)
                beq.s   loc_D9A64
                pea     ($41).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                bra.s   loc_D9A64
; ---------------------------------------------------------------------------

loc_D9A3C:                              ; DATA XREF: RunUpdate_ToxicCaves+956↑o
                addq.w  #1,$C(a2)
                cmpi.w  #$3C,$C(a2) ; '<'
                blt.s   loc_D9A64
                pea     (off_4).w
                pea     (off_24).w
                move.l  $66(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #7,8(a2)

loc_D9A64:                              ; CODE XREF: RunUpdate_ToxicCaves+93E↑j
                                        ; RunUpdate_ToxicCaves+962↑j ...
                cmpi.w  #$280,$26(a4)
                bgt.s   loc_D9A90
                move.w  $26(a4),d0
                ext.l   d0
                move.l  #$280,d1
                sub.l   d0,d1
                asr.l   #3,d1
                sub.w   d1,8(a3)
                cmpi.w  #$271,8(a3)
                bge.s   loc_D9AB0
                move.w  #$271,8(a3)
                bra.s   loc_D9AB0
; ---------------------------------------------------------------------------

loc_D9A90:                              ; CODE XREF: RunUpdate_ToxicCaves+B48↑j
                move.w  $26(a4),d0
                ext.l   d0
                subi.l  #$280,d0
                asr.l   #3,d0
                add.w   d0,8(a3)
                cmpi.w  #$28F,8(a3)
                ble.s   loc_D9AB0
                move.w  #$28F,8(a3)

loc_D9AB0:                              ; CODE XREF: RunUpdate_ToxicCaves+B64↑j
                                        ; RunUpdate_ToxicCaves+B6C↑j ...
                tst.l   4(a2)
                beq.s   loc_D9AC0
                movea.l 4(a2),a0
                move.w  8(a3),8(a0)

loc_D9AC0:                              ; CODE XREF: RunUpdate_ToxicCaves+B92↑j
                tst.w   $2E(a2)
                beq.s   loc_D9AD6
                subq.w  #1,$2E(a2)
                bne.s   loc_D9AD6
                move.l  a2,-(sp)
                jsr     FlipNextAnimObj
                addq.l  #4,sp

loc_D9AD6:                              ; CODE XREF: RunUpdate_ToxicCaves+BA2↑j
                                        ; RunUpdate_ToxicCaves+BA8↑j
                movea.l $22(a2),a0
                move.w  8(a3),8(a0)
                movea.l $22(a2),a0
                move.w  $A(a3),$A(a0)
                cmpi.w  #$258,$26(a4)
                bgt.s   loc_D9AFC
                movea.l $22(a2),a0
                subq.w  #2,8(a0)
                bra.s   loc_D9B0C
; ---------------------------------------------------------------------------

loc_D9AFC:                              ; CODE XREF: RunUpdate_ToxicCaves+BCE↑j
                cmpi.w  #$2A8,$26(a4)
                blt.s   loc_D9B0C
                movea.l $22(a2),a0
                addq.w  #2,8(a0)

loc_D9B0C:                              ; CODE XREF: RunUpdate_ToxicCaves+BD8↑j
                                        ; RunUpdate_ToxicCaves+BE0↑j
                cmpi.w  #$AA,$28(a4)
                bgt.s   loc_D9B1E
                movea.l $22(a2),a0
                subq.w  #2,$A(a0)
                bra.s   loc_D9B2E
; ---------------------------------------------------------------------------

loc_D9B1E:                              ; CODE XREF: RunUpdate_ToxicCaves+BF0↑j
                cmpi.w  #$F0,$28(a4)
                blt.s   loc_D9B2E
                movea.l $22(a2),a0
                addq.w  #2,$A(a0)

loc_D9B2E:                              ; CODE XREF: RunUpdate_ToxicCaves+BFA↑j
                                        ; RunUpdate_ToxicCaves+C02↑j
                tst.b   $A(a2)
                beq.s   loc_D9B4E
                subq.b  #1,$A(a2)
                tst.b   $A(a2)
                bne.s   loc_D9B4E
                pea     ($11).w
                pea     (3).w
                jsr     VDP_Palette_LoadIntoSlot
                addq.l  #8,sp

loc_D9B4E:                              ; CODE XREF: RunUpdate_ToxicCaves+C10↑j
                                        ; RunUpdate_ToxicCaves+C1A↑j
                moveq   #$66,d0 ; 'f'
                adda.l  d0,a2
                movea.l (a2),a3
                tst.b   -$1A(a2)
                beq.w   loc_D9BE8
                tst.b   $2F(a3)
                beq.w   loc_D9BE8
                addq.b  #1,9(a2)
                cmpi.b  #$1E,9(a2)
                bne.s   loc_D9BE8
                clr.b   9(a2)
                movea.l #$FF84EA,a5
                tst.b   8(a5)
                bne.s   loc_D9BE8
                pea     (off_C0F34).l
                move.l  a5,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                tst.w   d0
                beq.s   loc_D9BE8
                move.b  #1,8(a5)
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_D9BBC
                move.w  8(a3),d0
                addi.w  #$18,d0
                movea.l (a5),a0
                move.w  d0,8(a0)
                movea.l (a5),a0
                ori.w   #$4080,$22(a0)
                bra.s   loc_D9BDA
; ---------------------------------------------------------------------------

loc_D9BBC:                              ; CODE XREF: RunUpdate_ToxicCaves+C80↑j
                move.w  8(a3),d0
                addi.w  #-$18,d0
                movea.l (a5),a0
                move.w  d0,8(a0)
                movea.l (a5),a0
                andi.w  #$BFFF,$22(a0)
                movea.l (a5),a0
                ori.w   #$80,$22(a0)

loc_D9BDA:                              ; CODE XREF: RunUpdate_ToxicCaves+C98↑j
                move.w  $A(a3),d0
                addi.w  #$18,d0
                movea.l (a5),a0
                move.w  d0,$A(a0)

loc_D9BE8:                              ; CODE XREF: RunUpdate_ToxicCaves+C36↑j
                                        ; RunUpdate_ToxicCaves+C3E↑j ...
                moveq   #$22,d0 ; '"'
                suba.l  d0,a2
                movea.l (a2),a3
                tst.b   $A(a2)
                beq.s   loc_D9C0E
                subq.b  #1,$A(a2)
                tst.b   $A(a2)
                bne.s   loc_D9C0E
                pea     ($11).w
                pea     (3).w
                jsr     VDP_Palette_LoadIntoSlot
                addq.l  #8,sp

loc_D9C0E:                              ; CODE XREF: RunUpdate_ToxicCaves+CD0↑j
                                        ; RunUpdate_ToxicCaves+CDA↑j
                tst.b   8(a2)
                beq.w   loc_D9CD2
rom_boss_scorpius_hit_count_check:
                cmpi.w  #$37,$C(a2) ; '7'
                blt.w   loc_D9CD2
                clr.b   8(a2)
                clr.b   9(a2)
                clr.w   $C(a2)
                cmpi.w  #$1E,($FFF1EA).l
                bge.s   loc_D9C3E
                move.w  #$1E,($FFF1EA).l

loc_D9C3E:                              ; CODE XREF: RunUpdate_ToxicCaves+D12↑j
                move.b  #4,($FF846A).l
                move.l  a2,d0
                moveq   #$22,d1 ; '"'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                clr.w   d2

loc_D9C58:                              ; CODE XREF: RunUpdate_ToxicCaves+D74↓j
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l #dword_C02AC,a0
                move.b  (a0,d2.w),d0
                ext.w   d0
                add.w   $A(a3),d0
                move.l  d0,-(sp)
                movea.l #word_C02A6,a0
                move.b  (a0,d2.w),d0
                ext.w   d0
                add.w   8(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_D9C58
                pea     (off_44).w
                jsr     Level_TriggerOSDMessage
                movea.l #$FF896E,a5
                clr.b   8(a5)
                pea     (2).w
                pea     ($1B).w
                move.l  (a5),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     ($1B).w
                move.l  $22(a5),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $1C(sp),sp

loc_D9CD2:                              ; CODE XREF: RunUpdate_ToxicCaves+CF0↑j
                                        ; RunUpdate_ToxicCaves+CFA↑j
                tst.b   8(a2)
                bne.w   loc_DB222
                move.l  a3,d0
                beq.s   loc_D9D28
                move.b  9(a2),d0
                ext.w   d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,8(a3)
                move.b  9(a2),d0
                ext.w   d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,$A(a3)
                addq.b  #1,9(a2)
                cmpi.b  #$64,9(a2) ; 'd'
                blt.s   loc_D9D28
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                move.b  #1,($FF846A).l

loc_D9D28:                              ; CODE XREF: RunUpdate_ToxicCaves+DBA↑j
                                        ; RunUpdate_ToxicCaves+DF2↑j
                cmpi.b  #5,($FF846D).l
                blt.w   loc_DB222
                clr.b   $A(a2)
                pea     ($11).w
                pea     (3).w
                jsr     VDP_Palette_LoadIntoSlot
                pea     (off_4).w
                jsr     Level_SetState
                lea     $C(sp),sp
                move.b  #6,$C(a4)
                clr.l   $1E(a4)
                clr.l   $22(a4)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D9D66:                              ; DATA XREF: RunUpdate_ToxicCaves+98↑o
                tst.b   8(a2)
                beq.w   loc_DB222
                addq.w  #3,$A(a3)
                move.w  $A(a3),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                addi.l  #$5A,d1 ; 'Z'
                cmp.l   d1,d0
                blt.w   loc_DB222
                ori.w   #$8000,$22(a3)
                clr.l   (a2)
                clr.b   8(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D9D9A:                              ; DATA XREF: RunUpdate_ToxicCaves+6C↑o
                tst.b   $B(a2)
                beq.s   loc_D9DCE
                tst.l   4(a2)
                beq.s   loc_D9DCE
                move.b  $B(a2),d0
                ext.w   d0
                movea.l 4(a2),a0
                add.w   d0,8(a0)
                addq.w  #1,$C(a2)
                cmpi.w  #$96,$C(a2)
                blt.s   loc_D9DCE
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)
                clr.b   $B(a2)

loc_D9DCE:                              ; CODE XREF: RunUpdate_ToxicCaves+E7C↑j
                                        ; RunUpdate_ToxicCaves+E82↑j ...
                tst.b   9(a2)
                beq.w   loc_DB222
                tst.b   8(a2)
                beq.s   loc_D9E0A
                cmpi.b  #1,$2F(a3)
                bne.s   loc_D9E0A
                move.w  $28(a4),d0
                sub.w   $14(a2),d0
                move.l  d0,-(sp)
                move.w  $26(a4),d0
                sub.w   $12(a2),d0
                move.l  d0,-(sp)
                jsr     Math_CalculateVectorLength
                addq.l  #8,sp
                cmpi.w  #$10,d0
                blt.s   loc_D9E0A
                clr.b   8(a2)

loc_D9E0A:                              ; CODE XREF: RunUpdate_ToxicCaves+EB8↑j
                                        ; RunUpdate_ToxicCaves+EC0↑j ...
                cmpi.b  #2,$2F(a3)
                bne.w   loc_DB222
                clr.b   $2F(a3)
                addq.b  #1,$A(a2)
                cmpi.b  #3,$A(a2)       ; Hits to kill worm
                beq.s   loc_D9E2E
                cmpa.l  #$FF7C8C,a2
                bne.w   loc_DB222

loc_D9E2E:                              ; CODE XREF: RunUpdate_ToxicCaves+F00↑j
                pea     ($11).w
                jsr     Level_TriggerOSDMessage
                pea     (2).w         ; Ticks per frame for worm death animation
                pea     ($1A).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                clr.b   $A(a2)
                move.b  #1,8(a2)
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $14(a2),d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lea     $24(sp),sp
                tst.b   $B(a2)
                bne.w   loc_DB222
                clr.l   -(sp)
                pea     (off_20).w
                pea     (off_20).w
                move.w  $14(a2),d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                pea     (off_C0EBC).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $1C(sp),sp
                tst.l   4(a2)
                beq.s   loc_D9EFE
                if OPT_TC_OBJECT_LOOP
                if OPT_OBJECT_ADDRESSES
                jsr     RunUpdate_ToxicCaves_FrameIndex_Opt2 ; the same d0 low byte and loop position
                else
                jsr     RunUpdate_ToxicCaves_FrameIndex_Opt ; the same d0 low byte and loop position
                endc
                pea     (6).w
                nop
                nop
                nop
                else
                move.w  (s_frame_counter).l,d4          ; (the loop index: the loop goes on from here)
                andi.w  #3,d4
                pea     (6).w
                move.b  d4,d0
                endc
                addi.b  #$1C,d0
                move.l  d0,-(sp)
                move.l  4(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                clr.w   $C(a2)
                tst.l   $1E(a4)
                bge.s   loc_D9EEA
                move.b  #$FD,$B(a2)
                movea.l 4(a2),a0
                ori.w   #$4000,$22(a0)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D9EEA:                              ; CODE XREF: RunUpdate_ToxicCaves+FB2↑j
                move.b  #3,$B(a2)
                movea.l 4(a2),a0
                andi.w  #$BFFF,$22(a0)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D9EFE:                              ; CODE XREF: RunUpdate_ToxicCaves+F84↑j
                clr.b   $B(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_D9F06:                              ; DATA XREF: RunUpdate_ToxicCaves+92↑o
                tst.b   $B(a2)
                beq.s   loc_D9F70
                tst.b   $2A(a2)
                bne.s   loc_D9F70
                move.b  $B(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.s   loc_D9F70
                add.l   d0,d0
                move.w  off_D9F2C(pc,d0.l),d0
                jmp     off_D9F2C(pc,d0.w)
; ---------------------------------------------------------------------------
off_D9F2C:      dc.w loc_D9F34-*        ; DATA XREF: RunUpdate_ToxicCaves+1002↑r
                                        ; RunUpdate_ToxicCaves:off_D9F2C↓o ...
                dc.w loc_D9F44-off_D9F2C
                dc.w loc_D9F54-off_D9F2C
                dc.w loc_D9F64-off_D9F2C
; ---------------------------------------------------------------------------

loc_D9F34:                              ; DATA XREF: RunUpdate_ToxicCaves:off_D9F2C↑o
                movea.l $22(a2),a0
                subq.w  #3,$A(a0)
                move.b  #2,$B(a2)
                bra.s   loc_D9F70
; ---------------------------------------------------------------------------

loc_D9F44:                              ; DATA XREF: RunUpdate_ToxicCaves+100C↑o
                movea.l $22(a2),a0
                addq.w  #3,$A(a0)
                move.b  #3,$B(a2)
                bra.s   loc_D9F70
; ---------------------------------------------------------------------------

loc_D9F54:                              ; DATA XREF: RunUpdate_ToxicCaves+100E↑o
                movea.l $22(a2),a0
                subq.w  #3,$A(a0)
                move.b  #4,$B(a2)
                bra.s   loc_D9F70
; ---------------------------------------------------------------------------

loc_D9F64:                              ; DATA XREF: RunUpdate_ToxicCaves+1010↑o
                movea.l $22(a2),a0
                addq.w  #3,$A(a0)
                clr.b   $B(a2)

loc_D9F70:                              ; CODE XREF: RunUpdate_ToxicCaves+FE8↑j
                                        ; RunUpdate_ToxicCaves+FEE↑j ...
                tst.b   8(a2)
                beq.w   loc_DB222
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #4,d1
                cmp.l   d1,d0
                bhi.w   loc_DB222
                add.l   d0,d0
                move.w  off_D9F92(pc,d0.l),d0
                jmp     off_D9F92(pc,d0.w)
; ---------------------------------------------------------------------------
off_D9F92:      dc.w loc_D9F9C-*        ; DATA XREF: RunUpdate_ToxicCaves+1068↑r
                                        ; RunUpdate_ToxicCaves:off_D9F92↓o ...
                dc.w loc_DA026-off_D9F92
                dc.w loc_DA05E-off_D9F92
                dc.w loc_DA07C-off_D9F92
                dc.w loc_DA0A2-off_D9F92
; ---------------------------------------------------------------------------

loc_D9F9C:                              ; DATA XREF: RunUpdate_ToxicCaves:off_D9F92↑o
                if REGION_EU_CODE
                movea.l $22(a2),a0
                movea.l $3A(a0),a0
                move.w  #$64,$4(a0)
                move.w  $C(a2),d0
                else
                move.w  $C(a2),d0
                endc
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                movea.l $22(a2),a0
                add.w   d0,8(a0)
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                movea.l $22(a2),a0
                add.w   d0,$A(a0)
                addq.w  #1,$C(a2)
                cmpi.w  #$64,$C(a2) ; 'd'
                blt.w   loc_DB222
                movea.l $22(a2),a0
                ori.w   #$8000,$22(a0)
                move.b  #1,$2A(a2)
                move.b  #1,9(a2)
                clr.b   $A(a2)
                clr.l   -(sp)
                pea     (off_10).w
                pea     (off_10).w
                pea     (unk_590).w
                pea     ($280).w
                pea     (off_C0EA4).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $1C(sp),sp
                pea     (off_3C).w

loc_DA01C:                              ; CODE XREF: RunUpdate_ToxicCaves+1900↓j
                                        ; RunUpdate_ToxicCaves+1DB0↓j ...
                jsr     GEMS_StartSound
                bra.w   loc_D9158
; ---------------------------------------------------------------------------

loc_DA026:                              ; DATA XREF: RunUpdate_ToxicCaves+1072↑o
                move.b  9(a2),d0
                ext.w   d0
                add.w   d0,d0
                movea.l #off_C029C,a0
                move.w  (a0,d0.w),d0
                addq.w  #1,$A(a3)
                cmp.w   $A(a3),d0
                bgt.s   loc_DA04C
                ori.w   #$8000,$22(a3)

loc_DA048:                              ; CODE XREF: RunUpdate_ToxicCaves+1158↓j
                addq.b  #1,9(a2)

loc_DA04C:                              ; CODE XREF: RunUpdate_ToxicCaves+111E↑j
                                        ; RunUpdate_ToxicCaves+1156↓j
                pea     (off_28).w

loc_DA050:                              ; CODE XREF: RunUpdate_ToxicCaves+117E↓j
                move.l  a2,-(sp)
                jsr     sub_DB5B8(pc)
                nop

loc_DA058:                              ; CODE XREF: RunUpdate_ToxicCaves+2024↓j
                addq.l  #8,sp
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DA05E:                              ; DATA XREF: RunUpdate_ToxicCaves+1074↑o
                move.b  9(a2),d0
                ext.w   d0
                add.w   d0,d0
                movea.l #off_C029C,a0
                move.w  (a0,d0.w),d0
                addq.w  #1,$A(a3)
                cmp.w   $A(a3),d0
                bgt.s   loc_DA04C
                bra.s   loc_DA048
; ---------------------------------------------------------------------------

loc_DA07C:                              ; DATA XREF: RunUpdate_ToxicCaves+1076↑o
                move.b  9(a2),d0
                ext.w   d0
                add.w   d0,d0
                movea.l #off_C029C,a0
                move.w  (a0,d0.w),d0
                addq.w  #1,$A(a3)
                cmp.w   $A(a3),d0
                bgt.s   loc_DA09C
                addq.b  #1,9(a2)

loc_DA09C:                              ; CODE XREF: RunUpdate_ToxicCaves+1174↑j
                pea     (off_18).w
                bra.s   loc_DA050
; ---------------------------------------------------------------------------

loc_DA0A2:                              ; DATA XREF: RunUpdate_ToxicCaves+1078↑o
                move.b  9(a2),d0
                ext.w   d0
                add.w   d0,d0
                movea.l #off_C029C,a0
                move.w  (a0,d0.w),d0
                addq.w  #1,$A(a3)
                cmp.w   $A(a3),d0
                bgt.s   loc_DA100
                move.b  #2,8(a2)
                move.b  #5,9(a2)
                tst.l   4(a2)
                beq.s   loc_DA0DA
                movea.l 4(a2),a0
                ori.w   #$8000,$22(a0)

loc_DA0DA:                              ; CODE XREF: RunUpdate_ToxicCaves+11AC↑j
                jsr     sub_DB654(pc)
                nop
                movea.l #$FF7D14,a5
                clr.b   8(a5)
                clr.b   $2A(a5)
                movea.l (a5),a0
                ori.w   #$8000,$22(a0)
                movea.l $22(a5),a0
                ori.w   #$8000,$22(a0)

loc_DA100:                              ; CODE XREF: RunUpdate_ToxicCaves+119A↑j
                pea     (off_10).w
                move.l  a2,-(sp)
                jsr     sub_DB5B8(pc)
                nop
                addq.l  #8,sp
                pea     (off_3C).w
                bra.w   loc_D9152
; ---------------------------------------------------------------------------

loc_DA116:                              ; DATA XREF: RunUpdate_ToxicCaves+80↑o
                tst.b   8(a2)
                beq.w   loc_DB222
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                tst.w   d0
                beq.s   loc_DA13C
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_DA192
                moveq   #3,d1
                cmp.w   d1,d0
                beq.w   loc_DA1C6
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DA13C:                              ; CODE XREF: RunUpdate_ToxicCaves+1206↑j
                tst.w   $10(a2)
                bne.s   loc_DA146
                moveq   #$74,d2 ; 't'
                bra.s   loc_DA148
; ---------------------------------------------------------------------------

loc_DA146:                              ; CODE XREF: RunUpdate_ToxicCaves+121E↑j
                moveq   #$28,d2 ; '('

loc_DA148:                              ; CODE XREF: RunUpdate_ToxicCaves+1222↑j
                move.w  $22(a3),d0
                andi.w  #$4000,d0
                beq.s   loc_DA172
                addq.w  #1,8(a3)
                move.w  $12(a2),d0
                ext.l   d0
                move.w  d2,d1
                ext.l   d1
                add.l   d1,d0
                move.w  8(a3),d1
                ext.l   d1
                cmp.l   d1,d0
                bgt.w   loc_DB222
                bra.w   loc_D9786
; ---------------------------------------------------------------------------

loc_DA172:                              ; CODE XREF: RunUpdate_ToxicCaves+122E↑j
                subq.w  #1,8(a3)
                move.w  $12(a2),d0
                ext.l   d0
                move.w  d2,d1
                ext.l   d1
                sub.l   d1,d0
                move.w  8(a3),d1
                ext.l   d1
                cmp.l   d1,d0
                blt.w   loc_DB222
                bra.w   loc_D979C
; ---------------------------------------------------------------------------

loc_DA192:                              ; CODE XREF: RunUpdate_ToxicCaves+120C↑j
                clr.w   $C(a2)
                move.b  #3,9(a2)
                pea     (5).w
                pea     (3).w
                jsr     Util_RandomInRange
                addq.l  #8,sp
                move.b  d0,$A(a2)
                jsr     Util_rand
                andi.w  #1,d0
                beq.w   loc_D9786
                neg.b   $A(a2)
                bra.w   loc_D979C
; ---------------------------------------------------------------------------

loc_DA1C6:                              ; CODE XREF: RunUpdate_ToxicCaves+1212↑j
                move.b  $A(a2),d0
                ext.w   d0
                add.w   d0,8(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$6E,$C(a2) ; 'n'
                blt.w   loc_DB222
                move.l  a2,-(sp)
                jsr     sub_E9904
                bra.w   loc_D9158
; ---------------------------------------------------------------------------

loc_DA1EA:                              ; DATA XREF: RunUpdate_ToxicCaves+A2↑o
                tst.b   8(a2)
                beq.w   loc_DB222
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
                blt.w   loc_DB222
                clr.b   8(a2)

loc_DA22C:                              ; CODE XREF: RunUpdate_ToxicCaves+1FCA↓j
                pea     (2).w
                pea     ($1B).w
                bra.w   loc_DB216
; ---------------------------------------------------------------------------

loc_DA238:                              ; DATA XREF: RunUpdate_ToxicCaves+9C↑o
                move.b  $B(a2),d0
                ext.w   d0
                andi.w  #$7F,d0
                beq.w   loc_DA53E
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #4,d1
                cmp.l   d1,d0
                bhi.w   loc_DA4D8
                add.l   d0,d0
                move.w  off_DA260(pc,d0.l),d0
                jmp     off_DA260(pc,d0.w)
; ---------------------------------------------------------------------------
off_DA260:      dc.w loc_DA26A-*        ; DATA XREF: RunUpdate_ToxicCaves+1336↑r
                                        ; RunUpdate_ToxicCaves:off_DA260↓o ...
                dc.w loc_DA29C-off_DA260
                dc.w loc_DA31E-off_DA260
                dc.w loc_DA31E-off_DA260
                dc.w loc_DA31E-off_DA260
; ---------------------------------------------------------------------------

loc_DA26A:                              ; DATA XREF: RunUpdate_ToxicCaves:off_DA260↑o
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_DA4D8
                andi.b  #$FB,$C(a4)
                ori.b   #$40,$C(a4) ; '@'
                move.w  8(a3),($FF005E).l
                clr.l   ($FF006E).l
                move.b  #1,9(a2)
                clr.w   $C(a2)
                bra.w   loc_DA4D8
; ---------------------------------------------------------------------------

loc_DA29C:                              ; DATA XREF: RunUpdate_ToxicCaves+1340↑o
                move.w  (s_gamepad_input).l,d0
                andi.w  #$C,d0
                beq.s   loc_DA2B2
                move.b  #4,9(a2)
                bra.w   loc_DA4D8
; ---------------------------------------------------------------------------

loc_DA2B2:                              ; CODE XREF: RunUpdate_ToxicCaves+1384↑j
                addq.w  #1,$C(a2)
                cmpi.w  #$A,$C(a2)
                blt.w   loc_DA4D8
                move.w  (s_gamepad_input).l,d0
                andi.w  #$70,d0 ; 'p'
                beq.w   loc_DA4D8
                clr.b   9(a2)
                andi.b  #$80,$B(a2)
                move.w  #$50,$C(a2) ; 'P'
                pea     (2).w
                pea     ($33).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                move.w  #$100A,$C(a4)
                pea     (off_14).w
                pea     (off_C).w
                jsr     SetPlayerAnimation
                lea     $14(sp),sp
                move.w  #$1E,(s_global_timer_countdown).l
                clr.l   $1E(a4)
                move.l  #$FFFA0000,$22(a4)
                bra.w   loc_DA4D8
; ---------------------------------------------------------------------------

loc_DA31E:                              ; DATA XREF: RunUpdate_ToxicCaves+1342↑o
                                        ; RunUpdate_ToxicCaves+1344↑o ...
                move.w  (s_gamepad_input).l,d0
                andi.w  #$70,d0 ; 'p'
                beq.s   loc_DA37A
                clr.b   9(a2)
                andi.b  #$80,$B(a2)
                move.w  #$50,$C(a2) ; 'P'
                pea     (2).w
                pea     ($33).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                move.w  #$100A,$C(a4)
                pea     (off_14).w
                pea     (off_C).w
                jsr     SetPlayerAnimation
                lea     $14(sp),sp
                move.w  #$1E,(s_global_timer_countdown).l
                clr.l   $1E(a4)
                move.l  #$FFFA0000,$22(a4)
                bra.w   loc_DA426
; ---------------------------------------------------------------------------

loc_DA37A:                              ; CODE XREF: RunUpdate_ToxicCaves+1406↑j
                move.w  (s_gamepad_input).l,d0
                andi.w  #4,d0
                beq.s   loc_DA3BA
                cmpi.b  #2,9(a2)
                beq.w   loc_DA426
                ori.w   #$4080,$22(a3)
                movea.l (a4),a0
                ori.w   #$4080,$22(a0)
                pea     (off_C).w
                pea     ($26).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                move.b  #2,9(a2)
                clr.w   $10(a2)
                bra.s   loc_DA426
; ---------------------------------------------------------------------------

loc_DA3BA:                              ; CODE XREF: RunUpdate_ToxicCaves+1462↑j
                move.w  (s_gamepad_input).l,d0
                andi.w  #8,d0
                beq.s   loc_DA408
                cmpi.b  #3,9(a2)
                beq.s   loc_DA426
                andi.w  #$BFFF,$22(a3)
                ori.w   #$80,$22(a3)
                movea.l (a4),a0
                andi.w  #$BFFF,$22(a0)
                movea.l (a4),a0
                ori.w   #$80,$22(a0)
                pea     (off_C).w
                pea     ($26).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp
                move.b  #3,9(a2)
                move.w  #1,$10(a2)
                bra.s   loc_DA426
; ---------------------------------------------------------------------------

loc_DA408:                              ; CODE XREF: RunUpdate_ToxicCaves+14A2↑j
                cmpi.b  #4,9(a2)
                beq.s   loc_DA420
                pea     (2).w
                pea     ($25).w
                jsr     SetPlayerAnimation
                addq.l  #8,sp

loc_DA420:                              ; CODE XREF: RunUpdate_ToxicCaves+14EC↑j
                move.b  #4,9(a2)

loc_DA426:                              ; CODE XREF: RunUpdate_ToxicCaves+1454↑j
                                        ; RunUpdate_ToxicCaves+146A↑j ...
                movea.l (a4),a0
                tst.b   $2F(a0)
                beq.s   loc_DA43A
                move.l  #off_10000,($FF006E).l
                bra.s   loc_DA45A
; ---------------------------------------------------------------------------

loc_DA43A:                              ; CODE XREF: RunUpdate_ToxicCaves+150A↑j
                subi.l  #$CC,($FF006E).l
                cmpi.l  #$5000,($FF006E).l
                bge.s   loc_DA45A
                move.l  #$5000,($FF006E).l

loc_DA45A:                              ; CODE XREF: RunUpdate_ToxicCaves+1516↑j
                                        ; RunUpdate_ToxicCaves+152C↑j
                cmpa.l  #$FF8594,a2
                bne.s   loc_DA46A
                moveq   #$20,d2 ; ' '
                move.w  #$228,d3
                bra.s   loc_DA472
; ---------------------------------------------------------------------------

loc_DA46A:                              ; CODE XREF: RunUpdate_ToxicCaves+153E↑j
                move.w  #$2DC,d2
                move.w  #$4E0,d3

loc_DA472:                              ; CODE XREF: RunUpdate_ToxicCaves+1546↑j
                tst.w   $10(a2)
                beq.s   loc_DA494
                move.l  ($FF006E).l,d0
                add.l   d0,($FF005E).l
                cmp.w   ($FF005E).l,d3
                bge.s   loc_DA4AE
                move.w  d3,($FF005E).l
                bra.s   loc_DA4AE
; ---------------------------------------------------------------------------

loc_DA494:                              ; CODE XREF: RunUpdate_ToxicCaves+1554↑j
                move.l  ($FF006E).l,d0
                sub.l   d0,($FF005E).l
                cmp.w   ($FF005E).l,d2
                ble.s   loc_DA4AE
                move.w  d2,($FF005E).l

loc_DA4AE:                              ; CODE XREF: RunUpdate_ToxicCaves+1568↑j
                                        ; RunUpdate_ToxicCaves+1570↑j ...
                move.w  ($FF005E).l,8(a3)
                movea.l $22(a2),a0
                move.w  8(a3),8(a0)
                move.w  $A(a3),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp

loc_DA4D8:                              ; CODE XREF: RunUpdate_ToxicCaves+1330↑j
                                        ; RunUpdate_ToxicCaves+134E↑j ...
                move.b  $A(a2),d0
                ext.w   d0
                andi.w  #3,d0
                bne.s   loc_DA516
                move.b  $A(a2),d0
                ext.w   d0
                ext.l   d0
                andi.l  #$FFFFFF80,d0
                beq.s   loc_DA4FA
                subq.w  #1,$A(a3)
                bra.s   loc_DA4FE
; ---------------------------------------------------------------------------

loc_DA4FA:                              ; CODE XREF: RunUpdate_ToxicCaves+15D0↑j
                addq.w  #1,$A(a3)

loc_DA4FE:                              ; CODE XREF: RunUpdate_ToxicCaves+15D6↑j
                move.w  $A(a3),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp

loc_DA516:                              ; CODE XREF: RunUpdate_ToxicCaves+15C0↑j
                                        ; RunUpdate_ToxicCaves+16B6↓j ...
                addq.b  #1,$A(a2)
                move.b  $A(a2),d0
                ext.w   d0
                andi.l  #$7F,d0
                moveq   #$D,d1
                cmp.l   d0,d1
                bgt.w   loc_DB222
                andi.b  #$80,$A(a2)
                moveq   #$FFFFFF80,d0
                eor.b   d0,$A(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DA53E:                              ; CODE XREF: RunUpdate_ToxicCaves+1320↑j
                tst.w   $C(a2)
                beq.s   loc_DA570
                subq.w  #1,$C(a2)
                cmpi.w  #$28,$C(a2) ; '('
                bne.s   loc_DA556
                move.b  #1,8(a2)

loc_DA556:                              ; CODE XREF: RunUpdate_ToxicCaves+162C↑j
                tst.w   $C(a2)
                beq.s   loc_DA564
                cmpi.w  #$492,$28(a4)
                bge.s   loc_DA570

loc_DA564:                              ; CODE XREF: RunUpdate_ToxicCaves+1638↑j
                movea.l (a4),a0
                movea.l $3A(a0),a0
                andi.w  #$FFFB,6(a0)

loc_DA570:                              ; CODE XREF: RunUpdate_ToxicCaves+1620↑j
                                        ; RunUpdate_ToxicCaves+1640↑j
                tst.b   9(a2)
                bge.s   loc_DA5A0
                subq.w  #1,8(a3)
                movea.l $22(a2),a0
                subq.w  #1,8(a0)
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                subi.l  #$40,d1 ; '@'
                cmp.l   d1,d0
                bgt.s   loc_DA5CE
                move.b  #1,9(a2)
                bra.s   loc_DA5CE
; ---------------------------------------------------------------------------

loc_DA5A0:                              ; CODE XREF: RunUpdate_ToxicCaves+1652↑j
                tst.b   9(a2)
                ble.s   loc_DA5CE
                addq.w  #1,8(a3)
                movea.l $22(a2),a0
                addq.w  #1,8(a0)
                move.w  8(a3),d0
                ext.l   d0
                move.w  $12(a2),d1
                ext.l   d1
                addi.l  #$40,d1 ; '@'
                cmp.l   d1,d0
                blt.s   loc_DA5CE
                move.b  #$FF,9(a2)

loc_DA5CE:                              ; CODE XREF: RunUpdate_ToxicCaves+1674↑j
                                        ; RunUpdate_ToxicCaves+167C↑j ...
                move.b  $A(a2),d0
                ext.w   d0
                andi.w  #3,d0
                bne.w   loc_DA516
                move.b  $A(a2),d0
                ext.w   d0
                ext.l   d0
                andi.l  #$FFFFFF80,d0
                beq.s   loc_DA5F4
                subq.w  #1,$A(a3)
                bra.w   loc_DA516
; ---------------------------------------------------------------------------

loc_DA5F4:                              ; CODE XREF: RunUpdate_ToxicCaves+16C8↑j
                addq.w  #1,$A(a3)
                bra.w   loc_DA516
; ---------------------------------------------------------------------------

loc_DA5FC:                              ; DATA XREF: RunUpdate_ToxicCaves+9A↑o
                tst.b   9(a2)
                beq.s   loc_DA662
                if REGION_EU_CODE
                movea.l $3A(a3),a0
                move.w  #$64,$4(a0)
                cmpi.w  #$280,$12(a2)
                else
                cmpi.w  #$280,$12(a2)
                endc
                bge.s   loc_DA620
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,8(a3)
                bra.s   loc_DA634
; ---------------------------------------------------------------------------

loc_DA620:                              ; CODE XREF: RunUpdate_ToxicCaves+16E6↑j
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                sub.w   d0,8(a3)

loc_DA634:                              ; CODE XREF: RunUpdate_ToxicCaves+16FC↑j
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,$A(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$64,$C(a2) ; 'd'
                blt.s   loc_DA662
                clr.b   8(a2)
                clr.b   9(a2)
                if REGION_EU_CODE
                clr.b   $A(a2)
                ori.w   #$8000,$22(a3)
                else
                ori.w   #$8000,$22(a3)
                endc

loc_DA662:                              ; CODE XREF: RunUpdate_ToxicCaves+16DE↑j
                                        ; RunUpdate_ToxicCaves+1730↑j
                tst.b   $A(a2)
                beq.w   loc_DB222
                movea.l (a2),a0
                addq.w  #2,$A(a0)
                movea.l (a2),a0
                move.w  $A(a0),d0
                ext.l   d0
                move.w  $14(a2),d1
                ext.l   d1
                addi.l  #$20,d1 ; ' '
                cmp.l   d1,d0
                if REGION_EU_CODE
                blt.w   loc_DB222
                else
                bne.w   loc_DB222
                endc
                clr.b   $A(a2)
                addi.w  #$20,$14(a2) ; ' '
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DA698:                              ; DATA XREF: RunUpdate_ToxicCaves+90↑o
                tst.b   9(a2)
                beq.w   loc_DB222
                cmpi.w  #$280,8(a3)
                bge.s   loc_DA6B4
                move.l  #$FF82A8,($FF0074).l
                bra.s   loc_DA6BE
; ---------------------------------------------------------------------------

loc_DA6B4:                              ; CODE XREF: RunUpdate_ToxicCaves+1784↑j
                move.l  #$FF82CA,($FF0074).l

loc_DA6BE:                              ; CODE XREF: RunUpdate_ToxicCaves+1790↑j
                cmpi.w  #$44C,$A(a3)
                ble.s   loc_DA6CE
                moveq   #$44,d0 ; 'D'
                add.l   d0,($FF0074).l

loc_DA6CE:                              ; CODE XREF: RunUpdate_ToxicCaves+17A2↑j
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #$F,d1
                cmp.l   d1,d0
                bhi.w   loc_DB222
                add.l   d0,d0
                move.w  off_DA6EA(pc,d0.l),d0
                jmp     off_DA6EA(pc,d0.w)
; ---------------------------------------------------------------------------
off_DA6EA:      dc.w loc_DA70A-*        ; DATA XREF: RunUpdate_ToxicCaves+17C0↑r
                                        ; RunUpdate_ToxicCaves:off_DA6EA↓o ...
                dc.w loc_DA8B8-off_DA6EA
                dc.w loc_DA8D0-off_DA6EA
                dc.w loc_DB222-off_DA6EA
                dc.w loc_DB222-off_DA6EA
                dc.w loc_DA838-off_DA6EA
                dc.w loc_DA882-off_DA6EA
                dc.w loc_DABB6-off_DA6EA
                dc.w loc_DAC2C-off_DA6EA
                dc.w loc_DAD1C-off_DA6EA
                dc.w loc_DACD6-off_DA6EA
                dc.w loc_DAE3C-off_DA6EA
                dc.w loc_DAE92-off_DA6EA
                dc.w loc_DAEF0-off_DA6EA
                dc.w loc_DAF4A-off_DA6EA
                dc.w loc_DAF80-off_DA6EA
; ---------------------------------------------------------------------------

loc_DA70A:                              ; DATA XREF: RunUpdate_ToxicCaves:off_DA6EA↑o
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_DA826
                addq.w  #1,$C(a2)
                cmpi.w  #$78,$C(a2) ; 'x'
                bne.s   loc_DA772
                pea     (unk_4080).w
                clr.l   -(sp)
                move.w  $14(a2),d0
                addi.w  #-$10,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                addi.w  #-$20,d0
                move.l  d0,-(sp)
                pea     (off_C0FB8).l
                jsr     AnimObj_InitialiseInstance
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $14(a2),d0
                addi.w  #-$10,d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                addi.w  #$20,d0 ; ' '
                move.l  d0,-(sp)
                pea     (off_C0FB8).l
                jsr     AnimObj_InitialiseInstance
                lea     $28(sp),sp
                clr.w   $C(a2)

loc_DA772:                              ; CODE XREF: RunUpdate_ToxicCaves+17FC↑j
                move.w  (s_gamepad_input).l,d0
                andi.w  #$C,d0
                beq.w   loc_DB222
                move.w  (s_gamepad_input).l,d0
                andi.w  #4,d0
                beq.s   loc_DA79C
                move.b  #2,9(a2)
                move.w  #$8000,($FF0072).l
                bra.s   loc_DA7B6
; ---------------------------------------------------------------------------

loc_DA79C:                              ; CODE XREF: RunUpdate_ToxicCaves+1868↑j
                move.b  #7,9(a2)
                clr.w   ($FF0072).l
                ori.w   #$4080,$22(a3)
                movea.l (a4),a0
                ori.w   #$4080,$22(a0)

loc_DA7B6:                              ; CODE XREF: RunUpdate_ToxicCaves+1878↑j
                move.l  #$8000,($FF006E).l
                clr.b   $A(a2)
                clr.w   $C(a2)
                move.w  $12(a2),($FF005E).l
                move.w  $14(a2),($FF0062).l
                move.b  #$22,$C(a4) ; '"'
                pea     (off_4).w
                pea     ($2B).w
                jsr     SetPlayerAnimation
                clr.l   -(sp)
                clr.l   -(sp)
                movea.l (a2),a0
                move.w  $A(a0),d0
                addi.w  #-$28,d0
                move.l  d0,-(sp)
                movea.l (a2),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C0BA4).l
                jsr     AnimObj_InitialiseInstance
                pea     ($2B).w
                jsr     Level_TriggerOSDMessage
                lea     $20(sp),sp
                pea     ($4B).w
                bra.w   loc_DA01C
; ---------------------------------------------------------------------------

loc_DA826:                              ; CODE XREF: RunUpdate_ToxicCaves+17EE↑j
                clr.l   $1E(a4)
                clr.l   $22(a4)
                andi.b  #$F7,$C(a4)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DA838:                              ; DATA XREF: RunUpdate_ToxicCaves+17D2↑o
                move.b  $A(a2),d0
                ext.w   d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                add.w   d0,d0
                movea.l #unk_BFFFE,a0

loc_DA84C:                              ; CODE XREF: RunUpdate_ToxicCaves+19AA↓j
                lea     (a0,d0.w),a0
                movea.l a0,a5
                tst.w   6(a5)
                bge.s   loc_DA874
                move.w  ($FF0062).l,d0
                ext.l   d0
                move.w  6(a5),d1
                ext.l   d1
                neg.l   d1
                cmp.l   d1,d0
                bge.w   loc_DA8FE

loc_DA86E:                              ; CODE XREF: RunUpdate_ToxicCaves+195C↓j
                                        ; RunUpdate_ToxicCaves+1994↓j ...
                moveq   #0,d0
                bra.w   loc_DA900
; ---------------------------------------------------------------------------

loc_DA874:                              ; CODE XREF: RunUpdate_ToxicCaves+1934↑j
                move.w  ($FF005E).l,d0
                cmp.w   6(a5),d0
                bgt.s   loc_DA86E
                bra.s   loc_DA8FE
; ---------------------------------------------------------------------------

loc_DA882:                              ; DATA XREF: RunUpdate_ToxicCaves+17D4↑o
                move.b  $A(a2),d0
                ext.w   d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                add.w   d0,d0
                movea.l #unk_BFFFE,a0
                lea     (a0,d0.w),a0
                movea.l a0,a5
                tst.w   6(a5)
                bge.s   loc_DA8F0

loc_DA8A2:                              ; CODE XREF: RunUpdate_ToxicCaves+19CC↓j
                move.w  ($FF0062).l,d0
                ext.l   d0
                move.w  6(a5),d1
                ext.l   d1
                neg.l   d1
                cmp.l   d1,d0
                ble.s   loc_DA8FE
                bra.s   loc_DA86E
; ---------------------------------------------------------------------------

loc_DA8B8:                              ; DATA XREF: RunUpdate_ToxicCaves+17CA↑o
                move.b  $A(a2),d0
                ext.w   d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                add.w   d0,d0
                movea.l #unk_BFDC4,a0
                bra.w   loc_DA84C
; ---------------------------------------------------------------------------

loc_DA8D0:                              ; DATA XREF: RunUpdate_ToxicCaves+17CC↑o
                move.b  $A(a2),d0
                ext.w   d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                add.w   d0,d0
                movea.l #unk_BFDC4,a0
                lea     (a0,d0.w),a0
                movea.l a0,a5
                tst.w   6(a5)
                blt.s   loc_DA8A2

loc_DA8F0:                              ; CODE XREF: RunUpdate_ToxicCaves+197E↑j
                move.w  ($FF005E).l,d0
                cmp.w   6(a5),d0
                blt.w   loc_DA86E

loc_DA8FE:                              ; CODE XREF: RunUpdate_ToxicCaves+1948↑j
                                        ; RunUpdate_ToxicCaves+195E↑j ...
                moveq   #1,d0

loc_DA900:                              ; CODE XREF: RunUpdate_ToxicCaves+194E↑j
                tst.l   d0
                beq.s   loc_DA910
                move.l  a4,-(sp)
                move.l  a2,-(sp)
                jsr     ToxicCaves_UpdateMinecart(pc)
                nop
                addq.l  #8,sp

loc_DA910:                              ; CODE XREF: RunUpdate_ToxicCaves+19E0↑j
                move.w  ($FF005E).l,8(a3)
                move.w  ($FF0062).l,$A(a3)
                movea.l (a4),a0
                tst.b   $2F(a0)
                bne.s   loc_DA932
                move.w  $A(a3),d0
                addi.w  #-$20,d0
                bra.s   loc_DA93A
; ---------------------------------------------------------------------------

loc_DA932:                              ; CODE XREF: RunUpdate_ToxicCaves+1A04↑j
                move.w  $A(a3),d0
                addi.w  #-$C,d0

loc_DA93A:                              ; CODE XREF: RunUpdate_ToxicCaves+1A0E↑j
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                cmpi.w  #$3AF,$A(a3)
                blt.w   loc_DA9EE
                cmpi.w  #$3B2,$A(a3)
                bge.w   loc_DA9EE
                cmpi.b  #6,9(a2)
                bge.s   loc_DA97E
                tst.b   ($FF7FA2).l
                bne.w   loc_DA9EE
                move.b  #$E,9(a2)
                clr.w   ($FF0072).l
                bra.s   loc_DA994
; ---------------------------------------------------------------------------

loc_DA97E:                              ; CODE XREF: RunUpdate_ToxicCaves+1A42↑j
                tst.b   ($FF7F80).l
                bne.s   loc_DA9EE
                move.b  #$F,9(a2)
                move.w  #$8000,($FF0072).l

loc_DA994:                              ; CODE XREF: RunUpdate_ToxicCaves+1A5A↑j
                move.w  #$3B1,$A(a3)
                move.w  $A(a3),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     (2).w
                pea     (off_8).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     (off_18).w
                jsr     SetPlayerAnimation
                lea     $1C(sp),sp
                movea.l $3A(a3),a0
                andi.w  #$FFFB,6(a0)
                movea.l (a4),a0
                movea.l $3A(a0),a0
                andi.w  #$FFFB,6(a0)
                andi.b  #$DF,$C(a4)

loc_DA9EE:                              ; CODE XREF: RunUpdate_ToxicCaves+1A2E↑j
                                        ; RunUpdate_ToxicCaves+1A38↑j ...
                move.w  ($FF0072).l,d0
                move.l  d0,-(sp)
                jsr     Math_cos
                addq.l  #4,sp
                move.l  d0,-(sp)
                move.l  ($FF006E).l,-(sp)
                jsr     Math_FixedMul32x16
                move.l  d0,($FF0066).l
                move.w  ($FF0072).l,d0
                move.l  d0,-(sp)
                jsr     Math_sin
                addq.l  #4,sp
                move.l  d0,-(sp)
                move.l  ($FF006E).l,-(sp)
                jsr     Math_FixedMul32x16
                lea     $10(sp),sp
                move.l  d0,($FF006A).l
                move.l  ($FF0066).l,d0
                add.l   d0,($FF005E).l
                move.l  ($FF006A).l,d0
                add.l   d0,($FF0062).l
                cmpi.b  #4,$B(a2)
                bne.s   loc_DAA94
                movea.l ($FF0074).l,a0
                movea.l (a0),a0
                tst.b   $2F(a0)
                bne.s   loc_DAAE0
                subq.b  #1,$A(a2)
                move.l  a4,-(sp)
                move.l  a2,-(sp)
                jsr     ToxicCaves_UpdateMinecart(pc)
                nop
                clr.b   $B(a2)
                move.l  #$8000,($FF006E).l
                pea     ($4B).w
                jsr     GEMS_StartSound
                lea     $C(sp),sp
                bra.s   loc_DAAE0
; ---------------------------------------------------------------------------

loc_DAA94:                              ; CODE XREF: RunUpdate_ToxicCaves+1B36↑j
                move.b  1(a5),d0
                btst    #7,d0
                beq.s   loc_DAAC0
                subi.l  #$480,($FF006E).l
                cmpi.l  #$8000,($FF006E).l
                bgt.s   loc_DAAE0
                move.l  #$8000,($FF006E).l
                bra.s   loc_DAAE0
; ---------------------------------------------------------------------------

loc_DAAC0:                              ; CODE XREF: RunUpdate_ToxicCaves+1B7A↑j
                addi.l  #$2000,($FF006E).l
                if REGION_EU_CODE
                cmpi.l  #$60000,($FF006E).l
                else
                cmpi.l  #dword_60000,($FF006E).l
                endc
                blt.s   loc_DAAE0
                if REGION_EU_CODE
                move.l  #$60000,($FF006E).l
                else
                move.l  #dword_60000,($FF006E).l
                endc

loc_DAAE0:                              ; CODE XREF: RunUpdate_ToxicCaves+1B44↑j
                                        ; RunUpdate_ToxicCaves+1B70↑j ...
                tst.w   ($FF0078).l
                beq.s   loc_DAB18
                subq.w  #1,($FF0078).l
                movea.l ($FF0074).l,a0
                movea.l (a0),a0
                tst.b   $2F(a0)
                beq.s   loc_DAB18
                pea     (off_4).w
                pea     (off_24).w
                jsr     SetPlayerAnimation
                pea     ($2D).w
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp

loc_DAB18:                              ; CODE XREF: RunUpdate_ToxicCaves+1BC4↑j
                                        ; RunUpdate_ToxicCaves+1BD8↑j
                cmpi.b  #$37,$A(a2) ; '7'
                bne.s   loc_DAB84
                cmpi.b  #6,9(a2)
                bge.s   loc_DAB3A
                movea.l #$FF8154,a5
                cmpi.w  #$228,8(a3)
                blt.s   loc_DAB48

loc_DAB36:                              ; CODE XREF: RunUpdate_ToxicCaves+1C24↓j
                moveq   #0,d3
                bra.s   loc_DAB4A
; ---------------------------------------------------------------------------

loc_DAB3A:                              ; CODE XREF: RunUpdate_ToxicCaves+1C04↑j
                movea.l #$FF8176,a5
                cmpi.w  #$2D8,8(a3)
                ble.s   loc_DAB36

loc_DAB48:                              ; CODE XREF: RunUpdate_ToxicCaves+1C12↑j
                moveq   #1,d3

loc_DAB4A:                              ; CODE XREF: RunUpdate_ToxicCaves+1C16↑j
                tst.b   8(a5)
                bne.s   loc_DAB84
                tst.w   d3
                beq.s   loc_DAB84
                move.b  #1,8(a5)
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $14(a5),d0
                move.l  d0,-(sp)
                move.w  $12(a5),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                if REGION_EU_CODE
                pea     ($6A).w
                else
                pea     ($35).w
                endc
                jsr     GEMS_StartSound
                lea     $18(sp),sp

loc_DAB84:                              ; CODE XREF: RunUpdate_ToxicCaves+1BFC↑j
                                        ; RunUpdate_ToxicCaves+1C2C↑j ...
                cmpi.b  #$38,$A(a2) ; '8'
                bne.w   loc_DB222
                cmpi.b  #6,9(a2)
                bge.s   loc_DABAA
                cmpi.w  #$1DC,8(a3)
                bge.w   loc_DB222

loc_DABA0:                              ; CODE XREF: RunUpdate_ToxicCaves+1C92↓j
                move.b  #8,9(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DABAA:                              ; CODE XREF: RunUpdate_ToxicCaves+1C72↑j
                cmpi.w  #$320,8(a3)
                ble.w   loc_DB222
                bra.s   loc_DABA0
; ---------------------------------------------------------------------------

loc_DABB6:                              ; DATA XREF: RunUpdate_ToxicCaves+17D6↑o
                pea     (2).w
                pea     ($17).w
                jsr     SetPlayerAnimation
                pea     (2).w
                pea     ($1B).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                cmpi.w  #$1DC,8(a3)
                bge.s   loc_DABE4
                move.w  #$11E,8(a3)
                bra.s   loc_DABEA
; ---------------------------------------------------------------------------

loc_DABE4:                              ; CODE XREF: RunUpdate_ToxicCaves+1CB8↑j
                move.w  #$3E2,8(a3)

loc_DABEA:                              ; CODE XREF: RunUpdate_ToxicCaves+1CC0↑j
                move.w  #$5F0,$A(a3)
                move.b  #6,$C(a4)
                move.w  $A(a3),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                pea     ($32).w
                pea     (off_70).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $28(sp),sp
                move.b  #9,9(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DAC2C:                              ; DATA XREF: RunUpdate_ToxicCaves+17D8↑o
                tst.w   (s_camera_move_timer_remaining).l
                bne.w   loc_DB222
                move.b  #2,$C(a4)
                pea     (2).w
                pea     (off_18).w
                jsr     SetPlayerAnimation
                pea     (2).w
                pea     (off_8).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                cmpi.w  #$1DC,8(a3)
                bge.s   loc_DAC78
                movea.l #$FF8198,a5
                move.w  #$8000,($FF0072).l
                move.b  #$A,9(a2)
                bra.s   loc_DAC8A
; ---------------------------------------------------------------------------

loc_DAC78:                              ; CODE XREF: RunUpdate_ToxicCaves+1D3E↑j
                movea.l #$FF81BA,a5
                clr.w   ($FF0072).l
                move.b  #$B,9(a2)

loc_DAC8A:                              ; CODE XREF: RunUpdate_ToxicCaves+1D54↑j
                move.b  #1,8(a5)
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $14(a5),d0
                move.l  d0,-(sp)
                move.w  $12(a5),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                lea     $28(sp),sp
                move.l  #$8000,($FF006E).l
                move.w  8(a3),($FF005E).l
                move.w  $A(a3),($FF0062).l
                clr.b   $A(a2)

loc_DACCE:                              ; CODE XREF: RunUpdate_ToxicCaves+20B6↓j
                pea     ($6A).w
                bra.w   loc_DA01C
; ---------------------------------------------------------------------------

loc_DACD6:                              ; DATA XREF: RunUpdate_ToxicCaves+17DC↑o
                move.b  $A(a2),d0
                ext.w   d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                add.w   d0,d0
                movea.l #word_C026A,a0
                lea     (a0,d0.w),a0
                movea.l a0,a5
                tst.w   6(a5)
                bge.s   loc_DAD0E

loc_DACF6:                              ; CODE XREF: RunUpdate_ToxicCaves+1E18↓j
                move.w  ($FF0062).l,d0
                ext.l   d0
                move.w  6(a5),d1
                ext.l   d1
                neg.l   d1
                cmp.l   d1,d0
                bge.s   loc_DAD48

loc_DAD0A:                              ; CODE XREF: RunUpdate_ToxicCaves+1DF6↓j
                                        ; RunUpdate_ToxicCaves+1E24↓j
                moveq   #0,d0
                bra.s   loc_DAD4A
; ---------------------------------------------------------------------------

loc_DAD0E:                              ; CODE XREF: RunUpdate_ToxicCaves+1DD2↑j
                move.w  ($FF005E).l,d0
                cmp.w   6(a5),d0
                blt.s   loc_DAD0A
                bra.s   loc_DAD48
; ---------------------------------------------------------------------------

loc_DAD1C:                              ; DATA XREF: RunUpdate_ToxicCaves+17DA↑o
                move.b  $A(a2),d0
                ext.w   d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                add.w   d0,d0
                movea.l #unk_C0238,a0
                lea     (a0,d0.w),a0
                movea.l a0,a5
                tst.w   6(a5)
                blt.s   loc_DACF6
                move.w  ($FF005E).l,d0
                cmp.w   6(a5),d0
                bgt.s   loc_DAD0A

loc_DAD48:                              ; CODE XREF: RunUpdate_ToxicCaves+1DE6↑j
                                        ; RunUpdate_ToxicCaves+1DF8↑j
                moveq   #1,d0

loc_DAD4A:                              ; CODE XREF: RunUpdate_ToxicCaves+1DEA↑j
                tst.l   d0
                beq.s   loc_DAD5A
                move.l  a4,-(sp)
                move.l  a2,-(sp)
                jsr     sub_DB4A0(pc)
                nop
                addq.l  #8,sp

loc_DAD5A:                              ; CODE XREF: RunUpdate_ToxicCaves+1E2A↑j
                cmpi.b  #4,$A(a2)
                bne.s   loc_DAD7E
                cmpi.w  #$280,($FF005E).l
                bge.s   loc_DAD76
                move.w  #$B8,($FF005E).l
                bra.s   loc_DAD7E
; ---------------------------------------------------------------------------

loc_DAD76:                              ; CODE XREF: RunUpdate_ToxicCaves+1E48↑j
                move.w  #$448,($FF005E).l

loc_DAD7E:                              ; CODE XREF: RunUpdate_ToxicCaves+1E3E↑j
                                        ; RunUpdate_ToxicCaves+1E52↑j
                move.w  ($FF005E).l,8(a3)
                move.w  ($FF0062).l,$A(a3)
                move.w  $A(a3),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                move.w  ($FF0072).l,d0
                move.l  d0,-(sp)
                jsr     Math_cos
                addq.l  #4,sp
                move.l  d0,-(sp)
                move.l  ($FF006E).l,-(sp)
                jsr     Math_FixedMul32x16
                move.l  d0,($FF0066).l
                move.w  ($FF0072).l,d0
                move.l  d0,-(sp)
                jsr     Math_sin
                addq.l  #4,sp
                move.l  d0,-(sp)
                move.l  ($FF006E).l,-(sp)
                jsr     Math_FixedMul32x16
                lea     $18(sp),sp
                move.l  d0,($FF006A).l
                move.l  ($FF0066).l,d0
                add.l   d0,($FF005E).l
                move.l  ($FF006A).l,d0
                add.l   d0,($FF0062).l
                addi.l  #$2000,($FF006E).l
                if REGION_EU_CODE
                cmpi.l  #$60000,($FF006E).l
                else
                cmpi.l  #dword_60000,($FF006E).l
                endc
                blt.s   loc_DAE28
                if REGION_EU_CODE
                move.l  #$60000,($FF006E).l
                else
                move.l  #dword_60000,($FF006E).l
                endc

loc_DAE28:                              ; CODE XREF: RunUpdate_ToxicCaves+1EFA↑j
                cmpi.b  #5,$A(a2)
                bne.w   loc_DB222
                move.b  #$C,9(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DAE3C:                              ; DATA XREF: RunUpdate_ToxicCaves+17DE↑o
                jsr     Player_UpdateFacingFlag
                movea.l (a4),a0
                movea.l $3A(a0),a0
                andi.w  #$FFFB,6(a0)
                if REGION_EU_CODE
                move.l  #$A0000,$22(a4)
                else
                move.l  #byte_A0000,$22(a4)
                endc
                move.b  #$D,9(a2)
                clr.w   $C(a2)
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $A(a3),d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                pea     ($4B).w
                jsr     GEMS_StopSong
                lea     $18(sp),sp
                pea     ($4E).w
                bra.w   loc_DA01C
; ---------------------------------------------------------------------------

loc_DAE92:                              ; DATA XREF: RunUpdate_ToxicCaves+17E0↑o
                cmpi.w  #$280,8(a3)
                bge.s   loc_DAEB0
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,8(a3)
                bra.s   loc_DAEC4
; ---------------------------------------------------------------------------

loc_DAEB0:                              ; CODE XREF: RunUpdate_ToxicCaves+1F76↑j
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve1_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                sub.w   d0,8(a3)

loc_DAEC4:                              ; CODE XREF: RunUpdate_ToxicCaves+1F8C↑j
                move.w  $C(a2),d0
                movea.l #rom_animation_lerp_curve2_question,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                add.w   d0,$A(a3)
                addq.w  #1,$C(a2)
                cmpi.w  #$64,$C(a2) ; 'd'
                blt.w   loc_DB222
                move.b  #$FF,9(a2)
                bra.w   loc_DA22C
; ---------------------------------------------------------------------------

loc_DAEF0:                              ; DATA XREF: RunUpdate_ToxicCaves+17E2↑o
                addq.w  #4,8(a3)
                move.w  $A(a3),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                cmpi.w  #$34F,8(a3)
                blt.w   loc_DB222
                move.b  #$10,9(a2)
                move.l  #unk_40000,$1E(a4)

loc_DAF24:                              ; CODE XREF: RunUpdate_ToxicCaves+205C↓j
                pea     (2).w
                pea     (9).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                pea     (2).w
                pea     ($19).w
                jsr     SetPlayerAnimation
                bra.w   loc_DA058
; ---------------------------------------------------------------------------

loc_DAF4A:                              ; DATA XREF: RunUpdate_ToxicCaves+17E4↑o
                subq.w  #4,8(a3)
                move.w  $A(a3),d0
                addi.w  #-$C,d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                jsr     SetPlayerPosition
                addq.l  #8,sp
                cmpi.w  #$1B0,8(a3)
                bgt.w   loc_DB222
                move.b  #$10,9(a2)
                move.l  #$FFFC0000,$1E(a4)
                bra.s   loc_DAF24
; ---------------------------------------------------------------------------

loc_DAF80:                              ; DATA XREF: RunUpdate_ToxicCaves+17E6↑o
                jsr     Player_UpdateFacingFlag
                movea.l (a4),a0
                movea.l $3A(a0),a0
                andi.w  #$FFFB,6(a0)
                move.b  #1,($FF7840).l
                move.b  #$D,9(a2)
                clr.w   $C(a2)
                clr.l   -(sp)
                clr.l   -(sp)
                move.w  $A(a3),d0
                move.l  d0,-(sp)
                move.w  8(a3),d0
                move.l  d0,-(sp)
                pea     (off_C0D90).l
                jsr     AnimObj_InitialiseInstance
                pea     ($43).w
                jsr     Level_TriggerOSDMessage
                pea     ($4B).w
                jsr     GEMS_StopSong
                lea     $1C(sp),sp
                bra.w   loc_DACCE
; ---------------------------------------------------------------------------

loc_DAFDC:                              ; DATA XREF: RunUpdate_ToxicCaves+8E↑o
                tst.b   9(a2)
                beq.w   loc_DB222
                move.b  9(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_DB004
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_DB05E
                moveq   #3,d1
                cmp.w   d1,d0
                beq.w   loc_DB0DA
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DB004:                              ; CODE XREF: RunUpdate_ToxicCaves+20CE↑j
                cmpi.b  #1,$2F(a3)
                bne.w   loc_DB222
                pea     (2).w
                pea     ($2D).w
                jsr     SetPlayerAnimation
                clr.l   -(sp)
                pea     (off_48).w
                pea     (off_48).w
                move.w  $14(a2),d0
                move.l  d0,-(sp)
                move.w  $12(a2),d0
                move.l  d0,-(sp)
                pea     (rom_obj_ToxicCaves_MudLauncher).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                move.b  #2,9(a2)
                pea     ($33).w
                jsr     Level_TriggerOSDMessage
                lea     $28(sp),sp
                clr.w   (s_current_level_camera_min_x).l
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DB05E:                              ; CODE XREF: RunUpdate_ToxicCaves+20D4↑j
                tst.l   4(a2)
                beq.w   loc_DB222
                movea.l 4(a2),a0
                cmpi.b  #1,$31(a0)
                bne.w   loc_DB222
                move.b  #$A,$D(a4)
                move.b  #$10,$C(a4)
                pea     (off_14).w
                pea     (off_C).w
                jsr     SetPlayerAnimation
                pea     (unk_4000).w
                cmpa.l  #$FF896E,a2
                bne.s   loc_DB0A0
                move.w  #$C8,d0
                bra.s   loc_DB0A4
; ---------------------------------------------------------------------------

loc_DB0A0:                              ; CODE XREF: RunUpdate_ToxicCaves+2176↑j
                move.w  #$1E0,d0

loc_DB0A4:                              ; CODE XREF: RunUpdate_ToxicCaves+217C↑j
                move.l  d0,-(sp)
                jsr     Player_LaunchVertically
                lea     $10(sp),sp
                move.w  #$1E,(s_global_timer_countdown).l
                move.b  #3,9(a2)
                cmpa.l  #$FF896E,a2
                beq.s   loc_DB0D0
                move.w  #$64,$C(a2) ; 'd'
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DB0D0:                              ; CODE XREF: RunUpdate_ToxicCaves+21A2↑j
                move.w  #$3C,$C(a2) ; '<'
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DB0DA:                              ; CODE XREF: RunUpdate_ToxicCaves+20DA↑j
                subq.w  #1,$C(a2)
                bgt.w   loc_DB222
                pea     (2).w
                pea     (6).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                move.b  #1,8(a2)
                clr.b   9(a2)
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DB104:                              ; DATA XREF: RunUpdate_ToxicCaves+74↑o
                tst.b   8(a2)
                beq.w   loc_DB222
                tst.l   4(a2)
                bne.s   loc_DB11C
                cmpi.b  #2,8(a2)
                ble.w   loc_DB1A4

loc_DB11C:                              ; CODE XREF: RunUpdate_ToxicCaves+21EE↑j
                move.b  8(a2),d0
                ext.w   d0
                ext.l   d0
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_DB134
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_DB168
                bra.w   loc_DB222
; ---------------------------------------------------------------------------

loc_DB134:                              ; CODE XREF: RunUpdate_ToxicCaves+2206↑j
                movea.l 4(a2),a0
                cmpi.b  #1,$2F(a0)
                bne.w   loc_DB222
                pea     (2).w
                clr.l   -(sp)
                move.l  4(a2),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     ($17).w
                jsr     SetPlayerAnimation
                lea     $14(sp),sp
                bra.w   loc_D9022
; ---------------------------------------------------------------------------

loc_DB168:                              ; CODE XREF: RunUpdate_ToxicCaves+220C↑j
                movea.l 4(a2),a0
                cmpi.b  #2,$2F(a0)
                bne.w   loc_DB222
                tst.b   9(a2)
                beq.s   loc_DB186
                tst.b   ($FF7840).l
                beq.w   loc_D9390

loc_DB186:                              ; CODE XREF: RunUpdate_ToxicCaves+2258↑j
                jsr     Player_UpdateFacingFlag
                move.b  #3,8(a2)
                movea.l 4(a2),a0
                move.b  #1,$30(a0)
                clr.b   ($FF7840).l
                bra.s   loc_DB222
; ---------------------------------------------------------------------------

loc_DB1A4:                              ; CODE XREF: RunUpdate_ToxicCaves+21F6↑j
                jsr     Player_UpdateFacingFlag
                bra.w   loc_D936E
; ---------------------------------------------------------------------------

loc_DB1AE:                              ; DATA XREF: RunUpdate_ToxicCaves:off_D8F88↑o
                tst.w   $10(a2)
                beq.s   loc_DB1BA
                tst.b   8(a2)
                beq.s   loc_DB222

loc_DB1BA:                              ; CODE XREF: RunUpdate_ToxicCaves+2290↑j
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                beq.s   loc_DB1CC
                move.w  #$3000,d2
                moveq   #$30,d3 ; '0'
                bra.s   loc_DB1D2
; ---------------------------------------------------------------------------

loc_DB1CC:                              ; CODE XREF: RunUpdate_ToxicCaves+22A0↑j
                move.w  #$6000,d2
                moveq   #$60,d3 ; '`'

loc_DB1D2:                              ; CODE XREF: RunUpdate_ToxicCaves+22A8↑j
                moveq   #0,d0
                move.w  (s_gamepad_input).l,d0
                move.w  d2,d1
                ext.l   d1
                and.l   d1,d0
                beq.s   loc_DB1F6
                pea     (2).w           ; Number of ticker per animation frame (flipper) when activating
                pea     (2).w
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_DB1F6:                              ; CODE XREF: RunUpdate_ToxicCaves+22BE↑j
                cmpi.b  #2,$2E(a3)
                bne.s   loc_DB222
                moveq   #0,d0
                move.w  (s_gamepad_input).l,d0
                move.w  d3,d1
                ext.l   d1
                and.l   d1,d0
                bne.s   loc_DB222
                pea     (2).w
                pea     (3).w

loc_DB216:                              ; CODE XREF: RunUpdate_ToxicCaves+1312↑j
                move.l  a3,-(sp)
                jsr     AnimObj_PlayAnimation

loc_DB21E:                              ; CODE XREF: RunUpdate_ToxicCaves+6BE↑j
                lea     $C(sp),sp

loc_DB222:                              ; CODE XREF: RunUpdate_ToxicCaves+58↑j
                                        ; RunUpdate_ToxicCaves+BA↑j ...
                if OPT_TC_OBJECT_LOOP
                if OPT_OBJECT_ADDRESSES
                addq.l  #4,d4                           ; the next entry
                else
                addq.l  #2,d4                           ; the next entry
                endc
loc_DB224:
                cmp.l   (sp),d4                         ; the end of the list (pushed at the start)
                blt.w   loc_D8F48
                addq.l  #4,sp
                nop
                else
                addq.w  #1,d4

loc_DB224:                              ; CODE XREF: RunUpdate_ToxicCaves+22↑j
                cmp.w   (s_level_num_game_objs_to_update).l,d4
                blt.w   loc_D8F48
                endc
                movem.l (sp)+,d2-d4/a2-a5
                rts
; End of function RunUpdate_ToxicCaves


; =============== S U B R O U T I N E =======================================


ToxicCaves_UpdateMinecart:                              ; CODE XREF: RunUpdate_ToxicCaves+19E6↑p
                                        ; RunUpdate_ToxicCaves+1B4E↑p

arg_0           =  4
arg_4           =  8

                movem.l a2-a5,-(sp)
                movea.l $10+arg_0(sp),a2
                movea.l $10+arg_4(sp),a5
                movea.l (a2),a4
                addq.b  #1,$A(a2)
                cmpi.b  #$1C,$A(a2)
                bne.s   loc_DB256
                move.b  #5,$A(a2)
                bra.s   loc_DB270
; ---------------------------------------------------------------------------

loc_DB256:                              ; CODE XREF: ToxicCaves_UpdateMinecart+18↑j
                cmpi.b  #$37,$A(a2) ; '7'
                bne.s   loc_DB266
                move.b  #$20,$A(a2) ; ' '
                bra.s   loc_DB270
; ---------------------------------------------------------------------------

loc_DB266:                              ; CODE XREF: ToxicCaves_UpdateMinecart+28↑j
                cmpi.b  #$39,$A(a2) ; '9'
                beq.w   loc_DB49A

loc_DB270:                              ; CODE XREF: ToxicCaves_UpdateMinecart+20↑j
                                        ; ToxicCaves_UpdateMinecart+30↑j
                cmpi.b  #$1D,$A(a2)
                bne.s   loc_DB27C
                clr.b   $B(a2)

loc_DB27C:                              ; CODE XREF: ToxicCaves_UpdateMinecart+42↑j
                movea.l ($FF0074).l,a0
                movea.l (a0),a0
                tst.b   $2F(a0)
                bne.s   loc_DB2E6
                cmpi.b  #8,$A(a2)
                bne.s   loc_DB2A4
                move.b  #$1C,$A(a2)

loc_DB298:                              ; CODE XREF: ToxicCaves_UpdateMinecart+7E↓j
                move.w  #$A,($FF0078).l
                bra.w   loc_DB39C
; ---------------------------------------------------------------------------

loc_DB2A4:                              ; CODE XREF: ToxicCaves_UpdateMinecart+5C↑j
                cmpi.b  #$23,$A(a2) ; '#'
                bne.s   loc_DB2B4
                move.b  #$37,$A(a2) ; '7'
                bra.s   loc_DB298
; ---------------------------------------------------------------------------

loc_DB2B4:                              ; CODE XREF: ToxicCaves_UpdateMinecart+76↑j
                cmpi.b  #$14,$A(a2)
                bne.s   loc_DB2D4
                move.b  #$1C,$A(a2)

loc_DB2C2:                              ; CODE XREF: ToxicCaves_UpdateMinecart+B0↓j
                move.w  #$A,($FF0078).l
                moveq   #4,d0
                eor.b   d0,9(a2)
                bra.w   loc_DB39C
; ---------------------------------------------------------------------------

loc_DB2D4:                              ; CODE XREF: ToxicCaves_UpdateMinecart+86↑j
                cmpi.b  #$2F,$A(a2) ; '/'
                bne.w   loc_DB39C
                move.b  #$37,$A(a2) ; '7'
                bra.s   loc_DB2C2
; ---------------------------------------------------------------------------

loc_DB2E6:                              ; CODE XREF: ToxicCaves_UpdateMinecart+54↑j
                cmpi.b  #8,$A(a2)
                beq.s   loc_DB2F8
                cmpi.b  #$23,$A(a2) ; '#'
                bne.w   loc_DB39C

loc_DB2F8:                              ; CODE XREF: ToxicCaves_UpdateMinecart+B8↑j
                cmpi.b  #2,$B(a2)
                bgt.s   loc_DB30C
                pea     (off_2C).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_DB30C:                              ; CODE XREF: ToxicCaves_UpdateMinecart+CA↑j
                addq.b  #1,$B(a2)
                cmpi.b  #4,$B(a2)
                blt.w   loc_DB39C
                move.b  #4,$B(a2)
                clr.l   ($FF006E).l
                clr.l   -(sp)
                pea     (off_10).w
                pea     (off_10).w
                movea.l ($FF0074).l,a0
                movea.l (a0),a0
                move.w  $A(a0),d0
                addi.w  #-$28,d0
                move.l  d0,-(sp)
                movea.l ($FF0074).l,a0
                movea.l (a0),a0
                move.w  8(a0),d0
                move.l  d0,-(sp)
                pea     (off_C0BA4).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                tst.l   4(a2)
                beq.s   loc_DB372
                movea.l 4(a2),a0
                movea.l $3A(a0),a0
                move.w  #$14,4(a0)

loc_DB372:                              ; CODE XREF: ToxicCaves_UpdateMinecart+12E↑j
                pea     (off_4).w
                pea     (off_24).w
                jsr     SetPlayerAnimation
                pea     ($2E).w
                jsr     Level_TriggerOSDMessage
                pea     ($4B).w
                jsr     GEMS_StopSong
                lea     $2C(sp),sp
                bra.w   loc_DB49A
; ---------------------------------------------------------------------------

loc_DB39C:                              ; CODE XREF: ToxicCaves_UpdateMinecart+6C↑j
                                        ; ToxicCaves_UpdateMinecart+9C↑j ...
                move.b  9(a2),d0
                ext.w   d0
                andi.w  #4,d0
                beq.s   loc_DB3BE
                move.b  $A(a2),d0
                ext.w   d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                add.w   d0,d0
                movea.l #unk_BFFFE,a0
                bra.s   loc_DB3D2
; ---------------------------------------------------------------------------

loc_DB3BE:                              ; CODE XREF: ToxicCaves_UpdateMinecart+172↑j
                move.b  $A(a2),d0
                ext.w   d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                add.w   d0,d0
                movea.l #unk_BFDC4,a0

loc_DB3D2:                              ; CODE XREF: ToxicCaves_UpdateMinecart+188↑j
                lea     (a0,d0.w),a0
                movea.l a0,a3
                pea     (2).w
                move.b  (a3),d0
                addq.b  #7,d0
                move.l  d0,-(sp)
                move.l  a4,-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                move.b  (a3),d0
                addi.b  #$17,d0
                move.l  d0,-(sp)
                jsr     SetPlayerAnimation
                lea     $14(sp),sp
                move.w  8(a3),($FF0072).l
                move.b  1(a3),d0
                andi.b  #$7F,d0
                move.b  d0,9(a2)
                move.b  4(a3),d0
                ext.w   d0
                add.w   d0,($FF005E).l
                move.b  5(a3),d0
                ext.w   d0
                add.w   d0,($FF0062).l
                tst.b   2(a3)
                beq.s   loc_DB44A
                movea.l $3A(a4),a0
                ori.w   #4,6(a0)
                movea.l (a5),a0
                movea.l $3A(a0),a0
                ori.w   #4,6(a0)
                bra.s   loc_DB460
; ---------------------------------------------------------------------------

loc_DB44A:                              ; CODE XREF: ToxicCaves_UpdateMinecart+1FC↑j
                movea.l $3A(a4),a0
                andi.w  #$FFFB,6(a0)
                movea.l (a5),a0
                movea.l $3A(a0),a0
                andi.w  #$FFFB,6(a0)

loc_DB460:                              ; CODE XREF: ToxicCaves_UpdateMinecart+214↑j
                tst.b   3(a3)
                beq.s   loc_DB476
                ori.w   #$4080,$22(a4)
                movea.l (a5),a0
                ori.w   #$4080,$22(a0)
                bra.s   loc_DB492
; ---------------------------------------------------------------------------

loc_DB476:                              ; CODE XREF: ToxicCaves_UpdateMinecart+230↑j
                andi.w  #$BFFF,$22(a4)
                ori.w   #$80,$22(a4)
                movea.l (a5),a0
                andi.w  #$BFFF,$22(a0)
                movea.l (a5),a0
                ori.w   #$80,$22(a0)

loc_DB492:                              ; CODE XREF: ToxicCaves_UpdateMinecart+240↑j
                movea.l (a5),a0
                move.b  #1,$2F(a0)

loc_DB49A:                              ; CODE XREF: ToxicCaves_UpdateMinecart+38↑j
                                        ; ToxicCaves_UpdateMinecart+164↑j
                movem.l (sp)+,a2-a5
                rts
; End of function ToxicCaves_UpdateMinecart


; =============== S U B R O U T I N E =======================================


sub_DB4A0:                              ; CODE XREF: RunUpdate_ToxicCaves+1E30↑p

arg_0           =  4
arg_4           =  8

                movem.l a2-a5,-(sp)
                movea.l $10+arg_0(sp),a3
                movea.l $10+arg_4(sp),a5
                movea.l (a3),a4
                addq.b  #1,$A(a3)
                cmpi.b  #5,$A(a3)
                bge.w   loc_DB5B2
                move.b  9(a3),d0
                ext.w   d0
                andi.w  #1,d0
                beq.s   loc_DB4DE
                move.b  $A(a3),d0
                ext.w   d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                add.w   d0,d0
                movea.l #word_C026A,a0
                bra.s   loc_DB4F2
; ---------------------------------------------------------------------------

loc_DB4DE:                              ; CODE XREF: sub_DB4A0+26↑j
                move.b  $A(a3),d0
                ext.w   d0
                move.w  d0,d1
                lsl.w   #2,d0
                add.w   d1,d0
                add.w   d0,d0
                movea.l #unk_C0238,a0

loc_DB4F2:                              ; CODE XREF: sub_DB4A0+3C↑j
                lea     (a0,d0.w),a0
                movea.l a0,a2
                pea     (2).w
                move.b  (a2),d0
                addq.b  #7,d0
                move.l  d0,-(sp)
                move.l  a4,-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                move.b  (a2),d0
                addi.b  #$17,d0
                move.l  d0,-(sp)
                jsr     SetPlayerAnimation
                lea     $14(sp),sp
                move.w  8(a2),($FF0072).l
                move.b  1(a2),d0
                andi.b  #$7F,d0
                move.b  d0,9(a3)
                move.b  4(a2),d0
                ext.w   d0
                add.w   d0,($FF005E).l
                move.b  5(a2),d0
                ext.w   d0
                add.w   d0,($FF0062).l
                tst.b   2(a2)
                beq.s   loc_DB56A
                movea.l $3A(a4),a0
                ori.w   #4,6(a0)
                movea.l (a5),a0
                movea.l $3A(a0),a0
                ori.w   #4,6(a0)
                bra.s   loc_DB580
; ---------------------------------------------------------------------------

loc_DB56A:                              ; CODE XREF: sub_DB4A0+B0↑j
                movea.l $3A(a4),a0
                andi.w  #$FFFB,6(a0)
                movea.l (a5),a0
                movea.l $3A(a0),a0
                andi.w  #$FFFB,6(a0)

loc_DB580:                              ; CODE XREF: sub_DB4A0+C8↑j
                tst.b   3(a2)
                beq.s   loc_DB596
                ori.w   #$4080,$22(a4)
                movea.l (a5),a0
                ori.w   #$4080,$22(a0)
                bra.s   loc_DB5B2
; ---------------------------------------------------------------------------

loc_DB596:                              ; CODE XREF: sub_DB4A0+E4↑j
                andi.w  #$BFFF,$22(a4)
                ori.w   #$80,$22(a4)
                movea.l (a5),a0
                andi.w  #$BFFF,$22(a0)
                movea.l (a5),a0
                ori.w   #$80,$22(a0)

loc_DB5B2:                              ; CODE XREF: sub_DB4A0+18↑j
                                        ; sub_DB4A0+F4↑j
                movem.l (sp)+,a2-a5
                rts
; End of function sub_DB4A0
