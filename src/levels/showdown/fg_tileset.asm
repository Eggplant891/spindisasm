; ---------------------------------------------------------------------------
; Showdown: rom_level_data_FG_tileset_showdown
; FG tileset: tile count word, then SSC-compressed tile data.
; Shared by spinball.asm, spinball_eu.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

rom_level_data_FG_tileset_showdown:     dc.w $2C3, $D900, $10F, $120C, $2220, $1F00, $2832, $D623
                                        ; DATA XREF: ROM:000BFBEC↓o
                                        ; sub_D4F2A+23E↓r
                dc.w $27, $8223, $173, $2200, $2378, $C62F, $22, $7726
                dc.w $35, $2A, $22, $89E6, $2E00, $2237, $3200, $4100
                dc.w $9732, $22B7, $3397, $8249, $79, $734D, $89, $AD78
                dc.w $5100, $8797, $5500, $8858, $279, $5015, $A22, $16C
                dc.w $326, $100, $2A01, $2E, $144, $3400, $5E00, $8881
                dc.w $F92, $932, $100, $4700, $A3, $12A, $14F, $2F, $53
                dc.w $AF, $57, $37, $50, $5B00, $3B00, $5F00, $3F00, $88B1
                dc.w $188, $B501, $9F, $4B, $C9, $4F, $CD, $53, $D1, $C6
                dc.w $D4, $D500, $B900, $28CD, $112, $DE01, $139, $EB99
                dc.w $97E7, $77, $EB00, $7222, $289E, $EB00, $9999, $2223
                dc.w $EC00, $7F01, $22DA, $6A01, $1FE, $18, $8801, $1002
                dc.w $88F1, $1109, $1090, $D, $1028, $2231, $2265, $1809
                dc.w $1112, $FD04, $A700, $FCCC, $2210, $7FFE, $EFFF, $EEFE
                dc.w $FECE, $2910, $4C21, $102C, $10FF, $EF2C, $1026, $12EE
                dc.w $3A10, $4A39
unk_4FFE0:      dc.b $11                ; DATA XREF: ROM:000190D0↑o
                dc.b $EF, $22, $11
unk_4FFE4:      dc.b $CC                ; DATA XREF: ROM:000A307C↓o
                dc.b $3A, $11, $47
dword_4FFE8:    dc.l $13FF4D11, $411ED9, $1631F74, $1A3D1225, $1F36155D
                                        ; DATA XREF: ROM:000A302C↓o
                                        ; ROM:000A303C↓o
unk_4FFFC:      dc.b $12                ; DATA XREF: ROM:off_A1428↓o
                dc.b $13
word_4FFFE:     dc.w $2210              ; DATA XREF: ROM:000315D8↑o
dword_50000:    dc.l $FF00A111          ; DATA XREF: ROM:000183C4↑o
                                        ; ROM:0001F3AC↑o ...
unk_50004:      dc.b $12                ; DATA XREF: ROM:000C8CEA↓o
byte_50005:     dc.b $A5                ; DATA XREF: ROM:00006290↑o
word_50006:     dc.w $10A4              ; DATA XREF: ROM:00044CB0↑o
                                        ; ROM:00044EB0↑o ...
dword_50008:    dc.l $10A9102F, $12212211, $AD1022AF, $10FA0112, $A61022B7
                                        ; DATA XREF: ROM:0005F3DC↓o
                                        ; ROM:000C8CF8↓o ...
                dc.l $102C0079, $9F00C11F, $D21900B6, $11A313A7
                dc.b $10
                dc.b $E2
word_5002E:     dc.w $1CFD              ; DATA XREF: ROM:00013428↑o
                                        ; ROM:00022DB4↑o
                dc.b   1
                dc.b $18, $17, $1D
                dc.l $12EB01FF, $77767766, $66706770, $35061320, $77142000
                dc.l $670D201D, $2135781E
dword_50050:    dc.l $11995400, $22872520, $D5014799, $77382D21, $3120C500
                                        ; DATA XREF: ROM:0000E858↑o
                dc.l $23D20041, $883920CC, $CD16CE, $432077, $4A25E02F
                dc.l $202C2357, $230F2062, $20600066, $3F656006, $66056064
                dc.l $206A2003, $66007021, $71210225, $3D20DB10, $812A8631
                dc.l $20832291, $20272092, $210B1083, $11319C20, $58213A21
                dc.l $873E21AB
                dc.b $23, $35
unk_500BA:      dc.b $21 ; !            ; DATA XREF: ROM:0000EAB4↑o
                dc.b $C8
                dc.b $9C
                dcb.b   1,0                    ; align 2
                dc.w $B222
dword_500C0:    dc.l $352113BA, $215B2033, $22445A21, $2821778E, $5921A6
                dc.l $2199AA21, $A4A8207B, $1489650A, $F81272A2, $198DAA2
                dc.l $188F626, $8881A020, $877304A0, $21512287, $4622D926
                dc.l $C2203E21, $310008F, $204200BF, $229F0101, $30AA22C8
                dc.l $11C31C8, $39342932, $AA233281, $210E1188, $21E1123D
                dc.l $2016105E, $A1188, $3113905B, $21F62A6A, $3F7F0402
                dc.l $5D01B811, $33000610, $FB028F32, $8E30EA25, $710D622
                dc.l $D120502E, $3338328D, $3863123, $B53123C3, $20823900
                dc.l $972630C1, $30113A42, $35353489, $32833BE, $304F30E2
                dc.l $30DD11E8, $32D01F00, $81314C00, $B631BE31, $E730BE31
                dc.l $EB304800, $28AB3114, $48763933, $7E02F09A, $346D0204
                dc.l $5225914, $EF861046, $49551215, $11B21000, $D111549
                dc.l $9E016B42, $724C5D42, $84420C41, $D48B4371, $4E128E40
                dc.l $55BD3035, $55FEA240, $54114335, $412243C5, $54A81045
                dc.l $AF40B440, $A1414523, $B7343155, $BE215553, $83301185
                dc.l $45952114, $C640BD10, $CA408140, $14FD540D, $40215413
                dc.l $433254F0, $701FD636, $C43B741, $33443145, $FF344443
                dc.l $25544444, $1165550B, $51150A50, $55305555, $5B407114
                dc.l $1451B340
                dc.b $1D
byte_5022D:     dc.b $50, $13, $55      ; DATA XREF: ROM:0004F604↑o
                dc.l $135D3037, $55154323, $5223451E, $502F5120, $F500B940
                dc.l $88403850, $A540559D
                dc.b $32 ; 2
                dc.b $EA, $24
