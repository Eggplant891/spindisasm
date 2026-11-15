rom_level_data_sprite_table_global:      dc.w $2B                ; DATA XREF: ROM:off_C0B04↓o
                                        ; ROM:000C5A04↓o ...
                dc.l off_58+2
                dc.l $A0011A, $1A402CE, $54009CC, $E581062, $125E12E8
                dc.l $1352139C, $153C1716, $18B6197E, $1A241AAE, $1B381BC2
                dc.l $1CC81DB6, $1EC81FDA, $20C0219C, $228A2378, $23CA27BA
                dc.l $2C023086, $3110326A, $33C43738, $3A843DBE, $4100413E
                dc.l $42FA44B6
rom_sprite_large_explosion: dc.l $10004, $FFFAFFF4, $A060000, $CCCC0000
                dc.l $CCCCCC, $CC0000CC, $CCCCCC00, $CCCC00C, $CCC00CCC
                dc.l $CCC0, $CCC0000, $CCC00CCC, $C00CCCC0, $CCCCCC, $CC0000CC
                dc.l $CCCCCC00, $CCCC, 1, $4FFF8, $FFF20E08, $CC, $CC000000
                dc.l $CCCC, $CCCC0000
                dcb.l 2,$CC000
                dc.l $CC0000, $CC00, $C00000, $C00, $CC00000, $CC0, $CC00000
                dc.l $CC0, $CC00000, $CC0, $CC00000, $CC0, $C00000, $C00
                dc.l $CC0000, $CC00
                dcb.l 2,$CC000
                dc.l $CCCC, $CCCC0000, $CC, $CC000000, $10004, $FFF8FFF1
                dc.l $10080000, $CCCCCC0, $C, $C000000C, $C00000C0, 0
                dc.b  $C
                dcb.b   1,0                    ; align 2
                dc.b  $C
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l $C00C00, 0
                dc.l $C0C000, 0
                dc.l $CC000
                dc.l 0
                dc.l $CC000
                dc.l 0
                dc.l $CC000
                dc.l 0
                dc.l $CC000
                dc.l 0
                dc.l $CC000
                dc.l 0
                dc.l $C0C00
                dc.l 0
                dc.l $C00C00, 0
                dc.l $C000C0, 0
                dc.b  $C
                dc.l dword_C04+$BC
                dc.l dword_C04+$BC
                dcb.b   3,0                    ; align 4
                dc.l $CCCCCC0, 1, $9FFF4, $FFDD180C, 0
                dc.l $88888888, 0
                dc.l off_88
                dc.l $88888888, $88000000, $8885, $55555555, $58880000
                dc.l $88555, $55555555, $55588000, $885555, $55555555
                dc.l $55558800, $855555, $55555555, $55555800, $8855555
                dc.l $55555555, $55555880, $8555555, $55555555, $55555580
                dc.l $88555555, $55555555, $55555588, $88555555, $55555555
                dc.l $55555588, $88555555, $55555555, $55555588, $88555555
                dc.l $55555555, $55555588, $88555555, $55555555, $55555588
                dc.l $88555555, $55555555, $55555588, $88555555, $55555555
                dc.l $55555588, $88555555, $55555555, $55555588, $8555555
                dc.l $55555555, $55555580, $8855555, $55555555, $55555880
                dc.l $855555, $55555555, $55555800, $885555, $55555555
                dc.l $55558800, $88555, $55555555, $55588000, $8885, $55555555
                dc.l $58880000, $88, $88888888, $88000000, 8, $88888888
                dc.l 0
                dc.l byte_30016
                dc.l $FFEEFFD7, $2010FFF4, $FFF7040C, $EFFDE, $16020000
                dc.l 0
                dc.b  $A
                dcb.b 3,$AA
                dc.b $AA
                dc.b $A0
                dcb.b 2,0
                dc.l 0
                dc.l off_A8+2
                dc.l $AAAAAAAA, $AAAAAA00, 0
                dc.l dword_AA64+$46
                dc.l $AA999999, $99AAAAAA, 0
                dc.l $AAAA9
dword_E794:     dc.l $99999999, $99999AAA, $A0000000, $AAA999, $88888888
                dc.l $8899999A, $AA000000, $AAA9988, $88555555, $58889999
                dc.l $AAA00000, $AAA99885, $55555555, $55588899, $9AAA000A
                dc.l $AA998555, $55550550, $5555889, $99AA00AA, $A9988555
                dc.l $50050050, $5005588, $899A00AA, $99885505, $5500505
                dc.l $550555, $89990AAA, $99855050, $55000000, $50055555
                dc.l $88990AA9, $98555500, $50000, $5000505, $58890AA9
                dc.l $98550050, 0
                dc.l off_50
                dc.b $55 ; U
                dc.b $89, $AA, $A9
                dc.l $85505500, $5000000, $5055, $5588AA99, $85550050
                dc.l 0
                dc.l off_54+1
                dc.b $55 ; U
                dc.b $58, $AA, $99
                dc.l $98500000, 0
                dc.l $50050
                dc.b $55 ; U
                dc.b $58, $AA, $99
                dc.l $88505000, $50000000, $55, $558AA99, $88500500, 0
                dc.l $55005
                dc.l $558AA99, $88550000, 0
                dc.l off_50
                dc.b $55 ; U
                dc.b $58, $AA, $99
                dc.l $88550050, 0
                dc.l 5, $5558AA99, $88550500, $50000055, $5055, $558AA99
                dc.l $98855005, 0
                dc.l $500005, $558AAA9, $88855050, $5005000, $50005055
                dc.l $55880AA9, $98855500, $500, $500550, $55890AA9, $99885550
                dc.l $50005000, $50005555, $55890AAA, $99985550, $55000000
                dc.l $55005, $588900AA, $99988555, $500055, $5555555, $889900AA
                dc.l $A9998855, $55505055, $50505588, $899A000A, $AA999885
                dc.l $55555555, $5558888, $99AA0000, $AAA99988, $85555555
                dc.l $55888889, $9AAA0000, $AAA9998, $88888888, $88889999
                dc.l $AAA00000, $AAA999, $99999999, $9999999A, $AA000AAA
                dc.l $A9999999, $9999999A, $AAA000AA, $AAAA9999, $9999AAAA
                dc.l $AA000000
                dcb.l 2,$AAAAAAAA
                dc.l 0
                dc.l $AAAAA
                dc.b $AA
                dc.b $AA, $A0, 0
                dc.l dword_9FF8+8
dword_E990:     dc.l $AA00AA00, $AAA09AA0, $9AA09AAA
                                        ; DATA XREF: ROM:00028CA8↓o
                                        ; ROM:0002AE98↓o ...
                dcb.l 3,$89AA89AA
                dc.l $89AA99AA, $9AAA9AA0, $9AA0AAA0, $AA00AA00, $A0000004
                dc.l $24FFE8, $FFD12010, $FFE8FFF1, $10100008, $FFD21F08
                dc.l $8FFF1, $F080000, 0
                dc.l $B, $BBBBBBBB, $B0000000, 0
                dc.l $BBBBA
                dc.b $AA
                dcb.b 3,$AA
                dc.l $ABBB0000, 0
                dc.b  $B
                dc.b $BA
                dcb.b 2,$AA
dword_EA00:     dc.l $99999999, $AAAA0000, $B, $BAAA9999, $88888888, $99990000
                dc.l $BA, $AA998888, $88888888, $88880000, $BBAA, $99888888
                dc.l $55555555, $88880000, $BAAA9, $88885555, $55555555
                dc.l $55580000, $BAA998, $85555555, $55555550, $55550000
                dc.l $BAA9888, $55555500, $50500555, $55550000, $BA98885
                dc.l $55505050, $500, $55550000, $BAA98555, $55505005
                dc.l $5005005, $555000B, $AA988555, $5050050, $50500, $5005000B
                dc.l $A9885550, $50000000, $50, $500000BA, $A9855555, $500
                dc.l 0
                dc.l $500BA
                dc.b $98
                dc.b $85, 5, $50
                dc.l $5000000, 0
                dc.l $550BAA, $98555050
                dcb.l 2,0
                dc.l dword_AE4+$C5
                dc.l $88550505
                dcb.l 2,0
                dc.l dword_AE4+$C5
                dc.l $88555000
                dcb.l 2,0
                dc.l dword_AE4+$C5
                dc.l $85555050
                dcb.l 2,0
                dc.l byte_BAA8+1
                dc.l $85555050, $50000000, 0
                dc.l dword_BA98
                dc.l $85555500
                dcb.l 2,0
                dc.l dword_BA98
                dc.l $85055050
                dcb.l 2,0
                dc.l dword_BA98
                dc.l $55550505
                dcb.l 2,0
                dc.l dword_BA98
                dc.l $55050000
                dcb.l 2,0
                dc.l dword_BA98
                dc.l $85550500
                dcb.l 2,0
                dc.l dword_BA98
                dc.l $85555000
                dcb.l 2,0
                dc.l dword_BA98
                dc.l $85550505
                dcb.l 2,0
                dc.l dword_BA98
                dc.l $88550550
                dcb.l 2,0
                dc.l byte_BAA8+1
                dc.l $88555505
                dcb.l 2,0
                dc.l dword_AE4+$C5
                dc.l $85555000, $50000000, 0
                dc.l dword_AE4+$C5
                dc.b $88
                dc.b $50, $55, 5
                dc.l $5000000, 0
                dc.l dword_AE4+$C5
                dc.b $88
                dc.b $55, 5, $50
                dc.l $50000000, 0
                dc.l dword_AE4+$C6
                dc.b $98
                dcb.b 3,$55
                dc.l $5000000, 0
                dc.l off_B8+2
                dc.b $98
                dc.b $88
                dcb.b 2,$55
                dc.l $500500, 0
                dc.l $5000BA, $A9885505, $50050050, $5000505, $5000B, $A9885550
                dc.l $55500505, $50, $50000B, $AA988555, $55555050, $50005005
                dc.l $5000000, $BAA98555, $55055505, 0
                dc.l $55550000, $BA98885
                dc.l $55555555
                dc.b $55 ; U
                dc.b 5
                dcb.b 2,$55
                dc.l $50550000, $BAA9888, $55855555, $5555055, $55550000
                dc.l $BAA998, $85885555, $55555555, $55550000, $BAAA9
                dc.l $88888855, $55555555, $55550000, $BBAA, $99888885
                dc.l $88855555, $88880000, $BA, $AA998888, $88888888, $88880000
                dc.l $B, $BAAA9999, $88888888, $99990000, 0
                dc.b  $B
                dc.b $BA
                dcb.b 2,$AA
                dc.l $99999999, $AAAA0000, 0
                dc.l $BBBBA
                dc.b $AA
                dcb.b 3,$AA
                dc.l $ABBB0000, 0
dword_ECCC:     dc.l $B, $BBBBBBBB, $B000B000, 0
                                        ; DATA XREF: ROM:0002C264↓o
off_ECDC:       dc.l dword_ABAC+4       ; DATA XREF: ROM:000117C8↓o
dword_ECE0:     dc.l 0                  ; DATA XREF: ROM:00010B88↓o
                                        ; ROM:00010B98↓o ...
                dc.l dword_AA64+$47
                dc.b $B0
                dcb.b   3,0                    ; align 4
                dc.l dword_99A4+6
                dc.b $AB
                dcb.b   3,0                    ; align 4
                dc.l dword_8828+$71
dword_ECF8:     dc.l $AABB0000, $8888, $9AAAB000, $5588, $899AAB00, $5558
                dc.l $8889AAB0, $5055, $88889AB0, $5505, $58889AAB, $5555
                dc.l $558889AA, $B0005055, $5558889A, $B0000055, $5555889A
                dc.l $AB000505, $55055889, $AB000050, $55555589, $AAB00500
                dc.l $5555588, $9AB00005, $5555558, $9AB00000, $5055558
                dc.l $9AB00050, $50055558, $9AAB0005, $505558, $89AB0000
                dc.l $555558, $89AB0000, $5555558, $89AB0000, $50555558
                dc.l $89AB0000, $550558, $89AB0000, $55505558, $89AB0000
                dc.l $555558, $89AB0005, $5555558, $89AB0000, $50055588
                dc.l $9AAB5050, $555588, $9AB00505, $5555588, $9AB00050
                dc.l $5555588, $9AB00505, $50555889, $AAB00505, $55555889
                dc.l $AB000055, $5555889A, $AB005505, $5558889A, $B0005555
                dc.l $555888AA, $B0005555, $55889AAB, $5555, $58889AB0
                dc.l $5555, $8889AAB0, $5588, $899AAB00, $8888, $9AAAB000
                dc.l $8899, $AABB0000, $99AA, $AB000000, $AAAB, $B0000000
                dc.l $ABB0, 0
                dc.l dword_AFFC+4
                dc.l 0
                dc.l 4, $24FFE8, $FFD12010, $FFE8FFF1, $10100008, $FFD21F08
                dc.l $8FFF1, $F080000, 0
                dc.l $B, $B0BB0, $B0000000
                dcb.l 2,0
                dc.l dword_AFFC+4
                dc.b  $B
                dc.b $BB
                dcb.b 2,0
                dc.l 0
                dc.l dword_B0AC+4
                dc.l $BBB00B00
                dcb.l 2,0
                dc.b $B0
                dcb.b 3,$B0
