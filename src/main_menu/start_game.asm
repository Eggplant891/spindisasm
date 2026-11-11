; =============== S U B R O U T I N E =======================================


MainMenu_StartGameForPlayer:                              ; CODE XREF: MainMenu_PlayAttractDemo+2A↓p
                                        ; Frontend_MainLoop:loc_D480A↓p
                movem.l d2-d3/a2,-(sp)
                pea     (off_98).w
                movea.l #s_player_data_array,a2
                move.l  a2,-(sp)
                jsr     Util_ZeroMemory   ; void Util_ZeroMemory(void *addr, int n);
                                        ; Clears (sets to 0) n bytes of RAM starting at addr.
                addq.l  #8,sp
                clr.w   d3
                tst.b   (s_cheat_level_select_enabled).l ; Is Level select flag enabled?
                beq.s   loc_D43E8
                tst.b   ($FF0006).l
                bne.s   loc_D43E8
                jsr     WaitForVBlank
                move.b  (s_joystick_port_1).l,d0
                andi.l  #$70,d0
                moveq   #$40,d1 ; '@'
                cmp.l   d1,d0
                beq.s   loc_D43DE
                moveq   #$10,d1
                cmp.l   d1,d0
                beq.s   loc_D43E2
                moveq   #$20,d1 ; ' '
                cmp.l   d1,d0
                beq.s   loc_D43E6
                bra.s   loc_D43E8
; ---------------------------------------------------------------------------

loc_D43DE:                              ; CODE XREF: MainMenu_StartGameForPlayer+40↑j
                moveq   #1,d3
                bra.s   loc_D43E8
; ---------------------------------------------------------------------------

loc_D43E2:                              ; CODE XREF: MainMenu_StartGameForPlayer+46↑j
                moveq   #2,d3
                bra.s   loc_D43E8
; ---------------------------------------------------------------------------

loc_D43E6:                              ; CODE XREF: MainMenu_StartGameForPlayer+4C↑j
                moveq   #3,d3

loc_D43E8:                              ; CODE XREF: MainMenu_StartGameForPlayer+20↑j
                                        ; MainMenu_StartGameForPlayer+28↑j ...
                clr.w   d2
                bra.s   loc_D43FC
; ---------------------------------------------------------------------------

loc_D43EC:                              ; CODE XREF: MainMenu_StartGameForPlayer+74↓j
                move.b  #3,$46(a2)
                move.w  d3,$30(a2)
                addq.w  #1,d2
                moveq   #$4C,d0 ; 'L'
                adda.l  d0,a2

loc_D43FC:                              ; CODE XREF: MainMenu_StartGameForPlayer+5C↑j
                cmp.b   (s_number_of_players_playing).l,d2
                blt.s   loc_D43EC
                clr.w   (s_current_player_index).l
                bsr.w   Application_StartLevelForCurrentPlayer
                movem.l (sp)+,d2-d3/a2
                rts
; End of function MainMenu_StartGameForPlayer
