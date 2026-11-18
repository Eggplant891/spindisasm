; ---------------------------------------------------------------------------
; Lava Powerhouse: rom_level_data_BG_tile_layout_lava_powerhouse
; BG tile layout: uncompressed grid of tile brush words.
; IDA's labels and strings in here are brush words misread as data.
; Shared by spinball.asm, spinball_eu.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

rom_level_data_BG_tile_layout_lava_powerhouse:     dc.w 0                  ; DATA XREF: ROM:000BFC14↓o
                dcb.l $20,0
                dc.l $10000+2
                dc.l off_30003+1
                dc.l $50006
                dc.l $70807
                dc.l $8060805, $8040803, $8020801
                dcb.l $11,0
                dc.l $80009
                dc.l $A0004
                dc.l dword_2074C+$B6
                dc.l $B080B
                dc.l $80C080C, $804080A, $8090808
                dcb.l $11,0
                dc.l $D000E
                dc.l $F0010
                dc.l $110000, 0
                dc.l $811
                dc.l $810080F, $80E080D
                dcb.l $11,0
                dc.l $120013, $140015, $160017, $180818, $8170816, $8150814
                dc.l $8130812
                dcb.l $11,0
dword_77E6C:    dc.l $19001A, $1B001C, $1D001E, $1F081F, $81E081D, $81C081B
                dc.l $81A0819
                dcb.l $12,0
                dc.l $200021, $22001E, $1F081F, $81E0822, $8210820
                dcb.l $13,0
                dc.l $230024, $250026, $270028, $29002A, $2B002C
                dcb.l $13,0
                dc.l $2D002E, $2F0030, $310032, $330034, $350036
                dcb.l $12,0
                dc.l off_34+3
                dc.l $380039, $3A003B, $3C003D, $3E003F, $400041
                dcb.l $12,0
                dc.l off_40+2
                dc.l $430044, $450046, $470048, $49004A, $4B004C, $4D0000
                dcb.l $11,0
                dc.l off_4C+2
dword_780B0:    dc.l $4F0050, $510052, $530853, $540055, $560057, $580000
                dcb.l $11,0
                dc.l off_58+1
                dc.l $5A005B, $5C005D, $5E005F, $600061, $620063, $640000
                dcb.l $11,0
                dc.l off_64+1
                dc.l $660067, $680069, $340034, $6A0868, $8670866, $8650000
                dcb.l $11,0
                dc.l $6B006C, $6D006E, $6F0070, $340834, $870086F, $86E086D
                dc.l $86C086B
                dcb.l $11,0
                dc.l $710072, $73, $740075, $340834, $8750874, $8730000
                dc.l $8720871
                dcb.l $10,0
                dc.l off_74+2
                dc.l $770000, $760077, $78, $790879, $8780000, $8770876
                dc.l $877, $8760000
                dcb.l $F,0
                dc.l off_74+2
                dc.l $770000, $760077, 0
                dc.l $760876, 0
aWV:            dc.b 8,'w',8,'v',0
                dcb.b   1,0                    ; align 2
aWV_0:          dc.b 8,'w',8,'v',0
                dcb.b   1,0                    ; align 4
                dcb.l $F,0
                dc.l off_74+2
                dc.l $770000
                dcb.l 2,0
                dc.l $760876
                dcb.l 2,0
                dc.l $877
                dc.b   8
                dc.b $76
                dcb.b 2,0
                dcb.l $F,0
                dc.l off_74+2
                dc.l $770000
                dcb.l 2,0
                dc.l $760876
                dcb.l 2,0
                dc.l $877
                dc.b   8
                dc.b $76
                dcb.b 2,0
                dcb.l $C,0
                dc.l off_78+2
                dc.l $7B007C
                dcb.l 5,0
                dc.l $760876
                dcb.l 5,0
