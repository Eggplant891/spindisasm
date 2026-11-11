; ---------------------------------------------------------------------------
; Toxic Caves: ToxicCavesTrigger_HowAboutARide, ToxicCaves_BarrelObj_OnCollisionWithPlayer
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


ToxicCavesTrigger_HowAboutARide:                              ; CODE XREF: RunTriggerDetection_ToxicCaves:loc_E816E↑p
                                        ; RunTriggerDetection_ToxicCaves:loc_E884C↑p
                move.l  a2,-(sp)
                movea.l #$FF02A9,a2
                tst.b   (s_player_is_motionless).l
                beq.s   loc_E9CE2
                tst.b   ($FF8536).l
                bne.s   loc_E9CE2
                pea     ($1E).w
                jsr     Level_TriggerOSDMessage
                addq.l  #4,sp
                tst.b   (a2)
                bne.s   loc_E9CE4
                pea     (off_14).w
                pea     ($5A).w
                pea     (off_A0).w
                jsr     Camera_MoveToLocationAtSpeed
                lea     $C(sp),sp
                move.b  #1,(a2)
                bra.s   loc_E9CE4
; ---------------------------------------------------------------------------

loc_E9CE2:                              ; CODE XREF: ToxicCavesTrigger_HowAboutARide+E↑j
                                        ; ToxicCavesTrigger_HowAboutARide+16↑j
                clr.b   (a2)

loc_E9CE4:                              ; CODE XREF: ToxicCavesTrigger_HowAboutARide+26↑j
                                        ; ToxicCavesTrigger_HowAboutARide+42↑j
                movea.l (sp)+,a2
                rts
; End of function ToxicCavesTrigger_HowAboutARide


; =============== S U B R O U T I N E =======================================


ToxicCaves_BarrelObj_OnCollisionWithPlayer:                              ; CODE XREF: RunTriggerDetection_ToxicCaves+36E↑p
                                        ; RunTriggerDetection_ToxicCaves+3A6↑p

arg_0           =  4
arg_4           =  8

                move.l  a2,-(sp)
                movea.l 4+arg_0(sp),a2
                movea.l 4+arg_4(sp),a1
                tst.b   $B(a2)
                bne.s   loc_E9D22
                ori.b   #$80,$B(a2)
                movea.l (a2),a0
                move.w  $12(a2),8(a0)
                movea.l (a2),a0
                move.w  8(a0),d0
                movea.l $22(a2),a0
                move.w  d0,8(a0)
                cmpi.b  #3,$47(a1)
                bne.s   loc_E9D22
                move.b  #1,8(a2)

loc_E9D22:                              ; CODE XREF: ToxicCaves_BarrelObj_OnCollisionWithPlayer+E↑j
                                        ; ToxicCaves_BarrelObj_OnCollisionWithPlayer+32↑j
                tst.b   9(a2)
                bne.s   loc_E9D36
                cmpi.b  #3,$47(a1)
                bne.s   loc_E9D36
                move.b  #1,9(a2)

loc_E9D36:                              ; CODE XREF: ToxicCaves_BarrelObj_OnCollisionWithPlayer+3E↑j
                                        ; ToxicCaves_BarrelObj_OnCollisionWithPlayer+46↑j
                movea.l (sp)+,a2
                rts
; End of function ToxicCaves_BarrelObj_OnCollisionWithPlayer
