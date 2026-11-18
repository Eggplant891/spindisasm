; ---------------------------------------------------------------------------
; Frontend data ($9933E-$A8829 in the USA build): cutscene and main menu data,
; sequencer scripts and sprite lists, tile layouts and the intro graphics.
; The two are interleaved, so they are kept together.
; ---------------------------------------------------------------------------

word_9933E:     dc.w $40                ; DATA XREF: Cutscene_RobotnikFallsIntoMountMobius+138↓o
                                        ; Cutscene_RobotnikFallsIntoMountMobius+1C2↓o ...
                dc.l $50000
rom_tails_plane_front_sprites:      dc.l off_A17CC          ; DATA XREF: Cutscene_CreateTailsPlaneFrontSprites+C↓o
                dc.l off_A17D4
                dc.l off_A17DC
                dc.l off_A17E4
                dc.l off_A17EC
                dc.l off_A181C
rom_sprite_flags_none:     dc.w 0                  ; DATA XREF: Cutscene_RobotnikFallsIntoMountMobius+46↓r
                                        ; Cutscene_RobotnikFallsIntoMountMobius+8E↓r ...
rom_sprite_flags_hflip:     dc.w $800               ; DATA XREF: Cutscene_CreateTailsPlaneFrontSprites+3C↓r
                dc.b $10
                dcb.b   1,0                    ; align 2
                dc.w $8000
word_99364:     dc.w $E                 ; DATA XREF: sub_F2554+58↓r
word_99366:     dc.w $C                 ; DATA XREF: sub_F2554+4E↓r
off_99368:      dc.l rom_intro_tile_layout_sega_logo          ; DATA XREF: sub_F2554+62↓r
word_9936C:     dc.w 0                  ; DATA XREF: sub_F2E26+68↓r
word_9936E:     dc.w 0                  ; DATA XREF: sub_F2E26+5E↓r
off_99370:      dc.l rom_main_menu_tile_layout_background         ; DATA XREF: sub_F2E26+72↓r
word_99374:     dc.w 0                  ; DATA XREF: sub_F2E26+88↓r
word_99376:     dc.w 0                  ; DATA XREF: sub_F2E26+7E↓r
off_99378:      dc.l rom_main_menu_tile_layout_giant_bumper         ; DATA XREF: sub_F2E26+92↓r
word_9937C:     dc.w 0                  ; DATA XREF: sub_F2652+46↓r
                                        ; Cutscene_RobotnikFallsIntoMountMobius+11C↓r ...
word_9937E:     dc.w $A                 ; DATA XREF: sub_F2652+3C↓r
                                        ; Cutscene_RobotnikFallsIntoMountMobius+112↓r ...
off_99380:      dc.l rom_intro_tile_layout_veg_o_fortress        ; DATA XREF: sub_F2652+50↓r
                                        ; Cutscene_RobotnikFallsIntoMountMobius+126↓r ...
word_99384:     dc.w $C                 ; DATA XREF: sub_F2652+66↓r
word_99386:     dc.w $A                 ; DATA XREF: sub_F2652+5C↓r
off_99388:      dc.l rom_intro_tile_layout_veg_o_fortress_empty_topsection          ; DATA XREF: sub_F2652+70↓r
word_9938C:     dc.w $C                 ; DATA XREF: sub_F2C82+76↓r
word_9938E:     dc.w $F                 ; DATA XREF: sub_F2C82+6C↓r
off_99390:      dc.l rom_intro_tile_layout_robotnik_ship_static          ; DATA XREF: sub_F2C82+80↓r
word_99394:     dc.w 0                  ; DATA XREF: sub_F2652+AA↓r
                                        ; sub_F2C82+BA↓r
word_99396:     dc.w 0                  ; DATA XREF: sub_F2652+A0↓r
                                        ; sub_F2C82+B0↓r
off_99398:      dc.l rom_intro_tile_layout_background_sky          ; DATA XREF: sub_F2652+B4↓r
                                        ; sub_F2C82+C4↓r
word_9939C:     dc.w 0                  ; DATA XREF: sub_F2652+86↓r
                                        ; sub_F2C82+9A↓r
word_9939E:     dc.w $16                ; DATA XREF: sub_F2652+7C↓r
                                        ; sub_F2C82+90↓r
off_993A0:      dc.l rom_intro_tile_layout_ocean        ; DATA XREF: sub_F2652+90↓r
                                        ; sub_F2C82+A4↓r
                dcb.b   4,0                    ; align 8
off_993A8:      dc.l dword_A1B00        ; DATA XREF: Into_LoadIntroCutsceneTileLayouts+C↓r
                dcb.b   4,0                    ; align $10
off_993B0:      dc.l dword_A1A7C        ; DATA XREF: Into_LoadIntroCutsceneTileLayouts+20↓r
word_993B4:     dc.w 2                  ; DATA XREF: sub_F2652+CE↓r
                                        ; sub_F2C82+E4↓r
word_993B6:     dc.w $E40               ; DATA XREF: sub_F5B9E+46↓r
rom_intro_sega_logo_palette_question:    dcb.l 8,0               ; DATA XREF: sub_F2554+80↓o
                dcb.l 8,$EEE0EEE
                dc.b 0, $D
off_993FA:      dc.l $EEE            ; DATA XREF: sub_F2554+98↓o
                dc.b  $C
                dc.b $40
                dc.b  $C
                dc.b $40, $C, $40
                if REGION_EU_DATA
                include "src/frontend/data/frontend_data_eu.asm"
                else
                include "src/frontend/data/frontend_data_usa.asm"
                endc
                dc.l $ACE0CEE, $6000A, $E0E66, $EEE0E88, $E000A00
                dcb.b 2,0
off_9BD1A:      dc.l $40006          ; DATA XREF: MainMenu_PaletteCyclingRoutine:loc_F30F4↓o
                dc.l $A000E
                dc.w $66E
off_9BD24:      dc.l $20004          ; DATA XREF: MainMenu_PaletteCyclingRoutine:loc_F30FC↓o
                dc.l $8000C
                dc.b 0, $E
word_9BD2E:     dc.w 0                  ; DATA XREF: MainMenu_PaletteCyclingRoutine:loc_F3104↓o
                dc.l $40006
                dc.l $A000E
Pal_9BD38:      dc.w $40                ; DATA XREF: sub_F2E26+A2↓o
                dc.w 0, $EE, $4AC, $28A, $268, $48, $222, $422, 4, 6, $A, $E, $66E, $E88, $C44, $A00
                dc.w 0, 4, 6, $A, $E, $66E, $222, $422, $EEE, $222, $422, $E88, $C44, $A00, $E0, $E0
word_9BD7A:     dc.w 0, $EE, $4AC, $28A, $268, $48, $222, $422, 4, 6, $A, $E, $66E, $E88, $C44, $A00
                                        ; DATA XREF: ROM:00099E00↑o
                dc.w 0, $CCC, $666, $46C, $8AE, $ACE, $AEE, 6, $A, $E, $E66, $EEE, $E88, $C44, $A00, 0
                dcb.b   2,0                    ; align 4
                dc.l $FFF8FFE0, $60010008, $FFE8FFE8, $6002000D, $FFE0FFF0
                dc.l $60050004, $FFF0FFE0, $600D0008, $FFE8FFE8, $600F000D
                dc.l $FFE0FFF0, $60120008, $FFE8FFE0, $601A000E, $FFE0FFE8
                dc.l $601D000B, $FFE8FFE0, $60290000, $FFE0FFE8, $60350005
                dc.l $FFD8FFF0, $6036000B, $FFE8FFD8, $603A0000, $FFE0FFE0
                dc.l $60460006, $FFD8FFE8, $60470008, $FFE8FFF8, $604D000B
                dc.l $FFE8FFD8, $60500005, $FFD8FFE0, $605C0009, $FFD0FFF0
                dc.l $60600008, $FFE8FFF8, $60660004, 0
                dc.b $60 ; `
                dc.b $69, 0, $F
                dc.l $FFE0FFD8, $606B0000, $FFD8FFE0, $607B0006, $FFD0FFE8
                dc.l $607C000C, $FFE0FFF8, $6082000D, 0
                dc.b $40 ; @
                dc.b $86, 0, 6
                dc.l $FFF00008, $408E0000, $FFE80010, $40940000, $10, $4095000D
                dc.l $FFD00018, $40960001, $FFC80020, $409E0000, $FFD00028
                dc.l $40A0000B, 0
                dc.l $40A1000E, $FF980050, $40AD0000, $FFD80050, $40B90008
                dc.l $FFB80058, $40BA0000, $FFB80060, $40BD0005, $FF980068
                dc.l $40BE0000, $FFA80068, $40C20000, $FFF80008, $40C30007
                dc.l $FFF00010, $40C40003, $180010, $40CC0005, $200018
                dc.l $40D0000B, $20, $40D4000B, $FFD80020, $40E00000, $200028
                dc.l $40EC0000, $FFD00028, $40ED0006, $FFF00030, $40EE0000
                dc.l $180030, $40F40004, $FFC80030, $40F5000F, $FFB80038
                dc.l $40F70005, $FFA80040, $41070009, $FFD80040, $410B000F
                dc.l 0
                dc.b $41 ; A
                dc.b $11
                dc.b   0
                dc.b   4
                dc.b $FF
                dc.b $F0
                dc.b   0
                dc.b   8
                dc.b $41 ; A
                dc.b $21 ; !
                dc.b   0
                dc.b   1
                dc.b   0
                dc.b $20
                dc.b   0
                dc.b   8
                dc.b $41 ; A
                dc.b $23 ; #
                dc.b   0
                dc.b  $F
                dc.b $FF
                dc.b $E0
                dc.b   0
                dc.b $10
                dc.b $41 ; A
                dc.b $25 ; %
                dc.b   0
                dc.b   4
                dc.b $FF
                dc.b $D0
                dc.b   0
                dc.b $10
                dc.b $41 ; A
                dc.b $35 ; 5
                dc.b   0
                dc.b   4
                dc.b $FF
                dc.b $B0
                dc.b   0
                dc.b $18
                dc.b $41 ; A
                dc.b $37 ; 7
                dc.b   0
                dc.b  $F
                dc.b $FF
                dc.b $C0
                dc.b   0
                dc.b $18
                dc.b $41 ; A
                dc.b $39 ; 9
                dc.b   0
                dc.b   4
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $20
                dc.b $41 ; A
                dc.b $49 ; I
                dc.b   0
                dc.b  $F
                dc.b $FF
                dc.b $A0
                dc.b   0
                dc.b $20
                dc.b $41 ; A
                dc.b $4B ; K
                dc.b   0
                dc.b   2
                dc.b $FF
                dc.b $98
                dc.b   0
                dc.b $28 ; (
                dc.b $41 ; A
                dc.b $5B ; [
                dc.b   0
                dc.b   8
                dc.b $FF
                dc.b $E0
                dc.b   0
                dc.b $30 ; 0
                dc.b $41 ; A
                dc.b $5E ; ^
                dc.b   0
                dc.b   2
                dc.b $FF
                dc.b $C0
                dc.b   0
                dc.b $38 ; 8
                dc.b $41 ; A
                dc.b $61 ; a
                dc.b   0
                dc.b  $C
                dc.b $FF
                dc.b $C8
                dc.b   0
                dc.b $38 ; 8
                dc.b $41 ; A
                dc.b $64 ; d
                dc.b   0
                dc.b  $F
                dc.b $FF
                dc.b $98
                dc.b   0
                dc.b $40 ; @
                dc.b $41 ; A
                dc.b $68 ; h
                dc.b   0
                dc.b   2
                dc.b $FF
                dc.b $B8
                dc.b   0
                dc.b $40 ; @
                dc.b $41 ; A
                dc.b $78 ; x
                dc.b   0
                dc.b   7
                dc.b   0
                dc.b   8
                dc.b $FF
                dc.b $DA
                dc.b $61 ; a
                dc.b $7B ; {
                dc.b   0
                dc.b  $F
                dc.b $FF
                dc.b $E8
                dc.b $FF
                dc.b $DA
                dc.b $61 ; a
                dc.b $83
                dc.b   0
                dc.b   8
                dc.b $FF
                dc.b $E8
                dc.b   0
                dc.b $2A ; *
                dc.b $61 ; a
                dc.b $93
                dc.b   0
                dc.b   4
                dc.b   0
                dc.b $10
                dc.b   0
                dc.b $32 ; 2
                dc.b $61 ; a
                dc.b $96
                dc.b   0
                dc.b   6
                dc.b   0
                dc.b $18
                dc.b $FF
                dc.b $E2
                dc.b $61 ; a
                dc.b $98
                dc.b   0
                dc.b  $F
                dc.b $FF
                dc.b $C8
                dc.b $FF
                dc.b $E2
                dc.b $61 ; a
                dc.b $9E
                dc.b   0
                dc.b   3
                dc.b $FF
                dc.b $C0
                dc.b $FF
                dc.b $EA
                dc.b $61 ; a
                dc.b $AE
                dc.b   0
                dc.b   1
                dc.b   0
                dc.b $28 ; (
                dc.b $FF
                dc.b $EA
                dc.b $61 ; a
                dc.b $B2
                dc.b   0
                dc.b  $F
                dc.b   0
                dc.b   8
                dc.b $FF
                dc.b $FA
                dc.b $61 ; a
                dc.b $B4
                dc.b   0
                dc.b   3
                dc.b   0
                dc.b $28 ; (
                dc.b $FF
                dc.b $FA
                dc.b $61 ; a
                dc.b $C4
                dc.b   0
                dc.b  $F
                dc.b $FF
                dc.b $E8
                dc.b $FF
                dc.b $FA
                dc.b $61 ; a
                dc.b $C8
                dc.b   0
                dc.b  $E
                dc.b $FF
                dc.b $C8
                dc.b   0
                dc.b   2
                dc.b $61 ; a
                dc.b $D8
                dc.b   0
                dc.b  $E
                dc.b   0
                dc.b   8
                dc.b   0
                dc.b $1A
                dc.b $61 ; a
                dc.b $E4
                dc.b   0
                dc.b   0
                dc.b $FF
                dc.b $D0
                dc.b   0
                dc.b $1A
                dc.b $61 ; a
                dc.b $F0
                dc.b   0
                dc.b  $D
                dc.b $FF
                dc.b $D8
                dc.b   0
                dc.b $1A
                dc.b $61 ; a
                dc.b $F1
                dc.b   0
                dc.b   5
                dc.b $FF
                dc.b $F8
                dc.b   0
                dc.b $1A
                dc.b $61 ; a
                dc.b $F9
off_9C052:      dc.l $50000        ; DATA XREF: ROM:00099CB0↑o
                                        ; ROM:00099CCC↑o ...
                dc.b   0
                dc.b   0
                dc.b $61 ; a
                dc.b $FD
rom_main_menu_tile_layout_giant_bumper:     dc.w $28                ; DATA XREF: ROM:off_99378↑o
                dc.l $190000
                dcb.l $44,0
                dc.l $2010202, $2030204, $2050206
                dcb.l $10,0
                dc.l $2070208, $209020A, $20B020C, $20D020E, $20F0210
                dcb.l $E,0
                dc.l $1A0211, $2120213, $2140215, $2160217, $2180219, $21A021B
                dc.l $21C021D
                dcb.l $C,0
                dc.l $1A, $21E021F, $2200221, $2220223, $2240225, $2260227
                dc.l $2280229, $22A022B, $22C0000
                dcb.l $B,0
                dc.l loc_226+7
                dc.l $22E022F, $2300231, $2320233, $2340235, $2360237
                dc.l $2380239, $23A023B, $23C023D
                dcb.l $B,0
                dc.l $23E023F, $2400241, $2420243
unk_9C300:      dc.b   2                ; DATA XREF: ROM:000392BA↑o
                dc.b $43, 2, $44
                dc.l $2450246, $2470248, $249024A, $24B024C, $24D024E
                dcb.l $B,0
                dc.l $24F0250, $2510252, $2530253, $2530254, $2550256
                dc.l $2570258, $259025A, $25B025C, $25D025E, $25F0000
                dcb.l 9,0
                dc.l loc_25E+2
                dc.l $2610262, $2630264
                dcb.l 2,$2530253
                dc.l $2650266, $2670268, $269026A, $26B026C, $26D026E
                dc.l $26F0000
                dcb.l 9,0
                dc.l loc_270
                dc.l $2710272, $2730274, $2750253, $2530276, $2770278
                dc.l $279027A, $27B026A, $26B027C, $27D027E, $27F0000
                dcb.l 9,0
                dc.l loc_27E+2
                dc.b   2
                dc.b $81, 2, $82
                dc.b   2
                dc.b $83, 2, $84
                dc.b   2
                dc.b $85, 2, $86
                dc.l $2870288, $289028A, $28B028C, $28D028E, $26B028F
                dc.l $2900291, $2920000
                dcb.l 9,0
                dc.l word_292+1
                dc.l $2940295, $2960297, $2980299, $29A029B, $29C029D
                dc.l $29E029F, $2A002A1, $2A202A3, $2A402A5, $2A60000
                dcb.l 9,0
                dc.l dword_2A4+3
                dc.l $2A802A9, $2AA02AB, $2AC02AD, $2AE02AF, $2B002B1
                dc.l $2B202B3, $2B402B5, $2B602B7, $1D602B8, $2B90000
                dcb.l 9,0
                dc.l byte_2BA
                dc.l $2BB02BC, $2BD02BE, $2BF02C0, $2C102C2, $2C302C4
                dc.l $2C502C6, $2C702C8, $2C902CA, $2CB02CC, $2CD0000
                dcb.l 9,0
                dc.l $101A
                dc.l $2CE02CF, $2D002D1, $2D202D3, $2D402D5, $2D602D7
                dc.l $2D802D9, $2DA02DB, $2DC02DD, $2DE02DF, $2E00000
                dcb.l $A,0
                dc.l $2E102E2, $2E302E4, $2E502E6, $2E702E8, $2E902EA
                dc.l $2EB02EC, $2ED02EE, $2EF02F0, $2F102F2, $2F30000
                dcb.l $A,0
                dc.l $2F402F5, $2F602F7, $2F802F9, $2FA02FB, $2FC02FD
                dc.l $2FE02FF, $3000301, $3020303, $3040305
                dcb.l $B,0
                dc.l loc_306
                dc.b   3
                dc.b 7, 3, 8
                dc.b   3
                dc.b 9, 3, $A
                dc.l $30B030C, $30D030E, $30F0310, $3110312, $3130314
                dc.l $3150316
                dcb.l $C,0
                dc.l $3170318, $319031A, $31B031C, $31D031E, $31F0320
                dc.l $3210322, $3230324, $3250000
                dcb.l $C,0
                dc.l loc_326
                dc.l $3270328, $329032A, $32B032C, $32D032E, $32F0330
                dc.l $3310332
                dcb.l $E,0
                dc.l $3330334, $3350336, $3370338, $C90339, $33A033B
                dcb.l $10,0
                dc.l $100D
                dc.l $33C033C, $181A0000
                dcb.l $1C,0
                dcb.b 2,0
rom_main_menu_tile_layout_background:     dc.w $28                ; DATA XREF: ROM:off_99370↑o
                dc.l $1C2000
aABCDEFGHI:     dc.b '#=#>#?#@#@#A#B#C#D#E#F#G#H#I ',0
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.l $20002000
aIHGFEDCBAJ:    dc.b '+I+H+G+F+E+D+C+B+A#@#@+?+>#J ',0
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
aKLMNOPQRSTUVWXYZ:dc.b '#K#L#M#N#O#P#Q#R#@#S#T#U#V#W#X#Y#Z ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aZYXWVUTSRQPO:  dc.b '+Z+Y+X+W+V+U+T+S#@+R+Q+P+O ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aABCDEFGHIJK:   dc.b '#[#\#]#^#_#`#a#b#c#d#e#f#g#h#i#j#k ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aKJIHGFEDCBA:   dc.b '+k+j+i+h+g+f+e+d+c+b+a+` ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aLMNOPQRSTUVWXY:dc.b '#l#m#n#o#p#q#r#s#t#u#v#w#x#y ',0
                dc.b $23 ; #
aZ_27:          dc.b 'z#{#|#} ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
aZ_28:          dc.b '+}+|+{+z ',0
                dc.b $2B ; +
aYXWVUTS:       dc.b 'y+x+w+v+u+t+s ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $237E
                dc.b $23 ; #
                dc.b $7F, $20, 0
                dc.b $23 ; #
                dc.b $80, $23, $40
                dc.b $23 ; #
                dc.b $81, $23, $82
                dc.b $23 ; #
                dc.b $83, $23, $84
                dc.b $23 ; #
                dc.b $85, $23, $86
                dc.b $23 ; #
                dc.b $87, $23, $88
                dc.b $23 ; #
                dc.b $89, $23, $8A
                dc.b $23 ; #
                dc.b $8B, $23, $8C
                dc.b $23 ; #
                dc.b $8D, $23, $8E
                dc.b $23 ; #
                dc.b $8F, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2B8F
                dc.b $2B ; +
                dc.b $8E, $2B, $8D
                dc.b $2B ; +
                dc.b $8C, $2B, $8B
                dc.b $2B ; +
                dc.b $8A, $2B, $89
                dc.b $2B ; +
                dc.b $88, $2B, $87
                dc.b $2B ; +
                dc.b $86, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $23 ; #
                dc.b $90, $23, $91
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2392
                dc.b $23 ; #
                dc.b $93, $23, $94
                dc.b $23 ; #
                dc.b $95, $23, $96
                dc.b $23 ; #
                dc.b $97, $23, $98
                dc.b $23 ; #
                dc.b $99, $23, $9A
                dc.b $23 ; #
                dc.b $9B, $23, $9C
                dc.b $23 ; #
                dc.b $9D, $23, $9E
                dc.b $23 ; #
                dc.b $9F, $23, $A0
                dc.b $23 ; #
                dc.b $A1, $23, $A2
                dc.b $23 ; #
                dc.b $A3, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2BA3
                dc.b $2B ; +
                dc.b $A2, $2B, $A1
                dc.b $2B ; +
                dc.b $A0, $2B, $9F
                dc.b $2B ; +
                dc.b $9E, $2B, $9D
                dc.b $2B ; +
                dc.b $9C, $2B, $9B
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $23A4
                dc.b $23 ; #
                dc.b $A5, $20, 0
                dc.b $23 ; #
                dc.b $A6, $23, $A7
                dc.b $23 ; #
                dc.b $A8, $23, $A9
                dc.b $23 ; #
                dc.b $AA, $23, $AB
                dc.b $23 ; #
                dc.b $AC, $23, $AD
                dc.b $23 ; #
                dc.b $AE, $23, $AF
                dc.b $23 ; #
                dc.b $B0, $23, $B1
                dc.b $23 ; #
                dc.b $B2, $23, $B3
                dc.b $23 ; #
                dc.b $B4, $23, $B5
                dc.b $23 ; #
                dc.b $B6, $23, $B7
                dc.b $23 ; #
                dc.b $B8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2BB8
                dc.b $2B ; +
                dc.b $B7, $2B, $B6
                dc.b $2B ; +
                dc.b $B5, $2B, $B4
                dc.b $2B ; +
                dc.b $B3, $2B, $B2
                dc.b $2B ; +
                dc.b $B1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $23B9
                dc.b $23 ; #
                dc.b $BA, $33, $4C
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $23A6
                dc.b $23 ; #
                dc.b $BB, $20, 0
                dc.b $23 ; #
                dc.b $BC, $23, $BD
                dc.b $23 ; #
                dc.b $BE, $23, $BF
                dc.b $23 ; #
                dc.b $C0, $23, $C1
                dc.b $23 ; #
                dc.b $C2, $23, $C3
                dc.b $23 ; #
                dc.b $C4, $23, $C5
                dc.b $23 ; #
                dc.b $C6, $23, $C7
                dc.b $23 ; #
                dc.b $C8, $23, $C9
                dc.b $23 ; #
                dc.b $CA, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2BCA
                dc.b $2B ; +
                dc.b $C9, $2B, $C8
                dc.b $2B ; +
                dc.b $C7, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $23CB
                dc.b $23 ; #
                dc.b $CC, $23, $CD
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $3B ; ;
                dc.b $A5, $23, $CE
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $23CF
                dc.b $23 ; #
                dc.b $D0, $20, 0
                dc.b $3B ; ;
                dc.b $C6, $23, $D1
                dc.b $23 ; #
                dc.b $D2, $23, $D3
                dc.b $23 ; #
                dc.b $D4, $23, $D5
                dc.b $23 ; #
                dc.b $D6, $23, $D7
                dc.b $23 ; #
                dc.b $D8, $23, $D9
                dc.b $23 ; #
                dc.b $DA, $23, $DB
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $2B ; +
                dc.b $DB, $2B, $DA
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $23 ; #
                dc.b $DC, $23, $DD
                dc.b $23 ; #
                dc.b $DE, $23, $DF
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $23E0
                dc.b $23 ; #
                dc.b $E1, $20, 0
                dc.b $3B ; ;
                dc.b $91, $23, $E2
                dc.b $23 ; #
                dc.b $E3, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $23E4
                dc.b $23 ; #
                dc.b $E5, $23, $E6
                dc.b $23 ; #
                dc.b $E7, $23, $E8
                dc.b $23 ; #
                dc.b $E9, $23, $EA
                dc.b $23 ; #
                dc.b $EB, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $3B ; ;
                dc.b $4C, $23, $EC
                dc.b $23 ; #
                dc.b $ED, $23, $EE
                dc.b $23 ; #
                dc.b $4C, $23, $EF
                dc.b $23 ; #
                dc.b $F0, $23, $F1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $23F2
                dc.b $23 ; #
                dc.b $F3, $20, 0
                dc.b $23 ; #
                dc.b $F4, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $23 ; #
                dc.b $F5, $23, $F6
                dc.b $23 ; #
                dc.b $F7, $23, $F8
                dc.b $23 ; #
                dc.b $F9, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $23FA
                dc.b $23 ; #
                dc.b $FB, $23, $FC
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $23FD
                dc.b $23 ; #
                dc.b $FE, $3B, $A6
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $23FF
                dc.b $24 ; $
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $24 ; $
                dc.b 1, $24, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2403
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $33 ; 3
                dc.b $A6, $24, 4
                dc.b $24 ; $
                dc.b 5, $24, 6
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $24 ; $
                dc.b 7, $24, 8
                dc.b $24 ; $
                dc.b 9, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $24 ; $
                dc.b $A, $24, $B
                dc.b $24 ; $
                dc.b $C, $24, $D
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $240E
                dc.b $24 ; $
                dc.b $F, $24, $10
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2411
                dc.b $24 ; $
                dc.b $12, $20, 0
                dc.b $23 ; #
                dc.b $FD, $24, $13
                dc.b $34 ; 4
                dc.b $D, $24, $14
                dc.b $24 ; $
                dc.b $15, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2416
                dc.b $23 ; #
                dc.b $4C, $24, $17
                dc.b $24 ; $
                dc.b $18, $24, $19
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $241A
                dc.b $24 ; $
                dc.b $1B, $24, $1C
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $24 ; $
                dc.b $1D, $24, $1E
                dc.b $24 ; $
                dc.b 6, $3C, 1
                dc.b $24 ; $
                dc.b 1, $24, $1F
                dc.b $3C ; <
                dc.b $14, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2420
                dc.b $24 ; $
                dc.b $21, $2B, $CB
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b '$"$#$$$% ',0
                dc.b '$&$',$27,' ',0
                dc.b '$($)$* ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $242B
                dc.b $2C ; ,
                dc.b 1, $24, $2C
                dc.b $24 ; $
                dc.b $2D, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $242E
                dc.b $21 ; !
                dc.b $D6, $21, $D6
                dc.b $24 ; $
                dc.b $2F, $20, 0
a0123L4:        dc.b '$0$1$2$3+L$4 ',0
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $3401
                dc.b $24 ; $
                dc.b $35, $2B, $FD
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2436
                dc.b $21 ; !
                dc.b $D6, $21, $D6
                dc.b $24 ; $
                dc.b $37, $20, 0
                dc.b $24 ; $
                dc.b $38, $34, $31
                dc.b $24 ; $
                dc.b $39, $2B, $4C
                dc.b $24 ; $
                dc.b $3A, $3C, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $33 ; 3
                dc.b $F5, $33, $F6
                dc.b $33 ; 3
                dc.b $F7, $33, $F8
                dc.b $33 ; 3
                dc.b $F9, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $24 ; $
                dc.b 1, $24, $3B
                dc.b $21 ; !
                dc.b $D6, $24, $3C
                dc.b $24 ; $
                dc.b $3D, $20, 0
aA_0:           dc.b '$>$?$($@$A ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $33E4
                dc.b $33 ; 3
                dc.b $E5, $33, $E6
                dc.b $33 ; 3
                dc.b $E7, $33, $E8
                dc.b $33 ; 3
                dc.b $E9, $33, $EA
                dc.b $33 ; 3
                dc.b $EB, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $24 ; $
                dc.b $42, $21, $D6
                dc.b $21 ; !
                dc.b $D6, $24, $43
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2401
aDEFGH:         dc.b '$D$E$F$G$H ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b $2B ; +
                dc.b $C6, $33, $D1
                dc.b $33 ; 3
                dc.b $D2, $33, $D3
                dc.b $33 ; 3
                dc.b $D4, $33, $D5
                dc.b $33 ; 3
                dc.b $D6, $33, $D7
                dc.b $33 ; 3
                dc.b $D8, $33, $D9
                dc.b $33 ; 3
                dc.b $DA, $33, $DB
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2449
                dc.b $24 ; $
                dc.b $4A, $24, $4B
                dc.b $24 ; $
                dc.b $4C, $3C, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
aMN:            dc.b '$M$N ',0
                dc.b $23 ; #
                dc.b $A6, $24, $4F
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $33BD
                dc.b $33 ; 3
                dc.b $BE, $33, $BF
                dc.b $33 ; 3
                dc.b $C0, $33, $C1
                dc.b $33 ; 3
                dc.b $C2, $33, $C3
                dc.b $33 ; 3
                dc.b $C4, $33, $C5
                dc.b $33 ; 3
                dc.b $C6, $33, $C7
                dc.b $33 ; 3
                dc.b $C8, $33, $C9
                dc.b $33 ; 3
                dc.b $CA, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
aPQR:           dc.b '$P$Q$R ',0
                dc.b ' ',0
aST:            dc.b '$S$T ',0
aUV_0:          dc.b '$U$V ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $33A9
                dc.b $33 ; 3
                dc.b $AA, $33, $AB
                dc.b $33 ; 3
                dc.b $AC, $33, $AD
                dc.b $33 ; 3
                dc.b $AE, $33, $AF
                dc.b $33 ; 3
                dc.b $B0, $33, $B1
                dc.b $33 ; 3
                dc.b $B2, $33, $B3
                dc.b $33 ; 3
                dc.b $B4, $33, $B5
                dc.b $33 ; 3
                dc.b $B6, $33, $B7
                dc.b $33 ; 3
                dc.b $B8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2457
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
aXYZ3:          dc.b '$X$Y$Z$[$3 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $3394
                dc.b $33 ; 3
                dc.b $95, $33, $96
                dc.b $33 ; 3
                dc.b $97, $33, $98
                dc.b $33 ; 3
                dc.b $99, $33, $9A
                dc.b $33 ; 3
                dc.b $9B, $33, $9C
                dc.b $33 ; 3
                dc.b $9D, $33, $9E
                dc.b $33 ; 3
                dc.b $9F, $33, $A0
                dc.b $33 ; 3
                dc.b $A1, $33, $A2
                dc.b $33 ; 3
                dc.b $A3, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $24 ; $
                dc.b $5C, $24, $5D
                dc.b $24 ; $
                dc.b $5E, $24, $5F
                dc.b $24 ; $
                dc.b $60, $24, $61
                dc.b $24 ; $
                dc.b $62, $24, $63
                dc.b $3C ; <
                dc.b 1, $24, $64
                dc.b $24 ; $
                dc.b $39, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2340
                dc.b $33 ; 3
                dc.b $81, $33, $82
                dc.b $33 ; 3
                dc.b $83, $33, $84
                dc.b $33 ; 3
                dc.b $85, $33, $86
                dc.b $33 ; 3
                dc.b $87, $33, $88
                dc.b $33 ; 3
                dc.b $89, $33, $8A
                dc.b $33 ; 3
                dc.b $8B, $33, $8C
                dc.b $33 ; 3
                dc.b $8D, $33, $8E
                dc.b $33 ; 3
                dc.b $8F, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
aEFGHHIJKL:     dc.b '$e$f$g$h$h$i$j$k$l ',0
                dc.b ' ',0
                dc.b ' ',0
aMNOPQR:        dc.b '$m$n$o$p$q$r ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
a3o3p3q3r3s3t3u3v3:dc.b '3o3p3q3r3s3t3u3v3w3x3y ',0
                dc.b $33 ; 3
aZ333:          dc.b 'z3{3|3} ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
aSTUVWX:        dc.b '$s$t$u$v$w$x ',0
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
aYZ:            dc.b '$y$z${$|$}$~ ',0
                dc.b ' ',0
a33333a3b3c3d3e3f3:dc.b '3]3^3_3`3a3b3c3d3e3f3g3h3i3j3k ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $247F
                dc.b $24 ; $
                dc.b $80, $24, $81
                dc.b $24 ; $
                dc.b $7F, $24, $82
                dc.b $24 ; $
                dc.b $83, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
a3m3n3o3p3q3r3s3t3:dc.b '3M3N3O3P3Q3R#@3S3T3U3V3W3X3Y3Z ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
a3333a3b3c3d3e3f3g:dc.b '3=3>3?#@#@3A3B3C3D3E3F3G3H3I ',0
                dc.b $20
                dcb.b   1,0                    ; align 4
                dcb.l $B,$20002000
                dc.l $20000004, $20FFF8
                dc.b $64 ; d
                dc.b $84
off_9D0FA:      dc.l $80000        ; DATA XREF: sub_F2E26+C2↓o
                dcb.b   2,0                    ; align $10
                dc.b $24 ; $
                dc.b $86
