; ---------------------------------------------------------------------------
; Lava Powerhouse: rom_level_data_BG_tile_brushes_lava_powerhouse
; BG tile brushes: uncompressed 4x4 blocks of tile words, 32 bytes each.
; IDA's labels and strings in here are tile words misread as data.
; Shared by spinball.asm, spinball_eu.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

rom_level_data_BG_tile_brushes_lava_powerhouse:     dc.w 0                  ; DATA XREF: ROM:000BFC34↓o
                dcb.l 7,0
                dc.l $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
aBC:            dc.b ' b c ',0
aDEF:           dc.b ' d e f ',0
                dc.b ' ',0
aEF:            dc.b ' e f ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aBCCCE:         dc.b ' b c c c e ',0
                dc.b ' ',0
aGBCBC:         dc.b ' g b c b c ',0
                dc.b ' ',0
aDDC:           dc.b ' d d c ',0
aDD:            dc.b ' d d ',0
                dc.b ' ',0
aCCC:           dc.b ' c c c ',0
aDGBCBFEDDGEDG: dc.b ' d g b c b f e d d g e d g ',0
aBCCBEDEDEDEDBDEDE:dc.b ' b c c b e d e d e d e d b d e d e ',0
aBCD:           dc.b ' b c d ',0
                dc.b ' ',0
                dc.b ' ',0
aDE:            dc.b ' d e ',0
                dc.b ' ',0
aDED:           dc.b ' d e d ',0
aCBCC:          dc.b ' c b c c ',0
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
                dc.b ' c ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aDEGCCB:        dc.b ' d e g c c b ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aBCCDDEDGDED:   dc.b ' b c c d d e d g d e d ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aBF:            dc.b ' b f ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' c c ',0
                dc.b ' ',0
aDD_0:          dc.b ' d d ',0
                dc.b ' ',0
aDD_1:          dc.b ' d d ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aDD_2:          dc.b ' d d ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aE:             dc.b ' e ',0
aE_0:           dc.b ' e ',0
aEDEDBCB:       dc.b ' e d e d b c b ',0
aE_1:           dc.b ' e ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aEF_0:          dc.b ' e f ',0
                dc.b ' ',0
aEDG:           dc.b ' e d g ',0
aEFF:           dc.b ' e f f ',0
aEFFBC:         dc.b ' e f f b c ',0
                dc.b ' ',0
aEF_1:          dc.b ' e f ',0
                dc.b ' ',0
aBC_0:          dc.b ' b c ',0
                dc.b ' ',0
aEF_2:          dc.b ' e f ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' c c ',0
                dc.b ' ',0
                dc.b ' c c ',0
                dc.b ' ',0
aDD_3:          dc.b ' d d ',0
                dc.b ' ',0
aCBBDDDCB:      dc.b ' c b b d d d c b ',0
                dc.b ' ',0
aDEG:           dc.b ' d e g ',0
                dc.b ' ',0
aEF_3:          dc.b ' e f ',0
aEDDGE:         dc.b ' e d d g e ',0
                dc.b ' ',0
                dc.b ' ',0
aE_2:           dc.b ' e ',0
                dc.b ' ',0
                dc.b ' ',0
aE_3:           dc.b ' e ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aEFF_0:         dc.b ' e f f ',0
aBCC:           dc.b ' b c c ',0
aEDG_0:         dc.b ' e d g ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aEF_4:          dc.b ' e f ',0
                dc.b ' ',0
aBC_1:          dc.b ' b c ',0
                dc.b ' ',0
aEF_5:          dc.b ' e f ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aDE_0:          dc.b ' d e ',0
                dc.b ' ',0
aCB:            dc.b ' c b ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aDDDEG:         dc.b ' d d d e g ',0
aCBCC_0:        dc.b ' c b c c ',0
aEF_6:          dc.b ' e f ',0
aGEDGE:         dc.b ' g e d g e ',0
                dc.b ' ',0
                dc.b ' ',0
aB_3:           dc.b ' b ',0
                dc.b ' ',0
                dc.b ' ',0
aE_4:           dc.b ' e ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2065
                dc.l $20646081, $60812000
                dcb.l 5,$20002000
unk_70700:      dc.b $20                ; DATA XREF: ROM:000287CC↑o
                dcb.b   1,0                    ; align 2
                dc.b $60 ; `
                dc.b $85
                dc.b $60 ; `
                dc.b $7B, $60
byte_70707:     dc.b $86                ; DATA XREF: ROM:00019D94↑o
                dc.b $60 ; `
                dc.b $87, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b $20
                dcb.b   1,0                    ; align $10
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b $20
                dcb.b   1,0                    ; align 4
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b $20
                dc.b $93
                dc.b $20
                dc.b $94, $60, $95
                dc.b $60 ; `
                dc.b $95, $60, $8A
                dc.b $60 ; `
                dc.b $96, $60, $97
                dc.b $60 ; `
                dc.b $97, $20, 0
                dc.b $20
aEF_7:          dc.b 'e f ',0
                dc.b ' ',0
aBCC_0:         dc.b ' b c c ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aBC_2:          dc.b ' b c ',0
                dc.b ' ',0
aBF_0:          dc.b ' b f ',0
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
                dc.b ' c c ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aBFEFFCBCCFE:   dc.b ' b f e f f c b c c f e ',0
                dc.b $20
                dc.b $66 ; f
                dc.b $20
                dc.b $63 ; c
                dc.b $20
                dc.b $62 ; b
                dc.b $20
                dc.b $63 ; c
aCE:            dc.b ' c e ',0          ; DATA XREF: ROM:00028818↑o
                dc.b $60 ; `
                dc.b $81
                dc.b $60 ; `
                dc.b $81, $20, $62
                dc.b $20
                dc.b $63, $60, $81
                dc.b $60 ; `
                dc.b $81, $20, $67
                dc.b $20
                dc.b $64, $60, $81
                dc.b $60 ; `
                dc.b $81, $20, $63
                dc.b $20
                dc.b $63, $60, $81
                dc.b $60 ; `
                dc.b $81, $60, $85
                dc.b $60 ; `
                dc.b $7B, $60, $86
                dc.b $60 ; `
                dc.b $87
                dc.b $60 ; `
                dc.b $85
                dc.b $60 ; `
                dc.b $7B, $60, $86
                dc.b $60 ; `
                dc.b $87, $60, $85
                dc.b $60 ; `
                dc.b $7B, $60, $86
                dc.b $60 ; `
                dc.b $87
                dc.b $60 ; `
                dc.b $85
                dc.b $60 ; `
                dc.b $7B, $60, $86
                dc.b $60 ; `
                dc.b $87, $60, $8A
                dc.b $60 ; `
                dc.b $96, $60, $97
                dc.b $60 ; `
                dc.b $97, $60, $8A
                dc.b $60 ; `
                dc.b $96, $60, $97
                dc.b $60 ; `
                dc.b $97, $60, $8A
                dc.b $60 ; `
                dc.b $96, $60, $97
                dc.b $60 ; `
                dc.b $97, $60, $8A
                dc.b $60 ; `
byte_70805:     dc.b $96, $60, $97      ; DATA XREF: ROM:00077CF8↓o
                dc.b $60 ; `
                dc.b $97
unk_7080A:      dc.b $20                ; DATA XREF: ROM:0002C3F4↑o
                dcb.b   1,0                    ; align 4
                dc.b $20
                dcb.b   1,0                    ; align 2
aDE_1:          dc.b ' d e ',0
                dc.b ' ',0
                dc.b ' ',0
aE_5:           dc.b ' e ',0
                dc.b ' ',0
aDE_2:          dc.b ' d e ',0
                dc.b ' ',0
                dc.b ' ',0
aBFE:           dc.b ' b f e ',0
                dc.b ' ',0
aFBCBGDDE:      dc.b ' f b c b g d d e ',0
                dc.b $20
                dc.b $67 ; g
                dc.b $20
                dc.b $64 ; d
                dc.b $20
                dc.b $65 ; e
                dc.b $20
                dc.b $67 ; g
                dc.b $20
                dc.b $64 ; d
                dc.b $60 ; `
                dc.b $81
                dc.b $60 ; `
                dc.b $81
                dc.b $20
                dc.b $63 ; c
                dc.b $20
                dc.b $63 ; c
                dc.b $60 ; `
                dc.b $81
                dc.b $60 ; `
                dc.b $81
                dc.b $20
                dc.b $64 ; d
                dc.b $20
                dc.b $64 ; d
                dc.b $60 ; `
                dc.b $81
                dc.b $60 ; `
                dc.b $81
                dc.b $20
                dc.b $64 ; d
                dc.b $20
                dc.b $64 ; d
                dc.b $60 ; `
                dc.b $81
                dc.b $60 ; `
                dc.b $81
                dc.b $20
                dc.b   0
                dc.b $20
                dc.b   0
                dc.b $20
                dc.b $64 ; d
                dc.b $20
                dc.b $65 ; e
                dc.b $20
                dc.b   0
                dc.b $20
                dc.b   0
                dc.b $20
                dc.b $64 ; d
                dc.b $20
                dc.b $65 ; e
                dc.b $20
                dc.b   0
                dc.b $20
                dc.b   0
                dc.b $20
                dc.b $63 ; c
                dc.b $20
                dc.b $62 ; b
                dc.b $20
                dc.b   0
                dc.b $20
                dc.b   0
                dc.b $20
                dc.b   0
                dc.b $20
                dc.b   0
aBCCBEDDBBCCC:  dc.b ' b c c b e d d b b c c c ',0
                                        ; DATA XREF: ROM:00028754↑o
                dc.b $20
                dc.b   0
                dc.b $20
aGD_1:          dc.b 'g d ',0
                dc.b $20
                dc.b   0
                dc.b $60 ; `
                dc.b $81
                dc.b $60 ; `
                dc.b $81
                dc.b $20
                dc.b $63 ; c
                dc.b $20
                dc.b $63 ; c
                dc.b $60 ; `
                dc.b $82
                dc.b $60 ; `
                dc.b $82, $20, $63
                dc.b $20
                dc.b $63 ; c
                dc.b $20
                dc.b $62 ; b
                dc.b $60 ; `
                dc.b $83, $20, $64
                dc.b $20
                dc.b $64 ; d
                dc.b $20
                dc.b $64 ; d
                dc.b $20
                dc.b $84, $60, $85
                dc.b $60 ; `
                dc.b $7B ; {
                dc.b $60 ; `
                dc.b $86
                dc.b $60 ; `
                dc.b $87
                dc.b $60 ; `
                dc.b $82
                dc.b $60 ; `
                dc.b $88
                dc.b $60 ; `
                dc.b $86
                dc.b $60 ; `
                dc.b $87, $60, $83
                dc.b $60 ; `
                dc.b $89
                dc.b $60 ; `
                dc.b $89
                dc.b $60 ; `
                dc.b $8A, $60, $8B
                dc.b $60 ; `
                dc.b $8C, $60, $8D
                dc.b $60 ; `
                dc.b $89, $60, $8A
                dc.b $60 ; `
                dc.b $96, $60, $97
                dc.b $60 ; `
                dc.b $97, $60, $8A
                dc.b $60 ; `
                dc.b $96, $60, $97
                dc.b $60 ; `
                dc.b $97, $60, $8A
                dc.b $60 ; `
                dc.b $96, $60, $97
                dc.b $60 ; `
                dc.b $97, $60, $89
                dc.b $60 ; `
                dc.b $96, $60, $97
                dc.b $60 ; `
                dc.b $97, $60, $97
                dc.b $60 ; `
                dc.b $97, $68, $96
                dc.b $60 ; `
                dc.b $8A, $60, $97
                dc.b $60 ; `
                dc.b $97, $68, $96
                dc.b $60 ; `
                dc.b $8A, $60, $97
                dc.b $60 ; `
                dc.b $97, $68, $96
                dc.b $60 ; `
                dc.b $8A, $60, $97
                dc.b $60 ; `
                dc.b $97, $68, $96
                dc.b $68 ; h
                dc.b $89, $68, $87
                dc.b $68 ; h
                dc.b $86, $60, $7B
                dc.b $68 ; h
                dc.b $85, $68, $87
                dc.b $68 ; h
                dc.b $86, $68, $88
                dc.b $68 ; h
                dc.b $82, $60, $8A
                dc.b $68 ; h
                dc.b $89, $68, $89
                dc.b $68 ; h
                dc.b $83, $68, $89
                dc.b $68 ; h
                dc.b $8D, $68, $8C
                dc.b $68 ; h
                dc.b $8B, $60, $81
                dc.b $60 ; `
                dc.b $81, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b $68 ; h
                dc.b $82
                dc.b $68 ; h
                dc.b $82, $20, $63
                dc.b $20
                dc.b $63, $68, $83
; ---------------------------------------------------------------------------
                move.l  -(a3),(a0)
                move.l  d0,d0
                move.l  d0,d0
                move.l  -(a4),(a0)
                move.l  d1,d0
                move.l  d1,d0
                move.l  d0,d0
                movea.l -(a2),a0
                movea.l -(a3),a0
                movea.l -(a3),a0
                movea.l -(a2),a0
                movea.l -(a2),a0
                movea.l -(a4),a0
                movea.l -(a4),a0
                movea.l -(a5),a0
                move.l  d0,d0
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a2),a0
                move.l  d0,d0
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a5),a0
                movea.l -(a5),a0
                movea.l -(a4),a0
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a5),a0
                movea.l -(a4),a0
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a2),a0

loc_7099C:                              ; CODE XREF: ROM:00070A0C↓j
                movea.l -(a3),a0

loc_7099E:                              ; CODE XREF: ROM:00070A10↓j
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a6),a0
                move.l  d0,d0
                move.l  d0,d0

loc_709A8:                              ; CODE XREF: ROM:00070A18↓j
                move.l  d0,d0
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a4),a0
                movea.l -(a4),a0
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a3),a0

loc_709B8:                              ; CODE XREF: ROM:00070A2A↓j
                movea.l -(a3),a0
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a3),a0
                movea.l -(a2),a0
                move.l  d0,d0
                move.l  d0,d0

loc_709C6:                              ; CODE XREF: ROM:00070A2C↓j
                move.l  d0,d0
                movea.l -(a2),a0
                movea.l -(sp),a0
                move.l  d0,d0
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a3),a0
                movea.l -(a3),a0
                movea.l -(a2),a0
                movea.l -(a2),a0
                movea.l -(a4),a0
                movea.l -(a4),a0
                movea.l -(a5),a0
                movea.l -(a5),a0
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a2),a0
                movea.l -(a5),a0
                move.l  d0,d0
                move.l  d0,d0
                move.l  d0,d0
                move.l  d0,d0
                move.l  d0,d0
                move.l  d0,d0
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a4),a0
                movea.l -(a4),a0
                movea.l -(a4),a0
                movea.l -(sp),a0
                movea.l -(a4),a0
                movea.l -(sp),a0
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a6),a0
                bra.s   loc_7099C
