; ---------------------------------------------------------------------------
; Lava Powerhouse: rom_level_data_FG_tile_layout_lava_powerhouse
; FG tile layout: uncompressed grid of tile brush words.
; IDA's labels and strings in here are brush words misread as data.
; Shared by spinball.asm, spinball_eu.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

rom_level_data_FG_tile_layout_lava_powerhouse:     dc.w 0                  ; DATA XREF: ROM:000BFC04↓o
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.l byte_20003
                dc.l byte_40004+1
                dc.b   8
                dc.b 6, 0, 7
                dc.l $70007
                dc.l $80808
                dc.l $8070807, $8070006, $8050804, $8030802
                dcb.l 7,$8000801
                dc.l $800000A
                dcb.l 7,$B000A
                dc.l $C0003, $D000E, $F0010, $110012, $130813, $8120814
                dc.l $810080F, $80E080D, $803080C
                dcb.l 7,$80A080B
                dc.l $80A0015
                dcb.l 7,$160015
                dc.l $160003, $170018
dword_76550:    dc.l $19001A            ; DATA XREF: ROM:0000CB10↑o
                dc.b 0
byte_76555:     dc.b $1B, 0, 9          ; DATA XREF: ROM:0000D294↑o
                                        ; ROM:0001BC84↑o
dword_76558:    dc.l $1C081C, $9081D    ; DATA XREF: ROM:0001BBB4↑o
dword_76560:    dc.l $81A0819           ; DATA XREF: ROM:0000F3B8↑o
                dc.b 8, $18, 8
byte_76567:     dc.b $17                ; DATA XREF: ROM:00008364↑o
                                        ; ROM:00008570↑o
                dc.l $8030816
                dcb.l 7,$8150816
                dc.l $815001E
                dcb.l 7,$1F001E
                dc.l $1F0003, $40020, $210022, $8230024, $90009, $8240025
                dc.l $8220821, $8200804, $803081F
                dcb.l 7,$81E081F
                dc.l $81E0000
                dcb.l 5,$10000
off_76600:      dc.l $10000          ; DATA XREF: ROM:0000F348↑o
                dc.l $10000
                dc.l byte_20003
                dc.l $D0026
                dc.l $270822, $280029, $2A082A, $8290828, $220827, $826080D
                dc.l $8030802
                dcb.l 7,$8000801
                dc.l $800000A
                dcb.l 2,$B000A
                dc.b 0
byte_76655:     dc.b $B, 0              ; DATA XREF: ROM:0000996C↑o
byte_76657:     dc.b $A                 ; DATA XREF: ROM:000089E8↑o
                dc.l $B000A
                dc.l $B000A
off_76660:      dc.l $B000A         ; DATA XREF: ROM:0000F35C↑o
                dc.l $B000A
                dc.l $C0003
                dc.l $2B002C
dword_76670:    dc.l $2D002E            ; DATA XREF: ROM:0000D3F0↑o
                dc.b 0, $2F, 0
byte_76677:     dc.b $30                ; DATA XREF: ROM:00003698↑o
                dc.l $90009
                dc.l $830082F, $82E082D, $82C082B, $803080C
                dcb.l 7,$80A080B
                dc.l $80A0015
                dcb.l 3,$160015
                dc.b 0, $16
word_766BA:     dc.w $15                ; DATA XREF: ROM:00007E74↑o
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $31
                dc.b   0
                dc.b $32, 0, $33
                dc.b   0
                dc.b $34, 0, $35
                dc.b   0
                dc.b $36, 0, 9
                dc.l $90009
                dc.l $90836
                dc.b   8
                dc.b $37, 8, $38
                dc.b   8
                dc.b $33, 8, $32
                dc.b   8
                dc.b $31, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 0, $1E
                dcb.l 7,$1F001E
                dc.l $1F0039, $3A003B, $3C0009, $3D003E, $90009, $83E083D
                dc.l $9083F, $83B083A, $839081F
                dcb.l 7,$81E081F
                dc.l $81E0000
                dc.b 0
                dc.b 1
                dcb.b 2,0
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.l dword_20024+$1C
                dc.b   0
                dc.b $41, 0, $42
                dc.b   0
                dc.b $43, 0, $44
                dc.b   0
                dc.b $45, 0, $46
                dc.b   0
                dc.b $47, 0, $48
                dc.b   0
                dc.b $49, 0, $4A
                dc.l $9004B
                dc.b   8
                dc.b $42, 8, $41
                dc.b   8
                dc.b $40, 8, 2
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dc.l $A00
                dc.b $B, 0, $A
                dc.l $B000A
                dc.l $B000A
                dc.l $B000A
                dc.l $B000A
                dc.l $B000A
                dc.l $B000A
                dc.l $C004C
                dc.b   0
                dc.b $4D, 0, $4E
                dc.b   0
                dc.b $4F, 0, $50
                dc.b   0
                dc.b $51, 0, $52
                dc.l $90009
                dc.l $90009
                dc.l $90053
                dc.b   8
                dc.b $4E, 8, $4D
                dc.b   8
                dc.b $4C, 8, $C
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $54, 8, $31
                dc.b   0
                dc.b $55, 0, $56
                dc.b   0
                dc.b $57, 0, $58
                dc.l $90059
                dc.b   0
                dc.b $5A, 0, $5B
                dc.b   0
                dc.b $5C, 0, $5D
                dc.b   0
                dc.b $5E, 0, $5F
                dc.b   0
                dc.b $60, 0, 9
                dc.b   0
