; ---------------------------------------------------------------------------
; Lava Powerhouse: RunCollisionAndLogic_LavaPowerhouse, sub_E482A, LavaPowerhouse_ActivateHipAndHop_Question, LavaPowerhouse_SteamArena_CluckUpdate ...
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


RunCollisionAndLogic_LavaPowerhouse:                              ; CODE XREF: RunCurrentLevelUpdate+76↑p
                movem.l d2-d3/a2-a5,-(sp)
                movea.l #$FF3FFC,a5
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a4
                cmpi.w  #$220,(s_camera_y_pos).l
                bgt.s   loc_E31B2
                tst.b   ($FF7845).l
                bne.s   loc_E31A8
                pea     (5).w
                pea     (1).w
                jsr     VDP_Palette_LoadIntoSlot
                pea     (off_4).w
                pea     (3).w
                jsr     VDP_Palette_LoadIntoSlot
                lea     $10(sp),sp

loc_E31A8:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+36↑j
                move.b  #1,($FF7845).l
                bra.s   loc_E31E0
; ---------------------------------------------------------------------------

loc_E31B2:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+2E↑j
                tst.b   ($FF7845).l
                beq.s   loc_E31DA
                pea     (1).w
                pea     (1).w
                jsr     VDP_Palette_LoadIntoSlot
                pea     (3).w
                pea     (3).w
                jsr     VDP_Palette_LoadIntoSlot
                lea     $10(sp),sp

loc_E31DA:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+68↑j
                clr.b   ($FF7845).l

loc_E31E0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+60↑j
                cmpi.w  #$26C,$28(a4)
                bge.s   loc_E320C
                move.b  #6,(s_lava_powerhouse_level_mode).l
                cmpi.b  #6,(s_player_previous_lava_powerhouse_level_mode).l
                beq.w   loc_E328E
                pea     (off_4).w
                jsr     GEMS_PlayAudio
                addq.l  #4,sp
                bra.w   loc_E328E
; ---------------------------------------------------------------------------

loc_E320C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+96↑j
                cmpi.w  #$230,$26(a4)
                bge.s   loc_E322E
                cmpi.w  #$569,$28(a4)
                ble.s   loc_E3224
                clr.b   (s_lava_powerhouse_level_mode).l
                bra.s   loc_E328E
; ---------------------------------------------------------------------------

loc_E3224:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+CA↑j
                move.b  #2,(s_lava_powerhouse_level_mode).l
                bra.s   loc_E328E
; ---------------------------------------------------------------------------

loc_E322E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+C2↑j
                cmpi.w  #$3D0,$26(a4)
                ble.s   loc_E3252
                cmpi.w  #$569,$28(a4)
                ble.s   loc_E3248
                move.b  #1,(s_lava_powerhouse_level_mode).l
                bra.s   loc_E328E
; ---------------------------------------------------------------------------

loc_E3248:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+EC↑j
                move.b  #3,(s_lava_powerhouse_level_mode).l
                bra.s   loc_E328E
; ---------------------------------------------------------------------------

loc_E3252:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+E4↑j
                cmpi.w  #$32F,$28(a4)
                bge.s   loc_E326C
                cmpi.w  #$26C,$28(a4)
                blt.s   loc_E326C
                move.b  #5,(s_lava_powerhouse_level_mode).l
                bra.s   loc_E328E
; ---------------------------------------------------------------------------

loc_E326C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+108↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+110↑j
                cmpi.w  #$66F,$28(a4)
                bge.s   loc_E3286
                cmpi.w  #$5DF,$28(a4)
                ble.s   loc_E3286
                move.b  #4,(s_lava_powerhouse_level_mode).l
                bra.s   loc_E328E
; ---------------------------------------------------------------------------

loc_E3286:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+122↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+12A↑j
                move.b  #7,(s_lava_powerhouse_level_mode).l

loc_E328E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+A8↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+B8↑j ...
                tst.b   (s_lava_powerhouse_level_mode).l
                bne.s   loc_E32AC
                tst.b   (s_player_previous_lava_powerhouse_level_mode).l
                beq.s   loc_E32AC
                pea     ($FF7CD0).l
                jsr     LavaPowerhouse_ActivateHipAndHop_Question(pc)
                nop
                addq.l  #4,sp

loc_E32AC:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+144↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+14C↑j
                cmpi.b  #1,(s_lava_powerhouse_level_mode).l
                bne.s   loc_E32CE
                cmpi.b  #1,(s_player_previous_lava_powerhouse_level_mode).l
                beq.s   loc_E32CE
                pea     ($FF7CF2).l
                jsr     LavaPowerhouse_ActivateHipAndHop_Question(pc)
                nop
                addq.l  #4,sp

loc_E32CE:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+164↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+16E↑j
                cmpi.b  #2,(s_lava_powerhouse_level_mode).l
                bne.s   loc_E32F0
                cmpi.b  #2,(s_player_previous_lava_powerhouse_level_mode).l
                beq.s   loc_E32F0
                pea     ($FF7C8C).l
                jsr     LavaPowerhouse_ActivateHipAndHop_Question(pc)
                nop
                addq.l  #4,sp

loc_E32F0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+186↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+190↑j
                cmpi.b  #3,(s_lava_powerhouse_level_mode).l
                bne.s   loc_E3312
                cmpi.b  #3,(s_player_previous_lava_powerhouse_level_mode).l
                beq.s   loc_E3312
                pea     ($FF7CAE).l
                jsr     LavaPowerhouse_ActivateHipAndHop_Question(pc)
                nop
                addq.l  #4,sp

loc_E3312:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1A8↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+1B2↑j
                tst.b   ($FF8CC8).l
                bne.s   loc_E332A
                tst.b   ($FF8CA6).l
                bne.s   loc_E332A
                move.w  #$4B,($FF0286).l ; 'K'

loc_E332A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1C8↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+1D0↑j
                cmpi.b  #6,(s_lava_powerhouse_level_mode).l
                beq.s   loc_E334E
                cmpi.b  #6,(s_player_previous_lava_powerhouse_level_mode).l
                bne.s   loc_E334E
                move.w  (rom_level_data_music_id_array+2).l,d0
                move.l  d0,-(sp)
                jsr     GEMS_PlayAudio
                addq.l  #4,sp

loc_E334E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1E2↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+1EC↑j
                move.b  (s_lava_powerhouse_level_mode).l,(s_player_previous_lava_powerhouse_level_mode).l
                tst.b   (s_lava_powerhouse_level_mode).l
                bne.w   loc_E3876
                movea.l #$FF7AF4,a3
                cmpi.b  #1,9(a3)
                bne.s   loc_E33BA
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E3384:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+256↓j
                clr.b   8(a2)
                pea     (2).w
                pea     (off_14).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_E3384
                pea     ($FF94FC).l
                bsr.w   sub_E312A
                addq.l  #4,sp
                clr.b   9(a3)
                bra.s   loc_E33E4
; ---------------------------------------------------------------------------

loc_E33BA:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+21E↑j
                tst.b   9(a3)
                ble.s   loc_E33C6
                subq.b  #1,9(a3)
                bra.s   loc_E33E4
; ---------------------------------------------------------------------------

loc_E33C6:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+26E↑j
                tst.b   8(a3)
                beq.s   loc_E33E4
                tst.b   $2A(a3)
                beq.s   loc_E33E4
                tst.b   $4C(a3)
                beq.s   loc_E33E4
                tst.b   $6E(a3)
                beq.s   loc_E33E4
                move.b  #$1E,9(a3)

loc_E33E4:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+268↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+274↑j ...
                movea.l #$FF850C,a3
                clr.b   d2
                movea.l a5,a0
                moveq   #$40,d0 ; '@'
                adda.l  d0,a0
                movea.l a0,a2
                tst.b   (a0)
                beq.s   loc_E3416
                clr.b   (a2)
                tst.l   (a3)
                bne.s   loc_E3416
                pea     (off_C0D60).l
                move.l  a3,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                move.b  #1,8(a3)
                moveq   #1,d2

