                dc.b $01
                dc.l $0010FFF6, $FFE12010, 0
                dc.b   2
                dc.l word_2222
                dcb.b 2,$22
                dc.b $20
                dcb.b   8,0                    ; align $10
                dc.l $2202233, $33332222, $20000000, 0
                dc.b   9
a4dc24b2:       dc.b '"4DC24B2 ',0
                dcb.b   5,0                    ; align $10
                dc.b  $B
byte_1511:      dc.b $23, $44, $33      ; DATA XREF: ROM:000122B8↓o
                dc.b $33 ; 3
                dc.b $24, $99, $32
                dc.b $33 ; 3
                dc.b $32
                dcb.b 2,0
                dcb.b   4,0                    ; align $10
dword_1520:     dc.l $2344333, $33398832, $22222000, 0
                                        ; DATA XREF: ROM:0002D9E0↓o
dword_1530:     dc.l $23333333, $33349832
                                        ; DATA XREF: ROM:00024100↓o
                dcb.l 2,0
                dc.b $46 ; F
aCfucdi2:       dc.b 'CFUcDI2 ',0
                dcb.b   6,0                    ; align $10
                dc.b $65 ; e
aTeutft2:       dc.b 'TeUTFT#2',0
                dcb.b   6,0                    ; align $10
                dc.b $55 ; U
aVuuv4d:        dc.b 'VUUV4d"# ',0      ; DATA XREF: ROM:00033E2C↓o
                                        ; ROM:00033E3C↓o ...
                dc.l off_60
                dcb.b   1,0                    ; align $10
                dc.b $51 ; Q
                dc.b $65, $16, $55
aV3c2:          dc.b 'V3C""2',0
                dc.l dword_744+$12
                dcb.b   1,0                    ; align $10
                dc.b $51 ; Q
                dc.b $15, $11, $55
aV33:           dc.b 'V33""# ',0
dword_158C:     dc.l $75075600, $61151155, $58933222, $22232000, $76565500
                                        ; DATA XREF: ROM:000C2AE0↓o
                dc.l $87281755, $88892222, $22222000, $7655660, $B1198888
                dc.l $889B2232, $766700, $765759, $9B988888, $9B229889
                dc.l $65655670, $655676B, $BBBBBB1B, $B22BBBBB, $56576576
                dc.l $7777177, $B9999, $9B222232, $76517575, 0
                dc.l $B9888
                dc.b $94
                dc.b $32, $20, $22
                dc.l $7661177, 0
dword_1600:     dc.l $332B999, $43232002, $770000, 0
                                        ; DATA XREF: ROM:0007BBCD↓o
                                        ; ROM:00091C41↓o ...
                dc.b $32 ; 2
                dc.b $22, $23, $44
                dc.b $32 ; 2
byte_1615:      dc.b $23, $20, 2        ; DATA XREF: ROM:000122C8↓o
                dc.l 0
                dc.l 5, $22000243, $20232002, 0
                dc.l off_74+2
                dc.l $67100432, $22000, 0
                dc.l dword_794+$27
                dc.l $BB100420, $2000, 0
                dc.l byte_7567
dword_1650:     dc.l $BB104327, $2000, 0
                                        ; DATA XREF: ROM:00007E54↓o
                dc.l $BBB76
                dc.b $11
                dc.b 5, $42, $16
dword_1664:     dc.l $70000000, 0       ; DATA XREF: ROM:00032EEC↓o
                                        ; ROM:00032EFC↓o ...
                dc.l $BBBBBB, $10055556, $71000000, 0
                dc.l $BBBBBB1, $65567, $BB100000, 0
                dc.b   1
                dcb.b 2,$11
                dc.b $10
                dc.l $A8AAB
                dc.l $BB100000
                dcb.l 2,0
                dc.l $7656AA, $B1000000
                dcb.l 2,0
                dc.b  $B
                dc.b $A8, $A5, $6B
                dc.l $10000000, 0
                dc.l $B, $A88AAA61
                dcb.l 2,0
                dc.l 1, $11111110
                dcb.l 2,0
                dc.l dword_10010
                dc.l $FFF2FFE1, $20100000, $2200, $222222, $22200000, 0
                dc.l loc_220
a333:           dc.b '"333"" ',0
dword_1704:     dc.l 0                  ; DATA XREF: ROM:00096BD5↓o
                dc.l dword_8E4+$3E
                dc.b $34 ; 4
aDc24b2:        dc.b 'DC24B2 ',0
                dc.b   0
                dc.b   0
unk_1717:       dc.b   0                ; DATA XREF: ROM:000122D8↓o
                dc.l dword_AE4+$3F
                dc.b $42 ; B
                dc.b $22, $33, $24
                dc.l $99323332, 0
                dc.l word_2432
                dc.b $34 ; 4
                dc.b $43, $23, $39
                dc.l $88322222, $20000000, $60004643, $46556334, $98320000
                dc.l 7, $56006553, $65555444, $49322000, $7507, $56005556
                dc.l $55555646, $54233206, $7656, $55005555, $55555634
unk_1770:       dc.b $64 ; d            ; DATA XREF: sub_FA588:loc_FE236↓o
aEp:            dc.b '"#ep',0
word_1776:      dc.w $765               ; DATA XREF: ROM:00009CF8↓o
                dc.l $56605165, $16555633, $43222265, $70570076, $57595115
                dc.l $11555633, $33222255, $65670655, $676B6115, $11555893
                dc.l $32232665, $56700777, $71778728, $17558889, $22B88575
                dc.l $67000000, $B119, $8888889B, $2B89B676, $55600000
                dc.l $B98, $88889B22, $B9B23717, $77700000, $BB, $BBB1B222
                dc.l $BB222200
                dcb.l 2,0
                dc.b $B9
                dc.b $99, $9B, $32
                dc.b $22 ; "
                dc.b $20, $22, 0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l off_30+3
dword_17FC:     dc.l $B9888943, $22200200, 0
                                        ; DATA XREF: ROM:00055414↓o
                                        ; ROM:00058DA8↓o
                dc.l $76322
dword_180C:     dc.l $2B999432, $23200200, 0
                                        ; DATA XREF: ROM:0005A250↓o
                                        ; ROM:0005A260↓o
                dc.l $54220
                dc.l $2344322, $33200000, 0
dword_1828:     dc.l $B66700, $2432, $23200000, 0
                                        ; DATA XREF: ROM:0005A7C0↓o
                                        ; ROM:0005AA70↓o ...
                dc.b $65 ; e
                dc.b $BB, $B1, 0
                dc.l off_4420
                dc.b   2
                dcb.b   3,0                    ; align 4
dword_1844:     dc.l $B, $B76BB100, $4300, $2000000, $BB, $BB761000, $64370
                                        ; DATA XREF: ROM:00056BFC↓o
                                        ; ROM:000577B4↓o
                dc.l 0
                dc.l byte_BB9+2
dword_1868:     dc.l $BBB10000, $653267, $10000000, $BBB, $BB100000, $655567
                                        ; DATA XREF: ROM:00055030↓o
                                        ; ROM:00055060↓o ...
                dc.l $B1000000, $111, $11000000, $6567B, $B1000000
                dcb.l 2,0
                dc.l $BBBBB
                dc.b $B1
                dcb.b   3,0                    ; align 4
                dcb.l 2,0
dword_18AC:     dc.l $7656AB, $10000000 ; DATA XREF: ROM:00056C58↓o
                                        ; ROM:00057A90↓o
                dcb.l 2,0
                dc.b  $B
                dc.b $A8, $A5, $61
                dcb.l 2,0
                dc.l $B, $A88AAB10
                dcb.l 2,0
                dc.l 1, $11111100, 0
                dc.l 2, $11FFF6, $FFE31E10, $16FFEB, $7020000, 0
                dc.b   2
                dc.b '""""',0
                dc.w $20
                dc.l 0
                dc.l 2, $22223333, $33220220, 0
                dc.l loc_220+3
                dc.b $24 ; $
                dc.b $43, $23, $34
                dc.b $44 ; D
                dc.b $43, $22, $90
                dc.l 0
                dc.l aEub3              ; "eUb3\""
                dc.l $23994233, $334432B0, 0
                dc.l byte_22222
                dc.l $23889333, $33344320
                dcb.l 2,0
                dc.l $23894333, $33333332, 0
                dc.l off_20+2
                dc.l $23944436, $55643464, 0
unk_1968:       dc.b   6                ; DATA XREF: ROM:00093A68↓o
                dcb.b   1,0                    ; align 2
a32edeuvev:     dc.b '"32EdEUVEV',0
                dcb.b   3,0                    ; align 4
aUb3Fceuueu:    dc.b 'ub3""FCeUUeU',0
                dc.b $65, 7, $50
dword_1988:     dc.l $75632222, $12343365, $55675675, $650765, $65522222
                                        ; DATA XREF: ROM:0003032C↓o
                                        ; ROM:000303D0↓o
                dc.l $12333365, $55115115, $550076, $55660222, $11233985
                dc.l $55115116, $6650007, $65758889, $B2229888, $55718278
                dc.l $85750065, $5676BBBB, $B239B988, $8888911B, $96760077
                dc.l $77172332, $239891B9, $888889B0, $7170000, $20023222
                dc.l $3488899B, $BBBBBB00, 0
                dc.l $232222, $3488889B
                dcb.l 2,0
                dc.b   2
                dcb.b 3,$22
                dc.l $234889B0
                dcb.l 2,0
dword_1A18:     dc.l $20000322, $22344B00
                                        ; DATA XREF: ROM:00011BF4↓o
                                        ; ROM:00011F40↓o
                dcb.l 2,0
                dc.l unk_3220
                dc.b $11
                dc.b $12
                dcb.b 2,0
                dcb.l 2,0
                dc.l $532100, $11100000, 0
                dc.l $11, $65321652, $21000000, 0
                dc.l dword_1A8+2
                dc.b $65 ; e
                dc.b $21, $76, $52
                dc.l $16000000, 0
off_1A64:       dc.l dword_1A4+3        ; DATA XREF: ROM:000C26D0↓o
                                        ; ROM:000C26E4↓o
aVfwf:          dc.b 'vfwf`',0
                dcb.b   2,0                    ; align $10
                dc.l 0
off_1A74:       dc.l dword_1A8+3        ; DATA XREF: ROM:000C27E8↓o
                                        ; ROM:000C27FC↓o
dword_1A78:     dc.l $7777B777, $70000000, 0
                                        ; DATA XREF: ROM:000C2838↓o
                                        ; ROM:000C284C↓o ...
                dc.l dword_1A8+2
                dc.b $BB
byte_1A89:      dc.b $1B, $BB, $B0      ; DATA XREF: ROM:000C298C↓o
                dcb.l 2,0
                dc.l asc_150+$15        ; "                           "
                dc.b $67 ; g
                dc.b $17, $76, $70
                dcb.l 2,0
                dc.l asc_150+$A         ; "ball                                  "
                dc.b $8A
byte_1AA9:      dc.b $B7, $A8, $AB      ; DATA XREF: ROM:00007E94↓o
                dcb.l 2,0
                dc.l dword_1B8+2
                dc.l $A88AB188, $BB100000, 0
                dc.l $11, $11111111, $11100000, 0
                dc.l dword_7000
aPwegvpg:       dc.b 'pWegVpg',0
                dc.b $55 ; U
                dc.b $60, $77, $70
                dc.l off_20010+1
                dc.l $FFF8FFE3, $1E100018, $FFE90302, 0
                dc.l off_20+2
                dc.b $22 ; "
                dcb.b 2,$22
                dc.b $20
                dc.l byte_20000
                dc.l 0
                dc.l word_2222
a332:           dc.b '#332 "',0         ; DATA XREF: ROM:000052E4↓o
                                        ; ROM:00007EC4↓o
                dcb.b   1,0                    ; align 4
dword_1B14:     dc.l 7, $70223244, $32334444, $32290000, 5, $67367239
                                        ; DATA XREF: ROM:000C2180↓o
                                        ; ROM:000C2194↓o ...
                dc.l $94233222, $432B0077, 0
dword_1B38:     dc.l $56757238, $89332344, $32342765, $77, $65657238, $94336556
                dc.l $43464650, $655, $55567239, $44445555, $63556567
                dc.l $2266, $56771324, $56465555, $56555555, $2002, $26567224
                dc.l $64365555, $55555656, $23, $328B2123, $43365556, $15615600
                dc.l $233, $22892123, $33365551, $15115000, $2322, $22B8B112
                dc.l $33985551, $15116000, $2200, $22B9B22, $29888557
                dc.l $18278000, $2002, $2332BB34, $9B988888, $8911B000
                dc.l $23, $32222349, $891B9888, $889B0000, $232, $22223498
                dc.l $8899BBBB, $BBB00000, $2222, $22223498, $8889B000
                dc.l 0
                dc.l byte_20000
                dc.b $32 ; 2
                dc.b $22, $23, $49
                dc.b $88
                dc.b $9B
                dcb.b 2,0
                dc.l 0
                dc.l 3, $22012234, $4BB00000, 0
                dc.l dword_504+$2E
                dc.b $10
                dc.b 2, $12, $22
                dc.l $20000000, 0
                dc.b   1
                dc.b $16, $53, $21
                dc.l $76211000
                dcb.l 2,0
                dc.l $1AA65217, $52110000
                dcb.l 2,0
                dc.l $1A776667, $66670000
                dcb.l 2,0
                dc.l $1AB7777B, $77700000
                dcb.l 2,0
                dc.b $1A
                dc.b $AB, $B1, $BB
                dc.l $BB000000
                dcb.l 2,0
                dc.l $16567177, $67000000
                dcb.l 2,0
dword_1C94:     dc.l $15A8BB78, $AB000000
                                        ; DATA XREF: ROM:000C2AF4↓o
                                        ; ROM:000C2B08↓o
                dcb.l 2,0
                dc.b $1A
                dc.b $AA, $BB, $BA
                dc.l $ABB00000
                dcb.l 2,0
                dc.b $1B
                dc.b $A8, $8A, $B1
                dc.b $88
                dc.b $BB, $10, 0
                dcb.l 2,0
                dc.l $1111111, $11111000
                dcb.l 2,0
                dc.l $70005600, $60000001, $9FFF4, $FFEA170C, 0
                dc.b $22 ; "
                dcb.b 2,$22
                dc.b $42
                dc.l 0
                dc.l off_20+2
dword_1CF4:     dc.l $344324B3, $22000000, $2233, $43324B94, $23220000
                dc.l $22222, $2323B983, $34432000, $200000, $23339893
                dc.l $33343200, $2222, $33333333, $22223200, $223432, $33333333
                dc.l $26642320, $2344322, $33333333, $65562320, $2433322
                dc.l $33333333, $65551120, $23322222, $33333333, $45557100
                dc.l $23200222, $233333B9, $86558816, $22002341, $22333B98
                dc.l $88888912, $20023432, $12222B98, $88889B00, $20234322
                dc.l $223B92B9, $6557B000, $232222, $23B8B167, $55556001
                dc.l $2322001, $23B98857, $555670A1, $2220021, $343BBB67
                dc.l $55557AB0, $200221, $23422271, $6556AB10, $202222
                dc.l $12222766, $777AB100, $2200, $1112B77, $B5AB1000
                dc.l $2000, $BAAB, $57110000, 0
                dc.l $BAAAB
                dc.b $11
                dcb.b   3,0                    ; align 4
dword_1DEC:     dc.l 0                  ; DATA XREF: ROM:000343CC↓o
                dc.l byte_11111
                dc.l 0
                dc.l off_10008+1
dword_1DFC:     dc.l $FFF4FFEA, $170C0000, 2, $22220000, 0
                                        ; DATA XREF: ROM:00031388↓o
                dc.l $222000, $2342000, 0
                dc.b $22 ; "
byte_1E1D:      dc.b $23, $42, $20      ; DATA XREF: ROM:000343F0↓o
                dc.l $234202, 0
                dc.l byte_23432
dword_1E2C:     dc.l $234320, $20000022, $22002343, $20233420, $22000002
                dc.l $33202334, $22233332, $32000000, $21112221, $22222232
                dc.l $33200000, $12344312, $23444444, $33200001, $23433422
                dc.l $34333334, $43420001, $34399343, $33333333, $34421B01
                dc.l $33988933, $33333333, $32421AB2, $2398BB23, $333333BB
                dc.l $34221AAB, $729812BB, $333333B8, $9B421AA7, $57656B99
                dc.l $B3333398, $89B41BB7, $61777988, $93333339, $9432016B
                dc.l $76555688, $84662233, $22220176, $75555588, $65556233
                dc.l $3320001A, $65555588, $55556233, $3200001B, $A6565788
                dc.l $55564232, $22000001, $BB776B98, $87122222, $20000000
                dc.l $1BA000B9, $91122222, 0
                dc.b   1
                dc.b $BA, 0, 1
                dc.l $10222200, 0
                dc.l word_11002
                dc.l $70000000, 1, $9FFF4, $FFEA170C, $B, $BBBB1000, 0
                dc.l dword_AE4+$72
                dc.b $AA
                dc.b $AB, $10, 0
                dc.l $2000000, $BA67, $77B12220
unk_1F40:       dc.b   2                ; DATA XREF: ROM:off_D20F0↓o
                                        ; ROM:000D20F4↓o ...
                dc.b $20
                dcb.b 2,0
                dc.l $BA677
aEr42:          dc.b 'er42#  ',0
dword_1F50:     dc.l $BA6556, $17223343, $23200200, $B65555, $75999343
                dc.l $22002200, $BA76555, $76888933, $20023200, $B065555
                dc.l $771B8933, $22234200, $B7556, $9B2B9332, $23443200
                dc.l $B98778, $89B22221, $23332002, $21988888, $89B33322
                dc.l $13320002, $71B95568, $9B334432, $22200022, $175554
                dc.l $33333443, $22000242, $2115556, $33333344, $22222342
                dc.l $2226556, $33333334, $23344432, $2224662, $33333334
                dc.l $24443320, $2232222, $33333334, $23332200, $233333
                dc.l $39BB3333, $22220000, $223333, $988B3232
unk_2000:       dc.b $20                ; DATA XREF: ROM:00007020↓o
                                        ; ROM:000076F0↓o ...
                dcb.b   3,0                    ; align 4
                dc.l unk_22332
                dc.b $98
                dc.b $93
                dcb.b 2,$22
dword_200C:     dc.l $22222000, $2231, $39B31122, $33220000, $21, $3B312222
                                        ; DATA XREF: ROM:000560D0↓o
                                        ; ROM:00058CB8↓o ...
                dc.l $22000000, 0
                dc.b $13
                dc.b $12
                dcb.b 2,$22
                dc.l 0
off_2034:       dc.l off_10008+1        ; DATA XREF: ROM:0008E404↓o
                                        ; ROM:000580F0↓o
dword_2038:     dc.l $FFF4FFE9, $180C0000, 6, $20000000, 0
                                        ; DATA XREF: ROM:0008A7E6↓r
                                        ; ROM:00058470↓o ...
off_204C:       dc.l byte_22201         ; DATA XREF: ROM:00058C98↓o
                dc.b $10
unk_2051:       dc.b   0                ; DATA XREF: ROM:00059050↓o
word_2052:      dc.w $BB00              ; DATA XREF: ROM:00059058↓o
                dc.b   0
                dc.b   0
off_2056:       dc.l loc_220+3          ; DATA XREF: ROM:000463C8↓o
                                        ; ROM:00047E60↓o ...
                dc.b $31 ; 1
                dc.b $19
                dc.b $9B
                dc.b   0
                dc.b $1A
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b $42, $21, $78
dword_2068:     dc.l $89B676AB, 2, $34246555, $8875656A, $B0000023, $43265555
                dc.l $86555556, $AB000023, $43265556, $86555557, $65000222
                dc.l $33226648, $88655567, $76600249, $93333339, $88977715
                dc.l $7BAB24B9, $8933333B, $99B65676, $7BAB114B, $9B333333
                dc.l $BB218B27, $BBAB2214, $3B333333, $32BB8B22, $1BBB2221
                dc.l $23333333, $32988B34, $21112222, $33333333, $32399344
                dc.l $20002322, $12333333, $21233443, $20002332, $21122221
                dc.l $12233332, $233, $22211112, $22222223, $223, $23333222
                dc.l $33320232, $22, $2343202, $33320023, $20000022, $2343200
                dc.l $23432002, $22000002, $234320, $2343200, 0
                dc.l unk_23332
                dc.l $223320, 0
                dc.l aEub3              ; "eUb3\""
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2200
                dc.l 0
                dc.l loc_220+2
dword_2158:     dc.l $22000000, 1, $9FFF4, $FFE9180C, 0
                                        ; DATA XREF: ROM:000353BC↓o
                dc.b $22 ; "
                dcb.b 3,$22
                dc.l 0
                dc.l off_20+2
a3333:          dc.b '3333"',0
                dcb.b   2,0                    ; align $10
                dc.l loc_232+1
                dc.b $34 ; 4
aDdd3:          dc.b 'DDD3 ',0          ; DATA XREF: ROM:00042120↓o
                                        ; ROM:000422C4↓o ...
off_218B:       dc.l off_20+3           ; DATA XREF: ROM:00042130↓o
                                        ; ROM:000422D4↓o ...
a4ddddd2:       dc.b '4DDDDD2',0
                dc.l loc_232+1
aD333ddc:       dc.b 'D333DDC ',0
dword_21A4:     dc.l $233433, $33333434, $66443200, $233333, $33333346
                                        ; DATA XREF: ROM:0003F29C↓o
                                        ; ROM:00043CEC↓o ...
                dc.l $55644320, $2233333, $33333445, $55544320, $2323333
                dc.l $33334345, $55544432, $22233333, $33333446, $55644432
                dc.l $22323333, $33333344, $66434432, $22233333, $33333334
                dc.l $34344432, $22233333, $33333333
byte_2200:      dcb.b 2,$33             ; DATA XREF: ROM:0000366C↓o
                                        ; ROM:0000A064↓o ...
word_2202:      dc.w $4432              ; DATA XREF: ROM:0000A0A2↓o
                                        ; ROM:0000CEA0↓o
                dc.b $22 ; "
                dc.b $22
                dcb.b 2,$33
dword_2208:     dc.l $33333333, $33334432, $22223333, $33333333, $33334332
                                        ; DATA XREF: ROM:00020D04↓o
                dc.l $22222333
byte_2220:      dcb.b 2,$33             ; DATA XREF: ROM:00027880↓o
                                        ; ROM:00037F38↓o ...
word_2222:      dc.w $3333              ; DATA XREF: ROM:000014E1↑o
                                        ; ROM:00001B08↑o ...
dword_2224:     dc.l $33344332, $2222233, $33333333, $33343320, $2222223
                                        ; DATA XREF: ROM:00027DD8↓o
                                        ; ROM:00003608↓o ...
                dc.l $33333333, $33433320, $232222, $23333333, $33333200
                dc.l $23222, $22233232, $32322000, $2322, $22222323, $23220000
                dc.l $232, $22222222, $22200000, $22, $22222222, $22000000
                dc.l 0
                dc.b $22 ; "
                dcb.b 3,$22
                dc.l 0
                dc.l dword_10010
                dc.l $FFF2FFE3, $1E0E0022, $22222222, $22220000, 0
                dc.l loc_220+2
a34dc:          dc.b '34DC"',0
unk_22AA:       dc.b   0                ; DATA XREF: ROM:00038EE0↓o
                dc.b   0
                dc.l 0
                dc.l word_2222+1
a343:           dc.b '343"',0           ; DATA XREF: ROM:00003624↓o
                dcb.b   3,0                    ; align 4
                dc.l 2, $22222332, $43232000, 0
                dc.b   2
                dc.b $23
                dcb.b 2,$33
                dc.b $33 ; 3
                dc.b $24 ; $
                dc.b $94
                dc.b $24 ; $
                dc.b $32 ; 2
                dc.b $23 ; #
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $32 ; 2
                dc.b $49 ; I
                dc.b $84
                dc.b $23 ; #
                dc.b $42 ; B
                dc.b $23 ; #
                dc.b $90
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $98
                dc.b $84
                dc.b $23 ; #
                dc.b $43 ; C
                dc.b $29 ; )
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $33 ; 3
                dc.b $56 ; V
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $32 ; 2
off_2300:       dc.l loc_220+2          ; DATA XREF: ROM:00027D78↓o
                dc.b $20
                dc.b   2
                dc.b $22 ; "
                dc.b $34 ; 4
                dc.b $64 ; d
                dc.b $34 ; 4
                dc.b $43 ; C
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $20
                dc.b   2
                dc.b $23 ; #
                dc.b $12
                dc.b $34 ; 4
                dc.b $43 ; C
                dc.b $46 ; F
                dc.b $64 ; d
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b   0
unk_2320:       dc.b $23 ; #            ; DATA XREF: ROM:00007030↓o
                                        ; ROM:00008D90↓o ...
unk_2321:       dc.b $33 ; 3            ; DATA XREF: ROM:00005048↓o
unk_2322:       dc.b $12                ; DATA XREF: ROM:00002339↓o
                                        ; ROM:00003904↓o ...
a34euc32:       dc.b '34eUC32',0        ; DATA XREF: ROM:000079AD↓o
                                        ; ROM:000094F0↓o ...
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $33 ; 3
                dc.b $22 ; "
                dc.b $12
byte_2331:      dc.b $23, $94           ; DATA XREF: ROM:00022A8C↓o
                                        ; ROM:00002638↓o ...
aEub3:          dc.b 'eUb3"',0          ; DATA XREF: ROM:00001928↑o
                                        ; ROM:00002148↑o ...
                dc.l unk_2322
byte_233D:      dc.b $2B, $B2, $29      ; DATA XREF: ROM:0001D92C↓o
                dc.b $84
aEua:           dc.b 'eUa! ',0          ; DATA XREF: ROM:0000A7D4↓o
                                        ; ROM:0000C7B4↓o ...
                dcb.b   1,0                    ; align 4
dword_2348:     dc.l $2322298, $91255865, $551161B0, $2220, $B892B56, $68885579
                                        ; DATA XREF: ROM:0000CCFC↓o
                                        ; ROM:00037F1C↓o ...
                dc.l $87900000, $22002B89, $57555568, $888811B0, $2002
                dc.l $22985655, $67788888, $9B000000, $23222B, $676557BB
                dc.l $BBBBB670, $222, $2237B777, $70BBB775, $75560000
                dc.l $2200234, $BBBB100B, $96776777, $200, $234111, $2200B776
                dc.l $55700000, 2, $30011220, $777700, 0
                dc.l $222000, $11100000, 0
                dc.l word_6222
                dc.l $761100
                dcb.l 2,0
                dc.b $55 ; U
aVpevp:         dc.b 'VpeVp',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l byte_6677
aPgwp:          dc.b 'pgwp',0
                dcb.b   3,0                    ; align 4
                dc.l 1, $BB77711B, $BB700000, 0
dword_240C:     dc.l $1AA756, $AAB1179B, 0
                                        ; DATA XREF: ROM:00025998↓o
                dc.l dword_1B8+3
                dc.l $A66AA88A, $B1BAABB0, 0
                dc.b   1
                dcb.b 3,$11
                dc.l $11111111
                dc.b $11, $10
word_2432:      dc.w 0                  ; DATA XREF: ROM:00001728↑o
                                        ; ROM:0000AF8D↓o
dword_2434:     dc.l 1, $10FFF0, $FFE8190E
                                        ; DATA XREF: ROM:0000AF9D↓o
                dcb.l 2,0
                dc.l $200000
                dcb.l 2,0
                dc.l off_20+2
                dc.l 0
                dc.l 2, $22222000, $232000, 0
                dc.l loc_220+3
                dc.b $42 ; B
                dc.b $20, 0, $24
                dc.b $32 ; 2
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l $223342, $234200, 0
                dc.l 2, $23342023, $34200000, $222, $22002233, $42233432
dword_24A0:     dc.l 2, $23444322, $22333323, $33420000, $2222223, $34432256
                                        ; DATA XREF: sub_FA588+236↓o
                dc.l $34333343, $20000000, $22332, $25675563, $33456000
                dc.l 0
                dc.b $22 ; "
aUub332w:       dc.b '#uUb332w',0
                dcb.b   2,0                    ; align 4
                dc.b $22 ; "
a3euudc6u:      dc.b '""3eUUdC6U',0
dword_24E8:     dc.l $223432, $23456655, $52244432, $27002222, $22223BB6
                dc.l $57655663, $65437500, $223, $B9B86522, $22333643
                dc.l $20000000, $224B9B89, $B2233222, $43422000, $233B
                dc.l $989B2233, $299B2432, $20000000, $2331B9B2, $23232989
                dc.l $92422200, $211, $22126523, $22892322, $22200000
                dc.l $765719, $61122223, $32200000, $77, $711B7112, $22222200
                dc.l 0
                dc.l $1BB7571, $17222222, $20000000, $1BA7, $56AABB11
                dc.l $11100000, 1, $BBB66AA8, $8AB1BABB, $10000000, $11111
                dc.l $11111111, $11111000, 1, $10FFF0, $FFE12010, $24
                dcb.l 3,0
                dc.l off_20+3
                dc.b $42 ; B
                dc.b '""""',0
                dc.l dword_42000
                dcb.b   2,0                    ; align 4
                dc.l loc_226+3
                dc.b $B3
aB4d3:          dc.b 'B4D3"',0
                dc.b 'C ',0
                dcb.b   2,0                    ; align 4
                dc.l off_22329
dword_25DC:     dc.l $89342334, $443223B9, $20000000, $233329, $88233333
                dc.l $43333398, $20000000, $232222B, $92365843, $33485439
                dc.l $20000000, $23222222, $23485884, $3499983B, $20000000
                dc.l $22000022, $34899999, $36556932, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $222
                dc.b $34 ; 4
                dc.b $96, $55, $65
aVuvc:          dc.b 'VUVC ',0
                dcb.b   2,0                    ; align 4
                dc.l byte_2331+1
                dc.b $34 ; 4
                dc.b $65, $57, $15
aQuuc:          dc.b 'QuUC ',0
                dcb.b   2,0                    ; align 4
                dc.l word_23322
                dc.b $34 ; 4
aUvuweuc:       dc.b 'UVuWeUC ',0
                dcb.b   2,0                    ; align 4
                dc.l byte_23222
                dc.b $33 ; 3
                dc.b $65
                dcb.b 2,$55
dword_2660:     dc.l $55555693, $20000000, $22201, $29866689, $76966889
                                        ; DATA XREF: ROM:00025E00↓o
                dc.l 0
                dc.l word_22022
                dc.b $1B
                dc.b $98
                dcb.b 2,$88
                dc.l $1188889B, 0
                dc.l word_20222
                dc.l $21B98888, $888889B0, 0
                dc.l loc_220+2
                dc.b $20
                dc.b $21, $B9, $89
                dc.l $1889B000, 0
                dc.l loc_220+2
                dc.l $9821BB9, $8BBB2890, 0
                dc.l loc_220
                dc.b $98
                dc.b $92, $B9, $9B
                dc.l $B99B2989, 0
                dc.l loc_208+1
dword_26CC:     dc.l $89B2BB98, $89BB2B98, $90000000, $78, $9B122BBB, $BBB220B9
                dc.l $87000000, $777756, $700322BB, $BB223007, $65777700
                dc.l $7655677, $16321122, $22112301, $77655670, $7775556
                dc.l $76216700, $1161667, $65557770, $76556555, $71777100
                dc.l $1B177717, $55565567, $77776575, $71771100, $1B117717
                dc.l $57567777, $75776, $57111000, $1B11175, $67757000
                dc.l $7567B7, $71710000, $117717, $7B765700, $777BBB, $B7100000
                dc.l $11BB, $BBB77700, $BBBBB, $B1000000, $1B, $BBBB1000
                dc.l $1BBBB, $10000000, 0
                dc.b $11
                dc.b $11, $10, 0
                dc.l byte_1BBB1
                dcb.l 3,0
                dc.l dword_1100+$10
                dcb.l 3,0
                dc.l off_20010+1
                dc.l $FFEEFFE1, $2010000E, $FFED0602, 0
                dc.b $24 ; $
                dcb.b   3,0                    ; align $10
                dcb.l 3,0
                dc.b $23 ; #
aB:             dc.b 'B""""',0
                dcb.b   1,0                    ; align 4
                dc.b   4
                dc.b $20
                dcb.b 2,0
dword_27D8:     dc.l 2, $29B34234, $44332200, $43200000, $223, $29893423
                dc.l $34443223, $B9200000, $2333, $29882333, $33433333
                dc.l $98200000, $23222, $2B923655, $63334664, $39200000
                dc.l $232222, $22236555, $54345556, $3B200000, $220000
                dc.l $22345555, $56355555, $32000000, $200002, $22345556
                dc.l $15516555, $43200000, $23, $32345551, $15511555, $43200000
                dc.l $6233, $22345551, $15511555, $43200060, $75632, $22336557
                dc.l $15517556, $93200657, $75075622, $1298666, $89769668
                dc.l $89000657, $76565520, $221B9888, $88118888, $9B000556
                dc.l $7655662, $2221B988, $88888889, $B0006655, $765758
                dc.l $889B21B9, $891889BB, $98885756, $655676B, $BBBB121B
                dc.l $B98BBB2B, $BBBB6765, $7777172, $2212B9, $9BB99B20
                dc.l $7177, 0
                dc.b   2
                dc.b $22, $12, $BB
dword_28E0:     dc.l $9889BB20          ; DATA XREF: ROM:00055FAC↓o
                dcb.l 2,0
                dc.l $222122B, $BBBBB220
                dcb.l 2,0
                dc.b   2
                dcb.b   1,0                    ; align 2
                dc.b   3
                dc.b $22
                dc.l $BBBB2230
                dcb.l 2,0
                dc.l $63211
                dc.b $22 ; "
                dc.b $22, $11, $23
dword_2914:     dcb.l 2,0               ; DATA XREF: ROM:00059DA0↓o
                dc.l $752257, $11522, $50000000, 0
dword_292C:     dc.l $777767, $1B1777, $70000000, 0
                                        ; DATA XREF: ROM:00055E90↓o
                                        ; ROM:00055E98↓o ...
                dc.b   7
                dc.b $61, $77, $71
                dc.l $1B1777, $16B00000, 0
dword_294C:     dc.l $B7771110, $1B111, $77BB0000, $B, $BB777100, $1177
                dc.l $7BBBB000, $BB, $BBB71000, $11, $BBBBBB00, $BBB, $BBB10000
                dc.l 0
dword_2984:     dc.l $1BBBBB10, $1BB, $BB100000, 0
                                        ; DATA XREF: ROM:0000CC2C↓o
                                        ; ROM:00043EE0↓o ...
                dc.l $111110, $1BB, $B1000000
                dcb.l 2,0
                dc.l $11, $10000000
                dcb.l 2,0
                dc.l $5705670, $67007000, $56007700, $20011, $FFEEFFE2
                dc.l $1E10000E, $FFE30702, $777000, $222, $33672200, 0
dword_29E4:     dc.l $765706, $70222311, $58115112, 7, $76575, $72224955
                dc.l $89998594, $22276075, $6556555, $79249588, $B111B859
                dc.l $28975756, $7775556, $7829888B, $11111B88, $92275556
                dc.l $7655677, $12298891, $11111198, $82276555, $777756
                dc.l $722988B1, $1BAB11B8, $82017765, $79, $822B88B1, $B989B1B8
                dc.l $92076577, $22, $98229899, $88888998, $B289B000, $222
                dc.l $B982B988, $88888889, $B29B0000, $220, $B992B98, $8888889B
                dc.l $29B00000, $200, $22B9B22B, $99999B22, $9B000000
                dc.l $202, $222BB222, $BBBBB22B, $B0000000, 2, $200212B9
                dc.l $99999B2B, 0
                dc.l 2, $2212B9, $88889B20
                dcb.l 2,0
                dc.b   2
                dc.b $22, $12, $BB
                dc.l $9889BB20
                dcb.l 2,0
                dc.l $222122B, $BBBBB220
                dcb.l 2,0
                dc.b   2
                dcb.b   1,0                    ; align 2
                dc.b   3
                dc.b $22
                dc.l $BBBB2230
                dcb.l 2,0
                dc.l loc_310+1
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $11
                dc.b $30 ; 0
                dcb.l 2,0
                dc.l $63220
off_2B0C:       dc.l loc_220+3          ; DATA XREF: ROM:0009B9A5↓o
                dcb.l 2,0
dword_2B18:     dc.l $752257, $11522, $50000000, 0
                                        ; DATA XREF: ROM:000593F9↓o
                dc.l $767767, $1BB677, $60000000, 0
                dc.b   7
                dc.b $51, $77, $71
                dc.l $1B1777, $75B00000, 0
                dc.b $B7
                dc.b $66, $11, $10
                dc.l byte_1B111
                dc.b $67 ; g
                dc.b $AB
                dcb.b 2,0
                dc.l $B, $AB767100, $1177, $7BBAB000, $BA, $BBB71000, $11
                dc.l $BBBBAB00, $BAB, $BBB10000, 0
                dc.l $1BBBBA10, $1AB, $BB100000, 0
dword_2B90:     dc.l $111110, $1BB, $B1000000
                                        ; DATA XREF: ROM:0000661C↓o
                dcb.l 2,0
                dc.l $11, $10000000
                dcb.l 2,0
                dc.l $77006700, $70005560, $77705670, $77000002, $EFFEC
                dc.l $FFEB1610, $CFFEC, $10040000, $22, $22222220, $22000
                dc.l 0
                dc.l word_2222
                dc.b $23 ; #
                dcb.b 2,$44
                dc.b $32
                dc.l $20229000, 0
dword_2BF4:     dc.l $223244, $32333344, $32290000, $60000000, $2333239
                dc.l $94233333, $432B0006, $57000000, $22222238, $89333333
                dc.l $33320006, $57050000, $238, $94333333, $33332005
                dc.l $56560020, $2239, $44436556, $43464066, $B1670002
                dc.l $62223324, $56445555, $64556057, $AB100007, $56232224
                dc.l $64365555, $56555967, $A1B17507, $56222223, $43365556
                dc.l $15615B71, $A1B17656, $55222223, $33365551, $15115700
                dc.l $A1B10765, $56602322, $33985551, $1511600B, $A1B10076
                dc.l $57598892, $29888557, $1627900B, $81B10655, $676BB989
                dc.l $2B988888, $8118B00A, $81B10777, $707000B8, $922B9888
                dc.l $889B76BA, $A1B10000, $B, $B222B1BB
unk_2CCC:       dc.b $B4                ; DATA XREF: RunPlayerCollision_TheMachine+534↓o
                                        ; RunPlayerCollision_TheMachine+546↓o ...
                dc.b $44, $55, $75
                dc.l $A1B10000, 0
                dc.b $12
                dc.b $23, $B9, $88
                dc.l $44336576, $51110000, 0
                dc.b   1
                dc.b $23, $4B, $99
                dc.l $321176BA, $61110000, 0
                dc.l $1234BB, $321227BA, $A1B10000, 0
                dc.l byte_12342
                dc.b $32 ; 2
                dc.b $12, $10, $1B
                dc.l $A1B10000, 0
                dc.l off_1220+2
                dc.b $21 ; !
                dc.b $11, 0, 1
                dc.b $B1
                dc.b $B1
                dcb.b 2,0
                dc.l 0
