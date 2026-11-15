; Runs OSD/animation updates until the message queue empties

                feature_default FEATURE_OSD_QUEUE_EXTENDED

; =============== S U B R O U T I N E =======================================


OSD_UpdateMessageQueue:                              ; CODE XREF: OptionsMenu_Initialise+19E↑p
                                        ; OptionsMenu_Run+1E8↑p ...

arg_0           =  4

                movem.l d2/a2,-(sp)
                move.l  8+arg_0(sp),d2
                move.w  (s_OSD_current_msg_id).l,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #3,d0
                add.l   d1,d0
                lsl.l   #3,d0
                OSD_MSG_BASE a0
                adda.l  d0,a0
                movea.l a0,a2
                bra.s   loc_FF864
; ---------------------------------------------------------------------------

loc_FF858:                              ; CODE XREF: OSD_UpdateMessageQueue+48↓j
                jsr     RunAnimatedObjectsUpdate
                jsr     OSD_RunAnimationUpdate

loc_FF864:                              ; CODE XREF: OSD_UpdateMessageQueue+22↑j
                tst.w   d2
                beq.s   loc_FF870
                tst.l   (a2)
                bne.s   loc_FF878

loc_FF86C:                              ; CODE XREF: OSD_UpdateMessageQueue+42↓j
                moveq   #0,d0
                bra.s   loc_FF87A
; ---------------------------------------------------------------------------

loc_FF870:                              ; CODE XREF: OSD_UpdateMessageQueue+32↑j
                moveq   #1,d0
                cmp.l   $3A(a2),d0
                beq.s   loc_FF86C

loc_FF878:                              ; CODE XREF: OSD_UpdateMessageQueue+36↑j
                moveq   #1,d0

loc_FF87A:                              ; CODE XREF: OSD_UpdateMessageQueue+3A↑j
                tst.l   d0
                bne.s   loc_FF858
                tst.w   d2
                beq.s   loc_FF8B0
                moveq   #$C,d2
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #$FF4204,a0
                adda.l  d0,a0
                movea.l a0,a2

loc_FF894:                              ; CODE XREF: OSD_UpdateMessageQueue+68↓j
                clr.w   (a2)+
                addq.w  #1,d2
                cmpi.w  #$10,d2
                blt.s   loc_FF894
                pea     (2).w
                jsr     VDP_SetPaletteUploadRequestFlag
                addq.l  #4,sp
                jsr     ScreenTransition_ToBlack

loc_FF8B0:                              ; CODE XREF: OSD_UpdateMessageQueue+4C↑j
                movem.l (sp)+,d2/a2
                rts
; End of function OSD_UpdateMessageQueue