loc_E3416:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+2A6↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+2AC↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                tst.b   $42(a5)
                beq.s   loc_E3440
                clr.b   $42(a5)
                tst.l   (a3)
                bne.s   loc_E3440
                pea     (off_C0D60).l
                move.l  a3,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                move.b  #1,8(a3)
                moveq   #1,d2

loc_E3440:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+2CE↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+2D6↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                tst.b   $41(a5)
                beq.s   loc_E346A
                clr.b   $41(a5)
                tst.l   (a3)
                bne.s   loc_E346A
                pea     (off_C0D60).l
                move.l  a3,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                move.b  #1,8(a3)
                moveq   #1,d2

loc_E346A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+2F8↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+300↑j
                moveq   #$44,d0 ; 'D'
                suba.l  d0,a3
                tst.b   9(a3)
                beq.s   loc_E34B0
                subq.b  #1,9(a3)
                bne.s   loc_E34DC
                move.l  a3,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                clr.b   8(a3)
                move.l  a3,d0
                moveq   #$22,d1 ; '"'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                clr.b   $2A(a3)
                move.l  a3,d0
                moveq   #$44,d1 ; 'D'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                lea     $C(sp),sp
                clr.b   $4C(a3)
                bra.s   loc_E34DC
; ---------------------------------------------------------------------------

loc_E34B0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+322↑j
                tst.b   8(a3)
                beq.s   loc_E34DC
                tst.b   $2A(a3)
                beq.s   loc_E34DC
                tst.b   $4C(a3)
                beq.s   loc_E34DC
                move.b  #$3C,9(a3) ; '<'
                addq.b  #1,($FF10A4).l
                pea     (6).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                clr.b   d2

loc_E34DC:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+328↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+35E↑j ...
                tst.b   d2
                beq.s   loc_E34EC
                pea     (off_18).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E34EC:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+38E↑j
                tst.b   $44(a5)
                bne.s   loc_E34F8
                tst.b   $45(a5)
                beq.s   loc_E3544

loc_E34F8:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+3A0↑j
                tst.b   $44(a5)
                beq.s   loc_E350C
                move.w  #$44,($FF783E).l ; 'D'
                clr.b   $44(a5)
                bra.s   loc_E3518
; ---------------------------------------------------------------------------

loc_E350C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+3AC↑j
                move.w  #$45,($FF783E).l ; 'E'
                clr.b   $45(a5)

loc_E3518:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+3BA↑j
                move.w  #$C,(s_global_timer_used_in_level_update).l
                pea     (byte_1388).w
                jsr     AwardScore
                pea     ($39).w
                jsr     GEMS_StartSound
                pea     ($FF7C8C).l
                jsr     sub_E482A(pc)
                nop
                lea     $C(sp),sp

loc_E3544:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+3A6↑j
                movea.l #$FF8198,a3
                tst.b   $3E(a5)
                bne.s   loc_E3558
                tst.b   $3F(a5)
                beq.w   loc_E35E0

loc_E3558:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+3FE↑j
                tst.b   $3E(a5)
                beq.s   loc_E356C
                move.w  #$3E,($FF783E).l ; '>'
                clr.b   $3E(a5)
                bra.s   loc_E3578
; ---------------------------------------------------------------------------

loc_E356C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+40C↑j
                move.w  #$3F,($FF783E).l ; '?'
                clr.b   $3F(a5)

loc_E3578:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+41A↑j
                move.w  #$3C,(s_global_timer_used_in_level_update).l ; '<'
                pea     (off_C0D60).l
                move.b  ($FF0282).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                pea     (a3,d0.l)
                jsr     InitialiseAnimationOnGameObject
                pea     ($19).w
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp
                addq.b  #1,($FF0282).l
                cmpi.b  #5,($FF0282).l
                bne.s   loc_E35E0
                addq.w  #1,($FFF1FC).l
                clr.b   ($FF0282).l
                move.b  #$3C,9(a3) ; '<'
                pea     ($A).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E35E0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+404↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+470↑j
                tst.b   9(a3)
                beq.s   loc_E361C
                subq.b  #1,9(a3)
                bne.s   loc_E361C
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E3602:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+4C6↓j
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                moveq   #$22,d0 ; '"'
                suba.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_E3602
                clr.b   9(a3)

loc_E361C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+494↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+49A↑j
                movea.l #$FF80EE,a3
                tst.b   $3D(a5)
                beq.s   loc_E3696
                move.w  #$3D,($FF783E).l ; '='
                move.w  #$3C,(s_global_timer_used_in_level_update).l ; '<'
                clr.b   $3D(a5)
                pea     (off_C0D60).l
                move.b  ($FF027E).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                pea     (a3,d0.l)
                jsr     InitialiseAnimationOnGameObject
                addq.b  #1,($FF027E).l
                cmpi.b  #5,($FF027E).l
                bne.s   loc_E3688
                addq.w  #1,($FF5756).l
                clr.b   ($FF027E).l
                move.b  #$3C,9(a3) ; '<'
                pea     (9).w
                bra.s   loc_E368C
; ---------------------------------------------------------------------------

loc_E3688:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+51E↑j
                pea     ($1A).w

loc_E368C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+536↑j
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp

loc_E3696:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+4D6↑j
                tst.b   9(a3)
                beq.s   loc_E36D2
                subq.b  #1,9(a3)
                bne.s   loc_E36D2
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E36B8:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+57C↓j
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                moveq   #$22,d0 ; '"'
                suba.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_E36B8
                clr.b   9(a3)

loc_E36D2:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+54A↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+550↑j
                tst.b   $43(a5)
                beq.s   loc_E370E
                clr.b   $43(a5)
                move.b  #1,($FF10A4).l
                tst.b   ($FF8CC8).l
                bne.s   loc_E3700
                move.b  #1,($FF8CC8).l
                pea     ($B).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E3700:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+59A↑j
                pea     ($FF7C8C).l
                jsr     LavaPowerhouse_ActivateHipAndHop_Question(pc)
                nop
                addq.l  #4,sp

loc_E370E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+586↑j
                tst.b   $58(a5)
                beq.s   loc_E371E
                clr.b   $58(a5)
                jsr     sub_E4A4A(pc)
                nop

loc_E371E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+5C2↑j
                tst.b   ($FF859C).l
                bne.s   loc_E372E
                tst.b   ($FF8778).l
                beq.s   loc_E3756

loc_E372E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+5D4↑j
                clr.b   ($FF859C).l
                clr.b   ($FF8778).l
                tst.b   ($FF559C).l
                beq.s   loc_E374E
                pea     ($FF94FC).l
                bsr.w   sub_E30B6
                addq.l  #4,sp

loc_E374E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+5F0↑j
                move.b  #1,($FF559C).l

loc_E3756:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+5DC↑j
                tst.b   $47(a5)
                bne.s   loc_E3762
                tst.b   $46(a5)
                beq.s   loc_E3788

loc_E3762:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+60A↑j
                clr.b   $47(a5)
                clr.b   $46(a5)
                jsr     RunTrigger_PlayerFallingIntoDanger
                tst.w   ($FF951C).l
                bne.s   loc_E377C
                moveq   #7,d0
                bra.s   loc_E377E
; ---------------------------------------------------------------------------

loc_E377C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+626↑j
                moveq   #8,d0