off_2D28:       dc.l asc_110+1          ; DATA XREF: ROM:00021DBC↓o
                                        ; "C)SEGA 1993.SEP"
                dc.l $11100000, $111011B0, $B1AB, $B1BA, $B000BB1A, $AB000B1A
                dc.l $AB000B1B, $AB000AB1, $ABB00AA1, $AAB00AA1, $BA1065AB
                dc.l $1A10565A, $1A105B65, $1A106BA6, $1B107BBA, $1B1011BB
                dc.l $1B100011, $11000002, $EFFEC, $FFE91810, $CFFF1, $10040000
                dcb.l 2,0
                dc.l 6
                dcb.l 3,0
                dc.l off_64+1
                dc.b $70 ; p
                dcb.b   3,0                    ; align 4
                dc.l off_20+2
                dc.b $22 ; "
                dcb.b 2,$22
                dc.b $20
                dc.l byte_22065
dword_2DB0:     dc.l $70570000, $2222, $23333332, $20229055, $65670000
                dc.l $60023244, $32334444, $32290611, $B6700007, $56233239
                dc.l $94233222, $432B05B1, $AB007507, $56022238, $89332344
                dc.l $323426B1, $BAB07656, $55000238, $94336556, $434647BB
                dc.l $1AAB0765, $56562239, $44345555, $6355600B, $1AAB0076
                dc.l $65673324, $56365555, $5655500B, $1BAB0655, $76796224
                dc.l $64365555, $5555500A, $B1AA0777, $7989223, $43365556
                dc.l $1561500A, $A1AA0000, $98923, $33365551, $1511500A
                dc.l $A1BA0000, $B892, $33985551, $15116065, $AB1A0000
                dc.l $B89, $29888557, $16279056, $5A1A0000, $B8, $2B989998
                dc.l $8118B55B, $651A0000, $B, $12B8B1B9, $889B4657, $A61B0000
                dc.l 1, $1229118B, $BBB43276, $BA1B0000, 0
                dc.b $12
                dc.b $22, $98, $B9
                dc.l $89432111, $BB1B0000, 0
                dc.b   1
                dc.b $23, $4B, $99
                dc.l $94321211, $11110000, 0
                dc.l $1234BB, $43212100
                dcb.l 2,0
                dc.l byte_12343
                dc.b $32 ; 2
                dc.b $12, $10, 0
dword_2EE0:     dcb.l 2,0               ; DATA XREF: PrintBonusStageMsg+26E↓o
                dc.l off_1220+2
                dc.l $21110000
                dcb.l 2,0
                dc.l asc_110+1          ; "C)SEGA 1993.SEP"
                dc.l $11100000, $B, $1000000A, $B100B00A, $1B10B00A, $1B10100A
                dc.l $1B1010BA, $1B1010B8, $1B1010A8, $1B101BAA, $1B10175A
                dc.l $1B101765, $11106BA6, $11107BAA, $1B1001BA, $1B10001B
                dc.l $1B100001, $11000001, $10FFEC, $FFE21F10, $2222, $22222222
                dc.l $20000000, 0
                dc.l 2, $22233333, $32220000
                dcb.l 2,0
                dc.l unk_22334
                dc.b $44 ; D
                dc.b $43, $22, 0
                dcb.l 2,0
                dc.l loc_220+3
a343_0:         dc.b '343"',0
                dcb.b   3,0                    ; align 4
                dc.l byte_22222
                dc.b $22 ; "
a2c:            dc.b '""""2C# ',0
                dcb.b   2,0                    ; align 4
                dc.l loc_220+3
                dc.b $33 ; 3
                dc.b $44, $43, $32
                dc.l $33249424, $32232000, 2, $22333323, $32498423, $42239000
                dc.l 0
                dc.l $223233, $34988423, $43290000, 0
                dc.l byte_22233
aV33342:        dc.b 'V33342',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l dword_2224+$10
                dc.b $64 ; d
a4c342:         dc.b '4C342',0
                dc.l word_2222
                dc.b $22
                dc.b $22 ; "
                dc.b $22, $12, $34
aCfd342:        dc.b 'CFd342',0
                dcb.b   1,0                    ; align 4
                dc.b   7
                dc.b $75 ; u
                dc.b $99
                dc.b $88
byte_3000:      dc.b $93                ; DATA XREF: ROM:0001E798↓o
                                        ; ROM:0001E7A0↓o ...
                dc.b $33 ; 3
                dc.b $12
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $65 ; e
                dc.b $55 ; U
                dc.b $43 ; C
                dc.b $33 ; 3
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b $65 ; e
                dc.b $56 ; V
                dc.b $57 ; W
                dc.b $BB
                dc.b $98
                dc.b $32 ; 2
                dc.b $12
                dc.b $23 ; #
                dc.b $94
                dc.b $65 ; e
                dc.b $55 ; U
                dc.b $62 ; b
                dc.b $33 ; 3
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $71 ; q
                dc.b $22 ; "
                dc.b $B9
                dc.b $B2
                dc.b $11
                dc.b $29 ; )
                dc.b $84
                dc.b $65 ; e
                dc.b $55 ; U
                dc.b $61 ; a
                dc.b $21
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b $65 ; e
                dc.b $55 ; U
                dc.b $60 ; `
                dc.b   0
                dc.b $2B ; +
                dc.b $22 ; "
                dc.b $21 ; !
                dc.b $28 ; (
                dc.b $88
                dc.b $65 ; e
                dc.b $55 ; U
unk_3037:       dc.b $11                ; DATA XREF: ROM:000580E8↓o
                                        ; ROM:00058468↓o
                dc.b $51 ; Q
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b $75 ; u
                dc.b $76 ; v
                dc.b $72 ; r
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $2B ; +
                dc.b $B1
                dc.b $19
                dc.b $88
                dc.b $88
                dc.b $55 ; U
                dc.b $71 ; q
                dc.b $67 ; g
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   7
                dc.b $23 ; #
                dc.b $21 ; !
                dc.b $22 ; "
                dc.b $B9
                dc.b $9B
                dc.b $2B ; +
                dc.b $98
                dc.b $88
                dc.b $88
                dc.b $88
                dc.b $11
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $12
                dc.b $2B ; +
                dc.b $99
                dc.b $9B
                dc.b $2A ; *
                dc.b $BB
                dc.b $98
                dc.b $88
                dc.b $88
                dc.b $9B
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $22 ; "
                dc.b $1B
                dc.b $BB
                dc.b $B2
                dc.b $BA
                dc.b $B0
                dc.b $BB
                dc.b $BB
                dc.b $BB
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l $123
                dc.b $34 ; 4
                dc.b $43 ; C
                dc.b $11
                dc.b $A8
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l off_20+2
                dc.b $22 ; "
                dc.b $23, $1B, $A8
                dc.b $10
                dc.b 1, $10, 0
                dcb.b   8,0                    ; align $10
                dc.l $1655B5AA, $10B11000
                dcb.l 2,0
                dc.b $65 ; e
                dc.b $6B, $55, $AB
                dc.b $1B
                dc.b $B1, $10, 0
                dc.l 0
                dc.l 7, $66BA56B1, $BA111000, 0
                dc.l 7, $7BAA671B, $AB111000
                dcb.l 2,0
                dc.b $1A
                dc.b $AA, $71, $7B
                dc.l $B1110000
                dcb.l 2,0
                dc.l $1BAB116B, $11100000
                dcb.l 2,0
                dc.l $1BB11B71, $11000000
                dcb.l 2,0
                dc.b $1B
byte_3111:      dc.b $11, $BB, $11      ; DATA XREF: ROM:0003280C↓o
                dc.l $10000000
                dcb.l 2,0
                dc.b $11
byte_3121:      dc.b $11, $B1, $11      ; DATA XREF: ROM:0003281C↓o
                dcb.l 3,0
                dc.l byte_11110
                dcb.l 2,0
                dc.l byte_20009
                dc.l $FFECFFF2, $F10000C, $FFF70202, 0
                dc.l off_20+2
                dc.b $22 ; "
                dc.b $20
                dcb.b 2,0
                dcb.l 2,0
                dc.l loc_234
                dc.b $44 ; D
                dc.b $42
                dcb.b 2,$22
                dc.l $20023220, 0
dword_3170:     dc.l $22224B, $BBB32344, $32232B00, 2, $22344423, $98B33333
                dc.l $43333200, $223, $44433232, $93332222, $34334322
                dc.l $22333, $33332223, $5633B98B, $23433433, $222222
                dc.l $B98889B4, $643B9858, $B2323322, $29, $88B11B94, $438B1111
                dc.l $9B222292, $2655, $62444123, $98899999, $B8BB79B0
                dc.l $656566, $7622312B, $99BB9855, $888111B0, $6657565
                dc.l $72123112, $B165BB88, $8899BB00, $7767525, $57165561
                dc.l $111111BB, $BBBB5600, $2220B, $BBB656AA, $ABB11111
                dc.l $15757560, $2220BB
unk_3220:       dc.b $BB                ; DATA XREF: ROM:00001A28↑o
                                        ; ROM:0000AB3C↓o
                dc.b $65, $AA, $A8
                dc.l $888AABB1, $BB171770, $11
                dcb.l 2,$11111111
                dc.l $11000000, $20002000, $1000C, $FFEEFFEC, $15100000
                dc.l 0
                dc.b   2
                dc.b '"""""',0
                dcb.b   1,0                    ; align 4
                dc.l 0
dword_325C:     dc.l 2, $23444444, $43332200, 0
                                        ; DATA XREF: ROM:0003F3A0↓o
                dc.l loc_220+3
aD33332:        dc.b 'D3333$2 ',0
                dcb.b   3,0                    ; align 4
                dc.l dword_22344
a3232ibb2:      dc.b '323"2IBB"2',0
                dc.l word_2222
                dc.b $22
unk_3290:       dc.b $23 ; #            ; DATA XREF: ROM:0000AAE0↓o
                dc.b $23, $22, $34
                dc.b $24 ; $
                dc.b $98, $42, $34
                dc.b $22 ; "
                dc.b $39
                dcb.b 2,0
                dc.b   2
                dc.l loc_220+2
byte_32A1:      dc.b $22, $23, $43      ; DATA XREF: ROM:00021DAC↓o
dword_32A4:     dc.l $49884234, $32900000, $223, $32222335, $63333333
                dc.l $43200000, $22333, $22213346, $43443333, $43200000
                dc.l $233322, $23123433, $9885B234, $33430000, $2332223
                dc.l $44124333, $88588B23, $32330000, $2332B988, $93123B95
                dc.l $591B8922, $39130000, $232B98BB, $92123988, $88891893
                dc.l $91200002, $76569B11, $11113B88, $88889889, $88B00656
                dc.l $56676233, $443113B9, $88888891, $19B06657, $56571112
                dc.l $221BB13B, $B9888889, $BB007767, $52557213, $21B99B11
                dc.l $1BBBBBBB, 0
                dc.b $22 ; "
                dc.b $27, $26, $55
dword_3350:     dc.l $71122176, $71756575, $60000002, $2200BA65, $6BB11BB1
                dc.l $17657576, $70000002, $BBA656, $AAABB11B, $B0000000
                dc.l 0
                dc.b  $B
                dc.b $BA, $A6, $6A
                dc.l $A888ABB1, $BBB00000, 0
                dc.l $1111111, $11111111, $11100000, 1, $10FFEE, $FFE71A0E
                dc.l 0
                dc.l $222242, $22220002, 0
                dc.l dword_22234
                dc.l $23942333, $222B0000, $23, $44432489, $42443329, 0
dword_33D0:     dc.l $2343332, $29889323, $44320000, $2222, $23222989
                dc.l $B3333343, $20000002, $20002223, $29BB3333, $33343200
                dc.l $20022, $32233343, $33222233, $32200000, $2344223
                dc.l $36543346, $64232720, $2343, $32233464, $33655122
                dc.l $16200002, $32222223, $33443365, $56161500, $222200
                dc.l $2233333, $33455555, $56000222, $22212, $3333B986
                dc.l $558826B0, $200B988, $8921233B, $98888889, $11B0000B
                dc.l $989BB22B, $122B9888, $88889B00, $755711, $22B89BBB
                dc.l $B988889B, $B0000765, $672234B9, $89B21BBB, $BBB00000
                dc.l $76555577, $234BBB23, $17675700, $7555, $56660234
                dc.l $11123765, $70000000, $76675700, $230001, $23770000
                dc.l $777, $66006723, $12300
                dcb.l 2,0
                dc.b $55 ; U
aFpwvp:         dc.b 'fpwVp',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l $66555
aVu:            dc.b '`vU`',0
                dcb.b   3,0                    ; align 4
                dc.l 1, $BB77711B, $BB700000, 0
                dc.l $1AA756, $AAB1179B, 0
                dc.l dword_1B8+3
                dc.l $A66AA88A, $B1BAABB0, 0
                dc.b   1
                dcb.b 3,$11
dword_3508:     dc.l $11111111, $11100000, $10010, $FFEAFFE1, $200E0000
                                        ; DATA XREF: ROM:00024079↓o
                dc.l $2222222, $22000000, 0
dword_3528:     dc.l $222333, $32234422, 0
                                        ; DATA XREF: ROM:0002454C↓o
                                        ; ROM:000243A0↓o
                dc.l loc_220+2
                dc.b $22 ; "
aB3d:           dc.b '##B3D"',0
                dc.l 0
dword_3544:     dc.l $20000222, $24942333, $34222220, 0
                                        ; DATA XREF: ROM:00024034↓o
                                        ; ROM:000240D0↓o
dword_3554:     dc.l $222489, $42333342, $23B00000, $222, $24889423, $33432900
                dc.l 0
                dc.b $22 ; "
                dcb.b 2,$23
                dc.b $84
a33342:         dc.b '33342',0
                dcb.b   2,0                    ; align 4
                dc.l byte_23223
                dc.b $34 ; 4
aDc3342:        dc.b 'DC3342',0
                dc.l off_20+3
                dc.b $22 ; "
                dc.b $23, $35, $63
                dc.b $39 ; 9
                dc.b $99
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $36 ; 6
                dc.b $33 ; 3
                dc.b $98
                dc.b $58 ; X
                dc.b $93
                dc.b $32 ; 2
                dc.b $92
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $13
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $98
                dc.b $58 ; X
                dc.b $82
                dc.b $3B ; ;
                dc.b $92
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $12
                dc.b $3B ; ;
                dc.b $98
                dc.b $88
                dc.b $85
                dc.b $89
                dc.b $29 ; )
                dc.b $92
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b $22 ; "
                dc.b   0
                dc.b $11
                dc.b $29 ; )
                dc.b $85
                dc.b $51 ; Q
                dc.b $11
                dc.b $19
                dc.b $81
                dc.b $12
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $20
                dc.b   0
                dc.b $21 ; !
                dc.b $B9
                dc.b $88
                dc.b $88
                dc.b $55 ; U
                dc.b $58 ; X
                dc.b $67 ; g
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $2B ; +
                dc.b $98
                dc.b $88
                dc.b $88
                dc.b $88
                dc.b $11
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $20
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $BB
                dc.b $98
                dc.b $88
                dc.b $88
                dc.b $9B
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $22, $BB, $22
dword_3600:     dc.l $BBBBBB20, 0       ; DATA XREF: ROM:0004E81D↓o
                dc.l dword_2224+5
                dc.b $89
                dc.b $12, $55, $99
                dc.b $99
                dc.b $B2
                dcb.b 2,0
                dcb.b   4,0                    ; align 8
                dc.b $22 ; "
                dc.b $B8, $92, $B5
                dc.b $66 ; f
                dc.b $B8, $88, $9B
                dc.b $20
                dc.b $75, $50, 0
                dc.l a343+4             ; ""
dword_3628:     dc.l $85755556, $8889B767, $75500000, $222B8565, $56779889
                dc.l $B7576670, $2200, $B6765574, $BBBB2776, $77700000
                dc.l $20002277, $77234222, $22077700, $2000, $22200222
                dc.l $30011220, 0
                dc.l byte_2200
                dc.l $222000, $11100000, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $6222
                dc.l $761100, 0
                dc.l 7, $55567765, $56700000, 0
                dc.l $76677
aQgwp:          dc.b 'qgwp',0
                dcb.b   3,0                    ; align 4
                dc.l 1, $BB77711B, $BB700000, 0
                dc.l $1AA756, $AAB1179B, 0
                dc.l dword_1B8+3
                dc.l $A66AA88A, $B1BAABB0, 0
                dc.b   1
                dcb.b 3,$11
                dc.l $11111111, $11100001, $10FFEA, $FFE71A10, $222, $22222222
                dcb.l 2,0
                dc.l $222333, $32234433, $22000000, 0
                dc.b   2
aB3dc:          dc.b '""##B3DC ',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $222
                dc.b $24 ; $
                dc.b $94, $23, $33
a42:            dc.b '42# ',0
                dcb.b   3,0                    ; align 4
                dc.l off_20+2
                dc.b $24 ; $
                dc.b $89, $42, $33
                dc.b $33 ; 3
                dc.b $42, $23, $90
                dc.l 0
                dc.l loc_220+2
                dc.l $24889444, $42432900, 0
                dc.l word_2222
                dc.l $33843322, $34243200, 0
                dc.l byte_23223
                dc.b $34 ; 4
aD6vcB:         dc.b 'D6VC#b',0
                dc.l $AB000
dword_3764:     dc.l $232223, $35634555, $64265200, $ABB100, $2322223
                dc.l $36436567, $56475200, $ABB100, $2322213, $33336511
                dc.l $55115200, $A1B100, $23222212, $33336511, $55115200
                dc.l $A1B100, $23220011, $23B98571, $55765000, $A81B100
                dc.l $22200221, $22988855, $58629000, $BA81B100, $220022BB
                dc.l $22B88888, $8811B076, $BAA1B100, $20022989, $12559988
                dc.l $8889B255, $75A1B100, $2B892, $B5669BBB, $BBBB2265
                dc.l $76511100, $22B885, $75555611, $11121176, $BA611100
                dc.l $222B85, $655677B4, $42111017, $BAA1B100, $2222B6
                dc.l $76557B32, $34210001, $1BA1B100, $220011, $1777B321
                dc.l $23765510, $1B1B100, $200212, $34423221, $17655671
                dc.l $111000, $212, $23432221, $11BB77B1, $10000000, $221
                dc.l $22222211, $1AA756AA, $B1100000, $222, $12222111
                dc.l $BBA66AA8, $8AB10000, $200, $1111101, $11111111, $11110000
                dc.l $2000E, $FFE8FFEB, $16100008, $FFF30E04, $22, $22222222
                dc.l $20000000, 0
                dc.l byte_22233
                dc.b $33 ; 3
a4c2:           dc.b '"4C2 ',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l $222222, $32342334, $44320000, 0
                dc.b   2
                dc.l word_2222
aIb33c2:        dc.b 'IB33C"2',0
                dcb.b   3,0                    ; align 4
                dc.l 2, $22489423, $33342239, 0
                dc.l off_20+2
                dc.b $22 ; "
                dc.b $48, $89, $33
                dc.b $33 ; 3
                dc.b $24, $32, $90
                dc.l 0
                dc.l loc_220+2
a8c4d2c:        dc.b '#8C4D2C ',0
                dcb.b   3,0                    ; align 4
                dc.l unk_2322
                dc.b $33 ; 3
aDc34b6Vv:      dc.b 'DC34B6 VV',0
                dc.l loc_232
a3v2EGgp:       dc.b '"3V2"""e ggP',0   ; DATA XREF: ROM:000592C8↓o
dword_3924:     dc.l $232222, $33643456, $75427525, $41711708, $232221
                dc.l $33333651, $15611523, $4557BA8A, $2322221, $23333651
                dc.l $15511521, $556B5AA1, $2322001, $62679857, $15576421
                dc.l $5675AA1B, $2220022, $51576885, $55862911, $7775A1BB
                dc.l $2200222, $57567988, $88811B11, $1BA61BB1, $2002222
                dc.l $76556B98, $88889B11, $1AA1BB10, $2222, $176557BB
                dc.l $BBBBB9B2, $1B1BB165, $22222, $BB76732B, $98889B23
                dc.l $11BB1655, $22222, $9B556234, $B999B432, $1BB11BB7
                dc.l $22222, $B989B223, $44333322, $1111AA75, $22000, $B89B1122
                dc.l $22222221, $1BBA66, $20000, $BB00111, $11111110, $111111
                dc.l $8A110000, $A1B10000, $1BB10000, $BB100000, $B1000000
                dc.l $10000000
                dcb.l 2,0
                dc.b $51 ; Q
                dcb.b   3,0                    ; align 4
                dc.b $67 ; g
                dc.b $10
                dcb.b 2,0
                dc.l $7B110000, $6AAB1100, $AA88AB10, $11111110, $2000E
                dc.l $FFE8FFEB, $16100008, $FFF70A04, $22, $22222222, $20000000
                dc.l 0
                dc.l byte_22233
                dc.b $33 ; 3
a4c2_0:         dc.b '"4C2 ',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l $222222, $32342334, $44320000, 0
                dc.b   2
                dc.l word_2222
aIb33c2_0:      dc.b 'IB33C"2',0
                dcb.b   3,0                    ; align 4
                dc.l 2, $22489423, $33342239, 0
                dc.l off_20+2
                dc.b $22 ; "
                dc.b $48, $89, $33
                dc.b $33 ; 3
                dc.b $24, $32, $90
dword_3A98:     dc.l 0                  ; DATA XREF: sub_DC3DE+4CE↓o
                                        ; RunPlayerCollision_LavaPowerhouse+9D0↓o ...
                dc.l loc_220+2
a8c4d2cVv:      dc.b '#8C4D2C VV',0
                dc.l off_20+3
a3dc34b6Ggp:    dc.b '"3DC34B6 ggP',0
                dc.l byte_23222
                dc.b $33 ; 3
aV2EQa:         dc.b 'V2"""e qA`',0
dword_3ACC:     dc.l $232222, $33643456, $75427525, $11714000, $232221
                dc.l $33333651, $15611524, $41117000, $2322221, $23333651
                dc.l $15511523, $34571000, $2322001, $62679857, $15576422
                dc.l $25560000, $2220022, $51576885, $55862921, $667165A8
                dc.l $2200222, $57567988, $88811B11, $77B75AB1, $2002222
                dc.l $76556B98, $88889B11, $1BA5B11B, $2222, $176557BB
                dc.l $BBBBB9B1, $BAB61BBB, $22222, $BB76732B, $98889B21
                dc.l $BB111111, $22222, $9B556234, $B999B431, $111111B7
                dc.l $22222, $B989B223, $44333321, $BB11BB75, $22000, $B89B1122
                dc.l $22222221, $111BBA66, $20000, $BB00111, $11111110
                dc.l $111111, $AAB11000, $B11B1000, $1BBB1000, $BB110000
                dc.l $11000000, $67100000, $7B110000, $6AAB1100, $AA88AB10
                dc.l $11111110, $1000C, $FFEEFFE1, $200C0000, 0
                dc.b $29 ; )
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l loc_220+2
                dc.b $22 ; "
                dc.b $22
                dcb.b 2,0
                dc.l 0
                dc.l dword_22344
                dc.l $44332200, 0
dword_3BF4:     dc.l $2233433, $33443320, 2, $22222333, $33334310, $23
                                        ; DATA XREF: ROM:0001EF38↓o
                dc.l $44444333, $22222231, $22, $3988B332, $46671157, $61000244
                dc.l $23993333, $65556118, $1B002243, $223B3443, $36555558
                dc.l $89002332, $22124543, $33655558, $89002322, $2123433
                dc.l $33346888, $8B002220, $2223333, $33B98888, $9B002200
                dc.l $22312333, $33989B89, $B0002000, $23321233, $3398189B
                dc.l $2002, $33222112, $33B99BB0, 2, $32202BBB, $432BB200
                dc.l 2, $220B9889, $32B99B20, 2, $202B8BB1, $2B8889B0
                dc.l 2, $2B9576, $798888B6, $57000000, $2275655, $678889B7
                dc.l $66700000, $2227555, $77999BB5, $77600000, $2207555
                dc.l $54BBBB26, $75600000, $2027656, $72222277, $77700000
                dc.l $22202, $30012000, 0
                dc.l word_20022
                dc.b $30 ; 0
                dc.b 1, $20, 0
                dc.l 0
                dc.l off_6723
dword_3D00:     dc.l $712000, 0         ; DATA XREF: ROM:00063D0D↓o
                dc.l word_5566
                dc.b $70 ; p
                dc.b $77, $56, $70
                dc.l 0
                dc.l byte_6555
                dc.b $60 ; `
                dc.b $76, $55, $60
                dc.l 0
                dc.l byte_1BB77
                dc.l $711BBB70, 0
                dc.l $1AA756, $AAB1179B, 0
                dc.l $1BBA66A, $A88AB1BA, $ABB00000, $1111111, $11111111
                dc.l $11100001, $CFFEE, $FFE1200C, $22, $22222222, $20000000
                dc.l $2233, $44322333, $32220000, $3023444, $33243232
                dc.l $22222000, $3234333, $32494222, $20000200, $2243333
                dc.l $24984222, 0
                dc.l $2342444, $49884222, $20000000, $3424322, $33483322
                dc.l $22000000, $2323465, $63444332, $23200000, $7224655
                dc.l $54365332, $22320000, $5726765, $56346332, $22232000
                dc.l $6115115, $56333331, $22232000, $7715115, $56333321
                dc.l $22223200, $9875175, $589B3311, $20023200, $B268555
                dc.l $88893212, $22002200, $B118888, $919B2422, $22200200
                dc.l $7B98889, $89B24432, $22220000, $657BBB1, $1BB98343
                dc.l $22222000, $7657671, $BB989333, $20022000, $755576
                dc.l $2989B333, $22002000, $765565, $889B9B33, $12200000
                dc.l $76676, $BB1BB233, $12220000, $7704, $33211223, $30000000
                dc.l $43, $20000002, $23656000, $32, $70000000, $22355BB0
                dc.l $622, $67100000, $722567AB, $555, $67B10000, $766677AB
                dc.l $66, $7BBB1000, $7777BAB, $BB, $BBB10000, $1BBAAB
                dc.l $656, $AB100000, $17656B, $A8A5, $61000000, $1BA8A5B
                dc.l $BA8AAB, $10000000, $1BA8AABB, $111111, 0
                dc.b $11
                dcb.b 2,$11
                dc.b $10
                dc.l dword_1000C
                dc.l $FFEEFFE2, $1F0C0000, $222222, $22222000, 0
a3d232:         dc.b '"3D2#32"',0
                dcb.b   1,0                    ; align 2
                dc.b   3
                dc.b 2
a4d322:         dc.b '4D3$22"" ',0      ; DATA XREF: ROM:000637B5↓o
                                        ; ROM:00062ED1↓o
                dc.b   3
aC32ib:         dc.b '#C32IB" ',0
                dc.b   2
                dcb.b   1,0                    ; align 2
                dc.b   2
                dc.b $24
                dc.l $33332498, $42220000, $234, $24444988, $42222000
                dc.l $342, $43223348, $33222200, $232, $34656344, $43322320
                dc.l $722, $46555436, $53322232, $572, $67655634, $63322223
                dc.l $20000611, $51155633, $33312223, $20000771, $51155633
                dc.l $33212222, $32000987, $5175589B, $33112002, $32000B26
                dc.l $85558889, $32122200, $22000B11, $8888919B, $24222220
                dc.l $20007B9, $888989B2, $43322222, $657, $BBB11BB9, $83332222
                dc.l $20000765, $76702B98, $92332002, $20000075, $55762989
                dc.l $BB431200, $20000076, $5565889B, $13431220, 7, $6676BBB1
                dc.l $12322222, 0
                dc.l $77000001, $123570BB
                dcb.l 2,0
                dc.l $123456AA, $B0000000, 7, $1122567A
unk_4000:       dc.b $B0                ; DATA XREF: ROM:000637CD↓o
                                        ; ROM:000C3AD8↓o ...
                dcb.b   3,0                    ; align 4
                dc.l 7, $5676677A, $B0000000, 0
                dc.l $771777BA, $B0000000, 0
dword_4020:     dc.l $BBB11BAA, $B0000000, 7, $67B17656, $B0000000, $BA
                dc.l $B671BBA5, $B0000000, $BBAB, $BB1B8AAB, 0
                dc.l dword_1100+$11
                dc.b $11
                dcb.b 3,$11
                dc.l 1, $CFFEE, $FFE21F0C, $22, $22222222, $20000000, $2233
                dc.l $44322333, $32220000, $3023444, $33243232
unk_4080:       dc.b $22 ; "            ; DATA XREF: sub_D8F22+17FE↓o
                                        ; RunUpdate_LavaPowerhouse+786↓o
                dc.b $22, $20, 0
                dc.l $3234333, $32494222, $20000200, $2243333, $24984222
                dc.l 0
dword_409C:     dc.l $2342444, $49884222, $20000000, $3424322, $33483322
                dc.l $22000000, $2323465, $63444332, $23200000, $7224655
                dc.l $54365332, $22320000, $5726765, $56346332, $22232000
                dc.l $6115115, $56333331, $22232000, $7715115, $56333321
                dc.l $22223200, $9875175, $589B3311, $20023200, $B268555
                dc.l $88893212, $22002200, $B118888, $919B2422, $22200200
                dc.l $7B98889, $89B24432, $22220000, $657BBB1, $1BB98333
                dc.l $22222000, $7657670, $2B989243, $20022000, $755576
                dc.l $2989B243, $12002000, $765565, $88344443, $12200000
                dc.l $76676, $BB232222, $12220000, $7700, $221111, $36000000
                dc.l 0
                dc.b   7
                dc.b $22, $70, 1
                dc.l $236BB000, 0
                dc.b   6
                dc.b $55, $67, 7
                dc.l $1267AB00, 0
                dc.b   7
                dc.b $67, $56, 7
                dc.l $7777BB00, 0
                dc.l $BA757BB0, $177BBB00, $BA, $AAA757AB, $1BBBBB00, $BAA88
                dc.l $AAAB65BB, $17667B00, $11111, $11111111, $BBBB6B00
                dc.l 0
                dc.l $1B, $AABBB700, 0
                dc.l $11, $11111000, $1000C, $FFEEFFE1, $200C0000, $222222
                dc.l $22222000, 0
a3d232_0:       dc.b '"3D2#32"',0
                dcb.b   1,0                    ; align 2
                dc.b   3
                dc.b 2
a4d322_0:       dc.b '4D3$22"" ',0      ; DATA XREF: ROM:00007028↓o
                                        ; ROM:00008D84↓o
                dc.b   3
aC32ib_0:       dc.b '#C32IB" ',0
                dc.b   2
                dcb.b   1,0                    ; align 2
                dc.b   2
                dc.b $24
dword_4210:     dc.l $33332498, $42220000, $234, $24444988, $42222000
                dc.l $342, $43223348, $33222200, $232, $34656344, $43322320
                dc.l $722, $46555436, $53322232, $572, $67655634, $63322223
                dc.l $20000611, $51155633, $33312223, $20000771, $51155633
                dc.l $33212222, $32000987, $5175589B, $33112002, $32000B26
                dc.l $85558889, $32122200, $22000B11, $8888919B, $24222220
                dc.l $20007B9, $888989B2, $43322222, $657, $BBB11BB9, $83332222
                dc.l $20000765, $7670BB98, $93332002, $20000075, $55762989
                dc.l $B3432200, $20000076, $5565889B, $13431220, 7, $6676BB11
                dc.l $22321222, 0
                dc.l $77000211, $22320000, 0
                dc.l loc_210
                dc.b   2
                dc.b $33
                dcb.b 2,0
                dc.l 0
                dc.l loc_210+3
                dc.b $61 ; a
                dc.b $23, $30, 0
                dc.l 0
                dc.l dword_720+2
                dc.l $7B123000, 0
                dc.l dword_744+$33
                dc.l $7BB24700, 0
                dc.l off_74+3
                dc.b $1B
                dc.b $65, $56, $70
dword_4320:     dc.l 0                  ; DATA XREF: ROM:0000CDBC↓o
                                        ; ROM:00027D7C↓o
                dc.l $11, $11767560, 0
dword_4330:     dc.l $11                ; DATA XREF: ROM:0000DE90↓o
                                        ; ROM:00020FD4↓o
                dc.l $1BB757AB
                dc.l 0
                dc.l asc_110+$B         ; "3.SEP"
                dc.b $BA
                dc.b $AA, $B5, $7A
                dc.l $B0000000, $1BA8, $8AAAB65A, $B0000000, $1111, $11111111
                dc.l $10000002, $11FFEE, $FFE12010, $EFFF9, $5020000, 2
                dc.l $22222224, $22020000, 0
                dc.l word_2222+1
                dc.b $44 ; D
aDbib:          dc.b 'DBIB"',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l $223333, $33332498, $42332000, 0
                dc.b $22 ; "
                dcb.b 3,$22
                dc.l $23323388, $92443200, 0
dword_43B0:     dc.l 2, $32323989, $B3334320, 0
                                        ; DATA XREF: ROM:0002601C↓o
                                        ; ROM:00025FEC↓o
off_43C0:       dc.l loc_220+3          ; DATA XREF: ROM:00014270↓o
                dc.l $2233399B, $33333420, 0
                dc.l byte_22343
a3432B:         dc.b '#3432"#B',0
                dcb.b   3,0                    ; align $10
                dc.b   2
aD23ec2fb2:     dc.b '#D2#3eC2fB2',0
                dc.l loc_220+3
a4323fc6ub4:    dc.b '432#3FC6Ub4',0
off_43FD:       dc.l word_2222          ; DATA XREF: ROM:0001C86C↓o
                                        ; ROM:0001CD38↓o ...
                dcb.b 3,$22
                dc.l $23333443, $36555112, 0
                dc.l 2, $23333333, $34555710, 0
off_4420:       dc.l off_20+2           ; DATA XREF: ROM:0000183C↑o
dword_4424:     dc.l $2233333B, $98655881, $60000000, $234, $122333B9
                                        ; DATA XREF: ROM:00020CF4↓o
                                        ; ROM:00021350↓o
                dc.l $88888891, $20000000, $2343, $212222B9, $888889B0
                dc.l 0
                dc.l byte_23432
                dc.b $22 ; "
byte_4455:      dc.b $23, $22, $2B      ; DATA XREF: ROM:00014A48↓o
                                        ; ROM:0001C4C0↓o
                dc.b $96
                dc.b $55, $7B, 0
dword_445C:     dc.l 0                  ; DATA XREF: ROM:00013B04↓o
dword_4460:     dc.l $222222, $B23B8B15, $65555600, 0
                                        ; DATA XREF: ROM:00026B08↓o
dword_4470:     dc.l $B, $223B9885, $75556700, 0
                                        ; DATA XREF: ROM:000145A8↓o
                dc.l 2, $32321196, $75555700, 0
                dc.l off_20+3
                dc.l $2132BBB7, $16556700, 0
                dc.l unk_BB22
                dc.b $21 ; !
                dc.b $3B, $98, $8B
                dc.l $7667000, 0
                dc.l $BA8B0
                dc.l $243BBB2
                dcb.l 2,0
                dc.l $BAAAB0, $332211, $30000000, 0
                dc.b  $B
                dc.b $5A, $A5, $56
                dc.l $320001, $23000000, 0
                dc.b $B5
aEtd2:          dc.b '[etD2',0
                dcb.b   1,0                    ; align 4
dword_44E8:     dc.l $12300000, $B, $A7617612, $22200000, $1760000, $BA
                dc.l $BB771767, 0
                dc.b   7
                dc.b $55, $60, 0
                dc.l $AA0BAB, $BB110000, 0
                dc.b   7
                dc.b $67, $B5, $5A
                dc.l $8AB11ABB, $11000000, 0
                dc.l $77BA56B, $B11B1B11
                dcb.l 2,0
dword_4538:     dc.l $1BA67B, $1BB11100 ; DATA XREF: ROM:000147B8↓o
                dcb.l 2,0
dword_4548:     dc.l $1BBB11, $B1100000 ; DATA XREF: ROM:00014C44↓o
                dcb.l 2,0
                dc.l byte_1B1B1
unk_455C:       dc.b $10                ; DATA XREF: ROM:00013A98↓o
                dcb.b   3,0                    ; align $10
dword_4560:     dcb.l 2,0               ; DATA XREF: ROM:0002893C↓o
                dc.l dword_1100+$10
                dc.l dword_AAB0
                dc.l $B110BB10, $B1001000, $10010, $FFF0FFE2, $1F0E0000
                dc.l $22, $22242222, $200000, 2, $22343249, $42332220
                dc.l 0
                dc.b   2
                dc.b $23
                dcb.b 2,$33
                dc.l $24984244, $33200000, $22222, $22223388, $92334332
                dc.l 0
                dc.l off_20+2
                dc.l $3988B333, $34332000, 0
unk_45CC:       dc.b $22 ; "            ; DATA XREF: ROM:00013B70↓o
                dc.b $23, $39, $9B
a333c2:         dc.b '333C2',0
                dc.l off_20+2
                dc.b $32 ; 2
a3c332:         dc.b '#3C3""32',0
                dc.l dword_2224+$10
                dc.b $42 ; B
a6t3D:          dc.b '#6T3&d# ',0
                dc.l byte_23343
                dc.b $32 ; 2
                dc.b $23
dword_45F8:     dc.l $34643365, $56221000, $2222222, $22233344, $33655116
                dc.l $10000000, $23, $33333345, $57151000, 0
                dc.l $2123333, $B9865582, $60000000, $2321, $233B9888
                dc.l $88811000, 2, $3422122B, $98888889, $B0000000, $2343BB
                dc.l $9222B988, $889B0000, $2222, $2B98B299, $B1BBBB00
                dc.l 0
                dc.l byte_7557
                dc.l $19889B65, $60000000, 7, $65672988, $8B775600, 0
                dc.l $765555, $79889B16, $67000000, $75, $55566399, $BB677700
                dc.l 0
                dc.l $766757, $22344477, $70000000, 7, $77661177, $13400000
                dc.l 0
                dc.l $11, $17553220
                dcb.l 2,0
                dc.b   1
                dc.b $BA, $BB, $65
                dc.l $52000000, 0
                dc.l dword_11A4+6
                dc.b $AB
                dc.b $76, $70, 0
                dcb.l 2,0
                dc.l $11BAAAB7
                dcb.l 2,0
                dc.l byte_1771B
                dc.b $A9
                dc.b $55
                dcb.b 2,0
                dc.l 0
dword_46FC:     dc.l $1B, $BB71B66A, $B0000000, 0
                                        ; DATA XREF: ROM:0002065C↓o
                dc.l $1BB77B, $1BAAABB0, 0
                dc.l dword_1B8+3
                dc.l $77BBB1BA, $88ABB000, 0
                dc.b   1
                dcb.b 3,$11
                dc.l $11111111, $10000000, $10010, $FFF0FFE2, $1F100000
                dc.l 2, $22242222, $20020000, 0
                dc.l word_2222+1
                dc.b $42 ; B
a9b32:          dc.b '9B32"',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l $223333, $32489424, $43320000, 0
                dc.b   2
                dcb.b 3,$22
                dc.l $22988932, $34332000, 2, $22000002, $22989B33, $33433200
                dc.l 0
                dc.l loc_220+2
                dc.b $32 ; 2
                dc.b $9B, $B3, $33
a343_1:         dc.b '343 ',0
                dcb.b   3,0                    ; align $10
                dc.l byte_22322
a34323:         dc.b '3432"#3 ',0
                dcb.b   3,0                    ; align $10
                dc.b   2
aD3ec2fb2p:     dc.b '#D"3eC2fB2p',0
                dcb.b   3,0                    ; align $10
a433fc6ub:      dc.b '#43"3FC6Ub',$27,'`',0
                dc.l loc_220+2
                dcb.b 3,$22
                dc.l $33344336, $55116150, $22, $22000002, $33333334, $55715160
                dc.l 0
                dc.l off_20+1
                dc.l $23333B98, $65582690, 0
                dc.l $77000232, $1233B988, $888811B0, 7, $56772342, $2122B988
                dc.l $888889B0, $76, $55659888, $89B22B98, $8889BB00, $77
                dc.l $5555BBBB, $BB3B991B, $BBBB5600, $65, $55760022, $23B988B2
                dc.l $B9657560, $77, $65770221, $249889B2, $98716670, 0
                dc.l $77002221, $23B9BB23, $44767770, 0
                dc.l byte_22221
                dc.b $22 ; "
                dc.b $23, $34, $44
                dc.l $34077700, 0
                dc.l $11, $12222111, $32000000, 0
                dc.l $656221, $11111767, $76000000, 1, $16572311, $1B76
                dc.l $55000000, $1B, $A6572110, $1BABB, $BB600000, $1BA
                dc.l $B7667700, $1BAAA, $AA550000, $1B, $BB111000, $11BBA
                dc.l $A65AA000, 1, $BBBB7000, $11B, $B76AAA00, 0
                dc.l $1BB66B00, 1, $11BBA88A, $B0000000, $176AAB0, 0
                dc.l $111111, $10000000, $1BBAAA, $B0000000
                dcb.l 2,0
                dc.l byte_11111
                dc.b $10
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l 2, $12FFEC, $FFE11F10, $CFFEE, $B040000, 0
                dc.l word_2222
                dc.b $42 ; B
                dcb.b 2,$22
                dc.b 0
                dc.l $20000000, 0
                dc.b   2
                dc.b $22, $34, $23
                dc.l $94233322, $20000000, 0
                dc.l $23333324, $89424433, $20000000, 2, $22222229, $88932343
                dc.l $32000000, $22, $2229, $89B33334, $33200000, $220
                dc.l $222329, $BB333333, $43320000, $200, $22322333, $43332222
                dc.l $33320000, 2, $34422336, $54332664, $23270000, $23
                dc.l $43322334, $64336556, $22760000, $232, $22222333
                dc.l $44336551, $16150000, $2222, $2333, $33334557, $15160000
                dc.l $2200, $221233, $33B98655, $82690000, $7756, $78892123
                dc.l $3B988888, $811B0000, $65565, $7BB98212, $2B988888
                dc.l $889B0000, $55557, $122B9B21
                dc.b $22
                dc.b $B9
                dcb.b 2,$88
                dc.b $9B
                dc.b $B6
                dcb.b 2,0
                dc.l $65556
                dc.l $2002B23B, $99B1111B, $B5670000, $75767, $2223B9
                dc.l $88B2BBB9, $96760000, $770, $2212398, $89B20000, $7170000
                dc.l 0
                dc.b $22 ; "
                dc.b $21, $23, $B4
                dc.b $44 ; D
                dcb.b 2,$44
                dc.b 0
                dc.l 0
                dc.l 2, $20012244, $33222340
                dcb.l 2,0
                dc.l $211222, $22111265, $60000000, $BA656, $22111000
                dc.l $655, $BA5A0000, $BAB552, $31100000, $76B, $A66A0000
                dc.l $B5B1662, $10000000, $1BA, $A67B0000, $B75B1777, $70000000
                dc.l $1BA, $B7B1000B, $AB67B111, 0
                dc.l dword_1B8+3
                dc.b $B1
                dc.b $10, 0, $BA
                dc.b $BB
                dc.b $B7, $10, 0
                dc.l 0
                dc.l $11, $100001AB, $B1100000
                dcb.b 2,0
