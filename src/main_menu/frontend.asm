; =============== S U B R O U T I N E =======================================

                feature_default FEATURE_BONUS_MODE
                feature_default OPT_DEMO_TIMING


MainMenu_PlayAttractDemo:                              ; CODE XREF: Frontend_MainLoop+3C↓p
                movem.l d2-d6/a2-a4,-(sp)
                movea.l #s_gamepad_input,a3
                movea.l #s_flipper_force_value,a4
                move.b  #1,($FF0006).l
                clr.b   d2
                clr.w   (a3)
                moveq   #0,d5
                move.w  (a4),d6
                move.w  #$E,(a4)
                movea.l #unk_BFCA0,a2
                bsr.w   MainMenu_StartGameForPlayer
                moveq   #1,d0
                move.l  d0,(s_rand_seed).l
                if OPT_DEMO_TIMING
                move.b  #2,($FF0006).l          ; the loop counts the timer per pass (src/opt/demo_timing.asm)
                endc

loc_D4734:                              ; CODE XREF: MainMenu_PlayAttractDemo+BA↓j
                move.w  (s_frame_counter).l,d4
                tst.b   (s_joystick_port_1).l
                beq.s   loc_D4752
                move.b  (s_joystick_port_1).l,d0
                btst    #7,d0
                beq.s   loc_D47BC
                moveq   #1,d5
                bra.s   loc_D47BC
; ---------------------------------------------------------------------------

loc_D4752:                              ; CODE XREF: MainMenu_PlayAttractDemo+42↑j
                moveq   #1,d0
                cmp.l   (s_current_game_state).l,d0
                bne.s   loc_D4762
                bsr.w   RunLevelIntro
                bra.s   loc_D47AA
; ---------------------------------------------------------------------------

loc_D4762:                              ; CODE XREF: MainMenu_PlayAttractDemo+5C↑j
                move.w  (a3),(s_previous_gamepad_input).l
                tst.b   d2
                beq.s   loc_D4770
                subq.b  #1,d2
                bra.s   loc_D478A
; ---------------------------------------------------------------------------

loc_D4770:                              ; CODE XREF: MainMenu_PlayAttractDemo+6C↑j
                move.b  (a2)+,d3
                cmpi.b  #$FF,d3
                beq.s   loc_D47BC
                cmpi.b  #$7F,d3
                bls.s   loc_D478A
                move.b  d3,d2
                andi.b  #$7F,d2
                addi.b  #-1,d2
                move.b  (a2)+,d3

loc_D478A:                              ; CODE XREF: MainMenu_PlayAttractDemo+70↑j
                                        ; MainMenu_PlayAttractDemo+7E↑j
                moveq   #0,d0
                move.b  d3,d0
                move.w  d0,(a3)
                move.b  1(a3),d0
                move.b  (s_previous_held_buttons).l,d1
                eor.b   d1,d0
                and.b   1(a3),d0
                move.b  d0,(s_gamepad_input).l
                bsr.w   RunUpdate

loc_D47AA:                              ; CODE XREF: MainMenu_PlayAttractDemo+62↑j
                if OPT_DEMO_TIMING
                jsr     DemoTiming_Pass         ; this pass's VBlanks, after its update
                endc
                addq.w  #1,(s_main_loop_tick).l

loc_D47B0:                              ; CODE XREF: MainMenu_PlayAttractDemo+B8↓j
                cmp.w   (s_frame_counter).l,d4
                beq.s   loc_D47B0
                bra.w   loc_D4734
; ---------------------------------------------------------------------------

loc_D47BC:                              ; CODE XREF: MainMenu_PlayAttractDemo+4E↑j
                                        ; MainMenu_PlayAttractDemo+52↑j ...
                clr.l   (s_current_game_state).l
                jsr     ScreenTransition_ToBlack
                jsr     GEMS_MuteAllSounds(pc)
                nop
                move.w  d6,(a4)
                clr.b   ($FF0006).l
                move.l  d5,d0
                movem.l (sp)+,d2-d6/a2-a4
                rts
; End of function MainMenu_PlayAttractDemo


; =============== S U B R O U T I N E =======================================


Frontend_MainLoop:                              ; CODE XREF: Application_MainLoop:GAME_STATE_MAIN_MENU↓p
                move.l  d2,-(sp)
                jsr     IntroCutscene_SegaLogo
                move.l  d0,d2
                bra.s   loc_D47F2

                ;jsr     IntroCutscene_Prologue
                ;pea     (1).w
                ;jsr     Cutscene_MountMobius;IntroCutscene_SegaLogo
                ;jsr     Application_LoadAssetsToReturnToFrontend
; ---------------------------------------------------------------------------

loc_D47EA:                              ; CODE XREF: Frontend_MainLoop+28↓j
                jsr     OptionsMenu_Run
                moveq   #1,d2

loc_D47F2:                              ; CODE XREF: Frontend_MainLoop+A↑j
                                        ; Frontend_MainLoop+3A↓j ...
                move.l  d2,-(sp)
                jsr     MainMenu_Run
                addq.l  #4,sp
                moveq   #1,d1
                cmp.l   d1,d0
                beq.s   loc_D480A
                moveq   #2,d1
                cmp.l   d1,d0
                beq.s   loc_D47EA
                bra.s   loc_D4810
; ---------------------------------------------------------------------------

loc_D480A:                              ; CODE XREF: Frontend_MainLoop+22↑j
                if FEATURE_BONUS_MODE
                jmp     BeginBonusModeFromTitleScreen   ; Start plays the bonus stages in sequence
                else
                bsr.w   MainMenu_StartGameForPlayer
                bra.s   loc_D482C
                endc
; ---------------------------------------------------------------------------

loc_D4810:                              ; CODE XREF: Frontend_MainLoop+2A↑j
                jsr     IntroCutscene_Prologue
                move.l  d0,d2
                bne.s   loc_D47F2
                bsr.w   MainMenu_PlayAttractDemo
                move.l  d0,d2
                bne.s   loc_D47F2
                jsr     ResetGlobals
                move.l  d0,d2
                bne.s   loc_D47F2

loc_D482C:                              ; CODE XREF: Frontend_MainLoop+30↑j
                move.l  (sp)+,d2
                rts
; End of function Frontend_MainLoop
