; ---------------------------------------------------------------------------
; GEMS sequence bank (the songs) of the Aug 1993 prototype, with song $00's
; two out-of-range DAC notes fixed (src/gems/aug_1993_fixed/seq_00.asm).
; Built with PROTO_AUG_GEMS + FEATURE_AUG_GEMS_DAC_FIX. Offsets only, no ROM
; addresses. A hand-made copy of sequences_aug_1993.asm: keep them in step.
; The offset table, each song's channel table, then the channel data, one
; file per song in src/gems/aug_1993/ (same labels as the USA bank).
; ---------------------------------------------------------------------------

rom_GEMS_Sequences:
                gems_offset GEMS_Seq00
                gems_offset GEMS_Seq01
                gems_offset GEMS_Seq02
                gems_offset GEMS_Seq03
                gems_offset GEMS_Seq04
                gems_offset GEMS_Seq05
                gems_offset GEMS_Seq06
                gems_offset GEMS_Seq07
                gems_offset GEMS_Seq08
                gems_offset GEMS_Seq09
                gems_offset GEMS_Seq0A
                gems_offset GEMS_Seq0B
                gems_offset GEMS_Seq0C
                gems_offset GEMS_Seq0D
                gems_offset GEMS_Seq0E
                gems_offset GEMS_Seq0F
                gems_offset GEMS_Seq10
                gems_offset GEMS_Seq11
                gems_offset GEMS_Seq12
                gems_offset GEMS_Seq13
                gems_offset GEMS_Seq14
                gems_offset GEMS_Seq15
                gems_offset GEMS_Seq16
                gems_offset GEMS_Seq17
                gems_offset GEMS_Seq18
                gems_offset GEMS_Seq19
                gems_offset GEMS_Seq1A
                gems_offset GEMS_Seq1B
                gems_offset GEMS_Seq1C
                gems_offset GEMS_Seq1D
                gems_offset GEMS_Seq1E
                gems_offset GEMS_Seq1F
                gems_offset GEMS_Seq20
                gems_offset GEMS_Seq21
                gems_offset GEMS_Seq22
                gems_offset GEMS_Seq23
                gems_offset GEMS_Seq24
                gems_offset GEMS_Seq25
                gems_offset GEMS_Seq26
                gems_offset GEMS_Seq27
                gems_offset GEMS_Seq28
                gems_offset GEMS_Seq29
                gems_offset GEMS_Seq2A
                gems_offset GEMS_Seq2B
                gems_offset GEMS_Seq2C
                gems_offset GEMS_Seq2D
                gems_offset GEMS_Seq2E
                gems_offset GEMS_Seq2F
                gems_offset GEMS_Seq30
                gems_offset GEMS_Seq31
                gems_offset GEMS_Seq32
                gems_offset GEMS_Seq33
                gems_offset GEMS_Seq34
                gems_offset GEMS_Seq35
                gems_offset GEMS_Seq36
                gems_offset GEMS_Seq37
                gems_offset GEMS_Seq38
                gems_offset GEMS_Seq39
                gems_offset GEMS_Seq3A
                gems_offset GEMS_Seq3B
                gems_offset GEMS_Seq3C
                gems_offset GEMS_Seq3D
                gems_offset GEMS_Seq3E
                gems_offset GEMS_Seq3F
                gems_offset GEMS_Seq40
                gems_offset GEMS_Seq41
                gems_offset GEMS_Seq42
                gems_offset GEMS_Seq43
                gems_offset GEMS_Seq44
                gems_offset GEMS_Seq45
                gems_offset GEMS_Seq46
                gems_offset GEMS_Seq47
                gems_offset GEMS_Seq48
                gems_offset GEMS_Seq49
                gems_offset GEMS_Seq4A
                gems_offset GEMS_Seq4B
                gems_offset GEMS_Seq4C
                gems_offset GEMS_Seq4D
                gems_offset GEMS_Seq4E
                gems_offset GEMS_Seq4F
                gems_offset GEMS_Seq50
                gems_offset GEMS_Seq51
                gems_offset GEMS_Seq52
                gems_offset GEMS_Seq53
                gems_offset GEMS_Seq54
                gems_offset GEMS_Seq55
                gems_offset GEMS_Seq56
                gems_offset GEMS_Seq57
                gems_offset GEMS_Seq58
                gems_offset GEMS_Seq59
                gems_offset GEMS_Seq5A
                gems_offset GEMS_Seq5B
                gems_offset GEMS_Seq5C
                gems_offset GEMS_Seq5D
                gems_offset GEMS_Seq5E
                gems_offset GEMS_Seq5F
                gems_offset GEMS_Seq60
                gems_offset GEMS_Seq61
                gems_offset GEMS_Seq62
                gems_offset GEMS_Seq63
                gems_offset GEMS_Seq64
                gems_offset GEMS_Seq65
                gems_offset GEMS_Seq66
                gems_offset GEMS_Seq67
                gems_offset GEMS_Seq68
                gems_offset GEMS_Seq69
                gems_offset GEMS_Seq6A
                gems_offset GEMS_Seq6B
                gems_offset GEMS_Seq6C
                gems_offset GEMS_Seq6D
                gems_offset GEMS_Seq6E
                gems_offset GEMS_Seq6F
                gems_offset GEMS_Seq70
                gems_offset GEMS_Seq71
                gems_offset GEMS_Seq72
                gems_offset GEMS_Seq73
                gems_offset GEMS_Seq74
                gems_offset GEMS_Seq75
                gems_offset GEMS_Seq76
                gems_offset GEMS_Seq77
                gems_offset GEMS_Seq78
                gems_offset GEMS_Seq79
                gems_offset GEMS_Seq7A
                gems_offset GEMS_Seq7B
                gems_offset GEMS_Seq7C
                gems_offset GEMS_Seq7D

