; ---------------------------------------------------------------------------
; GEMS song $12: 4 channels
; ---------------------------------------------------------------------------

GEMS_Seq12_Ch0:
                gems_delay_eu 0,1
                dc.b    $72,$03,$00,$6A,$7F,$72,$00,$7C,$72,$00,$79,$72,$00,$75,$72,$00
                dc.b    $4E,$72,$00,$4D,$72,$00,$25,$6D,$61,$12
                gems_delay_eu 29,1
                dc.b    $72,$05,$00
                gems_delay_eu 0,1
                dc.b    $67,$00
                gems_dur_eu 3,1
                gems_delay_eu 3,1
                dc.b    $43,$48,$4C,$4F
                gems_dur_eu 5,1
                gems_delay_eu 5,1
                dc.b    $54
                gems_delay_eu 0,1
                dc.b    $67,$00,$72,$02,$00,$60

GEMS_Seq12_Ch1:
                gems_delay_eu 0,1
                dc.b    $6A,$7F,$6D,$61,$30,$72,$05,$00
                gems_dur_eu 2,1
                dc.b    $4B,$48
                gems_delay_eu 3,1
                dc.b    $44
                gems_dur_eu 3,1
                gems_delay_eu 0,1
                dc.b    $4B,$48
                gems_delay_eu 4,1
                dc.b    $44
                gems_delay_eu 0,1
                dc.b    $4B,$48
                gems_delay_eu 4,1
                dc.b    $44
                gems_dur_eu 35,1
                gems_delay_eu 0,1
                dc.b    $4C,$48
                gems_delay_eu 35,1
                dc.b    $43,$60

GEMS_Seq12_Ch2:
                gems_delay_eu 0,1
                dc.b    $6A,$7F,$6D,$61,$14,$72,$05,$00
                gems_dur_eu 46,1
                gems_delay_eu 46,1
                dc.b    $24,$60

GEMS_Seq12_Ch3:
                gems_delay_eu 0,1
                dc.b    $6A,$7F,$6D,$61,$7F,$72,$05,$00
                gems_dur_eu 2,1
                gems_delay_eu 2,1
                dc.b    $3F
                gems_dur_eu 3,1
                gems_delay_eu 3,1
                dc.b    $3C,$3F,$44,$4F,$4C,$48,$43,$40,$43,$48,$4C,$4F
                gems_dur_eu 5,1
                gems_delay_eu 5,1
                dc.b    $54,$60
