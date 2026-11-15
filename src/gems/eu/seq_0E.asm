; ---------------------------------------------------------------------------
; GEMS song $0E: 5 channels
; ---------------------------------------------------------------------------

GEMS_Seq0E_Ch0:
                gems_delay_eu 0,1
                dc.b    $72,$03,$00,$72,$00,$7D,$6A,$7F,$6D,$61,$12,$72,$05,$00
                gems_dur_eu 6,1
                gems_delay_eu 6,1
                dc.b    $4F,$4E,$4C,$48,$4C,$4E,$4F,$4E,$4C,$48,$4C,$4E,$4F,$4E,$4C,$48
                dc.b    $4C,$4E,$4F,$4E,$4C,$48,$4C,$4E,$4F
                gems_delay_eu 0,1
                dc.b    $72,$02,$00,$60

GEMS_Seq0E_Ch1:
                gems_delay_eu 0,1
                dc.b    $6A,$7F,$6D,$61,$17,$72,$05,$00
                gems_dur_eu 150,2
                gems_delay_eu 150,2
                dc.b    $24,$60

GEMS_Seq0E_Ch2:
                gems_delay_eu 0,1
                dc.b    $6A,$7F,$6D,$61,$2B,$72,$05,$00
                gems_dur_eu 6,1
                gems_delay_eu 6,1
                dc.b    $4F,$4E,$4C,$48,$4C,$4E,$4F,$4E,$4C,$48,$4C,$4E,$4F,$4E,$4C,$48
                dc.b    $4C,$4E,$4F,$4E,$4C,$48,$4C,$4E,$4F,$60

GEMS_Seq0E_Ch3:
                gems_delay_eu 0,1
                dc.b    $6A,$7F,$6D,$61,$4F,$72,$05,$00
                gems_dur_eu 150,2
                gems_delay_eu 150,2
                dc.b    $30,$60

GEMS_Seq0E_Ch4:
                gems_delay_eu 0,1
                dc.b    $6A,$7F,$6D,$61,$32,$72,$05,$00
                gems_dur_eu 150,2
                gems_delay_eu 150,2
                dc.b    $18,$60