word_4AF6:      dc.w 0                  ; DATA XREF: Player_LaunchVertically+32↓o
                dc.l 0
                dc.l dword_1B8+3
                dc.b $11
                dcb.b   3,0                    ; align 4
                dcb.l 2,0
                dc.l dword_1B0+1
                dcb.l 3,0
                dc.l asc_110            ; "(C)SEGA 1993.SEP"
                dcb.l 3,0
                dc.l off_5600
                dc.l a342               ; "3\"4$2"
                dc.l dword_6670
                dc.l dword_6670
                dc.l off_7700
                dc.l $A, $B000008B, $1000A8B1, $AB10, $B100, $1000, 2
                dc.l $11FFEC, $FFE21D10, $CFFF8, $3020000, 0
                dc.l dword_22224
                dc.b $22 ; "
                dc.b $22, $20, 2
                dcb.b   8,0                    ; align $10
aB9b32:         dc.b '"#B9B32"',0
                dcb.b   3,0                    ; align 4
                dc.l off_20+2
                dc.l $33333248, $94244332, 0
                dc.l loc_220+2
                dc.b $22 ; "
                dcb.b 2,$22
                dc.b $98
                dc.l $89323433, $20000000, $22200, $22298, $9B333343, $32000000
                dc.l 0
                dc.b   2
                dc.b $22, $32, $9B
                dc.l $B3333334, $33200000, 2, $23223334, $33322223, $33200000
                dc.l $223, $44223365, $43326642, $32700000, $2334, $33223346
                dc.l $43365562, $27600000, $22222, $22223334, $43365511
                dc.l $61500000, $222200, $23333, $33345571, $51600000
                dc.l 0
                dc.l $212333, $3B986558, $26900000, $75, $67721233, $B9888888
                dc.l $11B00000, $765, $557B2122, $B9888888, $89B00000
                dc.l $255, $6769B212, $2B988889, $BB000000, $2276, $769B33B9
                dc.l $9B1BBBBB, $56000000, 7, $7BB23B98, $8B29BB65, $75600000
                dc.l $BB00, $21123988, $9B2B9871, $66700000, $BAAB2, $22123499
                dc.l $B200BB76, $77700000, $BAB755, $60012234, $40000007
                dc.l $77700000, $B5B1657, $23011112, $34000000, 0
                dc.b $B7
                dc.b $5B, $17, $61
dword_4CC0:     dc.l $22311100, $23400000, $B, $AB67B177, $1111000, $2365600
                                        ; DATA XREF: ROM:00014C60↓o
                dc.l $BA, $BBB71000, $110000, $655BA5, $AA8801AB, $B1100000
                dc.l 0
                dc.l $77BA65, $AAAB01BB, $11000000, 0
                dc.l $1BAA66, $AB1101B1
                dcb.l 2,0
                dc.l $1BAA67, $11000110
                dcb.l 2,0
                dc.l $1BBB11
                dcb.l 3,0
                dc.l dword_11100
                dc.l dword_AA0+$10
                dc.b $AB
                dc.b $10, $11, 0
                dc.l dword_10010
                dc.l $FFF0FFE2, $1F0E0000, $22, $22422222, $200000, 2
                dc.l $22342394, $23332220, 0
                dc.b   2
                dc.b $23
                dcb.b 2,$33
                dc.l $24894244, $33200000, $22222, $22222988, $93234332
                dc.l 0
                dc.l off_20+2
                dc.l $2989B333, $34332000, 0
                dc.b $22 ; "
                dc.b $23, $29, $BB
a333c2_0:       dc.b '333C2',0
                dc.l off_20+2
                dc.b $32 ; 2
a3c332_0:       dc.b '#3C3""32',0
                dc.l dword_2224+$10
                dc.b $42 ; B
a6t3D_0:        dc.b '#6T3&d# ',0
                dc.l byte_23343
                dc.b $32 ; 2
                dc.b $23
                dc.l $34643365, $56221000, $2222222, $22233344, $33655116
                dc.l $10000000, $23, $33333345, $57151000, 0
                dc.l $22123333, $B9865582, $60000000, $222766, $733B9888
                dc.l $88811000, $222B, $7655622B, $98888889, $B0000002
                dc.l $29876556, $52221988, $889B0000, $BBB
unk_4E20:       dc.b $76 ; v            ; DATA XREF: ROM:000D2104↓o
                                        ; ROM:000D2108↓o ...
                dc.b $67, $5B, $9B
                dc.l $B1BBBB00, 0
                dc.l unk_22772
                dc.b $B8
                dc.b $89, $B6, $56
                dc.l 0
                dc.l off_20+2
                dc.l $12349889, $B7756000, 0
                dc.l $2221234, $9889B166, $70000000, 0
                dc.b   1
                dc.b $23, $B9, $9B
                dc.l $26777000, 0
                dc.l off_20+3
                dc.l $22211777
                dcb.l 2,0
                dc.l $230011, $10000000, 0
                dc.l off_20+3
                dc.b $75 ; u
                dc.b $21 ; !
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l $236621
                dcb.l 2,0
                dc.l dword_598+$8A
                dc.l $76770000
                dcb.l 2,0
                dc.b   5
                dc.b $55, $67, $B0
                dcb.l 2,0
                dc.l dword_598+$CF
                dc.l $77BB0000
                dcb.l 2,0
                dc.l $1BB75511, $B0000000, 0
                dc.l byte_1AA75
                dc.b $6A ; j
                dc.b $AA, $AB, $11
                dc.l 0
                dc.l $1B, $AA66AAA8, $88AABB00, 0
                dc.l $111111, $11111111, $11000000, $10010, $FFF0FFE2
                dc.l $1F100000, $222, $22222422, $2000000, 0
                dc.l $222344, $44424942, $22000000, 2, $22233333, $33249842
                dc.l $33200000, 0
                dc.l $222223, $32338892, $44320000, 0
                dc.l loc_232
                dc.b $32 ; 2
                dc.b $39, $89, $B3
                dc.b $33 ; 3
                dc.b $43, $20, 0
                dc.l 0
                dc.l byte_22322
                dc.l $33399B33, $33342000, 0
                dc.l $2234323, $33343332, $22234200, $222, $23443223, $33654332
                dc.l $66423200, 2, $23333223, $33464336, $55623400, 0
                dc.b   2
                dcb.b 2,$22
                dc.b $23
                dc.l $33344336, $55511200, 0
                dc.l loc_220+3
                dc.l $33333334, $55571000, 0
                dc.l word_2222
                dc.l $33333B98, $65588160, 0
                dc.l $223412, $2333B988, $88889120, 2, $22234321, $2222B988
                dc.l $8889B000, 0
                dc.l $222222, $43322B96, $557B0000, 0
                dc.l $B9224
dword_4FFC:     dc.l $3B8B1675, $55560000, 0
                                        ; DATA XREF: ROM:00006E00↓o
                                        ; ROM:0001062C↓o
                dc.l byte_22123
                dc.l $3B988575, $55670000, 0
                dc.b   2
                dc.b $22, $12, $23
                dc.l $29BB9675, $55570000, 0
                dc.l word_21232
                dc.b $B8
                dc.b $9B, $B7, $16
                dc.l $55670000, 0
                dc.l loc_232
                dc.l $B9BB1127, $66700000, 0
                dc.l unk_2321
                dc.b $22 ; "
                dc.b $11, 1, $21
