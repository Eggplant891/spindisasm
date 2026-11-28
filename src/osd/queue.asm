; OSD message queue: queueing, clearing and tile building

                feature_default FEATURE_OSD_QUEUE_EXTENDED
                if FEATURE_OSD_QUEUE_EXTENDED
NUM_OSD_MSGS    = $10   ; the level start queues 11 with the greetings, plus room for in-game messages; slots 3 and up are at s_OSD_msg_array_ext
                endc

                feature_default OPT_OSD_RENDER
                feature_default OPT_OSD_REDRAW

; =============== S U B R O U T I N E =======================================


OSD_FormatPlayerStatus:                              ; CODE XREF: OSD_QueuePlayerStatus+50↓p
                                        ; OSD_RunAnimationUpdate+1C6↓p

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
                move.b  #$50,(a2) ; 'P'
                move.b  ($FF5737).l,d0
                addi.b  #$31,d0 ; '1'
                move.b  d0,1(a2)
                move.b  #$20,2(a2) ; ' '
                move.b  #$40,3(a2) ; '@'
                move.b  $46(a3),d0
                addi.b  #$30,d0 ; '0'
                move.b  d0,4(a2)
                clr.b   5(a2)
                pea     (off_4).w
                move.l  4(a3),-(sp)
                move.l  a2,-(sp)
                bsr.w   Util_NumberValueToString
                lea     $C(sp),sp
                move.l  4(a3),($FF5738).l
                movem.l (sp)+,a2-a3
                rts
; End of function OSD_FormatPlayerStatus


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

OSD_UpdateTilesInRAM:                              ; CODE XREF: RunOSDUpdate+F6↓p
                                        ; OSD_ProcessAnimationForMsg+2C↓p ...

var_24          = -$24
var_8           = -8
var_4           = -4
arg_3           =  $B

                link    a6,#-8
                movem.l d2-d5/a2-a4,-(sp)
                clr.w   d2
                moveq   #0,d0
                move.b  arg_3(a6),d0
                add.l   d0,d0
                movea.l #word_7E45A,a0
                move.w  (a0,d0.l),d3
                move.w  d2,d0
                add.w   d0,d0
                movea.l #$FF009C,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                move.w  (s_OSD_msg_width_in_tiles).l,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2
                move.w  (s_OSD_msg_width_in_tiles).l,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a2,d0.l),a0
                movea.l a0,a4
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #unk_7DE1A,a0
                adda.l  d0,a0
                movea.l a0,a1
                move.l  a1,d0
                addq.l  #8,d0
                move.l  d0,var_4(a6)
                move.l  a1,d0
                moveq   #$10,d1
                add.l   d1,d0
                move.l  d0,var_8(a6)
                move.w  (a1),d3
                add.w   (s_num_tiles_to_load).l,d3
                movea.l var_4(a6),a0
                move.w  (a0),d5
                add.w   (s_num_tiles_to_load).l,d5
                movea.l var_8(a6),a0
                move.w  (a0),d4
                add.w   (s_num_tiles_to_load).l,d4
                if OPT_OSD_RENDER
                ; Optimised: dbf loop in the same 18 bytes (was a cmp.w with the
                ; width in memory on every tile); d2 is not used afterwards
                if OPT_OSD_REDRAW
                jmp     OSD_UpdateTilesInRAM_Fill ; fills two words at a time (src/opt/opt_end.asm)
                dc.w    $FFFF
                else
                move.w  (s_OSD_msg_width_in_tiles).l,d0
                bra.s   loc_DE984
                endc
; ---------------------------------------------------------------------------

loc_DE97C:                              ; CODE XREF: OSD_UpdateTilesInRAM+9E↓j
                move.w  d3,(a3)+
                move.w  d5,(a2)+
                move.w  d4,(a4)+

loc_DE984:                              ; CODE XREF: OSD_UpdateTilesInRAM+8E↑j
                dbf     d0,loc_DE97C
                else
                bra.s   loc_DE984
; ---------------------------------------------------------------------------

loc_DE97C:                              ; CODE XREF: OSD_UpdateTilesInRAM+9E↓j
                move.w  d3,(a3)+
                move.w  d5,(a2)+
                move.w  d4,(a4)+
                addq.w  #1,d2

loc_DE984:                              ; CODE XREF: OSD_UpdateTilesInRAM+8E↑j
                cmp.w   (s_OSD_msg_width_in_tiles).l,d2
                blt.s   loc_DE97C
                endc
