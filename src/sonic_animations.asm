; ---------------------------------------------------------------------------
; The player's animations: a table of script pointers, then the scripts. A script
; word with bits $C000 set ($2000 clear) is followed by a long pointer, whose top
; nibble is a mode (masked off with $0FFFFFFF by AnimObj_DecodeCurrentAnimFrame)
; ---------------------------------------------------------------------------
rom_level_data_anim_ptr_array_player:
unk_700 equ *+2
                dc.l    anim_player_spinning
dword_704 equ *+2
                dc.l    byte_7F9+$1
                dc.l    off_804
                dc.l    dword_808+$6
                dc.l    dword_808+$2A
dword_714 equ *+2
                dc.l    dword_808+$34
                dc.l    dword_808+$38
unk_71C equ *+2
                dc.l    dword_808+$3C
dword_720 equ *+2
                dc.l    dword_808+$46
                dc.l    dword_808+$54
                dc.l    dword_808+$62
                dc.l    dword_808+$6C
                dc.l    dword_808+$7A
                dc.l    dword_808+$82
                dc.l    dword_808+$88
                dc.l    dword_808+$9A
unk_740 equ *+2
                dc.l    dword_808+$AC
dword_744 equ *+2
                dc.l    dword_8C4+$8
                dc.l    dword_8C4+$10
                dc.l    dword_8E4+$8
                dc.l    dword_8E4+$24
                dc.l    dword_8E4+$32
                dc.l    dword_8E4+$48
                dc.l    dword_8E4+$54
                dc.l    dword_8E4+$58
                dc.l    dword_8E4+$5C
                dc.l    dword_8E4+$60
                dc.l    dword_8E4+$64
                dc.l    dword_8E4+$68
                dc.l    dword_8E4+$6C
                dc.l    dword_8E4+$70
                dc.l    dword_8E4+$74
                dc.l    dword_8E4+$78
                dc.l    dword_8E4+$7C
                dc.l    dword_8E4+$80
off_78A:
                dc.l    dword_968
                dc.l    dword_968+$4
dword_794 equ *+2
                dc.l    dword_968+$10
                dc.l    dword_968+$16
                dc.l    dword_968+$2C
                dc.l    dword_968+$36
                dc.l    dword_968+$40
                dc.l    dword_968+$4A
                dc.l    dword_968+$56
                dc.l    dword_968+$5E
                dc.l    dword_968+$66
                dc.l    dword_968+$72
                dc.l    dword_968+$70
                dc.l    dword_968+$76
                dc.l    dword_A08+$1E
                dc.l    dword_A08+$66
                dc.l    dword_A08+$56
                dc.l    dword_A08+$70
                dc.l    dword_A08+$84
unk_7D8 equ *+2
                dc.l    dword_AE4+$6A
dword_7DC equ *+2
                dc.l    dword_AE4+$34
                dc.l    dword_D74+$44
                dc.l    dword_D74+$6E
anim_player_spinning:
                dc.b    $8E,$40,$94,$0A,$00,$08,$00,$04,$00,$05,$00,$06,$00,$07,$C3,$00
unk_7F8 equ *+2
byte_7F9 equ *+3
                dc.l    anim_player_spinning+$4
                dc.b    $00,$00,$00,$01,$C3,$00
off_800:
                dc.b    $00,$00,$07,$FA
off_804:
                dc.b    $00,$02,$00,$03