dword_5050:     dcb.l 2,0               ; DATA XREF: ROM:0001C4B8↓o
                                        ; ROM:00005FBC↓o
                dc.b   0
                dc.b $72 ; r
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   7
                dc.b $12
                dc.b $60 ; `
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $B
                dc.b $15
                dc.b $23 ; #
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $76 ; v
                dc.b $65 ; e
                dc.b $50 ; P
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $BA
                dc.b $25 ; %
                dc.b $72 ; r
                dc.b $60 ; `
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $77 ; w
                dc.b $76 ; v
                dc.b $60 ; `
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $B
                dc.b $AA
                dc.b $B7
                dc.b $66 ; f
                dc.b $70 ; p
                dc.b   0
                dc.b   0
                dc.b  $B
                dc.b $BB
                dc.b $77 ; w
                dc.b $7B ; {
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $1A
                dc.b $BB
                dc.b $77 ; w
                dc.b $70 ; p
                dc.b   0
                dc.b   0
                dc.b $BA
                dc.b $A7
                dc.b $67 ; g
                dc.b $AA
                dc.b $AA
                dc.b $BB
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $BB
                dc.b $BB
                dc.b $60 ; `
                dc.b   0
                dc.b  $B
                dc.b $BB
                dc.b $B6
                dc.b $7B ; {
                dc.b $BB
                dc.b $BA
                dc.b $AA
                dc.b $AB
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $1B
                dc.b $B6
                dc.b $56 ; V
                dc.b $B0
                dc.b   1
                dc.b $11
                dc.b $11
                dc.b $11
                dc.b $11
                dc.b $11
                dc.b $11
                dc.b $11
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $65 ; e
                dc.b $AA
                dc.b $AB
                dc.b $B0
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
                dc.l $1BAAAA, $AAB00000
                dcb.l 2,0
                dc.l byte_11111
                dc.b $11
                dc.b $10
                dcb.b 2,0
                dc.l 0
dword_50F4:     dc.l 2, $12FFEC, $FFE12010, $CFFEF, $B040000, 0
                                        ; DATA XREF: ROM:00024080↓o
                dc.b   2
                dcb.b 3,$22
                dc.l $24220200, 0
                dc.l off_20+2
                dc.b $23 ; #
aDdbib:         dc.b 'DDBIB"',0
                dc.l 0
                dc.l loc_232+1
                dc.l $33333324, $98423320, 0
                dc.l word_2222
                dc.b $22 ; "
                dc.b $23, $32, $33
                dc.b $88
                dc.b $92, $44, $32
                dc.l 0
                dc.l byte_20000
                dc.b   2
                dc.b $32 ; 2
                dc.b $32 ; 2
                dc.b $39 ; 9
                dc.b $89
                dc.b $B3
                dc.b $33 ; 3
                dc.b $43 ; C
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $23 ; #
                dc.b $22 ; "
                dc.b $33 ; 3
                dc.b $39 ; 9
unk_5160:       dc.b $9B                ; DATA XREF: ROM:0000C6F4↓o
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $20
                dc.b 0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $23 ; #
                dc.b $43 ; C
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $33 ; 3
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $42 ; B
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b $44 ; D
                dc.b $32 ; 2
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $65 ; e
                dc.b $43 ; C
                dc.b $32 ; 2
                dc.b $66 ; f
                dc.b $42 ; B
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $34 ; 4
                dc.b $33 ; 3
                dc.b $32 ; 2
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $46 ; F
                dc.b $43 ; C
                dc.b $36 ; 6
                dc.b $55 ; U
                dc.b $62 ; b
                dc.b $34 ; 4
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $43 ; C
                dc.b $36 ; 6
                dc.b $55 ; U
                dc.b $51 ; Q
                dc.b $12
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $55 ; U
                dc.b $57 ; W
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $22
                dcb.b 2,$33
dword_51C0:     dc.l $3B986558, $81600000, 2, $34122333, $B9888888, $91200000
                dc.l $23, $43212222, $B9888889, $65570000, $5232, $22222322
                dc.l $BBBBBB67, $55550000, $52222, $BB21333B, $98888957
                dc.l $55560000, $66757, $23124432, $BBBBBB67, $55550000
                dc.l $76762, $3123432B, $89B00071, $65560000, $7772, $212432B8
                dc.l $9B122330, $6670000, $22, $2432B9B, $B1111123, $60000000
                dc.l 0
                dc.b   4
                dc.b $32, $22, $21
                dc.l asc_120+$15        ; "                           "
                dc.b $56 ; V
                dc.b $75
                dcb.b 2,0
                dc.l $BBB00
                dc.l $43220000, $166, $7B550000, $BAB564, $32000000, $177
                dc.l $BA660000, $B5B6573, $20000000, $1B, $AA770000, $B55B7672
                dc.l 0
                dc.l $1B, $AB11000B, $756B1777, 0
                dc.l $1B, $B1B100BA, $B67B1110, 0
                dc.l $1B, $1B100BAB, $BB710000, 0
                dc.l $11, $11001ABB, $11000000
                dcb.l 2,0
                dc.l dword_1B38+$79
                dc.b $10
                dcb.b   3,0                    ; align 4
                dcb.l 2,0
                dc.l a332+4             ; " \""
                dcb.l 3,0
                dc.l dword_1100
                dcb.l 3,0
                dc.l dword_6000
                dc.l dword_7000
                dc.l dword_7000
off_5310:       dc.l dword_7000         ; DATA XREF: ROM:00024114↓o
                                        ; ROM:00024580↓o ...
                dc.l $A, $A0000AB1, $1000AB1B, $1000B1B1, $1B10, $B100
                dc.l $1000, 1, $10FFEE, $FFE1200E, $222, $22222222, 0
                dc.l off_20+2
a32D3:          dc.b '#32#D3"',0
                dcb.b   4,0                    ; align 8
                dc.b   2
aB3dc_0:        dc.b '""##B3DC ',0
                dc.l off_20
                dcb.b   1,0                    ; align 4
                dc.b   2
                dc.b $22, $24, $94
a342_0:         dc.b '#342# ',0
                dcb.b   1,0                    ; align 4
                dc.l off_20+2
                dc.b $24 ; $
                dc.b $89, $42, $33
                dc.b $33 ; 3
                dc.b $42, $23, $90
                dc.l 0
dword_5384:     dc.l $2222488, $94444243, $29000000, $2222, $33843322
                dc.l $34243200, 2, $32233444, $36564323, $62000000, $232223
                dc.l $35634555, $62265200, $232, $22233643, $65675647
                dc.l $52000000, $2322213, $33336511, $55115200, $2322
                dc.l $22123333, $65115511, $52000000, $23220011, $23B98571
                dc.l $55765200, $2220, $212298, $88555862, $8B000000, $22000222
                dc.l $22B91988, $88119B00, $2000, $22BBB22B, $9898889B
                dc.l $B0000000, $2B988, $92B9BBBB, $BBB10000, 2, $B8BB1298
                dc.l $99B2018B, 0
                dc.l $22B996, $72888892, $76570000, $22, $7BB56788, $888B6571
                dc.l 0
dword_5454:     dc.l $222655, $5698889B, $55570000, $20, $7176649, $99B16666
                                        ; DATA XREF: ROM:0001B1DC↓o
                dc.l 0
                dc.l $200276, $67342222, $11700000, 0
                dc.b   2
                dc.b $20, $71, $32
                dc.l $1220000, 0
                dc.l $200
                dc.b   1
                dc.b $32, 0, $12
                dc.l $20000000, 0
                dc.l a22                ; "\"\"\"\"\"#$22"
                dc.l off_12200
                dcb.l 2,0
                dc.l $55667007, $65670000, 0
                dc.l byte_6555
                dc.l $60077656, 0
                dc.l 1, $BB77711B, $BB657000, 0
dword_54D4:     dc.l $1AA756, $AAB1176B, $BBB00000, $1BB, $A66AA88A, $B1BBBAAB
                dc.l $BB000000, $1111111, $11111111, $11111100, $10010
                dc.l $FFEEFFE1, $200E0000, $2222222, $22220000, 0
dword_5514:     dc.l $222333, $32234433, $22000000, $222, $22232342, $33444320
                                        ; DATA XREF: ROM:0001A9B8↓o
                dc.l 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $222
                dc.b $24 ; $
                dc.b $94, $23, $33
a42_0:          dc.b '42# ',0
                dcb.b   3,0                    ; align $10
dword_5540:     dc.l $222489, $42333342, $23900000, $222, $24889444, $42432900
                                        ; DATA XREF: ROM:00014648↓o
                                        ; ROM:0001CD80↓o ...
                dc.l 0
                dc.b $22 ; "
                dc.b $22, $33, $84
a342:           dc.b '3"4$2',0          ; DATA XREF: ROM:00004B30↑o
                                        ; ROM:00008768↓o ...
word_5566:      dc.w 0                  ; DATA XREF: ROM:00003D08↑o
                                        ; ROM:00005674↓o ...
                dc.l byte_23223
                dc.b $34 ; 4
aD6vcB_0:       dc.b 'D6VC#b',0         ; DATA XREF: ROM:0001ABAC↓o
                dc.l off_20+3
                dc.b $22 ; "
a5ceubR:        dc.b '#5cEUb&R',0
                dcb.b   2,0                    ; align 4
                dc.b   2
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $36 ; 6
                dc.b $43 ; C
                dc.b $65 ; e
                dc.b $67 ; g
                dc.b $56 ; V
                dc.b $47 ; G
                dc.b $52 ; R
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $13
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $65 ; e
                dc.b $11
unk_559A:       dc.b $55 ; U            ; DATA XREF: ROM:0001DA88↓o
unk_559B:       dc.b $11                ; DATA XREF: ROM:0001DA6C↓o
                dc.b $52 ; R
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $12
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $65 ; e
                dc.b $11
                dc.b $55 ; U
                dc.b $11
unk_55AA:       dc.b $52 ; R            ; DATA XREF: ROM:00007244↓o
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b $22 ; "
                dc.b   0
                dc.b $11
                dc.b $23 ; #
                dc.b $B9
unk_55B4:       dc.b $85                ; DATA XREF: ROM:0001CD94↓o
                dc.b $71 ; q
                dc.b $55 ; U
                dc.b $76 ; v
                dc.b $52 ; R
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $20
                dc.b   0
                dc.b $21 ; !
                dc.b $22 ; "
                dc.b $98
                dc.b $88
                dc.b $55 ; U
                dc.b $58 ; X
                dc.b $62 ; b
                dc.b $8B
                dc.b   0
                dc.b   0
unk_55C9:       dc.b   0                ; DATA XREF: ROM:0001DAF8↓o
                dc.b $22 ; "
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $B9
                dc.b $19
                dc.b $88
                dc.b $88
                dc.b $11
                dc.b $9B
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $20
                dc.b   0
                dc.b $22 ; "
                dc.b $BB
                dc.b $B2
unk_55DD:       dc.b $2B ; +            ; DATA XREF: ROM:00021F2C↓o
                dc.b $98
                dc.b $98
                dc.b $88
                dc.b $9B
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $B9
                dc.b $88
                dc.b $92
                dc.b $B9
                dc.b $BB
                dc.b $BB
                dc.b $BB
                dc.b $B1
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l byte_2B8BB
                dc.b $12
                dc.b $98, $99, $B2
                dc.b   1
                dc.b $8B
                dcb.b 2,0
off_5600:       dc.l off_20+2           ; DATA XREF: ROM:00004B2C↑o
                                        ; ROM:00013294↓o
                dc.b $B9
                dc.b $96, $72, $88
                dc.b $88
                dc.b $92, $76, $57
                dc.l 0
                dc.l $227BB5, $6788888B, $65710000, $22, $26555698, $889B5557
                dc.l 0
                dc.b   0
                dc.b $20
                dc.b   7
                dc.b $17
                dc.b $66 ; f
                dc.b $49 ; I
                dc.b $99
                dc.b $B1
                dc.b $66 ; f
                dc.b $66 ; f
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $20
                dc.b   2
                dc.b $76 ; v
                dc.b $67 ; g
                dc.b $34 ; 4
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $11
                dc.b $70 ; p
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l loc_220
dword_564C:     dc.l $71320122          ; DATA XREF: ROM:0001F944↓o
                dcb.l 2,0
                dc.b   2
                dcb.b   1,0                    ; align 2
                dc.b   1
                dc.b $32
dword_565C:     dc.l $122000            ; DATA XREF: ROM:0001E55C↓o
                                        ; ROM:0001ECEC↓o ...
                dcb.l 2,0
                dc.b $67 ; g
                dc.b $32, 0, 1
                dc.b $65 ; e
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l word_5566
                dc.b $70 ; p
                dc.b $76, $56, $60
                dcb.l 2,0
                dc.b $65 ; e
                dc.b $55, $60, $77
                dc.b $6B ; k
                dc.b $B5, $BB, $AA
                dc.b $BB
                dc.b $10
                dcb.b 2,0
                dc.l byte_1BB77
dword_5694:     dc.l $711BB66B, $BBB11110, $1A, $A756AAB1, $177B1111, $10000000
                                        ; DATA XREF: ROM:0001DAC0↓o
                                        ; ROM:0001DADC↓o
                dc.l $1BBA66A, $A88AB111, $11000000, $111, $11111111, $11110000
                dc.l 1, $CFFF6, $FFEB160E, 0
                dc.l loc_220+2
                dc.b $22 ; "
                dcb.b 2,$22
                dc.b 0
                dc.l 0
                dc.l 2, $23333333, $33220000, 0
                dc.b   2
a4dddd3:        dc.b '#4DDDD3 ',0
                dcb.b   2,0                    ; align 4
                dc.l aEub3+1            ; "Ub3\""
unk_5700:       dc.b $44 ; D            ; DATA XREF: ROM:00023BFC↓o
aCcfdc2:        dc.b 'CCFdC2',0
                dc.l off_20+2
                dc.b $33 ; 3
aC3344fd2:      dc.b 'C3344fD2',0       ; DATA XREF: ROM:off_124F8↓o
                dcb.b   2,0                    ; align 4
                dc.b   2
a3333cfudc:     dc.b '#3333CFUdC ',0
                dcb.b   1,0                    ; align 2
a333334eutc:    dc.b '"333334EUTC ',0
                dc.b 2
a33333ceutc:    dc.b '#33333CEUTC ',0
a2333334fudc:   dc.b '"2333334FUdC ',0
                dc.b $22
                dc.l $23333333, $33333344, $66443320, $2223333, $33333333
                dc.l $33346443, $32000222, $23333333, $33333346, $44332200
                dc.l $22223333, $33333333, $33344332, $20002222, $23333333
                dc.l $33333344, $33220000, $22223233, $33333333, $34333220
                dc.l $2222, $23233333, $33333333, $22000000, $23222233
                dc.l $23333333, $33222000, $2322, $22223233, $23232222
                dc.l 0
                dc.b '#2"""""""',0
                dcb.b   2,0                    ; align 4
                dc.l loc_232+1
                dc.b $22 ; "
                dc.b '""""" ',0
                dc.l 0
                dc.l $223222, $22222220
                dcb.l 2,0
                dc.b '"""" ',0
                dcb.b   2,0                    ; align $10
                dc.l 0
                dc.l dword_1000C
                dc.l $FFF6FFEC, $150E0000, 0
                dc.b $22 ; "
                dc.b '""" ',0
                dcb.b   2,0                    ; align 4
                dc.l 0
                dc.l $223333, $33333220, 0
                dc.l dword_2224+$F
                dc.b $34 ; 4
aDddc2:         dc.b 'DDDC2',0
                dcb.b   1,0                    ; align 4
                dc.l off_20+2
a34334fd3:      dc.b '34334FD3 ',0
                dcb.b   2,0                    ; align 4
                dc.b   2
a3333cfdc:      dc.b '#3333CFdC ',0
                dc.l dword_2224+$F
a33344evd2:     dc.b '33344eVD2',0
                dc.l byte_22323
a3333duud2:     dc.b '3333DUUD2',0
off_5870:       dc.l byte_22233         ; DATA XREF: ROM:00012500↓o
a33344uud2:     dc.b '33344UUD2',0
                dc.w $22
                dc.b $23 ; #
a3333devd2:     dc.b '#3333DeVD2',0
                dc.l $222233, $33333333, $34466443, $32000222, $23233333
                dc.l $33334346, $44332000, $2222233, $33333333, $34644332
                dc.l $20000222, $23233333, $33333444, $33220000, $2222232
                dc.l $33333333, $44433220, $232, $22232333, $33344433
                dc.l $22000000, $2322222, $33344444, $33322000, $233, $22222233
                dc.l $33333222, 0
                dc.l $233222, $22223232, $22200000, 2, $23222222, $22222000
                dc.l 0
                dc.l word_2222
                dc.b $22 ; "
                dcb.b 3,$22
                dcb.l 2,0
                dc.l $222222, $22000000, 0
                dc.l dword_1000C
dword_5938:     dc.l $FFF6FFEB, $160E0000, 0
                                        ; DATA XREF: ROM:00014014↓o
                dc.b   2
                dc.b '""""',0
                dcb.b   2,0                    ; align 4
                dc.l 0
                dc.l byte_22333
a333_0:         dc.b '333"',0
                dcb.b   3,0                    ; align 4
                dc.l loc_220+3
a3333d3:        dc.b '3333D3 ',0
                dc.l 0
a3333ddc2:      dc.b '#3333DDC2',0
off_5976:       dc.l off_20+2           ; DATA XREF: ROM:00035874↓o
a333344fd2:     dc.b '333344fD2',0
                dc.l loc_220+3
a3333cfudc_0:   dc.b '3333CFUdC ',0
                dcb.b   1,0                    ; align 4
a333334eutc_0:  dc.b '"333334EUTC ',0   ; DATA XREF: ROM:00014101↓o
                                        ; ROM:00017F84↓o ...
                dc.b 2, $23, $33
a3333ceutc:     dc.b '3333CEUTC ',0     ; DATA XREF: ROM:0001E4FC↓o
                                        ; ROM:0001EC7C↓o
a2333334fudc_0: dc.b '"2333334FUdC ',0  ; DATA XREF: ROM:0001845C↓o
                dc.b $22, $23, $33
                dc.l $33333333, $33446644, $33200222, $33343333, $33333434
                dc.l $64433200, $2222334, $33333333, $33444433, $22002222
                dc.l $33334333, $33333444, $43322000, $22222333, $44333333
                dc.l $44443322, $2222, $32333444, $44444443, $32200000
                dc.l $22222323, $33344444, $43322200, $2322, $22332333
                dc.l $33333322, $20000000, $23222222, $32332323, $22220000
                dc.l $2332, $22222222, $22222200, 0
                dc.l $2332222, $22222222, $20000000, $22, $32222222, $22200000
                dc.l 0
                dc.l word_2222
                dc.b $22 ; "
                dc.b $22, $20, 0
                dc.l 0
                dc.l 1, $CFFF6, $FFEC150E, 0
                dc.l word_2222
                dc.b $22 ; "
                dc.b $22, $20, 0
                dc.l 0
                dc.l off_20+2
a33332:         dc.b '33332 ',0
                dcb.b   1,0                    ; align 4
                dc.l 0
a3333cc2:       dc.b '"3333CC2',0
                dcb.b   3,0                    ; align 4
dword_5AA8:     dc.l $223333, $33333444, $44332000, $223, $33433333, $43466443
                dc.l $20000000, $22334433, $33343465, $56443200, $22324
                dc.l $43333333, $44555544, $32000002, $22443333, $33343455
                dc.l $55443200, $222344, $33333333, $44655644, $32000022
                dc.l $22443333, $33333446, $64433200, $2222344, $33333333
                dc.l $33444433, $20000222, $22444333, $33333434, $43322000
                dc.l $2222324, $44333333, $33443322, $222, $22344443, $33334443
                dc.l $32200000, $2322223, $44444444, $44332200, $232, $22223344
                dc.l $44443332, $20000000, $2332222, $22333333, $32220000
                dc.l $23, $32222222, $32322220, 0
                dc.l byte_22322
                dc.b $22 ; "
                dc.b '""" ',0
                dcb.b   6,0                    ; align 8
                dc.b $22 ; "
                dc.b '"""""',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l off_20+2
                dc.b $22 ; "
byte_5B99:      dcb.b 2,$22             ; DATA XREF: ROM:0001DB14↓o
                dc.b 0
                dc.l 0
                dc.l 1, $CFFF6, $FFEB160E, 0
                dc.l loc_220+2
                dc.b $22 ; "
                dcb.b 2,$22
                dc.b 0
                dc.l 0
dword_5BBC:     dc.l 2, $23333333, $33220000, 0
                                        ; DATA XREF: ROM:00017EC0↓o
                                        ; ROM:00018574↓o
                dc.b   2
a4dddd3_0:      dc.b '#4DDDD3 ',0
                dcb.b   2,0                    ; align 4
                dc.l aEub3+1            ; "Ub3\""
                dc.b $44 ; D
aCcddc2:        dc.b 'CCDDC2',0
                dc.l off_20+2
                dc.b $33 ; 3
aDc344fd2:      dc.b 'DC344fD2',0
                dcb.b   2,0                    ; align 4
                dc.b   2
a4d33cfudc:     dc.b '#4D33CFUdC ',0
                dcb.b   1,0                    ; align 2
a3dc334eutc:    dc.b '"3DC334EUTC ',0
                dc.b 2
a4d333ceutc:    dc.b '#4D333CEUTC ',0
a24d3334fudc:   dc.b '"24D3334FUdC ',0
                dc.b $22
                dc.l $23344433, $33333344, $66443320, $2223334, $44333333
                dc.l $33344443, $32000222, $23344433, $33333343, $44332200
                dc.l $22223333, $44333333, $33333332, $20002222, $23334443
                dc.l $33333333, $33220000, $22223233, $34444333, $44333220
                dc.l $2222, $23233334, $44443332, $22000000, $23222233
                dc.l $23333333, $33222000, $2322, $22223233, $23232222
                dc.l 0
                dc.b '#2"""""""',0
                dcb.b   2,0                    ; align 4
                dc.l loc_232+1
                dc.b $22 ; "
                dc.b '""""" ',0
                dc.l 0
                dc.l $223222, $22222220
                dcb.l 2,0
                dc.b '"""" ',0
                dcb.b   2,0                    ; align 4
                dc.l 0
                dc.l dword_1000C
                dc.l $FFF6FFEC, $150E0000, 0
                dc.b $22 ; "
                dc.b '""" ',0
                dcb.b   2,0                    ; align 4
                dc.l 0
                dc.l $223333, $33333220, 0
                dc.l dword_2224+$F
                dc.b $44 ; D
aDddc2_0:       dc.b 'DDDC2',0
                dcb.b   1,0                    ; align 4
                dc.l off_20+2
                dc.b $33 ; 3
aDdddfd3:       dc.b 'DDDDFD3 ',0
                dcb.b   2,0                    ; align 4
                dc.b   2
a4dcccfdc:      dc.b '#4DCCCFdC ',0
                dc.l dword_2224+$F
                dc.b $44 ; D
aC444evd2:      dc.b 'C444eVD2',0
                dc.l unk_22324
aD333duud2:     dc.b 'D333DUUD2',0
                dc.l dword_22244
aC3344uud2:     dc.b 'C3344UUD2',0
                dc.w $22
                dc.b $23 ; #
aD3333devd2:    dc.b 'D3333DeVD2',0
                dc.l $222243, $33333333, $34466443, $32000222, $23433333
                dc.l $33333344, $44332000, $2222243, $33333333, $33334332
                dc.l $20000222, $23243333, $33333333, $33220000, $2222232
                dc.l $43333333, $33333220, $232, $22232333, $33333333
                dc.l $22000000, $2322222, $33333333, $33322000, $233, $22222233
                dc.l $33333222, 0
                dc.l $233222, $22223232, $22200000, 2, $23222222, $22222000
                dc.l 0
                dc.l word_2222
                dc.b $22 ; "
                dcb.b 3,$22
                dcb.l 2,0
                dc.l $222222, $22000000, 0
                dc.l off_10008
                dc.l $FFF2FFF8, $90E0000, 0
                dc.l $55550
                dcb.l 2,0
                dc.l aCcCc+4            ; "c>"
                dc.b $55 ; U
                dc.b $55
                dcb.b 2,0
                dcb.l 2,0
                dc.b $55 ; U
aUuup:          dc.b 'UUUP',0
                dcb.b   2,0                    ; align 4
                dc.l 0
                dc.l $55555
                dc.l $55555000, 0
                dc.l off_54+1
aUuuuu:         dc.b 'UUUUU',0
                dcb.b   2,0                    ; align $10
                dc.l off_54+1
                dc.b $55 ; U
aUuuuuu:        dc.b 'UUUUUU',0
                dc.l 5
                dcb.l 2,$55555555
                dc.l $55500000, $555555, $55555555, $50055555, $50005555
                dc.l $50500005, $5555500, $555555, $10008, $FFF0FFF6, $B100000
                dc.l 0
                dc.l $555500
                dcb.l 3,0
                dc.b   5
                dcb.b 3,$55
                dcb.l 3,0
                dc.l $5555555, $50000000, 0
                dc.l 5, $55555555, $55000000, 0
                dc.l aCcCc+4            ; "c>"
aUuuuu_0:       dc.b 'UUUUU',0
                dcb.b   2,0                    ; align $10
                dc.l 0
                dc.l $555555, $55555555, $55500000, $5500, $5555555, $55555555
                dc.l $55500000, $5555, $5555555, $55555555, $55550000
                dc.l $5555
                dcb.l 2,$55555555
                dc.l $55555500, $5555, $55555555, $55500055, $55555555
                dc.l $555, $50555, $55000000, $5555555, $55000001, $8FFF2
                dc.l $FFF20F0E, 0
                dc.b   5
                dc.b $55, $50, 0
                dcb.l 2,0
                dc.l dword_5540+$15
                dc.l $55500000
                dcb.l 2,0
                dc.b   5
                dc.b $55, 0, $55
                dcb.l 2,0
                dc.l $55000
                dc.l $55550000
                dcb.l 2,0
                dc.b   5
                dcb.b 3,$55
                dcb.l 2,0
                dc.l dword_5540+$15
                dc.l $55550000
                dcb.l 2,0
                dc.b $55 ; U
aUuup_0:        dc.b 'UUUP',0
                dcb.b   2,0                    ; align 4
                dc.l dword_5050+5
                dc.l $50005555, $55555500, 0
                dc.l $5555555, $55555555, $55000000, 5, $55555555, $55555550
                dc.l 0
                dc.l $555555, $55555555, $55550000, 5
                dcb.l 2,$55555555
dword_6000:     dc.l $55000000, $55555, $55555555, $55555550, $55, $55550005
                                        ; DATA XREF: ROM:00005304↑o
                                        ; ROM:0000B620↓o ...
                dc.l $55555555, $55555000, $5555550, $55, $55555555, $55550001
                dc.l $8FFF2, $FFF1100E, 0
                dc.b   5
                dc.b $55
                dcb.b 2,0
                dcb.l 2,0
                dc.l aCcCc+4            ; "c>"
                dcb.l 2,0
                dc.l 5, $50000550
                dcb.l 2,0
                dc.l $555555, $550000, 0
                dc.l aCcCc+4            ; "c>"
                dc.l $55550555
                dcb.l 2,0
aUuuuup:        dc.b 'UUUUUP',0         ; DATA XREF: ROM:off_391A1↓o
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l dword_5540+$15
aUuup_1:        dc.b 'UUUP',0
                dcb.b   3,0                    ; align 4
                dc.l 0
aUuuuuu_0:      dc.b 'UUUUUU',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l dword_5540+$15
aUuuu:          dc.b 'UUUU',0
                dcb.b   7,0                    ; align 8
dword_60B8:     dc.l $5555555, $55550000, 0
                                        ; DATA XREF: ROM:000259B8↓o
                                        ; ROM:000259C8↓o ...
                dc.l $550555, $50555555, $50000000, $555, $50055555, $55555000
                dc.l 0
                dc.l $5555555, $55555555, $55000000, $555
                dcb.l 2,$55555555
                dc.l 0
                dc.l $555000, $55555555, $55555500
                dcb.l 2,$55
                dc.l $55555055, $55555555, $1000C, $FFF0FFEF, $12100000
                dc.l 0
                dc.b   5
                dc.b $50
                dcb.b 2,0
                dc.b $55 ; U
                dcb.b   3,0                    ; align $10
                dcb.l 2,0
                dc.b $55 ; U
                dc.b $50, $55, 5
                dc.l $50000000
                dcb.l 2,0
                dc.l dword_54D4+$2C
                dcb.l 2,0
                dc.l aCcCc+4            ; "c>"
                dc.l $5000000
                dcb.l 2,0
                dc.l $55500
                dcb.l 3,0
                dc.l $555500, $5550000
                dcb.l 2,0
                dc.b   5
                dc.b $55, $50, 0
                dc.l $55000000
                dcb.l 2,0
                dc.b $55 ; U
                dcb.b 2,$55
                dc.b 0
                dc.l $500000
                dcb.l 2,0
                dc.l $55550055
dword_61A8:     dcb.l 3,0               ; DATA XREF: sub_FA588:loc_FE242↓o
                dc.b $55 ; U
                dc.b $55, 0, $55
                dc.b $50 ; P
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l 5, $55555005, $55000000, 0
                dc.l 5, $55505555, $55000000, 0
                dc.l off_54+1
                dc.b $55 ; U
                dc.b $50, 5, $55
                dc.l $55500000, 0
                dc.l aCcCc+4            ; "c>"
                dc.l $55550005, $55500000, 0
off_6200:       dc.l aCcCc+4            ; DATA XREF: ROM:00027D74↓o
                                        ; "c>"
aUuuuuup:       dc.b 'UUUUUUP',0
                dc.l 0
                dc.l aCcCc+4            ; "c>"
aUuuuuuu:       dc.b 'UUUUUUU',0
                dc.l 0
                dcb.b 2,0
word_6222:      dc.w $55                ; DATA XREF: ROM:000023D4↑o
aUuuuuuuup:     dc.b 'UUUUUUUUP',0
                dcb.b   2,0                    ; align $10
                dc.l 0
                dc.b   5
aUuup_2:        dc.b 'UUUP',0
aUuuuuuu_0:     dc.b 'UUUUUUU',0
                dc.l dword_1000C
                dc.w $FFF0
                dc.l $FFEF1210, 0
                dc.l 5, $5000
                dcb.l 2,0
                dc.l $550050
                dcb.l 2,0
                dc.l 5, $50500000
                dcb.l 2,0
                dc.l off_54+1
                dc.b $50 ; P
                dc.l dword_54D4+$2C
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l unk_550
                dc.l $50005
                dc.l $50000000, 0
                dc.l unk_550
                dc.l $550000
                dcb.l 2,0
                dc.l dword_4FC+4
                dc.l unk_550
                dcb.l 2,0
                dc.l aCcCc+4            ; "c>"
                dc.l $50500
                dcb.l 2,0
                dc.l dword_5540+$15
                dc.l $50500000
                dcb.l 2,0
                dc.l dword_5540+$15
                dcb.l 3,0
                dc.l aCcCc+4            ; "c>"
                dc.l $55005500
                dcb.l 2,0
dword_62FC:     dc.l $5500005, $550     ; DATA XREF: ROM:0002604C↓o
                dcb.l 2,0
                dc.l $55000550, $5550555
                dcb.l 2,0
                dc.l $55005550, $55555550
                dcb.l 2,0
                dc.l $50005555, $55555000
                dcb.l 2,0
                dc.l $55000555, $55550000
                dcb.l 2,0
                dc.b   5
                dcb.b   1,0                    ; align 2
                dc.w $505
                dc.l $55555505, $50000555, $55000000, $55, $50005555, $55005555
                dc.l $55555500, $2000D, $FFF4FFDB, $200CFFFC, $FFFB0604
                dc.l 0
                dc.l $200
                dcb.l 2,0
                dc.l $222222
                dcb.l 2,0
a4dc:           dc.b '"4DC"',0
                dcb.b   2,0                    ; align $10
                dc.l off_20+2
                dc.b $33 ; 3
aC34c:          dc.b 'C34C ',0
                dc.l off_20+2
a33341:         dc.b '""33341',0
                dc.l loc_234
byte_63BB:      dc.b $44                ; DATA XREF: ROM:000259D8↓o
dword_63BC:     dc.l $44333222, $22231000, $22398, $8B332466, $71147610
                                        ; DATA XREF: ROM:000259A8↓o
                dc.l $244239, $93333655, $561181B0, $2243223, $B3443365
                dc.l $55558890, $2332221, $24543336, $55558890, $2322021
                dc.l $23433333, $468888B0, $2220022, $2333333B, $988889B0
                dc.l $2200223, $12333339, $89B89B00, $2000233, $21233339
                dc.l $8189B000, $2002332, $2211233B, $99BB0000, $2322
                dc.l $222343B, $B2000000, $2220, $B98893B9, $9B200000
                dc.l $2202, $B8BB1298, $89B00000, $2002, $B9576798, $88B65700
                dc.l $23, $75655678, $89B76670, $23, $27555779, $9BB57760
                dc.l $22, $755554B, $BB267560, $20, $27656722, $21777770
                dc.l 0
                dc.l dword_3170+$A1
                dc.b $10
                dcb.b   7,0                    ; align $10
                dc.l $BAB52111
                dcb.l 2,0
                dc.l $BAA65110
                dcb.l 2,0
                dc.l $B5A76710
                dcb.l 2,0
                dc.l $B65BB110
                dcb.l 2,0
                dc.l $B7667110
                dcb.l 2,0
                dc.l $BA777110
                dcb.l 2,0
                dc.b $BA
                dc.b $AB, $11, 0
                dcb.l 2,0
                dc.l $BAAB1100, 0
dword_64FC:     dc.l $BAAB1000, $BAA11000, $BAB11000
                                        ; DATA XREF: ROM:0000F644↓o
                                        ; ROM:000338C8↓o
                dcb.l 2,$BB110000
                dc.l $B1100000, $10010, $FFECFFE1, $200E0222, $22222222
                dc.l $44222220, $2200000, $22334, $44424942, $33322220
                dc.l 0
                dc.b   2
                dc.b $22, $33, $32
                dc.l $48942443, $32B00000, 2, $23229889, $32343320
                dc.b 0
byte_6555:      dcb.b 3,0               ; DATA XREF: ROM:00003D14↑o
                                        ; ROM:000054B8↑o ...
off_6558:       dc.l word_2222          ; DATA XREF: ROM:000130F4↓o
                                        ; ROM:00007254↓o
                dc.b $98
                dc.b $9B
                dcb.b 2,$33
unk_6560:       dc.b $43 ; C            ; DATA XREF: ROM:0000CBC8↓o
                                        ; ROM:0000F314↓o
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b   0
unk_6565:       dc.b   0                ; DATA XREF: ROM:00032F7C↓o
                                        ; ROM:0003360C↓o
                dc.b   2
unk_6567:       dc.b $22 ; "            ; DATA XREF: ROM:000072D8↓o
                                        ; ROM:0000A770↓o
                dc.b $22 ; "
                dc.b $32 ; 2
                dc.b $9B
unk_656B:       dc.b $B3                ; DATA XREF: ROM:00007E64↓o
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $33 ; 3
unk_6570:       dc.b $20                ; DATA XREF: ROM:00023C00↓o
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $23 ; #
                dc.b $43 ; C
                dc.b $32 ; 2
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $33 ; 3
                dc.b $36 ; 6
                dc.b $64 ; d
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b $44 ; D
                dc.b $33 ; 3
                dc.b $22 ; "
                dc.b $33 ; 3
                dc.b $65 ; e
                dc.b $43 ; C
                dc.b $36 ; 6
                dc.b $56 ; V
                dc.b $42 ; B
                dc.b $32 ; 2
                dc.b $70 ; p
                dc.b   0
                dc.b   2
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $33 ; 3
                dc.b $46 ; F
                dc.b $43 ; C
                dc.b $36 ; 6
                dc.b $55 ; U
                dc.b $62 ; b
unk_6599:       dc.b $27 ; '            ; DATA XREF: ROM:0001DAA4↓o
                dc.b $60 ; `
                dc.b   0
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $43 ; C
                dc.b $36 ; 6
                dc.b $55 ; U
                dc.b $11
                dc.b $61 ; a
                dc.b $50 ; P
                dc.b   0
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $55 ; U
                dc.b $71 ; q
                dc.b $51 ; Q
                dc.b $60 ; `
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $21 ; !
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $3B ; ;
                dc.b $98
                dc.b $65 ; e
                dc.b $58 ; X
                dc.b $86
                dc.b $70 ; p
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $33 ; 3
                dc.b $22 ; "
                dc.b $12
                dc.b $33 ; 3
                dc.b $B9
                dc.b $85
                dc.b $58 ; X
                dc.b $88
                dc.b $81
                dc.b $17
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $21 ; !
                dc.b $12
                dc.b $B9
                dc.b $88
                dc.b $88
                dc.b $88
                dc.b $89
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $12
                dc.b $2B ; +
                dc.b $98
                dc.b $88
                dc.b $89
                dc.b $BB
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $20
                dc.b $2B ; +
                dc.b $BB
                dc.b $43 ; C
                dc.b $1B
                dc.b $BB
                dc.b $BB
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
off_6600:       dc.l dword_AE4+$B4      ; DATA XREF: ROM:00013024↓o
                                        ; ROM:000132A4↓o
                dc.b $89
                dc.b $32 ; 2
                dc.b $B9
                dc.b $9B
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l $2B8BB12B, $8889B000, 0
                dc.l dword_2B90+5
                dc.b $76 ; v
                dc.b $79
                dcb.b 2,$88
                dc.b $B6
                dc.b $57
                dcb.b 2,0
dword_6628:     dc.l 2, $27565567, $8889B766, $70000000, $22275, $5577999B
                dc.l $B5776000, 2, $20755554, $BBBB2675, $60000000, $20076
                dc.l $56722222, $77777000, 0
off_6664:       dc.l loc_230            ; DATA XREF: ROM:0001F1B0↓o
                                        ; ROM:00033F60↓o ...
unk_6668:       dc.b   1                ; DATA XREF: ROM:00018618↓o
                dc.b $20
                dcb.b 2,0
                dc.b   0
                dc.b   0
                dc.b   0
unk_666F:       dc.b   0                ; DATA XREF: ROM:0001A15C↓o
dword_6670:     dc.l 0                  ; DATA XREF: ROM:00004B34↑o
                                        ; ROM:00004B38↑o
                dc.b $22, $30, 1
byte_6677:      dc.b $20                ; DATA XREF: ROM:000023F0↑o
                                        ; ROM:0001F9F8↓o ...
                dcb.l 2,0
                dc.l $672300, $71200000, 0
                dc.l off_54+1
                dc.b $66 ; f
aPwvp:          dc.b 'pwVp',0
                dcb.b   2,0                    ; align 4
dword_6698:     dc.l 0                  ; DATA XREF: ROM:000171BC↓o
                dc.l $655560, $76556000, 0
                dc.l dword_1B8+3
                dc.l $77711BBB, $70000000, 0
                dc.b $1A
                dc.b $A7, $56, $AA
                dc.b $B1
                dc.b $17, $9B, 0
                dc.l 0
off_66C4:       dc.l unk_1BBA6          ; DATA XREF: ROM:0001F190↓o
                dc.b $6A ; j
                dc.b $A8, $8A, $B1
                dc.b $BA
                dc.b $AB, $B0, 0
                dc.l 1
                dcb.b 3,$11
                dc.l $11111111
                dc.b $11
                dc.b $10
                dc.l $200
                dc.b $11, $FF, $DE
                dc.l $FFE21F10, $FFFEFFF5, $7020000, $2222222, $22222200
                dcb.l 2,0
                dc.l word_2222
a333_1:         dc.b '333" ',0
                dcb.b   2,0                    ; align 4
                dcb.l 2,0
a3dd2:          dc.b '"3DD2 ',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dcb.b 3,0
off_6723:       dc.l dword_2224+$F      ; DATA XREF: ROM:00003CFC↑o
                                        ; ROM:0000CD2C↓o
a3b2:           dc.b '3B2 ',0
                dcb.b   4,0                    ; align $10
                dc.b $22 ; "
                dc.b $22
a22:            dc.b '"""""#$22',0      ; DATA XREF: ROM:0000549C↑o
                dc.l 0
dword_6740:     dc.l $223334, $44332332, $49424322, $32000000, $2223, $33323324
                dc.l $98423422, $39000000, 2, $23233349, $88423432, $90000000
                dc.l 0
                dc.b $22 ; "
a5c333c:        dc.b '#5c333C ',0
                dcb.b   2,0                    ; align $10
                dc.l 0
                dc.b   2
aFcd33c:        dc.b '#FCD33C ',0
                dc.l byte_22222
                dc.b $22 ; "
aD4fc3c:        dc.b '""#D4fC3C ',0
                dcb.b   2,0                    ; align $10
                dc.b   2
a3323fut33:     dc.b '#332#3FUT33 ',0
                dcb.b   2,0                    ; align $10
                dc.l byte_22333
                dc.b $21 ; !
a9fuv2:         dc.b '"9FUV#2 ',0
                dc.w $76
                dc.b $67 ; g
                dcb.b   1,0                    ; align 2
                dc.b $22 ; "
                dc.b $22
                dc.l $21229846, $55571212, $765, $5656BB22, $22128886
                dc.l $5551151B, $6756, $7565988B, $22129888, $8556767B
                dc.l $5757, $15670B98, $8B32B988, $8888811B, $7711, $6670002B
                dc.l $99B31BB9, $888889B0, 0
dword_6810:     dc.l $77000002, $2B22BB1B, $BBBBBB00, $AB000000, $222222
                dc.l $232B98B0, $B, $AB0B0000, $22222, $24B988B0, $A, $810B0000
                dc.l $221, $234999B0, $BA, $81B10000, 1, $22233423, $B5A
                dc.l $A1B10000, 0
                dc.b $11
aB0:            dc.b '"#B0',0
                dc.w $55A
dword_686C:     dc.l $B1B10000, 0       ; DATA XREF: ROM:0001A14C↓o
                dc.l loc_234
                dc.l $6550B56B, $1B110000, 0
                dc.l off_24+2
                dc.b $55 ; U
                dc.b $6B, $A6, $71
                dc.l $BB110000, 0
                dc.l 7, $66BAA71B, $B1110000, 0
                dc.l 7, $7BBAB11B, $11100000
                dcb.l 2,0
                dc.l $1BB1171, $11000000
                dcb.l 2,0
                dc.l $1B11B11, $10000000
                dcb.l 2,0
                dc.b   1
                dc.b $11, $B1, $11
                dc.l dword_FA0+$60
                dcb.l 3,$10001000
                dc.l $10010, $FFE0FFE2, $1F100000, $22222222, $20000000
                dcb.l 2,0
                dc.l $222333, $32220000
                dcb.l 2,0
                dc.l loc_220+3
                dc.b $34 ; 4
                dc.b $43, $22, $20
                dcb.l 2,0
                dc.l 2, $33344432, $20000000, 2, $22222000, $22333343
                dc.l $32200000, 0
a3222:          dc.b '"32"""#$22',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l $223444, $33233249, $42432232, 0
                dc.l aEub3              ; "eUb3\""
                dc.l $32332498, $42342239, 0
                dc.l loc_220+3
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $49 ; I
                dc.b $88
                dc.b $42 ; B
                dc.b $34 ; 4
                dc.b $32 ; 2
                dc.b $90
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l off_20+2
a5c333c_0:      dc.b '#5c333C ',0
                dc.l word_2222
byte_6999:      dc.b $20, 0, 2          ; DATA XREF: ROM:00032DCC↓o
                dc.b $23 ; #
aFcd33c_0:      dc.b 'FCD33C ',0
                dc.l loc_220+3
a2D4fc3c:       dc.b '2"!#D4fC3C ',0
                dcb.b   3,0                    ; align 4
                dc.l $2333331, $23334655, $54333320, 0
                dc.l $223321, $22394655, $56233220, 0
                dc.l byte_22222
                dc.b $12
                dc.b $98, $46, $55
                dc.b $57 ; W
                dcb.b 2,$12
                dc.b 0
                dc.l off_74+2
                dc.b $65 ; e
                dc.b $99, $88, $91
                dc.b $22 ; "
                dc.b $88, $86, $55
                dc.l $51151B00, $765, $566BBB98, $32988885, $56767B00
                dc.l $655, $557000B9, $B3B98888, $88811B00, $655, $6562222B
                dc.l $22BBB988, $8889BAB0, $765, $76722222, $2B99BBBB
                dc.l $BBBBBABB, $10000006, $22224, $B989B000, $A81B, $11000000
                dc.l $2223, $98944441, $2000A81B, $11000000, $122, $BB322334
                dc.l $120BAA1B, $11000000, $12, $22210223, $4676AA1B, $11000000
                dc.l 1, $11100007, $5575AB1B, $11000000, 0
                dc.l 6, $567561B1, $11000000, 0
                dc.l off_74+2
                dc.l $7BB671B1, $10000000, 0
                dc.l off_74+3
                dc.b $AA
                dc.b $B7, $1B, $11
                dcb.l 2,0
                dc.l 1, $BAB17110
                dcb.l 2,0
                dc.l 1, $BB1B1100
                dcb.l 2,0
                dc.l 1, $11B11000, 1, $10FFEA, $FFE31E10, $2222, $22222222
                dc.l $20000000, 0
                dc.l 2, $22233333, $32220000
                dcb.l 2,0
                dc.l unk_22334
                dc.b $44 ; D
                dc.b $43, $22, 0
                dcb.l 2,0
                dc.l loc_220+3
a343_2:         dc.b '343"',0
                dcb.b   3,0                    ; align $10
                dc.l byte_22222
                dc.b $22 ; "
a2c_0:          dc.b '""""2C# ',0
                dcb.b   2,0                    ; align $10
                dc.l loc_220+3
                dc.b $33 ; 3
                dc.b $44, $43, $32
                dc.l $33249424, $32232000, 2, $22333323, $32498423, $42239000
                dc.l 0
                dc.l $223233, $34988423, $43290000, 0
                dc.l byte_22233
aV33342_0:      dc.b 'V33342',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l dword_2224+$10
                dc.b $64 ; d
a4c342_0:       dc.b '4C342',0
                dc.l word_2222
                dc.b $22
                dc.b $22 ; "
                dc.b $22, $12, $34
aCfd342_0:      dc.b 'CFd342',0         ; DATA XREF: ROM:0002F10C↓o
                dcb.b   1,0                    ; align $10
                dc.b   7
                dc.b $75 ; u
                dc.b $99
                dc.b $88
                dc.b $93
                dc.b $33 ; 3
                dc.b $12
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $65 ; e
                dc.b $55 ; U
                dc.b $43 ; C
                dc.b $33 ; 3
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b $65 ; e
                dc.b $56 ; V
                dc.b $57 ; W
                dc.b $BB
                dc.b $98
                dc.b $32 ; 2
                dc.b $12
                dc.b $23 ; #
                dc.b $94
                dc.b $65 ; e
                dc.b $55 ; U
unk_6BBB:       dc.b $62 ; b            ; DATA XREF: ROM:0002017C↓o
                dc.b $33 ; 3
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $71 ; q
                dc.b $22 ; "
                dc.b $B9
                dc.b $B2
                dc.b $11
                dc.b $29 ; )
                dc.b $84
                dc.b $65 ; e
                dc.b $55 ; U
                dc.b $61 ; a
                dc.b $21 ; !
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b $65 ; e
                dc.b $55 ; U
                dc.b $60 ; `
                dc.b   0
                dc.b $2B ; +
                dc.b $22 ; "
                dc.b $21 ; !
                dc.b $28 ; (
                dc.b $88
                dc.b $65 ; e
                dc.b $55 ; U
                dc.b $11
                dc.b $51 ; Q
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b $75 ; u
                dc.b $76 ; v
                dc.b $72 ; r
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $2B ; +
                dc.b $B1
                dc.b $19
                dc.b $88
                dc.b $88
                dc.b $55 ; U
                dc.b $71 ; q
                dc.b $67 ; g
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   7
                dc.b $23 ; #
                dc.b $21 ; !
                dc.b $22 ; "
                dc.b $B9
                dc.b $9B
                dc.b $2B ; +
                dc.b $98
                dc.b $88
                dc.b $88
                dc.b $88
                dc.b $11
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $12
                dc.b $2B ; +
                dc.b $99
                dc.b $9B
                dc.b $2A ; *
                dc.b $BB
                dc.b $98
                dc.b $88
                dc.b $88
                dc.b $9B
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $22 ; "
                dc.b $1B
                dc.b $BB
                dc.b $B2
                dc.b $BA
                dc.b $B0
                dc.b $BB
                dc.b $BB
                dc.b $BB
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $23 ; #
                dc.b $34 ; 4
                dc.b $43 ; C
                dc.b $11
                dc.b $A8
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l off_20+2
                dc.b $22 ; "
                dc.b $23, $1B, $A8
                dc.b $10
                dc.b 1, $10, 0
                dcb.l 2,0
                dc.l $1655BAAA, $10B11000
                dcb.l 2,0
                dc.b $65 ; e
                dc.b $6B, $5A, $AB
                dc.b $1B
                dc.b $B1, $10, 0
                dc.l 0
                dc.l 7, $66BA5AB1, $BA111000, 0
                dc.l 7, $7BAA6B1B, $AB111000
                dcb.l 2,0
                dc.b $1A
                dc.b $AA, $71, $7B
                dc.l $B1110000
                dcb.l 2,0
                dc.l $1BAB116B, $11100000
                dcb.l 2,0
                dc.l $1BB11B71, $11000000
                dcb.l 2,0
                dc.b $1B
                dc.b $11, $BB, $11
                dc.l $10000000
                dcb.l 2,0
                dc.b $11
                dc.b $11, $B1, $11
                dcb.l 2,0
                dc.l byte_10004
dword_6CD4:     dc.l $FFFAFFF3, $E080000, $66000000, $65, $55600600, $655
                dc.l $55555556, $655, $55555556, $766, $55555555, $50007776
                dc.l $65555555, $60007655, $55555565, $60005555, $55555556
                dc.l $5555, $55555566, $70006555, $55555566, $70000665
                dc.l $65556667, 6, $66566677, 0
                dc.l $77667700, 0
                dc.l $770000, 1, $4FFFA, $FFF40C06, 5, $55000065, $50065550
                dc.l $555500, $55605555, $55065660, $55555600, $66006655
                dc.l $66000000, $76666700, $5000077, $70055550, $55, $55600005
                dc.l $50665560, $556000, $66600065, $60000000, $10004
                dc.l $FFFAFFF5, $A060000, $550000, $5500066, $5550, $50000560
                dc.l $65600006, $600, 0
                dc.b $50 ; P
                dc.b 5
                dcb.b 2,0
                dc.l 0
                dc.l $506000, $55000060, $56, $56000, $660055, $60000001
                dc.l $4FFFA, $FFF70906, $55, $550, $560000, $5600000, 0
                dc.l dword_4FFC+4
                dc.b   5
                dcb.b   11,0                   ; align $10
                dc.b   5
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l $560000, $50000, 2, $12FFD8, $FFC91F10, $FFF8FFCC
                dc.l $10040000, 0
                dc.l off_20+2
                dc.b $22 ; "
aB_0:           dc.b '""B  ',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l dword_22234
                dc.b $44 ; D
                dc.b $44, $24, $94
                dc.l $22200000, 0
                dc.b   2
                dc.b $23
                dcb.b 2,$33
                dc.l $33324984, $23320000, 2, $22222222, $33233889, $24430000
                dc.l 0
                dc.l off_20+3
                dc.b $23 ; #
                dc.b $23, $98, $9B
                dc.l $33340000, 0
                dc.l dword_2224+$E
                dc.l $233399B3, $32230000, 0
                dc.l $223432, $33334333, $36620000, 0
a4c36t3et:      dc.b '"4C"36T3eT',0
                dcb.b   1,0                    ; align 4
                dc.l off_20+2
                dc.b $33 ; 3
aC334d3ev:      dc.b 'C3"34d3eV',0
                dcb.b   1,0                    ; align 4
                dc.l loc_220+2
                dc.b $22 ; "
a33d3eu:        dc.b '"""33D3eU',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l off_20+2
a3333eu:        dc.b '3333EU',0
                dcb.b   1,0                    ; align 4
                dc.l 0
dword_6EE8:     dc.l $222222, $233333B9, $86550000, $22, $22234421, $22333B98
                                        ; DATA XREF: ROM:0001F3C4↓o
                dc.l $58880000, 0
                dc.b $22 ; "
                dc.b $44, $33, $32
                dc.b $12
                dc.b $23, $2B, $99
                dc.b $1B
                dc.b $88
                dcb.b 2,0
                dc.l 0
                dc.l $222222, $223442BB, $88990000, 0
                dc.l word_2222
                dc.b $23 ; #
                dc.b $44, $33, $2B
                dc.l $BBBB0000, $BB00, $23322, $344332B9, $88880000, $6AAB0
                dc.l $222223, $4332222B, $BBBB0000, $65AA55, $2233, $332B89B0
                dc.l 0
                dc.b  $B
                dc.b $55, $B6, $56
                dc.l $22223333, $2B989B00, 0
                dc.b $BA
                dc.b $55, $B7, $67
                dc.l $33333222, $22BBB000, $B, $A756B777, $11111111, $12220000
                dc.l $BA, $AB67B111, $11110000, 0
                dc.l dword_AE4+$C6
                dc.l $BBB11767, $10000000, 0
                dc.l dword_1A8+3
                dc.b $B1
                dc.b $16, $B1, $77
                dcb.l 2,0
                dc.l dword_1B8+3
                dc.l $1BB67100
                dcb.l 2,0
                dc.l dword_1B0+1
                dc.b $1A
                dc.b $B7, $10, 0
                dcb.l 2,0
                dc.l asc_110            ; "(C)SEGA 1993.SEP"
                dc.l $1BB10000
                dcb.l 3,0
                dc.b $1B
                dc.b $10
                dcb.b 2,0
                dcb.b   8,0                    ; align $10
dword_7000:     dc.l 0                  ; DATA XREF: ROM:00001AD4↑o
                                        ; ROM:00005308↑o ...
                dc.b $1B
                dc.b $10
                dcb.b 2,0
                dcb.l 3,0
                dc.b $11
                dcb.b   3,0                    ; align 4
                dcb.l 2,0
                dc.l unk_2000
                dc.l dword_3170+$90
                dc.l a4d322_0+8         ; " "
                dc.l dword_33D0+$50
                dc.l unk_2320
                dc.l dword_4210+$10
                dc.l dword_1100+$20
                dc.l unk_7100
                dc.l word_8916
                dc.l a33bC              ; "3\"\"3B#C "
dword_7048:     dc.l $656789B6, $5756B775, $65677575, $55708565, $5670B676
                dc.l $57000707, $70000002, $14FFE2, $FFD42010, $FFEAFFF4
                dc.l $9060000, 0
                dc.l byte_20000
                dcb.l 3,0
                dc.b $22 ; "
                dcb.b 2,$22
                dc.b 0
                dcb.l 2,0
                dc.l off_20+2
a4dc_0:         dc.b '4DC"',0
                dc.l a312+3             ; "$2"
                dcb.b   3,0                    ; align 4
                dc.l dword_2224+$F
aC34c_0:        dc.b 'C34C ',0
                dc.b   7
                dc.b $65
                dc.l $55600000, $222222, $33333334, $31000755, $60000000
                dc.l $2344444, $33322222, $23000755, $60000000, $2323988B
                dc.l $33246671, $16761765, $60000000, $24323993, $33365556
                dc.l $17911766, $70000002, $343223B3, $44336555, $5589B657
unk_7100:       dc.b $70 ; p            ; DATA XREF: ROM:0000703C↑o
                dc.l loc_242+1
                dcb.b 2,$22
                dc.b $24
dword_7108:     dc.l $54333655, $5888B986, $23, $32222323, $64333346, $888B98B7
                                        ; DATA XREF: ROM:00033720↓o
                dc.l $23, $20022233, $33333B58, $89B98B00, $222, $223233
                dc.l $33333989, $BB98B000, $2220, $234323, $33333981, $B98B0000
                dc.l 0
                dc.b   2
                dc.b $24, $33, $21
                dc.l $23333B9B, $98B00000, 0
                dc.l $2333222, $11223239, $8B000000, 0
                dc.b $23 ; #
                dc.b $33, $20, 2
                dc.l $222343BB, $B0000000, 2, $33220002, $32233332, $9B000000
                dc.l $22, $22000024, $32233339, $8B000000, 0
                dc.l loc_232+1
                dc.b $32 ; 2
                dc.b $23, $33, $38
                dc.b $8B
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l byte_2331+1
                dc.l $223333B8, $9B000000, 0
                dc.l $222220, $23333B9, $B0000000
                dcb.l 2,0
                dc.b $22 ; "
                dc.b $23, $33, $32
                dcb.l 2,0
                dc.l 2, $22223311
                dcb.l 3,0
                dc.l byte_23211
dword_71FC:     dcb.l 3,0               ; DATA XREF: ROM:0000AC14↓o
                dc.l byte_23211
                dcb.l 2,0
                dc.l byte_BB9+2
                dc.l $243210
                dcb.l 2,0
                dc.l word_BAA6
                dc.l $54332110
                dcb.l 2,0
                dc.l word_BAA6
                dc.b $56 ; V
                dc.b $22, $77, $10
                dcb.l 2,0
                dc.l unk_55AA
                dc.b $65 ; e
                dc.b $60, $76, $67
                dcb.l 2,0
                dc.l off_6558+2
                dc.l $B77BB777
                dcb.l 2,0
                dc.l byte_B655
                dc.b $BB
                dc.b $17, $BB, $B0
                dc.l 0
                dc.l word_BA66
                dc.l $67177BB0, $BAA7711B, $7670BAAA, $B111BBB0, $BAAB1101
                dc.l $BAB0BAAB, $10001AB0, $1BA10000, $1BB001B1, $1BB
                dc.l $1B10000, $110011, 0
                dc.l off_20010+3
                dc.l $FFF0FFD7, $200EFFFC, $FFF7080A, 0
                dc.l dword_598+$BF
                dcb.l 3,0
                dc.l $75700000
                dcb.l 2,0
                dc.l unk_6567
                dc.b $70 ; p
                dcb.b   3,0                    ; align $10
                dcb.l 2,0
                dc.b $57 ; W
                dc.b $55, $67, 0
                dcb.l 2,0
                dc.l byte_7565
                dc.b $55 ; U
                dc.b $70
                dcb.b 2,0
                dc.l 0
                dc.l 6, $17665670, 0
                dc.l off_20+2
                dc.l $22011077, $67000000, 0
                dc.b $22 ; "
                dc.b $43, $21, $18
                dc.l $9B755670, 0
                dc.l byte_23432
                dc.l $417889B7, $8B000000, $23, $43246555, $889B8B00, 0
                dc.l $22343265, $555589BB, $8B000000, $234, $32655556
                dc.l $8B8B8B00, 0
                dc.b $22 ; "
                dc.b $22, $33, $36
                dc.b $66 ; f
                dc.b $48, $51, $8B
                dc.l $8B000000, $2449, $B3333339, $899B9B00, 0
                dc.l $49889B33, $333B99B2, $B2900000, $2498, $89344433
                dc.l $BB232389, 0
                dc.b $22 ; "
                dc.b $43, $99, $45
dword_739C:     dc.l $64333243, $33889000, $2422, $33364333, $33344498
                dc.l $90000000, $24333333, $33333234, $43B99200, $2432
                dc.l $33333333, $2223443B, $B2000000, $24332233, $33322122
                dc.l $34433100, $2432, $22222222, $12222344, $21000000
                dc.l $23322222, $22222221, $22343100, $232, $2332202, $33221124
                dc.l $41000000, $2320223, $32023322, $22234100, $232, $233202
                dc.l $33202203, $41100000, $2200023, $32023200, $20034110
                dc.l $220, $232002, $22000003, $41100000, $2000023, $20022000
                dc.l $34111, $200, $220002, $56, $77177000, $22, $20000
                dc.l $B556716, $70000000, $200000, $BAA6, $7717B000, $1BAAB
                dc.l $BB71B700, 0
                dc.b $1B
aEvafp:         dc.b 'eVafp',0
                dcb.b   1,0                    ; align 4
                dc.l dword_1B4+2
                dc.b $55 ; U
                dc.b $6B, $1B, $BB
                dc.l 0
                dc.l $1BAAAA, $1BBAABB0, 1, $BA8AB111, $11100000, $1BA8
                dc.l $AB000000, 0
                dc.l $1BBAABB, 0
                dc.l $11, $11110000, $30014, $FFFAFFD2, $1F100000, $FFF10508
                dc.l $1AFFD1, $F040000
                dcb.l 2,0
                dc.l asc_110            ; "(C)SEGA 1993.SEP"
                dcb.l 3,0
                dc.l dword_AE4+$CD
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
unk_7500:       dc.b   0                ; DATA XREF: ROM:0000F574↓o
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l off_B8+3
                dc.b $10
                dcb.b   3,0                    ; align $10
                dcb.l 2,0
                dc.l off_B8+2
                dc.b $10
                dcb.b   3,0                    ; align $10
                dcb.l 2,0
                dc.l off_B8+2
                dc.b $B1
                dcb.b   3,0                    ; align $10
                dc.b $60 ; `
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l off_B8+3
                dc.b $B1
                dc.b $11, 0, 7
                dc.b $50 ; P
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l off_74+2
                dc.l $7B110006, $56667700
                dcb.b 3,0
byte_7557:      dc.b 0                  ; DATA XREF: ROM:00004664↑o
                dc.l off_B8+3
                dc.l $77170006, $55556767
                dc.b 0
byte_7565:      dcb.b 2,0               ; DATA XREF: ROM:000072F4↑o
                                        ; ROM:000239F7↓o ...
byte_7567:      dc.b 0                  ; DATA XREF: ROM:0000164C↑o
                dc.l off_B8+3
                dc.b $B7
                dc.b $1B, 0, 7
                dc.b $65 ; e
                dc.b $56, $65, $8B
                dc.l 0
                dc.l dword_558+$F
                dc.b $BB
                dc.b $77
                dcb.b 2,0
dword_7580:     dc.l $77777698, $B0000000, $766, $70650000, $11BB9, $8B000000
                dc.l $427, $70460000, $6198B, $98B00000, $4320, $4320000
                dc.l $79888, $B98B0000, $43200, $43200000, $1367588, $9B98B0BB
                dc.l $BB432004, $32000000, $23211558, $8BB98B98, $89B30043
                dc.l $20000002, $34216556, $891B9B49, $88943432, 2, $43275554
                dc.l $58893B34, $44444320, $23, $43265563, $B99B2333, $44443200
                dc.l $24, $33265633, $33333433, $33333200, $224, $33246333
                dc.l $33332333, $33332200, $24, $33323333, $33332222, $22222000
                dc.l $24, $33333444, $33331222, $22222000, $23, $43333456
                dc.l $33321233, $32022000, 2, $324B3343
a312:           dc.b '31"$2',0          ; DATA XREF: ROM:0000709D↑o
                                        ; ROM:0001BBC4↓o
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.l 2, $32489B22, $33222002, $33200000, 0
                dc.b $22 ; "
                dc.b $48, $93, $23
                dc.l $22332000, $23200000, 0
                dc.b $22 ; "
aI2C2:          dc.b 'I2"#C2',0
dword_7698:     dc.l $2200000, 0        ; DATA XREF: ROM:00032DDC↓o
                dc.l $2432222, $22343320, $200000, 0
                dc.l $2323322, $2223320, $200000, 0
                dc.l $234432, $22332, 0
                dc.l loc_220+3
                dc.l $43200002, $32000002, $23320000, $22000000, $2222000
                dc.l $2000000, $22000, 0
                dc.l unk_2000
                dc.l asc_110            ; "(C)SEGA 1993.SEP"
                dc.l dword_1B0+1
                dc.l dword_1B0+1
off_7700:       dc.l dword_1A8+3        ; DATA XREF: ROM:00004B3C↑o
                                        ; ROM:0000A74C↓o ...
                dc.b $10
                dcb.b   1,0                    ; align 2
                dc.w $1BAA
                dc.b $B0
                dcb.b   1,0                    ; align 2
                dc.w $1BAA
                dc.b $B0
                dcb.b   1,0                    ; align 2
                dc.w $BAAA
                dc.b $B0
                dcb.b   1,0                    ; align 2
                dc.w $77AA
                dc.b $B0
                dcb.b   1,0                    ; align 2
                dc.b $66 ; f
                dc.b $6A
                dc.b $B0
                dcb.b   1,0                    ; align 2
                dc.w $B556
                dc.l $B000BA55, $60006AA5, $500056AA, $B00056AA, $B0000BBB
                dc.l 2, $11FFFA, $FFB81F10, $1AFFC5, $8020000
                dcb.l 2,0
                dc.b $11
                dc.b $11
                dcb.b 2,0
dword_7750:     dcb.l 2,0               ; DATA XREF: ROM:0000F4B4↓o
dword_7758:     dc.l 1, $11B11110       ; DATA XREF: ROM:00009CE8↓o
                                        ; ROM:000239D8↓o
                dcb.l 2,0
dword_7768:     dc.l $11, $1BB11B10     ; DATA XREF: ROM:00028790↓o
                                        ; ROM:00031394↓o ...
                dcb.l 2,0
off_7778:       dc.l asc_110+1          ; DATA XREF: ROM:0001A388↓o
                                        ; ROM:0001A398↓o ...
                                        ; "C)SEGA 1993.SEP"
                dc.l $7B11BB10
                dcb.l 2,0
off_7788:       dc.l dword_1100+$1B     ; DATA XREF: ROM:00036278↓o
                dc.l $611BAB10
                dcb.l 2,0
                dc.l byte_111BB
                dc.l $717AAA10
                dcb.l 2,0
dword_77A8:     dc.l $111BAB, $1B6AAB77 ; DATA XREF: ROM:000145F8↓o
                dcb.l 2,0
dword_77B8:     dc.l $111AB1, $BA5AB667 ; DATA XREF: ROM:000145B8↓o
                dcb.l 2,0
                dc.l $11BB1B, $AA5B6560
                dcb.l 2,0
                dc.b   0
                dc.b $11
                dc.b $B0
                dc.b $1A
                dc.b $AA
                dc.b $B5
                dc.b $56 ; V
                dc.b $10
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
                dc.b   0
                dc.b $18
                dc.b $AB
                dc.b $13
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $20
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
                dc.b $18
                dc.b $A1
                dc.b $13
                dc.b $44 ; D
                dc.b $33 ; 3
                dc.b $21 ; !
                dc.b   0
                dc.b   0
unk_7803:       dc.b   0                ; DATA XREF: ROM:0009770D↓o
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $BB
                dc.b $BB
                dc.b $BB
                dc.b $B0
                dc.b $BA
                dc.b $B2
                dc.b $BB
                dc.b $BB
                dc.b $12
                dc.b $21 ; !
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $B
                dc.b $98
                dc.b $88
                dc.b $88
                dc.b $9B
                dc.b $BA
                dc.b $2B ; +
                dc.b $99
                dc.b $9B
                dc.b $22 ; "
                dc.b $12
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $B1
                dc.b $18
                dc.b $88
                dc.b $88
                dc.b $88
                dc.b $9B
                dc.b $2B ; +
                dc.b $99
                dc.b $B2
                dc.b $21 ; !
                dc.b $22 ; "
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $B7
                dc.b $61 ; a
                dc.b $75 ; u
                dc.b $58 ; X
                dc.b $88
                dc.b $89
                dc.b $11
                dc.b $BB
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $B1
                dc.b $51 ; Q
                dc.b $15
                dc.b $55 ; U
                dc.b $68 ; h
                dc.b $88
                dc.b $21 ; !
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l dword_2068+$B9
                dc.b $65 ; e
                dc.b $55, $64, $89
                dc.b $21 ; !
                dc.b $12, $33, $32
                dc.b $20
                dcb.b   3,0                    ; align 4
                dc.l unk_22332
                dc.b $65 ; e
                dc.b $55, $64, $93
dword_786C:     dc.l $298B3333, $22000000, $23333, $45556433, $98B33333
                dc.l $33220000, $23433, $34664349, $8B122222, $22220000
                dc.l $23433, $33443498, $B2200000, 0
                dc.l byte_23433
