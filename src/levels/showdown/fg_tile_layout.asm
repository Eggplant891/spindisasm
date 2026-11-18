; ---------------------------------------------------------------------------
; Showdown: rom_level_data_FG_tile_layout_showdown
; FG tile layout: uncompressed grid of tile brush words.
; IDA's labels and strings in here are brush words misread as data.
; Shared by spinball.asm, spinball_eu.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

rom_level_data_FG_tile_layout_showdown:     dc.w 0                  ; DATA XREF: ROM:000BFC0C↓o
                dcb.l 9,0
                dc.l 1, $20003, $40005, $60007, $80808, $8070806, $8050804
                dc.l $8030802, $8010000
                dcb.l $13,0
                dc.l $9000A
                dc.l $B000C
                dc.l $D000D
                dc.l $E000F
                dc.l $100810, $80F080E, $80D080D, $80C080B, $80A0809
                dcb.l $13,0
                dc.l $110012, $130014, $150016, $170018, $190819, $8180817
                dc.l $8160815, $8140813, $8120811
                dcb.l $13,0
                dc.l $1A001B, $1C001D, $1E001F, $200021, $220023, $240820
                dc.l $81F081E, $81D081C, $81B081A
                dcb.l $13,0
                dc.l $250026, $270028, $29002A, $2B002C, $2D002E, $82F082B
                dc.l $82A0829, $8280827, $8260825
                dcb.l $13,0
                dc.l $110030, $310032, $330034, $350036, $370837, $8360835
                dc.l $8340833, $8320831, $8300811
                dcb.l $13,0
                dc.l $1A0038, $39003A, $3B003C, $3D003E, $3F083F, $83E083D
                dc.l $83C083B, $83A0839, $838081A
                dcb.l $13,0
                dc.b   0
                dc.b $40, 0, $41
                dc.b   0
                dc.b $42, 0, $43
                dc.b   0
                dc.b $44, 0, $45
                dc.b   0
                dc.b $46, 0, $47
                dc.b   0
aHHGFEDCBA:     dc.b 'H',8,'H',8,'G',8,'F',8,'E',8,'D',8,'C',8,'B',8,'A',8,'@',0
                dcb.b   3,0                    ; align 4
                dcb.l $11,0
                dc.l off_48+1
                dc.l $4A004B, $4C004D, $4E004F, $500051, $520852, $8530054
                dc.l $84F084E, $84D084C, $84B084A, $8490000
                dcb.l $F,0
                dc.l off_54+1
                dc.l off_54+2
                dc.b   0
                dc.b $57, 0, $58
                dc.b   0
                dc.b $59, 0, $5A
                dc.b   0
                dc.b $5B, 0, $5C
                dc.b   0
                dc.b $5D, 0, $5E
                dc.b   0
                dc.b $5F, 0, $60
                dc.b   0
                dc.b $61, 8, $61
                dc.b   0
                dc.b $62, 0, $63