; ---------------------------------------------------------------------------
                dc.b $60 ; `
                dc.b $8B
; ---------------------------------------------------------------------------
                bra.s   loc_7099E
; ---------------------------------------------------------------------------
                movea.l -(a6),a0
                move.l  d0,d0
                move.l  d0,d0
                bra.s   loc_709A8
; ---------------------------------------------------------------------------
                movea.l -(a4),a0
                movea.l -(a4),a0
                movea.l -(a4),a0
                movea.l -(a4),a0
                movea.l -(a6),a0
                move.l  d0,d0
                move.l  d0,d0
                movea.l -(a6),a0
                bra.s   loc_709B8
; ---------------------------------------------------------------------------
                bra.s   loc_709C6
; ---------------------------------------------------------------------------
                dc.b $68 ; h
                dc.b $98
                dc.l $6898608B, $608B608B, $608B2065, $608E608B, $608B2065
                dc.l $2000608E, $608B6098, $60986898, $688C688B
                dcb.l 2,$688B688B
                dc.l $688B688E, $2066688B, $688E2000, $2066688C, $688B688E
                dc.l $2001688E, $20002001, $20092065, $20002000, $20092065
                dc.l $20002000, $20012009
                dcb.l 7,$20092009
                dc.l $20092000, $20002000, $2065200A, $20002000, $2062200A
                dc.l $20002000, $2062200A, $20002000, $20652066, $20002000
                dc.l $20002066, $20002000, $20002063, $20632000, $20002066
                dcb.l 7,$20002000
                dc.l $20012000, $20002001, $20012000, $20002064, $20652000
                dc.l $20002064, $20652001, $20012000, $20622001, $20012006
                dc.l $20002064, $20672000
                dc.b $20
aBDDGECBFE:     dc.b 'b d d g e c b f e ',0
aEFE:           dc.b ' e f e ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2023
                dc.b $20
                dc.b $24, $28, 6
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' % & / ',0
aW0:            dc.b ' ',$27,'(W 0 ',0
aF:             dc.b ' f ',0
aBCF:           dc.b ' b c f ',0
aEFF_1:         dc.b ' e f f ',0
aEFF_2:         dc.b ' e f f ',0
aEFB:           dc.b ' e f b ',0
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
                dc.b $20
                dc.b $99, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $66, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $66, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $66, $28, $99
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
aFE:            dc.b ' f e ',0
                dc.b ' ',0
                dc.b ' ',0
aB_4:           dc.b ' b ',0
                dc.b ' ',0
                dc.b ' ',0
aE_6:           dc.b ' e ',0
                dc.b ' ',0
                dc.b ' ',0
aE_7:           dc.b ' e ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2006
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 6, $28, $24
                dc.b $28 ; (
                dc.b $23, $20, 0
                dc.b '(/(&(% ',0
a0W:            dc.b '(0 W(',$27,' ',$A
                dc.b ' ',0
aGE:            dc.b ' g e ',$A
                dc.b ' ',0
aFB:            dc.b ' f b ',$A
                dc.b ' ',0
aFE_0:          dc.b ' f e ',$A
                dc.b ' ',0
aFEDD:          dc.b ' f e d d ',0
                dc.b ' ',0
aF_0:           dc.b ' f ',0
                dc.b ' ',0
                dc.b ' ',0
aF_1:           dc.b ' f ',0
                dc.b ' ',0
                dc.b ' ',0
aF_2:           dc.b ' f ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 6, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 6, $20, 1
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2006
                dc.b ' ',9,' ',9,' ',0
                dc.b ' ',9,' ',9,' ',9,' ',0
                dc.w $2009
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $62, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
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
                dc.w $2806
aX_0:           dc.b ' )(X ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' # $ ',0
                dc.b ' ',0
                dc.w $2025
                dc.b $20
                dc.b $26, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2027
                dc.b $28 ; (
                dc.b $57, $20, $67
                dc.b $20
                dc.b $64, $20, $65
                dc.b $20
                dc.b $67, $28, 6
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2062
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $202F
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
                dc.b $9A, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $9B, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $9C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $289A
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $66, $28, $9B
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $66, $28, $9C
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $66, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
aGE_0:          dc.b ' g e ',0
                dc.b ' ',0
                dc.b ' ',0
aE_8:           dc.b ' e ',0
                dc.b ' ',0
                dc.b $20
                dc.b 6, $20, $65
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
aE_9:           dc.b '(/ e ',0
                dc.b ' ',0
                dc.b '(0 ',0
                dc.b $20
                dc.b $58, $28, $29
                dc.b $20
                dc.b 6, $28, $24
                dc.b $28 ; (
                dc.b $23, $20, 0
                dc.b $20
                dc.b 6, $28, $26
                dc.b $28 ; (
                dc.b $25, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
aW:             dc.b ' W(',$27,' ',0
                dc.b ' ',0
                dc.b ' ',$A
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$A
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',$A
                dc.b ' ',0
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
aDDD:           dc.b ' d d d ',0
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
aD_0:           dc.b ' d ',0
                dc.b ' ',0
                dc.b ' ',0
aBC_3:          dc.b ' b c ',0
                dc.b ' ',0
aE_10:          dc.b ' e ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2001
                dc.b $20
                dc.b 6, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b '(',$D,'(',$D,' ',0
                dc.b ' ',0
                dc.w $2007
                dc.b $28 ; (
                dc.b 8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2007
                dc.b $28 ; (
                dc.b 8, $20, 9
                dc.b $20
                dc.b 6, $20, 0
                dc.b $20
                dc.b 6, $28, $D
                dc.b $28 ; (
                dc.b $D, $20, 0
                dc.b $20
                dc.b 1, $28, 8
                dc.b $28 ; (
                dc.b 8, $20, 0
                dc.b $20
                dc.b 1, $28, 8
                dc.b $28 ; (
                dc.b 8, $20, 0
                dc.b $20
                dc.b 1, $20, 9
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 1, $28, 6
                dc.b $20
                dc.b $29, $20, 0
                dc.b $20
                dc.b 1, $20, 0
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
                dc.w $2001
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2858
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
a23:            dc.b ' 2 3 ',0
                dc.b ' ',0
a45:            dc.b ' 4 5 ',0
                dc.b ' ',0
                dc.b ' ',0
a23_0:          dc.b ' 2 3 ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b $20
                dc.b $9D, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $9E, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $9F, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b $A0, $20, $65
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
aXB:            dc.b ' X b ',0
a32_2:          dc.b '(3(2 ',0
                dc.b ' ',0
a54:            dc.b '(5(4 ',0
a32_3:          dc.b '(3(2 ',0
                dc.w $2829
                dc.b $20
                dc.b 6, $20, 1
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
                dc.b 1, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
aEFEEGEB:       dc.b ' ',$A
                dc.b ' e f e ',$A
                dc.b ' e g e ',$A
                dc.b ' b ',0
aB_5:           dc.b ' b ',$A
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
aF_3:           dc.b ' f ',0
aDDF:           dc.b ' d d f ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' c ',0
aCCG:           dc.b ' c c g ',0
aGDED:          dc.b ' g d e d ',0
                dc.b ' ',0
aBC_4:          dc.b ' b c ',0
                dc.b ' ',0
aCB_0:          dc.b ' c b ',0
                dc.b ' ',0
aDD_4:          dc.b ' d d ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2007
                dc.b $38 ; 8
                dc.b 8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2007
                dc.b $38 ; 8
                dc.b 8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
a8:             dc.b '8',$D,'(',$D,' ',0
                dc.b ' ',0
                dc.w $2001
                dc.b $20
                dc.b 6, $38, 8
                dc.b $38 ; 8
                dc.b 8, $20, 0
                dc.b $20
                dc.b 1, $38, 8
                dc.b $38 ; 8
                dc.b 8, $20, 0
                dc.b $20
                dc.b 1, $28, $D
                dc.b $38 ; 8
                dc.b $D, $20, 0
                dc.b $20
                dc.b 1, $20, 6
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dc.b 1, $20, 9
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b $A, $20, 6
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b $A, $20, 6
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b $A, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b 9, $20, 0
a45_0:          dc.b ' 4 5 ',0
                dc.b ' ',$A
                dc.b ' ',9,' ',9,' ',9,' ',$A
                dc.b ' ',9,' ',9,' ',9,' ',$A
                dc.b ' ',9,' ',9,' ',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2009
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b $A1, $20, 9
                dc.b ' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $20A2
                dc.b ' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9
                dc.b ' ',0
a54_0:          dc.b '(5(4 ',0
                dc.b ' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9
                dc.b ' ',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',9,' ',0
                dc.b ' ',0
                dc.b $20
                dc.b 1, $20, 9
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 1, $20, 9
                dc.b $20
                dc.b 6, $20, 6
                dc.b ' ',9,' ',$A
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $200A
                dc.b $20
                dc.b 1, $20, 9
                dc.b $20
                dc.b 9, $20, $A
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 6, $20, $A
                dc.b $20
                dc.b 9, $20, 6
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
                dc.w $2001
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 6, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 6, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 6, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 6, $20, 1
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2006
                dc.b $20
                dc.b 6, $20, 1
                dc.b $20
                dc.b 1, $20, 6
aO:             dc.b ' ',9,' ',9,' o ',9,' ',9,' ',9,' ',9,' ',0
                dc.b ' ',0
                dc.w $2001
                dc.b ' ',$A
                dc.b ' ',$A
                dc.b ' ',0
                dc.b ' ',0
                dc.b $20
                dc.b $A, $20, $A
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200A
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 7, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dc.b 6, $20, 6
                dc.b $20
                dc.b 9, $20, 0
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 6, $20, 7
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 1, $20, $A
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, $A
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, $A
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, $A
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 6, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 6, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 9, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dc.b 1, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 6, $20, 1
                dc.b $20
                dc.b 6, $20, 1
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200A
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 7, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 7, $20, $A
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2008
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 6, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 9, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 6
                dc.b ' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9,' ',9
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b '(',9,' ',0
                dc.b ' ',0
                dc.b ' ',0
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
                dc.w $2809
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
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
                dc.w $2007
                dc.b $20
                dc.b 7, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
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
                dc.w $2008
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 9, $20, 7
                dc.b $20
                dc.b 7, $20, $A
                dc.b $20
                dc.b 9, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200A
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dc.b 1, $20, 6
                dc.b $20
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
                dc.b $20
                dc.b 4, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 5, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $30 ; 0
                dc.b 4, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2804
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2805
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $3804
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
                dc.w $2006
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dc.b 1, $20, 6
                dc.b $20
                dc.b 9, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 6, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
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
                dc.w $2007
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 8, $20, 7
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 7, $20, $A
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 7, $20, $A
                dc.b ' ',8,' ',8,' ',8,' ',$A
                dc.b ' ',8,' ',8,' ',8,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2007
                dc.b $20
                dc.b 7, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2008
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2008
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b $D, $20, $D
                dc.b $20
                dc.b $D, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, $D
                dc.b $20
                dc.b $D, $20, $D
                dc.b $20
                dc.b $D, $20, 7
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',8,' ',$A
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2008
                dc.b $20
                dc.b $A, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200D
                dc.b $20
                dc.b $A, $20, 3
                dc.b $20
                dc.b 2, $20, $5B
aZZ:            dc.b ' Z [ [ _ ^ _ _ [ Z [ ',0
aZ_13:          dc.b ' \ Z ',0
                dc.b ' ',0
aZ_14:          dc.b ' [ [ Z [ _ _ ^ _ ',0
aZH:            dc.b ' [ Z h ',0
                dc.b ' ',0
                dc.w $205A
                dc.b $28 ; (
                dc.b $18, $20, $5B
                dc.b $20
                dc.b $5B, $20, $5B
                dc.b $20
                dc.b $5A, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5F
                dc.b $20
                dc.b $5E, $20, $6A
                dc.b $28 ; (
                dc.b $6A, $20, $6B
                dc.b $20
                dc.b $5A, $20, $6C
                dc.b $28 ; (
                dc.b $6C, $28, $19
                dc.b $20
                dc.b $5A, $20, $5B
                dc.b $20
                dc.b $5B, $20, $5B
                dc.b $20
                dc.b $5B, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5F
                dc.b $20
                dc.b $5F, $20, $6A
                dc.b $20
                dc.b $5B, $20, $5C
                dc.b $20
                dc.b $5C, $20, $6C
                dc.b $20
                dc.b $5B, $20, $5C
                dc.b $20
                dc.b $5D, $20, $5A
                dc.b $28 ; (
                dc.b $5B, $28, $5B
                dc.b $28 ; (
                dc.b $5B, $20, $5E
                dc.b $28 ; (
                dc.b $5F, $28, $5F
                dc.b $28 ; (
                dc.b $5F, $20, $5A
                dc.b $20
                dc.b $5C, $20, $5C
                dc.b $28 ; (
                dc.b $5B, $20, $5A
                dc.b $20
                dc.b $5D, $20, $5C
                dc.b $28 ; (
                dc.b $5B, $28, $5B
                dc.b $20
                dc.b $5A, $28, $5B
                dc.b $28 ; (
                dc.b $5B, $28, $5F
                dc.b $20
                dc.b $5E, $28, $5F
                dc.b $28 ; (
                dc.b $5F, $28, $6A
                dc.b $28 ; (
                dc.b $5A, $20, $68
                dc.b $20
                dc.b $6A, $28, $6C
                dc.b $28 ; (
                dc.b $5A, $28, $18
                dc.b $20
                dc.b $6C, $28, $5B
                dc.b $28 ; (
                dc.b $5B, $20, $5A
                dc.b $28 ; (
                dc.b $5B, $28, $5F
                dc.b $28 ; (
                dc.b $5F, $20, $5E
                dc.b $28 ; (
                dc.b $5F, $28, $6A
                dc.b $20
                dc.b $6B, $20, $5A
                dc.b $20
                dc.b $6A, $28, $6C
                dc.b $28 ; (
                dc.b $19, $20, $5A
aL_0:           dc.b ' l([([ ',0
                dc.b ' ',0
                dc.b '(_(_ ',0
                dc.b $20
                dc.b 4, $20, $5C
                dc.b $28 ; (
                dc.b $5B, $20, 0
                dc.b $20
                dc.b 5, $20, $5C
                dc.b $28 ; (
                dc.b $5B, $20, 0
                dc.b $30 ; 0
                dc.b 4, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 7, $20, 0
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 8, $20, 0
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 7, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2007
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 7, $20, 8
                dc.b ' ',8,' ',8,' ',8,' ',0
                dc.b ' ',0
                dc.w $2007
                dc.b $20
                dc.b 8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2007
                dc.b $20
                dc.b 7, $20, $A
                dc.b $20
                dc.b 2, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 3, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b 2, $20, 2
                dc.b $20
                dc.b $A, $20, 3
                dc.b $20
                dc.b 3, $20, 3
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $A, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2008
                dc.b $20
                dc.b 8, $20, 7
                dc.b $20
                dc.b $A, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b $A, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b $A, $20, $D
                dc.b $20
                dc.b $D, $20, $A
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $A
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $A
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $A
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b $C, $20, $A
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200A
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200A
                dc.b $20
                dc.b 3, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200A
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dc.b 2, $20, $5B
                dc.b $20
                dc.b $5A, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
aZ_15:          dc.b ' [ Z [ ',0
aZ_16:          dc.b ' _ ^ _ _ [ Z ] ` ',0
                dc.b ' ',0
                dc.w $205A
                dc.b $38 ; 8
                dc.b $18, $20, 0
                dc.b $20
                dc.b $5B, $20, $5A
                dc.b $30 ; 0
                dc.b $68, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5E
                dc.b $20
                dc.b $5F, $20, $60
                dc.b $20
                dc.b $5D, $20, $5A
                dc.b $20
                dc.b $5B, $30, $6C
                dc.b $38 ; 8
                dc.b $6C, $30, $18
                dc.b $20
                dc.b $5A, $30, $6A
                dc.b $38 ; 8
                dc.b $6A, $38, $68
                dc.b $20
                dc.b $5A, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5F
                dc.b $20
                dc.b $5E, $20, $5B
                dc.b $20
                dc.b $6D, $28, $69
                dc.b $20
                dc.b $5A, $30, $6C
                dc.b $20
                dc.b $5C, $20, $5D
                dc.b $20
                dc.b $5D, $20, $5C
                dc.b $20
                dc.b $5C, $20, $5D
                dc.b $20
                dc.b $5D, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5B
                dc.b $20
                dc.b $5C, $20, $5D
                dc.b $20
                dc.b $5D, $20, $5A
                dc.b $20
                dc.b $5D, $20, $5D
                dc.b $20
                dc.b $5C, $20, $5A
                dc.b $20
                dc.b $5D, $20, $5D
                dc.b $20
                dc.b $5C, $20, $5E
                dc.b $28 ; (
                dc.b $5F, $28, $5F
                dc.b $28 ; (
                dc.b $5F, $20, $5A
                dc.b $20
                dc.b $5D, $20, $5D
                dc.b $20
                dc.b $5C, $38, $6C
                dc.b $28 ; (
                dc.b $5A, $38, $18
                dc.b $30 ; 0
                dc.b $6C, $20, $5C
                dc.b $28 ; (
                dc.b $5A, $30, $68
                dc.b $30 ; 0
                dc.b $6A, $28, $5F
                dc.b $20
                dc.b $5E, $28, $5F
                dc.b $28 ; (
                dc.b $5F, $28, $5B
                dc.b $28 ; (
                dc.b $5A, $20, $69
                dc.b $28 ; (
                dc.b $6D, $38, $6C
                dc.b $30 ; 0
                dc.b $18, $20, $5A
a0l8j8hZ0jMIZ:  dc.b '0l8j8h Z0j(_(_ ^(_ m(i Z([([ \ ',0
                dc.b ' ',0
                dc.b '([ \ ',0
                dc.b ' ',0
                dc.b '(_(_ ^ ',0
aZ_17:          dc.b ' ] \ Z \ ',0
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 7, $20, 0
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2007
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b $C, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b $C, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b $C, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b 3, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2003
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2008
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b $C, $20, 7
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dc.b $A, $20, 2
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b 2, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b 2, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, 2
                dc.b $20
                dc.b $A, $20, 3
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dc.b $A, $20, 3
                dc.b $20
                dc.b $C, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b 3, $20, 3
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dc.b 2, $20, $A
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b 3, $20, $A
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $A
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $A
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, $A
aZZZZZZ:        dc.b ' Z [ [ ',$A
                dc.b ' Z \ \ ',$A
                dc.b ' Z ] ] ',$A
                dc.b ' ^ _ _ [ Z ` ` ] Z ` ` ] Z ` ` _ ^ _ _ ` ` Z \ ] ` Z ` ` ] Z ] '
                dc.b '_ _ ^ _ \0m8i Z ] \ [ Z ` ` ` Z _ _ _ ^8m [ ] ] [ [ \ ] \ \ ] ]'
                dc.b ' _ _ _ _ Z ] ]([ Z ] \([ Z \ ] \ ^ _ _ _ \(Z0i8m([(Z([ \ \(Z ` '
                dc.b '` _ ^ _ _0m8i Z ] \ [ Z ] ` ] Z \ _ _ ^ _ ]([ Z([ \([ Z \ \ \ Z'
                dc.b ' \ _ _ ^ _ ',0
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 8, $20, 0
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 8, $20, 0
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 8, $20, 0
                dc.b $20
                dc.b 7, $20, 7
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 3, $20, 8
                dc.b $20
                dc.b 8, $20, $A
                dc.b $20
                dc.b 2, $20, 8
                dc.b ' ',8,' ',$A
                dc.b ' ',0
                dc.w $2008
                dc.b $20
                dc.b 7, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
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
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $16, $28, $16
                dc.b $20
                dc.b $C, $20, $17
                dc.b $20
                dcb.b 2,$20
                dc.b $21
                dc.b $28 ; (
                dc.b $17, $30, $17
                dc.b $38 ; 8
                dc.b $21, $38, $20
                dc.b $38 ; 8
                dc.b $17, $20, 3
                dc.b $30 ; 0
                dc.b $16, $38, $16
                dc.b $20
                dc.b 3, $20, $A
                dc.b $20
                dc.b $C, $20, $16
                dc.b $28 ; (
                dc.b $16, $20, $A
                dc.b $20
                dc.b $17
                dcb.b 2,$20
                dc.b $20
                dc.b $21, $20, $A
                dc.b $30 ; 0
                dc.b $17, $38, $21
                dc.b $38 ; 8
                dcb.b 2,$20
                dc.b $A
                dc.b $20
                dc.b 3, $30, $16
                dc.b $38 ; 8
                dc.b $16, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $16, $28, $17
                dc.b $20
                dc.b $C, $20, $17
                dc.b $20
                dc.b $18, $38, $17
                dc.b $20
                dc.b $C, $30, $17
                dc.b $38 ; 8
                dc.b $19, $20, 3
                dc.b $20
                dc.b $C, $20, $C
                dc.b $30 ; 0
                dc.b $16, $28, $16
                dc.b $20
                dc.b 3, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2019
                dc.b $28 ; (
                dc.b $17, $20, 3
                dc.b $20
                dc.b 2, $38, $18
                dc.b $38 ; 8
                dc.b $17, $20, $C
                dc.b $20
                dc.b 3, $38, $16
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $A
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b 3, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b 3, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 2, $20, $A
                dc.b $20
                dc.b $5A, $20, $60
                dc.b $20
                dc.b $60, $20, $A
                dc.b $20
                dc.b $5A, $20, $60
                dc.b $20
                dc.b $5D, $20, $A
                dc.b $20
                dc.b $5A, $20, $60
                dc.b $20
                dc.b $60, $20, $A
                dc.b $20
                dc.b $5A, $20, $60
                dc.b $20
                dc.b $5D, $20, $5D
                dc.b $30 ; 0
                dc.b $5A, $20, $5D
                dc.b $20
                dc.b $60, $20, $5C
                dc.b $30 ; 0
                dc.b $5A, $20, $60
                dc.b $20
                dc.b $60, $20, $5D
                dc.b $30 ; 0
                dc.b $5A, $20, $60
                dc.b $20
                dc.b $60, $20, $5C
                dc.b $30 ; 0
                dc.b $5A, $20, $60
                dc.b $20
                dc.b $60, $20, $60
                dc.b $20
                dc.b $5D, $38, $5A
                dc.b $20
                dc.b $5D, $20, $60
                dc.b $20
                dc.b $60, $38, $5A
                dc.b $38 ; 8
                dc.b $5B, $20, $5D
                dc.b $20
                dc.b $60, $38, $5A
                dc.b $20
                dc.b $69, $20, $60
                dc.b $20
                dc.b $5D, $38, $5A
                dc.b $30 ; 0
                dc.b $69, $20, $5D
                dc.b $20
                dc.b $5D, $20, $5D
                dc.b $30 ; 0
                dc.b $5A, $30, $5C
                dc.b $30 ; 0
                dc.b $5C, $30, $5B
                dc.b $30 ; 0
                dc.b $5A, $28, $6D
                dc.b $20
                dc.b $6D, $28, $69
                dc.b $30 ; 0
                dc.b $5A, $38, $6D
                dc.b $30 ; 0
                dc.b $6D, $38, $69
                dc.b $30 ; 0
                dc.b $5A, $28, $6D
                dc.b $30 ; 0
                dc.b $5C, $30, $60
                dc.b $30 ; 0
                dc.b $5D, $38, $6D
                dc.b $30 ; 0
                dc.b $5C, $30, $5D
                dc.b $30 ; 0
                dc.b $60, $28, $6D
                dc.b $30 ; 0
                dc.b $5B, $30, $5D
                dc.b $30 ; 0
                dc.b $5D, $38, $6D
                dc.b $30 ; 0
                dc.b $5C, $30, $5D
                dc.b $30 ; 0
                dc.b $5D, $38, $5A
                dc.b $20
                dc.b $5D, $30, $5C
                dc.b $30 ; 0
                dc.b $5C, $38, $5A
                dc.b $30 ; 0
                dc.b $5D, $30, $5C
                dc.b $38 ; 8
                dc.b $5B, $38, $5A
                dc.b $30 ; 0
                dc.b $5D, $30, $5D
                dc.b $38 ; 8
                dc.b $5B, $38, $5A
                dc.b $30 ; 0
                dc.b $5D, $30, $5D
                dc.b $30 ; 0
                dc.b $5C, $30, $5C
                dc.b $38 ; 8
                dc.b $5A, $20, $5D
                dc.b $20
                dc.b $5D, $38, $5B
                dc.b $38 ; 8
                dc.b $5A, $38, $5B
                dc.b $30 ; 0
                dc.b $5C, $20, $6D
                dc.b $38 ; 8
                dc.b $5A, $20, $69
                dc.b $28 ; (
                dc.b $6D, $38, $5B
                dc.b $38 ; 8
                dc.b $5A, $30, $69
                dc.b $38 ; 8
                dc.b $6D, $20, $5D
                dc.b $20
                dc.b $5D, $38, $5A
                dc.b $30 ; 0
                dc.b $5C, $30, $5D
                dc.b $30 ; 0
                dc.b $60, $38, $5A
                dc.b $30 ; 0
                dc.b $5D, $30, $5C
                dc.b $30 ; 0
                dc.b $5C, $38, $5A
                dc.b $30 ; 0
                dc.b $5D, $38, $5B
                dc.b $38 ; 8
                dc.b $5B, $38, $5A
                dc.b $38 ; 8
                dc.b $5B, $30, $5C
                dc.b $30 ; 0
                dc.b $5C, $20, $5A
                dc.b $20
                dc.b $5D, $30, $5C
                dc.b $38 ; 8
                dc.b $5B, $20, $5A
                dc.b $20
                dc.b $5D, $30, $5D
                dc.b $38 ; 8
                dc.b $5B, $20, $5A
                dc.b $20
                dc.b $5C, $30, $5D
                dc.b $30 ; 0
                dc.b $5C, $20, $5A
                dc.l $205D2008
                dcb.l 3,$20082008
                dc.l $20072008, $20082007, $20002008, $20082007, $20002007
                dcb.l 8,$20002000
                dc.l $20002002, $20032000, $20002002, $20022000, $20002002
                dc.l $20022000, $20002000, $20002003, $20032003, $20032002
                dc.l $20022002, $20032002, $20022002, $20022000, $20002000
                dc.l $2000200A, $20032003, $2003200A, $20022002, $2002200A
                dc.l $20022002, $20022000, $20002000, $20002003, $200C200C
                dc.l $200C2003, $2003200C, $200C2002, $20022003, $200C2000
                dc.l $20022002, $20032003, $20022000, $20002003, $20022000
                dc.l $20002003, $20022000, $20002003, $20022000, $2000200A
                dc.l $205A205C, $205C2000, $205A205B
                dcb.l 3,$205B2000
                dc.l $20002000, $2000205B, $205E205F, $205F2000, $205A205C
                dc.l $205D2000, $205A205D, $205D2000, $205A205D, $205D205F
                dc.l $205F205E, $205F205D, $205C205A, $205C205D, $205D205A
                dc.l $205C205D, $205D205A, $205D205F, $205F205F, $205E285B
                dc.l $286A206B, $205A285B, $286C2819, $205A205C, $386C3018
aZJL0l:         dc.b ' Z _ _ _ _ j [ \ ] l [ \ ]0l ',0
                dc.w $205B
                dc.b $20
                dc.b $5C, $20, $5E
                dc.b $20
                dc.b $5F, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5A
                dc.b $20
                dc.b $5D, $20, $5D
                dc.b $28 ; (
                dc.b $5B, $20, $5A
                dc.b $20
                dc.b $5D, $20, $5C
                dc.b $28 ; (
                dc.b $5B, $20, $5A
                dc.b $20
                dc.b $5B, $20, $5D
                dc.b $20
                dc.b $5C, $20, $5F
                dc.b $20
                dc.b $5E, $20, $5F
                dc.b $20
                dc.b $5F, $28, $6A
                dc.b $28 ; (
                dc.b $5A, $20, $68
                dc.b $20
                dc.b $6A, $28, $6C
                dc.b $28 ; (
                dc.b $5A, $28, $18
                dc.b $20
                dc.b $6C, $38, $6C
                dc.b $28 ; (
                dc.b $5A, $30, $19
                dc.b $30 ; 0
                dc.b $6C, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5E
                dc.b $20
                dc.b $5F, $28, $6A
                dc.b $20
                dc.b $6B, $20, $5A
                dc.b $20
                dc.b $6A, $28, $6C
                dc.b $28 ; (
                dc.b $19, $20, $5A
                dc.b $20
                dc.b $6C, $38, $6C
                dc.b $30 ; 0
                dc.b $18, $20, $5A
a0lZZZ:         dc.b '0l _ _ ^ _ \([ Z ] \([ Z ]([ ] Z \ ',0
                dc.b ' ',$D,' ',$D,' ',$D,' ',0
                dc.l $20022002, $200C2000, $20022002, $200C2000, $20022002
                dc.l $200C200D, $200D200D, $2000200C, $20032002, $2000200C
                dc.l $20032002, $2000200C, $20032002, $20002000, $2000200D
                dc.l $200D2000, $20002007, $20082000, $20002007, $20082000
                dc.l $20002007, $20082000, $205A205D, $205D2000, $205E205F
                dc.l $205F2000, $305A3060, $30602000
a0z00Z008z0008z88j:dc.b '0Z0`0` ] ] Z ] _ _ ^ _0`0]8Z0]0]0`8Z8[ \8j8h Z _ _ _ ^0`0` \0Z0'
                dc.b '\0\0[0Z0j ',0
                dc.b ' ',0
aM_8:           dc.b ' [ _ _ _ _(m ',0
                dc.b ' ',0
                dc.b ' ',0
aP:             dc.b ' p ',0
                dc.b ' ',0
                dc.b ' ',0
aZ8z:           dc.b ' Z [ \ \ ^ _ _ _8Z ',0
                dc.b ' ',0
a08z:           dc.b '0\8Z ',0
                dc.b ' ',0
a8Z8k0j08z0088z808:dc.b '8[ \(Z8k0j _ ^ _ _0\8Z0`0`8[8Z8[0\8j8h Z0j _ _ ^ _0`0]8Z0\0]0`8'
                dc.b 'Z0]([ ] Z ] _ _ ^ _0\0\ Z ]0\8[ Z ] ',0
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
                dc.l $20022000
                dcb.l 5,$20002000
                dcb.l 2,$20032003
                dc.l $20022000
                dcb.l 2,$20002000
                dc.l $20002002, $20032002, $20002003, $200C2000, $20002003
                dc.l $200C2002, $2003200C, $200C2003
                dcb.l 3,$200C200C
                dc.l $2003200C, $20032002, $2002200C, $20032002, $2000200C
                dc.l $20032002, $20002002, $20022000
                dcb.l 3,$20002000
                dc.l $20002007, $20082000, $20002007, $20082000, $2000200D
                dc.l $200D2000, $20002002, $20032008
                dcb.l 3,$20082008
                dc.l $2008200D, $200D200D
                dc.l $200D200C
                dc.b $20
                dc.b $C, $20, $C
                dc.l $200C208F, $2890288F, $208F208F, $2890288F, $208F208F
                dc.l $2890288F, $208F208F, $2890288F, $208F2000, $20002000
                dc.l $20022000, $20002003, $20022000, $20002002
                dcb.l 2,$20002000
                dc.l $20002003, $20002004, $28042000, $20002005, $28052000
                dc.l $20003004, $38042000, $20002000, $20022000, $20002003
                dc.l $200C2000, $20002003, $200C2000, $200D200D, $200D2000
                dc.l $20002003, $2003200C, $20032000, $2000200C, $20032002
                dc.l $2000200D, $200D200D, $200D200C, $200C200C, $20032000
                dc.l $20002002, $28032000, $20002002, $28032000, $2000200D
                dc.l $200D2000, $20002007, $2808200C
                dcb.l 3,$200C200C
                dc.l $200C200D, $200D200D, $200D2008, $20082008, $20082003
                dc.l $20022000, $20002003, $20022000, $2000200D, $200D2000
                dc.l $20002008, $20072000
                dcb.l 4,$20002000
                dc.l $386D2000, $20002069, $286D208F, $20902890, $288F280C
                dcb.l 6,$280C280C
                dc.l $200C2016, $28162000
                dcb.l 5,$20002000
                dc.l $20072002, $20002000, $20072003, $20022000, $2000200C
                dc.l $20032002, $2000200D, $200D200D, $200D2008, $2008400E
                dc.l $480E2000
                dcb.l 3,$20002000
                dc.l $2000200D, $20002000, $20012007, $20002000, $20012000
                dcb.l 2,$20002000
                dc.l $20002001
                dcb.l 2,$20012001
                dc.l $20062001, $20062009, $2009200A, $20022002, $2002200A
                dc.l $20022002, $2002200A, $20032003, $2003200A, $200C200C
                dc.l $200C2000, $20002000, $20002002, $20022000, $20002003
                dc.l $20032002, $2000200C, $200C2003, $20022000, $20002007
                dc.l $20082000, $20002007, $20082000, $20002007, $20082000
                dc.l $20002007, $20082000, $20002007, $20072000, $20002008
                dc.l $20082000, $20002008, $20082000, $20002008, $20082007
                dc.l $20072000, $20002008, $20082000, $20002008, $20082008
                dc.l $200A2008, $20082008, $200A2000
                dcb.l 3,$20002000
                dc.l $2000206D, $28692069, $286D286A, $206B2068, $206A206D
                dc.l $20902890, $288F208F, $20902890, $288F208F, $20902890
                dc.l $288F286A, $206B2068, $206A2000, $20002000, $20172000
                dc.l $20002000, $30172000, $20002000, $20022000, $20002000
                dc.l $20002821, $28202817, $28083020, $30213817, $280D3016
                dc.l $381620A5, $28092002, $2803280C, $28092808, $28082007
                dc.l $2000280D, $280D280D, $280D2809, $2809280C, $28032809
                dc.l $28092809, $280C2000
                dcb.l 3,$20002000
                dc.l $20002002, $20002000, $20002803
                dcb.l 2,$20022000
                dc.l $20002002, $280A2000, $20022803, $280A2002, $28032808
                dc.l $280A2803, $28082808, $280A2001, $20012001, $20012809
                dc.l $28092809, $28062809, $28092809, $28092806
                dcb.l 2,$20012001
                dc.l $20012000, $20002806, $20012001, $280A2809, $28092806
                dc.l $280A2806, $28092806, $280A2000, $20002007, $28082007
                dc.l $20072808, $28082007, $400E480E, $28082007, $400F480F
                dc.l $28082008, $20082008, $20082808, $20082008, $20082808
                dc.l $20082008, $20082808
                dcb.l 2,$20082008
                dc.l $2008400F, $480F2008, $20082007, $20072008, $20082007
                dc.l $20002008, $20082007, $20002007, $20002000, $20012007
                dc.l $20002000, $20062000, $20002001, $20012000, $20012001
                dc.l $20062006, $20092009, $20092006, $20062006, $20092006
                dc.l $20062006, $20062009, $20062006, $2006200A, $200C200C
                dc.l $200C200A, $200C200C, $200C200A, $20022002, $2002200A
                dc.l $20002000, $2000200C, $200C200C, $2003200C, $200C200C
                dc.l $200C2003, $200C200C, $200C2002, $2003200C, $200C2002
                dc.l $20002000, $20002003, $20022000, $2000200C, $20032002
                dc.l $2000200C, $200C2003, $20022000, $2000200D, $200D2000
                dc.l $20002002, $20032000, $20002059, $20032000, $20002002
                dc.l $2003200D, $200D200D, $200D200C
                dcb.l 5,$200C200C
                dc.l $200C200D, $200D2000, $20002003, $20022000, $20002003
                dc.l $20022000, $20002003, $20022000
                dcb.l 2,$20002000
                dc.l $20072000, $20002000, $20072000
                dcb.l 3,$20002000
                dc.l $20072008, $20082008, $200A2008, $20082008, $200A2007
                dc.l $20072008, $200A2007, $20072007, $200A286C, $20182019
                dc.l $206C386C, $38193818, $306C386A, $3868386B, $306A306D
                dc.l $38693069, $386D286C, $20202021, $206C386C, $38213820
                dc.l $306C386A, $3868386B, $306A306D, $38693069, $386D2002
                dc.l $20022803, $280C280A, $20022002, $280C280A, $20022002
                dc.l $2803280A, $28032002, $28032809, $28092809, $2809280C
                dc.l $28092809, $2809280C, $280C2809, $2809280C, $280C280C
                dc.l $2809280C, $28032002, $28032809, $280C280C, $28082809
                dc.l $28092808, $28082809
                dcb.l 3,$28082808
                dc.l $280A2808, $28082007, $280A2808, $28082002, $20002808
                dc.l $28032002, $20002001, $20012001, $20012000
                dcb.l 5,$20002000
                dc.l $20002001, $28062001, $280A2000, $20012001, $280A2000
                dc.l $20012001, $280A2000, $20012001, $280A2002, $20022000
                dc.l $20072002, $20022000, $20072803, $20022002, $2000280C
                dc.l $20022002, $20002007, $20072808, $28082000, $20002007
                dc.l $28082000, $20002007, $28082000, $2000200D, $200D2808
                dcb.l 5,$20082008
                dc.l $2008200D, $200D200D, $200D2008, $20082007, $20002008
                dc.l $20082007, $20002008, $20082007, $2007200D, $200D400E
                dc.l $480E2000, $20012001, $20062000, $20012001, $20062007
                dc.l $20002001, $2006200D, $20002001, $20062009, $20092006
                dc.l $20012009, $20092006, $20012009, $20092006, $20012009
                dc.l $20092006, $20012000
                dcb.l 5,$20002000
                dc.l $20002002
                dcb.l 2,$20022000
                dc.l $20022003, $200C2000, $200D200D, $200D2000, $20022003
                dc.l $200C2002, $20022003
                dcb.l 2,$200C200C
                dc.l $2003200D, $200D200D, $200D200C
                dcb.l 3,$200C200C
                dc.l $200C2002, $20002002, $2003200D, $200D2059, $2003200C
                dc.l $20032002, $2003200C, $200C2003, $20032003, $20022000
                dc.l $20002003, $20022000, $20002003, $20022000, $20022002
                dc.l $20022003, $200C2000, $20002000, $2000200A, $20022002
                dc.l $2002200A, $20022002, $2002200A, $200C200C, $200C2000
                dcb.l 3,$20002000
                dc.l $20002002, $20022000, $2000200C, $20032002, $20022000
                dcb.l 5,$20002000
                dc.l $20002002, $20022000
                dcb.l 5,$20002000
                dc.l $20002074, $20752000, $20002074, $20752000
                dcb.l 4,$20002000
                dc.l $20002007
                dcb.l 2,$20072007
                dc.l $28082000, $20002000, $20002007, $20072007, $280A2007
                dc.l $20072007, $280A2808, $28082808, $280A2000
                dcb.l 3,$20002000
                dc.l $20002002, $20022002, $2002280C, $20022002, $2002280A
                dc.l $280C2803, $2803280A, $280C280C, $280C280A, $280C280C
                dc.l $280C280A, $2803280C
                dcb.l 4,$280C280C
                dc.l $2808280C, $280C2808, $2808280C
                dcb.l 5,$28082808
                dc.l $28092808, $28082809, $28092808, $280C280C, $2809280C
                dc.l $28032002, $20002809, $280C2002, $20002809, $28092803
                dc.l $20022809, $28092809, $28062000
                dcb.l 5,$20002000
                dc.l $2000280A, $20012001, $20012000, $20012806, $280A2000
                dc.l $20012809, $280A2001, $28062809, $280A2806, $28092809
                dc.l $280A280C, $20022002, $2000280C, $20022002, $2000280C
                dc.l $20022000
                dc.b $20
                dc.b 2, $28, $C
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $28 ; (
                dc.b 6, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $28 ; (
                dc.b 6, $20, 0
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
                dc.w $2009
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $28, 6
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 1
                dc.b $28 ; (
                dc.b 6, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 6, $40, $F
                dc.b $48 ; H
                dc.b $F, $20, 9
                dc.b $20
                dc.b 6, $20, 1
                dc.b $20
                dc.b 1, $20, 9
                dc.b $20
                dc.b 6, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 6, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 6, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',$D,' ',$D,' ',0
                dc.b $20
                dc.b 2, $20, 2
                dc.b $20
                dc.b 3, $20, 0
                dc.b $20
                dc.b 2, $20, 2
                dc.b $20
                dc.b 3, $20, 9
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 1, $20, $D
                dc.b $20
                dc.b $D, $20, $D
                dc.b $20
                dc.b $D, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dc.b 3, $20, 3
                dc.b $20
                dc.b 3, $20, 3
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b 3, $20, 3
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, 2
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dc.b 2, $20, $C
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, 2
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b 2, $20, $C
                dc.b $20
                dc.b $C, $20, 2
                dc.b $20
                dc.b 2, $20, $A
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $A
                dc.b $20
                dc.b 2, $20, 2
                dc.b $20
                dc.b 2, $20, $A
                dc.b $20
                dc.b 2, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200C
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b 2, $20, 2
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
                dc.w $2002
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dc.b 2, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2076
                dc.b $20
                dc.b $77, $20, $78
                dc.b $20
                dc.b $79, $20, $76
                dc.b $20
                dc.b $77, $20, $78
                dc.b $20
                dc.b $79, $20, $76
                dc.b $20
                dc.b $77, $20, $78
                dc.l $20792076, $20772078, $20792007, $20002000, $20072007
                dc.l $20072000, $20002000, $20072007, $20002000, $20002007
                dc.l $20072007, $28082808, $28082007, $28082808, $28082007
                dc.l $20072808
                dcb.l 2,$20072007
                dc.l $20002808, $28082808, $280A2007, $20072007, $280A2000
                dc.l $20072007
                dcb.l 2,$20002000
                dc.l $2000280C, $280C2803, $20022803, $280C280C, $28032002
                dc.l $2803280C, $280C2000, $20022803, $280C280A, $2803280C
                dc.l $280C2803, $280C280C, $2808280C, $280C2808, $2808280C
                dcb.l 5,$28082808
                dc.l $280C2808, $2808280C, $280C2808
                dcb.l 3,$280C280C
                dc.l $2803280C, $280C280C, $2002280C, $280C280C, $2803280C
                dc.l $280C280C, $280C2001, $20012806, $28062002, $20012001
                dc.l $20012002, $20022001, $20012803, $20022002, $2001280A
                dc.l $28062809, $2809280A, $28062809, $2809280A, $28062806
                dc.l $28092001, $20012001, $20012809, $28092809, $280A2809
                dc.l $28092806, $280A2806, $28062001, $280A2001, $20012001
                dc.l $280A2002, $20002000, $20072002, $20022000, $20072803
                dc.l $20022000, $20002803, $20022000, $20002000, $28062806
                dc.l $20092000, $2000200D, $200D2000, $20002002, $28032000
                dc.l $20002002, $28032009, $20062001, $2000200D, $200D200D
                dc.l $2000200C, $20032002, $2000200C, $200C2002, $20002000
                dc.l $20022002, $20032000, $20002002, $20032000, $20002002
                dc.l $20032000, $20002002, $2003200C, $200C200C, $2016200C
                dc.l $200C2017, $2020200C, $200C3017, $3821200C, $200C200C
                dc.l $30162816, $200C200C, $200C2021, $2817200C, $20173820
                dc.l $3817200C, $30173816, $200C200C, $200C2016, $2816200C
                dc.l $200C2020, $20212817, $200C3821, $38203817, $200C3016
                dc.l $3816200C, $2009200C, $20162816, $200C2017, $20182019
                dc.l $28173017, $38193818, $38172009, $30163816, $2050200C
                dc.l $200C2016, $2816200C, $20172020, $2021200C, $30173821
                dc.l $38202053, $200C3016, $3816200C, $200C200C, $20162817
                dc.l $200C2017, $20203817, $200C3017, $3821200C, $200C200C
                dc.l $30162816, $200C2002, $20002021, $28172002, $20003820
                dc.l $38172003, $20003816, $200C2003, $20002000, $20022000
                dc.l $20032000, $20022002, $200C2000, $2002200C, $200C2000
                dc.l $2003200C, $200C200C, $20022002, $2000200C, $20022002
                dc.l $2000200C, $20022002, $20002003, $20022002, $20002000
                dc.l $20072007, $28082000, $20072007, $28082000, $20072007
                dc.l $28082000, $20072007, $28082007, $20072007, $20002808
                dc.l $28082007, $20002808, $28082007, $20002808, $28082007
                dc.l $20002000, $20022803, $280C2000, $20022803, $28082000
                dc.l $20022808, $28082000, $20072808, $2808280C
                dcb.l $C,$280C280C
                dc.l $280C20A6, $20A7280C, $280C20A8, $20A9280C, $28032002
                dc.l $2002280C, $280C2803, $2002280C, $280C280C, $280320A7
                dc.l $280C280C, $280C2001, $20012001, $20002002, $20022002
                dc.l $20002002, $20002000, $20002803, $20022000, $20002000
                dc.l $20002001, $280A2000, $20002000, $280A2000, $20022002
                dc.l $20022000, $2002280C, $280C2002, $20022000, $20002002
                dc.l $20002000, $20002002, $20022000, $20002803, $20022000
                dc.l $20002000, $20012806, $28092000, $20012806, $28092000
                dc.l $280D280D, $280D2000, $20022803, $280C2809, $28062001
                dc.l $20002809, $20012000, $2000280D, $280D2000, $2000280C
                dc.l $20022000, $20002000, $2000200D, $200D2000, $20002002
                dc.l $200C2000, $20002002, $28032000, $20002002, $2803200D
                dc.l $200D200D, $2000200C, $20032002, $2000200C, $20032002
                dc.l $2002200C, $200C200C, $20032000, $20022003, $200C2002
                dc.l $2003200C, $200C2003
                dcb.l 6,$200C200C
                dc.l $280C2039, $280C200C, $203A203B, $203C200C, $203D203E
                dc.l $203F200C, $200C200C, $2009200C, $200C200C, $2009200C
                dc.l $200C200C, $2009200C, $200C200C, $20092009, $2009204B
                dc.l $28262009, $2009204C, $20512009, $2009204D, $20522009
                dc.l $20092009, $20092054, $20092009, $200A2055, $20092009
                dc.l $200A2009, $20092009, $200A2009, $20092009, $200A200C
                dcb.l 7,$200C200C
                dc.l $20022003, $2003200C
                dcb.l 2,$20032003
                dc.l $200C2003, $20032003, $20032002, $20032003, $20032000
                dc.l $20002000, $20002003, $20032003, $200A200C, $200C200C
                dc.l $200A2003, $200C200C, $200A2003, $200C200C, $2003200C
                dc.l $200C2003, $20612003, $20612000, $20002061, $20002000
                dc.l $20002061
                dcb.l $C,$20002000
                dc.l $20002004, $28042000, $20002005, $28052000, $20002000
                dc.l $20042000, $20002000, $20052000, $20002000, $30042000
                dc.l $20002000, $20002808, $28082808, $20072808
                dcb.l 3,$28082808
                dc.l $28082007, $28082808, $28082000, $20002000, $20002808
                dc.l $280A2002, $28082808, $280A2808, $28082808, $280A2808
                dc.l $20072007
                dcb.l 3,$28082808
                dc.l $280C2808, $20072002, $20022007, $20022002, $2002280C
                dcb.l 3,$280C280C
                dc.l $280C2803, $280C280C, $280C2803
                dcb.l 2,$280C280C
                dc.l $280C20AA, $20AB280C, $280C280C, $20AC280C, $280C280C
                dc.l $20AD280C, $280C280C, $280C20B3, $280C280C, $280C20B4
                dc.l $280C280C, $280C20B5
                dcb.l 4,$280C280C
                dc.l $28032002, $2000280C, $280C2803, $2002280C, $280C280C
                dc.l $2803280C, $280C280C, $280C2002, $280C280C, $280C2002
                dc.l $280C280C, $280C2803
                dcb.l 3,$280C280C
                dc.l $280C2803, $20022000, $20002803, $20022000, $20002803
                dc.l $20022000, $20002803
                dcb.l 2,$20022000
                dc.l $20022803, $280C2000, $20022803, $280C2002, $2803280C
                dc.l $280C2803
                dcb.l 2,$280C280C
                dc.l $20022000, $2000280C, $20022000, $2000280C, $20022000
                dc.l $2000280C, $20022000
                dcb.l 4,$20002000
                dc.l $20002002, $20002000, $20002002, $20022000, $20002000
                dc.l $20002002, $28032000
                dcb.l 3,$200D200D
                dc.l $200D2002, $2002200C, $200C200C, $200C2016, $2816200D
                dc.l $20172018, $2019200D, $30173819, $3818200C, $200C3016
                dc.l $3816200C, $200C2016, $28162817, $20172020, $20213817
                dc.l $30173821, $3820200C, $200C3016, $3816200C, $200C200C
                dc.l $200C2817, $200C200C, $200C3817
                dcb.l 4,$200C200C
                dc.l $280C2040, $280C200C
                dcb.l 2,$200C200C
                dc.l $280C2041, $280C200C, $20422043, $2044200C, $200C200C
                dc.l $2009200C, $200C200C, $2009200C, $200C200C, $204B200C
                dc.l $200C200C, $204C2009, $20092009, $20092050, $20532009
                dc.l $20092826, $20542009, $20092051, $20552009
                dcb.l 2,$20092009
                dc.l $200A2022, $28222009, $200A3022, $38222009, $200A2009
                dc.l $20092009, $200A200C, $200C200C, $2003200C
                dcb.l 5,$200C200C
                dc.l $200C2002, $20022003, $20032003, $20022002, $2003200C
                dc.l $20032002, $2003200C, $200C2003, $20022003, $20022002
                dc.l $200A2003, $20032002, $200A2002, $20022002, $200A2002
                dc.l $20022002
                dc.b $20
aVWXYVWXYZU0t0u:dc.b $A
                dc.b ' v w x y v w x y z { | u } ~0t0u ',0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $3004
                dc.b $38 ; 8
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
                dc.b 7, $20, 7
                dc.b $28 ; (
                dc.b 8, $28, 4
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2007
                dc.b $20
                dc.b 7, $28, 5
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $3804
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2808
                dc.b $28 ; (
                dc.b $A, $20, 7
                dc.b $20
                dc.b 7, $20, 7
                dc.b $28 ; (
                dc.b $A, $20, 7
                dc.b $20
                dc.b 2, $20, 7
                dc.b $28 ; (
                dc.b $A, $20, 2
                dc.b $20
                dc.b 2, $20, 7
                dc.b $28 ; (
                dc.b $A, $20, 2
                dc.b $20
                dc.b 2, $20, 2
                dc.b $20
                dc.b 2, $20, 2
                dc.b $20
                dc.b 2, $20, 2
                dc.b $20
                dc.b 2, $20, 2
                dc.b $28 ; (
                dc.b 3, $20, 2
                dc.b $20
                dc.b 2, $28, 3
                dc.b $28 ; (
                dc.b $C, $20, 2
                dc.b $28 ; (
                dc.b 3, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, 3
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $1A, $28, $1A
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $30 ; 0
                dc.b $1A, $38, $1A
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $4E, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $AE
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $A6
                dc.b $20
                dc.b $A7, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $A8
                dc.b $20
                dc.b $A9, $20, $A7
                dc.b $28 ; (
                dc.b $C, $20, $AA
                dc.b $20
                dc.b $AB, $20, $B3
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $AC, $20, $B4
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $56
                dc.b $28 ; (
                dc.b $56, $28, $C
                dc.b $28 ; (
                dc.b $C, $30, $56
                dc.b $38 ; 8
                dc.b $56, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, 3
                dc.b $20
                dc.b 2, $20, 2
                dc.b $28 ; (
                dc.b 3, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, 3
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $C
                dc.b $20
                dc.b $16, $28, $16
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $280C
                dc.b $20
                dc.b 2, $20, 2
                dc.b $20
                dc.b 2, $28, $C
                dc.b $28 ; (
                dc.b 3, $20, 2
                dc.b $20
                dc.b 2, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, 3
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $28 ; (
                dc.b 3, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $28 ; (
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2803
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, 3
                dc.b $20
                dc.b 2, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, 2
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $28 ; (
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $45, $20, $46
                dc.b $20
                dc.b $47, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $48
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $39
                dc.b $28 ; (
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dc.b $4D, $20, $C
                dc.b $20
                dc.b 3, $28, $33
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b 3, $28, $35
                dc.b $28 ; (
                dc.b $34, $20, 2
                dc.b $28 ; (
                dc.b $33, $28, $32
                dc.b $20
                dc.b 3, $20, $52
                dc.b $20
                dc.b 9, $20, $56
                dc.b $28 ; (
                dc.b $56, $20, $C
                dc.b $20
                dc.b $C, $30, $56
                dc.b $38 ; 8
                dc.b $56, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $1A
                dc.b $28 ; (
                dc.b $1A, $20, $C
                dc.b $20
                dc.b $C, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $A, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $17, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $30 ; 0
                dc.b $17, $20, 2
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, $16
                dc.b $28 ; (
                dc.b $16, $20, $C
                dc.b $20
                dc.b $C
                dcb.b 2,$20
                dc.b $20
                dc.b $21, $28, $17
                dc.b $20
                dc.b $C, $38, $21
                dc.b $38 ; 8
                dc.b $20, $38, $17
                dc.b $20
                dc.b $C, $30, $16
                dc.b $38 ; 8
                dc.b $16, $20, $C
                dc.b $20
                dc.b $C, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2003
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200C
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200C
                dc.b $20
                dc.b 3, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $280C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $30 ; 0
                dc.b $4E, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, 2
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $AF
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $B0, $20, $B1
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $B2, $28, $B2
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $AD, $20, $B5
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $C
                dc.b $20
                dc.b $B6, $20, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $B7, $20, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $B8
                dc.b $20
                dc.b $B9, $28, $1A
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $C, $38, $1A
                dc.b $20
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $17
                dc.b $28 ; (
                dc.b $21, $28, $20
                dc.b $28 ; (
                dc.b $17, $30, $17
                dc.b $30 ; 0
                dc.b $20, $30, $21
                dc.b $38 ; 8
                dc.b $17, $20, $C
                dc.b $30 ; 0
                dc.b $16, $38, $16
                dc.b $28 ; (
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b 2, $20, $C
                dc.b $20
                dc.b $17, $28, $21
                dc.b $28 ; (
                dcb.b 2,$20
                dc.b $C
                dc.b $30 ; 0
                dc.b $17, $30, $20
                dc.b $30 ; 0
                dc.b $21, $20, $C
                dc.b $20
                dc.b $C, $30, $16
                dc.b $38 ; 8
                dc.b $16, $20, 2
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $28, $17
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $38, $17
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $28, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $28 ; (
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2803
                dc.b $28 ; (
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',$D,' ',$D,' ',0
                dc.b ' ',0
                dc.w $2007
                dc.b $28 ; (
                dc.b 8, $28, $C
                dc.b $28 ; (
                dc.b 3, $20, 0
                dc.b $28 ; (
                dc.b 3, $28, $C
                dc.b $20
                dc.b 2, $20, 0
                dc.b $28 ; (
                dc.b 3, $20, $D
                dc.b $20
                dc.b $D, $20, 0
                dc.b $28 ; (
                dc.b 3, $28, 8
                dc.b $28 ; (
                dc.b 8, $20, 0
                dc.b $20
                dc.b $D, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $280C
                dc.b $28 ; (
                dc.b $C, $28, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $280C
                dc.b $28 ; (
                dc.b $C, $28, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',$D,' ',$D,' ',$D,' ',0
                dc.b ' ',0
                dc.b $28 ; (
                dc.b 3, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, 0
                dc.b $20
                dc.b 2, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, 0
                dc.b $20
                dc.b 2, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2803
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $3A, $20, $3B
                dc.b $20
                dc.b $3C, $28, $C
                dc.b $20
                dc.b $3D, $20, $3E
                dc.b $20
                dc.b $3F, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $40
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, 3
                dc.b $28 ; (
                dc.b $35, $28, $34
                dc.b $20
                dc.b 2, $20, $C
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $4E
                dc.b $28 ; (
                dc.b $4E, $20, $C
                dc.b $20
                dc.b $C, $30, $4E
                dc.b $38 ; 8
                dc.b $4E, $30, $1A
                dc.b $38 ; 8
                dc.b $1A, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200C
                dc.b $20
                dc.b $C, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200C
                dc.b $20
                dc.b $C, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200C
                dc.b $20
                dc.b 3, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 2, $20, $C
                dc.b $20
                dc.b $C, $20, 0
                dc.b ' ',$D,' ',$D,' ',$D,' ',0
                dc.b $20
                dc.b 2, $20, $C
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2003
                dc.b $20
                dc.b $C, $20, $D
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200D
                dc.b $20
                dc.b $D, $20, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2008
                dc.b $20
                dc.b 8, $20, $C
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200C
                dc.b $20
                dc.b 3, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',$D,' ',$D,' ',0
                dc.b ' ',0
                dc.w $2008
                dc.b $20
                dc.b 7, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $28 ; (
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2803
                dc.b $28 ; (
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b '(',$D,'(',$D,' ',0
                dc.b ' ',0
                dc.w $2007
                dc.b $28 ; (
                dc.b 8, $28, $C
                dc.b $28 ; (
                dc.b 3, $20, 0
                dc.b $28 ; (
                dc.b 3, $28, $C
                dc.b $20
                dc.b 2, $20, 0
                dc.b $28 ; (
                dc.b 3, $28, $D
                dc.b $28 ; (
                dc.b $D, $20, 0
                dc.b $28 ; (
                dc.b 3, $28, 8
                dc.b $28 ; (
                dc.b 8, $20, 0
                dc.b $28 ; (
                dc.b 3, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $280C
                dc.b $28 ; (
                dc.b $C, $28, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $280C
                dc.b $28 ; (
                dc.b $C, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $280C
                dc.b $28 ; (
                dc.b $C, $28, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $280C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $22, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $30 ; 0
                dc.b $22, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $22
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $38, $22
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $30, $22
                dc.b $38 ; 8
                dc.b $22, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b $C, $28, $C
                dc.b $20
                dc.b $4E, $28, $4E
                dc.b $20
                dc.b $C, $20, $C
                dc.b $30 ; 0
                dc.b $4E, $38, $4E
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dc.b 2, $20, $C
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, 0
                dc.b $20
                dc.b 3, $20, $C
                dc.b $20
                dc.b $C, $20, 0
                dc.b $28 ; (
                dc.b $D, $28, $D
                dc.b $28 ; (
                dc.b $D, $20, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2003
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b '(',$D,'(',$D,'(',$D,' ',0
                dc.w $2008
                dc.b $20
                dc.b 8, $20, $C
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200C
                dc.b $20
                dc.b 3, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b '(',$D,'(',$D,' ',0
                dc.b ' ',0
                dc.w $2008
                dc.b $20
                dc.b 7, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2007
                dc.b $28 ; (
                dc.b 8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2007
                dc.b $28 ; (
                dc.b 8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2007
                dc.b $28 ; (
                dc.b 8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2007
                dc.b '(',8,'(',8,'(',8,' ',0
                dc.b $28 ; (
                dc.b 3, $28, 8
                dc.b $20
                dc.b 7, $20, 0
                dc.b $28 ; (
                dc.b 3, $28, 8
                dc.b $20
                dc.b 7, $20, 0
                dc.b $28 ; (
                dc.b 3, $28, 8
                dc.b $28 ; (
                dc.b 8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $280C
                dc.b $28 ; (
                dc.b $C, $20, 2
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $280C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $20
                dc.b 2, $28, $C
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, 2
                dc.b $28 ; (
                dc.b 3, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $28 ; (
                dc.b $C, $20, $A
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2002
                dc.b $28 ; (
                dc.b $C, $20, $A
                dc.b $20
                dc.b 2, $20, 0
                dc.b $28 ; (
                dc.b $C, $20, $A
                dc.b $28 ; (
                dc.b $C, $28, $C
                dc.b $28 ; (
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $22
                dc.b $28 ; (
                dc.b $22, $20, $C
                dc.b $20
                dc.b $C, $30, $22
                dc.b $38 ; 8
                dc.b $22, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200C
                dc.b $20
                dc.b 2, $20, 0
                dc.b $20
                dc.b 1, $20, $C
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 1, $20, $C
                dc.b ' ',$A
                dc.b ' ',9,' ',9,' ',0
                dc.b $20
                dc.b 2, $20, $C
                dc.b $20
                dc.b $C, $20, $A
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $A
                dc.b $20
                dc.b $C, $20, $C
                dc.b $20
                dc.b $C, $20, $A
                dc.b $20
                dc.b $C, $20, 3
                dc.b $20
                dc.b 2, $20, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2008
                dc.b $20
                dc.b 8, $20, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2007
                dc.b $20
                dc.b 8, $20, 3
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2007
                dc.b $20
                dc.b 8, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200D
                dc.b $20
                dc.b $D, $20, 8
                dc.b $20
                dc.b 7, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2008
                dc.b $20
                dc.b 7, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2008
                dc.b $20
                dc.b 7, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.b ' ',$D,' ',$D,' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.w $2001
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2006
                dc.b $20
                dc.b 9, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2006
                dc.b $20
                dc.b 9, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 6, $20, 1
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 6, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dc.b 1, $20, 9
                dc.b $20
                dc.b 9, $20, $16
                dc.b $28 ; (
                dc.b $16, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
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
                dc.b 1, $20, 9
                dc.b $20
                dc.b 9, $20, $16
                dc.b $28 ; (
                dc.b $16, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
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
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b $A, $20, $76
                dc.b $20
                dc.b $77, $20, $78
                dc.b $20
                dc.b $7F, $20, $76
                dc.b $20
                dc.b $77, $20, $78
                dc.b $20
                dc.b $80, $20, $76
                dc.b $20
aWXYVWXY:       dc.b 'w x y v w x y(',$D,'(',$D,'(',$D,' ',0
                dc.w $280C
                dc.l $280C280C, $2002280C, $280C280C, $280C2002, $2803280C
                dc.l $280C2000, $20002002, $280C280A, $20002002, $280C280A
                dc.l $20022000, $280C280A
                dcb.l 2,$280C280C
                dc.l $201A281A, $280C280C, $301A381A
                dcb.l 4,$280C280C
                dc.l $280C200C, $280C280C, $200C2056, $2856200C, $200C3056
                dc.l $3856280C, $200C200C, $280C280C, $200C200C, $20022000
                dc.l $2000200C, $20022000, $280A200C, $20002002, $280A200C
                dc.l $200C200C, $280A2000, $2002200C, $200C2002
                dcb.l 4,$200C200C
                dc.l $200C2003, $20022003, $20002008, $20082003, $20002007
                dc.l $20082003, $20002007, $20082000, $20002008, $20082000
                dc.l $20002808, $28082000, $20002808, $28082000, $2000200D
                dc.l $200D2002, $20022803, $280C2808, $20072000, $20002808
                dc.l $20072007, $200A200D, $200D200D, $200A280C, $280C280C
                dc.l $200A2000, $20002002, $28032001, $20002000, $20002806
                dc.l $20012001, $20002809, $28092806, $2001200A, $280C280C
                dc.l $280C200A, $2803280C, $280C2000, $20002002, $28032001
                dc.l $20002000, $2000280C
                dcb.l 5,$280C280C
                dc.l $200C2803, $280C280C, $2017280C
                dcb.l 3,$280C280C
                dc.l $280C2016, $2816280C, $280C2020, $20212817, $280C200C
                dcb.l 4,$200C200C
                dc.l $200C2016, $2816200C, $20172018, $2019200C
                dcb.l 5,$200C200C
                dc.l $200C2817, $200C200C, $2003200C, $200A2009, $2009200C
                dc.l $200A2006, $20012003, $200A2000
                dcb.l 2,$20002000
                dc.l $200A200A, $20022000
                dcb.l 2,$20002000
                dc.l $20012000, $20012001, $20062001, $20062009, $20092000
                dc.l $2000200D, $200D2001, $200A2002, $20032009, $200A200C
                dc.l $20032009, $200A200C, $200C200D, $200D2000, $20002003
                dc.l $20032000, $20002003, $20032000, $2000200C, $2003200A
                dc.l $20022000, $20002001, $20012000, $20002001, $20012000
                dcb.l 3,$20002000
                dc.l $20012006, $20172020, $20212001, $30173821, $38202001
                dc.l $20093016, $38162001, $20012001, $20062817, $20172018
                dc.l $20193817, $30173819, $38182009, $20093016, $38162006
                dc.l $20062006, $20062817, $20092009, $200A3817, $20092009
                dc.l $200A2009, $20092009, $200A2006, $20012001, $200A2000
                dc.l $20002002, $28032001, $20002000, $20002806, $2001280A
                dc.l $20002809, $2809280A, $2002280A, $280C280C, $280C280A
                dc.l $2803280C, $280C2000, $20002002, $28032002, $20002000
                dc.l $2000200C, $200C200C, $280A200C, $200C2003, $280A2003
                dc.l $20022000
                dcb.l 2,$20002000
                dc.l $20012003, $20022000
                dcb.l 2,$20002000
                dc.l $20012000, $20012001, $20062001, $20062009, $20092000
                dc.l $20002007, $2008280A, $20072007, $2008280A, $280D280D
                dc.l $280D280A, $200C200C, $200C2008, $20082000, $20002008
                dc.l $20082000, $2000280D, $280D2000, $2000200C, $20032002
                dc.l $20022803, $2803280C
                dcb.l 4,$280C280C
                dc.l $2803280C, $28032002, $2002280C, $280C280C, $200A280C
                dc.l $2803280C, $200A2002, $20022002, $200A2000, $20002000
                dc.l $20002809, $28092809, $28092806, $28062806, $28062000
                dc.l $20002000, $20012000, $20002000, $20002806, $20012001
                dc.l $20002809, $28092806, $200A2806, $28092809, $200A2806
                dc.l $28092809, $200A2002, $280C280C, $3017280C, $280C200C
                dc.l $200C280C, $280C200C, $200C2808, $20082016, $28163821
                dc.l $38203817, $280C3016, $3816280C, $280C280C, $280C200C
                dc.l $200C2008, $28082008, $2016200C, $30173819, $3818200C
                dc.l $200C3016, $3816280C, $280C200C, $200C2816, $20082008
                dc.l $20083817, $200C200C, $2002280C, $280C200C, $200C280C
                dc.l $280C200C, $200C2016, $28162008, $20082000, $20022002
                dc.l $200A200A, $2003200C, $200A200A, $200D200D, $200A200A
                dc.l $200C200C, $200A2009, $20092009, $20092006, $20062006
                dc.l $20062001
                dcb.l 3,$20002000
                dc.l $20002009, $200A200C, $200C2006, $200A2003, $200C2001
                dc.l $200A2002, $20022000, $20002000, $2000200C, $200C200A
                dc.l $2003200C, $200C200A, $200C2003, $200C200A, $200C2002
                dc.l $2002200A, $200C2000, $20002000, $200A2000, $20002000
                dc.l $200A2000
                dcb.l 3,$20002000
                dc.l $20002001, $28092809, $200A2001, $20012806, $200A2000
                dc.l $20002001, $200A2000, $20002000, $20002808, $20172020
                dc.l $20212808, $30173821, $38202808, $20083016, $38162007
                dc.l $20072808, $28082817, $28082017, $20183817, $28083017
                dc.l $38192008, $28082008, $30162808, $28082808, $28082019
                dc.l $28172008, $20173818, $38172008, $30173816, $20082008
                dc.l $20082808, $28082808, $28082020, $20212817, $20083821
                dc.l $38203817, $20083016, $38162008, $20082808, $20082007
                dc.l $2007200A, $200C200C, $200A200A, $20032002, $200A200A
                dc.l $20022000
                dcb.l 3,$20002000
                dc.l $2000200A, $20022000
                dcb.l 5,$20002000
                dc.l $20002808, $28082808, $28082007, $20072808, $28082000
                dc.l $2000200D, $20492000, $20002002, $280C2808, $20082008
                dc.l $20082808, $20082007, $2007200D, $200D2000, $2000200C
                dc.l $20022000
                dcb.l 2,$20002000
                dc.l $20002804, $20002000, $20012805, $20002000, $20013804
                dc.l $20002000, $20012000, $20002000, $20002001, $20012001
                dc.l $20012009
                dcb.l 3,$20092009
                dc.l $20092000, $20002000, $20002001, $20012000, $20002006
                dc.l $20012000, $20002001, $20012000
                dcb.l 4,$20002000
                dc.l $20012000, $20002001, $20012000
                dcb.l 2,$20012001
                dc.l $200A2007, $20072001, $200A2007, $20072001, $200A2008
                dc.l $20082006, $200A2008, $20082007, $2007200A, $20012007
                dc.l $2007200A, $20012008, $2008200A, $20062008, $2008200A
                dc.l $20082001
                dcb.l 3,$20012001
                dc.l $20012006, $20062006, $20062008, $20082008, $2008204F
                dc.l $20012001, $2001204F, $20012001, $2001204F, $20092006
                dc.l $2006204F, $20062009, $20092001, $200A2001, $20012001
                dc.l $200A300B, $20012006, $200A300B, $300B2006, $200A2009
                dc.l $20092001, $20012001, $20002001, $20012001, $20012009
                dc.l $20062006, $20012006, $20092009, $20062000, $20012001
                dc.l $20002000
                dcb.l 2,$20002001
                dc.l $20002000, $20002001, $20012000
                dcb.l 5,$20002000
                dc.l $20002001
                dcb.l 4,$20002000
                dc.l $20012000
                dcb.l 3,$20002000
                dc.l $20002001, $20012000, $20002006, $20062006
                dcb.l 2,$20012001
                dc.l $20012004, $28042000, $20012005, $28052000, $20002000
                dc.l $20012001, $20062001, $20012006, $20062001, $20012006
                dc.l $20092001, $20012006, $201A2009, $200A2008, $20082006
                dc.l $200A2008, $20082009, $200A2008, $2008281A, $200A2008
                dc.l $20222008, $2008200A, $20082008, $2008200A, $20082008
                dc.l $2008200A, $20092822, $2008200A, $201A2008
                dcb.l 3,$20082008
                dc.l $20082009, $20092009, $2006281A, $20062009, $2009204F
                dc.l $300B2006, $2009204F, $20062009, $2006204F, $20062009
                dc.l $2009204F, $20092006, $20092009, $200A2006, $2009300B
                dc.l $200A2009, $20062006, $200A2008, $20082009, $200A2008
                dc.l $20082009
                dcb.l 2,$20062009
                dc.l $20092006, $20092008
                dcb.l 3,$20082008
                dc.l $20082006, $20012001, $2000200B
                dc.l $20012001, $20002008, $20072007, $20002008, $20082007
                dc.l $20002001, $20012001, $20002001, $20012009, $20062000
                dc.l $20002001, $20092000, $20002001, $20093004, $38042000
                dc.l $20002001, $20012000, $20002009, $20012001, $20012009
                dc.l $20092009
                dcb.l 4,$20012001
                dc.l $20062000, $20012001, $20062000, $20012001, $20062001
                dc.l $20012001, $200A2006, $20062006, $200A2006, $20092009
                dc.l $200A2009, $20062006, $200A2007, $20072007, $20072008
                dcb.l 5,$20082008
                dc.l $2008200A, $20002000, $2000200A, $20002000, $2000200A
                dc.l $20012000, $2000200A, $20012000, $20002001, $20012006
                dc.l $301A2000, $20002001, $20092000, $20002001, $20062000
                dc.l $20002001, $2009381A, $200A2008, $30222006, $200A2008
                dc.l $20082001, $200A2006, $2009200B, $200A2006, $20093822
                dc.l $2008200A, $301A2008, $2007200A, $20092006, $200B200A
                dc.l $20092006, $2001200A, $2009381A, $20062001, $20002009
                dc.l $20012000, $20002009, $20012000, $20002009, $20012000
                dc.l $2000204F, $20012006, $20092000, $20012001, $20062000
                dc.l $20002001, $20012000, $20002000, $20012009, $200A2008
                dc.l $20082009, $200A2008, $20082006, $200A2008, $20082001
                dc.l $200A2008, $20082008, $20082007, $20002008, $20082007
                dc.l $20002008, $20072007, $20002008, $20072007, $20002000
                dc.l $20002001, $20092000, $20002001, $20012000
                dcb.l 3,$20002000
                dc.l $20002009, $20092009
                dcb.l 2,$20012001
                dc.l $20012000
                dcb.l 3,$20002000
                dc.l $20002001, $20002000, $20002001
                dcb.l 6,$20002000
                dc.l $20072007, $20082000, $20072007
                dcb.l 2,$20072000
                dc.l $20002000, $20072007, $20072008, $20082008, $200A2008
                dc.l $20082008, $200A2008, $20082008, $200A2008, $20082008
                dc.l $200A200A, $20062001, $2000200A, $20062001, $2000200A
                dc.l $20092006, $2001200A, $20092006, $20012000, $20002001
                dc.l $20062000, $20002001, $20092000, $20002001, $20062000
                dc.l $20012001, $20062001, $200A2006, $20092006, $200A2009
                dc.l $20092009, $200A2006, $20092006, $200A2009, $20062006
                dc.l $2001200A, $20062009, $2006200A, $20092006, $200B200A
                dc.l $20092009, $2000200A, $20092009, $20012000, $20002006
                dc.l $20012000, $20002009, $20012000, $20002006, $20012001
                dcb.l 7,$20002000
                dc.l $20012001, $300B2001, $200A2006, $20092000, $200A2001
                dc.l $20062000, $20002001, $20092001, $20012006
                dcb.l 2,$20092006
                dc.l $300B2009, $20062009
                dcb.l 2,$20092009
                dc.l $20092006, $20092009, $20092006, $20062001, $20002009
                dc.l $20062000, $20002009, $20062001, $20002009, $20062006
aZZ_0:          dc.b ' ',$A
                dc.b ' [ Z [ [ _ ^ _ _ [ Z ',0
                dc.b ' ',0
aZ_18:          dc.b ' \ Z ',0
                dc.b ' ',0
aZ_19:          dc.b ' [ [ Z [ _ _ ^ _ ',0
                dc.b ' ',0
aZ_20:          dc.b ' Z ] ',0
                dc.b ' ',0
                dc.w $205A
                dc.b $20
                dc.b $5D, $20, $5B
                dc.b $20
                dc.b $5B, $20, $5B
                dc.b $20
                dc.b $5A, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5F
                dc.b $20
                dc.b $5E, $20, $5D
                dc.b $20
                dc.b $5D, $20, $5C
                dc.b $20
                dc.b $5A, $20, $5C
                dc.b $20
                dc.b $60, $20, $5D
                dc.b $20
                dc.b $5A, $20, $5B
                dc.b $20
                dc.b $5B, $20, $5B
                dc.b $20
                dc.b $5B, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5F
                dc.b $20
                dc.b $5F, $20, $C
                dc.b $20
                dc.b $16, $28, $16
                dc.b $20
                dc.b $C, $20, $17
                dc.b $20
                dc.b $18, $20, $19
                dc.b $28 ; (
                dc.b $17, $20, $5A
                dc.b $20
                dc.b $5B, $20, $5B
                dc.b $20
                dc.b $5B, $20, $5E
                dc.b $20
                dc.b $5F, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5A
                dc.b $20
                dc.b $5D, $20, $5D
                dc.b $20
                dc.b $5D, $20, $5A
                dc.b $20
                dc.b $5D, $20, $5C
                dc.b $20
                dc.b $60, $20, $5B
                dc.b $20
                dc.b $5A, $20, $5B
                dc.b $20
                dc.b $5B, $20, $5F
                dc.b $20
                dc.b $5E, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5C
                dc.b $20
                dc.b $5A, $20, $C
                dc.b $20
                dc.b $16, $20, $5D
                dc.b $20
                dc.b $5A, $20, $17
                dc.b $20
                dc.b $18, $20, $5B
                dc.b $20
                dc.b $5B, $20, $5A
                dc.b $20
                dc.b $5B, $20, $5F
                dc.b $20
                dc.b $5F, $20, $5E
                dc.b $20
                dc.b $5F, $28, $16
                dc.b $20
                dc.b $C, $20, $5A
                dc.b $20
                dc.b $5D, $20, $19
                dc.b $28 ; (
                dc.b $17, $20, $5A
aZZZZZZ_0:      dc.b ' ] [ Z [ Z _ ^ _ ^ ] Z \ Z \ Z ] Z ',0
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 9, $20, 0
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 6, $20, 0
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 6, $20, 0
                dc.b $20
                dc.b 1, $20, 1
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b $A, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b $A, $20, 6
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b $A, $20, 1
                dc.b $20
                dc.b 9, $20, $B
                dc.b $20
                dc.b $A, $20, 9
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b $B, $20, 6
                dc.b $20
                dc.b 6, $20, $B
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2006
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b $B, $20, $A
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 6, $20, $A
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 6, $20, $A
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, $A
                dc.b $20
                dc.b 6, $20, 9
                dc.b ' ',9,' ',$A
                dc.b ' ',0
                dc.w $2001
                dc.b $20
                dc.b 1, $20, $A
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dc.b 1, $20, $A
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $200A
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dc.b 1, $20, 6
                dc.b $20
                dc.b $A, $20, 9
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dc.b $A, $20, 6
                dc.b $20
                dc.b 9, $20, 1
                dc.b $20
                dc.b $A, $20, 9
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b $A, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $30 ; 0
                dc.b $B, $20, $A
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b 9, $20, $A
                dc.b $20
                dc.b 1, $20, 9
                dc.b $20
                dc.b 6, $20, $A
                dc.b $20
                dc.b 1, $20, 6
                dc.b $20
                dc.b 1, $20, $A
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dc.b $A, $20, 1
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2001
                dc.b $20
                dc.b $A, $20, 0
                dc.b $20
                dc.b 1, $20, 6
                dc.b $20
                dc.b $A, $20, 1
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b $A, $20, 1
                dc.b $20
                dc.b 1, $20, 6
                dc.b $20
                dc.b 6, $20, 1
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b 6, $20, 6
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b 6, $20, 9
                dc.b $20
                dc.b 6, $20, 6
                dc.b $20
                dc.b $A, $20, 9
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b $A, $20, 6
                dc.b $20
                dc.b 9, $20, 6
                dc.b $20
                dc.b $A, $20, 9
                dc.b $20
                dc.b 6, $20, 6
                dc.b $20
                dc.b $A, $30, $B
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2000
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $300B
                dc.b $20
                dc.b 1, $20, 0
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2006
                dc.b $20
                dc.b 6, $30, $B
                dc.b $20
                dcb.b   1,0                    ; align 2
                dc.w $2009
                dc.b $20
                dc.b 6, $30, $B
aZ_21:          dc.b ' ',$A
                dc.b ' [ Z ',0
                dc.b ' ',0
aZ_22:          dc.b ' \ Z ',0
                dc.b ' ',0
aZ_23:          dc.b ' _ ^ _ _ [ Z \ ` ',0
                dc.b ' ',0
aZ_24:          dc.b ' Z ] ',0
                dc.b ' ',0
                dc.w $205A
                dc.l $205D205F, $205F205E, $205F205D, $205C205A, $200C205D
                dc.l $205D205D, $205A2060, $205D205D, $205A205F, $205F205F
                dc.l $205E2016, $2816200C, $205A3017, $38193818, $3817200C
                dc.l $30163816, $280C205F, $205F205F, $205F205C, $205D205D
                dc.l $2060205A, $205D205D, $205D205A, $205D2060, $205D205E
                dc.l $205F205F, $205F205A, $200C2016, $2816205D, $205A3017
                dc.l $3819205D, $205A200C, $3016205F, $205E205F, $205F200C
                dc.l $205A205C, $205D3818, $3817205A, $205D3816, $280C205A
                dc.l $205D205F, $205F205E, $205F205D, $2060205A, $205D205D
                dc.l $205A205D, $205A2060, $205A205D, $205A205F, $205E205F
                dc.l $205E2060, $205A200C, $20162000, $20012001, $20062000
                dc.l $20012001, $20062000, $20012001, $20012000, $20012001
                dc.l $20012009, $20092006, $200A2006, $20062006, $200A2001
                dc.l $20012001, $200A2001, $20012001, $200A2006, $20092009
                dc.l $20092006, $200B200B, $20062001
                dcb.l 3,$20012001
                dc.l $2001200A, $20092006, $2009200A, $20062006, $2009200A
                dc.l $20012001, $2006200A, $20012001, $2006200A, $20062001
                dc.l $2006200A, $20092009, $2006200A, $20092006, $2009200A
                dcb.l 2,$20092009
                dc.l $200A2009, $20062009, $200A2006, $20012009, $200A2001
                dc.l $20012006, $200A2001, $20002001, $20012000, $20012001
                dc.l $20002001, $20062000, $20012006, $20092007, $202E202E
                dc.l $20082006, $20062009, $200A2009, $20092009, $200A2009
                dc.l $20092009, $200A2008, $2008202E, $200A2006, $20092009
                dc.l $20092006, $20092009, $20092006, $20092009, $20092006
                dcb.l 5,$20092009
                dc.l $20092006
                dcb.l 4,$20092009
                dc.l $20062006, $20012006, $20092006, $20012009
                dcb.l 2,$20062006
                dc.l $20092006, $20062001, $20012006, $200A2000, $20012001
                dc.l $200A2001, $20002001, $200A2006, $20012000, $200A2009
                dc.l $2009300B, $200A2009, $2006200B, $200A2006, $20092006
                dc.l $200A2001, $2006200B, $200A200A, $205A205B, $205C200A
                dc.l $205A205C, $205C200A, $205A205D, $205D205F, $205E205F
                dc.l $205F205C, $205A2060, $205D205D, $205A2060, $2060205D
                dc.l $205A205D, $2060205F, $205E205F, $205F2060, $2060205A
                dc.l $2017205D, $2060205A, $3017205D, $2060205A, $200C205F
                dc.l $205F205E, $205F2018, $20192817, $205A3819, $38183817
                dc.l $205A3016, $3816280C, $205D205F, $205F205D, $205D205D
                dcb.l 2,$20602060
                dc.l $205D2060
                dcb.l 2,$20602060
                dc.l $2060205F, $205F205F, $205F205A, $20172018, $2019205A
                dc.l $30173819, $3818205A, $200C3016, $3816205E, $205F205F
                dc.l $205F2817, $205A205D, $20603817, $205A2060, $205D280C
                dc.l $205A2060, $2060205F, $205E205F, $205F2060, $2060205A
                dc.l $20602060, $2060205A, $20602060, $2060205A, $2060205F
                dc.l $205F205E, $205F2060, $205A2017, $20182060, $205A3017
                dc.l $38192060, $205A200C, $3016205F, $205E205F, $205F2000
                dcb.l 7,$20002000
                dc.l $200A2000
                dcb.l 4,$20002000
                dc.l $20002001
                dcb.l 2,$20012001
                dc.l $20062000, $20002000, $20002001, $2001200A, $20012001
                dc.l $2001200A, $20012006, $2009200A, $20062000, $20012001
                dc.l $20062000, $20002001, $20062001, $20002001, $20012006
                dc.l $20012001, $2001200A, $20062009, $2006200A, $20092006
                dc.l $2006200A, $20062009, $2009200A, $20092009, $20092001
                dc.l $200A2000, $20072001, $20002007, $20082006, $20012007
                dc.l $20082009, $20092006, $20092008
                dcb.l 5,$20082008
                dc.l $20082009, $20092009, $20092008, $20082008, $200A2008
                dc.l $20082008, $200A2008, $20082008, $200A2009, $20092009
                dc.l $200A200B, $20092009, $20092000, $200B2009
                dc.b $20
                dc.l $9300B20
                dc.b 9, $20, 9
                dc.b $20
                dc.b 9, $20, 9
                dcb.l 8,$20092009
                dc.l $20092006
                dcb.l 6,$20092009
                dc.l $20092006, $20062006, $2006200A, $20062001, $2000200A
                dc.l $20062006, $2001200A, $20092006, $2006200A, $20062009
                dc.l $20062001, $20062006, $200A2000, $20012006, $200A2001
                dc.l $20002001, $200A2001, $20012000
aZZZZZZZZ:      dc.b ' ',$A
                dc.b ' ',$A
                dc.b ' Z ] ] ',$A
                dc.b ' Z ] ` ',$A
                dc.b ' Z ] ] ',$A
                dc.b ' Z ] ] ] Z ] ` ] Z ` ` ` Z ` ] ] Z ] ] ` ] Z ] ` ` Z ` ] ` Z ` '
                dc.b '] ` Z ` ` ] ] Z ` ` ] Z ` ] ] Z ] ] ] Z ] ` ` ` ` ] ` ` ` ` ] `'
                dc.b ' ] ] ] ` Z ] ` ] Z ` ` ` Z ` ` ` Z ` ` ` ] Z ] ` ] Z ` ] ] Z ` '
                dc.b '` ] Z ] ` ` ` Z ] ` ` Z ` ] ` Z ` ` ` Z ` ` Z ] ` ` Z ` ] ` Z `'
                dc.b ' ` ` Z ] ` ] ` ` ` ` ] ` ` ` ` ] ` ] ` ` ` ',0
                dc.b ' ',0
                dc.b ' ',0
                dc.l $20012000
                dcb.l 5,$20002000
                dc.l $20002001, $20002000, $200A2001, $20012000, $200A2000
                dc.l $20012001, $200A2000, $20002001, $200A2001, $20012006
                dc.l $20092001, $20062006, $20012000, $20012001, $20012000
                dc.l $20002000, $20002006, $2006200A, $20062001, $2001200A
                dc.l $20072000, $2001200A
                dc.b $20, 7, $20
byte_75223:     dc.b 0                  ; DATA XREF: ROM:0000C7D4↑o
                dc.l $20002000, $20002009, $20062006, $20012007, $20082008
                dc.l $20082007, $20072008, $20082007, $20072008, $2008200A
                dc.l $20062009, $20092007
                dcb.l 5,$20082008
                dc.l $20082009, $20092009, $200A2008, $20082008, $200A2008
                dc.l $20082007, $200A2007, $30142000, $200A2009, $20092009
                dc.l $2009200C
                dcb.l 3,$200C200C
                dc.l $200C2009
                dcb.l 2,$20092009
                dc.l $20092006, $2006200C, $200C200C, $2003200C, $200C2003
                dc.l $20022009, $20062006, $20012006
                dcb.l 3,$20012001
                dc.l $20012000
                dcb.l 3,$20002000
                dc.l $2000200A, $20092009, $2006200A, $20062009, $20062000
                dc.l $20062009, $20062000, $20062009, $20062001, $20012000
                dc.l $20002001, $20012000, $20002001, $20012000, $20002001
                dc.l $20012000, $2000205F, $205E205F, $205F205B, $205A205C
                dc.l $205D205C, $205A2060, $205D205D, $205A2060, $2060205F
                dc.l $205F205E, $205F205D, $205C205A, $205C2060, $205C205A
                dc.l $2060205D, $205D205A, $2060205F, $205F205F, $205E205D
                dc.l $205D205C, $205A205D, $2060205D, $205A205D, $205C205C
                dc.l $205A205F, $205F205F, $205F205C, $2060205D, $205C2060
                dc.l $205D2060
                dcb.l 2,$2060205D
                dc.l $205C205E, $205F205F, $205F205A, $205D2060, $205D205A
                dc.l $2060205D, $2060205A, $205C2060, $205C2001, $20012001
                dc.l $200A2001, $20012001, $200A2001, $20012001, $200A2001
                dc.l $20012001, $200A2001, $20002000, $20002006, $20012001
                dc.l $20002009, $20062006, $20002009, $20062006, $20002000
                dc.l $20072008, $20082000, $20012006, $20092000, $20012006
                dc.l $20092000, $20062006, $20092008, $20082008, $20082009
                dcb.l 5,$20092009
                dc.l $20092008, $20082008, $20082009
                dc.b $20, 9, $20
                dc.l $23202420
                dc.b 9
                dc.b $20
                dc.b 9, $20, $25
                dc.l $20262009, $20092027, $20282008, $20082008, $20072009
                dc.l $20092009, $200B202F, $20092009, $300B2030, $20092009
                dc.l $20093014, $38113810, $200A3811, $201F3810, $200A2014
                dc.l $38102012, $200A300B, $300B300B, $200A2009, $20062001
                dc.l $20002009, $20062001, $20002009, $20062001, $20062009
                dc.l $20062001, $20062000
                dcb.l 3,$20002000
                dc.l $20002006, $20062000, $20002006, $20012001, $20002000
                dc.l $20012006, $20092000, $20012001, $2006200A, $20092001
                dc.l $2001200A, $20092009, $20012001, $20012000, $20002001
                dc.l $20012000, $20002001, $20002000, $20002001
                dcb.l 2,$20002000
                dc.l $205A2000, $20002000, $205A2000
                dcb.l 5,$20002000
                dc.l $20002001, $200A2000, $20002001, $200A2000, $20002000
                dc.b $20, $A
word_75562:     dc.w $2000              ; DATA XREF: ROM:000095E8↑o
                dc.b $20, 0, $20
byte_75567:     dc.b 0                  ; DATA XREF: ROM:00008354↑o
                                        ; ROM:00008564↑o
                dc.l $20002006, $20092006, $20062001, $20062006, $2006200B
                dc.l $20012006, $20012000, $2000200B, $20012000, $20002000
                dc.l $20002006, $2006200A, $20062006, $2006200A, $2006200B
                dc.l $2001200A, $20012006, $20062009, $20092006, $20062006
                dc.l $20092001, $20062006, $20062001, $20062006, $20012009
                dc.l $20092009, $20092006, $20092009, $20092006, $20062009
                dc.l $20062001, $20062006, $20062009, $20092009, $20292009
                dcb.l 2,$20092009
                dc.l $20062009
dword_75600:    dc.l $20062006, $20092009, $20092031, $20092009, $20092023
                                        ; DATA XREF: ROM:0000B630↑o
                dc.l $20242009, $20092025, $2026202F, $20092027, $20282030
                dc.l $20092009, $2009300B, $200A2009, $20092009, $200A2009
                dc.l $20062009, $200A2006, $20092006, $200A2009
                dcb.l 4,$20092009
                dc.l $20062009, $20062000, $20092006, $20092009, $20062001
                dc.l $20062009, $20062006, $28242009, $2009282F, $28262006
                dc.l $20092830, $20572006, $20012000, $20062823, $20012006
                dc.l $20062825, $20062006, $20092827, $20062009, $2009200A
                dc.l $20092009, $2001200A, $20092006, $2001200A, $20062006
                dc.l $2001200A, $20092006, $20012000, $200B200A, $20012000
                dcb.l 5,$20002000
                dc.l $20002001, $200B2010, $20112000, $20102012, $20122000
                dc.l $20102012, $20122000, $38113011, $20132000, $200B2001
                dc.l $20013814, $201B201C, $20103815, $201B201C, $2010201D
                dc.l $201E201C, $20102006, $201A281A, $2006200B, $301A381A
                dc.l $20062010, $2010200B, $200B2010, $30122810, $20222009
                dc.l $20292031, $20062006, $20012032, $20332001, $200B2034
                dc.l $20352822, $28103814, $20322009, $20062009, $200A2006
                dc.l $20012006, $200A2000, $200B2001, $200A2033, $2000200B
                dc.l $200A2006, $20062006, $2009200B, $200B2006, $20062000
                dcb.l 2,$2006200B
                dcb.l 2,$20062006
                dc.l $20092058, $28292006, $28242823, $2006282F, $28262825
                dc.l $20092830, $20572827
                dcb.l 2,$20062006
                dc.l $20092009, $20092022, $28222009, $20093022, $38222006
                dc.l $20092006, $2006200A, $20062009, $2006200A, $20092009
                dc.l $2006200A, $20062009, $2006200A, $20002000, $20082001
                dc.l $20002000, $20002006, $20012000, $20002006, $20062001
                dc.l $20002008, $20082008, $20073011, $20002000, $20003810
                dc.l $20002000, $20003810, $20002000, $20003010
                dcb.l 2,$20002000
                dc.l $20003810, $38102000, $20003010, $38112000, $20003810
                dc.l $30112000, $20003811
                dc.b $38
                dc.l $10200020
                dc.b $14, $20, $15
                dc.b $38 ; 8
                dc.b $12, $20, 0
                dc.l $20002014, $38122000, $20002000, $38112000, $20002000
                dc.l $30103812, $201B201C, $2014281D, $201E201C, $38143811
                dc.l $38102811, $20113811, $3812201F, $30122010, $30122810
                dc.l $30222014, $28112011, $28113814, $202A201F, $3012201F
                dc.l $3811201F, $202B2036, $28102810, $20342810, $28102810
                dc.l $3814281D, $20372837, $28103010, $30373837, $38112035
                dc.l $30142810, $30112000, $38102810, $30113014, $28103811
                dc.l $38113011, $38113811, $201F3814, $201C200B, $200B3810
                dc.l $201C3810, $28333810, $201C2814, $28353810, $201C2833
                dc.l $28322058, $28292006, $20062832, $20062006, $20062834
                dc.l $200B2006, $200B3010, $200B201A, $281A204E, $284E2006
                dc.l $2006304E, $384E2006
                dcb.l 2,$20062006
                dc.l $20012006, $20062001, $2001200A, $20082008, $2008200A
                dc.l $20082008, $2008200A, $20082008, $20082001, $20012006
                dc.l $20092008
                dcb.l 5,$20082008
                dc.l $20082006, $20012006, $20092000, $20002000, $20002007
                dc.l $20002000, $20002007, $20072000, $20002001, $20012000
                dcb.l 4,$20002000
                dc.l $20002010, $20002000, $20003812
                dcb.l 2,$20002000
                dc.l $20003810, $38113811, $202B2015, $282C3010, $202A282D
                dc.l $28133010, $3811201F, $3012281D, $38103011, $38102071
                dc.l $38113810, $30102072, $282A3810, $3011281D, $30113811
                dc.l $38102000
                dcb.l 2,$20002000
                dc.l $20002001, $300B2000, $20002001, $20062000, $20002001
                dc.l $20062000, $20002000, $30102000, $20002000, $3010300B
                dc.l $20002000, $20012006, $20012000, $20013010, $30103811
                dc.l $30103010, $38103010, $3011300B, $38103810, $38102006
                dc.l $300B3810, $30102814, $38102814, $202A202C, $2815282B
                dc.l $38112013, $202D282A, $38103010, $30103811, $3010201F
                dc.l $3012281D, $2813201F, $3012281D, $20383811, $201F3012
                dc.l $3038201F, $3012201D, $30122814, $20142015, $20122838
                dc.l $20002014, $20123838, $20003812, $281F281D, $3811281F
                dc.l $30112012, $38142835, $28342012, $38153814, $20003011
                dc.l $202B2015, $282C3010, $202A282D, $28133010, $3010304A
                dc.l $384A2014, $30103010, $30142037, $28373810, $30153037
                dc.l $3837281D, $3811200B, $20062001, $20013814, $200B2001
                dc.l $20013810, $201C3810, $38103810, $201C3810, $28142001
                dc.l $20012006, $20062001, $20012006, $200B2814, $3014200B
                dc.l $200B3014, $30103010, $30102001, $20012001, $20062001
                dc.l $20012001, $20092001, $20012001, $20062001, $20012001
                dc.l $20062000
                dcb.l 3,$20002000
                dc.l $282C2000, $20002000, $28132000, $20002000, $206E2000
                dc.l $20003010, $38102071, $2015282C, $20712072, $282D2813
                dc.l $20723811, $201F3012, $281D2014, $3811201F, $3012202B
                dc.l $2015282C, $2071202A, $282D2813, $20723811, $201F3012
                dc.l $281D2872, $2013202D, $282A3811, $201F3811, $201F3810
                dc.l $28143810, $28142871, $202C2815, $282B281D, $38103811
                dc.l $201F202B, $2015282C, $3810202A, $282D2813, $30103811
                dc.l $201F3012, $281D3012, $282A3811, $38103810, $30113810
                dc.l $38113811, $38103010, $201F2813, $38113011, $38112008
                dc.l $20072000, $20012008, $20072000, $20012008, $20072000
                dc.l $20012008, $20072000, $20002006, $20062001, $30102006
                dc.l $20062006, $20012001, $20062009, $20062001, $20012006
                dc.l $20063010, $38103010, $30113010, $30103010, $38112001
                dc.l $20012814, $28142009, $20062006, $300B201F, $30123811
                dc.l $30113811, $201B2014, $20152000, $201B2000, $30102000
                dc.l $201E2000, $20142013, $204A284A, $20143812, $304A384A
                dc.l $20003812, $38123814, $20003010, $38113010, $20003010
                dc.l $201C281D, $38112014, $201C3836, $30362000, $201C2836
                dc.l $20362000, $201C2012, $202C281D, $202C2815, $282B281D
                dc.l $2013202D, $282A3810, $2814202A, $201F2815, $282B3811
                dc.l $201F3811, $38102814, $30143011, $38113014, $281D3012
                dc.l $281D3010, $38113012, $281D201F, $282B3811, $38103010
                dc.l $30103011, $38103810, $20123810, $30113810, $2012281F
                dc.l $30113811, $3011200B, $20002001, $20063814, $20002001
                dc.l $20093815, $38142001, $20062013, $201D2001, $20092000
                dc.l $20002000, $30102000, $20002000, $281B2000, $20002000
                dc.l $281B2000, $20002000, $281E3810, $3811201F, $30123811
                dc.l $38113810, $281B3810, $38113011, $281B3811, $28152814
                dc.l $281E3811, $3811201F, $30123810, $3811201F, $30122000
                dc.l $281B3811, $38102000, $281B2815, $38112872, $2013202D
                dc.l $282A3012, $3811201F, $30123811, $38113012, $3012202B
                dc.l $2015282C, $20713810, $3811201F, $30123811, $201F3012
                dc.l $201D2091, $201F3012, $2814201D, $28142092, $20003012
                dc.l $28152814, $281B3012, $28142000, $281B2000, $20002000
                dc.l $281E2000, $20002000, $281B2000
                dcb.l 2,$20002000
                dc.l $20002001, $20062000, $20002001, $20062000, $20002001
                dc.l $20062006, $20012000, $20002006, $20012001, $20012009
                dc.l $20092006, $20062006, $20062009, $20062000, $20002001
                dc.l $20012001, $20002000, $20002006, $20012001, $20002009
                dc.l $20062006, $20012006, $20062009, $20092001, $20012006
                dc.l $20062000, $20002001, $20012001, $20002000, $2000300B
                dc.l $201B2000, $20142006, $201C2000, $201C2006, $300B2000
                dc.l $201C2001, $2006300B, $201C3010, $30103811, $38143010
                dc.l $30103010, $28143010, $30103014, $30153010, $3014281D
                dc.l $38112000, $201C3811, $20133014, $38113811, $201F3811
                dc.l $38113810, $38113811, $30113811, $2815202D, $282A3810
                dc.l $38113012, $201B2810, $28103011, $201B2810, $2810201B
                dc.l $201E2810, $2814201F, $3012281F, $282A3811, $30112013
                dc.l $201D2014, $20153812, $38122000, $201C3812, $281D201C
                dc.l $201B2014, $2015201C, $201B2000, $3010201C, $201E2000
                dc.l $201C201C, $201B2000, $201C3812, $38123810, $200B3812
                dc.l $281D3810, $201B3812, $281D3810, $201B3010, $38113010
                dc.l $201E2001, $20002000, $2000200B
                dcb.l 7,$20002000
                dc.l $38112000, $20002000, $281C2000, $20002000, $281C2000
                dc.l $20002000, $281C2815, $28142000, $281E2015, $30112000
                dc.l $281E3812, $30103810
dword_76000:    dc.l $20733810, $38113811, $38102000, $281E2015, $30112000
                                        ; DATA XREF: ROM:0000F300↑o
                dc.l $20153011, $30103811, $28153010, $30103810, $2814281C
                dc.l $3810202A, $282D2813, $30123811, $201F3012, $281D3811
                dc.l $3811201F, $30123010, $281B3812, $281F3012, $38102000
                dc.l $20003012, $201D3814, $20003812, $281F2892, $2000201D
                dc.l $28142000
                dcb.l 2,$20002000
                dc.l $281E2000
                dcb.l 5,$20002000
                dc.l $20002001, $20012001, $20062001, $20062006, $20062001
                dc.l $20012001, $20012000, $20002000, $20002009, $20062006
                dc.l $20092006
                dcb.l 2,$20012001
                dcb.l 3,$20002000
                dc.l $20002009, $20062006, $20062001, $20012001, $20062000
                dcb.l 3,$20002000
                dc.l $20002006, $20012001, $20002006, $20062001, $20012001
                dc.l $20092006, $20062001, $20062009, $20062001, $20092006
                dc.l $201C2006, $20062006, $30102006, $20092006, $30102009
                dc.l $20062006, $200A3014, $30153012, $38113810, $30123012
                dcb.l 2,$38103810
                dc.l $38143810, $38153810, $38102815, $201C2000, $201C201B
                dc.l $201C2000, $201C201B, $201C2000, $201C201E, $201C2000
                dc.l $201C201B, $201B2814, $20002000, $201B2000, $20002000
                dc.l $201E2000, $20002000, $201B2000, $20002000, $201C3010
                dc.l $38112000, $201C3810, $30102000, $201C3010, $30102000
                dc.l $201C3010, $38113010, $201B2000, $201C3011, $201E2000
                dc.l $201C3811, $201B2000, $20003010, $20002000, $20003810
                dc.l $30103011, $201B3010, $30103811, $201B2000, $20002000
                dc.l $201B2000, $20002000, $20002012, $38142000, $20002012
                dc.l $38153814, $20003813, $28112011, $20002000, $28142000
                dc.l $2000201C, $201B2000, $2000201C, $201B2000, $2000201C
                dc.l $201E2000
                dc.b $20, 0, $20
byte_76223:     dc.b $1C                ; DATA XREF: ROM:000095F8↑o
                dc.l $201B2000
                dcb.l 2,$20002000
                dc.l $281C2000, $20002000, $281C2000, $20002000, $281C2000
                dc.l $20002000, $20003010, $38113811, $30113810, $30103810
                dc.l $28143010, $38112000
                dcb.l 3,$20002000
                dc.l $2000281C, $30102000, $2000281C, $38102000
                dcb.l 3,$20002000
                dc.l $20003811, $281B281F, $30113010, $281E281F, $30112000
                dcb.l 3,$20002000
                dc.l $20003812, $30122000, $20003873, $30102000
                dcb.l 4,$20002000
                dc.l $20002001, $20012006, $20062000, $20012001, $20012000
                dc.l $20002000, $20012000, $20002000, $20002009, $20062009
                dc.l $200A2006, $20062006, $200A2001, $20012001, $200A2000
                dc.l $20002000, $200A3810, $281D281D, $2811300B, $30123812
                dc.l $281F2001, $300B3012
                dc.b $20, $2A
unk_76322:      dc.b $20                ; DATA XREF: ROM:00001808↑o
                dc.b 1
                dc.l $20012001, $3811382A, $28102000, $201C282A, $38103814
                dc.l $201C201F, $30123810, $201C3012, $38113012, $201C2000
                dc.l $201B2000, $20002000, $201E2000, $20002000, $201B2000
                dcb.l 3,$20002000
                dc.l $201C3810, $30102000, $201C3010, $30102000, $201C2000
                dcb.l 2,$20002000
                dc.l $20003011, $20002000, $20003811
                dcb.l 6,$20002000
                dc.l $201B2000, $20002000, $201B3814, $20002000, $20003815
                dc.l $38142000, $20002811, $20112000
                dcb.l 5,$20002000
                dc.l $20003814
                dcb.l 2,$20002000
                dc.l $20003810, $30102000, $20003010, $30102000, $20003010
                dc.l $30102000, $20002014, $38103011, $20002000, $20003811
                dc.l $38142000, $20003811, $30102000, $20003010, $30112000
                dcb.l 2,$20002000
                dc.l $30102000
                dcb.l 5,$20002000
                dc.l $20003010, $38112000, $20003811, $30112000, $20002014
                dc.l $20152000, $20002000, $20142000
                dc.b $20, 0