loc_E377E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+62A↑j
                move.l  d0,-(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E3788:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+610↑j
                movea.l #$FF9012,a3
                clr.w   d2
                movea.l #$FF8CC8,a2

loc_E3796:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+6B2↓j
                cmpi.b  #1,8(a3)
                bne.s   loc_E37CE
                pea     ($32).w
                jsr     sub_E1FE0
                tst.w   d2
                beq.s   loc_E37B0
                moveq   #$14,d0
                bra.s   loc_E37B2
; ---------------------------------------------------------------------------

loc_E37B0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+65A↑j
                moveq   #$32,d0 ; '2'

loc_E37B2:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+65E↑j
                move.l  d0,-(sp)
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $10(sp),sp
                move.b  #2,8(a3)
                bra.s   loc_E37F8
; ---------------------------------------------------------------------------

loc_E37CE:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+64C↑j
                cmpi.b  #2,8(a3)
                bne.s   loc_E37F8
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E37F8
                clr.b   8(a3)
                move.b  #1,($FF10A4).l
                pea     ($32).w
                bsr.w   sub_E2FF0
                addq.l  #4,sp
                move.b  #1,(a2)

loc_E37F8:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+67C↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+684↑j ...
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_E3796
                movea.l #$FF7F34,a3
                cmpi.b  #4,8(a3)
                bne.s   loc_E383A
                pea     ($32).w
                jsr     sub_E1FE0
                pea     ($1E).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $10(sp),sp
                move.b  #5,8(a3)
                bra.s   loc_E3876
; ---------------------------------------------------------------------------

loc_E383A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+6C0↑j
                cmpi.b  #5,8(a3)
                bne.s   loc_E3876
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E3876
                clr.b   8(a3)
                clr.b   9(a3)
                move.b  #1,($FF10A4).l
                pea     ($32).w
                bsr.w   sub_E2FF0
                move.b  #1,($FF8CC8).l
                pea     ($B).w
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp

loc_E3876:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+20E↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+6E8↑j ...
                cmpi.b  #1,(s_lava_powerhouse_level_mode).l
                bne.w   loc_E3D88
                movea.l #$FF7A6C,a3
                cmpi.b  #1,9(a3)
                bne.s   loc_E38DA
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E38A4:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+776↓j
                clr.b   8(a2)
                pea     (2).w
                pea     (off_14).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_E38A4
                pea     ($FF9540).l
                bsr.w   sub_E312A
                addq.l  #4,sp
                clr.b   9(a3)
                bra.s   loc_E3904
; ---------------------------------------------------------------------------

loc_E38DA:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+73E↑j
                tst.b   9(a3)
                ble.s   loc_E38E6
                subq.b  #1,9(a3)
                bra.s   loc_E3904
; ---------------------------------------------------------------------------

loc_E38E6:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+78E↑j
                tst.b   8(a3)
                beq.s   loc_E3904
                tst.b   $2A(a3)
                beq.s   loc_E3904
                tst.b   $4C(a3)
                beq.s   loc_E3904
                tst.b   $6E(a3)
                beq.s   loc_E3904
                move.b  #$1E,9(a3)

loc_E3904:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+788↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+794↑j ...
                movea.l #$FF8572,a3
                clr.b   d2
                tst.b   $4B(a5)
                beq.s   loc_E3932
                clr.b   $4B(a5)
                tst.l   (a3)
                bne.s   loc_E3932
                pea     (off_C0D60).l
                move.l  a3,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                move.b  #1,8(a3)
                moveq   #1,d2

loc_E3932:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+7C0↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+7C8↑j
                movea.l #$FF7E68,a3
                tst.b   $4C(a5)
                beq.s   loc_E395E
                clr.b   $4C(a5)
                tst.l   (a3)
                bne.s   loc_E395E
                pea     (off_C0D60).l
                move.l  a3,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                move.b  #1,8(a3)
                moveq   #1,d2

loc_E395E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+7EC↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+7F4↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                cmpi.b  #1,$4D(a5)
                bne.s   loc_E398A
                clr.b   $4D(a5)
                tst.l   (a3)
                bne.s   loc_E398A
                pea     (off_C0D60).l
                move.l  a3,-(sp)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                move.b  #1,8(a3)
                moveq   #1,d2

loc_E398A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+818↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+820↑j
                moveq   #$22,d0 ; '"'
                suba.l  d0,a3
                tst.b   9(a3)
                beq.s   loc_E39D0
                subq.b  #1,9(a3)
                bne.s   loc_E39FE
                pea     ($FF8572).l
                jsr     AnimObj_SetFlipXEnabled
                clr.b   ($FF857A).l
                move.l  a3,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                clr.b   8(a3)
                move.l  a3,d0
                moveq   #$22,d1 ; '"'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                lea     $C(sp),sp
                clr.b   $2A(a3)
                bra.s   loc_E39FE
; ---------------------------------------------------------------------------

loc_E39D0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+842↑j
                tst.b   ($FF857A).l
                beq.s   loc_E39FE
                tst.b   8(a3)
                beq.s   loc_E39FE
                tst.b   $2A(a3)
                beq.s   loc_E39FE
                move.b  #$3C,9(a3) ; '<'
                addq.b  #1,($FFEDAA).l
                pea     ($22).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                clr.b   d2

loc_E39FE:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+848↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+87E↑j ...
                tst.b   d2
                beq.s   loc_E3A0E
                pea     (off_18).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E3A0E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+8B0↑j
                tst.b   $4F(a5)
                bne.s   loc_E3A1A
                tst.b   $50(a5)
                beq.s   loc_E3A66

loc_E3A1A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+8C2↑j
                tst.b   $4F(a5)
                beq.s   loc_E3A2E
                move.w  #$4F,($FF783E).l ; 'O'
                clr.b   $4F(a5)
                bra.s   loc_E3A3A
; ---------------------------------------------------------------------------

loc_E3A2E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+8CE↑j
                move.w  #$50,($FF783E).l ; 'P'
                clr.b   $50(a5)

loc_E3A3A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+8DC↑j
                move.w  #$C,(s_global_timer_used_in_level_update).l
                pea     (byte_1388).w
                jsr     AwardScore
                pea     ($39).w
                jsr     GEMS_StartSound
                pea     ($FF7CAE).l
                jsr     sub_E482A(pc)
                nop
                lea     $C(sp),sp

loc_E3A66:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+8C8↑j
                movea.l #$FF8242,a3
                tst.b   $49(a5)
                bne.s   loc_E3A7A
                tst.b   $4A(a5)
                beq.w   loc_E3B02

loc_E3A7A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+920↑j
                tst.b   $49(a5)
                beq.s   loc_E3A8E
                move.w  #$49,($FF783E).l ; 'I'
                clr.b   $49(a5)
                bra.s   loc_E3A9A
; ---------------------------------------------------------------------------

loc_E3A8E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+92E↑j
                move.w  #$4A,($FF783E).l ; 'J'
                clr.b   $4A(a5)

loc_E3A9A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+93C↑j
                move.w  #$3C,(s_global_timer_used_in_level_update).l ; '<'
                pea     (off_C0D60).l
                move.b  ($FF0283).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                pea     (a3,d0.l)
                jsr     InitialiseAnimationOnGameObject
                pea     ($19).w
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp
                addq.b  #1,($FF0283).l
                cmpi.b  #5,($FF0283).l
                bne.s   loc_E3B02
                addq.w  #1,($FFF1FC).l
                clr.b   ($FF0283).l
                move.b  #$3C,9(a3) ; '<'
                pea     ($A).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E3B02:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+926↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+992↑j
                tst.b   9(a3)
                beq.s   loc_E3B3E
                subq.b  #1,9(a3)
                bne.s   loc_E3B3E
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E3B24:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+9E8↓j
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                moveq   #$22,d0 ; '"'
                suba.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_E3B24
                clr.b   9(a3)

loc_E3B3E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+9B6↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+9BC↑j
                movea.l #$FF82EC,a3
                tst.b   $48(a5)
                beq.s   loc_E3BB8
                move.w  #$48,($FF783E).l ; 'H'
                move.w  #$3C,(s_global_timer_used_in_level_update).l ; '<'
                clr.b   $48(a5)
                pea     (off_C0D60).l
                move.b  ($FF027F).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                pea     (a3,d0.l)
                jsr     InitialiseAnimationOnGameObject
                addq.b  #1,($FF027F).l
                cmpi.b  #5,($FF027F).l
                bne.s   loc_E3BAA
                addq.w  #1,($FF5756).l
                clr.b   ($FF027F).l
                move.b  #$3C,9(a3) ; '<'
                pea     (9).w
                bra.s   loc_E3BAE
; ---------------------------------------------------------------------------

loc_E3BAA:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+A40↑j
                pea     ($1A).w

loc_E3BAE:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+A58↑j
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp

loc_E3BB8:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+9F8↑j
                tst.b   9(a3)
                beq.s   loc_E3BF4
                subq.b  #1,9(a3)
                bne.s   loc_E3BF4
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E3BDA:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+A9E↓j
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                moveq   #$22,d0 ; '"'
                suba.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_E3BDA
                clr.b   9(a3)

loc_E3BF4:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+A6C↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+A72↑j
                tst.b   $4E(a5)
                beq.s   loc_E3C30
                clr.b   $4E(a5)
                move.b  #1,($FFEDAA).l
                tst.b   ($FF8CC8).l
                bne.s   loc_E3C22
                move.b  #1,($FF8CC8).l
                pea     ($B).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E3C22:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+ABC↑j
                pea     ($FF7CAE).l
                jsr     LavaPowerhouse_ActivateHipAndHop_Question(pc)
                nop
                addq.l  #4,sp

loc_E3C30:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+AA8↑j
                tst.b   $59(a5)
                beq.s   loc_E3C40
                clr.b   $59(a5)
                jsr     sub_E4A4A(pc)
                nop

loc_E3C40:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+AE4↑j
                tst.b   ($FF8800).l
                bne.s   loc_E3C50
                tst.b   ($FF8888).l
                beq.s   loc_E3C68

loc_E3C50:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+AF6↑j
                clr.b   ($FF8800).l
                clr.b   ($FF8888).l
                pea     ($FF9540).l
                bsr.w   sub_E30B6
                addq.l  #4,sp

loc_E3C68:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+AFE↑j
                tst.b   $52(a5)
                bne.s   loc_E3C74
                tst.b   $51(a5)
                beq.s   loc_E3C9A

loc_E3C74:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+B1C↑j
                clr.b   $52(a5)
                clr.b   $51(a5)
                jsr     RunTrigger_PlayerFallingIntoDanger
                tst.w   ($FF9560).l
                bne.s   loc_E3C8E
                moveq   #7,d0
                bra.s   loc_E3C90
; ---------------------------------------------------------------------------

loc_E3C8E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+B38↑j
                moveq   #8,d0

loc_E3C90:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+B3C↑j
                move.l  d0,-(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E3C9A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+B22↑j
                movea.l #$FF9056,a3
                clr.w   d2
                movea.l #$FF8CC8,a2

loc_E3CA8:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+BC4↓j
                cmpi.b  #1,8(a3)
                bne.s   loc_E3CE0
                pea     ($33).w
                jsr     sub_E1FE0
                tst.w   d2
                beq.s   loc_E3CC2
                moveq   #$14,d0
                bra.s   loc_E3CC4
; ---------------------------------------------------------------------------

loc_E3CC2:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+B6C↑j
                moveq   #$32,d0 ; '2'

loc_E3CC4:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+B70↑j
                move.l  d0,-(sp)
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $10(sp),sp
                move.b  #2,8(a3)
                bra.s   loc_E3D0A
; ---------------------------------------------------------------------------

loc_E3CE0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+B5E↑j
                cmpi.b  #2,8(a3)
                bne.s   loc_E3D0A
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E3D0A
                clr.b   8(a3)
                move.b  #1,($FFEDAA).l
                pea     ($33).w
                bsr.w   sub_E2FF0
                addq.l  #4,sp
                move.b  #1,(a2)

loc_E3D0A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+B8E↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+B96↑j ...
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_E3CA8
                movea.l #$FF7EAC,a3
                cmpi.b  #4,8(a3)
                bne.s   loc_E3D4C
                pea     ($33).w
                jsr     sub_E1FE0
                pea     ($1E).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $10(sp),sp
                move.b  #5,8(a3)
                bra.s   loc_E3D88
; ---------------------------------------------------------------------------

loc_E3D4C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+BD2↑j
                cmpi.b  #5,8(a3)
                bne.s   loc_E3D88
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E3D88
                clr.b   8(a3)
                clr.b   9(a3)
                move.b  #1,($FFEDAA).l
                pea     ($33).w
                bsr.w   sub_E2FF0
                move.b  #1,($FF8CC8).l
                pea     ($B).w
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp

loc_E3D88:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+72E↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+BFA↑j ...
                cmpi.b  #2,(s_lava_powerhouse_level_mode).l
                bne.w   loc_E4046
                movea.l #$FF7B7C,a3
                cmpi.b  #1,9(a3)
                bne.s   loc_E3DEC
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E3DB6:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+C88↓j
                clr.b   8(a2)
                pea     (2).w
                pea     (off_14).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #3,d2
                blt.s   loc_E3DB6
                pea     ($FF9474).l
                bsr.w   sub_E312A
                addq.l  #4,sp
                clr.b   9(a3)
                bra.s   loc_E3E10
; ---------------------------------------------------------------------------

loc_E3DEC:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+C50↑j
                tst.b   9(a3)
                ble.s   loc_E3DF8
                subq.b  #1,9(a3)
                bra.s   loc_E3E10
; ---------------------------------------------------------------------------

loc_E3DF8:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+CA0↑j
                tst.b   8(a3)
                beq.s   loc_E3E10
                tst.b   $2A(a3)
                beq.s   loc_E3E10
                tst.b   $4C(a3)
                beq.s   loc_E3E10
                move.b  #$1E,9(a3)

loc_E3E10:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+C9A↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+CA6↑j ...
                tst.b   $5C(a5)
                bne.s   loc_E3E1C
                tst.b   $5D(a5)
                beq.s   loc_E3E74

loc_E3E1C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+CC4↑j
                tst.b   $5C(a5)
                beq.s   loc_E3E30
                move.w  #$5C,($FF783E).l ; '\'
                clr.b   $5C(a5)
                bra.s   loc_E3E3C
; ---------------------------------------------------------------------------

loc_E3E30:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+CD0↑j
                move.w  #$5D,($FF783E).l ; ']'
                clr.b   $5D(a5)

loc_E3E3C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+CDE↑j
                move.w  #$C,(s_global_timer_used_in_level_update).l
                tst.b   $5A(a5)
                beq.s   loc_E3E5C
                clr.b   $5A(a5)
                pea     ($FF7CD0).l
                jsr     sub_E482A(pc)
                nop
                bra.s   loc_E3E72
; ---------------------------------------------------------------------------

loc_E3E5C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+CF8↑j
                pea     (byte_1388).w
                jsr     AwardScore
                addq.l  #4,sp
                pea     ($39).w
                jsr     GEMS_StartSound

loc_E3E72:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+D0A↑j
                addq.l  #4,sp

loc_E3E74:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+CCA↑j
                tst.b   $56(a5)
                bne.s   loc_E3E80
                tst.b   $57(a5)
                beq.s   loc_E3EB4

loc_E3E80:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+D28↑j
                tst.b   $56(a5)
                beq.s   loc_E3E94
                move.w  #$56,($FF783E).l ; 'V'
                clr.b   $56(a5)
                bra.s   loc_E3EA0
; ---------------------------------------------------------------------------

loc_E3E94:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+D34↑j
                move.w  #$57,($FF783E).l ; 'W'
                clr.b   $57(a5)

loc_E3EA0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+D42↑j
                move.w  #$3C,(s_global_timer_used_in_level_update).l ; '<'
                pea     ($19).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E3EB4:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+D2E↑j
                movea.l #$FF8396,a3
                tst.b   $55(a5)
                beq.s   loc_E3F2E
                move.w  #$55,($FF783E).l ; 'U'
                move.w  #$3C,(s_global_timer_used_in_level_update).l ; '<'
                clr.b   $55(a5)
                pea     (off_C0D60).l
                move.b  ($FF0280).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                pea     (a3,d0.l)
                jsr     InitialiseAnimationOnGameObject
                addq.b  #1,($FF0280).l
                cmpi.b  #5,($FF0280).l
                bne.s   loc_E3F20
                addq.w  #1,($FF5756).l
                clr.b   ($FF0280).l
                move.b  #$3C,9(a3) ; '<'
                pea     (9).w
                bra.s   loc_E3F24
; ---------------------------------------------------------------------------

loc_E3F20:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+DB6↑j
                pea     ($1A).w

loc_E3F24:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+DCE↑j
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp

loc_E3F2E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+D6E↑j
                tst.b   9(a3)
                beq.s   loc_E3F6A
                subq.b  #1,9(a3)
                bne.s   loc_E3F6A
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E3F50:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+E14↓j
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                moveq   #$22,d0 ; '"'
                suba.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_E3F50
                clr.b   9(a3)

loc_E3F6A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+DE2↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+DE8↑j
                tst.b   $2C(a5)
                beq.s   loc_E3F7A
                clr.b   $2C(a5)
                jsr     sub_E4A4A(pc)
                nop

loc_E3F7A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+E1E↑j
                tst.b   $5B(a5)
                beq.s   loc_E3FB6
                clr.b   $5B(a5)
                move.b  #1,($FF10A4).l
                tst.b   ($FF8CA6).l
                bne.s   loc_E3FA8
                move.b  #1,($FF8CA6).l
                pea     ($B).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E3FA8:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+E42↑j
                pea     ($FF7CD0).l
                jsr     LavaPowerhouse_ActivateHipAndHop_Question(pc)
                nop
                addq.l  #4,sp

loc_E3FB6:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+E2E↑j
                movea.l #$FF7F56,a3
                cmpi.b  #4,8(a3)
                bne.s   loc_E3FFA
                cmpi.b  #3,$47(a4)
                bne.s   loc_E3FD2
                pea     ($39).w
                bra.s   loc_E3FD6
; ---------------------------------------------------------------------------

loc_E3FD2:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+E7A↑j
                pea     (off_3C).w

loc_E3FD6:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+E80↑j
                jsr     sub_E1FE0
                pea     ($32).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $10(sp),sp
                move.b  #5,8(a3)
                bra.s   loc_E4046
; ---------------------------------------------------------------------------

loc_E3FFA:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+E72↑j
                cmpi.b  #5,8(a3)
                bne.s   loc_E4046
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E4046
                cmpi.b  #3,$47(a4)
                bne.s   loc_E401A
                move.l  #$39,-(sp) ; '9'
                bra.s   loc_E4020
; ---------------------------------------------------------------------------

loc_E401A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+EC0↑j
                move.l  #$3C,-(sp) ; '<'

loc_E4020:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+EC8↑j
                bsr.w   sub_E2FF0
                addq.l  #4,sp
                clr.b   8(a3)
                clr.b   9(a3)
                move.b  #1,($FF10A4).l
                cmpi.b  #3,$47(a4)
                bne.s   loc_E4046
                move.b  #1,($FF8CA6).l

loc_E4046:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+C40↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+EA8↑j ...
                cmpi.b  #3,(s_lava_powerhouse_level_mode).l
                bne.w   loc_E4380
                movea.l #$FF7BE2,a3
                cmpi.b  #1,9(a3)
                bne.s   loc_E40AA
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E4074:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+F46↓j
                clr.b   8(a2)
                pea     (2).w
                pea     (off_14).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #3,d2
                blt.s   loc_E4074
                pea     ($FF94B8).l
                bsr.w   sub_E312A
                addq.l  #4,sp
                clr.b   9(a3)
                bra.s   loc_E40CE
; ---------------------------------------------------------------------------

loc_E40AA:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+F0E↑j
                tst.b   9(a3)
                ble.s   loc_E40B6
                subq.b  #1,9(a3)
                bra.s   loc_E40CE
; ---------------------------------------------------------------------------

loc_E40B6:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+F5E↑j
                tst.b   8(a3)
                beq.s   loc_E40CE
                tst.b   $2A(a3)
                beq.s   loc_E40CE
                tst.b   $4C(a3)
                beq.s   loc_E40CE
                move.b  #$1E,9(a3)

loc_E40CE:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+F58↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+F64↑j ...
                tst.b   $64(a5)
                bne.s   loc_E40DA
                tst.b   $65(a5)
                beq.s   loc_E4132

loc_E40DA:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+F82↑j
                tst.b   $64(a5)
                beq.s   loc_E40EE
                move.w  #$64,($FF783E).l ; 'd'
                clr.b   $64(a5)
                bra.s   loc_E40FA
; ---------------------------------------------------------------------------

loc_E40EE:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+F8E↑j
                move.w  #$65,($FF783E).l ; 'e'
                clr.b   $65(a5)

loc_E40FA:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+F9C↑j
                move.w  #$C,(s_global_timer_used_in_level_update).l
                tst.b   $62(a5)
                beq.s   loc_E411A
                clr.b   $62(a5)
                pea     ($FF7CF2).l
                jsr     sub_E482A(pc)
                nop
                bra.s   loc_E4130
; ---------------------------------------------------------------------------

loc_E411A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+FB6↑j
                pea     (byte_1388).w
                jsr     AwardScore
                addq.l  #4,sp
                pea     ($39).w
                jsr     GEMS_StartSound

loc_E4130:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+FC8↑j
                addq.l  #4,sp

loc_E4132:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+F88↑j
                movea.l #$FF84EA,a3
                tst.b   $61(a5)
                beq.s   loc_E41B2
                move.w  #$61,($FF783E).l ; 'a'
                move.w  #$3C,(s_global_timer_used_in_level_update).l ; '<'
                clr.b   $61(a5)
                pea     (off_C0D60).l
                move.b  ($FF0284).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                pea     (a3,d0.l)
                jsr     InitialiseAnimationOnGameObject
                pea     ($19).w
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp
                addq.b  #1,($FF0284).l
                cmpi.b  #5,($FF0284).l
                bne.s   loc_E41B2
                addq.w  #1,($FFF1FC).l
                clr.b   ($FF0284).l
                move.b  #$3C,9(a3) ; '<'
                pea     ($A).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E41B2:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+FEC↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+1042↑j
                tst.b   9(a3)
                beq.s   loc_E41EE
                subq.b  #1,9(a3)
                bne.s   loc_E41EE
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E41D4:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1098↓j
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                moveq   #$22,d0 ; '"'
                suba.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_E41D4
                clr.b   9(a3)

loc_E41EE:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1066↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+106C↑j
                movea.l #$FF8440,a3
                tst.b   $60(a5)
                beq.s   loc_E4268
                move.w  #$60,($FF783E).l ; '`'
                move.w  #$3C,(s_global_timer_used_in_level_update).l ; '<'
                clr.b   $60(a5)
                pea     (off_C0D60).l
                move.b  ($FF0281).l,d0
                ext.w   d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                pea     (a3,d0.l)
                jsr     InitialiseAnimationOnGameObject
                addq.b  #1,($FF0281).l
                cmpi.b  #5,($FF0281).l
                bne.s   loc_E425A
                addq.w  #1,($FF5756).l
                clr.b   ($FF0281).l
                move.b  #$3C,9(a3) ; '<'
                pea     (9).w
                bra.s   loc_E425E
; ---------------------------------------------------------------------------

loc_E425A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+10F0↑j
                pea     ($1A).w

loc_E425E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1108↑j
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp

loc_E4268:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+10A8↑j
                tst.b   9(a3)
                beq.s   loc_E42A4
                subq.b  #1,9(a3)
                bne.s   loc_E42A4
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                neg.l   d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E428A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+114E↓j
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp
                moveq   #$22,d0 ; '"'
                suba.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_E428A
                clr.b   9(a3)

loc_E42A4:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+111C↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+1122↑j
                tst.b   $2E(a5)
                beq.s   loc_E42B4
                clr.b   $2E(a5)
                jsr     sub_E4A4A(pc)
                nop

loc_E42B4:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1158↑j
                tst.b   $63(a5)
                beq.s   loc_E42F0
                clr.b   $63(a5)
                move.b  #1,($FFEDAA).l
                tst.b   ($FF8CA6).l
                bne.s   loc_E42E2
                move.b  #1,($FF8CA6).l
                pea     ($B).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E42E2:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+117C↑j
                pea     ($FF7CF2).l
                jsr     LavaPowerhouse_ActivateHipAndHop_Question(pc)
                nop
                addq.l  #4,sp

loc_E42F0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1168↑j
                movea.l #$FF7F78,a3
                cmpi.b  #4,8(a3)
                bne.s   loc_E4334
                cmpi.b  #3,$47(a4)
                bne.s   loc_E430C
                pea     ($3A).w
                bra.s   loc_E4310
; ---------------------------------------------------------------------------

loc_E430C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+11B4↑j
                pea     ($3B).w

loc_E4310:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+11BA↑j
                jsr     sub_E1FE0
                pea     ($32).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $10(sp),sp
                move.b  #5,8(a3)
                bra.s   loc_E4380
; ---------------------------------------------------------------------------

loc_E4334:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+11AC↑j
                cmpi.b  #5,8(a3)
                bne.s   loc_E4380
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E4380
                cmpi.b  #3,$47(a4)
                bne.s   loc_E4354
                move.l  #$3A,-(sp) ; ':'
                bra.s   loc_E435A
; ---------------------------------------------------------------------------

loc_E4354:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+11FA↑j
                move.l  #$3B,-(sp) ; ';'

loc_E435A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1202↑j
                bsr.w   sub_E2FF0
                addq.l  #4,sp
                clr.b   8(a3)
                clr.b   9(a3)
                move.b  #1,($FFEDAA).l
                cmpi.b  #3,$47(a4)
                bne.s   loc_E4380
                move.b  #1,($FF8CA6).l

loc_E4380:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+EFE↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+11E2↑j ...
                tst.b   ($FF0285).l
                bne.w   loc_E4448
                cmpi.w  #$1EE,$26(a4)
                ble.w   loc_E4448
                cmpi.w  #$412,$26(a4)
                bge.w   loc_E4448
                cmpi.w  #$5EB,$28(a4)
                ble.s   loc_E4412
                cmpi.w  #$663,$28(a4)
                bge.s   loc_E4412
                pea     (1).w
                jsr     sub_E4A8C(pc)
                nop
                pea     ($FF8F46).l
                bsr.w   sub_E3086
                pea     (s_showdown_anim_obj_location).l
                bsr.w   sub_E3086
                lea     $C(sp),sp
                tst.b   ($FF8CC8).l
                beq.s   loc_E43F6
                move.b  $C(a4),d0
                btst    #1,d0
                bne.s   loc_E43F6
                subq.w  #1,($FF0286).l
                bgt.s   loc_E43F6
                pea     (off_4).w
                jsr     LavaPowerhouse_SteamArena_CluckUpdate(pc)
                nop
                addq.l  #4,sp

loc_E43F6:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1286↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+1290↑j ...
                tst.b   ($FF8CC8).l
                bne.s   loc_E4448
                move.b  #1,($FF8CC8).l
                pea     (off_C).w
                jsr     Level_TriggerOSDMessage
                bra.s   loc_E4446
; ---------------------------------------------------------------------------

loc_E4412:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1254↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+125C↑j
                cmpi.w  #$2AD,$28(a4)
                ble.s   loc_E4448
                cmpi.w  #$325,$28(a4)
                bge.s   loc_E4448
                tst.b   ($FF8CA6).l
                beq.s   loc_E4448
                move.b  $C(a4),d0
                btst    #1,d0
                bne.s   loc_E4448
                subq.w  #1,($FF0286).l
                bgt.s   loc_E4448
                pea     (5).w
                jsr     LavaPowerhouse_SteamArena_CluckUpdate(pc)
                nop

loc_E4446:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+12C0↑j
                addq.l  #4,sp

loc_E4448:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1236↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+1240↑j ...
                cmpi.b  #6,(s_lava_powerhouse_level_mode).l
                bne.w   loc_E462E
                movea.l ($FF9166).l,a0
                tst.b   $2F(a0)
                bne.s   loc_E4484

loc_E4460:                              ; DATA XREF: ROM:00035080↑o
                movea.l ($FF9188).l,a0
                tst.b   $2F(a0)
                bne.s   loc_E4484
                movea.l ($FF91AA).l,a0
                tst.b   $2F(a0)
                bne.s   loc_E4484
                movea.l ($FF91CC).l,a0
                tst.b   $2F(a0)
                beq.s   loc_E4488

loc_E4484:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+130E↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+131A↑j ...
                moveq   #0,d2
                bra.s   loc_E448A
; ---------------------------------------------------------------------------

loc_E4488:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1332↑j
                moveq   #1,d2

loc_E448A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1336↑j
                cmpi.w  #$29C,$26(a4)
                blt.s   loc_E44C2
                cmpi.w  #$364,$26(a4)
                bgt.s   loc_E44C2
                cmpi.w  #$132,$28(a4)
                bge.s   loc_E44C2
                move.b  $C(a4),d0
                btst    #1,d0
                beq.s   loc_E44E2
                tst.b   d2
                beq.s   loc_E44E2
                cmpi.b  #4,($FFF1F8).l
                bge.s   loc_E44E2
                jsr     Player_UpdateFacingFlag
                bra.s   loc_E44E2
; ---------------------------------------------------------------------------

loc_E44C2:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1340↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+1348↑j ...
                tst.b   d2
                beq.s   loc_E44CC
                clr.w   ($FFAB7E).l

loc_E44CC:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1374↑j
                movea.l #$FF7D14,a3
                tst.b   8(a3)
                bne.s   loc_E44E2
                move.l  a3,-(sp)
                jsr     sub_E482A(pc)
                nop
                addq.l  #4,sp

loc_E44E2:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+135A↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+135E↑j ...
                movea.l #$FF7C48,a3
                cmpi.b  #1,9(a3)
                bne.s   loc_E453A
                clr.w   d2
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_E4504:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+13D6↓j
                clr.b   8(a2)
                pea     (2).w
                pea     ($13).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_E4504
                pea     ($FF9430).l
                bsr.w   sub_E312A
                addq.l  #4,sp
                clr.b   9(a3)
                bra.s   loc_E4558
; ---------------------------------------------------------------------------

loc_E453A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+139E↑j
                tst.b   9(a3)
                ble.s   loc_E4546
                subq.b  #1,9(a3)
                bra.s   loc_E4558
; ---------------------------------------------------------------------------

loc_E4546:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+13EE↑j
                tst.b   8(a3)
                beq.s   loc_E4558
                tst.b   $2A(a3)
                beq.s   loc_E4558
                move.b  #$1E,9(a3)

loc_E4558:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+13E8↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+13F4↑j ...
                tst.b   ($FF912A).l
                bne.s   loc_E4568
                tst.b   ($FF914C).l
                beq.s   loc_E4574

loc_E4568:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+140E↑j
                pea     ($FF9430).l
                bsr.w   sub_E30B6
                addq.l  #4,sp

loc_E4574:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1416↑j
                tst.b   $6D(a5)
                bne.s   loc_E4580
                tst.b   $6E(a5)
                beq.s   loc_E45A6

loc_E4580:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1428↑j
                clr.b   $6D(a5)
                clr.b   $6E(a5)
                jsr     RunTrigger_PlayerFallingIntoDanger
                tst.w   ($FF9450).l
                bne.s   loc_E459A
                moveq   #$12,d0
                bra.s   loc_E459C
; ---------------------------------------------------------------------------

loc_E459A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1444↑j
                moveq   #$13,d0

loc_E459C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1448↑j
                move.l  d0,-(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E45A6:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+142E↑j
                movea.l #$FF909A,a3
                clr.w   d2

loc_E45AE:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+14BE↓j
                move.w  d2,d3
                addi.w  #$37,d3 ; '7'
                cmpi.b  #1,8(a3)
                bne.s   loc_E45E4
                move.w  d3,d0
                move.l  d0,-(sp)
                jsr     sub_E1FE0
                pea     ($19).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $10(sp),sp
                move.b  #2,8(a3)
                bra.s   loc_E4604
; ---------------------------------------------------------------------------

loc_E45E4:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+146A↑j
                cmpi.b  #2,8(a3)
                bne.s   loc_E4604
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E4604
                clr.b   8(a3)
                move.w  d3,d0
                ext.l   d0
                move.l  d0,-(sp)
                bsr.w   sub_E2FF0
                addq.l  #4,sp

loc_E4604:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1492↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+149A↑j ...
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_E45AE
                cmpi.w  #$C8,$28(a4)
                ble.s   loc_E462E
                pea     ($FF8FCE).l
                bsr.w   sub_E3056
                pea     ($FF8F68).l
                bsr.w   sub_E3056
                addq.l  #8,sp

loc_E462E:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1300↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+14C6↑j
                cmpi.b  #5,(s_lava_powerhouse_level_mode).l
                bne.s   loc_E4668
                movea.l #$FF8AA0,a3
                clr.w   d2

loc_E4640:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1516↓j
                tst.b   8(a3)
                beq.s   loc_E465C
                cmpi.b  #3,$47(a4)
                beq.s   loc_E465C
                cmpi.b  #4,8(a3)
                bge.s   loc_E465C
                move.b  #4,8(a3)

loc_E465C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+14F4↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+14FC↑j ...
                moveq   #$66,d0 ; 'f'
                adda.l  d0,a3
                addq.w  #1,d2
                cmpi.w  #2,d2
                blt.s   loc_E4640

loc_E4668:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+14E6↑j
                movea.l #$FF90DE,a3
                clr.w   d2
                movea.l #$FF8CA6,a2

loc_E4676:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+158E↓j
                move.w  d2,d3
                andi.w  #1,d3
                addi.w  #$39,d3 ; '9'
                cmpi.b  #1,8(a3)
                bne.s   loc_E46B0
                move.w  d3,d0
                move.l  d0,-(sp)
                jsr     sub_E1FE0
                pea     (off_14).w
                pea     ($4A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $10(sp),sp
                move.b  #2,8(a3)
                bra.s   loc_E46D4
; ---------------------------------------------------------------------------

loc_E46B0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1536↑j
                cmpi.b  #2,8(a3)
                bne.s   loc_E46D4
                tst.w   (s_camera_move_timer_remaining).l
                bne.s   loc_E46D4
                clr.b   8(a3)
                move.w  d3,d0
                ext.l   d0
                move.l  d0,-(sp)
                bsr.w   sub_E2FF0
                addq.l  #4,sp
                move.b  #1,(a2)

loc_E46D4:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+155E↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+1566↑j ...
                moveq   #$22,d0 ; '"'
                adda.l  d0,a3
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_E4676
                tst.b   $6F(a5)
                beq.s   loc_E4728
                clr.b   $6F(a5)
                move.w  $28(a4),d0
                move.l  d0,-(sp)
                pea     (loc_300).w
                jsr     SetPlayerPosition
                jsr     RunTrigger_PlayerFallingIntoDanger
                pea     (off_14).w
                jsr     Level_TriggerOSDMessage
                lea     $C(sp),sp
                move.b  #2,$C(a4)
                clr.l   $1E(a4)
                move.l  #byte_A0000,$22(a4)
                move.b  #1,($FF0285).l

loc_E4728:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1594↑j
                tst.b   ($FF0285).l
                beq.s   loc_E4778
                cmpi.w  #$6C8,$28(a4)
                blt.s   loc_E4746
                jsr     Player_UpdateFacingFlag
                clr.b   ($FF0285).l
                bra.s   loc_E4778
; ---------------------------------------------------------------------------

loc_E4746:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+15E6↑j
                cmpi.w  #$5AA,$28(a4)
                bgt.s   loc_E4768
                cmpi.w  #$43D,$28(a4)
                ble.s   loc_E4760
                pea     (off_4).w
                pea     (off_28).w
                bra.s   loc_E4770
; ---------------------------------------------------------------------------

loc_E4760:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1604↑j
                cmpi.w  #$2D0,$28(a4)
                ble.s   loc_E4778

loc_E4768:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+15FC↑j
                pea     (2).w
                pea     ($17).w

loc_E4770:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+160E↑j
                jsr     SetPlayerAnimation
                addq.l  #8,sp

loc_E4778:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+15DE↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+15F4↑j ...
                tst.b   ($FF8B74).l
                bne.s   loc_E4788
                tst.b   ($FF903C).l
                beq.s   loc_E4794

loc_E4788:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+162E↑j
                pea     ($FF9474).l
                bsr.w   sub_E30B6
                addq.l  #4,sp

loc_E4794:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1636↑j
                tst.b   $5E(a5)
                bne.s   loc_E47A0
                tst.b   $5F(a5)
                beq.s   loc_E47CE

loc_E47A0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1648↑j
                tst.b   $5F(a5)
                bne.s   loc_E47B4
                tst.w   ($FF9494).l
                beq.s   loc_E47C0
                tst.b   $5E(a5)
                beq.s   loc_E47C0

loc_E47B4:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1654↑j
                pea     ($E).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E47C0:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+165C↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+1662↑j
                clr.b   $5E(a5)
                clr.b   $5F(a5)
                jsr     RunTrigger_PlayerFallingIntoDanger

loc_E47CE:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+164E↑j
                tst.b   ($FF8BDA).l
                bne.s   loc_E47DE
                tst.b   ($FF9080).l
                beq.s   loc_E47EA

loc_E47DE:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1684↑j
                pea     ($FF94B8).l
                bsr.w   sub_E30B6
                addq.l  #4,sp

loc_E47EA:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+168C↑j
                tst.b   $66(a5)
                bne.s   loc_E47F6
                tst.b   $67(a5)
                beq.s   loc_E4824

loc_E47F6:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+169E↑j
                tst.b   $66(a5)
                bne.s   loc_E480A
                tst.w   ($FF94D8).l
                beq.s   loc_E4816
                tst.b   $67(a5)
                beq.s   loc_E4816

loc_E480A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+16AA↑j
                pea     ($E).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_E4816:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+16B2↑j
                                        ; RunCollisionAndLogic_LavaPowerhouse+16B8↑j
                clr.b   $66(a5)
                clr.b   $67(a5)
                jsr     RunTrigger_PlayerFallingIntoDanger

loc_E4824:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+16A4↑j
                movem.l (sp)+,d2-d3/a2-a5
                rts
; End of function RunCollisionAndLogic_LavaPowerhouse


; =============== S U B R O U T I N E =======================================


sub_E482A:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+3EA↑p
                                        ; RunCollisionAndLogic_LavaPowerhouse+90C↑p ...

arg_0           =  4

                movem.l d2-d3/a2,-(sp)
                movea.l $C+arg_0(sp),a2
                tst.b   8(a2)
                bne.w   loc_E4930
                move.w  $12(a2),d2
                cmpi.w  #2,$10(a2)
                bge.s   loc_E4856
                cmpi.w  #$300,$12(a2)
                bge.s   loc_E4852
                clr.w   d2
                bra.s   loc_E4856
; ---------------------------------------------------------------------------

loc_E4852:                              ; CODE XREF: sub_E482A+22↑j
                move.w  #$600,d2

loc_E4856:                              ; CODE XREF: sub_E482A+1A↑j
                                        ; sub_E482A+26↑j
                tst.l   (a2)
                bne.w   loc_E4930
                moveq   #0,d0
                move.w  $20(a2),d0
                move.l  d0,-(sp)
                clr.l   -(sp)
                move.w  $14(a2),d0
                move.l  d0,-(sp)
                move.w  d2,d0
                move.l  d0,-(sp)
                pea     (off_C0D78).l
                jsr     AnimObj_InitialiseInstance
                lea     $14(sp),sp
                move.l  d0,d3
                tst.l   d3
                blt.w   loc_E4930
                move.l  d3,d0
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,(a2)
                moveq   #0,d0
                move.b  $16(a2),d0
                movea.l (a2),a0
                move.w  d0,$36(a0)
                moveq   #0,d0
                move.b  $17(a2),d0
                movea.l (a2),a0
                move.w  d0,$38(a0)
                move.w  $20(a2),d0
                move.l  d0,-(sp)
                moveq   #0,d0
                move.b  $17(a2),d0
                move.l  d0,-(sp)
                moveq   #0,d0
                move.b  $16(a2),d0
                move.l  d0,-(sp)
                move.w  $14(a2),d0
                move.l  d0,-(sp)
                move.w  d2,d0
                move.l  d0,-(sp)
                pea     (off_C0D6C).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                lea     $1C(sp),sp
                move.b  #1,8(a2)
                clr.b   9(a2)
                tst.w   $10(a2)
                bne.s   loc_E490C
                pea     (5).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                move.w  $20(a2),d0
                andi.w  #$4000,d0
                bne.s   loc_E490C
                move.b  #1,9(a2)

loc_E490C:                              ; CODE XREF: sub_E482A+C4↑j
                                        ; sub_E482A+DA↑j
                cmpi.w  #1,$10(a2)
                bne.s   loc_E4922
                move.b  #3,$B(a2)
                move.b  #1,9(a2)
                bra.s   loc_E4928
; ---------------------------------------------------------------------------

loc_E4922:                              ; CODE XREF: sub_E482A+E8↑j
                move.b  #2,$B(a2)

loc_E4928:                              ; CODE XREF: sub_E482A+F6↑j
                clr.b   $A(a2)
                clr.w   $C(a2)

loc_E4930:                              ; CODE XREF: sub_E482A+C↑j
                                        ; sub_E482A+2E↑j ...
                movem.l (sp)+,d2-d3/a2
                rts
; End of function sub_E482A


; =============== S U B R O U T I N E =======================================


LavaPowerhouse_ActivateHipAndHop_Question:                              ; CODE XREF: RunUpdate_LavaPowerhouse+4A8↑p
                                        ; RunCollisionAndLogic_LavaPowerhouse+154↑p ...

arg_0           =  4

                movem.l d2/a2,-(sp)
                movea.l 8+arg_0(sp),a2
                move.b  8(a2),d2
                beq.s   loc_E4968
                clr.b   8(a2)
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                move.l  a2,-(sp)
                jsr     FlipNextAnimObj
                addq.l  #8,sp
                cmpi.b  #2,d2
                bne.s   loc_E4968
                move.l  a2,-(sp)
                bsr.w   sub_E482A
                addq.l  #4,sp

loc_E4968:                              ; CODE XREF: LavaPowerhouse_ActivateHipAndHop_Question+C↑j
                                        ; LavaPowerhouse_ActivateHipAndHop_Question+28↑j
                movem.l (sp)+,d2/a2
                rts
; End of function LavaPowerhouse_ActivateHipAndHop_Question


; =============== S U B R O U T I N E =======================================


LavaPowerhouse_SteamArena_CluckUpdate:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+129E↑p
                                        ; RunCollisionAndLogic_LavaPowerhouse+12F0↑p

arg_0           =  4

                movem.l d2-d3/a2,-(sp)
                move.l  $C+arg_0(sp),d3
                movea.l #$FF7DE0,a2
                clr.w   d2

loc_E497E:                              ; CODE XREF: LavaPowerhouse_SteamArena_CluckUpdate+A2↓j
                tst.b   8(a2)
                bne.w   loc_E4A06
                pea     (off_8).w
                pea     ($17).w
                cmpi.b  #4,d3
                bne.s   loc_E4998
                moveq   #$32,d0 ; '2'
                bra.s   loc_E499A
; ---------------------------------------------------------------------------

loc_E4998:                              ; CODE XREF: LavaPowerhouse_SteamArena_CluckUpdate+24↑j
                moveq   #$39,d0 ; '9'

loc_E499A:                              ; CODE XREF: LavaPowerhouse_SteamArena_CluckUpdate+28↑j
                move.w  d2,d1
                andi.l  #1,d1
                add.l   d1,d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                move.l  (a0,d0.l),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (off_C0D84).l
                move.l  a2,-(sp)
                jsr     InitialiseAnimationOnGameObject
                move.b  #1,8(a2)
                pea     (6).w
                pea     ($1E).w
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                cmpi.b  #4,d3
                bne.s   loc_E49EE
                movea.l (a2),a0
                move.w  #$610,$A(a0)

loc_E49EE:                              ; CODE XREF: LavaPowerhouse_SteamArena_CluckUpdate+76↑j
                move.w  #$1E,($FF0286).l
                pea     ($61).w
                jsr     GEMS_StartSound
                lea     $24(sp),sp
                bra.s   loc_E4A14
; ---------------------------------------------------------------------------

loc_E4A06:                              ; CODE XREF: LavaPowerhouse_SteamArena_CluckUpdate+14↑j
                moveq   #$22,d0 ; '"'
                adda.l  d0,a2
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.w   loc_E497E

loc_E4A14:                              ; CODE XREF: LavaPowerhouse_SteamArena_CluckUpdate+96↑j
                movem.l (sp)+,d2-d3/a2
                rts
; End of function LavaPowerhouse_SteamArena_CluckUpdate


; =============== S U B R O U T I N E =======================================


ResetStruct_Unknown1:                              ; CODE XREF: RunUpdate_LavaPowerhouse+674↑p
                                        ; sub_E4A4A+1C↓p

arg_0           =  4

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                tst.b   8(a2)
                beq.s   loc_E4A46
                clr.b   8(a2)
                clr.b   9(a2)
                clr.b   $A(a2)
                clr.w   $C(a2)
                clr.w   ($FF0286).l
                move.l  a2,-(sp)
                jsr     AnimObj_SetFlipXEnabled
                addq.l  #4,sp

loc_E4A46:                              ; CODE XREF: ResetStruct_Unknown1+A↑j
                movea.l (sp)+,a2
                rts
; End of function ResetStruct_Unknown1


; =============== S U B R O U T I N E =======================================


sub_E4A4A:                              ; CODE XREF: RunUpdate_LavaPowerhouse:loc_E2D64↑p
                                        ; RunUpdate_LavaPowerhouse:loc_E2D78↑p ...
                movem.l d2/a2-a3,-(sp)
                movea.l #s_game_object_array,a3
                movea.l a3,a2
                lea     $594(a2),a2
                clr.w   $C(a2)
                clr.w   d2

loc_E4A60:                              ; CODE XREF: sub_E4A4A+28↓j
                move.l  a2,-(sp)
                lea     $22(a2),a2
                bsr.w   ResetStruct_Unknown1
                addq.l  #4,sp
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_E4A60
                clr.b   $147C(a3)
                clr.b   $145A(a3)
                clr.l   -(sp)
                jsr     sub_E4A8C(pc)
                nop
                addq.l  #4,sp
                movem.l (sp)+,d2/a2-a3
                rts
; End of function sub_E4A4A


; =============== S U B R O U T I N E =======================================


sub_E4A8C:                              ; CODE XREF: RunCollisionAndLogic_LavaPowerhouse+1262↑p
                                        ; sub_E4A4A+34↑p

arg_0           =  4

                movem.l d2/a2,-(sp)
                move.l  8+arg_0(sp),d2
                movea.l #$FF8C38,a2
                cmp.b   $A(a2),d2
                beq.s   loc_E4AC0
                move.b  d2,$A(a2)
                pea     (2).w
                tst.b   d2
                beq.s   loc_E4AB0
                moveq   #$20,d0 ; ' '
                bra.s   loc_E4AB2
; ---------------------------------------------------------------------------

loc_E4AB0:                              ; CODE XREF: sub_E4A8C+1E↑j
                moveq   #$1F,d0

loc_E4AB2:                              ; CODE XREF: sub_E4A8C+22↑j
                move.l  d0,-(sp)
                move.l  (a2),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $C(sp),sp

loc_E4AC0:                              ; CODE XREF: sub_E4A8C+12↑j
                movem.l (sp)+,d2/a2
                rts
; End of function sub_E4A8C