GEMS_Seq00:     dc.b    8
                gems_offset GEMS_Seq00_Ch0
                gems_offset GEMS_Seq00_Ch1
                gems_offset GEMS_Seq00_Ch2
                gems_offset GEMS_Seq00_Ch3
                gems_offset GEMS_Seq00_Ch4
                gems_offset GEMS_Seq00_Ch5
                gems_offset GEMS_Seq00_Ch6
                gems_offset GEMS_Seq00_Ch7
GEMS_Seq01:     dc.b    0
GEMS_Seq02:     dc.b    9
                gems_offset GEMS_Seq02_Ch0
                gems_offset GEMS_Seq02_Ch1
                gems_offset GEMS_Seq02_Ch2
                gems_offset GEMS_Seq02_Ch3
                gems_offset GEMS_Seq02_Ch4
                gems_offset GEMS_Seq02_Ch5
                gems_offset GEMS_Seq02_Ch6
                gems_offset GEMS_Seq02_Ch7
                gems_offset GEMS_Seq02_Ch8
GEMS_Seq03:     dc.b    0
GEMS_Seq04:     dc.b    11
                gems_offset GEMS_Seq04_Ch0
                gems_offset GEMS_Seq04_Ch1
                gems_offset GEMS_Seq04_Ch2
                gems_offset GEMS_Seq04_Ch3
                gems_offset GEMS_Seq04_Ch4
                gems_offset GEMS_Seq04_Ch5
                gems_offset GEMS_Seq04_Ch6
                gems_offset GEMS_Seq04_Ch7
                gems_offset GEMS_Seq04_Ch8
                gems_offset GEMS_Seq04_Ch9
                gems_offset GEMS_Seq04_Ch10
GEMS_Seq05:     dc.b    11
                gems_offset GEMS_Seq05_Ch0
                gems_offset GEMS_Seq05_Ch1
                gems_offset GEMS_Seq05_Ch2
                gems_offset GEMS_Seq05_Ch3
                gems_offset GEMS_Seq05_Ch4
                gems_offset GEMS_Seq05_Ch5
                gems_offset GEMS_Seq05_Ch6
                gems_offset GEMS_Seq05_Ch7
                gems_offset GEMS_Seq05_Ch8
                gems_offset GEMS_Seq05_Ch9
                gems_offset GEMS_Seq05_Ch10
GEMS_Seq06:     dc.b    0
GEMS_Seq07:     dc.b    8
                gems_offset GEMS_Seq07_Ch0
                gems_offset GEMS_Seq07_Ch1
                gems_offset GEMS_Seq07_Ch2
                gems_offset GEMS_Seq07_Ch3
                gems_offset GEMS_Seq07_Ch4
                gems_offset GEMS_Seq07_Ch5
                gems_offset GEMS_Seq07_Ch6
                gems_offset GEMS_Seq07_Ch7