aAWVU:          dc.b 'a',8,'W',8,'V',8,'U',0
                dc.b $31, 8, $54
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 0, $1E
                dc.b   0
                dc.b $1F, 0, $1E
                dc.b   0
                dc.b $1F, 0, $1E
                dc.b   0
                dc.b $1F, 0, $1E
                dc.b   0
                dc.b $1F, 0, $1E
                dc.b   0
                dc.b $1F, 0, $1E
                dc.b   0
                dc.b $1F, 0, $1E
                dc.b   0
                dc.b $62, 8, $31
                dc.b   0
                dc.b $63, 0, $64
                dc.b   0
                dc.b $65, 0, $66
                dc.b   0
                dc.b $67, 0, $68
                dc.b   0
                dc.b $69, 0, $6A
                dc.b   0
                dc.b $6B, 0, $6C
                dc.b   0
                dc.b $6B, 0, $6D
                dc.b   0
                dc.b $6E, 0, $6F
                dc.b   0
aPEDC:          dc.b 'p',8,'e',8,'d',8,'c',0
                dc.b $31, 8, $62
                dc.b   8
                dc.b $1E, 8, $1F
                dc.b   8
                dc.b $1E, 8, $1F
                dc.b   8
                dc.b $1E, 8, $1F
                dc.b   8
                dc.b $1E, 8, $1F
                dc.b   8
                dc.b $1E, 8, $1F
                dc.b   8
                dc.b $1E, 8, $1F
                dc.b   8
                dc.b $1E
                dcb.b 2,0
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.b   0
                dc.b $71, 8, $31
                dc.b   0
                dc.b $72, 0, $73
                dc.b   0
                dc.b $74, 0, $75
                dc.b   0
                dc.b $76, 0, $77
                dc.b   0
                dc.b $78, 0, $79
                dc.b   0
                dc.b $7A, 0, $7B
                dc.b   0
                dc.b $7A, 0, $7C
                dc.b   0
                dc.b $7D, 0, $7E
                dc.b   8
                dc.b $7F, 8, $74
aSR:            dc.b 8,'s',8,'r',0
a1Q:            dc.b '1',8,'q',8,0
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dc.l $A00
                dc.b $B, 0, $A
                dc.l $B000A
                dc.l $B000A
                dc.l $B000A
                dc.l $B000A
                dc.l $B000A
                dc.b   0
                dc.b $80, 8, $31
                dc.b   0
                dc.b $81, 0, $82
                dc.b   0
                dc.b $83, 0, $84
                dc.b   0
                dc.b $85, 0, $86
                dc.b   0
                dc.b $87, 0, $88
                dc.l $90009
                dc.b   0
                dc.b $89, 0, $8A
                dc.b   0
                dc.b $8B, 0, $8C
                dc.b   8
                dc.b $84, 8, $83
                dc.b   8
                dc.b $82, 8, $81
                dc.b   0
                dc.b $31, 8, $80
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $54, 8, $31
                dc.b   0
                dc.b $8D, 0, $8E
                dc.b   0
                dc.b $8F, 0, $90
                dc.b   0
                dc.b $91, 0, $92
                dc.b   0
                dc.b $93, 0, $94
                dc.l $90009
                dc.b   0
                dc.b $95, 0, $96
                dc.b   0
                dc.b $90, 0, $91
                dc.b   8
                dc.b $90, 8, $8F
                dc.b   8
                dc.b $8E, 8, $8D
                dc.b   0
                dc.b $31, 8, $54
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 0, $1E
                dc.b   0
                dc.b $1F, 0, $1E
                dc.b   0
                dc.b $1F, 0, $1E
                dc.b   0
                dc.b $1F, 0, $1E
                dc.b   0
                dc.b $1F, 0, $1E
                dc.b   0
                dc.b $97, 0, $1E
                dc.b   0
                dc.b $98, 0, $1E
                dc.b   0
                dc.b $99, 0, $9A
                dc.b   0
                dc.b $9B, 0, $9C
                dc.b   0
                dc.b $9D, 0, $9E
                dc.b   0
                dc.b $9F, 0, $A0
                dc.b   0
                dc.b $A1, 0, $92
                dc.l $90009
                dc.b   8
                dc.b $92, 8, $A1
                dc.b   8
                dc.b $A0, 8, $9F
                dc.b   8
                dc.b $9E, 8, $9D
                dc.b   8
                dc.b $9C, 8, $9B
                dc.b   8
                dc.b $9A, 8, $99
                dc.b   8
                dc.b $1E, 8, $98
                dc.b   8
                dc.b $1E, 8, $97
                dc.b   8
                dc.b $1E, 8, $1F
                dc.b   8
                dc.b $1E, 8, $1F
                dc.b   8
                dc.b $1E, 8, $1F
                dc.b   8
                dc.b $1E, 8, $1F
                dc.b   8
                dc.b $1E
                dcb.b 2,0
                dc.l $10000
                dc.l $10000
                dc.l $10000
                dc.b   0
                dc.b $71, 8, $31
                dc.b   0
                dc.b $A2, 0, $A3
                dc.b   0
                dc.b $A4, 0, $A5
                dc.b   0
                dc.b $A6, 0, $A7
                dc.b   0
                dc.b $A8, 0, $A9
                dc.b   0
                dc.b $AA, 0, $AB
                dc.b   0
                dc.b $AC, 0, $AD
                dc.b   0
                dc.b $AE, 0, $AF
                dc.b   0
                dc.b $B0, 8, $B0
                dc.b   8
                dc.b $AF, 8, $AE
                dc.b   8
                dc.b $AD, 8, $AC
                dc.b   8
                dc.b $AB, 8, $AA
                dc.b   8
                dc.b $A9, 8, $A8
                dc.b   8
                dc.b $A7, 8, $A6
                dc.b   8
                dc.b $A5, 8, $A4
                dc.b   8
                dc.b $A3, 8, $A2
                dc.b   0