aZ_25:          dc.b 8,'|',8,'{',8,'z',0
                dcb.b   1,0                    ; align 4
                dcb.l 9,0
                dc.l $87C007D, $7E007F, $800000, $81, $820083, $840085
                dc.l $860087, $880888
                dc.b 8, $87
                dc.w $886
                dc.l $8850884, $8830882, $8810000, $880, $87F087E, $87D007C
                dcb.l 7,0
                dc.l $89008A, $8B008C, $8D007F, $8E008F, $900091, $92
                dc.l $930094, $950096, $970098, $990899, $8980897, $8960895
                dc.l $8940893, $8920000, $8910890, $88F088E, $87F088D
                dc.l $88C088B, $88A0889
                dcb.l 5,0
                dc.l $9A009B, $9C009D, $9E008F, $8E009F, $A000A1, $A200A3
                dc.l $A400A5, $A600A7, $A800A9, $AA08AA, $8A908A8, $8A708A6
                dc.l $8A508A4, $8A308A2, $8A108A0, $89F088E, $88F089E
                dc.l $89D089C, $89B089A
                dcb.l 5,0
                dc.l $AB00AC, $AD00AE, $AF00B0, $B100B2, $B300B4, $B500B6
                dc.l $B700B8, $B900BA, $BB00BC, $BD08BD, $8BC08BB, $8BA08B9
                dc.l $8B808B7, $8B608B5, $8B408B3, $8B208B1, $8B008AF
                dc.l $8AE08AD, $8AC08AB
                dcb.l 5,0
                dc.l $AB00BE, $BF0000, $C000C1, $C200C3, $8F00C4, $C500C6
                dc.l $C700C8, $C900CA, $CB00CC, $CD08CD, $8CC08CB, $8CA08C9
                dc.l $8C808C7, $8C608C5, $8C4088F, $8C308C2, $8C108C0
                dc.l $8BF, $8BE08AB
                dcb.l 5,0
                dc.l $CE00CF
                dcb.l 2,0
                dc.l off_D0
                dc.l $107F08D0, $D1, $D200D3, $D400D5, $D600D7, $D808D8
                dc.l $8D708D6, $8D508D4, $8D308D2, $8D10000, $D0187F, $8D00000
                dcb.l 2,0
                dc.l $8CF08CE
                dcb.l 3,0
                dc.l off_D8+1
                dc.l $DA00DB, $DC00DD
                dcb.l 2,0
                dc.l off_DC+2
                dc.l $DF08DE
                dcb.l 4,0
                dc.l $E008E0
                dcb.l 4,0
                dc.l $DE08DF, $8DE0000
                dcb.l 2,0
                dc.l $8DD08DC, $8DB08DA, $8D90000, 0
                dc.l off_E0+1
                dc.l $E200E3, $E410AE
                dcb.l 2,0
                dc.l off_E4+1
                dc.l $E600E7, $76, $8760000, 0
                dc.l off_E8
                dc.l $E008E0, $8E80000, 0
                dc.l off_74+2
                dc.b   8
                dc.b $76
                dcb.b 2,0
                dc.l $8E708E9, $8E50000, 0
                dc.l off_E8+2
                dc.b $18
                dc.b $AE, 8, $E4
                dc.l $8E308E2, $8E10000, 0
                dc.l off_74+2
                dc.l $7700E5, $E600EB, $EC00ED, $EE00EF, $F0, $AC08F0
                dc.l $F1, $F200F3, $F300F3, $F300F4, $E008E0, $8F408F3
                dc.l $8F308F3, $8F308F2, $8F10000, $F500F6, $F700F8, $F900FA
                dc.l $FB00EA, $8EB08E6, $8E50877, $8760000, 0
                dc.l off_74+2
                dc.l $7700FC, $FD00FE, $FF0100, $1010102, $1030104, $1050106
                dc.l $107, $1080109, $1090109, $10A010A, $E008E0, $909090A
                dc.l $9090909, $90A0908, $9070000, $10B, $10C010D, $10E010F
                dc.l $1100111, $8FE08FD, $8FC0877, $8760000, 0
                dc.l off_74+2
                dc.l $770112, $1130114, $1150116, $1170118, $119011A, $8F011B
                dc.l $11C011D, $11E011E, $11F, $91F0000, 0
                dc.l asc_110+$F         ; "P"
                dc.b   9
                dc.b $1F
                dcb.b 2,0
                dc.b   9
                dc.b $1E, $10, $73
                dc.b   1
                dc.b $20, 1, $21
                dc.l $1220123, $1240125, $1260127, $1280129, $9140913
                dc.l $9120877, $8760000, 0
                dc.l off_74+2
                dc.l $77012A, $12B012C, $12D012E, $12F0130, $8F008F, $1310132
                dc.l $1330134, $13500AE, $136, $9360000, 0
                dc.l asc_120+$16        ; "                          "
                dc.b   9
                dc.b $36
                dcb.b 2,0
                dc.l $8AE0137, $1380139, $13A013B, $13C013D, $13E013F
                dc.l $1400141, $92C092B, $92A0877, $8760000, 0
                dc.l off_74+2
                dc.l $770000, $1420143, $1440145, $1460147, $1480149, $14A014B
                dc.l $14C, $14D0000, $136, $9360000, 0
                dc.l asc_120+$16        ; "                          "
                dc.b   9
                dc.b $36
                dcb.b 2,0
                dc.l asc_120+$2E        ; "  "
                dc.l $14F0000, $150013C, $1510152, $1530154, $1550156
                dc.l $1570158, $877, $8760000, 0
                dc.l off_74+2
                dc.l $770000, $159015A, $15B008F, $15C015D, $15E015F, $1600161
                dc.l $1620163, $1640000, $136, $9360165, $1660966, $9650136
                dc.l $9360000, $8BF, $1670168, $169016A, $151016B, $16C016D
                dc.l $16E016F, $1700171, $1720877, $8760000, 0
                dc.l off_74+2
                dc.l $7700D9, $1730174, $1750176, $1770178, $179017A, $17B017C
                dc.l $17D0076, $770000, $17E, $97E017F, 0
                dc.l $97F017E, $97E0000, $76, $1800181, $1820183, $1840185
                dc.l $1860151, $1870188, $E90189, $1720877, $8760000, 0
                dc.l off_74+2
                dc.l $77018A, $151018B, $18C018D, $18E018F, $1900191, $1920193
                dc.l $1940076, $770000, $136, $9360000, $760876, $136
                dc.l $9360000, $76, $77018A, $151018B, $1950196, $1970198
                dc.l $199019A, $19B019C, $1940877, $8760000, 0
                dc.l off_74+2
                dc.l $77019D, $19E019F, $1A00151, $1A101A2, $1A301A4, $1A501A6
                dc.l $1A70076, $770000, $136, $9360000, $760876, $136
                dc.l $9360000, $76, $7701A8, $1A901AA, $1A001AB, $1AC01AD
                dc.l $8F01A4, $1AE01AF, $1B00877, $8760000, 0
                dc.l off_74+2
                dc.l $7701B1, $1B201B3, $1B40151, $18D01B5, $8F01B6, $1B701B8
                dc.l $1B901BA, $1BB01BC, $1BD01BE, $9BE0000, $760876, $1BE
                dc.l $9BE09BD, $9BC09BB, $9BA09B9, $9B801BF, $1C00151
                dc.l $1C101C2, $8F01C3, $1C401C5
