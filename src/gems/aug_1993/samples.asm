; ---------------------------------------------------------------------------
; GEMS sample (DAC) bank of the Aug 1993 prototype.
; Reference only: not part of the build.
; ---------------------------------------------------------------------------

; Each header: flags, 24-bit offset of the data from rom_GEMS_Samples, then
; skip, first, loop and end lengths (16-bit, little endian).

rom_GEMS_Samples:
                dc.b    $25,(GEMS_Sample00-rom_GEMS_Samples)&$FF,((GEMS_Sample00-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample00-rom_GEMS_Samples)>>16  ; sample $00
                dc.b    $00,$00,$73,$0A,$00,$00,$00,$00
                dc.b    $25,(GEMS_Sample01-rom_GEMS_Samples)&$FF,((GEMS_Sample01-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample01-rom_GEMS_Samples)>>16  ; sample $01
                dc.b    $00,$00,$B3,$05,$00,$00,$00,$00
                dc.b    $05,(GEMS_Sample02-rom_GEMS_Samples)&$FF,((GEMS_Sample02-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample02-rom_GEMS_Samples)>>16  ; sample $02
                dc.b    $00,$00,$36,$0C,$00,$00,$00,$00
                dc.b    $25,(GEMS_Sample03-rom_GEMS_Samples)&$FF,((GEMS_Sample03-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample03-rom_GEMS_Samples)>>16  ; sample $03
                dc.b    $00,$00,$6A,$06,$00,$00,$00,$00
                dc.b    $05,(GEMS_Sample04-rom_GEMS_Samples)&$FF,((GEMS_Sample04-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample04-rom_GEMS_Samples)>>16  ; sample $04
                dc.b    $00,$00,$1F,$10,$00,$00,$00,$00
                dc.b    $45,(GEMS_Sample05-rom_GEMS_Samples)&$FF,((GEMS_Sample05-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample05-rom_GEMS_Samples)>>16  ; sample $05
                dc.b    $00,$00,$B9,$13,$00,$00,$00,$00
                dc.b    $45,(GEMS_Sample06-rom_GEMS_Samples)&$FF,((GEMS_Sample06-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample06-rom_GEMS_Samples)>>16  ; sample $06
                dc.b    $00,$00,$FA,$08,$00,$00,$00,$00
                dcb.b   12,0                     ; sample $07: unused
                dc.b    $0A,(GEMS_Sample08-rom_GEMS_Samples)&$FF,((GEMS_Sample08-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample08-rom_GEMS_Samples)>>16  ; sample $08
                dc.b    $00,$00,$41,$0F,$00,$00,$00,$00
                dcb.b   12,0                     ; sample $09: unused
                dcb.b   12,0                     ; sample $0A: unused
                dcb.b   12,0                     ; sample $0B: unused
                dc.b    $65,(GEMS_Sample0C-rom_GEMS_Samples)&$FF,((GEMS_Sample0C-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample0C-rom_GEMS_Samples)>>16  ; sample $0C
                dc.b    $00,$00,$52,$0D,$00,$00,$00,$00
                dc.b    $65,(GEMS_Sample0D-rom_GEMS_Samples)&$FF,((GEMS_Sample0D-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample0D-rom_GEMS_Samples)>>16  ; sample $0D
                dc.b    $00,$00,$C6,$0F,$00,$00,$00,$00
                dcb.b   12,0                     ; sample $0E: unused
                dc.b    $65,(GEMS_Sample0F-rom_GEMS_Samples)&$FF,((GEMS_Sample0F-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample0F-rom_GEMS_Samples)>>16  ; sample $0F
                dc.b    $00,$00,$E5,$0B,$00,$00,$00,$00
                dc.b    $65,(GEMS_Sample10-rom_GEMS_Samples)&$FF,((GEMS_Sample10-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample10-rom_GEMS_Samples)>>16  ; sample $10
                dc.b    $00,$00,$6B,$08,$00,$00,$00,$00
                dcb.b   12,0                     ; sample $11: unused
                dc.b    $45,(GEMS_Sample12-rom_GEMS_Samples)&$FF,((GEMS_Sample12-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample12-rom_GEMS_Samples)>>16  ; sample $12
                dc.b    $00,$00,$AA,$07,$00,$00,$00,$00
                dcb.b   12,0                     ; sample $13: unused
                dc.b    $65,(GEMS_Sample14-rom_GEMS_Samples)&$FF,((GEMS_Sample14-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample14-rom_GEMS_Samples)>>16  ; sample $14
                dc.b    $00,$00,$4A,$0E,$00,$00,$00,$00
                dc.b    $65,(GEMS_Sample15-rom_GEMS_Samples)&$FF,((GEMS_Sample15-rom_GEMS_Samples)>>8)&$FF,(GEMS_Sample15-rom_GEMS_Samples)>>16  ; sample $15
                dc.b    $00,$00,$54,$0B,$00,$00,$00,$00

GEMS_Sample00:  incbin  "src/gems/aug_1993/sample_00.bin"   ; 2675 bytes
GEMS_Sample01:  incbin  "src/gems/aug_1993/sample_01.bin"   ; 1459 bytes
GEMS_Sample02:  incbin  "src/gems/aug_1993/sample_02.bin"   ; 3126 bytes
GEMS_Sample03:  incbin  "src/gems/aug_1993/sample_03.bin"   ; 1642 bytes
GEMS_Sample04:  incbin  "src/gems/aug_1993/sample_04.bin"   ; 4127 bytes
GEMS_Sample05:  incbin  "src/gems/aug_1993/sample_05.bin"   ; 5049 bytes
GEMS_Sample06:  incbin  "src/gems/aug_1993/sample_06.bin"   ; 2298 bytes
GEMS_Sample08:  incbin  "src/gems/aug_1993/sample_08.bin"   ; 3905 bytes
GEMS_Sample0C:  incbin  "src/gems/aug_1993/sample_0C.bin"   ; 3410 bytes
GEMS_Sample0D:  incbin  "src/gems/aug_1993/sample_0D.bin"   ; 4038 bytes
GEMS_Sample0F:  incbin  "src/gems/aug_1993/sample_0F.bin"   ; 3045 bytes
GEMS_Sample10:  incbin  "src/gems/aug_1993/sample_10.bin"   ; 2155 bytes
GEMS_Sample12:  incbin  "src/gems/aug_1993/sample_12.bin"   ; 1962 bytes
GEMS_Sample14:  incbin  "src/gems/aug_1993/sample_14.bin"   ; 3658 bytes
GEMS_Sample15:  incbin  "src/gems/aug_1993/sample_15.bin"   ; 2900 bytes