dword_78A8:     dc.l $33367989, $32220000, 0
                                        ; DATA XREF: ROM:0002C6A4↓o
                                        ; ROM:0002C9F4↓o
                dc.b $67 ; g
                dc.b $99, $23, $43
                dc.b $24 ; $
                dc.b $85, $67, $93
                dc.b $32 ; 2
                dc.b $32, $20, 0
                dc.l 0
dword_78C4:     dc.l $56932243, $66565673, $23333222, $665, $65232236
                dc.l $55556732, $33444333, $22006555, $56700023, $77656572
                dc.l $22222222, $22220776, $56570002, $23567573, $22000000
                dc.l 5, $67570000, $5674674, $33220000, $56, $70670000
                dc.l $7722233, $33332222, $77, 0
                dc.l off_20+2
                dc.b $22 ; "
                dc.b '""""  ',0
                dcb.b   12,0                   ; align $10
                dc.b ' ',0
                dc.l dword_1000C
                dc.w $FFFC
                dc.l $FFB5170E, 0
                dc.l $3333333, $30000000, 0
                dc.l unk_33344
                dc.b $44 ; D
                dc.b $44, $43, $30
                dc.l 0
                dc.l loc_232+1
                dc.b $44 ; D
aDdddc:         dc.b 'DDDDC ',0
                dcb.b   4,0                    ; align 8
a4c334dd2:      dc.b '#4C334DD2',0
                dcb.b   2,0                    ; align 4
                dc.l byte_23343
a333cfdc:       dc.b '333CFdC ',0
                dc.l loc_232+1
a33334evd0:     dc.b '33334eVD0',0
                dc.l dword_2224+$F
a3333duud2_0:   dc.b '3333DUUD2',0
                dc.l a34euc32           ; "34eUC32"
a33344uudc:     dc.b '33344UUDC',0
                dcb.b   1,0                    ; align 4
                dc.b   2
a33333devdc:    dc.b '"33333DeVDC ',0
                dc.b   2
a33334fd4c:     dc.b '##33334Fd4C ',0
                dc.b   2
a333333ccdc:    dc.b '"333333CCDC ',0
                dc.b   2
a333333334c:    dc.b '"333333334C ',0
                dc.b   2
a33333334c:     dc.b '"#33333334C ',0
                dc.b   2
a333333343:     dc.b '"#333333343 ',0
                dc.b   2
a3333333d3:     dc.b '""3333333D3 ',0
                dc.w $22
                dc.b $22 ; "
a333333c2:      dc.b '#333333C2',0
                dc.l word_2222
a33333432:      dc.b '"33333432',0
                dc.l loc_232
a333333:        dc.b '""333333 ',0
                dc.l off_20+3
                dc.b '"""3###"',0
                dcb.b   4,0                    ; align 8
                dc.l $2322222, $22323232, $20000000, $23, $22222222, $22220000
                dc.l 0
                dc.l byte_22222
                dc.b $22 ; "
                dcb.b 2,$22
                dc.b $20
                dcb.l 2,0
                dc.l $2222222, $20000000, 1, $9FFFA, $FFB0170C, 0
                dc.l byte_22222
                dc.l 0
                dc.l off_20+2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $234
                dc.b $20
                dcb.b   3,0                    ; align $10
off_7AB0:       dc.l word_2222+1        ; DATA XREF: ROM:0000D250↓o
dword_7AB4:     dc.l $42200023, $42020000, 2, $34320023, $43202000, $222200
                dc.l $23432023, $34202200, $23320, $23342223, $33323200
                dc.l $2111, $22212222, $22323320, $1234, $43122344, $44443320
                dc.l $12343, $34223433, $33344342, $13439, $93433333, $33333442
                dc.l $1B013398, $89333333, $33333242, $1AB22398, $BB233333
                dc.l $33BB3422, $1AAB7298, $12BB3333, $33B89B42, $1AA75765
                dc.l $6B99B333, $339889B4, $1BB76177, $79889333, $33399432
                dc.l $16B7655, $56888466, $22332222, $1767555, $55886555
                dc.l $62333320, $1A6555, $55885555, $62333200, $1BA656
                dc.l $57885556, $42322200, $1BB77, $6B988712, $22222000
                dc.l $1BA0, $B99112, $22220000, $1BA, $11022, $22000000
                dc.l 1, $10027000, 0
                dc.l dword_1000C
dword_7BB0:     dc.l $FFF6FFB2, $170E0000, $222, $22242000, 0
                                        ; DATA XREF: ROM:00026370↓o
                                        ; ROM:000267B4↓o ...
                dc.l 2, $2344324B, $32200000, 0
                dc.b   2
                dc.b $23, $34, $33
dword_7BD8:     dc.l $24B94232, $20000000, $2222, $22323B98, $33443200
                dc.l 2, $233, $39893333, $43200000, $222, $23333333, $32222320
                dc.l 2, $23432333, $33333266, $42320000, $234432, $23333333
                dc.l $36556232, $24, $33322333, $33333655, $51120000, $2332222
                dc.l $23333333, $34555710, $232, $222233, $333B9865, $58816000
                dc.l $2200234, $122333B9, $88888891, $20000200, $23432122
                dc.l $22B98888, $89B00000, $2023432, $2223B92B, $96557B00
                dc.l 2, $3222223B, $8B167555, $56001000, $232200, $123B9885
                dc.l $7555670A, $10000022, $20021343, $BBB67555, $57AB0000
                dc.l $20022, $12342227, $16556AB1, 2, $2222122, $22766777
                dc.l $AB100000, $220, $1112B7, $7B5AB100, 0
                dc.b   2
                dcb.b   3,0                    ; align 4
                dc.l $BAAB571, $10000000, 0
                dc.l unk_BAAA
                dc.b $B1
                dc.b $10
                dcb.b 2,0
                dcb.b   8,0                    ; align $10
                dc.b $11
                dc.b $11, $10, 0
                dc.l 0
                dc.l dword_10010
dword_7CFC:     dc.l $FFF6FFB6, $20100000, $22222222, $22222000
                                        ; DATA XREF: ROM:00099E55↓o
                dcb.l 2,0
                dc.l byte_22223
a332_0:         dc.b '332"',0
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l 2, $23344443, $22000000
                dcb.l 2,0
                dc.b   2
a343_3:         dc.b '#343"',0
                dcb.b   1,0                    ; align $10
                dc.l 2, $22222222, $22222232, $43232000, 0
                dc.b   2
                dc.b $23, $33, $44
                dc.l $43323324, $94243223, $20000000, $22233, $33233249
                dc.l $84234223, $90000000, $22, $32333498, $84234329, 0
                dc.l 2, $22335633, $33333432
                dcb.l 2,0
a4d4c342:       dc.b '"4d4C342',0
                dc.l word_2222
                dcb.b 3,$22
dword_7DA8:     dc.l $12344346, $64333432, $775, $99889333, $12333465
                dc.l $55433332, $6556, $57BB9832, $12239465, $55623322
                dc.l $5555, $7122B9B2, $11298465, $55612120, $6555, $60002B22
                dc.l $21288865, $551151B0, $7576, $7222222B, $B1198888
                dc.l $557167B0, 7, $232122B9, $9B2B9888, $888811B0, $22
                dc.l $22122B99, $9B2ABB98, $88889B00, 0
                dc.b   1
                dc.b $22, $1B, $BB
                dc.b $B2
                dc.b $BA, $B0, $BB
                dc.b $BB
                dc.b $BB
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $23, $34, $43
                dc.l $11A81000
                dcb.l 2,0
                dc.l $222223, $1BA81001, $10000000, 0
                dc.l dword_1650+5
                dc.b $B5
                dc.b $AA, $10, $B1
                dc.b $10
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l unk_656B
                dc.b $55 ; U
                dc.b $AB, $1B, $B1
                dc.b $10
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l $766BA
                dc.l $56B1BA11, $10000000, 0
                dc.l $77BAA
                dc.b $67 ; g
                dc.b $1B, $AB, $11
                dc.b $10
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l byte_1AA9+1
                dc.l $717BB111
                dcb.l 2,0
                dc.l dword_1B38+$73
                dc.l $116B1110
                dcb.l 2,0
                dc.l dword_1B38+$79
                dc.l $1B711100
                dcb.l 2,0
                dc.l a332+5             ; "\""
                dc.b $BB
                dc.b $11, $10, 0
                dcb.l 2,0
                dc.l dword_1100+$11
                dc.l $B1110000
                dcb.l 2,0
                dc.l 1, $11100000
                dcb.l 3,0
                dc.b $11
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l 1, $8FFF6, $FFCB0F10, 0
                dc.l loc_220+2
                dc.b $22 ; "
                dcb.b   3,0                    ; align 4
                dcb.l 2,0
                dc.l aEua+3             ; "! "
                dc.b $44 ; D
                dcb.b 3,$22
                dc.l $232200, 0
dword_7F30:     dc.l $22224BB, $BB323443, $2232B000, $22, $23444239, $8B333334
                dc.l $33332000, $2234, $44332329, $33322223, $43343220
                dc.l $223333, $33322235, $633B98B2, $34334332, $222222B
                dc.l $98889B46, $43B9858B, $23233222, $298, $8B11B944
                dc.l $38B11119, $B2222920, $26556, $24441239, $8899999B
                dc.l $8BB79B00, $6565667, $622312B9, $9BB98558, $88111B00
                dc.l $66575657, $2123112B, $165BB888, $899BB000, $77675255
                dc.l $71655611, $11111BBB, $BBB56000, $2220BB, $BB656AAA
                dc.l $BB111111, $57575600, $2220BBB, $B65AAA88, $88AABB1B
                dc.l $B1717700, $111
                dcb.l 2,$11111111
                dc.l $10000000, $1000C, $FFF6FFC5, $15100000, 0
unk_800C:       dc.b   2                ; DATA XREF: ROM:00056B08↓o
                dc.b '"""""',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l 2, $23444444, $43332200, 0
                dc.l loc_220+3
aD33332_0:      dc.b 'D3333$2 ',0
                dcb.b   3,0                    ; align 4
                dc.l dword_22344
a3232ibb2_0:    dc.b '323"2IBB"2',0
                dc.l word_2222
                dc.b $22
                dc.b $23 ; #
                dc.b $23, $22, $34
                dc.b $24 ; $
                dc.b $98, $42, $34
                dc.b $22 ; "
                dc.b $39
                dcb.b 2,0
                dc.b   2
                dc.l loc_220+2
                dc.b $22, $23, $43
dword_8060:     dc.l $49884234, $32900000, $223, $32222335, $63333333
                dc.l $43200000, $22333, $22213346, $43443333, $43200000
                dc.l $233322, $23123433, $9885B234, $33430000, $2332223
                dc.l $44124333, $88588B23, $32330000, $2332B988
                dc.b $93
                dc.b $12, $3B
byte_80AF:      dc.b $95                ; DATA XREF: ROM:off_2C1↑o
                dc.b $59 ; Y
                dc.b $1B, $89, $22
dword_80B4:     dc.l $39130000, $232B98BB, $92123988, $88891893, $91200002
                dc.l $76569B11, $11113B88, $88889889, $88B00656, $56676233
                dc.l $443113B9, $88888891, $19B06657, $56571112, $221BB13B
                dc.l $B9888889, $BB007767, $52557213, $21B99B11, $1BBBBBBB
                dc.l 0
                dc.b $22 ; "
byte_8109:      dc.b $27, $26, $55      ; DATA XREF: ROM:0005750C↓o
                dc.l $71122176, $71756575, $60000002, $2200BA65, $6BB11BB1
                dc.l $17657576, $70000002, $BBA656, $AAABB11B, $B0000000
                dc.l 0
                dc.b  $B
                dc.b $BA, $A6, $6A
                dc.l $A888ABB1, $BBB00000, 0
                dc.l $1111111, $11111111, $11100000, 1, $10FFEA, $FFE1200E
                dc.l 0
                dc.l $222222, $22222000, 0
                dc.l dword_2224+$F
aD232:          dc.b 'D2#32"',0
                dcb.b   1,0                    ; align 4
                dc.l 2, $34443324, $32322222, $20000002, $32234333, $32494222
                dc.l $20000200, $93224, $33332498, $42220000, 0
                dc.l $92342444, $49884222, $20000000, $342, $43223348
                dc.l $33222200, 0
                dc.l $6323465, $63444332, $23200000, $562, $46555436, $53322232
                dc.l 0
                dc.b   5
                dc.b $74 ; t
                dc.b $67 ; g
                dc.b $65 ; e
                dc.b $56 ; V
                dc.b $34 ; 4
                dc.b $63 ; c
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   5
                dc.b $11
                dc.b $51 ; Q
                dc.b $15
                dc.b $56 ; V
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $31 ; 1
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   5
                dc.b $11
                dc.b $51 ; Q
                dc.b $15
                dc.b $56 ; V
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $21 ; !
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   7
                dc.b $67 ; g
                dc.b $51 ; Q
                dc.b $75 ; u
                dc.b $58 ; X
                dc.b $9B
                dc.b $32 ; 2
                dc.b $11
                dc.b   0
                dc.b $22 ; "
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   9
                dc.b $26 ; &
                dc.b $85
                dc.b $55 ; U
                dc.b $88
                dc.b $89
                dc.b $22 ; "
                dc.b $12
                dc.b $20
                dc.b   2
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $B
                dc.b $11
                dc.b $88
                dc.b $88
                dc.b $91
                dc.b $9B
                dc.b $22 ; "
                dc.b $B9
                dc.b $88
                dc.b $65 ; e
                dc.b $72 ; r
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $B9
                dc.b $88
                dc.b $89
                dc.b $89
                dc.b $B2
                dc.b $BB
                dc.b $2B ; +
                dc.b $B9
                dc.b $56 ; V
                dc.b $56 ; V
                dc.b $70 ; p
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $B
                dc.b $BB
                dc.b $B1
                dc.b $1B
                dc.b $98
                dc.b $89
                dc.b $B2
                dc.b $11
                dc.b $75 ; u
                dc.b $55 ; U
                dc.b $67 ; g
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   9
                dc.b $81
                dc.b $B9
                dc.b $88
                dc.b $88
                dc.b $93
                dc.b $27 ; '
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $56 ; V
                dc.b   0
                dc.b   0
                dc.b $76 ; v
                dc.b $67 ; g
                dc.b $98
                dc.b $B0
                dc.b $29 ; )
                dc.b $88
                dc.b $88
                dc.b $93
                dc.b $27 ; '
                dc.b $67 ; g
                dc.b $55 ; U
                dc.b $56 ; V
                dc.b   0
                dc.b   7
                dc.b $65 ; e
                dc.b $56 ; V
                dc.b $56 ; V
                dc.b   0
                dc.b $1B
                dc.b $98
                dc.b $89
                dc.b $B3
                dc.b $12
                dc.b $71 ; q
                dc.b $57 ; W
                dc.b $67 ; g
                dc.b   0
                dc.b $67 ; g
                dc.b $56 ; V
                dc.b $75 ; u
                dc.b $65 ; e
                dc.b   3
                dc.b $44 ; D
                dc.b $BB
                dc.b $B2
                dc.b $32 ; 2
                dc.b $12
                dc.b $22 ; "
                dc.b $67 ; g
                dc.b   0
                dc.b   7
                dc.b $57 ; W
                dc.b $57 ; W
unk_8289:       dc.b $15                ; DATA XREF: ROM:0003310C↓o
                dc.b $67 ; g
                dc.b   2
                dc.b $31 ; 1
                dc.b $21 ; !
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $20
                dc.b   2
                dc.b   0
                dc.b   0
                dc.b   7
                dc.b $77 ; w
                dc.b $11
                dc.b $66 ; f
                dc.b $70 ; p
                dc.b   2
                dc.b $22 ; "
                dc.b $10
                dc.b   0
                dc.b   1
                dc.b $23 ; #
                dc.b $57 ; W
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $77 ; w
                dc.b   0
                dc.b   7
                dc.b $22 ; "
                dc.b $76 ; v
                dc.b   0
                dc.b   0
                dc.b $12
                dc.b $35 ; 5
                dc.b $61 ; a
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l $77657
                dc.b $B0
                dcb.b   1,0                    ; align 2
                dc.w $7125
                dc.b $67 ; g
                dc.b $A1
                dcb.b 2,0
                dc.l 1, $777BAB00, $766677A1, 0
                dc.l dword_1B38+$7F
                dc.b $56 ; V
                dcb.b   1,0                    ; align 2
                dc.w $777
                dc.l $7BA10000, 0
                dc.l $1776AAB0, $1BBAA1, 0
                dc.l asc_150+$2A        ; "      "
                dc.b $AA
                dc.b $B0, 0, $17
                dc.b $65 ; e
                dc.b $61
                dcb.b 2,0
                dc.l 0
                dc.l $1BBAAB0, $1BA8A51, 0
                dc.l $1B, $BB101BA8, $AAB10000, 0
                dc.l dword_11100
                dc.l $11111110, $20013, $FFF0FFD1, $2010FFF4, $FFF1010C
                dcb.l 2,0
dword_8338:     dc.l $75600000          ; DATA XREF: ROM:00033034↓o
                dcb.l 3,0
                dc.b $55 ; U
                dc.b $60
                dcb.b 2,0
                dcb.l 2,0
                dc.l $75567
                dc.l $56770000
                dcb.l 2,0
                dc.l $76567
                dc.l $77167000
                dcb.l 2,0
                dc.l dword_7768+$D
                dc.b $51 ; Q
                dc.b $17, $77, 0
                dcb.l 2,0
                dc.l dword_744+$22
                dc.b $57 ; W
                dc.b $65, $57, 0
                dcb.l 2,0
                dc.l $207617, $67656720
                dcb.l 2,0
                dc.l $2327722, $22227232
                dcb.l 2,0
                dc.l $2332234, $44432232
                dcb.l 2,0
                dc.l $2323443, $33323322
                dcb.l 2,0
                dc.b   2
aDc3423:        dc.b 'DC342#3 ',0
                dcb.b   2,0                    ; align $10
                dc.l 0
                dc.b   2
aEc33c42:       dc.b 'EC33C"42',0
                dcb.b   2,0                    ; align $10
                dc.l 0
                dc.b $23 ; #
aF33342C:       dc.b 'F33342#C ',0
                dcb.b   1,0                    ; align $10
                dc.l 0
a3333c42:       dc.b '#333"3C#42',0
                dcb.b   1,0                    ; align $10
                dc.l 0
a333243b:       dc.b '#3332#4"3B',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l $23333333, $43223432, $13342000, 0
                dc.l $23333333, $34322332, $12332000, 0
a3333c22:       dc.b '"3333C"22# ',0
                dc.l 0
                dc.b   2
a32342:         dc.b '#3234!2 # ',0
                dc.b $BB
                dcb.b   3,0                    ; align 4
                dc.b  $B
                dc.b $22, $23, $32
                dc.l $23342123, $20022000, $BAB00000, $B922222, $12332234
                dc.l $320B2B00, $BAAB0000, $B23321, $11312223, $42BA2B00
                dc.l $BAAAB000, $23333, $21222022, $342AAB00, $BAAAB000
                dc.l $223334, $32132002, $2332AB00, $BAAAAB00, $223323
                dc.l $42233200, $B232AB00, $BAAA6B00, $223332, $33234320
                dc.l $B622AB00, $BAA655B0, $222342, $2322432B, $552AAB00
                dc.l $1BA55A53, $33222234, $23223225, $A52AB100, $1B6A532
                dc.l $11122223, $32212123, $5A6B1000, $17A611, $61011112
                dc.l $31202611, $6A710000, $1BB77, $B1000000, $20202B77
                dc.l $BB100000, $1BBB, $B1000000, $20001BBB, $B1000000
                dc.l $1111000, 0
                dc.b   1
                dc.b $11, $10, 0
                dc.l unk_20014
                dc.l $FFF8FFD1, $200CFFF0, $FFF1090E, 0
                dc.l $75600000
                dcb.l 2,0
                dc.b $55 ; U
                dc.b $60
                dcb.b 2,0
                dc.l 0
                dc.l $75567
                dc.l $56770000, 0
                dc.l $76567
                dc.l $77167000, 0
                dc.l dword_7768+$D
                dc.b $51 ; Q
                dc.b $17, $77, 0
                dc.l 0
                dc.l dword_744+$22
                dc.b $57 ; W
                dc.b $65, $57, 0
                dc.l 0
                dc.l dword_7580+$97
                dc.b $67 ; g
                dc.b $65, $67, 0
                dc.l 0
                dc.l $276511, $11777F20, 0
                dc.l $2327722, $22227232, 0
                dc.l $2332234, $44432232, 0
                dc.l $2323443, $33323322, 0
                dc.b   2
aDc34c3:        dc.b 'DC34C#3"',0
                dcb.b   2,0                    ; align 4
                dc.b   2
aEc33423c:      dc.b 'EC33423C ',0
                dcb.b   1,0                    ; align 4
                dc.b $23 ; #
aF3333b42:      dc.b 'F3333B#42',0
                dcb.b   1,0                    ; align 4
a33343b:        dc.b '#333"#4#3B',0
                dcb.b   1,0                    ; align $10
a333332C:       dc.b '#3333"32#C ',0
dword_860C:     dc.l $23333333, $44322233, $12342000, $23333333, $33431223
                dc.l $22233200, $22333333, $33342122, $32023200, $2233332
                dc.l $23333122, $22002220, $B222333, $22233124, $32000220
                dc.l $B922222, $22223233, $42200000, $B23222, $11113223
                dc.l $33200000, $23334, $31222002, $33320000, $233333
                dc.l $42132000, $22332000, $233323, $34234200, $222200
                dc.l $233332, $33323320, 0
                dc.l $233344, $22322332, 0
                dc.l $223233, $42210222, $22000000, $222321, $32110000
                dc.l 0
                dc.l $222221, $21122000, 0
                dc.b   3
                dc.b $21
                dcb.b 2,0
                dc.l $122000
                dcb.l 2,0
                dc.l $32100000, $12200, $AB0, $51100, 0
                dc.l $115BAB00, $BAA00056, $65000000, $5665, $AA001AAA
                dc.l $56677700, 0
dword_8700:     dc.l $77766A00, $1BA56A11, $10000000, $B111, $AA0001B6
                                        ; DATA XREF: ROM:0007F138↓o
                                        ; ROM:0007F150↓o ...
                dc.l $AABBBB00, 0
                dc.l $BBBBAA00, $117AABB, $BB000000, $BBBB, $AB000011
                dc.l $BBBBB100, 0
                dc.l $1BBBBB00, $1111, $10000000, $111, $11000002, $12FFF8
                dc.l $FFD1200C, $FFF4FFF1, $100C0000, $7560
                dcb.l 2,0
                dc.l a342               ; "3\"4$2"
                dc.l 0
                dc.l 7, $55675677, 0
dword_877C:     dc.l 7, $65677716, $70000000, 0
                                        ; DATA XREF: ROM:0002F0BC↓o
                dc.l $77755117, $77000000, 0
                dc.b   7
aFwew:          dc.b 'fWeW',0
                dcb.b   2,0                    ; align $10
                dc.l 0
                dc.b $76 ; v
                dc.b $17, $67, $65
                dc.b $67 ; g
                dcb.b   3,0                    ; align 4
dword_87AC:     dc.l 7, $66111177, $70000000, $27, $67711766, $70200000
                dc.l $232, $77222222, $72320000, $233, $22344443, $22320000
                dc.l $232, $34433332, $23222200, $244, $43333443, $32334320
                dc.l $245, $43333334, $43233432, $2346, $33333333, $34223342
                dc.l $2333
                dc.b $33
a33bC:          dc.b '3""3B#C ',0       ; DATA XREF: ROM:00007044↑o
a333d234:       dc.b '#333D2"3"4 ',0
                dc.w $2333
dword_8828:     dc.l $33333343, $12232223, $42002333, $33333334, $21232002
                                        ; DATA XREF: ROM:00085A14↓o
                                        ; ROM:00085C74↓o ...
                dc.l $32002233, $33333333, $31222000, $23200223, $33322223
                dc.l $31223200, $2200B22, $23332122, $31234320, $200B92
                dc.l $22222112, $32333432, $2000B2, $23332121, $22223332
                dc.l 2, $33334212, $20002233, $20000023, $43233423, $22000023
                dc.l $20000024, $33323343, $43200002, $23, $33442232, $33320002
                dc.l $23, $33334222, $22332000, $22, $33223221, $222000
                dc.l $23, $32222112, $2000, $233, $21111112
                dcb.l 2,0
                dc.b $24 ; $
                dc.b $32
                dcb.b 2,0
dword_88E0:     dc.l $234000, 2, $43200000, $23400, 5, $52000000, $2550
                                        ; DATA XREF: ROM:0002E22C↓o
                dc.l $66, $65000000, $5666, $7A, $A7600000, $67AA7
                dcb.b 2,0
word_8916:      dc.w $AA                ; DATA XREF: ROM:00007040↑o
                dc.b $AA
                dc.b $70
                dcb.b 2,0
                dc.l $7AAAA
                dc.l dword_1B8+3
dword_8924:     dc.l $AA000000, $AABB, $100001BB, $B5000000, $5BBB, $100001BB
                dc.l $B6000000, $6BBB, $100001BB, $BA000000, $ABBB, $100001BB
                dc.l $BBA00000, $ABBBB, $100001BB, $BBA00000, $ABBBB, $100001BB
                dc.l $BBB00000, $BBBBB, $1000001B, $BB000000, $BBB1, 1
                dc.l $BB000000, $BB10, 0
                dc.b $10
                dcb.b   3,0                    ; align 4
                dc.l asc_100            ; "SEGA GENESIS    "
dword_8998:     dc.l 2, $12FFF6, $FFD1200C, $FFF4FFF1, $100C0000, $75
                                        ; DATA XREF: ROM:00015CCC↓o
                                        ; ROM:00033E80↓o ...
                dc.l $60000000, 0
off_89B8:       dc.l off_54+1           ; DATA XREF: ROM:00016A34↓o
                dc.b $60 ; `
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.b   7
aUgvw:          dc.b 'UgVw',0
                dcb.b   6,0                    ; align $10
                dc.b   7
                dc.b $65, $67, $77
                dc.l $16700000, 0
                dc.l $777551, $17770000, 0
                dc.l $76657
                dc.b $65 ; e
                dc.b $57
                dcb.b 2,0
                dc.l 0
                dc.l $761767, $65670000, 0
                dc.b   7
                dc.b $66
                dcb.b 2,$11
                dc.l $77700000, $20, $7622222, $22200000, $22, $2234444
                dc.l $32222000, $92, $23443333, $23442220, $B2, $34333332
                dc.l $49934232, $23, $42444498, $88833223, $20000034, $24322334
                dc.l $89833422, $32000063, $23465634, $44933322, $33200056
                dc.l $22655543, $65433420, $3300055, $65676563, $46433332
                dc.l $51, $75511563, $34333234, $20000051, $15517563, $33333234
                dc.l $20000055, $55576589, $B3333233, $20000B82, $65555888
                dc.l $92332223, $42000B91, $18888919, $B2322223, $420000BB
                dc.l $9888989B, $11222022, $32000000, $BBBB1221, $21222002
                dc.l $32000000, $2333342, $12223200, $23000000, $23432334
                dc.l $23223200, $3000000, $24333233, $43432000, 0
a3d230:         dc.b '#3D"230',0
                dc.l 0
a33b2:          dc.b '#33B""2',0        ; DATA XREF: ROM:0002C698↓o
                                        ; ROM:0002C9F0↓o
                dcb.b   4,0                    ; align 8
dword_8B08:     dc.l $22332232, $21022200, 0
                                        ; DATA XREF: ROM:0002C6E0↓o
                                        ; ROM:0002EC6C↓o
                dc.l $23322221, $12002200, 2, $33211111, $12000200, 0
                dc.b $24 ; $
                dc.b $32
                dcb.b 2,0
                dc.l $234000, 2, $43200000, $23400, 5, $52000000, $2550
                dc.l $66, $65000000, $5666, $7A, $A7600000, $67AA7, $AA
                dc.l $AA700000, $7AAAA, $1BB, $AA000000, $AABB, $100001BB
                dc.l $B5000000, $5BBB, $100001BB, $B6000000, $6BBB, $100001BB
                dc.l $BA000000, $ABBB, $100001BB, $BBA00000, $ABBBB, $100001BB
                dc.l $BBA00000, $ABBBB, $100001BB, $BBB00000, $BBBBB, $1000001B
                dc.l $BB000000, $BBB1, 1, $BB000000, $BB10, 0
                dc.b $10
                dcb.b   3,0                    ; align 4
                dc.l asc_100            ; "SEGA GENESIS    "
                dc.l 2, $10FFD8, $FFC91810, $FFF8FFCC, $10060000, 2, $22222222
                dc.l $22222242, $20200000, 0
                dc.b   2
                dc.b $23, $33, $34
                dc.l $44442494, $22200000, 0
                dc.l byte_22333
                dc.l $33324984, $23320000, 0
                dc.l loc_220+2
                dc.b $33 ; 3
                dc.b $23, $38, $89
                dc.l $24430000, 0
                dc.l off_20+3
                dc.b $23 ; #
                dc.b $23, $98, $9B
                dc.l $33340000, $222, $22222232, $233399B3, $32230000
                dc.l $22, $33444432, $33334333, $36620000, 0
a3336t3et:      dc.b '"33"36T3eT',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l $223322, $33346433, $65560000, 0
                dc.l word_2222
a33d3eu_0:      dc.b '33D3eU',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l off_20+2
a3333eu_0:      dc.b '3333EU',0         ; DATA XREF: ROM:0003002C↓o
                dcb.b   1,0                    ; align 4
                dc.l off_20+2
                dc.b $22 ; "
                dcb.b 3,$22
                dc.l $233333B9, $8655000B, $BBBBBB65, $BB344421, $22333B98
                dc.b $58 ; X
                dc.b $88
word_8CCA:      dc.w $BBB               ; DATA XREF: ROM:off_30018↓o
                dc.b $AA
                dc.b $AA, $A6, $55
                dc.b $AA
                dc.b $B2, $33, $32
                dc.b $12
                dc.b $23, $2B, $99
                dc.l $1B88BBBA, $AAAA655A, $AAB02222, $123442BB, $88991111
                dc.l $BBA765AA, $66B00221, $2344332B, $BBBB0000, $11B76BB6
                dc.l $55000012, $344332B9, $88880000, $117B75, $64000223
                dc.l $4332222B, $BBBB0000, $11176, $23202233, $332B89B0
                dc.l 0
                dc.b   1
                dc.b $1B, $77, $B0
                dc.b $23 ; #
                dc.b $42, $23, $33
                dc.l $2B989B00, 1, $1BB77BB7, $72333322, $22BBB000, $1B
                dc.l $AAB6BB76, $71222111, $12220000, $1BB, $BBB7BB76
                dc.l $70000000, 0
                dc.l dword_1B0
                dc.l off_74+3
                dcb.l 2,0
                dc.l unk_2000
                dcb.b   4,0                    ; align $10
                dc.b $32 ; 2
                dcb.b   3,0                    ; align 4
                dc.l a4d322_0+8         ; " "
                dc.l 0
                dc.b $34 ; 4
                dc.b $20
                dcb.b 2,0
                dc.l unk_2320
                dc.b $65 ; e
                dcb.b   3,0                    ; align 4
                dc.b $42 ; B
                dc.b $20, $65, $50
                dc.l dword_1100+$20
dword_8DA0:     dc.l $76576550, $71077767, $65608911, $56717770, $88115611
                dc.l $100089B6, $56555700, $B7755555, $67007575, $55677000
                dc.l $85655567, $B676, $56670000, $7077770, 3, $13FFE0
                dc.l $FFC92010, $FFE0FFE9, $6080000, $FFD20702, 0
                dc.l $222222, $22422020, 0
dword_8E00:     dc.l 2, $22344444, $24942220, 0
                                        ; DATA XREF: ROM:off_900FF↓o
                dc.l loc_220+3
                dc.l $33333332, $49842332, 0
                dc.l byte_22222
                dc.b $22 ; "
                dc.b $22, $33, $23
                dc.l $38892443, $20000000, 0
                dc.l $232323, $989B3334, $32000000, 0
                dc.l $22322333, $99B33223, $42000000, $22, $34323333, $43333662
                dc.l $34200000, $2234, $43223336, $54336554, $23206500
                dc.l $223343, $33223334, $64336556, $42206550, $2222222
                dc.l $22223333, $44336555, $11207657, 0
                dc.l $223333, $33334555, $71077767, $22, $22222333, $33B98655
                dc.l $89115671, $223, $44212233, $3B985888, $88115611
                dc.l $2244, $33321223, $2B991B88, $89B65655, $222222, $22221234
                dc.l $42BB8899, $B7755555, 0
                dc.l $212344, $332BBBBB, $75755567, 0
                dc.b $22 ; "
                dc.b $22, $34, $43
                dc.l $32B98888, $85655567, 2, $32234332, $222BBBBB, $B6765667
                dc.l $222, $2233332B, $89B00000, $7077770, 0
                dc.l $2332B98, $9B000000
                dcb.l 2,0
                dc.b   2
                dc.b $23, $32, $1B
                dc.l $B0000000
                dcb.l 2,0
                dc.b   2
                dc.b $33, $11, $22
                dcb.l 3,0
                dc.l $23321000
                dcb.l 2,0
                dc.l $BBB002, $33210000
                dcb.l 2,0
                dc.l $BAA6543, $32110000
                dcb.l 2,0
                dc.b  $B
                dc.b $AA, $65, $62
                dc.l $27710000
                dcb.l 2,0
                dc.b   5
                dc.b $5A, $A6, $56
                dc.l $77667000
                dcb.l 2,0
                dc.b   6
                dc.b $55, $AB, $77
                dc.l $BB777000
                dcb.l 2,0
                dc.l $B655BB1, $7BBB0000
                dcb.l 2,0
                dc.b  $B
                dc.b $A6, $66, $71
                dc.l $77BB0000
                dcb.l 2,0
                dc.b  $B
                dc.b $AA, $77, $11
                dc.l $B7670000
                dcb.l 2,0
                dc.b  $B
                dc.b $AA, $AB, $11
                dc.l $1BBB0000
                dcb.l 2,0
                dc.b  $B
                dc.b $AA, $B1, $10
dword_8FF4:     dc.l $1BAB0000, $BAAB100, $1AB0000, $1BA1000, $1BB0000
                                        ; DATA XREF: ROM:0000C6C4↓o
                                        ; ROM:0000F044↓o ...
                dc.l $1B1000, $1BB000, $1B1000
                dcb.l 2,$11000
                dc.l 0
                dc.b $65 ; e
                dc.b $50, $65, $60
                dc.l $77701000, $57006700, $70000004, $17FFE2, $FFD02010
                dc.l $FFF6FFF0, $8060002, $FFD21E04, $2FFF0, $8040000
                dcb.l 2,0
                dc.l off_64+1
                dcb.l 3,0
                dc.l off_64+1
                dc.b $50 ; P
                dcb.b   3,0                    ; align 4
                dcb.l 2,0
                dc.l off_74+2
                dc.b $57 ; W
                dc.b $65
                dcb.b 2,0
                dcb.l 2,0
                dc.l off_74+3
                dc.l $67650000, 0
                dc.l unk_2000
                dc.l off_74+1
                dc.l $71770000, 0
                dc.b   2
                dcb.b 2,$22
                dc.b $20
                dc.l loc_672+3
dword_90A8:     dc.l $11100000, 2, $23444432, $20000777, $65570000, $223
                                        ; DATA XREF: ROM:0002C710↓o
                dc.l $34333344, $32000B76, $55670000, $22222, $23333333
                dc.l $43100975, $56700000, $234444, $43332222, $2230BB75
                dc.l $55700000, $2323988, $B3324666, $717B6176, $55700000
                dc.l $2432399, $33336555, $11691176, $66700000, $2343223B
                dc.l $34433655, $61589B65, $77000000, $24322222, $45433365
                dc.l $55889B97, $60000002, $33222232, $36433334, $6888B99B
                dc.l $70000002, $32002223, $333333B5, $889B98B0, $22, $20022323
                dc.l $33333398, $9BB98B00, $222, $23432, $33333398, $1B98B000
                dc.l 0
                dc.l $224332, $123333B9, $B98B0000, 0
                dc.l $233322, $21122323, $98B00000, 0
                dc.l $2333200, $2222343B, $BB000000, 0
                dc.b $23 ; #
                dc.b $32, $20, 0
                dc.l $23223333, $29B00000, 2, $22200002, $43223333, $98B00000
                dc.l 0
                dc.l off_20+3
                dc.b $33 ; 3
                dc.b $22
                dcb.b 2,$33
                dc.b $88
                dc.b $B0
                dcb.b 2,0
                dc.l 0
                dc.l loc_232+1
                dc.l $2223333B, $89B00000, 0
                dc.l byte_22222
                dc.l $223344, $9B400000
                dcb.l 2,0
                dc.b   2
a3dc4:          dc.b '"3DC4',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l 2, $22222334, $30234000
                dcb.l 2,0
                dc.l word_2222+1
                dc.b $40 ; @
                dc.b 2, $34, $75
                dcb.l 2,0
dword_9220:     dc.l 2, $34002266, $AA5A0000
                                        ; DATA XREF: ROM:0000CEB0↓o
                dcb.l 2,0
                dc.b $23 ; #
                dc.b $40, 7, $67
                dc.l $BA6A0000
                dcb.l 2,0
                dc.l $234077B, $B77B0023, $400B77B1, $23467, $11110000
                dc.l $2657B711, $556B, $A56B000B, $66BA557A, $BBBA5, $56AA000B
                dc.l $AA666AAA, $11111, $11115000, $6000, $7000
                dcb.l $17,0
                dc.l $A, $B000AAAB, $1000AAB1, $B110, $1000
                dcb.l 2,0
                dc.l unk_BB00
                dc.l byte_AABB
                dc.l $BBB0AAAA, $B100AAB1, $10001110, 3, $14FFE2, $FFD02010
                dc.l $FFF6FFF0, $6060002, $FFF10506, 0
                dc.l 6, $50000000
                dcb.l 2,0
                dc.l 6, $55000000
                dcb.l 2,0
                dc.l 7, $65765500
                dcb.l 2,0
                dc.l 7, $76765600
                dcb.l 2,0
                dc.l 7, $27177700
                dcb.l 2,0
                dc.l loc_220+2
                dc.b $22 ; "
                dc.b $21
                dcb.b 2,0
                dcb.l 2,0
                dc.l dword_22344
                dc.b $44 ; D
                dc.b $32, $20, 0
                dcb.l 2,0
                dc.l $2233433, $33443200, 0
                dc.l 2, $22222333, $33334310, 0
                dc.l off_20+3
                dc.b $44 ; D
aDc30:          dc.b 'DC3"""0',0
                dcb.b   3,0                    ; align 4
                dc.l loc_232
dword_93CC:     dc.l $3988B332, $4666717B, $61000000, $243, $23993333
                dc.l $65551169, $11000000, $2343, $223B3443, $36556158
                dc.l $9B000000, $2432, $22224543, $33655588, $9B000000
                dc.l $23322, $22323643, $33346889, $B0000000, $23200, $22233333
                dc.l $33B5889B, 0
                dc.l $222002, $23233333, $33989B10, 0
                dc.b   2
                dc.b $22, 0, 2
dword_943C:     dc.l $34323333, $339811B0, 0
                                        ; DATA XREF: ROM:00014020↓o
                dc.l off_20+2
                dc.l $43321233, $33B9B9B0, 0
                dc.l off_20+3
                dc.b $33 ; 3
                dc.b $22, $21, $12
                dc.l $22239B00, 0
                dc.l loc_232+1
                dc.l $32002222, $343BBB00, 0
                dc.l byte_2331+1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2322
                dc.l $333329B0, 0
                dc.l unk_22220
                dc.l word_24322
                dc.b $33 ; 3
                dc.b $33, $98, $B0
                dcb.l 2,0
                dc.l $233322, $333338B0
                dcb.l 2,0
                dc.l $2332222, $333339B0, 0
                dc.l 2, $22220002, $33333340
                dcb.l 2,0
off_94CC:       dc.l off_20+3           ; DATA XREF: ROM:000141F0↓o
                dc.b $33 ; 3
                dc.b $23, $33, $40
                dcb.l 2,0
                dc.l word_2222
                dc.b '"""4',0
                dcb.b   3,0                    ; align 4
                dcb.l 2,0
                dc.l a34euc32           ; "34eUC32"
                dc.l $40000000
                dcb.l 2,0
                dc.l loc_232
                dc.b $34 ; 4
                dcb.b   3,0                    ; align 4
                dcb.l 2,0
                dc.l off_20+3
                dc.l $23400000
                dcb.l 2,0
dword_9520:     dc.l 2, $62346600, $77B26, $57B7000B, $BA556BA5, $BAB66
                dc.l $BA550000, $B1BBA556, $1AA, $666A0000, $1111111, $6BBB0000
                dc.l $7AAA, $BBBB1000, $AAAAAAB1, $AAAA, $B1100000, $11111000
                dc.l 4, $14FFE2, $FFD02010, $FFF6FFF0, $7060002, $FFEB0504
                dc.l $2FFF0, $7040000, 5, $60000000
                dcb.l 2,0
                dc.l off_54+1
                dc.b $60 ; `
                dcb.b   3,0                    ; align $10
                dcb.l 2,0