dword_808:
                dc.b    $C3,$00
                dc.l    off_804
                dc.b    $94,$64,$00,$0D,$87,$0B,$00,$0B,$87,$0B,$00,$0C,$87,$23,$00,$0D
                dc.b    $87,$08,$9F,$20,$FF,$FD,$87,$02,$9F,$20,$00,$03,$87,$02,$C3,$00
                dc.l    dword_808+$18
                dc.b    $00,$0E,$00,$0F,$C3,$00
                dc.l    dword_808+$2A
                dc.b    $00,$34,$81,$00,$00,$18,$81,$00,$00,$25,$00,$26,$C3,$00
                dc.l    dword_808+$3C
                dc.b    $00,$14,$00,$15,$00,$16,$00,$17,$C3,$00
                dc.l    dword_808+$4A
                dc.b    $00,$17,$00,$16,$00,$15,$00,$14,$C3,$00
                dc.l    dword_808+$34
                dc.b    $91,$7D,$00,$13,$C3,$00
                dc.l    anim_player_spinning
                dc.b    $00,$10,$00,$11,$00,$12,$8E,$40,$C3,$00
                dc.l    dword_808+$34
                dc.b    $00,$33,$C3,$00
                dc.l    anim_player_spinning
                dc.b    $00,$09,$00,$0A,$81,$00,$00,$27,$00,$28,$00,$29,$00,$2A,$00,$2B
                dc.b    $00,$2C,$C3,$00
                dc.l    dword_808+$88
                dc.b    $00,$2D,$00,$2E,$00,$2F,$00,$30,$00,$31,$00,$32,$C3,$00
                dc.l    dword_808+$9A
                dc.b    $00,$10,$CC,$00
                dc.l    unk_C0B2C
                dc.b    $00,$00,$00,$00,$91
byte_8C1:
                dc.b    $73,$00,$35
dword_8C4:
                dc.b    $00,$36,$C3,$00
                dc.l    dword_808+$AE
                dc.b    $00,$37,$C3,$00
                dc.l    dword_808+$34
                dc.b    $8F,$42,$00,$0E,$8F,$43,$00,$0E,$D0,$00
unk_8E0 equ *+2
byte_8E1 equ *+3
                dc.l    sub_D617A
                dc.b    $00,$38
dword_8E4:
                dc.b    $00,$39,$00,$3A,$00,$3B,$80,$00,$91,$76,$00,$3C,$00,$3D,$00,$3E
                dc.b    $00,$3F,$00,$40,$00,$41,$00,$42,$00,$43,$00,$44,$00,$45,$00,$46
                dc.b    $8E,$40,$81,$00,$40,$19,$40,$1A,$40,$1B,$40,$1C,$C3,$00
                dc.l    dword_8E4+$24
                dc.b    $00,$1D,$00,$1E,$00,$1F,$00,$20,$00,$21,$00,$22,$00,$23,$00,$24
                dc.b    $C3,$00
                dc.l    dword_8E4+$32
                dc.b    $00,$47,$8F,$43,$00,$01,$C3,$00
                dc.l    dword_808+$34
                dc.b    $3F,$FF,$81,$00,$00,$56,$81,$00,$00,$57,$81,$00,$00,$58,$81,$00
                dc.b    $00,$59,$81,$00,$00,$5A,$81,$00,$00,$5B,$81,$00,$3F,$FF,$81,$00
                dc.b    $00,$5C,$81,$00,$00,$5D,$81,$00,$00,$5E,$81,$00,$00,$5F,$81,$00
dword_968:
                dc.b    $00,$60,$81,$00,$00,$61,$00,$62,$00,$63,$C3,$00
                dc.l    dword_8E4+$5C
                dc.b    $8E,$41,$00,$65,$81,$00,$00,$65,$8E,$41,$00,$66,$00,$67,$00,$64
                dc.b    $8F,$41,$00,$01,$87,$08,$C3,$00
                dc.l    dword_968+$16
                dc.b    $00,$6F,$00,$70,$C3,$00
                dc.l    dword_968+$2C
                dc.b    $00,$54,$00,$55,$C3,$00
                dc.l    dword_968+$36
                dc.b    $00,$48,$87,$04,$C3,$00
                dc.l    anim_player_spinning
                dc.b    $00,$4A,$00,$49,$00,$4A,$C3,$00
                dc.l    anim_player_spinning
                dc.b    $00,$51,$00,$52,$00,$53,$81,$00,$00,$68,$C3,$00
                dc.l    anim_player_spinning
                dc.b    $94,$32,$00,$68,$94,$0A,$3F,$FF,$81,$00,$00,$68,$00,$69,$81,$00
                dc.b    $94,$64,$00,$08,$9F,$21,$00,$08,$00,$74,$00,$75,$00,$76,$00,$77
                dc.b    $9F,$21,$00,$0C,$CC,$01
                dc.l    unk_C0DD8
                dc.b    $FF,$E8,$FF,$CD,$00,$78,$81,$00
