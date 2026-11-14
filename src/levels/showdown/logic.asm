; ---------------------------------------------------------------------------
; Showdown: RunCollisionAndLogic_Showdown
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


RunCollisionAndLogic_Showdown:                              ; CODE XREF: RunCurrentLevelUpdate+9E↑p
                movem.l a2-a5,-(sp)
                movea.l #$FFAB78,a4
                movea.l #s_game_object_array,a5
                move.w  (s_current_player_index).l,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #4,d0
                sub.w   d1,d0
                movea.l #s_player_data_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a3
                movea.l a4,a0
                moveq   #$4E,d0 ; 'N'
                adda.l  d0,a0
                movea.l a0,a2
                tst.w   (a0)
                bne.s   loc_ED64A
                cmpi.w  #$1C0,$12(a3)
                bge.s   loc_ED64A
                cmpi.w  #$45A,$E(a3)
                bge.s   loc_ED64A
                cmpi.w  #$276,$E(a3)
                ble.s   loc_ED64A
                move.w  #1,($FF5892).l
                pea     (off_4).w
                jsr     GEMS_PlayAudio
                pea     ($2F).w
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp
                move.w  #1,(a2)

loc_ED64A:                              ; CODE XREF: RunCollisionAndLogic_Showdown+36↑j
                                        ; RunCollisionAndLogic_Showdown+3E↑j ...
                cmpi.w  #$1F4,$12(a3)
                ble.s   loc_ED690
                move.w  (s_current_level).l,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #rom_level_data_music_id_array,a0
                move.w  (a0,d0.l),d0
                cmp.w   ($FF548E).l,d0
                beq.s   loc_ED690
                move.w  (s_current_level).l,d0
                ext.l   d0
                add.l   d0,d0
                movea.l #rom_level_data_music_id_array,a0
                move.w  (a0,d0.l),d1
                move.l  d1,-(sp)
                jsr     GEMS_PlayAudio
                addq.l  #4,sp
                clr.w   $4E(a4)

loc_ED690:                              ; CODE XREF: RunCollisionAndLogic_Showdown+78↑j
                                        ; RunCollisionAndLogic_Showdown+94↑j
                movea.l a5,a2
                lea     $7F8(a2),a2
                move.l  a3,-(sp)
                pea     ($5B).w
                pea     (off_8).w
                move.l  a2,-(sp)
                bsr.w   Showdown_OnEventTrigger
                movea.l a5,a2
                lea     $92A(a2),a2
                move.l  a3,-(sp)
                pea     (off_60).w
                pea     (9).w
                move.l  a2,-(sp)
                bsr.w   Showdown_OnEventTrigger
                movea.l a5,a2
                lea     $990(a2),a2
                pea     ($5F).w
                pea     (off_18).w
                move.l  a2,-(sp)
                bsr.w   Showdown_TriggerSwitch_CentreArea
                lea     $2C(sp),sp
                movea.l a5,a2
                lea     $9D4(a2),a2
                pea     ($61).w
                pea     ($19).w
                move.l  a2,-(sp)
                bsr.w   Showdown_TriggerSwitch_CentreArea
                movea.l a5,a2
                lea     $A5C(a2),a2
                pea     ($5F).w
                pea     ($1A).w
                move.l  a2,-(sp)
                bsr.w   Showdown_TriggerSwitch_CentreArea
                movea.l a5,a2
                lea     $A18(a2),a2
                pea     ($61).w
                pea     ($1B).w
                move.l  a2,-(sp)
                bsr.w   Showdown_TriggerSwitch_CentreArea
                movea.l a5,a2
                lea     $85E(a2),a2
                pea     ($5F).w
                pea     (off_1C).w
                move.l  a2,-(sp)
                bsr.w   sub_ED1B6
                lea     $30(sp),sp
                pea     (off_1C).w
                pea     ($AB).w
                bsr.w   sub_ED288
                movea.l a5,a2
                lea     $8C4(a2),a2
                pea     ($61).w
                pea     ($1D).w
                move.l  a2,-(sp)
                bsr.w   sub_ED1B6
                pea     ($1D).w
                pea     (off_AC).w
                bsr.w   sub_ED288
                lea     $1C(sp),sp
                cmpi.b  #1,($FF4019).l
                bne.s   loc_ED7A2
                clr.b   ($FF4019).l
                pea     (dword_3A98).w
                jsr     AwardScore
                movea.l a5,a2
                lea     $1D38(a2),a2
                pea     (off_C0B80).l
                move.l  a2,-(sp)
                jsr     InitialiseAnimationOnGameObject
                clr.l   (a2)
                move.w  #5,$1E(a3)
                move.w  #$FFFC,$22(a3)
                pea     ($38).w
                jsr     GEMS_StartSound
                lea     $10(sp),sp

