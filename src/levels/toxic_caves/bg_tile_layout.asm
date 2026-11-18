; ---------------------------------------------------------------------------
; Toxic Caves: rom_level_data_BG_tile_layout_toxic_caves
; BG tile layout: uncompressed grid of tile brush words.
; IDA's labels and strings in here are brush words misread as data.
; Shared by spinball.asm, spinball_eu.asm and spinball_modified.asm.
; Its last $7C bytes differ by region and stay in spinball_data.asm.
; ---------------------------------------------------------------------------

rom_level_data_BG_tile_layout_toxic_caves:    dcb.l 8,0               ; DATA XREF: ROM:rom_level_data_BG_tile_layout_array↓o
                dc.l $10002
                dc.l $10002
                dc.l $10002
                dc.l $10002
                dcb.l $10,0
                dc.l off_30003+1
                dc.l $50006
                dc.l $60007
                dc.l dword_40008
                dcb.l $F,0
                dc.l 9, $A000B, $C000D, $E0007, $F0010, $110000
                dcb.l $E,0
                dc.l 9, $120013, $140015, $160017, $180019, $110000
                dcb.l $E,0
                dc.l $1A, $1B001C, $1D001E, $1F0020, $210022, $230000
                dcb.l $E,0
                dc.l $240025, $260027, $280029, $2A002B, $2C002D, $2E002F
                dcb.l $E,0
                dc.l $1A0030, $310032, $330034, $350036, $370038, $390023
                dcb.l $D,0
                dc.l off_38+2
                dc.l $3B003C, $3D003E, $3F0040, $410042, $430044, $450046
                dc.l $470000
                dcb.l $C,0
                dc.l off_48
                dc.l $49004A, $4B004C, $4D004E, $4F0050, $510052, $530054
                dc.l $550000
                dcb.l $C,0
                dc.l off_54+2
                dc.l $570058, $59005A, $5B005C, $5D005E, $5F0060, $610062
                dc.l $630000
                dcb.l $C,0
                dc.l off_64
                dc.l $640065, $660067, $680069, $6A006B, $6C006D, $6E006F
                dc.l $6F0000
                dcb.l $B,0
                dc.l off_70
                dc.l $700070, $71003A, $3B0072, $730074, $750076, $770046
                dc.l $470078, $700870, $8700000
                dcb.l $A,0
                dc.l dword_FA0+$D0
                dc.l $8701070, $71003A, $79007A, $7B007C, $7D007E, $7F0080
                dc.l $470078, $701070, $10700000
                dcb.l $B,0
                dc.l off_70
                dc.l $71003A, $810082, $830084, $850086, $870088, $470078
                dc.l $8700070, $10700000
                dcb.l $B,0
                dc.l off_70
                dc.l $89008A, $8B008C, $8D, $83008E, $8F0090, $910092
                dc.l $700000
                dcb.l $C,0
                dcb.b 3,0
                dc.w $9300
                dc.b $94, 0, $95
                dc.l $960097
                dcb.l 2,0
                dc.l $980099, $9A009B, $9C0000
                dcb.l $C,0
                dc.l off_70
                dc.l $9D009E, $9F00A0, $A100A2, $A200A3, $A400A5, $A600A7
                dc.l $A80000
                dcb.l 6,0
                dc.l off_38+2
                dcb.l 4,$3B003A
                dc.l $A900AA, $AB0070, $9D00AC, $7000AD, $AE00AF, $8AF00B0
                dc.l $8AD00A8, $B100A7, $87008AB, $8AA08A9
                dcb.l 4,$83A083B
                dc.l $83A0000, $3A
                dcb.l 4,$3B003A
                dc.l $B200B3, $B40000, $9D00A7, $B508B6, $B700B8, $B900BA
                dc.l $B600AC, $9D00A7, $8B4, $8B308B2
                dcb.l 4,$83A083B
                dc.l $83A0000, $BB, $3B003A, $3B008C, $BC00BD, $3B003A
                dc.l $BE007E, $BF0000, $C0, $C100C2, $B700B8, $B900BA
                dc.l $C300C4, $C50000, $8BF, $87E08BE, $83A083B, $8BD08BC
                dc.l $88C083B, $83A083B, $8BB0000, $BB, $8300C6, $C700C8
                dc.l $C90006, $3B003A, $CA00CB, $CC0000, $CD00C0, $C100C2
                dc.l $B700B8, $B900BA, $C300C4, $C508CD, $8CC, $8CB08CA
                dc.l $83A083B, $80608C9, $8C808C7, $8C60883, $8BB0000
                dc.l $BB, $CE08CE, $700870, $CF00D0, $3B00BD, $D100D2
                dc.l $D300D4, $D500C0, $C100C2, $B700B8, $B900BA, $C300C4
                dc.l $C508D5, $8D408D3, $8D208D1, $8BD083B, $8D008CF, $700870
                dc.l $CE08CE, $8BB0000, $70, $D608D6, $8700070, $3B003A
                dc.l $3B00D0, $3B00D7, $D800D9, $DA00C0, $C100C2, $B700B8
                dc.l $B900BA, $C300C4, $C508DA, $8D908D8, $8D7083B, $8D0083B
                dc.l $83A083B, $8700070, $D608D6, $8700000, $70, $D608D6
                dc.l $87000DB, $DC00DD, $DE00DF, $E000E1, $E200E3, $DA00C0
                dc.l $C100C2, $B700B8, $B900BA, $C300C4, $C508DA, $8E308E2
                dc.l $8E108E0, $8DF08DE
                dc.b 8, $DD, 8
                dc.w $DC08
                dc.b $DB, 0, $70
                dc.l $D608D6, $8700000, $70, $D608D6, $E400DB, $E500E6
                dc.l $E700E8, $E900EA, $EB00EC, $DA00C0, $C100C2, $B700B8
                dc.l $B900BA, $C300C4, $C508DA, $8EC08EB, $8EA08E9, $8E808E7
                dc.l $8E608E5, $8DB08E4, $D608D6, $8700000, $70, $ED00EE
                dc.l $E400EF, $F000F1, $F200E8, $F300F4, $F50000, $DA00C0
                dc.l $C100C2, $B700B8, $B900BA, $C300C4, $C508DA, $8F5
                dc.l $8F408F3, $8E808F2, $8F108F0, $8EF08E4, $8EE08ED
                dc.l $8700000, $70, $9D089D, $E400F6, $F700F8, $F900FA
                dc.l $FB00FB, $FB0000, $C0, $C100C2, $B700B8, $B900BA
                dc.l $C300C4, $C50000, $8FB, $8FB08FB, $8FA08F9, $8F808F7
                dc.l $8F608E4, $9D089D, $8700000, $70, $9D0000, $E400FC
                dc.l $FD00FE, $FF003A, $1000101, $1020103, $104, $C100C2
                dc.l $B700B8, $8B808B7, $8C208C1, $9040000, $9030902, $9010900
                dc.l $83A08FF, $8FE08FD, $8FC08E4, $89D, $8700000
                dcb.l 2,0
                dc.l asc_100+5          ; "GENESIS    "
                dc.b   1
                dc.b 6, 0, $3A
                dc.b   1
                dc.b 7, 1, 8
                dc.l $109010A, $10B010C, $10D010E, $C100C2, $B700B8, $8B808B7
                dc.l $8C208C1, $90E090D, $90C090B, $90A0909, $9080907
                dc.l $83A0906, $9050000
                dcb.l 4,0
                dc.l asc_100+$F         ; " "
                dc.b   1
                dc.b $10, 1, $11
                dc.l $1120113, $1140115, $1160117, $1180119, $C100C2, $B700B8
                dc.l $8B808B7, $8C208C1, $9190918, $9170916, $9150914
                dc.l $9130912, $9110910, $90F0000
                dcb.l 2,0
                dc.l asc_110+$A         ; "93.SEP"
                dc.b   1
                dc.b $1B, 1, $1C
                dc.l $11D011E, $11F0120, $1210122, $1230124, $125, $C500C0
                dc.l $C100C2, $B700B8, $8B808B7, $8C208C1, $8C008C5, $9250000
                dc.l $9240923, $9220921, $920091F, $91E091D, $91C091B
                dc.l $91A0000, $126, $1270128, $3B0129, $12A012B, $12C012D
                dc.l $12E012F, $1300131, $13200C0, $C100C2, $B700B8
                dc.b 8, $B8
                dc.b 8
                dc.b $B7
                dc.b   8
                dc.b $C2, 8, $C1
                dc.b   8
                dc.b $C0, 9, $32