unk_A00:
                dc.b    $94,$64,$00,$71,$81,$00
word_A06:
                dc.b    $94,$64
dword_A08:
                dc.b    $00,$71,$87,$0A,$00,$72,$CC,$00
                dc.l    dword_C0CFC+$4
                dc.b    $00,$08,$FF,$F8,$87,$3A,$00,$71,$87,$08,$80,$00,$94,$65,$00,$73
                dc.b    $80,$00,$94,$64,$00,$08,$9F,$21,$00,$08,$00,$74,$00,$75,$00,$76
                dc.b    $00,$77,$9F,$21,$00,$0C,$CC,$01
                dc.l    unk_C0DE4
                dc.b    $FF,$E8,$FF,$CD,$00,$78,$87,$32,$CC,$01
                dc.l    unk_C0DE4+$C
                dc.b    $00,$02,$FF,$ED,$87,$14,$8E,$41,$87,$0A,$9F,$21,$FF,$F4,$00,$77
                dc.b    $00,$76,$00,$75,$00,$74,$9F,$21,$FF,$F8,$94,$0A,$00,$08,$81,$00
                dc.b    $94,$64,$9F,$21,$00,$08,$00,$77,$81,$00,$00,$34,$00,$6D,$00,$6E
                dc.b    $C4,$05
                dc.l    dword_A08+$72
                dc.b    $8E,$40,$C3,$00
                dc.l    dword_808+$34
                dc.b    $8E
byte_A8D:
                dc.b    $41,$00,$08,$9F,$21,$00,$01,$D0
off_A95:
                dc.b    $00
                dc.l    sub_E2F94
                dc.b    $C4,$11,$00,$00,$0A,$8E
dword_AA0:
                dc.b    $9F,$21,$00,$1E,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$48,$9F,$21,$00,$01,$D0,$00
                dc.l    sub_E2F94
                dc.b    $C4,$21
                dc.l    dword_AA0+$A
                dc.b    $00,$4A,$9F,$21,$00,$01,$D0,$00
                dc.l    sub_E2F94
                dc.b    $C4,$11
                dc.l    dword_AA0+$1C
                dc.b    $00,$4A,$87,$01,$00,$49,$9F,$21,$FF,$FF,$D0,$00
                dc.l    sub_E2F94
                dc.b    $C4,$04,$00,$00,$0A,$D2
dword_AE4:
                dc.b    $00,$49,$87,$04,$00,$48,$9F,$21,$FF,$FF,$D0,$00
                dc.l    sub_E2F94
                dc.b    $C4,$03
                dc.l    dword_AE4+$4
                dc.b    $00,$48,$87,$06,$00,$49,$87,$07,$00,$4A,$8F,$41,$00,$01,$87,$3B
                dc.b    $00,$4B,$87,$27,$00,$4A,$87,$13,$C3,$00
                dc.l    dword_AE4+$26
                dc.b    $9F,$25,$03,$04,$9F,$26,$07,$30,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4E,$87,$06,$9F,$25,$03,$18,$9F,$26,$07,$31,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$50,$87,$0C,$9F,$25,$03,$04,$9F,$26,$07,$31,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$4C,$87,$06,$9F,$25,$02,$FD,$9F,$26,$07,$35,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$4E,$87,$06,$9F,$25,$02,$E9,$9F,$26,$07,$31,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$50,$87,$12,$9F,$25,$02,$FD,$9F,$26,$07,$30,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4C,$87,$06,$9F,$25,$03,$04,$9F,$26,$07,$30,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4E,$87,$06,$9F,$25,$03,$14,$9F,$26,$07,$33,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4F,$87,$09,$9F,$25,$03,$1E,$9F,$26,$07,$31,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$50
byte_BB8:
                dc.b    $87
