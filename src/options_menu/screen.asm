; ---------------------------------------------------------------------------
; Options screen tiles and text rendering, also used by the credits (Credits_RenderText)
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

                feature_default FEATURE_SOUND_TEST

; =============== S U B R O U T I N E =======================================


VDP_LoadOptionsBackgroundTiles:                              ; CODE XREF: OptionsMenu_LoadTileset+44↓p
                move.l  d2,-(sp)
                move.l  #rom_level_data_BG_tile_layout_options,(s_tile_layout_ptr).l
                move.l  #rom_level_data_BG_tile_brushes_options,(s_tile_brushes_ptr).l
                clr.w   (s_current_level_tileset_ptr).l
                clr.w   d2

loc_FF464:                              ; CODE XREF: VDP_LoadOptionsBackgroundTiles+3A↓j
                move.l  #$C000,-(sp)
                clr.l   -(sp)
                move.w  d2,d0
                move.l  d0,-(sp)
                jsr     VDP_LoadCurrentLevelBGTilesToDestinationPlane
                lea     $C(sp),sp
                addq.w  #1,d2
                cmpi.w  #$28,d2 ; '('
                blt.s   loc_FF464
                clr.w   d2
                move.w  #$8F02,($C00004).l
                move.l  #$FC00,-(sp)
                jsr     SetVRAMWriteAddr
                addq.l  #4,sp
                move.w  d2,($C00000).l
                move.l  #$40000010,($C00004).l
                move.w  d2,($C00000).l
                move.l  (sp)+,d2
                rts
; End of function VDP_LoadOptionsBackgroundTiles


; =============== S U B R O U T I N E =======================================


OptionsMenu_RenderText:                              ; CODE XREF: OptionsMenu_Run+EE↑p

arg_0           =  4

                movem.l d2-d4/a2,-(sp)
                move.l  $10+arg_0(sp),d2
                move.w  d2,d4
                move.w  d4,d0
                add.w   d4,d4
                add.w   d0,d4
                add.w   ($FF0362).l,d4
                move.w  d4,d3
                lsl.w   #7,d3
                addi.w  #$A,d3
                andi.w  #$FFF,d3
                addi.w  #-$4000,d3
                move.w  d3,d0
                move.l  d0,-(sp)
                pea     ($1E).w
                jsr     OSD_RenderCurrentMsg
                addq.l  #8,sp
                cmpi.w  #3,d2
                bne.s   loc_FF54C
                move.b  (s_options_flipper_controls_mode).l,d3
                ext.w   d3
                move.w  d3,d0
                add.w   d3,d3
                add.w   d0,d3
                move.b  (rom_options_options_data_offsets+3).l,d0
                ext.w   d0
                add.w   d0,d3
                clr.w   d2
                move.w  d3,d0
                lsl.w   #2,d0
                movea.l #rom_option_items_num_players,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2

loc_FF51A:                              ; CODE XREF: OptionsMenu_RenderText+94↓j
                move.l  (a2)+,-(sp)
                clr.l   -(sp)
                pea     ($A).w
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (6).w
                jsr     OSD_QueueMessage
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     RenderOptionsText(pc)
                nop
                lea     $1C(sp),sp
                move.w  d0,d4
                addq.w  #1,d3
                addq.w  #1,d2
                cmpi.w  #3,d2
                blt.s   loc_FF51A
                bra.s   loc_FF59E
; ---------------------------------------------------------------------------

loc_FF54C:                              ; CODE XREF: OptionsMenu_RenderText+3A↑j
                movea.l #rom_options_options_data_offsets,a0
                move.b  (a0,d2.w),d3
                ext.w   d3
                movea.l #s_options_num_players,a0
                move.b  (a0,d2.w),d0
                ext.w   d0
                add.w   d0,d3
                move.w  d3,d0
                lsl.w   #2,d0
                if FEATURE_SOUND_TEST
                cmpi.w  #2,d2
                bne.s   QueueOptionText_3
QueueSoundTestText_3:
                jsr     PrintSoundTest
                movea.l #$FF0A60,a0
                move.l  a0,-(sp)
                bra.s   QueueOptionMsg_3
QueueOptionText_3:
                endc
                movea.l #rom_option_items_num_players,a0
                move.l  (a0,d0.w),-(sp)
QueueOptionMsg_3:                       ; before the clr.l, so both paths push six longs
                clr.l   -(sp)
;                pea     (off_4).w
                pea     ($A).w
                clr.l   -(sp)
;                pea     (off_4).w
                clr.l   -(sp)
                pea     (6).w
                jsr     OSD_QueueMessage
                lea     $18(sp),sp
                jsr     OSD_RunAnimationUpdate