GEMS_Seq08:     dc.b    6
                gems_offset GEMS_Seq08_Ch0
                gems_offset GEMS_Seq08_Ch1
                gems_offset GEMS_Seq08_Ch2
                gems_offset GEMS_Seq08_Ch3
                gems_offset GEMS_Seq08_Ch4
                gems_offset GEMS_Seq08_Ch5
GEMS_Seq09:     dc.b    9
                gems_offset GEMS_Seq09_Ch0
                gems_offset GEMS_Seq09_Ch1
                gems_offset GEMS_Seq09_Ch2
                gems_offset GEMS_Seq09_Ch3
                gems_offset GEMS_Seq09_Ch4
                gems_offset GEMS_Seq09_Ch5
                gems_offset GEMS_Seq09_Ch6
                gems_offset GEMS_Seq09_Ch7
                gems_offset GEMS_Seq09_Ch8
GEMS_Seq0A:     dc.b    0
GEMS_Seq0B:     dc.b    9
                gems_offset GEMS_Seq0B_Ch0
                gems_offset GEMS_Seq0B_Ch1
                gems_offset GEMS_Seq0B_Ch2
                gems_offset GEMS_Seq0B_Ch3
                gems_offset GEMS_Seq0B_Ch4
                gems_offset GEMS_Seq0B_Ch5
                gems_offset GEMS_Seq0B_Ch6
                gems_offset GEMS_Seq0B_Ch7
                gems_offset GEMS_Seq0B_Ch8
GEMS_Seq0C:     dc.b    6
                gems_offset GEMS_Seq0C_Ch0
                gems_offset GEMS_Seq0C_Ch1
                gems_offset GEMS_Seq0C_Ch2
                gems_offset GEMS_Seq0C_Ch3
                gems_offset GEMS_Seq0C_Ch4
                gems_offset GEMS_Seq0C_Ch5
GEMS_Seq0D:     dc.b    4
                gems_offset GEMS_Seq0D_Ch0
                gems_offset GEMS_Seq0D_Ch1
                gems_offset GEMS_Seq0D_Ch2
                gems_offset GEMS_Seq0D_Ch3
GEMS_Seq0E:     dc.b    5
                gems_offset GEMS_Seq0E_Ch0
                gems_offset GEMS_Seq0E_Ch1
                gems_offset GEMS_Seq0E_Ch2
                gems_offset GEMS_Seq0E_Ch3
                gems_offset GEMS_Seq0E_Ch4
GEMS_Seq0F:     dc.b    0
GEMS_Seq10:     dc.b    10
                gems_offset GEMS_Seq10_Ch0
                gems_offset GEMS_Seq10_Ch1
                gems_offset GEMS_Seq10_Ch2
                gems_offset GEMS_Seq10_Ch3
                gems_offset GEMS_Seq10_Ch4
                gems_offset GEMS_Seq10_Ch5
                gems_offset GEMS_Seq10_Ch6
                gems_offset GEMS_Seq10_Ch7
                gems_offset GEMS_Seq10_Ch8
                gems_offset GEMS_Seq10_Ch9
GEMS_Seq11:     dc.b    6
                gems_offset GEMS_Seq11_Ch0
                gems_offset GEMS_Seq11_Ch1
                gems_offset GEMS_Seq11_Ch2
                gems_offset GEMS_Seq11_Ch3
                gems_offset GEMS_Seq11_Ch4
                gems_offset GEMS_Seq11_Ch5
GEMS_Seq12:     dc.b    4
                gems_offset GEMS_Seq12_Ch0
                gems_offset GEMS_Seq12_Ch1
                gems_offset GEMS_Seq12_Ch2
                gems_offset GEMS_Seq12_Ch3
GEMS_Seq13:     dc.b    6
                gems_offset GEMS_Seq13_Ch0
                gems_offset GEMS_Seq13_Ch1
                gems_offset GEMS_Seq13_Ch2
                gems_offset GEMS_Seq13_Ch3
                gems_offset GEMS_Seq13_Ch4
                gems_offset GEMS_Seq13_Ch5