OSD_UpdateTilesInRAM_FillDone:
                movem.l var_24(a6),d2-d5/a2-a4
                unlk    a6
                rts
; End of function OSD_UpdateTilesInRAM


; =============== S U B R O U T I N E =======================================


OSD_ClearMessageQueue:                              ; CODE XREF: RunUpdate_TallyScoreAndEndLevel:loc_D496C↑p
                                        ; RunUpdate_TallyScoreAndEndLevel+138↑p ...
                move.l  d2,-(sp)
                clr.b   (s_OSD_should_update_tile_data_flag).l
                clr.b   (s_is_osd_message_in_progress).l
                clr.w   (s_OSD_current_msg_id).l
                clr.w   d2
                move.w  d2,d0
                move.w  d0,d1
                lsl.w   #3,d0
                add.w   d1,d0
                lsl.w   #3,d0
                OSD_MSG_BASE a0
                lea     (a0,d0.w),a0
                movea.l a0,a1

loc_DE9C2:                              ; CODE XREF: OSD_ClearMessageQueue+38↓j
                clr.l   (a1)
                moveq   #$48,d0 ; 'H'
                adda.l  d0,a1
                addq.w  #1,d2
                OSD_MSG_NEXT a1,d2
                cmpi.w  #NUM_OSD_MSGS,d2
                blt.s   loc_DE9C2
                move.l  (sp)+,d2
                rts
; End of function OSD_ClearMessageQueue


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

OSD_QueueMessage:                              ; CODE XREF: AwardScore+CA↑p
                                        ; RunLevelIntro+46↑p ...

var_28          = -$28
arg_0           =  8
arg_4           =  $C
arg_8           =  $10
arg_E           =  $16
arg_10          =  $18
arg_14          =  $1C

                link    a6,#0
                movem.l d2-d7/a2-a5,-(sp)
                move.l  arg_0(a6),d6
                move.l  arg_10(a6),d7
                movea.l arg_14(a6),a3
                movea.l #s_palette_colour_data_array,a4
                movea.l #s_OSD_msg_width_in_tiles,a5
                moveq   #4,d4
                cmp.l   d6,d4
                beq.s   loc_DEA00
                moveq   #3,d4
                cmp.l   d6,d4
                bne.s   loc_DEA04

loc_DEA00:                              ; CODE XREF: OSD_QueueMessage+24↑j
                moveq   #0,d4
                bra.s   loc_DEA06
; ---------------------------------------------------------------------------

loc_DEA04:                              ; CODE XREF: OSD_QueueMessage+2A↑j
                moveq   #1,d4

loc_DEA06:                              ; CODE XREF: OSD_QueueMessage+2E↑j
                move.w  (s_OSD_current_msg_id).l,d2
                clr.w   d3

loc_DEA0E:                              ; CODE XREF: OSD_QueueMessage+1D0↓j
                move.w  d2,d0
                move.w  d0,d1
                lsl.w   #3,d0
                add.w   d1,d0
                lsl.w   #3,d0
                OSD_MSG_BASE a0
                lea     (a0,d0.w),a0
                movea.l a0,a2
                moveq   #4,d5
                cmp.l   (a2),d5
                beq.s   loc_DEA34
                moveq   #3,d5
                cmp.l   (a2),d5
                beq.s   loc_DEA34
                tst.l   (a2)
                bne.s   loc_DEA38

loc_DEA34:                              ; CODE XREF: OSD_QueueMessage+54↑j
                                        ; OSD_QueueMessage+5A↑j
                moveq   #0,d5
                bra.s   loc_DEA3A
; ---------------------------------------------------------------------------

loc_DEA38:                              ; CODE XREF: OSD_QueueMessage+5E↑j
                moveq   #1,d5

loc_DEA3A:                              ; CODE XREF: OSD_QueueMessage+62↑j
                tst.l   (a2)
                beq.s   loc_DEA52
                moveq   #3,d0
                cmp.l   4(a2),d0
                beq.s   loc_DEA52
                tst.w   d4
                beq.w   loc_DEB90
                tst.w   d5
                bne.w   loc_DEB90

loc_DEA52:                              ; CODE XREF: OSD_QueueMessage+68↑j
                                        ; OSD_QueueMessage+70↑j
                move.l  d6,(a2)
                move.l  arg_4(a6),4(a2)
                move.l  arg_8(a6),8(a2)
                move.w  arg_E(a6),$C(a2)
                move.l  d7,$E(a2)
                movea.l a3,a0
                movea.l a2,a1
                moveq   #$12,d0
                adda.l  d0,a1

