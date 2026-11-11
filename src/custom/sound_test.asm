; ---------------------------------------------------------------------------
; Sound test display (PrintSoundTest)
; spinball_modified.asm only.
; ---------------------------------------------------------------------------

                align $2
str_SoundTest:  dc.b 'SOUND TEST  %s%s',0
                align $2
str_hex_strings:dc.b '0',0
                dc.b '1',0
                dc.b '2',0
                dc.b '3',0
                dc.b '4',0
                dc.b '5',0
                dc.b '6',0
                dc.b '7',0
                dc.b '8',0
                dc.b '9',0
                dc.b 'A',0
                dc.b 'B',0
                dc.b 'C',0
                dc.b 'D',0
                dc.b 'E',0
                dc.b 'F',0

PrintSoundTest:
                movem.l d0-d7/a0-a7,-(sp)
                clr.l d1
                move.b ($FF0A00), d1
                andi.b #$F0, d1
                asr.b #$04, d1
                asl.b #$01, d1

                clr.l d2
                move.b ($FF0A00), d2
                andi.b #$0F, d2
                asl.b #$01, d2

                lea str_hex_strings, a2
                move.l a2, d4
                ext.w d2
                ext.l d2
                add d2, d4
                movea.l d4, a2

                lea str_hex_strings, a1
                move.l a1, d3
                ext.w d1
                ext.l d1
                add d1, d3
                movea.l d3, a1

                movea.l #$FF0A60, a5

                move.l  a2,-(sp)
                move.l  a1,-(sp)
                pea     (str_SoundTest).l
                move.l  a5,-(sp)
                jsr     Util_sprintf
                lea     ($10, sp),sp

                movem.l (sp)+,d0-d7/a0-a7
                rts
