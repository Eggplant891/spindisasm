; Level OSD messages: Level_TriggerOSDMessage and the level start messages.
; The per-level message sections live in src/levels/<level>/messages.asm.

                feature_default FEATURE_GREETINGS
                feature_default REGION_EU_CODE

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Level_TriggerOSDMessage:                      ; CODE XREF: RunUpdate_ToxicCaves+52A↑p
                                        ; RunUpdate_ToxicCaves+612↑p ...

var_58          = -$58
var_3C          = -$3C
arg_0           =  8

                link    a6,#-$3C
                movem.l d2-d4/a2-a5,-(sp)
                move.l  arg_0(a6),d4
                movea.l #OSD_QueueMessage,a3
                movea.l #GEMS_StartSound,a4
                lea     var_3C(a6),a5
                cmp.w   (s_previously_triggered_osd_message_id).l,d4
                bne.s   loc_DFB08
                moveq   #0,d3
                bra.s   loc_DFB0A
; ---------------------------------------------------------------------------

loc_DFB08:                              ; CODE XREF: Level_TriggerOSDMessage+22↑j
                moveq   #1,d3

loc_DFB0A:                              ; CODE XREF: Level_TriggerOSDMessage+26↑j
                moveq   #0,d2
                cmpi.w  #$64,d4 ; 'd'
                blt.w   ShowOtherMessage
                move.w  d4,d0
                ext.l   d0
                moveq   #$64,d1 ; 'd'
                cmp.w   d1,d0
                beq.s   Alert_GotAnEmerald
                moveq   #$65,d1 ; 'e'
                cmp.w   d1,d0
                beq.s   Alert_AllEmeraldsAwardScore
                moveq   #$66,d1 ; 'f'
                cmp.w   d1,d0
                beq.w   Alert_NotEnoughEmeralds
                bra.w   loc_E193E
; ---------------------------------------------------------------------------

Alert_GotAnEmerald:                     ; CODE XREF: Level_TriggerOSDMessage+3C↑j
                pea     (aEmeraldPower).l ; "** EMERALD POWER **"
                pea     (3).w
                pea     (off_3C).w
                pea     (5).w
                pea     (2).w
                pea     (5).w
                jsr     (a3)
                pea     (a500000).l     ; "500,000"
                pea     (6).w
                pea     (off_3C).w
                pea     (off_4).w
                pea     (2).w
                pea     (7).w
                jsr     (a3)
                ;jmp     EmeraldPitch_PitchUpEmerald
                lea     $30(sp),sp
                if REGION_EU_CODE
                move.l  #$7A120,d2
                else
                move.l  #off_7A120,d2
                endc
                pea     ($E).w

loc_DFB76:                              ; CODE XREF: Level_TriggerOSDMessage+E8↓j
                                        ; Level_TriggerOSDMessage+306↓j ...
                jsr     GEMS_PlayJingle

EmeraldPitch_PitchUpEmerald_Return:
loc_DFB7C:                              ; CODE XREF: Level_TriggerOSDMessage+16E↓j
                addq.l  #4,sp
                bra.w   loc_E193E
; ---------------------------------------------------------------------------

Alert_AllEmeraldsAwardScore:               ; CODE XREF: Level_TriggerOSDMessage+42↑j
                pea     (aAllEmeraldsCol).l ; "ALL EMERALDS COLLECTED"
                pea     (3).w
                pea     (off_3C).w
                pea     (5).w
                pea     (2).w
                pea     (5).w
                jsr     (a3)
                pea     (aTheBossRoomIsO).l ; "THE BOSS ROOM IS OPEN"
                pea     (6).w
                pea     (off_3C).w
                pea     (off_4).w
                pea     (2).w
                pea     (7).w
                jsr     (a3)
                lea     $30(sp),sp
                if REGION_EU_CODE
                move.l  #$F4240,d2
                else
                move.l  #loc_F4240,d2
                endc

loc_DFBC4:                              ; CODE XREF: Level_TriggerOSDMessage+800↓j
                pea     ($17).w
                bra.s   loc_DFB76
; ---------------------------------------------------------------------------

Alert_NotEnoughEmeralds:                ; CODE XREF: Level_TriggerOSDMessage+48↑j
                tst.b   d3
                beq.s   loc_DFC3E
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #$FF579F,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                move.w  (s_current_level).l,d1
                movea.l #rom_level_data_num_emeralds_array,a0
                move.b  (a0,d1.w),d3
                ext.w   d3
                sub.w   d0,d3
                cmpi.w  #1,d3
                ble.s   loc_DFC0C
                pea     (s_suffix_plural_2).l
                bra.s   loc_DFC12
; ---------------------------------------------------------------------------

loc_DFC0C:                              ; CODE XREF: Level_TriggerOSDMessage+122↑j
                pea     (s_suffix_no_plural_2).l

loc_DFC12:                              ; CODE XREF: Level_TriggerOSDMessage+12A↑j
                move.w  d3,d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     (aSorryYouNeedDM).l ; "SORRY, YOU NEED %d MORE EMERALD%s..."
                move.l  a5,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                move.l  a5,-(sp)
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                lea     $28(sp),sp

loc_DFC3E:                              ; CODE XREF: Level_TriggerOSDMessage+EC↑j
                tst.w   (s_current_level).l
                beq.w   loc_E193E
                pea     ($45).w

loc_DFC4C:                              ; CODE XREF: Level_TriggerOSDMessage+260↓j
                                        ; Level_TriggerOSDMessage+290↓j ...
                jsr     (a4)
                bra.w   loc_DFB7C