a1Q_0:          dc.b '1',8,'q',8,0
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dcb.b   1,0                    ; align 2
                dc.w $801
                dc.b   8
                dc.l $A00
                dc.b $B, 0, $A
                dc.l $B000A
                dc.l $B000A
                dc.b   0
                dc.b $B1, 0, $B2
                dc.b   0
                dc.b $B3, 0, $B4
                dc.b   0
                dc.b $B5, 0, $B6
                dc.b   0
                dc.b $B7, 0, $B8
                dc.b   0
                dc.b $B9, 0, $BA
                dc.b   0
                dc.b $AA, 0, $BB
                dc.b   0
                dc.b $BA, 0, $BC
                dc.b   0
                dc.b $BD, 0, $BE
                dc.b   0
                dc.b $BF, 8, $BF
                dc.b   8
                dc.b $BE, 8, $BD
                dc.b   8
                dc.b $BC, 8, $BA
                dc.b   8
                dc.b $BB, 8, $AA
                dc.b   8
                dc.b $BA, 8, $B9
                dc.b   8
                dc.b $B8, 8, $B7
                dc.b   8
                dc.b $B6, 8, $B5
                dc.b   8
                dc.b $B4, 8, $B3
                dc.b   8
                dc.b $B2, 8, $B1
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 8, $B
                dc.b   8
                dc.b $A, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $15
                dc.b   0
                dc.b $16, 0, $C0
                dc.b   0
                dc.b $C1, 0, $C2
                dc.b   0
                dc.b $C3, 0, $C4
                dc.b   0
                dc.b $C5, 0, $C6
                dc.b   0
                dc.b $C7, 0, $C8
                dc.b   0
                dc.b $C9, 0, $CA
                dc.b   0
                dc.b $AA, 0, $CB
                dc.b   0
                dc.b $CC, 8, $CC
                dc.b   0
                dc.b $CD, 0, $CE
                dc.b   0
                dc.b $BF, 8, $BF
                dc.b   8
                dc.b $CE, 8, $CD
                dc.b   0
                dc.b $CC, 8, $CC
                dc.b   8
                dc.b $CB, 8, $AA
                dc.b   8
                dc.b $CA, 8, $C9
                dc.b   8
                dc.b $C8, 8, $C7
                dc.b   8
                dc.b $C6, 8, $C5
                dc.b   8
                dc.b $C4, 8, $C3
                dc.b   8
                dc.b $C2, 8, $C1
                dc.b   8
                dc.b $C0, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 8, $16
                dc.b   8
                dc.b $15, 0, $1E
                dc.b   0
                dc.b $1F, 0, $1E
                dc.b   0
                dc.b $1F, 0, $1E
                dc.b   0
                dc.b $1F, 0, $CF
                dc.b   0
                dc.b $D0, 0, $D1
                dc.b   0
                dc.b $D2, 0, $D3
                dc.b   0
                dc.b $D4, 0, $D5
                dc.b   0
                dc.b $D6, 0, $D7
                dc.b   0
                dc.b $D8, 0, $D9
                dc.b   0
                dc.b $DA, 0, $DB
                dc.b   0
                dc.b $DC, 8, $DC
                dc.b   0
                dc.b $DD, 0, $DE
                dc.b   0
                dc.b $DF, 8, $DF
                dc.b   8
                dc.b $DE, 8, $DD
                dc.b   0
                dc.b $DC, 8, $DC
                dc.b   8
                dc.b $DB, 8, $DA
                dc.b   8
                dc.b $D9, 8, $D8
                dc.b   8
                dc.b $D7, 8, $D6
                dc.b   8
                dc.b $D5, 8, $D4
                dc.b   8
                dc.b $D3, 8, $D2
                dc.b   8
                dc.b $D1, 8, $D0
                dc.b   8
                dc.b $CF, 8, $1F
                dc.b   8
                dc.b $1E, 8, $1F
                dc.b   8
                dc.b $1E, 8, $1F
                dc.b   8
                dc.b $1E, 8, $31
                dc.b   0
                dc.b $E0, 8, $31
                dc.b   0
                dc.b $E1, 0, $E2
                dc.b   0
                dc.b $E3, 0, $E4
                dc.b   0
                dc.b $E5, 0, $E6
                dc.b   0
                dc.b $E7, 0, $E8
                dc.b   0
                dc.b $E9, 0, $EA
                dc.b   0
                dc.b $EB, 0, $EC
                dc.b   0
                dc.b $ED, 0, $EE
                dc.b   0
                dc.b $EF, 0, $F0
                dc.b   0
                dc.b $F1, 8, $F1
                dc.b   0
                dc.b $F2, 0, $F3
                dc.b   0
                dc.b $F4, 8, $F4
                dc.b   8
                dc.b $F3, 8, $F2
                dc.b   0
                dc.b $F1, 8, $F1
                dc.b   8
                dc.b $F0, 8, $EF
                dc.b   8
                dc.b $EE, 8, $ED
                dc.b   8
                dc.b $EC, 8, $EB
                dc.b   8
                dc.b $EA, 8, $E9
                dc.b   8
                dc.b $E8, 8, $E7
                dc.b   8
                dc.b $E6, 8, $E5
                dc.b   8
                dc.b $E4, 8, $E3
                dc.b   8
                dc.b $E2, 8, $E1
                dc.b   0
                dc.b $31, 8, $E0
                dc.b   0
                dc.b $31, 0, $F5
                dc.b   0
                dc.b $F6, 0, $F7
                dc.b   0
                dc.b $F8, 0, $F9
                dc.b   0
                dc.b $FA, 0, $FB
                dc.b   0
                dc.b $FC, 0, $FD
                dc.b   0
                dc.b $FE, 0, 9
                dc.l $90009
                dc.b   0
                dc.b $FF, 1, 0
                dc.b   1
                dc.b 1, 0, 9
                dc.l $90009
                dc.b   1
                dc.b 2, 9, 3
                dc.l $90009
                dc.b   1
                dc.b 4, 9, 4
                dc.l $90009
                dc.b   1
                dc.b 3, 9, 3
                dc.l $90009
                dc.l $90901
                dc.b   9
                dcb.b   1,0                    ; align 2
                dc.w $8FF
                dc.l $90009
                dc.l $908FE
                dc.b   8
                dc.b $FD, 8, $FC
                dc.b   8
                dc.b $FB, 8, $FA
                dc.b   8
                dc.b $F9, 8, $F8
                dc.b   8
                dc.b $F7, 8, $F6
                dc.b   8
                dc.b $F5, 1, 5
                dc.b   1
                dc.b 6, 1, 7
                dc.b   1
                dc.b 8, 1, 9
                dc.b   1
                dc.b $A, 1, $B
                dc.b   1
                dc.b $B, 1, $B
                dc.b   1
                dc.b $C, 0, 9
                dc.l $90009
                dc.l $900FF
                dc.b   1
                dc.b $D, 0, 9
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.b   1
                dc.b $E, 9, $E
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $9010F
                dc.b   1
                dc.b $10, 0, 9
                dc.l $90009
                dc.l $90111
                dc.b   1
                dc.b $12, 1, $12
                dc.b   1
                dc.b $12, 1, $13
                dc.b   1
                dc.b $14, 1, $15
                dc.b   1
                dc.b $16, 1, $17
                dc.b   1
                dc.b $18, 1, $19
                dc.b   1
                dc.b $1A, 1, $1B
                dc.b   1
                dc.b $1C, 1, $1D
                dc.b   1
                dc.b $1E, 0, 9
                dc.l $9011F
                dc.b   1
                dc.b $20, 0, 9
                dc.l $90121
                dc.b   1
                dc.b $22, 0, 9
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90123
                dc.b   1
                dc.b $24, 0, 9
                dc.l $90125
                dc.b   1
                dc.b $26, 0, 9
                dc.l $90127
                dc.b   1
                dc.b $28, 1, $29
                dc.b   1
                dc.b $2A, 1, $2B
                dc.b   1
                dc.b $2C, 1, $2D
                dc.b   1
                dc.b $2E, 1, $2F
                dc.b   1
                dc.b $30, 1, $31
                dc.b   1
                dc.b $32, 0, 9
                dc.b   1
                dc.b $33, 1, $34
                dc.b   1
                dc.b $35, 0, 9
                dc.l $90009
                dc.b   1
                dc.b $36, 1, $37
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.l $90009
                dc.b   1
                dc.b $38, 1, $39
                dc.l $90009
                dc.l $9013A
                dc.b   1
                dc.b $3B, 1, $3C
                dc.l $9013D
                dc.b   1
                dc.b $3E, 1, $3F
                dc.b   1
                dc.b $40, 1, $41
                dc.b   1
                dc.b $42, 1, $43
                dc.b   1
                dc.b $44, 1, $45
                dc.b   1
                dc.b $46, 1, $47
                dc.b   1
                dc.b $32, 1, $48
                dc.b   1
                dc.b $49, 1, $4A
                dc.b   1
                dc.b $4B, 1, $4C
                dc.b   1
                dc.b $4D, 1, $4E
                dc.l $9014F
                dc.b   1
                dc.b $50, 1, $51
                dc.b   1
                dc.b $52, 1, $53
                dc.b   1
                dc.b $53, 1, $53
                dc.b   1
                dc.b $53, 1, $53
                dc.b   1
                dc.b $53, 1, $53
                dc.b   1
                dc.b $53, 1, $53
                dc.b   1
                dc.b $53, 1, $53