byte_5024F:     dc.b $48                ; DATA XREF: ROM:0004E960↑o
                                        ; ROM:00094E2C↓o
                dc.b $97
                dc.b $32 ; 2
                dc.b $B5
                dc.b $10
                dc.b $43 ; C
                dc.b $50 ; P
                dc.b $21 ; !
                dc.b $44 ; D
                dc.b $50 ; P
                dc.b $AD
                dc.b $10
                dc.b   2
                dc.b $52 ; R
                dc.b $50 ; P
                dc.b $C8
                dc.b $4A ; J
                dc.b $51 ; Q
                dc.b $1D
                dc.b $51 ; Q
                dc.b $3D ; =
                dc.b $52 ; R
                dc.b $11
                dc.b $62 ; b
                dc.b $51 ; Q
                dc.b $A1
                dc.b $42 ; B
                dc.b $14
                dc.b $43 ; C
                dc.b $50 ; P
                dc.b $6B ; k
                dc.b $53 ; S
                dc.b $B9
                dc.b $43 ; C
                dc.b $65 ; e
                dc.b $51 ; Q
                dc.b $3C ; <
                dc.b $52 ; R
                dc.b $45 ; E
                dc.b $5D ; ]
                dc.b $41 ; A
                dc.b $23 ; #
                dc.b $A6
                dc.b $10
                dc.b $DB
                dc.b   2
                dc.b $32 ; 2
                dc.b $BB
                dc.b $10
                dc.b $23 ; #
                dc.b $21 ; !
                dc.b $57 ; W
                dc.b $50 ; P
                dc.b $32 ; 2
                dc.b   1
                dc.b $5F ; _
                dc.b $10
                dc.b $23 ; #
                dc.b $20
                dc.b   1
                dc.b $12
                dc.b $A6
                dc.b   0
                dc.b   1
                dc.b $92
                dc.b $50 ; P
                dc.b $10
                dc.b $97
                dc.b $50 ; P
                dc.b $48 ; H
                dc.b   0
                dc.b $FB
                dc.b   3
                dc.b $65 ; e
                dc.b   6
                dc.b   9
                dc.b $22 ; "
                dc.b $22 ; "
                dc.b $23 ; #
                dc.b $21 ; !
                dc.b $B0
                dc.b $50 ; P
                dc.b $36 ; 6
                dc.b $F3
                dc.b   0
                dc.b $99
                dc.b   9
                dc.b $B6
                dc.b $55 ; U
                dc.b $42 ; B
                dc.b $21 ; !
                dc.b $5B ; [
                dc.b $41 ; A
                dc.b $59 ; Y
                dc.b $42 ; B
                dc.b $56 ; V
                dc.b $5A ; Z
                dc.b $44 ; D
                dc.b $21 ; !
                dc.b $42 ; B
                dc.b $CE
                dc.b $51 ; Q
                dc.b $44 ; D
                dc.b $D2
                dc.b $51 ; Q
                dc.b $55 ; U
                dc.b $D8
                dc.b $40 ; @
                dc.b $AE
                dc.b $D8
                dc.b $50 ; P
                dc.b $55 ; U
                dc.b $43 ; C
                dc.b $31 ; 1
                dc.b $BE
                dc.b $51 ; Q
                dc.b $95
                dc.b $E2
                dc.b $50 ; P
                dc.b $59 ; Y
                dc.b $A1
                dc.b $59 ; Y
                dc.b $E3
                dc.b $50 ; P
                dc.b $EA
                dc.b $50 ; P
                dc.b $E6
                dc.b $51 ; Q
                dc.b $E8
                dc.b $56 ; V
                dc.b   0
                dc.b $F2
                dc.b $50 ; P
                dc.b $55 ; U
                dc.b $8F
                dc.b   5
                dc.b $59 ; Y
                dc.b $55 ; U
                dc.b $50 ; P
                dc.b $E8
                dc.b $50 ; P
                dc.b $E2
                dc.b $5F ; _
                dc.b $F3
                dc.b $53 ; S
                dc.b $55 ; U
                dc.b $B2
                dc.b $F9
                dc.b $51 ; Q
                dc.b $55 ; U
                dc.b $17
                dc.b $60 ; `
                dc.b $1C
                dc.b $62 ; b
                dc.b $54 ; T
                dc.b $32 ; 2
                dc.b  $B
                dc.b $50 ; P
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b $9D
                dc.b $52 ; R
                dc.b $C5
                dc.b $52 ; R
                dc.b $12
                dc.b $2D ; -
                dc.b $62 ; b
                dc.b $72 ; r
                dc.b $50 ; P
                dc.b $12
                dc.b $40 ; @
                dc.b $45 ; E
                dc.b $26 ; &
                dc.b $60 ; `
                dc.b $8B
                dc.b $42 ; B
                dc.b $23 ; #
                dc.b $13
byte_50301:     dc.b $50, $42, $1A      ; DATA XREF: ROM:0004CB6C↑o
                dc.b $60 ; `
                dc.b $A4, $20, $42
                dc.b $60 ; `
                dc.b $98, 4, $54
                dc.b $20
byte_5030D:     dc.b $47, $60, $88      ; DATA XREF: ROM:0004FE40↑o
                dc.b $4A ; J
                dc.b $61, $4F, $6F
                dc.b $21 ; !
                dc.b $60, $1B, $60
                dc.l $1A61A042
                dc.b $60 ; `
byte_5031D:     dc.b $66, $62, $1A      ; DATA XREF: ROM:0004CCE8↑o
                dc.b $61 ; a
                dc.b 5, $60, $67
                dc.b $60 ; `
                dc.b $98, $6D, $61
                dc.b $89
                dc.b 5, $89
byte_5032B:     dc.b $72                ; DATA XREF: ROM:0004CB60↑o
                dc.b $60 ; `
                dc.b $98, $75, $60
dword_50330:    dc.l $43605321, $D0307A60, $407D6286, $61886001, $618E6197
                dc.l $67009E11, $38A16054, $40A567EC, $CCC6150A, $6121FB67
                dc.l $50C06077, $50066767, $566D2076, $7C36060, $D06076C3
                dc.l $600F0076, $7D964, $D763F800, $CF6022E8, $6177E460
                dc.l $C20E060, $77D360DD, $660E5113, $CECCEC05, $7B5642A9
                dc.l $51197242, $171C605, $71247C16, $796122C6, $457D9835
                dc.l $7AD966F7, $6657C7, $606B7060, $A122007, $6F207774
                dc.l $701A201D, $22F80140, $BB64FE50, $86728771, $89717161
                dc.l $50926100, $70616D60, $100F3A45, $B051B552, $F850AB50
                dc.l $3E967000, $59985005, $4360FF50, $44D60CA, $7188CE71
                dc.l $4C674663, $866FF67B, $400462C3, $70C17075, $600E600C
                dc.l $80908460, $14B850CF, $30954D61, $59CF3420, $82D67000
                dc.l $79602480, $7D60E571, $3280E97A, $99740B61, $80066468
                dc.l $6016614D, $81AF5092, $70CA7050, $206361C6, $705980FC
                dc.l $50C87298, $1C60CB70, $C06A81D4, $70388036, $8147644D
                dc.l $12ECEC2B, $CECE8586, $C6C2606C, $AD7AD660, $9843706E
                dc.l $70732076, $76757011, $20662014, $21FE60FE, $6110201A
                dc.l $2000B982, $4E30AC57, $1492078, $38D70083, $C68132A2
                dc.l $CA8120CE, $81A800D3, $8000D681, $DA81, $74033946
                dc.l $A97ED504, $C7800291, $CC800020, $2034312D, $4011412C
                dc.l $402D418F, $32405208, $65612492, $6860505B, $81C5705C
                dc.l $81668003, $95052C91, $6D81FF73, $3080506F, $589F20CB
                dc.l $38D97270, $952B805A, $710E8195, $B060228A, $930E9099
                dc.l $57709D95
unk_50500:      dc.b $CC                ; DATA XREF: ROM:000062C0↑o
                dc.b $A5, $95, $9C
dword_50504:    dc.l $9225FEB1, $91EFB195, $A8950EA4, $60C69442, $B89100D0
                dc.l $928C9284, $96A85203, $A21D573, $1C213611, $20737270
                dc.l $6736BF7F, $766367FF, $66F790FF, $22FA91FF, $FE9104A0
                dc.l $C261638E, $41712E50, $E1968B71, $8C3027A0, $631F9036
                dc.l $30A01903, $CA032A0, $7F6336A0, $A0FE95, $3F637FF6
                dc.l $6F63FF4A, $A246A1A0, $51A64EA0, $5BA455A6, $45A2333E
                dc.l $A1664C71, $A030A133, $7329A4AB, $52598090, $613E
                dc.l $928EA191, $652C807D, $82408298, $A100A0A1, $4B6B7097
                dc.l $F9793D82, $94A2A8A1, $9BA20047, $61208324, $81DAA1E2
                dc.l $A5E8A8B1, $A5788200, $E67100B1, $EEA29EA2, $934CAE79
                dc.l $9C949B90, $74B06056, $70EC32B1, $CAEEEA3B, $B0EC31B2
                dc.l $3AB0CCAA, $46B1A6EC, $AA97AA66, $CA4BB066, $4EB053B0
                dc.l $AC244FB0, $4470CA5B, $B036B1AC, $61B15411, $C03703E
                dc.l $B0CCA66D, $B266B36A, $B175B09A, $B260AE5A, $B06ACC5E
                dc.l $B185B1AA, $4889B056, $B08DB5AC, $95B18CB0, $EA9BB0D8
                dc.l $79B08880, $7DB0E66E, $A5B3EECF, $83FCEF85, $813910A3
                dc.l $B0B1B237, $10CA6DAC, $7EB0AACA, $2670AAC6, $C5B2AAC1
                dc.l $B1CCC9B1, $CAC1B4CA, $D4B1CA07, $C6FFFEBF, $B0E1B093
                dc.l $10E5B0B7, $B0148380, $8210FCEE, $B0EAA260, $8511E5B1
                dc.l $2050417D, $B1DFB0D9, $B18C81CA, $7CB17BB2, $8406C079
                dc.l $B1CE15C5, $4410FEB1, $CF90CF00, $B49021C1, $41B1C891
                dc.l $A392D793, $3C450EC0, $71B00A, $C05441B4, $B116C0EE
                dc.l $B1147051, $C1105572, $31B3D293, $C7920F32, $416BCACB
                dc.l $920063C0, $1A810791, $CA002C21, $F6A22D31, $10320CD8
                dc.l $385C189, $977D0279, $2E5866D, $7F8A2C1, $D6801B90
                dc.l $18566589, $84B69170, $49352650, $53355130, $53253449
                dc.l $3043BE40, $DE4082AF, $104F3204, $9AC1BEC0, $79E1C192
                dc.l $C09BC2EA, $C0472450, $16B8EFC2, $F300490, $2305D102
                dc.l $9D10886, $500ED049, $51234155, $15D214DC, $31DF3442
                dc.l $DFE19508, $88300883, $80A21CAA, $A01CD228, $A218D2A9
                dc.l $C2179083, $9D5008FF, $322FFF83, $2FFECC32, $96E2B0AA
                dc.l $2F4DB12F, $92B18ED1, $6601FC51, $B179D7A6, $D878D274
                dc.l $D21CD39D, $D101AAC1, $D68BD093, $D18DB191, $D022708D
                dc.l $D002D7D0, $238AD187, $5087D08A, $5083D076, $D1A080A2
                dc.l $A05AB669, $638089A1, $897C6198, $87A02C, $82B6A8F6
                dc.l $7C7D6132, $83DBA213, $E1008163, $42EF639B, $21EC6EEF
                dc.l $2A20A602, $DA8140D5, $82D182CD, $820991D5, $31CB0028
                dc.l $B102584A, $53E6D023, $30237AC, $E1871790, $4F600B4
                dc.l $E028B600, $AEE05C00, $B2E07380, $1230791, $ED3FFA36
                dc.l $E211B913, $BD11B113, $20AE12AA, $13A7129B, $50E93132
                dc.l $1F00440, $3A05F032, $DBC07933, $1101F110, $F15B7731
                dc.l $11F08777, $E9317753, $3000FC41, $E130B510, $BD315630
                dc.l $2BF122F1, $5E302067, $40E6C037, $F1164A1E, $42874BF1
                dc.l $36F08B20, $878AE177, $DA851DF2, $19F17842, $15F18369
                dc.l $F0E2C0F0, $86E028, $56F1C128, $5AF12502, $80FF0227
                dc.l $21203338, $BE252123, $3799FFF2, $9D0CCB7, $EFF23897
                dc.l $B0EF239F, $B0CE8BF2, $6AADF0F2, $8BB0AEF0, $B5F1CF10
                dc.l $9BB0BFFA, $A9F097B1, $F26BB0B3, $F01FC010, $AFF0A9F2
                dc.l $A5F10040, $2395209D, $F0DB3400, $1428032, $7F321E02
                dc.l $61FF72F0, $8F06FF0, $208F083, $B010ABE0, $3950EBE0
                dc.l $1F021B00, $45350B4, $1021EBE1, $8C502F01, $1B915130
                dc.l $122F0101, $F4E020D1, $38E9D114, $D1470350, $88A04300
                dc.l $10D15303, $974A0197, $2D11582, $491321A, $81202631
                dc.l $6C018FE1, $50F3F175, $4A8E15E, $984E01, $78560100
                dc.l $88028430, $5B0008D1, $9302C3E1, $8FC1B9D5, $A406B4
                dc.l $D2B00543, $252008A, $190204A, $21009201, $2938BC7
                dc.l $71010C31, $9CE0029A, $CE8F00BB, $73846103, $11EA76EA
                dc.l $7FFF7643, $83028204, $A8A34968, $82E4C1A9, $3106D048
                dc.l $1096E200, $4E103430, $9EE1ED00, $A1C09AE1, $919C43
                dc.l $10213296, $C301DE52, $11009EE2, $5A11D880, $A5C182
                dc.l $115CF0BA, $C1A1C641, $722172A5, $1A24357A, $F8413882
                dc.l $D1B73032, $E9F18F42, $183BE21, $EC00D414, $7E4413F0
                dc.l $1C41B522, $F1C476, $11EAC1E5, $C2E1C27C, $72F94688
                dc.l $FF007B24, $90342B60, $23002820, $FCE0E780, $50500497
                dc.l $50342001, $2F603A20, $5C432001, $3A20003D, $C350C2
                dc.l $524D2020, $401B00E7, $185D4454, $662FF847, $88C2C088
                dc.l $C5C148C9, $CE5592DA, $C1988E20, $81C1C957, $8D210158
                dc.l $D1C62B20, $27003801, $9E54C129, $142E00CA, $52AA013F
                dc.l $1EFE144, $21CC51DF, $21F224D0, $DE22A14D, $AC40AB40
                dc.l $55B54015, $5AD67850, $45A61930, $4A1C313A, $AA3E7851
                dc.l $AA255112, $350D50C4, $51031551, $5A411758, $32810815
                dc.l $6B230E0, $40051334, $124A3208, $B1D929F1, $21134023
                dc.l $C65261, $36FEE0CE, $20E2E19C, $10343154, $21604CF0
                dc.l $D9C05621, $51207100, $82106501, $1215FD0, $9D00D111
                dc.l $A43098E0, $A431AB39, $801E854D, $C1E7B0FD, $B0C430EA
                dc.l $B0F6B0FC, $8050C0E8, $B0C630C5, $33C232DA, $319290E0
                dc.l $9191E3, $344143D5, $31E13AFD, $E2F9E2FF, $10A4F7E0
                dc.l $160121E1, $CE200312, $F2E02200, $3E003021, $60502D43
                dc.l $2A41B820, $2740FE11, $C5126901, $21414F52, $4E433093
                dc.l $984099F0, $3C1007F1, $65410FE0, $6A40836D, $41285443
                dc.l $5FF1F8F0, $1251197, $122E210, $9B77796B, $8022378D
                dc.l $40F7E127, $D4DFC05F, $2055B120, $20C54048, $32B6C940
                dc.l $34783A30, $53976450, $459739A5, $51D7406A, $1230B840
                dc.l $A424BB40, $69332191, $20C21034, $250CD49, $2143054
                dc.l $D950D940, $D941DD40, $CD427136, $C7554D, $218B50C9
                dc.l $52CE118E, $40015155, $20002EF0, $51210C51, $F6414A22
                dc.l $46210923, $C1306C6C, $C02253CE, $F0EF30FE, $F0FAB000
                dc.l $23563754, $61500FD0, $79127512, $EFC297C2, $A0DE12DF
                dc.l $E18C301E, $52003038, $3D2123D0, $4403B21, $E1E43221
                dc.l $BBFEE002, $BBB69A51, $BBB18140, $2BB27450, $1BA1BBBD
                dc.l $188517E, $50A6C12B, $FD211B4A, $A10501B9, $1377850
                dc.l $14F020E7, $20FF23B1, $2BB112B2, $BBB20276, $50BB2E00
                dc.l $B250E7E0, $7F58785F, $C757851B, $36001BE1, $508F50E5
                dc.l $50D6501B, $1921B250, $E450BB12, $EB50AF50, $D65100F8
                dc.l $50CF50F8, $527D5401, $698D5598, $52A05195, $F68C2FF
                dc.l $28500F26, $C02A60CF, $FF5E002F, $5F5C002E, $5EFF6533
                dc.l $2E6E6535, $2C6CD0A2, $632BC1FC, $B0E030CF, $4D60005F
                dc.l $B6516020, $5E556020, $6E596023, $856C5D60, $25217F32
                dc.l $75B96944, $716C6DE1, $5370CE1D, $8560C1DD, $8D6255EC
                dc.l $8E610E8E, $801D5DC1, $E197C300, $71959CC1, $AC636C2B
                dc.l $82D0C011, $87E0C566, $C261D0, $671A9160, $16BE63E9
                dc.l $69CF11F7, $6400DD62, $172A8DA, $ADCAC062, $6B402370
                dc.l $D905023, $700250C6
                dc.b $60 ; `
                dc.b   6
                dc.b $21 ; !
                dc.b $20
                dc.b  $A
                dc.b $51 ; Q
                dc.b $20
                dc.b  $E
                dc.b $50 ; P
                dc.b   2
                dc.b $B4
                dc.b $E0
                dc.b $11
                dc.b $6F ; o
                dc.b $30 ; 0
                dc.b $E4
                dc.b $92
                dc.b $64 ; d
                dc.b $70 ; p
                dc.b $42 ; B
                dc.b $74 ; t
                dc.b $80
                dc.b $72 ; r
                dc.b $4C ; L
                dc.b $71 ; q
                dc.b   4
                dc.b $68 ; h
                dc.b $70 ; p
                dc.b $51 ; Q
                dc.b $71 ; q
                dc.b $76 ; v
                dc.b $4E ; N
                dc.b $71 ; q
                dc.b $BD
                dc.b $80
                dc.b $5A ; Z
                dc.b $70 ; p
                dc.b $79 ; y
                dc.b $70 ; p
                dc.b $53 ; S
                dc.b $70 ; p
                dc.b $94
                dc.b $58 ; X
                dc.b $70 ; p
                dc.b $62 ; b
                dc.b $70 ; p
                dc.b $6F ; o
                dc.b $5A ; Z
                dc.b $70 ; p
                dc.b $76 ; v
                dc.b $E4
                dc.b $D0
                dc.b $67 ; g
                dc.b $70 ; p
                dc.b $FF
                dc.b $54 ; T
                dc.b $57 ; W
                dc.b $70 ; p
                dc.b $42 ; B
                dc.b $60 ; `
                dc.b   7
                dc.b $62 ; b
                dc.b $A0
                dc.b $FF
                dc.b $72 ; r
                dc.b $71 ; q
                dc.b $FF
                dc.b $76 ; v
                dc.b $71 ; q
                dc.b $C1
                dc.b $FF
                dc.b   1
                dc.b $22 ; "
                dc.b $A5
                dc.b $80
                dc.b $A3
                dc.b $81
                dc.b $51 ; Q
                dc.b $72 ; r
                dc.b $5C ; \
                dc.b $70 ; p
                dc.b   7
                dc.b   6
                dc.b $40 ; @
                dc.b $89
                dc.b $70 ; p
                dc.b $92
                dc.b $70 ; p
                dc.b $F4
                dc.b $90
                dc.b $94
                dc.b $70 ; p
                dc.b $91
                dc.b $70 ; p
                dc.b $58 ; X
                dc.b $71 ; q
                dc.b $67 ; g
                dc.b $64 ; d
                dc.b $72 ; r
                dc.b   0
                dc.b $98
                dc.b $70 ; p
                dc.b $66 ; f
                dc.b $70 ; p
                dc.b $A6
                dc.b $81
                dc.b $4C ; L
                dc.b $72 ; r
                dc.b $F4
                dc.b $90
                dc.b $42 ; B
                dc.b $70 ; p
                dc.b $AA
                dc.b $74 ; t
                dc.b $41 ; A
                dc.b $71 ; q
                dc.b $11
                dc.b   6
                dc.b $95
                dc.b $F4
                dc.b $84
                dc.b $72 ; r
                dc.b $63 ; c
                dc.b $72 ; r
                dc.b $76 ; v
                dc.b $8E
                dc.b $71 ; q
                dc.b $CB
                dc.b $71 ; q
                dc.b $C4
                dc.b $70 ; p
                dc.b   1
                dc.b $70 ; p
                dc.b $97
                dc.b $70 ; p
                dc.b $D3
                dc.b $70 ; p
                dc.b $63 ; c
                dc.b $70 ; p
                dc.b $9A
                dc.b $70 ; p
                dc.b $9F
                dc.b $70 ; p
                dc.b $B3
                dc.b $73 ; s
                dc.b $A0
                dc.b $51 ; Q
                dc.b $4C ; L
                dc.b $97
                dc.b $52 ; R
                dc.b $8F
                dc.b $51 ; Q
                dc.b   2
                dc.b $2B ; +
                dc.b $EC
                dc.b $72 ; r
                dc.b $FE
                dc.b $50 ; P
                dc.b $28 ; (
                dc.b $9B
                dc.b $30 ; 0
                dc.b $20
                dc.b $F5
                dc.b $71 ; q
                dc.b $B1
                dc.b $E1
                dc.b $86
                dc.b $10
                dc.b $FD
                dc.b $72 ; r
                dc.b $15
                dc.b   0
                dc.b $87
                dc.b $E0
                dc.b   0
                dc.b $4A ; J
                dc.b $11
                dc.b $31 ; 1
                dc.b $87
                dc.b  $E
                dc.b $B0
                dc.b   6
                dc.b $80
                dc.b $46 ; F
                dc.b $90
                dc.b $78 ; x
                dc.b $78 ; x
                dc.b $12
                dc.b $80
                dc.b  $A
                dc.b $D0
                dc.b $C0
                dc.b $A3
                dc.b $61 ; a
                dc.b $F2
                dc.b $A2
                dc.b $22 ; "
                dc.b $28 ; (
                dc.b $CE
                dc.b $2F ; /
                dc.b $94
                dc.b $F3
                dc.b $92
                dc.b $40 ; @
                dc.b $99
                dc.b $82
                dc.b $54 ; T
                dc.b $A3
                dc.b $F0
                dc.b $93
                dc.b $40 ; @
                dc.b $28 ; (
                dc.b $29 ; )
                dc.b $11
                dc.b $13
                dc.b $41 ; A
                dc.b $81
                dc.b $12
                dc.b $52 ; R
                dc.b $31 ; 1
                dc.b  $F
                dc.b $11
                dc.b $37 ; 7
                dc.b $96
                dc.b $66 ; f
                dc.b $10
                dc.b $F0
                dc.b $C3
                dc.b $E0
                dc.b $26 ; &
                dc.b $30 ; 0
                dc.b $69 ; i
                dc.b   0
                dc.b $DF
                dc.b $81
                dc.b $23 ; #
                dc.b $97
                dc.b $33 ; 3
                dc.b $F1
                dc.b $62 ; b
                dc.b $80
                dc.b $38 ; 8
                dc.b $C1
                dc.b $CA
                dc.b $66 ; f
                dc.b $81
                dc.b $51 ; Q
                dc.b $6A ; j
                dc.b $88
                dc.b $88
                dc.b $75 ; u
                dc.b $86
                dc.b $C5
                dc.b $E0
                dc.b $32 ; 2
                dc.b $10
                dc.b $B5
                dc.b $33 ; 3
                dc.b $82
                dc.b $80
                dc.b $1F
                dc.b $8A
                dc.b   0
                dc.b $32 ; 2
                dc.b $1C
                dc.b $89
                dc.b $81
                dc.b $15
                dc.b   0
                dc.b $9F
                dc.b $40 ; @
                dc.b $8F
                dc.b $8C
                dc.b $5D ; ]
                dc.b $80
                dc.b $7F ; 
                dc.b $80
                dc.b $A1
                dc.b $83
                dc.b $1D
                dc.b   0
                dc.b $2C ; ,
                dc.b $F0
                dc.b $AA
                dc.b $82
                dc.b   4
                dc.b $13
                dc.b   0
                dc.b $B0
                dc.b $83
                dc.b $18
                dc.b  $E
                dc.b $40 ; @
                dc.b $B8
                dc.b $82
                dc.b $85
                dc.b $32 ; 2
                dc.b $27 ; '
                dc.b $B3
                dc.b $7D ; }
                dc.b $E2
                dc.b $44 ; D
                dc.b $6A ; j
                dc.b $40 ; @
                dc.b $8A
                dc.b $42 ; B
                dc.b $27 ; '
                dc.b $8E
                dc.b $41 ; A
                dc.b  $B
                dc.b $28 ; (
                dc.b $3F ; ?
                dc.b $21 ; !
                dc.b $28 ; (
                dc.b   1
                dc.b $31 ; 1
                dc.b   5
                dc.b $37 ; 7
                dc.b $9D
                dc.b $41 ; A
                dc.b $89
                dc.b $E9
                dc.b $8F
                dc.b  $C
                dc.b $B4
                dc.b $3C ; <
                dc.b $E3
                dc.b   5
                dc.b $9F
                dc.b $A6
                dc.b $65 ; e
                dc.b $A1
                dc.b $12
                dc.b $6E ; n
                dc.b $40 ; @
                dc.b $F0
                dc.b $F0
                dc.b $B3
                dc.b $20
                dc.b  $A
                dc.b $51 ; Q
                dc.b $43 ; C
                dc.b $CC
                dc.b $42 ; B
                dc.b $43 ; C
                dc.b   2
                dc.b $2E ; .
                dc.b $91
                dc.b $22 ; "
                dc.b $E7
                dc.b $42 ; B
                dc.b $A5
                dc.b $40 ; @
                dc.b $37 ; 7
                dc.b $9C
                dc.b $A1
                dc.b $F0
                dc.b $AB
                dc.b $81
                dc.b $A1
                dc.b $80
                dc.b $E0
                dc.b $A8
                dc.b $40 ; @
                dc.b $66 ; f
                dc.b $51 ; Q
                dc.b $3E ; >
                dc.b $31 ; 1
                dc.b $3D ; =
                dc.b $31 ; 1
                dc.b $50 ; P
                dc.b $90
                dc.b $12
                dc.b $31 ; 1
                dc.b $11
                dc.b $41 ; A
                dc.b $38 ; 8
                dc.b $1C
                dc.b $C0
                dc.b  $F
                dc.b $C0
                dc.b $54 ; T
                dc.b $C0
                dc.b $66 ; f
                dc.b $94
                dc.b $7E ; ~
                dc.b $71 ; q
                dc.b $FF
                dc.b $D6
                dc.b $F0
                dc.b   1
                dc.b $FF
                dc.b $A4
                dc.b $B1
                dc.b $4B ; K
                dc.b $C0
                dc.b $69 ; i
                dc.b $96
                dc.b $41 ; A
                dc.b $9F
                dc.b $52 ; R
                dc.b $99
                dc.b $E1
                dc.b $21 ; !
                dc.b $33 ; 3
                dc.b $40 ; @
                dc.b $90
                dc.b   5
                dc.b $30 ; 0
                dc.b $2E ; .
                dc.b $30 ; 0
                dc.b $A2
                dc.b $91
                dc.b   1
                dc.b $32 ; 2
                dc.b $15
                dc.b $2B ; +
                dc.b $90
                dc.b $AC
                dc.b $92
                dc.b $45 ; E
                dc.b   0
                dc.b $A9
                dc.b $91
                dc.b $25 ; %
                dc.b $31 ; 1
                dc.b $B3
                dc.b $91
                dc.b $BA
                dc.b $91
                dc.b $FC
                dc.b $70 ; p
                dc.b $1F
                dc.b $B1
                dc.b $C2
                dc.b $91
                dc.b $35 ; 5
                dc.b $30 ; 0
                dc.b $42 ; B
                dc.b $CC
                dc.b $10
                dc.b $22 ; "
                dc.b $18
                dc.b $F0
                dc.b $E0
                dc.b $11
                dc.b $83
                dc.b $40 ; @
                dc.b $58 ; X
                dc.b $90
                dc.b $13
                dc.b $F8
                dc.b $F1
                dc.b $2C ; ,
                dc.b $C2
                dc.b $90
                dc.b $D9
                dc.b $92
                dc.b $12
                dc.b $77 ; w
                dc.b $4B ; K
                dc.b $80
                dc.b $17
                dc.b $5F ; _
                dc.b   0
                dc.b $80
                dc.b $E0
                dc.b   9
                dc.b $87
                dc.b $D3
                dc.b $80
                dc.b $5D ; ]
                dc.b $52 ; R
                dc.b $82
                dc.b $11
                dc.b $52 ; R
                dc.b $93
                dc.b $30 ; 0
                dc.b  $F
                dc.b $F0
                dc.b $F6
                dc.b $F0
                dc.b $28 ; (
                dc.b $A8
                dc.b $90
                dc.b $A2
                dc.b $91
                dc.b $1D
                dc.b $63 ; c
                dc.b   3
                dc.b $25 ; %
                dc.b $11
                dc.b $93
                dc.b $81
                dc.b $71 ; q
                dc.b $D0
                dc.b $91
                dc.b   1
                dc.b $77 ; w
                dc.b $72 ; r
                dc.b $41 ; A
                dc.b $95
                dc.b $4B ; K
                dc.b $21 ; !
                dc.b $AF
                dc.b $32 ; 2
                dc.b $AC
                dc.b $40 ; @
                dc.b $23 ; #
                dc.b $EA
                dc.b $4B ; K
                dc.b $F1
                dc.b $44 ; D
                dc.b   0
                dc.b $81
                dc.b $72 ; r
                dc.b $C9
                dc.b $82
                dc.b $D9
                dc.b $E2
                dc.b $B6
                dc.b $E0
                dc.b   7
                dc.b $DF
                dc.b $18
                dc.b $D7
                dc.b $6D ; m
                dc.b $A2
                dc.b $45 ; E
                dc.b $5F ; _
                dc.b   0
                dc.b $AB
                dc.b $60 ; `
                dc.b $25 ; %
                dc.b $70 ; p
                dc.b $1B
                dc.b $F0
                dc.b $CC
                dc.b $80
                dc.b $4E ; N
                dc.b $81
                dc.b $A1
                dc.b $77 ; w
                dc.b $A3
                dc.b $71 ; q
                dc.b $A9
                dc.b $A1
                dc.b $11
                dc.b $70 ; p
                dc.b $A6
                dc.b $70 ; p
                dc.b $DB
                dc.b $70 ; p
                dc.b $57 ; W
                dc.b $71 ; q
                dc.b $67 ; g
                dc.b $5B ; [
                dc.b $71 ; q
                dc.b $B3
                dc.b $A0
                dc.b $60 ; `
                dc.b $70 ; p
                dc.b $4A ; J
                dc.b $C0
                dc.b $72 ; r
                dc.b $76 ; v
                dc.b $C4
                dc.b $71 ; q
                dc.b $6F ; o
                dc.b $98
                dc.b $71 ; q
                dc.b $80
                dc.b $70 ; p
                dc.b $70 ; p
                dc.b $6F ; o
                dc.b $70 ; p
                dc.b $2D ; -
                dc.b   6
                dc.b $72 ; r
                dc.b $70 ; p
                dc.b $F7
                dc.b   0
                dc.b $76 ; v
                dc.b $70 ; p
                dc.b $F6
                dc.b $CB
                dc.b $A0
                dc.b $D7
                dc.b $A0
                dc.b $A1
                dc.b $6F ; o
                dc.b $DC
                dc.b $A1
                dc.b $DB
                dc.b $A2
                dc.b $7E ; ~
                dc.b $71 ; q
                dc.b $79 ; y
                dc.b $72 ; r
                dc.b $60 ; `
                dc.b $E9
                dc.b $A6
                dc.b $66 ; f
                dc.b $86
                dc.b $F2
                dc.b $A3
                dc.b $F7
                dc.b $67 ; g
                dc.b $DA
                dc.b $A1
                dc.b $8C
                dc.b $41 ; A
                dc.b $9F
                dc.b $11
                dc.b $9C
                dc.b $71 ; q
                dc.b   7
                dc.b $A2
                dc.b $B0
                dc.b $71 ; q
                dc.b   7
                dc.b $BE
                dc.b $A2
                dc.b $49 ; I
                dc.b $71 ; q
                dc.b   6
                dc.b $B1
                dc.b   0
                dc.b $B0
                dc.b $71 ; q
                dc.b   0
                dc.b $30 ; 0
                dc.b  $E
                dc.b $B1
                dc.b $44 ; D
                dc.b $61 ; a
                dc.b $FF
                dc.b $A0
                dc.b $D6
                dc.b $A1
                dc.b $76 ; v
                dc.b $7F ; 
                dc.b $CC
                dc.b $A1
                dc.b $D2
                dc.b $A0
                dc.b   1
                dc.b $67 ; g
                dc.b $F8
                dc.b $A1
                dc.b $B8
                dc.b $70 ; p
                dc.b $C7
                dc.b $A0
                dc.b $A8
                dc.b $72 ; r
                dc.b $BE
                dc.b $A0
                dc.b $D1
                dc.b $A0
                dc.b $60 ; `
                dc.b $70 ; p
                dc.b $60 ; `
                dc.b $25 ; %
                dc.b   0
                dc.b $FD
                dc.b $50 ; P
                dc.b $17
                dc.b $50 ; P
                dc.b $43 ; C
                dc.b $B0
                dc.b $BD
                dc.b $20
                dc.b $1B
                dc.b $B2
                dc.b $49 ; I
                dc.b $B3
                dc.b   0
                dc.b $46 ; F
                dc.b $B1
                dc.b  $D
                dc.b $50 ; P
                dc.b $4F ; O
                dc.b $B0
                dc.b $55 ; U
                dc.b $B6
                dc.b $FF
                dc.b $D6
                dc.b $79 ; y
                dc.b $22 ; "
                dc.b $2C ; ,
                dc.b $92
                dc.b $69 ; i
                dc.b $34 ; 4
                dc.b $40 ; @
                dc.b $D1
                dc.b $90
                dc.b $69 ; i
                dc.b $B3
                dc.b $31 ; 1
                dc.b $71 ; q
                dc.b $55 ; U
                dc.b $BA
                dc.b $51 ; Q
                dc.b $B2
                dc.b $49 ; I
                dc.b $B1
                dc.b $B3
                dc.b $91
                dc.b $B2
                dc.b   8
                dc.b $45 ; E
                dc.b $B2
                dc.b $41 ; A
                dc.b $B4
                dc.b $32 ; 2
                dc.b   1
                dc.b $12
                dc.b $36 ; 6
                dc.b   1
                dc.b $A6
                dc.b $B1
                dc.b $1E
                dc.b   1
                dc.b $AC
                dc.b $B2
                dc.b   5
                dc.b $10
                dc.b $B1
                dc.b $B1
                dc.b $20
                dc.b $5B ; [
                dc.b $90
                dc.b $2C ; ,
                dc.b   0
                dc.b $B9
                dc.b $B0
                dc.b $D2
                dc.b $50 ; P
                dc.b $68 ; h
                dc.b $11
                dc.b $23 ; #
                dc.b $79 ; y
                dc.b   2
                dc.b $12
                dc.b $A0
                dc.b $E7
                dc.b $90
                dc.b $CF
                dc.b $82
                dc.b $72 ; r
                dc.b $14
                dc.b   0
                dc.b $5B ; [
                dc.b $A2
                dc.b $40 ; @
                dc.b $25 ; %
                dc.b $90
                dc.b $AA
                dc.b $A1
                dc.b $F7
                dc.b $E1
                dc.b $81
                dc.b $43 ; C
                dc.b $C0
                dc.b $C0
                dc.b $D8
                dc.b $95
                dc.b   1
                dc.b $A0
                dc.b   2
                dc.b   5
                dc.b $28 ; (
                dc.b $DE
                dc.b $81
                dc.b $18
                dc.b $99
                dc.b $58 ; X
                dc.b $DD
                dc.b $82
                dc.b $87
                dc.b $58 ; X
                dc.b $F5
                dc.b $50 ; P
                dc.b $B5
                dc.b $51 ; Q
                dc.b   0
                dc.b  $E
                dc.b $C1
                dc.b $BA
                dc.b $81
                dc.b $F0
                dc.b $90
                dc.b $81
                dc.b $31 ; 1
                dc.b $99
                dc.b $12
                dc.b $1A
                dc.b   0
                dc.b $4D ; M
                dc.b $90
                dc.b $83
                dc.b $80
                dc.b $C8
                dc.b $36 ; 6
                dc.b $20
                dc.b $FC
                dc.b $40 ; @
                dc.b   3
                dc.b $A0
                dc.b $10
                dc.b $A2
                dc.b $B0
                dc.b $2C ; ,
                dc.b $C0
                dc.b   1
                dc.b $32 ; 2
                dc.b   0
                dc.b $30 ; 0
                dc.b $C0
                dc.b $A6
                dc.b $E0
                dc.b $31 ; 1
                dc.b   1
                dc.b $E1
                dc.b $D0
                dc.b $BF
                dc.b $21 ; !
                dc.b $28 ; (
                dc.b $D2
                dc.b $69 ; i
                dc.b $D6
                dc.b $E8
                dc.b $D2
                dc.b  $D
                dc.b $53 ; S
                dc.b $3A ; :
                dc.b $C0
                dc.b $34 ; 4
                dc.b $54 ; T
                dc.b $4E ; N
                dc.b $C0
                dc.b $E1
                dc.b $40 ; @
                dc.b $52 ; R
                dc.b $C0
                dc.b $DC
                dc.b $40 ; @
                dc.b $67 ; g
                dc.b $12
                dc.b $34 ; 4
                dc.b $44 ; D
                dc.b $DB
                dc.b $40 ; @
                dc.b $3D ; =
                dc.b $41 ; A
                dc.b $55 ; U
                dc.b $57 ; W
                dc.b $F6
                dc.b   0
                dc.b $28 ; (
                dc.b $B2
                dc.b $40 ; @
                dc.b $FE
                dc.b $70 ; p
                dc.b $AD
                dc.b $41 ; A
                dc.b $87
                dc.b $B1
                dc.b $41 ; A
                dc.b $34 ; 4
                dc.b $B5
                dc.b $4A ; J
                dc.b $A1
                dc.b $92
                dc.b   1
                dc.b $13
                dc.b $AA
                dc.b $95
                dc.b $85
                dc.b $C2
                dc.b $A5
                dc.b $93
                dc.b $A6
                dc.b $95
                dc.b   1
                dc.b $32 ; 2
                dc.b   8
                dc.b $30 ; 0
                dc.b  $F
                dc.b $40 ; @
                dc.b $B9
                dc.b $54 ; T
                dc.b $B2
                dc.b $20
                dc.b $7F ; 
                dc.b $C0
                dc.b $32 ; 2
                dc.b $34 ; 4
                dc.b $51 ; Q
                dc.b $A9
                dc.b $C0
                dc.b $33 ; 3
                dc.b   7
                dc.b $31 ; 1
                dc.b $54 ; T
                dc.b $33 ; 3
                dc.b $68 ; h
                dc.b $C0
                dc.b $AD
                dc.b $C0
                dc.b $B3
                dc.b $C1
                dc.b  $B
                dc.b $51 ; Q
                dc.b   8
                dc.b $31 ; 1
                dc.b $12
                dc.b $AB
                dc.b $50 ; P
                dc.b $37 ; 7
                dc.b $41 ; A
                dc.b $81
                dc.b $C7
                dc.b $B0
                dc.b $78 ; x
                dc.b $98
                dc.b $A0
                dc.b $CA
                dc.b $CF
                dc.b $5C ; \
                dc.b $E3
                dc.b   0
                dc.b $3D ; =
                dc.b $14
                dc.b $E6
                dc.b $CF
                dc.b $F7
                dc.b $CF
                dc.b $BA
                dc.b $66 ; f
                dc.b $81
                dc.b $73 ; s
                dc.b $5A ; Z
                dc.b $A5
                dc.b $C9
                dc.b $84
                dc.b $C1
                dc.b $A2
                dc.b   0
                dc.b   5
                dc.b $B0
                dc.b $CF
                dc.b $70 ; p
                dc.b   9
                dc.b $B0
                dc.b $29 ; )
                dc.b $D1
                dc.b $30 ; 0
                dc.b $B0
                dc.b $97
                dc.b $71 ; q
                dc.b $31 ; 1
                dc.b $D0
                dc.b $C8
                dc.b $70 ; p
                dc.b $B0
                dc.b $DB
                dc.b $70 ; p
                dc.b $BA
                dc.b $A5
                dc.b $92
                dc.b $F7
                dc.b $C3
                dc.b $73 ; s
                dc.b $66 ; f
                dc.b $60 ; `
                dc.b $B5
                dc.b $A0
                dc.b   6
                dc.b $C5
                dc.b $60 ; `
                dc.b $5F ; _
                dc.b $70 ; p
                dc.b   6
                dc.b $9F
                dc.b $71 ; q
                dc.b $9A
                dc.b $70 ; p
                dc.b $83
                dc.b $74 ; t
                dc.b $66 ; f
                dc.b $56 ; V
                dc.b $56 ; V
                dc.b $A8
                dc.b $70 ; p
                dc.b   5
                dc.b $50 ; P
                dc.b $50 ; P
                dc.b $D0
                dc.b   5
                dc.b $57 ; W
                dc.b $D0
                dc.b $66 ; f
                dc.b $54 ; T
                dc.b $D0
                dc.b $10
                dc.b $80
                dc.b $63 ; c
                dc.b $63 ; c
                dc.b $D0
                dc.b $43 ; C
                dc.b $C7
                dc.b   2
                dc.b $81
                dc.b $23 ; #
                dc.b $E9
                dc.b $90
                dc.b   4
                dc.b $F1
                dc.b  $B
                dc.b $80
                dc.b $25 ; %
                dc.b $37 ; 7
                dc.b  $E
                dc.b $80
                dc.b $73 ; s
                dc.b $11
                dc.b $8E
                dc.b $B1
                dc.b $11
                dc.b $CC
                dc.b $EF
                dc.b $32 ; 2
                dc.b $DF
                dc.b $30 ; 0
                dc.b $3B ; ;
                dc.b $FC
                dc.b $FF
                dc.b $A9
                dc.b $D0
                dc.b $EC
                dc.b $EF
                dc.b $CE
                dc.b $C8
                dc.b $30 ; 0
                dc.b $73 ; s
                dc.b $91
                dc.b $30 ; 0
                dc.b $A7
                dc.b $D1
                dc.b $A4
                dc.b $D1
                dc.b $B8
                dc.b $D0
                dc.b $61 ; a
                dc.b $90
                dc.b  $F
                dc.b $FE
                dc.b $76 ; v
                dc.b $90
                dc.b $2E ; .
                dc.b $60 ; `
                dc.b $A0
                dc.b $65
                dc.b $60
                dc.w $1FB0
                dc.b $C2
                dc.b $D0, $21, $61
                dc.b $78 ; x
                dc.b $62, $FE, $7E
                dc.b $31 ; 1
                dc.b $F, 0, $D5
                dc.b $D5
                dc.b $EC, $30, $29
                dc.b $60 ; `
                dc.b $E0, $D0, $E0
                dc.b $30 ; 0
                dc.b $EC, $31, $29
                dc.l $6078920C, $6591B4D1, $EEE07791, $DC30F5D1, $C6D1C0C4
                dc.l $D02A5004, $E1C3D2C3, $D7C8D6EC, $F00AFE31, $E0EA31EF
                dc.l $EA35C231, $ACD0F7D0, $202CE137, $E4CDD948, $EAD8D60F
                dc.l $EDD19A60, $A433E172, $90CF2A50, $CA31ECD7, $30FC00AF
                dc.l $D067E065, $927D9261, $3C77B0BE, $806F3000, $89324310
                dc.l $1FC1DE63, $5E904111, $1DA1A7E0, $9071026D, $269029D
                dc.l $31306102, $75508900, $D8B15B01, $460070A0, $C1E1E9B1
                dc.l $BC01AF03, $3421EA, $B10AD5AD, $62C9C09D, $D04613B1
                dc.l $6120C3E0, $C7048180, $9F00C2E1, $88C6E1C4, $904001F1
                dc.l $C1EFD2ED, $318EE402, $C20179F9, $E11589FD, $E1870EF1
                dc.l $8705FAF2, $92E25000, $AAB00A41, $35002C21, $E82191E0
                dc.l $3601F821, $1030671, $4BC00272, $DA613290, $67B2C925
                dc.l $CEB97104, $AAA098F3, $95F2034A, $9AAA4F3, $7DD3349A
                dc.l $F0B1F27D, $A4A6F000, $BDF247C4, $B6F0C9F2, $C5F4C2F0
                dc.l $D5F235FA, $40B8F29F, $F4E7F0C4, $F2ABF4F8, $300AE9F1
                dc.l $200102FD, $F3F5F10D, $295FA24, $DF403690, $10210188
                dc.l $9026002B, $21242E22, $31002B41, $91025591, $65F2A5F1
                dc.l $4482F123, $1221A22, $5422F00, $444219A0, $8F90D9B2
                dc.l $31027DF1, $5B01F972, $371DC1, $FE710088, $1091118A
                dc.l $D190105A, $111281B0, $E0521204, $5D111EA1, $73D304CD
                dc.l $25D10E1, $C3B000, $81EEE945, $D8E2F0B1, $A3507FD2
                dc.l $19F21DD5, $8A4294, $400EF261, $A1A3507B, $8061A2E1
                dc.l $780FAE1, $5303170, $F102AD06, $E10846F0, $234210D0
                dc.l $7882C003, $54F9917C, $2233B7D2, $2661D4, $D62F1FA1
                dc.l $D264E0BB, $D14511C1, $D180C8D0, $4D1141E1, $28170DD6
                dc.l $DFDE14, $22024211, $CFF032AA, $D14A6075, $E08810D1
                dc.l $31008512, $30E2D936, $D130C531, $8A1170E0, $901000D0
                dc.l $32A5129D, $17DE3185, $1F96157D, $92138070, $77001180
                dc.l $7700CF00, $831078EA, $11187D00, $AFE044F1, $3189F611
                dc.l $FDE0E610, $31037902, $DE00FB70, $3776A03, $A3F11010
                dc.l $210470A2, $F23DF378, $99E01A41, $C80027A, $208201
                dc.l $E4106A01, $B7E03324, $C21003C, $23157A0D, $7681F281
                dc.l $F201DEE9, $E3712540, $2511480, $722D0156, $19166812
                dc.l $37B1E108, $A022C1C0, $3F002A9, $21C6006B, $C0C20011
                dc.l $3802B1B6, $20257122, $280C320, $BB2014C7, $20BF2073
                dc.l $600038CF, $20BE20B2, $805051C0, $A2C06301, $3A21738E
                dc.l $F0039040, $FC73F04F, $D0032765, $EE727636, $3DE03275
                dc.l $F320376E, $F724DED2, $FA0231CA, $F530CCA6, $ECCA57
                dc.l $A60EEA0F, $31CA0F30, $FE1630D1, $AA62E1BA, $D03E11AC
                dc.l $4316ACC, $6623E06A, $AC50102D, $30AEE031, $3017ACE0
                dc.l $AA3630EF, $7190ADD0, $9100379, $96413F52, $39193118
                dc.l $32643751, $3E0BE455, $8360EED8, $40843F95, $3267E000
                dc.l $9A307914, $A3B2B750, $AC80B3B0, $3A410950, $31C0A5
                dc.l $32B2B1D9, $B11152A6, $322141AD, $3F3426C1, $E12DDDF1
                dc.l $20DDDDF5, $20F330A3, $376DF734, $301F77D1, $6F73060
                dc.l $B2FA31D6, $19421924, $3362641, $7F09002B, $406C7033
                dc.l $FCA01140, $32406ED0, $843140C5, $A1677D12, $66924112
                dc.l $4C42AA80, $5141A1D4, $7B9411D6, $684F7945, $D44454F6
                dc.l $8440564F, $834054F4, $444E3D4F, $8741F544, $E444FCD0
                dc.l $CD4A80A7, $4FD1466D, $92C442C1, $11BCD147, $10FC00A2
                dc.l $D1D146C1, $46C54266, $954847A1, $D27DE200, $D5835A01
                dc.l $D5F0AE81, $15A08B90, $C3000C50, $24D6B0E7, $10288700
                dc.l $DD01228B, $21E72004, $90205850, $7723502D, $7178B277
                dc.l $B2CD31C0, $F8044578, $57733A40, $52D02440, $77632736
                dc.l $7732E40, $5A51F726, $D076D0D4, $3BB02A40, $60675036
                dc.l $57507306, $565B5063, $65F5030, $D9A0F677, $50485C50
                dc.l $3F402E41, $F78250DE, $4977E5A3, $EDF77D71, $F6369450
                dc.l $736F63A0, $C6707650, $96709C50, $947073AF, $7163A2BC
                dc.l $21370AB1, $C00118B3, $632F4063, $5B636FA5, $5060377A
                dc.l $50606E50, $83540C4, $50D05130, $14B7E05F, $2184E830
                dc.l $88245014, $100CA079, $FE519CA3, $6616910, $A610C60
                dc.l $F601366, $671A61D0, $1006108, $226F3368, $1E619742
                dc.l $6166A020, $61CAB204, $714EF5B5, $27C101B2, $51D3806A
                dc.l $6170A02A, $EB909972, $61997661, $96F1583F, $60102450
                dc.l $2F650364, $D2B16994, $62C6707F, $608566A2, $6166A661
                dc.l $AC608671, $AE616920, $B261B161, $C634060, $C26A6720
                dc.l $D0456040, $9B604660, $604A60, $8B60AB61, $97BE6100
                dc.l $D670C9B1, $E661A560, $4A61CC06, $5D636150, $A833B037
                dc.l $D15E7109, $69716901, $7077559F, $5700714, $71061471
                dc.l $6934404A, $1E74F611, $709F2071, $2B75797F, $E1803672
                dc.l $1F703470, $33704072, $D8A04271, $970FE41, $4D711C60
                dc.l $5370766F, $673E4100, $73D136D0, $5C7036D1, $24D1A2A1
                dc.l $1270B8A0, $406971B8, $A051D0B1, $A08F7203, $71019310
                dc.l $817890, $E08D749A, $908D742A, $9002E057, $41BEA274
                dc.l $FF338388, $F7AD718F, $A7138381, $A820B270, $885FC155
                dc.l $E08310D1, $42FB44FC, $6357A1F7, $71171B7F, $8F17D0F8
                dc.l $55845000, $A0DAB370, $A1B0E35F, $ED5646A5, $12355337
                dc.l $A86, $C93242D8, $6411EBE2, $2A8F7D20, $A8208133
                dc.l $E946488F, $6699648F, $8759C691, $79030139, $C7BFBC21
                dc.l $3F5330F6, $1C221821, $103D4E1, $B970AE81, $B080B971
                dc.l $B681B872, $187BE81, $C6209600, $C480C780, $B1E0CB80
                dc.l $587CE81, $77D2817F, $217F40C1, $82E18F00, $F289DA81
                dc.l $D881039F, $1497ED86, $FE0299A1, $179F18F, $E95E5E2
                dc.l $5E300760, $D9F4293, $D45F501D, $90446891, $54689085
                dc.l $645A7090, $566F9085, $65779056, $86400AB0, $72858191
                dc.l $56BA8079, $9089907D, $90713379, $9090907D, $90553566
                dc.l $BF700065, $D09B9093, $907F9097, $90A39FB4, $9723D185
                dc.l $757E4156, $C291A460, $C790C890, $757D65D0, $90564556
                dc.l $7455D790, $4145DD90, $9D909E91, $E19F9A90, $54F5916D
                dc.l $4FF99054, $F9AD904F, $77BE9085, $F904A04F, $E76006A0
                dc.l $EB600AA1, $77840EA1, $F46A747E, $4222A128, $A1974077
                dc.l $B37E4E30, $A01D30E4, $7E9810E4, $14921037, $A044DE91
                dc.l $E442AF57, $C055A1CD, $4F59A044, $F9FD900A, $A06664A4
                dc.l $EA062A1, $7766A110, $A0964760, $F9481F61, $72A00FA0
                dc.l $664661E7, $41E481AF, $58E84195, $A1E641EF, $F945A0EF
                dc.l $8030525F, $A1E4A3A0, $9830F9A3, $60FFF510, $366F7B2
                dc.l $A17A60B7, $A47DA2C1, $AFD2A970, $8F513671, $C0909051
                dc.l $87FFF885, $45FFD0, $81F89000, $D480C981, $83FAA148
                dc.l $506F22A4, $14B24519, $B2844155, $85AF0032, $B5474094
                dc.l $4073D245, $A144BF55, $B28242A0, $74D3A091, $65BFA091
                dc.l $5DB464BE, $71549084, $B15BA089, $B387B0FF, $91B35BA0
                dc.l $FF04BE40, $9BB0FA52, $41D14AAD, $BE5146C8, $BF2A4A4C
                dc.l $CAE6B0AC, $E8B1FCEC
dword_51948:    dc.l $B1E7B200, $F3B8ADBF, $B2BD20CF, $31CFF3BC, $F1BF0ECF
                dc.l $D34C33, $CFF24D4D, $CF56C9C9, $7262B3C5, $CF80D6C4
                dc.l $5DB203BD, $9362DD61, $2120F6C1, $32A2FAC1, $20DDA1E4
                dc.l $60D66078, $1D18390, $A860FEC0, $CDA0AFE0, $69E21112
                dc.l $D10040E2, $1120804D, $90F4C10E, $D0F5C183, $BDA0000F
                dc.l $D01B9013, $D02550E7, $111AD585, $91209212, $90208382
                dc.l $D049D183, $8D900B20, $51D00778, $303382D1, $3C40B480
                dc.l $27901FD2, $80EBF0C0, $60962061, $A07FB297, $E0938122
                dc.l $69D21F, $913C8024, $907CD577, $D061D073, $D00D986A
                dc.l $90441882, $D161D20A, $50372004, $1D92DE81, $79469120
                dc.l $620061D6, $617E3100, $B2D10DD0, $B7D005D1, $B360BED1
                dc.l $B066CFD6, $B867E1, $61E0D0BF, $61E2D10B, $62EFDFC1
                dc.l $D20C01EF, $12E9E44F, $20B021E0, $3BB025E0, $1B4E4629
                dc.l $E065452D, $E069B031, $E1816535, $E120E1C3, $C477B024
                dc.l $B079B05E, $1A48E065, $AC10566E, $27104AE1, $94B0C256
                dc.l $E0EE4EE1, $3EB02C50, $92D04223, $F738FE41, $1F114E12
                dc.l $23EED7F4, $E1222111, $123F304E, $F10079E1, $60472B82
                dc.l $BDC27FE0, $9B4091E2, $454250DD, $C239E6A5, $EF36E465
                dc.l $5DE1FFC1, $E14854E0, $C6E556E1, $FFD1EA91, $A1ECCF40
                dc.l $21F4E4E7, $C741ECE1, $AD10E491, $E0F8E120, $8D10B9E6
                dc.l $B9E46AB0, $DF44514, $F7D1EE20, $2DFEFDE1, $99123FA1
                dc.l $47FBFE55, $F7FEE210, $FAE1F5E2, $F1E4E7E5, $EFEFE2E3
                dc.l $E17AE000, $584090E0, $AB702211, $EEE08BF0, $86F08FF0
                dc.l $C3FE4E1F, $3098E097, $F40DF056, $5EA41DF1, $33A04F60
                dc.l $F0A9F0EF, $30E1EF46, $34E14EF5, $21E04AF0, $25E1EE4D
                dc.l $89B1, $85B1C2F1, $C8F222B1, $8442A8F0, $CFF01DE5
                dc.l $8E404E55, $4E99F0DF, $B092F100, $E4F49FF0, $A870EEF2
                dc.l $42121AC5, $11F1B4F1, $289FE207, $F24E2EE, $DCC24C3E
                dc.l $31250F88, $3601DB12, $A1B8ACD8, $414D02B3, $BC97BA5B
                dc.l $A0EE6103, $9454FE69, $399008B, $B071046A, $7902C5
                dc.l $F0934045, $1163F082, $8609FE92, $1E841CE, $E18700BA
                dc.l $D0692D45, $A1046694, $A90569B1, $5C0D380, $9BB09F00
                dc.l $9FB09710, $93B08370, $C901FF00, $9AB1D003, $6E00D704
                dc.l $A7006300, $E102AF00, $6B00E9, $3E501F1, $3ED01F9
                dc.l $2F9F201, $1200F5F2, $913EEF5, $8AF1C873, $C7D15BB0
                dc.l $2214E174, $2915BFA1, $3318C100, $B56A4FDB, $F4B4FE90
                dc.l $455B7690, $565BED46, $56A055B5, $23E054B4, $7477544F
                dc.l $FB5910FF, $FBBAE2B1, $444B00E9, $B0AB5E01, $29306B11
                dc.l $BC6F1015, $66651156, $6911466D, $111FB041, $10008113
                dc.l $5D118913, $81119114, $8A109912, $43102872, $10471065
                dc.l $10FB7911, $FB7D1142, $1103BCFF, $A5115F10, $AA10B910
                dc.l $7D105D11, $1FFC112, $D106CD02, $D112D601, $D813C942
                dc.l $708FC3, $45F9159B, $A20421F3, $E009248F, $F1001222
                dc.l $6FF01C15, $FB04F107, $DD013122, $E1010038, $23EAF01B
                dc.l $30402118, $101612F2, $F5F5F600, $5922D906, $C91FDA15
                dc.l $79067107, $65219123, $803E2199, $22FEF1A2, $71A3233C
                dc.l $30AA23CE, $A021B3, $223E017E, $21641071, $E0B621C4
                dc.l $20924FE0, $45C922C6, $2154D122, $CA214700, $D922C121
                dc.l $B820C622, $B320CC21, $D320AB20, $A25510CE, $EF20DC20
                dc.l $B00888F, $40481188, $9C110CA0, $2314706, $3524810F
                dc.l $37742482, $6DCDCE2D, $30CEEFFC, $33300155, $C7007690
                dc.l $50E04AE0, $2E31B020, $363000F4, $20F921B3, $F061E04E
                dc.l $306BD0FB, $203B820C, $358493D0, $33385532, $7FD16733
                dc.l $3052002F, $532B5327, $511131C6, $8043D185, $31C08000
                dc.l $8A346A35, $6C33BFE0, $3F3042E1, $A43F42E1, $440A023
                dc.l $475D32, $48922583, $F35556A, $40713F97, $3139845B
                dc.l $34F1CEFE, $C1001241, $19001641, $A1850223, $66600750
                dc.l $AA80000B, $5022400F, $50716013, $50264017, $521750FC
                dc.l $1D513C40, $87983223, $7973162B, $9079830E, $50972350
                dc.l $42404F40, $82ED053, $41225197, $2E514540, $6B306143
                dc.l $56CA3123, $37215002, $5DD08835, $40045AD0, $2D40386C
                dc.l $61764061, $DC543071, $DFA882DF, $8F4095DA, $21D27022
                dc.l $1640121B, $2120E270, $1220C740, $1780CB40, $5129D041
                dc.l $9640D340, $99D64196, $DA416563, $DE4135E2, $41944096
                dc.l $31EC40DA, $EB4055EE, $40155AF2, $4045A60F, $25114AA6
                dc.l $D6403D51, $1581D541, $C0D042C4, $40CE41C9, $43C641C1
                dc.l $4245117B, $3AAA2150, $23AA2551, $11804450, $301F5022
                dc.l $29502F51, $2E535406, $510155FA, $D79A6373, $A09A61F0
                dc.l $6BF91699, $E100E4E1, $F1F2B3CC, $A1290915, $2A009154
                dc.l $9F001899, $539600E8, $21EEF59A, $51EC20C3, $1956A2
                dc.l $51B051F5, $65AA51B8, $513E3028, $A1B0E220, $3131FF5D
                dc.l $AEC851, $2008C5, $54D358B2, $5155B651, $C9E01FF0
                dc.l $E8508496, $91E25155, $E651DA90, $F651EE51, $5580D15E
                dc.l $D6A8DE2, $A931FD52, $246F3567, $5606A191, $5FF5D5F0
                dc.l $45103F30, $61F005A0, $1F6155, $105210E1, $1E9AE269
                dc.l $62CCC93C, $63006562, $8EF0E5E1, $9EE18964, $D9F09160
                dc.l $9CB0009C, $B196609D, $6F666440, $F09B61B6, $66A36F00
                dc.l $9BE4D866, $B56BEA6F, $D7687921, $8962087F, $40E0F0D3
                dc.l $F1217527, $A0DFF026, $A15525A4, $1EA4D5, $6A1D7F54
                dc.l $74FF6883, $8B6463, $7900317E, $907E113E, $813E917F
                dc.l $A27F933C, $E13F48C2, $92B27084, $71856530, $430EE83
                dc.l $901A4170, $38E9F044, $34685195, $E1E80000, $C2C29D91
                dc.l $56602680, $9A6047A0, $9CE123E0, $549CE36B, $63EE7631
                dc.l $34FA714F, $F3700324, $FFF7305E, $E0F63150, $81F73869
                dc.l $F1563DA1, $EEF1CA01, $111A70F1, $6C811093, $406E8174
                dc.l $80C24011, $EF407E8F, $8F8F4002, $52A48659, $86B48A1A
                dc.l $47C98899, $17402D09, $D4810555, $D28095DC, $81E28F5B
                dc.l $90D184, $59F982, $9790F0, $193DB80, $890DAC1, $5995550
                dc.l $D09DF80, $5591390, $11910A90, $A76A0005, $25309597
                dc.l $A35C6799, $E293013B, $9457A000, $36A192F0, $4A92419B
                dc.l $6961A12A, $27938D61, $8192E9, $50EF5089, $924B608F
                dc.l $94C1F57C, $B3006A72, $CCCF7565, $4131A450, $C293AB51
                dc.l $CA9200C3, $90C090D2, $928D91D9, $93E19FA3, $2CD29181
                dc.l $5501A289, $9F16A5C1, $9FD692B6, $50660046, $304BB0BD
                dc.l $51C4CFBD, $92CED83F, $E37C6201, $6F7E6266, $A16CA080
                dc.l $616EA150, $E0E1A100, $76A13D31, $43E384A3, $8CAFFE51
                dc.l $6155BB21, $1FE0021, $3C00AAA1, $B0A043F1, $B2A146F1
                dc.l $BD5090, $AF9AA55D, $964F92E1, $AFF2A9CD, $6F28D66A
                dc.l $7E52A254, $F6AD5146, $AD593080, $40DA9038, $B16AA088
                dc.l $603FB147, $6056DE91, $848B069, $A111A156, $46B02F60
                dc.l $1DA17C63, $A15D04, $A041B135, $B1D8A0DA, $91BFA22D
                dc.l $340083B3, $C4518BB2, $26B091B5, $279406A1, $45B10008
                dc.l $A49EA154
                dc.l $E0AFB820, $BBBFB8, $B059B10B, $7FF44AB0, $77D5B131
                dc.l $D0DAB0D6, $B19556DA, $B156DEB1, $46DDB200, $417F04D5
                dc.l $7FE67DFF, $41817180, $6BE119C1, $C16F001D, $C198E033
                dc.l $C135C138, $8211CF22, $CF33CC00, $DBEC1CA, $60A340A1
                dc.l $2A812883, $6D92C1CF, $2CEAD66, $DD3154A0, $C3C1C5C1
                dc.l $8AC5D3C7, $8470626F, $6211E1C1, $778060E0, $7A81EE08
                dc.l $918E619E, $10D9E49B, $E201DF99, $E36BC100, $3C9232C2
                dc.l $A29FD8C3, $CCF24F60, $50603682, $401ED0D6, $F0206042
                dc.l $F074204E, $914E8AF1, $2047F00B, $141D6496, $F081D1CC
                dc.l $5ED05D20, $C89D077, $10554C8F, $D48ED198, $D3ACCF00
                dc.l $52D8C8F3, $99D292D1, $C4DBD4DA
                dc.b $C9, $F8, $E7
                dc.b $D8
                dc.l $A259A665, $42603B30, $46604649, $6146A55F, $B7A0F6A0
                dc.l $A1306F8C, $5E217C52, $22E5785E, $22EE589, $21E18629
                dc.l $E155893E, $E2983BE1, $673FE087, $35E1DB87, $9921E0F7
                dc.l $6625E0F8, $793257E2, $98606F91, $AF766744, $204DE154
                dc.l $85E052E0, $FF55E14F, $59E1545D, $E103554F, $82E08DD0
                dc.l $86E05D22, $D1D24031, $C09CD4A1, $E191D3A9, $E18DD266
                dc.l $23DDDDBF, $F4FDD66D, $DFFDC6E0, $DF19F4CE, $E0AAF04D
                dc.l $D4C40071, $F1662280, $89D395D1, $85D3F3D0, $E8E18AD0
                dc.l $BED14C40, $F1E1A832, $F0D219A4, $4260B8D0, $5EDBF000
                dc.l $B932F9E1, $1CD11BD0, $3EF26654, $7BF18B7, $C012F0E3
                dc.l $E6BAE015, $F17C100B, $F0EC4F01, $F524004F, $717C942E
                dc.l $956955E7, $9B65E300, $BEBF8FFC, $D13EC1CF, $D2CFE3CC
                dc.l $F4179B02, $A05AF1D1, $B06DD1F2, $F5C601FF, $33B06510
                dc.l $D4E0F6FF, $7089CB4, $EF980127, $1187009, $CF2D03C4
                dc.l $E0AF3509, $3402D921, $6A2200FB, $610EA199, $6A918FED
                dc.l $C1F07073, $1750182, $BE81224B, $3168C183, $F9407E9
                dc.l $F20F2AB3, $6100B3A1, $A500EF, $8740C700, $28D580A5
                dc.l $D181FE, $910FBD, $9AC0042, $CA030FBC, $1D3025F, $D9030F
                dc.l $727030D6, $1B80053, $91E9005E, $EEE600E7, $18E601
                dc.l $609719B1, $45E40510, $41413F0, $800410BD, $600413E1
                dc.l $F7DE611A, $8118F3E5, $42EF00E4, $6ED118F6, $5C03D980
                dc.l $8C08123, $808F380, $BF824B12, $80501B43, $10338989
                dc.l $61106210, $89845E0, $65112598, $6611996F, $10631198
                dc.l $95406110, $6C4D5073, $109C9C82, $1299CC87, $1349CC8D
                dc.l $108A11C9, $83119610, $C9951206, $46118880, $A2104810
                dc.l $BE82AA13, $5B110108, $B311B216, $5111C111, $C086C816
                dc.l $481160C7, $13A21163, $10A91164, $10088960, $11006F10
                dc.l $65124211, $E811EF10, $DB106111, $82165006, $22821044
                dc.l $E0092289, $A23C977, $10001220, $B610E311, $E510F410
                dc.l $2220B411, $FB1100F6, $1125232E, $22A9121E, $20801042
                dc.l $22751000, $74107E11, $71115320, $4E204920, $4D216E11
                dc.l $C03C2143, $12D71647, $12DB1364, $2900014B, $34551
                dc.l $93CD323E, $50774620, $71984C40, $DF30CA40, $222702BE
                dc.l $80FF7955, $34322155, $5348FD32, $FA403478, $11145397
                dc.l $FEE4C045, $39A55114, $546A0B54, $11B820A4, $BB2021DC
                dc.l $28005CF6, $8F906E3, $9FE69CCF, $EF2FCE50, $73D0D1B0
                dc.l $4556D1B1, $660A0210, $3124A2E5, $FE2170AD, $E1BE6022
                dc.l $31EBE0CE, $E44F3532, $F667C14F, $5472D0BB, $4FEBBB6B
                dc.l $BBFE4730, $454630B4, $564D31C1, $664A304F, $3055304B
                dc.l $305931BB, $AA21AF3F, $30FF2030, $106530EE, $64313332
                dc.l $C072D1DF, $51D19075, $D26ED046, $31BBFB0C, $82314931
                dc.l $BBFF4631, $77308A30, $4E9200EF, $A3A8A102, $3FEE989C
                dc.l $5176307A, $92C65180, $24B04801, $C631EC50, $51018461
                dc.l $54004540, $6FB051B2, $9C329636, $31949F30, $8F1EF10B
                dc.l $7778F730, $87B2F1D2, $B1B85057, $B085523E, $B0653650
                dc.l $7400C40, $B4028AA, $E418812, $41881641, $88E6B165
                dc.l $2121166, $254380F0, $3CF18370, $F6311811, $CEDF01E
                dc.l $125442B6, $7066D01B, $40454226, $6CE0E288, $97C04A40
                dc.l $66494102, $344E2, $2F305B90, $BFF17FC0, $59412641
                dc.l $41305D, $4121423B, $4023452E, $4147404D, $20004F40
                dc.l $43404641, $60808141, $41425B40, $4344004D, $42CE3017
                dc.l $30354961, $C36156F1, $320BF008, $92405546, $39C1E261
                dc.l $4665426D, $42BD3400, $E34FF443, $28961E03, $3C818193
                dc.l $3243DBB0, $42B145F4, $55AA2C5E, $18B29D91, $54724184
                dc.l $445FD92A, $C9921165, $5770560D, $21C9229E, $11988F11
                dc.l $7B511521, $C96A1093, $20007010, $87209051, $58256B10
                dc.l $9C567D11, $B0710B80, $99A51009, $5F125F11, $9750B050
                dc.l $202B24AC, $12BC505B, $12C65100, $2B214E13, $D0BE107A
                dc.l $24E15FD3, $13872520, $897792D1, $5099FC50, $F2542206
                dc.l $60F57000, $8804C0AC, $81FA7078, $1269E75F, $264279A
                dc.l $366028F8, $502388F8, $51336326, $FE466196, $299696
                dc.l $2799424F, $60775268, $60213264, $3C7276BB, $F0FF6670
                dc.l $7760670, $77600506, $6C600078, $60A87145, $2241267A
                dc.l $11159582, $61598A61, $958721FD, $80976001, $95E4F84D
                dc.l $9112A22C, $51919322, $146FFC28, $D3476D2, $2C30EE85
                dc.l $A0CE2381, $D1650030, $301ED128, $F66E724E, $165D06E
                dc.l $71B13910, $24312E30, $29310071, $CE303210, $51DE40A0
                dc.l $6A40FCD0, $76403B51, $21719425, $71996A29, $71992D71
                dc.l $94317194, $492D70D6, $9C904446, $BFD16489, $A0464F26
                dc.l $DF6064FF, $27703C30, $664F7054, $70044B01, $5671FF61
                dc.l $31E86017, $70E860B9, $61A22E31, $4413706F, $70667144
                dc.l $B962E754, $72719961, $46F2656F, $3F514F59, $F0C14638
                dc.l $C1C1E08A, $713E304A, $1F77456, $7770F977, $A37197A2
                dc.l $70F7FF50, $82849079, $AA70A070, $AE70B5A0, $B270FE01
                dc.l $5EAD7092, $713240C1, $E19A7149, $3C271E2, $1B53745A
                dc.l $71AF71D9, $30EEF779, $885BF1C0, $706BD079, $3200B170
                dc.l $5A90FF09, $F96F30F3, $72EEF870, $1A00A970, $9EF17CB7
                dc.l $70FE6099, $97754469, $5815434, $700A8066, $D80742B
                dc.l $70991480, $6158097, $5FB14118, $53218103, $10FF0250
                dc.l $2A800780, $2E80F961, $5FFD6145, $1B7052FB, $70FEF272
                dc.l $C50F93B, $3129CE21, $BD8966C1, $79EE5FF2, $588045EA
                dc.l $92E06919, $80975360, $66679980, $61800D80, $65819A60
                dc.l $6A809660, $5B609706, $71817779, $82704171, $40703D81
                dc.l $4970C042, $70514046, $702370E6, $E022705A, $ACE61D80
                dc.l $6AAA2671, $84E0E4F7, $97845681, $B870F77F, $604FC07D
                dc.l $80BF7027, $3572A780, $927D6179, $277E61B7, $81541280
                dc.l $6A6174C5, $8544FE31, $4CCA81DC, $D480B370, $CC7727EF
                dc.l $E045A636, $9A804CAA, $9E80CCCA, $E2806650, $10E680C2
                dc.l $D0EA802E, $E1AAF595, $F830B981, $FD32F6, $B23F60FE
                dc.l $B20F920E, $903F211B, $92D98FBC, $8047F092, $7443F079
                dc.l $24D62790, $774EF490, $776BF0EC, $740FEECE, $CE8E3291
                dc.l $5B910871, $17722043, $922F322F, $31667266, $71EC6E71
                dc.l $36301099, $7055601A, $80039096, $7C816791, $6191E06D
                dc.l $94669075, $9461908D, $202FFF97, $6829278, $82E7708A
                dc.l $9281911F, $80939218, $8E906390, $9B90EF4E, $6F710C10
                dc.l $DC41015E, $24111410, $1630AA90, $ACA05D80, $251200BD
                dc.l $621191AA, $516990C5, $951095D3, $98639111, $88679085
                dc.l $90E59178, $6291EC92, $65920197, $F5926192, $83903FD0
                dc.l $1A28B90, $7A40082, $9110A38A, $9118A319, $9527A781
                dc.l $4635A2B0, $8D421594, $43A88E40, $87664F41, $5621E24D
                dc.l $7091C2B5, $F0649055, $6B902870, $8066808F, $8151401A
                dc.l $310BF15C, $A276A065, $DB6083, $C3C9B2DB, $3084A4B9
                dc.l $C3A3B140
                dc.l $F0003AD5, $91AEB0AF, $C1AF63F2, $CD216EF1, $6EF2227E
                dc.l $F1EC67E1, $E4A0BF90, $CABF61EC, $A040F181, $DDD1F4A7
                dc.l $7DA00241, $B2F16572, $19B6515, $3B1157E, $DA6012B9
                dc.l $FA59AA22, $B081B1CC, $FCF4A1FC, $310025, $B332B9C9
                dc.l $F345BF33, $FCE6F326, $F5ADCE00, $1F02DA71, $EE0082B1
                dc.l $58525FD0, $9FC00E10, $4957196, $B14F6E71, $1E71A0BB
                dc.l $2B1073CC, $6C59188, $3806C2C5, $B00AC003, $CC0DC104
                dc.l $DEB07000, $23E0BFF1, $BAB97036, $9001C6EF, $22323383
                dc.l $DC21232, $130610C3, $3343F460, $9A2022C0, $61020660
                dc.l $73123529, $C9206770, $6740C3, $A81480C6, $8049C167
                dc.l $71610775, $61070079, $6158C07D, $91D52A89, $C3A2C5BD
                dc.l $B218D200, $C36F2BE0, $EC81DF61, $6EA09480, $82D080C2
                dc.l $60F8A571, $C3F8E096, $D1D1D566, $EEB26154, $22B1F482
                dc.l $65F680C6, $C1D165B2, $C022CBCD, $5CC2D494, $C2E880C6
                dc.l $EBC1BEC1, $44EEC1F7, $C66CFDC5, $EAC208D0, $6CE6C311
                dc.l $CC0ED1CB, $683610E6, $8971D741, $4E02026, $D1A29004
                dc.l $E0E7602F, $D0EE32D1, $1CB0943D, $913AD166, $3ED0E6BC
                dc.l $C0BDC1EE, $21E58FF5, $55D905D1, $60D16E4A, $D2604010
                dc.l $2E1094B0, $55DA9732, $F44B02C1, $E287D304, $11108ED0
                dc.l $E58DD535, $41F67079, $727CC208, $FA702801, $21D1E5CE
                dc.l $22CA257D, $D2FD70A0, $E0E0B7B8, $6BB297A0, $8D014DA3
                dc.l $90E401D5, $D9D110E2, $C4D77DD3, $1DF1D2E0, $F6D018FC
                dc.l $C2F5D257, $90ED5D01, $E292D007, $E0634EE4, $3E411EA
                dc.l $F5D26DD6, $F8D08621, $E2DDD6CA, $E0F5D32D, $E12AE36D
                dc.l $A0958021, $8ECDC033, $80C9C0C5, $60525FA9, $AC55E12B
                dc.l $E1D825E1, $8862E187, $303CE0C2, $903BE0DE, $9066D217
                dc.l $906AE1A7, $77D628C1, $80F882AA, $5DE0EE30, $9B8034D0
                dc.l $67A04673, $45468D81, $2271A879, $A15142D2, $804EDE91
                dc.l $4E0E91E2, $AAAE1F2, $AEE518B6, $E6A6E1BD, $E0C6E016
                dc.l $C1E07878, $C5E188C9, $E1D0E1AB, $1000D5E6, $3670E870
                dc.l $3D723971, $E2E03F70, $E2E10057, $F257F0AB, $90DF814F
                dc.l $91CFD19E, $C0A99000, $8B807B30, $59F1DD41, $9F18780
                dc.l $EF03981, $9EF8681, $DE05EB5, $C0AE9043, $F0AF9000
                dc.l $2790E6A0, $40906AF1, $6CF13790, $31F22511, $38F09E
                dc.l $31FA7008, $529B0145, $F107804F, $F00008F1, $90B1FF45
                dc.l $E637EFD3, $ADAFCE81, $A0F16388, $4FF930A0, $40E3908F
                dc.l $FE8AF151, $FE8EF0FB, $3092F144, $96F14471, $E6A21AE
                dc.l $12C8B055, $FFB03555, $C2F07EBA, $20433541, $224354C1
                dc.l $F0EB4541, $C5F045C1, $F1452334, $E131FD27, $EA2AA81
                dc.l $8EF07711, $81A2EDF0, $711E9163, $A05300F7, $21C65349
                dc.l $212BC009, $6221200, $206A66DC, $500306DD, $220030E0
                dc.l $290C2702, $23003DB1, $366F67F, $A173A00E, $702BF04B
                dc.l $5FBC300, $BAC25FD3, $11D2670F, $1DD5F0D3, $B560EE70
                dc.l $6FF5DD54, $4F89005F, $4F8501C0, $4E80B070, $94046AC5
                dc.l $E5DFF6D8, $D84E003E, $D1C10057, $F0C5020B, $5192F020
                dc.l $A06CE092, $4EA1680E, $925EC411, $14A0A7F2, $8100A8F1
                dc.l $BB0D3E0, $EF04DC00, $EB0089F0, $EB00223A, $E18825E0
                dc.l $6BE1D500, $7879E1D4, $10178D8, $11310CA, $901710AE
                dc.l $E0DA018A, $F0000C92, $9922B1F, $3C13CFE0, $FC01FE00
                dc.l $C69000CF, $E0411046, $1006953F, $125DC113, $1025C200
                dc.l $6416FB00, $A3F1A2F2, $6D11F507, $1E13BEE1, $4971871F
                dc.l $5D1117C9, $819A1718, $58110181, $A0125C13, $3A16F101
                dc.l $DB944F13, $C7E000A5, $1D9D13E2, $13D911D0, $E0E819DD
                dc.l $11EA0000, $5B123818, $B813CB13, $17279A13, $D913A412
                dc.l $80F801BF, $F09F12DD, $12B814FE, $11221081, $963EA182
                dc.l $12492121, $2FA1B0F1, $82818251, $235720AE, $803B16D6
                dc.l $11A2E177, $15128B11, $213B6077, $ABF03E60, $1500087B
                dc.l $11812F17, $2811D5E1, $331D5015, $22120B88, $8440A181
                dc.l $6DC302B1, $734077C0, $217077, $C1C92169, $4150D076
                dc.l $429E0573, $BCA201B2, $F57CB381, $20AF122, $17F02211
                dc.l $2E5B407D, $C7A8C1CA, $5DE15EE0, $183189CE, $2A7102F1
                dc.l $6E2C814B, $F27E414F, $AD9012, $F134303D, $F1A5D201
                dc.l $6E2000B, $A0493F, $5A301B60, $20F6F38, $33160033
                dc.l $406D616C, $62843F95, $36912AD5, $12578C2F, $549C30AD
                dc.l $117FB111, $6FA8116F, $B1315280, $F176D431, $D3327FEE
                dc.l $F16FE031, $37FF6D2, $31C430D7, $30C43150, $70DE31A0
                dc.l $4EC0E330, $F4314500, $EA3166EE, $316726F2, $3467FFE3
                dc.l $3007A07F, $7FF17FF2, $D832B5, $BAF96290, $71B4BB22
                dc.l $10CFB041, $4A55644E, $42445342, $E45842EE, $5D4A08D9
                dc.l $D13B316B, $4011B1B0, $74407540, $7841107A, $409D0247
                dc.l $3245311F, $611A6516, $1EA6D1E, $EE11114, $AF41111D
                dc.l $B44100B6, $406813FE, $D1B64005, $10C042B5, $41CC41C4
                dc.l $CA40B941, $16914E71, $13EE0388, $21004B10, $CE504610
                dc.l $C1B1F541, $904F6E11, $4F20A8A7, $F77E21E3, $4312D541
                dc.l $189E4128, $2651C3, $104C211C, $522F5037, $510112C6
                dc.l $41844550, $911812B, $42204B, $51455066, $12104A
                dc.l $50D0104E, $50CA11B0, $21D013B8, $17826922, $112B2317
                dc.l $9350214D, $50F94182, $C6E119, $11132C3D, $512E20C5
                dc.l $E132505F, $12807720, $1650BC80, $7F10E710, $B550AC10
                dc.l $718CA950, $B7117144, $D010C350, $1F207215, $24F0112E
                dc.l $CD511FD1, $5B7D5478, $100984BF, $B12A7184, $9DE12172
                dc.l $9DE2F952, $403E231E, $43DD9023, $71C3D0C3, $22545CA0
                dc.l $90E017, $608ED09D, $80BD5070, $A0C7501F, $6040F152
                dc.l $2C65CD20, $95E09080, $1A606572, $A0EA3660, $47D25164
                dc.l $16101F65, $48A44760, $3760884C, $6049601F, $7AA0588B
                dc.l $1F165661, $155661C6, $22AE3156, $3C6631E0, $D15156DD
                dc.l $D76F6C63, $D081E470, $C067D021, $3283606D, $D152DDEE
                dc.l $467D06F, $D0566EB2, $59400F60, $A5618C60, $105D4087
                dc.l $60AE608B, $61643730, $B6608302, $4242E5F4, $C3AFE101
                dc.l $3EA3BAF4, $83EA61A4, $542010C0, $A5F03F, $C0822101
                dc.l $2094FA61, $3E51724D, $A1200271, $F46087B5, $320C7078
                dc.l $FD608783, $137077EA, $F961970F, $70001271, $73100C
                dc.l $F7641E71, $31FA65, $35722671, $C702788, $3221F260
                dc.l $26702119, $9547A26, $9A903220, $B2706270, $886571E9
                dc.l $50B580, $32A1E790, $1E9089B0, $F18931A1, $BF890277
                dc.l $988823CC, $91285086, $7F977450, $7F5A7402, $B67123BA
                dc.l $7114A076, $B87687CE, $71797B20, $6A707274, $9690BE
                dc.l $71AFF0D5, $B1E57FF6, $75AE79F6, $60AACE70, $82D17172
                dc.l $D2719216, $8097D182, $D7711A70, $B3508900, $707998D5
                dc.l $857078, $BD708728, $80023745, $97FF6179, $35802A80
                dc.l $B9718774, $71201C80, $BD212B80, $15918370, $79338065
                dc.l $70442680, $617023F9, $1010804E, $20200000
