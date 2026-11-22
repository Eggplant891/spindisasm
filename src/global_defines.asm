; ---------------------------------------------------------------------------
; Region switches (see doc/regional_builds.md). 0 builds the USA ROM;
; spinball_eu.asm and spinball_modified.asm set them before including this.
; ---------------------------------------------------------------------------

                feature_default REGION_EU_CODE ; 1: the EU build's code changes (spinball_eu.asm)
                feature_default REGION_EU_DATA ; 1: the EU build's data (spinball_eu.asm; works with either build's code)
                if def(REGION_EU_GEMS)=0
REGION_EU_GEMS  = REGION_EU_DATA ; 1: the EU build's GEMS songs; follows REGION_EU_DATA unless set, and works with either build's code
                endc

; ---------------------------------------------------------------------------
; Joystick Button Bit Mask Constants
; ---------------------------------------------------------------------------

aJoystickButtonMask_Up     = $100   ;0000 0001 0000 0000
aJoystickButtonMask_Down   = $200   ;0000 0010 0000 0000
aJoystickButtonMask_Left   = $400   ;0000 0100 0000 0000
aJoystickButtonMask_Right  = $800   ;0000 1000 0000 0000
aJoystickButtonMask_A      = $4000  ;0100 0000 0000 0000
aJoystickButtonMask_B      = $1000  ;0001 0000 0000 0000
aJoystickButtonMask_C      = $2000  ;0010 0000 0000 0000
aJoystickButtonMask_Start  = $8000  ;1000 0000 0000 0000

; D-Pad combinations
aJoystickButtonMask_UpAndLeft       = $500   ;0000 0101 0000 0000
aJoystickButtonMask_UpAndRight      = $900   ;0000 1001 0000 0000

aJoystickButtonMask_DownAndLeft     = $600   ;0000 0110 0000 0000
aJoystickButtonMask_DownAndRight    = $A00   ;0000 1010 0000 0000

aJoystickButtonMask_UpAndDown       = $300   ;0000 1100 0000 0000
aJoystickButtonMask_LeftAndRight    = $C00   ;0000 1100 0000 0000

aJoystickButtonMask_AnyDirection    = $F00   ;0000 1111 0000 0000

; Face Button combinations
aJoystickButtonMask_AAndB      = $5000  ;0101 0000 0000 0000
aJoystickButtonMask_AAndC      = $6000  ;0110 0000 0000 0000
aJoystickButtonMask_BAndC      = $3000  ;0011 0000 0000 0000
aJoystickButtonMask_AAndBAndC  = $7000  ;0111 0000 0000 0000

; Button & Start combinations
aJoystickButtonMask_AAndStart  = $C000  ;1100 0000 0000 0000
aJoystickButtonMask_BAndStart  = $9000  ;1001 0000 0000 0000
aJoystickButtonMask_CAndStart  = $A000  ;1010 0000 0000 0000

NUM_OSD_MSGS = $3

; ---------------------------------------------------------------------------
; Bonus stage RAM (names from the original COLLIDE.C source)
; ---------------------------------------------------------------------------

s_bonus_stage_things               = $FF5238   ; Creature things[16], $1C bytes each
s_bonus_stage_power_off            = $FF5468   ; short powerOff
s_bonus_stage_ball_count           = $FF568C   ; long ballCount
s_bonus_stage_chambers_destroyed   = $FF58D0   ; short chambersDestroyed
s_bonus_stage_robo_parts           = $FF75B4   ; roboParts[15], $20 bytes each
s_bonus_stage_clucks_destroyed     = $FF7842   ; short clucksDestroyed
s_bonus_stage_sprite_count         = $FFA8F4   ; long sprite (Treasure Tails/Segapede name, not in COLLIDE.C): VDP sprites built this frame; the main game uses this RAM for s_loaded_vdp_sprites
s_bonus_stage_robotnik_hit_timer   = $FFAD18   ; short robotnikHitTimer
s_bonus_stage_robotnik_hit         = $FFAD1A   ; short robotnikHit
s_bonus_stage_teeth_destroyed      = $FFEDCE   ; short teethDestroyed
s_bonus_stage_hold_end             = $FFEE7E   ; short holdEnd
s_bonus_stage_targets_down         = $FFF1FE   ; short targetsDown

; ---------------------------------------------------------------------------
; Game RAM (names from the Ghidra project)
; ---------------------------------------------------------------------------