loc_FF592:                              ; CODE XREF: OptionsMenu_RenderText+E8↓j
                move.w  (s_level_data_load_status_flags).l,d0
                andi.w  #8,d0
                bne.s   loc_FF592

loc_FF59E:                              ; CODE XREF: OptionsMenu_RenderText+96↑j
                movem.l (sp)+,d2-d4/a2
                rts
; End of function OptionsMenu_RenderText


; =============== S U B R O U T I N E =======================================


Credits_RenderText:                              ; CODE XREF: OptionsMenu_Start+6E↑p
                                        ; Application_RunCreditsSequence:loc_FF274↑p

arg_0           =  4

                movem.l d2-d5/a2,-(sp)
                move.l  $14+arg_0(sp),d3
                move.w  ($FF0362).l,d4
                move.w  d4,d2
                lsl.w   #7,d2
                addi.w  #$A,d2
                andi.w  #$FFF,d2
                addi.w  #-$4000,d2
                move.w  d2,d0
                move.l  d0,-(sp)
                pea     ($1E).w
                jsr     OSD_RenderCurrentMsg
                addq.l  #8,sp
                move.w  d3,d2
                movea.l #off_D3BA0,a0
                lea     (a0,d3.w),a2
                bra.s   loc_FF62C
; ---------------------------------------------------------------------------

loc_FF5E0:                              ; CODE XREF: Credits_RenderText+94↓j
                move.b  (a2)+,d5
                ext.w   d5
                move.w  d5,d0
                lsl.w   #2,d0
                movea.l #rom_credits_sequence_list,a0
                move.l  (a0,d0.w),-(sp)
                pea     (off_4).w
                pea     ($A).w
                pea     (off_4).w
                clr.l   -(sp)
                pea     (6).w
                jsr     OSD_QueueMessage
                lea     $18(sp),sp
                move.w  d2,d0
                ext.l   d0
                move.w  d3,d1
                ext.l   d1
                addq.l  #4,d1
                cmp.l   d1,d0
                bge.s   loc_FF62A
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     RenderOptionsText(pc)
                nop
                addq.l  #4,sp
                move.w  d0,d4

loc_FF62A:                              ; CODE XREF: Credits_RenderText+76↑j
                addq.w  #1,d2

loc_FF62C:                              ; CODE XREF: Credits_RenderText+3A↑j
                move.w  d2,d0
                ext.l   d0
                move.w  d3,d1
                ext.l   d1
                addq.l  #5,d1
                cmp.l   d1,d0
                blt.s   loc_FF5E0
                clr.l   -(sp)
                jsr     OSD_UpdateMessageQueue(pc)
                nop
                addq.l  #4,sp
                movem.l (sp)+,d2-d5/a2
                rts
; End of function Credits_RenderText


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

sub_FF64A:                              ; CODE XREF: sub_FF6B4+38↓p

var_8           = -8
arg_0           =  8
arg_6           =  $E

                link    a6,#0
                movem.l a2-a3,-(sp)
                movea.l arg_0(a6),a2
                move.w  arg_6(a6),d0
                move.w  d0,d1
                add.w   d0,d0
                add.w   d1,d0
                add.w   d0,d0

loc_FF662:                              ; DATA XREF: ROM:00025F80↑o
                movea.l #$FFF8DA,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                tst.w   (a3)
                bge.s   loc_FF680
                movea.l #unk_BFBD8,a0
                movea.l a2,a1

loc_FF67A:                              ; CODE XREF: sub_FF64A+32↓j
                move.b  (a0)+,(a1)+
                bne.s   loc_FF67A
                bra.s   loc_FF69A
; ---------------------------------------------------------------------------

loc_FF680:                              ; CODE XREF: sub_FF64A+26↑j
                move.b  #$50,(a2) ; 'P'
                move.b  #$4C,1(a2) ; 'L'
                move.b  1(a3),d0
                addi.b  #$31,d0 ; '1'
                move.b  d0,2(a2)
                clr.b   3(a2)

loc_FF69A:                              ; CODE XREF: sub_FF64A+34↑j
                pea     (1).w
                move.l  2(a3),-(sp)
                move.l  a2,-(sp)
                jsr     Util_NumberValueToString
                movem.l var_8(a6),a2-a3
                unlk    a6
                rts
; End of function sub_FF64A


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

sub_FF6B4:                              ; CODE XREF: ResetGlobals+7C↑p

var_28          = -$28
var_20          = -$20

                link    a6,#-$20
                movem.l d2-d3,-(sp)
                move.w  ($FF0362).l,d3
                move.w  d3,d2
                lsl.w   #7,d2
                addi.w  #$A,d2
                andi.w  #$FFF,d2
                addi.w  #-$4000,d2
                move.w  d2,d0
                move.l  d0,-(sp)
                pea     ($1E).w
                jsr     OSD_RenderCurrentMsg
                addq.l  #8,sp
                clr.w   d2

