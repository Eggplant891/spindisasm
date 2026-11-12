; ---------------------------------------------------------------------------
; spinball_modified optimisations added after the sprite DMA export, included
; at the very end of the ROM (after src/sprite_data/vdp_format/). New routines
; go here, after the ones already here, so that nothing earlier in the ROM
; moves: save states made in an earlier build then keep working, since the
; code addresses they hold (return addresses, the PC) stay valid.
; Each section is under its flag, as in spinball_opt.asm.
; ---------------------------------------------------------------------------
                if OPT_OBJECT_OFFSETS
; ---------------------------------------------------------------------------
; Level_InitialiseGameObjects, then the game object update list
; (s_game_object_id_array) is converted from object numbers to byte offsets
; into s_game_object_array (number * sizeof(GameObject), $22), so the level
; update loops skip the multiply for every object, every update. The list is
; only written by the level init routines this calls, and only read by the
; level update loops and CustomRespawn_ResetObjects, all of which read
; offsets when this flag is set.
; ---------------------------------------------------------------------------

Level_InitialiseGameObjects_Opt:
                jsr     Level_InitialiseGameObjects
                move.w  (s_level_num_game_objs_to_update).l,d1
                subq.w  #1,d1
                bmi.s   @done
                movea.l #s_game_object_id_array,a0
@entry:
                move.w  (a0),d0
                mulu.w  #$22,d0
                move.w  d0,(a0)+
                dbf     d1,@entry
@done:
                rts
                endc