a10:            dc.b 9,'1',9,'0',9,'/',9,'.',9,'-',9,',',9,'+',9,'*',9,')',8,';',9,'('
                dc.b 9,$27,9,'&',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.b   1
                dc.b $33, 1, $34
                dc.b   1
                dc.b $35, 1, $36
                dc.b   1
                dc.b $37, 1, $38
                dc.b   1
                dc.b $39, 1, $3A
                dc.b   1
                dc.b $3B, 1, $3C
                dc.b   1
                dc.b $3D, 1, $3E
                dc.b   1
                dc.b $32, 0, $C0
                dc.b   0
                dc.b $C1, 0, $C2
                dc.b   0
                dc.b $B7, 0, $B8
                dc.b   8
                dc.b $B8, 8, $B7
                dc.b   8
                dc.b $C2, 8, $C1
                dc.b   8
                dc.b $C0, 9, $32
a9876543:       dc.b 9,'>',9,'=',9,'<',9,';',9,':',9,'9',9,'8',9,'7',9,'6',9,'5',9,'4'
                dc.b 9,'3',0
                dcb.b   3,0                    ; align $10
                dc.l asc_120+$1F        ; "                 "
                dc.b   1
                dc.b $40, 1, $41
                dc.l $1420143, $1440145, $1460147, $1480149, $14A014B
                dc.l $13200C0, $C100C2, $B700B8, $8B808B7, $8C208C1, $8C00932
                dc.l $94B094A, $9490948, $9470946, $9450944, $9430942
                dc.l $9410940, $93F1032, $70013F, $140014C, $14D014E, $14F0150
                dc.l $15100D0, $1520153, $1540155, $13200C0, $C100C2, $B700B8
                dc.l $8B808B7, $8C208C1, $8C00932, $9550954, $9530952
                dc.l $8D00951, $950094F, $94E094D, $94C0940, $93F0032
                dc.l 0
                dc.b   1
                dc.b $40, 1, $56
                dc.l $1570158, $159015A, $8300BD, $15B015C, $15D015E, $13200C0
                dc.l $C100C2, $B700B8, $8B808B7, $8C208C1, $8C00932, $95E095D
                dc.l $95C095B, $8BD0883, $95A0959, $9580957, $9560940
                dcb.l 2,0
                dc.b   1
                dc.b $5F, 1, $60
                dc.b   1
                dc.b $61, 1, $62
                dc.b   1
                dc.b $63, 1, $64
                dc.b   1
                dc.b $65, 1, $66
                dc.b   1
                dc.b $67, 1, $68
                dc.b   1
                dc.b $69, 1, $6A
                dc.b   1
                dc.b $32, 0, $C0
                dc.b   0
                dc.b $C1, 0, $C2
                dc.b   0
                dc.b $B7, 0, $B8
                dc.b   8
                dc.b $B8, 8, $B7
                dc.b   8
                dc.b $C2, 8, $C1
                dc.b   8
                dc.b $C0, 9, $32
                dc.b   9