aZYXWV:         dc.b 8,'^',8,']',8,'\',8,'[',8,'Z',8,'Y',8,'X',8,'W',8,'V',0
                dcb.b   1,0                    ; align 4
                dc.b   8
                dc.b $55
                dcb.b 2,0
                dcb.l $D,0
                dc.l off_64
                dc.b   0
                dc.b $65, 0, $66
                dc.b   0
                dc.b $67, 0, $68
                dc.b   0
                dc.b $69, 0, $6A
                dc.b   0
                dc.b $6B, 0, $6C
                dc.b   0
                dc.b $6D, 0, $6E
                dc.b   0
                dc.b $6F, 0, $70
                dc.b   0
                dc.b $71, 8, $72
                dc.b   0
aSONMLKJIHGFED: dc.b 's',8,'o',8,'n',8,'m',8,'l',8,'k',8,'j',8,'i',8,'h',8,'g',8,'f',8
                dc.b 'e',8,'d',0
                dcb.b   1,0                    ; align $10
                dcb.l $D,0
                dc.l off_74
                dc.b   0
                dc.b $75, 0, $76
                dc.b   0
                dc.b $76, 0, $77
                dc.b   0
                dc.b $78, 0, $79
                dc.b   0
                dc.b $7A, 0, $7B
                dc.b   0
                dc.b $7C, 0, $7D
                dc.b   0
                dc.b $7E, 0, $7F
                dc.b   0
                dc.b $80, 0, $81
                dc.b   8
                dc.b $7F, 8, $7E
aZYXWVVUT:      dc.b 8,'}',8,'|',8,'{',8,'z',8,'y',8,'x',8,'w',8,'v',8,'v',8,'u',8,'t'
                dc.b 0
                dcb.b   1,0                    ; align $10
                dcb.l $10,0
                dc.l $820083, $840085, $860087, $880089, $8A088A, $8890888
                dc.l $8870886, $8850884, $8830882
                dcb.l $13,0
                dc.l $8B008C, $8D008E, $8F0090, $910092, $930893, $8920891
                dc.l $890088F, $88E088D, $88C088B
                dcb.l $B,0
                dc.l off_94
                dc.l $950000
                dcb.l 6,0
                dc.l $960097, $980099, $9A009B, $9C009D, $9E089E, $89D089C
                dc.l $89B089A, $8990898, $8970896
                dcb.l 5,0
                dc.l off_94
                dc.l $950000
                dcb.l 4,0
                dc.l off_9C+3
                dc.l $A00000
                dcb.l 7,0
                dc.l off_A0+1
                dc.l $A200A3, $A400A5, $A608A6, $8A508A4, $8A308A2, $8A10000
                dcb.l 6,0
                dc.l off_9C+3
                dc.l $A00000
                dcb.l 4,0
                dc.l off_A4+3
                dc.l $A80000
                dcb.l 2,0
                dc.l off_A8+1
                dc.l off_A8+2
                dcb.l 2,0
                dc.l $AB00AC, $AD00AE, $AF00B0, $B100B2, $B308B3, $8B208B1
                dc.l $8B008AF, $8AE00AB, $AC00AD
                dcb.l 2,0
                dc.b   8
                dc.b $AA
                dcb.b 2,0
                dc.b   8
                dc.b $A9
                dcb.b 2,0
                dc.l 0
                dc.l $8A8
                dc.b   8
                dc.b $A7
                dcb.b 2,0
                dcb.l 4,0
                dc.l off_B4
                dc.l $B500B6
                dcb.l 2,0
                dc.l $B700B8, $B9
                dcb.l 2,0
                dc.l $BA00BB, $BC0000, $BD00BE
                dcb.l 3,0
                dc.l $8BE08BD, $BA, $BB00BC
                dcb.l 2,0
                dc.b   8
                dc.b $B9
                dcb.b 2,0
                dc.l $8B808B7, 0
                dc.l $8B608B5, $8B40000
                dcb.l 5,0
                dc.l $BF00C0, $C10000, $C200C3, $C400C5, $C6
                dcb.l 2,0
                dc.l off_C4+3
                dc.l 0
                dc.l $C800C9
                dcb.l 3,0
                dc.l $8C908C8, 0
                dc.b   8
                dc.b $C7
                dcb.b 2,0
                dcb.l 2,0
                dc.l $8C60000, $CA08C4, $8C308C2, $CB08BF, $AB, $AC00AD
                dcb.l 3,0
                dc.l $AB00AC, $AD00CC, $CD0000, $CE, $CF00C5, $D000CA
                dcb.l 2,0
                dc.l off_D0+1
                dc.l 0
                dc.l $C800C9
                dcb.l 3,0
                dc.l $8C908C8, 0
                dc.b   8
                dc.b $D1
                dcb.b 2,0
                dcb.l 2,0
                dc.l $8CA08D0, $8C508CF, $8CE0000, 0
                dc.l off_B8+2
                dc.l $BB00BC
                dcb.l 3,0
                dc.l $BA00BB, $BC00D2, $D30094, $950000, $D400D5, $D600D7
                dc.l 0
                dcb.b 2,0
                dc.l 0
                dc.w $D8
                dc.l 0
                dc.l $D900DA
                dcb.l 3,0
                dc.l $8DA08D9, 0
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dcb.l 2,0
                dc.l $8D708D6, $8D508D4
                dcb.l 2,0
                dc.b 8, $95
                dc.l $8940000
                dcb.b   2,0                    ; align 4
                dcb.l 3,0
                dc.l off_D8+3
                dc.l $DC00C1, $9F, $A000DC, $DD08CA, $CA
                dcb.l 2,0
                dc.l off_D8
                dc.l 0
                dc.l $DE00DF
                dcb.l 3,0
                dc.l $8DF08DE, 0
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dcb.l 2,0
                dc.l $8CA0000, $CA0000, $E008AC, $8AB0000, $8A0089F
                dcb.l 5,0
                dc.l $CC00CD, 0
                dc.l off_CC
                dc.l $E108CA, $CA
                dcb.l 2,0
                dc.l off_D8
                dc.l 0
                dc.l $E200E3
                dcb.l 3,0
                dc.l $8E308E2, 0
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dcb.l 2,0
                dc.l $8CA0000, $CA0000, $E408BB, $8BA0000, $8E508E6
                dcb.l 5,0
                dc.l $E700E5
                dcb.l 2,0
                dc.l $E800C5, $8C5
                dcb.l 2,0
                dc.l off_D8
                dc.l 0
                dc.l $E900EA
                dcb.l 3,0
                dc.l $8EA08E9, 0
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dcb.l 2,0
                dc.l $C50000, $8C500EB, $EC0000, $8AD08AC, $8AB08ED
                dcb.l 5,0
                dc.l $EE0000, $AB00AC, $AD00EF, $F008CA, $CA
                dcb.l 2,0
                dc.l off_D8
                dcb.l 7,0
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dcb.l 2,0
                dc.l $8CA0000, $CA00F1, $F20000, $8BC08BB, $8BA08F3
                dcb.l 5,0
                dc.l $F30000, $BA00BB, $BC00F4, $F508CA, $CA
                dcb.l 2,0
                dc.l off_D8
                dcb.b   28,0                   ; align $20
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dcb.l 2,0
                dc.l $8CA0000, $CA0000, $F60000, $8DB, $8F7
                dcb.l 5,0
                dc.l $F70000, $DB, $F8, $F908CA, $CA
                dcb.l 2,0
                dc.l off_D8
                dcb.l 7,0
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dcb.l 2,0
                dc.l $8CA0000, $CA0000, $FA00FB
                dcb.l 9,0
                dc.l $FC00FD, $FE08CA, $CA
                dcb.l 2,0
                dc.l off_D8
                dcb.b   28,0                   ; align $20
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dcb.l 2,0
                dc.l $8CA0000, $CA00EB, $FF0100, 0
                dc.l $8950894
                dcb.l 5,0
                dc.l $E60000, $101, $1020103, $10408CA, $8EB00CA
                dcb.l 2,0
                dc.l off_D8
                dcb.l 7,0
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dcb.l 2,0
                dc.l $8CA0905, $CA00F1, $10608AD, $8AC08AB, $8A0089F
                dcb.l 5,0
                dc.l $ED0000, $107, $1080109, $10A010B, $F1010C, $10D0000
                dc.l 0
                dc.l off_D8
                dcb.b   28,0                   ; align $20
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dc.l 0
                dc.l $90D
                dc.l $90C08F1, $90B010D, $10E08BC, $8BB08BA, $8E6
                dcb.l 5,0
                dc.l $ED0000, $AB00AC, $AD0000, $10F0110, $1110112, $1130000
                dc.l 0
                dc.l off_D8
                dcb.l 7,0
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dc.l 0
                dc.l $913
                dc.l $9120911, $9100113
                dcb.l 2,0
                dc.l $8ED
                dcb.l 5,0
                dc.l $ED0000, $BA00BB, $BC0000, $10F0114, $1150116, $1130000
                dc.l 0
                dc.l off_D8
                dcb.b   28,0                   ; align $20
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dc.l 0
                dc.l $913
                dc.l $9160915, $914090F
                dcb.l 2,0
                dc.l $8ED
                dcb.l 5,0
                dc.l $1170000, $11800DB, 0
                dc.b   1
                dc.b $19, 1, $1A
                dc.l $11B011C, $11D0000, 0
                dc.l off_D8
                dcb.l 7,0
                dc.b   8
                dc.b $D8
                dcb.b 2,0
                dc.l 0
                dc.l $91D
                dc.l $91C091B, $91A0919, 0
                dc.l $918
                dc.l $917
                dcb.l 5,0
                dc.l $11E011F, $1200000, $121, $1220123, $1240125, $1260000
                dc.l $1270128, $F2
                dcb.l 7,0
                dc.l $8F20000, $9280927, $926, $9250924, $9230922, $9210000
                dc.l $920, $91F091E
                dcb.l 5,0
                dc.b   1
                dc.b $29, 1, $2A
                dc.l $12B0000, $12C, $12D012E, $12F0130, $1310132, $1270128
                dc.l $F6, $9330000
                dcb.l 5,0
                dc.l asc_120+$13        ; "                             "
                dc.l $8F60000
                dc.b   9
a210:           dc.b '(',9,$27,9,'2',9,'1',9,'0',9,'/',9,'.',9,'-',9,',',0
                dcb.b   1,0                    ; align 4
                dc.l $92B
                dc.b 9, $2A
                dc.l $9290000
                dcb.b   2,0                    ; align 4
                dcb.l 3,0
                dc.l asc_120+$14        ; "                            "
                dc.b   1
                dc.b $35
                dcb.b 2,0
                dc.l 0
                dc.l $1210136, $1370138, $1390937, $13A013B, $1270128
                dc.l $1330000, $13C013D
                dcb.l 5,0
                dc.b 9,'=',9,'<',0
                dcb.b   1,0                    ; align 2
                dc.w $933
                dc.b   9
                dc.b $28, 9, $27
                dc.l $93B093A, $1370939, $9380937, $9360921, 0
                dc.l $935
                dc.b   9
                dc.b $34
                dcb.b 2,0
                dcb.l 3,0
                dc.l asc_120+$1E        ; "                  "
                dc.l $13F0140, 0
                dc.b   1
                dc.b $41, 1, $42
                dc.l asc_120+$23        ; "             "
                dc.l $1440000, $1450146, $1470148, $149014A, $14B014C
                dc.l $14D013D
                dcb.l 3,0
aMLKJIHGFE:     dc.b 9,'=',9,'M',9,'L',9,'K',9,'J',9,'I',9,'H',9,'G',9,'F',9,'E',0
                dcb.b   1,0                    ; align 2
                dc.b   9
                dc.b $44
                dc.l $9430000, $9420941, 0
                dc.b 9,'@',9,'?',9,'>',0
                dcb.b   1,0                    ; align 4
                dcb.l 4,0
                dc.b   1
                dc.b $4E, 1, $4F
                dcb.l 2,0
                dc.l asc_150            ; "Sonic Spinball                         "...
                dc.l $1510152, $1530000, $1540155, $1560157, $1580159
                dc.l $15A015B, $15C0000, 0
                dc.l $95C
aZYXWVUT:       dc.b 9,'[',9,'Z',9,'Y',9,'X',9,'W',9,'V',9,'U',9,'T',0
                dcb.b   1,0                    ; align 2
                dc.b   9
aSRQP:          dc.b 'S',9,'R',9,'Q',9,'P',0
                dcb.b   1,0                    ; align 4
                dcb.l 2,0
                dc.b   9
                dc.b $4F, 9, $4E
                dcb.l 5,0
                dc.l $15D015E, $15F0160, 0
                dc.l asc_150+$11        ; "                               "
                dc.l $1620163, $1640000, $1650166, $1670168, $169016A
                dc.l $16B, $16C0000, 0
                dc.l $96C
                dc.b   9
                dc.b $6B
                dcb.b 2,0
aJIHGFE:        dc.b 9,'j',9,'i',9,'h',9,'g',9,'f',9,'e',0
                dcb.b   1,0                    ; align 2
                dc.b   9
aDCBA:          dc.b 'd',9,'c',9,'b',9,'a',0
                dcb.b   5,0                    ; align 8
                dc.b   9
                dc.b '`',9,'_',9,'^',9,']',0
                dcb.b   3,0                    ; align 4
                dcb.l 4,0
                dc.l $16D016E, $16F0170, 0
                dc.l asc_150+$21        ; "               "
                dc.l $1720173, $1740000, 0
                dc.l $1750176, $1770178, 0
                dc.b   1
                dc.b $79
                dcb.b 2,0
                dc.b   1
                dc.b $7A, 9, $7A
                dc.l $979
                dc.l 0
aXWVU:          dc.b 9,'x',9,'w',9,'v',9,'u',0
                dcb.b   3,0                    ; align 4
                dc.l $974
aSRQ:           dc.b 9,'s',9,'r',9,'q',0
                dcb.b   5,0                    ; align 8
aPONM:          dc.b 9,'p',9,'o',9,'n',9,'m',0
                dcb.b   3,0                    ; align 4
                dcb.l 4,0
                dc.l $17B017C, $17D017E, 0
                dc.l asc_150+$2F        ; " "
                dc.b   1
                dc.b $80, 1, $81
                dc.l $1820000, 0
                dc.b   1
                dc.b $83, 1, $84
                dc.l $1850000, 0
                dc.b   1
                dc.b $86, 1, $87
                dc.l $1880988, $9870986, 0
                dc.l $985
                dc.l $9840983, 0
                dc.l $982
                dc.l $9810980, $97F0000, 0
                dc.b 9,'~',9,'}',9,'|',9,'{',0
                dcb.b   3,0                    ; align 4
                dcb.l 4,0
                dc.b   1
                dc.b $89, 1, $8A
                dc.l $18B018C, $18D0000, $18E018F, $1900191, $1920193
                dc.l $B60000, $1940195, $1960000, $1970198, $199019A, $19B099B
                dc.l $99A0999, $9980997, $996, $9950994, $8B6, $9930992
                dc.l $9910990, $98F098E, $98D, $98C098B, $98A0989
                dcb.l 5,0
                dc.b   1
                dc.b $9C, 1, $9D
                dc.l $19E019F, $1A001A1, $1A201A3, $1A401A5, $1A601A7
                dc.l $1A801A9, $1AA01AB, $1AC01AD, $1AE01AF, $1B001B1
                dc.l $1B209B2, $9B109B0, $9AF09AE, $9AD09AC, $9AB09AA
                dc.l $9A909A8, $9A709A6, $9A509A4, $9A309A2, $9A109A0
                dc.l $99F099E, $99D099C
                dcb.l 5,0
                dc.l $1B301B4, $1B501B6, $1B701B8, $1B901BA, $1BB01BC
                dc.l $1BD01BE, $1BF01C0, $1C101C2, $1C301C4, $1C501C6
                dc.l $1C701C8, $1C909C9, $9C809C7, $9C609C5, $9C409C3
                dc.l $9C201C3, $1CA01CB, $1CC01CD, $1CE01CF, $1D001D1
                dc.l $1D201D3, $9B609B5, $9B409B3
                dcb.l 5,0
                dc.b   1
                dc.b $D4
                dcb.b 2,0
                dc.b   1
                dc.b $D5, 1, $D6
                dc.l $1D701D8, $1D901DA, $1DB0000, $1DC01DD, $1DE01DF
                dc.l $1E001E1, $1E201E3, $1E401D8, $1E501E6, $1E709E7
                dc.l $9E609E5, $9D809E4, $9E309E2, $9E1019E, $1E801E9
                dc.l $1EA, $1EB01EC, $1ED01EE, $1EF01F0, $9D609D5, $9D4
                dcb.l 5,0
                dc.l $1F1
                dc.l $1F201F3, $1F401F5, $1F601F7, $1F801F9, $1FA01FB
                dc.l $1FC01FD, $1FE01FF, $2000201, $2020203, $2040205
                dc.l $2060A06, $A050A04, $A030A02, $A010A00, $9FF0200
                dc.l $2070208, $209020A, $20B020C, $20D020E, $20F0210
                dc.l $9F309F2, $9F10000
                dcb.l 5,0
                dc.l loc_210+1
                dc.b   2
                dc.b $12
                dcb.b 2,0
                dc.l $2130214, $9DD09DC, $215, $2160217, $2180219, $21A021B
                dc.l $21C021D, $21E021F, $220, $2210A21, $A200000, $A1F0A1E
                dc.l $A1D0A1C, $A1B021C, $22211D2, $2230224, $2250226
                dc.l $2270228, $229013D, $A12, $A110000
                dcb.l 6,0
                dc.b   2
                dc.b $2A, 2, $2B
                dc.b   2
                dc.b $2C, 2, $2D
                dc.l $22E022F, $2300231, $2320233, $2340235, $A360237
                dc.l $2360238, $239023A, $23B, $23C0A3C, $A3B0000, $A3A0A39
                dc.l $A380A36, $2370236, $23D11D2, $23E023F, $2400241
                dc.l $2420243, $2440245, $A2B0A2A
                dcb.l 7,0
                dc.b   2
                dc.b $46, 2, $47
                dc.l $24801F5, $249024A, $24B024C, $24D024E, $24F0250
                dc.l $2510252, $A510253, $2540255, $2560257, $2580A58
                dc.l $A570A56, $A550A54, $A530251, $2520A51, $25911D2
                dc.l $23E025A, $25B025C, $25D025E, $25F, $A470A46
                dcb.l 3,0
                dc.l loc_25E+2
                dc.l loc_25E+3
                dcb.l 2,0
                dc.b   2
                dc.b $62, 2, $63
                dc.l $26401B8, $2650266, $2670268, $2650266, $269026A
                dc.l $26B026C, $A6B026D, $26E026F, $2700271, $2720A72
                dc.l $A710A70, $A6F0A6E, $A6D026B, $26C0A6B, $27301B8
                dc.l $2650266, $2740275, 0
                dc.l loc_274+2
                dc.b  $A
                dc.b $63, $A, $62
                dcb.l 2,0
                dc.l $A610000, $A600277, $2780279
                dcb.l 2,0
                dc.b   2
                dc.b $7A, 2, $7B
                dc.b   2
                dc.b $7C, 2, $7D
                dc.l $27E027F, $2800281, $2820283, $2840285, $2860287
                dc.l $A860288, $289028A, $28B028C, $28D0A8D, $A8C0A8B
                dc.l $A8A0A89, $A880286, $2870A86, $28E027D, $27E027F
                dc.l $28F0290, $2910292, $293, $A7B0A7A
                dcb.l 2,0
                dc.b  $A
                dc.b $79, $A, $78
                dc.l $A770294, $2950296, $2970298, $299029A, $29B029C
                dc.l $29D029E, $29F02A0, $2A102A2, $2A302A4, $2A502A6
                dc.l $2A702A8, $AA702A9, $2AA02AB, $2AC02AD, $2AE0AAE
                dc.l $AAD0AAC, $AAB0AAA, $AA902A7, $2A80AA7, $2AF02B0
                dc.l $29F02A0, $2A102A2, $2A302A4, $2A502B1, $A9C0A9B
                dc.l $A9A0A99, $A980A97, $A960A95, $A9402B2, $2B302B4
                dc.l $2B502B6, $2B702B8, $2B902BA, $2BB02BC, $2BD02BE
                dc.l 0
                dc.l $2BF02C0, $2C102C2, $2C302C4, $AC302C5, $2C602C7
                dc.l $2C802C9, $2CA0ACA, $AC90AC8, $AC70AC6, $AC502C3
                dc.l $2C40AC3, $2CB02BC, $2BD02BE, 0
                dc.l $2BF02C0, $2C102CC, $ABA0AB9, $AB80AB7, $AB60AB5
                dc.l $AB40AB3, $AB202CD, $2CE02CF, $2D002D1, $2D202CF
                dc.l $2D302D4, $2D502D6, $2D70000, $2D8, $2D902DA, $2DB02DC
                dc.l $2DD02DE, $ADD02DF, $2E002E1, $2E20000, $2E30AE3
                dc.l $AE2, $AE10AE0, $ADF02DD, $2DE0ADD, $2E402D6, $2D70000
                dc.l $2D8, $2D902DA, $2DB02E5, $AD40AD3, $ACF0AD2, $AD10AD0
                dc.l $ACF0ACE, $ACD02E6, $2CE0166, 0
                dc.l $2CE0166, $2E702E8, $2E902EA, $2EB02EC, $2ED02EE
                dc.l $2EF02F0, $2F102F2, $2F302F4, $AF302F5, $2F602F7
                dc.l $2F80000, 0
                dc.l $AF8
                dc.l $AF70AF6, $AF502F3, $2F40AF3, $2F902EA, $2EB02EC
                dc.l $2ED02EE, $2EF02F0, $2F102FA, $AE80AE7, $9660ACE
                dc.l 0
                dc.b   9
                dc.b $66, $A, $CE
                dc.l $AE602FB, $2FC02FD, 0
                dc.l $2CE0166, $2FE, $2FF0300, $3010302, $3030304, $3050306
                dc.l $3070308, $309030A, $30B030C, $30D030E, $30F0310
                dc.l 0
                dc.b  $B
                dc.b $10, $B, $F
                dc.b  $B
                dc.b $E, $B, $D
                dc.l $B0C0B0B, $B0A030B, $3110300, $3010302, $3030304
                dc.l $3050306, $3070312
                dc.w $AFE
                dcb.b   2,0                    ; align 4
                dc.b   9
                dc.b $66, $A, $CE
                dc.l 0
                dc.l $AFD0AFC, $AFB0313, $3140315, $3160316, $3170318
                dc.l $319031A, $31B031C, $31D031E, $31F0320, $3060321
                dc.l $3220323, $3240325, $3260327, $3280329, $32A032B
                dc.l 0
                dc.b  $B
                dc.b $2B, $B, $2A
                dc.l $B290B28, $B270B26, $B25032C, $32D032E, $31D031E
                dc.l $31F0320, $3060321, $32F0330, $B1A0B19, $B180B17
                dc.l $B160B16, $B150B14, $B130331, $3320333, $3340334
                dc.l $3320335, $3360337, $3380339, $33A0000, $33B033C
                dc.l $33D033E, $33F0340, $3410342, $3430344, $3450346
                dc.l $3470348, 0
                dc.b  $B
                dc.b $48, $B, $47
                dc.b  $B
                dc.b $46, $B, $45
                dc.l $B440B43, $B420B41, $B400B3F, $B3E0000, $33B033C
                dc.l $33D0B3A, $B390B38, $B370B36, $B350B32, $B340B34
                dc.l $B330B32, $B310349
                dcb.l 2,0
                dc.l loc_348+2
                dc.b   3
                dc.b $4B, 3, $4C
                dc.l $34D034E, $34F032B, $3500301, $3510352, $3530354
                dc.l $3550356, $3570358, $359035A, $35B035C, 0
                dc.l $B5C0B5B, $B5A0B59, $B580B57, $B560B55, $B540B53
                dc.l $B52032B, $3500301, $3510B4F, $B4E0B4D, $B4C0B4B
                dc.l $B4A0000
                dcb.l 2,0
                dc.b  $B
                dc.b $49, 3, $5D
                dcb.l 2,0
                dc.l loc_35C+2
                dc.l $35F035F, $3600361, $3620363, 0
                dc.l $3640365, $3660367, $3680369, $36A036B, $36C0000
                dc.l $36D036E, 0
                dc.b  $B
                dc.b $6E, $B, $6D
                dc.l $B6C
                dc.l $B6B0B6A, $B690B68, $B670B66, $B650B64, 0
                dc.l $B630B62, $B610B60, $B5F0B5F, $B5E0000
                dcb.l 2,0
                dc.b  $B
                dc.b $5D, 3, $6F
                dcb.l 2,0
                dc.l loc_370
                dc.l $3710372, $3730374, $3750000, 0
                dc.l loc_376
                dc.l $3770378, $379037A, $37B037C, $37D037E, $37F0380
                dc.l 0
                dc.b  $B
                dc.b $80, $B, $7F
                dc.b  $B
                dc.b $7E, $B, $7D
                dc.l $B7C0B7B, $B7A0B79, $B780B77, $B760000, 0
                dc.l $B75
                dc.l $B740B73, $B720B71, $B700000
                dcb.l 2,0
                dc.b  $B
                dc.b $6F, 3, $81
                dcb.l 2,0
                dc.l loc_382
                dc.l $383034A
                dc.b 3
                dc.b $84, 3, $85
                dcb.l 3,0
                dc.b   3
                dc.b $6F, 3, $86
                dc.l $3870388, $389038A, $38B038C, $38D038E, $38F0B8F
                dc.l $B8E0B8D, $B8C0B8B, $B8A0B89, $B880B87, $B860B6F
                dcb.l 3,0
                dc.b  $B
                dc.b $85, $B, $84
                dc.l $B4A0B83, $B820000
                dcb.l 2,0
                dc.b  $B
                dc.b $81, 3, $90
                dc.l $3910392, $3930000, $394, $3950396, $3970398
                dcb.l 2,0
                dc.l loc_398+1
                dc.l $39A039B, $39C039D, $39E039F, $3A003A1, $3A203A3
                dc.l $3A40BA4, $BA30BA2, $BA10BA0, $B9F0B9E, $B9D0B9C
                dc.l $B9B0B9A, $B990000
                dcb.l 2,0
                dc.b  $B
                dc.b $98, $B, $97
                dc.l $B960B95, $B940000, $BA5, $BA60BA7, $B9003A8, $3A903AA
                dc.l $3AB03AC, $3AD03AE, $3AF03B0, $3B103B2, $3B303B4
                dc.l $3B503B6, $3B703B8, $3B903BA, $3BB03BC, $3BD03BE
                dc.l $3BF03C0, $3C103C2, $3C30BC3, $BC20BC1, $BC00BBF
                dc.l $BBE0BBD, $BBC0BBB, $BBA0BB9, $BB80BB7, $BB60BB5
                dc.l $BB40BB3, $BB20BB1, $BB00BAF, $BAE0BAD, $BAC0BAB
                dc.l $BAA0BA9
                dc.b  $B
                dc.b $A8