dword_78B00:    dc.l $8F00877, $8760000, 0
                                        ; DATA XREF: ROM:0002C388↑o
                dc.l off_74+2
                dc.l $7701C6, $1C701C8, $1C901CA, $1CB01CC, $1CD01CE, $1CF01D0
                dc.l $1D101D2, $1D301D4, $1D501BE, $9BE0000, $760876, $1BE
                dc.l $9BE09D5, $9D409D3, $9D209D1, $9D001D6, $1D709CD
                dc.l $9CC09CB, $9CA01D8, $1D901DA, $1DB0076, $770000
                dcb.l 2,0
                dc.l $84B01DC, $1DD01DE, $1DF01E0, $1E101E2, $1E301E4
                dc.l $1E501E6, $1E7004B, 0
                dc.l asc_120+$16        ; "                          "
                dc.b   9
                dc.b $36
                dcb.b 2,0
                dc.l $760876, $136, $9360000, 0
                dc.l $84B09E7, $9E609E5, $9E409E3, $9E209E1, $9E009DF
                dc.l $9DE09DD, $9DC004B
                dcb.l 3,0
                dc.b   1
                dc.b $E8, $11, $1E
                dcb.b   4,0                    ; align 8
                dc.l $1E901EA, $1EB01EC, $1ED01EE, 0
                dc.l $1EF09E8, 0
                dc.l asc_120+$16        ; "                          "
                dc.l $9360000, $760876, $136, $9360000, 0
                dc.b   1
                dc.b $E8, 9, $EF
                dcb.b   4,0                    ; align $10
                dc.l $9EE09ED, $9EC09EB, $9EA09E9, 0
                dc.l $191E09E8
                dcb.l 2,0
                dc.l off_74+2
                dc.l $770000, 0
                dc.l off_70+3
                dc.l $1F001F1, $8730000, 0
                dc.l off_74+2
                dc.l $770000
                dcb.l 5,0
                dc.l off_74+2
                dc.b   8
                dc.b $76
                dcb.b 2,0
                dc.l 0
                dc.l off_70+3
                dc.l $9F109F0, $8730000, 0
                dc.l $877
                dc.b   8
                dc.b $76
                dcb.b 2,0
                dcb.l 5,0
                dc.l $760077
                dcb.l 2,0
                dc.l off_74+2
                dc.l $770000, $76, $1F201F3, $1F409F4, $9F309F2, $8760000
                dc.l $877, $8760000
                dcb.l 2,0
