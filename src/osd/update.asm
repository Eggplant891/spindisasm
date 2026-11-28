; OSD per-frame update and message animation

                feature_default FEATURE_OSD_QUEUE_EXTENDED

                feature_default OPT_OSD_RENDER
                feature_default OPT_OSD_REDRAW
                feature_default OPT_OSD_REVEAL

; =============== S U B R O U T I N E =======================================


RunOSDUpdate:                              ; CODE XREF: OSD_RunAnimationUpdate+2E4↓p
                                        ; OSD_RunAnimationUpdate+55E↓p
                movem.l d2/a2-a4,-(sp)
                movea.l #s_palette_colour_data_array,a3
                movea.l #s_OSD_current_msg_id,a4
                tst.w   (s_OSD_first_line_mode).l
                bne.s   loc_DEC90
                pea     (2).w
                jsr     VDPPalette_Swap_Question
                addq.l  #4,sp

loc_DEC90:                              ; CODE XREF: RunOSDUpdate+16↑j
                clr.w   d2

loc_DEC92:                              ; CODE XREF: RunOSDUpdate+B8↓j
                addq.w  #1,(a4)
                cmpi.w  #NUM_OSD_MSGS,(a4)
                blt.s   loc_DEC9C
                clr.w   (a4)

loc_DEC9C:                              ; CODE XREF: RunOSDUpdate+2C↑j
                move.w  (a4),d0
                move.w  d0,d1
                lsl.w   #3,d0
                add.w   d1,d0
                lsl.w   #3,d0
                OSD_MSG_BASE a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                tst.l   (a2)
                beq.s   loc_DED1E
                moveq   #1,d0
                cmp.l   4(a2),d0
                beq.s   loc_DED0E
                moveq   #4,d0
                cmp.l   8(a2),d0
                beq.s   loc_DED0E
                move.w  2(a2),d0
                add.w   d0,d0
                movea.l #rom_OSD_msg_scanline_colour_table_line_0,a0
                move.w  (a0,d0.w),$58(a3)
                move.w  2(a2),d0
                add.w   d0,d0
                movea.l #rom_OSD_msg_scanline_colour_table_line_1,a0
                move.w  (a0,d0.w),$5A(a3)
                move.w  2(a2),d0
                add.w   d0,d0
                movea.l #rom_OSD_msg_scanline_colour_table_line_2,a0
                move.w  (a0,d0.w),$5C(a3)
                move.w  2(a2),d0
                add.w   d0,d0
                movea.l #rom_OSD_msg_scanline_colour_table_line_3,a0
                move.w  (a0,d0.w),$5E(a3)

loc_DED0E:                              ; CODE XREF: RunOSDUpdate+50↑j
                                        ; RunOSDUpdate+58↑j
                clr.w   ($FF9982).l
                clr.w   ($FF5734).l

loc_DED1A:                              ; CODE XREF: RunOSDUpdate+CA↓j
                                        ; RunOSDUpdate+EA↓j
                moveq   #1,d0
                bra.s   loc_DED72
; ---------------------------------------------------------------------------

loc_DED1E:                              ; CODE XREF: RunOSDUpdate+48↑j
                addq.w  #1,d2
                cmpi.w  #NUM_OSD_MSGS,d2
                blt.w   loc_DEC92
                tst.w   (s_OSD_first_line_mode).l
                beq.s   loc_DED38
                jsr     BonusStage_OSD_Update_Queue
                bra.s   loc_DED1A
; ---------------------------------------------------------------------------

loc_DED38:                              ; CODE XREF: RunOSDUpdate+C2↑j
                moveq   #2,d0
                cmp.l   (s_current_game_state).l,d0
                beq.s   loc_DED4C
                moveq   #4,d0
                cmp.l   (s_current_game_state).l,d0
                bne.s   loc_DED58

loc_DED4C:                              ; CODE XREF: RunOSDUpdate+D4↑j
                pea     (off_4).w
                bsr.w   OSD_QueuePlayerStatus
                addq.l  #4,sp
                bra.s   loc_DED1A
; ---------------------------------------------------------------------------

loc_DED58:                              ; CODE XREF: RunOSDUpdate+DE↑j
                clr.b   (s_is_osd_message_in_progress).l
                pea     (off_20).w
                bsr.w   OSD_UpdateTilesInRAM
                addq.l  #4,sp
                move.b  #1,(s_OSD_should_update_tile_data_flag).l
                moveq   #0,d0

loc_DED72:                              ; CODE XREF: RunOSDUpdate+B0↑j
                movem.l (sp)+,d2/a2-a4
                rts
; End of function RunOSDUpdate


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

OSD_ProcessAnimationForMsg:                              ; CODE XREF: OSD_RunAnimationUpdate+1F2↓p
                                        ; OSD_RunAnimationUpdate+2F6↓p

var_2C          = -$2C
var_4           = -4
arg_0           =  8
arg_4           =  $C

                link    a6,#-4
                movem.l d2-d7/a2-a5,-(sp)
                move.l  arg_4(a6),d5
                movea.l arg_0(a6),a4
                move.w  (s_num_tiles_to_load).l,d3
                ext.l   d3
                move.w  (s_OSD_msg_width_in_tiles).l,d4
                ext.l   d4
                move.b  #1,(s_OSD_should_update_tile_data_flag).l
                pea     (off_20).w
                bsr.w   OSD_UpdateTilesInRAM
                addq.l  #4,sp
                clr.w   d6
                move.w  d5,d2
                move.w  d2,d0
                add.w   d0,d0
                movea.l #$FF009C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                movea.l a4,a5
                moveq   #$12,d0
                adda.l  d0,a5
                tst.l   $3A(a4)
                bne.s   loc_DEDD2
                moveq   #3,d0
                cmp.l   8(a4),d0
                beq.s   loc_DEDE6

loc_DEDD2:                              ; CODE XREF: OSD_ProcessAnimationForMsg+50↑j
                moveq   #2,d0
                cmp.l   $3A(a4),d0
                bne.w   loc_DEEFC
                moveq   #3,d0
                cmp.l   $E(a4),d0
                bne.w   loc_DEEFC