aSRQPO:         dc.b 9,'S',9,'R',9,'Q',9,'P',9,'O',0
                dc.b 9
                dc.b   1
                dc.b $54, 1, $55
                dc.b   1
                dc.b $56, 1, $57
                dc.b   0
                dc.b $C9, 1, $58
                dc.b   1
                dc.b $59, 1, $3D
                dc.b   1
                dc.b $5A, 1, $5B
                dc.b   1
                dc.b $5C, 1, $5D
                dc.b   1
                dc.b $5E, 1, 5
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
                dc.l $9016B
                dc.b   1
                dc.b $6C, 1, $6D
                dc.b   1
                dc.b $6E, 1, $6E
                dc.b   1
                dc.b $6E, 1, $6E
                dc.b   1
                dc.b $6E, 1, $6E
                dc.b   1
aNNNNNNNNMLK:   dc.b 'n',9,'n',9,'n',9,'n',9,'n',9,'n',9,'n',9,'n',9,'m',9,'l',9,'k',0
                dc.b 9
                dc.l $16F0170, $1710172, $1730174, $1750176, $1770178
                dc.l $179017A, $1180119, $17B017C, $17D017E, $17F0180
                dc.l $1810182, $1830182, $1840185, $90186, $1870188, $189018A
                dc.l $18B018C, $18D018E, $18F098F, $98E098D, $98C098B
                dc.l $98A0989, $1900191, $1920009, $1930194, $1820183
                dc.l $1820195, $1960197, $1980199, $19A019B, $12C012D
                dc.l $19C019D, $19E019F, $1A001A1, $1A201A3, $1A401A5
                dc.l $1A601A7, $901A8, $1A901AA, $1AB01AC, $1AD01AE, $1AF01B0
                dc.l $1B109B1, $9B009AF, $9AE09AD, $9AC09AB, $1B201B3
                dc.l $1B40009, $1B501B6, $1B701B8, $1B901BA, $1BB01BC
                dc.l $1BD01BE, $1BF01C0, $14201C1, $1C201C3, $1C401C5
                dc.l $901C6, $1C700E8, $E900EA, $1C801A7, $901A8, $1C901CA
                dc.l $1CB01CC, $1CD01CE, $1CF01B1, $90009, $9B109CF, $9CE09CD
                dc.l $9CC09CB, $1D001D1, $1D201D3, $1D401D5, $1D601D7
                dc.l $1D801D9, $1DA0009, $9C509C4, $1DB01DC, $1DD01DE
                dc.l $1DF01E0, $1E101E2, $901E3, $1E401E5, $1E601E7, $1E801E9
                dc.l $901A8, $1EA01EB, $1EC01ED
                dcb.l 5,$90009
                dc.l $9ED09EC, $1EE01EF, $1F001F1, $901F2, $1F301F4, $1F501F6
                dc.l $1F70009, $9E209E1, $1F801F9, $1FA01FB, $1FC01FD
                dc.l $1FE01FF, $90200, $2010202, $2030204, $90205, $90206
                dc.l $2070208, $209020A, $20B020C, $20D020E, $20F0A0F
                dc.l $A0E0A0D, $A0C0A0B, $A0A0A09, $2100211, $2120213
                dc.l $90009, $2140215, $2160217, $2180009, $9FF09FE, $219021A
                dc.l $21B021C, $21D021E, $21F0220, $22101E3, $2220223
                dc.l $2240225, $90009, $2260227, $2280229, $22A022B, $22C022D
                dc.l $22E022F, $2300A30, $A2F0A2E, $A2D0A2C, $A2B0A2A
                dc.l $2310228, $2320233, $90234, $2350236, $2370238, $1F70239
                dc.l $23A023B, $23C023D, $23E023F, $2400241, $2420243
                dc.l $2440245, $2460009
                dcb.l 2,$90009
                dc.l $90247, $2480249, $24A024B, $24C024D, $24E024F, $2500A50
                dc.l $A4F0A4E, $A4D0A4C, $A4B0A4A, $2510252, $2530009
                dc.l $90009, $2540255, $2560257, $2580259, $25A025B, $25C025D
                dc.l $23F025E, $25F0260, $2420243, $2610262, $2630009
                dcb.l 2,$90009
                dc.l $2640265, $2660267, $2680269, $26A024D, $24E026B
                dc.l $26C0A6C, $A6B0A4E, $A4D0A6A, $A690A68, $A670A66
                dc.l $A65026D, $90009, $9026E, $26F0270, $2710272, $25A025B
                dc.l $2730274, $2750276, $2770278, $279027A, $27B0009
                dcb.l 3,$90009
                dc.l $9027C, $27D027E, $27F0280, $2810A82, $2820283, $2840A84
                dc.l $A830A82, $2820A81, $A800A7F, $A7E0A7D, $A7C0009
                dcb.l 2,$90009
                dc.l $90285, $90286, $2870288, $289028A, $28B028C, $28D028E
                dc.l $28F0290, $90291, $2920009, $90009, $90293, $600009
                dc.l $2940295, $2960297, $298024D, $24E0299, $29A0A9A
                dc.l $A990A4E, $A4D0A98, $A970A96, $A950A94, $90860, $A930009
                dc.l $90009, $90A92, $A910009, $A900A8F, $A8E0A8D, $A8C029B
                dc.l $29C029D, $29E029F, $670068, $2A00009, $90009, $902A1
                dc.l $2A202A3, $11A802A4, $2A502A6, $2A702A8, $24E02A9
                dc.l $2AA0AAA, $AA90A4E, $AA80AA7, $AA60AA5, $AA419A8
                dc.l $AA30AA2, $AA10009, $90009, $90AA0, $8680867, $A9F0A9E
                dc.l $A9D0A9C, $A9B02AB, $2AC02AD, $2AE02AF, $760077, $2B00009
                dc.l $90009, $902B1, $2B202B3, $2B402B5, $2B602B7, $2B802B9
                dc.l $2BA02BB, $2BC0ABC, $ABB0ABA, $AB90AB8, $AB70AB6
                dc.l $AB50AB4, $AB30AB2, $AB10009, $90009, $90AB0, $8770876
                dc.l $AAF0AAE, $AAD0AAC, $AAB02BD, $2BE02BF, $2C002C1
                dc.l $850086, $870088, $90009, $89008A, $8B008C, $2C202C3
                dc.l $2C401ED, $90009, $2C502C6, $2C70AC7, $AC60AC5, $90009
                dc.l $9ED0AC4, $AC30AC2, $88C088B, $88A0889, $90009, $8880887
                dc.l $8860885, $AC10AC0, $ABF0ABE, $ABD02C8, $2C902CA
                dc.l $2CB0090, $2CC02CD, $930094, $90009, $950096, $2CE02CF
                dc.l $9202D0, $2D102D2, $2D302D4, $A4D02D5, $2D60AD6, $AD5024D
                dc.l $AD40AD3, $AD20AD1, $AD00892, $ACF0ACE, $8960895
                dc.l $90009, $8940893, $ACD0ACC, $8900ACB, $ACA0AC9, $AC802D7
                dc.l $2D702D8, $9D02D9, $2DA02DB, $A10092, $90009, $9002DC
                dc.l $2DD02DE, $2DF00B0, $2E002E1, $2E2024D, $24E1299
                dc.l $2E30AE3, $1A990A4E, $A4D0AE2, $AE10AE0, $8B00ADF
                dc.l $ADE0ADD, $ADC0890, $90009, $89208A1, $ADB0ADA, $AD9089D
                dc.l $AD80AD7, $AD702E4, $2E502E6, $2E702E8, $2E902EA
                dc.l $2EB02EC, $B0009D, $2ED02EE, $2EF02F0, $2F102F2, $2F302F4
                dc.l $2F5020F, $A0F02D5, $2F60AF6, $AD5020F, $A0F0AF5
                dc.l $AF40AF3, $AF20AF1, $AF00AEF, $AEE0AED, $89D08B0
                dc.l $AEC0AEB, $AEA0AE9, $AE80AE7, $AE60AE5, $AE402F7
                dc.l $2F800CC, $8CC02F9, $2FA02FB, $2FC02FD, $2FE02FF
                dc.l $3000301, $3020303, $3040305, $1F80306, $3070308
                dc.l $309030A, $30B0B0B, $B0A0B09, $B080B07, $B0609F8
                dc.l $B050B04, $B030B02, $B010B00, $AFF0AFE, $AFD0AFC
                dc.l $AFB0AFA, $AF900CC, $8CC0AF8, $AF7030C, $30D00DC
                dc.l $8DC030E, $30F0310, $3110009, $90009, $90312, $3130314
                dc.l $3150316, $3170318, $319031A, $31B031C, $CC08CC, $B1C0B1B
                dc.l $B1A0B19, $B180B17, $B160B15, $B140B13, $B120009
                dc.l $90009, $90B11, $B100B0F, $B0E00DC, $8DC0B0D, $B0C031D
                dc.l $31E00F1, $8F10306, $31F0320
                dcb.l 3,$90009
                dc.l $3210322, $3230324, $3250326, $3270328, $329032A
                dc.l $DC08DC, $B2A0B29, $B280B27, $B260B25, $B240B23, $B220B21
                dcb.l 3,$90009
                dc.l $B200B1F, $B0600F1, $8F10B1E, $B1D032B, $32C032D
                dc.l $90009, $32E032F, $3300331, $3320333, $90009, $3340335
                dc.l $3360337, $3380339, $33A033B, $33C033D, $F108F1
                dc.b  $B
                dc.b $3D, $B, $3C
                dc.l $B3B0B3A, $B390B38, $B370B36, $B350B34, $90009, $B330B32
                dc.l $B310B30, $B2F0B2E, $90009, $B2D0B2C, $B2B033E, $33F0340
                dc.l $90009, $3410342, $3430344, $3450346, $3470009, $3480349
                dc.l $34A0009
                dcb.l 3,$90009
                dc.l $1030903
                dcb.l 3,$90009
                dc.l $90B4A, $B490B48, $90B47
                dc.b  $B
                dc.b $46, $B
