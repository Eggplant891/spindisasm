; ---------------------------------------------------------------------------
; VDP_Mutex
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------



; =============== S U B R O U T I N E =======================================


VDP_Mutex:                              ; CODE XREF: IntroCutscene_SegaLogo+12↑p
                                        ; IntroCutscene_SegaLogo+E2↑p ...

arg_0           =  4

                tst.l   arg_0(sp)
                beq.s   loc_F31F6
                move.b  #$FF,d0
                bra.s   loc_F31F8
; ---------------------------------------------------------------------------

loc_F31F6:                              ; CODE XREF: VDP_Mutex+4↑j
                clr.b   d0

loc_F31F8:                              ; CODE XREF: VDP_Mutex+A↑j
                move.b  d0,(s_vdp_mutex).l
                rts
; End of function VDP_Mutex