dword_EE9C:     dc.l $A0AAAAA0, $BB0B0000, 0
                                        ; DATA XREF: ROM:00028C24↓o
dword_EEA8:     dc.l $BBBB0A0A, $A00000, $A0000000, $B0BB, 0
                                        ; DATA XREF: ROM:0002E3A8↓o
                                        ; ROM:0001F76C↓o
                dc.l $A, 0
                dc.l $B0B00                  ; pixels, not a pointer (IDA took them for dword_B0B00)
                dc.l $A0009000, 0
dword_EED0:     dc.l $9000000, $B00B00, $A00, $9000, $900000, $BB000A0
                                        ; DATA XREF: ROM:0001170C↓o
                                        ; ROM:0002BCF4↓o
                dc.l $A0000, $90000090, $9000000, $A09, $90000090, 0
                dc.l $A0000000, $B0B0A000, 0
dword_EF0C:     dc.l $A000000, $900000B, $B0A0000, $90A0000, $900, 0
                                        ; DATA XREF: ROM:00037440↓o
                dc.l $A0000
                dc.l $A0090000, 0
                dc.l off_B0
                dc.b $B0
                dc.b $AA, 9, 0
                dcb.l 3,0
                dc.l $A000000
                dcb.l 2,0
                dc.l $A00B0B, 0
                dc.l dword_AFFC+4
                dcb.l 2,0
                dc.l $A0009000, $A0000000, 0
                dc.l dword_AE4+$1C
                dc.l $9A0000
                dcb.l 3,0
                dc.b $A0
                dcb.b 3,$90
                dc.l $B000000, 0
                dc.l dword_AFFC+4
                dc.l $A000000, $B00000, 0
                dc.l dword_AE4+$1C
                dc.l $900090
                dcb.l 2,0
                dc.l $A, $9099000
                dcb.l 2,0
                dc.l off_B0
                dc.l $A0900000
                dcb.l 2,0
                dc.l dword_AE4+$1C
                dcb.l 3,0
                dc.l byte_BB9+1
                dc.l $9090000
                dcb.l 2,0
                dc.l dword_AE4+$26
                dc.l $90900
                dcb.l 2,0
off_F000:       dc.l dword_AE4+$1C      ; DATA XREF: ROM:0000FFC0↓o
                                        ; ROM:00010D44↓o ...
                dcb.l 4,0
                dc.l $AA090A
                dcb.l 6,0
                dc.l $B
                dcb.l 3,0
                dc.l dword_AE4+$1C
                dc.l dword_8FF4+$C
                dc.l $A000000, 0
                dc.l dword_AE4+$1C
                dc.l $A090090
                dcb.l 2,0
                dc.l dword_AE4+$CC
                dc.l $900909
                dcb.l 2,0
                dc.l $900B0
                dc.b $B0
                dc.b $90
                dcb.b 2,0
                dc.l 0
                dc.l $900000, $AB00B0, $909, $90000000, $A000000, $B00000B
                dc.l $A00000, $90A00000, $B0000, $A0000B, $B0009900, $900A090
                dcb.l 2,0
dword_F0B4:     dc.l $B000A000, $A090900, $90000000, $90000, $B0B0A0A
                dc.l $90, $A0009000, 0
                dc.l $B0BA0A, $A0000, 0
                dc.l $90000
                dc.l $BB000A
                dcb.l 2,0
dword_F0F0:     dc.l $90900000, $BB00, $AA90A, $9099090, $AA0000, $BBB0
                dc.l $A000, $AA000, $A0000000, $B0, $AA00, $AA000A0A, $A0000
                dc.l 0
                dc.b $B0
                dcb.b   7,0                    ; align $10
                dc.b  $B
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l dword_AE4+$27
                dc.l $B0BBB0
                dcb.l 2,0
                dc.l $BBBB0
                dc.b $B0
                dcb.b   1,0                    ; align 2
                dc.w $B00
                dc.l $B0BB0000, 0
                dc.l $B, $BBBBBBBB, $B000B000, 0
                dc.l dword_B0AC+4
                dc.l 0
                dc.l dword_AE4+$CC
                dc.b $B0
                dcb.b   3,0                    ; align 4
                dc.l off_B8+3
                dc.b $BB
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.b $BB
                dc.b $B
                dcb.b 2,0
                dc.l 0
                dc.l $BB0000, $AAA, $B00B000, 0
                dc.l dword_B0AC+4
                dc.l $A, $AA00B000, 0
                dc.l $A0B000, 9, $A00BB0, $B0000000, $900A0000, $B0000000
                dc.l $9900AAB0, $B000000, $A0B, $B000000, $900A0, $B0B00000
                dc.l $90000, $B0000000, $A, $B0B00000, $90A0, $B0000090
                dc.l $9000, $BB0B0000, $A0, $B0B0000, $AA, $AB0B0000, $90000A
                dc.l $B0B0000, 0
                dc.b $A0
                dc.b $B
                dcb.b 2,0
                dc.l off_90
                dc.b  $B
                dc.b $B
                dcb.b 2,0
                dc.l unk_A00
                dc.l $B0B0000, $90, $A00B0000, $A09A0, $A0BB0000, $A0
                dc.l $B0BB9000, $A0, $B0B00000, $900990A, $B0B00000, 0
                dc.l $B0B00000, $9000A0AB, $B000009, $9000B, $BB000000
                dc.l $900AB0, $BB000A00, $AAAB0, $900, $ABB0, $B00000A0
                dc.l $AA0B00B, $A09, $A000000, $99A, $A0AB00B0, $AA, $B0BBB00
                dc.l 0
                dc.b $B0
                dcb.b   1,0                    ; align 2
                dc.w $B000
                dc.l dword_A0B0
                dc.l $B0BB0000, $BB00, $BB000000, $BB, $B0000000, $BBB0
                dc.l 0
                dc.l dword_AFFC+4
                dc.l 0
                dc.l 2, $14FFF4, $FFBE200A, $FFDE, $1F060700
dword_F2E4:     dcb.l 2,0               ; DATA XREF: LoadSpriteTile:loc_F40CE↓o
                dc.l $700000, 0
                dc.l off_74+2
                dcb.l 2,0
                dc.l $76000
                dc.l 0
                dc.l 7, $56000000, 0
                dc.l unk_6560
                dcb.b   8,0                    ; align $10
                dc.b $66 ; f
byte_F321:      dc.b $56                ; DATA XREF: ROM:000177B0↓o
                dcb.b 2,0
                dc.l 0
                dc.l dword_598+$BD
                dcb.l 2,0
                dc.l $656000, 0
                dc.l off_74+2
                dc.b $50 ; P
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l $76600
                dc.l 0
                dc.l 7, $65000000, 0
                dc.l $76660
                dcb.l 2,0
                dc.b $76 ; v
                dc.b $50
                dcb.b 2,0
                dc.l 0
                dc.l dword_7580+$D6
                dcb.l 2,0
                dc.l $76550000, 0
                dc.l dword_744+$21
                dc.l $60000000, 0
                dc.b   7
                dc.b $65, $50, 0
                dc.l 0
                dc.l off_74+2
                dc.l $56000000, 0
                dc.l $765500, 0
                dc.l 6, $55000000, 0
                dc.l $76560
                dc.l 0
                dc.l 7, $66500000, 0
                dc.l dword_7580+$D6
                dcb.l 2,0
                dc.l $76560000, 0
                dc.l dword_598+$CD
                dcb.l 2,0
                dc.b   7
                dc.b $65, $60, 0
                dc.l 0
                dc.l off_74+1
                dc.b $60 ; `
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l $765000, 0
                dc.l off_74+2
                dc.b $56 ; V
                dcb.b   3,0                    ; align $10
dword_F410:     dc.l 0                  ; DATA XREF: ROM:000175A8↓o
                dc.l $65600
                dc.l 0
                dc.l 7, $55000007, $65000000, $77560, 0
                dc.l $75600000, $7550, 0
                dc.b $76 ; v
                dc.b $50
                dcb.b 2,0
                dc.l dword_7580+$D0
                dcb.b   4,0                    ; align 8
                dc.l $7560000, $766, 0
                dc.l $7650000, $765, 0
                dc.l $650000, $65, $60000000, $766000, $76, $50000000
                dc.l $65000, 7, $56000000, $76600, 7, $65000000, $7500
                dc.l 0
                dc.l $75000000, $7560, 0
                dc.l $75600000, $750, 0
                dc.b   7
                dc.b $50
                dcb.b 2,0
                dc.l dword_7750
                dc.l 0
                dc.b   7
                dc.b $60
                dcb.b 2,0
                dc.l dword_744+$1C
                dcb.b   4,0                    ; align 8
                dc.l $7700000, $70, 0
                dc.l $700000, $70, $20010, $FFF4FFBE, $200C0006, $FFDE1B04
                dc.l $7000000
                dcb.l 2,0
                dc.l $777000
                dcb.l 2,0
                dc.l dword_744+$1C
                dcb.l 2,0
                dc.l dword_7048+$2E
                dcb.l 2,0
                dc.l dword_704+3
                dc.b $60 ; `
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l off_70
                dc.b $76 ; v
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l 7, $7600000
                dcb.l 2,0
                dc.l $560000
                dcb.l 2,0
                dc.b $70 ; p
                dc.b $75
                dcb.b 2,0
                dcb.l 2,0
                dc.l $66000
                dcb.l 2,0
                dc.b   7
                dc.b 7, $56, 0
                dcb.l 2,0
                dc.l unk_7500
                dcb.l 2,0
                dc.l $700660
                dcb.l 2,0
                dc.l dword_744+$12
                dcb.l 2,0
                dc.l $60065
                dcb.l 2,0
                dc.l off_64+1
                dc.l $60000000, 0
                dc.l dword_6000+6
                dc.b $50 ; P
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l 6, $57000000, 0
                dc.l dword_598+$68
                dc.b $65 ; e
                dcb.b   3,0                    ; align $10
                dcb.l 2,0
                dc.b $65 ; e
                dc.b $70
                dcb.b 2,0
                dcb.l 2,0
                dc.b   6
                dc.b $50
                dcb.b 2,0
                dc.l 0
                dc.l off_70
                dc.l $6570000
                dcb.l 2,0
                dc.l $650000, 0
                dc.l 6, $657000, 0
                dc.l 6, $655000
                dcb.l 2,0
                dc.l $65000
                dcb.l 2,0
                dc.l $60065700
                dcb.l 2,0
                dc.l $60006500
                dcb.l 2,0
                dc.l dword_64FC+4
                dcb.b   8,0                    ; align $10
                dc.b   6
                dcb.b   1,0                    ; align 2
                dc.b $65 ; e
                dc.b $70
                dcb.l 2,0
                dc.l $6006560
                dcb.l 2,0
                dc.l dword_598+$B8
                dc.l $65700
                dc.l $60065600, $60065500
                dcb.l 3,$6500
                dcb.l 2,$7006570
                dc.l $570
                dcb.l 2,$650
                dcb.l 2,$700650
                dc.l $750, $760
                dcb.l 2,$70760
                dcb.l 2,$670
                dc.l $700, $70700
                dcb.l 4,$700
                dcb.l 2,$7000
                dc.l $10004, $FFF8FFF1, $10080000, $EDCCCC0, $E, $DDDDDDDC
                dc.l $C00000ED, $DEFFFFED, $CC000FED, $EF0000FF, $ECC00FDE
                dc.l 0
                dc.l $FDC0FEDF, 0
                dc.l $FEDCFDD0, 0
                dc.b  $F
                dc.b $DC, $FD, $C0
                dcb.b   4,0                    ; align $10
                dc.b  $F
                dc.b $DC, $FD, $C0
                dcb.b   4,0                    ; align 8
                dc.b  $F
                dc.b $DC, $FD, $C0
                dcb.b   4,0                    ; align $10
                dc.b  $F
                dc.b $DD, $FE, $CE
                dcb.b   4,0                    ; align 8
                dc.l $FEDE0FDC, 0
                dc.l $EDD00FED, $CE0000FE, $DDE000FE, $DCCCCDDD, $EE00000F
                dc.l $FEDDDDEF, $F0000000, $FFFFFF0, 1, $4FFFA, $FFF11006
                dc.l $EEDD, $E, $DDDDCD00, $EDEFFE, $DCD00EDE, $F00FEDC0
                dc.l $EDF0000, $EDCDFDEF, $FECD, $FDE00000, $FEDCFDE0
                dc.l $FEDC, $FDE00000, $FEDCFDE0, $FEDC, $FDEF0000, $FECE0EDE
                dc.l $EDDF, $FDEE00F, $EDE000FD, $DEEEDDF0, $FEDDD, $FF000000
                dc.l $FFFF0000, $10002, $FFFCFFF1, $1004000D, $D00000DC
                dc.l $CD000ECC
                dcb.l 3,$CCE00ECC
                dc.l $CCE00EDC, $CDE00EDC, $CDE00FDD, $DDF00FDD, $DDF00FED
                dc.l $DEF00FED, $DEF00FEE, $EEF00FEE, $EEF000FE, $EF00000F
                dc.l $F0000001, $10FFF2, $FFE21D0E, $7000000, 0
                dc.b $70 ; p
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l dword_7000
                dc.l 0
                dc.l dword_7000
                dcb.l 7,0
