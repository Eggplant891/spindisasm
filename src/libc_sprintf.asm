; C library: sprintf() (handles %%, %d and %s only)

; =============== S U B R O U T I N E =======================================

; void Util_sprintf(char *outputBuffer, char *formatString, ...);
; A specialized version that only handles %%, %d, and %s with no special flags.

Util_sprintf:                                ; CODE XREF: Level_TriggerOSDMessage+140↓p
                                        ; Level_TriggerOSDMessage+ADE↓p ...

sp_outputBuffer =  4
sp_formatString =  8
sp_firstArg     =  $C

                movem.l a2-a4,-(sp)
                movea.l $C+sp_outputBuffer(sp),a2
                movea.l $C+sp_formatString(sp),a3
                lea     $C+sp_firstArg(sp),a4

sprintfLoop:                            ; CODE XREF: Util_sprintf+1C↓j
                                        ; Util_sprintf+34↓j ...
                move.b  (a3)+,d0
                beq.s   Endsprintf
                cmpi.b  #$25,d0 ; '%'
                beq.s   sprintfPrintCode

sprintfPrintChar:                       ; CODE XREF: Util_sprintf+24↓j
                move.b  d0,(a2)+
                bra.s   sprintfLoop
; ---------------------------------------------------------------------------

sprintfPrintCode:                       ; CODE XREF: Util_sprintf+18↑j
                move.b  (a3)+,d0
                cmpi.b  #$25,d0 ; '%'
                beq.s   sprintfPrintChar
                cmpi.b  #$73,d0 ; 's'
                bne.s   sprintfNotStr   ; aka sprintfPrintInt
                movea.l (a4)+,a0

sprintfPrintStr:                        ; CODE XREF: Util_sprintf+30↓j
                move.b  (a0)+,(a2)+
                bne.s   sprintfPrintStr
                subq.l  #1,a2
                bra.s   sprintfLoop
; ---------------------------------------------------------------------------

sprintfNotStr:                          ; CODE XREF: Util_sprintf+2A↑j
                move.l  a2,-(sp)        ; aka sprintfPrintInt
                move.l  (a4)+,-(sp)
                jsr     Util_NumberToAsciiString_2    ; why does this subroutine have to jump over that block
                addq.l  #8,sp
                adda.w  d0,a2
                bra.s   sprintfLoop
; ---------------------------------------------------------------------------

Endsprintf:                             ; CODE XREF: Util_sprintf+12↑j
                move.b  d0,(a2)
                movem.l (sp)+,a2-a4
                rts
; End of function Util_sprintf
