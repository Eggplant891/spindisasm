; ---------------------------------------------------------------------------
; Options menu: OptionsMenu_Initialise, OptionsMenu_Run (with the cheat codes), OptionsMenu_Start
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

                feature_default FEATURE_SOUND_TEST
                feature_default FEATURE_BONUS_MODE

                feature_default TWEAK_CHEAT_SOUND

; =============== S U B R O U T I N E =======================================


OptionsMenu_Initialise:                              ; CODE XREF: OptionsMenu_Run+1E↓p
                movem.l d2-d4/a2-a5,-(sp)
                movea.l #s_options_num_players,a5
                jsr     GEMS_MuteAllSounds
                movea.l #$C00004,a2
                clr.w   (s_level_data_load_status_flags).l
                jsr     VDP_InitialiseSpriteData
                move.w  #$9200,(a2)
                move.w  #4,(s_current_level).l
                clr.l   -(sp)
                pea     (rom_level_data_tileset_options_menu).l
                jsr     LoadSSCCompressedTiles
                move.b  (s_number_of_players_playing).l,d0
                addi.b  #-1,d0
                move.b  d0,(s_options_num_players).l
                cmpi.w  #$E,(s_flipper_force_value).l
                bne.s   loc_FEDD8
                moveq   #0,d0
                bra.s   loc_FEDDA
; ---------------------------------------------------------------------------

loc_FEDD8:                              ; CODE XREF: OptionsMenu_Initialise+54↑j
                moveq   #1,d0

loc_FEDDA:                              ; CODE XREF: OptionsMenu_Initialise+58↑j
                                        ; DATA XREF: ROM:00010E88↑o
                move.b  d0,1(a5)
                move.b  (s_music_enabled).l,d0
                ext.w   d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #0,d0
                addx.l  d0,d0
                move.b  d0,2(a5)
                move.b  (s_flipper_controls_mode).l,3(a5)
                clr.w   (s_camera_x_pos).l
                clr.w   (s_camera_y_pos).l
                clr.b   (s_cheat_level_select_code_count).l
                clr.b   (s_cheat_level_select_code_counter).l
                clr.l   -(sp)
                clr.l   -(sp)
                pea     ($B6).w
                pea     (off_4C).w
                pea     (rom_obj_options_sonic_tapping_foot).l
                jsr     AnimObj_InitialiseInstance
                clr.l   -(sp)
                clr.l   -(sp)
                pea     ($22).w
                pea     (off_A0).w
                pea     (rom_obj_options_title_text).l
                jsr     AnimObj_InitialiseInstance
                lea     $30(sp),sp
                clr.l   -(sp)
                clr.l   -(sp)
                pea     (off_44).w
                pea     ($32).w
                pea     (rom_obj_options_menu_arrow).l
                jsr     AnimObj_InitialiseInstance
                lsl.l   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.l  d0,a0
                move.l  a0,(s_options_menu_arrow_ptr).l
                pea     (6).w
                jsr     OptionsMenu_LoadTileset(pc)
                nop
                move.w  ($FF0362).l,d4
                pea     (2).w
                jsr     GEMS_PlayAudio
                lea     $1C(sp),sp
                clr.w   d2
                lea     (a5,d2.w),a0
                movea.l a0,a2
                movea.l #rom_options_options_data_offsets,a0
                lea     (a0,d2.w),a0
                movea.l a0,a3
                movea.l a5,a4
                addq.l  #3,a4

loc_FEEA4:                              ; CODE XREF: OptionsMenu_Initialise+19A↓j
                cmpi.w  #3,d2
                bge.s   loc_FEEB6
                move.b  (a3),d3
                ext.w   d3
                move.b  (a2),d0

loc_FEEB0:                              ; CODE XREF: OptionsMenu_Initialise+14E↓j
                ext.w   d0
                add.w   d0,d3
                bra.s   loc_FEED0
; ---------------------------------------------------------------------------

loc_FEEB6:                              ; CODE XREF: OptionsMenu_Initialise+12A↑j
                cmpi.w  #3,d2
                bne.s   loc_FEECE
                move.b  (a4),d3
                ext.w   d3
                move.w  d3,d0
                add.w   d3,d3
                add.w   d0,d3
                move.b  (rom_options_options_data_offsets+3).l,d0
                bra.s   loc_FEEB0
; ---------------------------------------------------------------------------

loc_FEECE:                              ; CODE XREF: OptionsMenu_Initialise+13C↑j
                addq.w  #1,d3

loc_FEED0:                              ; CODE XREF: OptionsMenu_Initialise+136↑j
                move.w  d3,d0
                lsl.w   #2,d0
                if FEATURE_SOUND_TEST
                cmpi.w  #2,d2
                bne.s   QueueOptionText