; ---------------------------------------------------------------------------

ShowOtherMessage:                       ; CODE XREF: Level_TriggerOSDMessage+30↑j
                move.w  (s_current_level).l,d0
                ext.l   d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.w   loc_E193E
                add.l   d0,d0
                move.w  off_DFC6C(pc,d0.l),d0
                jmp     off_DFC6C(pc,d0.w)
; ---------------------------------------------------------------------------
off_DFC6C:      dc.w Messages_TC-*      ; DATA XREF: Level_TriggerOSDMessage+184↑r
                                        ; Level_TriggerOSDMessage:off_DFC6C↓o ...
                dc.w Messages_LP-off_DFC6C
                dc.w Messages_TM-off_DFC6C
                dc.w Messages_Show-off_DFC6C
; ---------------------------------------------------------------------------

                include "src/levels/toxic_caves/messages.asm"
                include "src/levels/lava_powerhouse/messages.asm"
                include "src/levels/the_machine/messages.asm"
                include "src/levels/showdown/messages.asm"

loc_E192E:                              ; CODE XREF: Level_TriggerOSDMessage+942↑j
                                        ; Level_TriggerOSDMessage+1CAE↑j ...
                pea     (3).w

loc_E1932:                              ; CODE XREF: Level_TriggerOSDMessage+9A2↑j
                clr.l   -(sp)

loc_E1934:                              ; CODE XREF: Level_TriggerOSDMessage+8F8↑j
                                        ; Level_TriggerOSDMessage+191A↑j
                pea     (6).w

loc_E1938:                              ; CODE XREF: Level_TriggerOSDMessage+5E2↑j
                                        ; Level_TriggerOSDMessage+73E↑j ...
                jsr     (a3)
                lea     $18(sp),sp

loc_E193E:                              ; CODE XREF: Level_TriggerOSDMessage+4C↑j
                                        ; Level_TriggerOSDMessage+9E↑j ...
                move.l  d2,-(sp)
                jsr     AwardScore
                move.w  d4,(s_previously_triggered_osd_message_id).l
                movem.l var_58(a6),d2-d4/a2-a5
                unlk    a6
                rts
; End of function Level_TriggerOSDMessage


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Level_QueueLevelStartOSDMessages:                             ; CODE XREF: RunLevelIntro+122↑p
                                        ; RunLevelIntro:loc_D4664↑p

var_48          = -$48
ls_messageBuffer= -$3C

                link    a6,#-$3C
                movem.l d2/a2-a3,-(sp)
                lea     ls_messageBuffer(a6),a2
                movea.l #OSD_QueueMessage,a3
                move.w  (s_current_player_index).l,d0
                ext.l   d0
                addq.l  #1,d0
                move.l  d0,-(sp)
                pea     (s_player_start_format_string).l ; "PLAYER %d START"
                move.l  a2,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                move.l  a2,-(sp)
                clr.l   -(sp)
                pea     (off_3C).w
                clr.l   -(sp)
                pea     (1).w
                pea     (6).w
                jsr     (a3)
                lea     $24(sp),sp
                move.w  (s_current_level).l,d0
                lsl.w   #2,d0
                movea.l #rom_level_data_level_name_array,a0
                move.l  (a0,d0.w),-(sp)
                pea     (off_4).w
                pea     (off_28).w
                pea     (5).w
                pea     (2).w
                if FEATURE_GREETINGS
                jmp     DoCustomIntro   ; in place of the next two instructions, which it does itself before
                                        ; queueing the greetings; it returns to CustIntroRtn with d0 set
                else
                pea     (7).w
                jsr     (a3)
                move.w  (s_current_player_index).l,d0
                endc

CustIntroRtn:   move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #$FF579F,a0
                move.b  (a0,d0.w),d0
                ext.w   d0
                move.w  (s_current_level).l,d1
                movea.l #rom_level_data_num_emeralds_array,a0
                move.b  (a0,d1.w),d2
                ext.w   d2
                sub.w   d0,d2
                cmpi.w  #1,d2
                beq.s   loc_E1A00
                pea     (s_suffix_plural).l          ; "S"
                bra.s   loc_E1A06
; ---------------------------------------------------------------------------

loc_E1A00:                              ; CODE XREF: Level_QueueLevelStartOSDMessages+A0↑j
                pea     (s_suffix_no_plural).l

loc_E1A06:                              ; CODE XREF: Level_QueueLevelStartOSDMessages+A8↑j
                move.w  d2,d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     (s_you_need_x_emeralds).l ; "YOU NEED %d EMERALD%s... GOOD LUCK!"
                move.l  a2,-(sp)
                jsr     Util_sprintf         ; void Util_sprintf(char *outputBuffer, char *formatString, ...);
                                        ; A specialized version that only handles %%, %d, and %s with no special flags.
                lea     $28(sp),sp
                tst.w   d2
                beq.s   loc_E1A26
                move.l  a2,-(sp)
                bra.s   loc_E1A2C
; ---------------------------------------------------------------------------

loc_E1A26:                              ; CODE XREF: Level_QueueLevelStartOSDMessages+CA↑j
                pea     (aTheBossRoomIsO).l ; "THE BOSS ROOM IS OPEN"

loc_E1A2C:                              ; CODE XREF: Level_QueueLevelStartOSDMessages+CE↑j
                pea     (1).w
                clr.l   -(sp)
                pea     (1).w
                clr.l   -(sp)
                pea     (6).w
                jsr     (a3)
                movem.l var_48(a6),d2/a2-a3
                unlk    a6
                rts
; End of function Level_QueueLevelStartOSDMessages
