; ---------------------------------------------------------------------------
; New jump physics: launch X velocity from the player's X velocity
; spinball_modified.asm only.
; ---------------------------------------------------------------------------

new_jump_physics:
                ; pea     (unk_4000).w
                ; pea     (off_50).w
                move.l  D7,-8(sp)            ; Defensively maintaining register states since this is a hack
                clr.l   D7
                move.w  ($FF5776),D7         ; Get player X velocity (major unit only atm)
                lsl.w   #8, D7
                lsl.w   #3, D7               ; << 11 bits to move over 3 bytes i.e. 000D -> D000, then divide by 2
                neg.w   D7                   ; X Velocities are flipped when calling Launch function
                addi.w  #$4000,D7            ; $4000 is the neutral X velocity value for launches
                move.l  D7,-(sp)             ; Push new launch X velocity value
                move.l  -4(sp),D7            ; Rescue original D7 register value
                move.l  #$50,-(sp)           ; Original value of $50
                jmp new_jump_physics_return
