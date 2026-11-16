                dc.b    $01,$00,$00,$00
off_4:
                dc.b    $00,$00,$02,$00
off_8:
                dc.l    Error_BusError
off_C:
                dc.l    Error_AddressError
off_10:
                dc.l    Error_IllegalInstruction
off_14:
                dc.l    Error_ZeroDivide
off_18:
                dc.l    Error_CHKException
off_1C:
                dc.l    Error_TRAPVException
off_20:
                dc.l    Error_PivilegeViolation
off_24:
                dc.l    Error_TraceException
off_28:
                dc.l    LINE1010Emulator
off_2C:
                dc.l    LINE1111Emulator
off_30:
                dc.l    Error
off_34:
                dc.l    Error
off_38:
                dc.l    ReservedException1
off_3C:
                dc.l    ReservedException2
off_40:
                dc.l    Error
off_44:
                dc.l    Error
off_48:
                dc.l    Error
off_4C:
                dc.l    Error
off_50:
                dc.l    Error
off_54:
                dc.l    Error
off_58:
                dc.l    Error
off_5C:
                dc.l    Error
off_60:
                dc.l    IRQ_SpuriousException
off_64:
                dc.l    IRQ1
off_68:
                dc.l    IRQ2
off_6C:
                dc.l    IRQ3
off_70:
                dc.l    IRQ_HBlank
off_74:
                dc.l    IRQ5
off_78:
                dc.l    IRQ_VBlank
off_7C:
                dc.l    IRQ7
off_80:
                dc.l    Trap
off_84:
                dc.l    Trap
off_88:
                dc.l    Trap
off_8C:
                dc.l    Trap
off_90:
                dc.l    Trap
off_94:
                dc.l    Trap
off_98:
                dc.l    Trap
off_9C:
                dc.l    Trap
off_A0:
                dc.l    Trap
off_A4:
                dc.l    Trap
off_A8:
                dc.l    Trap
off_AC:
                dc.l    Trap
off_B0:
                dc.l    Trap
off_B4:
                dc.l    Trap
off_B8:
                dc.l    Trap
off_BC:
                dc.l    Trap
off_C0:
                dc.l    Error
off_C4:
                dc.l    Error
off_C8:
                dc.l    Error
off_CC:
                dc.l    Error
off_D0:
                dc.l    Error
off_D4:
                dc.l    Error
off_D8:
                dc.l    Error
off_DC:
                dc.l    Error
off_E0:
                dc.l    Error
off_E4:
                dc.l    Error
off_E8:
                dc.l    Error
off_EC:
                dc.l    Error
off_F0:
                dc.l    Error
                dc.l    Error
off_F8:
                dc.l    Error
dword_FC:
                dc.b    $FC,$37,$00,$00
asc_100:
                dc.b    $53,$45,$47,$41,$20,$4D,$45,$47,$41,$20,$44,$52,$49,$56,$45,$20
asc_110:
                dc.b    $28,$43,$29,$53,$45,$47,$41,$20,$31,$39,$39,$33,$2E,$53,$45,$50
asc_120:
                dc.b    $53,$6F,$6E,$69,$63,$20,$53,$70,$69,$6E,$62,$61,$6C,$6C,$20,$20
                dc.b    $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
                dc.b    $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
asc_150:
                dc.b    $53,$6F,$6E,$69,$63,$20,$53,$70,$69,$6E,$62,$61,$6C,$6C,$20,$20
                dc.b    $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
                dc.b    $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
asc_180:
                dc.b    $47,$4D,$20,$4D,$4B,$2D,$31,$35,$33,$37,$20,$2D,$30,$30,$79,$5E
asc_190:
                dc.b    $4A,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
                dc.b    $00,$00,$00,$00
dword_1A4:
                dc.b    $00,$0F,$FF,$FF
dword_1A8:
                dc.b    $00,$FF,$00,$00,$00,$FF,$FF,$FF
dword_1B0:
                dc.b    $20,$20,$20,$20
dword_1B4:
                dc.b    $20,$20,$20,$20
dword_1B8:
                dc.b    $20,$20,$20,$20
asc_1BC:
                dc.b    $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
                dc.b    $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
                dc.b    $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
                dc.b    $20,$20,$20,$20
rom_country_code:
                dc.b    $45,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
                dc.b    $4A,$B9,$00,$A1,$00,$08,$66,$06
loc_208:
                dc.b    $4A,$79,$00,$A1,$00,$0C,$66,$7C
loc_210:
                dc.b    $4B,$FA,$00,$7C