GEMS_Seq14:     dc.b    3
                gems_offset GEMS_Seq14_Ch0
                gems_offset GEMS_Seq14_Ch1
                gems_offset GEMS_Seq14_Ch2
GEMS_Seq15:     dc.b    6
                gems_offset GEMS_Seq15_Ch0
                gems_offset GEMS_Seq15_Ch1
                gems_offset GEMS_Seq15_Ch2
                gems_offset GEMS_Seq15_Ch3
                gems_offset GEMS_Seq15_Ch4
                gems_offset GEMS_Seq15_Ch5
GEMS_Seq16:     dc.b    13
                gems_offset GEMS_Seq16_Ch0
                gems_offset GEMS_Seq16_Ch1
                gems_offset GEMS_Seq16_Ch2
                gems_offset GEMS_Seq16_Ch3
                gems_offset GEMS_Seq16_Ch4
                gems_offset GEMS_Seq16_Ch5
                gems_offset GEMS_Seq16_Ch6
                gems_offset GEMS_Seq16_Ch7
                gems_offset GEMS_Seq16_Ch8
                gems_offset GEMS_Seq16_Ch9
                gems_offset GEMS_Seq16_Ch10
                gems_offset GEMS_Seq16_Ch11
                gems_offset GEMS_Seq16_Ch12
GEMS_Seq17:     dc.b    1
                gems_offset GEMS_Seq17_Ch0
GEMS_Seq18:     dc.b    0
GEMS_Seq19:     dc.b    0
GEMS_Seq1A:     dc.b    1
                gems_offset GEMS_Seq1A_Ch0
GEMS_Seq1B:     dc.b    0
GEMS_Seq1C:     dc.b    0
GEMS_Seq1D:     dc.b    0
GEMS_Seq1E:     dc.b    0
GEMS_Seq1F:     dc.b    0
GEMS_Seq20:     dc.b    0
GEMS_Seq21:     dc.b    0
GEMS_Seq22:     dc.b    0
GEMS_Seq23:     dc.b    0
GEMS_Seq24:     dc.b    0
GEMS_Seq25:     dc.b    0
GEMS_Seq26:     dc.b    0
GEMS_Seq27:     dc.b    0
GEMS_Seq28:     dc.b    0
GEMS_Seq29:     dc.b    4
                gems_offset GEMS_Seq29_Ch0
                gems_offset GEMS_Seq29_Ch1
                gems_offset GEMS_Seq29_Ch2
                gems_offset GEMS_Seq29_Ch3
GEMS_Seq2A:     dc.b    2
                gems_offset GEMS_Seq2A_Ch0
                gems_offset GEMS_Seq2A_Ch1
GEMS_Seq2B:     dc.b    1
                gems_offset GEMS_Seq2B_Ch0
GEMS_Seq2C:     dc.b    1
                gems_offset GEMS_Seq2C_Ch0
GEMS_Seq2D:     dc.b    1
                gems_offset GEMS_Seq2D_Ch0
GEMS_Seq2E:     dc.b    1
                gems_offset GEMS_Seq2E_Ch0
GEMS_Seq2F:     dc.b    3
                gems_offset GEMS_Seq2F_Ch0
                gems_offset GEMS_Seq2F_Ch1
                gems_offset GEMS_Seq2F_Ch2
GEMS_Seq30:     dc.b    4
                gems_offset GEMS_Seq30_Ch0
                gems_offset GEMS_Seq30_Ch1
                gems_offset GEMS_Seq30_Ch2
                gems_offset GEMS_Seq30_Ch3
GEMS_Seq31:     dc.b    1
                gems_offset GEMS_Seq31_Ch0
GEMS_Seq32:     dc.b    0
GEMS_Seq33:     dc.b    6
                gems_offset GEMS_Seq33_Ch0
                gems_offset GEMS_Seq33_Ch1
                gems_offset GEMS_Seq33_Ch2
                gems_offset GEMS_Seq33_Ch3
                gems_offset GEMS_Seq33_Ch4
                gems_offset GEMS_Seq33_Ch5
GEMS_Seq34:     dc.b    2
                gems_offset GEMS_Seq34_Ch0
                gems_offset GEMS_Seq34_Ch1
GEMS_Seq35:     dc.b    2
                gems_offset GEMS_Seq35_Ch0
                gems_offset GEMS_Seq35_Ch1