loc_ED7A2:                              ; CODE XREF: RunCollisionAndLogic_Showdown+188↑j
                movea.l #$FF401C,a0
                movea.l a0,a2
                cmpi.b  #1,(a0)
                bne.s   loc_ED7EC
                clr.b   (a2)
                pea     (dword_3A98).w
                jsr     AwardScore
                movea.l a5,a2
                lea     $1D5A(a2),a2
                pea     (off_C0B80).l
                move.l  a2,-(sp)
                jsr     InitialiseAnimationOnGameObject
                clr.l   (a2)
                move.w  #$FFFB,$1E(a3)
                move.w  #$FFFC,$22(a3)
                pea     ($38).w
                jsr     GEMS_StartSound
                lea     $10(sp),sp

loc_ED7EC:                              ; CODE XREF: RunCollisionAndLogic_Showdown+1D6↑j
                pea     ($56).w
                bsr.w   Showdown_ObjectUpdateUnknown
                pea     ($59).w
                bsr.w   Showdown_ObjectUpdateUnknown
                pea     (off_1C).w
                pea     (off_50).w
                bsr.w   RunTrigger_ReadyToFry
                pea     ($1D).w
                pea     ($53).w
                bsr.w   RunTrigger_ReadyToFry
                pea     ($D).w
                pea     ($51).w
                bsr.w   Level_CheckOSDTrigger
                pea     ($D).w
                pea     ($52).w
                bsr.w   Level_CheckOSDTrigger
                pea     ($D).w
                pea     ($5D).w
                bsr.w   Level_CheckOSDTrigger
                lea     $30(sp),sp
                pea     ($D).w
                pea     ($5E).w
                bsr.w   Level_CheckOSDTrigger
                pea     ($D).w
                pea     ($61).w
                bsr.w   Level_CheckOSDTrigger
                pea     ($D).w
                pea     ($62).w
                bsr.w   Level_CheckOSDTrigger
                pea     ($D).w
                pea     ($67).w
                bsr.w   Level_CheckOSDTrigger
                pea     ($D).w
                pea     ($68).w
                bsr.w   Level_CheckOSDTrigger
                lea     $28(sp),sp
                movea.l a5,a2
                lea     $14DA(a2),a2
                pea     (2).w
                pea     (off_54).w
                move.l  a2,-(sp)
                bsr.w   Level_CheckOSDTrigger_SafetyLids
                movea.l a5,a2
                lea     $17A4(a2),a2
                pea     (2).w
                pea     ($55).w
                move.l  a2,-(sp)
                bsr.w   Level_CheckOSDTrigger_SafetyLids
                movea.l a5,a2
                lea     $1ED0(a2),a2
                pea     (3).w
                pea     ($5F).w
                move.l  a2,-(sp)
                bsr.w   Level_CheckOSDTrigger_SafetyLids
                pea     (3).w
                pea     (off_60).w
                move.l  a2,-(sp)
                bsr.w   Level_CheckOSDTrigger_SafetyLids
                lea     $30(sp),sp
                movea.l a5,a2
                lea     $1E04(a2),a2
                pea     (3).w
                pea     (off_5C).w
                move.l  a2,-(sp)
                bsr.w   Level_CheckOSDTrigger_SafetyLids
                lea     $C(sp),sp
                cmpi.b  #1,($FF40A2).l
                bne.w   loc_ED9BC
                clr.b   ($FF40A2).l
                move.w  #$A6,($FF783E).l
                move.w  #$1E,(s_global_timer_used_in_level_update).l
                pea     ($3A).w
                jsr     GEMS_StartSound
                addq.l  #4,sp
                jsr     sub_EACC2
                jsr     sub_EACA6
                move.w  $42(a4),d0
                subq.w  #1,$42(a4)
                tst.w   d0
                bne.s   loc_ED92C
                clr.w   $42(a4)

loc_ED92C:                              ; CODE XREF: RunCollisionAndLogic_Showdown+34E↑j
                tst.w   $42(a4)
                bne.s   loc_ED93E
                pea     (off_4).w
                jsr     Level_SetState
                addq.l  #4,sp

loc_ED93E:                              ; CODE XREF: RunCollisionAndLogic_Showdown+358↑j
                movea.l a5,a2
                lea     $1CD2(a2),a2
                jsr     Util_rand
                andi.l  #$4000,d0
                move.l  d0,-(sp)
                pea     (off_20).w
                pea     (off_10).w
                jsr     Util_rand
                andi.l  #$F,d0
                movea.l (a2),a0
                move.w  $A(a0),d1
                ext.l   d1
                add.l   d1,d0
                subi.l  #$2A,d0 ; '*'
                move.l  d0,-(sp)
                jsr     Util_rand
                andi.l  #$F,d0
                move.w  $E(a3),d1
                ext.l   d1
                add.l   d1,d0
                subq.l  #4,d0
                move.l  d0,-(sp)
                pea     (off_C130C).l
                move.l  a2,-(sp)
                jsr     AnimObj_CreateInstance
                pea     ($43).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                lea     $24(sp),sp
                move.w  #$3C,($FFF1EA).l ; '<'