QueueSoundTestText:
                jsr     PrintSoundTest
                movea.l #$FF0A60,a0
                move.l  a0,-(sp)
                bra.s   QueueOptionMsg
QueueOptionText:
                endc
                movea.l #rom_option_items_num_players,a0
                move.l  (a0,d0.w),-(sp)
QueueOptionMsg:
                pea     ($4).w
                pea     ($A).w
                pea     ($4).w
                clr.l   -(sp)   ; No timer
                pea     ($6).w  ; Red/Orange gradient
                jsr     OSD_QueueMessage
                lea     $18(sp),sp
                cmpi.w  #5,d2
                bge.s   loc_FEF0E
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     RenderOptionsText(pc)
                nop
                addq.l  #4,sp
                move.w  d0,d4

loc_FEF0E:                              ; CODE XREF: OptionsMenu_Initialise+180↑j
                addq.l  #1,a3
                addq.l  #1,a2
                addq.w  #1,d2
                cmpi.w  #6,d2
                if FEATURE_SOUND_TEST
                blt.w   loc_FEEA4       ; out of short range with the sound test text code
                else
                blt.s   loc_FEEA4
                endc
                clr.l   -(sp)
                jsr     OSD_UpdateMessageQueue(pc)
                nop
                addq.l  #4,sp
                movem.l (sp)+,d2-d4/a2-a5
                rts
; End of function OptionsMenu_Initialise


; =============== S U B R O U T I N E =======================================


OptionsMenu_Run:                              ; CODE XREF: Frontend_MainLoop:loc_D47EA↑p
                if FEATURE_SOUND_TEST
                movem.l d2-d4/a2-a5,-(sp)       ; the sound test keeps its value in d4
                else
                movem.l d2-d3/a2-a5,-(sp)
                endc
                movea.l #s_gamepad_input,a3
                movea.l #s_options_num_players,a4
                movea.l #s_cheat_level_select_code_count,a5     ; Used by CreditsCheatCode as cheat code counter storage ptr
                move.b  #1,(s_can_update_rings).l
                bsr.w   OptionsMenu_Initialise
                clr.w   d2
                clr.b   d3
                bra.w   loc_FF0B2
; ---------------------------------------------------------------------------

loc_FEF54:                              ; CODE XREF: OptionsMenu_Run+192↓j
                move.w  (a3),(s_previous_gamepad_input).l
                moveq   #0,d0
                move.b  (s_joystick_port_1).l,d0
                move.w  d0,(a3)
                move.b  1(a3),d0
                move.b  (s_previous_held_buttons).l,d1
                eor.b   d1,d0
                and.b   1(a3),d0
                move.b  d0,(s_gamepad_input).l
                jsr     RunAnimatedObjectsUpdate
                move.w  (a3),d0
                andi.w  #$200,d0
                beq.s   loc_FEFA8
                cmpi.w  #3,d2
                bge.s   loc_FEF9C
                addq.w  #1,d2
                movea.l (s_options_menu_arrow_ptr).l,a0
                addi.w  #$18,$A(a0)

loc_FEF9C:                              ; CODE XREF: OptionsMenu_Run+62↑j
                pea     ($7A).w
                jsr     GEMS_StartSound
                addq.l  #4,sp

loc_FEFA8:                              ; CODE XREF: OptionsMenu_Run+5C↑j
                move.w  (a3),d0
                andi.w  #$100,d0
                beq.s   loc_FEFCE
                tst.w   d2
                ble.s   loc_FEFC2
                subq.w  #1,d2
                movea.l (s_options_menu_arrow_ptr).l,a0
                subi.w  #$18,$A(a0)

loc_FEFC2:                              ; CODE XREF: OptionsMenu_Run+88↑j
                pea     ($7A).w
                jsr     GEMS_StartSound
                addq.l  #4,sp

loc_FEFCE:                              ; CODE XREF: OptionsMenu_Run+84↑j
                if FEATURE_SOUND_TEST
PollForPlayMusicBtn:
                move.w  (a3),d0 ; (a3)/d0 -> Joystick state
                andi.w  #aJoystickButtonMask_C,d0
                beq.s   SoundTest_PlayNotPressed ; Branch if C button not pressed
                if FEATURE_BONUS_MODE
                jmp     BeginBonusModeFromOptionsScreen ; C starts bonus mode from the stage in d4
                else
                jmp     PlaySoundTestMusic ; Now can play music
                endc