byte_77657:     dc.b $45                ; DATA XREF: ROM:000082B4↑o
                dc.l $B440B43, $B420B41, $90009, $B400B3F, $B3E034B, $34C034D
                dc.l $90009, $9034E, $34F0350, $3510352, $90009, $900FF
                dc.l $3530009
                dcb.l 7,$90009
                dc.l $90B53, $8FF0009, $90009, $B520B51, $B500B4F, $B4E0009
                dc.l $90009, $B4D0B4C, $B4B0031, $31034D, $90009, $90354
                dc.l $3500355, $90009, $90121, $1220009
                dcb.l 6,$90009
off_77700:      dc.l $90009         ; DATA XREF: ROM:0000AC20↑o
                                        ; ROM:0000D3B4↑o
                dc.l $90009
                dc.l $90009
                dc.l $90922
                dc.b   9
                dc.b $21, 0, 9
                dc.l $90009
                dc.b  $B
                dc.b $55, $B, $50
                dc.l $B540009, $90009, $B4D0831, $8310356, $3570358, $2100359
                dc.l $35A0009, $35B0009
                dcb.l 2,$90009
                dc.l $136035C
                dcb.l 7,$90009
                dc.b 0, 9
off_77766:      dc.l $90009         ; DATA XREF: ROM:0000FD08↑o
                dc.l $90B5C
                dc.w $936