aWV_1:          dc.b 8,'w',8,'v',0
                dcb.b   3,0                    ; align 4
                dcb.l 6,0
                dc.l $1F5
                dc.l $1F601F7, $1F801F9, $1FA01FB, $1FC0000, $76, $770000
                dc.l $1FD, $1FE01FF, 0
                dc.l $9FF09FE, $9FD0000, $877, $8760000, $9FC, $9FB09FA
                dc.l $9F909F8, $9F709F6, $9F50000
                dcb.l 5,0
                dc.l $200
                dc.b   2
                dc.b 1
                dcb.b 2,2
                dc.l $2030204, $2050206, $2070000, $76, $770000, 0
                dc.b   2
                dc.b 8, 2, 9
                dc.l 0
                dc.b $A
                dc.b 9,$A
                dc.b 8,0
                dcb.b   3,0                    ; align 4
                dc.l $877
                dc.l $8760000, $A07, $A060A05, $A040A03, $A020A01, $A000000
                dcb.l 3,0
                dc.l loc_208+2
                dc.b   2
                dc.b $B, 2, $C
                dc.l $20D020E, $20F0210, $2110212, $21300AC, $2140000
                dcb.l 3,0
                dc.l $2150216, $2170A17, $A160A15
                dcb.l 3,0
                dc.l $A14
                dc.l $8AC0A13, $A120A11, $A100A0F, $A0E0A0D, $A0C0A0B
                dc.l $A0A0000, 0
                dc.l loc_218
                dc.b   2
                dc.b $19, 0, $AC
                dc.l $21A021B, $21C021D, $21E021F, $2200221, $2220000
                dc.l $223, $2240225, $2260227, $2280229, $22A0A2A, $A290A28
                dc.l $A270A26, $A250A24, $A230000, $A22, $A210A20, $A1F0A1E
                dc.l $A1D0A1C, $A1B0A1A, $8AC0A19, $A180000, 0
                dc.l loc_226+5
                dc.b   2
                dc.b $2C, 2, $2D
                dc.b   2
                dc.b $2E, 2, $2F
                dc.b   2
                dc.b $30, 2, $31
                dc.b   2
                dc.b $32, 2, $33
                dc.b   2
                dc.b $34, 2, $35
                dc.b   2
                dc.b $36, 2, $37
                dc.l InitVDPRegs
                dc.b   2
                dc.b $39, 2, $3A
                dc.b   2
                dc.b $3B, 2, $3C
                dc.b   2
                dc.b $3D, 2, $3E
                dc.b   2