SoundTest_PlayNotPressed:
                endc
                move.w  (a3),d0
                andi.w  #aJoystickButtonMask_LeftAndRight,d0
                if FEATURE_SOUND_TEST
                beq.w   CheckCheatCode       ; out of short range with the sound test code
                else
                beq.s   CheckCheatCode  ; Options menu Level Select cheat code routine
                endc
                move.w  (a3),d0
                andi.w  #aJoystickButtonMask_Left,d0
                beq.s   loc_FEFFC
                movea.w d2,a0
                if FEATURE_SOUND_TEST
                move.b  ($FF0A00).l,d4
                subq.b  #1,d4
                bpl.s   no_sountest_loop
                move.b  #$7F,d4 ; Value is negative so should wrap first before executing print
                move.b  d4,($FF0A00).l
no_sountest_loop:
                endc
                subq.b  #1,(a4,a0.w)
                bpl.s   loc_FF014
                movea.l #rom_options_num_items_per_option_array,a0
                move.b  (a0,d2.w),d0
                addi.b  #-1,d0
                movea.w d2,a0
                move.b  d0,(a4,a0.w)
                bra.s   loc_FF014
; ---------------------------------------------------------------------------

loc_FEFFC:                              ; CODE XREF: OptionsMenu_Run+B2↑j
                lea     (a4,d2.w),a0

loc_FF000:                              ; DATA XREF: ROM:00010EAC↑o
                                        ; ROM:0001774C↑o ...
                movea.l a0,a2
                if FEATURE_SOUND_TEST
                move.b  ($FF0A00).l,d4
                addi.b  #1,d4
                cmpi.b  #$7F,d4
                bls.s   dont_loop_soundtest
                clr.b   d4
dont_loop_soundtest:
                endc
                addq.b  #1,(a0)
                move.b  (a0),d0
                movea.l #rom_options_num_items_per_option_array,a0
                cmp.b   (a0,d2.w),d0
                blt.s   loc_FF014
                clr.b   (a2)

loc_FF014:                              ; CODE XREF: OptionsMenu_Run+BA↑j
                                        ; OptionsMenu_Run+D0↑j ...
                if FEATURE_SOUND_TEST
                move.b  d4,($FF0A00).l
                endc
                move.w  d2,d0
                move.l  d0,-(sp)
                jsr     OptionsMenu_RenderText(pc)
                nop
                pea     (off_7C).w
                jsr     GEMS_StartSound
                addq.l  #8,sp
                if FEATURE_SOUND_TEST
                bra.s   CheckCheatCode
PlaySoundTestMusic:
                jsr     GEMS_MuteAllSounds
                nop
                move.b  ($FF0A00).l,d4
                ext.w   d4
                move.l  d4,-(sp)
                jsr     GEMS_StartSong
                lea     ($4,sp),sp
                endc
CheckCheatCode:                         ; CODE XREF: OptionsMenu_Run+AA↑j
                move.w  (a3),d0
                andi.w  #$FF00,d0
                beq.w   loc_FF0B2
                move.b  (s_cheat_level_select_code_counter).l,d0
                ext.w   d0
                add.w   d0,d0
                movea.l #rom_cheat_code_level_select,a0
                move.w  (a0,d0.w),d0
                ext.l   d0
                moveq   #0,d1
                move.w  (a3),d1
                and.l   d1,d0
                beq.s   ResetLevelSelectCheatCounter
                addq.b  #1,(s_cheat_level_select_code_counter).l  ; Increment Level select cheat code counter
                cmpi.b  #$F,(s_cheat_level_select_code_counter).l ; Once F (15) correct key combos have occurred, set level select enabled flag
                bne.s   CreditsCheatCode
                if TWEAK_CHEAT_SOUND
                pea     ($17).w
                jsr     GEMS_StartSound ; Play jingle on successful code entry for Credits
                else
                pea     ($12).w
                jsr     GEMS_PlayJingle
                endc
                addq.l  #4,sp
                move.b  #1,(s_cheat_level_select_enabled).l  ; Set Level Select Activated bool
                bra.s   CreditsCheatCode
; ---------------------------------------------------------------------------

ResetLevelSelectCheatCounter:           ; CODE XREF: OptionsMenu_Run+126↑j
                clr.b   (s_cheat_level_select_code_counter).l

CreditsCheatCode:                       ; CODE XREF: OptionsMenu_Run+136↑j
                                        ; OptionsMenu_Run+14C↑j
                move.b  (a5),d0
                ext.w   d0
                add.w   d0,d0
                movea.l #rom_cheat_code_credits,a0
                move.w  (a0,d0.w),d0
                ext.l   d0
                moveq   #0,d1
                move.w  (a3),d1
                and.l   d1,d0
                beq.s   loc_FF0B0
                addq.b  #1,(a5)
                cmpi.b  #$F,(a5)
                bne.s   loc_FF0B2
                pea     ($12).w
                jsr     GEMS_PlayJingle ; Play jingle on successful code entry for Credits
                addq.l  #4,sp
                moveq   #1,d3
                bra.s   loc_FF0C0
