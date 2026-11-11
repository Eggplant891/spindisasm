; ---------------------------------------------------------------------------
; EmeraldPitch experiment: pitch bend when an emerald is collected
; spinball_modified.asm only.
; ---------------------------------------------------------------------------

TargetBank      =  $E

EmeraldPitch_PitchUpEmerald:
                jsr     (a3)
                lea     $30(sp),sp
                move.l  #off_7A120,d2   ; Score 500,000 points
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

                ; Pitch up the first 3 channels (only uses 3 afaik)
                move.l  d1,-(sp)
                move.l  #0,-(sp)
                pea     (TargetBank).w
                jsr     GEMS_ApplyPitchBend
                lea     $A(sp),sp

                move.l  d1,-(sp)
                move.l  #1,-(sp)
                pea     (TargetBank).w
                jsr     GEMS_ApplyPitchBend
                lea     $A(sp),sp

                move.l  d1,-(sp)
                move.l  #2,-(sp)
                pea     (TargetBank).w
                jsr     GEMS_ApplyPitchBend
                lea     $A(sp),sp

                move.l  d1,-(sp)
                move.l  #3,-(sp)
                pea     (TargetBank).w
                jsr     GEMS_ApplyPitchBend
                lea     $A(sp),sp

                move.l  d1,-(sp)
                move.l  #4,-(sp)
                pea     (TargetBank).w
                jsr     GEMS_ApplyPitchBend
                lea     $A(sp),sp

                move.l  d1,-(sp)
                move.l  #5,-(sp)
                pea     (TargetBank).w
                jsr     GEMS_ApplyPitchBend
                lea     $A(sp),sp

                move.l  d1,-(sp)
                move.l  #6,-(sp)
                pea     (TargetBank).w
                jsr     GEMS_ApplyPitchBend
                lea     $A(sp),sp

                move.l  d1,-(sp)
                move.l  #7,-(sp)
                pea     (TargetBank).w
                jsr     GEMS_ApplyPitchBend
                lea     $A(sp),sp

                ; Return to main code
                movem.l (sp)+,d0-d2/a0
                jmp     EmeraldPitch_PitchUpEmerald_Return
