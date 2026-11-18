; ---------------------------------------------------------------------------
; The Machine: rom_level_data_BG_tileset_the_machine
; BG tileset: tile count word, then SSC-compressed tile data.
; Shared by spinball.asm, spinball_eu.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------

rom_level_data_BG_tileset_the_machine:     dc.w $C2                ; DATA XREF: ROM:000BFBF8↓o
                dc.b $C9
                dcb.b   1,0                    ; align 2
                dc.w $10F
                dc.b $12
                dc.b $C, $FF, $21
                dc.b  $F
                dc.b $32 ; 2
                dc.b  $C
                dc.b $55 ; U
                dc.b $55 ; U
                dc.b $F3
                dc.b $66 ; f
                dc.b $66 ; f
                dc.b $41 ; A
                dc.b  $F
                dc.b $52 ; R
                dc.b   9
                dc.b $77 ; w
                dc.b $77 ; w
                dc.b $88
                dc.b $88
                dc.b $E4
                dc.b $61 ; a
                dc.b  $F
                dc.b $72 ; r
                dc.b   9
                dc.b $EE
                dc.b $81
                dc.b  $F
                dc.b $92
                dc.b  $C
                dc.b   0
                dc.b   4
                dc.b $23 ; #
                dc.b $6F ; o
                dc.b $44 ; D
                dc.b   0
                dc.b   3
                dc.b $24 ; $
                dc.b $A4
                dc.b   0
                dc.b $42 ; B
                dc.b $34 ; 4
                dc.b $A8
                dc.b   0
                dc.b $57 ; W
                dc.b $32 ; 2
                dc.b $44 ; D
                dc.b $44 ; D
                dc.b $A2
                dc.b   1
                dc.b $44 ; D
                dc.b $A6
                dc.b   1
                dc.b $44 ; D
                dc.b $AA
                dc.b   1
                dc.b $51 ; Q
                dc.b $44 ; D
                dc.b $AE
                dc.b   1
                dc.b $A4
                dc.b   0
                dc.b $1F
                dc.b   0
                dc.b   4
                dc.b $C1
                dc.b   1
                dc.b   3
                dc.b $C1
                dc.b   1
                dc.b $55 ; U
                dc.b $42 ; B
                dc.b $C9
                dc.b   1
                dc.b $32 ; 2
                dc.b $C2
                dc.b   1
                dc.b $23 ; #
                dc.b $C6
                dc.b   1
                dc.b $24 ; $
                dc.b $CA
                dc.b   1
                dc.b $55 ; U
                dc.b $34 ; 4
                dc.b $CE
                dc.b   1
                dc.b $44 ; D
                dc.b $B2
                dc.b   1
                dc.b $44 ; D
                dc.b $B6
                dc.b   1
                dc.b $44 ; D
                dc.b $BA
                dc.b   1
                dc.b $40 ; @
                dc.b $EB
                dc.b  $F
                dc.b $FC
                dc.b   2
                dc.b $4D ; M
                dc.b   0
                dc.b   2
                dc.b $1F
                dc.b $13
                dc.b $1B
                dc.b $1D
                dc.b   2
                dc.b $33 ; 3
                dc.b $25 ; %
                dc.b $11
                dc.b $85
                dc.b $99
                dc.b $29 ; )
                dc.b $11
                dc.b $CC
                dc.b $2D ; -
                dc.b $11
                dc.b $25 ; %
                dc.b $12
                dc.b $15
                dc.b  $A
                dc.b $2E ; .
                dc.b $11
                dc.b   9
                dc.b $5A ; Z
                dc.b $41 ; A
                dc.b $11
                dc.b  $A
                dc.b $41 ; A
                dc.b $10
                dc.b $C0
                dc.b $96
                dc.b $49 ; I
                dc.b $11
                dc.b $A6
                dc.b $42 ; B
                dc.b $11
                dc.b $21 ; !
                dc.b $66 ; f
                dc.b $46 ; F
                dc.b $11
                dc.b $54 ; T
                dc.b $10
                dc.b $4B ; K
                dc.b $10
                dc.b $58 ; X
                dc.b $11
                dc.b $A6
                dc.b $58 ; X
                dc.b $10
                dc.b $53 ; S
                dc.b $10
                dc.b $44 ; D
                dc.b $60 ; `
                dc.b $10
                dc.b $57 ; W
                dc.b $10
                dc.b $66 ; f
                dc.b $5A ; Z
                dc.b $11
                dc.b $68 ; h
                dc.b $10
                dc.b $5F ; _
                dc.b $10
                dc.b $66 ; f
                dc.b $62 ; b
                dc.b $11
                dc.b $A5
                dc.b $66 ; f
                dc.b $66 ; f
                dc.b $11
                dc.b $66 ; f
                dc.b $39 ; 9
                dc.b $1F
                dc.b $5D ; ]
                dc.b $10
                dc.b $97
                dc.b $4D ; M
                dc.b $11
                dc.b $A7
                dc.b $42 ; B
                dc.b $51 ; Q
                dc.b $11
                dc.b $77 ; w
                dc.b $55 ; U
                dc.b $11
                dc.b $94
                dc.b $10
                dc.b $8B
                dc.b $10
                dc.b $98
                dc.b $11
                dc.b $A7
                dc.b $98
                dc.b $10
                dc.b $88
                dc.b $93
                dc.b $10
                dc.b $A0
                dc.b $10
                dc.b $97
                dc.b $10
                dc.b $77 ; w
                dc.b $9A
                dc.b $11
                dc.b $A8
                dc.b $10
                dc.b $9F
                dc.b $10
                dc.b $77 ; w
                dc.b $AA
                dc.b $A2
                dc.b $11
                dc.b $77 ; w
                dc.b $A6
                dc.b $11
                dc.b $77 ; w
                dc.b $11
                dc.b  $E
                dc.b $11
                dc.b $C9
                dc.b $11
                dc.b $22 ; "
                dc.b $10
                dc.b $CD
                dc.b $11
                dc.b $C9
                dc.b $12
                dc.b $C9
                dc.b $12
                dc.b $31 ; 1
                dc.b $1A
                dc.b $C0
                dc.b $3E ; >
                dc.b $12
                dc.b $E6
                dc.b $12
                dc.b $E5
                dc.b $11
                dc.b $20
                dc.b $51 ; Q
                dc.b $10
                dc.b $EF
                dc.b $12
                dc.b $EE
                dc.b $10
                dc.b $41 ; A
                dc.b $11
                dc.b $80
                dc.b $12
                dc.b $C0
                dc.b $2D ; -
                dc.b $12
                dc.b   4
                dc.b $2F ; /
                dc.b $40 ; @
                dc.b $15
                dc.b $2F ; /
                dc.b $86
                dc.b $10
                dc.b $C9
                dc.b $1F
                dc.b $26 ; &
                dc.b $11
                dc.b $25 ; %
                dc.b $22 ; "
                dc.b $BE
                dc.b $19
                dc.b  $C
                dc.b $49 ; I
                dc.b $25 ; %
                dc.b   0
                dc.b $E9
                dc.b $13
                dc.b $4E ; N
                dc.b $21 ; !
                dc.b $58 ; X
                dc.b $25 ; %
                dc.b $F1
                dc.b $14
                dc.b $5E ; ^
                dc.b $21 ; !
                dc.b $68 ; h
                dc.b $24 ; $
                dc.b $F9
                dc.b $15
                dc.b $6E ; n
                dc.b $21 ; !
                dc.b $84
                dc.b $78 ; x
                dc.b $23 ; #
                dc.b $21 ; !
                dc.b $26 ; &
                dc.b $C3
                dc.b $36 ; 6
                dc.b $21 ; !
                dc.b $89
                dc.b $20
                dc.b $2D ; -
                dc.b $20
                dc.b $8D
                dc.b $20
                dc.b $21 ; !
                dc.b $84
                dc.b $8C
                dc.b $21 ; !
                dc.b $93
                dc.b $23 ; #
                dc.b $33 ; 3
                dc.b $99
                dc.b $21 ; !
                dc.b $88
                dc.b $21 ; !
                dc.b $9F
                dc.b $2F ; /
                dc.b $B0
                dc.b $2B ; +
                dc.b $CC
                dc.b $BE
                dc.b $2B ; +
                dc.b $11
                dc.b $C9
unk_82000:      dc.b $AA                ; DATA XREF: ROM:00090954↓o
                dc.b $AA
                dc.b $9C
                dc.b $9A
                dc.b $C6
                dc.b $20
                dc.b $A9
                dc.b   7
                dc.b $9A
                dc.b $AB
                dc.b $BA
                dc.b $CC
                dc.b $24 ; $
                dc.b $CA
                dc.b $21 ; !
                dc.b $C5
                dc.b $22 ; "
                dc.b $C1
                dc.b $22 ; "
                dc.b $C0
                dc.b $20
                dc.b $FB
                dc.b $AB
                dc.b $BB
                dc.b $E2
                dc.b $20
                dc.b $B0
                dc.b   0
                dc.b $CA
                dc.b $BA
                dc.b   8
                dc.b $17
                dc.b $88
                dc.b $CB
                dc.b $A8
                dc.b $7F ; 
                dc.b   0
                dc.b $AA
                dc.b $EE
                dc.b $22 ; "
                dc.b $F3
                dc.b $20
                dc.b $F4
                dc.b $27 ; '
                dc.b $29 ; )
                dc.b $9A
                dc.b $FE
                dc.b $2A ; *
                dc.b $EE
                dc.b $21 ; !
                dc.b $C9
                dc.b  $E
                dc.b $31 ; 1
                dc.b $C0
                dc.b  $D
                dc.b $31 ; 1
                dc.b $70 ; p
                dc.b $20
                dc.b $28 ; (
                dc.b $D6
                dc.b $20
                dc.b $3F ; ?
                dc.b $2B ; +
                dc.b $42 ; B
                dc.b $28 ; (
                dc.b   9
                dc.b $E2
                dc.b $11
                dc.b $99
                dc.b $36 ; 6
                dc.b $31 ; 1
                dc.b $38 ; 8
                dc.b $30 ; 0
                dc.b   1
                dc.b   9
                dc.b $3B ; ;
                dc.b $31 ; 1
                dc.b $2F ; /
                dc.b $34 ; 4
                dc.b $3C ; <
                dc.b $33 ; 3
                dc.b $4A ; J
                dc.b $31 ; 1
                dc.b $4F ; O
                dc.b $3F ; ?
                dc.b $60 ; `
                dc.b $3F ; ?
                dc.b $71 ; q
                dc.b $3D ; =
                dc.b $A0
                dc.b $25 ; %
                dc.b $3F ; ?
                dc.b $36 ; 6
                dc.b $33 ; 3
                dc.b $93
                dc.b $32 ; 2
                dc.b $47 ; G
                dc.b $31 ; 1
                dc.b $3A ; :
                dc.b $31 ; 1
                dc.b $3A ; :
                dc.b $1B
                dc.b $30 ; 0
                dc.b $AA
                dc.b $FB
                dc.b $39 ; 9
                dc.b $99
                dc.b $DC
                dc.b $20
                dc.b $3A ; :
                dc.b $99
                dc.b $C1
                dc.b $14
                dc.b $33 ; 3
                dc.b $7F ; 
                dc.b $9C
                dc.b $14
                dc.b $4B ; K
                dc.b $39 ; 9
                dc.b $C1
                dc.b $44 ; D
                dc.b $33 ; 3
                dc.b $B1
                dc.b $30 ; 0
                dc.b $1F
                dc.b $43 ; C
                dc.b $FF
                dc.b $39 ; 9
                dc.b $14
                dc.b $3F ; ?
                dc.b $B8
                dc.b $33 ; 3
                dc.b $39 ; 9
                dc.b $37 ; 7
                dc.b $C6
                dc.b $32 ; 2
                dc.b $A0
                dc.b $7E ; ~
                dc.b $32 ; 2
                dc.b $CE
                dc.b $31 ; 1
                dc.b $4D ; M
                dc.b $32 ; 2
                dc.b $D5
                dc.b $36 ; 6
                dc.b $B9
                dc.b $33 ; 3
                dc.b $12
                dc.b $E3
                dc.b $31 ; 1
                dc.b $11
                dc.b $79 ; y
                dc.b $23 ; #
                dc.b $B8
                dc.b $30 ; 0
                dc.b $AB
                dc.b $31 ; 1
                dc.b $39 ; 9
                dc.b $93
                dc.b $11
                dc.b $42 ; B
                dc.b $A9
                dc.b $30 ; 0
                dc.b  $D
                dc.b $33 ; 3
                dc.b $38 ; 8
                dc.b $20
                dc.b $99
                dc.b $93
                dc.b $D9
                dc.b $12
                dc.b $28 ; (
                dc.b $13
                dc.b   4
                dc.b $4F ; O
                dc.b $7A ; z
                dc.b $35 ; 5
                dc.b   2
                dc.b $25 ; %
                dc.b $15
                dc.b $9A
                dc.b $21 ; !
                dc.b $4F ; O
                dc.b $32 ; 2
                dc.b $45 ; E
                dc.b $FD
                dc.b $32 ; 2
                dc.b $A5
                dc.b $30 ; 0
                dc.b $DF
                dc.b $31 ; 1
                dc.b $42 ; B
                dc.b $4F ; O
                dc.b $C8
                dc.b $53 ; S
                dc.b $44 ; D
                dc.b $1D
                dc.b $42 ; B
                dc.b $A2
                dc.b $31 ; 1
                dc.b $AA
                dc.b  $C
                dc.b $4F ; O
                dc.b $76 ; v
                dc.b $3A ; :
                dc.b $33 ; 3
                dc.b  $C
                dc.b $18
                dc.b $F7
                dc.b $10
                dc.b $82
                dc.b $4F ; O
                dc.b $93
                dc.b $49 ; I
                dc.b $3C ; <
                dc.b $93
                dc.b $23 ; #
                dc.b $10
                dc.b $A2
                dc.b $4F ; O
                dc.b $B3
                dc.b $48 ; H
                dc.b $E8
                dc.b $29 ; )
                dc.b $4F ; O
                dc.b $CE
                dc.b $4F ; O
                dc.b $9F
                dc.b $30 ; 0
                dc.b $90
                dc.b $99
                dc.b $31 ; 1
                dc.b $90
                dc.b $58 ; X
                dc.b $76 ; v
                dc.b $10
                dc.b $E8
                dc.b $4C ; L
                dc.b $45 ; E
                dc.b $32 ; 2
                dc.b $7E ; ~
                dc.b $42 ; B
                dc.b $BE
                dc.b $41 ; A
                dc.b $33 ; 3
                dc.b $BE
                dc.b $43 ; C
                dc.b $BF
                dc.b $40 ; @
                dc.b $C0
                dc.b $20
                dc.b $1E
                dc.b   3
                dc.b $54 ; T
                dc.b   3
                dc.b $C9
                dc.b $9C
                dc.b $30 ; 0
                dc.b $15
                dc.b $52 ; R
                dc.b $AD
                dc.b $43 ; C
                dc.b $9E
                dc.b $41 ; A
                dc.b   4
                dc.b $DB
                dc.b $10
                dc.b $23 ; #
                dc.b $51 ; Q
                dc.b $30 ; 0
                dc.b $8F
                dc.b $41 ; A
                dc.b $EC
                dc.b $11
                dc.b $FD
                dc.b $15
                dc.b $C0
                dc.b $17
                dc.b $E2
                dc.b $42 ; B
                dc.b   0
                dc.b $CE
                dc.b $34 ; 4
                dc.b $F9
                dc.b $40 ; @
                dc.b $3F ; ?
                dc.b $32 ; 2
                dc.b $E4
                dc.b $42 ; B
                dc.b $94
                dc.b $32 ; 2
                dc.b $E5
                dc.b $41 ; A
                dc.b $3C ; <
                dc.b $14
                dc.b $3B ; ;
                dc.b $21 ; !
                dc.b $FF
                dc.b $C3
                dc.b $A2
                dc.b $2A ; *
                dc.b $3C ; <
                dc.b $3A ; :
                dc.b $AF
                dc.b $FA
                dc.b $A3
                dc.b $D5
                dc.b $32 ; 2
                dc.b $3F ; ?
                dc.b   0
                dc.b $23 ; #
                dc.b $6D ; m
                dc.b $52 ; R
                dc.b $39 ; 9
                dc.b $6A ; j
                dc.b $50 ; P
                dc.b $93
                dc.b $C3
                dc.b $22 ; "
                dc.b $E3
                dc.b $40 ; @
                dc.b $3C ; <
                dc.b $61 ; a
                dc.b $52 ; R
                dc.b $81
                dc.b $26 ; &
                dc.b $FD
                dc.b   6
                dc.b $BB
                dc.b $91
                dc.b $51 ; Q
                dc.b $89
                dc.b $52 ; R
                dc.b $10
                dc.b $21 ; !
                dc.b $26 ; &
                dc.b $C1
                dc.b $1F
                dc.b $B1
                dc.b $55 ; U
                dc.b $88
                dc.b $36 ; 6
                dc.b   3
                dc.b $92
                dc.b $20
                dc.b $C0
                dc.b $5F ; _
                dc.b $D1
                dc.b $5A ; Z
                dc.b   0
                dc.b $AD
                dc.b $29 ; )
                dc.b $8C
                dc.b $25 ; %
                dc.b $8B
                dc.b $22 ; "
                dc.b $8B
                dc.b $21 ; !
                dc.b $3A ; :
                dc.b $25 ; %
                dc.b $B2
                dc.b $11
                dc.b   3
                dc.b $6B ; k
                dc.b $FE
                dc.b $21 ; !
                dc.b   0
                dc.b $13
                dc.b $6B ; k
                dc.b $10
                dc.b $1E
                dc.b $72 ; r
                dc.b $11
                dc.b $33 ; 3
                dc.b $6B ; k
                dc.b $49 ; I
                dc.b $4F ; O
                dc.b $4E ; N
                dc.b $4D ; M
                dc.b $21 ; !
                dc.b $16
                dc.b $D9
                dc.b $1A
                dc.b   0
                dc.b $65 ; e
                dc.b $6A ; j
                dc.b $61 ; a
                dc.b $45 ; E
                dc.b $D0
                dc.b $4F ; O
                dc.b $D9
                dc.b $46 ; F
                dc.b $FD
                dc.b   6
                dc.b $C0
                dc.b   2
                dc.b $A9
                dc.b $6F ; o
                dc.b $BA
                dc.b $62 ; b
                dc.b   0
                dc.b $A2
                dc.b $65 ; e
                dc.b $23 ; #
                dc.b $3F ; ?
                dc.b $6E ; n
                dc.b $65 ; e
                dc.b $B1
                dc.b $6F ; o
                dc.b $B2
                dc.b $6D ; m
                dc.b $D5
                dc.b $21 ; !
                dc.b $84
                dc.b $60 ; `
                dc.b $62 ; b
                dc.b $42 ; B
                dc.b $82
                dc.b $3E ; >
                dc.b $52 ; R
                dc.b $90
                dc.b $9F
                dc.b   0
                dc.b  $D
                dc.b $76 ; v
                dc.b $DC
                dc.b $20
                dc.b $83
                dc.b $54 ; T
                dc.b $81
                dc.b $62 ; b
                dc.b $BA
                dc.b $31 ; 1
                dc.b $BA
                dc.b $93
                dc.b $50 ; P
                dc.b $7D ; }
                dc.b $12
                dc.b $9B
                dc.b   4
                dc.b $EB
                dc.b $EB
                dc.b $2F ; /
                dc.b $72 ; r
                dc.b $81
                dc.b $57 ; W
                dc.b $E0
                dc.b $EE
                dc.b $6F ; o
                dc.b $4F ; O
                dc.b $74 ; t
                dc.b $B1
                dc.b $5E ; ^
                dc.b $B9
                dc.b $1F
                dc.b $32 ; 2
                dc.b $25 ; %
                dc.b $CC
                dc.b $4B ; K
                dc.b $54 ; T
                dc.b   0
                dc.b $FF
                dc.b $50 ; P
                dc.b $82
                dc.b $7F ; 
                dc.b $93
                dc.b $78 ; x
                dc.b $69 ; i
                dc.b $23 ; #
                dc.b $62 ; b
                dc.b $26 ; &
                dc.b $AA
                dc.b $73 ; s
                dc.b $5B ; [
                dc.b $26 ; &
                dc.b $B7
                dc.b $72 ; r
                dc.b   0
                dc.b $53 ; S
                dc.b $26 ; &
                dc.b $C3
                dc.b $73 ; s
                dc.b $4C ; L
                dc.b $26 ; &
                dc.b $D0
                dc.b $72 ; r
                dc.b $43 ; C
                dc.b $28 ; (
                dc.b $76 ; v
                dc.b $29 ; )
                dc.b $71 ; q
                dc.b $26 ; &
                dc.b $F1
                dc.b $73 ; s
                dc.b $80
                dc.b $6A ; j
                dc.b $26 ; &
                dc.b   1
                dc.b $8F
                dc.b $E7
                dc.b $15
                dc.b $F2
                dc.b $13
                dc.b $F4
                dc.b $70 ; p
                dc.b $16
                dc.b $50 ; P
                dc.b $21 ; !
                dc.b $80
                dc.b $CA
                dc.b  $D
                dc.b $AC
                dc.b $25 ; %
                dc.b $80
                dc.b  $B
                dc.b $B0
                dc.b $29 ; )
                dc.b $80
                dc.b   4
                dc.b $8F
                dc.b $C5
                dc.b $71 ; q
                dc.b $E1
                dc.b $56 ; V
                dc.b   0
                dc.b $7E ; ~
                dc.b $70 ; p
                dc.b $47 ; G
                dc.b $80
                dc.b $AE
                dc.b $50 ; P
                dc.b $47 ; G
                dc.b $82
                dc.b $80
                dc.b $70 ; p
                dc.b $51 ; Q
                dc.b $82
                dc.b $FA
                dc.b $55 ; U
                dc.b $1A
                dc.b $80
                dc.b   0
                dc.b $CA
                dc.b $37 ; 7
                dc.b $3E ; >
                dc.b $53 ; S
                dc.b $52 ; R
                dc.b $50 ; P
                dc.b $3E ; >
                dc.b $34 ; 4
                dc.b $CC
                dc.b $36 ; 6
                dc.b $4B ; K
                dc.b $53 ; S
                dc.b $4A ; J
                dc.b $32 ; 2
                dc.b $F8
                dc.b $41 ; A
                dc.b   0
                dc.b $88
                dc.b $80
                dc.b $7F ; 
                dc.b $80
                dc.b $8C
                dc.b $84
                dc.b $8A
                dc.b $83
                dc.b $87
                dc.b $80
                dc.b $81
                dc.b $82
                dc.b $C7
                dc.b $36 ; 6
                dc.b $52 ; R
                dc.b $52 ; R
                dc.b   0
                dc.b $44 ; D
                dc.b $50 ; P
                dc.b $E8
                dc.b $40 ; @
                dc.b $AD
                dc.b $83
                dc.b $94
                dc.b $81
                dc.b $D2
                dc.b $33 ; 3
                dc.b $B1
                dc.b $82
                dc.b $56 ; V
                dc.b $55 ; U
                dc.b $94
                dc.b $35 ; 5
                dc.b   0
                dc.b $50 ; P
                dc.b $53 ; S
                dc.b $F8
                dc.b $42 ; B
                dc.b $A8
                dc.b $84
                dc.b $7F ; 
                dc.b $13
                dc.b $19
                dc.b $2E ; .
                dc.b $34 ; 4
                dc.b $53 ; S
                dc.b $F5
                dc.b $14
                dc.b $2D ; -
                dc.b $52 ; R
                dc.b $13
                dc.b   9
                dc.b $A9
                dc.b $92
                dc.b $10
                dc.b $8E
                dc.b $60 ; `
                dc.b $C0
                dc.b $1B
                dc.b $41 ; A
                dc.b   6
                dc.b $90
                dc.b $A3
                dc.b $30 ; 0
                dc.b $45 ; E
                dc.b   9
                dc.b   1
                dc.b $70 ; p
                dc.b $AB
                dc.b $8F
                dc.b $60 ; `
                dc.b $24 ; $
                dc.b $70 ; p
                dc.b   5
                dc.b $70 ; p
                dc.b $AB
                dc.b $14
                dc.b $90
                dc.b $96
                dc.b $24 ; $
                dc.b $71 ; q
                dc.b $AA
                dc.b $AC
                dc.b $C0
                dc.b $21 ; !
                dc.b $9A
                dc.b $22 ; "
                dc.b $90
                dc.b $20
                dc.b $40 ; @
                dc.b $9A
                dc.b $FB
                dc.b $CC
                dc.b $BA
                dc.b $29 ; )
                dc.b $90
                dc.b $AC
                dc.b $AB
                dc.b $A9
                dc.b $39 ; 9
                dc.b $9C
                dc.b   8
                dc.b $20
                dc.b $90
                dc.b $A5
                dc.b $30 ; 0
                dc.b $DA
                dc.b $20
                dc.b $A3
                dc.b $38 ; 8
                dc.b $92
                dc.b $3C ; <
                dc.b $21 ; !
                dc.b $EB
                dc.b $15
                dc.b $46 ; F
                dc.b $9F
                dc.b $4E ; N
                dc.b $AD
                dc.b $74 ; t
                dc.b $99
                dc.b $BB
                dc.b $AB
                dc.b   4
                dc.b $70 ; p
                dc.b $1F
                dc.b $91
                dc.b $99
                dc.b $63 ; c
                dc.b $90
                dc.b $67 ; g
                dc.b $AB
                dc.b   9
                dc.b $9B
                dc.b $17
                dc.b $90
                dc.b  $D
                dc.b $90
                dc.b $BB
                dc.b $AA
                dc.b $60 ; `
                dc.b $90
                dc.b   1
                dc.b $9A
                dc.b $28 ; (
                dc.b $70 ; p
                dc.b $72 ; r
                dc.b $83
                dc.b $71 ; q
                dc.b $90
                dc.b $6A ; j
                dc.b $90
                dc.b $3F ; ?
                dc.b $90
                dc.b $67 ; g
                dc.b $90
                dc.b $3B ; ;
                dc.b $92
                dc.b $D5
                dc.b $A9
                dc.b $88
                dc.b $92
                dc.b $90
                dc.b   7
                dc.b $71 ; q
                dc.b $90
                dc.b $14
                dc.b $90
                dc.b $99
                dc.b  $C
                dc.b   4
                dc.b $42 ; B
                dc.b $51 ; Q
                dc.b $C1
                dc.b $20
                dc.b $90
                dc.b $E9
                dc.b $73 ; s
                dc.b $F4
                dc.b $1A
                dc.b $AF
                dc.b $9F
                dc.b   5
                dc.b $8F
                dc.b $E5
                dc.b $8D
                dc.b $20
                dc.b $18
                dc.b $45 ; E
                dc.b $FA
                dc.b $30 ; 0
                dc.b $21 ; !
                dc.b $80
                dc.b $4D ; M
                dc.b $62 ; b
                dc.b $EF
                dc.b $93
                dc.b $9A
                dc.b $D4
                dc.b $20
                dc.b $8B
                dc.b $92
                dc.b   0
                dc.b $7C ; |
                dc.b $37 ; 7
                dc.b $75 ; u
                dc.b $6A ; j
                dc.b $99
                dc.b $5E ; ^
                dc.b $21 ; !
                dc.b $29 ; )
                dc.b $4C ; L
                dc.b $85
                dc.b $47 ; G
                dc.b $84
                dc.b $F7
                dc.b $30 ; 0
                dc.b $BB
                dc.b $25 ; %
                dc.b   0
                dc.b $41 ; A
                dc.b $AF
                dc.b $F7
                dc.b $82
                dc.b $C6
                dc.b $74 ; t
                dc.b $DD
                dc.b $62 ; b
                dc.b $C5
                dc.b $86
                dc.b $B4
                dc.b $80
                dc.b $FF
                dc.b $61 ; a
                dc.b $34 ; 4
                dc.b $31 ; 1
                dc.b $21 ; !
                dc.b $9A
                dc.b $69 ; i
                dc.b $A1
                dc.b $E0
                dc.b $40 ; @
                dc.b $9C
                dc.b $80
                dc.b $C9
                dc.b $20
                dc.b $A0
                dc.b $B8
                dc.b $82
                dc.b $A0
                dc.b $35 ; 5
                dc.b  $E
                dc.b $9F
                dc.b $60 ; `
                dc.b $39 ; 9
                dc.b $3F ; ?
                dc.b $F9
                dc.b $3C ; <
                dc.b $40 ; @
                dc.b $3F ; ?
                dc.b   0
                dc.b $8C
                dc.b $A3
                dc.b $89
                dc.b $A0
                dc.b  $D
                dc.b $F3
                dc.b $88
                dc.b $A0
                dc.b $93
                dc.b $39 ; 9
                dc.b $3C ; <
                dc.b $43 ; C
                dc.b $F9
                dc.b $43 ; C
                dc.b $D2
                dc.b $20
                dc.b $E4
                dc.b $43 ; C
                dc.b $80
                dc.b $A5
                dc.b $AF
                dc.b $B6
                dc.b $A1
                dc.b $81
                dc.b $A5
                dc.b $50 ; P
                dc.b $6F ; o
                dc.b $D5
                dc.b $A6
                dc.b $DA
                dc.b $95
                dc.b $19
                dc.b $71 ; q
                dc.b $CA
                dc.b $AD
                dc.b $B0
                dc.b $E6
                dc.b $A0
                dc.b $9B
                dc.b $A0
                dc.b $E1
                dc.b $21 ; !
                dc.b $E0
                dc.b $EA
                dc.b $A0
                dc.b $BE
                dc.b $36 ; 6
                dc.b $F4
                dc.b $A0
                dc.b $9B
                dc.b $AE
                dc.b $F8
                dc.b $A0
                dc.b $AB
                dc.b $EE
                dc.b $F4
                dc.b $A0
                dc.b $B2
                dc.b $9C
                dc.b $A5
                dc.b $C9
                dc.b $E5
                dc.b $A1
                dc.b $9B
                dc.b $E0
                dc.b $22 ; "
                dc.b  $E
                dc.b $B1
                dc.b $BE
                dc.b $12
                dc.b $B1
                dc.b $AE
                dc.b   0
                dc.b $1B
                dc.b $B0
                dc.b $FF
                dc.b $A0
                dc.b $FA
                dc.b $A0
                dc.b $23 ; #
                dc.b $B0
                dc.b $FE
                dc.b $A0
                dc.b $27 ; '
                dc.b $B0
                dc.b $22 ; "
                dc.b $B0
                dc.b $2B ; +
                dc.b $B0
                dc.b   0
                dc.b $26 ; &
                dc.b $B0
                dc.b $FF
                dc.b $A0
                dc.b $36 ; 6
                dc.b $71 ; q
                dc.b $34 ; 4
                dc.b $B7
                dc.b $F1
                dc.b $A1
                dc.b $38 ; 8
                dc.b $70 ; p
                dc.b $21 ; !
                dc.b $B1
                dc.b $EA
                dc.b $A0
                dc.b $10
                dc.b $26 ; &
                dc.b $B0
                dc.b $55 ; U
                dc.b $98
                dc.b $56 ; V
                dc.b $B8
                dc.b $35 ; 5
                dc.b $BA
                dc.b  $E
                dc.b $6A ; j
                dc.b $B1
                dc.b $2B ; +
                dc.b $71 ; q
                dc.b $F8
                dc.b $A0
                dc.b $68 ; h
                dc.b $71 ; q
                dc.b $B0
                dc.b $40 ; @
                dc.b $B1
                dc.b $1B
                dc.b $84
                dc.b $CC
                dc.b $91
                dc.b $50 ; P
                dc.b $CC
                dc.b $CB
                dc.b $67 ; g
                dc.b $10
                dc.b $55 ; U
                dc.b $BC
                dc.b $6A ; j
                dc.b $11
                dc.b $69 ; i
                dc.b $89
                dc.b $B2
                dc.b $36 ; 6
                dc.b $76 ; v
                dc.b $10
                dc.b $63 ; c
                dc.b $91
                dc.b $B2
                dc.b $61 ; a
                dc.b $C0
                dc.b $3F ; ?
                dc.b $60 ; `
                dc.b $5F ; _
                dc.b $24 ; $
                dc.b $82
                dc.b $B2
                dc.b $13
                dc.b $30 ; 0
                dc.b $BC
                dc.b $98
                dc.b $FF
                dc.b $20
                dc.b $55 ; U
                dc.b $89
                dc.b $A9
                dc.b $B2
                dc.b $38 ; 8
                dc.b $1E
                dc.b $60 ; `
                dc.b $83
                dc.b $B1
                dc.b $B2
                dc.b $C0
                dc.b $1F
                dc.b $60 ; `
                dc.b   8
                dc.b $9C
                dc.b $B4
                dc.b $62 ; b
                dc.b $52 ; R
                dc.b $7A ; z
                dc.b $51 ; Q
                dc.b $39 ; 9
                dc.b $BE
                dc.b $A0
                dc.b $9A
                dc.b $A0
                dc.b $93
                dc.b $50 ; P
                dc.b $CC
                dc.b $B0
                dc.b $CB
                dc.b $9B
                dc.b $B9
                dc.b $D0
                dc.b $B3
                dc.b $C3
                dc.b $D2
                dc.b $B0
                dc.b $7C ; |
                dc.b $50 ; P
                dc.b $3B ; ;
                dc.b $B3
                dc.b $80
                dc.b $C0
                dc.b $BC
                dc.b $2A ; *
                dc.b $80
                dc.b $EC
                dc.b $B4
                dc.b $CA
                dc.b $B1
                dc.b $79 ; y
                dc.b $56 ; V
                dc.b $7B ; {
                dc.b $73 ; s
                dc.b $2F ; /
                dc.b $21 ; !
                dc.b $12
                dc.b $CF
                dc.b $2B ; +
                dc.b $B2
                dc.b $21 ; !
                dc.b $12
                dc.b $4D ; M
                dc.b $81
                dc.b   5
                dc.b $C1
                dc.b $21 ; !
                dc.b $31 ; 1
                dc.b $77 ; w
                dc.b $12
                dc.b $21 ; !
                dc.b $13
                dc.b $AF
                dc.b $30 ; 0
                dc.b $B4
                dc.b $41 ; A
                dc.b $14
                dc.b $E7
                dc.b   0
                dc.b $81
                dc.b $41 ; A
                dc.b $15
                dc.b $C2
                dc.b $21 ; !
                dc.b $C6
                dc.b $D1
                dc.b $B6
                dc.b $21 ; !
                dc.b $CA
                dc.b $55 ; U
                dc.b $A6
                dc.b $52 ; R
                dc.b $B0
                dc.b  $A
                dc.b $5F ; _
                dc.b $A0
                dc.b $C0
                dc.b  $A
                dc.b $AB
                dc.b $A0
                dc.b $4A ; J
                dc.b $C0
                dc.b $BB
                dc.b $2C ; ,
                dc.b $80
                dc.b $10
                dc.b $AE
                dc.b $A0
                dc.b $50 ; P
                dc.b $C0
                dc.b $6F ; o
                dc.b $90
                dc.b $34 ; 4
                dc.b $8B
                dc.b $A0
                dc.b $69 ; i
                dc.b $C1
                dc.b $21 ; !
                dc.b $72 ; r
                dc.b $91
                dc.b $52 ; R
                dc.b $B0
                dc.b $91
                dc.b $52 ; R
                dc.b $2D ; -
                dc.b $22 ; "
                dc.b $69 ; i
                dc.b $C2
                dc.b $59 ; Y
                dc.b $C0
                dc.b $BB
                dc.b $2A ; *
                dc.b $51 ; Q
                dc.b $C1
                dc.b $20
                dc.b $80
                dc.b $81
                dc.b $CF
                dc.b $92
                dc.b $C5
                dc.b $21 ; !
                dc.b $72 ; r
                dc.b $A4
                dc.b $CF
                dc.b $B5
                dc.b $C9
                dc.b $81
                dc.b $B3
                dc.b $8F
                dc.b $50 ; P
                dc.b $BC
                dc.b $55 ; U
                dc.b $95
                dc.b $8E
                dc.b $50 ; P
                dc.b $59 ; Y
                dc.b $C9
                dc.b $C2
                dc.b $35 ; 5
                dc.b $C6
                dc.b $60 ; `
                dc.b $53 ; S
                dc.b $D1
                dc.b $C2
                dc.b   1
                dc.b $C0
                dc.b $A7
                dc.b $60 ; `
                dc.b $9C
                dc.b $B4
                dc.b $20
                dc.b $70 ; p
                dc.b $18
                dc.b $B1
                dc.b $16
                dc.b $90
                dc.b $E5
                dc.b $C1
                dc.b $E4
                dc.b $C2
                dc.b   5
                dc.b $3B ; ;
                dc.b $ED
                dc.b $C1
                dc.b $3A ; :
                dc.b  $D
                dc.b $51 ; Q
                dc.b $F4
                dc.b $C1
                dc.b $A8
                dc.b $30 ; 0
                dc.b $E0
                dc.b $B3
                dc.b $CD
                dc.b $50 ; P
                dc.b   7
                dc.b $11
                dc.b $C0
                dc.b $31 ; 1
                dc.b $8E
                dc.b $20
                dc.b   5
                dc.b $D0
                dc.b   9
                dc.b $C0
                dc.b   9
                dc.b $D1
                dc.b   8
                dc.b $D0
                dc.b $85
                dc.b $3C ; <
                dc.b   7
                dc.b $D1
                dc.b   3
                dc.b  $A
                dc.b $D0
                dc.b $15
                dc.b $D0
                dc.b $19
                dc.b $C0
                dc.b $19
                dc.b $D1
                dc.b $44 ; D
                dc.b   4
                dc.b $15
                dc.b $D4
                dc.b $23 ; #
                dc.b $D5
                dc.b   0
                dc.b $D5
                dc.b $B0
                dc.b $2D ; -
                dc.b $D3
                dc.b $22 ; "
                dc.b $D9
                dc.b $F0
                dc.b $83
                dc.b $61 ; a
                dc.b $65 ; e
                dc.b   3
                dc.b   3
                dc.b $93
                dc.b $9A
                dc.b $80
                dc.b $4D ; M
                dc.b $D2
                dc.b $24 ; $
                dc.b $12
                dc.b $E5
                dc.b $13
                dc.b $26 ; &
                dc.b $A3
                dc.b $FC
                dc.b $B0
                dc.b $C0
                dc.b   7
                dc.b $C0
                dc.b $40 ; @
                dc.b $C0
                dc.b  $B
                dc.b $C0
                dc.b $67 ; g
                dc.b $D0
                dc.b $13
                dc.b $C0
                dc.b $6B ; k
                dc.b $D2
                dc.b $C3
                dc.b $CC
                dc.b   0
                dc.b $6A ; j
                dc.b $D0
                dc.b $DC
                dc.b $B0
                dc.b $1B
                dc.b $C0
                dc.b $77 ; w
                dc.b $D0
                dc.b $1F
                dc.b $C0
                dc.b $63 ; c
                dc.b $D0
                dc.b $75 ; u
                dc.b $D2
                dc.b $81
                dc.b $D6
                dc.b   0
                dc.b $33 ; 3
                dc.b $C0
                dc.b $DC
                dc.b $C0
                dc.b $8D
                dc.b $D2
                dc.b $81
                dc.b $DA
                dc.b $F0
                dc.b  $F
                dc.b $F2
                dc.b  $D
                dc.b $A1
                dc.b $B3
                dc.b $A7
                dc.b $10
                dc.b $55 ; U
                dc.b $BC
                dc.b $AA
                dc.b $11
                dc.b $79 ; y
                dc.b $C9
                dc.b $D2
                dc.b $37 ; 7
                dc.b $B6
                dc.b $10
                dc.b $73 ; s
                dc.b $D1
                dc.b $D2
                dc.b $B1
                dc.b $C0
                dc.b $D2
                dc.b $D0
                dc.b $5F ; _
                dc.b $23 ; #
                dc.b $39 ; 9
                dc.b $23 ; #
                dc.b $3A ; :
                dc.b $A3
                dc.b $F6
                dc.b $C1
                dc.b $A3
                dc.b   0
                dc.b $9B
                dc.b $A0
                dc.b $EA
                dc.b $D0
                dc.b $F6
                dc.b $90
                dc.b $DE
                dc.b $B0
                dc.b $D0
                dc.b $27 ; '
                dc.b $E3
                dc.b $C0
                dc.b $67 ; g
                dc.b $91
                dc.b $ED
                dc.b $96
                dc.b $18
                dc.b $95
                dc.b $91
                dc.b $E5
                dc.b $90
                dc.b   9
                dc.b $E2
                dc.b $9B
                dc.b $BB
                dc.b   8
                dc.b $E0
                dc.b $76 ; v
                dc.b $C0
                dc.b $76 ; v
                dc.b $91
                dc.b   0
                dc.b $18
                dc.b $E0
                dc.b $13
                dc.b $E0
                dc.b $14
                dc.b $E1
                dc.b   4
                dc.b $E4
                dc.b $70 ; p
                dc.b $C1
                dc.b $70 ; p
                dc.b $C7
                dc.b $34 ; 4
                dc.b $EA
                dc.b $AD
                dc.b $A0
                dc.b   0
                dc.b $3F ; ?
                dc.b $E5
                dc.b $3E ; >
                dc.b $E2
                dc.b $4A ; J
                dc.b $EA
                dc.b $42 ; B
                dc.b $E5
                dc.b $60 ; `
                dc.b $EF
                dc.b $32 ; 2
                dc.b $ED
                dc.b $30 ; 0
                dc.b $8F
                dc.b $3B ; ;
                dc.b $55 ; U
                dc.b   0
                dc.b $C1
                dc.b $33 ; 3
                dc.b $26 ; &
                dc.b $E2
                dc.b $62 ; b
                dc.b $4F ; O
                dc.b $13
                dc.b $4C ; L
                dc.b $B0
                dc.b $DF
                dc.b $F7
                dc.b   9
                dc.b $8B
                dc.b $51 ; Q
                dc.b $A0
                dc.b $DA
                dc.b $44 ; D
                dc.b $DC
                dc.b $E4
                dc.b $EF
                dc.b $E0
                dc.b $DD
                dc.b $F2
                dc.b $E1
                dc.b $54 ; T
                dc.b $B0
                dc.b $F7
                dc.b $E0
                dc.b   0
                dc.b $FA
                dc.b $E1
                dc.b $40 ; @
                dc.b $C0
                dc.b $60 ; `
                dc.b $F2
                dc.b $ED
                dc.b $C1
                dc.b $9F
                dc.b $A4
                dc.b $7D ; }
                dc.b $A3
                dc.b $7E ; ~
                dc.b $8D
                dc.b $31 ; 1
                dc.b   5
                dc.b $FE
                dc.b $E1
                dc.b $46 ; F
                dc.b $20
                dc.b $11
                dc.b   5
                dc.b $56 ; V
                dc.b $46 ; F
                dc.b $F1
                dc.b $78 ; x
                dc.b $10
                dc.b $4B ; K
                dc.b $F0
                dc.b $67 ; g
                dc.b $4E ; N
                dc.b $F1
                dc.b $15
                dc.b $77 ; w
                dc.b $52 ; R
                dc.b $F1
                dc.b $78 ; x
                dc.b $56 ; V
                dc.b $F1
                dc.b $88
                dc.b $91
                dc.b $EE
                dc.b $71 ; q
                dc.b $4F ; O
                dc.b $5A ; Z
                dc.b $A5
                dc.b   0
                dc.b $4D ; M
                dc.b  $E
                dc.b $88
                dc.b $EE
                dc.b $6D ; m
                dc.b  $E
                dc.b $D9
                dc.b $66 ; f
                dc.b $85
                dc.b $A3
                dc.b $C2
                dc.b $FF
                dc.b $D3
                dc.b $F8
                dc.b $85
                dc.b $3D ; =
                dc.b $40 ; @
                dc.b $90
                dc.b $3D ; =
                dc.b $9B
                dc.b $34 ; 4
                dc.b $C1
                dc.b $3F ; ?
                dc.b $D6
                dc.b $39 ; 9
                dc.b $CB
                dc.b $EF
                dc.b $D6
                dc.b $E4
                dc.b $45 ; E
                dc.b $D9
                dc.b $E4
                dc.b $AB
                dc.b $45 ; E
                dc.b $5C ; \
                dc.b $ED
                dc.b $E1
                dc.b $CD
                dc.b $3E ; >
                dc.b   1
                dc.b $D0
                dc.b $42 ; B
                dc.b   1
                dc.b   0
                dc.b $A8
                dc.b $46 ; F
                dc.b   1
                dc.b $55 ; U
                dc.b $F0
                dc.b $4B ; K
                dc.b   0
                dc.b   0
                dc.b $4E ; N
                dc.b   1
                dc.b   0
                dc.b $52 ; R
                dc.b   1
                dc.b   0
                dc.b $20
                dc.b $56 ; V
                dc.b   1
                dc.b $C0
                dc.b $63 ; c
                dc.b $CC
                dc.b $EF
                dc.b $8E
                dc.b $51 ; Q
                dc.b $5D ; ]
                dc.b $B2
                dc.b $DD
                dc.b $7D ; }
                dc.b   1
                dc.b   1
                dc.b $6E ; n
                dc.b $EA
                dc.b $90
                dc.b  $E
                dc.b $41 ; A
                dc.b $88
                dc.b $80
                dc.b $55 ; U
                dc.b $B4
                dc.b $80
                dc.b $15
                dc.b $54 ; T
                dc.b   6
                dc.b $BD
                dc.b   1
                dc.b $EC
                dc.b $E0
                dc.b $90
                dc.b $95
                dc.b $54 ; T
                dc.b $44 ; D
                dc.b $AA
                dc.b   1
                dc.b $44 ; D
                dc.b $14
                dc.b $A7
                dc.b   0
                dc.b $3A ; :
                dc.b   3
                dc.b $44 ; D
                dc.b $B6
                dc.b   1
                dc.b $44 ; D
                dc.b $31 ; 1
                dc.b $6E ; n
                dc.b $D0
                dc.b  $E
                dc.b $64 ; d
                dc.b   0
                dc.b   3
                dc.b $43 ; C
                dc.b $23 ; #
                dc.b $E1
                dc.b  $F
                dc.b $F2
                dc.b   9
                dc.b $41 ; A
                dc.b $F9
                dc.b $48 ; H
                dc.b $F1
                dc.b $C7
                dc.b $61 ; a
                dc.b  $B
                dc.b $10
                dc.b $10
                dc.b $10
                dc.b $10
                dc.b $A6
                dc.b $61 ; a
                dc.b $12
                dc.b $11
                dc.b $2C ; ,
                dc.b $63 ; c
                dc.b $DC
                dc.b $B6
                dc.b   1
                dc.b $21 ; !
                dc.b $1F
                dc.b $32 ; 2
                dc.b $19
                dc.b   0
                dc.b $79 ; y
                dc.b $94
                dc.b $43 ; C
                dc.b $1A
                dc.b $FB
                dc.b $F6
                dc.b $57 ; W
                dc.b $12
                dc.b $C8
                dc.b $88
                dc.b $E9
                dc.b $F9
                dc.b $70 ; p
                dc.b $12
                dc.b $2B ; +
                dc.b $38 ; 8
                dc.b   0
                dc.b $D2
                dc.b $39 ; 9
                dc.b $CD
                dc.b $36 ; 6
                dc.b $65 ; e
                dc.b $83
                dc.b  $A
                dc.b   5
                dc.b $45 ; E
                dc.b $AF
                dc.b $19
                dc.b $30 ; 0
                dc.b $2B ; +
                dc.b $90
                dc.b $B3
                dc.b $10
                dc.b $45 ; E
                dc.b $EE
                dc.b $B6
                dc.b $11
                dc.b $EE
                dc.b $BA
                dc.b $11
                dc.b $B8
                dc.b $10
                dc.b $72 ; r
                dc.b $10
                dc.b   8
                dc.b $C1
                dc.b $15
                dc.b $A5
                dc.b $8A
                dc.b $C9
                dc.b $14
                dc.b   8
                dc.b $74 ; t
                dc.b $90
                dc.b $D2
                dc.b $14
                dc.b $A9
                dc.b $67 ; g
                dc.b $C0
                dc.b $A8
                dc.b $DA
                dc.b $DC
                dc.b $19
                dc.b $99
                dc.b $E8
                dc.b $11
                dc.b $98
                dc.b $79 ; y
                dc.b $47 ; G
                dc.b $C0
                dc.b $B1
                dc.b $19
                dc.b $A2
                dc.b $F1
                dc.b $10
                dc.b $B9
                dc.b $DC
                dc.b $11
                dc.b $F7
                dc.b $13
                dc.b $D4
                dc.b $11
                dc.b $BB
                dc.b $E0
                dc.b $F1
                dc.b  $B
                dc.b $A2
                dc.b   4
                dc.b $22 ; "
                dc.b $B9
                dc.b   9
                dc.b $24 ; $
                dc.b   2
                dc.b $20
                dc.b $47 ; G
                dc.b $D1
                dc.b $1B
                dc.b $BE
                dc.b $51 ; Q
                dc.b   1
                dc.b $54 ; T
                dc.b $19
                dc.b $22 ; "
                dc.b $E6
                dc.b $71 ; q
                dc.b   9
                dc.b $21 ; !
                dc.b $21 ; !
                dc.b  $A
                dc.b $32 ; 2
                dc.b $51 ; Q
                dc.b $98
                dc.b $29 ; )
                dc.b $21 ; !
                dc.b   1
                dc.b $A8
                dc.b $22 ; "
                dc.b $21 ; !
                dc.b $18
                dc.b $30 ; 0
                dc.b $27 ; '
                dc.b $20
                dc.b $34 ; 4
                dc.b $20
                dc.b $2B ; +
                dc.b $20
                dc.b $38 ; 8
                dc.b $21 ; !
                dc.b $17
                dc.b $31 ; 1
                dc.b $40, $33, $20
                dc.b $40 ; @
                dc.b $20, $37, $20
                dc.b $14
                dc.b $30, $A9, $B1
                dc.b $3E ; >
                dc.b $21, $88, $42
                dc.b $21 ; !
                dc.b 1, $88, $46
                dc.b $21 ; !
                dc.b $B8, $F7, $6D
                dc.b $6F ; o
                dc.b $62, $2F, $CB
                dc.b $9F
                dc.b $B4, $9F, $7E
                dc.b $11
                dc.b 1, $A, $FE
                dc.b $62 ; b
                dc.b $AA, $A1, 8
                dc.b $21 ; !
                dc.b $DF, $F1, $9E
                dc.b $10
                dc.b $B4, $20, $DE
                dc.b $F1
                dcb.b   1,0                    ; align 2
                dc.b   6
                dc.b $91
                dc.b $2B ; +
                dc.b $90, $42, $C3
                dc.b $B0
                dc.b $21, $B7, $14
                dc.b $2C ; ,
                dc.b $72, $D0, $2B
                dc.b $9E
                dc.b $F9, $E2, $60
                dc.b $F1
                dc.b $88, 0, $20
                dc.b $D3
                dc.b $10, $FC, $10
                dc.b $8A
                dc.b $AA, $9B, $FF
                dc.b   8
                dc.b $77, $A9, $B1
                dc.b $8A
                dc.b $11, $9B, $10
                dc.b $52 ; R
                dc.b $DA, $10, $78
                dc.b $10
                dc.b $60, $F6, $20
                dc.b $A7
                dc.b $FA
                dcb.b 2,$91
                dc.b $8B
                dc.b $90, 8, $47
                dc.b $E0
                dc.b $13, $E0, $61
                dc.b $D0
                dc.b $B1, $B8, $51
                dc.b   0
                dc.b $30, $3B, $84
                dc.b $FB
                dc.b $D0, 1, $B1
                dc.b $20
                dc.b $30, $FF, $21
                dc.b $22 ; "
                dc.b $31, $28, $30
                dc.b $19
                dc.b $31, $FF, $21
                dc.b $F2
                dc.b $10, $40, $11
                dc.b $21 ; !
                dc.b $35, $36, $19
                dc.b $32 ; 2
                dc.b $41, $3F, $52
                dc.b $39 ; 9
                dc.b $3D, $32, $91
                dc.b $1E
                dc.b $31, $C9, $A1
                dc.b $1E
                dc.b $32, $5D, $31
                dc.b $9A
                dc.b $6E, $32, $69
                dc.b $31 ; 1
                dc.b $B9, $A8, $AE
                dc.b $27 ; '
                dc.b $30, $B9, $87
                dc.b $81
                dc.b $17, $20, $11
                dc.b $7A ; z
                dc.b $30, 1, $5B
                dc.b $B9
                dc.b $9A, $7F, $31
                dc.b $99
                dc.b $98, $1F, $20
                dc.b $B9
                dc.b $7C, $91, $31
                dc.b $11
                dc.b $14, $22, $60
                dc.b $7B ; {
                dc.b $5D, $32, $81
                dc.b $11
                dc.b $27, $30, $4E
                dc.b $20
                dc.b $F0, $A9, $30
                dc.b $15
                dc.b $91, $29, $E0
                dc.b $8F
                dc.b $30, $98, $11
                dc.b $1B
                dc.b $BB, $22, $2A
                dc.b $30 ; 0
                dc.b 1, $13, $30
                dc.b $83
                dc.b $90, $5F, $40
                dc.b $A3
                dc.b 2, $71, $3B
                dc.b $90
                dc.b $50, $9F, $E0
                dc.b $C9
                dc.b $39, $C4, $30
                dc.b $9F
                dc.b $60, $93, $D9
                dc.b $31 ; 1
                dc.b $A9, $BE, $E1
                dc.b $40 ; @
                dc.b $81, $A2, $84
                dc.b $6B ; k
                dc.b 5, $A6, $5D
                dc.b $42 ; B
                dc.b $FF, $10, $BE
                dc.b $C0
                dc.b $B9, $AD, $B0
                dc.b $21 ; !
                dc.b $77, $79, $76
                dc.b $B6
                dc.b $30, 6, $30
                dc.b $B6
                dc.b $31, $87, 9
                dc.b $46 ; F
                dc.b $DD, $31, $F8
                dc.b $C8
                dc.b $31, $23, $4F
                dc.b $34 ; 4
                dc.b $47, $11, $DD
                dc.b $CC
                dc.b $C5, $D5, $45
                dc.b $43 ; C
                dc.b $57, $D0, $C4
                dc.b $56 ; V
                dc.b $D1, $F9, $52
                dc.b $4D ; M
                dc.b $42
                dcb.b 2,$53
                dc.b $40 ; @
                dc.b $25, $66, $55
                dc.b $40 ; @
                dc.b $36, $54, $41
                dc.b $5B ; [
                dc.b $40, $55, $3E
                dc.b $11
                dc.b $FB
                dc.b $34 ; 4
                dc.b $88
                dc.b $9A
                dc.b $B0, $91, $B0
                dc.b $56 ; V
byte_82801:     dc.b $40, $63, $F5      ; DATA XREF: ROM:0008A9B4↓o
                dc.b $3A ; :
aRcqS:          dc.b 'RCq@S',0
                dc.b $5B
                dc.b $40 ; @
                dc.b $84, $48, $71
                dc.b $41 ; A
                dc.b $91, $4A, $72
                dc.b $4D ; M
                dc.b $6E, $41, $E0
                dc.b   0
                dc.b $AE, $40, 5
                dc.b $64 ; d
                dc.b $B4, $40, $36
                dc.b $63 ; c
                dc.b $41, $BA, $41
aO6iD:          dc.b '-O6I}D',0
                dc.b $5F
                dc.b $40 ; @
                dc.b $F9, $50, $E3
                dc.b $42 ; B
                dc.b $6A, $40, $4D
                dc.b $46 ; F
                dc.b $49, $42, $45
                dc.b $42 ; B
                dc.b $41, $42, $40
                dc.b $BD
                dc.b $E2
                dc.b $C1
                dc.b $AE
                dc.b $A0
                dc.b $4E, $C6, $3E
                dc.b $29 ; )
                dc.b $90, $33, $50
                dc.b $39 ; 9
                dc.b $F8, $90, 1
                dc.b $A3
                dc.b $F7, $91, $C5
                dc.b $30 ; 0
                dc.b $3E, $5F, $4F
                dc.b $5F ; _
                dc.b $60, $5F, $71
                dc.b $56 ; V
                dc.b 9, $A2, 0
                dc.b $19
                dc.b $46, $88, $5F
                dc.b $B2
                dc.b $5D, $F9, $84
                dc.b $AB
                dc.b $5F, $BC, $5F
                dc.b $CD
                dc.b $5F, $DE, $57
                dc.b   8
                dc.b $EA, $5F, $24
                dc.b $A3
                dc.b $5D, $61, $90
                dc.b   1
                dc.b $65, $C0, $F2
                dc.b  $C
                dc.b $61 ; a
                dc.b $80
                dc.b $80
                dc.b $C0
                dc.b $11, $64, $BF
                dc.b $F2
                dc.b $3D, $82, $42
                dc.b $E0
                dc.b $55, $C0, $2C
                dc.b $80
                dc.b $A, $BA, $2F
                dc.b   6
                dc.b $66, $B, $A6
                dc.b $86
                dc.b $B0, $AA, $2E
                dc.b $62 ; b
                dc.b $D0, 1, $12
                dc.b $35 ; 5
                dc.b $66, $9A, $3E
                dc.b $6A ; j
                dc.b $32, $61, 9
                dc.b $4E ; N
                dc.b $61, $74, $30
                dc.b $52 ; R
                dc.b $60, $78, $7F
                dc.b $62 ; b
                dc.b $1B, $34, $23
                dc.b $66 ; f
                dc.b 7, $77, $B
                dc.b $A7
                dc.b $C6, $D0, $90
                dc.b   7
                dc.b $30, $6F, $61
                dc.b $90
                dc.b 1, $75, $66
                dc.b $9A
aJra:           dc.b '~jra',9,0
                dc.b $8E
                dc.b $61 ; a
                dc.b $55, $60, $92
                dc.b $60 ; `
                dc.b $59, $68, $6C
                dc.b $7B ; {
                dc.b $A8, $21, $8E
                dc.b $C0
                dc.b $9D, $C1, $25
                dc.b $AE
                dc.b $B6, $61, $EE
                dc.b $BA
                dc.b $61, $C0, $11
                dc.b  $A
                dc.b $F4, $20, $52
                dc.b $C0
                dc.b $AD, $E9, $C6
                dc.b $60 ; `
                dc.b $EE, $90, $BA
                dc.b $61 ; a
                dc.b $90, $BE, $60
                dc.b $E9
                dc.b $10, $DC, $21
                dc.b $D3
                dc.b $62, $73, $A0
                dc.b $D9
                dc.b $62, $AA, $D1
                dc.b $21 ; !
                dc.b $31, $B1, $BC
                dc.b $10
                dc.b $88, $2D, $B1
                dc.b $30 ; 0
                dc.b $30, $EB, $61
                dc.b   9
                dc.b $47, $B0, $2F
                dc.b $31 ; 1
                dc.b $C0, $62, $EA
                dc.b $C2
                dc.b $AD, $21, $A9
                dc.b $D6
                dc.b $61, $72, $B0
                dc.b $98
                dc.b $E1, $DE, $61
                dc.b   0
                dc.b $E9, $D8, $A
                dc.b $72 ; r
                dc.b $62, $A6, $E4
                dc.b $F6
                dc.b 4, $27, $40
                dc.b $10
                dc.b 3, $72, $76
                dc.b $40 ; @
                dc.b $10, $42, $73
                dc.b $28 ; (
                dc.b $70, $37, $24
                dc.b $44 ; D
                dc.b $22, $70, $2B
                dc.b $34 ; 4
                dc.b $44, $26, $71
                dc.b $44 ; D
                dc.b $2A, $71, $44
                dc.b $2E ; .
                dc.b $71, $55, $72
                dc.b $55 ; U
                dc.b 4, $41, $71
                dc.b   3
                dc.b $5E, 1, $42
                dc.b   2
                dc.b $A1, $37, $20
                dc.b $72 ; r
                dc.b $AA, $46, $71
                dc.b $72 ; r
aJqsnq2qd6qdQdQdbq:dc.b 'JqsNq$2qD*6qD:qD>qDbqs{',0
                dc.b $D, $42, $3D
                dc.b $E3
                dc.b $9E, $E5, $52
                dc.l $2193739D, $2DD0221, $520070FF, $B6E90E88, $2DFFDDC4
                dc.l $C2BFD3B9, $99A008DF, $921AB03D, $909C1AE1, $F4D01030
                dc.l $C818418, $E2EB10C9, $2BE0E8A0, $281E3F7, $501500D
                dc.l $132D832A, $82C17500
                dc.b 0, $FF
