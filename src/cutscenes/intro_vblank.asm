; ---------------------------------------------------------------------------
; Intro VBlank callbacks (water and layer plane animation)
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------


; ---------------------------------------------------------------------------
VBlankCallback___IntroCutscene_AnimateWater:     dc.b 0                  ; DATA XREF: IntroCutscene_Prologue+F2↑o
                                        ; IntroCutscene_Prologue+166↑o
                dc.b $FF, $F8, $76

; =============== S U B R O U T I N E =======================================


IntroCutscene_AnimateWater:

var_2           = -2

                move.w  ($FFF2C4).l,d0
                andi.w  #3,d0
                beq.s   loc_F43EE
                rts
; ---------------------------------------------------------------------------

loc_F43EE:                              ; CODE XREF: IntroCutscene_AnimateWater+A↑j
                lea     ($C00000).l,a1
                lea     -$10(sp),sp
                movea.w #6,a0
                jsr     VDP_CRAMReadOne
                movea.l sp,a0
                move.w  d0,(a0)+
                move.l  (a1),(a0)+
                move.l  (a1),(a0)+
                move.l  (a1),(a0)+
                move.w  (a1),(a0)
                move.w  -6(a0),d0
                movea.w #6,a0
                jsr     VDP_CRAMWriteOne    ; (assembly) VDP_CRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to CRAM address a0.w
                move.l  (sp)+,(a1)
                move.l  (sp)+,(a1)
                addq.w  #2,sp
                move.w  6+var_2(sp),(a1)
                move.l  (sp)+,(a1)
                addq.w  #2,sp
                rts
; End of function IntroCutscene_AnimateWater

; ---------------------------------------------------------------------------
byte_F442C:     dc.b 0                  ; DATA XREF: Cutscene_MountMobius+10C↑o
                                        ; Cutscene_MountMobius+188↑o ...
                dc.b $FF, $F8, $76

; =============== S U B R O U T I N E =======================================


sub_F4430:

var_4           = -4
var_2           = -2

                move.w  ($FFF2C4).l,d0
                andi.w  #3,d0
                beq.s   loc_F443E
                rts
; ---------------------------------------------------------------------------

loc_F443E:                              ; CODE XREF: sub_F4430+A↑j
                lea     ($C00000).l,a1
                lea     -6(sp),sp
                movea.w #$10,a0
                jsr     VDP_CRAMReadOne
                movea.l sp,a0
                move.w  d0,(a0)+
                move.l  (a1),(a0)
                btst    #2,($FFF2C5).l
                bne.s   loc_F4476
                move.w  6+var_2(sp),d0
                movea.w #$10,a0
                jsr     VDP_CRAMWriteOne    ; (assembly) VDP_CRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to CRAM address a0.w
                move.l  (sp)+,(a1)
                addq.w  #2,sp
                rts
; ---------------------------------------------------------------------------

loc_F4476:                              ; CODE XREF: sub_F4430+30↑j
                move.w  6+var_4(sp),d0
                movea.w #$10,a0
                jsr     VDP_CRAMWriteOne    ; (assembly) VDP_CRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to CRAM address a0.w
                move.w  6+var_2(sp),(a1)
                move.w  (sp),(a1)
                addq.w  #6,sp
                rts
; End of function sub_F4430

; ---------------------------------------------------------------------------
VBlankCallback___IntroCutscene_AnimateLayerPlanes:     dc.w $FF                ; DATA XREF: Cutscene_MountMobius+100↑o
                                        ; Cutscene_MountMobius+17C↑o ...
                dc.b $F8, $7A

; =============== S U B R O U T I N E =======================================


IntroCutscene_AnimateLayerPlanes:

var_12          = -$12
var_10          = -$10
var_E           = -$E
var_C           = -$C
var_A           = -$A
var_8           = -8
var_6           = -6
var_4           = -4
var_2           = -2

                lea     ($C00000).l,a1
                lea     -$14(sp),sp
                movea.w #$48,a0 ; 'H'
                jsr     VDP_CRAMReadOne
                movea.l sp,a0
                move.w  d0,(a0)+
                move.l  (a1),(a0)+
                move.l  (a1),(a0)+
                move.l  (a1),(a0)+
                move.l  (a1),(a0)+
                move.w  (a1),(a0)
                move.l  (s_vblank_callback_frame_counter).l,d0
                divu.w  #5,d0
                swap    d0
                or.w    d0,d0
                bne.s   loc_F44CE
                move.w  (sp),d0
                move.w  $14+var_12(sp),(sp)
                move.w  d0,$14+var_12(sp)

loc_F44CE:                              ; CODE XREF: IntroCutscene_AnimateLayerPlanes+30↑j
                move.w  ($FFF2C4).l,d0
                andi.w  #1,d0
                bne.s   loc_F44E8
                move.w  $14+var_10(sp),d0
                move.w  $14+var_E(sp),$14+var_10(sp)
                move.w  d0,$14+var_E(sp)

loc_F44E8:                              ; CODE XREF: IntroCutscene_AnimateLayerPlanes+46↑j
                move.l  (s_vblank_callback_frame_counter).l,d0
                divu.w  #3,d0
                swap    d0
                or.w    d0,d0
                bne.s   loc_F4520
                move.w  $14+var_8(sp),d0
                move.w  $14+var_A(sp),$14+var_8(sp)
                move.w  $14+var_C(sp),$14+var_A(sp)
                move.w  d0,$14+var_C(sp)
                move.w  $14+var_2(sp),d0
                move.w  $14+var_4(sp),$14+var_2(sp)
                move.w  $14+var_6(sp),$14+var_4(sp)
                move.w  d0,$14+var_6(sp)

loc_F4520:                              ; CODE XREF: IntroCutscene_AnimateLayerPlanes+64↑j
                move.w  (sp)+,d0
                movea.w #$48,a0 ; 'H'
                jsr     VDP_CRAMWriteOne    ; (assembly) VDP_CRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to CRAM address a0.w
                move.l  (sp)+,(a1)
                move.l  (sp)+,(a1)
                move.l  (sp)+,(a1)
                move.l  (sp)+,(a1)
                move.w  (sp)+,(a1)
                rts
; End of function IntroCutscene_AnimateLayerPlanes