dword_95A8:     dc.l $556756, $77000000 ; DATA XREF: ROM:off_B9A8↓o
                dcb.l 2,0
                dc.l $656767, $16700000
                dcb.l 2,0
                dc.l $777171, $15670000, $200000, 0
                dc.l dword_1100+$15
                dc.b $72 ; r
                dcb.b 2,$22
                dc.b $20
                dc.l $2320000, 0
                dc.l $75562
aDd22:          dc.b '#DD2#2',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l $76223
a233d22:        dc.b '233D22',0         ; DATA XREF: ROM:0001E480↓o
                                        ; ROM:0001EC00↓o
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l byte_22333
                dc.b $23 ; #
aD33c2:         dc.b 'D33C2',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l $234332, $34333333, $33320000, 0
                dc.l $2343322, $43333333, $33332000, 0
                dc.b   2
aC33333:        dc.b 'C3$3"#333 ',0
                dcb.b   4,0                    ; align 8
                dc.b $23 ; #
aC3234c3:       dc.b 'C"32#34C3 ',0
                dcb.b   4,0                    ; align 8
dword_9658:     dc.l $24321233, $22344345, $43332000, 2, $33221232, $23433336
                                        ; DATA XREF: ROM:00025B20↓o
                dc.l $43332000, 2, $32002122, $24333333, $33322000, $22
                dc.l $20022211, $33332233, $33220000, $222, $23421, $33222333
                dc.l $32200000, 0
                dc.l $224332, $32223333, $22000000, 0
                dc.l $233322, $31111223, $32000000, 0
                dc.l $2333200, $22213434, $42000000, 0
                dc.b $23 ; #
                dc.b $32, $20, 0
                dc.l $23124333, $43200000, 2, $22200002, $43243333, $34200000
                dc.l 0
                dc.l off_20+3
a23234:         dc.b '23234 ',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l loc_232+1
a2C330:         dc.b '"2$C330',0
                dc.l 0
                dc.l byte_22222
                dc.l $224332, $33223330
                dcb.l 2,0
                dc.b   2
a22_0:          dc.b '"2$2',0
a35:            dc.b '"35`',0
                dcb.b   1,0                    ; align 4
                dc.l 2, $22222222, $22000022, $567A0000, 0
                dc.l 2, $23400000, $67BA0000
                dcb.l 2,0
                dc.b   2
                dc.b $34
                dcb.b 2,0
                dc.l $1B0000
                dcb.l 2,0
dword_9770:     dc.l $236560, $10000    ; DATA XREF: ROM:0001DFE4↓o
                dcb.l 2,0
                dc.l $65677
dword_9784:     dc.l 5, $6BAA1000, $71AA1, $BB000000, $11BBBBB, $1B, $BBBB0000
                                        ; DATA XREF: ROM:00019FB4↓o
                                        ; ROM:00019FC8↓o ...
                dc.l $1BBBB, 0
                dc.b $1B
                dc.b $BB
                dcb.b 2,0
                dc.l asc_110+1          ; "C)SEGA 1993.SEP"
                dc.l $AAB00000, $ABBB0000, $ABBBB000, $77BBBB00, $177BBBB0
                dc.l $1BBBBB0, $1BBBB0, $1BBB0, $B001BBB0, $BB001B00, $BB000000
                dc.l $11000000, $20012, $FFF4FFE0, $200EFFF8, $108, $22
                dc.l $22222222, $20000000, 2, $22333322, $34433220, 0
dword_980C:     dc.l $222222, $32342334, $44320300, $200, $222249, $42333343
                dc.l $23000000, 2, $22489423, $33342200, 0
                dc.l $222248, $89444424, $32000000, $222, $23384332, $23424320
                dc.l 0
                dc.b $23 ; #
a3dced22:       dc.b '"3DCed22 ',0
                dc.l loc_232
a3v4uvb:        dc.b '"3V4UVB',$27,' ',0
                dc.l unk_2322
a3d6gubu:       dc.b '"3d6gUbu ',0
                dc.l unk_2322
                dc.b $21
dword_9880:     dc.l $33333611, $55511620, $232, $22212333, $36115551
                                        ; DATA XREF: ROM:0001A61C↓o
                                        ; ROM:00015614↓o ...
                dc.l $16200000, $2320021, $133B9871, $555798B5, $220, $2221239
                dc.l $88855586, $29B75500, $2002222, $242B9198, $88811B76
                dc.l $67000002, $22223442, $B9898889, $B7677700, $222223
                dc.l $3389BB11, $BBB00077, $70000022, $234298, $9B207655
                dc.l $77000000, $200213, $42B98926, $75555600, 2, $22123B9B
                dc.l $B8857555, $67000000, $222212, $22334BB6, $75555700
                dc.l 0
                dc.b   1
                dc.b $11
                dcb.b 2,$22
                dc.l $11171655, $67000000, 0
                dc.b $11
                dc.b $11, $76, $71
                dc.l $67667000, 0
dword_9934:     dc.l $12, $B7655000     ; DATA XREF: ROM:00013E74↓o
                dcb.l 2,0
                dc.l $1BABBB, $B6000000, 0
                dc.l asc_120+$B         ; "all                                  "
                dc.b $AA
byte_9955:      dc.b $AA, $A5, $50      ; DATA XREF: ROM:00013010↓o
                dcb.b   8,0                    ; align $10
                dc.l $7121BBAA, $65AA0000, 0
                dc.l $76655
dword_9970:     dc.l $11BB76AA, $A0000000, 7, $77660011, $1BBA88AB, 0
dword_9988:     dc.l $BBB777, $70000111, $11110000, $BAA, $767A9B00
                                        ; DATA XREF: ROM:0001A498↓o
                                        ; ROM:0001A65C↓o ...
                dcb.l 2,0
dword_99A4:     dc.l $BBBB67BB, $BAABB000, 0
                                        ; DATA XREF: ROM:0000ECEC↓o
                                        ; ROM:0001E01C↓o
unk_99B0:       dc.b $11                ; DATA XREF: ROM:0000BBC0↓o
                                        ; ROM:00015150↓o
                dcb.b 3,$11
dword_99B4:     dc.l $11111000, $2000E, $FFF8FFDE, $200CFFFC, $FFFE0306
                                        ; DATA XREF: ROM:0002ECBC↓o
                                        ; ROM:0002F050↓o ...
                dc.l $222, $22222222, 0
dword_99D4:     dc.l $222333, $32234433, $22000000, $2222223, $23423344
                dc.l $43203000, $20000222, $24942333, $34323000, $22, $24894233
                dc.l $33422000, $222, $24889444, $42432500, $2222, $33843322
                dc.l $34243255, $23223, $34443656, $43232267, $232223
                dc.l $35634555, $64227277, $2322223, $36436675, $56275270
                dc.l $2322213, $33336115, $55116200, $23222212, $33336115
                dc.l $55116200, $23200211, $33B98715, $55798B00, $22002321
                dc.l $23988855, $58629B00, $20023212, $42B91988, $8811B000
                dc.l $232123, $442B9898, $889B7000, $2321234, $3B9BB11B
                dc.l $BB767000, $22221343, $22B99967, $55557000, $20001432
                dc.l $B11BBB71, $65567000, $2132B, $13322216, $76670000
                dc.l $221223, $32271260, 0
                dc.b   2
aVep:           dc.b '"!"!veP',0
                dcb.b   3,0                    ; align $10
                dc.l $11, $10777660, 0
dword_9ADC:     dc.l 1, $2BBB777B, $B0000000, 1, $BAA767AA, $AABB0000
                dc.l $1B, $BBB67BBB, $BAAAABB0, $11711, $11111111, $11111110
                dc.l $1B7665, $50000000, 0
                dc.b   1
byte_9B19:      dc.b $BA, $77, $76      ; DATA XREF: ROM:0000A8C4↓o
                dc.l $60000000, 0
                dc.l $1BBB11, $10000000, 0
                dc.l byte_1BBBB
                dc.b $70 ; p
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l dword_1B38+$7E
                dc.b $6B ; k
                dcb.b   7,0                    ; align 8
                dc.l $176AAB0, $1B, $BAAAB000, $11111, $10000001, $10FFEA
                dc.l $FFE12010, $222, $22222222
                dcb.l 2,0
                dc.l $222333, $32234433, $22000000, 0
                dc.b   2
aB3dc0:         dc.b '""##B3DC 0',0
                dc.l 0
                dc.b $20
                dcb.b   1,0                    ; align 2
word_9B96:      dc.w $222               ; DATA XREF: ROM:00017ED0↓o
                                        ; ROM:00018514↓o
                dc.b $24 ; $
byte_9B99:      dc.b $94, $23, $33      ; DATA XREF: ROM:00018564↓o
                dc.b $34 ; 4
                dc.b $32, $30, 0
                dc.l 0
                dc.l off_20+2
dword_9BA8:     dc.l $24894233, $33422000, 0
                                        ; DATA XREF: ROM:0002F0DC↓o
                dc.l loc_220+2
                dc.b $24 ; $
                dc.b $88, $94, $44
                dc.l $42432000, 0
                dc.l word_2222
                dc.l $33843322, $34243200, 0
                dc.l byte_23223
                dc.b $34 ; 4
aD6vc2:         dc.b 'D6VC#2',0
                dc.l 0
                dc.l $232223, $35634555, $64232200, 0
                dc.l $2322223, $36436675, $56232200, 0
                dc.l $2322213, $33336115, $55117200, 0
                dc.b $23 ; #
                dcb.b 2,$22
                dc.b $12
                dc.l $33336115, $551BB200, 0
                dc.b $23 ; #
                dc.b $20, 0, $11
                dc.l $33B98715, $55B98B00, 0
                dc.b $22 ; "
                dcb.b   1,0                    ; align 2
                dc.w $221
                dc.b $23 ; #
                dc.b $98, $88, $55
                dc.l $58629B00, 0
                dc.l $20002232, $12B91988, $8811B988, $89000000, $20002322
                dc.l $212B9898, $889BBBB7, $55567000, $2322, $2011B11B
                dc.l $BB772175, $55556000, $2322, $2B1B97, $65573275, $65556000
                dc.l $2220, $22B9676, $56713275, $75567000, $200, $22B8575
                dc.l $55573107, $17770000, $200, $2222B675, $55572100
                dc.l 0
                dc.l off_20
                dc.b $22 ; "
                dc.b $20, $27, $16
                dc.l $55613200
                dcb.l 2,0
                dc.b $22 ; "
                dc.b   0
                dc.b $21 ; !
                dc.b $21 ; !
                dc.b $11
                dc.b $10
                dc.b $12
                dc.b $35 ; 5
                dc.b $71 ; q
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $7227
                dc.l $60000123, $56110000, 0
                dc.l dword_7758+$D
                dc.l $7B000712, $567A1000, 0
                dc.l word_1776+1
                dc.l $BAB00766, $677A1000, 0
                dc.l dword_1B8+3
                dc.l $75600077, $77BA1000, 0
                dc.l asc_150+$27        ; "         "
                dc.b $6A ; j
                dc.b $AB, 0, 1
                dc.b $BB
                dc.b $AA, $10, 0
                dc.l 0
                dc.l $17, $AAAB0001, $76561000, 0
                dc.l $1B, $BAAB001B, $A8A51000, 0
                dc.l 1, $BBB101BA, $8AAB1000
                dcb.l 2,0
                dc.b $11
                dc.b $10, 1, $11
                dc.l $11110000, $40018, $FFEEFFD9, $2010FFEE, $FFF90610
                dc.l $EFFE8, $1102000E, $FFF90102
                dcb.l 2,0
                dc.b $20
                dcb.b   3,0                    ; align 4
                dcb.l 3,0
                dc.b $20
                dcb.b   3,0                    ; align 4
                dcb.l 2,0
                dc.l unk_20002
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200
                dcb.l 2,0
                dc.l unk_20002
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200
                dcb.l 2,0
                dc.l $220023, $20002200
                dcb.l 2,0
                dc.l $220023, $20002200
                dcb.l 2,0
                dc.l $2320233, $20023200
                dcb.l 2,0
                dc.l $22320234, $32023200
                dcb.l 2,0
a23c2:          dc.b '"2#3C"2',0
                dc.l $200000, 0
                dc.b $24 ; $
a3d22:          dc.b '"#3D22',0
                dc.b   2
                dc.b $20
                dcb.b 2,0
                dc.l 0
