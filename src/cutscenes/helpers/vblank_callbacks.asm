; ---------------------------------------------------------------------------
; VBlank callback list
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------



; =============== S U B R O U T I N E =======================================


VBlankFunctionPtr_Add:                              ; CODE XREF: Cutscene_MountMobius+106↑p
                                        ; Cutscene_MountMobius+112↑p ...

arg_0           =  4

                move.l  a1,-(sp)
                movea.l 4+arg_0(sp),a1
                lea     (s_vblank_function_ptr_linked_list).l,a0

loc_F43A2:                              ; CODE XREF: VBlankFunctionPtr_Add+18↓j
                move.l  (a0),d0
                beq.s   loc_F43B0
                cmpa.l  d0,a1
                beq.s   loc_F43B6
                movea.l d0,a0
                movea.l (a0),a0
                bra.s   loc_F43A2
; ---------------------------------------------------------------------------

loc_F43B0:                              ; CODE XREF: VBlankFunctionPtr_Add+E↑j
                move.l  a1,(a0)
                movea.l (a1),a1
                move.l  d0,(a1)

loc_F43B6:                              ; CODE XREF: VBlankFunctionPtr_Add+12↑j
                movea.l (sp)+,a1
                rts
; End of function VBlankFunctionPtr_Add


; =============== S U B R O U T I N E =======================================


VBlankFunctionPtr_Remove:                              ; CODE XREF: Cutscene_MountMobius+182↑p
                                        ; Cutscene_MountMobius+18E↑p ...

arg_0           =  4

                move.l  a1,-(sp)
                lea     (s_vblank_function_ptr_linked_list).l,a0
                movea.l 4+arg_0(sp),a1

loc_F43C6:                              ; CODE XREF: VBlankFunctionPtr_Remove+18↓j
                move.l  (a0),d0
                beq.s   loc_F43D8
                cmpa.l  d0,a1
                beq.s   loc_F43D4
                movea.l d0,a0
                movea.l (a0),a0
                bra.s   loc_F43C6
; ---------------------------------------------------------------------------

loc_F43D4:                              ; CODE XREF: VBlankFunctionPtr_Remove+12↑j
                movea.l (a1),a1
                move.l  (a1),(a0)

loc_F43D8:                              ; CODE XREF: VBlankFunctionPtr_Remove+E↑j
                movea.l (sp)+,a1
                rts
; End of function VBlankFunctionPtr_Remove