a98:            dc.b '?',$A
                dc.b '?',$A
                dc.b '>',$A
                dc.b '=',$A
                dc.b '<',$A
                dc.b ';',$A
                dc.b ':',$A
                dc.b '9',$A
                dc.b '8',0
                dcb.b   1,0                    ; align 4
a76543210:      dc.b $A
                dc.b '7',$A
                dc.b '6',$A
                dc.b '5',$A
                dc.b '4',$A
                dc.b '3',$A
                dc.b '2',$A
                dc.b '1',$A
                dc.b '0',$A
                dc.b '/',$A
                dc.b '.',$A
                dc.b '-',$A
                dc.b ',',$A
                dc.b '+',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l loc_23E+2
                dc.b   2
                dc.b $41, 2, $42
                dc.b   2
                dc.b $43, 2, $44
                dc.b   2
                dc.b $45, 2, $46
                dc.b   2
                dc.b $47, 2, $48
                dc.b   2
                dc.b $49, 2, $4A
                dc.b   2
                dc.b $4B, 2, $4C
                dc.b   2
                dc.b $4D, 2, $4E
                dc.b   2
                dc.b $4F, 2, $50
                dc.b   2
                dc.b $51, 2, $52
                dc.b   2
                dc.b $53, 2, $54
                dc.b   2
aUUTSRQPONMLKJIHGF:dc.b 'U',$A
                dc.b 'U',$A
                dc.b 'T',$A
                dc.b 'S',$A
                dc.b 'R',$A
                dc.b 'Q',$A
                dc.b 'P',$A
                dc.b 'O',$A
                dc.b 'N',$A
                dc.b 'M',$A
                dc.b 'L',$A
                dc.b 'K',$A
                dc.b 'J',$A
                dc.b 'I',$A
                dc.b 'H',$A
                dc.b 'G',$A
                dc.b 'F',$A
                dc.b 'E',$A
                dc.b 'D',$A
                dc.b 'C',$A
                dc.b 'B',$A
                dc.b 'A',$A
                dc.b '@',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l $10780256, $2570258, $259025A, $25B025C, $25D025E
                dc.l $25F0260, $2610262, $2630264, $2650266, $2670268
                dc.l $269026A, $26B026C, $A6A0A69, $A680A67, $A660A65
                dc.l $A640A63, $A620A61, $A600A5F, $A5E0A5D, $A5C0A5B
                dc.l $A5A0A59, $A580A57, $A561878, 0
                dc.b   2
                dc.b $6D, 2, $6E
                dc.b   2
                dc.b $6F, 2, $70
                dc.l $2710272, $125C125C, $2730274, $2750276, $2770278
                dc.l $2790279, $27A027B, $27C027D, $279027A, $A7A027C
                dc.l $2790A79, $A7D0A7C, $A7B0A7A, $A79027A, $A780A77
                dc.l $A760A75, $A740A73, $1A5C1A5C, $A720A71, $A700A6F
                dc.l $A6E0A6D, 0
                dc.l loc_27E
                dc.l $27F0000, $2800281, $2820283, $2840034, $2850286
                dc.l $2870288, $289
                dcb.l 7,0
                dc.b  $A
                dc.b $89
                dcb.b 2,0
                dc.b  $A
                dc.b $88, $A, $87
                dc.b  $A
                dc.b $86, $A, $85
                dc.l $8340A84, $A830A82, $A810A80, $A7F, $A7E0000, 0
                dc.l loc_288+2
                dc.b   2
                dc.b $8B, 2, $8C
                dc.b   2
                dc.b $8D, 2, $8E
                dc.b   2
                dc.b $8F, 2, $90
                dc.l $2910292, $2930294, $2950000
                dcb.l 9,0
                dc.l $A95
                dc.l $A940A93, $A920A91, $A900A8F, $A8E0A8D, $A8C0A8B
                dc.l $A8A0000, 0
                dc.l off_74+2
                dc.l $770296, $2970298, $299029A, $29B029C, $29D029E, $29F02A0
                dc.l $76, $770000, 0
                dc.l $AA1
                dc.b  $A
                dc.b $A2, 2, $A2
                dc.b   2
                dc.b $A1
                dcb.b 2,0
                dc.l 0
                dc.l $877
                dc.l $8760000, $AA00A9F, $A9E0A9D, $A9C0A9B, $A9A0A99
                dc.l $A980A97, $A960877, $8760000, 0
                dc.l off_74+2
                dc.b 0