s_joystick_port_1                            = $FF0005
s_current_level_camera_start_x               = $FF0008
s_current_level_camera_start_y               = $FF000A
s_global_timer_2                             = $FF000C
s_incrementing_display_counter               = $FF000E
s_previous_application_timer                 = $FF0012
s_anim_command_type                          = $FF0014
s_anim_frame_data_size                       = $FF0016
s_anim_command_data                          = $FF0018
s_anim_current_processing                    = $FF001A
s_rand_seed                                  = $FF001E
s_palette_animation_state_idx                = $FF0040
s_current_vdp_sprite                         = $FF004A
s_palette_active_index_array                 = $FF004C
s_palette_upload_flag                        = $FF0054
s_palette_fade_cmd                           = $FF0058
s_palette_fade_cmd_frames_remaining          = $FF005C
s_player_spindash_pitch                      = $FF007C
s_camera_remaining_x_move                    = $FF0086
s_camera_remaining_y_move                    = $FF008E
s_OSD_should_update_tile_data_flag           = $FF009A
s_previously_triggered_osd_message_id        = $FF027C
s_options_menu_arrow_ptr                     = $FF035A
s_options_num_players                        = $FF035E
s_options_speed                              = $FF035F
s_options_music_enabled                      = $FF0360
s_options_flipper_controls_mode              = $FF0361
s_sprite_buffer_B_unknown                    = $FF0370
s_active_sprite_array                        = $FF10A8
s_OSD_first_line_mode                        = $FF3CA8
s_tile_layout_ptr                            = $FF3CAC
s_current_game_state                         = $FF3CB4
s_bonus_stage_score                          = $FF3CB8
s_ring_instance_ids                          = $FF3CC8
s_can_update_rings                           = $FF3F3A
s_is_osd_message_in_progress                 = $FF41C2
s_palette_colour_data_array                  = $FF41C4
s_vdp_sprite_pool                            = $FF4244
s_bonus_level_intro_timer                    = $FF546A
s_ring_anim_frame_timer                      = $FF547E
s_current_jingle_playing                     = $FF548C
s_OSD_current_msg_id                         = $FF5490
s_game_object_id_array                       = $FF5498
s_frontend_bg_tile_data_question             = $FF54CC
s_level_data_load_status_flags               = $FF559E
s_level_intro_outro_state                    = $FF55A0
s_current_level_camera_max_y                 = $FF55A2
s_camera_y_pos                               = $FF55AA
s_OSD_msg_array                              = $FF55AC
s_OSD_current_msg_time_remaining             = $FF55B8
s_OSD_msg_array_ext                          = $FFA080 ; FEATURE_OSD_QUEUE_EXTENDED: slots 3 and up, $48 bytes each (to $FFA428 for 16).
                                                        ; Past where 80 entries of s_sprite_buffer_A_unknown would end ($FFA06C)
s_player_previous_lava_powerhouse_level_mode = $FF5685
s_level_num_game_objs_to_update              = $FF5686
s_num_tiles_to_load                          = $FF5690
s_sprite_data_buffer_A                       = $FF5694
s_current_player_index                       = $FF5736
s_gamepad_input                              = $FF573C
s_player_is_motionless                       = $FF5745
s_current_level_camera_max_x                 = $FF5748
s_gravity                                    = $FF574C
s_cheat_level_select_code_counter            = $FF5750
s_camera_x_pos                               = $FF5754
s_player_data_array                          = $FF5758
s_sprite_buffer_B_size                       = $FF5888
s_sprite_buffer_A_size                       = $FF588A
s_current_level_number_of_flippers           = $FF58C4
s_tile_brushes_ptr                           = $FF58CC
s_level_tile_working_data                    = $FF58D4
s_previous_gamepad_input                     = $FF74DC
s_previous_held_buttons                      = $FF74DD
s_camera_activation_bound_bottom             = $FF74E4
s_flipper_instance_ptr_table                 = $FF74E8
s_game_is_paused                             = $FF7838
s_global_timer_used_in_level_update          = $FF783C
s_level_completion_in_progress               = $FF7848
s_game_object_array                          = $FF784C
s_toxic_caves_anim_obj_location              = $FF8C9E
s_the_machine_anim_obj_location              = $FF8D04
s_showdown_anim_obj_location                 = $FF8FAC
s_lava_powerhouse_anim_obj_location          = $FF9210
s_level_num_rings                            = $FF9984
s_alternating_sprite_buffer_index_question   = $FF9986
s_camera_move_timer_remaining                = $FF9988
s_camera_activation_bound_top                = $FF998A
s_sprite_buffer_A_unknown                    = $FF998C
s_collision_sector_num_objs                  = $FFA672
s_loaded_vdp_sprites                         = $FFA8F4
s_showdown_flippers_enabled                  = $FFAB86
s_current_level_tileset_ptr                  = $FFAD1C
s_animated_game_object_array                 = $FFAD24
s_animated_obj_array                         = $FFAD46
s_first_anim_obj_anim_speed                  = $FFAD4F
s_sprite_frame_pool_end                      = $FFEDA6
s_camera_activation_bound_right              = $FFEDA8
s_camera_activation_bound_left               = $FFEDB4
s_cheat_level_select_code_count              = $FFEDD0
s_sprite_data_buffer_B                       = $FFEDD4
s_ring_sprite_id_array                       = $FFEE74
s_lava_powerhouse_level_mode                 = $FFEE7D
s_ring_obj_array                             = $FFEE80
s_current_level_data_collision_sector_array  = $FFF1F4
s_global_timer_countdown                     = $FFF1FA
s_ring_anim_frame                            = $FFF200
s_OSD_msg_tile_y_as_index                    = $FFF20E
s_OSD_msg_width_in_tiles                     = $FFF210
s_current_level_camera_min_x                 = $FFF214
s_vdp_mutex                                  = $FFF2C8
s_wait_for_next_vblank                       = $FFF2C9
s_sequencer_flags                            = $FFF2CE
s_intro_sprite_tile_array                    = $FFF2E4
s_vblank_function_ptr_linked_list            = $FFF872
s_sequencer_sprite_data_end                  = $FFF87E
s_number_of_players_playing                  = $FFF8D4
s_music_enabled                              = $FFF8D5
s_can_play_audio                             = $FFF8D6
s_flipper_controls_mode                      = $FFF8D7
s_flipper_force_value                        = $FFF8D8
s_cheat_level_select_enabled                 = $FFF8F8
s_region_is_overseas_ntsc                    = $FF0002
s_region_is_pal                              = $FF0003
s_region_is_domestic                         = $FF0004
s_warm_boot_magic                            = $FFF8D0
s_frame_counter                              = $FF0000
s_vblank_callback_frame_counter              = $FFF2C2
s_current_level                              = $FF75B0
s_bonus_stage_round                          = $FF3CBC
s_main_loop_tick                             = $FFF20A
