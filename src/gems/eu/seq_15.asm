; ---------------------------------------------------------------------------
; GEMS song $15: 6 channels
; ---------------------------------------------------------------------------

GEMS_Seq15_Ch0:
                gems_delay_eu 0,1
                dc.b    $72,$03,$00,$72,$00,$25,$72,$00,$29,$72,$00,$2A,$72,$00,$35,$72
                dc.b    $00,$38,$72,$00,$4C,$72,$00,$4E,$72,$00,$54,$72,$00,$5B,$72,$00
                dc.b    $6A,$72,$00,$75,$72,$00,$79,$6A,$7F,$6D,$72,$05,$00,$61,$28
                gems_dur_eu 12,1
                gems_delay_eu 12,1
                dc.b    $28
                gems_dur_eu 1,1
                gems_delay_eu 4,1
                dc.b    $28,$28,$28
                gems_dur_eu 12,1
                gems_delay_eu 12,1
                dc.b    $2D
                gems_dur_eu 1,1
                gems_delay_eu 4,1
                dc.b    $2D,$2D,$2D
                gems_dur_eu 24,1
                gems_delay_eu 30,1
                dc.b    $34
                gems_delay_eu 0,1
                dc.b    $72,$00,$15,$72,$02,$00,$60

GEMS_Seq15_Ch1:
                gems_delay_eu 0,1
                dc.b    $6A,$7F,$6D,$72,$05,$00,$61,$30
                gems_dur_eu 12,1
                gems_delay_eu 12,1
                dc.b    $45
                gems_dur_eu 1,1
                gems_delay_eu 4,1
                dc.b    $45,$45,$45
                gems_dur_eu 13,1
                gems_delay_eu 12,1
                dc.b    $4A
                gems_dur_eu 1,1
                gems_delay_eu 4,1
                dc.b    $4A,$4A,$4A
                gems_dur_eu 24,1
                gems_delay_eu 24,1
                dc.b    $51,$60

GEMS_Seq15_Ch2:
                gems_delay_eu 0,1
                dc.b    $6A,$7F,$6D,$72,$05,$00,$61,$64
                gems_dur_eu 3,1
                gems_delay_eu 3,1
                dc.b    $4C,$49,$45,$49,$4C,$49,$45,$49,$4C,$49,$45,$49,$4C,$49,$45,$49
                dc.b    $4C,$49,$45,$49,$4C,$49,$45,$49,$4C,$51,$60

GEMS_Seq15_Ch3:
                gems_delay_eu 0,1
                dc.b    $6A,$7F,$6D,$72,$05,$00,$61,$29
                gems_dur_eu 3,1
                gems_delay_eu 6,1
                dc.b    $4C,$45,$4C,$45,$4C,$45,$4C,$45,$4C,$45,$4C,$45
                gems_delay_eu 3,1
                dc.b    $4C,$51,$60

GEMS_Seq15_Ch4:
                gems_delay_eu 0,1
                dc.b    $6A,$7F,$6D,$61,$17,$72,$05,$04
                gems_dur_eu 75,2
                gems_delay_eu 75,2
                dc.b    $21,$60

GEMS_Seq15_Ch5:
                gems_delay_eu 0,1
                dc.b    $6D,$61,$51
                gems_delay_eu 66,2
                dc.b    $72,$05,$07
                gems_dur_eu 3,1
                gems_delay_eu 3,1
                dc.b    $51,$55,$58,$5D,$60