loc_DEA72:                              ; CODE XREF: OSD_QueueMessage+A0↓j
                move.b  (a0)+,(a1)+
                bne.s   loc_DEA72
                clr.l   $3A(a2)
                move.l  a3,-(sp)
                bsr.w   Util_strlen
                addq.l  #4,sp
                move.w  d0,$3E(a2)
                move.w  (a5),d0
                ext.l   d0
                move.w  $3E(a2),d1
                ext.l   d1
                sub.l   d1,d0
                asr.l   #1,d0
                move.w  d0,$40(a2)
                move.w  $3E(a2),d0
                cmp.w   (a5),d0
                ble.s   loc_DEAB0
                moveq   #1,d0
                move.l  d0,8(a2)
                clr.w   $C(a2)
                moveq   #1,d0
                move.l  d0,$E(a2)

loc_DEAB0:                              ; CODE XREF: OSD_QueueMessage+CA↑j
                move.l  8(a2),d0
                moveq   #6,d1
                cmp.l   d1,d0
                bhi.s   loc_DEAFE
                add.l   d0,d0
                move.w  off_DEAC4(pc,d0.l),d0
                jmp     off_DEAC4(pc,d0.w)
; ---------------------------------------------------------------------------
off_DEAC4:      dc.w loc_DEB0A-*        ; DATA XREF: OSD_QueueMessage+E8↑r
                                        ; OSD_QueueMessage:off_DEAC4↓o ...
                dc.w loc_DEADE-off_DEAC4
                dc.w loc_DEAD2-off_DEAC4
                dc.w loc_DEAE4-off_DEAC4
                dc.w loc_DEAFE-off_DEAC4
                dc.w loc_DEAF0-off_DEAC4
                dc.w loc_DEAF0-off_DEAC4
; ---------------------------------------------------------------------------

loc_DEAD2:                              ; DATA XREF: OSD_QueueMessage+F4↑o
                move.w  $3E(a2),d0

loc_DEAD6:                              ; CODE XREF: OSD_QueueMessage+11A↓j
                neg.w   d0
                move.w  d0,$44(a2)
                bra.s   loc_DEB0A
; ---------------------------------------------------------------------------

loc_DEADE:                              ; DATA XREF: OSD_QueueMessage+F2↑o
                move.w  (a5),$44(a2)
                bra.s   loc_DEB0A
; ---------------------------------------------------------------------------

loc_DEAE4:                              ; DATA XREF: OSD_QueueMessage+F6↑o
                move.w  $3E(a2),d0
                ext.l   d0
                addq.l  #1,d0
                asr.l   #1,d0
                bra.s   loc_DEAD6
; ---------------------------------------------------------------------------

loc_DEAF0:                              ; DATA XREF: OSD_QueueMessage+FA↑o
                                        ; OSD_QueueMessage+FC↑o
                move.w  #$FFFF,$44(a2)
                move.w  #$FFFF,$42(a2)
                bra.s   loc_DEB0A
; ---------------------------------------------------------------------------

loc_DEAFE:                              ; CODE XREF: OSD_QueueMessage+E4↑j
                                        ; DATA XREF: OSD_QueueMessage+F8↑o
                clr.w   $44(a2)
                clr.w   $46(a2)
                clr.w   $42(a2)

loc_DEB0A:                              ; CODE XREF: OSD_QueueMessage+108↑j
                                        ; OSD_QueueMessage+10E↑j ...
                tst.b   (s_is_osd_message_in_progress).l
                beq.s   loc_DEB1A
                cmp.w   (s_OSD_current_msg_id).l,d2
                bne.s   loc_DEB8C

loc_DEB1A:                              ; CODE XREF: OSD_QueueMessage+13C↑j
                moveq   #1,d0
                cmp.l   4(a2),d0
                beq.s   loc_DEB72
                moveq   #4,d0
                cmp.l   8(a2),d0
                beq.s   loc_DEB72
                move.w  2(a2),d0
                add.w   d0,d0
                movea.l #rom_OSD_msg_scanline_colour_table_line_0,a0
                move.w  (a0,d0.w),$58(a4)
                move.w  2(a2),d0
                add.w   d0,d0
                movea.l #rom_OSD_msg_scanline_colour_table_line_1,a0
                move.w  (a0,d0.w),$5A(a4)
                move.w  2(a2),d0
                add.w   d0,d0
                movea.l #rom_OSD_msg_scanline_colour_table_line_2,a0
                move.w  (a0,d0.w),$5C(a4)
                move.w  2(a2),d0
                add.w   d0,d0
                movea.l #rom_OSD_msg_scanline_colour_table_line_3,a0
                move.w  (a0,d0.w),$5E(a4)

