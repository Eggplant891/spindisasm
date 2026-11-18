; ---------------------------------------------------------------------------
; Intro plane scrolling and tile layouts (Veg-O-Fortress)
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------



; =============== S U B R O U T I N E =======================================


IntroCutscene_ResetTileOffsets:                              ; CODE XREF: IntroCutscene_Prologue+3A↑p
                move.l  a2,-(sp)
                movea.l #s_level_tile_working_data,a0
                clr.w   ($FFF8CE).l
                moveq   #0,d1
                movea.l a0,a1
                addq.l  #2,a1
                movea.l a0,a2

loc_F3624:                              ; CODE XREF: IntroCutscene_ResetTileOffsets+2E↓j
                move.w  #$FF40,d0
                addq.l  #4,a2
                move.w  d0,-4(a2)
                addq.l  #4,a1
                move.w  d0,-4(a1)
                addq.l  #1,d1
                cmpi.l  #$F0,d1
                blt.s   loc_F3624
                move.l  #$B0,d1
                movea.l a0,a1
                lea     $2BC(a1),a1
                movea.l a0,a2
                lea     $2C0(a2),a2

loc_F3650:                              ; CODE XREF: IntroCutscene_ResetTileOffsets+58↓j
                addq.l  #4,a1
                move.w  -4(a1),d0
                addq.w  #2,d0
                addq.l  #4,a2
                move.w  d0,-4(a2)
                addq.l  #1,d1
                cmpi.l  #$E0,d1
                blt.s   loc_F3650
                move.l  a0,-(sp)
                jsr     LoadToVRAM_Unknown_1
                addq.l  #4,sp
                movea.l (sp)+,a2
                rts
; End of function IntroCutscene_ResetTileOffsets


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

IntroCutscene_UpdateVegOFortress:                              ; DATA XREF: ROM:0009A5DC↑o
                                        ; ROM:0009A60C↑o

var_18          = -$18
var_4           = -4
var_2           = -2
arg_0           =  8

                link    a6,#-4
                movem.l d2/a2-a5,-(sp)
                move.l  arg_0(a6),d2
                movea.l #VDP_LoadToVRAM_Unknown2,a5
                movea.l #s_level_tile_working_data,a4
                tst.l   d2
                bne.s   loc_F36B0
                move.l  a4,-(sp)
                jsr     (a5)
                addq.l  #4,sp
                moveq   #0,d2
                movea.l a4,a2

loc_F369C:                              ; CODE XREF: IntroCutscene_UpdateVegOFortress+34↓j
                addq.l  #4,a2
                addq.w  #1,-4(a2)
                addq.l  #1,d2
                cmpi.l  #$B0,d2
                blt.s   loc_F369C
                bra.w   loc_F3758
; ---------------------------------------------------------------------------

loc_F36B0:                              ; CODE XREF: IntroCutscene_UpdateVegOFortress+1A↑j
                addq.w  #1,($FFF8CE).l
                pea     var_4(a6)
                jsr     sub_F3FE6
                move.w  ($FFF8CE).l,d0
                ext.l   d0
                move.l  d0,d1
                lsl.l   #2,d0
                add.l   d1,d0
                lsl.l   #4,d0
                move.l  #$D8,d1
                jsr     Math_Divide
                move.w  d0,var_2(a6)
                pea     var_4(a6)
                jsr     VDP_LoadToVRAM_Unknown1
                addq.l  #8,sp
                moveq   #1,d0
                cmp.l   d0,d2
                beq.s   loc_F36FA
                moveq   #2,d0
                cmp.l   d0,d2
                beq.s   loc_F3718
                bra.s   loc_F3758
; ---------------------------------------------------------------------------

loc_F36FA:                              ; CODE XREF: IntroCutscene_UpdateVegOFortress+7A↑j
                move.l  a4,-(sp)
                jsr     (a5)
                addq.l  #4,sp
                moveq   #0,d2
                movea.l a4,a2
                addq.l  #2,a2

loc_F3706:                              ; CODE XREF: IntroCutscene_UpdateVegOFortress+9E↓j
                addq.l  #4,a2
                addq.w  #1,-4(a2)
                addq.l  #1,d2
                cmpi.l  #$F0,d2
                blt.s   loc_F3706
                bra.s   loc_F3758
; ---------------------------------------------------------------------------

loc_F3718:                              ; CODE XREF: IntroCutscene_UpdateVegOFortress+80↑j
                move.l  a4,-(sp)
                jsr     (a5)
                addq.l  #4,sp
                moveq   #0,d2
                movea.l a4,a2
                addq.l  #2,a2
                movea.l a4,a3

loc_F3726:                              ; CODE XREF: IntroCutscene_UpdateVegOFortress+C4↓j
                addq.l  #4,a3
                addq.w  #1,-4(a3)
                addq.l  #4,a2
                addq.w  #1,-4(a2)
                addq.l  #1,d2
                cmpi.l  #$B0,d2
                blt.s   loc_F3726
                move.l  #$B0,d2
                movea.l a4,a2
                lea     $2C2(a2),a2

loc_F3748:                              ; CODE XREF: IntroCutscene_UpdateVegOFortress+E0↓j
                addq.l  #4,a2
                addq.w  #1,-4(a2)
                addq.l  #1,d2
                cmpi.l  #$F0,d2
                blt.s   loc_F3748

loc_F3758:                              ; CODE XREF: IntroCutscene_UpdateVegOFortress+36↑j
                                        ; IntroCutscene_UpdateVegOFortress+82↑j ...
                move.l  a4,-(sp)

loc_F375A:                              ; DATA XREF: ROM:000D1EC4↑o
                jsr     LoadToVRAM_Unknown_1
                movem.l var_18(a6),d2/a2-a5
                unlk    a6
                rts
; End of function IntroCutscene_UpdateVegOFortress


; =============== S U B R O U T I N E =======================================


sub_F376A:

arg_0           =  4

                move.l  arg_0(sp),($FF02C4).l
                rts
; End of function sub_F376A


; =============== S U B R O U T I N E =======================================


Into_LoadIntroCutsceneTileLayouts:                              ; DATA XREF: ROM:0009AE0C↑o
                                        ; ROM:0009AE50↑o
                move.l  a2,-(sp)
                movea.l #$FF02C4,a2
                move.l  (a2),-(sp)
                clr.l   -(sp)
                move.l  (off_993A8).l,-(sp)
                jsr     LoadTileLayoutToPlaneA
                move.l  (a2),d0
                addq.l  #1,d0
                move.l  d0,-(sp)
                clr.l   -(sp)
                move.l  (off_993B0).l,-(sp)
                jsr     LoadTileLayoutToPlaneA
                lea     $18(sp),sp
                subq.l  #1,(a2)
                movea.l (sp)+,a2
                rts
; End of function Into_LoadIntroCutsceneTileLayouts