aB34b:          dc.b '#B#34B# $ ',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l $29B34234, $44432222, $43200000, 0
                dc.l $29893423, $34443223, $B9200000, 0
                dc.l $29882333, $33433333, $98200000, $777000, $2B923655
                dc.l $63334664, $39200000, $765706, $72236555, $54345556
                dc.l $3B200007, $76575, $72345555, $56355555, $32076075
                dc.l $6556555, $72345555, $55555555, $43275756, $7775556
                dc.l $72345555, $55555555, $43275556, $7655677, $12345556
                dc.l $15516555, $43276555, $777756, $72336551, $15511556
                dc.l $93217765, $79, $81298666, $89769668, $89176577, 2
                dc.l $981B9888, $88118888, $9B89B000, 2, $B981B988, $88888889
                dc.l $B19B0000, 0
                dc.b $2B ; +
                dc.b $99
                dc.b $21 ; !
                dc.b $B9
                dc.b $89
                dc.b $18
                dc.b $89
                dc.b $BB
                dc.b $19
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $1B
                dc.b $B0
                dc.b   0
                dc.b   2
                dc.b $B9
                dc.b $B2
                dc.b $1B
                dc.b $B9
                dc.b $8B
                dc.b $BB
                dc.b $22 ; "
                dc.b $9B
                dc.b   0
                dc.b   0
                dc.b  $B
                dc.b   0
                dc.b $1B
                dc.b $AB
                dc.b   0
                dc.b   0
                dc.b $2B ; +
                dc.b $B2
                dc.b $22 ; "
                dc.b $9B
                dc.b $B9
                dc.b $92
                dc.b $2B ; +
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b $BA
                dc.b   0
                dc.b $1B
                dc.b $BA
                dc.b $B0
                dc.b   2
                dc.b   2
                dc.b $12
                dc.b $B9
                dc.b $99
                dc.b $99
                dc.b $9B
                dc.b $2B ; +
                dc.b   0
                dc.b   0
                dc.b  $B
                dc.b $AB
                dc.b   0
                dc.b $1B
                dc.b $BB
                dc.b $AB
                dc.b   2
                dc.b $22 ; "
                dc.b $12
                dc.b $B9
                dc.b $88
                dc.b $88
                dc.b $9B
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b $BA
                dc.b $BB
                dc.b   0
                dc.b $1B
                dc.b $BB
                dc.b $BA
                dc.b $B0
                dc.b $22 ; "
                dc.b $12
                dc.b $BB
                dc.b $98
                dc.b $89
                dc.b $BB
                dc.b $20
                dc.b   0
                dc.b  $B
                dc.b $AB
                dc.b $BB
                dc.b   0
                dc.b $1B
                dc.b $BB
                dc.b $BA
                dc.b $60 ; `
                dc.b   3
                dc.b $42 ; B
                dc.b $2B ; +
                dc.b $BB
                dc.b $BB
                dc.b $B2
                dc.b $24 ; $
                dc.b $30 ; 0
                dc.b   6
                dc.b $AB
                dc.b $BB
                dc.b   0
                dc.b $1B
                dc.b $BB
                dc.b $BB
                dc.b $56 ; V
                dc.b $53 ; S
                dc.b $23 ; #
                dc.b $22 ; "
                dc.b $BB
                dc.b $BB
                dc.b $22 ; "
                dc.b $32 ; 2
                dc.b $35 ; 5
                dc.b $65 ; e
                dc.b $BB
                dc.b $BB
                dc.b   0
                dc.b   1
                dc.b $BB
                dc.b $BB
                dc.b $6A ; j
                dc.b $55 ; U
                dc.b $22 ; "
                dc.b $11
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $11
                dc.b $22 ; "
                dc.b $55 ; U
                dc.b $A6
                dc.b $BB
                dc.b $BB
                dc.b   0
                dc.b   0
                dc.b $1B
                dc.b $BB
                dc.b $BA
                dc.b $76 ; v
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $67 ; g
                dc.b $AB, $BB, $B1
                dc.l dword_1B8+3
                dc.b $BA
                dc.b $77
                dcb.b 2,0
                dc.l 0
                dc.l $77ABBB10, $1B, $BB100000, 0
                dc.l $1BBB100, 1, $BB100000, 0
                dc.b   1
                dc.b $BB, $10, 0
                dc.l 0
                dc.l $11000000, 0
                dc.l $110000, $77006700, $70005560, $77705670, $77000000
                dc.l 0
                dc.b $B1
                dcb.b   1,0                    ; align 2
                dc.w $B100
dword_9FF8:     dcb.l 2,$B100B100       ; DATA XREF: ROM:0000E98C↓o
                                        ; ROM:00022D40↓o ...
                dc.l $B1001000, $40017, $FFEEFFD9, $2010FFEE, $FFF90810
                dc.l $EFFEF, $A02000E, $FFF90302, 0
                dcb.b 2,0
                dc.l off_20
                dcb.b   2,0                    ; align 4
                dcb.l 3,0
                dc.l $200000
                dcb.l 2,0
                dc.l $200
                dc.b   2
                dc.b $20, 0, 2
                dcb.l 2,0
                dc.l $200
                dc.l $2200002
                dcb.l 2,0
                dc.l byte_2200
                dc.l $23200022
                dcb.l 2,0
                dc.l byte_2200
                dc.l $23200022
                dcb.l 2,0
                dc.l word_23202
dword_A088:     dc.l $33200232          ; DATA XREF: ROM:0002C728↓o
                dcb.l 2,0
                dc.l $20023202, $34320232, 0
                dcb.b 2,0
                dc.l word_2202
                dc.b $33 ; 3
a422:           dc.b '"42"2',0
                dc.b ' ',0
                dcb.b   1,0                    ; align $10
dword_A0B0:     dc.l 0                  ; DATA XREF: ROM:0000F2A8↓o
                dc.b $24 ; $
                dc.b $22, $33, $32
                dc.l $34332232, $2200000, 0
                dc.b $23 ; #
aB34c2:         dc.b 'B#34C"2$ ',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l $29B34234, $44443222, $43200000, 0
                dc.l $29893423, $34443323, $B9200000, 0
                dc.l $29882333, $33433333, $98200000, 0
                dc.l $2B923655, $63334664, $39200000, 0
                dc.b   2
aEut4uv:        dc.b '#eUT4UV; ',0
                dcb.b   1,0                    ; align $10
dword_A120:     dc.l 0                  ; DATA XREF: ROM:000219D8↓o
                dc.l $2345555, $56355555, $32000000, 0
                dc.l $2345555, $55555555, $43200000, 0
                dc.b   2
                dc.b $34 ; 4
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $43 ; C
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b   2
                dc.b $34 ; 4
                dc.b $55 ; U
                dc.b $56 ; V
                dc.b $15
                dc.b $51 ; Q
                dc.b $65 ; e
                dc.b $55 ; U
                dc.b $43 ; C
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $60 ; `
                dc.b   2
                dc.b   2
                dc.b $33 ; 3
                dc.b $65 ; e
                dc.b $51 ; Q
                dc.b $15
                dc.b $51 ; Q
                dc.b $15
                dc.b $56 ; V
                dc.b $93
                dc.b $20
                dc.b   0
                dc.b $60 ; `
                dc.b   0
                dc.b   7
                dc.b $56 ; V
                dc.b   2
                dc.b   1
                dc.b $29 ; )
                dc.b $86
                dc.b $66 ; f
                dc.b $89
                dc.b $76 ; v
                dc.b $96
                dc.b $68 ; h
                dc.b $89
                dc.b $10
                dc.b   6
                dc.b $57 ; W
                dc.b $75 ; u
                dc.b   7
                dc.b $56 ; V
                dc.b   2
                dc.b $20
                dc.b $1B
                dc.b $98
                dc.b $88
                dc.b $88
                dc.b $11
                dc.b $88
                dc.b $88
                dc.b $9B
                dc.b   0
                dc.b   6
                dc.b $57 ; W
                dc.b $76 ; v
                dc.b $56 ; V
                dc.b $55 ; U
                dc.b   2
                dc.b $22 ; "
                dc.b   1
                dc.b $B9
                dc.b $88
                dc.b $88
                dc.b $88
                dc.b $88
                dc.b $89
                dc.b $B1
                dc.b   0
                dc.b   5
                dc.b $56 ; V
                dc.b   7
                dc.b $65 ; e
                dc.b $56 ; V
                dc.b $60 ; `
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $21 ; !
                dc.b $B9
                dc.b $89
                dc.b $18
                dc.b $89
                dc.b $BB
                dc.b $10
                dc.b   0
                dc.b $66 ; f
                dc.b $55 ; U
                dc.b   0
                dc.b $76 ; v
                dc.b $57 ; W
                dc.b $58 ; X
                dc.b $88
                dc.b $9B
                dc.b $B2
                dc.b $1B
                dc.b $B9
                dc.b $8B
                dc.b $BB
                dc.b $2B ; +
                dc.b $98
                dc.b $88
                dc.b $57 ; W
                dc.b $56 ; V
                dc.b   6
                dc.b $55 ; U
                dc.b $67 ; g
                dc.b $6B ; k
                dc.b $BB
                dc.b $BB
                dc.b $B2
                dc.b $22 ; "
                dc.b $9B
                dc.b $B9
                dc.b $92
                dc.b $2B ; +
                dc.b $BB
                dc.b $BB
                dc.b $67 ; g
                dc.b $65 ; e
                dc.b   7
                dc.b $1B
                dc.b $B1
                dc.b $70 ; p
                dc.b   0
                dc.b $22 ; "
                dc.b $12
                dc.b $B9
                dc.b $99
                dc.b $99
                dc.b $9B
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b $71 ; q
                dc.b $7B ; {
                dc.b   0
                dc.b $1B
                dc.b $AB
                dc.b   0
                dc.b $20
                dc.b   0
                dc.b $12
                dc.b $B9
                dc.b $88
                dc.b $88
                dc.b $9B
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $BA
                dc.b   0
                dc.b $1B
                dc.b $BA
                dc.b $B0
                dc.b   2
                dc.b $22 ; "
                dc.b $12
                dc.b $BB
                dc.b $98
                dc.b $89
                dc.b $BB
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b  $B
                dc.b $AB
                dc.b   0
                dc.b $1B
                dc.b $BB
                dc.b $AB
                dc.b   0
                dc.b $22 ; "
                dc.b $12
                dc.b $2B ; +
                dc.b $BB
                dc.b $BB
                dc.b $B2
                dc.b $21 ; !
                dc.b   0
                dc.b   0
                dc.b $BA
                dc.b $BB
                dc.b   0
unk_A211:       dc.b $1B                ; DATA XREF: ROM:00021BB0↓o
                dc.b $BB
                dc.b $BA
                dc.b $B0
                dc.b   2
                dc.b $23 ; #
                dc.b $22 ; "
                dc.b $BB
                dc.b $BB
                dc.b $22 ; "
                dc.b $32 ; 2
                dc.b   0
                dc.b  $B
                dc.b $AB
                dc.b $BB
                dc.b   0
                dc.b $1B
                dc.b $BB
                dc.b $BA
                dc.b $60 ; `
                dc.b   2
                dc.b $32 ; 2
                dc.b $11
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $11
                dc.b $23 ; #
                dc.b $20
                dc.b   6
                dc.b $AB
                dc.b $BB
unk_A230:       dc.b   0                ; DATA XREF: ROM:00030924↓o
                                        ; ROM:00030934↓o
                dc.b $1B
                dc.b $BB
                dc.b $BB
                dc.b $56 ; V
                dc.b $53 ; S
                dc.b $21 ; !
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $12
                dc.b $35 ; 5
                dc.b $65 ; e
                dc.b $BB
                dc.b $BB
                dc.b   0
                dc.b   1
                dc.b $BB
                dc.b $BB
                dc.b $6A ; j
unk_A245:       dc.b $55 ; U            ; DATA XREF: ROM:000A17E0↓o
                dc.b $10
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   1
                dc.b $55 ; U
                dc.b $A6
                dc.b $BB
                dc.b $BB
                dc.b   0
                dc.b   0
                dc.b $1B
                dc.b $BB
                dc.b $BA
                dc.b $76 ; v
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $67 ; g
                dc.b $AB, $BB, $B1
                dc.l dword_1B8+3
                dc.b $BA
                dc.b $77
                dcb.b 2,0
                dc.l 0
                dc.l $77ABBB10, $1B, $BB100000, 0
                dc.l $1BBB100, 1, $BB100000, 0
                dc.b   1
                dc.b $BB, $10, 0
                dc.l 0
                dc.l $11000000, 0
                dc.l $110000, $5705670, $67007100, $5600B100
                dcb.l 3,$B100B100
                dc.l $10000001, $CFFF6, $FFD11310, 0
                dc.b   2
                dc.b $20, 2, $22
aD:             dc.b '"D""""" ',0
                dcb.b   3,0                    ; align 4
                dc.l $2222333, $24942444, $43322000, 0
                dc.b  $B
                dc.b $23, $34, $42
                dc.l $49842333, $22200000, 0
                dc.b   2
                dc.b $33, $43, $23
                dc.b $98
                dc.b $89, $22, $32
                dc.b $20
                dcb.b   7,0                    ; align 8
                dc.l $23343333, $B9892222, 0
                dc.l 2, $33433333, $3BB92322, $22200000, 2, $33324663
                dc.l $33433323, $34322000, 7, $23246563, $34563322, $33443200
                dc.l 6, $72265563, $34643322, $23333320, 5, $16115563
                dc.l $34433322, $22222222, 6, $15175543, $33333222, 2
                dc.l 7, $68855689, $B3333212, $22000000, $71, $18888558
                dc.l $9B332122, $33200000, $B, $98888888, $9B211222, $23320000
                dc.l $767000, $BB988889, $B2212222, $22232000, $7555670
                dc.l $BBBBB1, $34BBB202, $22222000, $7656770
                dcb.l 3,0
                dc.l $1777100
                dcb.l 3,0
                dc.l $111000
                dcb.l 3,0
                dc.l dword_10010
                dc.l $FFF4FFCA, $1E0E0000, 0
                dc.l 2, $22200000
                dcb.l 2,0
                dc.b   2
                dc.b $23, $32, 0
                dcb.l 2,0
                dc.l byte_22443
                dc.l $20000000, 0
                dc.l loc_220+3
                dc.b $44 ; D
                dc.b $32
                dcb.b 2,0
                dc.l 0
                dc.l 2, $23344420
                dcb.l 2,0
                dc.l $2234344, $32000000, 0
                dc.l unk_22334
                dc.l $42332200, 0
                dc.l off_20+3
                dc.b $33 ; 3
                dc.b $49, $84, $22
                dc.l $22022222, $22220000, $2333439, $89222223, $44433220
                dc.l $234323, $42988992, $32333333, $20000002, $3434223B
                dc.l $BB933322, $33220000, $22234, $3333B436, $33322210
                dc.l 0
                dc.b $23 ; #
aC334v32:       dc.b 'C334V32! ',0
                dc.l off_30+3
aC6c4d322:      dc.b 'C6c4d32"2',0
                dcb.b   3,0                    ; align 4
                dc.b $33 ; 3
aBec3c333:      dc.b 'BEc3C3!#33 ',0
                dcb.b   1,0                    ; align 2
a32ev333:       dc.b '32EV333!""" ',0
                dcb.b   1,0                    ; align $10
                dc.l $22326556, $33B33312, $22222000, $7621, $1155899B
                dc.l $21122120, 0
                dc.b   5
                dc.b $15, $17, $55
                dc.b $58 ; X
                dc.b $89, $B2, $1B
                dc.l $20000000, $515, $8558888B, $2BB00000, 0
                dc.l $768888, $88913000, 0
                dc.l $11, $88889BB0
                dcb.l 2,0
                dc.l $BB999B, $B0000000
                dcb.l 2,0
                dc.b $BB
                dc.b $B0
                dcb.b 2,0
                dcb.l 5,0
dword_A55C:     dc.l $776700            ; DATA XREF: ROM:0000D034↓o
                dcb.l 2,0
                dc.l dword_744+$21
                dc.l $56700000
                dcb.l 2,0
                dc.l $7556710
                dcb.l 2,0
                dc.l dword_744+$13
                dc.l $71000000
                dcb.l 2,0
                dc.l $111000
                dcb.l 2,0
                dc.l 2, $11FFF0, $FFCC200E, $FFFAFFEC, $2040000, 0
                dc.l $220000
                dcb.l 2,0
                dc.l loc_232
                dcb.l 3,0
                dc.b $23 ; #
                dc.b $32
                dcb.b 2,0
                dcb.l 2,0
                dc.l byte_23320
                dcb.l 2,0
                dc.l off_20+3
                dc.l $43200000
                dcb.l 2,0
                dc.b   2
                dc.b $34, $32, 0
dword_A600:     dcb.l 2,0               ; DATA XREF: ROM:0000D030↓o
                dc.l aEua+3             ; "! "
                dc.b $22 ; "
                dcb.b   1,0                    ; align 2
                dc.w $222
                dc.b $22 ; "
                dc.b $20
                dcb.b 2,0
                dc.l 2, $34432202, $23433200, 0
                dc.l $234332, $32234433, $20000000, $234, $94222224, $43320000
                dc.l 0
                dc.b $23 ; #
                dc.b $44, $89, $32
a32:            dc.b '3"2 ',0
                dcb.b   3,0                    ; align 4
                dc.l aEua+3             ; "! "
dword_A650:     dc.l $88932332, $22222342, $20000002, $344498B9, $33332212
                dc.l $34332200, $23444, $BBB46433, $22233322, $2332, $34433334
                dc.l $56332222, $22000000, $22234443, $33334433, $31122000
                dc.l $2B3, $44336733, $33333222, 0
                dc.l $224436, $56733333, $21222000, 3, $44255564, $3BB221BB
                dc.l 0
                dc.l word_33426
                dc.b $55 ; U
                dc.b $54, $88, $9B
                dc.l $2BB00000, $22, $33311556, $588B1100, 0
                dc.l byte_27227
                dc.l $17588891, $10000000, 0
                dc.b $76 ; v
                dc.b $15, $58, $88
                dc.l $889B0000, 0
                dc.l dword_558+9
                dc.l $888889B0
                dcb.l 2,0
                dc.l $571888, $9B000000, 0
                dc.l 1, $BB9B0000, 0
                dc.l dword_744+$33
                dc.l $B9B000, $B000000, 0
                dc.l $7556709B, $B000, 0
                dc.l byte_7565+1
                dc.l $79B00000
                dcb.l 2,0
                dc.b $76 ; v
                dc.b $67, $70, 0
                dc.l off_7700
                dc.l 0
                dc.l off_70
                dc.l 7, $57700000
                dcb.l 2,0
                dc.l $755610, 0
                dc.l unk_6567
                dc.l $10007771, 2, $FFFF2, $FFCE200C, $FFF2FFEE, $20C0000
                dc.l 0
                dc.b $22 ; "
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l 2, $32000000, 0
                dc.l off_20+3
                dc.b $32 ; 2
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l off_24
                dc.b $32 ; 2
                dc.l $200
                dcb.b   3,0                    ; align 4
                dc.l loc_234
                dc.b $32 ; 2
                dc.l byte_2200
                dcb.b   3,0                    ; align 4
                dc.l loc_234
                dc.l $32000232, 0
                dc.l aEua+2             ; "a! "
                dc.l $32002432, 0
                dc.l dword_2348+$1B
                dc.b $32 ; 2
                dc.b $22, $43, $22
                dc.l 0
                dc.l off_23453
a32_0:          dc.b '32!"',0
                dcb.b   3,0                    ; align 4
                dc.b $32 ; 2
                dc.b 2, $46, $44
                dc.l $32933212, $200000, $32233443, $29823321, $2300000
                dc.l $39243344, $B9893332, $13200000, $4B923443, $3B9B2542
                dc.l $22200000, $4BB34444, $34433463, $22200000, $32323443
                dc.l $22443343, $21200000, $23252342, $55344333, $21000000
                dc.l $2555235, $55634333, $21000000, $2555565, $55563982
                dc.l $10000000, $651755, $17578889, $10000000, $251155
                dc.l $11588889, $10000000, $B5586, $5588889B, 0
                dc.l $B8888
                dc.l $888889B0, 0
                dc.l byte_B871
                dc.l $88889B00, 0
                dc.l dword_AE4+$6D
                dc.b $88
                dc.b $9B, $B0, 0
                dcb.l 4,0
                dc.l dword_968+$48
                dc.l $B9000
                dc.l 0
                dc.l byte_9B19+2
                dc.l $99BBB900, 0
                dc.l $BB10B
                dc.l $99B00B00, $77, $670B0000, $BB000076, $70000755, $56000000
                dc.l $766, $57000555, $67000000, $65, $56000656, $70000000
                dc.l $65, $51000177, $10000000, $16, $61000011, 0
                dc.l 1, $10000001, $10FFF2, $FFD61D0E, 0
                dc.l off_20+3
                dcb.b   12,0                   ; align $10
                dc.b   2
                dc.b $34, $30, 0
                dcb.l 2,0
                dc.l loc_242+1
                dc.b $20
                dcb.b   3,0                    ; align 4
                dcb.l 2,0
                dc.b $22 ; "
                dc.b $43, $20, 0
dword_A960:     dcb.l 2,0               ; DATA XREF: ROM:0001EC10↓o
                                        ; ROM:0001EB50↓o
                dc.l byte_22243
                dc.l $20000000, 0
                dc.l off_20+2
                dc.b $23 ; #
                dc.b $42, $22, 0
                dc.l 0
off_A980:       dc.l off_40             ; DATA XREF: ROM:00016820↓o
dword_A984:     dc.l $2222332, $22203200, 0
                                        ; DATA XREF: ROM:0002E7C4↓o
dword_A990:     dc.l $240234, $43432234, $29000000, $92, $44233464, $32429800
                                        ; DATA XREF: ROM:00024C00↓o
                dc.l 0
                dc.l $892333, $44444339, $88000000, $8B, $33333343, $33339800
                dc.l 0
                dc.l $B23322, $34332233, $2B000000, $23, $34642332, $46433200
                dc.l 0
                dc.l $234656, $42246564, $32000000, $23, $65555445, $55563300
                dc.l 0
dword_AA00:     dc.l $236555, $55555556, $33000000, $23, $65517557, $15563200
                                        ; DATA XREF: ROM:00023300↓o
                                        ; ROM:0002DD6C↓o ...
                dc.l 0
                dc.l off_24851
                dc.l $19711588, $32000000, 3, $38888811, $88892000, 0
                dc.l dword_3924+$64
                dc.l $88888889, $B0000000, 0
                dc.b  $B
                dc.b $98, $89, $18
                dc.l $889B0000, 0
                dc.l off_B8+3
                dc.b $98
                dc.b $88, $9B, $10
                dc.l 0
                dc.l off_7700
dword_AA64:     dc.l $9B10BBBB, $1BB99B00, $755, $5709B100, $9999B01B
                dc.l $B9975700, $555550B, $100B9889, $90000075, $55700555
                dc.l $5700000B, $B999B000, $655560, $7557700, $BBBB, $66
                dc.l $56600077, $77000000, 0
dword_AAB0:     dc.l $766600, $7000     ; DATA XREF: ROM:0000456C↑o
                dcb.b 3,0
byte_AABB:      dc.b 0                  ; DATA XREF: ROM:00009300↑o
                                        ; ROM:0001DDB4↓o
                dc.l 7, $70000001, $8FFE8, $FFD60F10, 0
                dc.l loc_390
                dcb.l 3,0
                dc.l unk_3290
                dc.l 0
                dc.l $656000, 0
                dc.l $2433BB, $20000000, $6555700, 0
unk_AB00:       dc.b $33 ; 3            ; DATA XREF: ROM:0000D24C↓o
                                        ; ROM:00034E78↓o
aCR:            dc.b 'C"',$27,'r ',0
                dcb.b   1,0                    ; align 4
                dc.b   6
                dc.b $66, $71, 0
                dc.l 3, $3432222B, $77B00000, $111000, $34, $23322222
                dcb.l 2,0
                dc.l loc_340+2
                dc.b $23 ; #
                dc.b $22
                dcb.b 2,0
                dcb.l 2,0
                dc.l unk_3220
                dcb.l 3,0
                dc.l byte_30000
                dcb.l 3,0
                dc.l $320000
                dcb.l 3,0
                dc.b   2
                dc.b $22
                dcb.b 2,0
dword_AB70:     dcb.l 3,0               ; DATA XREF: ROM:00025344↓o
                dc.l $2000000
                dcb.l 3,0
                dc.l byte_30000
                dcb.l 3,0
                dc.l $320000
                dcb.l 3,0
dword_ABAC:     dc.l $200000            ; DATA XREF: ROM:off_ECDC↓o
                                        ; ROM:00016EA0↓o ...
                dcb.l 3,0
off_ABBC:       dc.l off_10008+1        ; DATA XREF: ROM:0001DDD0↓o
                                        ; ROM:0001F220↓o
                dc.l $FFF8FFE5, $150C0000
                dcb.l 2,0
                dc.l $75500000, 0
                dc.l 7, $55600000, 0
                dc.l 7, $66100000, 0
                dc.l 1, $11000000
                dcb.l 7,0
                dc.l dword_71FC+4
                dcb.l 2,0
                dc.l $77700
                dcb.l 2,0
                dc.l $227720
                dcb.l 2,0
                dc.b   2
                dcb.b 2,$22
                dc.b $20
                dcb.l 2,0
                dc.l $2222BB20, 0
                dc.l 2, $232B9890, 0
                dc.l off_20+2
                dc.l $3432BB20, 0
                dc.l loc_220+2
a432:           dc.b '432 ',0
                dcb.b   3,0                    ; align $10
                dc.l word_2222
                dc.l $33332200, 0
                dc.l byte_22222
                dc.b $33 ; 3
                dc.b $22, $20, 0
                dc.l 0
                dc.l $222233, $22000000, 0
                dc.b $22 ; "
                dc.b '"3" ',0
                dcb.b   2,0                    ; align 4
                dc.l loc_220+2
                dc.b $20
                dcb.b 2,$22
                dc.b $20
                dcb.l 2,0
                dc.l $22222000, 0
                dc.l 2, $22000000, 0
                dc.l 2, $DFFEA, $FFE71210, $AFFE7, $5020000
                dcb.l 3,0
                dc.l $760000
                dcb.l 3,0
                dc.b   7
                dc.b $66, 0, 2
                dc.b $22 ; "
                dc.b $22, $20, $2B
                dc.b $BB
                dc.b $43, $1B, $BB
                dc.b $BB
                dcb.b   3,0                    ; align $10
                dc.b $17
                dc.b $65, 0, 2
                dc.l $32222222, $122B9888, $89BB0000, $1770000, $23322221
                dc.l $12B98888, $8889B000, $110000, $2332212, $33B98558
                dc.l $88811700, 0
                dc.l $222123, $333B9865, $58867000, $2000, $2223, $33333455
                dc.l $71516000, $2222, $22222233, $34433655, $11615000
                dc.l $233, $33322233, $46433655, $62276000, $23, $44332233
                dc.l $65433656, $42327000, 2, $23433233, $34333664, $23332000
                dc.l 0
                dc.b   2
                dcb.b 2,$22
                dc.b $32
                dc.l $9BB33333, $34332000, 0
                dc.l word_2222
                dc.b $98
                dc.b $9B
                dcb.b 2,$33
                dc.l $43320000, 0
                dc.l byte_22322
                dc.b $98
                dc.b $89, $32, $34
                dc.b $33 ; 3
                dc.b $20
                dcb.b 2,0
                dc.l 0
                dc.b   2
                dc.b $22, $33, $32
                dc.l $48942443, $32B00000, 2, $23344442, $49423332, $22200000
                dc.l $222, $22222222, $44222220, $2200000, $6670, $55605671
                dc.l $67101000, $20009, $FFE4FFE6, $10100004, $FFE90404
                dc.l 2, $22200000
                dcb.l 2,0
                dc.l 3, $32222222
                dcb.l 2,0
                dc.b $22 ; "
                dc.b 2, $20, 0
                dc.b '3"""" ',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.b   2
                dcb.b 2,$22
                dc.b $20
                dc.l $3323232, $22222000, 0
                dc.l $232322, $22232223, $222222B0, 0
                dc.l word_33222
                dc.b $22 ; "
                dc.b $22, $32, $43
                dc.l $23322BBB, 0
                dc.l dword_32A4+$7E
                dc.b $22 ; "
                dcb.b 2,$22
                dc.b $33
                dc.l $33322B99, $BB000000, $2333, $32222233, $33322BB9
                dc.l $91177700, $333, $33323333, $33332279, $90077770
                dc.l $234, $43323333, $2344B276, $B0007770, $23, $44323333
                dc.l $22449276, 0
                dc.l 2, $24433344, $32349277
                dcb.l 2,0
                dc.l $2333344, $33239222
                dcb.l 2,0
                dc.l $222333, $3332B220
                dcb.l 2,0
                dc.l byte_22233
                dc.b $33 ; 3
                dc.b $23, $22, 0
                dcb.l 2,0
                dc.l word_2222
                dc.l $22290000, 0
                dc.l $7770000, $76556100, $17667710, $1771100, $20011
                dc.l $FFE8FFD2, $2010FFF8, $FFF20102, 0
                dc.l unk_2000
                dcb.l 2,0
                dc.l 2, $2000
                dcb.l 2,0
                dc.l 2, $3200
                dcb.l 2,0
                dc.b $20
                dc.l $320
                dcb.b   1,0                    ; align 2
                dc.w $4320
                dcb.l 2,0
                dc.l off_20+3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $4322
                dcb.l 2,0
                dc.b $20
                dc.l unk_2322
                dcb.b   1,0                    ; align 2
                dc.w $4332
                dcb.l 2,0
                dc.b $20
                dc.l word_2432
                dcb.b   1,0                    ; align 2
                dc.w $3432
                dc.b $20
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.b $22 ; "
                dc.l dword_2434+$F
                dc.b ' $3 ',0
                dcb.b   2,0                    ; align 4
                dc.l 0
                dc.b $23 ; #
                dc.b $20, 0, $24
aC3:            dc.b 'C #3"',0
                dcb.b   2,0                    ; align 4
                dc.l 0
                dc.b $23 ; #
                dc.b $22, 0, $23
                dc.b 'C"!#"',0
                dcb.b   2,0                    ; align 4
                dc.l 0
                dc.l $24322223, $22233211, $11200000, 0
                dc.b $23 ; #
                dc.b $43
                dcb.b 2,$22
                dc.l $23333333, $31120000, 0
                dc.b   2
aC2233332:      dc.b 'C223333"2',0
                dcb.b   1,0                    ; align 4
                dc.l 0
dword_AFFC:     dc.l $2343322, $23464333, $B9BB0000, 0
                                        ; DATA XREF: ROM:0000C090↓o
                                        ; ROM:0000EE3C↓o ...
                dc.l $244344, $4365433B, $9889B000, 0
                dc.l $234499, $B3443333, $88889B00, 0
                dc.l unk_23288
                dc.l $9B333244, $85888B00, 0
                dc.l unk_23248
                dc.l $8B332655, $58888B00, 0
                dc.l a34euc32+1         ; "4eUC32"
                dc.l $92336555, $55888B00, 0
                dc.l byte_2331+1
                dc.l $23326555, $57888900, 0
                dc.l loc_232+1
dword_B070:     dc.l $33324651, $1188890B, $110000, $23, $33333222, $6581B0BB
                dc.l $7661000, 2, $33333333, $211B0000, $6557000, 0
aC32a:          dc.b 'C"32a`',0
                dcb.b   1,0                    ; align 4
                dc.b   7
                dc.b $55, $61, 0
dword_B0AC:     dc.l 4, $22B23226, $5500B000, $757000, 2, $2B000022, $BB000
                                        ; DATA XREF: ROM:0000EE88↓o
                                        ; ROM:0000F168↓o ...
                dcb.l 3,0
                dc.l $100B0000
                dcb.l 2,0
                dc.l 1, $7000000
                dcb.l 2,0
                dc.l 6, $66700000
                dcb.l 2,0
                dc.l 5, $55600000
                dcb.l 2,0
dword_B110:     dc.l 6, $56700000       ; DATA XREF: ROM:0002ECAC↓o
                dcb.l 3,0
                dc.b $66 ; f
                dc.b $10
                dcb.b 2,0
                dc.l 0
                dc.b   1
                dc.l $200
                dc.b $11, $FF, $F0
                dc.l $FFD1200E, $FFF6FFF1, $1020020
                dcb.l 3,0
                dc.l $220000
                dcb.l 2,0
                dc.l off_20+2
                dc.l off_20
                dcb.l 2,0
                dc.l $322000, $2200000, 0
                dc.l off_40+2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $320
                dcb.l 2,0
                dc.l $432000, $23300000, 0
                dc.l off_34
                dc.l $22002420
                dcb.l 2,0
                dc.l $242200, $24220000, 0
                dc.l off_24
                dc.b $32 ; 2
                dc.b $22, $23, $32
dword_B1B4:     dcb.l 2,0               ; DATA XREF: ROM:0002E2C8↓o
                dc.b   2
a22_1:          dc.b '$2"#2 ',0
                dc.l 0
                dc.l loc_220+3
                dc.b '3"#$"',0
                dcb.b   6,0                    ; align 8
                dc.l $2333322, $22422220, 0
                dc.l dword_2224+$F
a33:            dc.b '33$)" ',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l $22333333, $3299B322, 0
                dc.l dword_2224+$F
                dc.l $4433399B, $23322000, 0
a4fc33:         dc.b '"4fC3"3" ',0
                dcb.b   2,0                    ; align 4
                dc.l dword_2224+$10
                dc.b $44 ; D
                dc.b $43, $32, $27
                dc.l $22BB2000, 0
dword_B22C:     dc.l $2334433, $32777299, $B2000000, $233, $43333265, $6B99B200
                                        ; DATA XREF: ROM:000308D8↓o
                                        ; ROM:0000CEC0↓o
                dc.l 0
                dc.b $23 ; #
                dc.b $23, $44, $43
                dc.l $33555699, $B2000000, $3BB3, $34433361, $5699B0B0
                dc.l 0
                dc.b $B9
                dc.b $22, $23, $33
                dc.b $33 ; 3
                dc.b $27, $17, $9B
                dc.l $BB0000, 2, $22332277, $77BB000B, $11000, $227, $71179BB0
                dc.l $77, 0
                dc.l $244441, $BB00B000, $1665700, 0
                dc.l byte_1100B
                dc.l asc_150+$15        ; "                           "
                dc.b $57 ; W
                dcb.b   3,0                    ; align 4
                dc.l dword_AE4+$1C
                dc.l $BB00000, $1766700, $110, 0
                dc.l $17, $71000000, $1677100, 0
                dc.l off_10000
                dc.l dword_598+$BD
                dc.b $67 ; g
                dcb.b   3,0                    ; align 4
                dcb.l 2,0
                dc.b   6
                dc.b $56, $77, 0
                dcb.l 2,0
                dc.l off_74+3
                dc.l $71000000, 0
                dc.l asc_110            ; "(C)SEGA 1993.SEP"
                dc.l dword_10010
                dc.l $FFEEFFCE, $190E0000, $22002222, $24422222, $22222200
                dc.l $2222, $33324942, $44443322, 0
                dc.l $B2334424, $98423332, $22000000, $2334, $32398892
                dc.l $23220000, 2, $3343333B, $98922220, 0
                dc.b   0
                dc.b $23 ; #
                dc.b $34 ; 4
                dc.b $44 ; D
                dc.b $66 ; f
                dc.b $33 ; 3
                dc.b $BB
                dc.b $92
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b $34 ; 4
                dc.b $46 ; F
                dc.b $66 ; f
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $33 ; 3
                dc.b $32 ; 2
                dc.b $33 ; 3
                dc.b $43 ; C
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $76 ; v
                dc.b $34 ; 4
                dc.b $65 ; e
                dc.b $56 ; V
                dc.b $33 ; 3
                dc.b $45 ; E
                dc.b $63 ; c
                dc.b $32 ; 2
                dc.b $23 ; #
                dc.b $34 ; 4
                dc.b $43 ; C
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b $67 ; g
                dc.b $66 ; f
                dc.b $15
                dc.b $56 ; V
                dc.b $33 ; 3
                dc.b $46 ; F
                dc.b $43 ; C
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b $51 ; Q
                dc.b $61 ; a
                dc.b $15
                dc.b $56 ; V
                dc.b $33 ; 3
                dc.b $44 ; D
                dc.b $33 ; 3
                dc.b $32 ; 2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $20
                dc.b   0
                dc.b $61 ; a
                dc.b $51 ; Q
aUt333:         dc.b 'uT333" ',0        ; DATA XREF: ROM:00031860↓o
                                        ; ROM:000318C4↓o
                dc.b   0
                dc.b   0
                dc.b $20
                dc.b   0
                dc.b $76 ; v
                dc.b $88
                dc.b $55 ; U
                dc.b $68 ; h
                dc.b $9B
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $21 ; !
                dc.b $22 ; "
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   7
                dc.b $11
                dc.b $88
                dc.b $88
                dc.b $55 ; U
                dc.b $89
                dc.b $B3
                dc.b $32 ; 2
                dc.b $12
                dc.b $23 ; #
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $B9
                dc.b $88
                dc.b $88
                dc.b $88
                dc.b $89
                dc.b $B2
                dc.b $11
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $33 ; 3
                dc.b $20
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $B
                dc.b $B9
                dc.b $88
                dc.b $88
                dc.b $9B
                dc.b $22 ; "
                dc.b $12
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b  $B
                dc.b $BB
                dc.b $BB
                dc.b $13
                dc.b $4B ; K
                dc.b $BB
                dc.b $21 ; !
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.l byte_BBB9
                dc.b $9B
                dc.b $9B, $B2, $10
                dcb.l 2,0
                dc.l $B977B99B, $B1200000, 0
                dc.l byte_6555+1
                dc.b $68 ; h
                dc.b $9B, $B1, $10
                dc.l 0
                dc.b  $B
                dc.b $A0
                dcb.b 2,0
                dc.b $66 ; f
                dc.b $55, $57, $BB
                dc.b $B0
                dcb.b   3,0                    ; align $10
                dc.l dword_1B8+2
                dc.b $A0
                dcb.b   1,0                    ; align 2
                dc.w $1666
                dc.l $71B00000, 0
                dc.b   1
                dc.b $1B, $B6, 0
                dc.l $111000, 0
                dc.l $11, $B6AA0000
                dcb.l 2,0
                dc.l byte_116BB
                dcb.l 3,0
dword_B45C:     dc.l $11B00000          ; DATA XREF: ROM:00014C7C↓o
                dcb.l 2,0
                dc.l byte_2000E
                dc.l $FFE4FFCB, $16100004, $FFCD0D04, 0
dword_B47C:     dc.l 2, $20000222, $22222200, $B11, 9, $22022344, $44322222
                dc.l $BA1B, $60000, $92234433, $33234423, $BAB1B, $756000
                dc.l $B2343333, $32499323, $BAA1BB, $50756000, $23333333
                dc.l $33988322, $BAA1B0, $65655002, $33333333, $33498320
                dc.l $BAB1B0, $761B6604, $64346556, $34449322, $BBA1BA0
                dc.l $1BA7506, $55465555, $44654233, $BAA1AA0, $1B1A7695
                dc.l $55655555, $63464222, $1AB1AA0, $1B1A17B5, $16516555
                dc.l $63343222, $1A1BA56, $1B1A0075, $11511555, $63333222
                dc.l $1A1A565, $1B1AB006, $11511555, $89332232, $1A156B5
                dc.l $1B18B009, $72617558, $88922988, $1B16AB6, $1B18A00B
                dc.l $81188888, $89B2989B, $1B1ABB7, $1B1AAB67, $B9888889
                dc.l $B2298B00, $1B1BB11, $1B1A5755, $444BBB1B, $222BB000
                dc.l $111100, $11156756, $3344889B, $32210000, 0
                dc.b $11
                dc.b $16, $AB, $67
                dc.l $112399B4, $32100000, 0
                dc.b $1B
                dc.b $1A, $AB, $72
                dc.l $2123BB43, $21000000, 0
                dc.b $1B
                dc.b $1A, $B1, 1
                dc.l $21232432, $10000000, 0
                dc.b $1B
                dc.b $1B, $10, 0
                dc.l $11122221
                dcb.l 2,0
                dc.l $1110000, $1111110, 0
                dc.l $22000000, $33200000, $22220000, 0
                dc.l $200
                dc.b $22 ; "
                dc.b $26, $20, 0
                dc.l $32657000, $22657057, $22556567, $6655670, $95756700
                dc.l $B6765560, $7077770, $2000E, $FFE4FFC9, $18100004
                dc.l $FFCD0904, 0
                dc.l dword_6000
                dcb.l 3,0
                dc.l $75600
                dcb.b   12,0                   ; align $10
                dc.l $75075602, $20000222, $22222200, 0
                dc.b $76 ; v
                dc.b $56, $55, 9
                dc.b $22
byte_B655:      dc.b 2, $23, $33        ; DATA XREF: ROM:00007264↑o
a32_1:          dc.b '32""',0
                dcb.b   3,0                    ; align $10
                dc.b   7
                dc.b $6B, $11, $60
                dc.l $92234444, $33234423, 0
                dc.l $BA1B50, $B2342223, $32499323, 0
                dc.l $BAB1B62, $43234432, $33988322, 0
                dc.b $BA
                dc.b $A1, $BB, $74
                dc.b $64 ; d
                dc.b $34, $65, $56
dword_B698:     dc.l $33498320, $1B000, $BAA1B006, $55365555, $43449322
                dc.l $1BA000, $BAB1B005, $55655555, $63654233, $1B1A00B
                dc.l $AA1BA005, $55555555, $63464226, $1B1A00B, $AA1AA005
                dc.l $16516555, $63343229, $1B1A001, $AB1AA005, $11511555
                dc.l $63333298, $1B1AB01, $A1BA5606, $11511555, $8933298B
                dc.l $1B18B01, $A1A56509, $72617558, $889298B0, $1B18A01
                dc.l $A156B55B, $81188999, $89B28B00, $1B1AAB1, $B16A7564
                dc.l $B9889B1B, $8B21B000, $1B1A571, $B1AB6723, $4BBBB811
                dc.l $92211000, $1115671, $B1BB1112, $34989B89, $22210000
                dc.l $1116AB6, $11111121, $234999B4, $32100000, $1B1AAB7
                dc.l $12, $1234BB43, $21000000, $1B1AB10, 1, $21233432
                dc.l $10000000, $1B1B100, 0
                dc.b $11
                dc.b $12, $22, $21
dword_B788:     dc.l 0                  ; DATA XREF: ROM:00024EF4↓o
                                        ; ROM:000251F8↓o ...
                dc.l $111000, 0
                dc.l $1111110, 0
dword_B79C:     dc.l $20060000, $32657000, $20657057, $556567, $65655670
                dc.l $76566700, $97675560, $89707770, $90000000, $30014
                dc.l $FFE8FFD4, $2010FFE8, $FFF40606, $8FFDD, $E040000
                dc.l $222, $24222220, $2000000, 0
                dc.l $222342, $39423332, $22000000, 0
                dc.l $22333332, $48942443, $32000000, 2, $22222222, $98893234
                dc.l $33200000
                dcb.l 2,$222
                dc.l $989B3333, $43320000, 0
                dc.l byte_22232
                dc.l $9BB33333, $34332000, 0
                dc.b   2
a34323_0:       dc.b '#"3432"#3 ',0
                dc.l 2, $23442233, $65433266, $42327000, $23, $34332233
                dc.l $46433655, $62276000, $222, $22222233, $34433655
                dc.b $11
byte_B871:      dc.b $61, $50, 0        ; DATA XREF: ROM:0000A894↑o
                dc.l word_2222
                dc.l loc_232+1
a334uqq:        dc.b '334UqQ`',0
dword_B884:     dc.l $760000, $2123, $333B9865, $58269000, $24450000, $23212
                dc.l $33B98888, $8811B002, $31170000, $234221, $22B98888
                dc.l $8889BB92, $10000000, $2343222, $122B9888, $89BB57B1
                dc.l 0
                dc.l $2332232, $11222BBB, $BB655672, 0
                dc.b   2
                dc.b $22, $33, $22
                dc.l $B11211B9, $BB766722, 0
                dc.b   2
                dc.b $20, $22, $2B
dword_B8EC:     dc.l $9B121B9B, $99B77222, $30000000, $20022B8, $B11221B9
                dc.l $8B112165, $77B70000, $20B8, $B1112198, $B1111276
                dc.l $5B750000, $B9, $B111298B, $111111BB, $AA570000, $BB
                dc.l $766798B0, $BA, $AB710000, $B7, $65567B00, $B, $BB110000
                dc.l $76, $55566000, 0
                dc.b $11
                dc.b $11
                dcb.b 2,0
                dc.l 6, $55660000
                dcb.l 2,0
                dc.l 7, $66670000
                dcb.l 2,0
                dc.l $B, $76700000
                dcb.l 2,0
off_B988:       dc.l off_98+1           ; DATA XREF: ROM:0000C004↓o
                dc.b $B0
                dcb.b   3,0                    ; align $10
                dcb.l 2,0
off_B998:       dc.l dword_968+$23      ; DATA XREF: ROM:0002B9C0↓o
                                        ; ROM:0000CFD4↓o ...
                dcb.l 3,0
off_B9A8:       dc.l dword_95A8+8       ; DATA XREF: ROM:0002C984↓o
dword_B9AC:     dcb.l 3,0               ; DATA XREF: ROM:0002FB08↓o
                dc.l $985B00
                dcb.l 3,0
dword_B9C8:     dc.l $98888B00          ; DATA XREF: ROM:0002B9A4↓o
                dcb.l 2,0
dword_B9D4:     dc.l 9, $85588B00, $985558, $9B000998, $8589B000, $9988889B
                                        ; DATA XREF: ROM:0002E974↓o
                dc.l $9998, $89B00000, $99999B00, 0
                dc.b $B0
                dc.l dword_AE4+$CC
                dcb.b   1,0                    ; align 2
                dc.w $70B9
                dc.l $B0007BAB, $100000B1, 0
                dc.l $B00000, $BA1000BA, $A100BB8B, $1100BAB1, $1000BB11
                dc.l $1110, $1100, $1000, 3, $13FFE8, $FFD42010, $FFF6FFF4
                dc.l $3040008, $FFDD0E04, 0
                dc.b   2
                dc.b $22, $24, $22
dword_BA50:     dc.l $22200200, 0       ; DATA XREF: ROM:00017EF0↓o
                                        ; ROM:00017F00↓o ...
                dc.l off_20+2
                dc.b $23 ; #
aB9b32_0:       dc.b 'B9B32"',0
                dcb.b 2,0
word_BA66:      dc.w 0                  ; DATA XREF: ROM:00007270↑o
                dc.l dword_2224+$F
                dc.l $33324894, $24433200, 0
                dc.l byte_22222
                dc.l $22229889, $32343320, 0
                dc.b   2
byte_BA89:      dc.b $22                ; DATA XREF: ROM:000304BC↓o
                                        ; ROM:000304C4↓o ...
                dcb.b 2,0
                dc.l $222989B, $33334332, 0
dword_BA98:     dc.l 2, $22329BB3, $33333433
                                        ; DATA XREF: ROM:0000EB14↓o
                                        ; ROM:0000EB24↓o ...
                dc.b $26 ; &
                dc.b $70
word_BAA6:      dc.w 0                  ; DATA XREF: ROM:00007224↑o
                                        ; ROM:00007234↑o
byte_BAA8:      dcb.b 2,0               ; DATA XREF: ROM:0000EB04↓o
                                        ; ROM:0000EB94↓o
unk_BAAA:       dc.b   2                ; DATA XREF: ROM:00007CE0↑o
                                        ; ROM:0000C874↓o ...
a34323W:        dc.b '#"3432"#3%W',0    ; DATA XREF: ROM:0000C894↓o
                                        ; ROM:0000D254↓o ...
                dc.l loc_220+3
aD3ec2fb2we:    dc.b 'D"3eC2fB2we',0    ; DATA XREF: ROM:0001BCD8↓o
                                        ; ROM:0001BCF8↓o
                dc.l aEub3+1            ; "Ub3\""
a33fc6ubW:      dc.b '3"3FC6Ub!',$1B,'w',0
                dcb.b   1,0                    ; align 4
                dc.b   2
                dcb.b 3,$22
                dc.l $22333443, $36551161, $B9B00000, $22220000, $2333333
                dc.l $34557151, $B8B00076, 0
                dc.b $21 ; !
byte_BAFD:      dc.b $23, $33, $3B      ; DATA XREF: ROM:0002BBC8↓o
                                        ; ROM:0002BA24↓o
unk_BB00:       dc.b $98                ; DATA XREF: ROM:000092FC↑o
                                        ; ROM:00014608↓o ...
                dc.b $65, $58, $26
dword_BB04:     dc.l $98B02445, 2, $321233B9, $88888811, $8B023117, $23
                                        ; DATA XREF: ROM:0000C68D↓o
                                        ; ROM:00010508↓o
                dc.l $422122B9
                dcb.b 2,$88
unk_BB22:       dc.b $88                ; DATA XREF: ROM:000044A0↑o
                                        ; ROM:0000D1D0↓o
byte_BB23:      dc.b $99                ; DATA XREF: ROM:00020994↓o
dword_BB24:     dc.l $8B921000, $234, $3222222B, $988889B9, $8BB10000
                dc.l $233, $2232222B, $1BBBB098, $B7720000, $222, $332221B1
                dc.l $11111B98, $B7220000, $220, $22211B9B, $111B998B
                dc.l $72223000, $200, $22111B98, $BBBB7771, $21657707
                dc.l 0
                dc.b $20
                dc.b $21, $11, $B9
                dc.b $89
                dc.b $97, $65, $57
dword_BB84:     dc.l $12765B75, 0       ; DATA XREF: ROM:00015CA1↓o
                                        ; ROM:0001608C↓o ...
                dc.l byte_2111B
dword_BB90:     dc.l $99755557, $11BBAA57
                                        ; DATA XREF: ROM:0001533C↓o
                dcb.l 2,0
dword_BBA0:     dc.l $BB765577, $BAAB71 ; DATA XREF: ROM:0000D258↓o
                                        ; ROM:0000FD44↓o ...
                dcb.l 2,0
off_BBB0:       dc.l $77770          ; DATA XREF: ROM:0002F9F4↓o
                                        ; ROM:000375B4↓o ...
                dc.l $BBB11
                dc.b 0
byte_BBB9:      dcb.b 3,0               ; DATA XREF: ROM:0000B3EC↑o
                                        ; ROM:00010550↓o ...
dword_BBBC:     dc.l 0                  ; DATA XREF: ROM:0001F200↓o
                                        ; ROM:0001F210↓o ...
                dc.l unk_99B0
                dc.l dword_1100+$11
dword_BBC8:     dcb.l 2,0               ; DATA XREF: ROM:0001DDEC↓o
                dc.l $B88B0
                dcb.l 3,0
dword_BBE0:     dc.l $B988B0            ; DATA XREF: ROM:0002E980↓o
                                        ; ROM:0002E98C↓o ...
                dcb.l 3,0
                dc.b  $B
                dc.b $98, $88, $B0
                dcb.b   12,0                   ; align $10
                dc.b  $B
                dcb.b 2,$88
                dc.b $B0
                dcb.b   12,0                   ; align $10
                dc.l $B98889B0
                dcb.l 3,0
                dc.b $B8
                dc.b $88, $8B, 0
                dcb.l 2,0
                dc.l $B, $98889B00
                dcb.l 2,0
                dc.l $B, $8888B000, 0
                dc.b $B8
                dc.b $88, $89, $B0
                dc.b $B9
                dc.b $98, $8B, 0
dword_BC50:     dc.l $BBBB000, $B000, $BB000, $70B9B000, $7BAB1000, $B10000
                dc.l $B0, $BA10, $BAA100, $BB8B1100, $BAB11000, $BB110000
                dc.l $11100000, $11000000, $10000000, $2000F, $FFEAFFD4
                dc.l $1810000A, $FFDD1404, 0
                dc.b   2
                dc.b $22, $24, $22
                dc.l $22200200, 0
                dc.l off_20+2
                dc.b $23 ; #
aB9b32_1:       dc.b 'B9B32"',0
                dc.l 0
                dc.l dword_2224+$F
                dc.l $33324894, $24433200, 0
off_BCCC:       dc.l byte_22222         ; DATA XREF: ROM:00028BF0↓o
                                        ; ROM:00029008↓o ...
                dc.l $22229889, $32343320, 0
                dc.b   2
byte_BCDD:      dc.b $22                ; DATA XREF: ROM:00029788↓o
                dcb.b 2,0
dword_BCE0:     dc.l $222989B, $33334332, $77000000, 2, $22329BB3, $33333433
                                        ; DATA XREF: ROM:0002AAA4↓o
                                        ; ROM:0002AA68↓o
                dc.l $25700000, $223, $22333433, $32222333, $26500000
                dc.l $22344, $22336543, $32664232, $76600000, $233433
                dc.l $22334643, $36556221, $77B00000, $2222222, $22333443
                dc.l $36551161, $B890000, $22220000, $2333333, $34557151
                dc.l $B897600, 0
                dc.b $21 ; !
                dc.b $23, $33, $3B
                dc.b $98
                dc.b $65, $58, $26
dword_BD58:     dc.l $B89570, 2, $321233B9, $88888811, $2B8977B, $23, $422122B9
                dc.l $8888889B, $21B8900, $234, $3222222B, $988889B0, $10B7670
                dc.l $233, $22322222, $1BBBB000, $2075567, $222, $33222222
                dc.l $22BBB667, $22675557, $220, $22200222, $2B9889BB
                dc.l $BB76557B, $200, $22000212, $2BBB9888, $99B767B8
                dc.l 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $211
                dc.b $12
                dc.b $2B
                dcb.b 2,$BB
                dc.l $B11B77BB, 0
                dc.l off_20+1
                dc.b $11
                dcb.b 3,$11
dword_BDE8:     dc.l $1BAA57BB          ; DATA XREF: ROM:0002D4B4↓o
                dcb.l 3,0
                dc.b $BA
                dc.b $AB, $71, $1B
                dcb.l 3,0
                dc.l $BBB111B
                dcb.l 3,0
                dc.l $11110B, $B00000, $BB00000, $B9B00000, $AB100000
                dc.l $B1000000, $B000, $BA1000, $BAA10000, $9B110000, $91100000
                dc.l $89000000, $88900000, $88880000, $88889000, $98888900
                dc.l $B8888890, $B9888889, $B988889, $B98890, $B9900, $40015
                dc.l $FFE8FFD5, $20100004, $FFF50402, $8FFDD, $18040008
                dc.l $FFF50604, 0
                dc.b   2
                dc.b $22, $24, $22
                dc.l $22200200, 0
                dc.l off_20+2
                dc.b $23 ; #
aB9b32_2:       dc.b 'B9B32"',0
                dc.l 0
                dc.l dword_2224+$F
dword_BEAC:     dc.l $33324894, $24433200, $6600000, $22222, $22229889
                dc.l $32343320, $65560000, $2220000, $222989B, $33334332
                dc.l $65550000, 2, $22329BB3, $33333433, $27770000, $223
                dc.l $22333433, $32222333, $26BB0000, $22344, $22336543
                dc.l $32664232, $7B9B0000, $233433, $22334643, $36556227
                dc.l $6989B000, $2222222, $22333443, $36551161, $5B98B076
                dc.l $22220000, $2333333, $34557151, $6BB8B335, 0
                dc.b $21 ; !
                dc.b $23, $33, $3B
                dc.b $98
                dc.b $65, $58, $26
                dc.l $90B98B37, 2, $321233B9, $88888811, $B0B98B00, $23
                dc.l $422122B9, $88888889, $B33B8B00, $234, $3222122B
                dc.l $988889BB, $89B8700, $233, $22322112, $2BBBBB00, $72B9760
                dc.l $222, $33220211, $22BBBB87, $72B66670, $220, $22200211
                dc.l $1B9899B9, $9966557B, $200, $22000121, $11B9888B
                dc.l $BB665577, 0
                dc.b $20
                dc.l dword_1200+$11
                dc.b $1B
                dcb.b 2,$BB
                dc.l $11775557
                dcb.l 3,0
                dc.l $BA7771
                dcb.l 3,0
                dc.l $BB9B1
dword_BFE8:     dcb.l 3,0               ; DATA XREF: ROM:0002BBC0↓o
                dc.l dword_B884+$17
dword_BFF8:     dcb.l 3,0               ; DATA XREF: ROM:0001E7A8↓o
                                        ; ROM:00060910↓o
                dc.l off_B988+3
                dcb.l 3,0
                dc.l dword_AE4+$A5
                dcb.l 3,0
                dc.l dword_AE4+$A4
                dcb.l 3,0
                dc.l dword_AE4+$A4
                dcb.l 3,0
                dc.l dword_AE4+$B4
                dcb.l 3,0
                dc.l dword_AE4+$B4
                dcb.l 3,0
                dc.l off_B8
                dcb.l 3,0
                dc.l off_B8
                dcb.l 3,0
                dc.l off_B8+1
                dc.l byte_B000B
                dc.l byte_B000B
                dc.l dword_AFFC+4
                dc.l $BB000
                dc.b $70 ; p
                dc.b $B9, $B0, 0
                dc.l $7BAB1000, $B10000, $B0, $BA10, $BAA100, $BB8B1100
                dc.l $BAB11000, $BB110000, $11100000, $11000000, $10000000
                dcb.l 2,0
                dc.b $B0
                dcb.b   3,0                    ; align 4
                dc.b $B0
                dcb.b   3,0                    ; align 4
                dc.b $9B
                dcb.b   3,0                    ; align 4
                dc.b $8B
                dcb.b   3,0                    ; align $10
                dc.b $89
                dc.b $B0
                dcb.b 2,0
dword_C0E4:     dc.l $88B00000, $889B0000, $888B0000, $8889B000
                dcb.l 2,$8888B000
                dc.l $9899B000, $B9BB0000, $BB000000, $10009, $FFF4FFE9
                dc.l $180C0000, $5555, $55550000, 0
                dc.l $555555, $55555500, 0
                dc.b $55 ; U
aUuuuuuu_1:     dc.b 'UUUUUUU',0
                dc.l aCcCc+4            ; "c>"
aUuuuuuup:      dc.b 'UUUUUUUP',0
                dc.w $55
                dc.b $55 ; U
aUuuuuuuu:      dc.b 'UUUUUUUU',0
                dc.w $55
                dc.b $55 ; U
aUuuuuuuu_0:    dc.b 'UUUUUUUU',0
                dc.w $555
                dcb.l 2,$55555555
                dc.l $55500555
                dcb.l 2,$55555555
                dc.l $55505555
                dcb.l $17,$55555555
                dc.l $55550555
                dcb.l 2,$55555555
                dc.l $55500555
                dcb.l 2,$55555555
                dc.l $55500055
                dcb.l 2,$55555555
                dc.l $55000055
                dcb.l 2,$55555555
                dc.l $55000005
                dcb.l 2,$55555555
                dc.l $50000000
                dcb.l 2,$55555555
                dc.l 0
                dc.l $555555, $55555500, 0
                dc.l dword_5540+$15
                dc.l $55550000, 1, $9FFF4, $FFE9180C, 0
                dc.b $11
                dcb.b 3,$11
                dc.l 0
                dc.l $11, $11111111, $11000000, $1111, $11111111, $11110000
                dc.l $11111, $11111111, $11111000, $111111, $11111111
                dc.l $11111100, $111111, $11111111, $11111100, $1111111
                dc.l $11111111, $11111110, $1111111, $11111111, $11111110
                dcb.l $18,$11111111
                dc.l $1111111, $11111111, $11111110, $1111111, $11111111
                dc.l $11111110, $111111, $11111111, $11111100, $111111
                dc.l $11111111, $11111100, $11111, $11111111, $11111000
                dc.l $1111, $11111111, $11110000, $11, $11111111, $11000000
                dc.l 0
                dc.b $11
                dcb.b 3,$11
                dc.l 0
                dc.l off_20010+1
                dc.l $FFF0FFE3, $1A100010, $FFEE0702
                dcb.l 2,0
                dc.l $220000
                dcb.l 2,0
                dc.b   2
                dc.b $22
                dcb.b 2,0
                dc.l $2432000, $220000, 0
                dc.b   2
                dc.b $34 ; 4
                dc.b $20
                dc.b   0
                dc.b $23 ; #
                dc.b $44 ; D
                dc.b $32 ; 2
                dc.b   0
                dc.b   2
                dc.b $42 ; B
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $9B, $32, $22
                dc.b $33 ; 3
aD32:           dc.b 'D3"$2',0
                dcb.b   5,0                    ; align $10
                dc.l $2989334, $33343432, $3B920000, 0
                dc.b   2
                dc.b $98, $82, $34
                dc.l $43333443, $39820000, 0
                dc.b   2
                dc.b $B9, $23, $22
                dc.l $34334322, $43920000, 0
                dc.b   2
                dc.b $22, $36, $63
                dc.b $23 ; #
                dc.b $44, $32, $36
                dc.b $63 ; c
                dc.b $B2
                dcb.b 2,0
                dc.l 0
                dc.l $234555, $32332355, $53220000, 0
                dc.l $234555, $61221655, $54320000, $600, $234555, $11551155
                dc.l $54320006, $7560, $233655, $71551755, $69320065, $7507560
                dc.l $129866, $68976966, $88900065, $7656550, $1B988, $88811888
                dc.l $89B00055, $765566, $1B98, $88888888, $9B000665, $76575
                dc.l $8889B21B, $9891889B, $B9888575, $655676, $BBBBB121
                dc.l $BB98BBB2, $BBBBB676, $777717, $7772B, $99BB99B2
                dc.l $76000717, 0
                dc.l $75172B, $B9889BB2, $756B0000, 0
                dc.b  $B
                dc.b $66, $71, $12
                dc.l $BBBBBB21, $167BB000, 0
                dc.l $BAB77710, $BBBB017, $77BBBB00, $B, $ABBB7100, 1
                dc.l $1BBBBBB0, $BA, $BBBB1000, 0
                dc.l $1BBBBB1, $1B, $BBB10000, 0
                dc.l byte_11111
                dc.l $1B, $BB100000
                dcb.l 2,0
                dc.l 1, $11000000
                dcb.l 2,0
                dc.b $70 ; p
                dcb.b   1,0                    ; align 2
aPwegvpg_0:     dc.b 'pWegVpg',0
                dc.b $55 ; U
                dc.b $60
                dc.l $77700002, $16FFEE, $FFE41910, $EFFE4, $11060000
                dc.l 0
                dc.l 2, $22222222
                dcb.l 2,0
                dc.l loc_220+2
                dc.l $22333333, $22020000, 0
                dc.l unk_22324
aC4dc:          dc.b 'C#4DC"',0         ; DATA XREF: ROM:00014638↓o
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l $233323, $99423332, $34330000, 0
                dc.b   2
                dcb.b 2,$22
                dc.b $23
                dc.l $88933333, $33430000, 0
                dc.l off_20+3
                dc.b $89
                dc.b $9B
                dcb.b 2,$33
                dc.b $33 ; 3
                dc.b $34
                dcb.b 2,0
                dc.l 0
                dc.l word_2222+1
                dc.l $94333336, $64230000, 0
                dc.l $223332, $33433336, $56420000, 0
                dc.l $2332222, $36543336, $55620000, 0
                dc.b $23 ; #
                dc.b $22, $65, $12
dword_C5C4:     dc.l $34643336, $55110000, 2, $22276512, $33443334, $55710000
                dc.l 0
                dc.l $75076511, $66333B98, $65580000, 0
                dc.b $76 ; v
                dc.b $56, $65, $66
dword_C5F4:     dc.l $5533B985, $58880000, $22, $27655555, $57B2B988, $88880000
                dc.l $BAA00000, $22765655, $789BBB98, $88890006, $AAA60000
                dc.l $6555667, $88899B1B, $BBBB0005, $6AB65633, $37777119
                dc.l $88889B00, $B6, $56B65522, $22222BB9, $9999B000, $BAA
                dc.l $7767667A, $A76622BB, $BBBB0000, $BAA, $B771777A
                dc.l $BB77022B, $BBB00000, $BAB, $BB1000BB, $BB100000
                dc.l 0
                dc.l byte_BB9+2
                dc.b $B1
                dc.l off_BBB0+1
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l byte_BB9+2
                dc.b $10
                dc.l dword_BB04+$C
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l dword_AE4+$CD
                dc.l $11
                dcb.l 2,0
                dc.l asc_110            ; "(C)SEGA 1993.SEP"
                dcb.l 3,0
                dc.l unk_2000
                dcb.b   4,0                    ; align $10
                dc.b $20
                dcb.b   3,0                    ; align 4
                dc.l dword_8FF4+$C
                dc.l 0
                dc.b $20
                dcb.b   3,0                    ; align $10
                dc.l dword_3170+$90
                dcb.b   4,0                    ; align 8
                dc.b $33 ; 3
                dc.b $20
                dcb.b 2,0
                dc.l dword_32A4+$7C
                dc.l 0
                dc.b $32 ; 2
                dc.b $70
                dcb.b 2,0
                dc.l dword_26CC+$94
                dcb.b   4,0                    ; align $10
                dc.b $61 ; a
                dc.b $50
                dcb.b 2,0
                dc.l unk_5160
                dc.b $65 ; e
                dc.b $70
                dcb.b 2,0
                dc.l $86706570, $57008110, $55656700, $89B66556, $7000BB97
                dc.l $75670000, $11167655, $60000007, $17777000, $20012
                dc.l $FFF0FFE4, $19100010, $FFEE0706
                dcb.l 2,0
                dc.l $222200
                dcb.l 3,0
a33_0:          dc.b '"33"',0
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l loc_220+2
a4dd3:          dc.b '4DD3"',0
                dc.b   2
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l byte_22333
a333d3:         dc.b '333D3 "',0
                dc.l 0
                dc.l $222222, $22222233, $44324900
                dcb.l 2,0
                dc.b   2
                dcb.b 3,$22
                dc.l $4344B800, 0
                dc.l 2, $23222234, $333B9900, 0
                dc.l loc_224
a224dd3c:       dc.b '224DD3C ',0
                dcb.b   3,0                    ; align 4
                dc.l aEua+2             ; "a! "
                dc.b $24 ; $
aC34t2:         dc.b '#C"34T2',0
                dcb.b   3,0                    ; align 4
                dc.l byte_22222
aC334d2:        dc.b 'C#"334d2',0
                dcb.b   3,0                    ; align 4
                dc.l $75223
                dc.b $32 ; 2
a333432:        dc.b '"333432',0
                dcb.b   3,0                    ; align 4
                dc.l $75075222, $BAB22333, $33333332, 0
                dc.b $76 ; v
                dc.b $56, $22, $2B
                dc.b $AA
                dc.b $AB, $22, $23
a333_2:         dc.b '333 ',0
                dcb.b   1,0                    ; align 2
                dc.b $BA
                dc.b $A0
                dc.l $762222B, $AAAB4332, $333332B0, $BABA1, $7227BA, $AAB14433
                dc.l $2222B988, $BAABB1, $65267BA, $AAB13343, $22229BBB
                dc.l $BAABB1, $65333BAA, $AAB54432, $2229B000, $BAAA6B1
                dc.l $7622BAAA, $AB166222, $229B0000, $BAAA771, $7700BAAA
                dc.l $AB177222, $BBB00000, $BAAAB17, $7000BAAA, $AB170000
                dc.l 0
                dc.b  $B
                dc.b $AA, $AB, $10
                dc.l unk_BAAA
                dc.l $A1000000, 0
                dc.b  $B
                dc.b $AA, $A1, 0
                dc.l unk_BAAA
                dc.b $B1
                dcb.b   7,0                    ; align $10
                dc.b  $B
                dc.b $AA, $B1, 0
                dc.l a34323W            ; "#\"3432\"#3%W"
                dc.b $10
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l $BA1000, $BAB1
                dcb.l 2,0
                dc.l $B1000
                dc.l asc_110            ; "(C)SEGA 1993.SEP"
                dcb.l 2,0
                dc.l dword_598+$BF
                dcb.b   4,0                    ; align 8
                dc.b   6
                dc.b $57, 5, $70
                dc.l $560656, $56700065, $66556700, $88887756, $7000BBBB
                dc.l $67655600, $7177, $77000002, $18FFEA, $FFE21F10, $AFFE2
                dc.l $1A060000, 5, $56000000, 0
                dc.l $650000, 5, $55600000, $65000, $6550000, 0
                dc.b $65 ; e
                dc.b $50
                dcb.b 2,0
                dc.l $56000
                dc.b   5
                dc.b $56
                dcb.b 2,0
                dc.l 0
                dc.l $60000
                dc.l $60000
                dc.b $60 ; `
                dcb.b   3,0                    ; align 4
                dcb.l 3,0
                dc.l off_64+1
                dc.b $56 ; V
                dc.b 2
                dcb.b 2,$22
aB_1:           dc.b '""""B""',0
                dc.l $2000556, $70000223, $33333423, $94233322, $2B000556
                dc.l 2, $23444324, $89424433, $29000000, 0
                dc.b   2
                dc.b $23, $32, $29
                dc.l $88932344, $32000000, 0
                dc.l byte_22229
                dc.b $89
                dc.b $B3
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $43 ; C
                dc.b $20
                dc.b   0
                dc.b $65 ; e
                dc.b $60 ; `
                dc.b   2
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $29 ; )
                dc.b $BB
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $44 ; D
                dc.b $24 ; $
                dc.b $32 ; 2
                dc.b   0
                dc.b $56 ; V
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $23 ; #
                dc.b $36 ; 6
                dc.b $54 ; T
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $34 ; 4
                dc.b $42 ; B
                dc.b $43 ; C
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $62 ; b
                dc.b $22 ; "
                dc.b $34 ; 4
                dc.b $42 ; B
                dc.b $23 ; #
                dc.b $34 ; 4
                dc.b $64 ; d
                dc.b $33 ; 3
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $32 ; 2
                dc.b $32 ; 2
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   7
                dc.b $56 ; V
                dc.b   0
                dc.b $22 ; "
                dc.b $32 ; 2
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $44 ; D
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $31 ; 1
                dc.b $23 ; #
                dc.b $23 ; #
                dc.b   0
                dc.b   0
                dc.b $75 ; u
                dc.b   7
                dc.b $56 ; V
                dc.b   0
                dc.b   0
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $44 ; D
                dc.b $33 ; 3
                dc.b $32 ; 2
                dc.b $11
                dc.b $12
                dc.b $11
                dc.b   0
                dc.b   0
                dc.b $76 ; v
                dc.b $56 ; V
                dc.b $55 ; U
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $43 ; C
                dc.b $33 ; 3
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b   0
                dc.b   0
                dc.b   7
                dc.b $65 ; e
                dc.b $56 ; V
                dc.b $62 ; b
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $12
                dc.b $33 ; 3
                dc.b $33 ; 3
                dc.b $B9
                dc.b $86
                dc.b $55 ; U
                dc.b $88
                dc.b $26 ; &
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $76 ; v
                dc.b $57 ; W
                dc.b $58 ; X
                dc.b $88
                dc.b $9B
                dc.b $21 ; !
                dc.b $23 ; #
                dc.b $3B ; ;
                dc.b $98
                dc.b $88
                dc.b $88
                dc.b $89
                dc.b $11
                dc.b   0
                dc.b   0
                dc.b   6
                dc.b $55 ; U
                dc.b $67 ; g
                dc.b $6B ; k
                dc.b $BB
                dc.b $BB
                dc.b $2B ; +
                dc.b $12
                dc.b $2B ; +
                dc.b $98
                dc.b $88
                dc.b $88
                dc.b $88
                dc.b $9B
                dc.b   0
                dc.b   0
                dc.b   7
                dc.b $77 ; w
                dc.b $71 ; q
                dc.b $72 ; r
                dc.b $21 ; !
                dc.b $22 ; "
                dc.b $B8
                dc.b $9B
                dc.b $BB
                dc.b $B9
                dc.b $88
                dc.b $91
                dc.b $9B
                dc.b $B7
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $70 ; p
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $34 ; 4
                dc.b $B9
                dc.b $89
                dc.b $B2
                dc.b $1B
                dc.b $BB
                dc.b $98
                dc.b $B0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   6
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b $4B ; K
                dc.b $BB
                dc.b $23 ; #
                dc.b $10
