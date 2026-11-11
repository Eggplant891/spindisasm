; Showdown OSD message trigger checks

; =============== S U B R O U T I N E =======================================


Level_CheckOSDTrigger:                              ; CODE XREF: RunCollisionAndLogic_Showdown+244↓p
                                        ; RunCollisionAndLogic_Showdown+250↓p ...

arg_0           =  4
arg_4           =  8

                movem.l d2-d3/a2,-(sp)
                move.l  $C+arg_0(sp),d2
                move.l  $C+arg_4(sp),d3
                movea.l #$FF3FFC,a0
                lea     (a0,d2.w),a0
                movea.l a0,a2
                cmpi.b  #1,(a0)
                bne.s   loc_ED500
                clr.b   (a2)
                move.w  d2,($FF783E).l
                move.w  #$18,(s_global_timer_used_in_level_update).l
                move.w  d3,d0
                move.l  d0,-(sp)
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp

loc_ED500:                              ; CODE XREF: Level_CheckOSDTrigger+1C↑j
                movem.l (sp)+,d2-d3/a2
                rts
; End of function Level_CheckOSDTrigger


; =============== S U B R O U T I N E =======================================


Level_CheckOSDTrigger_SafetyLids:                              ; CODE XREF: RunCollisionAndLogic_Showdown+2B4↓p
                                        ; RunCollisionAndLogic_Showdown+2C8↓p ...

arg_0           =  4
arg_4           =  8
arg_8           =  $C

                movem.l d2-d3/a2-a5,-(sp)
                move.l  $18+arg_8(sp),d2
                move.l  $18+arg_4(sp),d3
                movea.l $18+arg_0(sp),a2
                movea.l #Level_TriggerOSDMessage,a4
                movea.l #AnimObj_SetFlipXEnabled,a5
                movea.l #$FF3FFC,a0
                lea     (a0,d3.w),a0
                movea.l a0,a3
                cmpi.b  #1,(a0)
                bne.w   loc_ED5D2
                clr.b   (a3)
                move.w  d3,($FF783E).l
                move.w  #$18,(s_global_timer_used_in_level_update).l
                cmp.b   9(a2),d2
                ble.s   loc_ED592
                pea     (off_C0D60).l
                moveq   #0,d0
                move.b  $F(a2),d0
                move.b  9(a2),d1
                ext.w   d1
                ext.l   d1
                add.l   d1,d0
                move.l  d0,d1
                lsl.l   #4,d0
                add.l   d1,d0
                add.l   d0,d0
                movea.l #s_game_object_array,a0
                pea     (a0,d0.l)
                jsr     InitialiseAnimationOnGameObject
                addq.l  #8,sp
                addq.b  #1,9(a2)
                cmpi.b  #3,d2
                bne.s   loc_ED58C
                pea     (off_14).w
                bra.s   loc_ED5CE
; ---------------------------------------------------------------------------

loc_ED58C:                              ; CODE XREF: Level_CheckOSDTrigger_SafetyLids+7E↑j
                pea     (off_8).w
                bra.s   loc_ED5CE
; ---------------------------------------------------------------------------

loc_ED592:                              ; CODE XREF: Level_CheckOSDTrigger_SafetyLids+44↑j
                clr.b   9(a2)
                move.l  a2,-(sp)
                jsr     (a5)
                move.l  a2,d0
                moveq   #$22,d1 ; '"'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     (a5)
                addq.l  #8,sp
                cmpi.b  #3,d2
                bne.s   loc_ED5C4
                move.l  a2,d0
                moveq   #$44,d1 ; 'D'
                add.l   d1,d0
                move.l  d0,-(sp)
                jsr     (a5)
                addq.l  #4,sp
                addq.w  #1,($FFF1FC).l
                pea     ($13).w
                bra.s   loc_ED5CE
; ---------------------------------------------------------------------------

loc_ED5C4:                              ; CODE XREF: Level_CheckOSDTrigger_SafetyLids+A4↑j
                addq.w  #1,($FF5756).l
                pea     (7).w

loc_ED5CE:                              ; CODE XREF: Level_CheckOSDTrigger_SafetyLids+84↑j
                                        ; Level_CheckOSDTrigger_SafetyLids+8A↑j ...
                jsr     (a4)
                addq.l  #4,sp

loc_ED5D2:                              ; CODE XREF: Level_CheckOSDTrigger_SafetyLids+2C↑j
                movem.l (sp)+,d2-d3/a2-a5
                rts
; End of function Level_CheckOSDTrigger_SafetyLids