loc_DEDE6:                              ; CODE XREF: OSD_ProcessAnimationForMsg+58↑j
                move.w  $3E(a4),d7
                ext.l   d7
                asr.l   #1,d7
                move.w  d5,d0
                ext.l   d0
                move.l  d4,d1
                sub.l   d0,d1
                move.w  d7,d0
                ext.l   d0
                sub.l   d0,d1
                move.l  d1,var_4(a6)
                bra.w   loc_DEEF2
; ---------------------------------------------------------------------------

loc_DEE04:                              ; CODE XREF: OSD_ProcessAnimationForMsg+17C↓j
                move.b  d5,d0
                ext.w   d0
                ext.l   d0
                add.l   d0,d0
                movea.l #word_7E45A,a0
                move.w  (a0,d0.l),d0
                ext.l   d0
                add.l   d0,d0
                movea.l #unk_7DE1A,a0
                adda.l  d0,a0
                movea.l a0,a3
                move.b  d5,d0
                ext.w   d0
                movea.l #dword_C1430,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                ext.l   d0
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_DEE4C
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_DEEA0
                tst.w   d0
                beq.w   loc_DEEF2
                bra.w   loc_DEEF2
; ---------------------------------------------------------------------------

loc_DEE4C:                              ; CODE XREF: OSD_ProcessAnimationForMsg+C2↑j
                cmp.w   d7,d6
                bne.s   loc_DEE64
                move.w  var_4+2(a6),d2
                move.w  d2,d0
                add.w   d0,d0
                movea.l #$FF009C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2