loc_FF6E4:                              ; CODE XREF: sub_FF6B4+76↓j
                move.w  d2,d0
                move.l  d0,-(sp)
                pea     var_20(a6)
                bsr.w   sub_FF64A
                pea     var_20(a6)
                pea     (off_4).w
                pea     ($A).w
                pea     (off_4).w
                clr.l   -(sp)
                pea     (7).w
                jsr     OSD_QueueMessage
                lea     $20(sp),sp
                cmpi.w  #4,d2
                bge.s   loc_FF724
                move.w  d3,d0
                move.l  d0,-(sp)
                jsr     RenderOptionsText(pc)
                nop
                addq.l  #4,sp
                move.w  d0,d3

loc_FF724:                              ; CODE XREF: sub_FF6B4+60↑j
                addq.w  #1,d2
                cmpi.w  #5,d2
                blt.s   loc_FF6E4
                clr.l   -(sp)
                jsr     OSD_UpdateMessageQueue(pc)
                nop
                movem.l var_28(a6),d2-d3
                unlk    a6
                rts
; End of function sub_FF6B4


; =============== S U B R O U T I N E =======================================


OptionsMenu_LoadTileset:                              ; CODE XREF: OptionsMenu_Initialise+F4↑p
                                        ; OptionsMenu_Start+5C↑p ...

arg_0           =  4

                movem.l d2/a2,-(sp)
                move.l  8+arg_0(sp),d2
                move.w  d2,d0
                move.w  d0,d1
                add.w   d0,d0
                add.w   d1,d0
                ext.l   d0
                moveq   #$1E,d1
                sub.l   d0,d1
                asr.l   #1,d1
                move.w  d1,($FF0362).l
                move.w  ($FF0362).l,d2
                lsl.w   #7,d2
                addi.w  #$A,d2
                andi.w  #$FFF,d2
                addi.w  #-$4000,d2
                pea     (2).w
                move.w  d2,d0
                move.l  d0,-(sp)
                pea     ($1E).w
                jsr     VDP_UploadOSDTileset
                bsr.w   VDP_LoadOptionsBackgroundTiles
                jsr     VDPPalette_UpdateAnimations_2
                jsr     VDP_CopyThenFlipSpriteBuffer
                ori.w   #9,(s_level_data_load_status_flags).l
                clr.l   -(sp)
                jsr     VDP_SetBackgroundColor
                lea     $10(sp),sp
                clr.w   d2
                move.w  d2,d0
                add.w   d0,d0
                movea.l #rom_options_screen_palette_settings,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2

loc_FF7B8:                              ; CODE XREF: OptionsMenu_LoadTileset+90↓j
                move.w  (a2)+,d0
                move.l  d0,-(sp)
                move.w  d2,d0
                move.l  d0,-(sp)
                jsr     VDPPalette_AssignPaletteToSlot
                addq.l  #8,sp
                addq.w  #1,d2
                cmpi.w  #4,d2
                blt.s   loc_FF7B8

loc_FF7D0:                              ; CODE XREF: OptionsMenu_LoadTileset+9C↓j
                move.w  (s_level_data_load_status_flags).l,d0
                andi.w  #$A,d0
                bne.s   loc_FF7D0
                jsr     ScreenTransition_FromBlack
                move.b  #1,(s_level_completion_in_progress).l
                movem.l (sp)+,d2/a2
                rts
; End of function OptionsMenu_LoadTileset


; =============== S U B R O U T I N E =======================================


RenderOptionsText:                              ; CODE XREF: OptionsMenu_Initialise+186↑p
                                        ; OptionsMenu_RenderText+80↑p ...

arg_0           =  4

                movem.l d2-d3,-(sp)
                move.l  8+arg_0(sp),d2
                jsr     OSD_RunAnimationUpdate

loc_FF7FE:                              ; CODE XREF: RenderOptionsText+18↓j
                move.w  (s_level_data_load_status_flags).l,d0
                andi.w  #8,d0
                bne.s   loc_FF7FE
                addq.w  #3,d2
                move.w  d2,d3
                lsl.w   #7,d3
                addi.w  #$A,d3
                andi.w  #$FFF,d3
                addi.w  #-$4000,d3
                move.w  d3,d0
                move.l  d0,-(sp)
                pea     ($1E).w
                jsr     OSD_RenderCurrentMsg
                addq.l  #8,sp
                move.w  d2,d0
                movem.l (sp)+,d2-d3
                rts
; End of function RenderOptionsText