byte_79111:     dc.b $77                ; DATA XREF: ROM:00033730↑o
                dcb.b 2,0
                dc.b   2
                dc.b $A3, 2, $A4
                dc.b   2
                dc.b $A5, 2, $A6
                dc.b   2
                dc.b $A7, 2, $A8
                dc.l $2A902AA, $2AB02AC, $2AD0076, $770000, 0
                dc.l $AAE02AF, $2B00AB0, $AAF02AE, 0
                dc.l $877
                dc.l $8760AAD, $AAC0AAB, $AAA0AA9, $AA80AA7, $AA60AA5
                dc.l $AA40AA3, $877, $8760000, 0
                dc.l off_74+2
                dc.l $7702B1, $2B202B3, $2B402B5, $2B602B7, $2B802B9, $2BA02BB
                dc.l $2880076, $7702BC, $2BD02BE, $2BF02C0, $2C10AC1, $AC00ABF
                dc.l $ABE0ABD, $ABC0877, $8760A88, $ABB0ABA, $AB90AB8
                dc.l $AB70AB6, $AB50AB4, $AB30AB2, $AB10877, $8760000
                dc.l 0
                dc.l off_74+2
                dc.l $7700F0, $2C202C3, $2C402C5, $2C602C7, $2C802C9, $2CA02CB
                dc.l $2780076, $7702CC, $2CD02CE, $2CF02D0, $2D10AD1, $AD00ACF
                dc.l $ACE0ACD, $ACC0877, $8760A78, $ACB0ACA, $AC90AC8
                dc.l $AC70AC6, $AC50AC4, $AC30AC2, $8F00877, $8760000
                dc.l 0
                dc.l off_74+2
                dc.l $7702D2, $2D302D4, $2D502D6, $2D702D8, $2D902DA, $2DB02DC
                dc.l $2DD0076, $7702DE, $2DF02E0, $2E102E2, $2E30AE3, $AE20AE1
                dc.l $AE00ADF, $ADE0877, $8760ADD, $ADC0ADB, $ADA0AD9
                dc.l $AD80AD7, $AD60AD5, $AD40AD3, $AD20877, $8760000
                dcb.l 2,0
                dc.l $84B02E4, $2E502E6, $2E702E8, $2E902EA, $2EB02EC
                dc.l $2ED02EE, $2EF02F0, $2F1, $2F202F3, $2F402F5, 0
                dc.l $AF50AF4, $AF30AF2, $AF102F0, $AEF, $AEE0AED, $AEC0AEB
                dc.l $AEA0AE9, $AE80AE7, $AE60AE5, $AE4004B
                dcb.l 5,0
                dc.l $2F602F7, $2F802F9, $2FA02FB, $2FC0000, $2FD, $2FE0000
                dcb.l 5,0
                dc.l $2FD
                dc.l $2FE0000, $AFC, $AFB0AFA, $AF90AF8, $AF70AF6
                dcb.l $B,0
                dc.l $2FF
                dc.b   3
                dcb.b   3,0                    ; align $10
                dcb.l 5,0
                dc.l $2FF
                dc.b   3
                dcb.b   3,0                    ; align 4
                dcb.l $F,0
                dc.l loc_300+1
                dc.l $3020000
                dcb.l 5,0
                dc.l loc_300+1
                dc.l $3020000
                dcb.l $1F,0
                dcb.b 2,0
