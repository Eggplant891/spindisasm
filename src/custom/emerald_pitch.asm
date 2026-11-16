; ---------------------------------------------------------------------------
; EmeraldPitch experiment: pitch bend when an emerald is collected
; spinball_modified.asm only.
; ---------------------------------------------------------------------------

TargetBank      =  $E

EmeraldPitch_PitchUpEmerald:
                movem.l d0-d2/a0,-(sp)
                ; Calculate how many emeralds collected to pitch up audio
                move.w  (s_current_player_index).l,d0 ; Current player index
                move.w  d0,d1       ;
                lsl.w   #2,d1       ;
                add.w   d1,d0       ; Calculate memory offset for player
                lsl.w   #4,d0       ;
                sub.w   d1,d0       ;

                movea.l #s_player_data_array+$47,a0 ; Player memory offset
                move.b  (a0,d0.w),d0 ; Current player emeralds collected
                ext.w   d0
                move.w  (s_current_level).l,d1      ; Current level
                movea.l #rom_level_data_num_emeralds_array,a0  ; Level Emerald totals table
                move.b  (a0,d1.w),d2        ; Emerald total for this level
                ext.w   d2
                sub.w   d0,d2
                ; d0 => Num emeralds collected
                ; d2 => Num emeralds remaining
                ; d1 => Pitch to set
                move.l  #$100,d1
                subi.w  #1,d0
                mulu.w  d0,d1

                ; Play Emerald Collected Audio
                pea     (TargetBank).w
                jsr     GEMS_PlayJingle
                addq.l  #4,sp
                moveq   #0,d2
@pitch_bend_loop:
                move.l  d1,-(sp)
                move.l  d2,-(sp)
                pea     (TargetBank).w
                jsr     GEMS_ApplyPitchBend
                lea     $C(sp),sp
                addq.w  #1,d2
                cmpi.w  #8,d2
                blt.s   @pitch_bend_loop
                movem.l (sp)+,d0-d2/a0
                jmp     EmeraldPitch_PitchUpEmerald_Return