off_F858:       dc.l $70000          ; DATA XREF: ROM:off_D37E2↓o
                dc.l off_70
                dcb.l 4,0
                dc.b   7
                dcb.b   3,0                    ; align 4
                dcb.l $D,0
                dc.l unk_700
                dcb.l 4,0
                dc.l $7000070
                dcb.l $C,0
                dc.l dword_7000
                dcb.l 2,0
                dc.l $700000
                dcb.l 8,0
                dc.l $70000
                dcb.l 4,0
                dc.l off_70
                dc.l unk_700
                dc.l $700000
                dcb.l 7,0
                dc.b   7
                dcb.b   3,0                    ; align $10
                dcb.l 5,0
                dc.l unk_700
                dcb.l 7,0
                dc.l unk_700
                dcb.l 3,0
                dc.l unk_700
off_F9A8:       dc.l off_70             ; DATA XREF: ROM:00017524↓o
                dcb.l 2,0
                dc.l 1, $10FFF0, $FFE21D10, $76660, $70000700
                dcb.l 2,0
                dc.l $665666, $70000000, $76776, 0
                dc.l $655556, $70000000, $6655666, 0
                dc.b   7
aEuu:           dc.b 'eUU`',0
                dcb.b   2,0                    ; align 4
                dc.b   6
aUvfp:          dc.b 'UVfp',0
                dc.w $70
                dc.b   7
aEuugp:         dc.b 'eUUgp',0
                dcb.b   1,0                    ; align 4
aUugp:          dc.b 'uUgp',0
                dcb.b   3,0                    ; align $10
                dc.l $7776665, $56670000, $76667000, 0
                dc.l $7777665, $56670000, $76677000, 0
                dc.l $777666, $66670000, $76777000, $7700000, $7666, $66607007
                dc.l $7707767, $77770000, $77007, $77770000, $76656, $66677000
                dc.l $77007, $77700000, $76555, $56677000, $77777, $77000000
                dc.l $765555, $66670000, $7000, $770, $7765556, $67666670
                dc.l 0
                dc.l dword_744+$2C
                dc.l $7766667, $76655666
                dcb.l 2,0
                dc.l $7766677, $76655555, $76567, $77770000, $7777706
                dc.l $6655557, $7755556, $77700007, $77700000, $66665667
                dc.l $7555677, 7, $77770000, $66666777, $7566777, 7, $77770000
                dc.l $66667777, $7777777, $776, $66600000, $7770000, $77770
                dc.l $76555, $76670000
                dcb.l 2,0
                dc.l $7765556, $75577000, $60000000, 7, $7765556, $75577000
                dc.l $60000000, 0
                dc.l $75555667, $76677007, $67700000, $776, $65577777
                dc.l $77777000, $65567000, $7755, $67707000, $7770000
                dc.l $76656670, $7756, $67707000, $7770000, $76676770
                dc.l $7777, $77700000, $70000, $7777770, $777
                dcb.l 2,0
                dc.l $70000
                dc.l dword_10010
                dc.l $FFF2FFE1, $1D0E0000, $77666600
                dcb.l 2,0
                dc.l $65555
                dc.b $66 ; f
                dc.b $60, 0, $76
                dc.b $55 ; U
                dc.b $50
                dcb.b 2,0
                dc.l off_64+1
aUuvfwfuug:     dc.b 'UUVfwfUUg`',0     ; DATA XREF: ROM:000256E4↓o
                                        ; ROM:00030054↓o ...
                dc.l byte_6555
aUufweuuff:     dc.b 'UUfweUUff',0      ; DATA XREF: ROM:00025880↓o
                dc.l byte_6555
aUuvvuuuvfg:    dc.b 'UUVvUUUVfg',0
                dc.b   0
aFuuufeuuuufg:  dc.b 'fUUUfeUUUUfg',0
                dc.w $776
                dc.b $65 ; e
aUffweuvgww:    dc.b 'UffweUVgww',0
                dc.b   7
aVfffgwevfgww:  dc.b 'vfffgweVfgww',0
                dc.b $76 ; v
aUfffwvffgww:   dc.b 'Ufffwvffgww',0
                dcb.b   1,0                    ; align 4
aUvwwwwvfwwww:  dc.b 'uVwwwwvfwwww',0
                dcb.b   1,0                    ; align 2
aUvfwwwfwwwww:  dc.b 'uVfwwwfwwwww',0
                dcb.b   1,0                    ; align 4
                dc.b $76 ; v
aUfwwwvgwwww:   dc.b 'UfwwwVgwwww',0
                dcb.b   1,0                    ; align 2
aWfvgvfvwwvwp:  dc.b 'wfVgvfVwwvwp',0
                dcb.b   1,0                    ; align $10
                dc.b   7
aWfffuvwwfvw:   dc.b 'wfffUVwwfVw',0
                dc.l dword_744+$33
aFeuufwfeffp:   dc.b 'feUUfwfeffp',0
                dcb.b 2,$77
                dc.b $66
                dc.b $66 ; f
                dcb.b 2,$55
                dc.b $66
                dc.b $77 ; w
                dc.b $66, $55, $56
                dc.b $66 ; f
                dc.b $70, 6, $65
                dc.b $55 ; U
aVfuuvfeuvfpvuugve:dc.b 'VfUUVfeUVfpvUUgveUVweUgwpeUfgvffgweVww',0
                dc.b $55 ; U
aUfwwfgwwffww:  dc.b 'Ufwwfgwwffww',0
                dc.b $55 ; U
aVfwwwwwwwwww:  dc.b 'Vfwwwwwwwwww',0
                dc.b $55 ; U
aFfwwwwwgwww:   dc.b 'ffwwwwwgwww',0
                dcb.b   1,0                    ; align 2
                dc.b $65 ; e
aFwwwwuufvwp:   dc.b 'fwwwwUUfvwp',0
                dcb.b   1,0                    ; align 4
                dc.b   6
aFwwvuuuuvwp:   dc.b 'fwwvuUUUvwp',0
                dc.l off_6664+3
aVfeuuggw:      dc.b 'vfeUUggw',0
                dcb.b   2,0                    ; align 4
                dc.l off_64+3
                dc.b $66 ; f
aVffgw:         dc.b 'Vffgw',0          ; DATA XREF: ROM:000BFFED↓o
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l $77766
                dc.b $67 ; g
                dcb.b 3,$77
                dcb.l 2,0
aWvwwwp:        dc.b 'wvwwwp',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l off_74+3
                dc.l $77000000, 0
                dc.l off_10008+1
                dc.l $FFF8FFE7, $130A0000, $BBBBBBB, 0
                dc.l dword_BBA0+$A
                dc.b $AA
                dc.b $AB, $BB, 0
                dc.l off_B8+3
                dc.l $BAAAAAAA, $ABB00000, $BBBAA99, $9999AABB, $BBAA
                dc.l $A9988889, $9AABB000, $BBAA9988, $88889AAA, $B000BAA9
                dc.l $98855588, $99AAB000, $BAA99555, $555589AA, $BB00BA99
                dc.l $85555555, $89AABB00, $BA998555, $555589AA, $BB00BA99
                dc.l $85555555, $89AABB00, $BAA98855, $55889AAA, $B000BAA9
                dc.l $98855889, $9AAAB000, $BAAA9988, $8899AAAA, $B000BBAA
                dc.l $A99999AA, $AAAB0000, $BBAAAAA, $AAAAAABB, $BB, $BAAAAAAA
                dc.l $ABB00000, $BBBBB, $BBBBBB00, 0
                dc.l $BBBBBB, 0
                dc.l byte_10006
                dc.l $FFF4FFF2, $D0C0000, $B, $BB000000, 0
                dc.l $B, $FFBB0000, 0
dword_FE1C:     dc.l $B, $EDEFBB00, $BBBB, $BBBBBBBB, $EDDDEFBB, $BFEE
                dc.l $EEEEEEEE, $EDCDDDEF, $BB00BEDD, $DDDDDDDD, $DDCCCDDD
                dc.l $EFB0BDDC, $DCDCCCCC, $CCCCCCCC, $DDFBBEED, $EDEDEDED
                dc.l $DDCCCDDD, $EFB0BFFF, $FFFFFFFE, $EDCDDDEF, $BB00BBBB
                dc.l $BBBBBBBB, $EDDDEFBB, 0
                dc.l $B, $EDEFBB00, 0
                dc.l $B, $FFBB0000, 0
                dc.l $B, $BB000000, 1, $4FFF8, $FFF11008, $E0000, 0
                dc.l $E0000
                dc.l dword_CFFC+4
dword_FEB8:     dc.l $FDF000, $DCD00, $EEDDDEE0, $D000, $FDF000, 0
                dc.l $E0000
                dc.l 0
                dc.l $E0000
dword_FEDC:     dcb.l 5,0               ; DATA XREF: ROM:00010A64↓o
                                        ; ROM:000116A8↓o ...
                dc.l dword_E000
                dc.l 0
                dc.l dword_CFFC+4
                dc.l $E0000
off_FF00:       dc.l $ECE00        ; DATA XREF: ROM:off_25554↓o
                                        ; ROM:00094B89↓o
                dc.l $EDE000, $EDCCCDE, $E0000, $ECE00, 0
                dc.l dword_CFFC+4
                dc.l 0
                dc.l dword_E000
                dc.l 0
                dc.l byte_10004
                dc.l $FFF8FFF1, $10080000, 0
                dc.b $E0
                dcb.b   7,0                    ; align $10
                dc.b $D0
                dc.l dword_D74+$8C
                dcb.b   1,0                    ; align 2
                dc.w $EED
                dc.b $CD
                dc.b $EE, 0, $EE
                dc.l $E0000000, $D000000E, 0
                dc.b $E0
                dcb.b   3,0                    ; align 4
dword_FF5C:     dcb.l 8,0               ; DATA XREF: ROM:00025ED8↓o
                                        ; ROM:00025F24↓o
                dc.b $E0
                dc.l dword_D74+$8C
                dcb.b   3,0                    ; align 4
                dc.b $E0
                dc.l dword_CF4+$C
                dcb.b   3,0                    ; align 4
                dc.b $D0
                dcb.b   1,0                    ; align 2
                dc.w $EDC
                dc.b $DE
                dcb.b   1,0                    ; align 2
                dc.w $EED
                dc.b $CD
                dc.b $EE, 0, $D
dword_FF98:     dc.l 0                  ; DATA XREF: ROM:000177E4↓o
                                        ; ROM:000289D8↓o
                dc.l $D000000E, 0
                dc.b $E0
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.b $E0
                dcb.b   3,0                    ; align $10
dword_FFB0:     dc.l 1, $4FFF8, $FFF11008, 0
                                        ; DATA XREF: ROM:000253A4↓o
                                        ; ROM:000C2FAC↓o
                dc.l off_F000
                dc.l $E0000
off_FFC8:       dc.l dword_E000         ; DATA XREF: ROM:off_C5B00↓o
                                        ; ROM:00025580↓o
off_FFCC:       dc.l $D0000          ; DATA XREF: ROM:000175EC↓o
                                        ; ROM:00017628↓o ...
                dc.b   0
                dc.b $FE
                dc.b $EE
                dc.b $F0
                dc.b  $E
                dc.b $DC
                dc.b $DE
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $E0
                dc.b   0
                dc.b   0
                dc.b  $D
                dc.b   0
                dc.b   0
                dcb.b 2,0
word_FFE2:      dc.w $F000              ; DATA XREF: ROM:off_C1728↓o
off_FFE4:       dc.l $E0000          ; DATA XREF: ROM:off_C16C8↓o
                                        ; ROM:000C2FA0↓o ...
dword_FFE8:     dc.l 0                  ; DATA XREF: ROM:000A1A74↓o
                                        ; ROM:000A3084↓o ...
dword_FFEC:     dc.l 0                  ; DATA XREF: ROM:000C2F88↓o
                                        ; ROM:off_C3182↓o ...
dword_FFF0:     dcb.l 2,0               ; DATA XREF: ROM:000C2FDC↓o
                                        ; ROM:000C3000↓o ...
off_FFF8:       dc.l $F0000          ; DATA XREF: ROM:00099E60↓o
byte_FFFC:      dc.b 0                  ; DATA XREF: ROM:off_A1824↓o
                                        ; ROM:off_A182C↓o ...
byte_FFFD:      dcb.b 2,0               ; DATA XREF: ROM:off_A1420↓o
                                        ; ROM:off_A1460↓o ...
byte_FFFF:      dc.b 0                  ; DATA XREF: ROM:00025A4C↓o
                                        ; ROM:00025A90↓o ...
off_10000:      dc.l $E0000          ; DATA XREF: ROM:0000B2D0↑o
                                        ; ROM:0000D238↑o ...