loc_ED9BC:                              ; CODE XREF: RunCollisionAndLogic_Showdown+312↑j
                cmpi.w  #$C8,$12(a3)
                ble.s   loc_EDA02
                move.w  6(a4),d0
                subq.w  #1,6(a4)
                tst.w   d0
                bne.s   loc_ED9D4
                clr.w   6(a4)

loc_ED9D4:                              ; CODE XREF: RunCollisionAndLogic_Showdown+3F6↑j
                cmpi.w  #1,6(a4)
                bne.s   loc_ED9E6
                addq.w  #1,4(a4)
                move.w  #1,2(a4)

loc_ED9E6:                              ; CODE XREF: RunCollisionAndLogic_Showdown+402↑j
                cmpi.w  #$1F4,6(a4)
                bne.s   loc_EDA02
                pea     ($37).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp

loc_EDA02:                              ; CODE XREF: RunCollisionAndLogic_Showdown+3EA↑j
                                        ; RunCollisionAndLogic_Showdown+414↑j
                cmpi.w  #1,2(a4)
                bne.w   loc_EDA90
                clr.w   2(a4)
                moveq   #0,d0
                move.w  4(a4),d0
                subq.l  #1,d0
                moveq   #5,d1
                cmp.l   d1,d0
                bhi.s   loc_EDA90
                add.l   d0,d0
                move.w  off_EDA28(pc,d0.l),d0
                jmp     off_EDA28(pc,d0.w)
; ---------------------------------------------------------------------------
off_EDA28:      dc.w loc_EDA34-*        ; DATA XREF: RunCollisionAndLogic_Showdown+448↑r
                                        ; RunCollisionAndLogic_Showdown:off_EDA28↓o ...
                dc.w loc_EDA3C-off_EDA28
                dc.w loc_EDA44-off_EDA28
                dc.w loc_EDA58-off_EDA28
                dc.w loc_EDA7E-off_EDA28
                dc.w loc_EDA86-off_EDA28
; ---------------------------------------------------------------------------

loc_EDA34:                              ; DATA XREF: RunCollisionAndLogic_Showdown:off_EDA28↑o
                jsr     sub_EADCC
                bra.s   loc_EDA90
; ---------------------------------------------------------------------------

loc_EDA3C:                              ; DATA XREF: RunCollisionAndLogic_Showdown+452↑o
                jsr     sub_EAECE
                bra.s   loc_EDA90
; ---------------------------------------------------------------------------

loc_EDA44:                              ; DATA XREF: RunCollisionAndLogic_Showdown+454↑o
                jsr     sub_EAFB6
                jsr     sub_EB084
                move.w  #$5DC,6(a4)
                bra.s   loc_EDA90
; ---------------------------------------------------------------------------

loc_EDA58:                              ; DATA XREF: RunCollisionAndLogic_Showdown+456↑o
                jsr     sub_EAF4E
                jsr     sub_EB01C
                pea     ($32).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp
                clr.w   6(a4)
                bra.s   loc_EDA90
; ---------------------------------------------------------------------------

loc_EDA7E:                              ; DATA XREF: RunCollisionAndLogic_Showdown+458↑o
                jsr     sub_EAD4A
                bra.s   loc_EDA90
; ---------------------------------------------------------------------------

loc_EDA86:                              ; DATA XREF: RunCollisionAndLogic_Showdown+45A↑o
                jsr     sub_EAE4C
                clr.w   4(a4)

loc_EDA90:                              ; CODE XREF: RunCollisionAndLogic_Showdown+430↑j
                                        ; RunCollisionAndLogic_Showdown+444↑j ...
                cmpi.b  #1,($FF40A5).l
                bne.s   loc_EDAD2
                clr.b   ($FF40A5).l
                move.w  #$A9,($FF783E).l
                move.w  #$A,(s_global_timer_used_in_level_update).l
                jsr     sub_EACA6
                pea     ($42).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp
                move.w  #$A,($FFF1EA).l

loc_EDAD2:                              ; CODE XREF: RunCollisionAndLogic_Showdown+4C0↑j
                cmpi.b  #1,($FF40A4).l
                bne.s   loc_EDB14
                clr.b   ($FF40A4).l
                move.w  #$A8,($FF783E).l
                move.w  #$A,(s_global_timer_used_in_level_update).l
                jsr     sub_EACC2
                pea     ($42).w
                jsr     Level_TriggerOSDMessage
                clr.l   -(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #8,sp
                move.w  #$A,($FFF1EA).l

loc_EDB14:                              ; CODE XREF: RunCollisionAndLogic_Showdown+502↑j
                movem.l (sp)+,a2-a5
                rts
; End of function RunCollisionAndLogic_Showdown