GEMS_Seq36:     dc.b    3
                gems_offset GEMS_Seq36_Ch0
                gems_offset GEMS_Seq36_Ch1
                gems_offset GEMS_Seq36_Ch2
GEMS_Seq37:     dc.b    1
                gems_offset GEMS_Seq37_Ch0
GEMS_Seq38:     dc.b    2
                gems_offset GEMS_Seq38_Ch0
                gems_offset GEMS_Seq38_Ch1
GEMS_Seq39:     dc.b    1
                gems_offset GEMS_Seq39_Ch0
GEMS_Seq3A:     dc.b    4
                gems_offset GEMS_Seq3A_Ch0
                gems_offset GEMS_Seq3A_Ch1
                gems_offset GEMS_Seq3A_Ch2
                gems_offset GEMS_Seq3A_Ch3
GEMS_Seq3B:     dc.b    1
                gems_offset GEMS_Seq3B_Ch0
GEMS_Seq3C:     dc.b    2
                gems_offset GEMS_Seq3C_Ch0
                gems_offset GEMS_Seq3C_Ch1
GEMS_Seq3D:     dc.b    2
                gems_offset GEMS_Seq3D_Ch0
                gems_offset GEMS_Seq3D_Ch1
GEMS_Seq3E:     dc.b    2
                gems_offset GEMS_Seq3E_Ch0
                gems_offset GEMS_Seq3E_Ch1
GEMS_Seq3F:     dc.b    1
                gems_offset GEMS_Seq3F_Ch0
GEMS_Seq40:     dc.b    1
                gems_offset GEMS_Seq40_Ch0
GEMS_Seq41:     dc.b    1
                gems_offset GEMS_Seq41_Ch0
GEMS_Seq42:     dc.b    0
GEMS_Seq43:     dc.b    0
GEMS_Seq44:     dc.b    0
GEMS_Seq45:     dc.b    1
                gems_offset GEMS_Seq45_Ch0
GEMS_Seq46:     dc.b    0
GEMS_Seq47:     dc.b    0
GEMS_Seq48:     dc.b    0
GEMS_Seq49:     dc.b    1
                gems_offset GEMS_Seq49_Ch0
GEMS_Seq4A:     dc.b    1
                gems_offset GEMS_Seq4A_Ch0
GEMS_Seq4B:     dc.b    1
                gems_offset GEMS_Seq4B_Ch0
GEMS_Seq4C:     dc.b    1
                gems_offset GEMS_Seq4C_Ch0
GEMS_Seq4D:     dc.b    0
GEMS_Seq4E:     dc.b    1
                gems_offset GEMS_Seq4E_Ch0
GEMS_Seq4F:     dc.b    0
GEMS_Seq50:     dc.b    1
                gems_offset GEMS_Seq50_Ch0
GEMS_Seq51:     dc.b    0
GEMS_Seq52:     dc.b    1
                gems_offset GEMS_Seq52_Ch0
GEMS_Seq53:     dc.b    1
                gems_offset GEMS_Seq53_Ch0
GEMS_Seq54:     dc.b    1
                gems_offset GEMS_Seq54_Ch0
GEMS_Seq55:     dc.b    0
GEMS_Seq56:     dc.b    0
GEMS_Seq57:     dc.b    1
                gems_offset GEMS_Seq57_Ch0
GEMS_Seq58:     dc.b    1
                gems_offset GEMS_Seq58_Ch0
GEMS_Seq59:     dc.b    0
GEMS_Seq5A:     dc.b    2
                gems_offset GEMS_Seq5A_Ch0
                gems_offset GEMS_Seq5A_Ch1
GEMS_Seq5B:     dc.b    1
                gems_offset GEMS_Seq5B_Ch0
GEMS_Seq5C:     dc.b    1
                gems_offset GEMS_Seq5C_Ch0
GEMS_Seq5D:     dc.b    3
                gems_offset GEMS_Seq5D_Ch0
                gems_offset GEMS_Seq5D_Ch1
                gems_offset GEMS_Seq5D_Ch2
GEMS_Seq5E:     dc.b    1
                gems_offset GEMS_Seq5E_Ch0
GEMS_Seq5F:     dc.b    1
                gems_offset GEMS_Seq5F_Ch0