byte_10004:     dc.b 0                  ; DATA XREF: ROM:00006CD0↑o
                                        ; ROM:0000FF28↑o ...
byte_10005:     dc.b 0                  ; DATA XREF: ROM:off_C8CF0↓o
                                        ; ROM:off_C8CFE↓o
byte_10006:     dc.b 0                  ; DATA XREF: ROM:0000FDF8↑o
                                        ; ROM:0002DEA8↓o ...
byte_10007:     dc.b 0                  ; DATA XREF: ROM:off_C8D28↓o
                                        ; ROM:off_C8D36↓o
off_10008:      dc.l $E0000          ; DATA XREF: ROM:00005E10↑o
                                        ; ROM:000191C0↓o ...
dword_1000C:    dc.l 0                  ; DATA XREF: ROM:00003ED8↑o
                                        ; ROM:00005804↑o ...
dword_10010:    dc.l $FDF000, $E00F, $EEDCDEEF, $ECE00, $FDF000, $E000
                                        ; DATA XREF: ROM:000016DC↑o
                                        ; ROM:00002288↑o ...
off_10028:      dc.l $E0000          ; DATA XREF: ROM:000C36EC↓o
                                        ; ROM:off_CF04E↓o ...
dword_1002C:    dc.l 0                  ; DATA XREF: ROM:000C36FC↓o
                                        ; ROM:00039494↓o
                dc.l $E0000
dword_10034:    dc.l 0                  ; DATA XREF: ROM:000C28DC↓o
                dc.l $F0000
                dc.l off_10008+1
dword_10040:    dc.l $FFF4FFEC, $150C0000, $233, $44000000, 0
                                        ; DATA XREF: ROM:rom_tileset_trapped_alive↓o
                                        ; ROM:000C5E34↓o ...
off_10054:      dc.l off_20+2           ; DATA XREF: ROM:000C5F18↓o
a3330:          dc.b '3330',0
                dc.b   0
                dc.b   0
unk_1005F:      dc.b   0                ; DATA XREF: ROM:000C5E84↓o
dword_10060:    dc.l 2, $23333333, $20000000, 2, $46444444, $32000000
                                        ; DATA XREF: ROM:000C3690↓o
                                        ; ROM:000C1C4C↓o ...
                dc.l $24, $65644222, $43000000, $23, $46442655, $23000000
                dc.l $23, $34427577, $62000000, $23, $33227571, $62000200
                dc.l $23, $33227515, $62000220, $212, $33327511, $62000242
                dc.l $22222341, $233AA355, $81000234, $23444442, $212BB378
                dc.l $58900034, $22343443, $11121BBB, $BB000023, $31234344
                dc.l $20000000, $B2, $B2123234, $30000000, $889, $B3213324
                dc.b $43
byte_10101:     dcb.b 3,0               ; DATA XREF: ROM:rom_ring_collected_anim_frames↓o
                dc.l dword_808+$79
                dc.b $12
                dc.b $22, $13, $32
dword_1010C:    dc.l $43000000, $891, $232, $43000000, $891, $23, $23000000
                                        ; DATA XREF: ROM:000C20BC↓o
                dc.l $8B1, 2, $22000000, $110, 0
                dc.b $20
                dcb.b   3,0                    ; align $10
                dc.l 1, $9FFF4, $FFED130C, 0
                dc.b   2
                dc.b $33, $44, 0
                dcb.l 2,0
dword_1015C:    dc.l $223333, $33300000, 2, $40022333, $33332000, $24
                dc.l $40024644, $44443200, $224, $40246564, $42224300
                dc.l $2424, $40234644, $26552300, $2324, $43233442, $75776200
                dc.l $2324, $43233322, $75716200, $2323, $43233322, $75156200
                dc.l $2333, $44123332, $75116200, $2002233, $4421233A
                dc.l $A3558100, $2231233, $3442112B, $B3785890, $2344112
                dc.l $33431112, $1BBBBB00, $234421, $23332000, 0
                dc.l $1BB2223, $33322000, 0
                dc.b $1B
byte_10201:     dc.b $88, $21, $11      ; DATA XREF: ROM:rom_ring_anim_frames↓o
                dc.b $33 ; 3
                dc.b $22
                dcb.b 2,0
                dc.l 0
                dc.b   1
                dc.b $B9, $8B, $22
                dc.l $22200000, 0
                dc.l byte_1B899
dword_1021C:    dc.l $10000000, 0       ; DATA XREF: ROM:000C22C4↓o
                                        ; ROM:000C2350↓o
                dc.l dword_1100+$1B
                dcb.l 2,0
                dc.l off_10008+1
                dc.l $FFF4FFEB, $160C0000
                dcb.l 2,0
                dc.l $B00000
                dcb.l 2,0
                dc.b  $A
                dc.b $B0
                dcb.b 2,0
                dc.l 0
                dc.l $BBBBBB, $AAB00000, 0
                dc.l $BAAAAAA, $AB000000, 0
                dc.b $BA
                dc.b $AA, $8A, $AA
dword_10274:    dc.l $AB000000, $B, $AAA85AAA, $AAB00000, $B, $AAAA88BB
                dc.l $BAA00000, $B, $AAAAAA75, $57A0B000, $B, $BAAAAB67
                dc.l $16A0BB00, $BB15, $5BAAAB51, $56B0B8B0, $BBAAA1, $55BAAB57
                dc.l $16B0BA8B, $BBAAA88A, $157AAAA5, $5B901BAA, $AAAA8A8A
                dc.l $A167AAAA, $985901BA, $A1BAAAAA, $AA167BBB, $1BBB001B
                dc.l $A1BAAAAA, $AAB77111, 1, $BB1BAAAA, $AAAB7000, 0
dword_102FC:    dc.l $11B1BAAA, $ABAAB000, 1, $B98B1BBA, $AABAAB00, 1
                                        ; DATA XREF: ROM:000C21D4↓o
                dc.l $981111BB, $BAA1AAB0, 1, $98000000, $BBBA1AAB, 1
                dc.l $B5000000, $BBB11B, 0
                dc.b $10
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b   0
                dc.b   9
                dc.b $FF
                dc.b $F4
                dc.b $FF
                dc.b $EB
                dc.b $16
                dc.b  $C
                dc.b   0
                dc.b   0
                dc.b   0
unk_1034F:      dc.b   0                ; DATA XREF: ROM:000C1FB8↓o
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l off_B0
                dcb.l 2,0
                dc.l dword_AA0+$10
                dc.l 0
                dc.l off_B8+3
dword_1036C:    dc.l $BBBBAAB0, $BB000, $BAA, $AAAAAB00, $1AB00, $BAAA
                                        ; DATA XREF: ROM:000C233C↓o
                dc.l $8AAAAB00, $1AAB0, $BAAA8, $5AAAAAB0, $B1AAB, $BAAAA
                dc.l $88BBBAA0, $BA1AA, $B00BAAAA, $AA7557A0, $B00BBABA
                dc.l $AB1BBAAA, $AB6716A0, $BB00BAAB, $AAA15BAA, $AB5156B0
                dc.l $B8B0BBAA, $AAAA15BA, $AB5716B0, $BA8BBBAA, $AAAAA56A
                dc.l $AAA55B90, $1BAAABBA, $AAA88756, $AAAA9859, $1BAA1BA
                dc.l $AAAA8A56, $7BBB1BBB, $1BA11B, $AAA8AA56, $71110000
                dc.l $1BB11, $BAAAAA67, $70000000, $11B1, $1BBAA771, 0
                dc.l byte_1B98B
                dc.l $1BBBB110, 0
                dc.l byte_19811
                dc.b $11
                dc.b $11, $10, 0
                dc.l 0
                dc.l unk_19800
                dcb.l 2,0
                dc.l dword_1B500
                dcb.l 2,0
                dc.l dword_FA0+$60
                dcb.l 2,0
                dc.l off_10008+1
dword_10458:    dc.l $FFF8FFEA, $160A0000, $BA, $AB000000, $70, $BBBA85A0
                dc.l 0
dword_10474:    dc.l $67BBAAA, $AAA00000, $657B, $BB776556, $77000006
                                        ; DATA XREF: ROM:000602DC↓o
                dc.l $5571B766, $55555670, $755571, $76655557, $17670075
                dc.l $55617655, $55765657, $755561, $76555575, $71571076
                dc.l $56561465, $55651157, $15176565, $71765666, $15671671
                dc.l $76765717, $659A7160, $17651757, $7671769A, $79590176
                dc.l $61757767, $177111BB, $177667, $7776711B, $A0000001
                dc.l $77466555, $710BB000, $1777, $46671000, 0
dword_10500:    dc.l $1777771, 0        ; DATA XREF: ROM:000C2044↓o
                dc.l dword_BB04+$D
                dc.b $11
byte_1050D:     dc.b $10                ; DATA XREF: ROM:000C1F40↓o
                                        ; ROM:000C1F90↓o
                dcb.b 2,0
                dc.l 0
                dc.b $1B
                dc.b $9B
                dcb.b 2,0
                dc.l 0
                dc.l dword_1B8+1
                dc.l $8B000000, 0
                dc.l $1B9800, 0
dword_10530:    dc.l 1, $11000000, 1, $9FFF8, $FFE9150A, 0
                                        ; DATA XREF: ROM:000C2378↓o
                dc.l $BAAB00, 0
                dc.l byte_BBB9+1
                dc.b $85
                dc.b $A0
                dcb.b 2,0
dword_10558:    dc.l $B, $BAAAAAA0, 0   ; DATA XREF: ROM:000C274C↓o
                dc.l $BBB77
                dc.l $65567700, 0
                dc.b $B7
aFuuvp:         dc.b 'fUUVp',0
                dc.l off_74+2
                dc.b $65
                dc.l $55571767, 0
                dc.b $76 ; v
aUuvvw:         dc.b 'UUvVW',0
                dc.l off_74+2
                dc.b $55
dword_10590:    dc.l $55757157, $10000000, $74655565, $11571500, $1776
                dc.l $56661567, $16500000, $7617659A, $71601765, $57556561
                dc.l $769A7959, $1766755, $55561771, $11BB0017, $71465655
                dc.l $611BA000, $17711, $6565574B, $B0000000, $17771656
                dc.l $55700000, $BBB177, $77176557, $1B, $9B111111, $76557000
                dc.l $1B98B, $111, $10000000, $1B980000, 0
                dc.l asc_110+1          ; "C)SEGA 1993.SEP"
                dc.l 0
                dc.l 1, $9FFF4, $FFEE130C, $5000
                dcb.l 2,0
                dc.l dword_4FFC+4
                dc.l dword_744+$33
dword_10634:    dc.l $77700000, $575000, $7655, $55670000, $576600, $7555
                dc.l $71167000, $717600, $76557, $65567000, $111760, $75557
                dc.l $57157000, $111176, $75557, $51557000, $50111177
                dc.l $60075556, $51167000, $65111117, $71765556, $61785900
                dc.l $76011111, $77176558, $A5988800, $17011111, $17717655
                dc.l $566BB800, $11701111, $11171765, $66770000, $11111BB
                dc.l $11111176, $67700000, $111119, $B1111117, $77000000
                dc.l $1BB98, $B1111100, 0
                dc.l dword_1B38+$51
                dc.b $11
                dc.b $11, $10, 0
                dc.l 0
                dc.l dword_1B8+1
                dc.l $11000000, 0
                dc.l $15, $10000000, 0
                dc.l 1
                dcb.l 2,0
                dc.l off_10008+1
                dc.l $FFF4FFEE, $130C0000, 0
                dc.l $7777770
                dcb.l 2,0
                dc.b $76 ; v
                dcb.b 2,$55
                dc.b $67
                dcb.l 2,0
                dc.l $75557116, $70000000, 7, $65576556, $70000000, 7
                dc.l $55575715, $70000000, 7, $55575155, $70000500, 7
                dc.l $55565116, $70000650, $76, $55566178, $59000760, $711117
                dc.l $6558A598, $88000170, $71117771, $7655566B, $B8000117
                dc.l $11177467, $17656677, $11, $11777746, $71766770, 1
                dc.l $11177176, $71177700, $B, $11117717, $67100000, $B
                dc.l $9B111771, $76700000, $B8, $B1711177, $17670000, $B89
                dc.l $10111117, $51550000, $B51, 0
                dc.l $75755000, $110
                dcb.l 2,0
                dc.l 1, $4FFFA, $FFF30C06, $DDDDD
                dc.b $D0
off_10801:      dc.l $DDCCC             ; DATA XREF: ROM:rom_level_data_BG_tile_brushes_options↓o (pixels, not a pointer: IDA took them for loc_DDCCC)
                                        ; ROM:000BDFC0↓o ...
                dc.b $CC, $CD, $D0
                dc.b  $D
                dc.b $CC
                dcb.b 2,$CD
                dc.l $DCD0DDCC, $DCDDDDDD, $DCCDCDDD, $DDDDDCDC