rom_main_menu_tileset:     dc.w $FFFF              ; DATA XREF: sub_F2E26+52↓o
                dc.l $1081C          ; "����������������������\r�����������"
                dc.l $48B0A0C1, $8308132A, $34F8E0DF, $BF85101F, $278E04E
                dc.l $A0BF8A05, $1B4EBCF8, $E0A23B8F, $EE428A1C, $29F21F48
                dc.l $922853AA, $C408B1E5, $83812F2D, $EF437B3, $A6CC8918
                dc.l $290AD449, $B1A24700, $1E7B7E14, $7972A5D1, $A348932A
                dc.l $5DCAB4A9, $53A3EDDA, $85F4D6CD, $5DBB6E55, $A956BD9A
                dc.l $156BCBAF, $4258225, $D8D06151, $96117762, $BC88D367
                dc.l $C889FFDC, $750C79F6, $A95DA30B, $634EB409, $54AD5F9C
                dc.l $21DAC1D, $6CB162CF, $B66D85D6, $BDCBB8B1, $E3C79093
                dc.l $52B51AD5, $9DD6A858, $DD61ED86, $99F3E6B1, $60F5428C
                dc.l $D971A35C, $8F20133A, $74F814B4, $42BD346F, $EA040C94
                dc.l $F0E1C33F, $838A14CA, $9BA86FBA, $2277C666, $8B3BA4E2
                dc.l $C8C8932B, $5FDE542A, $4AE7CC91, $57F646B5, $B356CF9B
                dc.l $3773CDCE, $3DB4F0C2, $E2CAFD, $1DBD3CE4, $810F1B9E
                dc.l $66EBEBD, $52E8DE44, $42AF4A59, $24FDAB53, $BB2D76EF
                dc.l $DE39F5A8, $575DB71D, $77041668, $A0570CD9, $341B716F
                dc.l $15879677, $3BF1155B, $5FB4CDB6, $2061B515, $D61B7B43
                dc.l $F187946B, $2E7D97A1, $78C779E8, $2188303D, $64923BE2
                dc.l $99E8624A, $F08514D5, $5865ADF8, $E28D3202, $A8595507
                dc.l $22081A6C, $7FB18562, $84445268, $21864232, $6858836F
                dc.l $E5D6E493, $E319B7DB, $944CBA15, $E595FBE1, $A82553F4
                dc.l $4D66D556, $99EDF865, $5760F668, $E6992092, $46D35C73
                dc.l $75B8E59B, $A39A49E, $9B6FE218, $637D966D, $755558AB
                dc.l $D5F92275, $94B5431D, $56039EF9, $D9900901, $299B6D55
                dc.l $D666E541, $12C58598, $6E1CB697, $264C98DE, $44E1A613
                dc.l $C676E45F, $1495E866, $967E96EA, $A15663EE, $C81957AA
                dc.l $6E27A0A1, $B01A8868, $46E19934, $6BADAC05, $E79A9AE0
                dc.l $91489EA9, $EE655A1A, $9BA8016B, $2C4A2D1E, $AB657C78
                dc.l $4E86599E, $AB66B699, $B2FC0138, $2876B1F6, $9897828C
                dc.l $3EBA6BA6, $9C828AE4, $92E44E0A, $A5A3E852, $7AE58656
                dc.l $8A4A2AB5, $F03E0723, $8CAF1258, $68B6F81A, $7A6B4102
                dc.l $88B00400, $30980106, $364460, $6C11184, $81F00433
                dc.l $146C031A, $96182CB1, $19139861, $F0AC0703, $60490C02
                dc.l $85310100, $6C460C6, $C806571C, $410C06C7, $3081C124
                dc.l $A331B2C0, $2990148, $41ED0406, $8D40ED1C, $EC803511
                dc.l $A04B18, $3698614A, $C9168F91, $72042C5B, $EC720C16
                dc.l $80E1B1CC, $23A301C0, $C8332BD4, $8D3731BB, $2150045A
                dc.l $3C0F5D6, $5D7FED75, $D761741D, $43D71674, $6D86DA0E
                dc.l $406CEBE, $28CA2090, $C208830, $4209238B, $6105D265
                dc.l $3DB1C4, $46A38172, $D2119461, $6CA4E4F, $6043212F
                dc.l $5732721A, $34101F7, $4003CC20, $500E070F, $10B10839
                dc.l $4D32D2, $16871E06, $D2691862, $71E9160F, $C4018AA
                dc.l $C7A07AD3, $31432210, $E402C9BE, $AF080381, $20D00026
                dc.l $CCDD3B00, $780320C3, $DE039400, $74D00287, $313218B0
                dc.l $4F6D3BED, $938F2580, $DBBB761, $C6F4D658, $638611DD
                dc.l $58E38D19, $D6706646, $1BD6B441, $8615D618, $310611D6
                dc.l $D0000441, $20C5400, $FD1A00, $12303, $B0F7C1A1, $F607118
                dc.l $64B09805, $B4673002, $BECC60D6, $33D8F704, $164081BD
                dc.l $CF202210, $41BFCC20, $612584C, $6F7CF39B, $C54037B1
                dc.l $20908E64, $65B044EA, $62A63A98, $81460406, $30181AF6
                dc.l $2781C345, $A06223B3, $412246C6, $BA2A54C1, $2920340
                dc.l $1A1E5886, $E8298400, $231C2C1, $A603D02, $90CF0A46
                dc.l $C89E1184, $680D0310, $2189F683, $22009208, $44239041
                dc.l $20447820, $58AE2810, $2DFA106E, $D1808D6, $40853F
                dc.l $600097, $78880D4C, $328047C4, $5052B72, $A33BDE61
                dc.l $123AC665, $3578CCA3, $1EF7C847, $3CD66335, $5570483D
                dc.l $8AE0107A, $10F21FF3, $38E4140E, $3984222C, $A46D02C1
                dc.l $9A03DA71, $F0074E3, $1C7F6800, $26FDE18D, $3FF8A31B
                dc.l $9EBCDA3F, $4F50E4E, $D2B11D76, $64511F57, $A9C77C38
                dc.l $241F9970, $48266209, $CB58CE32, $13B5BCA5, $2E778989
                dc.l $5BF67296, $87B86530, $67998759, $62020E00, $D85303BC
                dc.l $51336FDC, $A30F00B8, $871DA0F9, $77340D3, $1FD60480
                dc.l $37B2B94D, $68BE239B, $FF00A738, $A1194E72, $8E333CE0
                dc.l $B40734F3, $71096866, $E2128D00, $40260EE1, $8791EA2
                dc.l $6D98C083, $40309107, $58000011, $C804C021, $AA86874D
                dc.l $8240F03, $8183ED6C, $9700DB3D, $C0766604, $40022604
                dc.l $91300AE4, $1A026940, $44AFD10F, $68F41B, $B8463B
                dc.l $FEA1516F, $8CD20F74, $BC863F1C, $A25296AE, $E61A2F5D
                dc.l $CD3956E3, $803F3804, $334DCF, $1DEE7010, $8B3600A3
                dc.l $1E352303, $98418C9F, $EEF41B7F, $50852AEE, $F00D94F5
                dc.l $E31D1E34, $A93C2250, $4811AC66, $6AB2182, $2CEFF08F
                dc.l $4C548208, $F5184208, $48200F12, $64E11FF9, $F8042BF9
                dc.l $78079BDE, $A10F7F78, $C74F9FAA, $52937EF2, $94AA3CC1
                dc.l $4AFF7183, $BDFE6035, $1F00AC60, $1DF282D5, $E4603587
                dc.l $FC475B1D, $22832738, $240B9528, $A40CBEE0, $10295440
                dc.l $9021A0EC, $3F842001, $874CD5B3, $56452456, $11A9D57F
                dc.l $50A1B444, $20643EAA, $80857F54, $220B79A8, $7118850
                dc.l $32ACCE0, $B643B8AD, $C841041, $11781069, $BF8DC054
                dc.l $91368F10, $20AD1E32, $8C104FE, $318511FC, $75AD7B74
                dc.l $AC432210, $C11CDC96, $897A001, $1160BBDD, $3B502109
                dc.l $77A8040D, $2E215E00, $D4810658, $1CC811EA, $200410B0
                dc.l $5777ED15, $88EE5C03, $DD57AE26, $9668A565, $26EE708F
                dc.l $9D5262B5, $36CCE52D, $2F31CB4B, $D0E19D74, $18818175
                dc.l $9760818C, $602055B8, $841440B0, $60003418, $F76CD
                dc.l $1DF2D05C, $E3F7812, $191E8117, $C7A2D18C, $46B4C441
                dc.l $35B18A53, $CC6214BB, $98A71EED, $C658BC91, $CAD5D8D1
                dc.l $950E892C, $5ACFDAD5, $43A01513, $75E83114, $F281883A
                dc.l $80031187, $B8D95B05, $D28D9B81, $66B59700, $4525B0A0
                dc.l $70054E1, $10A00000, $16EA2090, $43E4B087, $2C9E117
                dc.l $5220481, $10000520, $1A00E506, $C2B13356, $402031F8
                dc.l $C2192560, $460164E0, $212138C2, $43244059, $1950C0A6
                dc.l $1488143, $F2EC1009, $A8F51F13, $B0E93F28, $B09A0B34
                dc.l $FAD10E71, $74A421FD, $F49575A, $B30708E4, $3F6C4009
                dc.l $87E4A110, $8EB5C479, $FF718233, $8E10973, $7BC419E1
                dc.l $283C9B0E, $E0048C55, $34AC1DA2, $E8FADAFA, $D6B8CEB5
                dc.l $AE6F1ABD, $B701C00B, $D068F203, $CCF08606, $A8D51E66
                dc.l $F0C7371C, $D20F938E, $D2D9DDB0, $633756E3, $EC7FD871
                dc.l $D7B79EC7, $2B9380D6, $4A5C0296, $5828E63C, $A9F0CE4A
                dc.l $88D99263, $1C6537C0, $31B24F3A, $84D8ABB1, $7B63DBB
                dc.l $1A127836, $8DF43881, $1F36FB07, $5F2B648C, $C95CF7D4
                dc.l $DCD0E47F, $201B1CFF, $E8871110, $2E043F00, $20DF640E
                dc.l $E809123A, $107F23C4, $21233864, $C631AE71, $8D73FB1F
                dc.l $A76C810, $D2F88F7A, $907CDEBB, $DEA5CA57, $AE7233EC
                dc.l $F40E1194
                dc.l $81E54054, $604A1498, $DC97B003, $76F39045, $9E0B6F12
                dc.l $34A0DB00, $6440822F, $C8800628, $CF753E04, $CC729513
                dc.l $38136728, $E686A780, $74ACC80, $6B79D55, $1BED0D1
                dc.l $40B66300, $1DF1060C, $46F98EB0, $33DB8ED7, $4E7A2B65
                dc.l $89CBA643, $BDC007B6, $441E6660, $893B0C81, $8779882
                dc.l $FBF4FE3E, $F78DD987, $1188800, $6E201012, $D4F90A34
                dc.l $B981A43C, $F9103D3F, $64D64218, $805B85A0, $6712DCE1
                dc.l $87FB05B, $D1E218F, $1048E006, $F4104104, $4AF00FD1
                dc.l $77B6F354, $9D87E81D, $22821078, $D6F5FF08, $FD6A42FB
                dc.l $F79AC86, $1E7C5408, $D2001000, $CB9FF10E, $F40080E3
                dc.l $DBFD23B, $F8838E9C, $74082A1D, $526DB5EB, $BAB00E59
                dc.l $6EA1A51B, $1E847A0, $B3FF30AE, $638D5B58, $D12F37B9
                dc.l $117802EA, $3F801008, $C240E03, $B981F931, $8C7E00C8
                dc.l $C308E6CF, $7710C223, $843940A0, $F6370880, $43480006
                dc.l $CFD2A190, $39F16F, $608981FF, $E419A467, $7021C386
                dc.l $E1F428C, $28F1E011, $28006AE4, $102E00A, $25000032
                dc.l $7AECE851, $A3C79226, $4FA24CA9, $F2E4803B, $24EE4821
                dc.l $21EF081D, $11F45294, $11F18F84, $1D2914E9, $FCA367E2
                dc.l $D0401278, $6CE3448, $C2A01083, $823E61B, $982FD3BF
                dc.l $A999AC66, $CA9AE94E, $56985BA5, $80B83305, $4001122
                dc.l $56025848, $C3E08822, $544590C8, $9249C408, $B942EA66
                dc.l $A283F70A, $1DB972B2, $98495347, $44114B47, $A4982551
                dc.l $87AC1023, $6429D510, $3201391, $31203299, $9101C20C
                dc.l $58009D01, $90452B7A, $729D2200, $EE500909, $C3E38C92
                dc.l $2447C32E, $29C0A380, $1B1E49FC, $120E08F, $3F0006FE
                dc.l $B9D37D64, $A801B7F, $E8E176F7, $EF4E3BE5, $FEBCBDFB
                dc.l $D72EFA3F, $6F0E63AF, $C509240, $C92B1E8B, $E42670A7
                dc.l $5F802BD5, $27F07E57, $7E20800A, $7FFE4588, $60FE4E9D
                dc.l $19038544, $F8717F82, $C1184E27, $3EF48541, $FA0DF482
                dc.l $411F1C98, $E04004FE, $335A002F, $DD418179, $F41CF1DE
                dc.l $3F7F4CF7, $CF730375, $439D7200, $82E89080, $3213890
                dc.l $4E03C5F3, $C440F394, $480F0506, $4530627E, $345F0E2
                dc.l $3F740D34, $C30C2AEA, $58C33F44, $994F15, $4316C71E
                dc.l $1EF7974, $C4727710, $71230D55, $3C414F08, $750515C2
                dc.l $52552614, $A2960655, $F1C94095, $5431503D, $4DE6F8DF
                dc.l $400A8118, $D54054FD, $93559B99, $5C02E425, $75549145
                dc.l $1D4D6D19, $918A4525, $B4679E20, $7A391011, $81CEB016
                dc.l $7C112C15, $427C11C4, $B0A81066, $8D50CF90, $57643527
                dc.l $9C77CE29, $4087732, $165A68D8, $810A4008, $1E3D08C0
                dc.l $125C02, $400CC60D, $E19E3F42, $DCF09C0C, $97F4F30E
                dc.l $6ED6A5E0, $4F74A1A6, $A4687C71, $DD71C725, $16FE2915
                dc.l $9B951031, $62B1CBB2, $39555559, $6125410D, $C1467004
                dc.l $1532D023, $420412FC, $2383A2FF, $CCA3AD89, $11201582
                dc.l $4127FE33, $C49A5469, $D5AE565C, $7DF55558, $9D7DF6E9
                dc.l $427BE683, $E054E466, $15C109D4, $4E305808, $12DC0043
                dc.l $1554D071, $D91D429C, $46AFA7BC, $420C1B77, $1E0DA0A3
                dc.l $8E099891, $F124BE02, $9A45966, $25818921, $324840C3
                dc.l $3B931011, $1D3D2354, $E7CE08BA, $FE330275, $22CC3CA2
                dc.l $802FE20, $828A1E88, $A01F0922, $18E80DD0, $26BA40F4
                dc.l $7D05818B, $3472EC45, $5CD21016, $5B91B119, $650CA16D
                dc.l $19540099, $712532C4, $47831444, $54E146B8, $35F4430E
                dc.l $5CFE9443, $D73BFE98, $25A00C3A, $FF83987E, $E1FAA0A1
                dc.l $848CB70, $A5383207, $358280FE, $C8B0E710, $75FF438E
                dc.l $8F1AD230, $C54045DC, $7C0F2522, $DC40C80C, $46D03183
                dc.l $2E4D9764, $B108529B, $11DF15EE, $E984D0, $2238C1B6
                dc.l $83E9A55, $506237AA, $FD36CDAE, $7FF128E9, $8889E0C3
                dc.l $38A9670B, $173D43BE, $1C410FEA, $76F10E39, $60D32D0
                dc.l $3DEADE33, $C50EF74C, $42032894, $D0900A00, $964302C0
                dc.l $E51E8182, $F9492C94, $B444F600, $78EF1139, $B0884F3E
                dc.l $F4E4E2, $113DD7FB, $C3FE2ED9, $FFB3C42E, $BBFC634E
                dc.l $C6FF8443, $8275F578, $E38F8603, $51A71002, $AACF13EA
                dc.l $38B2A58, $6E7AD753, $82F63037, $80B30040, $605F048
                dc.l $9C6E011, $130C4134, $19F4480E, $3E66034B, $486D6023
                dc.l $A00111B8, $1681069A, $E47B0030, $9FF5BAE7, $428FE8C0
                dc.l $35B1998D, $A84E2800, $814213E, $5208419, $C88006AE
                dc.l $49C00866, $A80210E9, $42C48F8D, $A00CAE93, $D6A3AEF0
                dc.l $731E8C4, $1DE16A87, $37B2F521, $1918C427, $2B5A1644
                dc.l $D4F48F7A, $3C4140F5, $A0C18876, $741F0291, $81406540
                dc.l $5A1D1615, $11A44CD, $C8530A1, $9233002, $20C9A06A
                dc.l $22A0810D, $CC50353B, $1A410455, $78CFE94C, $742519B0
                dc.l $EC1F7719, $8629072, $A2700928, $5B62849B, $2209340F
                dc.l $311C420, $4530483D, $F2E4A72B, $DD088D89, $B4421904
                dc.l $141F0B6C, $2E0D5610, $41C930D1, $B96DD1C0, $8E57F083
                dc.l $11EEE08E, $6E2C653A, $2C8B0E25, $7B66224C, $DECD9026
                dc.l $4AA4594C, $74A262B2, $4E406651, $9159F4F3, $36033D0A
                dc.l $9AC19407, $5CC08523, $7B5CEB8B, $20AC0A11, $830F92
                dc.l $7CD323E1, $480053D, $62961910, $E16322D8, $9A59AE50
                dc.l $9B3B8C3, $1D8F3A13, $BAF0A448, $A70CC140, $F2108281
                dc.l $A4200D67, $76282813, $A1071683, $72A27E24, $B21FD699
                dc.l $C83D0C52, $8881E043, $71F72004, $C264A03, $501485
                dc.l $338C8F00, $22500033, $4C0008F, $8B4D7C44, $45002B44
                dc.l $C0025408, $41254C70, $BA1AF811, $824D1B80, $4748C6B5
                dc.l $12582254, $350D4C0, $A60099F, $66263325, $45090D01
                dc.l $A01D52B9, $316365E8, $A8046C00, $86F80471, $51235894
                dc.l $4DC48D5, $F88C0009, $6F0CD615, $EE0022EA, $38842B55
                dc.l $19D23FB0, $A62E2ACC, $8BF218, $D83FE221, $2D7015C1
                dc.l $7F1AEAC6, $5CA303B3, $87F82A02, $38CC9801, $C6303031
                dc.l $2C8A0C53, $88CF1846, $305832D0, $650A5980, $94193C28
                dc.l $BB112056, $4937B54, $B0103B10, $7BD8930C, $C50AD43F
                dc.l $C254A681, $24F21F0C, $5AC842FF, $15687A0, $E91F66B8
                dc.l $6C012230, $68E8AA1, $631B002, $146B10C4, $29682B88
                dc.l $AF8D8F0D, $DC38D811, $1CC1B077, $601B09FC, $D10DBAF8
                dc.l $C31DC85C, $EE314FF4, $A8485252, $6041202, $81E48149
                dc.l $EB22A568, $7419A3C, $AEB4C86E, $B12C77D6, $D489EB58
                dc.l $7733D93D, $21B23FB0, $A3158600, $D51AD4D1, $B05332E2
                dc.l $21C64097, $4FD8008A, $5EA2E617, $BCC15F77, $50F309EF
                dc.l $A0E6DC7C, $19AE8264, $AB20F5A8, $E68D8849, $CC13BD6D
                dc.l $201156E4, $891A7990, $1351D391, $2B3A51B6, $2E8B2778
                dc.l $94C17856, $301E108C, $7837FD8, $E71FF768, $D23DEE11
                dc.l $A629E423, $B73A041, $4D680085, $49948438, $1E598D47
                dc.l $4690C01A, $AC227B4A, $D08446B1, $C30B8F30, $C0181E81
                dc.l $86051B60, $80515943, $A116880, $5F23600D, $1316C057
                dc.l $BB8D8094, $E3D3A86D
                dc.l $BD179677, $884011BC, $4A01AFBE, $4349CAC1, $905D179A
                dc.l $21E018E4, $B40D496D, $10CE44AE, $83186A21, $C9A5D859
                dc.l $6308204, $14A00620, $4465F43, $600AFCB8, $765179B5
                dc.l $2AA31B6D, $47589E41, $5A5E4D82, $5797C3C5, $8778151F
                dc.l $C1C20725, $1AD56937, $92300287, $F31115A5, $31D8546
                dc.l $73A0381, $108C760, $6570781, $6B4A8C0F, $D5683DD8
                dc.l $89001B0, $B8D6F518, $763B0632, $10B6124D, $1D4302AC
                dc.l $70873118, $E13D74B0, $C140E860, $8481CCE1, $D9FFE003
                dc.l $1206C287, $4585B01, $D65EC0B6, $ADCD8060, $F181019A
                dc.l $E0052CBE, $AD076030, $800657E0, $C3022230, $1230083
                dc.l $8319800, $1B7E1401, $23442708, $36F0DF3C, $40996245
                dc.l $2EDAD18A, $5E541016, $65C20990, $2004D31A, $1A56366
                dc.l $21962557, $271DD289, $75B0F88D, $7B46470A, $2312C39E
                dc.l $383E1031, $10480C98, $1C0326C9, $80C94A60, $32154833
                dc.l $C5CAAF64, $8B2B1923, $91063851, $66066209, $3C19418B
                dc.l $D8694049, $DA51126F, $78C401D0, $F0480326, $D60E1A42
                dc.l $23060070, $403546D5, $80714800, $472701, $BC2184
                dc.l $23089D06, $7F684039, $94D40E02, $ACCD1B5D, $E08D379C
                dc.l $30106F5C, $8343E7E0, $9085BC61, $A16F5808, $697490FB
                dc.l $95E690C8, $39A4780E, $21669E25, $FE910718, $50210D19
                dc.l $2480012A, $71070000, $C10C3AC6, $1C8F8BEC, $911055FA
                dc.l $1EAC301E, $30286F79, $154F7E20, $9C30081F, $CE207CF
                dc.l $837E209F, $177DE8CF, $F0F933FC, $11CA80F, $CE1F9403
                dc.l $F3FC0C3, $23EF48C9, $40C0806D, $3378C40E, $DF6305C4
                dc.l $ACF0A81F, $5402B12F, $288011F8, $9000698, $1C000B30
                dc.l $C6133CC2, $8B332099, $192631B1, $F1403090, $3C58FF1E
                dc.l $9CA8281F, $800180EE, $7BC4FB28, $29C0102C, $E2F8B40F
                dc.l $4FDFF50, $3FFB0DD2, $FE81B4C3, $420E403F, $AEA1A8
                dc.l $6E784351, $ED372EFA, $DDF1FEF5, $3E49FC0, $6B02FF11
                dc.l $1C58F0A0, $C1840C11, $3A5CF850, $A1C43B14, $DD597457
                dc.l $30A3C68D, $1AEF09BC, $77E71F48, $4AF56444, $388912E5
                dc.l $888CDD5A, $76BB8891, $A3CC9934, $6BCEF428, $3224C83F
                dc.l $1405BA7B, $70F80CD, $8CF7FE08, $BC534760, $9E210265
                dc.l $541028E1, $89BF7F24, $FE7DFBF7, $A4DFBB7F, $FDBC09F4
                dc.l $B6F55FCC, $A1646F16, $CF9AF27, $C89C7FE0, $DD310A00
                dc.l $AE500074, $EBDA152A, $705E417A, $65FBCAC4, $29F2ACE0
                dc.l $9C1F8DA6, $35BAF630, $BCB500DE, $60D49B7, $2DDD7F75
                dc.l $83DEBD8C, $39730E49, $5FFED510, $D3F9F393, $7F54C4FC
                dc.l $F8476FCC, $BD46456, $D32BB3BA, $5EA212FF, $DE18AA7A
                dc.l $C7D0CA3B, $7664A4B5, $37E5DF9F, $7749FF38, $284AD9A2
                dc.l $6500CB33, $3B7F0E9D, $AEBBBA16, $E976F3E6, $E5C4BEC
                dc.l $2EBDB97C, $7931A3AA, $F1AA9899, $3F8F3EBD, $32F3AABA
                dc.l $296BD512, $FED6EBF1, $3874FBB6, $2C96BF77, $1B76BD78
                dc.l $17C22EBC, $C8D3DF2E, $61E8860, $8206C652, $2007C1EC
                dc.l $725E04E7, $5135D85, $7581431D, $86005487, $5750E0B9
                dc.l $C34C7BDD, $98F75E88, $E3C1F75D, $8ADDB4E3, $923F2E3D
                dc.l $C3623712, $F4D31207, $2E7613C1, $B2C46F0, $A8BB108
                dc.l $E3622CCA, $B828A18B, $1C30F382, $3B472669, $1E9348B6
                dc.l $83990374, $3900E503, $EDB00280, $3FDA2CF3, $403FACEC
                dc.l $F2803AC1, $E8C74D30, $1C78190C, $33EA9CC7, $CD79ACA4
                dc.l $A7DE79EB, $99D7CC79, $759AD7CA, $79799A37, $2233CAF4
                dc.l $D94C9FAD, $78E3E78A, $CC0CAACD, $9F57C2A7, $D332D69
                dc.l $83A28A92, $76B3A145, $ED68F3E6, $9BE6ED72, $A432B114
                dc.l $CAC19F23, $A228AA7B, $2E051A9F, $4B914ECA, $6A4BEE6C
                dc.l $A7CD7557, $AEF8A637, $8D3273A5, $79B732A3, $297A73B6
                dc.l $F7DE75DB, $BD8ADDAB, $D719BBA2, $4BDAC0C4, $5E9F78B6
                dc.l $A6DB429, $1AEB4EAC, $D50673ED, $68D1E09, $67B7DE86
                dc.l $D8CA7B60, $DEA0E3F, $D8BD83ED, $3BFC6CF0, $8E3FF1EC
                dc.l $42E3BB8D, $BEFBE6BB, $E6BD6B97, $4518B697, $DDB0D2B2
                dc.l $EA8D773F, $8975697B, $BD9EB78B, $84CC70FB, $AD9C24E6
                dc.l $19AC2AAD, $CCE78D3C, $11FC03A0, $81042A98, $602C0772
                dc.l $D0E0839C, $3263E091, $2051F4C0, $C9003C40, $D16477D4
                dc.l $754F5D0F, $64864722, $99647247, $CD38E78C, $84539FB
                dc.l $7CC7C977, $3C50905D, $87587634, $5D7758B6, $74649541
                dc.l $C772CB2A, $473D1965, $163686C7, $1F8D35FD, $D664CD5D
                dc.l $7DF574D6, $6507007C, $DE8013AB, $B0ABFEFB, $2F7760FD
                dc.l $F3363CED, $FEE40F8B, $DEC49822, $762C821D, $9D860078
                dc.l $53D74BD6, $7583E176, $B8A4DD, $76935AD4, $924F620B
                dc.l $B41C5074, $81E5E14F, $87BFF435, $DF750920, $820800B0
                dc.l $60A000CB, $1808BA81, $11A28F2, $8207AE60, $A02CF931
                dc.l $F34B30CF, $FCF30B33, $F204F3CB, $B2C6CC0, $CB3F0FC6
                dc.l $B2F107A7, $3F33FA2E, $FF8C1E8B, $EE1B7020, $813CCC88
                dc.l $90BC40BB, $C4120107, $E9E24A0, $8FF70BC, $8B082C98
                dc.l $A7F9659E, $D3C541E7, $2070AA8C, $28D3FB59, $32C9EB2F
                dc.l $A8CC822F, $30B3812C, $53F1F341, $3B1CBCA0, $E58F5EEE
                dc.l $228C7E90, $2C80CCF8, $913F1626, $27FB042, $18DAD3C6
                dc.l $B84F18F, $76C80382, $FE60C133, $8A82A4AC, $49E01E89
                dc.l $300A3E32, $F1875FE4, $6309FE78, $461E76E1, $8F172482
                dc.l $8FD808E, $940040A5, $2969832E, $57A2E132, $E8A28E65
                dc.l $80000062, $12C50BC4, $C48C57AC, $49193F44, $D23FD6B4
                dc.l $9F356943, $88CA6005, $1383A88E, $3CB9421D, $849A6215
                dc.l $DB012257, $60911977, $1B91774C, $952AC575, $63596364
                dc.l $C5A55811, $812B8DA9, $51FD6145, $30C6C40A, $6E49C71D
                dc.l $EA8D637, $DAA18A66, $BCE34DAE, $382007EE, $28A47768
                dc.l $8317CD50, $20079C21, $40289AE7, $1B6D62C6, $1EFD74C0
                dc.l $4325D215, $FA58243B, $16D9C847, $322392CC, $48A49AC8
                dc.l $C338B6B5, $E4447DFA, $93C25AD1, $A96E1C09, $3E85720F
                dc.l $8AAE2680, $BAB0802E, $A2A30BE8, $208007, $16063BB
                dc.l $34502F77, $B1CB0DC4, $2298BCD8, $E5326461, $4C64CA63
                dc.l $74C104E6, $C61E003A, $E0896C99, $682667F, $76C98208
                dc.l $AC4C1EE3, $235AF8BE, $5921BF01, $CE3A1ABA, $8E74DA81
                dc.l $A17FF843, $430FF087, $CC9CA387, $F3DCE13C, $87D0D411
                dc.l $1A89043E, $98279FFB, $D4273390, $A087F120, $410EDA03
                dc.l $28113111, $4F5160A2, $F7EC2C4, $1DC68333, $11BC0067
                dc.l $EAC4998B, $70F68376, $E06C08FE, $C019197E, $90894358
                dc.l $6108212D, $219424A, $32B8474, $E45C804, $22EE4183
                dc.l $4C646D0E, $99E82007, $F3F0887F, $6022118F, $780122F2
                dc.l $F00909FC, $F4131CF8, $A9242260, $5485E9A8, $49ED60AA
                dc.l $539FE4A7, $17F4237D, $5C1105C6, $FA219676, $F9032C53
                dc.l $E946BB5E, $C0D57F78, $D51F5B7D, $C73D56F4, $8E3904EC
                dc.l $1D34C0E2, $3F68801D, $98FE04A6, $53B9C70C, $4E738F1B
                dc.l $30E51E73, $28C36952, $6A862A54, $A1086630, $43196850
                dc.l $842A5061, $E44682C
                dc.l $5F897083, $8CAC4620, $C2E0A608, $38E0BB08, $8CD56EED
                dc.l $DACE3BBA, $234A48B5, $8415A27A, $13A3489B, $2C89DD21
                dc.l $4643F043, $4BA87003, $1759E108, $62B1C218, $C86A8431
                dc.l $60AC08C1, $F1076F23, $F85B7554, $81A3DC18, $AE0261EB
                dc.l $A521FCA1, $A9915D53, $481AA54E, $6E28439D, $A4ED9C08
                dc.l $947192E7, $793646EE, $F007B1E6, $761D75BE, $A232E02
                dc.l $CB035C05, $FCFBA04, $595F1496, $28D71BA3, $8274831B
                dc.l $BB68C63F, $42F1296F, $98694E7F, $6AD4A0DA, $F1A7EE06
                dc.l $EA1DEE18, $14815B41, $DEB1BE03, $2C5DF10A, $16BB6BB9
                dc.l $A7D1E51D, $D4B18C37, $2C13E1FD, $D0E50114, $9E0C5DE0
                dc.l $31330074, $58C4159E, $5C87C132, $B6CA558E, $C2D7A170
                dc.l $3B50EC22, $77C80D8B, $F0708677, $E1A10A02, $A7F71532
                dc.l $6EC73728, $FC1320FB, $23281893, $8E65AC76, $17B689A8
                dc.l $516574D4, $9B9471AB, $563C5950, $2312552B, $F751D0D
                dc.l $C18CBFF, $504633BC, $72A877C8, $43195E81, $5B58C40C
                dc.l $C17FF023, $16FF10C1, $4FF11BD, $ED49407A, $B178863C
                dc.l $B887678E, $A56452A4, $F493C44A, $51FC6BD, $CDABDCF4
                dc.l $4A0822F0, $D8B4500, $401BD880, $EFA6B7B1, $5DF0E340
                dc.l $A7DB45F1, $7651A05D, $54FACE1A, $3BD0F63A, $6DA0499B
                dc.l $EE4099CE, $339E3D66, $200A9C84, $246E806, $2BDE3546
                dc.l $587763D2, $2D21504B, $DEB18C5B, $878058FC, $886037CE
                dc.l $2101175D, $2347EDB8, $4304828D, $7EA9D00, $F1B88C0
                dc.l $51241BD, $6324A2D9, $27C8442C, $6271874C, $700A0FD6
                dc.l $9600B777, $718C3C58, $FB0436DB, $C51DCA7D, $6E6DA7DB
                dc.l $DCE84637, $22D49D08, $68DF0111, $9898C021, $6A56831B
                dc.l $E00111B3, $DD771990, $30EF92DD, $C140C740, $C4F4F240
                dc.l $845D5C80, $10D3C3C3, $12144E08, $5A2C010F, $44480225
                dc.l $F090849B, $11E2661C, $EFB8C73F, $EF2908B, $7CE4242F
                dc.l $7926767A, $B3446062, $E53B8D37, $225EFEF2, $8C3CC0BA
                dc.l $F08012F, $4400CD5D, $3CC398BF, $58190B3E, $401779EC
                dc.l $7C652F80, $99D1E912, $33A41F1D, $4967FA, $D29B0EF5
                dc.l $A5877865, $99B90725, $8ED00E7C, $50E213EA, $C847261E
                dc.l $A18D3C60, $E21FDCC0, $E995F2E0, $DA6EE4A1, $1F1649C4
                dc.l $7EFED1C1, $3687D477, $99B8843F, $9671337F, $84E3668F
                dc.l $10C7CD30, $D151BE73, $1C1325B7, $59CA39CE, $ED9B7130
                dc.l $DE0FD837, $26BAB51E, $113D0C3D, $E519D3A5, $E8E722E8
                dc.l $667E7F2E, $1290580C, $34BBFEF4, $2E406C16, $477FF817
                dc.l $2009F45D, $98800FD0, $D74D7F72, $7FB083EF, $81C7C423
                dc.l $527E0896, $1F4244DD, $4051DA5C, $FD282C37, $AABF66EA
                dc.l $460E39D0, $A7548A8, $19EAE000, $A466F592, $6E88E58E
                dc.l $DA9BCA32, $3E201016, $BCE0CE02, $B9F36A26, $5DBED429
                dc.l $88750662, $4781E611, $303CD83, $A274104, $1E8EDA33
                dc.l $4E20F50E, $8C8845CF, $E4108B43, $DC410E1B, $C0034596
                dc.l $1904377, $EE841878, $478EC184, $A173264, $78CFE003
                dc.l $83001EDE, $110B1E2, $448C1101, $70FCC791, $63AC672B
                dc.l $76EDBA20, $8F24AE3F, $2176E53A, $743217A6, $3F2C33DD
                dc.l $99796843, $AE4C9882, $E5CCC422, $43A64C72, $9205BD93
                dc.b $A2, $28, $9E
                dc.l $A27712D1
                dc.b $BC
                dc.b $93
                dc.b $D4, $60, $22
                dc.b $83
                dc.b $78, $1A, $52
                dc.l $75687057, $AC08C248, $C6E24072, $5784085C, $4388DD25
                dc.l $2FC2865D, $7F82A5FD, $C342EC1D, $79C1221C, $FAF7F6D2
                dc.l $3DB97855, $5EC27388, $5FDF4B80, $1309C694, $E89388A0
                dc.l $8F12D3FC, $C7F40EBC, $A487E0DD, $C9748932, $61CA792E
                dc.l $3B9DFCC2, $DF3B7822, $FCC10320, $EC05470E, $224A6B45
                dc.l $1D4B02EA, $5DAAE1C9, $5E5D1BDE, $86D91174, $B5BCDE1
                dc.l $34006622, $50F72E3D, $9CE38BD2, $947F6C, $EEFC39F4
                dc.l $89881259, $BC8388E3, $3D3C1C1F, $DCFBF820, $7AF34489
                dc.l $101DC284, $893C2244, $530FB117, $88672AC5, $3BDC0756
                dc.l $C7F80FE3, $44EFE0F7, $39867A6, $8A19F7DC, $F0CF3F7F
                dc.l $F4D1CB3B, $78F0D38C, $3B77B8E0, $CD7D7210, $389008F7
                dc.l $1DC48A41, $8316461, $451459F4, $D076F8FD, $63068955
                dc.l $DC530489, $FFCC0320, $813558D1, $6215FFDC, $430411FF
                dc.l $BC406004, $C8A4178C, $8E88A8D0, $A31CA8A4, $77070A43
                dc.l $2E85C840, $78443510, $92065501, $20892496, $21258065
                dc.l $5441C593, $54D048C4, $103810F8, $8F3CE4C9, $C1427A7F
                dc.l $88909E4B, $E921F287, $9A87A889, $C879E9E9, $341D5386
                dc.l $55318475, $55107108, $1E5ADE70, $7977FDC, $31C41F16
                dc.l $B2F0C23D, $CC68754F, $581CBC30, $5704CFBC, $A5950873
                dc.l $9230F0B, $BF99299C, $4BC3750A, $4F5D1EBD, $39AA9A78
                dc.l $A879077B, $48BE3715, $AA0239C5, $EA40F171, $80F45F0
                dc.l $5CD4117E, $DD6DC75F, $74DA70A4, $331CB1, $B201000D
                dc.l $4B30B00, $A2C83AC, $B2C81A8B, $2C00C3FE, $1A2C47BE
                dc.l $F2CA9F2A, $D070C48C, $321CC906, $A005835, $13EE2EDD
                dc.l $92646E2C, $E37E1B5C, $B700647B, $2DBCF0FE, $11EF7E07
                dc.l $14EA8F3B, $F9D21B1D, $BEF9FAEB, $CEBED0FD, $FB6FC0CF
                dc.l $E57B0F1C, $4171C1D, $C20B3B37, $2F007F00, $2C31C0E0
                dc.l $1DE00F00, $17BB43F1, $C0F9B6D3, $8D3BDD78, $634FC6FE
                dc.l $74237137, $20BBF371, $BEDDB4D3, $B23722DB, $63C63B66
                dc.l $20A2091A, $9A90F4AF, $CAFEA69C, $F23BF6D4, $8CC6783A
                dc.l $7F75F4CE, $1D87FC73, $9466ACA2, $8B25CB42, $2D75D4BB
                dc.l $4CADF4D2, $2937FD95, $2E487BBD, $BD6DEF8, $FB31C896
                dc.l $98E14637, $24A562C6, $D760BB83, $70CB2DA7, $C33C831
                dc.l $A32DF6DA, $1F5B6D89, $1BCDE90A, $803BEF70, $94AFE058
                dc.l $F32C76C5, $F032E78E, $720703EE, $F87310FF, $81F101FF
                dc.l $FC0FC8, $FFCEC0F
                dc.b $CB
                dc.b $21, $B7
                dc.l $93C6E42B
                dc.b $E3
                dc.b $DB
                dc.b $8E, $D8, $A4
                dc.l $DB63BA26, $EED8A3B3, $3946AB41, $52D75623, $D24DCD89
                dc.l $D893C62A, $BB68624A, $EE2CAD81, $8AEC85E8, $82081533
                dc.l $2032C40C, $330C3102, $F3BD739D, $8A2EA920, $52C8F444
                dc.l $289FFC0C, $23648F7D, $F2CC336F, $759C8810, $4223F733
                dc.l $D04003F7, $DA9B9FBE, $F76F9E4F, $397430C, $41C4FBE8
                dc.l $238FFCFB, $E59B4F43, $7A3A1351, $457AB644, $85F77169
                dc.l $4BF5931F, $8DEA7734, $A3EDA27F, $BB280200, $1541042C
                dc.l $61810645, $B8E096E8, $67C1227C, $25155FB1, $4ECD0A0
                dc.l $B6342442, $15965804, $16106106, $4E54210B, $8858C505
                dc.l $B3800633, $90CE1D8A, $B004E958, $1B57650, $6D595623
                dc.l $89F38008, $C4B08D0D, $7196E887, $D8A086C4, $BDF5A377
                dc.l $96F8DB3B, $30123838, $3CEE1D09, $3B98BFBC, $21369121
                dc.l $F163F4A2, $22763E62, $458E78E3, $6F1CC198, $452A86AF
                dc.l $34020C5F, $EF7840BE, $F2E1C6D4, $B9231FAB, $C8973DEE
                dc.l $F88E4D80, $2D1124B1, $A3D574A6, $B4CE42E, $15836049
                dc.l $2164B00B, $4C2C8F24, $A818C22E, $50318811, $A0821032
                dc.l $900121B2, $378221C8, $400432F0, $DE083A29, $21178CF
                dc.l $93339081, $269977C9, $4B827294, $AE1C0129, $5D294B09
                dc.l $A01295A0, $EC242B4B, $294B58C2, $5296AE44, $65F7BCB7
                dc.l $CA4F9612, $97A4649E, $2F8F99BE, $ECA10F7B, $B73C652A
                dc.l $61B94A50, $5ECF7AF9, $2BDFF996, $B93E67AA, $2F83EF2B
                dc.l $8237F357, $C0FA256F, $7EF59B20, $15B27041, $CA2739D
                dc.l $E0A4D100, $D7194E70, $E28E2432, $CC5D0B71, $77414BA8
                dc.l $414B55B0, $C4FF5AE8, $4E745661, $17AB5845, $2E8E76D0
                dc.l $8376AD6B, $9A58281A, $54B13745, $1C548612, $7D433B3E
                dc.l $668A3F78, $A31DBB38, $A23B7491, $8B3778E3, $A0A6E887
                dc.l $2E52FA86, $859A22A5, $BA50C514, $1FD71DC2, $5DF16DFE
                dc.l $7A07E2DC, $D10F7F91, $545FF102, $637E3832, $46C09911
                dc.l $6884E3, $19017600, $7D49EC1D, $1A33071C, $DDA10638
                dc.l $EE317096, $B8633E52, $A1867768, $821796C8, $63245FA7
                dc.l $B42E40E, $1542B01A, $2144B08B, $54084104, $B948AB0C
                dc.l $302104E6, $A5759473, $4D662CF1, $2A020924, $93AFBE94
                dc.l $604719, $82BD0296, $AF21386C, $61FD3ACA, $C4CEB2B0
                dc.l $8745AC63, $234016C6, $BAB2B082, $5DAC630F, $4B58C086
                dc.l $65B296AD, $EC5E7B89, $59C00E76, $B412D0EC, $66153B83
                dc.l $638AF695, $ADF5EB6B, $FD0ACC54, $9E1298AD, $BC643447
                dc.l $994BE661, $CF9AD9C4, $6633BB97, $BCE06AD2, $7C5B2A02
                dc.l $1C3493E, $FAD16F7E, $9CC2602, $D7A9A780, $E94467A
                dc.l $92273C69, $C4CE09FE, $93A22D8C, $E8932CA1, $88276521
                dc.l $D10FCE7, $93047A5E, $2C3DE9A0, $AAC0444A, $D7B60A13
                dc.l $724215A8, $50C33232, $61061D1A, $4213CA58, $51A3831
                dc.l $5F2B2842, $17AB30C3, $4EDD918A, $9E420D5F, $AB58B037
                dc.l $54D1E083, $A2E20FAA, $50452ACE, $B0504BC4, $D471F9FA
                dc.l $47C24073, $FC28DF8, $C3847B47, $BF04F7D3, $8F00F56F
                dc.l $1E71CE01, $F4C31188, $19F523ED, $D84E3738, $E2006F24
                dc.l $155FF970, $DBEB02C7, $C79159CD, $1BAF4385, $39F88809
                dc.l $73A0350D, $BBC0C514, $74918851, $A6820CA4, $94EB28EB
                dc.l $2A0249FC, $B2B5A3EC, $A55F4B4B, $58C10ED6, $B122806C
                dc.l $600F1B81, $C24A962C, $21482C59, $C2C2E6B0, $D0590274
                dc.l $BE339EEB, $BCE63CF3, $B9CF7726, $4B6AE9FC, $E6394B76
                dc.l $CF76C633, $692B9BE6, $D2263602, $670EB466, $292B82D5
                dc.l $EA7297AF, $FD726349, $94C1A78, $F9AD15C, $2D379337
                dc.l $E962EEEF, $B7E6BCE6, $C883002, $54236F7F, $D81BC206
                dc.l $DFF9DCED, $329708B2, $D6A0AD9D, $6BEB0BA6, $F749D20D
                dc.l $68157ECD, $DEEAB237, $A2BAF8E7, $26565105, $2AB229F
                dc.l $CDAE427F, $9F64054D, $3C090B69, $486F442F, $8C8A85A6
                dc.l $42C22F7D, $A9845531, $DFF95E58, $DCE6D644, $B925E60F
                dc.l $7F9C2170, $EFB0C4BA, $FDB1D177, $FC63C1FF, $68872ACE
                dc.l $F08F7E98, $F00FF85E, $703740DC, $11E5C8A8, $23637487
                dc.l $374A23B2, $EE88CC23, $40032368, $D2688E34, $920C5F69
                dc.l $30EA3BA6, $1A388D9B, $C30C0EA8, $A32E8E2C, $33E1262
                dc.l $44F1384, $2271D148, $545C7217, $58609E26, $2C29034B
                dc.l $4CB2B5B0, $542CA6F7, $DA57C586, $E0E6A78D, $33674F5B
                dc.l $67CEAA79, $CD878EB3, $D1FDACF4, $A52FFDD0, $4C5F3AA0
                dc.l $1BDD59A9, $17FACE84, $16F36663, $6B58570E, $5AE79785
                dc.l $2D324D79, $DB49B356, $B7C40CFB, $A851BDBD, $DF0A779B
                dc.l $C1647BA9, $6F4DC054, $3FD78208, $D460368F, $8BDDFFED
                dc.l $FA9D58EA, $3B3C83BD, $F7608737, $BD56382F, $16D2ABCE
                dc.l $5EA7F7BC, $8C57C485, $5751C20B, $675B1539, $BB707FD1
                dc.l $2DDE0B5B, $FBC2324C, $85212EDC, $EE0B5BE2, $1F173685
                dc.l $1F2EBC60, $746718C3, $86B00426, $CC90094B, $A44167A6
                dc.l $A0DD3FE0, $D10E7ADF, $C31F5FFA, $FDEFE94D, $20DF13C8
                dc.l $F5FE215, $5099F337, $1707EC3B, $BBD2F147, $D068547C
                dc.l $A98119A0, $5903D8F6, $83673E4, $CE1D4C06, $9B3DACE6
                dc.l $E27EB42, $AA2C81F2, $2555CE3C, $54D41615, $DEAB446D
                dc.l $33C9BC41, $9C520453, $D0A59803, $2B589FEF, $9CEB6046
                dc.l $3A402448, $88102104, $C108020F, $1A4438B0, $E041810D
                dc.l $211E7CD8, $D0A1C489, $C150A14, $21218488, $8F104544
                dc.l $19D223, $4981263F, $8E58F951, $848C952C, $3FCE1001
                dc.l $B3A50C9A, $3145CC18, $3163068D, $9E3D57FA, $940194A7
                dc.l $4FA03B79, $FE044AA3, $29912143, $8810694A, $83C80CA9
                dc.l $539DCE88, $9AB5E955, $AC45C24A, $A55225AC, $58A95588
                dc.l $981D5B76, $2DDA2255, $E2968D0B, $57AEDCBA, $74F3DA95
                dc.l $6BC84CA6, $2A9634ED, $AA624591, $2AC2890E, $63497338
                dc.l $B632A95, $D068822C, $79D52E4D, $A974A952, $954A93E7
                dc.l $549B5579, $D6145AB4, $E7D2A3DD, $BCFBF7EF, $CDEA7F67
                dc.l $5E1B72C7, $DA92BFDA, $7E58A352, $FD2F13EF, $7F700000
                dc.l $F8074FF8, $BF7BC691, $FFF679C, $F9F2E0AC, $830B07E0
                dc.l $6E7A7500, $FAE6717, $BE1D8083, $EBDF857F, $7FB76617
                dc.l $2EF2E6CD, $6D4ABF1E, $9539CBA8, $F259AE94, $6FD7AE42
                dc.l $F577111A, $3243860C, $FE2BF1E7, $DF1030F5, $E45F5046
                dc.l $F587604B, $2D6DF451, $82380C4, $604C37A9, $452080B
                dc.l $25E41041, $1261C821, $44181A04, $51451895, $68A28924
                dc.l $9EA82242, $2B5244E2, $880A31D4, $10863012, $C4D14629
                dc.l $95D4A083, $3B3E3861, $4E2FD524, $134E11BA, $14644E3B
                dc.l $EDB41482, $4715D5D3, $924979C5, $94565C51, $F5135654
                dc.l $59552555, $5F110199, $21936561, $45988551, $9105166A
                dc.l $50914416, $69E65049, $1A54B809, $A79CA081, $661A6676
                dc.l $DE59E766, $A3A5E227, $687DBAD6, $DB19B4A9, $62C86D9A
                dc.l $D8F64F2A, $8A26EAC7, $3BA960E2, $C63F9A48, $FA5A71AC
                dc.l $617ADC72, $C8B1C69C, $A770780A, $86A8E25D, $E78FA9A8
                dc.l $A77AA70, $FD5CD78F, $37AA7A93, $1F21B3D6, $6A1FADB7
                dc.l $D69A892A, $84D86386
                dc.b $19
                dc.b $84
                dc.b $18
                dc.b $58 ; X
                dc.b $54 ; T
                dc.b $82
                dc.b $32 ; 2
                dc.b $2C ; ,
                dc.b $95
                dc.b $A0
                dc.b $4F ; O
                dc.b $4B ; K
                dc.b $F1
                dc.b $F7
                dc.b $E4
                dc.b $52 ; R
                dc.b $3F ; ?
                dc.b $7E ; ~
                dc.b $54 ; T
                dc.b $21 ; !
                dc.b $91
                dc.b $46 ; F
                dc.b $AA
                dc.b $54 ; T
                dc.b $A0
                dc.b $7F ; 
                dc.b $44 ; D
                dc.b $8E
                dc.b $E0
                dc.b $61 ; a
                dc.b   8
                dc.b $23 ; #
                dc.b $8A
                dc.b $10
                dc.b $E2
                dc.b $8D
                dc.b $12
                dc.b $3C ; <
                dc.b $68 ; h
                dc.b $12
                dc.b $8F
                dc.b $39 ; 9
                dc.b $4E ; N
                dc.b $A4
                dc.b $A1
                dc.b $B8
                dc.b $1A
                dc.b $2E ; .
                dc.b $54 ; T
                dc.b $90
                dc.b $88
                dc.b $20
                dc.b $86
                dc.b $D8
                dc.b $E2
                dc.b $89
                dc.b $2F ; /
                dc.b $76 ; v
                dc.b $B8
                dc.b $2E ; .
                dc.b $8A
                dc.b $2C ; ,
                dc.b $BA
                dc.b $58 ; X
                dc.b $91
                dc.b $B9
                dc.b $29 ; )
                dc.b $66 ; f
                dc.b $44 ; D
                dc.b $10
                dc.b $BA
                dc.b $ED
                dc.b $26 ; &
                dc.b $64 ; d
                dc.b $10
                dc.b $B7
                dc.b $33 ; 3
                dc.b $F2
                dc.b $7B ; {
                dc.b $2E ; .
                dc.b $BF
                dc.b $18
                dc.b $9E
                dc.b $D4
                dc.b $D1
                dc.b $8E
                dc.b $12
                dc.b $14
                dc.b $49 ; I
                dc.b $12
                dc.b $4D ; M
                dc.b  $C
                dc.b $76 ; v
                dc.b $8B
                dc.b $30 ; 0
                dc.b $83
                dc.b $38 ; 8
                dc.b $D9
                dc.b   4
                dc.b $53 ; S
                dc.b $91
                dc.b $44 ; D
                dc.b $3D ; =
                dc.b $6C ; l
                dc.b $64 ; d
                dc.b $52 ; R
                dc.b $2C ; ,
                dc.b $11
                dc.b $45 ; E
                dc.b $71 ; q
                dc.b $84
                dc.b $4E ; N
                dc.b $36 ; 6
                dc.b $19
                dc.b $14
                dc.b $B2
                dc.b $40 ; @
                dc.b $11
                dc.b $C8
                dc.b $25 ; %
                dc.b $52 ; R
                dc.b $3F ; ?
                dc.b $41 ; A
                dc.b $99
                dc.b $E5
                dc.b $56 ; V
                dc.b $52 ; R
                dc.b $59 ; Y
                dc.b $49 ; I
                dc.b $72 ; r
                dc.b $57 ; W
                dc.b $5A ; Z
                dc.b $96
                dc.b $CC
                dc.b $25 ; %
                dc.b $57 ; W
                dc.b $66 ; f
                dc.b $15
                dc.b $C1
                dc.b $56 ; V
                dc.b $CB
                dc.b $58 ; X
                dc.b $A5
                dc.b $E5
                dc.b $16
                dc.b $59 ; Y
                dc.b $30 ; 0
                dc.b $7B ; {
                dc.b $59 ; Y
                dc.b $45 ; E
                dc.b $9C
                dc.b $85
                dc.b $CC
                dc.b $99
                dc.b $33 ; 3
                dc.b $CE
                dc.b $3A ; :
                dc.b $F7
                dc.b $CC
                dc.b $33 ; 3
                dc.b $CE
                dc.b $68 ; h
                dc.b $E0
                dc.b $6C ; l
                dc.b $C6
                dc.b $9F
                dc.b $7C ; |
                dc.b $7E ; ~
                dc.b $E6
                dc.b $67 ; g
                dc.b $26 ; &
                dc.b $9D
                dc.b $19
                dc.b $8D
                dc.b $74 ; t
                dc.b $26 ; &
                dc.b $4C ; L
                dc.b $67 ; g
                dc.b $82
                dc.b $C8
                dc.b $D3
                dc.b $88
                dc.b $FC
                dc.b $FA
                dc.b $6B ; k
                dc.b $A4
                dc.b $AA
                dc.b $65 ; e
                dc.b $62 ; b
                dc.b $29 ; )
                dc.b $D5
                dc.b $EF
                dc.b $54 ; T
                dc.b $5A ; Z
                dc.b $B5
                dc.b $A5
                dc.b $56 ; V
                dc.b $AB
                dc.b $F6
                dc.b $B4
                dc.b $6A ; j
                dc.b $BF
                dc.b $BA
                dc.b $41 ; A
                dc.b $1B
                dc.b $6B ; k
                dc.b $A3
                dc.b $92
                dc.b $2D ; -
                dc.b $AA
                dc.b $A7
                dc.b $F6
                dc.b $F4
                dc.b $F3
                dc.b $8E
                dc.b $3F ; ?
                dc.b $69 ; i
                dc.b $7B ; {
                dc.b $D3
                dc.b $8D
                dc.b $3D ; =
                dc.b $ED
                dc.b $74 ; t
                dc.b $E3
                dc.b $8D
                dc.b $3D ; =
                dc.b $DD
                dc.b $C8
                dc.b $6D ; m
                dc.b  $F
                dc.b $AB
                dc.b $B0
                dc.b   2
                dc.b $F0
                dc.b $2A ; *
                dc.b $AB
                dc.b $A9
                dc.b   2
                dc.b $B0
                dc.b $AA
                dc.b $DF
                dc.b $7D ; }
                dc.b $9F
                dc.b $BA
                dc.b  $F
                dc.b $33 ; 3
                dc.b $CB
                dc.b $10
                dc.b $A2
                dc.b $8F
                dc.b $7D ; }
                dc.b $85
                dc.b $1C
                dc.b $BE
                dc.b  $B
                dc.b $7D ; }
                dc.b $F6
                dc.b $65 ; e
                dc.b $92
                dc.b $5F ; _
                dc.b $7C ; |
                dc.b $F6
                dc.b $C5
                dc.b $67 ; g
                dc.b $19
                dc.b $2E ; .
                dc.b $F2
                dc.b $99
                dc.b   7
                dc.b $D5
                dc.b $B2
                dc.b $3F ; ?
                dc.b $5D ; ]
                dc.b $8E
                dc.b $AC
                dc.b $53 ; S
                dc.b $97
                dc.b $A3
                dc.b $FC
                dc.b $D4
                dc.b $10
                dc.b $54 ; T
                dc.b $70 ; p
                dc.b $E9
                dc.b $5F ; _
                dc.b $C4
                dc.b $42 ; B
                dc.b $F5
                dc.b $67 ; g
                dc.b $71 ; q
                dc.b $E9
                dc.b $FE
                dc.b $FD
                dc.b $54 ; T
                dc.b $7A ; z
                dc.b $7F ; 
                dc.b $C6
                dc.b $32 ; 2
                dc.b $CC
                dc.b $11
                dc.b $C3
                dc.b   6
                dc.b $23 ; #
                dc.b $1C
                dc.b $61 ; a
                dc.b $85
                dc.b $47 ; G
                dc.b $42 ; B
                dc.b $9C
                dc.b $AD
                dc.b $B6
                dc.b $1E
                dc.b $85
                dc.b $C4
                dc.b $30 ; 0
                dc.b $8F
                dc.b  $B
                dc.b $EF
                dc.b $9E
                dc.b $2E ; .
                dc.b $8D
                dc.b $20
                dc.b $E2
                dc.b $7E ; ~
                dc.b $3B ; ;
                dc.b $C1
                dc.b   9
                dc.b $83
                dc.b $78 ; x
                dc.b $EE
                dc.b $88
                dc.b $1E
                dc.b $E5
                dc.b $AE
                dc.b $BB
                dc.b $C0
                dc.b $C5
                dc.b $A3
                dc.b $14
                dc.b $30 ; 0
                dc.b $F2
                dc.b $DA
                dc.b $72 ; r
                dc.b $EB
                dc.b $BB
                dc.b $EB
                dc.b $CB
                dc.b $1F
                dc.b $BC
                dc.b $BB
                dc.b $85
                dc.b $B0
                dc.b $1B
                dc.b $7C ; |
                dc.b $93
                dc.b $90
                dc.b $2E ; .
                dc.b $49 ; I
                dc.b $2C ; ,
                dc.b $93
                dc.b $F7
                dc.b $FE
                dc.b $49 ; I
                dc.b $7C ; |
                dc.b $E0
                dc.b $B4
                dc.b $C3
                dc.b $F2
                dc.b $64 ; d
                dc.b $71 ; q
                dc.b $92
                dc.b $C7
                dc.b $D2
                dc.b $B0
                dc.b $FA
                dc.b $93
                dc.b $9B
                dc.b $83
                dc.b $DC
                dc.b $13
                dc.b $7F ; 
                dc.b $1F
                dc.b $5F ; _
                dc.b $65 ; e
                dc.b $32 ; 2
                dc.b $C9
                dc.b $56 ; V
                dc.b $66 ; f
                dc.b   9
                dc.b $D5
                dc.b $10
                dc.b $45 ; E
                dc.b $54 ; T
                dc.b $A5
                dc.b $32 ; 2
                dc.b  $D
                dc.b $2E ; .
                dc.b $63 ; c
                dc.b $59 ; Y
                dc.b $55 ; U
                dc.b $FF
                dc.b $25 ; %
                dc.b $53 ; S
                dc.b $4B ; K
                dc.b $CB
                dc.b   0
                dc.b $78 ; x
                dc.b $B3
                dc.b $99
                dc.b $A5
                dc.b $E5
                dc.b $2E ; .
                dc.b $61 ; a
                dc.b $B9
                dc.b $19
                dc.b   2
                dc.b $F5
                dc.b $B2
                dc.b $97
                dc.b $BA
                dc.b $64 ; d
                dc.b $61 ; a
                dc.b $2F ; /
                dc.b $71 ; q
                dc.b $79 ; y
                dc.b $20
                dc.b   4
                dc.b $25 ; %
                dc.b $58 ; X
                dc.b $85
                dc.b $2C ; ,
                dc.b $FC
                dc.b $2C ; ,
                dc.b   7
                dc.b $89
                dc.b $80
                dc.b $13
                dc.b  $E
                dc.b $D2
                dc.b $90
                dc.b $86
                dc.b $29 ; )
                dc.b $20
                dc.b   1
                dc.b  $D
                dc.b $6A ; j
                dc.b $98
                dc.b $82
                dc.b $11
                dc.b  $C
                dc.b $A1
                dc.b $88
                dc.b $21 ; !
                dc.b $58 ; X
                dc.b $81
                dc.b $84
                dc.b $33 ; 3
                dc.b $30 ; 0
                dc.b   4
                dc.b $98
                dc.b $68 ; h
                dc.b $A0
                dc.b $42 ; B
                dc.b $C1
                dc.b $D8
                dc.b $67 ; g
                dc.b $17
                dc.b $B9
                dc.b $68 ; h
                dc.b $5A ; Z
                dc.b $2A ; *
                dc.b $64 ; d
                dc.b $D8
                dc.b $B4
                dc.b $1A
                dc.b $DA
                dc.b $F0
                dc.b $86
                dc.b $99
                dc.b $D8
                dc.b $C5
                dc.b $6E ; n
                dc.b $BA
                dc.b $D1
                dc.b $35 ; 5
                dc.b $77 ; w
                dc.b $74 ; t
                dc.b $ED
                dc.b $1D
                dc.b $56 ; V
                dc.b $73 ; s
                dc.b $CD
                dc.b  $F
                dc.b $83
                dc.b   8
                dc.b $44 ; D
                dc.b $AE
                dc.b $61 ; a
                dc.b $C2
                dc.b $35 ; 5
                dc.b $75 ; u
                dc.b $7B ; {
                dc.b   7
                dc.b $DD
                dc.b $EC
                dc.b $16
                dc.b $B7
                dc.b $B9
                dc.b $BD
                dc.b $EA
                dc.b $6D ; m
                dc.b $6A ; j
                dc.b $63 ; c
                dc.b $DB
                dc.b $6D ; m
                dc.b $FE
                dc.b $61 ; a
                dc.b  $F
                dc.b $B4
                dc.b $A1
                dc.b $4D ; M
                dc.b $55 ; U
                dc.b $81
                dc.b   3
                dc.b $8F
                dc.b $76 ; v
                dc.b $B6
                dc.b $C8
                dc.b $9D
                dc.b $2D ; -
                dc.b $DA
                dc.b $63 ; c
                dc.b $72 ; r
                dc.b $EF
                dc.b $81
                dc.b $A1
                dc.b $7A ; z
                dc.b $76 ; v
                dc.b $A1
                dc.b $8B
                dc.b $77 ; w
                dc.b $AC
                dc.b $A7
                dc.b $8C
                dc.b $E5
                dc.b $D9
                dc.b $85
                dc.b $3B ; ;
                dc.b $D4
                dc.b $60 ; `
                dc.b $1F
                dc.b $77 ; w
                dc.b $E4
                dc.b $C7
                dc.b $1D
                dc.b $F6
                dc.b $B0
                dc.b  $F
                dc.b $15
                dc.b $3E ; >
                dc.b $47 ; G
                dc.b $89
                dc.b $AC
                dc.b $10
                dc.b $42 ; B
                dc.b $2A ; *
                dc.b $43 ; C
                dc.b $28 ; (
                dc.b   4
                dc.b $56 ; V
                dc.b $F4
                dc.b $28 ; (
                dc.b $95
                dc.b $4C ; L
                dc.b $60 ; `
                dc.b   5
                dc.b $15
                dc.b $62 ; b
                dc.b $41 ; A
                dc.b $C5
                dc.b $1C
                dc.b $AD
                dc.b $82
                dc.b $94
                dc.b $29 ; )
                dc.b $65 ; e
                dc.b $4E ; N
                dc.b $59 ; Y
                dc.b $56 ; V
                dc.b $FA
                dc.b $DC
                dc.b $E6
                dc.b $F4
                dc.b   7
                dc.b $95
                dc.b $F0
                dc.b $99
                dc.b $6F ; o
                dc.b $7C ; |
                dc.b $EB
                dc.b $63 ; c
                dc.b $12
                dc.b $53 ; S
                dc.b  $A
                dc.b $B9
                dc.b $A0
                dc.b $11
                dc.b $3C ; <
                dc.b $EB
                dc.b $61 ; a
                dc.b $D4
                dc.b $AA
                dc.b $9D
                dc.b $E9
                dc.b $34 ; 4
                dc.b $A9
                dc.b $20
                dc.b   9
                dc.b $4D ; M
                dc.b $C8
                dc.b $75 ; u
                dc.b $D5
                dc.b $BA
                dc.b $C9
                dc.b $F6
                dc.b $60 ; `
                dc.b $32 ; 2
                dc.b $3A ; :
                dc.b $19
                dc.b $74 ; t
                dc.b $4B ; K
                dc.b $61 ; a
                dc.b $A0
                dc.b $CC
                dc.b $5E ; ^
                dc.b $EC
                dc.b $30 ; 0
                dc.b $29 ; )
                dc.b $CA
                dc.b $96
                dc.b $AC
                dc.b $B2
                dc.b $61 ; a
                dc.b $CE
                dc.b   2
                dc.b $5F ; _
                dc.b $ED
                dc.b $46 ; F
                dc.b $37 ; 7
                dc.b $13
                dc.b $EE
                dc.b $D5
                dc.b $6E ; n
                dc.b $62 ; b
                dc.b $AC
                dc.b $44 ; D
                dc.b $D0
                dc.b $4A ; J
                dc.b $4E ; N
                dc.b $97
                dc.b $CB
                dc.b $59 ; Y
                dc.b $66 ; f
                dc.b $AC
                dc.b $28 ; (
                dc.b $50 ; P
                dc.b $62 ; b
                dc.b $CA
                dc.b $B1
                dc.b $D8
                dc.b $57 ; W
                dc.b $48 ; H
                dc.b $29 ; )
                dc.b $6D ; m
                dc.b $A5
                dc.b $7D ; }
                dc.b $5B ; [
                dc.b $19
                dc.b $82
                dc.b $C9
                dc.b $EE
                dc.b $67 ; g
                dc.b $25 ; %
                dc.b $A8
                dc.b $EC
                dc.b $EF
                dc.b $29 ; )
                dc.b $FE
                dc.b $E3
                dc.b $1F
                dc.b $56 ; V
                dc.b $B2
                dc.b $32 ; 2
                dc.b $4D ; M
                dc.b $2F ; /
                dc.b   9
                dc.b $10
                dc.b $80
                dc.b $54 ; T
                dc.b $A8
                dc.b $19
                dc.b $11
                dc.b $DA
                dc.b $B2
                dc.b $CD
                dc.b $6B ; k
                dc.b $6E ; n
                dc.b $93
                dc.b $2C ; ,
                dc.b $64 ; d
                dc.b $A1
                dc.b $4B ; K
                dc.b   2
                dc.b $ED
                dc.b $32 ; 2
                dc.b $4E ; N
                dc.b $BC
                dc.b $40 ; @
                dc.b $F0
                dc.b $9C
                dc.b $71 ; q
                dc.b $F9
                dc.b $4B ; K
                dc.b $5C ; \
                dc.b   8
                dc.b $11
                dc.b $C1
                dc.b $41 ; A
                dc.b $C4
                dc.b   5
                dc.b  $B
                dc.b $93
                dc.b $88
                dc.b  $B
                dc.b $26 ; &
                dc.b $86
                dc.b $10
                dc.b $97
                dc.b $44 ; D
                dc.b $CC
                dc.b $A0
                dc.b $82
                dc.b $84
                dc.b $A0
                dc.b $41 ; A
                dc.b $15
                dc.b $E0
                dc.b $49 ; I
                dc.b $83
                dc.b $1A
                dc.b $A0
                dc.b   1
                dc.b  $D
                dc.b $A9
                dc.b $C0
                dc.b $C1
                dc.b $3F ; ?
                dc.b   3
                dc.b $8A
                dc.b $86
                dc.b $34 ; 4
                dc.b $A4
                dc.b $62 ; b
                dc.b $84
                dc.b $89
                dc.b $48 ; H
                dc.b $C5
                dc.b   9
                dc.b $15
                dc.b $91
                dc.b $89
                dc.b $16
                dc.b $36 ; 6
                dc.b $14
                dc.b $4C ; L
                dc.b $99
                dc.b $40 ; @
                dc.b   3
                dc.b $44 ; D
                dc.b $87
                dc.b $88
                dc.b $89
                dc.b $3F ; ?
                dc.b $14
                dc.b $D1
                dc.b $1F
                dc.b $40 ; @
                dc.b $54 ; T
                dc.b $54 ; T
                dc.b $26 ; &
                dc.b $6C ; l
                dc.b $73 ; s
                dc.b $8F
                dc.b $8D
                dc.b $DE
                dc.b $26 ; &
                dc.b $13
                dc.b $97
                dc.b $78 ; x
                dc.b $47 ; G
                dc.b $47 ; G
                dc.b $1F
                dc.b $F1
                dc.b $8E
                dc.b $3F ; ?
                dc.b $58 ; X
                dc.b $91
                dc.b $35 ; 5
                dc.b $55 ; U
                dc.b $44 ; D
                dc.b $29 ; )
                dc.b $6B ; k
                dc.b $FE
                dc.b $60 ; `
                dc.b $8F
                dc.b $7B ; {
                dc.b $DC
                dc.b $E3
                dc.b $1F
                dc.b $76 ; v
                dc.b $F8
                dc.b $83
                dc.b $4C ; L
                dc.b $E1
                dc.b $E0
                dc.b $D2
                dc.b $7F ; 
                dc.b $80
                dc.b $41 ; A
                dc.b $A6
                dc.b $7F ; 
                dc.b   0
                dc.b $43 ; C
                dc.b $17
                dc.b $AD
                dc.b $33 ; 3
                dc.b $1D
                dc.b $7F ; 
                dc.b $F4
                dc.b $F4
                dc.b $A7
                dc.b $E2
                dc.b $99
                dc.b $8E
                dc.b   3
                dc.b $A6
                dc.b $93
                dc.b $9D
                dc.b $2F ; /
                dc.b $AA
                dc.b $F1
                dc.b $1F
                dc.b $EB
                dc.b $71 ; q
                dc.b   7
                dc.b $7A ; z
                dc.b $94
                dc.b $CA
                dc.b $46 ; F
                dc.b $77 ; w
                dc.b $B8
                dc.b $51 ; Q
                dc.b $8D
                dc.b $70 ; p
                dc.b $84
                dc.b $EA
                dc.b $17
                dc.b $9D
                dc.b $6A ; j
                dc.b $46 ; F
                dc.b $5D ; ]
                dc.b $14
                dc.b $22 ; "
                dc.b $2C ; ,
                dc.b $F7
                dc.b $99
                dc.b $E3
                dc.b $2E ; .
                dc.b $32 ; 2
                dc.b $81
                dc.b $55 ; U
                dc.b $41 ; A
                dc.b $52 ; R
                dc.b $C1
                dc.b $3C ; <
                dc.b $95
                dc.b $28 ; (
                dc.b   2
                dc.b $19
                dc.b  $B
                dc.b $F1
                dc.b $55 ; U
                dc.b $53 ; S
                dc.b $24 ; $
                dc.b $A2
                dc.b   8
                dc.b $A9
                dc.b $50 ; P
                dc.b   3
                dc.b $2A ; *
                dc.b $D2
                dc.b $42 ; B
                dc.b $4D ; M
                dc.b $3C ; <
                dc.b $BA
                dc.b $CC
                dc.b $29 ; )
                dc.b $60 ; `
                dc.b $E9
                dc.b $DF
                dc.b $20
                dc.b $BD
                dc.b $49 ; I
                dc.b $85
                dc.b $41 ; A
                dc.b $7A ; z
                dc.b $85
                dc.b   6
                dc.b $CA
                dc.b $5A ; Z
                dc.b $E4
                dc.b $FD
                dc.b $94
                dc.b $99
                dc.b $A5
                dc.b $CF
                dc.b $79 ; y
                dc.b $4E ; N
                dc.b $2A ; *
                dc.b $92
                dc.b $24 ; $
                dc.b $66 ; f
                dc.b $31 ; 1
                dc.b $43 ; C
                dc.b $96
                dc.b $D7
                dc.b $66 ; f
                dc.b $F2
                dc.b $87
                dc.b $40 ; @
                dc.b   5
                dc.b $42 ; B
                dc.b $4A ; J
                dc.b $62 ; b
                dc.b $29 ; )
                dc.b   9
                dc.b $32 ; 2
                dc.b $63 ; c
                dc.b $EA
                dc.b $D2
                dc.b $7C ; |
                dc.b $8F
                dc.b $55 ; U
                dc.b $6C ; l
                dc.b $92
                dc.b $18
                dc.b $5B ; [
                dc.b $C8
                dc.b $87
                dc.b $29 ; )
                dc.b $76 ; v
                dc.b $B1
                dc.b $93
                dc.b $A5
                dc.b $EC
                dc.b $51 ; Q
                dc.b $9A
                dc.b $B2
                dc.b $BA
                dc.b $48 ; H
                dc.b $6A ; j
                dc.b $36 ; 6
                dc.b $64 ; d
                dc.b $8D
                dc.b $75 ; u
                dc.b $EC
                dc.b $66 ; f
                dc.b $43 ; C
                dc.b $9B
                dc.b $B9
                dc.b $AD
                dc.b $D8
                dc.b $2F ; /
                dc.b $2B ; +
                dc.b $5C ; \
                dc.b $D1
                dc.b $52 ; R
                dc.b $54 ; T
                dc.b  $C
                dc.b $FB
                dc.b $D7
                dc.b $A6
                dc.b   0
                dc.b $70 ; p
                dc.b $2A ; *
                dc.b   2
                dc.b $AC
                dc.b $A6
                dc.b $54 ; T
                dc.b $5E ; ^
                dc.b $EB
                dc.b $CD
                dc.b $B1
                dc.b $D4
                dc.b $96
                dc.b $66 ; f
                dc.b $6B ; k
                dc.b $A9
                dc.b $6B ; k
                dc.b $5B ; [
                dc.b $E0
                dc.b $12
                dc.b $CE
                dc.b $DD
                dc.b $2A ; *
                dc.b $30 ; 0
                dc.b $2F ; /
                dc.b $E6
                dc.b $9C
                dc.b  $B
                dc.b $3A ; :
                dc.b $87
                dc.b $8B
                dc.b $4E ; N
                dc.b  $A
                dc.b $AA
                dc.b $F3
                dc.b $4C ; L
                dc.b $71 ; q
                dc.b $A9
                dc.b   4
                dc.b $26 ; &
                dc.b $AA
                dc.b $30 ; 0
                dc.b $CF
                dc.b $1A
                dc.b $64 ; d
                dc.b $C1
                dc.b $9E
                dc.b $49 ; I
                dc.b $C0
                dc.b   2
                dc.b $25 ; %
                dc.b $66 ; f
                dc.b $80
                dc.b   5
                dc.b $4C ; L
                dc.b $4C ; L
                dc.b $81
                dc.b   6
                dc.b $96
                dc.b $48 ; H
                dc.b $C4
                dc.b $10
                dc.b $6A ; j
                dc.b $60 ; `
                dc.b $88
                dc.b $42 ; B
                dc.b $CC
                dc.b $20
                dc.b   9
                dc.b $68 ; h
                dc.b $98
                dc.b $2E ; .
                dc.b $16
                dc.b $D0
                dc.b $70 ; p
                dc.b $5D ; ]
                dc.b $4B ; K
                dc.b $20
                dc.b   2
                dc.b  $D
                dc.b $43 ; C
                dc.b $8B
                dc.b $28 ; (
                dc.b $40 ; @
                dc.b $CF
                dc.b $BB
                dc.b $5E ; ^
                dc.b $44 ; D
                dc.b $A4
                dc.b   1
                dc.b $15
                dc.b $4F ; O
                dc.b $53 ; S
                dc.b   3
                dc.b $26 ; &
                dc.b $10
                dc.b $41 ; A
                dc.b $C2
                dc.b $F9
                dc.b $82
                dc.b $69 ; i
                dc.b $BE
                dc.b $ED
                dc.b $4D ; M
                dc.b $84
                dc.b $7E ; ~
                dc.b $13
                dc.b $81
                dc.b   8
                dc.b $4C ; L
                dc.b $F8
                dc.b $17
                dc.b $6A ; j
                dc.b $FC
                dc.b $7D ; }
                dc.b $5A ; Z
                dc.b $80
                dc.b $11
                dc.b $31 ; 1
                dc.b $E0
                dc.b   1
                dc.b $3B ; ;
                dc.b $ED
                dc.b $69 ; i
                dc.b $98
                dc.b $C8
                dc.b $C4
                dc.b $23 ; #
                dc.b $CE
                dc.b $71 ; q
                dc.b $86
                dc.b $4C ; L
                dc.b $38 ; 8
                dc.b $E2
                dc.b $1E
                dc.b $76 ; v
                dc.b $C0
                dc.b $84
                dc.b $23 ; #
                dc.b $EE
                dc.b $60 ; `
                dc.b   6
                dc.b $4C ; L
                dc.b $F8
                dc.b $C3
                dc.b  $E
                dc.b $66 ; f
                dc.b $40 ; @
                dc.b $C4
                dc.b $3B ; ;
                dc.b $30 ; 0
                dc.b $7C ; |
                dc.b $88
                dc.b $73 ; s
                dc.b $FC
                dc.b $EA
                dc.b  $D
                dc.b $1E
                dc.b $36 ; 6
                dc.b $83
                dc.b $1B
                dc.b $EE
                dc.b $F1
                dc.b $AB
                dc.b $33 ; 3
                dc.b $9C
                dc.b $E1
                dc.b  $D
                dc.b $60 ; `
                dc.b $B0
                dc.b $83
                dc.b $1D
                dc.b $6C ; l
                dc.b $6A ; j
                dc.b $86
                dc.b $33 ; 3
                dc.b $B0
                dc.b $D8
                dc.b  $C
                dc.b $F7
                dc.b   0
                dc.b $C3
                dc.b $AF
                dc.b $90
                dc.b $63 ; c
                dc.b $86
                dc.b $37 ; 7
                dc.b $DC
                dc.b $AD
                dc.b $C6
                dc.b $37 ; 7
                dc.b $FE
                dc.b $83
                dc.b $1D
                dc.b $A8
                dc.b $C3
                dc.b $54 ; T
                dc.b $A7
                dc.b $C2
                dc.b $F1
                dc.b $54 ; T
                dc.b $3F ; ?
                dc.b $A6
                dc.b $EA
                dc.b $77 ; w
                dc.b $94
                dc.b $FA
                dc.b $1D
                dc.b $6F ; o
                dc.b $B8
                dc.b $E3
                dc.b   1
                dc.b $4D ; M
                dc.b   4
                dc.b $40 ; @
                dc.b $DC
                dc.b $DC
                dc.b $91
                dc.b $86
                dc.b $55 ; U
                dc.b $E0
                dc.b $A2
                dc.b $12
                dc.b $96
                dc.b $B1
                dc.b $EA
                dc.b  $B
                dc.b $13
                dc.b $61 ; a
                dc.b $19
                dc.b $1D
                dc.b $AE
                dc.b   7
                dc.b $86
                dc.b $6C ; l
                dc.b $24 ; $
                dc.b $63 ; c
                dc.b $7E ; ~
                dc.b $76 ; v
                dc.b $11
                dc.b $C6
                dc.b $5D ; ]
                dc.b $B4
                dc.b $EC
                dc.b $66 ; f
                dc.b $73 ; s
                dc.b $F4
                dc.b $2D ; -
                dc.b $98
                dc.b  $B
                dc.b $D1
                dc.b $96
                dc.b $44 ; D
                dc.b $C8
                dc.b   5
                dc.b $15
                dc.b $95
                dc.b $28 ; (
                dc.b $4B ; K
                dc.b $2E ; .
                dc.b $CC
                dc.b $CC
                dc.b $56 ; V
                dc.b $FD
                dc.b $81
                dc.b $65 ; e
                dc.b $9A
                dc.b $83
                dc.b $6C ; l
                dc.b $59 ; Y
                dc.b $5D ; ]
                dc.b $E7
                dc.b $F8
                dc.b $65 ; e
                dc.b $30 ; 0
                dc.b $27 ; '
                dc.b $12
                dc.b $8F
                dc.b $7F ; 
                dc.b $95
                dc.b $6D ; m
                dc.b $5C ; \
                dc.b $E5
                dc.b $BA
                dc.b $3F ; ?
                dc.b $BC
                dc.b $32 ; 2
                dc.b $D3
                dc.b $2B ; +
                dc.b $5B ; [
                dc.b $82
                dc.b $A6
                dc.b $CA
                dc.b $F4
                dc.b $6C ; l
                dc.b $CC
                dc.b $AE
                dc.b $14
                dc.b $96
                dc.b $2A ; *
                dc.b $51 ; Q
                dc.b $59 ; Y
                dc.b $2D ; -
                dc.b $5C ; \
                dc.b   3
                dc.b $88
                dc.b $95
                dc.b $8E
                dc.b $35 ; 5
                dc.b $93
                dc.b $7E ; ~
                dc.b $78 ; x
                dc.b $7D ; }
                dc.b $E6
                dc.b $34 ; 4
                dc.b $DD
                dc.b $DC
                dc.b $68 ; h
                dc.b $BE
                dc.b $46 ; F
                dc.b $BA
                dc.b $2B ; +
                dc.b $97
                dc.b $86
                dc.b $2D ; -
                dc.b $A5
                dc.b $F5
                dc.b $2C ; ,
                dc.b $E9
                dc.b $49 ; I
                dc.b $EB
                dc.b $D9
                dc.b $65 ; e
                dc.b $AF
                dc.b $85
                dc.b $59 ; Y
                dc.b $98
                dc.b $6B ; k
                dc.b $EB
                dc.b $25 ; %
                dc.b $51 ; Q
                dc.b $6F ; o
                dc.b $53 ; S
                dc.b $CE
                dc.b $E1
                dc.b $94
                dc.b $33 ; 3
                dc.b   2
                dc.b $79 ; y
                dc.b $BB
                dc.b $EA
                dc.b $DF
                dc.b  $A
                dc.b $97
                dc.b $B8
                dc.b $71 ; q
                dc.b $C9
                dc.b $26 ; &
                dc.b $AC
                dc.b $CF
                dc.b $C9
                dc.b $5B ; [
                dc.b $3A ; :
                dc.b $BB
                dc.b $6C ; l
                dc.b   6
                dc.b $75 ; u
                dc.b $1D
                dc.b $42 ; B
                dc.b  $F
                dc.b $2A ; *
                dc.b $F8
                dc.b $DC
                dc.b $2A ; *
                dc.b $28 ; (
                dc.b $97
                dc.b $12
                dc.b $15
                dc.b $4C ; L
                dc.b $C4
                dc.b $14
                dc.b $98
                dc.b $EB
                dc.b $DD
                dc.b $22 ; "
                dc.b $20
                dc.b $61 ; a
                dc.b $12
                dc.b $57 ; W
                dc.b   1
                dc.b $4A ; J
                dc.b  $F
                dc.b $9E
                dc.b $D4
                dc.b $8D
                dc.b $69 ; i
                dc.b $CC
                dc.b $A0
                dc.b   8
                dc.b $DB
                dc.b $35 ; 5
                dc.b   4
                dc.b $22 ; "
                dc.b $BE
                dc.b $2B ; +
                dc.b $51 ; Q
                dc.b $EA
                dc.b $4A ; J
                dc.b $14
                dc.b $BB
                dc.b $E7
                dc.b $E5
                dc.b $AE
                dc.b $7B ; {
                dc.b $3F ; ?
                dc.b $68 ; h
                dc.b $88
                dc.b $44 ; D
                dc.b $98
                dc.b $57 ; W
                dc.b $32 ; 2
                dc.b $4F ; O
                dc.b $4B ; K
                dc.b $83
                dc.b $26 ; &
                dc.b  $C
                dc.b $FA
                dc.b $34 ; 4
                dc.b $45 ; E
                dc.b $CC
                dc.b $17
                dc.b $11
                dc.b $95
                dc.b $7A ; z
                dc.b $5A ; Z
                dc.b $BA
                dc.b $11
                dc.b $31 ; 1
                dc.b $C3
                dc.b $A7
                dc.b $CD
                dc.b $50 ; P
                dc.b $BF
                dc.b $4C ; L
                dc.b $F3
                dc.b $AF
                dc.b $26 ; &
                dc.b $98
                dc.b $36 ; 6
                dc.b $60 ; `
                dc.b $F3
                dc.b $12
                dc.b $D8
                dc.b $DE
                dc.b $89
                dc.b $90
                dc.b $36 ; 6
                dc.b $22 ; "
                dc.b $32 ; 2
                dc.b $71 ; q
                dc.b   6
                dc.b   4
                dc.b $BF
                dc.b $E1
                dc.b $DE
                dc.b $7E ; ~
                dc.b $48 ; H
                dc.b $F0
                dc.b $A1
                dc.b $12
                dc.b $C1
                dc.b $EF
                dc.b $77 ; w
                dc.b $F8
                dc.b $C1
                dc.b $57 ; W
                dc.b $66 ; f
                dc.b $B8
                dc.b $B0
                dc.b $35 ; 5
                dc.b $CC
                dc.b $60 ; `
                dc.b $70 ; p
                dc.b $6F ; o
                dc.b $30 ; 0
                dc.b $7C ; |
                dc.b $C9
                dc.b $75 ; u
                dc.b $AB
                dc.b $5B ; [
                dc.b $DC
                dc.b $EA
                dc.b $E6
                dc.b $87
                dc.b $BA
                dc.b $79 ; y
                dc.b $C3
                dc.b  $E
                dc.b $75 ; u
                dc.b $BB
                dc.b $86
                dc.b $19
                dc.b $80
                dc.b   3
                dc.b   0
                dc.b $17
                dc.b $EB
                dc.b $D4
                dc.b $A4
                dc.b $3A ; :
                dc.b $FD
                dc.b $46 ; F
                dc.b $8C
                dc.b   1
                dc.b $20
                dc.b $52 ; R
                dc.b $E3
                dc.b $DC
                dc.b $6D ; m
                dc.b $38 ; 8
                dc.b $3B ; ;
                dc.b $1E
                dc.b $8E
                dc.b $4E ; N
                dc.b $55 ; U
                dc.b $25 ; %
                dc.b $37 ; 7
                dc.b $EF
                dc.b $18
                dc.b $19
                dc.b $3B ; ;
                dc.b $4E ; N
                dc.b $15
                dc.b $4E ; N
                dc.b $CC
                dc.b   1
                dc.b $57 ; W
                dc.b $AA
                dc.b $9D
                dc.b $CA
                dc.b $DC
                dc.b $8C
                dc.b $6D ; m
                dc.b $CC
                dc.b $72 ; r
                dc.b $54 ; T
                dc.b $D5
                dc.b $88
                dc.b $73 ; s
                dc.b $A7
                dc.b $36 ; 6
                dc.b $F5
                dc.b $A9
                dc.b $4E ; N
                dc.b $7D ; }
                dc.b  $F
                dc.b $55, $CB
                dc.l $838634EF
                dc.b $C2
                dc.b $14
                dc.b $64 ; d
                dc.b $86, $21, $1A
                dc.b $AA
                dc.b $60, $1F, $4B
                dc.b $14
                dc.b $C2, $3E, $B9
                dc.b $40 ; @
                dc.b $C3, $B, $2D
                dc.l $F1C254BC, $5017E2A4, $759A6F46, $C1426C3D, $D0FCC82
                dc.l $252A61E6, $B388B308, $736E0B98, $5FBD974C, $4870CF6F
                dc.l $94B5D4B, $6D16B9E0, $D69C6AC9, $FB9E5D36, $C76CD67D
                dc.l $CE758E4B, $DE439D5B, $BACB1D9C, $8197D959, $CCFF7BB
                dc.l $9B33818F, $378B6E77, $8BF6BBB0, $7DB8759F, $B5E689DB
                dc.l $5BBC8473, $F255A0A7, $AFB79985, $FDDCBA1B, $54D07537
                dc.l $AC5237D5, $77630675, $9B460FEA, $3683D94F, $8306B42F
                dc.l $42B36980, $85D717C1, $12B777CC, $B3CD4B83, $2CA0C112
                dc.l $BF4F041A, $8C6F056F, $17423212, $45DA793D, $D3ED194A
                dc.l $463454F6, $932674E1, $99551C8D, $FB9EA961, $F8E7DDB4
                dc.l $D1CC7B86, $9930FF0C, $67389A78, $8378A37E, $E8E8A1EE
                dc.l $D0502562, $22367FB0, $C488EF71, $A87FFC21, $3600F977
                dc.l $CF4CB776, $DFEC7833, $F3CD0CC3, $37F6EC98, $F9F3E6CC
                dc.l $1981F6EE, $DDFBA3F1, $E2BD7F76, $EE810100, $A4487B
                dc.l $2201D839, $1952E4CA, $932E5FFA, $3BE9E025, $CD9A34DD
                dc.l $E1CC87D3, $9DB99DEF, $FCED74B0, $F3C14E00, $40DD0120
                dc.l $EA6E17D3, $5DAB9AAE, $699AAFA9, $B9A7BBDE, $A961EACE
                dc.l $DE2E5DEE, $DE6D3295, $B0D964A, $BB2C254A, $B4CB141A
                dc.l $4CBBD298, $4A934B8D, $324BA658, $ED9ABB8C, $E9A6BDBB
                dc.l $B254AA54, $A54AA6C0, $99B21C36, $54A94626, $4C68A8D0
                dc.l $3063E871, $2A3493D7, $5A1EAC59, $7316CD81, $723CE54
                dc.l $654691B4, $5466D0C0, $82E8348D, $C14536C3, $8E3DB890
                dc.l $664CB6AB, $64419408, $D1EBD7B2, $7F034704, $7C3871D0
                dc.l $593A1707, $7E3C7025, $4C59D20A, $8F8DBC0A, $26DCB903
                dc.l $6342F41C, $5163EE54, $BCCF685E, $69C8F344, $43B2539A
                dc.l $C17DC88C, $4CA78BB0, $CE823A8B, $211AF4CB, $F4983FDF
                dc.l $10694C65, $8A6062C6, $71665462, $886256A4, $51061668
                dc.l $AC828519
unk_9FFD8:      dc.b $9B                ; DATA XREF: ROM:off_A17CC↓o
                dc.b $EC, $82, $86
                dc.l $1589AC52, $89196868, $32A11989, $A0B18925, $6824A24B
                dc.l $2A66ACA2
unk_9FFF4:      dc.b $8A                ; DATA XREF: ROM:000214C4↑o
                                        ; ROM:off_A1458↓o
byte_9FFF5:     dc.b $26, $96           ; DATA XREF: ROM:off_A1440↓o
byte_9FFF7:     dc.b $E8                ; DATA XREF: ROM:off_A1450↓o
                dc.b $A2
                dc.b $8A, $2A, $A9
                dc.b $98
                dc.b $A8, $89, $26
byte_A0000:     dc.b $A9, $A4, $92      ; DATA XREF: ROM:0000EF24↑o
                                        ; ROM:0005F1D8↑o ...
byte_A0003:     dc.b $49                ; DATA XREF: ROM:ChamberMessages↓o
byte_A0004:     dc.b $2A                ; DATA XREF: ROM:00077D50↑o
byte_A0005:     dc.b $2E, $BA, 8        ; DATA XREF: ROM:rom_intro_tile_layout_robotnik_ship_static↓o
byte_A0008:     dc.b $23, $8C           ; DATA XREF: ROM:rom_intro_tile_layout_veg_o_fortress_empty_topsection↓o
unk_A000A:      dc.b $34 ; 4            ; DATA XREF: ROM:rom_level_data_flipper_count_array↓o
                dc.b $6A
unk_A000C:      dc.b $92                ; DATA XREF: ROM:000D316C↓o
                dc.b $C8
word_A000E:     dc.w $8AAA              ; DATA XREF: ROM:0009BD1E↑o
                                        ; ROM:0009BD34↑o ...
                dc.b $60 ; `
                dc.b $E8, $E2, $86
dword_A0014:    dc.l $2B7EE8A2, $8C8D0969, $88C99BC, $A14963FF, $C068C83F
                                        ; DATA XREF: ROM:000C8D4C↓o
unk_A0028:      dc.b $9A                ; DATA XREF: ROM:off_CEFF8↓o
byte_A0029:     dc.b $60, $F2, 6        ; DATA XREF: ROM:000C8D5A↓o
                dc.b $93
                dc.b $4E, $FE, $13
unk_A0030:      dc.b $E5                ; DATA XREF: ROM:off_CA362↓o
                                        ; ROM:off_CA40E↓o
                dc.b $3F, $FF, $BC
dword_A0034:    dc.l $F1CE955B, $72D9A597, $5F72F9C7, $3F605C09, $D295265D
                                        ; DATA XREF: ROM:000C8D68↓o
                                        ; ROM:000C09E4↓o ...
                dc.l $19529A00, $FC63129B, $29B1D992, $52220125, $D21B4825
                dc.l $159348FF, $9CF4804D, $39598213, $563BE924, $284EDEB8
                dc.l $E34F3BDD, $78F38F3B
dword_A0078:    dc.l $8C3EA068, $37BC38B5, $8B5F4CAD, $9229844C, $E593E955
                                        ; DATA XREF: ROM:0009B85C↑o
                dc.l $59EDB255, $A6EEFCA3, $86A79620, $C2942E24, $3E954A53
                dc.l $4E656A55, $57B15AA5, $CB2E66AC, $A61EAE85, $E08AEB88
                dc.l $8898B1CB, $AF4CE5C2, $AA2E6AE8, $A20B2A9B, $F487087B
                dc.l $F6E53A03, $1A881432, $84211702, $8BC8B5AA, $7C98AAB0
                dc.l $6664971D
unk_A00E0:      dc.b $22 ; "            ; DATA XREF: ROM:000960D4↑o
                dc.b $E3, $22, $D2
                dc.l $1A6233A0, $1B1E1544, $1031EDB8, $D732442E, $22B6D926
                dc.l $6F26F756, $92EE0CEC, $125185BC, $CC54BAE, $B8E326E2
                dc.l $1E15ECA5, $5B44678D, $19F22EAE, $E36642AE, $19EEA186
                dc.l $2E800A5F, $B2C88B8, $66624822, $1A6716D, $26AAA4A1
                dc.l $C953F765, $B161CA89, $A40CA521, $9ADC9A46, $899960B8
                dc.l $4A2E1EAB, $88962A66, $C06CE22E, $2AFEACA2, $D043AB58
                dc.l $22D1251A, $2DB42626, $12CD74D3, $4F273D62, $22337E88
                dc.l $C98A0C99, $68C91B2B, $3A79A294, $A954F48F, $255B5289
                dc.l $2598FFB4, $F30FA2DD, $A0DD4D37, $EF2CCA68, $DC6C9F2D
                dc.l $D0961DA5, $79269B63, $2F08D9B, $6E020087, $4D8313CE
                dc.l $663B4845, $AAE73FEF, $8814E949, $7C36FEA7, $969AF873
                dc.l $66DD753F, $B025AC99, $DAAA8BCC, $9996AACA, $2E6D9A7A
                dc.l $A61A5BDA, $83A59499, $9AA24AB2, $28669AC6, $32C9AAB1
                dc.l $CC2AA9AC, $B197299C, $ECA28625, $ACAC628F, $CC9532A5
                dc.l $A2AD4F01, $5D74E7C7, $7BAAEAE6, $A9C0FBEA, $D0C91A8F
                dc.l $69ACAFEA, $422BC0C1, $DEFC33F4, $DE1BA2CA, $EDE10B6B
                dc.l $48ABE18F, $BF0A433A, $FE2C6B8A, $4F677F7D, $E7B48A9E
                dc.l $62D04917, $CD79B2F1
                dc.b $EB
                dc.b $9F, $2C
byte_A0243:     dc.b $FD                ; DATA XREF: ROM:0004F030↑o
                dc.b $8E
                dc.b $99, $6C, $44
                dc.l $9B1091C7, $4A648934, $B8CE3199, $1A51B26E, $96296E0D
                dc.l $ED81F8A3, $952652A4, $8B4DCC4C, $4799D8D0, $B5DE21B4
                dc.l $915D0D48, $7FE09694, $32113633, $5C4E4A5D, $AADCE55A
                dc.l $E8B66EE0, $A41D8DFA, $873FBE71, $A51AA6AE, $72646AD3
                dc.l $DED4E426, $BE010070, $2D291CE1, $B6040003, $5CA97190
                dc.l $3C01B4E, $620022DA, $238A5702, $983D00D6, $26864CD1
                dc.l $C6C7A87, $1623D50E, $3B91AA8A, $AAB82143, $FCA12544
                dc.l $D97051D6, $78C3A212, $F2C29EB8, $CD1BAF32, $1553CC81
                dc.l $C05DF8C3, $1C664803, $D798242, $1A5A717B, $AF7A8AAC
                dc.l $8A27BA5B, $ED511538, $D1E30DDD, $F1C77F94, $6F81E68B
                dc.l $6424B9B6, $33C99861, $27A45A1C, $24BBB2B9, $5761CA90
                dc.l $AAD820C0, $34C925E7, $D1AA29AE, $1BE5F64C, $9265B41
                dc.l $30159698, $9819DCE0, $C8AF38AA
                dc.b $85
                dc.b $64, $74
                dc.w $8396
                dc.b $70, $79, $A5
                dc.l $19FE0386, $6C8BA33F, $E238B717, $D24D9767, $D3D22F2D
                dc.l $5737BCDD, $636F82FB, $87E05052, $93688AA4, $9A44DCA6
                dc.l $480CD0C4, $6E729370, $EE389C19, $D8F80E7B, $78B34EDE
                dc.l $5CA2160B, $B7BDEDFD, $C38A57DC, $92199098, $C475BAE4
                dc.l $DFA8C67, $EA54F706, $7F48D19F, $67B3E70D, $67B8A877
                dc.l $20736EC5, $945B41DC, $A6A5B45D, $E98CCEC, $D24481A9
                dc.l $CC8B5E11, $1E275194, $371E3AC3, $7E4C349E, $530CE210
                dc.l $69722632, $D9232429, $D674DB8, $C4522242, $40020290
                dc.l $80484030, $200CC54, $220940, $84E0281, $9304C026
                dc.l $32A00151, $47308221, $C410222, $202A0864, $60540928
                dc.l $95043C35, $2A00A04A, $539E8680, $6FCDA2A, $51D93504
                dc.l $7E1155AB, $4665D752, $8B6AD4AF, $6E35AD6A, $5D2B5B89
                dc.l $10561120, $75084270, $2B0DF645, $4B9F28B, $45E456B
                dc.l $57EF3A04, $11C800AA, $32104108, $422082C3, $4A400642
                dc.l $90410848, $80D8C512, $D6B12290, $805C8510, $2086016
                dc.l $851589, $432BB59, $8800B3, $10206C08, $20055CC, $16B6B43E
                dc.l $5AA4D7E, $4A13D7BE, $24024E9D, $8169970A, $81081835
                dc.l $11482C, $763B82, $5704, $C0EC55, $4D4B042A, $54013245
                dc.l $780DBB92, $4BD4D7EC, $BB9435D, $EE51FB35, $54221481
                dc.l $5D329081, $5F450019, $22C8A008, $4815C2BA, $C05B05BF
                dc.l $52615DAD, $116F523B, $ABD9D206, $4006A24D, $6D7C4F6B
                dc.l $D9C26EB7, $B38755ED, $4B77BA5A, $FF8A2404, $20E8A90C
                dc.l $740A8001, $83A0AAAE, $DAA4860, $DB5F9626, $201322B9
                dc.l $D7835F02, $89934898, $7003E6AC, $8105FC53, $A80EB7B0
                dc.l $9B6AA83, $89C8609A, $30F8C40D, $2E6E4F6B, $BA531513
                dc.l $51A9430D, $C159950A, $589E8A60, $4321DAC, $6E371B53
                dc.l $16F715A9, $DAED6A75, $E92AD6EA, $26D6AC45, $6E2B93C1
                dc.l $CA2FB4D2, $75042210, $C210B64B, $412D000, $AE48E52E
                dc.l $D483002, $BFCE955D, $5AF52A60, $3B4B5FC4
                dc.b $8E, $36, $B5
byte_A0597:     dc.b $8E                ; DATA XREF: ROM:00063B44↑o
                dc.b $85
                dc.b $AA, $10, $2C
                dc.l $2B82354B, $A0CD852D, $7183177C, $92CEFE94, $BF788640
                dc.l $614F7CDB, $17FF1700, $7E666D4D, $463083AF, $26B906B8
                dc.l $FDB26C89, $1AD32F07, $400043BD, $ADA1819B, $D8E4B20B
                dc.l $3E7765AE, $56CFDBDC, $F2C247C8, $E7ED3478, $30B81BF
                dc.l $96760683, $8D805C0B, $4B83ED9E, $7A048505, $EF64914A
                dc.l $58D80E1A, $C0C3B573, $9D012D92, $84FF8C2, $C884B0
                dc.l $890D0060, $1F3BC3C6, $1E76B185, $8D6C6607, $FBD7CECE
                dc.l $30B2812D, $EBD222D6, $C685CDF1, $61074B58, $2977FBB0
                dc.l $4635AA70, $7DFA539E, $9A3BCF9B, $3D2D9F53, $9B6D96D2
                dc.l $59D081E6, $F0495A3C, $DC0ACB98, $B134D631, $5445005C
                dc.l $1A5715C4, $FF5E3150, $FB7AD4AF, $EB5A871, $4D320D68
                dc.l $8CD4C40E, $F5DB5F6E, $32C5C74C, $8425A755, $C814CF2E
                dc.l $BF387EDC, $75499608, $8BCDEA0C, $A42C7221, $88C0AD63
                dc.l $952B77AF, $ACD7CAB2, $9BB096C6, $F399279B, $E66D5B55
                dc.l $6319873, $4D322BEF, $5E6B36DD, $9AF5336E, $56D5A91
                dc.l $ECD6D73E, $76EA003, $B02FF83C, $970A13AF, $4259ABE0
                dc.l $54EC26B9, $88B2682, $69BBFA6A, $19D83A04, $DAF52E52
                dc.l $430099ED, $9EF7AFE7, $45FB1486, $A063D7DA, $DBE77AF6
                dc.l $6C8BDDFB, $5E152700, $C37A4F76, $B4A18D6C, $63671800
                dc.l $C2167C85, $5D526D6A, $23FED789, $E73BDFB7, $BB5DF618
                dc.l $B5AE8F47, $EABE88DA, $728DBBF5, $C983DDF9, $6127BB5D
                dc.l $891FF6EB, $2228798E, $2DCF5DB7, $FF96C1EC, $EE73554D
                dc.l $BDDF0074, $5EC6DB46, $2C4BFD7C, $EEB94320, $D73F2F7C
                dc.l $552700D8, $F70AD7AA, $46AF3B4D, $5DD6201, $E03AAC17
                dc.l $E7EB5B6B, $9CF0C23E, $15E2539D, $F872F955, $5EEC42B9
                dc.l $ABE205EB, $98314ED4, $7521D5E3, $E9CD34C7, $D3BBAEE5
                dc.l $963FBDE4, $8EB39CBB, $2CE5CA8A, $DDCB5F96, $6B10A2EC
                dc.l $552188F6, $EE009840, $66496B5A, $3C032486, $88100124
                dc.l $C8800021, $48888510, $228C2012, $20820C1A, $204818
                dc.l $1120A28C, $8A0E0164, $94008063, $C88845A8, $D09051A3
                dc.l $CA902144, $AA109958, $65CA9011, $45AA9C4C, $39734815
                dc.l $2A1268C4, $148110C0, $C2000044, $48800040, $6C1A447
                dc.l $210C594A, $23040808, $42644420, $1A32ABD6, $AD5CB322
                dc.l $ED0A3664, $82AC6343, $66127B16, $40264800, $129C756B
                dc.l $96ADDAAC, $6901C80D, $BB156EDB, $B46BE3FA, $D5ABB72F
                dc.l $222F85, $10593983, $300D1A84, $F377E0C, $F9B10C19
                dc.l $3478C10, $216272D5, $21332E13, $993179E5, $10128A13
                dc.l $137EBAB0, $28500823, $1686C02C, $C1A0D210, $978D4E9E
                dc.l $3C6308E6, $8A21BF6E, $3D1A7229, $80A64209, $6C81C1B
                dc.l $2F5EAC78, $2D4AC8F8, $BA37488F, $11B20AC8, $CA7CEBC4
                dc.l $C5224453, $9E487BC4, $90D89903, $849031C2, $F973820F
                dc.l $8B94244C, $C52611F7, $8D4D2E2E, $229EE544, $2234F213
                dc.l $31C95F11, $A751615F, $15020A51, $137FF151, $315F82FF
                dc.l $B9448251, $54C5B010, $923C456, $5585114A, $30841031
                dc.l $C4400309, $244CB052, $554179E4, $D5571985, $449C70B1
                dc.l $21D4DA8A, $BD61E715, $8DCA6975, $514D01D0, $90120424
                dc.l $5651108F, $DD19411, $5140D99, $116B3488, $10815356
                dc.l $540456B, $54E161, $8363119, $93523BC9, $20414D4F
                dc.l $F9061673, $BE05F095, $6F218079, $635B6899, $F5565F82
                dc.l $F515985C, $75DD9526, $5765A969
                dc.b $16, $5D, $6B
                dc.l $AAD52624
                dc.b $6F
                dc.b $EA
                dc.b $19, $D2, $5D
                dc.l $99F02518, $606B45A6, $58632C11, $46C24A2F, $2DD69F77
                dc.l $DB214A29, $648C9DD6, $18A48F5D, $5A69A788, $9E04DA4A
                dc.l $96F13743, $62A229C6, $E9A2910D, $B4D065B1, $51D6EA65
                dc.l $23804619, $679DF117, $1A62BC0D, $87A28BC0, $D755C53
                dc.l $B3057059, $93757695, $5D6FBE39, $379298C7, $6E85D962
                dc.l $E15D18AD, $7996C516, $1091909, $524321, $84341061
                dc.l $3B1156D3, $622D2D5A, $84A6A3EA, $B69D658E, $F2F75089
                dc.l $C2EE6D2, $4AE3CE57, $6F4B0C0E, $51131512, $5235D408
                dc.l $1360E8DA, $C224C30, $8110420C, $D49F0424, $7A188356
                dc.l $CE8E9422, $52BE5A2C, $5C43D3C9, $78A28C5B, $259B954F
                dc.l $BAD14405, $97255925, $B243450C, $51500D54, $C494546
                dc.l $1314515D, $705F8980, $D599E07E, $9B54504A, $85341E9A
                dc.l $64011A27, $9F7BB135, $E89E7F06, $FA6CD361
                dc.b $DD
                dc.b $99
word_A0A8A:     dc.w $165C              ; DATA XREF: ROM:00016F78↑o
dword_A0A8C:    dc.l $4517AD96, $9C59D1B9, $55A17225, $B075D762, $79DD1624
                dc.l $EEEA9619, $6596D586, $59DA174A, $80996B46, $91C7124B
                dc.l $E6F697DF, $764B9E5D, $36652258, $86D9649B, $7ECADF61
                dc.l $71434AC3, $A9B7714A, $A980F035, $96EE638B, $9A9BA90C
                dc.l $A7A94A03, $81E4D2B7, $2015EE19, $F8601593, $8D104167
                dc.l $C4F26C2, $61B7D200, $9AE0FC2A, $66391157, $7114D455
                dc.l $44AD0681, $52575D76, $26AD11CC, $24E5B162, $7EF57A45
                dc.l $8F9B631, $C84E8360, $100DE6ED, $8D504FD0, $89C0E208
                dc.l $1E05B011, $8BCD3256, $854AF842, $5A85BB45, $8860EE45
                dc.l $F49B458, $38CDA, $99043279, $6893653B, $299C7D88
                dc.l $35C9E453, $BDF3BF08, $1B06F43, $F0214123, $62889E10
                dc.l $F4C7281D, $1202CFB8, $22B45DA1, $4859C111, $93046A50
                dc.l $91074E4F, $7A111CC9, $74F0F214, $A20C2162, $8339C860
                dc.l $80101218, $386D8478, $925AD2F2, $B497BD9C, $25698342
                dc.l $9AD5C002, $27BEB085, $6A737A9A, $9C6EF897, $A8C93085
                dc.l $1E598884, $62939124, $35AF5933, $B25170D2, $161BB6BD
                dc.l $6621497C, $4E44CE34, $3CA2708C, $357B6317, $E930B336
                dc.l $DCBD666D, $B1710D14, $2DE29821, $688A332B, $39DCDEC4
                dc.l $9337B539, $2C330D6A, $DC7F1847, $B877D9CD, $5D2FD98E
                dc.l $8104943D, $26D4E40, $F171C9E6, $16432074, $58E3FA8
                dc.l $939CA814, $278340EA, $4440F5D3, $63F6FED3, $C718AC68
                dc.l $200899CC, $55661282, $8143202, $87F1CC67, $CB99230
                dc.l $A58888C2, $430AE866, $7451282, $6559C853, $9E006240
                dc.l $41106C04, $3A59990E, $48C0700, $7A758F5F, $36A1D719
                dc.l $F1033ED0, $5C840612, $7008CBB8, $5BEFE4C, $607D56FA
                dc.l $8C0862A2, $B07E8DA0, $7E42E0E5, $14605285, $17152724
                dc.l $843CA40, $40309CAF, $701000E0, $54E58D08, $A51C740E
                dc.l $6A9D2BE4, $8B565AD8, $C2AAA170, $8431F4CB, $9974642
                dc.l $A8110D9D, $6EC9040D, $AF0650AE, $BCA92EB4, $1C9E119B
                dc.l $B63CA0B0, $CD89E689, $204882C8, $C0AE60A6, $9A6C9B8C
                dc.l $FDFC6B6, $82CE420, $E4810E14, $63B328CE, $40CA3F66
                dc.l $3C23DBDA, $D6AA854A, $A041F2D1, $DCA6CCE5, $28DD8C34
                dc.l $27279D81, $4BF873AF, $7E912BA7, $2E61CCCA, $3205294B
                dc.l $EEAE3510, $38890C62, $203811CC, $4B06E3D2, $C94EB0B7
                dc.l $93DF8524, $784D428A, $556E0745, $4B066026, $4021E198
                dc.l $4639D5CC, $7864023C, $6B28750E, $A16F114, $10A9911
                dc.l $E1042828, $11116A5, $46E6C48B, $5EE632CF, $A6A90214
                dc.l $2151855F, $FFEAD7AE, $94C5843A, $4CB5EE9, $C2CE76E6
                dc.l $B5AE5D29, $6C3F8D16, $4FA3B905, $69EE64DA, $B192F64F
                dc.l $CBA669B2, $7EE1A1A1, $F6F4D9E9, $11258AB8, $AC937998
                dc.l $F8A22092, $C9A0142B, $2257A645, $1E56BDA6, $89E61162
                dc.l $43445BCA, $9C102133, $8B91D5DA, $507A19F5, $4F1A34E
                dc.l $69897C44, $E6A8C9F4, $D65D159D, $D6C9268, $92A3C6C4
                dc.l $5E4F4DC9, $746BD2CB, $94E4865F, $E023010D, $6427149F
                dc.l $BD4E3708, $A1C20C08, $B2A50864, $EF2929A1, $C2109E25
                dc.l $5500D44C, $2859012C, $6015F0D7, $FA3E2BBF, $7E4D452A
                dc.l $FCAA894C, $A8C2BFA9, $C06F8043, $E25F40E1, $A52EF764
                dc.l $61621F3C, $C2C1B6C9, $9F912DE1, $84FBE927, $37C9056B
                dc.l $9DAD0B63, $95A3CF14, $7216B331, $A46C6739, $5CA737E1
                dc.l $509EA1A5, $9A6A5D6B, $CED37EF1, $39D38B68, $9D5E3399
                dc.l $62EE2D00, $2D02842, $22C050AC, $405A259, $E1659468
                dc.l $5093BD21, $3936D3D4, $A808A612, $1B1064A4, $3A06952B
                dc.l $40F861, $36A1739E, $774A5383, $29DBCEB5, $B0934F13
                dc.l $66933CF1, $742341D1, $5C5E694, $F0D05068, $4213C713
                dc.l $9F827D33, $5EA746A8, $C83238A0, $69627396, $BBFCACC7
                dc.l $AED34F3C, $FC305FFB, $FA65322B, $1AC3FD0C, $B30A2FAB
                dc.l $E0BA702D, $6BEDCCB0, $89F16A97, $36EFD39E, $7D52E183
                dc.l $374CCF35, $77B6C585, $2DB458EC, $7CA754A3, $5A2B2B9E
                dc.l $74D8F8AC, $E679C6DA, $68476393, $9C4A8DE6, $A6CDFA84
                dc.l $59514656, $B6911556, $644501C3, $2E764888, $7D6C55F4
                dc.l $5AD900D8, $8532F8CA, $A5E28DB, $AFCFB6AF, $B5996DCE
                dc.l $430300DB, $8FA67568, $312D69B2, $ECB9C3B7, $36339F28
                dc.l $CB663743, $762D23AE, $6C964F2D, $16522B6D, $876766F0
                dc.l $D6ECBDA7, $337F9BC2, $6E6AB09D, $752DEA45, $AFB3DB98
                dc.l $6B8ACF1, $826C0024, $7CE1C656, $B89DF17B, $ED8847FC
                dc.l $BF00D684, $26FC7AE8, $C06EFBB0, $18DFF8B4, $3FB5750
                dc.l $847CE003, $67F49CFB, $D6645A7, $18B451DB, $DA3B37CD
                dc.l $E24EDF13, $6B80E6E1, $3DBF86F3, $570FD4D6, $2A8FE763
                dc.l $BAD6A78, $A339E843, $270B8153, $11608B0F, $CABFEB0C
                dc.l $F0839F3E, $28C05ABC, $BFFE5545, $262C1E60, $2371DEA
                dc.l $60D1F65D, $B4AD8948, $6BE5B164, $F737ADCD, $CEEB4C6B
                dc.l $F62E6CE7, $B387CDE9, $585EF373, $508D9E33, $A805EAF6
                dc.l $72175AC5, $A3069BAB, $C14D967B, $2376A07A, $BF6BCD57
                dc.l $6EEE41F7, $1CC5E306, $3C9C4BFD, $7370AF98, $EFF5A6D3
                dc.l $9E5ED59, $C8CB5DEC, $F31C3760, $D269E67E, $A5AC388
                dc.l $3D77BD49, $C8F7D052, $BEF1F8DE, $FBBD0B1F, $6E9B6FD9
                dc.l $DF659FF0, $EA27FF42, $C78B9BE5, $BC97BD96, $DF6DA7B9
                dc.l $9BB8DD1D, $7EA783C3, $DCE8BA43, $7DF9CC6F, $3E3B097D
                dc.l $F0B5370D, $ED732FF3, $E805A3F6, $ECB75DB3, $765527BB
                dc.l $8F0F614C, $FFFD59DB, $2FB8D03D, $3F7BEB27, $36C39536
                dc.l $FDCC3B6F, $FCF6B7D0, $E4623EBE, $E9413CEF, $5ABB5AC2
                dc.l $F2BF7B3E, $570D1000, $32091C, $58902080, $4081522
                dc.l $3428B061, $43480525, $16AC68F1, $22C68A0A, $AAA12A8
                dc.l $A0230055, $1D339154, $403253AA, $94A934B1, $D42432A5
                dc.l $C8983263, $9EAC6993, $65264D2A, $57B67C29, $3395CDA0
                dc.l $90484A54, $85301545, $8A19131C, $6C9A7021, $42924F09
                dc.l $32243A30, $6A548A99, $B43A05A0, $F4A14485, $12A58ABD
                dc.l $AF6E144, $8D22438A, $54D0EDAD, $CBB51931, $CE8CD94D
                dc.l $1B5E910D, $E75A7C19, $12A943BE, $82076364, $8AF6E943
                dc.l $8227AB32, $1C2AF5E4, $D5B15909, $2F75AA70, $6AE2A792
                dc.l $359B0DFC, $9532658A, $A41814E, $E8F47150, $CC416B3A
                dc.l $56BCB533, $C4B4A5E7, $EE2D2CF0, $32C3C856, $5F57347C
                dc.l $F9F6EC83, $2E41658A, $1957D5C7, $B5C93D82, $4B01123
                dc.l $6981725F, $8212C952, $954A552D, $1A82C2D, $95FB6AA0
                dc.l $DF83AFB6, $93A53D5, $F2354FA3, $57AF7EA0, $56F7B067
                dc.l $93458DD8, $6BF0DB50, $B116349C, $FF607C54, $41D6D97F
                dc.l $89494652, $55051EB4, $9A479AFC, $E71E6AB5, $65046179
                dc.l $8355B8E0, $499FD196, $54460698, $61060020, $1A102200
                dc.l $238A48A2, $40200AE4, $A18A2586, $F8211825, $8211A301
                dc.l $33CAB862, $8C37CA48, $2318207E, $A8638D38, $A09E48F
                dc.l $41C6F8A1, $8F2426B9, $A4924AFE, $98A48741, $299A394
                dc.l $52B668A5, $194716D4, $22975B7A, $99624564, $9040924
                dc.l $9944966, $42689AB9
                dc.l $A6619B59, $B4E6986D, $CA39A66C, $AF93790, $9D09E899
                dc.l $D09EEDED, $C914A078, $A217E643, $81068A50, $99B7F946
                dc.l $D557970D, $6AE8537A, $420AA862, $159D1927, $A66432E5
                dc.l $9857897A, $75A7892E, $9E78228B, $73DD0107, $3CAABA
                dc.l $E39419DD, $710700B0, $564925AD, $4362F4EA, $17030B9
                dc.l $6B932DDE, $8AEAAC43, $63B17AA, $A8760926, $B2289A8A
                dc.l $2A00B91E, $D02C1CCF, $3A0BADB4, $D1522BD0, $A916C18A
                dc.l $EAB6B1C2, $1A6B41DF, $828BEDAD, $D0C29AEB, $B970A4BB
                dc.l $AEB9D056, $B4ED01A7, $46FB2AB7, $B9823B2F, $F8325B
                dc.l $90B5F986, $BBAFB801, $63BBAF60, $22880082, $80A0
                dc.l $30C30B3B, $5C1A0822, $894F0C2, $140360F1, $52089A36
                dc.l $E9C61D73, $6C27A273, $7E8AE9C8, $257BCA1B, $9AA61D66
                dc.l $A6A6F031, $95152401
                dc.b 1, $FF
rom_intro_cutscenes_palette_set_offset:     dc.w $40                ; DATA XREF: sub_F2554+6E↓o
                                        ; sub_F2652+C0↓o ...
rom_intro_cutscenes_palette_set:
                dc.l $E44
                dc.b  $C
                dc.b $22, $A, $22
                dc.l $A220A22, $A220422, $E440EA4, $82200E0, $E00CEC, $E002C6
dword_A13A8:    dc.l $E, $C000A, $80006, $40002, $A660EEE, $AAA0888, $6660444
                                        ; DATA XREF: IntroCutscene_MountMobius_Unknown+46↓o
                                        ; Cutscene_MountMobius_Sub_Unknown+2AA↓o ...
                dc.l $2220000, $A, $60004, $E0008, $EEE044E, $E0008, $A0006
                dc.l $40422, $604, $4A, $8E08CE, $80EA8, $ECA0EEE, $8000E44
                dc.l $E660AAA, $6660000, $E06AE
off_A1408:      dc.l $FFFF          ; DATA XREF: ROM:off_9BC82↑o
                                        ; ROM:000A8826↓o
                dc.l $FFFF8001
off_A1410:      dc.l $FFFE        ; DATA XREF: ROM:0009BC86↑o
                dc.l $FFFE8002
off_A1418:      dc.l $FFFE        ; DATA XREF: ROM:0009BC8A↑o
                dc.l $FFFE8003
off_A1420:      dc.l $FFFD          ; DATA XREF: ROM:0009BC8E↑o
                dc.l $FFFD8004
off_A1428:      dc.l $4FFFC          ; DATA XREF: ROM:0009BC92↑o
                dc.l $FFFC8005
off_A1430:      dc.l $5FFFB       ; DATA XREF: ROM:0009BC96↑o
                dc.l $FFFB8007
off_A1438:      dc.l $5FFFA         ; DATA XREF: ROM:0009BC9A↑o
                dc.l $FFF9800B
off_A1440:      dc.l $9FFF5         ; DATA XREF: ROM:0009BC9E↑o
                dc.l $FFF8800F
off_A1448:      dc.l $5FFF8         ; DATA XREF: ROM:0009BCA2↑o
                dc.l $FFF98015
                if REGION_EU_DATA
                dc.b    $00,$09,$FF,$F7,$FF,$F9,$80,$19,$00,$09,$FF,$F4,$FF,$F8,$80,$1F
                dc.l    $FFFD
                dc.b    $FF,$FD,$80,$25
                dc.l    $FFFD
                dc.b    $FF,$FD,$80,$26,$00,$05,$FF,$F9,$FF,$F9,$80,$27,$00,$05,$FF,$F9
                dc.b    $FF,$F9,$80,$2B,$00,$0A,$FF,$F5,$FF,$F6,$80,$2F,$00,$0A,$FF,$F6
                dc.b    $FF,$F6,$80,$38,$00,$0F,$FF,$F1,$FF,$F1,$80,$41,$00,$0F,$FF,$F1
                dc.b    $FF,$F1,$80,$51,$00,$01,$FF,$F8,$FF,$F0,$80,$61,$00,$05,$FF,$F0
                dc.b    $FF,$F0,$80,$63,$00,$05,$FF,$F0,$FF,$E8,$80,$67,$00,$05,$FF,$F0
                dc.b    $FF,$E8,$80,$6B,$00,$00,$FF,$F0,$FF,$F8,$80,$6F,$00,$00,$FF,$E8
                else
off_A1450:      dc.l $9FFF7         ; DATA XREF: ROM:0009BCA6↑o
                dc.l $FFF98019
off_A1458:      dc.l $9FFF4          ; DATA XREF: ROM:0009BCAA↑o
                dc.l $FFF8801F
off_A1460:      dc.l $FFFD          ; DATA XREF: ROM:off_9BC62↑o
                dc.l $FFFD8025
off_A1468:      dc.l $FFFD          ; DATA XREF: ROM:0009BC66↑o
                dc.l $FFFD8026
off_A1470:      dc.l $5FFF9       ; DATA XREF: ROM:0009BC6A↑o
                dc.l $FFF98027
off_A1478:      dc.l $5FFF9       ; DATA XREF: ROM:0009BC6E↑o
                dc.l $FFF9802B
off_A1480:      dc.l $AFFF5         ; DATA XREF: ROM:0009BC72↑o
                dc.l $FFF6802F
off_A1488:      dc.l $AFFF6          ; DATA XREF: ROM:0009BC76↑o
                dc.l $FFF68038
off_A1490:      dc.l $FFFF1         ; DATA XREF: ROM:0009BC7A↑o
                dc.l $FFF18041
off_A1498:      dc.l $FFFF1         ; DATA XREF: ROM:0009BC7E↑o
                dc.l $FFF18051, $1FFF8, $FFF08061, $5FFF0, $FFF08063, $5FFF0
                dc.l $FFE88067, $5FFF0, $FFE8806B, $FFF0, $FFF8806F, $FFE8
                endc
                dc.l $FFF88070, $FFF8, $FFE88071, $FFE8, $FFF08072, $4FFE8
                dc.l $FFF88073, $FFE8, $FFF08075, $4FFE8, $FFF88076
rom_intro_tile_layout_sega_logo:      dc.l $C0004        ; DATA XREF: ROM:off_99368↑o
                dc.b $80
                dc.b $78, $80, $7C
                dc.l $80808084, $8088808C, $80908094, $8098809C, $80A080A4
                dc.l $8079807D, $80818085, $8089808D, $80918095, $8099809D
                dc.l $80A180A5, $807A807E, $80828086, $808A808E, $80928096
                dc.l $809A809E, $80A280A6, $807B807F, $80838087, $808B808F
                dc.l $80938097, $809B809F, $80A380A7
off_A155C:      dc.l $AFFF4         ; DATA XREF: ROM:0009ACDC↑o
                                        ; ROM:0009AD24↑o ...
                dc.l $FFF4E0A8
off_A1564:      dc.l $AFFF4         ; DATA XREF: ROM:0009AA48↑o
                                        ; ROM:0009AB24↑o ...
                dc.l $FFF4E0B1, $AFFF4, $FFF4E0BA
off_A1574:      dc.l $AFFF4         ; DATA XREF: ROM:0009AAB4↑o
                                        ; ROM:0009AB90↑o ...
                dc.l $FFF4E0C3, $AFFF4, $FFF4E0CC, $FFFE0, $1060D5, $30000
                dc.l $1060E5, $9FFF0, $60E9, $90010, $FFF060EF, $50028
                dc.l $FFE860F5, $30, $FFE060F9, $20, $FFE860FA, $18, $60FB
                dc.l $8FFF8, $FFF860FC, $FFF8, $FFF060FF, $2FFD8, $86100
                dc.l $70008, $6103, $50008, $20610B, $70008, $610F, $50008
                dc.l $206117, $1FFE0, $611B, $1FFE8, $611D, $1FFE0, $611F
                dc.l $AFFED, $E121, $FFE5, $8E12A, $FFED, $18E12B, $5FFDD
                dc.l $10E12C, $4FFCD, $18E130, $CFFCD, $20E132, $1FFFD
                dc.l $18E136, $90005, $FFF8E138, $1FFFD, $FFF0E13E, $4000D
                dc.l $FFF0E140, $6001D, $FFE8E142, $5002D, $FFE0E148, $2D
                dc.l $FFF0E14C, $2003D, $FFD8E14D, $E0005, $8E150, $80005
                dc.l $20E15C, $E0005, $8E15F, $80005, $20E16B, $FFFF8
                dc.l $5E16E, $6FFE8, $5E17E, $FFF0, $FFFDE184, $6FFD8
                dc.l $DE185, $1FFD0, $15E18B, $DFFF8, $FFF5E18D, $60018
                dc.l $FFEDE195, $50028, $FFEDE19B, $40030, $FFE5E19F, $38
                dc.l $FFEDE1A1, $FFFF8, $E1A2, $9FFE0, $8E1B2, $FFD8, $10E1B8
                dc.l $FFF0, $E1B9, $CFFF8, $FFF8E1BA, $90018, $FFF8E1BE
                dc.l $10030, $FFF0E1C4, $BFFF7, $FFFAE1C6, $9FFDF, $2E1D2
                dc.l $D000F, $FFFAE1D8, $AFFF6, $FFFCE1E0, $9000E, $FFFCE1E9
                dc.l $1FFEE, $FFFCE1EF, $FFE6, $4E1F1, $6FFF9, $FFF9E1F2
                dc.l $4FFE9, $1E1F8, $80009, $1E1FA, $BFFE8, $FFE061FD
                dc.l $1FFE0, $FFE86209, $AFFE8, $620B, $5FFE8, $186214
                dc.l $5FFD0, $FFE86218, $EFFE0, $FFE8621C, $A0000, $FFE86228
                dc.l $40000, $FFE06231
off_A17BC:      dc.l $5FFF8         ; DATA XREF: Cutscene_RobotnikFallsIntoMountMobius+56↓o
                                        ; Cutscene_RobotnikFallsIntoMountMobius:loc_F29F0↓o ...
                dc.l $FFF82233
off_A17C4:      dc.l $5FFF8         ; DATA XREF: Cutscene_RobotnikFallsIntoMountMobius+A2↓o
                dc.l $FFF82237
off_A17CC:      dc.l $9FFD8          ; DATA XREF: ROM:rom_tails_plane_front_sprites↑o
                dc.l $FFF0A23B
off_A17D4:      dc.l $5FFF0   ; DATA XREF: ROM:00099348↑o
                dc.l $FFE8A241
off_A17DC:      dc.l $5FFD8    ; DATA XREF: ROM:0009934C↑o
                dc.l unk_A245
off_A17E4:      dc.l $BFFE8          ; DATA XREF: ROM:00099350↑o
                dc.l dword_2224+$25
off_A17EC:      dc.l $5FFF0   ; DATA XREF: ROM:00099354↑o
                dc.l $FFF0A255, $5FFF0, $FFF0A259, $5FFF0, $FFF0A25D, $5FFF0
                dc.l $FFF0A261, $5FFF0, $FFF0A265, $4FFF0, $FFF0A269
off_A181C:      dc.l $7FFF0          ; DATA XREF: ROM:00099358↑o
                dc.l $20426B
off_A1824:      dc.l $FFFC          ; DATA XREF: ROM:off_9BCAE↑o
                dc.l $FFFCC273
off_A182C:      dc.l $FFFC          ; DATA XREF: ROM:0009BCB2↑o
                dc.l $FFFCC274
off_A1834:      dc.l $FFFC          ; DATA XREF: ROM:0009BCB6↑o
                dc.l $FFFCC275, $CFFC4, $E276, $4FFE4, $E27A, $8FFF4, $E27C
                dc.l 4, $E27F, $8FFDC, $E280, $4FFF4, $E283, 4, $E285
                dc.l $4FFE4, $E286, $8FFF4, $E288, $FFE8, $E28B, $FFF0
                dc.l $E28C, $4FFF8, $E28D, $4FFF0, $E28F
off_A18A4:      dc.l byte_20008         ; DATA XREF: ROM:0009B310↑o
                dc.l $FFE06291, $20010, $FFE06294, $20010, $FFE06297, $40000
                dc.l $FFF8629A, 0
                dc.l $FFF0629C, $4FFF8, $FFF0629D, $4FFF8, $FFF0629F, $4FFF8
                dc.l $FFF062A1, $FFF8, $FFE862A3, $4FFF8, $FFF062A4, $FFF8
                dc.l $FFE862A6, $4FFF8, $FFF062A7, $FFF8, $FFE862A9, $4FFF8
                dc.l $FFF062AA, $FFF8, $FFE862AC, $10000, $FFE062AD, $10000
                dc.l $FFE062AF, $10000, $FFE062B1, $10000, $FFE062B3, $10000
                dc.l $FFE062B5, $40000, $FFF062B7, $50008, $FFE062B9, $50008
                dc.l $FFE062BD, $50008, $FFE062C1
off_A1964:      dc.l $5FFFA         ; DATA XREF: ROM:rom_intro_sega_logo_sprites_question↑o
                                        ; ROM:off_A881E↓o
                dc.l $FFFB62C5
off_A196C:      dc.l $5FFFA         ; DATA XREF: ROM:0009BC1E↑o
                                        ; ROM:000A8822↓o
                dc.l $FFFB62C9
off_A1974:      dc.l $4FFFB    ; DATA XREF: ROM:0009BC22↑o
                dc.l $FFFC62CD
off_A197C:      dc.l $5FFFA         ; DATA XREF: ROM:off_9BC26↑o
                dc.l $FFFB62CF
off_A1984:      dc.l $FFFD          ; DATA XREF: ROM:rom_intro_sprite_array↑o
                dc.l $FFFDA2D3
off_A198C:      dc.l $5FFFC        ; DATA XREF: ROM:0009BC4E↑o
                dc.l $FFFAA2D4
off_A1994:      dc.l $5FFF9       ; DATA XREF: ROM:0009BC52↑o
                dc.l $FFF7A2D8
off_A199C:      dc.l $5FFF8         ; DATA XREF: ROM:0009BC56↑o
                dc.l $FFF8A2DC
off_A19A4:      dc.l $5FFF7   ; DATA XREF: ROM:0009BC5A↑o
                dc.l $FFF8A2E0
off_A19AC:      dc.l $5FFF9       ; DATA XREF: ROM:0009BC5E↑o
                dc.l $FFF8A2E4, $90000, $FFE0E2E8, $80000, $FFF0E2EE, $40000
                dc.l $FFF8E2F1, $90000, $FFE0E2F3
byte_A19D4:     dc.b 0                  ; DATA XREF: ROM:0009B768↑o
                                        ; sub_F504A+6A↓o ...
                dc.b $F, $FF, $F0
                dc.l $FFF0E2F9
byte_A19DC:     dc.b 0                  ; DATA XREF: ROM:0009B7D4↑o
                                        ; ROM:0009B830↑o ...
                dc.b $F, $FF, $F0
                dc.l $FFF0E309, $5FFF0, $FFF0E319, $9FFE8, $FFF0E31D, $5FFF0
                dc.l $FFF0E323, $5FFF0, $FFF0E327, $8FFE8, $FFF8E32B, $CFFF0
                dc.l $FFF8E32E, $FFE8, $FFF8E332, $4FFE0, $FFF8E333, $4FFE0
                dc.l $FFF8E335, $CFFE0, $E337, $DFFD8, $E33B, $1FFF8, $E343
                dc.l $DFFE0, $E345, $DFFE0, $E34D, $8FFE8, $E355
off_A1A5C:      dc.l $CFFE0          ; DATA XREF: ROM:0009BCBA↑o
                                        ; ROM:off_9BCC6↑o
                dc.l dword_E288+$D0
off_A1A64:      dc.l $8FFE8        ; DATA XREF: ROM:0009BCBE↑o
                                        ; ROM:0009BCCA↑o
                dc.l dword_E288+$D4
off_A1A6C:      dc.l $8FFE8        ; DATA XREF: ROM:0009BCC2↑o
                                        ; ROM:0009BCCE↑o
                dc.l dword_E288+$D7
                dc.l $FFE8
                dc.l $8E362
dword_A1A7C:    dc.l $400001            ; DATA XREF: ROM:off_993B0↑o
                dcb.l $20,$837B837B
dword_A1B00:    dc.l $400001, $837C837D, $837E837F, $8380837E, $83818382
                                        ; DATA XREF: ROM:off_993A8↑o
                dc.l $83838384, $83858386, $83878388, $83898382, $838A838B
                dc.l $838C8383, $837C837D, $837E837F, $8380837E, $83818382
                dc.l $83838384, $83858386, $83878388, $83898382, $838A838B
                dc.l $838C8383, $837C837D, $837E837F, $8380837E, $83818382
                dc.l $83838384, $83858386, $83878388, $83898382, $838A838B
                dc.l $838C8383, $837C837D, $837E837F, $FFF8, $8E362
rom_intro_tile_layout_veg_o_fortress:    dc.l $220016            ; DATA XREF: ROM:off_99380↑o
                dcb.l 8,$A000A000
                dc.l $A38DAB8D
                dcb.l 8,$A800A800
                dcb.l 8,$A000A000
                dc.l $A38EAB8E
                dcb.l 8,$A800A800
                dcb.l 7,$A000A000
                dc.l $A38FA390, $A391AB91, $AB90AB8F
                dcb.l 7,$A800A800
                dcb.l 7,$A000A000
                dc.l $A392A393, $A394AB94, $AB93AB92
                dcb.l 7,$A800A800
                dcb.l 6,$A000A000
                dc.l $A000A395, $A396A397, $A398AB98, $AB97AB96, $AB95A800
                dcb.l 6,$A800A800
                dcb.l 6,$A000A000
                dc.l $A000A363, $A364A365, $A399AB99, $AB65AB64, $AB63A800
                dcb.l 6,$A800A800
                dcb.l 6,$A000A000
                dc.l $A39AA39B, $A39CA39D, $A39EAB9E, $AB9DAB9C, $AB9BAB9A
                dcb.l 6,$A800A800
                dcb.l 6,$A000A000
                dc.l $A000A39F, $A3A0C3A1, $C3A2CBA2, $CBA1ABA0, $AB9FA800
                dcb.l 6,$A800A800
                dcb.l 6,$A000A000
                dc.l $A000A3A3, $A3A3A3A4, $A3A5ABA5, $ABA4ABA3, $ABA3A800
                dcb.l 6,$A800A800
                dcb.l 6,$A000A000
                dc.l $A390A3A6, $A3A7A3A8, $A3A9ABA9, $ABA8ABA7, $ABA6AB90
                dcb.l 6,$A800A800
                dcb.l 5,$A000A000
                dc.l $A000A390, $A3AAA3AB, $A3ACA3AD, $A3AEABAE, $ABADABAC
                dc.l $ABABABAA, $AB90A800
                dcb.l 5,$A800A800
                dcb.l 5,$A000A000
                dc.l $A3AFA3B0, $A3B1A3B2, $A3B3A3B4, $A3B5ABB5, $ABB4ABB3
                dc.l $ABB2ABB1, $ABB0ABAF
                dcb.l 5,$A800A800
                dcb.l 4,$A000A000
                dc.l $A000A3B6, $A3B7A3B8, $A3B9A3BA, $A3BBA3BC, $A3BDABBD
                dc.l $ABBCABBB, $ABBAABB9, $ABB8ABB7, $ABB6A800
                dcb.l 4,$A800A800
                dcb.l 2,$A000A000
                dc.l $A000C3BE, $C3BFA000, $A000A3C0, $A3C1A3C2, $A3C3A3AC
                dc.l $A3B2A3C4, $A3C5ABC5, $ABC4ABB2, $ABACABC3, $ABC2ABC1
                dc.l $ABC0A800, $A800CBBF, $CBBEA800
                dcb.l 2,$A800A800
                dcb.l 2,$A000A000
                dc.l $A000A3C6, $A3C7A000, $A000A3C8, $A3C9A3CA, $A3CBA3CC
                dc.l $A3CDA3CE, $A3B2ABB2, $ABCEABCD, $ABCCABCB, $ABCAABC9
                dc.l $ABC8A800, $A800ABC7, $ABC6A800
                dcb.l 2,$A800A800
                dcb.l 2,$A000A000
                dc.l $A000A3CF, $A3D0A000, $A3D1A3D2, $A3D3A3D4, $A3D5A3D6
                dc.l $A3D7A3AC, $A3D8ABD8, $ABACABD7, $ABD6ABD5, $ABD4ABD3
                dc.l $ABD2ABD1, $A800ABD0, $ABCFA800
                dcb.l 2,$A800A800
                dcb.l 2,$A000A000
                dc.l $A3D9A3DA, $A000A000, $A3DBA3DC, $A3DDA3DE, $A3DFA3E0
                dc.l $A3E1A3E2, $A3E3ABE3, $ABE2ABE1, $ABE0ABDF, $ABDEABDD
unk_A2000:      dc.b $AB                ; DATA XREF: ROM:000215F0↑o
                dc.b $DC, $AB, $DB
                dc.l $A800A800, $ABDAABD9
                dcb.l 2,$A800A800
                dcb.l 2,$A000A000
                dc.l $A3E4A3E5, $A000A3E6, $A3E7A3E8, $A3E9A3EA, $A3EBA3EC
                dc.l $A3EDA3EE, $A3EFABEF, $ABEEABED, $ABECABEB, $ABEAABE9
                dc.l $ABE8ABE7, $ABE6A800, $ABE5ABE4
                dcb.l 2,$A800A800
                dc.l $A000A000, $C3BEC3BF, $A3F0A3F1, $A3F2A3F3, $A3F4A3F5
                dc.l $A3F6A3F7, $A3F8A3F9, $A3D5A3B2, $A3FAABFA, $ABB2ABD5
                dc.l $ABF9ABF8, $ABF7ABF6, $ABF5ABF4, $ABF3ABF2, $ABF1ABF0
                dc.l $CBBFCBBE, $A800A800, $A000A3FB, $A3FCA3FD, $A3FEA3FF
                dc.l $A400A401, $A402A403, $A404A405, $A406A407, $A3D5A3D5
                dc.l $A3D5ABD5, $ABD5ABD5, $AC07AC06, $AC05AC04, $AC03AC02
                dc.l $AC01AC00, $ABFFABFE, $ABFDABFC, $ABFBA800, $A000A408
                dc.l $A409A390, $A3D5A40A, $A40BA40C, $A40DA40E, $A40FA410
                dc.l $A411A412, $A413A414, $A3D5ABD5, $AC14AC13, $AC12AC11
                dc.l $AC10AC0F
                dc.b $AC
byte_A2111:     dc.b $E, $AC, $D        ; DATA XREF: ROM:00021FDC↑o
                dc.l $AC0CAC0B, $AC0AABD5, $AB90AC09, $AC08A800, $A415A416
                dc.l $A417A418, $A419A41A, $A41BA41C, $A41DA41E, $A41FA420
                dc.l $A421A3D5, $A422A3B2, $A423AC23, $ABB2AC22, $ABD5AC21
                dc.l $AC20AC1F, $AC1EAC1D, $AC1CAC1B, $AC1AAC19, $AC18AC17
                dc.l $AC16AC15
rom_intro_tile_layout_veg_o_fortress_empty_topsection:      dc.l $A0008         ; DATA XREF: ROM:off_99388↑o
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $20002000, $238D2B8D
                dcb.l 2,$28002800
                dcb.l 2,$20002000
                dc.l $238E2B8E
                dcb.l 2,$28002800
                dc.l $20002000, $238F2390, $23912B91, $2B902B8F, $28002800
                dc.l $20002000, $23922393, $23942B94, $2B932B92, $28002800
                dc.l $20002395, $23962397, $23982B98, $2B972B96, $2B952800
                dc.l $20002363, $23642365, $23992B99, $2B652B64, $2B632800
                dc.l $239A239B, $239C239D, $239E2B9E, $2B9D2B9C, $2B9B2B9A
                dc.l $2000239F, $23A043A1, $43A24BA2, $4BA12BA0, $2B9F2800
rom_intro_tile_layout_ocean:    dc.l $400006, $8C6F8C6E, $8C6D8C6C, $8C6B8C6A, $8C698C68
                                        ; DATA XREF: ROM:off_993A0↑o
                dc.l $8C678C66, $8C658C64, $8C638C62, $8C618C60, $8C5F8C5E
                dc.l $8C5D8C5C, $8C5B8C5A, $8C598C58, $84588459, $845A845B
                dc.l $845C845D, $845E845F, $84608461, $84628463, $84648465
                dc.l $84668467, $84688469, $846A846B, $846C846D, $846E846F
                dc.l $84708471, $84728473, $84748475, $84768477, $84788479
                dc.l $847A847B, $847C847D, $847E847F, $8C978C96, $8C958C94
                dc.l $8C938C92, $8C918C90, $8C8F8C8E, $8C8D8C8C, $8C8B8C8A
                dc.l $8C898C88, $8C878C86, $8C858C84, $8C838C82, $8C818C80
                dc.l $84808481, $84828483, $84848485, $84868487, $84888489
                dc.l $848A848B, $848C848D, $848E848F, $84908491, $84928493
                dc.l $84948495, $84968497, $84988499, $849A849B, $849C849D
                dc.l $849E849F, $84A084A1, $84A284A3
                dcb.l 2,$84A484A4
                dc.l $8CBC8CBB, $8CBA8CB9, $8CB88CB7, $8CB68CB5, $8CB48CB3
                dc.l $8CB28CB1, $8CB08CAF, $8CAE8CAD, $8CAC8CAB, $8CAA8CA9
                dc.l $8CA88CA7, $8CA68CA5, $84A584A6, $84A784A8, $84A984AA
                dc.l $84AB84AC, $84AD84AE, $84AF84B0, $84B184B2, $84B384B4
                dc.l $84B584B6, $84B784B8, $84B984BA, $84BB84BC, $84BD837B
                dc.l $837B84BE, $84BF84C0, $84C184A4, $84A484A4, $84A484C2
                dc.l $84C384C4, $84C584C6, $8CDB8B7B, $8B7B8B7B, $8CDA8CD9
                dc.l $8CD88CD7, $8CD68CD5, $8CD48CD3, $8CD28CD1, $8CD08CCF
                dc.l $8CCE8CCD, $8CCC8CCB, $8CCA8CC9, $8CC88CC7, $84C784C8
                dc.l $84C984CA, $84CB84CC, $84CD84CE, $84CF84D0, $84D184D2
                dc.l $84D384D4, $84D584D6, $84D784D8, $84D984DA, $837B837B
                dc.l $837B84DB, $84DC84DD, $84DE84DF, $84E084E1, $84E284E3
                dc.l $84E484A4
                dcb.l 3,$84A484A4
                dc.l $8CFC8CFB, $8CFA8CF9, $8CF88CF7, $8CF68CF5, $8CF48CF3
                dc.l $8CF28CF1, $8CF08CEF, $8CEE8CED, $8CEC8CEB, $8CEA8CE9
                dc.l $8CE88CE7, $8CE68CE5, $84E584E6, $84E784E8, $84E984EA
                dc.l $84EB84EC, $84ED84EE, $84EF84F0, $84F184F2, $84F384F4
                dc.l $84F584F6, $84F784F8, $84F984FA, $84FB84FC, $84FD84FE
                dcb.l 3,$84A484A4
                dc.l $84FF8500, $85018502, $84E084E1, $85038504, $8D1B8D1A
                dc.l $8D198CA4, $8D188D17, $8D168D15, $8D148D13, $8D128D11
                dc.l $8D108D0F, $8D0E8D0D, $8D0C8D0B, $8D0A8D09, $8D088D07
                dc.l $8D068D05, $85058506, $85078508, $8509850A, $850B850C
                dc.l $850D850E, $850F8510, $85118512, $85138514, $85158516
                dc.l $85178518, $84A48519, $851A851B, $851C851D, $851E84A4
                dcb.l 6,$84A484A4
rom_intro_tile_layout_background_sky:      dc.b   0                ; DATA XREF: ROM:off_99398↑o
                dc.b $40, 0, $16
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b '$$$%,%,$ ',0
                dc.b ' ',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
aH_2:           dc.b 'H',0
aH_3:           dc.b 'H',0
aH_4:           dc.b 'H',0
aH_5:           dc.b 'H',0
aH_6:           dc.b 'H',0
aH_7:           dc.b 'H',0
aH_8:           dc.b 'H',0
aH_9:           dc.b 'H',0
aH_10:          dc.b 'H',0
aH_11:          dc.b 'H',0
aH_12:          dc.b 'H',0
aH_13:          dc.b 'H',0
aH_14:          dc.b 'H',0
aH_15:          dc.b 'H',0
aH_16:          dc.b 'H',0
aH_17:          dc.b 'H',0
aH_18:          dc.b 'H',0
aH_19:          dc.b 'H',0
aH_20:          dc.b 'H',0
aH_21:          dc.b 'H',0
aH_22:          dc.b 'H',0
aH_23:          dc.b 'H',0
aH_24:          dc.b 'H',0
aH_25:          dc.b 'H',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b ' ',0
                dc.b '$&$',$27,'$(,(,',$27,',& ',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
aH_26:          dc.b 'H',0
aH_27:          dc.b 'H',0
aH_28:          dc.b 'H',0
aH_29:          dc.b 'H',0
aH_30:          dc.b 'H',0
aH_31:          dc.b 'H',0
aH_32:          dc.b 'H',0
aH_33:          dc.b 'H',0
aH_34:          dc.b 'H',0
aH_35:          dc.b 'H',0
aH_36:          dc.b 'H',0
aH_37:          dc.b 'H',0
aH_38:          dc.b 'H',0
aH_39:          dc.b 'H',0
aH_40:          dc.b 'H',0
aH_41:          dc.b 'H',0
aH_42:          dc.b 'H',0
aH_43:          dc.b 'H',0
aH_44:          dc.b 'H',0
aH_45:          dc.b 'H',0
aH_46:          dc.b 'H',0
aH_47:          dc.b 'H',0
aH_48:          dc.b 'H',0
aH_49:          dc.b 'H',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '$)$*$+$,,,,+,*,)@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
aH_50:          dc.b 'H',0
aH_51:          dc.b 'H',0
aH_52:          dc.b 'H',0
aH_53:          dc.b 'H',0
aH_54:          dc.b 'H',0
aH_55:          dc.b 'H',0
aH_56:          dc.b 'H',0
aH_57:          dc.b 'H',0
aH_58:          dc.b 'H',0
aH_59:          dc.b 'H',0
aH_60:          dc.b 'H',0
aH_61:          dc.b 'H',0
aH_62:          dc.b 'H',0
aH_63:          dc.b 'H',0
aH_64:          dc.b 'H',0
aH_65:          dc.b 'H',0
aH_66:          dc.b 'H',0
aH_67:          dc.b 'H',0
aH_68:          dc.b 'H',0
aH_69:          dc.b 'H',0
aH_70:          dc.b 'H',0
aH_71:          dc.b 'H',0
aH_72:          dc.b 'H',0
aH_73:          dc.b 'H',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
a01234:         dc.b '$-$.$/$0$1$2$3$4@',0
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
a432410:        dc.b '<4<3<241<0</<.<-@',0
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
a4444:          dc.b '4)4*4+4,<,<+<*<)@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
aH_74:          dc.b 'H',0
aH_75:          dc.b 'H',0
aH_76:          dc.b 'H',0
aH_77:          dc.b 'H',0
aH_78:          dc.b 'H',0
aH_79:          dc.b 'H',0
aH_80:          dc.b 'H',0
aH_81:          dc.b 'H',0
aH_82:          dc.b 'H',0
aH_83:          dc.b 'H',0
aH_84:          dc.b 'H',0
aH_85:          dc.b 'H',0
aH_86:          dc.b 'H',0
aH_87:          dc.b 'H',0
aH_88:          dc.b 'H',0
aH_89:          dc.b 'H',0
aH_90:          dc.b 'H',0
aH_91:          dc.b 'H',0
aH_92:          dc.b 'H',0
aH_93:          dc.b 'H',0
aH_94:          dc.b 'H',0
aH_95:          dc.b 'H',0
aH_96:          dc.b 'H',0
aH_97:          dc.b 'H',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b ' ',0
a444:           dc.b '4&4',$27,'4(<(<',$27,'<& ',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
aH_98:          dc.b 'H',0
aH_99:          dc.b 'H',0
aH_100:         dc.b 'H',0
aH_101:         dc.b 'H',0
aH_102:         dc.b 'H',0
aH_103:         dc.b 'H',0
aH_104:         dc.b 'H',0
aH_105:         dc.b 'H',0
aH_106:         dc.b 'H',0
aH_107:         dc.b 'H',0
aH_108:         dc.b 'H',0
aH_109:         dc.b 'H',0
aH_110:         dc.b 'H',0
aH_111:         dc.b 'H',0
aH_112:         dc.b 'H',0
aH_113:         dc.b 'H',0
aH_114:         dc.b 'H',0
aH_115:         dc.b 'H',0
aH_116:         dc.b 'H',0
aH_117:         dc.b 'H',0
aH_118:         dc.b 'H',0
aH_119:         dc.b 'H',0
aH_120:         dc.b 'H',0
aH_121:         dc.b 'H',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b ' ',0
                dc.b ' ',0
a44:            dc.b '4$4%<%<$ ',0
                dc.b ' ',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
aH_122:         dc.b 'H',0
aH_123:         dc.b 'H',0
aH_124:         dc.b 'H',0
aH_125:         dc.b 'H',0
aH_126:         dc.b 'H',0
aH_127:         dc.b 'H',0
aH_128:         dc.b 'H',0
aH_129:         dc.b 'H',0
aH_130:         dc.b 'H',0
aH_131:         dc.b 'H',0
aH_132:         dc.b 'H',0
aH_133:         dc.b 'H',0
aH_134:         dc.b 'H',0
aH_135:         dc.b 'H',0
aH_136:         dc.b 'H',0
aH_137:         dc.b 'H',0
aH_138:         dc.b 'H',0
aH_139:         dc.b 'H',0
aH_140:         dc.b 'H',0
aH_141:         dc.b 'H',0
aH_142:         dc.b 'H',0
aH_143:         dc.b 'H',0
aH_144:         dc.b 'H',0
aH_145:         dc.b 'H',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
aH_146:         dc.b 'H',0
aH_147:         dc.b 'H',0
aH_148:         dc.b 'H',0
aH_149:         dc.b 'H',0
aH_150:         dc.b 'H',0
aH_151:         dc.b 'H',0
aH_152:         dc.b 'H',0
aH_153:         dc.b 'H',0
aH_154:         dc.b 'H',0
aH_155:         dc.b 'H',0
aH_156:         dc.b 'H',0
aH_157:         dc.b 'H',0
aH_158:         dc.b 'H',0
aH_159:         dc.b 'H',0
aH_160:         dc.b 'H',0
aH_161:         dc.b 'H',0
aH_162:         dc.b 'H',0
aH_163:         dc.b 'H',0
aH_164:         dc.b 'H',0
aH_165:         dc.b 'H',0
aH_166:         dc.b 'H',0
aH_167:         dc.b 'H',0
aH_168:         dc.b 'H',0
aH_169:         dc.b 'H',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
                dc.b '@',0
aH_170:         dc.b 'H',0
aH_171:         dc.b 'H',0
aH_172:         dc.b 'H',0
aH_173:         dc.b 'H',0
aH_174:         dc.b 'H',0
aL6l5h:         dc.b 'L6L5H',0
                dc.b $48 ; H
                dcb.b   1,0                    ; align 2
                dc.w $4800
                dcb.l 7,$48004800
                dcb.l 8,$40004000
                dc.l $40004435, $44364000
                dcb.l $A,$40004000
                dcb.l 3,$48004800
                dc.l $4C384C37
                dcb.l 8,$48004800
                dcb.l 8,$40004000
                dc.l $44374438
                dcb.l $B,$40004000
                dcb.l 3,$48004800
                dc.l $4C364C35
                dcb.l 8,$48004800
                dcb.l 8,$40004000
                dc.l $44354436
                dcb.l 4,$40004000
                dc.b $44 ; D
a9dDDDD9dD9d:   dc.b '9D:D;D<D=D9D:D9D>@',0
                dc.b $40 ; @
                dcb.b   1,0                    ; align 2
                dc.w $4000
                dc.l $40004000
                dcb.l 3,$48004800
                dc.l $48004C3F
                dcb.l 8,$48004800
                dcb.l 8,$40004000
                dc.l $443F4000
                dcb.l 4,$40004000
                dc.l $4C3E4440, $40004000, $4439443D, $44414442, $443E4000
                dc.l $40004439, $443A4443, $4C444C43, $4C3A4C39, $48004800
                dc.l $48004C47, $4C464800, $48004C45, $4C3C4C3B, $4C444C39
                dcb.l 4,$48004800
                dcb.l 4,$40004000
                dc.l $44394444, $443B443C, $44454000, $40004446, $44474000
                dc.l $40004000, $4439443A, $44434444, $443B443C, $44444000
                dcb.l 2,$40004000
                dc.l $40004439, $4444443B, $443C4C3E, $44404000, $4C3C4800
                dc.l $4C404C3C, $4C3B4C44, $4C3B4C49, $4C484800, $4C394C3E
                dc.l $44404800
aLLdlL9l9ldl9lDLdd:dc.b 'L;LDL<L9L9LDL9L<D>LDDDL>D<D9DDD9D9D<DDD;@',0
aLDD9:          dc.b 'L@D>D9@',0
aDhdidDddDD:    dc.b 'DHDID;DDD;D<D@@',0
aDD9d9d9:       dc.b 'D<D9D9D9@',0
                dc.b $44 ; D
aDddlDD9d9d9dd: dc.b 'DDDL>D<D9D9D9DD@',0
aDjdDMLKMKMONMLKMK:dc.b 'DJD;D<,M,L,',$27,',K,M,K,M,O,N,M,L,K,M,',$27,',K,M,K,M,M,L,',$27
                dc.b ',M,L,K$K$L$M$',$27,'$L$M$M$K$M$K$',$27,'$M$K$L$M$N$O$M$K$M$K$',$27
                dc.b '$L$M$K$L$M$K$L$',$27,'$K$L$M$K,L,K$L,M,L,K,P,P,P,P,P,P,P,S,R,P,'
                dc.b 'P,P,P,P,P,P,P,P,S,R,P,Q,P,P$P$P$Q$P$R$S$P$P$P$P$P$P$P$P$P$R$S$P'
                dc.b '$P$P$P$P$P$P$P$P$Q$P$Q$P$P$P$P$P$P$P$P$P$P$P,T,T,T,T,T,T,T,W,V,'
                dc.b 'U,T,T,U,T,T,T,T,U,W,V,U,T,T,T$T$T$T$U$V$W$U$T$T$T$T$U$T$T$U$V$W'
                dc.b '$T$T$T$T$T$T$T$T$T$T$T$U$T$T$T$T$T$T$T$T$T$T$T',0
                dc.b $C, $FF, $C4
                dc.l dword_EA00+$76
                dc.l $CFFD0
                dc.l dword_E274+2
                dc.l dword_40008+4
                dc.l dword_E274+6
                dc.l $4FFF0
                dc.l dword_E274+6
                dc.l $40000
                dc.l dword_E274+6
                dc.l $4FFF4
                dc.l dword_E274+6
                dc.l $CFFD0
                dc.l dword_EA00+$76
                dc.l $CFFD4
                dc.l dword_E274+2
                dc.l $CFFD4
                dc.l dword_EA00+$76
                dc.l $8FFDC
                dc.l dword_EA00+$80
                dc.l $8FFE0
                dc.l off_E280
                dc.l $8FFE0
                dc.l dword_EA00+$80
                dc.l $4FFF8
                dc.l off_E280+3
                dc.l $4FFE4
                dc.l dword_EA00+$86
                dc.l $FFE8
                dc.l dword_EA00+$8B
                dc.l 8, $E28C, $4FFFC, $E28D, $FFEC, $E28B, $FFEC, $EA8B
                dc.l $FFF4, $E28C, $4FFF0, $EA8F
rom_intro_tile_layout_robotnik_ship_static:      dc.l $A0005         ; DATA XREF: ROM:off_99390↑o
                dc.b $A0
                dcb.b   1,0                    ; align 2
                dc.w $A363
                dc.l $A364A365, $A366AB66, $AB65AB64, $AB63A800, $A367A368
                dc.l $A369A36A, $A36BAB6B, $AB6AAB69, $AB68AB67, $A36CA36D
                dc.l $A36EA36F, $A370AB70, $AB6FAB6E, $AB6DAB6C, $A371A51F
                dc.l $A520A3A4, $A3A5ABA5, $ABA4AD20, $AD1FAB71, $A390A521
                dc.l $A522A3A8, $A3A9ABA9, $ABA8AD22, $AD21AB90
rom_intro_tileset: dc.w $FFFF              ; DATA XREF: sub_F2554+42↓o
                                        ; sub_F2652+30↓o ...
                dc.l $1081C          ; "����������������������\r�����������"
                dc.w $48B0
                dc.b $A0
                dc.b $C1, $83, 4
                dc.l $E30D9480, $B0A1C300, $10047E08, $25108400, $81020039
                dc.l $44188022, $8057A022, $46040180, $24490182, $36128C10
                dc.l $3140A608, $22C413, $216249, $92252F5E, $4100227
                dc.l $C110112C, $66882421, $C4070910, $19028080, $D3260011
                dc.l $18059084, $7AD0A753, $9F581102, $8D204083, $AA502152
                dc.l $E48320E1, $43241112, $82029040, $55024EAA, $A40E14
                dc.l $1141A908, $9F2A0BFA, $540A2080, $D581592B, $627C0B38
                dc.l $AFE1B811, $6086F0DA, $F553A410, $19F2A1CD, $C0302D49
                dc.l $B602EF66, $1EB833AE, $4FCD0281, $AAE4AB36, $AE52103D
                dc.l $315E2D2C, $D833C6B9, $9971E23D, $3C300446, $DB4F61F2
                dc.l $54853895, $69DF0144, $50F4CBD0, $EF4910C7, $593FE5FC
                dc.l $792BEAC4, $8B55A98A, $902A93A6, $89FF249, $102059A0
                dc.l $28C2B40D, $836FBD5C, $A05B81A5, $5F085DB, $B93D67D8
                dc.l $ADE5962F, $D9504344, $5FA02F4, $8DCB5F80, $421420F0
                dc.l $25907D00, $E017C003, $3009101C, $7F000068, $D00336F9
                dc.l $45108402, $49681081, $6EEA713, $830E0EA4, $90791D09
                dc.l $49248F4, $9914574A, $7692680, $26506DB8, $61832048
                dc.l $21F552B, $BE66A340, $2858289F, $4109E024, $578F8311
                dc.l $44A32637, $5E84130A, $EEDD8897, $8A9AB8D8, $1F8EB311
                dc.l $E453920C, $D267D87A, $E111245F, $83B5914, $E4415816
                dc.l $D4196E56, $56695094, $BC1B711, $8D4CF167, $128DEFB5
                dc.l $C6E68DF3, $ADA9DA49, $56C295A5, $94857576, $102CB000
                dc.l $B0C0A000, $C0D20BA0, $B74B34D, $A187C232, $E8020201
                dc.l $6A10A491, $6BA4003, $90C2D20D, $348E625A, $A94094FE
                dc.l $2928A180, $3AFA68A1, $880EBA0B, $A0BBF4F2, $6837ACBA
                dc.l $AA2AAAA6, $922AE9A9, $91121428, $A894963A, $6AA692EE
                dc.l $42E8AA80, $6E336CA9, $C2026BA9, $ADCBE68A, $10A1A8FE
                dc.l $4AEBA30B, $20FB68A3, $BB7473AD, $B5A7FA8A, $ABA4A312
                dc.l $142AB8D0, $7ACB2C2C, $C902B00D, $B7B4D64A, $6BB8D10A
                dc.l $9A57B9CB, $2A4BEDB4, $8F72BB00, $B1E83ECA, $6FB2CCDE
                dc.l $6B6EAFBB, $426BD8C0, $D5964A6D, $A9B5EE4B, $EC2E103B
                dc.l $BC6A2FDD, $404CF1C4, $15430C31, $BA116FDC, $30C30B2B
                dc.l $9C2FB87B, $EE2AEFA7, $F0924B70, $B3EFD2CB, $B2CA288F
                dc.l $BBE74132, $A75C2FBE, $83EAFBAF, $BF3AEBAB, $ACB4F11A
                dc.l $6C72A80D, $752B72CE, $4727CC6A, $C71B6BDC, $6AC58666
                dc.l $7C31C74E, $AFAAB1D2, $1F270DB2, $C1333B7B, $72D02BDB
                dc.l $FCF2AD61, $D30BEA40, $2677ED50, $CD661BDD, $30CE5887
                dc.l $9C2AD273, $C73D72DD, $5B07EC36, $D0307B4D, $74415A07
                dc.l $8EB7E0B5, $5ACDB4E1, $C2422CB5, $B64F5BCC, $78B6544B
                dc.l $1CB9AA79, $DB4D77D6, $75BF8B36, $D997CB8D, $F9E7007B
                dc.l $7CB5C7DB, $449CB1A6, $A66F5C7A, $E20F33CD, $EADD9F7B
                dc.l $2EFBDD79, $DBD39AF, $95DE3C70, $BB6EBB9B, $37EFE7F6
                dc.l $BEF7F004, $9FEDB5DA, $6D332B2D, $E1B3770E, $7BF39647
                dc.l $DFB2F2DF, $16FC37CD, $CF67EFFC, $F60947EC, $70E45567
                dc.l $BBEFC54F, $8F9FB1F8, $1A4F2E3A, $C0D157EE, $7ED2E206
                dc.l $AF7DFB49, $FF9BECFA, $C2AE8EBA, $B0A767BC, $80FEA36B
                dc.l $1DE50647, $C0D8696F, $5EB7139B, $285273F, $65F9EE68
                dc.l $C0732003, $7FE6329B, $194F6D0D, $A118007A, $E18D7F70
                dc.l $F01FFFE8, $2008DF01, $C2129AF0, $84284CA1, $907B20B
                dc.l $50B51000, $BB6886A0, $78C10D18, $36A3190B, $A0A13762
                dc.l $D80C77EC, $821BDE78, $472F7AF8, $F5E0411, $1E1F7C00
                dc.l $37DCF10F, $7834E31D, $EF804737, $98F80067, $44111E56
                dc.l $FCC70378, $D80C6670, $A31BDD68, $C614DD31, $4528BA83
                dc.l $84FF2021, $3CE0F10F, $C0C38D, $6D64E340, $DEF8C609
                dc.l $6190662E, $14D42E78, $1435E30, $635FCCD8, $6120DFC1
                dc.l $8B2C1231, $84208487, $1A15A9C5, $734F18D, $5A14C803
                dc.l $30C982, $486C17CB, $58062FFC, $C88C4E7A, $C31D9F74
                dc.l $8728D198, $C835C2E3, $1A874A3, $290782CA, $49D6D18E
                dc.l $E181D4A9, $F6E5A85D, $394A50B6, $43D50B0D, $72AB783D
                dc.l $AB50C01C, $88AAA845, $2CAEE94A, $5C173CDE, $CC7A012A
                dc.l $6F80EA1B, $2E9C53B, $4D28D36, $2A08302, $C12600BE
                dc.l $61CDAFED, $9252FB62, $611E05B2, $CB5D22CF, $699D14A6
                dc.l $3867484E, $66CCD019, $3374E62E, $9831CD18, $BE2387CE
                dc.l $F8470E3B, $B84F7DD2, $F31F7B8C, $A23D01FA, $4478EC22
                dc.l $9F8F9464, $255FE946, $81D09192, $73646525, $C93929E5
                dc.l $452A5FB9, $22992C2D, $7533605A, $AA52000B, $6632CF66
                dc.l $BBEB1D26, $300980, $5CE0080, $A98C10C, $1A8C24B
                dc.l $636A0533, $54A00A56, $80305AA, $50050BEC, $340A66A0
                dc.l $4011A260, $5A11295, $2448842, $1590AA54, $A40661A9
                dc.l $4478EA04, $8840840A, $480AA51, $8000D88, $50040020
                dc.l $B5AB5325, $425F2240, $84C42466, $233D82A, $5A674004
                dc.l $9CC80AD, $1218415A, $CD5A1711, $BC952D77, $15815CD9
                dc.l $2257BAAE, $C4AC77C0, $3221271, $873B2002, $11853DEC
                dc.l $19028B08, $BA9A21B1, $8F35AC19, $168B87C9, $6D60C66
                dc.l $7D69616B, $BA58CEDE, $41A68F35, $EB05706A, $863090F6
                dc.l $C3C7D69, $6A311B81, $9A1681B4, $44486D6C, $65CAD52A
                dc.l $44C1AC16, $A02A4F75, $5B85ADBE, $D6B755F0, $EB40CC0A
                dc.l $EB5024, $13990885, $4B925B81, $44642212, $15306B15
                dc.l $10F1DCE9, $3EB70883, $8D047613, $1189B226, $C6BB64C5
                dc.l $C377F110, $8B21AD6, $BC8DA541, $60034183, $B907706
                dc.l $17B84320, $E02B5FFA, $C6C1BE33, $B0C01DEE, $ABDF388C
                dc.l $60B2FE05, $B0085E4A, $16024B20, $A77D8982, $4D9C5210
                dc.l $C71656B3, $77F0AC67, $651A8608, $C854BFB6, $9D6C8651
                dc.l $B543364, $380C4375, $2D51CD90, $54DA2A95, $C441F8EE
                dc.l $53AD10D5, $DD3EB5B7, $41F86D8C, $A3308320, $C4B6C637
                dc.l $8E0157D3, $2AD4B7A6, $F8AD5495, $EB56855C, $5620C724
                dc.l $317F4DCC, $6191BBE4, $4C08D6B9, $4F7E0960, $97CC58C2
                dc.l $3E39B18D, $352B6511, $B1E5C822, $C2CB8EA5, $2C8421EC
                dc.l $59BA82F6, $B39A3DED, $69CD0CDA, $D7BA16B6, $A9152E7A
                dc.l $74F39598, $7C250066, $D044285C, $AA679726, $6A7C905
                dc.l $7424787A, $DD2A14FA, $BB55286F, $6C155D04, $462BDABB
                dc.l $542DEF56, $254D84F2, $B2350E11, $606B62D2, $5A5FF5CE
                dc.l $7706FB95, $6BA86790, $18B7EED7, $AD678843, $5C531D80
                dc.l $FFC6E1C8, $BA497204, $B6DC65C8, $42B6C211, $8437CF1
                dc.l $6081C8F6, $7AB1BFBE, $834B2B3C, $6C61E7F4, $C1538F6
                dc.l $4DC360D3, $2A103BC3, $3705EA4F, $839A61A3, $4640A838
                dc.l $452A4FB5, $5D851860, $BBC69BD6, $6D5A77EC, $5B208337
                dc.l $D6B08E80, $7335A18A, $75AB82BA, $99783772, $A763D6C1
                dc.l $5AA7C982, $456E94E9, $6A58EA32, $3613554E, $6C221283
                dc.l $12EDFA1, $E08B2DF8, $632FF0E5, $3B307CB2, $EE857865
                dc.l $CD10DF97, $C6B7A6F1, $4D0C86D3, $CC593583, $56CE3119
                dc.l $88470030, $F2920F57, $E415F248, $88FA1209, $8144D7E5
                dc.l $2D6F69CB, $633AF32A
                dc.l $CCBC082D, $176ACE2B, $EDD54A6B, $D5E7930E, $5B0381
                dc.l $D64AA395, $6811072, $1CEC0A6A, $A6DF41AF, $3178FA08
                dc.l $A22E0211, $50DDEA20, $AF504A0B, $E00F722, $22008CD5
                dc.l $AF61C5FE, $E5C546C0, $B2673743, $1CEEF0D2, $B5D7340C
                dc.l $11A6389A, $378E61A0, $7258C31D, $AE824BCD, $508464F3
                dc.l $3DD91178, $71E0531B, $E36CBB99, $DB484DCC, $566F4A83
                dc.l $20DCB4C6, $3B25F54E, $858BD208, $45A225DC, $ED8B7321
                dc.l $1000EA46, $A2F3CF05, $80BD2130, $FA826702, $2A68F44
                dc.l $C1B91B87, $ECB69EBA, $AF07F8EA, $F3E5887, $1F76BF8A
                dc.l $8D836053, $2DD88537, $FCE16788, $38EFDB7E, $7C04AD8
                dc.l $B2673E33, $5D23A09F, $E64320A5, $168FE7E, $A42FFD3B
                dc.l $EC429D8, $1F48CC01, $B0FDED27, $C226DF17, $8226C82
                dc.l $88982322, $10E247BF, $E8C7BFFE, $8808D6FD, $E7078061
                dc.l $D13F7F58, $23041102, $41402604, $9208DE20, $80DD0001
                dc.l $9048D52E, $49A56DD, $3178EACE, $C0850311, $ED4B46B
                dc.l $60AA5403, $3365BA98, $5113C644, $9A526542, $9009A448
                dc.l $8E023102, $40902811, $8830, $B54480A8, $A54B9A2E
                dc.l $11E1C488, $5115CF54, $3C7FEAAC, $8851974E, $3D2033E9
                dc.l $E19849D7, $51554175, $428D2A75, $6A544C2B, $31BDC48A
                dc.l $732B57AE, $3667B6CC, $4A8652A, $98009C8E, $1D0913E3
                dc.l $DA4C9800, $7584EB16, $5147BA73, $D9DACD99, $29A7D6BD
                dc.l $88006905, $841326A2, $44635FB6, $34DC12AC, $CDC63411
                dc.l $B404A428, $25324D2E, $91A512A8, $A860A645, $9332D54
                dc.l $A429742A, $848A3CEE, $42948A88, $264541E8, $6522F521
                dc.l $5EC65019, $FCEE15D9, $F9E42297, $8926CB04, $8B9326E3
                dc.l $C638C7A6, $1A8B0026, $2453013, $95358809, $956A4CB8
                dc.l $106143A4, $753234D, $465513D5, $14C969A6, $F203111
                dc.l $C148A451, $264A1196, $648AF48F, $D9AE57FF, $6EDDD9F3
                dc.l $EF0EFFFD, $F8FF1DD3, $C833F12C, $D1483414, $30834803
                dc.l $DC30D312, $23CD38B6, $184D5845, $F6D54C22, $8DD50D36
                dc.l $6435D292, $26984003, $4006A984, $481B344D, $C4830921
                dc.l $EDC4C388, $13EDEC71, $8C33ED30, $B30D314D, $DCC1CB12
                dc.l $D0DCC107, $2F3CEED1, $E00B7F8, $D20400CC, $1011A233
                dc.l $4602404E, $88003C19, $616363A5, $A4DC7200, $72E54C
                dc.l $33190699, $735CAAF2, $96486F09, $D4C98588, $2872D897
                dc.l $85A9125D, $26AAA0E2, $925B8B31, $659708B, $65429C94
                dc.l $344004, $117C3AE1, $8E4CD430, $31D237B, $70844833
                dc.l $E245C047, $79FFF052, $5E138546, $820413D9, $11F2015D
                dc.l $947C7051, $101FEDF4, $1446478D, $141511C9, $ACF4043F
                dc.l $3871B26A, $37942483, $533649E0, $D4482736, $141D32D
                dc.l $B902B00C, $392D31E3, $4BAEB7EC, $F12B7FB4, $909F33
                dc.l $40F0070B, $10B7F091, $2B3FCF50, $C03FFF, $C483CD3E
                dc.l $771003CD, $4210E2D7, $D20C4FE, $B5882E7F, $D26575B
                dc.l $5C92990D, $581BEE29, $E59F0010, $2024004E, $F042EF3A
                dc.l $7BDC8B1F, $31DEB1, $2FCBDC, $E104137D, $3063302F
                dc.l $B7384104, $324F10D1, $4224F68, $98CA1329, $A9C2494A
                dc.l $1F259627, $140AA4, $9C597F41, $96584C1E, $D7641302
                dc.l $B0B4D400, $343305D1, $4136B4CC, $860D1FFB, $ED71C72F
                dc.l $FCE98C9F, $7EFAECC2, $CC3FB7D1, $12411299, $60935E26
                dc.l $44248211, $3F4D6782, $2A5BD8B0, $D54876B5, $76D37461
                dc.l $4D03E2D1, $73C919C4, $659E63DE, $4465852D, $91098073
                dc.l $2DA1921C, $B87CF8, $76DC74FD, $159F0670, $7D40012A
                dc.l $9904A144, $379924D1, $A5D9864, $87514E8D, $BC647522
                dc.l $84D30517, $266F2537, $53E41F63, $5979BC11, $AC7DC9B
                dc.l $6A6BA18A, $40382D67, $A2ECB11, $8B403777, $D4010037
                dc.l $77E8D1CB, $7E6234F2, $C2B50048, $303B01C7, $EC01C402
                dc.l $FC3931E4, $1D4480C3, $5F034E10, $B0035EC, $34383C1D
                dc.l $2D75730C, $4DDD48A9, $C85691A0, $F291281A, $78F44A08
                dc.l $8F47228F, $5BE42D75, $545218E5, $71542E3A, $45C0963C
                dc.l $B721220F, $12883442, $4C20B42E, $430D3D98, $1CF30F09
                dc.l $982C13C1, $88DCA009, $13BB4006, $FC988184, $6E40C309
                dc.l $BFBA973B, $72D50D04, $EE89317B, $A193D920, $331C81A4
                dc.l $624B1F11, $4C263421, $98C26025, $4B98D006, $61A09325
                dc.l $447C2838, $3081864A, $B1A1BF, $60234B37, $29599D2E
                dc.l $47931E2C, $318A688, $333A0A1, $1F3403, $7A2E6006
                dc.l $2DDC18D, $65EC2202, $FEC863B, $AE16816C, $A8078A4B
                dc.l $932211B0, $B11289E1, $E46A8878, $20E21AB1, $44F83DF0
                dc.l $26D0BB89, $9E6C18A1, $7CEA411, $C6A86E9, $8A710700
                dc.l $A8B10A29, $E946835C, $32C694D8, $846777B0, $C21DEC50
                dc.l $505F084, $14006002, $33987187, $5DF0E28B, $5BA10A23
                dc.l $F7B29244, $74652BDD, $401C3696, $68C9492A, $F281C111
                dc.l $4E712E87, $801802A0, $196C08E2, $EAF6C08B, $6654E10C
                dc.l $FC614615, $AC600635, $16D28EDD, $204517F8, $808D3A58
                dc.l $A3198920, $217B0A1, $9665851, $15856924, $31A3B235
                dc.l $4846728B, $94BC2433, $A9B1442C, $7A116B47, $6A90E926
                dc.l $E9456E44, $E381CD10, $4237B841, $8D0F30A3, $194478C1
                dc.l $3A92101, $3320F209, $FCD98310, $AC98C20, $94930838
                dc.l $21041178, $42087758, $A10CF7B4, $E73F3042, $8819F8F3
                dc.l $EFE0468, $2608D14F, $15B96325, $F7C40A35, $3C80136A
                dc.l $4017E44, $A00022A8, $E1A77252, $831A1168, $42379A40
                dc.l $D0A7483, $1A4D2002, $35A2D181, $8C0A8104, $F4C294E
                dc.l $C268CE78, $40A3012F, $90410700, $308F1F90, $103288
                dc.l $309A021, $8F0884A0, $921A086, $8283083, $1FFC831E
                dc.l $22582A09, $22E0540A, $F829622F, $85463784, $400F6890
                dc.l $231A2D68, $823F9AD0, $122FC80, $1C10BDC3, $FDCF18F
                dc.l $19F0670E, $D7BA963B, $DAEAD6B6, $7A20AE1E, $8825323
                dc.l $4081BB42, $35AA19CD, $E8128910, $D2885D14, $101A3A0C
                dc.l $4DE00580, $E740318, $688215, $F8A0BA42, $2A39A51
                dc.l $6A4C942C, $7985FC34, $A390CDA8, $6437C002, $81960420
                dc.l $1E2D9140, $800A000, $13C80302, $AD38832C, $3880883B
                dc.l $886103C8, $28821828, $D00B1184, $8008B72D, $EA6E49D0
                dc.l $5A6B682, $A9CD10AE, $1D8ADA8C, $844A109, $CDB00305
                dc.l $B6810C01, $98410B88, $308516B0, $22DD966A, $D18BDDB0
                dc.l $432A3AA4, $892A80C8, $23596844, $D354415E, $8C9C973B
                dc.l $5AD346E2, $5AB1126D, $8131368, $44043D93, $69DF2D2E
                dc.l $B1250CA8, $632BA0A7, $8030F6B7, $1AFFED06, $15020C4F
                dc.l $24BA01B, $D5788D2A, $A82001C4, $6E1051E, $95803C26
                dc.l $6BC69694, $C2B456B0, $8302AE50, $87545CA1, $C195483
                dc.l $56EE6B62, $FC3E30AA, $77340586, $F5008052, $DC410DA5
                dc.l $B0831632, $41E3BD64, $A1C427DE, $7132A389, $9D2C264B
                dc.l $1E50CDED, $452D4A04, $EE84742B, $88E331FC, $B672B517
                dc.l $8EB11154, $B2F09E4E, $D11253C8, $C1B47370, $8102CEE0
                dc.l $2779C41, $E6DFDC3
                dc.l $97DD91DB, $8B823AA, $11882A9B, $DBCCE6BF, $76515CF0
                dc.l $1B8B945B, $E283B602, $A1ADE100, $405B7FD5, $673EBBE3
                dc.l $B378E6F3, $9EF9BCC0, $35B78408, $BC9A97E5, $2EEC9800
                dc.l $D0E402A0, $F5434B4E, $E00E0008, $C00F7BBE, $873BC8F1
                dc.l $3F747A, $E6DFDAC, $A369A280, $9674D9B4, $67F88302
                dc.l $EEF08710, $6CB12575, $8652A9A5, $545A0004, $80042D11
                dc.l $A979BD, $EB5E031B, $A61000, $104CA186, $CB9DDAB4
                dc.l $66004001, $A26B0A33, $64B00CD4, $E90A86CF, $206C11E7
                dc.l $3383D51D, $4C8FBFD8, $83FD5BA, $25100280, $30C6A86B
                dc.l $4CF32ADC, $1122C09F, $8E00E11, $DC6B0433, $70F709EE
                dc.l $D00017C8, $BB014B15, $811F6400, $57193C55, $CCEE8880
                dc.l $1C9CDA00, $3940B501, $3E802A01, $5C00D500, $6C941A00
                dc.l $8818F4D8, $CD2400DC, $F126D190, $2722368E, $138F2322
                dc.l $87EED06, $526458C, $242DD848, $54A08036, $B4108426
                dc.l $5C9602D5, $B0831D5A, $700A35E8, $11A5750, $851AA061
                dc.l $8702D441, $17A5080, $1A0A0006, $A017000A, $442F0028
                dc.l $850C, $300145A, $6809283A, $9BE8EC00, $201C4D30
                dc.l $CCC20B01, $8A7F9043, $1151E8B4, $2242E18E, $70248215
                dc.l $1EA04022, $38B1E644, $3002AA70, $8F182202, $E1D7BF34
                dc.l $1EB1CB8, $7B477192, $77F865C7, $6A0F346C, $BCA6DE12
                dc.l $3BD0E40C, $4D07C029, $C0D09202, $C001D5A9, $6BC9B25B
                dc.l $72059A58, $B9250758, $FC01A0F0, $F8C89B16, $F40000BD
                dc.l $2222F02, $C803E007, $2688FC3D, $EE11F97A, $473E0217
                dc.l $88FD094C, $6F00D0A3, $3EF400C8, $CE583CDF, $12DF03C0
                dc.l $F0A0803A, $2898EEF4, $A42FFDE8, $411FFAB1, $7F9EBA9D
                dc.l $1FFBE62E, $2E00CD4D, $7B59541B, $DE26A4C7, $3DE83BAF
                dc.l $F9C5671E, $97A7BC, $E43FDF92, $C6B744F1, $87A749F6
                dc.l $A5F4718E, $831CE422, $7F60C999, $717268A4, $1C002BAF
                dc.l $46155EAE, $4A0A00C4, $9A1D3B2D, $4EA95103, $ED0C0028
                dc.l $D0EA2C54, $A0070028, $360241E, $80020AC0, $1505000
                dc.l $9C2A90D1, $4A010000, $BA212249, $4DBC970, $4D1201F2
                dc.l $41A110A8, $7FE41445, $71573394, $BB708958, $79A09088
                dc.l $53042289, $185120CA, $88481344, $81889804, $D4442500
                dc.l $E4E1175, $5B8A282A, $A2462AB9, $76EB868D, $A4D8B119
                dc.l $49AA11EB, $90E499B2, $A63A0228, $10110044, $B1664882
                dc.l $BA4212CA, $A98CA536, $23070AA, $63813315, $DD881E3
                dc.l $110C6235, $50108B00, $80F80708, $C4F7E021, $3E711840
                dc.l $40B8823, $4C06F018, $31C9C58D, $1A80404, $C08A1D92
                dc.l $56AAB01E, $E911A446, $8E1A31FE, $AD086A6E, $46871D15
                dc.l $763478D6, $F06A0567, $EE902CE5, $5AEC29C5, $7F330F2E
                dc.l $1C1840DF, $8C7A33DE, $A54B72EE, $DBB86DD5, $964D0BE0
                dc.l $ACDDB1E4, $104102B, $416C05B1, $16000810, $F14FF387
                dc.l $19005EC8, $A0202042, $8411E75F, $FC701F81, $10008400
                dc.l $2D006C, $71F0A, $5801472F, $A59CD160, $3177F4C1
                dc.l $A13B6F0, $A2CD5810, $8815827E, $44D02281, $821C8E3
                dc.l $5F88F3CC, $40CF0B22, $F8278308, $F08910C1, $8A21DCD0
                dc.l $620877C4, $21020B67, $E0D8C231, $3CDE52C6, $3D669C61
                dc.l $8B1D771C, $691C49E7, $91941E49, $EB810040, $7B21C617
                dc.l $C07C02D8, $474100FA, $8D40927F, $A005A859, $81002C90
                dc.l $E0820D3E, $18E18415, $5E986179, $6EBE495E, $2626542
                dc.l $520274DA, $4967267A, $E2A9679F, $7EFE0968, $A082FEA9
                dc.l $899E9A5C, $91C9A1E0, $C949129D, $E80900, $9E8F0E4A
                dc.l $69A59656, $5A8A9EA5, $DC91C9A6, $5A78DACD, $1D5A7CA5
                dc.l $C54900A0, $32E7A5AA, $AE2A68A1, $89229AC9, $2975745A
                dc.l $472B9BA2, $428DA8DD, $431AA34, $11744344, $8C4E7543
                dc.l $4D378D10, $D101008D, $50F30400, $8000B67, $B463316A
                dc.l $67A3AFD6, $818AACA8, $624B122A, $A801B0A1, $B4E296C7
                dc.l $28001928, $198E791E, $B803C0BA, $EE04E04E, $BCEEC64B
                dc.l $6FBDF6DE, $2B0EBD5C, $4ACA6A9F, $14F4E94E, $67AEE34
                dc.l $70C099C4, $1B8E12F1, $8E50873B, $23DC2183, $38344230
                dc.l $31007310, $386EC6E4, $2D096704, $4AB2DB2E, $BBF0BEEB
                dc.l $EEBC4A7A, $A02EC9F1, $2279877E, $FA897BEF, $BD2CBBEC
                dc.l $B1B40BCF, $E18EC411, $4F0CF186, $11842B2E, $C6E06A2C
                dc.l $EE026A34, $C2CD2D76, $60B14D71, $FD5CF306, $3DD15C23
                dc.l $4B13111C, $410C0514, $5C23413C, $DD1C11C1, $B1D5C43
                dc.l $8D04445C, $D10011F5, $18D78D31, $C6359034, $490D3023
                dc.l $5637D156, $8B279FFD, $EECD77DF, $7EFB9969, $A29C1EAA
                dc.l $452697D4, $D14829B5, $76F377A2, $7D9EA2E9, $AC9ADC81
                dc.l $AE1801C, $7E12B700, $68F12D36, $D090D4CD, $B74D103D
                dc.l $5623A835, $D202E8E1, $2022549, $40035D33, $E9C929
                dc.l $84C00050, $42422676, $A91849F, $A4D769ED, $A47F8A45
                dc.l $ED9D7BF2, $FD3B798E, $42DAF8AA, $AE1EAAE7, $2978D00A
                dc.l $C8E4A85E, $81056A7A, $7C6BEA9B, $4B068032, $F8EE64E2
                dc.l $49BC85AE, $9B892A07, $EB998A27, $86A6D2A7, $AB7F063E
                dc.l $F9AB5818, $8E07208A, $A37687A9, $5888F5AD, $E409B063
                dc.l $E68980CA, $DC31AF98, $29305FF1, $3A41BC5E, $3007B170
                dc.l $C65E611, $D9BAC487, $4005C68B, $810EDBE0, $D1A1807
                dc.l $77401002, $E2B80381, $EE110392, $C8215C40, $F3400943
                dc.l $90891310, $E8142B04, $401DB8F7, $3B8E4D40, $49E72089
                dc.l $74E5041, $39B44B1C, $7180D709, $40B0AE1B, $40206742
                dc.l $74C738E2, $771C, $318A4A04, $80388408, $80279264
                dc.l $8A00A822, $52E8BA, $196277E, $864294A2, $1445882B
                dc.l $20CE0988, $BC2391A, $110477F8, $210812B8, $7025FF0
                dc.l $77748E0, $1C220887, $3BFEE10E, $2478C00F, $E448C413
                dc.l $FC810E4D, $1CC11D49, $D0C43DC2, $918D54DC, $810C8940
                dc.l $C51DEC60, $854D801, $2CA86803, $5812F1B9, $674CF6E
                dc.l $72038258, $2A421251, $41831AA3, $C2C609E0, $788F3D78
                dc.l $E0486DB8, $C71908E2, $F73F881, $2F17283, $1FE5B813
                dc.l $22B4811A, $BDCB0422, $D2970A4C, $A802135F, $41C5578C
                dc.l $5AC2674, $231A22EA, $86106E20, $8F6ECC27, $4BB1201
                dc.l $5884504, $2234E299, $88584433, $B0D10D6D, $90126EE4
                dc.l $F95C2AEB, $C00AB95C, $E10E5CC8, $CE15BEA5, $8043B865
                dc.l $1BF200DD, $37A0D484, $26F41358, $1F80C7B2, $A2F104AB
                dc.l $50E30CD8, $A04611EE, $80CE6DDC, $A11BD068, $C4329AF1
                dc.l $396E3401, $100528C0, $E8481216, $92045063, $A781330
                dc.l $C4C20BB1, $ECE1A41E, $49A95CF6, $20962BB0, $F4222429
                dc.l $80681480, $989C0200, $A688E185, $3210D30C, $3202621
                dc.l $88996747, $CB096B7, $D4E1A406, $88CB01EA, $E991B224
                dc.l $7326811, $4B920070, $875D90E4, $165A005D, $1D32C280
                dc.l $53741500, $CA101500, $18B0A9F1, $90049554, $954B196A
                dc.l $6A87AE5A, $E10E6578, $10CBE0A9, $9CECF081, $24A73869
                dc.l $1F6BAA9, $939A7573, $2C1D0B19, $5F752D34, $AAB1116C
                dc.l $84E31BE3, $38073ADE
                dc.l $C30B1E78, $811DF478, $E3BF8D1, $1E67C082, $7EA508E
                dc.l $3C1C121D, $97586423, $1F19C93F, $51574, $200A2A7A
                dc.l $C1C9667C, $3294DD0B, $29001A60, $4AB98807, $AAA6425
                dc.l $585E1984, $58CE521E, $1DB8870B, $C2D1027F, $C48B9708
                dc.l $AB5738C4, $494C3D1D, $5315C95C, $E6575231, $CE6EA021
                dc.l $9AD3ACE6, $35B3B9CD, $6E7E931A, $E1CCAE49, $CC894E75
                dc.l $CA8D1BED, $B46A5C81, $C10C53DC, $610B67DD, $146ACAAA
                dc.l $4FB7F1F3, $A6CE8C6, $3796DA04, $230C9408, $53D6842
                dc.l $89C55087, $42B41B12, $A5A84531, $A008DBA, $F3A3A601
                dc.l $A09B1830, $967A96F4, $185C3085, $4951AA52, $969EC1A5
                dc.l $A5E0C349, $197085B2, $44E72D37, $CD290310, $C35300F0
                dc.l $21840C5, $2900A061, $53BEBA25, $C57259EA, $76F80A55
                dc.l $1EDB502C, $7B4D252B, $8E01003B, $5861AF47, $6203006E
                dc.l $41CF92C4, $95AF65C8, $8802069B, $D601A295, $19CA98E7
                dc.l $91F05A00, $3B288401, $67880871, $32628A88, $14E00E19
                dc.l $19AC160A, $9BAAE60D, $EA796648, $94192A77, $E746DC39
                dc.l $9CA8C0C4, $B276818C, $71DA4117, $88C8D51A, $50C18D3B
                dc.l $FCA11B4B, $7803053A, $700479D0, $F10AC288, $4034CE10
                dc.l $8D1010A1, $E0D9040, $13F4D080, $225C2122, $D6B8034C
                dc.l $1B006592, $6C03C9B7, $BD86584A, $2A2DBED1, $D9CE7846
                dc.l $859E6DED, $45CBFD2, $99809C2, $BEEE006, $6F9CE00E
                dc.l $6110811D, $CC80876B, $B8811C96, $90820790, $A0893810
                dc.l $2192B498, $762BBAD0, $8D6C7002, $1460E904, $E8464912
                dc.l $C038301, $1D61864C, $16086D5, $60F5AD58, $15CF1DC4
                dc.l $232B2BAB, $51DE9C32, $94A1EAAC, $893BE7DB, $D6798686
                dc.l $AD97B18B, $46B8ED0E, $42B08318, $8E710717, $88201A2E
                dc.l $C8193510, $F6F09D04, $F42B4D28, $94555281, $88AD30A2
                dc.l $1BCD1867, $10C63B0F, $6E46E305, $5EA34610, $88008D67
                dc.l $2C02AD0, $E002377A, $1006334, $C06E188E, $16ACA563
                dc.l $4F92A871, $534B85E7, $49EF8C1A, $6F89545A, $BBA01B56
                dc.l $A3BCA095, $C243BEBC, $F8C02DD5, $50702D54, $E1081D39
                dc.l $1928A0, $91205841, $234D83C2, $1B8B1E4, $334E0A2
                dc.l $72809CE, $49325600, $C4450145, $2E00174E, $9AE2639F
                dc.l $118C5D9, $6B714E7A, $8622DB81, $A5500500, $9CC5E8A8
                dc.l $6A4D4A78, $7A93F3A0, $2A738EA, $EDCF86DF, $21A9CF2
                dc.l $66F8BEB9, $AA14752E, $45195061, $794414E0, $867FF9D6
                dc.l $2C452F3, $B38AA501, $621C57F1, $82577A09, $8A858206
                dc.l $ACE00113, $A8C17BCD, $A1E123B8, $C791FA99, $7AE035AA
                dc.l $4EC6CB44, $FAE401, $811D2C1D, $30B47C1, $4162FE2
                dc.l $23EC60F1, $62BE3B4A, $B0B03C8E, $E00F1098, $FE866420
                dc.l $16C7E77E, $5CDF0BDF, $5DD7587, $D9BFCBF6, $57E5D8F6
                dc.l $A3D50892, $34A275D0, $68DDD0C2, $4892733D, $EA5C764A
                dc.l $8F9E22C1, $2A71B9F3, $4D8CDA5B, $A900710, $20712
                dc.l $24980940, $A6840A17, $326CE8F0, $21C48405, $124C854
                dc.l $3122C68C, $F3525D4, $64269347, $5421014D, $2C697262
                dc.l $28A1A57, $AE3405D2, $8C9A9166, $5091A429, $90E4C99C
                dc.l $1323208C, $E42E61AA, $9F995279, $E8E8A963, $2485A994
                dc.l $2AE498D0, $6526536A, $A2AA0124, $9564D59B, $3AB7E68C
                dc.l $10214004, $77EE3C88, $2D6BF62C, $5AB123D4, $CAF03042
                dc.l $6844970, $18881A0, $B5645877, $79CD8A2B, $7B42AC38
                dc.l $3962CFC5, $107B0382, $BB113100, $BCB53B17, $805DAE92
                dc.l $27E31518, $3667E400, $20044A80, $320C2B8, $CDEE4ED8
                dc.l $D2CF044, $8817222, $2F16B859, $60E4C915, $555A6469
                dc.l $1BA3D352, $553455D1, $D2A80AAA, $6E4416F1, $E946CDD8
                dc.l $BD668D84, $11E1D04D, $58840E47, $A2859076, $AB418420
                dc.l $751A0859, $C20740B5, $2BB00070, $BB030C40, $835BD0D0
                dc.l $5F0325B0, $809A8177, $61E3099, $F436FE8E, $1DAB64D2
                dc.l $8DAA7723, $D404E7C4, $3DDD3871, $CE1FD4BC, $63873B12
                dc.l $DCE14713, $479C6147, $22761073, $862AFC34, $A1491BCD
                dc.l $74934937, $D749308, $35007483, $48890060, $D38D4022
                dc.l $ED40000, $5BCE719, $674021, $901DAC08, $74871AE7
                dc.l $15700790, $F965544A, $7FBDF586, $4913A934, $D24D13DD
                dc.l $1807CD3D, $40DEF147, $38269C21, $560757BA, $D3041D4E
                dc.l $1A114426, $8874630C, $22883452, $8D938D70, $4344138D
                dc.l $34300109, $2C4A40C2, $7A413421, $5037EB01, $B01E1703
                dc.l $1DD32700, $7CC57E3, $7CA6DC01, $452977F4, $798716E7
                dc.l $E597DB6E, $BD0102DC, $5D5CD5E1, $1E0077D4, $711E18A5
                dc.l $7C078202, $550030DE, $2900EC11, $688DA8F2, $240A9E7
                dc.l $892A901E, $37D17E3, $8DAC9EA7, $C0AC579C, $7C0AC00
                dc.l $EC4A19B0, $3F1F499, $3BC4EA95, $16B26589, $23436233
                dc.l $8C30830C, $3C45101B, $4502CD76, $D1451065, $A0503A0A
                dc.l $85A39050, $99B89301, $6F890107, $2D060084, $40ED4442
                dc.l $6244246F, $5AF80780, $1688541A, $2C000158, $E681B1CC
                dc.l $8A2501B4, $C506F0EC, $40FAE23B, $D041081D, $A450B693
                dc.l $B128594A, $2535A0E7, $6B00546C, $5745DB26, $A471C294
                dc.l $ADC455B6, $2C9D14B2, $BB0F11A9, $9B16BDD9, $6B936499
                dc.l $78951059, $20F924B3, $50410155, $14489224, $548A14F1
                dc.l $22021C49, $38010B56, $41E9095, $2CB26B89, $3ED0C33
                dc.l $AC2B02BB, $71F6C70, $12E4EB, $560064B5, $E58E3885
                dc.l $25068258, $70B9334E, $6A89D935, $4E6B8F45, $6DD2C323
                dc.l $234C1BC9, $253BA48A, $26AAA882, $492A6536, $820833CD
                dc.l $10010035, $1494280D, $5D7A047, $C4A9DCD1, $784D1902
                dc.l $1D708CE3, $7A1E80E9, $1B52A10, $AB40A50A, $A4004113
                dc.l $BB36D0C5, $3717C9F, $DC19D96D, $37266522, $F2C51DDD
                dc.l $BCF3873B, $EFDC21D6, $83E11021, $C6198964, $420D3A9A
                dc.l $2C894427, $D434804D, $275677D3, $4810E8A1, $D8228B32
                dc.l $2500A8D, $6780B123, $1B0A5C91, $28A31E97, $1E912675
                dc.l $AB924ADE, $AA53B31E, $90F19163, $2528E458, $63871E44
                dc.l $5C038615, $88AC01CC, $1D830D2, $CC016D76, $73409CAC
                dc.l $52B09E15, $EE74B96A, $B0CA3DEC, $38002CE, $E09E5360
                dc.l $EE5202F9, $95D4BA92, $AFB0142D, $6C6509C0, $C44502C
                dc.l $80CD4020, $608960B5, $54F29908, $B84C2CE2, $124B06CA
                dc.l $928EB48C, $40044D93, $8108BC32, $2CAE244C, $22DBDB58
                dc.l $26EC2603, $DA42E02, $18101A08, $4B72C385, $9CEE6EAA
                dc.l $3A2D414, $42BAA324, $84899970, $A2137566, $B75418B1
                dc.l $4C480CE2, $8BD8234, $AE01A669, $D082800C, $B17812AF
                dc.l $8C202F5E, $9B016246, $909A19B4, $263562C4, $57C41212
                dc.l $B7DB1451, $75F67212, $8B98B40D, $C051E316, $E859861D
                dc.l $D0738C5A, $D5414F98, $3401530, $750A336C, $6E50CF23
                dc.l $489E0422, $8081DC07, $12A41352, $1153A737, $3C6E434A
                dc.l $77A00211, $8C608724, $60E21A67, $E80411BA, $810D6A84
                dc.l $A00908E8, $4610D6D3, $6169D41, $20750864, $8DCC008A
                dc.l $1F01C981, $93295D1D
                dc.l $55D73645, $E1C83C00, $E842296E, $D40C0578, $A61BCC74
                dc.l $5CADAEE0, $1E5560EE, $E98AA55, $1211669B, $BA51317C
                dc.l $657AA34E, $5CF6B2B2, $F8442C9E, $288B08D2, $19C33082
                dc.l $532732DC, $8BD29CB6, $B435BA71, $6DED04D9, $C21242C2
                dc.l $84846B5C, $FC5487DD, $44108232, $79852BFA, $CADA59DE
                dc.l $2296004C, $861E9C, $6110DB66, $B00444E2, $22971492
                dc.l $1D9D148D, $D631A10E, $5DA0C631, $AE908D06, $F4A11B6D
                dc.l $20691F08, $41521301, $C00A5780, $5101EC60, $815CC1
                dc.l $9149ACE1, $10EDD84B, $1375C30E, $70C08435, $A0718054
                dc.l $42E30C76, $BAC61D52, $590038EC, $EF0A00B0, $C3193CA3
                dc.l $A9AD8005, $A16341A7, $3ADFD92E, $9771ABAB, $9E95642
                dc.l $52A0100C, $A8CE2009, $810446CB, $2A449CBE, $EC84FC14
                dc.l $4A3A090A, $D1AD8825, $1C101087, $40231082, $B96EE56F
                dc.l $221404E, $88E05702, $584D207E, $7DE05F57, $580207C
                dc.l $87004450, $6C379831, $10C50260, $17BBBA85, $62EFB087
                dc.l $F3006955, $77D84538, $80B007B1, $50201675, $25465908
                dc.l $70B4C58A, $50004B8, $C008890, $3CC30E04, $B002992D
                dc.l $9CF057, $7F100408, $3A1806F, $12004E0, $2E360414
                dc.l $88AD5788, $E034AF04, $418D1110, $AC04DE19, $8167414B
                dc.l $B082C563, $DBB0185C, $50E06F, $408C773, $83A09720
                dc.l $78C07664, $A1C0D1C4, $2B96A36D, $D12CB693, $4C0376C5
                dc.l $8D3EE0A9, $19BE9DD8, $712D0304, $C7468002, $41F8C05E
                dc.l $857003EB, $3649A341, $58C2327A, $4184631C, $A30F0876
                dc.l $D2119CC4, $26E39C00, $BB12B62E, $59840DE, $830812C
                dc.l $E160425D, $97505710, $BB831CCB, $100B3D4E, $FC0E1A2C
                dc.l $C31FF3E0, $33DC61, $3B667497, $19BB6006, $33966153
                dc.l $81306055, $39FECE32, $F8B00B00, $E818720C, $B8C5A900
                dc.l $708C212F, $63177738, $B2660180, $63C80984, $CA441E08
                dc.l $3B09C13, $2140B00, $4FE8F213, $C2211027, $1C9700F1
                dc.l $60826B61, $EC5A26D8, $8B002B42, $CF920080, $FC9D9
                dc.l $49757E58, $9C0190E7, $570A84CF, $269C440, $10A01341
                dc.l $FFB9CFCD, $F8733764, $CC04667C, $B8C94458, $68E718C
                dc.l $CBE99E9, $4416EE86, $872EADE9, $4D73BAD3, $785C529A
                dc.l $386D266C, $90040142, $DBC52E74, $1CE95D4C, $BA11CC00
                dc.l $351E9971, $B6E3483, $1BCCD0F4, $AD3DADEB, $5DF3DAC2
                dc.l $62B2B3EA, $1A0068F4, $70633D0D, $D8C67910, $C08D5ED4
                dc.l $773D6A62, $91881E66, $E73A0F64, $D87AAE76, $A0B93267
                dc.l $6C008011, $DD00C4B6, $BBFD6D00, $D0D944DC, $36919EC6
                dc.l $CD523C0D, $A46DE706, $C015EFD9, $678198E9, $CEF6D673
                dc.l $76C518E7, $252DE395, $DCE0C592, $9A010D4C, $AF67DA91
                dc.l $34113748, $E22464E0, $3BE1F866, $B89EB9D1, $E7B6599B
                dc.l $D09211DA, $BB1DFE4A, $6E376249, $627AA593, $409E473B
                dc.l $831ADF2C, $2B5C853, $FEE99587, $BAE5C763, $79BE4F52
                dc.l $6F314DBA, $D736BF39, $CE39DD57, $BF52E303, $44000223
                dc.l $82F10E7A, $60831864, $C10633C4, $DB0D46A0, $76E94657
                dc.l $25339CA0, $CA650403, $EAC47012, $2378C18D, $A5F302EB
                dc.l $5D5FFA32, $308D8DB0, $3763EC4E, $323B3790, $1ED96E2C
                dc.l $A319CBE0, $C62D9A71, $CB8EBC4, $B68BFDAB, $77CAB5A
                dc.l $7A008108, $A455AF3B, $D05B57C0, $53A02CE4, $284B38D8
                dc.l $EB84B22C, $5E2C4217, $B6A21FF, $EC84FC0, $1FEE48FA
                dc.l $FDCC10B, $26C8760F, $382686E7, $77C10B28, $EF81081B
                dc.l $125990, $2C16CC8A, $651DC010, $B070020, $63DF065E
                dc.l $20B50740, $68F5ABFB, $D8FEB6F7, $2C93DEE, $53E9770A
                dc.l $74E31A81, $77528991, $1F8126F5, $B7094D10, $6C1348C0
                dc.l $B667029, $D59B9DBE, $64217892, $E036C0AF, $D08C27D
                dc.l $878B9E21, $1CB701E4, $1F7FF987, $C013F35B, $CDFCEB17
                dc.l $C2739B00, $7F5A7420, $811A07E, $1028708B, $5E809FD6
                dc.l $3FBF0640, $7A09A170, $ADD7100A, $DDA25DA3, $7A0A1C3
                dc.l $87101B02, $69486022, $80201381, $8015271, $8118C13
                dc.l $82900020, $42020500, $31224C0C, $A1124084, $932E2DB6
                dc.l $4001380, $C5880FBB, $356CC00D, $1A8006C7, $8035D4E9
                dc.l $270387, $CB1C1E53, $CA1400B3, $A5CC6EED, $C1090018
                dc.l $3660060, $2DE30580, $D72D3E00, $6EDD5906, $6C0F9F5B
                dc.l $B0F6DCE2, $25146280, $240D1F7C, $4B00E041, $224C916A
                dc.l $FC6BF020, $CC87BA51, $FE3EF8D7, $AEEE3F7F, $DFFFD4B
                dc.l $BC1800BC, $86901E03, $C027F981, $649C411C, $7E73F808
                dc.l $DD7A31, $30418AF0, $A681CB2F, $DDF3556, $CC38F1E5
                dc.l $D7901A52, $4E4CF52D, $5DB9A2E5, $36A86017, $4001BD75
                dc.l $FD02164C, $D8306200, $AC07FF83, $D47876DD, $CB98357B
                dc.l $6B059F4, $A3021D00, $D4ABD190, $7477D400, $54B7462E
                dc.l $99755C78, $B12797A7, $CA3EE2B2, $5D0DDD25, $6BE88DDF
                dc.l $CE770EBD, $35ECD0CB, $615188CB, $64D2D037, $3035404E
                dc.l $7E0E1DD5, $5E57BB34, $98492E99, $64A2CA2E, $BCEC8208
                dc.l $37AA24E3, $C83BD9B0, $92893BFC, $34C3CC3F, $F838D2C0
                dc.l $61EFA8A2, $62861166, $82012230, $32E18E3B, $EDB4A218
                dc.l $370B76E5, $130099B0, $D2902E9A, $8C54B2E, $AC3CA049
                dc.l $33BA3443, $E436AC20, $B2952EFE, $34B2CC56, $2B6ED2A2
                dc.l $23303AE9, $CC8C8D28, $D6588E60, $3E541800, $E28D390
                dc.l $36AAFCA4, $62986CE6, $E80F37CC, $B4B34C2A, $992CA34A
                dc.l $84AAB0C2, $C33AC60, $984933CA, $A8924A9B, $1135E0E3
                dc.l $4F871ABA, $93333B71, $B253A2A8, $ECA4CD4E, $AD34C480
                dc.l $7E648243, $28679C36, $D4D9809C, $F9A3693B, $F801E08D
                dc.l $649B35A4, $E9A6ACB6, $EA6A8E01, $C0D2503E, $80C8E613
                dc.l $2F8F884, $49AE0934, $922B26DD, $E0834D23, $C162E30D
                dc.l $89DDB0A3, $93ED1D0, $4384975F, $BAFA0F3A, $EFB4E3CF
                dc.l $B5DDF843, $5833FD54, $DB4E3FDE, $F8132CA9, $EDE0F3CE
                dc.l $B1E676E3, $8EB9DC04, $FB0E37CD, $988B4DBC, $EFCC2BAF
                dc.l $AFEFCC88, $8F37C39A, $1B0405A4, $76DBCDBB, $EF0CBC4C
                dc.l $C1EFA082, $B0620373, $52ED3BAC, $BCE3CC3B, $4C84F3C4
                dc.l $3B83D103, $103A546, $DC102FA5, $821CDF98, $CD949A40
                dc.l $26886089, $48378E24, $C47237ED, $BCFC0F37, $2D2FE38D
                dc.l $37DD2042, $8E37EC64, $4B843B03, $FF434404, $EA32DC4D
                dc.l $37C87CD3, $D37BA9C, $CBB43B8E, $30FD4ED4, $BA40CDF4
                dc.l $3F547F93, $75D6DE5C, $7D58375A, $33FD8D07, $4C3FE104
                dc.l $D300D083, $F6034144, $50AB62B5, $36143700, $3B023077
                dc.l $9BEF68C3, $8A37FDA8, $E24C3F7A, $BF938832, $ADF48388
                dc.l $2A2537A2, $8C36CEFC, $838DDEED, $3483CECA, $BCA8C88A
                dc.l $26116AA2, $3222FDCC, $E80EB439, $3ABECC2A, $6063C3CB
                dc.l $CA8475A3, $983ADF1C, $A68D6272, $1EA64C2A, $DD78A348
                dc.l $2ADE54CB, $4CC98A21, $72EC3F33, $AAD64D23, $C870B560
                dc.l $DE7BF7FD, $77E08317, $7E78E28B, $37FE382B, $914FDE4D
                dc.l $E579629E, $89E65976, $3E23E80B, $8A4EFA37, $A623F279
                dc.l $3B9FFFA3, $8E6AB1FF
                dc.l $C3482A87, $D959BB3B, $8DE4EE8F, $3BBCFFE3, $BB62C1FF
                dc.l $337CF139, $421EDFFC, $6B88835, $CF70887B, $87E218E7
                dc.l $38C8498E, $7296D31E, $F760E4BD, $F499A73D, $E22BDDE9
                dc.l $CE97BEF5, $390E7EFE, $68463B0E, $E38D7480, $ED73F6FB
                dc.l $47C9FCF1, $8EFD794E, $78C4335E, $7B90D70D, $E5710372
                dc.l $B9201C3B, $7681B876, $30637138, $7B5C2BF0, $673DEC5D
                dc.l $2E739BAB, $20F8DAD3, $D6C8C8E, $42A68B90, $33DAD1A0
                dc.l $66A8634F, $DED0C6D1, $62E78FD9, $D5EE76B9, $F361FEF6
                dc.l $73C77C0, $1080C7D3, $5B0DFD76, $43EAE5B0, $153B4CA0
                dc.l $23A2D740, $56101182, $D94362F7, $3CB744F6, $34F189BC
                dc.l $886226A6, $58450FFA, $E3758459, $86EC6867, $3BDCE96E
                dc.l $8CBFEBDF, $FF64D826, $2A34A400, $11A04826, $160001A
                dc.l $B4890656, $68C82488, $5008C, $A00A6000, $40158CE0
                dc.l $100210C0, $C363184, $19089000, $3B980110, $A430C32C
                dc.l $FA04B48, $104197AE, $D4251488, $60845912, $800CB004
                dc.l $82118E80, $41081, $C363902, $2B5D094D, $50208195
                dc.l $200011, $2472048A, $10426ED8, $4C036B3, $49008720
                dc.l $E192E56C, $8021AA2, $80023884, $2E977488, $270B2CE
                dc.l $591219D, $B79C8819, $F2504E33, $90011480, $30C319FA
                dc.l $49062040, $C29FFD24, $210A040, $867B02C0, $8409808
                dc.l $1990B0CE, $23441400, $E050012, $80000A71, $3AE4A200
                dc.l $F8A644E2, $769374DA, $C421EE8C, $C83C5F05, $A6724C01
                dc.l $1C0E98C1, $38BC3003, $9AFAA01C, $3518833B, $1C300777
                dc.l $F8C001E3, $A8823B00, $E0041F38, $219B3558, $D5381AE2
                dc.l $8029F883, $EFA8C1, $F8C3083, $2BD4A0A6, $E3288717
                dc.l $AC308319, $10601C33, $25933B34, $A5290334, $A4940630
                dc.l $6B2901D0, $4D2894D2, $106A082, $3260287, $86D41508
                dc.l $9A6A8069, $A0C15768, $E855AF74, $E3EB4E4C, $B3A0BF36
                dc.l $A0AF7EFD, $2B620DEB, $90BA41E4, $AF81E5EB, $5F8FD657
                dc.l $C6F6952A, $86ED6B37, $1AB0D9C3, $42A31B89, $5EC6571
                dc.l $82D8CE7A, $16B49CD5, $EB62214B, $DACA7656, $B39BDDEC
                dc.l $6A01DB5A, $BE7616B4, $A00DAD67, $25CBDA88, $CC96B2BC
                dc.l $556D657B, $B91DFE6, $36B1C00D, $2E617DAB, $59C5E236
                dc.l $B39FD56D, $98943B5B, $C20A16B3, $C2A56E74, $A12B58E2
                dc.l $66F6B993, $DDAE626D, $CBD886E8, $B6B4B15D, $6D7AB5AB
                dc.l $DCE386B7, $B9B21D6E, $76CF1B5D, $D3C257B8, $A81DEF75
                dc.l $1FC25EE9, $616BBF3, $E52C708F, $665FF92E, $F727FAFD
                dc.l $6C6CDD9B, $DAEA3E84, $BBBAC52D, $7D95FBE0, $4EB95C0
                dc.l $E4B53071, $CD1BDAE3, $FA77BFEC, $41AF8033, $3CDF1CA1
                dc.l $57B6B985, $B089879B, $5CD3EED6, $B10B9AB0, $7FA70B5F
                dc.l $9BBB84D, $8850042A, $10818950, $A042158A, $F8002A32
                dc.l $11891720, $23119430, $32223241, $4646062, $7B9978F2
                dc.l $2972F1E4, $55A4E2C9, $777A7284, $10118208, $35421E19
                dc.l $C00436E4, $81849C91, $11D840, $4320281, $140E081
                dc.l $1BF140C4, $2D90F081, $CDCE118, $2F48C21D, $6E11E73D
                dc.l $2C030808, $60465BB4, $D1960420, $A221593A, $1CCA0080
                dc.l $894303C0, $D1767308, $8C1A9289, $541C3A11, $9A480520
                dc.l $961CE544, $CF0D1171, $BB0BA233, $512B1861, $E2D19356
                dc.l $2720E636, $B753235A, $D20EA927, $44527D27, $18759AD1
                dc.l $71FB74DC, $3481895A, $254215BD, $5EB2A6B3, $D46B0020
                dc.l $20D53C0A, $B5AB975C, $6A1EABF3, $D0B55A27, $AB1D326D
                dc.l $B9B1E7B0, $3BC11103, $A40280AB, $34A3DB4D, $A0060398
                dc.l $400D7030, $801C3E51, $90B111B1, $886E8BA5, $DBCC800F
                dc.l $9CE243A8, $402C0500, $4CD8C702, $F6B0843B, $508809CB
                dc.l $B8C53182, $708C5B2C, $A3194CD8, $130274F2, $13184364
                dc.l $1F001C0, $2EE8094, $4591C22, $F6DE052C, $F23D967E
                dc.l $33831700, $E7051F08, $BE076634, $20E1C058, $F84E1C0E
                dc.l $F8409C, $E213C70A, $B662A9, $A9C03B22, $F66E48BE
                dc.l $6111807E, $F3E20300, $E7033D08, $CE0C209C, $5C9D0C3F
                dc.l $ECCB61B1, $3B7C7C, $E622EF76, $C96F0EA6, $D83B02
                dc.l $F1C8F73F, $48D06F85, $2BC2104, $DF091390, $BE7296E2
                dc.l $24E25F49, $4ABCEF7D, $CE3EDA9, $4D42B1F7, $332290EF
                dc.l $60C8A3DF, $E2FCFA45, $EE7D7463, $279DE56C, $DA8243AE
                dc.l $20AB5DB0, $610F0CD8, $C5319E01, $80B613C3, $296D61D5
                dc.l $3FE4616F, $221021DF, $DC13BBE, $93B277B1, $93BDE160
                dc.l $32405D01, $7080D12F, $A0AEBBB0, $C554D22E, $94D4AF9E
                dc.l $F49493C, $DBDD1EF9, $F658FD18, $C1C8FA3E, $9EC1F53B
                dc.l $1003087A, $FFB4FC6, $EEF7B2BB, $4AF40D29, $7D434EFF
                dc.l $E8E6DB5A, $A3120200, $A6318180, $4A6702D3, $114A4426
                dc.l $14B10B27, $AF620FA7, $934A1F7A, $718D3DF4, $A20FC7D0
                dc.l $C3326670, $875FA86E, $1E731082, $970820FF, $C568739B
                dc.l $87CEFF92, $A19FA6E9, $579F4E00, $49A42953, $A6449914
                dc.l $ED428669, $D51E5E88, $6EEDE9D3, $EBDA9E5E, $7D8EE959
                dc.l $36E3CEAF, $6EFFE6CD, $11F24FDE, $70222FF, $1204084
                dc.l $800442D, $5B22CA04, $492655, $46242, $902955C1, $81050F26
                dc.l $5CD81011, $B73DB7B8, $6DDB63E5, $18B78C1B, $3B7E0C39
                dc.l $B2E4C994, $2B5FBA44, $147366CD, $9B9A72EE, $EC49D020
                dc.l $C2440BED, $2043D4CC, $CED15E4A, $8F3170CA, $D1234891
                dc.l $244DFE43, $A9922580, $BE7E0128, $EA8B2011, $A8C18232
                dc.l $87C94A2, $A6204DB8, $3405DAC4, $2711024B, $77902130
                dc.l $75A757E6, $3BDD3A7F, $5E71E6F3, $8B5DDB00, $899D12F
                dc.l $E50B9400, $82BCF01B, $E42FEDDA, $B6FBE60D, $1E44508
                dc.l $96576F03, $FDE57AB, $564DAA30, $A552954A, $51249F9F
                dc.l $122D5A93, $991AD3B, $B9189DB9, $93719B76, $CFDDBBDD
                dc.l $51E3D94E, $C77DBFE4, $7D9BF723, $445E0914, $FE2A00D4
                dc.l $37957C00, $12EACBC3, $5F9F447D, $44F5D1F8, $85855F98
                dc.l $CE81706, $7E35E117, $10C2FD45, $1C22C621, $A71C73CE
                dc.l $19149359, $6329528A, $2E887097, $11787A78, $275E3773
                dc.l $FCD08D79, $E8CD4303, $7BFFB807, $5F7DF4F5, $755F5FF9
                dc.l $CDB85F7F, $FF055860, $5F04F675, $605F09F6, $B52083C3
                dc.l $11076172, $CB3547D0, $279864C2, $A4418940, $8989169A
                dc.l $20A2881A, $546AA286, $22B82012, $88087C48, $30C30FD2
                dc.l $CC430F7A, $FF7CB0A2, $3CEFF915, $DF7CF5C9, $8008D72
                dc.l $DA381C8E, $7D09B8A3, $8E00F808, $900008, $39A46D50
                dc.l $F455401D, $7D5D7147, $A187F645, $A8A08F42, $5A9BA391
                dc.l $521A2918, $8BF66585, $1D001470, $87A20068, $8A695F97
                dc.l $365AA9A9, $4CCA28, $AAA79A6A, $805F07F8, $7505A105
                dc.l $9C518615, $9E2A4A6B, $19883A0A, $2BA4764C, $2AE8A497
                dc.l $16B0AA6D, $5654215C, $B1930EEB, $17A9003C, $1B2C83C5
                dc.l $6578015, $D2FE452D, $ABB731D0, $C000D28, $C30B34DA
                dc.l $E8020C00, $BAACC20A, $34DBA822, $6E03CB78, $2B1C377D
                dc.l $81DB1737, $AABCBBCC, $2ADCE8D2, $AE32AA00, $BC8C2AAB
                dc.l $A8B24DBF
                dc.l $BB30B08B, $2EBA00C0, $D33ACD0, $CBB0BD90, $32034D5F
                dc.l $AB580C00, $2F7E99DB, $57C600A8, $DB972A1D, $63DCD7C6
                dc.l $1E73ECD7, $C7DBDAC6, $8DB70CE8, $2B1C0F8, $FEABCACC
                dc.l $AAF41B30, $C0AB30A0, $CBA00B0, $6B93C136, $25BC8ABD
                dc.l $CCD0C6C0, $2AE60ACC, $4B03FDF6, $2B3B8CB, $28E32DC0
                dc.l $16036CEE, $CEC000AC, $4A2F04AB, $C28AC261, $ABB24BD8
                dc.l $AB10CC0B, $33BAB80C, $4DD5D0C0, $1CF2902E, $371C3300
                dc.l $33370C30, $BF04C7DC, $CD32F0DA, $B0D371B, $33303000
                dc.l $30DBD4C0, $36467F1B, $AF5F0D54, $9C37D34B, $3FAD2E34
                dc.l $80039331, $2C0CF402, $B2364B93, $D0BBFAA, $8002C0BF
                dc.l $A000C32F, $28B0800B, $8BB90C58, $CCCDEBBA, $9C3CE432
                dc.l $1023DE57, $330AC00E, $AE36B034, $BC4CC7F6, $27F2EC4
                dc.l $772B40EF, $32826E53, $7AE1C02F, $6E2EDD1F, $3C380B8
                dc.l $A034A04A, $33CE43AC, $4B330CDF, $9E79BDD2, $C3B27203
                dc.l $F1D2FE2D, $E0946A43, $2FD2B629, $D34A5FB0, $D3D600BD
                dc.l $CAA83CFC, $CAB531E0, $57FB87CB, $F68FBAB, $9F5F1830
                dc.l $BCE43500, $180904C0, $FFFA323C, $FBDDA601, $10C8E4B
                dc.l $FA5289FA, $6400157D, $410C0010, $80024DDC, $64275E39
                dc.l $85578C26, $109B0844, $26212008, $49001, $99008002
                dc.l $30240012, $453C142, $C807011A, $44C4E10, $910A4CC4
                dc.l $4884C42, $85260492, $85446021, $15A548C4, $12338185
                dc.l $E9080411, $98C04626, $BA918946, $24A21199, $A80422B8
                dc.l $A8092C28, $A21BD940, $45226E53, $4100EC10, $8D7B3A23
                dc.l $26EA83C4, $BEB4A214, $F2292281, $12A11500, $60031008
                dc.l $4023E0, $B0A333F4, $51557A0, $4D020070, $7307CE0
                dc.l $E66D883, $46E7185, $1790C000, $B608420D, $D9B0853D
                dc.l $AC62F8D, $D08214B1, $518A6E60, $82889DC0, $4625CCF2
                dc.l $A0447402, $8B5AE906, $36BAE14A, $44588C86, $A8B0C58E
                dc.l $4875C6FA, $97B8, $FC13366A, $13984CF6, $65797DD9
                dc.l $455FBA81, $B4062CC1, $9DF6282, $3B8AD90D, $F934A01B
                dc.l $A5D3CA1D, $10E09F5D, $DC911879, $400397A, $C94D6F3E
                dc.l $934167BC, $E00677C8, $410F82D0, $20A91861, $9BD82C2
                dc.l $81006085, $3271210C, $65D8171A, $D6E68E08, $D0827C14
                dc.l $D1C31F06, $518A9920, $A21191A8, $442626A2, $9458EA86
                dc.l $5912910D, $2A22221B, $ADD86217, $1F044631, $92D18C7E
                dc.l $49631A79, $F4921DB9, $314F9D90, $23005AA1, $9F99051
                dc.l $3ED8D866, $23FA201F, $4C00128D, $83FC0B26, $3BE8970A
                dc.l $4AB1834D, $BA895610, $444420, $208798AC, $A04EFA92
                dc.l $B023160, $F8880CB, $1E00B18C, $3D549301, $10C1C5DD
                dc.l $F8F08705, $DC8117B4, $6000339A, $313C96FD, $85007EE1
                dc.l $8B4AFAF2, $1B6AF005, $AD7F295D, $5FA8A415, $A145115
                dc.l $1FC86026, $3E900288, $461119E, $4244A2EE, $9088ECF8
                dc.l $353BBDF8, $AB6708CB, $D055DCA1, $19D890C0, $2E7ED188
                dc.l $20E40511, $D490C048, $90305922, $34A11144, $40402308
                dc.l $11014474, $3608A045, $4115E4A, $800E4A2, $11D86000
                dc.l $1E0E513D, $66086F19, $E834657, $BB010026, $448E08F1
                dc.l $2242C6FE, $3440DAF8, $673E6D54, $80721041, $894C6862
                dc.l $17A148C5, $29AC930B, $4FD5E1B9, $77B0C31D, $B8435DF0
                dc.l $5CB73BDC, $C82A0B78, $B10B79F4, $E31BFF88, $475ED6D4
                dc.l $813505E1, $34440C2, $4A225043, $1150A086, $2B71C97A
                dc.l $CB085A6C, $400200DD, $686D039A, $C00C66F4, $B7AB00A0
                dc.l $4637E6D5, $87D18B, $1A8F8354, $470DE417, $7C38B82F
                dc.l $35EC0B2E, $3D6A6100, $F130B, $E0032C20, $B0613E00
                dc.l $E1005905, $C02EEE00, $8C17F061, $FC02002, $2F200280
                dc.l $66FC9765, $B4F00B31, $84F49B95, $2C682509, $8AA66D59
                dc.l $D600055B, $65417BB1, $A1180D0, $8095208D, $1A4C581E
                dc.l $E4E2C58D, $797D0BCA, $D5B7070, $2038607A, $1E9C0F6
                dc.l $82F29397, $E92D952C, $FAD2C41, $EB82D43A, $6021F5F8
                dc.l $51C204C0, $31FCD2E6, $60FA45CA, $6B16AB35, $9803444
                dc.l $10E218B0, $C0333220, $E14A64D8, $F121D820, $847FB141
                dc.l $84F71022, $8881642, $10A04108, $213CA109, $89A6002B
                dc.l $F7D8C41, $1301D05A, $E9734ADE, $2CD67BFA, $E5D3778B
                dc.l $B35FD6FC, $6636971A, $EF936A, $797E147, $DC8217
                dc.l $E6F2D41E, $EEB6875C, $620F83, $C1043E00, $21457C34
                dc.l $422B28A0, $62269A10, $4539881, $108DBC43, $34F6E129
                dc.l $2138FB0E, $1FD84733, $B6D11A57, $7E401E9E, $FAC676EF
                dc.l $F08F6DB8, $F205FCA8, $F6B49F1D, $6DC8DEE2, $E149080
                dc.l $32CC0082, $2010041E, $30A97530, $F7003C5A, $C39A0FE6
                dc.l $62C62D8A, $F7BE06F9, $2511F5F1, $A96004DE, $4183EF1A
                dc.l $26C40942, $4BEF201, $7A80A20C, $87018475, $4E7A873D
                dc.l $A082E27E, $D5B8C5F7, $70D25D24, $71004A1, $CF1D5241
                dc.l $723D10E8, $E22EB9B8, $7CEEA08B, $FC962112, $4A000021
                dc.l $E65A18AD, $E012AC95, $7AD6A8C0, $8603F8, $F1000680
                dc.l $C3190C00, $86339CC1, $E7630C3, $D0CF0087, $A31BC053
                dc.l $D45DBAA2, $CC000757, $90A56AF, $F6CBD5A1, $E5F33B18
                dc.l $E0007638, $C301CC60, $87B223DD, $C07103B, $18A60B07
                dc.l $334C97BA, $704FBADB, $CFCE7341, $61BD2F58, $3740DE5F
                dc.l $35AAA18F, $A56B032, $C3A5960E, $2DB83BCB, $2F7DFF8B
                dc.l $AB487529, $30F0BDED, $7080D51D, $844E7430, $C0C10E7C
                dc.l $57BACFCD, $7006B39B, $1EE07C8, $ED2E5AE, $C8EC781E
                dc.l $66F8FB, $AB60F5F8, $4BF9B1E8, $58C73CB4, $CEE073B1
                dc.l $DBE1ED3E, $B7FDD297, $AEF6A5A3, $7EEA633F, $FDF0E1F0
                dc.l $F64D355E, $E75E7F3A, $F86E80, $4DDD81F4, $967FBE01
                dc.l $6C7F009F, $3E0F306, $607AEEB7, $9F74E16C, $BD2FCCEF
                dc.l $CBF5AF7E, $A9A13B1F, $C4ACFFE, $D2ABBF74, $C8FF9EF0
                dc.l $B6377BD2, $CDAEF4EC, $6C4AF9A3, $223FFFF9, $4EFED503
                dc.l $E48C193B, $60EE1838, $8C0CE01, $336700C0, $163C08E
                dc.l $100142B, $5ABC5811, $E1C8C00, $E4CDC08, $26E4198D
                dc.l $204A8C, $78302441, $81700C9C, $163C70C, $18002F27
                dc.l $72BC89B3, $A4CD9C3C, $2B1A38E0, $91A2C899, $170F149D
                dc.l $68D4A242, $333C19C, $39738068, $CFA9000E, $26E57895
                dc.l $23C98A46, $15964C78, $33ABD68D, $141BB6AC, $4A95A754
                dc.l $8A0F39AE, $A58850A8, $D03B15CD, $C0DD9936, $28DA8A76
                dc.l $2ABE3DE8, $B2245DA7, $1E0F3E25, $C8B030D3, $98697DFE
                dc.l $B46874A7, $5D8B676D, $CEF46826, $A5C4851A, $1F9EA409
                dc.l $8001832A, $15490363, $C6856281, $62A10100, $53FD9A67
                dc.l $6A0055B8, $70A952E5, $356A8AC0, $6233C059, $CC76F02A
                dc.l $CC8A33C3, $5DC035B3, $D7BF0124, $9F3A7B75, $B16255A0
                dc.l $D8FEBD1C, $14AABE, $9B3BBFB8, $7D7B6BD5, $BFB733E3
                dc.l $FDBDB5E8, $C6E08BBF, $2E00A577, $B102A919, $CB0D85
                dc.l $4131FBC0, $185867C0, $8C75CCE8, $77DF7E5C, $4CE75A7F
                dc.l $BEB1A71A, $A80DA8, $1F8007EE, $7C56AB7, $CDC74501
                dc.l $B851775B, $15D3A156
                dc.l $C07221B2, $369B6B69, $C9070C17, $C565B85A, $71A43163
                dc.l $E1681A72, $78E181C7, $D5060586, $C41D881E, $83AA3153
                dc.l $C30C18D, $6E471D4, $15701F6E, $4AD2481C, $6E015681
                dc.l $E4812A86, $76DE783E, $82175B7F, $3F52F4DB, $73BF0929
                dc.l $9E86A221, $8806DAE, $7957E254, $DEC577DA, $6D030203
                dc.l $457CC585, $A81B032A, $6C8458A, $D44D575B, $684186B6
                dc.l $9E893DC5, $C95A90BB, $71C14001, $769E26E4, $7C2E0E07
                dc.l $296AC115, $C9617EFA, $F5B8DD73, $53696ADF, $80FB3DB8
                dc.l $5C31C635, $6A9B87B7, $A9385C6D, $AB29DA9F, $7D565E79
                dc.l $937882A6, $379EAB14, $89171BAC, $17F5975F, $72A2C5A7
                dc.l $1C9100C6, $C99C83C0, $20D967A2, $BC050AEB, $B1A9C599
                dc.l $230086A6, $86687F79, $F2876468, $F901199F, $A5CDF5A6
                dc.l $AB45A909, $B99B7D48, $1A27A172, $94560705, $8CC79E69
                dc.l $5F73B686, $BB6B45EB, $B1569190, $BF898624, $B016E52A
                dc.l $DA7A15CE, $E76568BD, $45995C6C, $B202EA5F, $77F9B179
                dc.l $5A94009E, $B71F55DE, $95A3145, $69D6CBE5, $98140537
                dc.l $9DAF009A, $98EBAC01, $97975C01, $C9B5BBAD, $BB00BF06
                dc.l $F0AD0BB6, $5685B9CB, $1957A545, $17637471, $6FFEBDCA
                dc.l $13B3091E, $AC1DB48A, $32E8F3BF, $BCE5A665, $4F5F821B
                dc.l $AEC02BD3, $9BDE9754, $73A9F0D5, $FBCE3CD, $3B00FCE3
                dc.l $CD375FF7, $D2CCD7CE, $3C63F63F, $5F7B73CF, $D7EED8C3
                dc.l $CF3FEFD8, $E38F33FF, $7CE30FDE, $CFE4CDCE, $3FFE78F3
                dc.l $FDDDF04, $9EF73BF7, $FCFD8EDF, $EEF87DF8, $DC7FF8F3
                dc.l $CF1F6FFC, $F3CF3D57, $50EE8F15, $7E73B379, $33FE70D3
                dc.l $CC3BA053, $FEC71FFF, $D87147E5, $A947FE4F, $37CBECA2
                dc.l $A33DDB8, $B338E598, $73C34C3B, $CBA49249, $450FF80E
                dc.l $3C45BF03, $F03A45EE, $24439137, $FC50D4C0, $3BCD505E
                dc.l $87DDFF94, $61F73D56, $D86DCF19, $BCECC27D, $26B96492
                dc.l $892ABB6C, $8F0837AA, $24E34FE2, $ED40EE0F, $3394B363
                dc.l $8DDFC314, $C10B3743, $D090092B, $64CCA08B, $26C60CC1
                dc.l $8B5CB0E2, $DCFFB47, $3B12E70F, $64F8C31F, $D850C51B
                dc.l $DAA10855, $58011BAC, $F0461314, $E18C7E50, $F01D8950
                dc.l $462BFA81, $8865A802, $7CAA6044, $7158D1C0, $4C344319
                dc.l $AA48C53F, $B0B18C55, $74E31BD8, $E00522BA, $61401CFE
                dc.l $431D15F1, $6455AD1, $8B8A3800, $23CBE81D, $F0C63C
                dc.l $AF25CF11, $EFC8062B, $32E10E7E, $34C37DF8, $704403FC
                dc.l $F60E5568, $F17CE0CB, $43A1001, $467ED0AE, $1D9A6886
                dc.l $2E9A21C0, $6DB02284, $BCD0853F, $1AB18C65, $F0628B9B
                dc.l $E8A223C0, $184267D0, $4E11A16B, $8432B061, $376C6883
                dc.l $11ED68C6, $17BB3147, $55B04213, $E0D3C41D, $C1D80FDA
                dc.l $B96370FE, $D006E574, $E73765A4, $A21BDE50, $442ABAD6
                dc.l $E66848E, $728800DC, $3F689738, $7B5DED87, $94E3C6D7
                dc.l $FAC18A07, $FC0396B2, $8425E5FA, $21BD7E70, $E296ACA0
                dc.l $5C1F50D1, $8DB3DC2, $74FF7884, $306D3738, $CA3D227D
                dc.l $64CDC3D, $4C790FDB, $FD637595, $A35C3423, $F7877B68
                dc.l $F31EA5BB, $C31FEE00, $CE7B80D3, $9B4A2AA7, $39AB4085
                dc.l $7456A108, $4520023A, $8940852A, $108106F0, $1CC20C88
                dc.l $103C000C, $4F9FF954, $1B45FCF9, $35E1D9AE, $F96BC47
                dc.l $3F5A4139, $3E00EE1E, $7E30C7E9, $EC60077B, $DCE10C65
                dc.l $786815EE, $7186987C, $C3747F38, $7E5C099, $4D71AA2E
                dc.l $75DF2C9D, $3849EA4D, $6B8EF39B, $E09C2648, $C7E952D3
                dc.l $8553A4A6, $8B66EAE4, $39031A50, $61084320, $421172AA
                dc.l $537BDE93, $63398C1, $4E69404F, $22D8930A, $44B8E738
                dc.l $9F0AD5A8, $4A55AA19, $184451ED, $90810844, $E00E3100
                dc.l $DF1DE650, $D4A94E75, $68998C0, $1D3260D6, $3B44E206
                dc.l $E09C8158, $DF5A551C, $4402AB6B, $E56A5ADF, $2AD6AA16
                dc.l $D50659DD, $6A5733D1, $56B7E2F5, $A9718D84, $2532B0D6
                dc.l $BC420AD, $7360EB60, $96BD519, $D0D5AF19, $EC1D66
                dc.l $B05570CE, $61B0452D, $AA56B5DA, $C54C7C76, $29D7D2C
                dc.l $592F7087, $4CA43502, $8E75EC63, $A31AD6B6, $BE16AE83
                dc.l $902B5FEB, $BAD8D946, $B5B07475, $6B6E75FB, $54D402F7
                dc.l $B17A952C, $62296BD9, $19C440B7, $9DC5EC67, $43FBD908
                dc.l $3497B389, $B8C01C54, $B4ED682, $D3B5BA2D, $2E56BD1A
                dc.l $3AD0696, $B99D85EE, $67A73BDB, $7CEE13A0, $FE94A540
                dc.l $FFE9CF7F, $C0439F7E, $FBDA3F96, $4739FCDE, $D7BEFAD5
                dc.l $AF3F6459, $5F58ADB7, $22F2552F, $810F4CDF, $F7DA17BE
                dc.l $FE2FE6, $6C9737CA, $4D52C2C9, $F4C62F28, $E78D6750
                dc.l $CE19FF9C, $EFD7E62B, $4B1017F8, $1EDF0E1, $E7D8F100
                dc.l $5CBAE301, $ECF0860F, $53EC8EAF, $7163175F, $4BA5DF9A
                dc.l $10EBF3D, $370FD70, $DE3BFAF1, $C6E7CA3, $C7152EA0
                dc.l $1E29B737, $DBC9B474, $1F9DDC1D, $EE31396E, $52041C15
                dc.l $814695F3, $C5BCD86C, $831BD068, $8797D901, $39B9FD83
                dc.l $1B85FC9C, $37DCE18F, $6E708317, $91A49D3F, $96D18C6E
                dc.l $F8A317EF, $C09B33EA, $E68F67B0, $A3172DE6, $C72FB8E1
                dc.l $8D3C73B2, $1FF750DF, $3D96F18E, $76D0ED6F, $F578873F
                dc.l $DED6B86B, $9AC108B6, $2383EDEC, $60BBD589, $54752AFD
                dc.l $68E94C87, $3A4EB3CE, $75B0931D, $EDA489EA, $C095C1C0
                dc.l $C263353F, $5B2DBC02, $468F72D4, $ABDCF502, $7706ECDD
                dc.l $A11BEFB0, $C31F7078, $6313F8E, $99EBF39B, $FBFE013F
                dc.l $F915E10F, $ECB89F3F, $88B13F76, $CCC00843, $E0464EC9
                dc.l $50403163, $E726578, $C33BCA30, $42B80BB, $6451842
                dc.l $DCE80D4, $2B5CB608, $77B89C19, $E459869D, $CE40A845
                dc.l $7527439E, $7A863BBC, $C10E19FD, $C2198E50, $64ADF12
                dc.l $C0ECB0AF, $2B6FFCB5, $BA259CC3, $3A4EF837, $86515423
                dc.l $54C39E34, $F807158A, $EA8F7AD8, $93721787, $9CC62967
                dc.l $F2A54AE, $A6F08C1, $8DCE10B, $19F8A01D, $3338F938
                dc.l $C6318275, $F8C0072E, $48C730A6, $E18341B2, $C30739C0
                dc.l $C232A6B1, $C246881, $73E98C1, $EB63183, $714C4307
                dc.l $BD98C124, $7830891D, $30621983, $48C61670, $31854224
                dc.l $A1144BA0, $21628A1, $52C1482, $7293AEF4, $A56D57BB
                dc.l $47632EED, $B57307D7, $EA518353, $42F8C172, $73F402D3
                dc.l $F70EB74B, $F2D1A874, $4733A6C0, $85505683, $19B82B0E
                dc.l $3BE2B88C, $356FEFF0, $BB48FC2E, $56B18B6D, $E8427C12
                dc.l $EE87DFC0, $26E17628, $E875E6E, $4724BDC1, $392F33E3
                dc.l $6FEDC061, $E2F22E61, $B72F7071, $7C979BDB, $1D7DEABC
                dc.l $274E717D, $3FB524F3, $6E7BB79F, $12CD6A47, $A0DC9901
                dc.l $BB552C43, $17BA189F, $2A5621FC, $C98B6F15, $5A1C3EF2
                dc.l $B937F9D7, $894FC1EE, $4DB0F529, $7DFECDB, $B7F4673E
                dc.l $33DA557F, $EA5386F9, $1D08AC9D, $B6F3DE0D, $6624BA1D
                dc.l $DC407FE8, $DCE16234, $77FED12E, $E6FBFABA, $DF8D3817
                dc.l $921BE917, $65FAE30C, $906ECCBA, $35F3C6AC, $59B777DC
                dc.l $BA39F387, $F05BBB77, $EEDA79F3, $E7AF5DB3, $7FEEBC55
                dc.l $7CC72EA2, $BB901737
                dc.l $FAF3C6AD, $DD448400, $56B26CE9, $F2254C07, $E0583EF8
                dc.l $70F40CD, $9B3901FC, $EBC9B367, $4DA03DFD, $5FD87D3
                dc.l $67D0A346, $DB29F3E6, $6062AB76, $CC4C6E53, $D58C9FB2
                dc.l $66137BFE, $7B37D41F, $D7B062C7, $8E4DB8D1, $9BC476DD
                dc.l $DCF9EBC6, $F1E25A7F, $67E1BA7B, $C711ADBB, $85EFBAB9
                dc.l $EDA7B7DB, $B28ACD76, $79F3CBCB, $E3B6667B, $FFAE3C6
                dc.l $8C9B5CBE, $17BDAD9D, $D8CD62BB, $765D49CA, $459BF9F2
                dc.l $C66E3047, $3F60D980, $250396FB, $58A6E3F7, $6DE5BAD7
                dc.l $B6CD04, $B0EC2600, $5EB87BE9, $74B5F2C1, $AF95FF82
                dc.l $F60BCA2F, $A836AECA, $7AF65BD5, $931FAB9E, $DA7AF564
                dc.l $F66CD5B7, $7FDEA23B, $7A47FD9F, $BF675CB3, $87B5C8D5
                dc.l $2B787763, $DD55BE28, $B764DDCC, $7539B2E5, $EBAE5FBB
                dc.l $8511BD91, $E50AB627, $7A620538, $54485EC9, $F58E4512
                dc.l $69E40F82, $75318812, $786FB187, $D62EBBA8, $A2CA32CB
                dc.l $E8A20A33, $BBACC2A1, $861CF2E2, $6186BAE8, $C2CC88BB
                dc.l $30B38C87, $3025F092, $39AAC94, $80E0038, $40491E36
                dc.l $E820400, $21A9030A, $4C98B094, $890005C, $E2C84A64
                dc.l $F8068026, $3EAC344A, $6DBF71B3, $9203BAAC, $D44F2A2B
                dc.l $F193E503, $DC58F900, $46362EC3, $B00FDE4, $A28A6CFF
                dc.l $38034F4D, $ACA0B74A, $46FFF012, $2733CEF4, $D40D7987
                dc.l $71D59C57, $D0F5C4CD, $77CAD8D9, $5C76D079, $5684FC9
                dc.l $D8C95548, $5FF9D795, $447269D4, $957B1AA9, $27576699
                dc.l $BDA39683, $15691411, $821C81A7, $A9A5E041, $BAA28928
                dc.l $5AD8E186, $197EC8AA, $2E192E23, $6285B2EE, $2003FEC
                dc.l $1D09668, $703DE00E, $3BDCFC4A, $D0AF520D, $B995ACC
                dc.l $D8B4923F, $B8BD839B, $3BD03ACB, $D23BD4B6, $84A52A0F
                dc.l $B0A349B6, $DC8CE840, $45DC800B, $9E030C0D, $D7963335
                dc.l $B5851D78, $73DEC7CC, $54FDC0DB, $4C637522, $C8CD37EA
                dc.l $F5F3CE3B, $76CAB589, $78FFEC42, $DE2285BD, $83CD5ADE
                dc.l $B4D3C837, $D61D3B0, $A5FCFD13, $118193F6, $77717F75
                dc.l $358A31C7, $641DC817, $BEFD34D3, $4C3BDFB8, $C51F4AED
                dc.l $C8E56081, $6A55C6CD, $36094BF6, $59490445, $B616416B
                dc.l $E5C70D7B, $CD2C63E9, $A51B8DAA, $9E44FC1D, $B8197AEA
                dc.l $9D271B00, $4CE306C0, $D351B3F4, $F4683095, $F61B4B46
                dc.l $9070053, $C3BDE31A, $50FF29F5, $D3701D8B, $951084A5
                dc.l $7E6A51A3, $FCB2C5D6, $CA08AE0C, $1E3EFCF1, $DB93D2FE
                dc.l $2C6AA957, $6AF10798, $9B6A2DA3, $B4D9858F, $F5DF3FFD
                dc.l $ECE9F1E2, $43A117AC, $2EBC7883, $1037CD70, $93492BDE
                dc.l $2CB38A44, $CAB47291, $32BEF4D3, $5841FE44, $3E7A7F88
                dc.l $9B071E7A, $ABF79735, $EC5BCBCE, $D36F5AD7, $54BB46DE
                dc.l $7C139957, $1B355897, $44CF8A04, $4F81C487, $48F03DB
                dc.l $B8F28F03, $CA50D7CE, $3276B2C3, $4C762819, $F889D19F
                dc.l $24F4CF2B, $1493A538, $738D272E, $3E3F5D95, $CA60F83D
                dc.l $B1C3D5FA, $62F993CC, $73C9FDC3, $4F37C9B0, $E28D3BB9
                dc.l $7CEE8E2A, $AFD885E6, $DDB8B28A, $67786515, $9E924C58
                dc.l $94B69590, $5C66325D, $81D0DCD4, $66298BE0, $4965682B
                dc.l $C9451684, $27F0B885, $2D9C8A8C, $3B52C18B, $6F48C41D
                dc.l $2404D03B, $D0E108C2, $19CE7575, $39CFA386, $D2B185F0
                dc.l $656408E1, $50D7931, $10C08C4C, $20344408, $C8F8221A
                dc.l $1BB9E337, $45DC953F, $8473448B, $8C728EA, $520A57E0
                dc.l $1145AE90, $AD8A54BC, $A24FAAA6, $C5ABE124, $763C79C0
                dc.l $2BEA0246, $3186B127, $AFE0CA19, $7BF28BF1, $702560E5
                dc.l $13CF3EFE, $B1C6389E, $511FFF10, $4FF9CEC8, $8E5538E2
                dc.l $1FDCD845, $23CC87B8, $7D714533, $86BB9879, $B0D19D43
                dc.l $762C68EA, $69C72276, $19F8928, $4D61CBD0, $8A3F9611
                dc.l $1D6EB002, $3213C15F, $48BC810C, $FC65462B, $6CE106FE
                dc.l $36E50C77, $34042DA1, $425C021D, $8737C40D, $8408CC4
                dc.l $58000907, $16200A11, $8834940A, $4232B310, $F6382353
                dc.l $95A1CFD8, $928245A3, $2C936C45, $6926347D, $124DAA69
                dc.l $518BA759, $C99470D2, $8ADA71F3, $2747019F, $3F44A611
                dc.l $E890F024, $FEEB063B, $DCF48F82, $1C4A72FF, $D85C23DE
                dc.l $811066BC, $A342B8F0, $86325481, $C6754CE, $66DD600E
                dc.l $F51237C0, $77F40319, $DFD81DE7, $9C51D06F, $3CC31F9C
                dc.l $73C542F7, $C6B1F2F5, $6419E451, $77AB8C1, $15751C72
                dc.l $9085E48A, $46FFD40F, $6560871D, $BAF8DC36, $34F10D76
                dc.l $2843137B, $49C6E79E, $910B57B8, $2617AF40, $C73774F1
                dc.l $A6E10B4, $247621C9, $A6F8E58F, $3E1ECD6C, $FCBADBEA
                dc.l $2784BAD, $55B3A92F, $29CD328B, $F2CC43E2, $6659B49B
                dc.l $9DD4AAF6, $A97285, $AB4B5D56, $4F6E12D6, $9F8815AC
                dc.l $662D2B53, $1DC0D424, $5EE937FD, $70EB95DE, $BAABB782
                dc.l $97C1EB1, $5BE514D7, $8B5EF043, $6FCEC047, $787A313A
                dc.l $67F4C222, $D33EC86, $78818D66, $608319D8, $78074470
                dc.l $A1377F20, $831D9C90, $E73F76D7, $103B3923, $9DF2BCC8
                dc.l $3B5C7120, $D1B2A521, $1E898E54, $54212F16, $F18319BA
                dc.l $C8043F66, $95899ED8, $F14FE469, $86332A82, $8D4628A6
                dc.l $24BB50CC, $3B34E14E, $55ACA215, $1CADB36, $8642CFC4
                dc.l $D2C71BA, $B3B72, $1DD5CA8, $2F17788A, $E726BE91
                dc.l $119EF247, $1576F987, $2AFC911D, $D5666715, $F8C80E2B
                dc.l $CEFBD5B2, $54AF1FFF, $A489176D, $C7D60754, $8B27497C
                dc.l $805C78B2, $31B14831, $ACE601C0, $51916894, $46018023
                dc.l $68EDAF4D, $D63B149C, $70E3AD94, $7D6B3F16, $519C8880
                dc.l $C524BAE0, $976214E7, $2F3579C7, $22DE6884, $61FD95AF
                dc.l $8A98217, $E29DD889, $2B529865, $9C78779A, $CD2C3B0E
                dc.l $931D17EB, $DC632CE, $AC785909, $5993E673, $1DEAB810
                dc.l $BADCB10E, $55A42213, $26FD313B, $9CB18AC1, $71639513
                dc.l $F3523EA7, $425C7634, $83CA6BE1, $D69CA6DC, $8A553883
                dc.l $192B64C7, $5A4A8C8C, $8CE6E250, $D46D8C74, $1B930AB0
                dc.l $34C622CB, $D8443895, $B1894DE9, $6213ADC0, $782EEEC
                dc.l $159AEE99, $90CF30E4, $2F24F68C, $450D9A51, $142E4976
                dc.l $DC4629F3, $D4D27079, $FB8F5722, $CD2048A3, $A7D116FB
                dc.l $C7F67237, $14422A1A, $3CB0ACAF, $4B1CC012, $6650A91D
                dc.l $2BB9508F, $D4E20097, $B9CC2CF2, $A18C40E0, $B543BE5C
                dc.l $88B84234, $195FDC2B, $C488AC04, $4F378197, $51F8F28C
                dc.l $DC64A41F, $852ACC3A, $310D4A00, $F78401E8, $69007A24
                dc.l $663E8C85, $64BF1EBB, $54A5DD73, $117AB643, $17BB2828
                dc.l $23E224A0, $295872F, $1081D75E, $10810885, $48C62D6A
                dc.l $7AE12A79, $1A6F85EC, $6219E809, $5DE290F1, $8853083
                dc.l $22DDE047, $2C34C28E, $5834A61D, $18FAAD63, $4C12D081
                dc.l $A847A10A, $359923DC, $2BDB5D48, $CE1D8A11, $8BC1D4C4
                dc.l $538D13D4, $118FED86, $2332A189, $5530232F, $1BEA09F4
                dc.l $1E45C8F9, $65D42BFD, $78ACBCBC, $2CA731F7, $A3C41AE1
                dc.l $697EFD5, $B89C8CB, $1B76AA5C, $1F450691, $5C70AE1B
                dc.l $44F76332, $24E92D56
                dc.l $B4A519CC, $680C3720, $4310AD74, $632185BE, $A3A02576
                dc.l $D09E7CE3, $1100F27A, $57C00E59, $1992DD54, $E7419F50
                dc.l $CD7EC800, $C1D2704E, $7D7B4B0A, $F76A42, $10A05B8
                dc.l $BBDCDF9E, $77004061, $25775F49, $DD018077, $C0F71DEF
                dc.l $75874215, $EE5E052A, $20BE0A45, $280015A8, $4004C713
                dc.l $810891AF, $7CDDABA0, $F9CD3BBE, $845B83C, $118A50F9
                dc.l $D1D38006, $4318C20C, $523F0311, $4860EE30, $D97BDFFD
                dc.l $CE77C4E3, $9D0A7C77, $FCDD238F, $78D11760, $F144407C
                dc.l $E5214F85, $2188FEF4, $92A7810C, $8870FA10, $1001F911
                dc.l $58FEF365, $10810CCC, $200411C8, $84F43380, $7DEB47A0
                dc.l $FBDE8F80, $2A3271FD, $4C64A2C8, $E43F3FFA, $D3CF92D8
                dc.l $B7EFD7E, $877D5329, $3F04E1CF, $80F23380, $3C11EAAF
                dc.l $7C19B0A4, $AA38901, $4022A4CA, $14224226, $82190E46
                dc.l $489849E0, $412A4356, $A4024091, $A458A07, $336ADCC8
                dc.l $51A30C5D, $7011488, $D8B1A449, $8DAA52AA, $CAA429C2
                dc.l $485120E, $468A9929, $92419637, $1B668CA0, $32020D22
                dc.l $54AACC28, $5204CA0C, $A0428914, $1DF1B3CA, $8A54E9B
                dc.l $322D52A5, $C0452817, $AD528482, $55E4D5AE, $5A0170BD
                dc.l $48111645, $60B0030, $601600, $B0656C79, $C15AB060
                dc.l $195C5E72, $E92E5B4B, $B6AF5F60, $7EDD0666, $4B71015F
                dc.l $B66B1700, $30C4CEE, $5CBB8AF1, $C242BB2C, $2DACCB94
                dc.l $D7C2E205, $A0EE5E00, $8E3D530C, $4D77705F, $780F00FC
                dc.l $A3F80FDE, $C5D4A64D, $C356DDFA, $41ED7F0F, $66BB7EFD
                dc.l $6F35EEDC, $F05CAFA6, $189CE2EC, $C1F05A03, $48FD6077
                dc.l $ECE71795, $AF3E0E7D, $7073D6C3, $810308EE, $7CF8F2D7
                dc.l $17775F9E, $5C573367, $BB7B375F, $461FF732, $DDB4D4AB
                dc.l $57EF3D5D, $FB76EFBA, $C1CB3F1D, $7EFFF2DE, $B6E5B61A
                dc.l $77A87D47, $9C7FAA09, $875B6BAE, $1588A07F, $CE45E857
                dc.l $5B68A945, $985BCB00, $A39E5E19, $4AA69766, $98951757
                dc.l $677631D0, $987B76B9, $455A5A6C, $85F81903, $2EC2A51E
                dc.l $8932CAD5, $59698301, $6005C65, $B5F51968, $6D1946D6
                dc.l $6CD22D58, $9C830F6E, $75515556, $D1004515, $55283544
                dc.l $11545041, $C495589A, $5600575C, $31590011, $551035C3
                dc.l $10551271, $5496838D, $65550150, $56352551, $3F958925
                dc.l $11690260, $C61355DD, $E9A4154F, $2855C413, $5552D1E7
                dc.l $95460C06, $C3965000, $F16401F3, $1401E63F, $258CF902
                dc.l $9664E7A, $E510980E, $41C3A634, $CCE0E9A7, $9E8E20EA
                dc.l $831941A, $43041248, $10C1AAAB, $66AA29A7, $A0823A2A
                dc.l $A9A6A6CA, $2AABAE72, $3A44ACA1, $8A4A02AD, $358C80AA
                dc.l $5C246F0, $4044F8C, $39C41752, $6CFA8618, $9EFE41C6
                dc.l $833FC51, $86A8FFD8, $536A6F32, $44D05B10, $B7862BEE
                dc.l $B8E4960B, $EEAAF3AC, $2A413DAB, $52F04F41, $15FC03EE
                dc.l $13FF8CE1, $6D6FABBE, $F14F0414, $FCB1AF05, $F81E81AF
                dc.l $BEFFF4DB, $1BC0BD11, $4C5F18F7, $D271AF3D, $F7DE13C4
                dc.l $C2F4D141, $9F3DF4ED, $5BEEC6AC, $2A124804, $18608009
                dc.l $6817CCC, $31B98844, $9241C91E, $63904104, $9AA84A6E
                dc.l $69AB464, $102A88B4, $64322A98, $44228208, $216810CA
                dc.l $CFE4AA82, $4826AA44, $12090688, $E41C4A04, $92488041
                dc.l $22880412, $42082224, $24B3B888, $24A2092A, $89780C72
                dc.l $24464712, $82042124, $A48A043F, $87A04AB8, $4C23A248
                dc.l $2246DFCA, $52AA57E3, $FCF3CF88, $482043B1, $AB768D93
                dc.l $BA4D1FCD, $F6CF3589, $2A430629, $89EAE9AD, $29E18CF6
                dc.l $CF9AA832, $900C4087, $306BD522, $609E90CD, $AB265293
                dc.l $CF7B0FDD, $B906AAE0, $EC78AC6B, $537B6B28, $AAA0BE77
                dc.l $E732787A, $34D29E62, $FEA9999F, $429E9206, $B383AA4A
                dc.l $207B4F9D, $C99C9912, $71AB2619, $8990AA08, $BC7A8AB4
                dc.l $D1981221, $C49C76A7, $9252F0A0, $726A78DB, $2961CF6A
                dc.l $EC4DCF5E, $FD9C4488, $80E54A07, $6129C4AD, $5D8B3E3B
                dc.l $FAF41391, $92E922A0, $6E374B9A, $CC0F55FD, $45100109
                dc.l $C84085A6, $29647CAA, $8052A66, $D7A62821, $85280D84
                dc.l $524A12B1, $B508140E, $130C8CA0, $61BF833, $1398617F
                dc.l $7C9609B, $CA500633, $6CB00A65, $80921596, $57395588
                dc.l $B00A6688, $A109AD10, $431496D0, $A34FC20, $AB1458BE
                dc.l $BDC9F087, $400C620C, $E1978881, $CC4E8848, $4E2FE6A
                dc.l $76C4243A, $D1770A6C, $A2139108, $BFA62542, $8A5334C3
                dc.l $19646887, $5B0D2484, $3E8CA11D, $B6780732, $9EE10E31
                dc.l $BC4319D5, $7807166E, $6F6F7660, $A31CE748, $C736EE10
                dc.l $6788985D, $1DF73847, $F861028C, $3FE3A320, $EDB8AA83
                dc.l $684F8F83, $DCA3EF34, $90C7BDA9, $D1536C9C, $C11D3E35
                dc.l $873BCC41, $928FAC62, $D7B817BD, $4EF68E55, $19E9DFDE
                dc.l $3C49CA19, $2CEF7E9C, $2C25AF6E, $85C72B8E, $5295D1BB
                dc.l $95E80009, $3D58AE92, $55357BE3, $CF6C79CB, $55F1B091
                dc.l $BBE425A8, $FC484B61, $E139499, $38E42B8D, $398392CD
                dc.l $64641A08, $C14C3020, $1498420, $5D5049A, $2806F1B3
                dc.l $4008E267, $19E0E608, $541081A7, $212268D7, $54D5377F
                dc.l $8681BD85, $40127BCB, $E68036, $82D9914C, $43EC340
                dc.l $2434C0B6, $C88A06F, $9D93A608, $EA190151, $88420632
                dc.l $D0800644, $E54E17EE, $8D74598B, $C0DE8456, $CFFC05C2
                dc.l $6F8B53C5, $8482002, $E2B13311, $10A5993B, $67453B19
                dc.l $44625442, $33011142, $203AB6C9, $C06D12A0, $D60C1248
                dc.l $2D11304D, $29E0A41, $26CE37A7, $DA796A6D, $396D5A20
                dc.l $72978119, $6C8A0C99, $90C095DC, $160A4A09, $81699FAA
                dc.l $1D96644A, $839A3815, $75A1B8D2, $53E7A454, $A584C080
                dc.l $9B9A810C, $EA47044A, $5DA9695D, $D56926AC, $B4D2A432
                dc.l $C56D39C3, $92FAC80A, $95AEDA6F, $6D8EC292, $CFAE9481
                dc.l $501C4DAE, $7372E095, $DA4414AA, $90756857, $625AFBAC
                dc.l $1782C29E, $50B057A2, $8A608B20, $81015221, $754DAB82
                dc.l $15C41082, $130696B0, $618AA004, $4C904296, $24108636
                dc.l $6D20041F, $7B42D242, $497091D0, $AC183400, $25338881
                dc.l $B58F3583, $77188D9, $C3854013, $27CCE10C, $851B43E2
                dc.l $CAD06847, $8B200E8D, $9B451922, $6D68B6CD, $5F73A738
                dc.l $3B9C894E, $862298AE, $132B878A, $4888217F, $A8D06E12
                dc.l $7D28384D, $88378BA9, $F3D979B5, $8846218A, $C0836600
                dc.l $9AD18278, $73B68F1, $CF88D63, $7BCF605F, $338C11BF
                dc.l $67BC9D2A, $FCBBC633, $F251BF7C, $54050545, $90C806B3
                dc.l $51042750, $A37C11E1, $60070BB8, $C20D361A, $DB1E8C61
                dc.l $3656F2C1, $119E035C, $296C494C, $5AF20697, $9C418A67
                dc.l $70831297, $38560749, $C9A76AC9, $4C500174, $623AEB1
                dc.l $2763AC8A, $19EBD8C6, $13C82972, $7F1C3D1E, $13995737
                dc.l $3EB22727, $81501D48, $8206A4A2, $C4954440, $AB39202
dword_A8100:    dc.l $4B577654, $210A4B88, $A05001A3, $32100409, $C61C88EB
                                        ; DATA XREF: ROM:000392C4↑o
                dc.l $9210363, $26420ACC, $1A040A28, $2508A2B8, $92140241
                dc.l $85228440, $14421042, $FEC64C85, $3B9B5903, $660D8120
                dc.l $B48A01B6, $76962842, $8C1D0AE, $A7025138, $959A5A45
                dc.l $8452564A, $292A0841, $1260A242, $64C00A5, $A712CF7A
                dc.l $16D46A08, $CC4A8440, $5C890A18, $187415C4, $90010994
                dc.l $C10A3A55, $2996ECDA, $B7A5D67A, $A57DA302, $AC33A1C2
                dc.l $CEAAD081, $21C8F4A4, $D5B85A0, $9441B216, $68535253
                dc.l $A853571B, $6EA93509, $D36CDB64, $5DC52FB, $D8C52E2B
                dc.l $4D766C2, $AF0682D3, $ACE6B56C, $359B4215, $9A01D788
                dc.l $A8ADAFA1, $54EE2A44, $C2B53735, $3AC1358, $C2D94AC0
                dc.l $84559089, $9368B3A, $15DE16DF, $288CE1BE, $797B6F80
                dc.l $A3B04DA1, $8077D5C0, $8DBA12DA, $16891AAC, $21BB976B
                dc.l $8584C710, $75DC36C3, $577F08C3, $63EBCB8, $387462DF
                dc.l $62F8D5BE, $C1308636, $FDB66D31, $9089F5FE, $50A73FAC
                dc.l $8907B356, $39EC66B1, $72161703, $D37E6871, $33680067
                dc.l $81407906, $B278909C, $33F287F0, $35834CB2, $4BF32C06
                dc.l $20505D7, $A9798598, $C099FF3C, $2E8856E, $7C774E72
                dc.l $F6EA368D, $E22DFA09, $6228070D, $2018BF6A, $14E27E01
                dc.l $8C603522, $57026C0C, $811CFD3B, $C6389ED1, $C00DE6B1
                dc.l $1CDBDE61, $35C25D8D, $6EC359DF, $5198808, $F7E8E1F
                dc.l $F630241D, $5CC94BDE, $A0C5A0BA, $438B27A9, $621647D2
                dc.l $C4B17AB1, $2A57AC64, $50894005, $46EBFCA7, $41C5525
                dc.l $E30FBC88, $50328D45, $57B9DCD1, $F8C7DDFD, $D9CFBBA6
                dc.l $6343B4C9, $F650B244, $9B749F7B, $154AE2E0, $A2A0A115
                dc.l $4451C257, $67A00441, $494105A0, $14065340, $490AA250
                dc.l $61280E8E, $811BA200, $BE61B07D, $50AA6DED, $8357FBFB
                dc.l $F2360309, $4BF8CE14, $B29AD3B0, $26FEAA35, $30F03BA3
                dc.l $70B6C20F, $810C6F0B, $EBD86A96, $B650A23F, $B9616805
                dc.l $D28A5F14, $312310, $83098126, $AA201455, $6A1060B
                dc.l $845A832, $61C54A88, $502504AA, $1025500C, $6816642
                dc.l $505425A1, $4AC83226, $417A2CE3, $71A5058F, $880A9A59
                dc.l $48D2A149, $9102C3D8, $FC884882, $C010883C, $86586966
                dc.l $A2159542, $8F7AE429, $7067CF4C, $4A91428D, $8A3484AA
                dc.l $9C3E3D8A, $919A75E5, $193B4703, $C1C4C054, $E7CF9E2B
                dc.l $610A1421, $42AAC7B5, $4BC19AE1, $38364426, $AC3DCBB2
                dc.l $451A09A6, $655A14E, $64DA1BB7, $6FA88D1A, $A09EB963
                dc.l $A6EB9D3B, $76CE4056, $EC11ADDF, $8262086F, $C410B931
                dc.l $E7CE47BB, $7ABC5310, $32A29D76, $EEF844C4, $39846733
                dc.l $8E3D26B6, $233B71E3, $D38D2570, $2E8D1B75, $E9958D19
                dc.l $770E2EBC, $73A0138D, $C59CA03D, $7C3973E1, $AC9B43E7
                dc.l $3C63C60D, $BA995445, $5F3E7D86, $F4192257, $AB42D59C
                dc.l $3BF53BE4, $B7DF98DE, $1951F139, $A8336532, $AF5EBEFA
                dc.l $39DBEF73, $6F8CBFAA, $84E932FA, $E217A080, $34EA79B
                dc.l $7F196442, $A082046A, $E2D70833, $FCA7CA82, $13E26720
                dc.l $84085298, $E10C0D86, $F260841A, $5268A046, $299E2D1
                dc.l $886618B2, $9819822C, $66C72177, $24260867, $3236B691
                dc.l $241B45E2, $951919E8, $98826376, $C471871C, $420A671C
                dc.l $52679C65, $8657979C, $66872430, $DE110167, $52D68894
                dc.l $57594176, $C6094D3E, $A6DC7021, $B0185706, $308570E3
                dc.l $19728C79, $5A99C6A1, $39246A77, $B069978E, $2D2AD924
                dc.l $8C8919D7, $D8938D69, $90670882, $89918199, $685EA066
                dc.l $2690C941, $2591C309, $E41592A0, $39066762, $67EC7947
                dc.l $6BBD1C5, $6604919C, $2066241B, $6520876C, $43BAD998
                dc.l $1C79DE11, $E470A3D9, $C1E96919, $707A26AC, $6CC22AC2
                dc.l $1D226480, $C12542CA, $A1016E74, $CAF61B94, $9DA1CA29
                dc.l $9F7F1DDB, $E9192148, $10AC8FD9, $35279B6C, $C8A2168A
                dc.l $ADBCED16, $477C8D3D, $D7597EBD, $62D798AA, $C2ED7687
                dc.l $5F6C8A85, $A9539CA9, $12019B84, $998A4174, $E52E87EA
                dc.l $4EDCB287, $AE6ADC9A, $7ED72E5, $EAC66D60, $9C95EA6F
                dc.l $73621527, $2482040B, $37C70D9C, $CDE130C4, $F97166AC
                dc.l $A581D1BA, $2D6AE5E9, $37837BE9, $51DC9C7D, $37C0D7DF
                dc.l $C544938, $5D08F70D, $E75E632E, $9377837D, $26CF6021
                dc.l $CA2FDFF0, $B07DF5D1, $27F37D20, $6F47F3CB, $D33D7CC7
                dc.l $CED41D0D, $E21D4053, $875FD220, $7AFC34D4, $1CA80E1
                dc.l $D40C3A08, $2180570F, $6861D509, $722D2087, $1E6E1D36
                dc.l $858AB0F7, $A0CA6607, $980987DB, $C9506924, $9CED3947
                dc.l $DD918C10, $712432E4, $8CF77491, $88301FAA, $A58EABC7
                dc.l $91EE331, $1753148, $E25F24DB, $65A0429E, $7A5C6074
                dc.l $1CA7981A, $8AD173F4, $99B30A8A, $9F2CCA74, $318412F2
                dc.l $CB4B3796, $9E7B4433, $4DE0AD9C, $C591A71C, $A26CAEC1
                dc.l $83D509E2, $1F06DBA1, $B05D0C21, $D02E649F, $DCD27EC3
                dc.l $7F27440C, $3CD92687, $1088879D, $B9FC71EA, $D4C96CDF
                dc.l $1C6ACF20, $FA74B6AB, $27070634, $86A0417E, $21A467BC
                dc.l $D4AE73B6, $DB1CAA18, $37474523, $18AF81F6, $2260C03C
                dc.l $22FEB186, $66B60926, $6F5EEBF7, $61CF79DD, $D3402870
                dc.l $E33D55E4, $4D045451, $DBFBA683, $81401C08, $6E799A43
                dc.l $7BE6F040, $F8D14F80, $22880004, $6740BFC6, $79F052F3
                dc.l $914FC41C, $463D006E, $478033B8, $A0072F58, $B41058EF
                dc.l $68FFCBD0, $B984F4C0, $C37D6D3B, $2BD3907E
unk_A873C:      dc.b $74 ; t            ; DATA XREF: ROM:off_392B6↑o
                dc.b $36, $B3, $A6
                dc.l $89E4413E, $9447FAA, $F6380845, $80653740, $93C73244
                dc.l $B39DA80C, $8AEB7A8F, $DF72E81F, $1095103F, $7E9B4106
                dc.l $44A232BF, $F8477C03, $3A9F80B0, $97B50831, $2F652763
                dc.l $DB7ECE28, $16B8B151, $8508F310, $612C1C6, $FB38E58B
                dc.l $5E3C991A, $EFB84794, $D9EF8EDB, $49DB0C5A, $F18F7F70
                dc.l $E390FD60, $852219F9, $8F452AD2, $198AE444, $230FD90E
                dc.l $543CE21F, $66304226, $FF41864E, $DAA193EE, $F8C63FFC
                dc.l $E18E4C9A, $F21DA51C, $E53FDCA1, $CA7FB443, $1BA5EC87
                dc.l $21FFC10E, $6FACB21B, $B06C473B, $FAE10E6F, $249297CC
                dc.l $F08737DA, $D18D6FA8, $F21DEE38, $A43BFCF1, $E7F9872
                dc.l $95CB54E6, $3B9EE98E, $69BAF290
                dc.b   1
                dc.b 1
word_A8816:     dc.w 0                  ; DATA XREF: sub_F5C98+14↓r
                                        ; sub_F5D02+94↓r ...
                dc.l $8001000
                dc.b $18
                dcb.b   1,0                    ; align 2
off_A881E:      dc.l off_A1964          ; DATA XREF: sub_F5C98+46↓o
                                        ; sub_F5D02+C2↓o
                dc.l off_A196C
                dc.l off_A1408