; ---------------------------------------------------------------------------

loc_FF0B0:                              ; CODE XREF: OptionsMenu_Run+16C↑j
                clr.b   (a5)

loc_FF0B2:                              ; CODE XREF: OptionsMenu_Run+26↑j
                                        ; OptionsMenu_Run+106↑j ...
                move.b  (s_joystick_port_1).l,d0
                btst    #7,d0
                beq.w   loc_FEF54

loc_FF0C0:                              ; CODE XREF: OptionsMenu_Run+184↑j
                move.w  ($FF0362).l,d2
                lsl.w   #7,d2
                addi.w  #$A,d2
                andi.w  #$FFF,d2
                addi.w  #-$4000,d2
                move.w  d2,d0
                move.l  d0,-(sp)
                pea     ($1E).w
                jsr     OSD_RenderCurrentMsg
                move.b  (s_options_num_players).l,d2
                ext.w   d2
                move.w  d2,d0
                lsl.w   #2,d0
                if FEATURE_SOUND_TEST
                cmpi.w  #2,d2
                bne.s   QueueOptionText_2
QueueSoundTestText_2:
                jsr     PrintSoundTest
                movea.l #$FF0A60,a0
                move.l  a0,-(sp)
                bra.s   QueueOptionMsg_2
QueueOptionText_2:
                endc
                movea.l #rom_option_items_num_players,a0
                move.l  (a0,d0.w),-(sp)
QueueOptionMsg_2:
                pea     (off_4).w
                pea     ($A).w
                clr.l   -(sp) ; pea     (off_4).w
                clr.l   -(sp)
                pea     (6).w
                jsr     OSD_QueueMessage
                pea     (1).w
                jsr     OSD_UpdateMessageQueue(pc)
                nop
                lea     $24(sp),sp
                jsr     GEMS_MuteAllSounds
                move.b  (s_options_num_players).l,d0
                addq.b  #1,d0
                move.b  d0,(s_number_of_players_playing).l
                tst.b   1(a4)
                beq.s   loc_FF13A
                moveq   #$13,d0
                bra.s   loc_FF13C
; ---------------------------------------------------------------------------

loc_FF13A:                              ; CODE XREF: OptionsMenu_Run+20A↑j
                moveq   #$E,d0

loc_FF13C:                              ; CODE XREF: OptionsMenu_Run+20E↑j
                move.w  d0,(s_flipper_force_value).l
                move.b  2(a4),d0
                ext.w   d0
                ext.l   d0
                subq.l  #1,d0
                moveq   #0,d0
                addx.l  d0,d0
                move.b  d0,(s_music_enabled).l
                move.b  3(a4),(s_flipper_controls_mode).l
                tst.b   d3
                beq.s   loc_FF168
                jsr     Application_RunCreditsSequence(pc)
                nop

loc_FF168:                              ; CODE XREF: OptionsMenu_Run+236↑j
                clr.b   (s_can_update_rings).l
                if FEATURE_SOUND_TEST
                movem.l (sp)+,d2-d4/a2-a5
                else
                movem.l (sp)+,d2-d3/a2-a5
                endc
                rts
; End of function OptionsMenu_Run


; =============== S U B R O U T I N E =======================================


OptionsMenu_Start:                              ; CODE XREF: Application_RunCreditsSequence+12↓p
                move.l  a2,-(sp)
                jsr     GEMS_MuteAllSounds
                movea.l #$C00004,a2
                clr.w   (s_level_data_load_status_flags).l
                jsr     VDP_InitialiseSpriteData
                move.w  #$9200,(a2)
                move.w  #4,(s_current_level).l
                clr.l   -(sp)
                pea     (rom_level_data_tileset_options_menu).l
                jsr     LoadSSCCompressedTiles
                clr.w   (s_camera_x_pos).l
                clr.w   (s_camera_y_pos).l
                clr.l   -(sp)
                clr.l   -(sp)
                pea     ($22).w
                pea     (off_A0).w
                pea     (rom_obj_options_header).l
                jsr     AnimObj_InitialiseInstance
                pea     (5).w
                jsr     OptionsMenu_LoadTileset(pc)
                nop
                pea     (2).w
                jsr     GEMS_PlayAudio
                clr.l   -(sp)
                jsr     Credits_RenderText(pc)
                nop
                lea     $28(sp),sp
                movea.l (sp)+,a2
                rts
; End of function OptionsMenu_Start