unk_CA56:       dc.b   0                ; DATA XREF: ROM:0001DFAC↓o
                dc.b $BB
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   6
                dc.b $67 ; g
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   2
                dc.b $34 ; 4
                dc.b $11
                dc.b $12
                dc.b $30 ; 0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $55 ; U
                dc.b $60 ; `
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $23 ; #
                dc.b   0
                dc.b   1
                dc.b $23 ; #
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $55 ; U
                dc.b $70 ; p
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $67 ; g
                dc.b $23 ; #
                dc.b   0
                dc.b   1
                dc.b $23 ; #
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b $66 ; f
                dc.b   0
                dc.b   0
                dc.b   0
                dc.b   0
dword_CA90:     dc.l $556670, $77567000 ; DATA XREF: ROM:000200B8↓o
                dcb.l 2,0
                dc.b   6
aEuVu:          dc.b 'eU`vU`',0
                dcb.b   8,0                    ; align $10
                dc.l $1BB7771, $1BBB7000
                dcb.l 2,0
                dc.b $1A
                dc.b $A7, $56, $AA
                dc.b $B1
                dc.b $17, $9B, 0
                dc.l 0
                dc.l 1, $BBA66AA8, $8AB1BAAB, $B0000000, 1
                dcb.l 2,$11111111
                dc.l $10005000, 0
                dc.b $50 ; P
                dcb.b   3,0                    ; align 4
                dcb.l 5,0
                dc.l off_64+1
                dc.b $56 ; V
                dcb.b   3,0                    ; align $10
                dc.l $76550
                dcb.b   4,0                    ; align 8
                dc.l $65500000
                dcb.l 3,0
                dc.l $65600
                dc.l $20000000, $65002600, 0
                dc.l $25700000, $2570, $57000000, $25656700, $B556, $70000000
                dc.l $B5670000, $7655, $60000000, $17777000, 0
                dc.b   7
                dcb.b   3,0                    ; align 4
                dc.l off_60
                dc.l 0
                dc.l $766000, 6, $55000000, $75500, 0
                dc.b $66 ; f
                dc.l $200
                dc.b $18, $FF, $E8
                dc.l $FFE12010, $8FFE3, $1D080000
                dcb.l 3,0
                dc.b $60 ; `
                dcb.b   3,0                    ; align 4
                dcb.l 2,0
                dc.l 6, $60000000, $7556, $60000000, 6, 0
                dc.l unk_6560
                dc.b   6
                dcb.b   3,0                    ; align $10
                dcb.l 2,0
                dc.l dword_7580+$80
                dcb.l 8,0
                dc.l $2222342, $22222222
                dcb.l 2,0
dword_CC0C:     dc.l $2229B3, $42344433, $22000006, 0
                                        ; DATA XREF: ROM:0001B784↓o
                dc.l off_22989
                dc.b $34 ; 4
a4d2:           dc.b '#4D2#',0
                dc.b '`',0
                dcb.b   3,0                    ; align 4
                dc.l dword_2984+4
                dc.l $23334343, $43330560, 0
                dc.l dword_AE4+$AE
                dc.l $33333333, $33330660, 0
dword_CC4C:     dc.l $222223, $33333233, $33330000, 0
                                        ; DATA XREF: ROM:00035794↓o
                                        ; ROM:000357D8↓o ...
                dc.l byte_22233
                dc.b $36 ; 6
aTcDc:          dc.b 'TC#DC',0          ; DATA XREF: ROM:00035CB8↓o
                dcb.b   1,0                    ; align 4
                dc.l off_60
                dc.l dword_2224+$10
a2dB:           dc.b '"2D$B"',0
                dcb.b   1,0                    ; align 4
                dc.b $60 ; `
                dcb.b   1,0                    ; align 2
                dc.b   7
                dc.b $56
                dc.l loc_232+1
dword_CC80:     dc.l $33442313, $23330006, $750756, $233, $33211111, $11230750
                dc.l $765655, $222223, $33333212, $33330660, $76556, $6002212B
                dc.l $86558976, $96580770, $7657, $58889B1B, $98888811
                dc.l $88880000, $65567, $6BBBBB21, $B9888888, $88890000
                dc.l $77771, $702222B8, $91B98918, $89BB0000, 0
                dc.l byte_224B9
                dc.b $89
                dc.b $1B, $B9, $8B
                dc.b $BB
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l dword_2348+3
                dc.b $BB
                dc.b $23, $1B, $B0
                dcb.l 2,0
                dc.l loc_234
                dc.b $11
                dc.b $12, $30, 0
                dcb.l 2,0
                dc.l off_20+3
                dc.l dword_12300
                dcb.l 2,0
                dc.l off_6723
                dc.l dword_12300
                dc.l 7, 0
                dc.l word_5566
                dc.b $70 ; p
                dc.b $77, $56, $70
                dc.l 6, 0
                dc.l $66555
                dc.b $60 ; `
                dc.b $76, $55, $60
                dc.l off_54+3
                dc.l 0
                dc.l byte_1BB77
                dc.l $711BBB70, $66, 0
                dc.l $1AA756, $AAB1179B, $77, 0
                dc.l $1BBA66A, $A88AB1BA, $ABB00000, 0
                dc.b   1
                dcb.b 3,$11
                dc.l $11111111, $11100006, $65570000, $60, $6560000, 0
                dc.l $670000
                dcb.l 2,0
                dc.l off_420
dword_CDB8:     dc.l 0                  ; DATA XREF: ROM:00025504↓o
                                        ; ROM:000257CC↓o ...
                dc.l dword_4320
                dc.l 0
                dc.l dword_B8EC+$34
                dc.l 0
                dc.b $60 ; `
                dcb.b   1,0                    ; align 2
                dc.b $98
                dc.b $20
                dc.l 0
                dc.l $6003920, 0
dword_CDDC:     dc.l $6503B20, 0        ; DATA XREF: ROM:00020D34↓o
                dc.l $6603200, 0
                dc.l dword_2348+$2E
                dc.l 0
                dc.l dword_32A4+$81
                dc.l $70000006, $3325, $70570000, $60003325, $65670000
                dc.l $5708B75, $56700000, $6609B65, $67000000, $770B676
                dc.l $55600000, $717, $77700000
                dcb.l $C,0
                dc.b $70 ; p
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.b $60 ; `
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l $75000000, 0
                dc.b $66 ; f
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l $77000002, $12FFE8, $FFE11A10, $8FFF1, $F040000, $2000
                dc.l $2222222, $22200000, 0
                dc.l word_2202
a3322:          dc.b '#332$2"',0
                dc.l 0
                dc.l dword_9220+3
                dc.b $44 ; D
aD3C33:         dc.b 'D3#C33"',0
                dcb.b   3,0                    ; align $10
                dc.l dword_B22C+8
                dc.b $22 ; "
                dc.b $23, $32, $49
                dc.l $92222222, $22000000, $24323, $44323398, $83200000
                dc.l 0
                dc.l aA0FED             ; "(A0:(F(E(D "
                dc.b $65 ; e
                dc.b $56, $33, $49
                dc.b $82
                dc.b $32, $20, 0
                dc.l 0
                dc.l $365536, $55554444, $92343220, 0
                dc.l $355565, $55556465, $43234432, $20000000, $355555
                dc.l $55556346, $43233343, $32200000, $351651, $65556334
                dc.l $33222222, $22220000, $351151, $15556333, $32200000
                dc.l 0
                dc.l $61151
                dc.b $15
                dc.b $55, $89, $33
                dc.b '""" ',0
                dcb.b   1,0                    ; align 2
                dc.b   7
                dc.b $65
                dc.l $60087281, $75588892, $21244322, $22200657, $560B1198
                dc.l $888889B2, $12333442, $20000765, $6577B988, $8889B132
                dc.l $22222220, $75, $55757BBB, $BBBB3443, $22222000, $76
                dc.l $55658888, $89B23344, $32233200, $B0007, $5676BBBB
                dc.l $BB222233, $43222220, $BA0000, $77070000, $B98B23
                dc.l $33322000, $55A0000, 0
off_CFC4:       dc.l $B989B         ; DATA XREF: ROM:00035D44↓o
a32V:           dc.b '#32"&V',0         ; DATA XREF: ROM:000356F0↓o
                                        ; ROM:00035700↓o ...
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l off_B998+1
                dc.b $B2
a337g:          dc.b '"337g',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l byte_BB9+2
                dc.b $11
                dcb.b 3,$11
dword_CFEC:     dc.l $17770000          ; DATA XREF: ROM:00035710↓o
                                        ; ROM:00035720↓o ...
                dcb.l 2,0
                dc.l asc_110+1          ; "C)SEGA 1993.SEP"
dword_CFFC:     dc.l $11110000          ; DATA XREF: ROM:00035D24↓o
                                        ; ROM:00035D64↓o ...
                dcb.l 3,0
                dc.b $17
                dc.b $67
                dcb.b 2,0
                dcb.l 3,0
                dc.l $7710000
                dcb.l 3,0
                dc.l unk_1B000
                dc.l dword_A600
                dc.l dword_A55C+4
                dc.l dword_B47C+$DF
                dc.l dword_B47C+$DE
                dc.l $B000B657, $AB00B76B, $AAB011BB, $BAABB611, $BBA176BB
                dc.l $1BB117BA, $11B101BB, $1011001B, $1000001B, $10000001
                dc.l $10000002, $12FFEA, $FFE11D10, $AFFF3, $C040000, $20000
                dc.l $22222222, $22000000, 0
                dc.l word_22022
a333C:          dc.b '333"C" ',0
                dc.l 0
                dc.l $92234
                dc.b $44 ; D
aC24332:        dc.b 'C24332 ',0
                dcb.b   3,0                    ; align 4
                dc.l word_B2342
                dc.l $22332499, $22222222, $20000000, $234234, $43233988
                dc.l $32000000, 0
                dc.l $342346, $55633498, $23220000, 0
                dc.b   3
aEutdiC:        dc.b '##eUTDI#C"',0     ; DATA XREF: ROM:00036E88↓o
                dc.l 0
                dc.l $3722655, $55564654, $32344322, 0
                dc.b   3
aWUuv4d2343:    dc.b 'W%UUV4d2343"',0
                dcb.b   2,0                    ; align 4
                dc.b   3
                dc.b $61, $15, $16
aUv3c2:         dc.b 'UV3C2"""" ',0
                dcb.b   1,0                    ; align 4
                dc.l $3771511, $55563333, $22000000, 0
                dc.l $987511, $55589332, $22222200, $7656, $B26817, $55888922
                dc.l $12443222, $22006575, $60B11988, $88889B21, $23334422
                dc.l $7656, $577B9888, $889B1322, $22222200, $755, $5757BBBB
                dc.l $BBB34432, $22220000, $BB000765, $56588888, $9B233432
                dc.l $2333200B, $AA600075, $676BBBBB, $B2223343, $22222255
                dc.l $AA560007, $70700000, $B989333, $22000265, $6B550000
                dc.l 0
                dc.l $B889B3, $33222376, $7B550000, 0
                dc.l $B99B2
a32wE:          dc.b '#32w{e',0
                dcb.b   1,0                    ; align 4
                dc.l 0
                dc.l unk_BB22
                dc.b $22 ; "
                dc.b $22, $21, $11
                dc.l $1B760000
                dcb.l 2,0
                dc.l word_11176
                dc.l $711B0000
                dcb.l 2,0
                dc.l off_74+3
                dc.b $1B
                dc.b $61
                dcb.b 2,0
                dcb.l 3,0
                dc.l $176B0000
                dcb.l 3,0
                dc.b   1
                dc.b $7B
                dcb.b 2,0
                dcb.l 3,0
                dc.l $1B0000
                dcb.l 3,0
                dc.l off_10000
                dcb.l 3,0
                dc.l unk_1B000
                dc.l unk_AB00
                dc.l off_7AB0
                dc.l a34323W            ; "#\"3432\"#3%W"
                dc.l dword_BBA0+$A
                dc.l $B0001BBA, $1000B1BB, $1000A11B, $1000B101, $1000B100
                dc.l $B100, $1100, 1, $9FFF6, $FFE9180C, 0
                dc.l dword_7768+$F
                dc.b $70 ; p
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l $76555
                dc.b $67 ; g
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l $765555, $57000000, 0
                dc.l $755555, $67000000, 0
aWvugw:         dc.b 'wvUgw',0
                dcb.b   2,0                    ; align $10
dword_D2C0:     dc.l 7, $65557677, $71000000, $76, $55556177, $17770000
                dc.l $765, $55555611, $76567000, $7655, $55655617, $65555700
                dc.l $76555, $55576776, $55567700, $765555, $65567765
                dc.l $55671700, $7655555, $57667176, $55717700, $7555665
                dc.l $56777711, $11765700, $7556775, $55777177, $77556700
                dc.l $7551155, $55771765, $55677100, $7557165, $56717675
                dc.l $55711000, $7655671, $11655516, $671B2202, $765556
                dc.l $66555514, $711B2311, $176555, $55555617, $101B2421
                dc.l $17655, $55556711, $10192432, $1176, $56711777, $10182643
                dc.l $111, $11176577, $10182644, $165, $55555671, $182444
                dc.l $176, $55566710, $182444, $10010, $FFF0FFE4, $1D100000
                dc.l 0
                dc.l $77700
                dcb.l 3,0
                dc.l $765670
                dcb.l 3,0
                dc.l $155567
                dcb.l 2,0
                dc.l off_7700
                dc.l $165557
                dcb.l 2,0
                dc.l $76670
                dc.l $175556, $70000000, 0
                dc.l $765567, $16555, $70000000, 0
                dc.l $165556, $17555, $70000000, 0
                dc.l $176555, $67001655, $67000000, 0
                dc.l byte_17655
                dc.l $56701655, $57000007, $77000000, $1765, $55671755
                dc.l $56700076, $56700007, $77770176, $55561755, $55700075
                dc.l $55700076, $55567017, $65556155, $55700765, $55100076
                dc.l $55555771, $76555555, $55670755, $55100001, $76555567
                dc.l $17655555, $55567655, $56100000, $11655556, $71755555
                dc.l $55567555, $51000000, $165555, $55555555, $55556555
                dc.l $71000000, $17655, $55555655, $55555556, $10000000
                dc.l $1765, $55555665, $55555567, $10000007, $77777175
                dc.l $55555556, $55555671, $76
                dcb.l 2,$55555555
                dc.l $65556710, $75
                dcb.l 2,$55555555
                dc.l $75567100, $76, $66666555, $55555555, $16611B22, $2000001
                dc.l $11111765, $55555555, $14711B23, $11000000, $1765
                dc.l $55555556, $17101B24, $21000000
                dc.l $176
                dc.b $55 ; U
                dcb.b 2,$55
                dc.b $67
                dc.l $11101924, $32000000, $11, $76567117, $77101826, $43000000
                dc.l 1, $11111765, $77101826, $44000000, 1, $65555556
                dc.l $71001824, $44000000, 1, $76555667, $10001824, $44000001
                dc.l $9FFF4, $FFE9180C, $23443333, $33334443, $3333431B
                dc.l $52443322, $33444444, $43333219, $61333233, $34443333
                dc.l $333331BB, $11332344, $64433222, $233331BB, $11323466
                dc.l $43322222, $22333211, $17323464, $32222333, $33233222
                dc.l $76223442, $22234433, $33333221, $55222322, $22344643
                dc.l $33333221, $58821211, $11111122, $22332221, $8889B111
                dc.l $11122233, $33332221, $88889998, $55558889, $B3222212
                dc.l $19888888, $88888858, $9B222212, $51988888, $88888555
                dc.l $89122122, $71988888, $88889BBB, $59B21112, $11988888
                dc.l $8889B119, $59B21011, $1B888888, $889B1718, $89B10001
                dc.l $98888888, $88B15718, $89121011, $99988888, $89B75198
                dc.l $9B122112, $99999888, $9B167199, $B1122122, $99999999
                dc.l $B17719B1, $11221221, $1BBBBBB1, $111BB11B, $77112110
                dc.l $B111111B, $BBB111B6, $56711000, $9BBB1111, $1111B765
                dc.l $55610000, $999B2111, $111B7655, $5559B000, $10010
                dc.l $FFF2FFDF, $1A0E0000, $222, $22222220, 0
                dc.l 2, $22333333, $33222000, 0
                dc.l $223334, $44444333, $22000000, $223, $34444664, $44433220
                dc.l 0
a3ddevdd3:      dc.b '"3DDeVDD3"',0
                dc.l loc_220+3
a4d4uucdc2:     dc.b '4D4UUCDC2 ',0
                dc.l dword_23344
aCcev44d3:      dc.b 'CCeV44D3 ',0
                dc.l $233444, $34344664, $43434443, $32000223, $34433333
                dc.l $44443333, $34433220, $2234433, $33333333, $33333344
                dc.l $32200223, $43333333, $33333333, $33343220, $2234333
                dc.l $33333333, $33333334, $32200223, $43333333, $33333333
                dc.l $33343220, $2233333
                dcb.l 2,$33333333
                dc.l $32200222
                dcb.l 2,$33333333
                dc.l $33332220, $2223333
                dcb.l 2,$33333333
                dc.l $22200222, $23333333, $33333333, $33322220, $222233
                dc.l $33333333, $33333322, $22000022, $22233333, $33333333
                dc.l $32222200, $22222, $33233333, $32332222, $20000002
                dc.l $22222232, $32232322, $22222000, $2222
                dcb.l 2,$22222222
                dc.l 0
                dc.b   2
                dc.b '"""""""" ',0
                dcb.b   1,0                    ; align 4
                dc.l off_20+2
                dc.b $22 ; "
                dc.b '#""2""',0
                dc.l 0
                dc.l word_2222
a4c:            dc.b '4C""',0
                dcb.b   3,0                    ; align $10
                dc.l 0
                dc.l $222222, $22000000, 1, $10FFF0, $FFDD1E10, 0
                dc.l word_2222
                dc.b $22 ; "
                dc.b $22
                dcb.b 2,0
                dcb.l 2,0
                dc.l $222333, $33322200
                dcb.l 2,0
                dc.b $22 ; "
a34c32:         dc.b '#34C32"',0
                dcb.b   3,0                    ; align 4
                dc.l 2, $23334444, $44443332, $20000000, $22, $33444446
                dc.l $64444433, $22000000, $223, $34444465, $56444443
                dc.l $32200000, $2233, $44444455, $55444444, $33220000
                dc.l unk_22334
aD44uuccdc2:    dc.b 'D44UUCCDC2 ',0
                dc.l dword_23344
aCcdevd44d3:    dc.b 'CCDeVD44D3 ',0
                dc.l $223344, $33333446, $64433333, $44332200, $233443
                dc.l $33334344, $44343333, $34433200, $2233433, $33333434
                dc.l $43433333, $33433220, $2234433
                dcb.l 2,$33333333
                dc.l $33443220, $2234333
                dcb.l 2,$33333333
                dc.l $33343220, $2234333
                dcb.l 2,$33333333
                dc.l $33343220, $2233333
                dcb.l 2,$33333333
                dc.l $33333220, $2233333
                dcb.l 2,$33333333
                dc.l $33333220, $2233333
                dcb.l 2,$33333333
                dc.l $33333220, $2223333
                dcb.l 2,$33333333
                dc.l $33332220, $223333
                dcb.l 2,$33333333
                dc.l $33332200, $222333
                dcb.l 2,$33333333
                dc.l $33322200, $222233
                dcb.l 2,$33333333
                dc.l $33222200, $22222
                dcb.l 2,$33333333
                dc.l $22222000, $2222, $22323333, $33332322, $22220000
                dc.l $2222, $22232323, $32323222, $22220000, $222, $22222232
                dc.l $23222222, $22200000, $22
                dcb.l 2,$22222222
                dc.l $22000000, 0
                dc.b $22 ; "
a22_2:          dc.b '#2""#2"',0
                dcb.b   3,0                    ; align 4
                dc.l 0
                dc.l $2222346, $64322220
                dcb.l 2,0
                dc.l word_2222
                dc.l $22220000, 0
                dc.l dword_10010
                dc.l $FFF0FFDC, $20100000, 2, $22222222, $20000000, 0
                dc.l loc_220+2
a332_1:         dc.b '#332" ',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l dword_2224+$10
                dc.b $44 ; D
aDddc:          dc.b 'DDDC"',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l $223444, $44444444, $44432200, 0
                dc.b   2
aDddfdddd2:     dc.b '#DDDFdDDD2 ',0
                dcb.b   3,0                    ; align 4
a4dddevdddc:    dc.b '"4DDDeVDDDC"',0
                dc.l loc_220+3
aDdd6uucddd2:   dc.b 'DDD6UUcDDD2 ',0
                dc.l dword_23444
aD4fuudcddc:    dc.b 'D4FUUdCDDC ',0
                dc.w $22
                dc.b $34 ; 4
aDcdfuudd4dc:   dc.b 'DCDFUUdD4DC"',0
                dc.b   2
                dc.b $23
                dc.b $44 ; D
                dc.b $44
                dcb.b 2,$34
                dc.b $44 ; D
                dc.b $65, $56, $44
                dc.l $43434444, $32200223, $44434343, $43466434, $34343444
                dc.l $32202234, $44333333, $34344343, $33333344, $43222234
                dc.l $43333333, $43433434, $33333334, $43222234, $33333333
                dc.l $33344333, $33333333, $43222234, $43333333, $33333333
                dc.l $33333334, $43222234
                dcb.l 3,$33333333
                dc.l $43222234
                dcb.l 3,$33333333
                dc.l $43222233
                dcb.l 3,$33333333
                dc.l $33222233
                dcb.l 3,$33333333
                dc.l $33222223
                dcb.l 3,$33333333
                dc.l $32222223
                dcb.l 3,$33333333
                dc.l $32220222
                dcb.l 3,$33333333
                dc.l $22200222, $23233333, $33333333, $33333232, $22200022
                dc.l $22323233, $33333333, $33232322, $22000002, $22222323
                dc.l $23333332, $32322222, $20000002, $22222232, $32322323
                dc.l $23222222, $20000000
                dcb.l 3,$22222222
                dc.l 0
                dc.b   2
                dc.b '"""""""""" ',0
                dcb.b   3,0                    ; align 4
                dc.l $222232, $22222222, $23222200, 0
                dc.l word_2222+1
a22_3:          dc.b '2""#2"',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l loc_220+2
                dc.b $23 ; #
aFd2:           dc.b 'Fd2" ',0
                dcb.b   1,0                    ; align $10
dword_DC00:     dc.l 0                  ; DATA XREF: ROM:0002BFFC↓o
                dc.l 2, $22222222, $20000000, 4, $19FFEC, $FFD92010, $FFF0FFF9
                dc.l $60E000C, $FFDE1B04, $CFFF9, $2020000, 0
                dc.l word_2222
                dc.b $22 ; "
                dc.b $22
                dcb.b 2,0
                dcb.l 2,0
                dc.b   2
                dc.b '"""""" ',0
                dcb.b   3,0                    ; align $10
dword_DC50:     dc.l 2, $22233333, $33333222, $20000000, $222, $33334444
                dc.l $44443333, $22200000, $2233, $34444444, $44444443
                dc.l $33220000, $22334
                dcb.l 2,$44444444
                dc.l $43320000, $223344, $44444446, $64444444, $44330000
                dc.l $2233444, $44444465, $56444444, $44430000, $22334444
                dc.l $44444655, $55644444, $44440002, $23344444, $34444555
                dc.l $55544443, $44440002, $23344443, $43444555, $55544434
                dc.l $34440022, $33444434, $34444655, $55644443, $43440022
                dc.l $34444343, $43434465, $56443434, $34340223, $34443433
                dc.l $33343446, $64434333, $33430223, $44433333, $33334344
                dc.l $44343333, $33330223, $44343333, $33343444, $44434333
                dc.l $33332233, $43433333, $33334343, $34343333, $33332233
                dc.l $44333333, $33333434, $43433333, $33332233, $43333333
                dcb.l 2,$33333333
                dc.l $33332233
                dcb.l 3,$33333333
                dc.l $33332233, $43333333
                dcb.l 2,$33333333
                dc.l $33332223
                dcb.l 3,$33333333
                dc.l $33332222
                dcb.l 3,$33333333
                dc.l $33330222
                dcb.l 3,$33333333
                dc.l $33330222, $23333333
                dcb.l 2,$33333333
                dc.l $33330222, $22333333
                dcb.l 2,$33333333
                dc.l $33330022, $22233333
                dcb.l 2,$33333333
                dc.l $33330022, $22223333
                dcb.l 2,$33333333
                dc.l $33330002, $22222333
                dcb.l 2,$33333333
                dc.l $33320002, $22222223, $32323333, $33332323, $32220000
                dc.l $22222222, $23232323, $32323232, $22220000, $2222222
                dc.l $22223232, $23232222, $22220022
                dcb.l 3,$22222222
                dc.l $22222
                dcb.l 2,$22222222
                dc.l $22220000, $22223222, $22222222, $22232222, $222
                dc.l $23332322, $22323332, $22200000, $22223, $34655643
                dc.l $32222000, 0
                dc.b   2
                dc.b '"""""" ',0
                dcb.b   1,0                    ; align 2
                dc.b $20
                dc.l off_20+2
                dc.l off_30+2
                dc.b $20
                dc.l dword_32A4+$7E
                dc.l dword_4330+2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $4332
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $4433
                dc.b $22 ; "
                dcb.b   1,0                    ; align 2
                dc.w $4443
                dc.b $22 ; "
                dcb.b   1,0                    ; align 2
aDc24d2Cd24433d334:dc.b 'DC2 4D2 CD2 443"3D3"343"333"343"332"33""33" 32" 3"" 2""',0
                dc.b $22 ; "
                dc.b $22
dword_DEDC:     dc.l $22002222          ; DATA XREF: ROM:0001F7AC↓o
                dcb.l 2,$20002222
                dc.l $2220, $2200, $20000004, $34FFE4, $FFC12010, $FFE8FFE1
                dc.l $1B0E0004, $FFC41D0A, $4FFE1, $1A080000
                dcb.l 2,0
                dc.l $222200
                dcb.l 3,0
                dc.b   2
                dcb.b 2,$33
                dc.b $20
                dcb.l 3,0
                dc.b $23 ; #
                dc.b $44, $43, $32
                dcb.l 2,0
                dc.l 2, $44644323, $20000000, 0
                dc.l off_20+3
                dc.b $46 ; F
                dc.b $44, $32, $22
                dc.l $32020000, 0
                dc.l off_30+3
                dc.b $44 ; D
                dc.b 'C""""',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l off_30+3
                dc.b $44 ; D
aC3_0:          dc.b 'C"!"3',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l off_20+3
                dc.l $44432211, $23340000, 0
                dc.l $12, $34432112, $33460000, 0
                dc.l off_20+1
a34d:           dc.b '#3!#4D',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l off_30+2
a33233d:        dc.b '33233D',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l off_40+3
                dc.b $34 ; 4
aDddc3:         dc.b 'DDDC3',0
                dcb.b   1,0                    ; align $10
                dc.l 0
                dc.l off_30+3
                dc.b $44 ; D
                dcb.b 3,$44
                dc.l $44431111, $111B1002, $18133444, $46666444, $44441B99
                dc.l $99991023, $19233344, $65555644, $44441B88
dword_E000:     dc.l $88891233, $13344334, $65555644, $44441B88, $88891232
                                        ; DATA XREF: ROM:0000FEF0↓o
                                        ; ROM:0000FF20↓o ...
                dc.l $14222434, $65555644, $44441B98, $58891221, $33667244
                dc.l $46666444, $44440198, $58891212, $36555724, $34444444
                dc.l $434301B8, $58891123, $65555672, $43444444, $33330118
                dc.l $88891133, $55556712, $43344333, $33440019, $88891236
                dc.l $55557172, $44333344, $4444001B, $89891B95, $55557152
                dc.l $44333444, $33220001, $989B1985, $55551161, $33334432
                dc.l $22760001, $B991B985, $55551111, $33343221, $17650000
                dc.l $19B1B885, $55551111, $33332711, $17550000, $1BB1B888
                dc.l $55557117, $33327115, $17550000, $1B1B888, $55556776
                dc.l $73361116, $16550000, $111B885, $85555555, $66651111
                dc.l $16550000, $11B888, $58555555, $55557111, $75550000
                dc.l $11B988, $85865555, $55556717, $65550000, $11B88
                dc.l $88888886, $55555555, $55550001, $1B988888, $88888655
                dc.l $55555555, $21B8, $88891198, $88865555, $55550000
                dc.l $32B98881, $75198888, $65555588, $311B, $99911719
                dc.l $88888888, $88850000, $2111B991, $11198888, $8888888B
                dc.l $2002, $1B9111B8, $88888888, $889B0000, $200211BB
                dc.l $BB988888, $888899B9, 2, $211BBB99, $88888888, $88880000
                dc.l $2B11, $1BBBB999, $9999999B, $56, $299B1111, $11BBBBBB
                dc.l $BBB10000, $5162B89, $9BB11111, $11111111, $6617
                dc.l $22B8999B, $BB111111, $11B70000, $77B1122B, $99999B21
                dc.l $11111B76, $17771, $11111BBB, $B2221011, $1765001B
                dc.l $B7771000, $1111221, $10111655, $1BBBB1, 0
                dc.b $12
                dc.b $11
                dcb.b 2,$10
                dc.l $1665001B, $BB100000, $11211, $50001746, $111100
                dc.l 1, $42247007, $11770000, 0
                dc.l byte_17447
                dc.l $10761111, 0
                dc.l 1, $11116765, $61110000, 0
                dc.l $77777
                dc.b $67 ; g
                dc.b $65, $56, $11
                dc.l 0
                dc.l $B, $77766017, $65610000, 0
                dc.l $BBBBB
                dc.b $B0
                dc.b 1, $75, $61
                dc.l 0
                dc.l $B, $BBBB1000, $16710000, 0
                dc.l $BBBBB
                dc.b $10
                dcb.b   1,0                    ; align 2
                dc.w $1110
                dcb.l 2,0
dword_E274:     dc.l $BBB10000          ; DATA XREF: ROM:000A3020↓o
                                        ; ROM:000A3050↓o ...
                dcb.l 2,0
off_E280:       dc.l dword_1100+$10     ; DATA XREF: ROM:000A3068↓o
                                        ; ROM:000A3078↓o
                dcb.b   4,0                    ; align 8
dword_E288:     dc.l $2222222, $22200000, $2233, $33333332, $20000000
                dc.l $34664443, $33333200, $4644, $43332222, $33200000
                dc.l $64443332, $22222320, $4443, $33222222, $22320000
                dc.l $44333222, $21111222, $4333, $22221111, $11220000
                dc.l $43322221, $11111112, $3322, $21122344, $32220000
                dc.l $42222346, $64444432, $4334, $46644332, $22432000
                dc.l $44444443, $22233214, $32004444, $42123443, $22134200
                dc.l $34433446, $44321213, $42004344, $34644321, $B1234200
                dc.l $33333444, $421B9123, $32004333, $344431B9, $11233200
                dc.l $44433333, $1B911123, $22002223, $333219B1, $11222100
                dc.l $66723331, $BB111122, $10005567, $2331BB11, $12210000
                dc.l $55562332, $11111110, $5555, $23322221, $11000000
                dc.l $55557332, $21331000, $5555, $73322123, $21000000
                dc.l $55553322, $21223100, $5556, $33222122, $31000000
                dc.l $55643222, $12223100, $5643, $32221222, $31009B32
                dc.l $22212222, $210089B2, $22111222, $21005891, $22111122
                dc.l $21009591, $21011122, $1000B891, $22111122, $100089B1
                dc.l $22211221, $9B11, $22212210, $B111, $22122100, $1B77
                dc.l $11211000, $B656, $71100000, $6555, $61000000, $5555
                dc.l $59B00000, $5555, $798B0000, $5555, $7789B000, $5677
                dc.l $5799B000, $6717, $5679B000, $7165, $5557B000, $1655
                dc.l $55577000, $6555, $56557000, $6556, $75557000, $7671
                dc.l $65567000, $1716, $55677000, $1165, $56771000, $146
                dc.l $77710000, $11, $11100000
                dcb.b 2,0