aJIHGFEDCBA:    dc.b 'j',9,'i',9,'h',9,'g',9,'f',9,'e',9,'d',9,'c',9,'b',9,'a',9,'`',9
                dc.b '_',0
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l $16B0095, $96016C, $16D016E, $16F0170, $1710099, $9A0172
                dc.l $13200C0, $C100C2, $B700B8, $8B808B7, $8C208C1, $8C00932
                dc.l $972089A, $8990971, $970096F, $96E096D, $96C0896
                dc.l $895096B
                dcb.l 2,0
                dc.l asc_150+$23        ; "             "
                dc.b   1
                dc.b $74, 1, $75
                dc.b   1
                dc.b $76, 1, $77
                dc.b   1
                dc.b $78, 1, $79
                dc.b   1
                dc.b $7A, 1, $7B
                dc.b   1
                dc.b $7C, 1, $7D
                dc.b   1
                dc.b $32, 0, $C0
                dc.b   0
                dc.b $C1, 0, $C2
                dc.b   0
                dc.b $B7, 0, $B8
                dc.b   8
                dc.b $B8, 8, $B7
                dc.b   8
                dc.b $C2, 8, $C1
                dc.b   8
                dc.b $C0, 9, $32
aZYXWVUTS:      dc.b 9,'}',9,'|',9,'{',9,'z',9,'y',9,'x',9,'w',9,'v',9,'u',9,'t',9,'s'
                dc.b 0
                dcb.b   5,0                    ; align $10
                dc.l $17E017E, $17F0180, $17E0181, $1820183, $1840185
                dc.l $1860182, $17F0187, $1880189, $18A018B, $18C018D
                dc.l $98D098C, $98B098A, $9890988, $987097F, $9820986
                dc.l $9850984, $9830982, $981097E, $980097F, $97E097E
                dcb.l 3,$18E118E
                dc.l $98E018E, $118E018E, $18E118E
                dcb.l 2,$18E018E
                dc.l $118E018E, $18F0190, $990098F, $98E198E
                dcb.l 2,$98E098E
                dc.l $198E098E, $98E198E, $98E018E
                dcb.l 3,$198E098E
                dc.l $18E118E, $98E018E, $118E018E, $18E018E, $98E018E
                dcb.l 2,$18E018E
                dcb.l 2,$18E118E
                dc.l $18F0190, $990098F
                dcb.l 2,$198E098E
                dcb.l 2,$98E098E
                dc.l $98E018E, $98E098E, $98E198E, $98E018E, $198E098E
                dc.l $191, $1920193, $1940195, $1960197, $1980199, $19A019B
                dc.l $19C0193, $19D019E, $159019F, $1A001A1, $9A109A0
                dc.l $99F0959, $99E099D, $993099C, $99B099A, $9990998
                dc.l $9970996, $9950994, $9930992, $9910000
                dc.b 0
                dc.b 0
                dcb.b   2,0                    ; align 4
                dc.b   1
                dc.b $A2, 1, $A3
                dc.l $1A401A5, $1A601A7, $1A801A9, $1AA01AB, $1AC01AD
                dc.l $19D01AE, $1AF003A, $1B001B1, $9B109B0, $83A09AF
                dc.l $9AE099D, $9AD09AC, $9AB09AA, $9A909A8, $9A709A6
                dc.l $9A509A4, $9A309A2
                dcb.l 2,0
                dc.l $1B20191, $1B301B4, $1B501B6, $1B301B4, $1B5003B
                dc.l $19F003B, $19D01B7, $7B01B8, $1B901BA, $9BA09B9, $9B8087B
                dc.l $9B7099D, $3B019F, $83B09BB, $9B409B3, $9B609B5, $9B409B3
                dc.l $99109B2, 0
                dc.l asc_1BC            ; "                                       "...
                dc.l $1BC01BC, $1BD01BE, $1BF01C0, $1C101C2, $1BC, $1BC11BC
                dc.l $19D003A, $3B003A, $1C301C4, $9C409C3, $83A083B, $83A099D
                dc.l $1BC01BC, $9BC0000, $9C209C1, $9C009BF, $9BE09BD
                dc.l $9BC09BC, $9BC0000, $1BC, $1BC01BC, $1BD01BE, $1BF01C0
                dc.l 0
                dc.l asc_1BC            ; "                                       "...
                dc.l $1BC11BC, $1C501C6, $3B0072, $1C701C8, $9C809C7, $872083B
                dc.l $9C609C5, $1BC01BC, $1BC0000, 0
                dc.b   9
                dc.b $C0, 9, $BF
                dc.l $9BE09BD, $9BC09BC, $9BC0000, $1BC, $9D089D, $1BD01BE
                dc.l $1BF01C0, $1C901CA
                dcb.l 2,0
                dc.b   1
                dc.b $CB, 1, $CC
                dc.l $1CD01CE, $1CF00A2, $A209CF, $9CE09CD, $9CC09CB
                dcb.l 2,0
                dc.b   9
                dc.b $CA, 9, $C9
                dc.l $9C009BF, $9BE09BD, $9D089D, $9BC0000, $1BC, $9D089D
                dc.l $1BD01BE, $1BF01C0, $1C101C2, $C30000, 0
                dc.l asc_1BC+$14        ; "                                "
                dc.l asc_1BC+$15        ; "                               "
                dc.b   1
                dc.b $D2, 1, $BC
                dc.l $11BC09D2, $9D10000, $9D00000, 0
                dc.l $8C3
                dc.b   9
                dc.b $C2, 9, $C1
                dc.l $9C009BF
                dc.b 9, $BE, 9
                dc.b $BD
                dc.l $9D089D, $9BC0000, $1BC, $9D01D3, $1BD01BE, $1BF01C0
                dc.l $1C101C2, $C30000
                dcb.l 2,0
                dc.l asc_1BC+$18        ; "                            "
                dc.b   1
                dc.b $D5, 1, $D6
                dc.l $9D609D5, $9D40000
                dcb.l 2,0
                dc.l $8C3
                dc.b   9
                dc.b $C2, 9, $C1
                dc.l $9C009BF, $9BE09BD, $9D3089D, $9BC0000, $1BC, $9D01D3
                dc.l $1BD01BE, $1BF01C0, $1C101C2, $C30000, $1D7, $1D801D9
                dc.l $1DA, $1DB0046, $84609DB, $9DA0000, $9D909D8, $9D70000
                dc.l $8C3, $9C209C1, $9C009BF, $9BE09BD, $9D3089D, $9BC0000
                dc.l $1BC, $9D01D3, $1BD01BE, $1DC00B7, $1DD01DE, $C30000
                dc.l $1DF, $1E001E1, $1E2, $1E301E4, $9E409E3, $9E20000
                dc.l $9E109E0, $9DF0000, $8C3, $9DE09DD, $8B709DC, $9BE09BD
                dc.l $9D3089D, $9BC0000, $1BC, $9D01D3, $1BD01BE, $1DC00B7
                dc.l $1E501E6, $C30000, $1E7, $1E801E9, $1EA01EB, $1EC01ED
                dc.l $9ED09EC, $9EB09EA, $9E909E8, $9E70000, $8C3, $9E609E5
                dc.l $8B709DC, $9BE09BD, $9D3089D, $9BC0000, $1BC, $9D01D3
                dc.l $1BD01EE, $1EF00B7, $1F001F1, $C30000, $1F2, $1F301F4
                dc.l $1F501F6, $1F701F8, $1F901FA, $1FB01FC, $9F409F3
                dc.l 0
                dc.l $8C3
                dc.l $9F109F0, $8B709EF, $9EE09BD, $9D3089D, $9BC0000
                dc.l $1BC, $9D01D3, $1BD01FD, $1FE00B7, $1FF0200, $C30000
                dc.l 0
                dc.b   2
                dc.b 1
                dcb.b 2,2
                dc.l $2030204, $2050206, $2070208, $209020A, $A020A01
                dc.l 0
                dc.l $8C3
                dc.l $A0009FF, $8B709FE, $9FD09BD, $9D3089D, $9BC0000
                dc.l $1BC, $9D01D3, $1BD020B, $20C020D, $1FF0200, $C30000
                dc.l 0
                dc.b   2
                dc.b $E, 0, $46
                dc.l $47020F, $2100211, $2120213, $214003A, $8460A0E, 0
                dc.l $8C3
                dc.b  $A
                dcb.b   1,0                    ; align 2
                dc.w $9FF
                dc.l $A0D0A0C, $A0B09BD, $9D3089D, $9BC0000, 0
                dc.l asc_1BC+$17        ; "                             "
                dc.l $1BD0215, $2160217, $2180219, $C30000, 0
                dc.b   2
                dc.b $1A, 2, $1B
                dc.l $21C021D, $21E0205, $21F0220, $2210222, $A1B0A1A
                dc.l 0
                dc.l $8C3
                dc.l $A190A18, $A170A16, $A1509BD, $9D30000, 0
                dc.l off_38+3
                dc.b   2
                dc.b $23
                dcb.b 2,0
                dc.l loc_224
                dc.l $2240225, $2260219, $C30000, $1BC, $2270228, $229022A
                dc.l $22B00BD, $22C022D, $22E022F, $A280A27, $9BC0000
                dc.l $8C3, $A190A26, $A250A24, $A240000, $A23, $83B0000
                dc.l $230, $2310000, 0
                dc.b   2
                dc.b $24, 2, $25
                dcb.l 2,0
                dc.l loc_232
                dc.l $15F0160, $1610233, $2340235, $2360237, $2380239
                dc.l $960095F, $A320000
                dcb.l 2,0
                dc.b  $A
                dc.b $25, $A, $24
                dc.l 0
                dc.l $A31
                dc.l $A300000, $23A, $23B023C, $23D023E, $23F0240, $23D0241
                dc.l $2420243, $2440245, $2460247, $960248, $249024A, $236024B
                dc.l $24C0099
                dc.b  $A