GEMS_Seq60:     dc.b    1
                gems_offset GEMS_Seq60_Ch0
GEMS_Seq61:     dc.b    1
                gems_offset GEMS_Seq61_Ch0
GEMS_Seq62:     dc.b    1
                gems_offset GEMS_Seq62_Ch0
GEMS_Seq63:     dc.b    2
                gems_offset GEMS_Seq63_Ch0
                gems_offset GEMS_Seq63_Ch1
GEMS_Seq64:     dc.b    1
                gems_offset GEMS_Seq64_Ch0
GEMS_Seq65:     dc.b    1
                gems_offset GEMS_Seq65_Ch0
GEMS_Seq66:     dc.b    1
                gems_offset GEMS_Seq66_Ch0
GEMS_Seq67:     dc.b    2
                gems_offset GEMS_Seq67_Ch0
                gems_offset GEMS_Seq67_Ch1
GEMS_Seq68:     dc.b    1
                gems_offset GEMS_Seq68_Ch0
GEMS_Seq69:     dc.b    1
                gems_offset GEMS_Seq69_Ch0
GEMS_Seq6A:     dc.b    1
                gems_offset GEMS_Seq6A_Ch0
GEMS_Seq6B:     dc.b    1
                gems_offset GEMS_Seq6B_Ch0
GEMS_Seq6C:     dc.b    1
                gems_offset GEMS_Seq6C_Ch0
GEMS_Seq6D:     dc.b    2
                gems_offset GEMS_Seq6D_Ch0
                gems_offset GEMS_Seq6D_Ch1
GEMS_Seq6E:     dc.b    2
                gems_offset GEMS_Seq6E_Ch0
                gems_offset GEMS_Seq6E_Ch1
GEMS_Seq6F:     dc.b    1
                gems_offset GEMS_Seq6F_Ch0
GEMS_Seq70:     dc.b    2
                gems_offset GEMS_Seq70_Ch0
                gems_offset GEMS_Seq70_Ch1
GEMS_Seq71:     dc.b    0
GEMS_Seq72:     dc.b    1
                gems_offset GEMS_Seq72_Ch0
GEMS_Seq73:     dc.b    1
                gems_offset GEMS_Seq73_Ch0
GEMS_Seq74:     dc.b    0
GEMS_Seq75:     dc.b    1
                gems_offset GEMS_Seq75_Ch0
GEMS_Seq76:     dc.b    1
                gems_offset GEMS_Seq76_Ch0
GEMS_Seq77:     dc.b    1
                gems_offset GEMS_Seq77_Ch0
GEMS_Seq78:     dc.b    2
                gems_offset GEMS_Seq78_Ch0
                gems_offset GEMS_Seq78_Ch1
GEMS_Seq79:     dc.b    1
                gems_offset GEMS_Seq79_Ch0
GEMS_Seq7A:     dc.b    1
                gems_offset GEMS_Seq7A_Ch0
GEMS_Seq7B:     dc.b    1
                gems_offset GEMS_Seq7B_Ch0
GEMS_Seq7C:     dc.b    1
                gems_offset GEMS_Seq7C_Ch0
