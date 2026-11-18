; ---------------------------------------------------------------------------
; The Machine: rom_level_data_BG_tile_brushes_the_machine
; BG tile brushes: uncompressed 4x4 blocks of tile words, 32 bytes each.
; IDA's labels and strings in here are tile words misread as data.
; Shared by spinball.asm, spinball_eu.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

rom_level_data_BG_tile_brushes_the_machine:     dc.w 0                  ; DATA XREF: ROM:000BFC38↓o
                dcb.l 7,0
                dc.l $2000
                dc.l $20002031, $30302000, $20002030, $20012000, $20002031
                dc.l $30302000, $20002030, $30312031, $20002000, $20002030
                dc.l $20312000, $20002031, $20302031, $20002030, $20312030
                dc.l $20312000
                dcb.l 7,$20002000
                dc.l $382A2000, $2000382A, $201B2000
a882222:        dc.b '8* ',$1B,' ',$1B,'8* ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,'(',$27
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,'(2 ',$1B,' ',$1B,' ',$1B,'(2 ',$1B
                dc.b ' ',$1B,' ',$1B,'(2 ',$1B,' ',$27,' ',$1B,'(2 ',0
                dc.b ' ',0
a100:           dc.b ' 100 ',0
                dc.b ' ',0
a001:           dc.b ' 001 ',0
                dc.b ' ',0
                dc.b ' 1',0
                dc.b 4, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
a001_0:         dc.b ' 001 ',0
a010:           dc.b ' 0 1 0 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2803
                dc.b $28 ; (
                dc.b 2, $20, 0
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
                dc.b $38 ; 8
                dc.b $2A, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
a8_0:           dc.b '8* ',$1B,' ',0
                dc.b ' ',0
                dc.b '   ! ',0
                dc.b ' ',0
a8088V4840o8988vV9:dc.b '8* ',$1B,'0*8* ',$1B,'       !8! V # 484 ',$1B,'0O 8 9   ',$1B,' '
                dc.b $27,' ',$1B,'8" "    8V V # #(9(80O(2 ',$1B,'(',$27,' ',$1B,'(2 '
                dc.b '     (" # # #(V ',0
                dc.b ' ',0
a100_0:         dc.b ' 100 ',0
                dc.b ' ',0
a001_1:         dc.b ' 001 ',0
                dc.b ' ',0
a100_1:         dc.b ' 100 ',0
                dc.b ' ',0
a001_2:         dc.b ' 001 ',0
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
a8_1:           dc.b '8* ',0
                dc.b ' ',0
a8_2:           dc.b '8*   ',0
                dc.b ' ',0
a4882T82V:      dc.b ' # 48* ',$1B,' ',$1B,' ! ',$1B,' ',$1B,' ',$1B,'8!      (& 2 T '
                dc.b $1B,' # " ',$1B,' ',$1B,' ',$1B,'8" "    (2 V # # # ',$1B,' ',$1B
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,'     ',$1B,' ',0
                dc.b ' # # * ',0
a22_4:          dc.b ' ',$1B,' ',$1B,' ',$1B,'(2 ',$1B,' ',$1B,' ',$1B,'(2 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2001
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 1, $20, 3
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b 2, $20, 0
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
                dc.b $7F
; ---------------------------------------------------------------------------
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $80
                dc.b $20
                dc.b $09
                dc.b $20
                dc.b $09
                dc.b $20
                dc.b $09
                dc.b $20
                dc.b $09
                dc.b $38
                dc.b $2a
                dc.b $20
                dc.b $23
                dc.b $20
                dc.b $34
                dc.b $20
                dc.b $29
                dc.b $20
                dc.b $1b
                dc.b $20
                dc.b $54
                dc.b $20
                dc.b $1b
                dc.b $30
                dc.b $4f
                dc.b $20
                dc.b $1b
                dc.b $20
                dc.b $1b
                dc.b $20
                dc.b $20
                dc.b $20
                dc.b $20
                dc.b $20
                dc.b $28
                dc.b $20
                dc.b $33
                dc.b $20
                dc.b $56
                dc.b $38
                dc.b $34
                dc.b $28
                dc.b $28
                dc.b $20
                dc.b $09
                dc.b $20
                dc.b $32
                dc.b $20
                dc.b $23
                dc.b $20
                dc.b $38
                dc.b $20
                dc.b $39
                dc.b $28
                dc.b $39
                dc.b $28
                dc.b $38
                dc.b $20
                dc.b $20
                dc.b $20
                dc.b $20
                dc.b $20
                dc.b $20
                dc.b $20
                dc.b $20
                dc.b $38
                dc.b $56
                dc.b $20
                dc.b $32
                dc.b $20
                dc.b $1b
                dc.b $20
                dc.b $1b
                dc.b $20
                dc.b $23
                dc.b $20
                dc.b $1b
                dc.b $20
                dc.b $1b
                dc.b $20
                dc.b $2a
                dc.b $30
                dc.b $4f
                dc.b $20
                dc.b $1b
                dc.b $20
                dc.b $2a
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $20
                dc.b $20
                dc.b $2a
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $1b
                dc.b $20
                dc.b $2a
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $01
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $01
                dc.b $20
                dc.b $01
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $01
                dc.b $20
                dc.b $01
                dc.b $20
                dc.b $01
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $00
                dc.b $60
                dc.b $ac
                dc.b $60
                dc.b $ac
                dc.b $20
                dc.b $01
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $01
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $00
                dc.b $20
                dc.b $00
                dc.b $60
                dc.b $ac
                dc.b $60
                dc.b $ac
                dc.b $60
                dc.b $ac
                dc.b $60
                dc.b $ac
                dc.b $60
                dc.b $ac
                dc.b $60
                dc.b $ac
                dc.b $60
                dc.b $ac
                dc.b $60
                dc.b $ac
; ---------------------------------------------------------------------------
                dc.b $20
a0101101001011010:dc.b '0 1 0 1 1 0 1 0 0 1 0 1 1 0 1 0 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2003
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.l off_420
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
                dc.b $30, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2802
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2803
                dc.b $28 ; (
                dc.b 2, 0, 4
                dc.b $30 ; 0
                dc.b $30, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
a001_3:         dc.b ' 001 ',0
                dc.b ' ',0
a100_2:         dc.b ' 100 ',0
                dc.b ' ',0
a001_4:         dc.b ' 001 ',0
                dc.b ' ',0
                dc.w $207F
                dc.b $20
                dc.b $1B, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
a0c0c:          dc.b '0c0c ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$27,' ',0
                dc.b ' ',0
a0c0cV0c0c0c0c20c0:dc.b '0c0c ',$1B,' & V #0c0c0c0c ',$1B,' & 2(',$27,'0c0c0c0c # # # #',0
                dc.b $A0
                dc.b $30 ; 0
                dc.b $55, $30, $55
                dc.b   8
                dc.b $A0
                dc.b $20
                dc.b $1B
                dc.b $20
                dc.b $1B,' ',$1B,' ',$1B,0
                dc.b $A0
                dc.b $30 ; 0
                dc.b $55, $30, $55
                dc.b   8
                dc.b $A0
                dc.b $20
                dc.b $23 ; #
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
a0c:            dc.b '0c ',9,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
a0c_0:          dc.b '0c ',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $60AC
                dc.b $60 ; `
                dc.b $AC, $20, $30
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $60AC
                dc.b $60 ; `
                dc.b $AC, $20, $31
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $60AC
                dc.b $60 ; `
                dc.b $AC, $20, $30
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $60AC
                dc.b $60 ; `
                dc.b $AC, $60, $AC
                dc.b $60 ; `
                dc.b $AC, $60, $AC
                dc.b $60 ; `
                dc.b $AC, $60, $AC
                dc.b $60 ; `
                dc.b $AC, $60, $AC
                dc.b $60 ; `
                dc.b $AC, $60, $AC
                dc.b $60 ; `
                dc.b $AC, $60, $AC
                dc.b $60 ; `
                dc.b $AC, $60, $AC
                dc.b $60 ; `
                dc.b $AC, $60, $AC
                dc.b $60 ; `
                dc.b $AC, 0, 8
                dc.l $80008
                dc.l $80008
                dc.l $80008
                dc.l $80008
                dc.l $80008
                dc.l $80008
                dc.l $80008
                dc.l $82802
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.w $3074
                dc.b $30 ; 0
                dc.b $7B, $28, 2
                dc.w $2803
                dc.w $2802
                dc.l $28032000, $20002000, $2000201B, $20262022, $2020201B
                dc.l $20262056, $387B2802
                dc.w $2803
                dc.b $28 ; (
                dc.b 2
                dc.b $28 ; (
                dc.b 3, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $201B
                dc.b $20
                dcb.b   1,0                    ; align 2
a8t:            dc.b '    8t ',0
                dc.w $2023
                dc.b $20
                dc.b $23, $28, 2
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,'   ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' # ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $201B
                dc.b $28 ; (
                dc.b $7F, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $201B
                dc.b $28 ; (
                dc.b $80, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2031
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $60AC
                dc.b $60 ; `
                dc.b $AC, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $60AC
                dc.b $60 ; `
                dc.b $AC, $20, 0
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
                dc.w $60AC
                dc.b $60 ; `
                dc.b $AC, $60, $AC
                dc.b $60 ; `
                dc.b $AC, $60, $AC
                dc.b $60 ; `
                dc.b $AC, $60, $AC
                dc.b $60 ; `
                dc.b $AC, $60, $AC
                dc.b $60 ; `
                dc.b $AC, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $202C
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $2C
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $2C
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $2C
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $51, 0, 4
                dc.l $40004
                dc.l $40004
                dc.l $40004
                dc.l $40004
                dc.l $40004
                dc.l $40004
                dc.l $40004
                dc.l $42000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.l dword_42000
a10_0:          dc.b ' 1 0',0
                dc.b $85, $20, $31
                dc.b $20
                dc.b $30, 0, $85
                dc.b   0
aM01:           dc.b 'm 0 1',0
aM_9:           dc.b 'm ',0
                dc.w $6D
                dc.b   0
                dc.b $6D, 0, $6D
                dc.b   0
                dc.b $6D, 0, $6D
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
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,0
aM_10:          dc.b 'm ',$1B,' ',$1B,' ',$1B,0
aM_11:          dc.b 'm',0
aM0c:           dc.b 'm ',$1B,'0c ',0
                dc.b   0
aM0:            dc.b 'm ',$1B,' ',$1B,' ',$1B,' ',$1B,'0* ',0
a00c0c0c0c:     dc.b ' ',$1B,' ',$1B,' ',$1B,'0*0c0c0c0c ',$1B,' ',$1B,' ',$1B,' ',$1B
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
a0c_1:          dc.b '0c ',9,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,'0* ',0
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
                dc.b ' ',8,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' 0 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' 1 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',8,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' 1',0
aM_12:          dc.b 'm',0
aM_13:          dc.b 'm ',0
                dc.b $20
                dc.l dword_6CD4+$2C
                dc.b $6D
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $2000006D, $20002000, $20000081, $20002000, $6D2000
                dc.l $20002000, $6D0081, $20002000, $6D0082, $20002000
                dc.l $812000, $2000201B, $201B201B, $201B2000, $20202020
                dc.l $20202000, $20342094, $2094382A, $20262010, $2857201B
                dc.l $201B201B, $201B2020, $20202020, $20202094, $20AD2056
                dc.l $20232010, $20AE2032, $20382010
                dcb.l 3,$20102010
                dc.l $200C2010, $20102010, $200D2034, $20102010, $20102000
                dcb.l 3,$20002000
                dc.l $20862000
                dcb.l 3,$20002000
                dc.l $20842000, $20000082
                dcb.l $D,$20002000
                dc.l $872000, $20002000, $822000, $382A2000, $2000382A
                dc.l $201B2000, $382A201B, $201B382A
                dcb.l 2,$201B201B
                dc.l $20262010, $2859201B, $20262010, $285B201B, $20262010
                dc.l $20102020, $20212010, $20102858, $20AE2032, $304F285A
                dc.l $20AE2032, $20262010, $20AE2032, $20262066, $20AE2022
                dc.l $20202026, $20102010, $20912026, $20102010, $20922026
                dc.l $20102010, $20102021, $20102010, $20102030, $30312030
                dc.l $30312803
                dcb.l 5,$28022803
                dc.l $28022031, $20002030, $20312000, $20002031, $20302000
                dc.l $20002030, $20312008, $20002031, $20302000, $20002000
                dc.l $20082000, $20002000, $20082000, $20002000, $20082000
                dc.l $20002000, $20082000
                dcb.l 7,$20002000
                dc.l $42000, $201B2000, $2000201B, $201B2000, $2000201B
                dc.l $201B201B, $201B0004, $201B201B, $201B2000, $20002000
                dc.l $382A2000
aT_0:           dc.b ' t { ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,' & ',$1B,' ',$1B,' ',$1B,' & ',$1B
                dc.b ' ',$1B,' ',$1B,' & ',$1B,' ',$1B,' * ',0
                dc.w $2056
                dc.b $20
                dc.b $34, $20, $10
                dc.b $20
                dc.b $10, $20, $32
                dc.b $20
                dc.b $4F, $20, $23
                dc.b $20
                dc.b $23, $20, $32
                dc.b $20
                dc.b $55, $20, $55
                dc.b $20
                dc.b $55, $20, $8A
                dc.b $20
                dcb.b 3,$20
                dc.b $20
                dcb.b 2,$20
                dc.b $10
                dc.b $20
                dc.b $AF, $20, $94
                dc.b $20
                dc.b $94, $20, $34
                dc.b $20
                dc.b $10, $28, $57
                dc.b $20
                dc.b $10, $20, $26
                dc.b $20
                dc.b $10, $28, $59
                dc.b $28 ; (
                dc.b $58, $20, $21
                dc.b $20
                dc.b $10, $28, $5B
                dc.b $28 ; (
                dc.b $5A, $20, $AD
                dc.b $20
                dc.b $32, $20, $54
                dc.b $28 ; (
                dc.b $32, $20, $AE
                dc.b $20
                dc.b $32, $20, $54
                dc.b $28 ; (
                dc.b $32, $20, $AE
                dc.b $20
                dc.b $22
                dcb.b 2,$20
                dc.b $28 ; (
                dc.b $22, $20, $AE
                dc.b $20
aVV:            dc.b 'V #(V ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l dword_42000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l dword_42000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l dword_42000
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
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 1, 0, 4
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, 1
                dc.b ' ',$1B,' c c * ',0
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
                dc.b '0',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $208B
                dc.b ' # # # ',0
                dc.b $20
                dc.b $8C, $30, $4F
                dc.b $30 ; 0
                dc.b $4F, $20, 0
                dc.b $20
                dc.b $8A, $20, $1B
                dc.b $20
                dc.b $1B, $20, 0
                dc.b $20
                dc.b $8B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $34
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $26
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $5C, $20, $26
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $1B
                dc.b $20
                dc.b $23, $20, $23
                dc.b $20
                dc.b $34, $20, $AE
                dc.b $20
                dc.b $32, $20, $27
                dc.b $28 ; (
                dc.b $32, $20, $AE
                dc.b $20
                dc.b $22
                dcb.b 2,$20
                dc.b $28 ; (
                dc.b $22, $20, $AF
                dc.b $20
                dc.b $94, $20, $94
                dc.b $20
                dc.b $94, $20, $10
                dc.b $28 ; (
                dc.b $57, $20, $10
                dc.b $20
                dc.b $10, $20, 0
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
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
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
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 1, $20, $1B
a8c8cCC:        dc.b ' ',$1B,'8c8c ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B
                dc.b ' ',$1B,' ',$1B,' ',$1B,' c c ',9,' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
a00:            dc.b '0{ ',$1B,'0',9,' ',0
                dc.b ' ',0
a0t:            dc.b '0t ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,'0* ',0
                dc.b $20
                dc.w $1B20
                dc.b $1B,' ',$1B,'({0{ ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',9,' ',9,' ',0
                dc.b ' ',0
                dc.w $208A
aT_1:           dc.b ' &(t ',0
                dc.w $208B
                dc.l $2026201B, $201B201B, $20262009, $20092032, $20262029
                dc.l $28282032, $20262024, $28252022, $20212063, $20632056
                dc.l $20342010, $28592858, $20102010, $285B285A
                dcb.l 3,$20102010
                dc.l $2010206E, $20100004
                dc.b $20
a8c8c:          dc.b $1B,'8c8c ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' '
                dc.b $1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aT_2:           dc.b ' ',$1B,'({(t ',0
                dc.b ' ',$27,' ',$1B,'(2({ ',0
a0t0:           dc.b '0t0{ ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
a0t_0:          dc.b '0t ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aT_3:           dc.b '(t ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',$1B,' &0{ ',$1B,' ',$1B,' ',$1B,' ',0
a0t0_0:         dc.b '0t0{ ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l $30742063
                dc.b $20, $63, $20
                dc.w $3220
                dc.b $26, $20, $23
                dc.b $20
                dc.b $23, $20, $1B
                dcb.l 2,$201B201B
                dc.l $201B307B, $201B201B, $201B2010, $20102010
                dc.b $20, $10
                dc.l $20232023
                dc.b $20
                dc.b $23
                dc.l $2856201B
                dc.b $20, $1B, $20
                dc.w $1B28
                dc.b $32, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.l $28322803, $28022803, $28022802, $28032802, $28032803
                dc.l $28022803, $28022802, $28032802, $28032826, $201B201B
                dc.l $201B2826, $201B201B, $201B2826, $201B201B, $201B2000
                dc.l $282A201B, $201B201B, $201B2832, $201B201B, $28272832
                dc.l $201B201B, $201B2832, $201B201B, $201B2832, $3880201B
                dc.l $20002000, $20003880, $20002080, $287B387F, $207F201B
                dc.l $201B2000, $2080201B, $201B2000, $20002000, $20002874
                dc.l $20002000, $2000201B, $20002000, $20003880, $20002080
                dc.l $287B2000
                dc.b $20
a822V:          dc.b $1B,' ',$1B,' ',$1B,'8* ',$1B,' ',$1B,' ',$1B,'         # # # # '
                dc.b $1B,' ',$1B,' ',$1B,'(2 ',$1B,' ',$1B,' ',$1B,'(2      (" # # #('
                dc.b 'V',0
                dc.b 4
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dcb.l 2,$20002000
                dc.b $20
                dc.l $200020
                dcb.b   1,0                    ; align 2
                dc.b $20
                dcb.b   1,0                    ; align 4
                dcb.l 2,$20002000
                dc.l $20002002, $20032002, $20012000, $20002000, $20312000
                dc.l $20002000, $20302000, $20002000, $20312000
                dcb.l 6,$20002000
                dc.l $40004
                dcb.l 2,$20002000
                dc.l $42000
                dcb.l 5,$20002000
                dc.l $20740004
                dcb.l 4,$20002000
                dc.l $382A201B, $201B207B, $201B201B, $201B2000, $20002000
                dc.l $42000, $20002000, $2000302A
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b $20
                dc.l $200020
aT_4:           dc.b $1B,'({(t ',0
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $38 ; 8
                dc.b $7F, $20, 0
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
                dc.b $7F, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $207F
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $80
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $38 ; 8
                dc.b $80, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $38 ; 8
                dc.b $7F, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $387F
                dc.b $20
                dc.b $7F, $20, $1B
                dc.b $20
                dc.b $1B, $20, 0
                dc.b $20
                dc.b $80, $20, $1B
                dc.b $20
                dc.b $1B, $20, $7F
                dc.b $20
                dc.b $1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
a000uPR0c0c0p0u0u0:dc.b '     &0"0 0u & "(" p & ',9,' ',9,' r !0c0c0p0u0u0 8" q(p(!(" s('
                dc.b 'r ',9,' ',9,'0q8p0c0c ',0
                dc.l $2019201A, $201B201C, $201D281D, $201B201E, $201F281F
a23232O232:     dc.b ' ',$1B,'   ! "   ',$1B,'   ',$1B,' & & ',$27,' 2 & & 3 2 & ! 3 '
                dc.b '" ! 2 & ',9,' O 2 & 3 ',$27,' 2 & ',0
a2S:            dc.b ' $ 2 & ',9,' ',9,' ',$1B,' S ',0
a2TU33V332:     dc.b ' 2 T U ',9,' " % 3 3 V ( 3 3 2 ',$1B,' ',$1B,' ',9,' ',0
                dc.b '     ',0
                dc.b ' ',0
                dc.b ' # # ',9,' ',0
a0oO:           dc.b '0O O ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l byte_40004
                dcb.l 5,$20002000
                dc.l $20082008, $2000201B, $304F201B, $204F201B, $201B3023
                dc.l $30232020, $28222070, $20712009, $20092072, $2073201B
                dc.l $304F2053, $20323023, $201B2832, $20322870, $28212822
                dc.l $20222872, $20092009, $2056201B
                dcb.l 3,$201B201B
                dc.l $20262020, $20202020, $20202023, $20232023, $20232020
                dc.l $2020201B, $2020207C, $207D207E, $287D2075, $20752020
                dc.l $20752023, $20232023, $20232020, $201B2026, $2032287C
                dc.l $20322026, $20222075, $20202021, $20632023, $20232034
                dc.l $3863201B, $201B201B, $281A2020, $20202020, $201D2063
                dc.l $20632063, $201F3863, $38633863, $204F2819, $20002000
                dc.l $2000281D, $281C2000, $2000281F, $281E2000, $20002027
                dc.l $20633009, $20002802
                dcb.l 7,$28032802
                dc.l $28032000
                dcb.l 2,$20002000
                dc.l $42000, $20012000
                dcb.l 8,$20002000
                dc.l $30312000, $20002000, $42803, $28023031, $20002000
                dc.l $20003030, $20002000, $20003031, $20002000, $20002001
                dc.l $28022803, $28022000, $20002023, $20232000, $207F201B
                dc.l $201B2000, $2080201B, $201B2000, $201B201B, $201B2034
                dc.l $20223055, $38222026, $28343055, $20232026, $2826201D
                dc.l $281D2026, $2826201F, $281F2025, $30223055, $28222023
                dc.l $20233055, $2023201B, $201D281D, $201B201B, $201F281F
                dc.b $20
aV42:           dc.b $1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,'         #(V(4 # ',$1B,'(2('
                dc.b '& ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b '     ',0
                dc.b ' ',0
                dc.b ' # # ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' # # # # ',$1B,'   $ % & ',$27,' ',9,' ( ',$1B,' # ) ',0
                dc.b ' # # # 4 ',$1B,' ',$1B,' ',$1B,' & * ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
a2P2:           dc.b ' 2 & P ) 2 & ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
a10_1:          dc.b ' 1 0 ',0
                dc.b '(( ',9,' ',9,' 2(% $ ',0
                dc.b ' 2 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aO0o:           dc.b ' O0O ',0
                dc.b ' ',0
a0oO_0:         dc.b '0O O ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
a0c0c0p0q0u8008v8p:dc.b '0c0c0p0q ',$1B,'0U8" %0#0#8V % # # # #8p0c0c 20"0U(2 20V0#8V 2 '
                dc.b '# 4 V ',$1B,' # u # ',$1B,' & ',$27,' 2 ',$1B,' O   O ',$1B,' &'
                dc.b ' ',$27,' 2 ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B
                dc.b '     ',$1B,' &8!8" ',$1B,' &848V ',$1B,' ',$1B,' & V ',$1B,' ',$1B
                dc.b ' & 2 "   ! 2 V 4 V ',$1B,' # #(V ',$27,' ',$1B,' ',$1B,' ',$1B,' '
                dc.b 'u ',$1B,' ',$1B,' & c ',$1B,' ',$1B,' &8c T8c ',9,' ',0
aUU:            dc.b ' u u ',0
                dc.b ' ',0
aCC0:           dc.b ' c c0',9,' ',0
a8c8c_0:        dc.b '8c8c ',9,' ',0
                dc.w $2031
                dc.b $20
                dc.b $31, $20, $31
                dc.l $20312030, $20302030, $20302031, $20312031, $20312030
                dc.l $20302030, $20302001, $28022803, $28022031, $20002000
                dc.l $20002030, $20002000, $20002031
                dcb.l 2,$20002000
                dc.l $201B201B, $201B2000, $307B201B, $201B2000, $207B201B
                dc.l $201B2000, $20002000, $20002026, $38343023
                dc.b $30
                dc.w $2320
                dc.b $1B
                dc.b $20
                dc.b $23, $20, $23
                dc.b $20
                dc.l $34201B20
                dc.b $1B,' ',$1B,' & ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
a0000V2:        dc.b '0#0#0#0# V # # # 2 ',$1B,' ',$1B,' ',$1B,' ',0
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
a022:           dc.b ' 0 ',$1B,'(2(& ',$1B,' ',$1B,'(2(& ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
asc_8B896:      dc.b ' ',$1B,' ',$1B,' ',0
                                        ; DATA XREF: ROM:00015E48↑o
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.w $2001
                dc.l $20002000, $20002001, $20002000, $20002001, $20002000
                dc.l $20002001, $20002000, $2000201B, $201B2000, $2000201B
                dc.l $202A2000, $2000202A
                dcb.l 4,$20002000
                dc.l $20302031, $20032003, $40001, $20022000, $20310004
                dc.l $20032002, $20002000, $20022002, $20032002, $20032003
                dc.l $20022003, $20022002, $20032002, $20032003, $20022003
                dc.l $2002201B
                dcb.l 8,$201B201B
                dc.l $20262032, $201B201B, $20262032, $201B201B, $20262032
                dc.l $201B201B, $20262032, $201B3020, $30203020
                dcb.l 3,$201B201B
                dc.b $20, $1B, $20
asc_8B98B:      dc.b $1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' # '
                                        ; DATA XREF: ROM:00015E58↑o
                dc.b '# ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' '
                dc.b $1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' * ',$1B,' '
                dc.b $1B,' * ',0
                dc.b $20
                dc.b $1B,' * ',0
                dc.b ' ',0
                dc.b ' * ',0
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
                dc.b ' 1 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' 0 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l $20022000, $20002000, $28032000
                dcb.l 2,$20002000
                dc.l $20000806, $20002000, $20000805
                dcb.l 2,$20002000
                dc.l $8062000
                dcb.l 4,$20002000
                dc.l $62000, $20002000, $52000, $20000006, $20002030, $20313030
                dc.l $30312031, $20303031, $30302030, $20313030, $30312031
                dc.l $20303031, $30302802, $28032802, $28032000
                dcb.l 5,$20002000
                dc.l $20002030, $20312030, $20312000, $20302031, $20302000
                dc.l $20002030, $20312000, $20002000, $20302000, $20002000
                dc.l $201B2000, $20002000, $20202000, $20002000, $20232000
                dc.l $20002000
                dc.b $20
a24VT2T:        dc.b $1B,' ',$1B,' & 2 ',$1B,'   ! "   # 4 V # T & 2 ',$1B,' T ',$1B,' '
                dc.b 0
                dc.b ' ',0
                dc.b '     ',0
                dc.b ' ',0
                dc.b ' # # ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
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
                dc.b ' | ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $207C2000, $20002001
                dcb.l 2,$20002000
                dc.l $2000207D, $20002000, $2000207D, $20002000, $20002031
                dc.l $20002000, $20002030, $20002000, $20002031
                dcb.l 2,$20002000
                dc.l $20022000, $20002000, $8052000, $20000004
                dcb.l 3,$20002000
                dc.l $20002001
                dcb.l 2,$20002000
                dc.l $20000005
                dcb.l 2,$20002000
                dc.l $42000
                dcb.l 3,$20002000
                dc.l $20012000, $20002000, $20192000, $2000201C, $201D2000
                dc.l $2000201E, $201F2000, $20002020, $2020201A, $201B2832
                dc.l $2000281D, $201B2832, $2009281F
                dc.b $20
a23_1:          dc.b $1B,'(2 ',9,'    (" 3 $ ',0
                dc.w $20C1
                dc.b $20
                dcb.b   1,0                    ; align 2
a8c8c8c8c8c8c8c430:dc.b '8c8c8c8c8c8c8c(4(% 30',9,'(&($() P P8c8c8c8c # # # # ',$1B,' ',$1B
                dc.b ' ',$1B,' ',$1B,'(% P P P8c8c8c8c # # # # ',$1B,' ',$1B,' ',$1B,' '
                dc.b $1B,' P P ',0
                dc.b ' ',0
a8c8c_1:        dc.b '8c8c ',0
                dc.b ' ',0
                dc.b ' # # ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b $20
                dc.b $19, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $201C
                dc.b $20
                dc.b $1D, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $201E
                dc.b $20
                dc.b $1F, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1A
                dc.b $20
                dc.b $1B, $20, $26
                dc.b $20
                dc.b $32, $28, $1D
                dc.b $20
                dcb.b 2,$20
                dc.b $21
                dc.b $20
                dc.b $32, $28, $1F
                dc.b $20
                dc.b $23, $20, $34
                dc.b $20
                dc.b $32, $20, $1B
                dc.b $20
                dc.b $1B, $20, $26
                dc.b $20
                dc.b $32, $20, $4F
                dc.b $20
                dc.b $1B, $30, $4F
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $26
                dc.b $20
                dc.b $32, $20, $1B
                dc.b $28 ; (
                dc.b $1A, $20, $26
                dc.b $20
                dc.b $22
                dcb.b 2,$20
                dc.b $20
                dc.b $1D, $20, $26
                dc.b $20
                dc.b $56, $20, $23
                dc.b $20
                dc.b $1F, $20, $26
                dc.b $20
                dc.b $32, $20, $1B
                dc.b $20
                dc.b $1B, $28, $19
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $281D
                dc.b $28 ; (
                dc.b $1C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $281F
                dc.b $28 ; (
                dc.b $1E, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $207F
                dc.b $20
                dc.b $1B, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2080
                dc.b $20
                dc.b $1B, $20, 0
                dc.b $20
                dc.b $7F, $20, $1B
                dc.b $20
                dc.b $1B, $20, 0
                dc.b $20
                dc.b $80, $20, $1B
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' * ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2001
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
                dc.w $2030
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
                dc.w $2001
                dc.l dword_42000+1
                dc.l dword_42000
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
                dc.w $2000
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' # # ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b '     ',0
                dc.b ' ',0
aV320:          dc.b ' # # # #(V 3 ',$1B,' ',$1B,'(20',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2803
                dc.b $28 ; (
                dc.b 2, $28, $25
                dc.b ' ',9,'(%(&0( ',9,'(((& ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2803
                dc.b $28 ; (
                dc.b 2, $28, 3
                dc.b $28 ; (
                dc.b 2, $20, $1B
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2803
                dc.b $28 ; (
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' '
                dc.b 0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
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
                dc.b '         # # # # ',$1B,' ',$1B,' ',$1B,' * ',$1B,' ',$1B,' * ',0
a242:           dc.b '     ! 2 # # 4 2 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' '
                dc.b 0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b 2, $20, $1B
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2003
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b 2, $20, $26
aV_0:           dc.b ' "     & V # # ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2003
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b '     ',0
                dc.b ' ',0
                dc.b ' # # ',0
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
                dc.w $806
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $805
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $807
                dc.b   8
                dc.b 6, $20, 0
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
                dc.l $62000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $52000
                dc.b $20
                dc.l dword_598+$68
                dc.b 7, $20, $2A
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
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $30, $20, 0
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
                dc.w $2002
                dc.b $20
                dc.b 3, $20, 2
                dc.b $20
                dc.b 3, $20, 0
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
                dc.w $2002
                dc.b $20
                dc.b 3, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2031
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
                dc.b $31, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $42000
                dc.b $20
                dc.b 1, $20, 0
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
                dc.l loc_400
                dc.b 4, $20, 0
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
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b '     ',0
a84:            dc.b '8* # 4 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $287F
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2880
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
a20_0:          dc.b ' 20* ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l dword_42000+2
                dc.b $20
                dc.b 3, $20, 0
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
                dc.w $2002
                dc.b $20
                dc.b 3, $20, 2
                dc.b $20
                dc.b 3, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $303D
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $303F
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b 3, 0, 1
                dc.b $20
                dc.b 3, $20, 2
                dc.b $20
                dc.b 3, $20, $31
                dc.b $20
                dc.b 3, $20, 2
                dc.b $20
                dc.b 3, $20, $30
                dc.b $20
                dc.b 3, $20, 2
                dc.b $20
                dc.b 3, $20, $31
                dc.b $20
                dc.b 3, $20, 0
                dc.b   8
                dc.b 5, $20, 0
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
                dc.l dword_504+$1C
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
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $84, $20, 0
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
                dc.l loc_400
                dc.b 4, $20, 0
                dc.b $20
                dc.l loc_400
                dc.b 4, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
a28c8c8c8c22:   dc.b ' ',$1B,' & 2 ',$1B,'8c8c8c8c ',$1B,' & 2 ',$1B,' ',$1B,' & 2 ',$1B
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' '
                dc.b $1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' & 2 ',0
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
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l $42000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $42000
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
                dc.w $882
                dc.b   8
                dc.b $81, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b   8
                dc.b $82, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $31, $20, 0
                dc.b $20
                dc.l dword_6CD4+$4C
                dcb.b   1,0                    ; align 2
                dc.b $20
                dc.b 3
                dc.b $20
                dc.b 2, 8, $81
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.l dword_6CD4+$4C
                dcb.b   1,0                    ; align 2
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
                dc.b ' ',8,' ',8,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b $20
                dc.b $19, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $201C
                dc.b $20
                dc.b $1D, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $201E
                dc.b $20
                dc.b $1F, $20, 0
                dc.b $20
                dc.b 9, $30, $63
                dc.b $30 ; 0
                dc.b $63, $20, $1A
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $28, $1D
                dc.b $20
                dc.b $1B, $30, $4F
                dc.b $20
                dc.b $20, $28, $1F
                dc.b $20
                dc.b $1B, 0, $BC
                dc.b $10
                dc.b $A0, $30, $63
                dc.b $30 ; 0
                dc.b $63, $10, $BC
                dc.b $10
                dc.b $A0, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B
                dcb.b 2,$20
                dc.b $30 ; 0
                dc.b $4F, $20, $1B
                dc.b $20
                dc.b $1B, $18, $A0
                dc.b   0
                dc.b $BC, $20, $1B
                dc.b $20
                dc.b $26, $18, $A0
                dc.b $10
                dc.b $BC, $30, $63
a0c4V22220u20o2:dc.b '0c ',$1B,' ',$1B,' ',$1B,' & ',$1B,' ',$1B,' ',$1B,' &(4(V 2 &('
                dc.b '!(" 2 & 2 ',$1B,' ',$1B,' ',$1B,' 2 ',$1B,' ',$1B,'0U 2 ',$1B,' '
                dc.b $1B,'0O 2 ',$27,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' '
                dc.b $1B,' ',$1B,' ',$1B,' ',$1B,' 8 9(9(8         ',$1B,' ',$1B,' ',$1B
                dc.b '(20U ',$1B,' ',$1B,'(20O ',$1B,' ',$1B,'(2 ',$1B,' ',$1B,'(',$27
                dc.b '(2(& ',$1B,'    (&(2 ',9,' ',9,'(&(2 ',9,' ',9,'(& ',$1B,' # # '
                dc.b '    ',0
                dc.b ' ',0
                dc.b ' % ',9,' ',0
                dc.b ' ',0
                dc.b ' % ',9,' ',0
                dc.b ' ',0
                dc.b ' # # ',0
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
asc_8C3CE:      dc.b ' ',0              ; DATA XREF: ROM:000D1EB0↓o
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$A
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
                dc.l dword_427A0+$6A
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l dword_42000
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
                dc.l off_420
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.l off_420
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $30 ; 0
                dc.b $3E, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $30 ; 0
                dc.b $3D, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $30 ; 0
                dc.b $3F, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $303E
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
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
                dc.b ' ',8,' ',8,' ',0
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
a88_0:          dc.b '8* ',$1B,' ',$1B,'8* ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
a22_5:          dc.b ' ',$1B,' & 2 ',$1B,' ',$1B,' & 2 ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aT22T222:       dc.b ' t { ',$1B,' & 2 ',$1B,' ',$1B,' & 2 ',$1B,' t { & 2 ',$1B,' ',$1B
                dc.b ' & 2 ',$1B,' ',$1B,' & 2 ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b   0
aM_14:          dc.b 'm ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b   0
                dc.b $6D, $20, 0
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
                dc.w $1081
                dc.b $10
                dc.b $82, $18, $82
                dc.b $18
                dc.b $81, $20, 0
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
                dc.l dword_6CD4+$4C
                dcb.b   1,0                    ; align 2
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.b $20
                dc.l dword_6CD4+$4C
                dcb.b   1,0                    ; align 2
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $38 ; 8
                dc.b $2A, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
a8_3:           dc.b '8* ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,'0* ',0
                dc.w $201B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $30 ; 0
                dc.b $2A, $28, 3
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
                dc.b ' ',$1B,' ',$1B,' ',0
a0c0c_0:        dc.b ' ',9,'0c0c ',0
                dc.b ' ',0
                dc.b '     ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,0
                dc.b $BC
                dc.b $10
                dc.b $A0, $30, $63
                dc.b $30 ; 0
                dc.b $63, $10, $BC
                dc.b $10
                dc.b $A0
                dcb.b 2,$20
                dc.b '       ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $18A0
                dc.b   0
                dc.b $BC, $20, $1B
                dc.b $20
                dc.b $1B, $18, $A0
                dc.b $10
                dc.b $BC, $20, $1B
                dc.b '(2      (" ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $20BD
                dc.b $20
                dc.b $BD
                dcb.b 2,$20
                dc.b $20
                dc.b $21, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2025
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $10, $28, $15
                dc.b $20
                dc.b $10, $20, 0
aT_5:           dc.b '(T # # "    (" ',0
                dc.b ' % ',0
                dc.b ' ',0
                dc.w $2010
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $23
aT_6:           dc.b ' #(T ',0
                dc.w $282E
                dc.b $28 ; (
                dc.b $2E, $28, $2E
                dc.b $28 ; (
                dc.b $2E, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $21
                dc.b '    ("(4 # # #(!       ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b '(!       # # # #        (. ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b '     ',0
                dc.b ' ',0
                dc.b ' # # ',0
                dc.b ' ',0
                dc.b '     ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2803
                dc.b $28 ; (
                dc.b 2, $28, 3
                dc.b $28 ; (
                dc.b 2, $20, 0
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
                dc.b $B, $20, 0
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
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $D, $28, $B
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l dword_427A0+$73
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $280C
                dc.b $20
                dc.b $F, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $280D
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $2B, 0, 4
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
                dc.b $2E, $20, $2E
                dc.b $20
                dc.b $2E, $20, $2E
                dc.b $20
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
                dc.w $2016
                dc.b $20
                dc.b $16, $20, $16
                dc.b $20
                dc.b $16, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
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
                dc.w $2010
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $2B
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $303D
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dc.b $2E, $30, $3F
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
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
a0r:            dc.b '0R @ ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' 1 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' 0 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' 1 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2030
                dc.b $20
                dc.b 2, $20, 0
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
                dc.b $31, $20, 3
                dc.b $20
                dc.b 2, $20, 3
                dc.l dword_42000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2004
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 4, $20, 0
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
                dc.b 2, $20, 3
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
                dc.b $38 ; 8
                dc.b $2A, $20, 0
                dc.b $20
                dc.l off_420
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2031
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $3031
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2030
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',0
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
                dc.b ' ',$1B,' & 2 ',$1B,' ',$1B,' & "   ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
a822422:        dc.b '8* ',$1B,' ',$1B,' ',$1B,' ',$1B,'         # # # # ',$1B,' * ',$1B
                dc.b ' ',$1B,' ',$1B,' & 2 ',$1B,'   ! 2 ',$1B,' # 4 2 ',$1B,' * & 2 '
                dc.b $1B,' ',0
                dc.b ' ',0
                dc.w $2001
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $302A
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
badness1:       dc.b ' ',$1B,'0* t { ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aTTT2222:       dc.b ' t { t { ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' t { & '
                dc.b '2 ',$1B,' ',$1B,' & 2 ',$1B,' ',$1B,' & 2 ',$1B,' ',$1B,' & 2 ',0
                dc.b $20
                dc.b 4, $20, 0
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
                dc.l off_420
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2031
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $28 ; (
                dc.b 3, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $28 ; (
                dc.b $26, $20, $27
                dc.b $20
                dc.b $1B, $20, $10
                dc.b $28 ; (
                dc.b $54
                dcb.b 2,$20
                dc.b $20
                dcb.b 2,$20
                dc.b $10
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $1B
                dc.b '(',$27,'(2 ',0
aT_7:           dc.b '    (T ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2010
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $42
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2011
                dc.b $20
                dc.b $11, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $E, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $E, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $E, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $E, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $2C, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $2C, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $2C, $20, $11
                dc.b $20
                dc.b $11, $20, $11
a56667:         dc.b ' , 5 6 6 6 7 ',0
a897:           dc.b ' 8 9 7 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' 7 ',0
                dc.b ' ',0
                dc.b ' ',0
a666598:        dc.b ' 6 6 6(5(9(8 ',0
                dc.b '(7 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b '(7 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b $28 ; (
                dc.b $37, $20, $16
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $41, $20, $11
                dc.b $20
                dc.b $42, $20, $10
                dc.b $20
                dc.b $43, $20, $11
                dc.b $20
                dc.b $11, $20, $16
                dc.b $30 ; 0
                dc.b $41, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $41
                dc.b $20
                dc.b $41, $20, $41
                dc.b $20
                dc.b $10, $20, $44
                dc.b $20
                dc.b $45, $20, $46
                dc.b $20
                dc.b $10, $30, $41
                dc.b $30 ; 0
                dc.b $41, $30, $41
                dc.b $20
                dc.b $16, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $42, $20, $10
                dc.b $20
                dc.b $10, $20, $F
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, $10
                dc.b $28 ; (
                dc.b $12, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $28 ; (
                dc.b $13, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b 2
                dcb.b 2,$30
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b 3, $30, $31
                dc.b $30 ; 0
                dc.b $30, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
a0001:          dc.b '0001 ',0
                dc.b ' ',0
                dc.w $2003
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
                dc.b ' +(< ',0
                dc.b ' ',0
                dc.b ' 1 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' 0 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b '(<(< < < ',0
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
                dc.w $202B
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
a8_4:           dc.b '8* ',$1B,' ',0
                dc.b $20
                dc.b $95, $20, $32
                dc.b $20
a828c8c8c8c:    dc.b $1B,'8* & 2 ',$1B,'8c8c8c8c ',0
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
                dc.b ' ',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
a8c8c8c8c8c:    dc.b '8c ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,'8c8c8c8c ',0
                dc.b ' ',0
                dc.w $2010
                dc.l $20100806, $20002000, $20000805, $20002000, $20000807
                dc.l $8062000, $20002010, $20102010, $20102000, $20002000
                dc.l $8892000, $20002000, $8892000, $20000006, $6D2010
                dc.l $20102010, $2010380F, $20102010, $20102000, $380F2010
                dc.l $20102000, $20002000, $20002010, $20102000, $20002010
                dc.l $40004, $20002010, $40004
                dcb.l 2,$20002000
                dc.l $20003840, $28522010, $20102000, $20002010, $20102000
                dc.l $200E2011, $20112000, $200E2011, $20112815
                dcb.l 3,$28152815
                dc.l $2815282F, $28152815, $28152814, $28152815, $28152000
                dcb.l 4,$20002000
                dc.l $28022803, $28022030, $20002000, $20002037, $20002000
                dc.l $20002037, $20002000, $20002037, $20002038, $2039203A
                dc.l $203B203B, $203B2000, $20002000, $28372000, $20002000
                dc.l $28372839, $28382000, $2837203B, $203B203B, $283A202C
                dc.l $20112016, $2010202C, $20112016, $2010202C, $20112051
                dc.l $2010202C, $20512015
                dcb.l 3,$20102010
                dc.l $20572010, $20102058, $20592010, $2010205A, $205B2010
                dc.l $20102000
                dcb.l 2,$20002000
                dc.l $20000004, $42000
                dcb.l 2,$20002000
                dc.l $20002001, $20012000, $20002000, $20312000, $20002000
                dc.l $20302000, $20012000, $42000
                dcb.l 6,$20002000
                dc.l $20000001
                dcb.l 3,$20002000
                dc.l $2000202C, $20352000, $2000202C, $20372000, $2000202C
                dc.l $20372000, $2000302C, $20372036, $20362036, $28352000
                dc.l $20002000, $28372000, $20002000, $28372000, $20002000
                dc.l $2837202C, $20002000, $2000202C, $20002000, $2000202C
                dc.l $20002000, $2000302C
                dcb.l 3,$20002000
                dc.l $20202000, $20002000, $20232000, $20002000, $201B2000
                dc.l $20002000, $201B2020, $20202020, $20202023, $20232023
                dc.l $2023201B
                dcb.l 2,$201B201B
                dc.l $3880201B, $201B2020, $20202020, $20202034, $20562023
                dc.l $20232026, $2032201B, $201B3880, $201B201B, $201B2000
                dcb.l 4,$20002000
                dc.l $20042000
                dcb.l 2,$20002000
                dc.l $20002031, $20002000, $20002030, $20002000
                dcb.l 2,$20002001
                dcb.l 2,$20002000
                dc.l $2000006D, $8052000
                dcb.l 4,$20002000
                dc.l $20000004, $42000, $20002000, $20000005, $6D2000
                dcb.l 5,$20002000
                dc.l $20002815, $28152016, $20162815, $28422041, $20412815
                dc.l $202B2000, $20002815, $28513041, $30412010, $20102000
                dc.l $20002041, $20412000
                dcb.l 2,$20002000
                dc.l $20003041, $30412000, $20002031, $20002000, $20002030
                dc.l $20002000, $20000004, $20002004
                dcb.l 2,$20002000
                dc.l $20002010, $20102010, $202B2010
                dcb.l 5,$20102010
                dc.l $2010203C, $203C203C, $203C2015, $20152015, $20152016
                dc.l $20152015, $20152010, $20162015, $2015203C, $203C203C
                dc.l $203C2015
                dcb.l 3,$20152015
                dc.l $202F2015, $2015202F, $2051202B, $20152015, $20102016
                dc.l $20422016, $20102011, $20162010
                dcb.l 2,$20102010
                dc.l $20572010, $20102010, $20522066, $2010300F, $20002010
                dc.l $20102000, $20002010, $20102000, $20003040
                dcb.l 2,$20002000
                dc.l $20000806, $20002000, $20000805, $20002000, $20000807
                dc.l $8062000
                dcb.l 2,$20002000
                dc.l $62000, $20002000, $52000, $20000006, $72000, $20002000
                dc.l $2000302C, $30352000, $2000302B, $283C2000, $20002000
                dc.l $30312000, $20002000
                dc.b $30 ; 0
a00606068501000110:dc.b '006060685(<(< < < 0 10001 1 001000, ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b '0+ ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
a028c8c8c8c2:   dc.b '0* ',$1B,' & 2 ',$1B,'8c8c8c8c ',$1B,' & 2 ',$1B,' ',0
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' & 2 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
a8c:            dc.b '8c ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' & "   ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',9,' ',0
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
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
a8c_0:          dc.b '8c ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.w $2001
                dc.l $20012000
                dcb.l 8,$20002000
                dc.l $20842084
                dcb.l 4,$20002000
                dc.l $20002815, $28152016, $20162815
                dcb.l 5,$28152815
                dc.l $28152000, $20002010, $20102000, $20002010, $20102000
                dc.l $280F2010
                dcb.l 3,$20102010
                dc.l $20102016, $2015203D, $20102010, $2015203E, $20102010
                dc.l $202F2000, $203F2010, $20162015, $202F2051, $2015202F
                dc.l $20512015, $20152051
                dcb.l 3,$20152015
                dc.l $20152010, $20102058, $20592010, $2010205A, $205B2010
                dcb.l 2,$20102010
                dc.l $2010205C, $20102000, $2000006D, $8052000, $40004
                dcb.l 3,$20002000
                dc.l $20012001, $20000005, $6D2000, $20002000, $40004
                dcb.l 3,$20002000
                dc.l $20012001
                dcb.l 2,$20002000
                dc.l $201B2000, $20002000, $201B2000
                dcb.l 3,$20002000
                dc.l $2000302A, $20002000, $2000201B, $20002000, $382A2000
                dc.l $2000382A, $201B2000
                dc.b $38 ; 8
a222:           dc.b '* 2 ',$1B,' ',$1B,' ',$1B,' & 2 ',$1B,' * & 2 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aV2:            dc.b ' ',$1B,' & V # * & 2 ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b '(2 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b '(" ',$1B,' ',$1B,' ',$1B,' ',$1B,'         ',0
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
a8r:            dc.b '(@8R ',0
                dc.b $20
                dc.b $BE, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $28, $40
                dc.b $38 ; 8
                dc.b $52, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dc.b $3D, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dc.b $3E, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $203F
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $203D
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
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
                dc.w $2001
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 1, $20, 0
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
                dc.l byte_40004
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
                dc.b $1B, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $38 ; 8
                dc.b $63, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $1B, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b 2,$20
                dc.b 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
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
                dc.b '       ! ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
a8c_1:          dc.b '8c ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b $20
                dc.b $1B, $20, $22
                dc.b $20
                dcb.b 3,$20
                dc.b $20
                dcb.b 2,$20
                dc.b $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.l byte_40004
                dc.b $20
                dc.b $10, $20, $10
                dc.l byte_40004
                dc.b $20
                dc.b $10, $20, $52
                dc.b $30 ; 0
                dc.b $40, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' + + ',0
                dc.b ' ',0
aJJ:            dc.b ' j(j ',0
                dc.b ' ',0
aJJ_0:          dc.b ' j(j @ ',0
                dc.w $203E
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $47, $20, $48
                dc.b $20
                dc.b $49, $20, $5D
                dc.b $20
                dc.b $4A, $20, $4B
                dc.b $20
                dc.b $4C, $20, $10
                dc.b $20
                dc.b $4D, $20, $4E
                dc.b $28 ; (
                dc.b $4D, $20, $10
                dc.b $20
                dc.b $16, $20, $14
                dc.b $20
                dc.b $11, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $14, $20, $E
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $15, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2011
aB_6:           dc.b ' B @ ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l $10000+1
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
a2228c8c8c8c:   dc.b ' ',$1B,' & 2 ',$1B,' ',$1B,' & 2 ',$1B,' ',$1B,' & 2 ',$1B,'8c8'
                dc.b 'c8c8c ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' # ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l $38632023, $20232023, $2034201B, $3880201B, $20262000
                dc.l $20002000, $20002009, $20002000, $20002056, $20232023
                dc.l $202320B0, $201B201B, $201B2000, $20002000, $201B2000
                dc.l $20002000, $38632000
                dcb.l 2,$20002000
                dc.l $40004, $20002000, $40004
                dcb.l $A,$20002000
                dc.l $20012000
                dcb.l 2,$20002000
                dc.l $20082008
                dcb.l 5,$20002000
                dc.l $2000206A, $286A2000, $2000206A, $286A2000, $20002016
                dc.l $28512000, $20002815
                dcb.l 4,$28152815
                dc.l $2815282F, $28152815, $28152851, $282F2815, $28152010
                dc.l $20102000, $20002010, $20102000, $2000206A, $286A2000
                dc.l $2000206A, $286A2000, $20002015, $20152015, $202F2015
                dc.l $2015202F, $20512015, $202F2051, $2015202F, $20512015
                dc.l $20152051, $20152015, $20102015, $20152015, $20102015
                dc.l $20152015, $20102015, $20152015, $20102010, $20472048
                dc.l $20492010, $204A204B, $204C2010, $204D204E, $284D2010
                dc.l $20102010, $20102040, $20002000, $20002010, $30522040
                dc.l $20002010, $20102010, $30522010, $20102010, $20102000
                dcb.l 3,$20002000
                dc.l $20002010, $20102000, $20002010, $300F2000, $20002000
                dc.l $10001
                dcb.l 6,$20002000
                dc.l $20002030, $20313030, $30312031, $20302001, $42030
                dc.l $20312000, $30302031, $20302000, $30312000
                dcb.l 3,$20002000
                dc.l $302A2000, $20002000, $201B2000, $20002000, $201B201B
                dc.l $20262032, $201B2000, $20002022, $2020302A, $20002000
                dc.l $2000201B, $20002000, $382A2000, $20002000, $20002020
                dc.l $20202020, $20202023, $20232023, $2023201B, $202A201B
                dc.l $201B2000, $20002000
a2422:          dc.b ' ',$1B,'   ! 2 ',$1B,' # 4 2 ',$1B,' * & 2 ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
a222_0:         dc.b ' & 2 ',$1B,' ',$1B,' & 2 ',$1B,' ',$1B,' & 2 ',$1B,' ',$1B,' ',0
                dc.l $20012000, $20302000, $20002030, $20312000, $20302031
                dc.l $20302030, $20312030, $20002000, $20862086
                dcb.l 7,$20002000
                dc.l $20002815, $28152000, $20002815, $28152000, $20002815
                dc.l $28152000, $20002815, $28152815, $2851282F, $28152815
                dc.l $28152851, $282F2815, $28152815, $202B2815, $20162016
                dc.l $20102010, $20412041, $20412010, $20002000, $20002010
                dc.l $30413041, $30412010, $20102010, $20102041, $20422015
                dc.l $20152000, $202B2015, $20153041, $20512015, $20152010
                dcb.l 3,$20152015
                dc.l $20102015, $20152015, $20102015, $20152015, $20102015
                dc.l $20152015
                dcb.l 4,$20102010
                dc.l $300F2010, $20102010, $28122010, $20102010, $2010300F
                dcb.l 3,$20002000
                dc.l $28402000, $28403852
                dcb.l 2,$20102010
                dc.l $20102000, $20002000, $20003852, $20102812, $20002010
                dc.l $20102813, $20002010, $2010300F
                dcb.l 8,$20002000
                dc.l $28022000
                dcb.l 5,$20002000
                dc.l $20002803, $28022803, $28022000
                dcb.l 3,$20002000
                dc.l $2000287D
                dcb.l 3,$287C287D
                dc.l $287C2000
                dcb.l 5,$20002000
                dc.l $30302000, $20002002, $42000, $28032802, $42000, $20002000
                dc.l $20302031, $20002000, $20312030, $20002000, $20002004
                dc.l $20012000, $30302031, $20002000, $30312030, $20002000
                dc.l $30302000, $20002000, $30312000, $20002000, $20302000
                dc.l $20002030, $20312000, $20002031, $20302000, $20002802
                dc.l $28032031, $20302000, $20002030
                dcb.l $D,$20002000
                dc.l $12842, $20412041, $2041202B, $20002000, $20002851
                dc.l $30413041, $30412815, $20102010, $20102041, $20102010
                dc.l $20102000, $20102010, $20103041
                dcb.l 3,$20102010
                dc.l $20102011, $20112016, $20162011, $20112011, $20422011
                dc.l $20112011, $20112010, $20102010, $20102016
                dcb.l 3,$20152015
                dc.l $20152042, $20152015, $20152010
                dcb.l 3,$20152015
                dc.l $20102015, $20162016, $20162015, $205E205F, $205E2015
                dcb.l 2,$20602010
                dc.l $20102010, $20102011, $20112011, $20512010, $20102010
                dc.l $20152010, $20102010, $20152010, $20102010, $20662010
                dc.l $20102010, $2010205C, $20102010, $300F2010, $2010300F
                dc.l $20002010, $300F2000, $2000300F
                dcb.l 6,$20002000
                dc.l $20002031
                dcb.l 3,$20002000
                dc.l $20002008, $20082000, $20002008, $20082002, $20032002
                dc.l $20032000
                dcb.l 7,$20002000
                dc.l $30302000, $20002002, $20042000, $20002003
                dcb.l 2,$20002000
                dc.l $20002031
                dcb.l 2,$20002000
                dc.l $28032000
                dcb.l 6,$20002000
                dc.l $201B2000, $20002000, $201B2000, $20002000, $20202000
                dc.l $20002000, $20232000, $20002000, $2000201B, $201B201B
                dc.l $201B2020, $20202020, $20202023, $20232023, $20232000
                dc.l $20002000
                dc.b $20
a2242:          dc.b $1B,' ',$1B,' & 2 ',$1B,'   ! 2 ',$1B,' # 4 2 ',$1B,' ',0
                dc.b ' ',0
                dc.w $2002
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
                dc.w $3031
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
                dc.l asc_120            ; "Sonic Spinball                         "...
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
a8r_0:          dc.b '(@8R ',0
                dc.b ' ',0
                dc.w $2815
                dc.b $28 ; (
                dc.b $15, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2016
                dc.b $28 ; (
                dc.b $15, $28, $40
                dc.b $38 ; 8
                dc.b $52, $20, $5E
                dc.b $28 ; (
                dc.b $15, $28, $60
                dc.b $20
                dc.b $10, $28, $60
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $20
                dc.b $16, $20, $16
                dc.b $20
                dc.b $16, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $42
                dc.b $20
                dc.b $11, $28, $15
                dc.b $28 ; (
                dc.b $42, $20, $11
                dc.b $20
                dc.b $11, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $41, $20, $41
                dc.b $20
                dc.b $41, $20, $10
                dc.b $20
                dc.b $43, $20, $44
                dc.b $20
                dc.b $45, $20, $10
                dc.b $30 ; 0
                dc.b $41, $30, $41
                dc.b $30 ; 0
                dc.b $41, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $41
                dc.b $20
                dc.b $42, $20, $15
                dc.b $20
                dc.b $15, $20, $46
                dc.b $20
                dc.b $2B, $20, $15
                dc.b $20
                dc.b $15, $30, $41
                dc.b $20
                dc.b $51, $20, $15
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $61, $20, $10
                dc.b $20
                dc.b $61, $20, $15
                dc.b $30 ; 0
                dc.b $60, $20, $10
                dc.b $30 ; 0
                dc.b $60, $20, $15
                dc.b $30 ; 0
                dc.b $5E, $20, $5F
                dc.b $30 ; 0
                dc.b $5E, $20, $15
                dc.b $20
                dc.b $5F, $20, $5E
                dc.b $20
                dc.b $5F, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $5D
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $6E, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $14
                dc.b $20
                dc.b $11, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2011
                dc.b $20
                dc.b $11, $20, $E
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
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
                dc.b   0
                dc.b $76, 0, $77
                dc.b   0
aX01:           dc.b 'x 0 1 ',0
                dc.b ' ',0
a101:           dc.b ' 1 0 1 ',0
a0101XW10:      dc.b ' 0 1 0 1',8,'x',8,'w 1 0 ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dcb.l 4,$20002000
                dc.l $20002031
                dcb.l 9,$20002000
                dc.l $302A2000, $20002000, $201B2000, $20002000, $38632000
                dc.l $20002000
aT2F8c8c8c8cN:  dc.b ' ',$1B,' T & 2 f ',$1B,' ',$1B,' ',$1B,' ',$1B,'8c8c8c8c ',$1B,' '
                dc.b $1B,' ',$1B,' ',$1B,'       n ',0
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
                dc.l $8E2001, $20002000, $8F2000, $20002000, $20000097
                dc.l $980898, $8970099, 0
                dc.l $899009A, 0
                dc.l $89A2000
                dcb.l 2,$20002000
                dc.l $20002840, $3852088E, $38522010, $2010088F, $20102010
                dc.l $2010282E, $38522010, $20102815, $20102010, $20102815
                dc.l $20102010, $20102815, $20102010
                dcb.l 2,$20102061
                dc.l $28153860, $20103860, $2815305E, $205F305E, $2815205F
                dc.l $20BF20C0, $28152842, $20412041, $2041202B, $20432044
                dc.l $20452851, $30413041, $30412815, $20102010, $20102041
                dc.l $20102010, $20102046, $20102010, $20103041
                dcb.l 3,$20102010
                dc.l $20102015, $20102060, $20102015, $20102061, $20102015
                dc.l $20103060, $20102015, $2010305E, $20112010, $20102010
                dc.l $20152010, $20102010, $20152010, $20102010, $20152051
                dc.l $20102010, $20152010, $20102015, $20102010, $20102015
                dc.l $20102010, $20102015, $20102010, $20102015, $300F2010
                dc.l $20102000, $20002010, $300F2000, $2000300F
                dcb.l 3,$20002000
                dc.l $28402000
                dcb.l 4,$20002000
                dc.l $28403852, $28123852, $20102010, $28130077, $782000
                dcb.l 6,$20002000
                dc.l $10782000, $2000006D, $20312000, $2000006D, $20302000
                dc.l $2000006D, $20311878, $18772000, $20302030, $20312000
                dc.l $20002000, $20302031, $20002000, $20002030, $20312000
                dc.l $20002000, $2030302A, $20002000, $2000201B, $20002000
                dc.l $382A2000, $2000382A, $201B2000
                dc.b $38 ; 8
a22T0p:         dc.b '* ',$1B,' ',$1B,' ',$1B,' ',$1B,' & 2 ',$1B,' ',$1B,' & 2 ',$1B
                dc.b ' ',$1B,' & " ',$1B,' ',$1B,' ',$1B,' # ',$1B,' & ~ ',9,' T & ~0'
                dc.b 'P   ! ~ ( # 4 ~ % ',9,' ',9,' ( 30) | % } $ ',9,' ( ',9,' $ 3 %'
                dc.b ' $ 2 & 2 ',$27,' 2 ! "   ~ V #(V ~ "  (" ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $902000
                dcb.l 5,$20002000
                dc.l $2000009B, 0
                dc.b   8
                dc.b $9B, 0, $9C
                dc.b   0
                dc.b $9D, 8, $9D
                dc.b   8
                dc.b $9C, $20, 0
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
                dc.w $890
                dc.b $20
                dc.b $10, $20, $52
                dc.b $30 ; 0
                dc.b $40, $20, 0
                dc.b $30 ; 0
                dc.b $40, $20, 0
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
                dc.w $2815
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $28 ; (
                dc.b $60, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $20
                dc.b $61, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $38 ; 8
                dc.b $60, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $15
                dc.b $20
                dc.b $47, $20, $48
                dc.b $20
                dc.b $49, $20, $15
                dc.b $20
                dc.b $4A, $20, $4B
                dc.b $20
                dc.b $4C, $20, $15
                dc.b $20
                dc.b $4D, $20, $4E
                dc.b $28 ; (
                dc.b $4D, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $28 ; (
                dc.b $12, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, 0
                dc.b $28 ; (
                dc.b $40, $38, $52
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $66, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $30 ; 0
                dc.b $F, $20, $10
                dc.b $20
                dc.b $10, $30, $F
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $30 ; 0
                dc.b $F, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $300F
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
                dc.l loc_400
                dc.b 4, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l dword_11FF0+$10
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $31, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2008
                dc.b $20
                dc.l asc_120            ; "Sonic Spinball                         "...
                dc.b 8, 0, 4
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2030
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
                dc.b 1, $20, 0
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
a8_5:           dc.b '8* ',$1B,' ',8,' ',8,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
a8_6:           dc.b '8* ',0
                dc.b ' ',0
                dc.w $382A
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $26, $20, $32
                dc.b $20
                dc.b $1B, $38, $2A
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
byte_8E361:     dc.b $1B, $20, $1B      ; DATA XREF: ROM:000A1A78↓o
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dcb.b 3,$20
                dc.b $20
                dcb.b 2,$20
                dc.b $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $4F
                dc.b $28 ; (
                dc.b $32, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $28 ; (
                dc.b $32, $20, $1B
                dc.b $20
                dc.b $26, $20, $32
                dc.b $20
                dc.b $1B, $30, $23
                dc.b $30 ; 0
                dc.b $34, $30, $56
                dc.b $30 ; 0
                dc.b $23, $20, $56
                dc.b $20
                dc.b $23, $20, $23
                dc.b $20
                dc.b $34, $20, $32
                dc.b $20
                dc.b $7C, $20, $7D
                dc.b $20
                dc.b $26, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B
                dcb.b 2,$20
                dc.b $20
                dc.b $20, $28, $21
                dc.b $20
                dc.b $21, $10, $A0
                dc.b $18
                dc.b $A0, $28, $34
                dc.b $20
                dc.b $34, $10, $A0
                dc.b $18
                dc.b $A0, $20, $26
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2021
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
aV2_0:          dc.b ' V # # # 2 ',$27,' ',$1B,'(',$27,' ',0
                dc.b ' ',0
                dc.w $97
                dc.b   0
                dc.b $98, $20, 0
                dc.b   0
                dc.b $8E, 0, $99
                dc.l off_2034
                dc.b   0
                dc.b $8F, 0, $9A
                dc.l dword_200C+$1A
                dc.b   0
                dc.b $90, 0, $9B
                dc.l $2000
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
                dc.l $40004
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $40004
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2008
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
                dc.w $2086
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $28 ; (
                dc.b $40, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $3852
                dc.b $20
                dc.b $10, $20, 0
                dc.b $30 ; 0
                dc.b $12, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $3013
                dc.b $20
                dc.b $10, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $15
                dc.b $20
                dc.b $10, $28, $49
                dc.b $28 ; (
                dc.b $48, $28, $15
                dc.b $20
                dc.b $10, $28, $4C
                dc.b $28 ; (
                dc.b $4B, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $47
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $4A
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $6E, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $2F
                dc.b $20
                dc.b $11, $20, $5C
                dc.b $20
                dc.b $10, $20, $10
                dc.b $30 ; 0
                dc.b $F, $20, $10
                dc.b $20
                dc.b $10, $30, $F
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2011
                dc.b $20
                dc.b $11, $20, $E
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
                dc.b $31, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $30, $20, 0
a8_7:           dc.b '8* ',$1B,' ',$1B,' ',0
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' 1 ',0
                dc.b ' ',0
                dc.b ' ',0
a0c0c_1:        dc.b ' ',$1B,' & ',9,' ',9,' ',$1B,' &0c0c ',$1B,' & ',9,' ',9,' ',0
                dc.b ' ',0
aPQP0cRSR0p0q8p008:dc.b ' " ',$27,' ',9,' p q(p0c r s(r ',9,'0p0q8p(',$27,'0 (%0 8c8c8c8'
                dc.b 'c(& ',$1B,' ',$1B,' &8c8c8c8c ',$1B,' ',$1B,' ',$1B,' & "     !'
                dc.b ' ',0
                dc.b ' ',0
                dc.b '(% ',0
                dc.w $2034
                dc.b $10
                dc.b $A0, $20, $55
                dc.l $18A02000, $10A02055, $18A02821, $20202075, $20752000
                dc.l $20002825, $20002010, $20102015, $2010205F, $205F2016
                dc.l $20102020, $20202020, $20202825, $20002000, $20002015
                dc.l $20472048, $20492015, $204A204B, $204C2021, $2000009C
                dc.l $9D2000, $20002000, $20002010, $20002000, $20002010
                dc.l $20002056, $20232000, $20003012, $20102000
                dcb.l 5,$20002000
                dc.l $20002815, $2010204D, $204E2000, $20002849, $28482000
                dc.l $2000284C, $284B282E, $3852204D, $204E284D, $28152815
                dc.l $28152847, $28152815, $2815284A, $28152815, $2815284D
                dc.l $28152815, $28152015, $20102010, $20102015, $205F205F
                dc.l $205F2015, $205F205E, $205F2015, $20102060, $20102015
                dc.l $2010205D, $20152015, $20102010, $2015202F, $20162010
                dc.l $20152014, $20162010, $2015206A, $286A2014, $2011206A
                dc.l $286A2015, $2010206A, $286A2015, $2010206A, $286A2015
                dc.l $20102011, $2011200E, $20002010, $20102000, $20002010
                dc.l $20102000, $20002010, $300F2000
                dcb.l 3,$20002000
                dc.l $20040004, $20012000, $20312030, $20312000, $20302031
                dc.l $20302000, $20002033, $20322803, $20002033, $20322000
                dc.l $20002056, $20272000, $20002022, $20552026, $20332825
                dc.l $201B2026, $20332828, $201D2827, $20342828, $201F2055
                dc.l $20212825, $2020304F, $201B304F, $2026281D, $20202020
                dc.l $2021281F, $20232023, $20342020, $20202020, $2021202B
                dc.l $20152015, $2015202C, $20422015, $2015202C, $20112042
                dc.l $2015202C, $20112011, $20422016, $2016205F, $20102015
                dc.l $20152010, $20102015, $202F2011, $20112015, $205F205F
                dc.l $20102015, $204D204E, $284D202F
                dcb.l 3,$20112011
                dc.l $20112010
                dcb.l 2,$20102010
                dc.l $20002032, $201B2011, $20092032, $201B2011, $20092032
                dc.l $201B2010, $20002032, $201B2000, $20002000, $20002001
                dc.l $42004, $20002030, $20312030, $20002031, $20302031
                dcb.l 2,$20002000
                dc.l $20312000, $20002000, $20302000, $20002000, $20312000
                dc.l $20002000, $20303030, $30312030, $20003031, $30302031
                dc.l $20003030, $30312030, $20003031, $30302031, $20002000
                dc.l $20002840, $38522000, $2000206A, $286A2000, $2000206A
                dc.l $286A2000, $2000206A, $286A2815, $20102010, $20102815
                dc.l $2010205F, $205F2815, $2851205F, $205E2815, $28152010
                dc.l $28602010, $28152815, $2815205F, $28152815, $2815205F
                dc.l $28152815, $28152010, $28152815, $28152015, $20102061
                dc.l $20102015, $20103060, $20102015, $2010305E, $20102015
                dcb.l 2,$20102010
                dc.l $20102015, $2010205F, $205F2015, $300F205F, $205F2015
                dc.l $28122010, $20102015, $20102000, $28403852, $28123852
                dc.l $20102010, $28132010, $20102010, $300F2010, $2010300F
                dc.l $20002000, $20002023, $20232000, $20093863, $38632025
                dc.l $2000201B, $201B3064, $207B201B, $201B2023, $20232023
                dc.l $20233863, $38633863, $3863201B, $201B201B
                dc.b $20
                dc.l $1B201B20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2032
                dc.b $20
                dc.b $1B, $20, $10
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2032
                dc.b $20
                dc.b $1B, $20, $10
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' 2 ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' 1 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' 0',0
                dc.b 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $31, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $30, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
aJJ_1:          dc.b ' j(j ',0
                dc.b ' ',0
                dc.b ' _ _ ',0
                dc.b ' ',0
                dc.w $2016
                dc.b $20
                dc.b $5F, $28, $40
                dc.b $28 ; (
                dc.b $51, $28, $2F
                dc.b $20
                dc.b $10, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $20
                dc.b $61, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $38 ; 8
                dc.b $60, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $30 ; 0
                dc.b $5E, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $6A
                dc.b $28 ; (
                dc.b $6A, $20, $15
                dc.b $20
                dc.b $10, $20, $6A
                dc.b $28 ; (
                dc.b $6A, $20, $15
                dc.b $20
                dc.b $10, $20, $6A
                dc.b $28 ; (
                dc.b $6A, $20, $15
                dc.b $20
                dc.b $10, $20, $6A
                dc.b $28 ; (
                dc.b $6A, $20, $15
                dc.b $20
                dc.b $10, $20, 0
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
aT_8:           dc.b ' t { ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aTT:            dc.b ' t { t { ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
a0d0d:          dc.b '0d ',$1B,' ',$1B,' ',$1B,'0d ',$1B,' ',0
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
a8r_1:          dc.b '(@8R ',0
                dc.b ' ',0
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $16, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $6A
                dc.b $28 ; (
                dc.b $6A, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $6A
                dc.b $28 ; (
                dc.b $6A, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $6A
                dc.b $28 ; (
                dc.b $6A, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $6A
                dc.b $28 ; (
                dc.b $6A, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $20
                dc.b $A, $28, $15
                dc.b $28 ; (
                dc.b $42, $20, $11
                dc.b $20
                dc.b $B, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $C, $28, $A
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $B
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $C
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $10, $20, $5D
                dc.b $20
                dc.b $2F, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $6E, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, $51
                dc.b $20
                dc.b $14, $20, $42
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $15, $20, $14
                dc.b $20
                dc.b $11, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2011
                dc.b $20
                dc.b $11, $20, $E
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
                dc.l $10000+1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b   0
                dc.b $76, 0, $77
                dc.b   0
                dc.b $78, $20, 0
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
                dc.l $10000+1
                dc.b $20
                dcb.b   1,0                    ; align 2
aXW:            dc.b 8,'x',8,'w',0
aM_15:          dc.b 'm ',0
                dc.b $20
                dc.b 1
                dc.l dword_42000+4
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
                dc.w $2031
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $E, $20, $11
                dc.b $28 ; (
                dc.b $2F, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dc.b $E, $20, $11
                dc.b $20
                dc.b $11, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $2B
                dc.b $20
                dc.b $2B, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $28 ; (
                dc.b $42, $28, $14
                dc.b $28 ; (
                dc.b $51, $20, $11
                dc.b $28 ; (
                dc.b $14, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $51, $20, $11
                dc.b $20
                dc.b $D, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $28, $2F
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $20
                dc.b $91, $28, $51
                dc.b $28 ; (
                dc.b $2F, $28, $51
                dc.b $20
                dc.b $92, $28, $D
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $91
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $92
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $42, $28, $42
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, 0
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
                dc.w $2011
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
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
                dc.w $2015
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $14, $20, $16
                dc.b $20
                dc.b $10, $20, $2F
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $51, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $16, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $10, $20, $16
                dc.b $20
                dc.b $16, $20, $16
                dc.b $30 ; 0
                dc.b $F, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $28 ; (
                dc.b $40, $20, 0
                dc.b $28 ; (
                dc.b $40, $38, $52
                dc.b $20
                dc.b $10, $38, $52
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b   0
                dc.b $78, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
a8rY:           dc.b '8R y ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $28 ; (
                dc.b $13, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
aR0:            dc.b ' R0@ ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $6D
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.l dword_6CD4+$4C
                dcb.b   1,0                    ; align 2
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.b $20
                dc.l dword_6CD4+$4C
                dcb.b   1,0                    ; align 2
                dc.w $1878
                dc.b $18
                dc.b $77, 0, $6D
                dc.b $20
                dcb.b   1,0                    ; align 2
a0101101:       dc.b ' 0 1 0 1 1 0 1',0
                dc.b 4, $20, $30
                dc.b $20
a1011010:       dc.b '1 0 1 1 0 1 0 ',0
                dc.b ' ',0
                dc.b ' 0 ',0
                dc.w $2001
                dc.l $20002000, $20012000
                dcb.l 4,$20002000
                dc.l $20002010, $28152000, $20002010, $28152000, $20002010
                dc.l $28152000, $20002010, $28152815
                dcb.l 5,$20102815
                dc.l $20102016, $20102815, $20102010, $28152842, $20112010
                dc.l $28152010, $20102010, $28152010, $20102010, $28152010
                dc.l $20102000, $20002000, $30312000, $20002000, $30302000
                dc.l $20002000, $30312000, $20002000, $30302015, $20152062
                dc.l $20632015, $20152064, $20652015, $20152064, $20652015
                dc.l $20152064, $20652063, $20632862, $20672065, $20652864
                dc.l $20682016, $20652864, $20692065, $20652864, $30682867
                dc.l $20672867, $2812206B, $2068206B, $2010206C, $2069206C
                dc.l $2010306B, $3068306B
                dcb.l 2,$20102010
                dc.l $20522010, $2010300F, $20002010, $300F2000, $2000300F
                dc.l $20002000, $20003040
                dcb.l $A,$20002000
                dc.l $20012001
                dcb.l 4,$20002000
                dc.l $20002003, $20022003
                dcb.l 2,$20002000
                dc.l $20312000, $20002000, $20302000, $20002000, $20312000
                dc.l $20002030, $20312000, $20002031, $20302000, $20002030
                dc.l $20312000, $20002000, $20302030, $20312000, $20312031
                dc.l $20302031, $20302030, $20312030, $42031, $20302031
                dc.l $12010, $28422016, $20102010, $20622063, $20632010
                dc.l $20642065, $20652010, $20642065, $20162016, $20102815
                dc.l $20102063, $28622815, $20102065, $28642815, $20102065
                dc.l $28642815, $20102010, $28152010, $20102010, $28152010
                dc.l $20102010, $28152010, $20102010, $28152010, $20102015
                dc.l $20152064, $20652015, $20152064, $20652015, $20152064
                dc.l $20652015, $20153062, $30632065, $20652864, $30672016
                dc.l $20652864, $20162065, $20652864, $20153063, $30633862
                dc.l $20153867, $30673867, $2010205F, $205F2016, $20102010
                dc.l $206E2015, $20102010, $20102015, $2010205C, $20102010
                dc.l $300F2010, $2010300F, $20002010, $20102000, $20002010
                dc.l $20102000, $2000207A, $287A2000, $2000307A, $387A2000
                dcb.l $A,$20002000
                dc.l $20312000, $20002030, $20302000, $42001, $42031, $20302031
                dc.l $852030, $20310085, $6D2031, $2030006D, $2000006D
                dc.l $872000, $2000006D
                dcb.l 6,$20002000
                dc.l $20000089, $6D2000, $20002000, $6D2000
                dcb.l 5,$20002000
                dc.l $2000006D, $20002000, $2000006D, $6D2000, $20002000
                dc.l $832000
                dcb.l 3,$20002000
                dc.l $30312000, $20002000, $20002803, $28022000
                dcb.l 5,$20002000
                dc.l $20000004, $20012000, $20002001, $42001, $20012000
                dc.l $20002000, $20312000, $20002000, $20302000, $20002000
                dc.l $42000, $20002000, $20302000
                dcb.l 3,$20002000
                dc.l $20002803, $28022803, $28022000, $20002000, $28032000
                dc.l $20002000, $20302000, $20002000, $20312000, $20002000
                dc.l $20302802
                dcb.l 7,$20002000
                dc.l $972000, $2000008E, $992000
                dcb.l 3,$20002000
                dc.l $20000098, $8980897, $20000000, $899, $88E2030, $20312030
                dc.l $20012031, $20302000, $20312000, $20002000, $20302000
                dc.l $20002000, $20312000, $20002010, $28152000, $20002010
                dc.l $28152000, $20002010, $28152000, $20002010, $28422010
                dc.l $20642065, $20652010, $20642065, $20162010, $20642065
                dc.l $20652016, $30623063, $30632065, $28642016, $205F2065
                dc.l $28642067, $28672065, $2864286B, $28683063, $3862286C
                dc.l $2869205F, $20162010, $20102067, $28672010, $2010286B
                dc.l $28682010, $2010286C, $28692010, $20102015, $20152010
                dc.l $20102015, $20152010, $20102015, $202F2011, $2011202F
                dc.l $20112011, $20512010, $2010205D, $20152010, $20102010
                dc.l $202F2051, $20102010, $20102015, $20472048, $20492010
                dc.l $20102015, $20102051, $2016202F, $20112015, $202F2011
                dc.l $2051202F, $20112051, $20152030, $2000006D, $20002000
                dc.l $2002006D, $20002000, $2803006D, $20002000, $20000081
                dcb.l 4,$20002000
                dc.l $208D2000, $20002000, $308D2000
                dcb.l 3,$20002000
                dc.l $20002096, $20002000, $20003096
                dcb.l 4,$20002000
                dc.l $28032000
                dcb.l 4,$20002000
                dc.l $20312000, $20002000, $20302000, $28032000, $20002000
                dc.l $20002004
                dcb.l 5,$20002000
                dc.l $2000008F, $9A2000, $20000090, $9B2000, $20002000
                dc.l $9C2000, $20002000, $20000000, $89A, $88F0000, $89B
                dc.l $890009D, $89D089C
                dcb.l 4,$20002000
                dc.l $20302000, $20002000, $20312000, $20002000, $20302000
                dcb.l 5,$20002000
                dc.l $20002031, $30302000, $20002030
                dcb.l 2,$20002000
                dc.l $20002010, $20102000, $200E2011, $8E2000, $20002010
                dc.l $8F2000, $200E2011, $900097, $980898, $8970099, 0
                dc.b   8
                dc.b $99, 0, $9A
                dc.l 0
                dc.l $89A009B, 0
                dc.l $89B2010, $2016386B, $3868088E, $28153067, $3867088F
                dc.l $28152016, $205F0890, $28152815, $2066386B, $38682010
                dc.l $20103067, $38672010, $2010205F, $20162010, $2010205C
                dc.l $28152010, $20102041, $20422015, $202F2000, $202B202F
                dc.l $20113041, $20112011, $20112010, $20102010, $20102011
                dc.l $20112051, $20152011, $20512015, $20152051
                dcb.l 4,$20152015
                dc.l $204A204B, $204C2015, $204D204E, $284D2015, $20472048
                dc.l $20492015, $204A204B, $204C2010, $20102015, $20152010
                dc.l $20102015, $20152010, $20102015, $20152010, $20102015
                dc.l $20152010, $20102000, $20002010, $20102000, $20002010
                dc.l $20102000, $280F2010, $2010280F, $20102000
                dcb.l 3,$20002000
                dc.l $2000200F, $20002000, $20002010, $200F2000, $20002031
                dc.l $20312031, $20002030, $20302000, $20002031, $20002001
                dcb.l 9,$20002000
                dc.l $880008, $82000
                dcb.l 5,$20002000
                dcb.l 2,$80008
                dcb.l 2,$82000
                dc.l $20000008, $82000, $20000008, $2000006D
                dcb.l 2,$20002000
                dc.l $8E2000
                dcb.l 3,$20002000
                dc.l $20000097, $980898, $8970099, 0
                dc.l $8992000
                dcb.l 2,$20002000
                dc.l $40004, $20002000, $40004, $2000088E
                dcb.l 5,$20002000
                dc.l $20082000, $20002000, $20082000, $20002000, $20002030
                dcb.l 8,$20002000
                dc.l $20002010, $20102000, $200E2011, $20112000, $20002010
                dc.l $202B2000, $20002010, $2851009C, $9D089D, $89C2041
                dc.l $20412041, $20412000, $20002000, $20003041, $30413041
                dc.l $30412010, $28152815, $205D2010, $28152815, $20412010
                dc.l $28152815, $20002010, $28152815, $3041206E, $28422011
                dc.l $20512041, $20412041, $20422000, $20002000, $202B3041
                dc.l $30413041, $28142010
                dcb.l 3,$20102010
                dc.l $20102052, $30403840, $28522000, $20002000, $20002015
                dc.l $204D204E, $284D2015, $20102010, $20102015, $20102010
                dc.l $20102015
                dcb.l 7,$20102010
                dc.l $300F2010, $2010300F, $20002010, $300F2000, $2000300F
                dcb.l 3,$20002000
                dc.l $20312000, $20002030, $20302001
                dcb.l 9,$20002000
                dc.l $8F2000, $20002000, $902000
                dcb.l 3,$20002000
                dc.l $2000009A, 0
                dc.b   8
                dc.b $9A, 0, $9B
                dc.l 0
                dc.l $89B009C, $9D089D, $89C2000, $20002000, $2000088F
                dc.l $20012001, $20000890
                dcb.l 5,$20002000
                dc.l $20002001, $20010004, $20012000, $20002001, $42000
                dcb.l 5,$20002000
                dc.l $20002001
                dcb.l 6,$20002000
                dc.l $20002010, $28152000, $20002010, $28150004, $20002000
                dc.l $20000004, $20002000, $20002010
                dcb.l 3,$20102010
                dc.l $20102000, $20112011, $20112000
                dcb.l 2,$20102010
                dc.l $28152842, $20112010, $28422011
                dcb.l 2,$20112011
                dc.l $20112010, $20102010, $20102011, $20112814, $28152011
                dc.l $28142815, $28152814
                dcb.l 3,$28152815
                dc.l $28152010, $20102014, $20112010, $20102015, $20102010
                dc.l $20102015, $20102010, $20102015, $20102000
                dcb.l 3,$20002000
                dc.l $20003052, $20402840, $38522010, $20102015, $20142015
                dcb.l 5,$20152015
                dc.l $20152042
                dcb.l 2,$20152015
                dc.l $20102010, $283D2015, $20102010, $283E2015, $2010283F
                dc.l $20002015, $2010283D, $20002000, $20102015, $20152000
                dc.l $20102015, $20152000, $20102015, $20152000, $20102015
                dc.l $20150001, $40001, $42000, $20312000, $20002000, $20302000
                dc.l $20002000, $20312000
                dcb.l 7,$20002000
                dc.l $20032002, $20032000
                dcb.l 2,$20002000
                dc.l $20022000, $20003030, $20002000, $20002001, $28032802
                dc.l $28032000
                dcb.l 5,$20002000
                dc.l $20082000
                dcb.l 7,$20002000
                dc.l $20002803, $28022803
                dcb.l 3,$20002000
                dc.l $20002010, $20102000, $20002010, $20102000, $20002000
                dc.l $20102000, $20002000, $20002010, $20002000, $20002010
                dc.l $200F2000, $20002010, $20102010, $20102000
                dcb.l 5,$20002000
                dc.l $20002010, $20102010, $20102000, $20472048, $20492012
                dc.l $204A204B, $204C2013, $204D204E, $284D2010, $20102010
                dc.l $20102000, $20002000, $2000282E, $20002000, $20002815
                dc.l $20002000, $20002815, $282E2000, $20002010, $2010202F
                dc.l $20112010, $20102010, $20102000, $20002010, $20102000
                dc.l $20002010, $20102051, $20162015
                dcb.l 6,$20152015
                dc.l $20152014, $20422015, $20152015, $20142042, $20152015
                dc.l $20152014, $20422015, $20152015, $20142015, $2010283E
                dc.l $20002015, $283F2000, $20002015, $283D2000, $20002042
                dc.l $283E280F, $20102000, $20102015, $20152000, $20102015
                dc.l $20152015, $20102015, $20152015, $20102015, $20152000
                dc.l $20302000, $20002000, $12000, $42031, $20312000, $20002030
                dc.l $20302000
                dcb.l 3,$20002000
                dc.l $42000
                dcb.l 6,$20002000
                dc.l $2000303E, $20102000, $2000303D, $20102000, $2000303F
                dc.l $20102000, $20002004, $20010004
                dcb.l 7,$20002000
                dc.l $42001, $12000
                dcb.l 7,$20002000
                dc.l $20102030, $20002000, $20102031, $20002000, $20022000
                dc.l $20032001, $20002010
                dcb.l 3,$20102010
                dc.l $20102003, $20022003, $20002000, $28032000, $20302010
                dcb.l 3,$20102010
                dc.l $20102000, $20003840, $28522000, $20002000, $20002010
                dcb.l 5,$20102010
                dc.l $20102000, $20002000, $20002010
                dcb.l 4,$20102010
                dc.l $20103840, $28522000, $20002000, $20002815, $28152000
                dc.l $20002815, $2815282E, $20002815, $28152815, $20002815
                dc.l $28152815, $28122000
                dcb.l 6,$20002000
                dc.l $2000200F, $20002010, $20102000, $20002010, $20102000
                dc.l $20002010, $2010200F, $2000202B, $20102010, $20102016
                dcb.l 5,$20152015
                dc.l $2015283C, $283C283C, $283C2015
                dcb.l 5,$20152015
                dc.l $2015283C, $283C283C, $283C2010, $20102014, $20112010
                dc.l $20102015, $20142010, $20102015, $2015202B, $202B2015
                dc.l $20152042, $20102015, $20152011, $20112042, $20152014
                dc.l $20112011, $20422015, $20162016, $20102000
                dcb.l 4,$20002000
                dc.l $20002840, $38522000, $20002010, $20102000, $20002840
                dc.l $38522840, $38522010
                dcb.l 3,$20102010
                dc.l $20162011, $20512010, $383E2000, $20002010, $383D2000
                dc.l $20002010, $383F2000, $20002010, $20102000, $20002010
                dc.l $20102000, $20002010, $20102000, $20002010, $20102000
                dc.l $20002010, $20103052, $20402000
                dcb.l 3,$20002000
                dc.l $20B12000, $20002000, $20B22000
                dcb.l 3,$20002000
                dc.l $200028B1, $20002000, $200028B2
                dcb.l 4,$20002000
                dc.l $20002010, $20102000, $20002010, $20102000, $20002010
                dc.l $20102840, $38522010, $2010383E, $20002000, $2000383D
                dc.l $20002000, $2000383F, $20002000, $20002010, $383E2000
                dc.l $20002000, $2000303E, $20102000, $2000303D, $20102000
                dc.l $2000303F, $20102000, $20002010, $20103052, $20402000
                dc.l $20002010, $20103052, $20402010
                dcb.l 3,$20102010
                dc.l $6D2000
                dcb.l 3,$20002000
                dc.l $2000006D, $6D006D, $2000006D, $20002000, $2000006D
                dcb.l 7,$6D006D
                dc.l $6D2000, $20002030, $20312000
                dcb.l 4,$20002000
                dc.l $20002001
                dcb.l 2,$20002000
                dc.l $20002084
                dcb.l 5,$20002000
                dc.l $20002815
                dcb.l 7,$28152815
                dc.l $28422815, $28152842, $20112815, $28422011, $20112842
                dcb.l 5,$20112011
                dc.l $20102011, $20112011, $42011, $20112011, $20102011
                dc.l $20112011, $42000
                dcb.l 5,$20002000
                dc.l $20012000
                dcb.l 2,$20002000
                dc.l $20002010, $200F2000, $20002010, $20102000, $20002010
                dc.l $20102000, $20002011, $20112000
                dcb.l 3,$20002000
                dc.l $42000, $20002000, $2000202D, $20002000, $42004, $20112011
                dc.l $202C2004, $20112011, $202C0004, $20112011, $202C0004
                dc.l $20112011, $202C202C, $20112042, $2015202C, $20112011
                dc.l $2042202C, $20112011, $2011202C
                dc.b $20
byte_8FFD1:     dc.b $11, $20, $11      ; DATA XREF: ROM:000375BC↑o
                dc.l $20112015, $20152015
byte_8FFDC:     dc.b $20                ; DATA XREF: ROM:000A305C↓o
byte_8FFDD:     dc.b $10, $20, $15      ; DATA XREF: ROM:00013D18↑o
dword_8FFE0:    dc.l $2015202F, $20112042
                                        ; DATA XREF: ROM:000A3064↓o
                                        ; ROM:000A306C↓o
dword_8FFE8:    dc.l $2015205F, $205F2011, $2042205F, $205E2000
                                        ; DATA XREF: ROM:off_A1A64↓o
                                        ; ROM:off_A1A6C↓o ...
dword_8FFF8:    dc.l $20002000, $2000202D
                                        ; DATA XREF: ROM:000192BC↑o
                                        ; ROM:000194B0↑o ...
unk_90000:      dc.b $20                ; DATA XREF: ROM:0000F0E0↑o
                                        ; ROM:00015194↑o ...
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $20002000
                dc.b $20
byte_90009:     dc.b 0                  ; DATA XREF: ROM:00076678↑o
                                        ; ROM:000766D8↑o ...
word_9000A:     dc.w $2000              ; DATA XREF: ROM:off_392AC↑o
                                        ; ROM:0005CE80↑o ...
dword_9000C:    dcb.l 3,$20002000       ; DATA XREF: ROM:000D3230↓o
                                        ; ROM:000D32B6↓o ...
                dc.l $20002010, $20412000
dword_90020:    dc.l $20002016, $20432000, $20002015, $30412000, $20002015
                                        ; DATA XREF: ROM:off_CC618↓o
                                        ; ROM:off_CC666↓o
                dc.l $20162041, $20412041, $20152044, $20452046
                dc.b $20, $15
word_90046:     dc.w $3041              ; DATA XREF: ROM:00044CB8↑o
                                        ; ROM:00044EB8↑o
                dc.b $30, $41, $30
byte_9004B:     dc.b $41                ; DATA XREF: ROM:000767A0↑o
                dc.l $20152016
                dc.b $20, $16, $20
byte_90053:     dc.b $16                ; DATA XREF: ROM:00076800↑o
                dc.l $20152000
                dc.b $20
byte_90059:     dc.b 0, $20, 0          ; DATA XREF: ROM:00076850↑o
                                        ; ROM:000C8DA8↓o
                dcb.l 2,$20002000
                dc.l $2000202E, $38522010, $20102015
                dc.b $20, $10
word_90072:     dc.w $2010              ; DATA XREF: ROM:0004D51C↑o
                dc.l $20102000
                dcb.l 3,$20002000
                dc.l $20002010, $20102010, $30522010, $20102010, $20102000
                dc.l $2000303D, $20102000, $2000303F, $20102000, $202E2010
                dc.l $20102010
unk_900B0:      dc.b $20                ; DATA XREF: ROM:0000F070↑o
                dc.b $15, $20, $10
                dc.l $20103052, $20402000
                dc.b $20, 0, $20
byte_900BF:     dc.b $10                ; DATA XREF: ROM:00061CA0↑o
                dc.l $20103052, $20402010
                dcb.l 3,$20102010
                dc.l $20172000, $20B328B3, $20002000, $20B428B4, $20003052
                dc.l $20402000, $20002817, $20103052, $20402000, $20000097
                dc.b 0, $98, $20
off_900FF:      dc.l dword_8E00         ; DATA XREF: ROM:00076CC4↑o
                dc.b $99
                dc.l $2000
                dc.l $8F009A
                dcb.b 2,0
                dc.b $20
off_9010F:      dc.l dword_8FF4+$C      ; DATA XREF: ROM:00076CE8↑o
                                        ; ROM:00076CF4↑o
                dc.b $9B
                dc.l $898
                dc.l $8972000
                dc.b $20
                dcb.b 2,0
off_9011F:      dc.l $89908          ; DATA XREF: ROM:00076D18↑o
                                        ; ROM:00076D20↑o
byte_90123:     dc.b $8E                ; DATA XREF: ROM:00076D4C↑o
                dc.b $20
byte_90125:     dcb.b 2,0               ; DATA XREF: ROM:00076D54↑o
off_90127:      dc.l $89A08        ; DATA XREF: ROM:00076D5C↑o
                dc.b $8F
                dc.b $20
                dcb.b   3,0                    ; align $10
                dc.l $89B0890, $20002000
                dc.b $20
                dc.b $B3
unk_9013A:      dc.b $28 ; (            ; DATA XREF: ROM:00076DB4↑o
                dc.b $B3
                dc.b $20
byte_9013D:     dc.b 0, $20, 0          ; DATA XREF: ROM:00076DBC↑o
                dc.l $20B428B4, $20002000, $20002840
                dc.b $38, $52, $28
byte_9014F:     dc.b $40                ; DATA XREF: ROM:00076DE4↑o
                dc.l $38522010, $20172000, $20002840, $38522840, $38522010
                dc.l $20102010
                dc.b $20, $10, $20
byte_9016B:     dc.b $10                ; DATA XREF: ROM:00076E44↑o
                dc.l $20102817
                dcb.l 2,$20102010
                dc.l $383D2000, $20002010, $383F2000, $20002010, $2010282E
                dc.l $20002010, $20102815, $20102000
                dcb.l 3,$20002000
                dc.l $20003852
                dcb.l 3,$20102010
                dc.l $20102000
                dcb.l 3,$20002000
                dc.l $20002010, $20103052, $282E2010, $20102010, $28152010
                dc.l $2010006D, $6D2010, $2010006D, $6D2010, $2010006D
                dc.l $20002010, $2010006D, $20002000, $2000006D, $6D2000
                dc.l $20000083, $6D2000
                dcb.l 3,$20002000
                dc.l $20002815, $28152815, $28512815
                dcb.l 5,$28152815
                dc.l $28152011, $20112011, $20112851, $20112011, $20112815
                dc.l $28512011, $20112815, $28152851, $20112000, $20002010
                dc.l $20102000, $20002010, $20102001, $20002010, $20102000
                dc.l $20002010, $20102000
                dcb.l 3,$20002000
                dc.l $20082812
unk_90288:      dc.b $20                ; DATA XREF: ROM:00060100↑o
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $20082813, $20002000, $20002010, $20112011, $202C2008
                dc.l $20112011, $202C2008, $20142011, $202C2010, $20152014
                dc.l $202C2037, $20002000, $20002037, $20002000, $20002037
                dc.l $20002000, $2000203A, $203B203B, $203B2000, $20002000
                dc.l $28372000, $20002000, $28372000, $20002000, $2837203B
                dc.l $203B203B, $283A2011, $20112051, $20602011, $20512015
                dc.l $20612051, $20152015
                dc.b $30, $60, $20
                dc.l $15201520
                dc.b $15
                dc.b $20
                dc.b $6F, $20, 0
                dcb.l 5,$20002000
                dc.b $20
                dc.l $8300
                dc.b $82, 8, $82
                dc.l $832010, $20102015, $20152010, $20102042, $20152010
                dc.l $20102011
                dc.b $20
byte_9034D:     dc.b $42, $20, $10      ; DATA XREF: ROM:00079CB2↑o
                dc.l $20102011, $20112015, $20152015, $202F2015, $20152015
                dc.l $20102015, $2015202F, $20112042, $2015205F, $205F2011
                dc.l $20112011, $20112010, $20102010, $20102011, $20112011
                dc.l $20512010, $20102010, $20152042
                dcb.l 9,$20102010
                dc.l $20102056, $20232034, $20112022, $20202021, $20112010
                dcb.l 2,$20102010
                dc.l $20152010
                dc.b $20, $10, $20
byte_903DF:     dc.b $11                ; DATA XREF: ROM:off_6026E↑o
                dc.l $20422014, $20112011, $20112042, $20102010, $20102057
                dcb.l 2,$20102010
dword_903FC:    dc.l $20102011, $20112011, $20112010
                                        ; DATA XREF: ROM:0004E220↑o
                dcb.l 3,$20102010
                dc.l $205F2010, $20102010, $20182051, $20102010, $20102015
                dc.l $20102010, $20102016, $20102010, $20102818, $20102010
                dc.l $300F2010, $20102010, $280F2010
                dcb.l 3,$20102010
                dc.l $2010202E, $202E009C, $9D2015, $20152010, $20102015
                dc.l $20152010
                dc.b $20, $10, $20
byte_9046F:     dc.b $15                ; DATA XREF: ROM:0007BE8C↑o
                dc.l $20152010, $2010089D, $89C282E, $282E2010
                dc.b $20
                dc.b $10, $28
byte_90483:     dc.b $15                ; DATA XREF: ROM:0004D404↑o
dword_90484:    dc.l $28152010, $20102815, $28152010, $20102815, $2815380F
                dc.l $20102010, $2018200F
                dcb.l 5,$20102010
                dc.l $20102818
                dcb.l 3,$20102010
                dc.l $28512010, $20102010, $28152010, $20102010, $20162010
                dc.l $20102815, $20102011, $28142842, $20112010, $28152851
                dc.l $20112010, $28152815
                dcb.l 2,$20102010
                dc.l $20102011, $28342023, $28562011, $28212020, $28222010
                dcb.l 3,$20102010
                dc.l $28422010
                dcb.l 5,$20102010
                dc.l $20102011, $20112011, $20112010, $20102010, $202B2851
                dc.l $20112011, $20112815, $28512011, $20112010, $2010006D
                dc.l $20002010, $2010006D, $20002010, $20100081, $20002010
                dc.l $20100082
                dcb.l 5,$20002000
                dc.l $20000008, $20002000, $20000008, $82000
                dcb.l 3,$20002000
                dc.l $42000, $20002000, $42010, $20102812, $20002815
                dcb.l 5,$28152815
                dc.l $2815203C, $203C203C, $203C2815, $28152815, $20102815
                dc.l $28152815, $28512815, $28152815, $2815203C, $203C203C
                dc.l $203C2010, $20102010, $20102016, $28512011, $20082010
                dc.l $28152000, $2000202B, $282F200F, $20002010, $200F202E
                dc.l $20002010, $2010202E, $202E2010, $20102015, $20152010
                dc.l $20102015, $20152016, $20422015, $202B2010, $20102016
                dc.l $20102041, $20412041, $20412043, $20442045, $2046203C
                dc.l $203C203C, $203C2015
                dcb.l 5,$20152015
                dc.l $2015202B, $202B202B, $20152010, $206A286A, $20152010
                dc.l $206A286A, $20152010, $206A286A, $20152000
                dcb.l 5,$20002000
                dc.l $20082000, $20002000, $20082000, $20002000, $812000
                dc.l $20002000, $822008, $20002000, $20002008
                dcb.l 9,$20002000
                dc.l $18812010
                dcb.l 2,$20102010
                dc.l $20102011, $20112010
                dcb.l 2,$20102010
                dc.l $20102011, $20112010, $2015205F, $205F2011, $20422010
                dcb.l 2,$20102010
                dc.l $20102011, $20112011, $20112010, $20102010, $20162010
                dcb.l 3,$20102010
                dc.l $20102011, $20112011, $20112010
                dcb.l 5,$20102010
                dc.l $200A2011, $20162010, $200B2010
                dcb.l 3,$20102010
                dc.l $2010280A, $20102010, $2010280B
                dcb.l 2,$20102010
                dc.l $20582059, $20102010, $205A205B
                dcb.l 3,$20102010
                dc.l $20662010
                dcb.l 4,$20102010
                dc.l $20102014, $20112011, $20162015, $20102010, $20102041
                dc.l $20412041, $20412000, $20002000, $20003041, $30413041
                dc.l $30412010, $20102010, $20102016, $20112011, $20112010
                dc.l $20102010, $20102016, $20112011, $20112010, $20102010
                dc.l $20102042, $20152010, $20102010, $20152010, $20102011
                dc.l $20422010
                dcb.l 2,$20102010
                dc.b $20, $10
word_90836:     dc.w $2010              ; DATA XREF: ROM:000766DC↑o
                dc.l $20102815, $28422010, $20102815, $20102010, $20102842
                dc.l $20112010, $20102010, $20102016, $20102010, $20102815
                dc.l $20102010, $20102815, $20102010, $20102842, $20112011
                dc.l $20112010, $28152815, $20102010, $28212822, $20112010
                dc.l $20102010, $20102011, $28142010
                dcb.l 2,$20102010
                dc.l $20102814, $20102010, $20102815, $20102010, $200A2815
                dc.l $20102010, $200B2010
                dcb.l 3,$20102010
                dc.l $2010280A, $20102010, $2010280B, $20102016, $20112016
                dc.l $28152010, $20102010, $28152010, $20102010, $28152010
                dc.l $20102011, $282F2010, $20102000, $20002000
                dc.b $20, 0
word_908FE:     dc.w $2000              ; DATA XREF: ROM:00076C94↑o
byte_90900:     dc.b $20                ; DATA XREF: ROM:0000EFF4↑o
byte_90901:     dc.b 0, $20, 0          ; DATA XREF: ROM:00076C88↑o
                dc.l $2000200F, $200020B5, $20B62010, $200F20B7, $20B82000
                dc.l $B9, $20002000
                dc.b 0, $BA
word_90922:     dc.w $BB                ; DATA XREF: ROM:0007770C↑o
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
                dc.l $800
                dc.b 8, 0, 8
                dc.l $80008
                dc.l $80008
                dc.l $82000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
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
                dc.w $2010
                dc.b $20
                dc.b $10, $20, $11
                dc.b $28 ; (
                dc.b $14, $28, $13
                dc.b $28 ; (
                dc.b $2E, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $42, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $51
                dc.b $20
                dc.b $11, $28, $2E
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $E, $28, $42
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $2C, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $2C, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $2C, $20, $2C
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $E, $20, $2C
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $2C
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $2C
                dc.b $20
                dc.b $11, $20, $11
                dc.b $28 ; (
                dc.b $14, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dc.b $12, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dc.b $13, $20, $14
                dc.b $20
                dc.b $11, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $2F, $20, $10
                dc.b $20
                dc.b $10, $20, $2F
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $30, $41
                dc.b $30 ; 0
                dc.b $41, $30, $41
                dc.b $30 ; 0
                dc.b $41, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $15, $20, $42
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $15, $20, $11
                dc.b $20
                dc.b $42, $20, $15
                dc.b $20
                dc.b $15, $20, $11
                dc.b $20
                dc.b $11, $20, $42
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $6A, $28, $6A
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $67, $28, $67
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $68, $20, $6B
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $69, $20, $6C
                dc.b $20
                dc.b $15, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $23
                dc.b $20
                dc.b $23, $20, $23
                dc.b $20
                dc.b $34
                dcb.b 2,$20
                dc.b $20
                dcb.b 3,$20
                dc.b $20
                dc.b $21, $20, $24
                dc.b $28 ; (
                dc.b $25, $20, $24
                dc.b $28 ; (
                dc.b $25, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $56
                dc.b ' # # # "       ',0
                dc.b ' $(% ',0
                dc.w $2010
                dc.l $20102010, $20102023, $20342010, $2010201B, $20262010
                dc.l $20102032, $201B2023, $20232010, $20102010, $2010280C
                dc.l $20102010, $2010280D, $20102010, $20582010, $20102010
                dc.l $205A2010, $20102010, $20102057, $20102010, $20142059
                dc.l $20102010, $2015205B, $20102010, $20152015, $20102010
                dc.l $20102042
                dcb.l 4,$20102010
                dc.l $20562023, $20232010
                dc.b $20, $10
byte_90B5A:     dc.b $20                ; DATA XREF: ROM:0007777C↑o
byte_90B5B:     dc.b $10                ; DATA XREF: ROM:00077778↑o
unk_90B5C:      dc.b $20                ; DATA XREF: ROM:0007776A↑o
                dc.b $10, $20, $56
                dc.b $20
                dc.b $23, $20, $23
                dc.b $20
                dc.b $23, $20, $22
                dc.b $30 ; 0
                dc.b $55, $30, $55
                dc.b $20
                dcb.b 2,$20
                dc.b $23
                dc.b $20
                dc.b $23, $20, $23
                dc.b $20
                dc.b $34, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $56
                dc.b $20
                dc.b $23, $20, $23
                dc.b $20
                dc.b $23, $20, $22
                dc.b $20
                dcb.b 3,$20
                dc.b $20
                dcb.b 2,$20
                dc.b $93
                dc.b $28 ; (
                dc.b $34, $20, $23
                dc.b $20
                dc.b $23, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $23
                dc.b $20
                dc.b $23, $20, $23
                dc.b $28 ; (
                dc.b $56
                dcb.b 2,$20
                dc.b $20
                dcb.b 3,$20
                dc.b $28 ; (
                dc.b $22, $20, $23
                dc.b $20
                dc.b $23, $20, $34
                dc.b $20
                dc.b $93, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $34
                dc.b $20
                dc.b $23, $20, $23
                dc.b $20
                dc.b $23, $28, $21
                dc.b $20
                dcb.b 3,$20
                dc.b $20
                dcb.b 2,$20
                dc.b $25
                dc.b $28 ; (
                dc.b $24, $28, $24
                dc.b $28 ; (
                dc.b $24, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $23
                dc.b $20
                dc.b $23, $20, $23
                dc.b $28 ; (
                dc.b $56
                dcb.b 2,$20
                dc.b $30 ; 0
                dc.b $55, $30, $55
                dc.b $28 ; (
                dc.b $22, $28, $34
                dc.b $20
                dc.b $23, $20, $23
                dc.b $20
                dc.b $23, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $23
                dc.b $20
                dc.b $23, $28, $56
                dc.b $20
                dc.b $10, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $C, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $D, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $C
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $D
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dc.b $B5, $20, $B6
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, $F
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2066
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $F, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b ' %($ ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $200F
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
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
badness2:       dc.b '8@(R ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2010
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $51, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $2C, $28, $51
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $2C, $28, $15
                dc.b $20
                dc.b $16, $20, $11
                dc.b $20
                dc.b $2C, $28, $15
                dc.b $20
                dc.b $16, $20, $11
                dc.b $20
                dc.b $2C, $20, $2C
                dc.b $20
                dc.b $11, $28, $14
                dc.b $28 ; (
                dc.b $15, $20, $2C
                dc.b $20
                dc.b $16, $28, $15
                dc.b $28 ; (
                dc.b $42, $20, $2C
                dc.b $20
                dc.b $16, $28, $42
                dc.b $28 ; (
                dc.b $14, $20, $2C
                dc.b $28 ; (
                dc.b $14, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $12
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, $13
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $16
                dc.b $20
                dc.b $17, $20, $10
                dc.b $20
                dc.b $14, $20, $11
                dc.b $20
                dc.b $11, $20, $10
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $28, $17
                dc.b $20
                dc.b $16, $20, $10
                dc.b $20
                dc.b $10, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $47
                dc.b $20
                dc.b $48, $20, $49
                dc.b $20
                dc.b $10, $20, $4A
                dc.b $20
                dc.b $4B, $20, $4C
                dc.b $20
                dc.b $10, $20, $4D
                dc.b $20
                dc.b $4E, $28, $4D
                dc.b $20
                dc.b $17, $20, $11
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $42, $20, $16
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $20, $16
                dc.b $20
                dc.b $11, $20, $11
                dc.b $20
                dc.b $11, $28, $17
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $15, $20, $42
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $15, $20, $11
                dc.b $20
                dc.b $42, $20, $16
                dc.b $20
                dc.b $2F, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $17, $20, $10
                dc.b $30 ; 0
                dc.b $68, $30, $6B
                dc.b $20
                dc.b $15, $20, $10
                dc.b $30 ; 0
                dc.b $67, $38, $67
                dc.b $20
                dc.b $15, $20, $11
                dc.b $20
                dc.b $2B, $20, $2B
                dc.b $20
                dc.b $15, $28, $17
                dc.b $20
                dc.b $10, $20, $16
                dc.b $20
                dc.b $42, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $10, $20, $15
                dc.b $20
                dc.b $15, $20, $2F
                dc.b $20
                dc.b $11, $20, $16
                dc.b $20
                dc.b $2F, $20, $11
                dc.b $20
                dc.b $11, $20, $52
                dc.b $30 ; 0
                dc.b $40, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $202D
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $202D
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
                dc.b ' ',8,' ',8,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l $40004
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
a8c8c_2:        dc.b '8c8c ',9,' ',0
                dc.b ' # #0* ',0
a00c0c0c0c4:    dc.b ' ',$1B,' ',$1B,' ',$1B,'0* ',$1B,' ',$1B,' ',$1B,' ',$1B,'0c0c0'
                dc.b 'c0c # # # 4 ',$1B,' ',$1B,' ',$1B,' & ',$1B,' ',$1B,' * ',0
                dc.w $2032
                dc.b $20
                dc.b $1B, $20, $1B
                dc.l $201B2032, $201B201B, $201B2032, $2055201B, $201B208A
                dc.l $20202020, $20202891, $20102010, $20102892, $20102010
                dc.l $205C2010
                dcb.l 2,$20102010
                dc.l $20102057
                dcb.l 2,$20102010
                dc.l $20152010, $20102010, $20152010, $20102010, $20152014
                dc.l $20112011, $20422010, $2032201B, $201B2010, $2032201B
                dc.l $201B2010, $2032201B, $201B2010, $20222020, $2020201B
                dc.l $201B201B, $2026201B, $201B201B, $20262055, $20552055
                dc.l $20262020, $20202020, $288A3063, $30633063, $30632056
                dc.l $20232023, $28802032, $201B201B, $201B2000, $282A201B
                dc.l $201B2009, $20102010, $20102000, $20002010, $2010287F
                dc.l $20002010, $20102000, $20002000, $20002010, $20102010
                dc.l $20092010, $20102000, $20002010, $20102000, $207F2000
                dc.l $20002000, $20003863, $38633863, $38632080
                dc.b $20
aV2_1:          dc.b '# #(V ',$1B,' ',$1B,' ',$1B,'(2 ',$1B,' ',$1B,' * ',0
                dc.w $2826
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $28, $26
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $28, $26
                dc.b $20
                dc.b $55, $20, $55
                dc.b $20
                dc.b $55, $20, $8A
                dc.b $20
                dcb.b 3,$20
                dc.b $20
                dcb.b 2,$20
                dc.b $1B
                dc.b $20
                dc.b $1B, $28, $32
                dc.b $20
                dc.b $10, $20, $1B
                dc.b $20
                dc.b $1B, $28, $32
                dc.b $20
                dc.b $10, $20, $1B
                dc.b $20
                dc.b $1B, $28, $32
                dc.b $20
                dc.b $10
                dcb.b 2,$20
                dc.b $20
                dc.b $20, $28, $22
                dc.b $20
                dc.b $10, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $28 ; (
                dc.b $42, $20, $11
                dc.b $28 ; (
                dc.b $14, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $91, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $92, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $91
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $92
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $5C, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 9
                dc.b $20
                dc.b $B7, $20, $B8
                dc.b $20
                dc.b 9, $28, $34
                dc.b $20
                dc.b $23, $20, $23
                dc.b $28 ; (
                dc.b $56, $28, $26
                dc.b $20
                dc.b $1B, $20, $55
                dc.b $28 ; (
                dc.b $32, $28, $21
                dc.b $20
                dcb.b 3,$20
                dc.b $28 ; (
                dc.b $8A, $38, $63
a8c8c8c4:       dc.b '8c8c8c(4 # # #(& ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b '(* ',$1B,' ',$1B,' ',0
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
                dc.b ' - ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b $20
                dc.b $2D, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $11
                dc.b $28 ; (
                dc.b $2F, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $11
                dc.b $20
                dc.b $11, $28, $2F
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $20
                dc.b $6A, $28, $6A
                dc.b $20
                dc.b $2B, $28, $15
                dc.b $30 ; 0
                dc.b $67, $38, $67
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $20
                dc.b $10, $20, $2B
                dc.b $28 ; (
                dc.b $2F, $28, $42
                dc.b $20
                dc.b $16, $20, $10
                dc.b $20
                dc.b $17, $28, $3C
                dc.b $28 ; (
                dc.b $3C, $28, $3C
                dc.b $28 ; (
                dc.b $3C, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $20, $16
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $17
                dc.b $20
                dc.b $16, $20, $16
                dc.b $20
                dc.b $16, $28, $3C
                dc.b $28 ; (
                dc.b $3C, $28, $3C
                dc.b $28 ; (
                dc.b $3C, $28, $15
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $28 ; (
                dc.b $42, $28, $15
                dc.b $20
                dc.b $16, $28, $42
                dc.b $20
                dc.b $16, $28, $42
                dc.b $20
                dc.b $11, $20, $16
                dc.b $20
                dc.b $17, $20, $2B
                dc.b $20
                dc.b $16, $20, $10
                dc.b $28 ; (
                dc.b $42, $20, $16
                dc.b $28 ; (
                dc.b $49, $28, $48
                dc.b $28 ; (
                dc.b $47, $20, $10
                dc.b $28 ; (
                dc.b $4C, $28, $4B
                dc.b $28 ; (
                dc.b $4A, $28, $17
                dc.b $20
                dc.b $4D, $20, $4E
                dc.b $28 ; (
                dc.b $4D, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $18, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $18
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.l $62010
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $18, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, 8, 6
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $1B
                dc.b $30 ; 0
                dc.b $2A, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.w $208B
                dc.b ' # # # ',0
                dc.b $20
                dc.b $8C, $30, $4F
                dc.b $20
                dc.b $1B, $20, 0
                dc.b $20
                dc.b $8A, $20, $1B
                dc.b $20
                dc.b $26, $20, 0
                dc.b $20
                dc.b $8B, $20, $1B
                dc.b ' & # # # #       ',$1B,' $(% ',0
                dc.b $20
                dc.b $32, $20, $24
                dc.b $28 ; (
                dc.b $28, $20, 9
                dc.b $20
                dc.b $32, $20, $34
                dc.b $20
                dc.b $58, $20, $59
                dc.b $20
                dc.b $10, $20, $26
                dc.b $20
                dc.b $5A, $20, $5B
                dc.b $20
                dc.b $10, $20, $26
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $16, $20, $26
                dc.b $20
                dc.b $5C, $20, $10
                dc.b $20
                dc.b $15, $20, $15
                dc.b $20
                dc.b $10, $20, $56
                dc.b $20
                dc.b $23, $20, $15
                dc.b $20
                dc.b $10, $20, $32
                dc.b $20
                dc.b $1B, $20, $15
                dc.b $20
                dc.b $10, $20, $32
                dc.b $20
                dc.b $1B, $20, $15
                dc.b $20
                dc.b $10, $20, $32
                dc.b $20
                dc.b $1B,' # # # # ',$1B,'       & $(% ',0
                dc.w $2026
                dc.b $20
                dc.b $24
                dcb.b 2,$28
                dc.b $20
                dc.b 9, $20, $23
                dc.b $20
                dc.b $23, $20, $23
                dc.b $28 ; (
                dc.b $8B, $20, $1B
                dc.b $30 ; 0
                dc.b $4F, $28, $8C
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2032
                dc.b $20
                dc.b $1B, $28, $8A
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2032
                dc.b $20
                dc.b $1B, $28, $8B
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $208B
                dc.b ' # # # ',0
                dc.b $20
                dc.b $8C, $30, $4F
                dc.b $20
                dc.b $1B, $20, 0
                dc.b $20
                dc.b $8A, $20, $1B
                dc.b $28 ; (
                dc.b $32, $20, 0
                dc.b $20
                dc.b $8B, $20, $1B
                dc.b '(2 # # # #       ',$1B,' ',0
                dc.b $20
                dc.b $25, $28, $24
                dc.b $28 ; (
                dc.b $26, $20, 9
                dc.b $20
                dcb.b 2,$28
                dc.b $24
                dc.b $28 ; (
                dc.b $26, $20, $23
                dc.b $28 ; (
                dc.b $56, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $1B
                dc.b $28 ; (
                dc.b $32, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $1B
                dc.b $28 ; (
                dc.b $32, $20, $10
                dc.b $28 ; (
                dc.b $15, $20, $1B
                dc.b $28 ; (
                dc.b $32, $20, $10
                dc.b $28 ; (
                dc.b $15, $28, $15
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2815
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2815
                dc.b $20
                dc.b $10, $20, $10
                dc.b $28 ; (
                dc.b $34, $28, $15
                dc.b $20
                dc.b $10, $20, $6E
                dc.b $28 ; (
                dc.b $26, $20, $B5
                dc.b $20
                dc.b $B6, $20, $25
                dc.b $28 ; (
                dc.b $24, $20, $B7
                dc.b $20
                dc.b $B8, $20, $25
aV_1:           dc.b '($(V ',0
                dc.w $2025
                dc.b $28 ; (
                dc.b $24, $28, $32
                dc.b $20
                dc.b 9, $20, $28
                dc.b $28 ; (
                dc.b $24, $28, $34
                dc.b $20
                dc.b $23, $20, $23
                dc.b $28 ; (
                dc.b $8B, $28, $26
                dc.b $30 ; 0
                dc.b $4F, $28, $8C
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2826
                dc.b $20
                dc.b $1B, $28, $8A
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2826
                dc.b $20
                dc.b $1B, $28, $8B
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $28 ; (
                dc.b $2A, $20, 0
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
                dc.b $30 ; 0
                dc.b 9, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
a8r_2:          dc.b '(@8R ',0
                dc.b ' ',0
                dc.w $3013
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $3012
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $16, $20, $11
                dc.b $28 ; (
                dc.b $2F, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $18, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, 8, 6
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2818
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $62000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $52000
                dc.b $20
                dc.l dword_598+$68
                dc.b 7, $20, 0
                dc.b $20
                dc.l dword_4FC+4
                dc.b 4, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l dword_4060C+$1F9
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $807
                dc.b   8
                dc.b 6, $20, 0
                dc.b $20
                dc.l loc_408
                dc.b 5, $20, 0
                dc.b $20
                dc.l off_420
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',$1B,' ',$1B,' ',$1B,' ',8,' ',$1B,' ',$1B,' ',$1B,' ',8,' ',$1B
                dc.b ' ',$1B,' ',$1B,' ',8,' ',$1B,' ',$1B,' ',$1B,' ',8,' ',$1B,' ',$1B
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$1B,' ',$1B,'0* ',0
                dc.b ' ',$1B,' ',$27,' ',$1B,'({0{ ',$1B,' ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.w $208C
                dc.l $20262000, $2000208A, $20262874, $2000208B
                dc.b ' & ',$1B,' ',$1B,' ',$1B,' & ',9,' ',9,' ',9,' 2 )(( ',0
                dc.l $20322024, $28252093, $20322063, $20633009, $2032201B
                dc.l $20232034, $2055201B, $209E209F, $A02055, $20A100A2
                dc.l $A3201B, $20A100A4, $A52055, $2056201B, $201B08A0
                dc.l $20A820A9, $201B08A3
                dc.b 8
                dc.l $A220AA20
                dc.b $55, 8, $A5
                dc.l $8A420AA, $201B2026, $20092009, $20092026, $20292828
                dc.l $20002026, $20242825, $20932026, $20632063, $30092032
                dc.l $288C2000, $20002032, $288A2000, $20002032, $288B2000
                dc.l $20742032, $201B201B, $201B2000, $2000201B, $201B2000
                dc.b $38 ; 8
a8_8:           dc.b '* ',$1B,' ',$1B,' { ',$1B,'(',$27,' ',$1B,' ',$1B,' ',$1B,' ',$1B
                dc.b '8{ ',$1B,' ',$1B,' ',0
                dc.b ' ',0
                dc.w $201B
                dc.b $20, $1B, $20
                dc.l $200020
a8_9:           dc.b $1B,'8{ ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $3874
                dc.b $20
                dc.w $20
                dcb.b   1,0                    ; align 4
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $31, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $30, 0, 4
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.l asc_120            ; "Sonic Spinball                         "...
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
                dc.b ' ',$1B,'(',$27,' ',$1B,' &0{ ',$1B,' ',$1B,' & ',0
a0t0_1:         dc.b '0t0{ & ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l $20262063
                dc.b $20, $63, $30
                dc.w $920
                dc.b $22, $20, $56
                dc.b $20
                dc.b $23, $20, $23
                dc.l $20342032, $201B201B, $20212032, $201B2026, $2056201B
                dc.l $20A110A4, $10A52022, $20A600A7, $10A32056, $20232023
                dc.l $2023201B, $201B201B, $201B18A5, $18A420AA, $201B18A3
                dc.l $8A720AB
                dc.b $20
a4CC0V442228:   dc.b '! # # # 4 ',$1B,' ',$1B,' ',$1B,' ',$1B,' & c c0',9,' V # # 4 "'
                dc.b ' ',$1B,' ',$1B,' & 4 2 ',$1B,' & 2 ',$1B,' ',$27,' ',$1B,' 2 ',$1B
                dc.b ' ',$1B,'8{ 28{8t ',0
                dc.b ' 2 ',0
                dc.b ' ',0
                dc.b ' ',0
a88t:           dc.b ' ',$1B,'8{8t ',0
a8t_0:          dc.b '8t ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l $20742001
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.l $20312001, $20002000, $20302001, $20002000, $20002001
                dcb.l 3,$20002000
                dc.l $20002874, $20002000, $2000201B, $20002000, $20003880
                dc.l $20002013, $30522000, $201B2026
                dc.b $20, $32
                dc.w $382A
                dc.b $20
                dc.b $1B, $20, $26
                dc.l $20322022, $20202021
                dc.b $20, $22
                dc.w $2094
                dc.b $20
                dc.b $94, $20, $94
                dc.b $20
                dc.b $94, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B
                dcb.b 2,$20
                dc.b $20
                dcb.b 3,$20
                dc.b $20
                dcb.b 2,$20
                dc.b $94
                dc.b $20
                dc.b $94, $20, $94
                dc.b $20
                dc.b $94, $20, $26
                dc.b ' 2 ',$1B,' ',0
                dc.w $2026
                dc.b $20
                dc.b $32, $20, $1B
                dc.b $30 ; 0
                dc.b $2A, $20, $21
                dc.b $20
                dc.b $22
                dcb.b 2,$20
                dc.b $20
                dcb.b 2,$20
                dc.b $94
                dc.b $20
                dc.b $94, $20, $94
                dc.b $20
                dc.b $94, $20, 0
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
                dc.b $74, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $1B, $38, $52
                dc.b $28 ; (
                dc.b $13, $20, 0
                dc.b $30 ; 0
                dc.b $80, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $1B, $20, $7B
                dc.b $28 ; (
                dc.b $80, $20, 0
                dc.b $30 ; 0
                dc.b $80, $20, $1B
                dc.b $20
                dc.b $1B, $28, $7F
                dc.b $30 ; 0
                dc.b $7F, $20, $1B
                dc.b $20
                dc.b $1B, $28, $80
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $207F
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $20
                dc.b $1B, $20, $80
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $38 ; 8
                dc.b $80, $20, 0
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
                dc.w $387F
                dc.b $20
                dc.b $12, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dc.b $13, $20, $10
                dc.b $20
                dc.b $10, $20, $12
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $13
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $28, $12
                dc.b $30 ; 0
                dc.b $7F, $20, $10
                dc.b $20
                dc.b $10, $28, $13
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, $52
                dc.b $20
                dcb.b   1,0                    ; align 2
aR0_0:          dc.b ' R0@ ',0
                dc.b ' ',0
                dc.w $201B
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $28 ; (
                dc.b $7F, $30, $80
                dc.b $20
                dc.b $1B, $20, $1B
                dc.b $28 ; (
                dc.b $80, $20, 0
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
                dc.b $31, 0, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.l $12000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $31, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $30, $38, $40
                dc.b $28 ; (
                dc.b $52, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, $10
                dc.b $20
                dc.b $10, $20, $52
                dc.b $30 ; 0
                dc.b $40, $20, $10
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2010
                dc.b $20
                dc.b $10, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
a00000000010101010:dc.b '00000000010101010000000001010101 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l $20312002, $20032002, $12000, $20002000, $20312000
                dc.l $20002000, $20302000, $12000
                dcb.l 5,$20002000
                dc.b $20, 0
                dc.l $20002000
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.l $20002000, $42000, $20002000, $20310004, $20002000
                dc.l $20302000, $20002000, $20312000, $20022000, $20000001
                dcb.l 3,$20002000
                dc.l $20312000, $20002000, $20302000, $20032000, $20002000
                dc.l $20000001, $20022000
                dcb.l 5,$20002000
                dc.l $20312003, $20022003, $12000, $20002000, $20312000
                dc.l $20002000, $20302000, $20002000, $20302803, $28022803
                dc.l $42000, $20002000, $20312000, $20002000
                dc.b $20, $30