aGFEDCBA:       dc.b 'G',$A
                dc.b 'F',$A
                dc.b 'E',$A
                dc.b 'D',$A
                dc.b 'C',$A
                dc.b 'B',$A
                dc.b 'A',$A
                dc.b '=',$A
                dc.b '@',$A
                dc.b '?',$A
                dc.b '>',$A
                dc.b '=',$A
                dc.b '<',$A
                dc.b ';',$A
                dc.b ':',0
                dcb.b   1,0                    ; align $10
                dc.l off_38+3
                dc.b   2
                dc.b $4D, 2, $4E
                dc.b   2
                dc.b $4F, 2, $50
                dc.b   2
                dc.b $51, 2, $52
                dc.b   2
                dc.b $53, 2, $54
                dc.b   2
                dc.b $55, 2, $50
                dc.b   2
                dc.b $51, 2, $56
                dc.b   2
                dc.b $57, 2, $58
                dc.b   2
                dc.b $59, 1, $75
                dc.b   0
                dc.b $1D, 1, $3A
                dc.b   2
                dc.b $5A, 0, $2B
                dc.b   1
                dc.b $7A, 2, $5B
aXWVQPUTSRQPONM:dc.b $A
                dc.b 'X',$A
                dc.b 'W',$A
                dc.b 'V',$A
                dc.b 'Q',$A
                dc.b 'P',$A
                dc.b 'U',$A
                dc.b 'T',$A
                dc.b 'S',$A
                dc.b 'R',$A
                dc.b 'Q',$A
                dc.b 'P',$A
                dc.b 'O',$A
                dc.b 'N',$A
                dc.b 'M',0
                dc.b ';',0
                dcb.b   1,0                    ; align $10
                dc.l off_38+3
                dc.b   2
                dc.b $4D, 2, $5C
                dc.b   2
                dc.b $5D, 2, $5E
                dc.b   2
                dc.b $5F, 2, $60
                dc.b   2
                dc.b $61, 2, $60
                dc.b   2
                dc.b $62, 2, $63
                dc.b   2
                dc.b $5F, 2, $64
                dc.b   2
                dc.b $65, 2, $66
                dc.b   2
                dc.b $67, 1, $81
                dc.b   2
                dc.b $67, 2, $68
                dc.b   2
                dc.b $69, 2, $6A
                dc.b   2
                dc.b $6B, 2, $6A
                dc.b  $A
aFEDCBAM:       dc.b 'f',$A
                dc.b 'e',$A
                dc.b 'd',$A
                dc.b '_',$A
                dc.b 'c',$A
                dc.b 'b',$A
                dc.b '`',$A
                dc.b 'a',$A
                dc.b '`',$A
                dc.b '_',$A
                dc.b '^',$A
                dc.b ']',$A
                dc.b '\',$A
                dc.b 'M',0
                dc.b ';',0
                dcb.b   1,0                    ; align $10
                dc.b   1
                dc.b $8E, 1, $8E
                dcb.l 8,$18E018E
