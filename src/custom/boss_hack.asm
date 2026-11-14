; ---------------------------------------------------------------------------
; Boss hack (bosshack)
; spinball_modified.asm only.
; ---------------------------------------------------------------------------

bosshack:
                clr.w   (s_frame_counter).l
                move.l  #4,-(sp)
                jsr     GEMS_StartSong
                lea     ($4,sp),sp
                nop
                clr.b   (s_level_completion_in_progress).l
                jmp bosshackreturn