off_77770:      dc.l $90009         ; DATA XREF: ROM:off_BBB0↑o
                dc.b 0, 9, 0
byte_77777:     dc.b 9                  ; DATA XREF: ROM:0000E22C↑o
                                        ; ROM:000239AC↑o ...
                dc.l $90B5B
                dc.l $90B5A
                dc.b  $B
                dc.b $59, $A, $10
                dc.b  $B
                dc.b $58, $B, $57
                dc.b  $B
                dc.b $56, 3, $5D
                dc.b   3
                dc.b $5E, 3, $5F
                dc.b   2
                dc.b $31, 2, $28
                dc.b   3
                dc.b $60, 3, $61
                dc.l $90009
                dc.l $90009
                dc.b   3
                dc.b $62, 3, $63
                dc.b   3
                dc.b $64, 3, $65
                dc.b   3
                dc.b $66, 1, $51
                dc.b   1
                dc.b $52, 1, $53
                dc.b   1
                dc.b $53, 1, $53
                dc.b   1
                dc.b $53, 1, $53
                dc.b   1
                dc.b $53, 9, $53
                dc.b   9
                dc.b $53, 9, $53
                dc.b   9
                dc.b $53, 9, $53
                dc.b   9
                dc.b $53, 9, $52
                dc.b   9
                dc.b $51, $B, $66
                dc.b  $B
                dc.b $65, $B, $64
                dc.b  $B
                dc.b $63, $B, $62
                dc.l $90009
                dc.l $90009
                dc.b  $B
                dc.b $61, $B, $60
                dc.b  $A
                dc.b $28, $A, $31
                dc.b  $B
                dc.b $5F, $B, $5E
                dc.b  $B
                dc.b $5D, 3, $67
                dc.b   3
                dc.b $68, 3, $69
                dc.b   2
                dc.b $51, 2, $48
                dc.b   2
                dc.b $53, 0, 9
                dc.l $90009
                dc.l $90009
                dc.b   3
                dc.b $6A, 3, $6B
                dc.b   3
                dc.b $6C, 3, $6D
                dc.b   3
                dc.b $6E, 3, $6F
                dc.b   1
                dc.b $6E, 1, $6E
                dc.b   1
                dc.b $6E, 1, $6E
                dc.b   1
                dc.b $6E, 1, $6E
                dc.b   1
                dc.b $6E, 9, $6E
                dc.b   9
                dc.b $6E, 9, $6E
                dc.b   9
                dc.b $6E, 9, $6E
                dc.l $96E096E, $B6F0B6E, $B6D0B6C, $B6B0B6A
                dcb.l 2,$90009
                dc.l $90A53, $A480A51, $B690B68, $B67025E, $3700371, $3720373
                dc.l $3740375
                dcb.l 2,$90009
                dc.l $3760377, $3780379, $37A037B, $37C037D, $37E037F
                dc.l $3800381, $3820B82, $B810B80, $B7F0B7E, $B7D0B7C