asc_1081C:      dcb.b 3,$DD             ; DATA XREF: ROM:0009D104↓o
                                        ; ROM:000A3126↓o ...
                dc.b $CD, $DC, $CD
                dcb.b 2,$DD
                dcb.b 2,$CD
                dc.b $DC
                dcb.b 2,$DD
                dcb.b 2,$DC
                dc.b $CD, $DD, $CD, $DD, $CD, $CC, $DD, $D, $DD
                dcb.b 2,$DC
                dc.b $CD, $D0, $D
                dcb.b 4,$DD
                dc.b $D0, 0
                dc.b $D
                dc.b $DD
                dc.b $DD, $D0, 0
                dc.l dword_40024
                dc.l $FFE8FFD1, $200EFFE8, $FFF20E0E, $8FFD3, $1E080008
                dc.l $FFF20C08
                dcb.l 2,0
                dc.l $E, $E0000000
                dcb.l 2,0
                dc.l $DD000
                dc.l 0
off_10880:      dc.l off_E0             ; DATA XREF: ROM:0009B578↓o
                                        ; ROM:0009B584↓o ...
                dc.l off_EC
                dc.b $CE
                dcb.b   3,0                    ; align 4
                dc.b  $F
                dcb.b   3,0                    ; align $10
                dc.b  $D
                dc.b $CD
                dcb.b 2,0
                dc.l $EDCCCCDE, $E00, $E0, $EC, $CE000000, $D000000, 0
                dc.l $DD000
                dc.l dword_ECF8+$E8
                dc.l 0
                dc.l $E, $E000000E, $DCDE0000, $E0000000, 0
                dc.l $FEDDCCCD, $DEF0D000, 0
                dc.l $E, $DCDE000E, $CE000000, 0
                dc.l dword_ECF8+$E8
                dc.l $EDCCCDE
                dcb.l 2,0
                dc.b  $D
                dc.l dword_E94+$3A
unk_10901:      dc.b   0                ; DATA XREF: ROM:0009B5B4↓o
                                        ; ROM:0009B600↓o
                dc.b   0
                dc.b   0
                dc.l 0
                dc.l dword_D74+$8C
                dc.l dword_CFFC+4
                dcb.l 2,0
                dc.b  $F
                dcb.b   3,0                    ; align 4
                dc.b $E0
                dcb.b   3,0                    ; align $10
                dcb.l 5,0
                dc.l $E000000
                dcb.l 2,0
                dc.l dword_DC50+$80
                dcb.b   12,0                   ; align $10
dword_10950:    dc.l $E000000
                dcb.l 9,0
                dc.l $E00000
                dcb.l 2,0
                dc.l off_D0
                dcb.l 3,0
                dc.l $ECE0000
                dcb.l 2,0
                dc.l dword_DC50+$7C
                dc.b $DE
                dcb.b   11,0                   ; align $10
                dc.l $ECE0000
                dcb.l 2,0
                dc.l off_D0
                dcb.l 3,0
                dc.l $E00000
                dcb.l $A,0
                dc.l $E000000
                dcb.l 2,0
                dc.l dword_DC50+$80
                dcb.l 3,0
                dc.l $E000000
                dcb.l 2,0
                dc.l dword_EF4+$C
                dc.l dword_E000
                dcb.b   8,0                    ; align $10
                dc.l $E000000, $D0000000, 0
                dc.l dword_CF4+$C
                dc.l $ECE00
                dcb.l 2,0
                dc.l $EDE00EDC, $CCDE0000, 0
                dc.l $EDCDE
                dc.l $ECE00
                dc.l 0
                dc.l dword_FEDC+1
                dc.l $CCCDDEF0, $D0000000, 0
                dc.l $EDCDE
                dc.l dword_E000
                dcb.l 2,0
                dc.l $EDE00000, 0
                dc.l $EE000
                dc.l dword_CF4+$C
                dc.l 0
                dc.l $D, $D0000000, $E000000, $E00000, $ECCE00, $F00, $DCD
                dc.l $EDCC, $CCDE0000, 0
                dc.l $E00000, $ECCE00
                dcb.l 2,0
                dc.l $D, $D0000000
                dcb.l 2,0
                dc.l $EE000
                dc.l $E000000, 0
                dc.b $DC
                dc.b $D0
                dcb.b 2,0
                dc.l $F00000, $E000000, $E00000, 0
                dc.l $D00000, 0
                dc.l $EDE0000, $E0000, $EDCDE000, $D0FED, $DCCCDDEF, $ECE000
                dc.l $EDCDE000, $EDCCCDE0, $EDE0000, $ECE000, $D00000
                dc.l $D0000, $E00000, $E0000, $F00000
                dcb.l 3,0
                dc.l $E00000, 0
                dc.b  $D
                dc.b $CD
                dcb.b 2,0
                dc.l 0
                dc.l $E00000
                dcb.l 5,0
                dc.l dword_D74+$8C
                dc.l 0
                dc.l dword_CF4+$C
                dc.l 0
                dc.l dword_ECE0
                dc.l 0
                dc.b   0
                dc.b $ED
                dc.b $CC
                dc.b $CD
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l dword_ECE0
                dc.l 0
                dc.l dword_CF4+$C
                dc.l 0
                dc.l dword_D74+$8C
                dcb.l 5,0
                dc.l $E00000, 0
                dc.b  $D
                dc.b $CD
                dcb.b 2,0
                dc.l 0
                dc.l $E00000, $E0000, $F00000, $D0000, $E00000, $ECE000
                dc.l $D00000, $EDCCCDE0, $EDE0000, $ECE000, $EDCDE000
                dc.l $D0FED, $DCCCDDEF, $E0000, $EDCDE000, 0
                dc.l $EDE0000, 0
                dc.l $D00000, $E000000, $E00000, $DCD00000, $F00000, $E000000
                dc.l 0
                dc.l dword_40024
                dc.l $FFE8FFD1, $2010FFEC, $FFF10F0E, $8FFD1, $20080008
                dc.l $FFF10F06, 0
                dc.l off_E0
                dc.l $D, $D0000000, 0
                dc.l off_D0
                dc.l off_EC+1
                dc.b $DE
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l dword_E94+$3A
                dc.l dword_E94+$48
                dc.b $CD
                dc.b $E0
                dcb.b 2,0
                dc.l 0
                dc.l $EDCCC
                dc.l $DEFEDDCC, $CCDDEFED, 0
                dc.l dword_E94+$3A
                dc.l dword_E94+$48
                dc.b $CD
                dc.b $E0
                dcb.b 2,0
                dc.l 0
                dc.l dword_F0B4+$1C
                dc.l off_EC+1
                dc.b $DE
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l dword_E000+$E0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $D
                dc.b $D0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $E
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $D0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $E
                dc.b $E0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $DC
                dc.b $D0
                dc.b   0
                dc.b  $E
                dc.b $DE
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $F
                dc.b $F0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $E
                dc.b   0
                dc.b   0
                dc.b $ED
                dc.b $CD
                dc.b $E0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $F
                dc.b $ED
                dc.b $DC
                dc.b $CC
                dc.b $DD
                dc.b $EF
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $FE
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l $EDCDE0
                dcb.l 3,0
                dc.l $EDE00
                dcb.l 2,0
                dc.l dword_D74+$8C
                dc.l dword_CFFC+4
                dcb.l 2,0
                dc.l dword_CF4+$C
                dc.l dword_E000
                dcb.l 2,0
                dc.l dword_ECE0
                dc.l off_F000
                dcb.l 2,0
                dc.l $EDCCCD, $E0000000
                dcb.l 2,0
                dc.l dword_ECE0
                dcb.l 3,0
                dc.l $F00D00
                dcb.l 3,0
                dc.l $E00E00
                dcb.l 3,0
                dc.l $D00000
                dcb.l 3,0
                dc.l $EDE0000
                dcb.l 3,0
                dc.l $EDCDE000
                dcb.l 3,0
                dc.b $DC
                dc.b $CC, $DD, $EF
                dcb.b   12,0                   ; align $10
                dc.l $EDCDE000
                dcb.l 3,0
                dc.b  $E
                dc.b $DE
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l $D00000
                dcb.l 3,0
                dc.l $E00E00
                dcb.l 3,0
                dc.l $F00D00
                dcb.l 3,0
                dc.l dword_ECE0
                dcb.l 3,0
                dc.l $EDCCCD, $E0000000
                dcb.l 2,0
                dc.l dword_ECE0
                dc.l off_F000
                dcb.b   8,0                    ; align $10
                dc.b  $D
                dcb.b   3,0                    ; align 4
                dc.b $E0
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l dword_D74+$8C
                dc.l dword_CFFC+4
                dcb.l 2,0
                dc.l $E, $DE000000
                dcb.l 2,0
                dc.l $EDCDE0
                dcb.l 2,0
                dc.l $FEDDC
                dc.b $CC
                dc.b $DD, $EF, 0
                dc.l 0
                dc.l $FE0E00, $EDCDE0
                dcb.l 2,0
                dc.b $DC
                dc.b $D0, 0, $E
                dc.b $DE
                dcb.b   3,0                    ; align 4
                dc.l $FF000
                dc.l dword_D74+$8C
                dc.l dword_CFFC+4
                dc.l $E, $E0000000, 0
                dc.b $E0
                dc.b $E0
                dcb.b 2,0
                dc.l $DD000
                dc.l 0
                dc.l dword_F0B4+$1C
                dc.l off_EC+1
                dc.l $DE000000, 0
                dc.l $ECE0000, $EDCCDE0, 0
                dc.l $EDCCC
                dc.l $DEFEDDCC, $CCDDEFED, 0
                dc.l $ECE0000, $EDCCDE0, 0
                dc.l off_D0
                dc.l off_EC+1
                dc.b $DE
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l $E00000, $DD000, $E00, 0
                dc.l dword_CF4+$C
                dc.l 0
                dc.l dword_ECE0
                dc.l 0
                dc.l dword_CC80+$4D
                dc.l $E0000000, $ECE0, 0
                dc.l dword_CF4+$1B
                dc.l 0
                dc.l dword_D74+$9A
                dc.l 0
                dc.l $D, $E0, $ED, $E0000DCD, $EDC, $DE0000E0, $DDCC, $CDDEF000
                dc.l $EDC, $DE000000, $ED, $E0000000, $D, $E0, $E, $D0
                dc.l $F, $ECE, 0
                dc.l $EDCCC
                dc.b $DE
                dcb.b   3,0                    ; align 4
                dc.l dword_E94+$3A
                dc.l 0
                dc.l off_D0
                dc.b  $F
                dcb.b   3,0                    ; align 4
                dc.l off_E0
                dc.l $E000000, 0
                dc.b  $D
                dcb.b   7,0                    ; align $10
                dc.l $EDE00000, $E, $DCDE0000, $FEDD, $CCCD0000, $E, $DCDE0000
                dc.l 0
                dc.l $EDE00000, 0
                dc.b  $D
                dcb.b   3,0                    ; align 4
                dc.l off_E0
byte_11000:     dc.b $E, 0              ; DATA XREF: ROM:0001B314↓o
                                        ; ROM:0001B738↓o
word_11002:     dc.w 0                  ; DATA XREF: ROM:00001F0C↑o
                dc.l off_D0
                dc.b  $F
                dcb.b 2,0
byte_1100B:     dc.b 0                  ; DATA XREF: ROM:0000B2A0↑o
                dc.l dword_E94+$3A
                dc.l 0
                dc.l $EDCCC
                dc.b $DE
                dc.l dword_EF4+$C
                dcb.b   1,0                    ; align 2
                dc.w $ECE
                dc.l $E, $D0, $D0000, $E000ED, $E0000000, $EDCDE00, $DDCC
                dc.l $CDDEF000, $EDCDE00, $E000ED, $E0000DCD, $D0000, $E00E0E
                dc.l 0
                dc.b  $D
                dc.b $F
                dcb.b 2,0
                dc.l dword_ECE0
                dc.l 0
                dc.l $CCCDE000, $ECE0, 0
                dc.b  $D
                dcb.b   3,0                    ; align 4
                dc.l dword_D74+$8C
                dc.l 0
                dc.l dword_40024
                dc.l $FFE8FFD1, $2010FFE8, $FFF10F10, $8FFD1, $20080008
                dc.l $FFF10F08, 0
                dc.l off_D0
                dcb.l 3,0
                dc.l dword_E94+$4A
                dcb.l 3,0
                dc.l dword_ECF8+$D5
                dc.b $E0
                dc.l dword_E94+$4C
                dc.l dword_D74+$8C
                dcb.b   3,0                    ; align 4
                dc.b  $F
                dc.b $ED, $DC, $CC
                dc.l $DDEF00DC, $CD00FEDD, 0
                dc.l dword_ECF8+$D5
                dc.b $E0
                dc.l dword_E94+$4C
                dc.l dword_D74+$8C
                dcb.b   1,0                    ; align 2
                dc.w $E00
                dc.l dword_E94+$4A
                dcb.l 2,0
                dc.l dword_CF4+$C
                dc.l off_D0
dword_11100:    dcb.l 2,0               ; DATA XREF: ROM:00004D34↑o
                                        ; ROM:00008318↑o ...
                dc.l dword_ECE0
                dc.l off_E0
byte_11110:     dc.b 0                  ; DATA XREF: ROM:00003130↑o
                                        ; ROM:0002DD54↓o ...