loc_DEE64:                              ; CODE XREF: OSD_ProcessAnimationForMsg+D6↑j
                tst.w   d2
                blt.s   loc_DEE98
                move.w  d2,d0
                ext.l   d0
                cmp.l   d4,d0
                bge.w   loc_DF228
                move.w  (a3),d0
                add.w   d3,d0
                move.w  d0,(a2)
                move.w  8(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                add.l   d1,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)
                move.w  $10(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                lsl.l   #2,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)

loc_DEE98:                              ; CODE XREF: OSD_ProcessAnimationForMsg+EE↑j
                addq.l  #2,a2
                addq.l  #2,a3
                addq.w  #1,d6
                addq.w  #1,d2

loc_DEEA0:                              ; CODE XREF: OSD_ProcessAnimationForMsg+C8↑j
                cmp.w   d7,d6
                bne.s   loc_DEEB8
                move.w  var_4+2(a6),d2
                move.w  d2,d0
                add.w   d0,d0
                movea.l #$FF009C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a2

loc_DEEB8:                              ; CODE XREF: OSD_ProcessAnimationForMsg+12A↑j
                tst.w   d2
                blt.s   loc_DEEEC
                move.w  d2,d0
                ext.l   d0
                cmp.l   d4,d0
                bge.w   loc_DF228
                move.w  (a3),d0
                add.w   d3,d0
                move.w  d0,(a2)
                move.w  8(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                add.l   d1,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)

loc_DEEDC:                              ; DATA XREF: ROM:0002BFA0↑o
                move.w  $10(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                lsl.l   #2,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)

loc_DEEEC:                              ; CODE XREF: OSD_ProcessAnimationForMsg+142↑j
                addq.l  #2,a2
                addq.w  #1,d6
                addq.w  #1,d2

loc_DEEF2:                              ; CODE XREF: OSD_ProcessAnimationForMsg+88↑j
                                        ; OSD_ProcessAnimationForMsg+CC↑j ...
                move.b  (a5)+,d5
                bne.w   loc_DEE04
                bra.w   loc_DF228
; ---------------------------------------------------------------------------

loc_DEEFC:                              ; CODE XREF: OSD_ProcessAnimationForMsg+60↑j
                                        ; OSD_ProcessAnimationForMsg+6A↑j
                tst.l   $3A(a4)
                bne.w   loc_DF066
                moveq   #5,d0
                cmp.l   8(a4),d0
                bne.w   loc_DF066
                if OPT_OSD_REVEAL
                jmp     OSD_RevealMsgLoop_Opt   ; replaces clr.w d6 / bra.w loc_DF05C (src/opt/opt_end.asm)
                else
                clr.w   d6
                bra.w   loc_DF05C
                endc
; ---------------------------------------------------------------------------

loc_DEF14:                              ; CODE XREF: OSD_ProcessAnimationForMsg+2E6↓j
                move.b  d5,d0
                ext.w   d0
                ext.l   d0
                add.l   d0,d0
                movea.l #word_7E45A,a0
                move.w  (a0,d0.l),d0
                ext.l   d0
                add.l   d0,d0
                movea.l #unk_7DE1A,a0
                adda.l  d0,a0
                movea.l a0,a3
                move.b  d5,d0
                ext.w   d0
                movea.l #dword_C1430,a0
                move.b  (a0,d0.w),d7
                ext.w   d7
                clr.w   d5
                bra.w   loc_DF054
; ---------------------------------------------------------------------------

loc_DEF4A:                              ; CODE XREF: OSD_ProcessAnimationForMsg+2DE↓j
                cmp.w   $42(a4),d6
                blt.w   loc_DF026
                tst.w   $42(a4)
                blt.w   loc_DF04C
                tst.w   d2
                blt.w   loc_DF04C
                move.w  d2,d0
                ext.l   d0
                cmp.l   d4,d0
                bge.w   loc_DF04C
                cmp.w   $42(a4),d6
                bne.s   loc_DEFBC
                cmpi.w  #1,$44(a4)
                bge.s   loc_DEF80
                cmpi.w  #1,$42(a4)
                blt.s   loc_DEF9E

loc_DEF80:                              ; CODE XREF: OSD_ProcessAnimationForMsg+1FE↑j
                move.w  8(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                add.l   d1,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)
                cmpi.w  #2,$44(a4)
                bne.s   loc_DEF9E
                move.w  (a3),d0
                add.w   d3,d0
                move.w  d0,(a2)

loc_DEF9E:                              ; CODE XREF: OSD_ProcessAnimationForMsg+206↑j
                                        ; OSD_ProcessAnimationForMsg+21E↑j
                move.w  $10(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                lsl.l   #2,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)
                cmpi.w  #1,$42(a4)
                blt.s   loc_DEFBC
                move.w  #2,$44(a4)

loc_DEFBC:                              ; CODE XREF: OSD_ProcessAnimationForMsg+1F6↑j
                                        ; OSD_ProcessAnimationForMsg+23C↑j
                move.w  d6,d0
                ext.l   d0
                move.w  $42(a4),d1
                ext.l   d1
                addq.l  #1,d1
                cmp.l   d1,d0
                bne.s   loc_DF004
                cmpi.w  #1,$44(a4)
                bge.s   loc_DEFDC
                cmpi.w  #1,$42(a4)
                blt.s   loc_DF004

loc_DEFDC:                              ; CODE XREF: OSD_ProcessAnimationForMsg+25A↑j
                move.w  $10(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                lsl.l   #2,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)
                cmpi.w  #2,$44(a4)
                blt.s   loc_DF004
                move.w  8(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                add.l   d1,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)

loc_DF004:                              ; CODE XREF: OSD_ProcessAnimationForMsg+252↑j
                                        ; OSD_ProcessAnimationForMsg+262↑j ...
                move.w  d6,d0
                ext.l   d0
                move.w  $42(a4),d1
                ext.l   d1
                addq.l  #2,d1
                cmp.l   d1,d0
                bne.s   loc_DF04C
                cmpi.w  #2,$44(a4)
                bge.s   loc_DF03C
                cmpi.w  #1,$42(a4)
                blt.s   loc_DF04C
                bra.s   loc_DF03C
; ---------------------------------------------------------------------------

loc_DF026:                              ; CODE XREF: OSD_ProcessAnimationForMsg+1D6↑j
                move.w  (a3),d0
                add.w   d3,d0
                move.w  d0,(a2)
                move.w  8(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                add.l   d1,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)

loc_DF03C:                              ; CODE XREF: OSD_ProcessAnimationForMsg+2A2↑j
                                        ; OSD_ProcessAnimationForMsg+2AC↑j
                move.w  $10(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                lsl.l   #2,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)

loc_DF04C:                              ; CODE XREF: OSD_ProcessAnimationForMsg+1DE↑j
                                        ; OSD_ProcessAnimationForMsg+1E4↑j ...
                addq.l  #2,a2
                addq.l  #2,a3
                addq.w  #1,d2
                addq.w  #1,d5

loc_DF054:                              ; CODE XREF: OSD_ProcessAnimationForMsg+1CE↑j
                cmp.w   d7,d5
                blt.w   loc_DEF4A
                addq.w  #1,d6

loc_DF05C:                              ; CODE XREF: OSD_ProcessAnimationForMsg+198↑j
                move.b  (a5)+,d5
                bne.w   loc_DEF14
                bra.w   loc_DF228
; ---------------------------------------------------------------------------

loc_DF066:                              ; CODE XREF: OSD_ProcessAnimationForMsg+188↑j
                                        ; OSD_ProcessAnimationForMsg+192↑j
                tst.l   $3A(a4)
                bne.w   loc_DF222
                moveq   #6,d0
                cmp.l   8(a4),d0
                bne.w   loc_DF222
                move.w  #4,($FF9982).l
                bra.w   loc_DF166
; ---------------------------------------------------------------------------

loc_DF084:                              ; CODE XREF: OSD_ProcessAnimationForMsg+3F0↓j
                move.b  d5,d0
                ext.w   d0
                ext.l   d0
                add.l   d0,d0
                movea.l #word_7E45A,a0
                move.w  (a0,d0.l),d0
                ext.l   d0
                add.l   d0,d0
                movea.l #unk_7DE1A,a0
                adda.l  d0,a0
                movea.l a0,a3
                move.b  d5,d0
                ext.w   d0
                movea.l #dword_C1430,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                ext.l   d0
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_DF0CC
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_DF12E
                tst.w   d0
                beq.w   loc_DF166
                bra.w   loc_DF166
; ---------------------------------------------------------------------------

loc_DF0CC:                              ; CODE XREF: OSD_ProcessAnimationForMsg+342↑j
                tst.w   d2
                blt.s   loc_DF100
                move.w  d2,d0
                ext.l   d0
                cmp.l   d4,d0
                bge.w   loc_DF228
                move.w  (a3),d0
                add.w   d3,d0
                move.w  d0,(a2)
                move.w  8(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                add.l   d1,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)
                move.w  $10(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                lsl.l   #2,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)

loc_DF100:                              ; CODE XREF: OSD_ProcessAnimationForMsg+356↑j
                addq.l  #2,a2
                addq.l  #2,a3
                tst.w   $44(a4)
                bne.s   loc_DF11E
                move.w  (word_7E552).l,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #unk_7DE1A,a0
                adda.l  d0,a0
                movea.l a0,a3

loc_DF11E:                              ; CODE XREF: OSD_ProcessAnimationForMsg+390↑j
                addq.w  #1,d2
                cmpi.w  #1,$44(a4)
                bgt.s   loc_DF12E
                addq.w  #1,d2
                addq.l  #2,a2
                bra.s   loc_DF166
; ---------------------------------------------------------------------------

loc_DF12E:                              ; CODE XREF: OSD_ProcessAnimationForMsg+348↑j
                                        ; OSD_ProcessAnimationForMsg+3AE↑j
                tst.w   d2
                blt.s   loc_DF162
                move.w  d2,d0
                ext.l   d0
                cmp.l   d4,d0
                bge.w   loc_DF228
                move.w  (a3),d0
                add.w   d3,d0
                move.w  d0,(a2)
                move.w  8(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                add.l   d1,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)
                move.w  $10(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                lsl.l   #2,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)

loc_DF162:                              ; CODE XREF: OSD_ProcessAnimationForMsg+3B8↑j
                addq.l  #2,a2
                addq.w  #1,d2

loc_DF166:                              ; CODE XREF: OSD_ProcessAnimationForMsg+308↑j
                                        ; OSD_ProcessAnimationForMsg+34C↑j ...
                move.b  (a5)+,d5
                bne.w   loc_DF084
                bra.w   loc_DF228
; ---------------------------------------------------------------------------

loc_DF170:                              ; CODE XREF: OSD_ProcessAnimationForMsg+4AC↓j
                move.b  d5,d0
                ext.w   d0
                ext.l   d0
                add.l   d0,d0
                movea.l #word_7E45A,a0
                move.w  (a0,d0.l),d0
                ext.l   d0
                add.l   d0,d0
                movea.l #unk_7DE1A,a0
                adda.l  d0,a0
                movea.l a0,a3
                move.b  d5,d0
                ext.w   d0
                movea.l #dword_C1430,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                ext.l   d0
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_DF1B4
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_DF1EC
                tst.w   d0
                beq.s   loc_DF222
                bra.s   loc_DF222
; ---------------------------------------------------------------------------

loc_DF1B4:                              ; CODE XREF: OSD_ProcessAnimationForMsg+42E↑j
                tst.w   d2
                blt.s   loc_DF1E6
                move.w  d2,d0
                ext.l   d0
                cmp.l   d4,d0
                bge.s   loc_DF228
                move.w  (a3),d0
                add.w   d3,d0
                move.w  d0,(a2)
                move.w  8(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                add.l   d1,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)
                move.w  $10(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                lsl.l   #2,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)

loc_DF1E6:                              ; CODE XREF: OSD_ProcessAnimationForMsg+43E↑j
                addq.l  #2,a2
                addq.l  #2,a3
                addq.w  #1,d2

loc_DF1EC:                              ; CODE XREF: OSD_ProcessAnimationForMsg+434↑j
                tst.w   d2
                blt.s   loc_DF21E
                move.w  d2,d0
                ext.l   d0
                cmp.l   d4,d0
                bge.s   loc_DF228
                move.w  (a3),d0
                add.w   d3,d0
                move.w  d0,(a2)
                move.w  8(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                add.l   d1,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)
                move.w  $10(a3),d0
                add.w   d3,d0
                move.l  d4,d1
                lsl.l   #2,d1
                movea.l d1,a0
                move.w  d0,(a2,a0.l)

loc_DF21E:                              ; CODE XREF: OSD_ProcessAnimationForMsg+476↑j
                addq.l  #2,a2
                addq.w  #1,d2

loc_DF222:                              ; CODE XREF: OSD_ProcessAnimationForMsg+2F2↑j
                                        ; OSD_ProcessAnimationForMsg+2FC↑j ...
                if OPT_OSD_RENDER
                if OPT_OSD_REDRAW
                jmp     OSD_ScrollMsgLoop_Opt2  ; replaces move.b (a5)+,d5 / bne.w loc_DF170 (src/opt/opt_end.asm)
                else
                jmp     OSD_ScrollMsgLoop_Opt   ; replaces move.b (a5)+,d5 / bne.w loc_DF170
                endc
                else
                move.b  (a5)+,d5
                bne.w   loc_DF170
                endc

loc_DF228:                              ; CODE XREF: OSD_ProcessAnimationForMsg+F6↑j
                                        ; OSD_ProcessAnimationForMsg+14A↑j ...
                movem.l var_2C(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function OSD_ProcessAnimationForMsg


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

OSD_RunAnimationUpdate:                              ; CODE XREF: RunUpdate+1C↑p
                                        ; RunLevelIntro:loc_D455E↑p ...

var_20          = -$20
var_8           = -8
var_4           = -4

                link    a6,#-8
                movem.l d2-d3/a2-a5,-(sp)
                tst.b   (s_is_osd_message_in_progress).l
                beq.w   loc_DF79C
                andi.w  #$FFF7,(s_level_data_load_status_flags).l
                subq.w  #1,($FF9982).l
                bgt.w   loc_DF52E
                move.w  #1,($FF9982).l
                move.w  (s_OSD_current_msg_id).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                add.w   d1,d0
                lsl.w   #3,d0
                OSD_MSG_BASE a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                move.l  $3A(a3),d0
                beq.s   loc_DF292
                moveq   #1,d1
                cmp.l   d1,d0
                beq.w   loc_DF384
                moveq   #2,d1
                cmp.l   d1,d0
                beq.w   loc_DF434
                bra.w   loc_DF52E
; ---------------------------------------------------------------------------

loc_DF292:                              ; CODE XREF: OSD_RunAnimationUpdate+4A↑j
                move.l  8(a3),d0
                moveq   #6,d1
                cmp.l   d1,d0
                bhi.w   loc_DF522
                add.l   d0,d0
                move.w  off_DF2A8(pc,d0.l),d0
                jmp     off_DF2A8(pc,d0.w)
; ---------------------------------------------------------------------------
off_DF2A8:      dc.w loc_DF2B6-*        ; DATA XREF: OSD_RunAnimationUpdate+6E↑r
                                        ; OSD_RunAnimationUpdate:off_DF2A8↓o ...
                dc.w loc_DF30A-off_DF2A8
                dc.w loc_DF2CC-off_DF2A8
                dc.w loc_DF2CC-off_DF2A8
                dc.w loc_DF2C4-off_DF2A8
                dc.w loc_DF320-off_DF2A8
                dc.w loc_DF358-off_DF2A8
; ---------------------------------------------------------------------------

loc_DF2B6:                              ; DATA XREF: OSD_RunAnimationUpdate:off_DF2A8↑o
                move.w  $40(a3),d3

loc_DF2BA:                              ; CODE XREF: OSD_RunAnimationUpdate+B4↓j
                moveq   #1,d0

loc_DF2BC:                              ; CODE XREF: OSD_RunAnimationUpdate+B8↓j
                move.l  d0,$3A(a3)
                bra.w   loc_DF522
; ---------------------------------------------------------------------------

loc_DF2C4:                              ; DATA XREF: OSD_RunAnimationUpdate+7E↑o
                move.w  $40(a3),d3
                bra.w   loc_DF522
; ---------------------------------------------------------------------------

loc_DF2CC:                              ; DATA XREF: OSD_RunAnimationUpdate+7A↑o
                                        ; OSD_RunAnimationUpdate+7C↑o
                tst.w   $C(a3)
                bne.s   loc_DF2EC
                move.w  $44(a3),d3
                addq.w  #1,$44(a3)

loc_DF2DA:                              ; CODE XREF: OSD_RunAnimationUpdate+E6↓j
                cmp.w   $40(a3),d3

loc_DF2DE:                              ; CODE XREF: OSD_RunAnimationUpdate+D6↓j
                bne.w   loc_DF522
                tst.w   $C(a3)
                bne.s   loc_DF2BA
                moveq   #2,d0
                bra.s   loc_DF2BC
; ---------------------------------------------------------------------------

loc_DF2EC:                              ; CODE XREF: OSD_RunAnimationUpdate+9E↑j
                addq.w  #2,$44(a3)

loc_DF2F0:                              ; CODE XREF: OSD_RunAnimationUpdate+EC↓j
                move.w  $44(a3),d3
                andi.w  #$FFFE,d3
                move.w  d3,d0
                ext.l   d0
                move.w  $40(a3),d1
                andi.l  #$FFFE,d1
                cmp.l   d1,d0
                bra.s   loc_DF2DE
; ---------------------------------------------------------------------------

loc_DF30A:                              ; DATA XREF: OSD_RunAnimationUpdate+78↑o
                tst.w   $C(a3)
                bne.s   loc_DF31A
                move.w  $44(a3),d3
                subq.w  #1,$44(a3)
                bra.s   loc_DF2DA
; ---------------------------------------------------------------------------

loc_DF31A:                              ; CODE XREF: OSD_RunAnimationUpdate+DC↑j
                subq.w  #2,$44(a3)
                bra.s   loc_DF2F0
; ---------------------------------------------------------------------------

loc_DF320:                              ; DATA XREF: OSD_RunAnimationUpdate+80↑o
                move.w  $40(a3),d3
                addq.w  #1,$44(a3)
                cmpi.w  #3,$44(a3)
                blt.w   loc_DF522
                addq.w  #1,$42(a3)
                move.w  $42(a3),d0
                cmp.w   $3E(a3),d0
                bne.s   loc_DF350
                tst.w   $C(a3)
                bne.s   loc_DF34A
                moveq   #2,d0
                bra.s   loc_DF34C
; ---------------------------------------------------------------------------

loc_DF34A:                              ; CODE XREF: OSD_RunAnimationUpdate+112↑j
                moveq   #1,d0

loc_DF34C:                              ; CODE XREF: OSD_RunAnimationUpdate+116↑j
                move.l  d0,$3A(a3)

loc_DF350:                              ; CODE XREF: OSD_RunAnimationUpdate+10C↑j
                clr.w   $44(a3)
                bra.w   loc_DF522
; ---------------------------------------------------------------------------

loc_DF358:                              ; DATA XREF: OSD_RunAnimationUpdate+82↑o
                move.w  $40(a3),d3
                addq.w  #1,$44(a3)
                cmpi.w  #3,$44(a3)
                blt.w   loc_DF522
                tst.w   $C(a3)
                bne.s   loc_DF374
                moveq   #2,d0
                bra.s   loc_DF376
; ---------------------------------------------------------------------------

loc_DF374:                              ; CODE XREF: OSD_RunAnimationUpdate+13C↑j
                moveq   #1,d0

loc_DF376:                              ; CODE XREF: OSD_RunAnimationUpdate+140↑j
                move.l  d0,$3A(a3)
                move.w  #2,$44(a3)
                bra.w   loc_DF522
; ---------------------------------------------------------------------------

loc_DF384:                              ; CODE XREF: OSD_RunAnimationUpdate+50↑j
                moveq   #3,d0
                cmp.l   4(a3),d0
                bne.s   loc_DF3FE
                tst.w   (s_OSD_first_line_mode).l
                beq.s   loc_DF3CC
                move.l  ($FF5738).l,d0
                cmp.l   (s_bonus_stage_score).l,d0
                beq.w   loc_DF52E
                move.l  a3,d0
                moveq   #$12,d1
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     BonusStage_Multiball_UpdateScoreString

loc_DF3B2:                              ; CODE XREF: OSD_RunAnimationUpdate+1CA↓j
                move.l  a3,d0
                moveq   #$12,d1
                add.l   d1,d0
                move.l  d0,-(sp)
                bsr.w   Util_strlen
                addq.l  #8,sp
                move.w  d0,$3E(a3)
                move.w  $40(a3),d0
                bra.w   loc_DF524
; ---------------------------------------------------------------------------

loc_DF3CC:                              ; CODE XREF: OSD_RunAnimationUpdate+160↑j
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #$FF575C,a0
                move.l  (a0,d0.w),d0
                cmp.l   ($FF5738).l,d0
                beq.w   loc_DF52E
                move.l  a3,d0
                moveq   #$12,d1
                add.l   d1,d0
                move.l  d0,-(sp)
                bsr.w   OSD_FormatPlayerStatus
                bra.s   loc_DF3B2
; ---------------------------------------------------------------------------

loc_DF3FE:                              ; CODE XREF: OSD_RunAnimationUpdate+158↑j
                subq.w  #1,$C(a3)
                bgt.w   loc_DF52E
                moveq   #2,d0
                move.l  d0,$3A(a3)
                move.w  $40(a3),$44(a3)
                clr.w   ($FF5734).l
                clr.w   $46(a3)
                move.w  $40(a3),d0
                move.l  d0,-(sp)
                move.l  a3,-(sp)
                bsr.w   OSD_ProcessAnimationForMsg
                addq.l  #8,sp
                move.w  #1,$C(a3)
                bra.w   loc_DF52E
; ---------------------------------------------------------------------------

loc_DF434:                              ; CODE XREF: OSD_RunAnimationUpdate+58↑j
                move.l  $E(a3),d0
                moveq   #6,d1
                cmp.l   d1,d0
                bhi.w   loc_DF512
                add.l   d0,d0
                move.w  off_DF44A(pc,d0.l),d0
                jmp     off_DF44A(pc,d0.w)
; ---------------------------------------------------------------------------
off_DF44A:      dc.w loc_DF458-*        ; DATA XREF: OSD_RunAnimationUpdate+210↑r
                                        ; OSD_RunAnimationUpdate:off_DF44A↓o ...
                dc.w loc_DF488-off_DF44A
                dc.w loc_DF464-off_DF44A
                dc.w loc_DF488-off_DF44A
                dc.w loc_DF50E-off_DF44A
                dc.w loc_DF4B2-off_DF44A
                dc.w loc_DF50E-off_DF44A
; ---------------------------------------------------------------------------

loc_DF458:                              ; DATA XREF: OSD_RunAnimationUpdate:off_DF44A↑o
                move.w  (s_OSD_msg_width_in_tiles).l,d3

loc_DF45E:                              ; CODE XREF: OSD_RunAnimationUpdate+254↓j
                                        ; OSD_RunAnimationUpdate+27E↓j
                clr.l   (a3)
                bra.w   loc_DF512
; ---------------------------------------------------------------------------

loc_DF464:                              ; DATA XREF: OSD_RunAnimationUpdate+21C↑o
                tst.w   $C(a3)
                bne.s   loc_DF474
                move.w  $44(a3),d3
                addq.w  #1,$44(a3)
                bra.s   loc_DF47C
; ---------------------------------------------------------------------------

loc_DF474:                              ; CODE XREF: OSD_RunAnimationUpdate+236↑j
                addq.w  #2,$44(a3)
                move.w  $44(a3),d3

loc_DF47C:                              ; CODE XREF: OSD_RunAnimationUpdate+240↑j
                cmp.w   (s_OSD_msg_width_in_tiles).l,d3
                ble.w   loc_DF512
                bra.s   loc_DF45E
; ---------------------------------------------------------------------------

loc_DF488:                              ; DATA XREF: OSD_RunAnimationUpdate+21A↑o
                                        ; OSD_RunAnimationUpdate+21E↑o
                tst.w   $C(a3)
                bne.s   loc_DF498
                move.w  $44(a3),d3
                subq.w  #1,$44(a3)
                bra.s   loc_DF4A0
; ---------------------------------------------------------------------------

loc_DF498:                              ; CODE XREF: OSD_RunAnimationUpdate+25A↑j
                subq.w  #2,$44(a3)
                move.w  $44(a3),d3

loc_DF4A0:                              ; CODE XREF: OSD_RunAnimationUpdate+264↑j
                move.w  d3,d0
                ext.l   d0
                move.w  $3E(a3),d1
                ext.l   d1
                neg.l   d1
                cmp.l   d1,d0
                bge.s   loc_DF512
                bra.s   loc_DF45E
; ---------------------------------------------------------------------------

loc_DF4B2:                              ; DATA XREF: OSD_RunAnimationUpdate+222↑o
                move.w  $40(a3),d3
                cmpi.w  #4,$46(a3)
                ble.s   loc_DF512
                clr.w   d2
                lea     (a3,d2.w),a0
                lea     $13(a0),a0
                movea.l a0,a2
                bra.s   loc_DF4D4
; ---------------------------------------------------------------------------

loc_DF4CC:                              ; CODE XREF: OSD_RunAnimationUpdate+2A4↓j
                movea.w d2,a0
                move.b  (a2)+,$12(a3,a0.w)
                addq.w  #1,d2

loc_DF4D4:                              ; CODE XREF: OSD_RunAnimationUpdate+298↑j
                tst.b   (a2)
                bne.s   loc_DF4CC
                tst.w   d2
                bne.s   loc_DF4E0
                clr.l   (a3)
                bra.s   loc_DF4F0
; ---------------------------------------------------------------------------

loc_DF4E0:                              ; CODE XREF: OSD_RunAnimationUpdate+2A8↑j
                movea.w d2,a0
                clr.b   $11(a3,a0.w)
                cmpi.w  #1,d2
                bne.s   loc_DF4F0
                clr.b   $13(a3)

loc_DF4F0:                              ; CODE XREF: OSD_RunAnimationUpdate+2AC↑j
                                        ; OSD_RunAnimationUpdate+2B8↑j
                move.l  a3,d0
                moveq   #$12,d1
                add.l   d1,d0
                move.l  d0,-(sp)
                bsr.w   Util_strlen
                addq.l  #4,sp
                ext.l   d0
                move.w  $3E(a3),d1
                ext.l   d1
                sub.l   d0,d1
                asr.l   #1,d1
                add.w   d1,d3
                bra.s   loc_DF512
; ---------------------------------------------------------------------------

loc_DF50E:                              ; DATA XREF: OSD_RunAnimationUpdate+220↑o
                                        ; OSD_RunAnimationUpdate+224↑o
                move.w  $40(a3),d3

loc_DF512:                              ; CODE XREF: OSD_RunAnimationUpdate+20A↑j
                                        ; OSD_RunAnimationUpdate+22E↑j ...
                tst.l   (a3)
                bne.s   loc_DF522
                bsr.w   RunOSDUpdate
                tst.b   d0
                beq.s   loc_DF52E
                bra.w   loc_DF794
; ---------------------------------------------------------------------------

loc_DF522:                              ; CODE XREF: OSD_RunAnimationUpdate+68↑j
                                        ; OSD_RunAnimationUpdate+8E↑j ...
                move.w  d3,d0

loc_DF524:                              ; CODE XREF: OSD_RunAnimationUpdate+196↑j
                move.l  d0,-(sp)
                move.l  a3,-(sp)
                bsr.w   OSD_ProcessAnimationForMsg
                addq.l  #8,sp

loc_DF52E:                              ; CODE XREF: OSD_RunAnimationUpdate+20↑j
                                        ; OSD_RunAnimationUpdate+5C↑j ...
                subq.w  #1,($FF5734).l
                bgt.w   loc_DF794
                move.w  #1,($FF5734).l
                move.w  (s_OSD_current_msg_id).l,d0
                move.w  d0,d1
                lsl.w   #3,d0
                add.w   d1,d0
                lsl.w   #3,d0
                OSD_MSG_BASE a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                movea.l #$FF4204,a2
                move.w  2(a3),d0
                add.w   d0,d0
                movea.l #rom_OSD_msg_scanline_colour_table_line_0,a0
                lea     (a0,d0.w),a0
                move.l  a0,var_4(a6)
                move.w  2(a3),d0
                add.w   d0,d0
                movea.l #rom_OSD_msg_scanline_colour_table_line_1,a0
                lea     (a0,d0.w),a0
                move.l  a0,var_8(a6)
                move.w  2(a3),d0
                add.w   d0,d0
                movea.l #rom_OSD_msg_scanline_colour_table_line_2,a0
                lea     (a0,d0.w),a0
                movea.l a0,a5
                move.w  2(a3),d0
                add.w   d0,d0
                movea.l #rom_OSD_msg_scanline_colour_table_line_3,a0
                lea     (a0,d0.w),a0
                movea.l a0,a4
                tst.l   $3A(a3)
                bne.s   loc_DF60A
                moveq   #4,d0
                cmp.l   8(a3),d0
                bne.s   loc_DF60A
                addq.w  #1,$46(a3)
                move.w  $46(a3),d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #4,d1
                cmp.l   d1,d0
                bhi.s   loc_DF5E0
                add.l   d0,d0
                move.w  off_DF5D6(pc,d0.l),d0
                jmp     off_DF5D6(pc,d0.w)
; ---------------------------------------------------------------------------
off_DF5D6:      dc.w loc_DF5F6-*        ; DATA XREF: OSD_RunAnimationUpdate+39C↑r
                                        ; OSD_RunAnimationUpdate:off_DF5D6↓o ...
                dc.w loc_DF5EE-off_DF5D6
                dc.w loc_DF5EA-off_DF5D6
                dc.w loc_DF5E6-off_DF5D6
                dc.w loc_DF5E0-off_DF5D6
; ---------------------------------------------------------------------------

loc_DF5E0:                              ; CODE XREF: OSD_RunAnimationUpdate+398↑j
                                        ; DATA XREF: OSD_RunAnimationUpdate+3AC↑o
                moveq   #1,d0
                move.l  d0,$3A(a3)

loc_DF5E6:                              ; DATA XREF: OSD_RunAnimationUpdate+3AA↑o
                move.w  (a4),$1E(a2)

loc_DF5EA:                              ; DATA XREF: OSD_RunAnimationUpdate+3A8↑o
                move.w  (a5),$1C(a2)

loc_DF5EE:                              ; DATA XREF: OSD_RunAnimationUpdate+3A6↑o
                movea.l var_8(a6),a0
                move.w  (a0),$1A(a2)

loc_DF5F6:                              ; DATA XREF: OSD_RunAnimationUpdate:off_DF5D6↑o
                movea.l var_4(a6),a0
                move.w  (a0),$18(a2)

loc_DF5FE:                              ; CODE XREF: OSD_RunAnimationUpdate+428↓j
                move.w  #3,($FF5734).l
                bra.w   loc_DF78C
; ---------------------------------------------------------------------------

loc_DF60A:                              ; CODE XREF: OSD_RunAnimationUpdate+37E↑j
                                        ; OSD_RunAnimationUpdate+386↑j
                moveq   #2,d0
                cmp.l   $3A(a3),d0
                bne.s   loc_DF65C
                moveq   #4,d0
                cmp.l   $E(a3),d0
                bne.s   loc_DF65C
                addq.w  #1,$46(a3)
                move.w  $46(a3),d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #4,d1
                cmp.l   d1,d0
                bhi.s   loc_DF640
                add.l   d0,d0
                move.w  off_DF636(pc,d0.l),d0
                jmp     off_DF636(pc,d0.w)
; ---------------------------------------------------------------------------
off_DF636:      dc.w loc_DF654-*        ; DATA XREF: OSD_RunAnimationUpdate+3FC↑r
                                        ; OSD_RunAnimationUpdate:off_DF636↓o ...
                dc.w loc_DF64E-off_DF636
                dc.w loc_DF648-off_DF636
                dc.w loc_DF642-off_DF636
                dc.w loc_DF640-off_DF636
; ---------------------------------------------------------------------------

loc_DF640:                              ; CODE XREF: OSD_RunAnimationUpdate+3F8↑j
                                        ; DATA XREF: OSD_RunAnimationUpdate+40C↑o
                clr.l   (a3)

loc_DF642:                              ; DATA XREF: OSD_RunAnimationUpdate+40A↑o
                move.w  4(a2),$18(a2)

loc_DF648:                              ; DATA XREF: OSD_RunAnimationUpdate+408↑o
                move.w  4(a2),$1A(a2)

loc_DF64E:                              ; DATA XREF: OSD_RunAnimationUpdate+406↑o
                move.w  4(a2),$1C(a2)

loc_DF654:                              ; DATA XREF: OSD_RunAnimationUpdate:off_DF636↑o
                move.w  4(a2),$1E(a2)
                bra.s   loc_DF5FE
; ---------------------------------------------------------------------------

loc_DF65C:                              ; CODE XREF: OSD_RunAnimationUpdate+3DE↑j
                                        ; OSD_RunAnimationUpdate+3E6↑j
                moveq   #2,d0
                cmp.l   $3A(a3),d0
                bne.s   loc_DF6A0
                moveq   #5,d0
                cmp.l   $E(a3),d0
                bne.s   loc_DF6A0
                addq.w  #1,$46(a3)
                move.w  $46(a3),d0
                ext.l   d0
                moveq   #2,d1
                cmp.w   d1,d0
                beq.s   loc_DF682
                moveq   #1,d1
                cmp.w   d1,d0
                beq.s   loc_DF688

loc_DF682:                              ; CODE XREF: OSD_RunAnimationUpdate+448↑j
                move.w  4(a2),$1A(a2)

loc_DF688:                              ; CODE XREF: OSD_RunAnimationUpdate+44E↑j
                move.w  4(a2),$18(a2)

loc_DF68E:                              ; CODE XREF: OSD_RunAnimationUpdate+4BC↓j
                move.w  4(a2),$1E(a2)

loc_DF694:                              ; CODE XREF: OSD_RunAnimationUpdate+4D6↓j
                move.w  #4,($FF5734).l
                bra.w   loc_DF78C
; ---------------------------------------------------------------------------

loc_DF6A0:                              ; CODE XREF: OSD_RunAnimationUpdate+430↑j
                                        ; OSD_RunAnimationUpdate+438↑j
                moveq   #2,d0
                cmp.l   $3A(a3),d0
                bne.s   loc_DF70A
                moveq   #6,d0
                cmp.l   $E(a3),d0
                bne.s   loc_DF70A
                addq.w  #1,$46(a3)
                move.w  $46(a3),d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #6,d1
                cmp.l   d1,d0
                bhi.s   loc_DF6DA
                add.l   d0,d0
                move.w  off_DF6CC(pc,d0.l),d0
                jmp     off_DF6CC(pc,d0.w)
; ---------------------------------------------------------------------------
off_DF6CC:      dc.w loc_DF6DC-*        ; DATA XREF: OSD_RunAnimationUpdate+492↑r
                                        ; OSD_RunAnimationUpdate:off_DF6CC↓o ...
                dc.w loc_DF6F0-off_DF6CC
                dc.w loc_DF6DC-off_DF6CC
                dc.w loc_DF6F0-off_DF6CC
                dc.w loc_DF6DC-off_DF6CC
                dc.w loc_DF6F0-off_DF6CC
                dc.w loc_DF6DA-off_DF6CC
; ---------------------------------------------------------------------------

loc_DF6DA:                              ; CODE XREF: OSD_RunAnimationUpdate+48E↑j
                                        ; DATA XREF: OSD_RunAnimationUpdate+4A6↑o
                clr.l   (a3)

loc_DF6DC:                              ; DATA XREF: OSD_RunAnimationUpdate:off_DF6CC↑o
                                        ; OSD_RunAnimationUpdate+49E↑o ...
                move.w  4(a2),$18(a2)
                move.w  4(a2),$1A(a2)
                move.w  4(a2),$1C(a2)
                bra.s   loc_DF68E
; ---------------------------------------------------------------------------

loc_DF6F0:                              ; DATA XREF: OSD_RunAnimationUpdate+49C↑o
                                        ; OSD_RunAnimationUpdate+4A0↑o ...
                movea.l var_4(a6),a0
                move.w  (a0),$18(a2)
                movea.l var_8(a6),a0
                move.w  (a0),$1A(a2)
                move.w  (a5),$1C(a2)
                move.w  (a4),$1E(a2)
                bra.s   loc_DF694
; ---------------------------------------------------------------------------

loc_DF70A:                              ; CODE XREF: OSD_RunAnimationUpdate+474↑j
                                        ; OSD_RunAnimationUpdate+47C↑j
                move.l  4(a3),d0
                moveq   #4,d1
                cmp.l   d1,d0
                bhi.s   loc_DF78C
                add.l   d0,d0
                move.w  off_DF71E(pc,d0.l),d0
                jmp     off_DF71E(pc,d0.w)
; ---------------------------------------------------------------------------
off_DF71E:      dc.w loc_DF728-*        ; DATA XREF: OSD_RunAnimationUpdate+4E4↑r
                                        ; OSD_RunAnimationUpdate:off_DF71E↓o ...
                dc.w loc_DF742-off_DF71E
                dc.w loc_DF76A-off_DF71E
                dc.w loc_DF728-off_DF71E
                dc.w loc_DF728-off_DF71E
; ---------------------------------------------------------------------------

loc_DF728:                              ; CODE XREF: OSD_RunAnimationUpdate+51C↓j
                                        ; DATA XREF: OSD_RunAnimationUpdate:off_DF71E↑o ...
                movea.l var_4(a6),a0
                move.w  (a0),$18(a2)
                movea.l var_8(a6),a0
                move.w  (a0),$1A(a2)
                move.w  (a5),$1C(a2)
                move.w  (a4),$1E(a2)
                bra.s   loc_DF78C
; ---------------------------------------------------------------------------

loc_DF742:                              ; DATA XREF: OSD_RunAnimationUpdate+4EE↑o
                move.w  $46(a3),d0
                addq.w  #1,$46(a3)
                andi.w  #4,d0
                beq.s   loc_DF728
                move.w  4(a2),$18(a2)
                move.w  4(a2),$1A(a2)
                move.w  4(a2),$1C(a2)
                move.w  4(a2),$1E(a2)
                bra.s   loc_DF78C
; ---------------------------------------------------------------------------

loc_DF76A:                              ; DATA XREF: OSD_RunAnimationUpdate+4F0↑o
                move.w  $18(a2),d2
                move.w  $1A(a2),$18(a2)
                move.w  $1C(a2),$1A(a2)
                move.w  $1E(a2),$1C(a2)
                move.w  d2,$1E(a2)
                move.w  #$C,($FF5734).l

loc_DF78C:                              ; CODE XREF: OSD_RunAnimationUpdate+3D4↑j
                                        ; OSD_RunAnimationUpdate+46A↑j ...
                tst.l   (a3)
                bne.s   loc_DF794
                bsr.w   RunOSDUpdate

loc_DF794:                              ; CODE XREF: OSD_RunAnimationUpdate+2EC↑j
                                        ; OSD_RunAnimationUpdate+302↑j ...
                ori.w   #8,(s_level_data_load_status_flags).l

loc_DF79C:                              ; CODE XREF: OSD_RunAnimationUpdate+E↑j
                movem.l var_20(a6),d2-d3/a2-a5
                unlk    a6
                rts
; End of function OSD_RunAnimationUpdate
