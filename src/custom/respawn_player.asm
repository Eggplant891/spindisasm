; ---------------------------------------------------------------------------
; Respawn the player at the level start instead of reloading the level (Custom_RespawnPlayer)
; spinball_modified.asm only.
; ---------------------------------------------------------------------------

Custom_RaspawnPlayer_PostDeathUpdate:
                jsr     RunCameraUpdate ; Run camera update here to allow custom respawning effect to work
                jsr     RunFlippersUpdate
                rts

Custom_RespawnPlayer_MoveCamera:
                movem.l D0-D7/A0-A6,-(sp)

                tst.b   $46(a2)                 ; lives left (a2 = the current player's data)
                beq.w   Custom_RespawnPlayer_SkipCameraTransition

                ; Reset level xmin pos
                clr.l   D3
                move.w  (s_current_level),D3 ; Current Level
                lsl.w   #2,D3
                tst.w   (s_current_level) ; Is TOXIC_CAVES?
                bne.b   dont_reset_camera_min_x
                move.w  #$A8,(s_current_level_camera_min_x) ; Set the camera_min_x for TOXIC_CAVES

dont_reset_camera_min_x:
                cmpi.w      #3,(s_current_level)  ; Is SHOWDOWN?
                bne.b       dont_reset_rock_it
                move.w      #1,($FFABB2)   ; Reset persistent vars so ROCK IT works
                move.w      #1,($FFABC4)   ; Reset persistent vars so ROCK IT works
dont_reset_rock_it:
                movea.l     #rom_level_data_camera_start_pos_array+2,A3 ; start Y (a label: the table moves with the GEMS data)
                lea         (A3,D3),A3
                clr.l       D1
                move.w      (A3),D1
                move.l      D1,-(sp)
;
                movea.l     #rom_level_data_camera_start_pos_array,A3 ; start X
                lea         (A3,D3),A3
                clr.l       D1
                move.w      (A3),D1
                move.l      D1,-(sp)

                jsr         SetPlayerPosition ; SetPlayerPosition
                lea         $8(sp),sp

                ; Free the dead player's animated object now, before the camera scrolls
                ; back to the start: SetPlayerPosition has just moved it to the start
                ; position too, so it would be on screen during the scroll (most visible
                ; in Toxic Caves, where the scroll from the top is long). Clearing the
                ; pointer makes CustomRespawn_ResetObjects skip it later, and nothing
                ; reads it until Player_Initialise creates the new player object.
                move.w  (s_current_player_index).l,d0
                mulu.w  #$4C,d0                 ; sizeof(player data)
                movea.l #s_player_data_array,a3
                adda.l  d0,a3
                move.l  (a3),d0                 ; player's animated object
                beq.s   CustomRespawn_DeadPlayerFreed
                move.l  d0,-(sp)
                jsr     AnimObj_Reset
                addq.l  #4,sp
                clr.l   (a3)
CustomRespawn_DeadPlayerFreed:

                move.l      #$80,-(sp) ;$1003DE ; Param 1 (Camera transition time)
                move.l      #$0,-(sp)
                move.l      #$0,-(sp)

                jsr     Camera_MoveToLocationAtSpeed ; Camera_MoveToLocationAtSpeed(short camera_target_x_pos,short camera_target_y_pos,ushort camera_x_offset)
                lea     $C(sp),sp
Custom_RespawnPlayer_SkipCameraTransition:
                movem.l (sp)+,D0-D7/A0-A6

                movea.l #aP1Total,a0    ; "P1 TOTAL   "
                jmp     Custom_RespawnPlayer_MoveCameraReturn

Custom_RespawnPlayer:
                tst.b   d3
                beq.s   Custom_Respawn_ActuallyCompletedLevel
                tst.b   $46(a2)                 ; lives left (a2 = the current player's data)
                bne.b   CustomRespawnPlayer_ActuallyRespawn
                ; Game Over
                jsr     ScreenTransition_ToBlack ; Fade-to-black call pulled in from original source
Custom_Respawn_ActuallyCompletedLevel:
                jmp     Custom_RespawnPlayer_EndLevel

CustomRespawnPlayer_ActuallyRespawn:
                ; An extra ball (AwardScore, or the free out-of-bounds death in
                ; RunPlayerUpdate) adds 1 to the lives and 1 to $49. The original
                ; uses $49 up at the next lost ball (loc_D4E2A), which this respawn
                ; skips. Left there, it made the game over restart the level with 0
                ; lives, and the next death took the lives to -1 instead of ending the game.
                tst.b   $49(a2)
                beq.s   @no_extra_ball
                subq.b  #1,$49(a2)
@no_extra_ball:
                jsr     CustomRespawn_ResetObjects ; Reset player (frees the old player object and resets Rexxon first; see below)

                move.w  #1,(s_level_intro_outro_state) ; Set level intro state to 0
                move.l  #1,-(sp) ; Set current_game_state to intro
                jsr     Level_SetState
                lea     $4(sp),sp
                jsr     RunLevelIntro   ; RunLevelIntro
                jmp     Custom_Respawn_ContinueLevel

; ---------------------------------------------------------------------------
; CustomRespawn_ResetObjects: called by Custom_RespawnPlayer in place of
; Player_Initialise. The original game reloads the whole level after a lost
; life; the custom respawn only re-initialises the player, so two things
; left over from the death are cleared here first:
; - The player's animated object, still playing the death animation:
;   Player_Initialise allocates a new one, so the old one stayed on screen.
; - Toxic Caves only: when the player drowns or is eaten, Rexxon (game
;   object type $24) sets byte $30 of its animated object and finishes its
;   sequence in state $FF, where its update skips its state machine for
;   good. It is put back in its waiting state, as a level reload would.
; Then runs Player_Initialise.
; ---------------------------------------------------------------------------

CustomRespawn_ResetObjects:
                move.w  (s_current_player_index).l,d0
                mulu.w  #$4C,d0                         ; sizeof(player data)
                movea.l #s_player_data_array,a0
                move.l  (a0,d0.l),d0                    ; player's animated object
                beq.s   @player_freed
                move.l  d0,-(sp)
                jsr     AnimObj_Reset
                addq.l  #4,sp
@player_freed:
                tst.w   (s_current_level).l             ; Toxic Caves?
                bne.s   @rexxon_done
                move.w  (s_level_num_game_objs_to_update).l,d1
                subq.w  #1,d1
                bmi.s   @rexxon_done
                movea.l #s_game_object_id_array,a1
@object:
                move.w  (a1)+,d0
                movea.l #s_game_object_array,a0
                if OPT_OBJECT_OFFSETS
                adda.w  d0,a0                           ; the list holds byte offsets
                nop                                     ; keeps the code after this at the same addresses
                nop
                else
                mulu.w  #$22,d0                         ; sizeof(GameObject)
                adda.l  d0,a0
                endc
                cmpi.b  #$24,$E(a0)                     ; Rexxon?
                bne.s   @next
                clr.b   8(a0)                           ; state 0: waiting
                clr.w   $C(a0)                          ; state timer
                move.l  (a0),d0
                beq.s   @next
                movea.l d0,a0
                clr.b   $30(a0)                         ; player drowned (1) / eaten (2)
@next:
                dbf     d1,@object
@rexxon_done:
                jmp     Player_Initialise