byte_11111:     dcb.b 3,0               ; DATA XREF: ROM:00001DF0↑o
                                        ; ROM:00004920↑o ...
                dc.l 0
dword_11118:    dc.l $EDCCCD, $E00000F0 ; DATA XREF: ROM:00034120↓o
                                        ; ROM:00011870↓o ...
                dcb.l 2,0
                dc.l dword_ECE0
                dc.l dword_E000
                dcb.l 2,0
                dc.l dword_CF4+$C
                dc.l $DCD00
                dcb.l 2,0
                dc.l dword_D74+$8C
                dc.l dword_E000
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l dword_CF4+$C
                dcb.l 2,0
                dcb.b 2,0
word_11176:     dc.w 0                  ; DATA XREF: ROM:0000D1E4↑o
                dc.l dword_ECF8+$E8
                dcb.l 3,0
                dc.l $EDCDE
                dcb.l 3,0
                dc.l $FEDDCCCD, $DEF00000
                dcb.l 2,0
                dc.l $EDCDE
                dcb.l 3,0
                dcb.b 2,0
                dc.b $ED
byte_111BB:     dc.b $E0                ; DATA XREF: ROM:00007798↑o
                dcb.l 3,0
                dc.l dword_CF4+$C
dword_111CC:    dcb.l 3,0               ; DATA XREF: ROM:0001B558↓o
                dc.l dword_D74+$8C
                dcb.l 3,0
                dc.l dword_EF4+$C
                dcb.l 3,0
                dc.l $E00000
                dcb.l 3,0
                dc.b  $D
                dc.b $CD
                dcb.b 2,0
                dcb.l 3,0
dword_11218:    dc.l $E00000            ; DATA XREF: ROM:000133D0↓o
                                        ; ROM:00032B10↓o ...
                dcb.l 3,0
                dc.l dword_EF4+$C
dword_1122C:    dcb.l 3,0               ; DATA XREF: ROM:000319B4↓o
                                        ; ROM:00032440↓o ...
                dc.l dword_D74+$8C
                dcb.l 3,0
                dc.l dword_CF4+$C
                dcb.l 3,0
                dc.l dword_ECF8+$E8
                dcb.l 3,0
                dc.l $EDCDE
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $FE
                dc.b $DD
                dc.b $CC
                dc.b $CD
                dc.b $DE
                dc.b $F0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l $EDCDE
                dcb.b   4,0                    ; align $10
                dc.b 0
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l dword_ECF8+$E8
                dcb.l 3,0
                dc.l dword_CF4+$C
                dcb.l 7,0
                dc.l dword_D74+$8C
                dc.l dword_E000
                dcb.l 2,0
                dc.l dword_CF4+$C
                dc.l $DCD00
                dcb.l 2,0
                dc.l dword_ECE0
                dc.l dword_E000
                dcb.l 2,0
                dc.l $EDCCCD, $E00000F0
                dcb.l 2,0
                dc.l dword_ECE0
                dc.l off_E0
                dcb.l 2,0
                dc.l dword_CF4+$C
                dc.l off_D0
                dcb.l 2,0
                dc.l dword_D74+$8C
                dc.l dword_E94+$4A
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l dword_ECF8+$D5
                dc.b $E0
                dc.l dword_E94+$4C
                dc.l dword_D74+$8C
                dcb.b   3,0                    ; align 4
                dc.b  $F
                dc.b $ED, $DC, $CC
                dc.l $DDEF00DC, $CD00FEDD, 0
                dc.l dword_ECF8+$D5
                dc.b $E0
                dc.l dword_E94+$4C
                dc.l dword_D74+$8C
                dcb.b   3,0                    ; align 4
                dc.l dword_E94+$4A
                dcb.l 3,0
                dc.l off_D0
                dcb.l 2,0
                dc.b  $D
                dcb.b   7,0                    ; align $10
                dc.l $EDE00000, 0
                dc.b $DC
                dc.b $DE
                dcb.b 2,0
                dcb.b   4,0                    ; align $10
                dc.l $CCCDDEF0, 0
                dc.b $DC
                dc.b $DE
                dcb.b 2,0
                dcb.b   4,0                    ; align $10
                dc.l $EDE00000, $E00000, $D000000, $D00000, $E000000, $ECE0000
                dc.l $F00000E, $DCCCDE00, $E0000, $ECE0000, $DCD000, $D00000
                dc.l $E0000, $E00000
                dcb.l 3,0
                dc.l $D00000, 0
                dc.l $EDE0000, 0
                dc.l $EDCDE000, $FED, $DCCCDDEF, 0
                dc.l $EDCDE000, 0
                dc.l $EDE0000, 0
                dc.l $D00000, 0
                dc.l $E00000, 0
                dc.l $F00000, 0
                dc.l dword_D74+$8C
                dc.l 0
off_11444:      dc.l dword_DC50+$80     ; DATA XREF: ROM:0001BB40↓o
                dc.l 0
                dc.l dword_D74+$8C
                dc.l 0
                dc.l $F00000, 0
                dc.l $E00000, 0
                dc.l $D00000, 0
                dc.l $EDE0000, 0
                dc.l $EDCDE000, $FED, $DCCCDDEF, 0
                dc.l $EDCDE000, 0
                dc.l $EDE0000, 0
                dc.l $D00000
                dcb.l 2,0
                dc.l $E0000
                dc.l $E00000, $DCD000, $D00000, $E0000, $ECE0000, $F00000E
                dc.l $DCCCDE00, $E000000, $ECE0000, $D000000, $D00000
                dc.l $EDE00000, $E00000, $DCDE0000, 0
                dc.l $CCCDDEF0, 0
                dc.b $DC
                dc.b $DE
                dcb.b 2,0
                dcb.b   4,0                    ; align $10
                dc.l $EDE00000, 0
                dc.b  $D
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l byte_10004
                dc.l $FFF0FFF9, $8100DCC, $DF00DCCD, $F0DCCDF0, $DDCCDF00
                dc.l $DCCDDCFF, $F00DCFFF, $DCFFDDF, $DCFFDDFD, $CFFFDCF0
                dc.l $DCF00, $DCF0DDF, $DCF0DDFD, $CF00FDDD, $DF0DDF00
                dc.l $DDF0DDF, $DDDDDF0D, $DDDF0FFF, $DDFDDF00, $DDF0DDF
                dc.l $DDF0DDFD, $DFF00000, $DDFDDF00, $DDF0DDF, $DDF0DDFD
                dc.l $DF00DDDD, $DF0FDDDD, $FFDDDDF0, $DDF0DDF0, $DDDDFFFF
                dc.l $F000FFFF, $FFFF00, $FF00FF00, $FFFF0001, $CFFF0
                dc.l $FFE91510, $EEEEE, $EFF00000
                dcb.l 2,0
                dc.l $EDDCCD, $DEF00000
                dcb.l 2,0
                dc.l $EDCCDD, $EF000000
                dcb.l 2,0
                dc.l $EDCCDD, $EF000000, $E, $DCCDE000, $EDCDDE, $F0000000
                dc.l $E, $DCDEF000, $EDDDDE, $F0000FEE, $FF00000E, $CDDF0000
                dc.l $ECDEF, $EECCD, $DDFF000E, $CDEF0000, $EDDEF, $ECFF00
                dc.l $DDF0FD, $DDF00000, $EDEF0, $ECF00EE, $EF00DFED, $DEF00000
                dc.l $EEEF0, $EDF0DCC, $CDDFF0ED, $DCDDDEF0, $FF00, $EDF0ECEF
                dc.l $DD00EC, $CDDDDEF0, 0
                dc.l $ECF0DDFF, $F0EDF0ED, $DDDDEF00, $EEE00, $EDF0EDDC
                dc.l $EF0DE0FF, $FCDDEF00, $ECCDF0, $EDEFEDCC, $DF0DE000
                dc.l $DDEF000, $ECDDF0, $DDE0EDD, $F0EDE000, $CDEF000
                dc.l $EDDDF0, $DDEFFF, $DDF000, $EDEF0000, $FFF00, $DDDDD
                dc.l $DDDF0000, $CDEF0000, 0
                dc.l dword_FEDC+1
                dc.b $DE
                dc.b $F0
                dcb.b 2,0
                dc.l $DDF00000, 0
                dcb.b 3,0
byte_116BB:     dc.b $FF                ; DATA XREF: ROM:0000B44C↑o
                dc.l $F0000000, $DEF00000
                dcb.l 2,0
                dc.l $E, $DF000000
                dcb.l 2,0
                dc.l $E, $F0000000, $1000C, $FFF0FFEB, $1510000F, $EEEF0000
                dc.l $EDDDEFF0, 0
                dc.l dword_FA0+$4E
                dc.b $DD
                dc.b $EF, 0, $D
                dc.l $DCCCDDEF, 0
                dc.l dword_EED0+$C
                dc.b $CD
                dc.b $EF, 0, $DC
                dc.l $FFFFFFDE, $F0000000, $EDCC, $DDEF0FDF, $F0DDEF0D
                dc.l $E0000000, $ECC, $DDEF0ECF, $DCCDE0D, $DF000EDC, $CDEF0EDC
                dc.l $DDEF0ECF, $ECDDEF0, $DE000ECC, $DEF000ED, $DDEF0FDF
                dc.l $FFDDF0, $DE00ECCD, $EF0000ED, $CDEF00DD, $F00EDEF0
                dc.l $DE00ECDD, $EF00000E, $DDEF000D, $DDDDDF0D, $EF0ECDDE
                dc.l $F000000E, $DDEF0DF0, $FEEEF00D, $E00EDDEF, 0
                dc.l $EEFF00DD, $F00000DE, $F0EDCCCD, $DDDE0000, $FF0000FF
                dc.l $DDDDDEEF, $DDDDDD, $DDEF0000, $EEE000, $FFEEFF00
                dc.l $FFFECD, $DEF00000, $ECCDF00, 0
                dc.l off_ECDC+1
                dc.b $EF
                dcb.b   3,0                    ; align $10
                dc.l $ECDDF00, 0
                dc.l dword_DC50+$18E
                dc.l $F0000000, $EDDDF00, 0
                dc.l $ECDEF
                dc.l 0
                dc.l $FFF000, 0
                dc.l $CDEF0
                dcb.l 3,0
                dc.l $EDEF00
                dcb.l 3,0
                dc.l $DEF000
                dcb.l 3,0
                dc.b  $D
                dc.b $EF
                dcb.b 2,0
                dcb.l 3,0
                dc.b  $E
                dc.b $F0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   4
                dc.b   0
                dc.b $1E
                dc.b $FF
                dc.b $E8
                dc.b $FF
                dc.b $D3
                dc.b $1F
                dc.b $10
                dc.b $FF
                dc.b $FC
                dc.b $FF
                dc.b $F2
                dc.b   4
                dc.b   6
                dc.b   0
                dc.b   8
                dc.b $FF
                dc.b $D2
                dc.b $20
                dc.b   8
                dc.b   0
                dc.b   8
                dc.b $FF
                dc.b $F2
                dc.b  $A
                dc.b   8
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l 1, $10111100
                dcb.l 2,0
                dc.l dword_11118+2
                dc.b $11
                dc.b $AB, $10, 0
                dc.l 0