dword_77888:    dc.l $B7B0B7A, $B790B78, $B770B76
                                        ; DATA XREF: ROM:0001A32C↑o
                dcb.l 2,$90009
                dc.l $B750B74, $B730B72, $B710B70, $A5E0276, $3830384
                dc.l $3850386, $3870009
                dcb.l 3,$90009
                dc.l $90388, $389038A, $38B038C, $38D038E, $38F0390, $3910B91
                dc.l $B900B8F, $B8E0B8D, $B8C0B8B, $B8A0B89, $B880009
                dcb.l 3,$90009
                dc.l $90B87, $B860B85, $B840B83, $A76028C, $3920393, $28F0394
                dc.l $90291, $2920009, $90009, $90293, $600009, $3950396
                dc.l $3970398, $399039A, $3900391, $90009, $B910B90, $B9A0B99
                dc.l $B980B97, $B960B95, $90860, $A930009, $90009, $90A92
                dc.l $A910009, $B940A8F, $B930B92, $A8C039B, $29C029D
                dc.l $29E039C, $670068, $2A00009, $90009, $902A1, $2A202A3
                dc.l $39D039E, $39F03A0, $3A10009
                dcb.l 3,$90009
                dc.l $90BA1, $BA00B9F, $B9E0B9D, $AA30AA2, $AA10009, $90009
                dc.l $90AA0, $8680867, $B9C0A9E, $A9D0A9C, $B9B02AB, $2AC02AD
                dc.l $3A203A3, $3A40077, $2B00009, $90009, $902B1, $2B203A5
                dc.l $3A603A7, $3A803A9, $90009, $903AA, $3AB0BAB, $BAA0009
                dc.l $90009, $BA90BA8, $BA70BA6, $BA50AB2, $AB10009, $90009
                dc.l $90AB0, $8770BA4, $BA30BA2, $AAD0AAC, $AAB03AC, $3AD03AE
                dc.l $3AF03B0, $3B10086, $870088, $90009, $89008A, $8B03B2
                dc.l $3B303B4, $3B503B6, $90009, $903B7, $3B80BB8, $BB70009
                dc.l $90009, $BB60BB5, $BB40BB3, $BB2088B, $88A0889, $90009
                dc.l $8880887, $8860BB1, $BB00BAF, $BAE0BAD, $BAC03B9
                dc.l $2C902CA, $3BA03BB, $2CC02CD, $930009, $90009, $90096
                dc.b 2, $CE, 2