GEMS_Seq7D:     dc.b    1
                gems_offset GEMS_Seq7D_Ch0

                include "src/gems/aug_1993_fixed/seq_00.asm"   ; the two bad drum notes fixed
                include "src/gems/aug_1993/seq_02.asm"
                include "src/gems/aug_1993/seq_04.asm"
                include "src/gems/aug_1993/seq_05.asm"
                include "src/gems/aug_1993/seq_07.asm"
                include "src/gems/aug_1993/seq_08.asm"
                include "src/gems/aug_1993/seq_09.asm"
                include "src/gems/aug_1993/seq_0B.asm"
                include "src/gems/aug_1993/seq_0C.asm"
                include "src/gems/aug_1993/seq_0D.asm"
                include "src/gems/aug_1993/seq_0E.asm"
                include "src/gems/aug_1993/seq_10.asm"
                include "src/gems/aug_1993/seq_11.asm"
                include "src/gems/aug_1993/seq_12.asm"
                include "src/gems/aug_1993/seq_13.asm"
                include "src/gems/aug_1993/seq_14.asm"
                include "src/gems/aug_1993/seq_15.asm"
                include "src/gems/aug_1993/seq_16.asm"
                include "src/gems/aug_1993/seq_17.asm"
                include "src/gems/aug_1993/seq_1A.asm"
                include "src/gems/aug_1993/seq_29.asm"
                include "src/gems/aug_1993/seq_2A.asm"
                include "src/gems/aug_1993/seq_2B.asm"
                include "src/gems/aug_1993/seq_2C.asm"
                include "src/gems/aug_1993/seq_2D.asm"
                include "src/gems/aug_1993/seq_2E.asm"
                include "src/gems/aug_1993/seq_2F.asm"
                include "src/gems/aug_1993/seq_30.asm"
                include "src/gems/aug_1993/seq_31.asm"
                include "src/gems/aug_1993/seq_33.asm"
                include "src/gems/aug_1993/seq_34.asm"
                include "src/gems/aug_1993/seq_35.asm"
                include "src/gems/aug_1993/seq_36.asm"
                include "src/gems/aug_1993/seq_37.asm"
                include "src/gems/aug_1993/seq_38.asm"
                include "src/gems/aug_1993/seq_39.asm"
                include "src/gems/aug_1993/seq_3A.asm"
                include "src/gems/aug_1993/seq_3B.asm"
                include "src/gems/aug_1993/seq_3C.asm"
                include "src/gems/aug_1993/seq_3D.asm"
                include "src/gems/aug_1993/seq_3E.asm"
                include "src/gems/aug_1993/seq_3F.asm"
                include "src/gems/aug_1993/seq_40.asm"
                include "src/gems/aug_1993/seq_41.asm"
                include "src/gems/aug_1993/seq_45.asm"
                include "src/gems/aug_1993/seq_49.asm"
                include "src/gems/aug_1993/seq_4A.asm"
                include "src/gems/aug_1993/seq_4B.asm"
                include "src/gems/aug_1993/seq_4C.asm"
                include "src/gems/aug_1993/seq_4E.asm"
                include "src/gems/aug_1993/seq_50.asm"
                include "src/gems/aug_1993/seq_52.asm"
                include "src/gems/aug_1993/seq_53.asm"
                include "src/gems/aug_1993/seq_54.asm"
                include "src/gems/aug_1993/seq_57.asm"
                include "src/gems/aug_1993/seq_58.asm"
                include "src/gems/aug_1993/seq_5A.asm"
                include "src/gems/aug_1993/seq_5B.asm"
                include "src/gems/aug_1993/seq_5C.asm"
                include "src/gems/aug_1993/seq_5D.asm"
                include "src/gems/aug_1993/seq_5E.asm"
                include "src/gems/aug_1993/seq_5F.asm"
                include "src/gems/aug_1993/seq_60.asm"
                include "src/gems/aug_1993/seq_61.asm"
                include "src/gems/aug_1993/seq_62.asm"
                include "src/gems/aug_1993/seq_63.asm"
                include "src/gems/aug_1993/seq_64.asm"
                include "src/gems/aug_1993/seq_65.asm"
                include "src/gems/aug_1993/seq_66.asm"
                include "src/gems/aug_1993/seq_67.asm"
                include "src/gems/aug_1993/seq_68.asm"
                include "src/gems/aug_1993/seq_69.asm"
                include "src/gems/aug_1993/seq_6A.asm"
                include "src/gems/aug_1993/seq_6B.asm"
                include "src/gems/aug_1993/seq_6C.asm"
                include "src/gems/aug_1993/seq_6D.asm"
                include "src/gems/aug_1993/seq_6E.asm"
                include "src/gems/aug_1993/seq_6F.asm"
                include "src/gems/aug_1993/seq_70.asm"
                include "src/gems/aug_1993/seq_72.asm"
                include "src/gems/aug_1993/seq_73.asm"
                include "src/gems/aug_1993/seq_75.asm"
                include "src/gems/aug_1993/seq_76.asm"
                include "src/gems/aug_1993/seq_77.asm"
                include "src/gems/aug_1993/seq_78.asm"
                include "src/gems/aug_1993/seq_79.asm"
                include "src/gems/aug_1993/seq_7A.asm"
                include "src/gems/aug_1993/seq_7B.asm"
                include "src/gems/aug_1993/seq_7C.asm"
                include "src/gems/aug_1993/seq_7D.asm"