dword_1187C:    dc.l $10, $11A1AB, $1AB10110, 0
                                        ; DATA XREF: ROM:0002CD50↓o
                dc.l asc_120+1          ; "onic Spinball                          "...
                dc.l $1AAABB, $ABB11B10, 0
                dc.l asc_120+$21        ; "               "
                dc.b $11
                dc.b $1A, $BB, $77
                dc.b $B1
                dc.b $AA, $B1, 0
                dc.l 0
                dc.l asc_120+$12        ; "                              "
                dc.l $11AB1176, $61ABBB10, 0
                dc.l asc_120+$11        ; "                               "
                dc.b $51 ; Q
                dc.b $17, $71, $11
                dc.b $56 ; V
                dc.b $1B, $B1, 0
                dc.l 0
                dc.l asc_120+1          ; "onic Spinball                          "...
                dc.l $61771511, $66711000, 0
                dc.l asc_110+1          ; "C)SEGA 1993.SEP"
                dc.l $71715117, $66410000, 0
                dc.l $11, $11171A17, $67310000, 0
                dc.l asc_110+$B         ; "3.SEP"
                dc.b $BB
                dcb.b 2,$11
                dc.b $77
                dc.b $74 ; t
                dc.b $10
                dcb.b 2,0
                dc.l 0
                dc.l dword_11A4+$17
                dc.b $AA
                dc.b $AB, $17, $77
                dc.l $73111111, $11110000, $1BA5A, $A1BBB171, $11144214
                dc.l $44310000, $1B5AAA, $BBB11111, $11245521, $41110000
                dc.l $1B5AAAB, $B111B111, $11224412, $11170000, $1B5AAABB
                dc.l $B11BB121, $11222214, $11760000, $BAAABBB1, $11BB1321
                dc.l $11122214, $11650001, $BABBBBB1, $BBB14311, $11121134
                dc.l $1765001B, $ABBB111B, $AB113411, $13112434, $1776001B
                dc.l $B11111BA, $B1011111, $23345431, $717701BB, $11111BAB
                dc.l $10001112, $23345417, $71770111, $1BB11, $112, $11345177
                dc.l $77170100, $1B1100, $121, $71344177, $77710000, $1110000
                dc.l $111, $71342777, $77110000, 0
                dc.l asc_110+7          ; " 1993.SEP"
                dc.b $67 ; g
                dc.b $14, $17, $77
                dc.l $71770000, 0
                dc.l asc_110+$B         ; "3.SEP"
                dc.b $56 ; V
                dc.b $12, $17, $77
                dc.b $17
                dc.b $66
                dcb.b 2,0
                dc.l 0
                dc.l asc_100+1          ; "EGA GENESIS    "
                dc.l $65617777, $17560000, 0
                dc.l 1, $96567777, $17550000, 0
                dc.l 1, $B8656777, $17850000
                dcb.l 2,0
                dc.l $1B885667, $71980000
                dcb.l 2,0
                dc.b   1
                dc.b $99, $88, $67
                dc.l $91B9001B, $99999B1B, $111BB, $BBB10000, $1111111
                dc.l 0
                dc.l $11110000, $10000000, 0
                dc.b $10
                dcb.b   3,0                    ; align $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $41 ; A
                dc.b   1
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $41 ; A
                dc.b   1
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $41 ; A
                dc.b   1
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $44 ; D
                dc.b $14
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $14
                dc.b $54 ; T
                dc.b $14
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $14
                dc.b $54 ; T
                dc.b $14
                dc.b $11
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $14
                dc.b $54 ; T
                dc.b $14
                dc.b $14
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $45 ; E
                dc.b $41 ; A
                dc.b $45 ; E
                dc.b $14
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $45 ; E
                dc.b $41 ; A
                dc.b $44 ; D
                dc.b $14
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $45 ; E
                dc.b $14
                dc.b $41 ; A
                dc.b $44 ; D
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $14
                dc.b $14
                dc.b $41 ; A
                dc.b $41 ; A
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $17
                dc.b $14
                dc.b $14
                dc.b $14
                dc.b $41 ; A
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $76 ; v
                dc.b $61 ; a
                dc.b $11
                dc.b $14
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $65 ; e
                dc.b $56 ; V
                dc.b $77 ; w
                dc.b $11
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $55 ; U
                dc.b $67 ; g
                dc.b $77 ; w
                dc.b $99
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $56 ; V
                dc.b $77 ; w
                dc.b $79 ; y
                dc.b $91
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $67 ; g
                dc.b $77 ; w
                dc.b $99
                dc.b $B1
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $77 ; w
                dc.b $79 ; y
                dc.b $9B
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $77 ; w
                dc.b $99
                dc.b $BB
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $79 ; y
                dc.b $9B
                dc.b $B1
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $11
                dc.b $79 ; y
                dc.b $BB
                dc.b $17
                dc.b $11
                dc.b   0
                dc.b   0
                dc.b $11
                dc.b $71 ; q
                dc.b $11
                dc.b $11
                dc.b $77 ; w
                dc.b $77 ; w
                dc.b $11
                dc.b $11
                dc.b $71 ; q
                dc.b $71 ; q
                dc.b $11
                dc.b $11
                dc.b $77 ; w
                dc.b $77 ; w
                dc.b $71 ; q
                dc.b $77 ; w
                dc.b $17
                dc.b $10
                dc.b $44 ; D
                dc.b $21 ; !
                dc.b $11
                dc.b $77 ; w
                dc.b $17
                dc.b $71 ; q
                dc.b $71 ; q
                dc.b   0
                dc.b $77 ; w
                dc.b $44 ; D
                dc.b $21 ; !
                dc.b $11
                dc.b $17
                dc.b $17
                dc.b $10
                dc.b   0
                dc.b $66 ; f
                dc.b $66 ; f
                dc.b $72 ; r
                dc.b $11
                dc.b $11
                dc.b $11
                dc.b   0
                dc.b   0
                dc.b $66 ; f
                dc.b $66 ; f
                dc.b $74 ; t
                dc.b $21 ; !
                dc.b $11
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b $57 ; W
                dc.b $71 ; q
                dc.b $17
                dc.b $21 ; !
                dc.b $11
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $58 ; X
                dc.b $71 ; q
                dc.b $17
                dc.b $21 ; !
                dc.b $1B
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b $88
                dc.b $89
                dc.b $99
                dc.b $11
                dc.b $1B
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b $99
                dc.b $99
                dc.b $99
                dc.b $12
                dc.b $1A
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b $1B
                dc.b $BB
                dc.b $BB
                dc.b $14
                dc.b $4B ; K
                dc.b $B1
                dc.b   0
                dc.b   0
                dc.b $11
                dc.b $11
                dc.b $11
                dc.b $11
                dc.b $1B
                dc.b $A1
                dc.b   0
                dc.b   0
                dc.b $11
                dc.b $11
                dc.b   1
                dc.b $11
                dc.b $11
                dc.b $A1
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $11
                dc.b $11
                dc.b $11
                dc.b $11
                dc.b $BB
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $11
                dc.b $1B
                dc.b $11
                dc.b $1A
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $11
                dc.b $B1
                dc.b $11
                dc.b $A1
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $1B
                dc.b $B1
                dc.b $1B
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $1B
                dc.b $11
                dc.b $B1
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $10
                dc.b $11
                dc.b   0
                dc.b   4
                dc.b   0
                dc.b $1C
                dc.b $FF
                dc.b $E8
                dc.b $FF
                dc.b $D2
                dc.b $20
unk_11BBB:      dc.b $10                ; DATA XREF: ROM:000133C4↓o
                dc.b $FF
                dc.b $FC
                dc.b $FF
                dc.b $F2
                dc.b   4
                dc.b   6
                dc.b   0
                dc.b   8
                dc.b $FF
                dc.b $DB
                dc.b $17
                dc.b   8
                dc.b   0
                dc.b   8
                dc.b $FF
                dc.b $F2
                dc.b  $C
                dc.b   8
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $11
                dc.b 1, $11, $10
                dcb.l 2,0
                dc.l asc_110+1          ; "C)SEGA 1993.SEP"
                dc.l $A11AB100
                dcb.l 2,0
                dc.l dword_1A18+2
                dc.l $B1AB1011
                dcb.l 2,0
                dc.l byte_1AAAB
                dc.l $BABB11B1
                dcb.l 2,0
                dc.l byte_1ABB7
                dc.l $7B1AAB10
                dcb.l 2,0
                dc.b   1
                dc.b $1A, $B1, $17
                dc.l $661ABBB1
                dcb.l 2,0
                dc.b $15
                dc.b $11, $77, $11
                dc.b $15
                dc.b $61, $BB, $10
                dcb.l 2,0
                dc.l $16177151, $16671100
                dcb.l 2,0
                dc.b $17
                dc.b $17, $15, $11
                dc.l $76641000, 0
                dc.l dword_1100
                dc.l $111171A1, $76731000, 0
                dc.l rom_level_data_sprite_table_player+$35
                dc.l $BBB11117, $77410000, 0
                dc.l dword_1100+$1B
                dc.b $BA
                dc.b $AA, $B1, $77
                dc.l $77311000, 0
                dc.l dword_1B38+$6D
                dc.b $AA
                dc.b $1B, $BB, $17
                dc.l $11133111, $11110000, $1B5AA, $ABBB1111, $11454414
                dc.l $44310000, $1B5AAA, $BB111B11, $11245521, $41110000
                dc.l $1B5AAAB, $BB11BB11, $11244413, $11110000, $BAAABB1
                dc.l $111BB111, $11224214, $11160000, $1BABBBB1, $1BBB1321
                dc.l $11122134, $11660001, $BABBB111, $BAB14311, $12111434
                dc.l $17650001, $BB11111B, $AB133411, $12345431, $1755001B
                dc.l $B11111BA, $B1111111, $22345417, $71770011, $10001BB1
                dc.l $10001112, $22345417, $71770010, $1B110, $112, $11344177
                dc.l $77170000, $111000, $112, $71341177, $77710000, 0
                dc.l asc_120+7          ; "pinball                                "...
                dc.l $77141777, $77110000, 0
                dc.l asc_120+7          ; "pinball                                "...
                dc.b $67 ; g
                dc.b $12, $17, $77
                dc.l $71770000, 0
                dc.l asc_110+6          ; "A 1993.SEP"
                dc.l $56717777, $17660000, 0
                dc.l asc_100+1          ; "EGA GENESIS    "
                dc.b $65 ; e
                dc.b $67
                dcb.b 2,$77
                dc.b $17
                dc.b $56
                dcb.b 2,0
                dc.l 0
                dc.l 1, $86567777, $17550000, 0
                dc.l 1, $B8656777, $17850000
                dcb.l 2,0
                dc.l $1B885667, $71980000
                dcb.l 2,0
                dc.b   1
                dc.b $99, $88, $67
                dc.l $91B9001B, $99999B1B, $111BB, $BBB10000, $1111111
                dc.l 0
                dc.l $11110000, $1100, 0
                dc.l unk_14100
                dc.l $10000000, $144101, $10000000, $1454114, $10001000
                dc.l $14541244, $11001111, $45411441, $41001124, $54114414
                dc.l $41006144, $41144144, $10005144, $11441441, $5711
                dc.l $14114410, $7771, $11111100, $7777, $99BB1000, $17799
                dc.l $BB110000, $1179BB, $17110000, $11711111, $77771111
                dc.l $71711111, $77777177, $17104421, $11771771, $71007744
                dc.l $21111717, $10006666, $72111111, $6666, $74211110
                dc.l $5771, $17211100, $5871, $17211B10, $8889, $99101B10
                dc.l $9999, $99111A10, $1BBB, $BB141A10, $1111, $11124BB1
                dc.l $1111, $11121A1, $111, $111111A1, 1, $111111BB, $10000000
                dc.l $11B111A, $10000000, $1B11B, $B1000000, $1B11, $A1000000
                dc.l $1B1, $1B100000, $1B, $11B10000, 1, $10110004, $1CFFE8
                dc.l $FFD12010, $FFFCFFF1, $5060008, $FFDF1208, $8FFF1
                dc.l $E080000
                dcb.l 2,0
                dc.b $11
                dc.b 1, $11, $10
                dcb.l 2,0
                dc.l asc_110+1          ; "C)SEGA 1993.SEP"
                dc.l $A11AB100
                dcb.l 2,0
                dc.l dword_1A18+2
                dc.l $B1AB1011
                dcb.l 2,0
                dc.l byte_1AAAB
                dc.l $BABB11B1
                dcb.l 2,0
                dc.l byte_1ABB7
                dc.l $7B1AAB10
                dcb.l 2,0
                dc.b   1
                dc.b $1A, $B1, $17
                dc.l $661ABBB1
                dcb.l 2,0
                dc.b $15
                dc.b $11, $77, $11
                dc.b $15
                dc.b $61, $BB, $10
                dcb.b   8,0                    ; align $10
                dc.l $16177151, $16671100
                dcb.l 2,0
                dc.b $17
                dc.b $17, $15, $11
                dc.l $76641000, 0
                dc.l 1, $111171A1, $76731000, 0
                dc.l $11, $1BB11117, $77410000, 0
                dc.l asc_110+$B         ; "3.SEP"
                dc.b $BA
                dc.b $AA, $B1, $77
                dc.l $77310000, 0
                dc.l dword_1B38+$6D
                dc.b $AA
                dc.b $1B, $BB, $17
                dc.l $11211000, 0
                dc.l off_1B5AA
dword_11FF0:    dc.l $ABBB1111, $11154111, $11110000, $1B5AAA, $BB111B11
                dc.l $11445414, $44310000, $1B5AAAB, $BB11B110, $11244521
                dc.l $41110000, $BAAABB1, $111BB100, $11244414, $11110000
                dc.l $1BABBBB1, $111BB111, $11124214, $11110001, $BABBB111
                dc.l $11AB1331, $11121134, $11660001, $BB111011, $BABB1211
                dc.l $12112434, $1761001B, $B1111011, $ABB11111, $12345431
                dc.l $17610011, $1000001A, $BB101111, $22345417, $71710010
                dc.l $A001AB, $11000112, $11345177, $71770000, $A001B11
                dc.l $111, $71344177, $7717000B, $AB011100, $112, $71241177
                dc.l $777100BA, $A0000000, $127, $77141777, $7711A0BA
                dc.l $B0000000, $127, $67121777, $71770000, 0
                dc.l asc_110+6          ; "A 1993.SEP"
                dc.l $56717777, $1766000A, 0
                dc.l asc_100+1          ; "EGA GENESIS    "
                dc.b $65 ; e
                dc.b $67
                dcb.b 2,$77
                dc.b $17
                dc.b $56
                dcb.b 2,0
                dc.l 0
                dc.l 1, $86567777, $17550000, 0
                dc.l 1, $B8656777, $17850000
                dcb.l 2,0