byte_77AA7:     dc.b $CF                ; DATA XREF: ROM:0002877C↑o
                dc.l $3BC03BD, $3BE0090, $3BF03C0, $3C003C1, $3C20BC2
                dc.l $BC10BC0, $BC00BBF, $8900BBE, $BBD0BBC, $ACF0ACE
                dc.l $8960009, $90009, $90893, $ACD0ACC, $BBB0BBA, $ACA0AC9
                dc.l $BB903C3, $3C403C5, $3C603C7, $3C802DB, $3C903CA
                dc.l $90009, $3CB03CC, $3CD03CE, $3CF03D0, $3D103D2, $3D303D4
                dc.l $3D503D6, $3D70BD7, $BD60BD5, $BD40BD3, $BD20BD1
                dc.l $BD00BCF, $BCE0BCD, $BCC0BCB, $90009, $BCA0BC9, $ADB0BC8
                dc.l $BC70BC6, $BC50BC4, $BC303D8, $3D903DA, $3DB03DC
                dc.l $3DD015E, $3DE03DF, $3E003E1, $3E203E3, $3E403E5
                dc.l $3E603E7, $3E803E9, $3EA03EB, $3EC03ED, $3EE0BEE
                dc.l $BED0BEC, $BEB0BEA, $BE90BE8, $BE70BE6, $BE50BE4
                dc.l $BE30BE2, $BE10BE0, $BDF0BDE, $95E0BDD, $BDC0BDB
                dc.l $BDA0BD9
                dc.b  $B
                dc.b $D8
word_77BAA:     dc.w $31                ; DATA XREF: ROM:00007E84↑o
                dc.l $31034D, $3EF03F0, $3F10118, $3F203F3, $3B803F4, $3F503F6
                dc.l $10503F7, $3F8034D, $3F903FA, $3FB03FC, $3FD03FE
                dc.l $3FF0BFF, $BFE0BFD, $BFC0BFB, $BFA0BF9, $B4D0BF8
                dc.l $BF70905, $BF60BF5, $BF40BB8, $BF30BF2, $9180BF1
                dc.l $BF00BEF, $B4D0831, $8310031, $31034D, $3EF0031, $400012C
                dc.l $30C0401, $4020403, $4040405, $1190406, $31034D, $3EF0031
                dc.l $4070408, $409040A, $40B0C0B, $C0A0C09, $C080C07
                dc.l $8310BEF, $B4D0831, $C060919, $C050C04, $C030C02
                dc.l $C010B0C, $92C0C00, $8310BEF, $B4D0831
                dc.b   8
                dc.b $31