byte_BB9:
                dc.b    $0C,$9F,$25
dword_BBC:
                dc.b    $03,$0A,$D0,$00
                dc.l    sub_E2F94
dword_BC4:
                dc.b    $40,$4C,$87,$06,$9F,$25,$03,$03,$9F,$26,$07,$35,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$4E,$87,$05,$9F,$25,$02,$FD,$9F,$26,$07,$35,$D0,$00
off_BE4:
                dc.l    sub_E2F94
dword_BE8:
                dc.b    $40,$4E,$87,$05,$9F,$25,$02,$EC,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$4F,$87,$07,$A6,$42,$00,$00,$00,$00
unk_C00:
                dc.b    $0C,$3A,$9F,$25
dword_C04:
                dc.b    $02,$E2,$9F,$26,$07,$31,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$50,$87,$09,$9F,$25,$02,$F6,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4C,$87,$03,$9F,$25,$02,$FE,$9F,$26,$07,$35,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4E,$87,$03,$C3,$00
                dc.l    dword_AE4+$A0
                dc.b    $9F,$25,$02,$D9,$9F,$26,$07,$30,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$50,$87,$0C,$9F,$25,$02,$ED,$9F,$26,$07,$30,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4C,$87,$07,$9F,$25,$02,$F8,$9F,$26,$07,$31,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4D,$87,$05,$9F,$25,$02,$FE,$9F,$26,$07,$35,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4E,$87,$03,$9F,$25,$03,$04,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4E,$87,$03,$9F,$25,$03,$14,$9F,$26,$07,$33,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4F,$87,$05,$9F,$25,$03,$27,$9F,$26,$07,$2F,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$50,$87,$09,$A6,$42,$00,$00,$00,$00,$0C,$E6,$9F,$25,$03,$13
                dc.b    $9F,$26,$07,$2D,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$4C,$87,$03,$9F,$25,$03,$09,$9F,$26,$07,$31,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$4D,$87,$05,$C3,$00
                dc.l    dword_BC4+$4
                dc.b    $9F,$25,$03,$30,$9F,$26,$07,$2B,$D0,$00
                dc.l    sub_E2F94
dword_CF4:
                dc.b    $00,$50,$87,$09,$9F,$25,$03,$1B,$9F,$26,$07,$2A,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$4C,$87,$03,$9F,$25,$03,$13,$9F,$26,$07,$2D,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$4C,$87,$09,$9F,$25,$03,$09,$9F,$26,$07,$31,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$4D,$87,$05,$9F,$25,$03,$03,$9F,$26,$07,$35,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$4E,$87,$03,$9F,$25,$02,$FD,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$4E,$87,$03,$9F,$25,$02,$EC,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$4F,$87,$05,$9F,$25,$02,$D9,$9F,$26,$07,$30,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$50,$87,$09,$A6,$42,$00,$00,$00,$00
dword_D74:
                dc.b    $0D,$7C,$C3,$00
                dc.l    dword_C04+$48
                dc.b    $9F,$25,$02,$D1,$9F,$26,$07,$2B,$D0,$00
                dc.l    sub_E2F94
                dc.b    $40,$50,$87,$09,$9F,$25,$02,$E5,$9F,$26,$07,$2A,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4C,$87,$03,$9F,$25,$02,$EE,$9F,$26,$07,$2D,$D0,$00
                dc.l    sub_E2F94
                dc.b    $00,$4C,$87,$09,$C3,$00
                dc.l    dword_C04+$5A
                dc.b    $00,$4A,$87,$02,$00,$48,$87,$03,$00,$49,$87,$03,$00,$4A,$87,$04
                dc.b    $00,$49,$87,$03,$00,$4A,$87,$50,$00,$4B,$87,$0A,$00,$4A,$87,$2D
                dc.b    $00,$4B,$87,$32,$C3,$00
                dc.l    dword_D74+$58
                dc.b    $00,$6A,$00,$6B,$00,$6C,$40,$6C,$40,$6B,$40,$6A,$C3,$00
                dc.l    dword_D74+$6E