dword_12114:    dc.l $1B885667, $71980199, $886791B9, $1B9999, $9B1B0001
                dc.l $11BBBBB1, $111, $11110000, $1111, $10001111, $110000
                dc.l $11114441, $11210000, $11245411, $24410000, $11454112
                dc.l $44101100, $14541144, $41114100, $44411444, $11441000
                dc.l $12114441, $24410000, $11144111, $11100001, $11111111
                dc.l $11, $77777221, $11171, $11111111, $11117171, $11117777
                dc.l $71771710, $44211177, $17717100, $77442111, $17171000
                dc.l $66667211, $11110000, $66667421, $11100000, $57711721
                dc.l $11000000, $58711721, $1B100000, $88899910, $1B100000
                dc.l $99999911, $1A100000, $1BBBBB14, $1A100000, $11111112
                dc.l $4BB10000, $11110111, $2BA10000, $1111111, $11A10000
                dc.l $11111, $11A10000
off_12200:      dc.l asc_110+1          ; DATA XREF: ROM:000054A0↑o
                                        ; "C)SEGA 1993.SEP"
                dc.b $11
                dc.b $A1
                dcb.b 2,0
                dc.l $1B, $11BB1000, 1, $B11B1000, 0
dword_1221C:    dc.l $1B1BB100, 0       ; DATA XREF: ROM:00031A44↓o
                                        ; ROM:000352F4↓o
                dc.l $1B1B100, 0
                dc.l $111B10, 0
                dc.l asc_110            ; "(C)SEGA 1993.SEP"
                dc.l dword_4001C
dword_1223C:    dc.l $FFE8FFD1, $2010FFFC, $FFF10506, $8FFDE, $13080008
                                        ; DATA XREF: ROM:00013494↓o
                dc.l $FFF10E08
                dcb.l 2,0
                dc.l dword_1100+1
                dc.b $11
                dc.b $10
                dcb.b 2,0
                dcb.l 2,0
                dc.b   1
                dc.b $11, $A1, $1A
                dc.l $B1000000
                dcb.l 2,0
                dc.b $1A
                dc.b $1A, $B1, $AB
                dc.b $10
                dc.b $11
                dcb.b 2,0
                dc.l 0
                dc.l 1, $AAABBABB, $11B10000, 0
                dc.l 1, $ABB77B1A, $AB100000, 0
                dc.l asc_110+$A         ; "93.SEP"
                dc.b $B1
                dc.b $17, $66, $1A
                dc.l $BBB10000, 0
                dc.l byte_1511
                dc.l $77111561, $BB100000, 0
                dc.l byte_1615+2
                dc.l $71511667, $11000000, 0
                dc.l unk_1717
                dc.b $15
                dc.b $11, $76, $64
                dc.l $10000000, 0
                dc.l byte_11111
                dc.l $71A17673, $10000000, 0
                dc.l $111BB1, $11177741
dword_12300:    dcb.l 2,0               ; DATA XREF: ROM:0000CD20↑o
                                        ; ROM:0000CD30↑o
                dc.b   1
                dc.b $1B, $BA, $AA
                dc.l $B1777731
                dcb.l 2,0
                dc.l $1BA5AA1B, $BB171124, $10000000, 1, $B5AAABBB, $11111115
                dc.l $31111111, $1B, $5AAABB11, $11111144
                dc.b $52 ; R
                dc.b $14
byte_12342:     dc.b $44                ; DATA XREF: ROM:00002D08↑o
byte_12343:     dc.b $31                ; DATA XREF: ROM:00002ED8↑o
                dc.l dword_1B4+1
                dc.b $AA
                dc.b $AB, $BB, $11
dword_1234C:    dc.l $B1111124, $54214222, $BAA, $ABB11111, $B1011124
                dc.l $44142111, $1BAB, $BBB1111B, $B1011112, $42141176
                dc.l $1BABB, $B110111B, $B1011112, $11341117, $1BBB1, $100B11BB
                dc.l $B1111211, $34341176, $1BB111, $10A011AB, $11111234
                dc.l $54311767, $111000, $11ABB, $10112234, $54171771
                dc.l $100000, $A0011AB1, $121134, $51771711, $A, $B011AB10
                dc.l $1117134, $41777112, $A00AB, $11B100, $1127124, $11777711
                dc.l $BA0, $1B1000, $1277714, $17777711, $ABBBAB, $1110000
                dc.l $1276712, $17777177, $AABBAAB, 0
                dc.b   1
                dc.b $16, $56, $71
                dc.l $77771767, $AABBBAB0, 0
                dc.b   1
                dc.b 1, $65, $67
                dc.l $77771756, $ABBAABB0, 0
                dc.l unk_18656
                dc.l $77771755, $BBAABB00, 0
                dc.l byte_1B865
                dc.b $67 ; g
                dc.b $77, $17, $85
                dc.b  $B
                dc.b $BB
                dcb.b 2,0
                dc.l 0
                dc.l dword_1B38+$50
                dc.l $56677198, $1998867, $91B9001B, $99999B1B, $111BB
                dc.l $BBB10000, $1111111, 0
                dc.b $11
                dc.b $11, $10, 0
                dc.l 0
                dc.l dword_FA0+$60
                dc.l 0
                dc.l dword_1100
                dc.l 0
                dc.l dword_1100+$11
                dc.l 0
                dc.l dword_6628+$39
                dc.l $10000000, $1711, $11000000, $6777, $66100000, $7711
                dc.l $17610000, $1111, $11761000, $14214, $41171000, $114414
                dc.l $41171100, $11714441, $44111111, $71711441, $44141177
                dc.l $17101441, $14141771, $71007142, $14124117, $10007144
                dc.l $14414111, $6714, $11411410
off_124F8:      dc.l aC3344fd2+7        ; DATA XREF: sub_DFAE0:loc_DFD66↓o
                                        ; sub_DFAE0:loc_DFE0E↓o ...
                                        ; "2"
                dc.b $11
                dc.b $41, $14, $10
                dc.l off_5870+1
                dc.l $11111B10, $8889, $91101B10, $9999, $99111A10, $1BBB
                dc.l $BB141A10, $1111, $11124BB1, $1111, $11121A1, $111
                dc.l $111111A1, 1, $111111A1, 0
                dc.b   1
                dcb.b 2,$11
                dc.b $A1
                dc.l 0
                dc.l $1B11BB, $10000000, $1B11B, $10000000, $1B1B, $11000000
                dc.l $1B1, $B1000000, $11, $1B100000, 0
                dc.b   1
                dc.b $10, 0, 1
                dc.l unk_2FFFC
                dc.l $FFF20D04, $50000000, $55000000, $52500000, $52250000
                dc.l $52225000, $52222500, $52222250, $52222500, $52225000
                dc.l $52250000, $52500000, $55000000, $50000000, $4000D
                dc.l $FFCCFFF9, $810FFEC, $FFF90810, $CFFF9, $810002C
                dc.l $FFF90804, $55555, $55555000, $555555, $55555500
                dc.l $5555500
                dcb.l 2,$555550
                dc.l $55555, $44444000, $44444, $444440, $4444, $44444000
                dc.l $44444, $444440, $4444, $33333000, $33333, $333330
                dc.l $33333, $33333000, $33333, $333333, $33333300, $2222200
                dcb.l 2,$222220
                dc.l 0
                dc.l byte_22222
                dc.b $22 ; "
                dc.b $22, $20, 0
                dc.l $222220, 0
                dc.l $555555, $55555550, $5555500, $55555, $55, $55500000
                dcb.l 2,$5555500
                dc.l $40000044, $44400000, $4444400, $44444000, $40000044
                dc.l $44400000, $4444400, $44444000, $33, $33300000, $3333300
                dc.l $33333000, $33, $33300000, $3333300, $33333000, $22
                dc.l $22200000
                dcb.l 2,$2222200
                dc.l $22, $22200000, $2222200, $22222, $55555000, $555550
                dc.l $5555, $55555, $555550, $555555, $5555, $555550, $44444
                dc.l $444444, $40004444, $444440, $44444, $444440, $44004444
                dc.l $44444, $33333, $333330, $3303333, 0
                dc.l byte_33333
                dc.l $333330, $333333, $333300
                dcb.l 2,$222220
                dc.l $22222, $222220, $22222000, $222220, $2222, $22222
                dc.l $55555550, $55555, $4444, $40000000, $33333330, $33333
                dc.l $22222, $22222220, $4000D, $FFCCFFF9, $810FFEC, $FFF90810
                dc.l $CFFF9, $810002C, $FFF90804, $55555, $55555000, $55555
                dc.l $55555550, $5555500, $555550, $55555, $5555, $44444000
                dcb.l 2,$44444
                dc.l $444, $44444000, 0
                dc.l dword_44444
                dc.l unk_444
                dc.b $33 ; 3
                dc.b $33, $30, 0
                dc.l 0
                dc.l byte_33333
a3333330:       dc.b '3333330',0
                dc.l byte_33333
                dc.l byte_33333
                dc.l dword_32A4+$8E
                dc.b   2
                dcb.b 2,$22
                dc.b 0
                dc.b   0
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $20
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   5
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $50 ; P
                dc.b   0
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b   0
                dc.b   0
                dc.b $50 ; P
                dc.b   0
                dc.b   5
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $50 ; P
                dc.b   5
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b   0
                dc.b $44 ; D
                dc.b   0
                dc.b   4
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b $40 ; @
                dc.b   0
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b $40 ; @
                dc.b $44 ; D
                dc.b   0
                dc.b   4
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b $40 ; @
                dc.b   0
                dc.b   0
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b $40 ; @
                dc.b   0
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b $40 ; @
                dc.b $30 ; 0
                dc.b   0
                dc.b   3
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $30 ; 0
                dc.b   0
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $30 ; 0
                dc.b   0
                dc.b   0
                dc.b   3
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $30 ; 0
                dc.b   0
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $30 ; 0
                dc.b $22 ; "
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b $33 ; 3
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $20
                dc.b   2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b   0
                dc.b $22 ; "
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $20
                dc.b   0
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $50 ; P
                dc.b   5
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b   0
                dc.b   5
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b   0
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $50 ; P
                dc.b   0
                dc.b   0
                dc.b   5
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $50 ; P
                dc.b   0
                dc.b   0
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b $40 ; @
                dc.b   0
                dc.b   0
                dc.b   4
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b $40 ; @
                dc.b   0
                dc.b   0
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b $40 ; @
                dc.b   0
                dc.b   0
                dc.b   4
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   4
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b $40 ; @
                dc.b   0
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $30 ; 0
                dc.b   0
                dc.b   0
                dc.b   3
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $33 ; 3
                dc.b   0
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $30 ; 0
                dc.b   0
                dc.b   0
                dc.b   3
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $50 ; P
                dc.b   0
                dc.b   5
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b   0
                dc.b   0
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $33 ; 3
                dc.b $33, $30, 0
                dc.l $3333300, $2222200, $22222000, $4000E, $FFC8FFF9
                dc.l $810FFE8, $FFF90810, $8FFF9, $8100028, $FFF90808
                dc.l $55555000
                dcb.l 2,$5555500
                dc.l 0
                dc.b $55 ; U
                dc.b $55, $50, 0
                dcb.l 2,$5555500
                dc.l 0
                dc.l $44444000
                dcb.l 2,$4444400
                dc.l 0
                dc.l $44444000
                dcb.l 2,$4444400
                dc.l $4444000, $33333333, $33333300, $3333300, $3333000
                dc.l $33333000
                dcb.l 2,$3333300
                dc.l 0
                dc.b $22 ; "
                dc.b $22, $20, 0
                dcb.l 2,$2222200
                dc.l 0
                dc.l $22222000
                dcb.l 2,$2222200
                dc.l 0
                dc.l $5555555, $55555000, $55555
                dcb.l 2,$55555000
                dcb.l 2,$5555500
                dc.l $555550, $44444000, $444400, $44444000, $44444, $4444440
                dc.l 0
                dc.l $44444000, 0
                dc.l off_30+3
                dcb.l 2,$33333000
                dc.l 0
                dc.l $33330000, $3333300, $33333000, $33333, $22222000
                dcb.l 2,$2222200
                dc.l $222220, $2222222, $22222000, $22222, $22222000, $555
                dc.l $55555550, $5555, $55555555, $55555, $5555, $50005555
                dc.l $50000555, $444440, $444, $44004444, $40000044, $444440
                dc.l $444, $44004444, $40000044, $333330, $333, $33003333
                dc.l $33333333, $333330, $333, $33003333, $30000333, $22222
                dc.l $2222, $20002222, $20000022, $222, $22222220, $2222
                dc.l $20000022, $55, $55555555, $55000055, $55500000, $44400044
                dc.l $44400000, $44400044, $44444400, $33000033, $33300000
                dc.l $20000033, $33300000, $22200022, $23300000, $22200022
                dc.l $22222222
; ---------------------------------------------------------------------------
                include src/sprite_data/toxic_caves.asm
; ---------------------------------------------------------------------------
                include src/sprite_data/lava_powerhouse.asm
; ---------------------------------------------------------------------------
                include src/sprite_data/the_machine.asm
; ---------------------------------------------------------------------------
                include src/sprite_data/showdown.asm
; ---------------------------------------------------------------------------