loc_DEB72:                              ; CODE XREF: OSD_QueueMessage+14C↑j
                                        ; OSD_QueueMessage+154↑j
                move.w  d2,(s_OSD_current_msg_id).l
                move.b  #1,(s_is_osd_message_in_progress).l
                clr.w   ($FF9982).l
                clr.w   ($FF5734).l

loc_DEB8C:                              ; CODE XREF: OSD_QueueMessage+144↑j
                moveq   #1,d0
                bra.s   loc_DEBAA
; ---------------------------------------------------------------------------

loc_DEB90:                              ; CODE XREF: OSD_QueueMessage+74↑j
                                        ; OSD_QueueMessage+7A↑j
                tst.w   d4
                beq.s   loc_DEBA8
                addq.w  #1,d2
                cmpi.w  #NUM_OSD_MSGS,d2
                blt.s   loc_DEB9E
                clr.w   d2

loc_DEB9E:                              ; CODE XREF: OSD_QueueMessage+1C6↑j
                addq.w  #1,d3
                cmpi.w  #NUM_OSD_MSGS,d3
                blt.w   loc_DEA0E

loc_DEBA8:                              ; CODE XREF: OSD_QueueMessage+1BE↑j
                moveq   #0,d0

loc_DEBAA:                              ; CODE XREF: OSD_QueueMessage+1BA↑j
                movem.l var_28(a6),d2-d7/a2-a5
                unlk    a6
                rts
; End of function OSD_QueueMessage


; =============== S U B R O U T I N E =======================================


OSD_QueuePlayerStatus:                              ; CODE XREF: RunOSDUpdate+E4↓p

arg_0           =  4

                movem.l d2-d3/a2,-(sp)
                move.l  $C+arg_0(sp),d3
                clr.w   d2
                move.w  d2,d0
                move.w  d0,d1
                lsl.w   #3,d0
                add.w   d1,d0
                lsl.w   #3,d0
                OSD_MSG_BASE a0
                lea     (a0,d0.w),a0
                movea.l a0,a2

loc_DEBD4:                              ; CODE XREF: OSD_QueuePlayerStatus+AE↓j
                tst.l   (a2)
                bne.w   loc_DEC58
                moveq   #4,d0
                move.l  d0,(a2)
                moveq   #3,d0
                move.l  d0,4(a2)
                move.l  d3,8(a2)
                clr.w   $C(a2)
                clr.w   $44(a2)
                clr.w   $46(a2)
                clr.w   $42(a2)
                clr.l   $E(a2)
                move.l  a2,d0
                moveq   #$12,d1
                add.l   d1,d0
                move.l  d0,-(sp)
                bsr.w   OSD_FormatPlayerStatus
                clr.l   $3A(a2)
                move.l  a2,d0
                moveq   #$12,d1
                add.l   d1,d0
                move.l  d0,-(sp)
                bsr.w   Util_strlen
                addq.l  #8,sp
                move.w  d0,$3E(a2)
                move.w  (s_OSD_msg_width_in_tiles).l,d0
                ext.l   d0
                move.w  $3E(a2),d1
                ext.l   d1
                sub.l   d1,d0
                asr.l   #1,d0
                move.w  d0,$40(a2)
                clr.w   ($FF9982).l
                clr.w   ($FF5734).l
                move.b  #1,(s_is_osd_message_in_progress).l
                move.w  d2,(s_OSD_current_msg_id).l
                moveq   #$FFFFFFFF,d0
                move.l  d0,($FF5738).l
                bra.s   loc_DEC66
; ---------------------------------------------------------------------------

loc_DEC58:                              ; CODE XREF: OSD_QueuePlayerStatus+22↑j
                moveq   #$48,d0 ; 'H'
                adda.l  d0,a2
                addq.w  #1,d2
                OSD_MSG_NEXT a2,d2
                cmpi.w  #NUM_OSD_MSGS,d2
                blt.w   loc_DEBD4

loc_DEC66:                              ; CODE XREF: OSD_QueuePlayerStatus+A2↑j
                movem.l (sp)+,d2-d3/a2
                rts
; End of function OSD_QueuePlayerStatus
