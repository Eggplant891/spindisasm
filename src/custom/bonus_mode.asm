; ---------------------------------------------------------------------------
; Bonus mode: play the bonus stages in sequence from the title or options screen
; spinball_modified.asm only.
; ---------------------------------------------------------------------------

EndBonusMode:
                jmp     Frontend_MainLoop

BeginBonusModeFromTitleScreen:
                move.l  #1,($FFE000)
                bra.b   BeginBonusLevelFromTitle

BeginBonusModeFromOptionsScreen:
                move.l  d4,($FFE000)
                bra.b   BeginBonusLevel

BeginNextBonusLevel:
                add.l   #1,($FFE000)
BeginBonusLevel:
                ;jsr    MainMenu_StartGameForPlayer
                jsr     ScreenTransition_ToBlack
BeginBonusLevelFromTitle:
                jsr     GEMS_StopAll
                jsr     VDP_InitialiseSpriteData
                bra.b   BeginBonus
GoNextBonus:
                ; Did we just beat multiball level?
                cmpi.l  #0,($FFE000)
                beq.b   EndBonusMode
                ; Did we just beat final normal level?
                cmpi.l  #3,($FFE000)
                bne.b   BeginNextBonusLevel
StartMultiballLevel:    ; OK we will just start multiball now
                move.l  #0,($FFE000)

BeginBonus:
                move.l  ($FFE000),-(sp)
                jsr     Application_GoToBonusStage
                tst.b   d0
                bne.b   GoNextBonus
                bra.b   EndBonusMode
                ;jsr     OptionsMenu_Initialise
                ;jmp     OptionsMenu_Run

bonus_stage_fade_up:
                move.l  #$FF4180,($FF41A4).l
                ;jsr     ScreenTransition_FromBlack
                jmp     actually_start_bonus
