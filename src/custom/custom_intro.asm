; ---------------------------------------------------------------------------
; Custom intro sequence (DoCustomIntro), showing the strings in greetings.asm
; spinball_modified.asm only.
; ---------------------------------------------------------------------------

DoCustomIntro:  pea     (7).w
                jsr     (a3)
                ;lea     $18(sp),sp
                move.w  (s_current_player_index).l,d0

                pea     (aOptimisedBy).l
                pea     (3).w
                pea     (30).l
                pea     (3).w
                pea     (4).l
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp
                move.w  (s_current_player_index).l,d0

                pea     (aScrambEgg).l
                pea     (6).w
                pea     (60).l
                pea     (3).w
                pea     (2).l
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp
                move.w  (s_current_player_index).l,d0

                jmp CustIntroRtn

                pea     (aGreets).l
                pea     (1).w
                pea     (30).l
                pea     (1).w
                pea     (2).l
                pea     (1).w
                jsr     (a3)
                lea     $18(sp),sp
                move.w  (s_current_player_index).l,d0

                pea     (aTiido).l
                pea     (1).w
                pea     (60).l
                pea     (2).w
                pea     (2).l
                pea     (5).w
                jsr     (a3)
                lea     $18(sp),sp
                move.w  (s_current_player_index).l,d0

                pea     (aAndlabs).l
                pea     (2).w
                pea     (60).l
                pea     (1).w
                pea     (2).l
                pea     (7).w
                jsr     (a3)
                lea     $18(sp),sp
                move.w  (s_current_player_index).l,d0

                pea     (aWafer).l
                pea     (4).w
                pea     (60).l
                pea     (6).w
                pea     (2).l
                pea     (6).w
                jsr     (a3)
                lea     $18(sp),sp
                move.w  (s_current_player_index).l,d0

                pea     (aAnddd).l
                pea     (6).w
                pea     (60).l
                pea     (6).w
                pea     (4).l
                pea     (1).w
                jsr     (a3)
                lea     $18(sp),sp
                move.w  (s_current_player_index).l,d0

                pea     (aSonicRetro).l
                pea     (5).w
                pea     (60).l
                pea     (5).w
                pea     (2).l
                pea     (5).w
                jsr     (a3)
                lea     $18(sp),sp
                move.w  (s_current_player_index).l,d0

                jmp CustIntroRtn
