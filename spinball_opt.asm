; ===========================================================================
; Performance optimisations for spinball_modified.asm
;
; Replacement routines placed in the extended ROM area. The original code
; jumps here from patched call sites in spinball_modified.asm.
; ===========================================================================

s_camera_x_pos = s_camera_x_pos ; $FF5754 + 2
s_camera_y_pos = s_camera_y_pos ; $FF55AA + 2

ROAU_sub_D65B0:
                movea.l a2,a1
                btst    #2,$22(a1)
                beq.s   ROAU_loc_D65BE

                ; inline of AnimObj_UpdatePosition_InlineForA1:
                moveq   #0,d0
                move.b  6(a1),d0
                move.l  d0,d1
                movea.l #s_animated_game_object_array,a0
                asl.w   #6,d0
                adda.w  d0,a0
                btst    #7,$22(a0)
                beq.s   ROAU_loc_D6590_for_sub_D65B0
                ori.w   #$8000,$22(a1)
                bra.w   ROAU_loc_D65BE
ROAU_loc_D6590_for_sub_D65B0:
                move.w  8(a0),d0
                add.w   $12(a1),d0
                move.w  d0,8(a1)
                move.w  $A(a0),d0
                add.w   $14(a1),d0
                move.w  d0,$A(a1)
                 ; END inline of AnimObj_UpdatePosition_InlineForA1:

ROAU_loc_D65BE:
                movea.l $3A(a1),a0
                move.w  $A(a1),d0
                add.w   $20(a1),d0
                sub.w   (s_camera_y_pos).l,d0
                move.w  d0,2(a0)
                move.w  8(a1),d0
                sub.w   (s_camera_x_pos).l,d0
                move.w  $1E(a1),d1
                btst    #6,$22(a1)
                beq.s   ROAU_loc_D65EC
                neg.w   d1

ROAU_loc_D65EC:
                add.w   d1,d0
                move.w  d0,(a0)
                move.w  $22(a1),d0
                andi.w  #$FFFE,d0
                move.w  d0,d1
                andi.w  #2,d0
                lsr.w   #1,d0
                or.w    d0,d1
                move.w  d1,$22(a1)
                move.w  $36(a1),d0
                lsr.w   #1,d0
                move.w  (a0),d1
                sub.w   d0,d1
                cmpi.w  #$140,d1
                bge.s   ROAU_loc_D6634
                add.w   d0,d1
                add.w   d0,d1
                blt.s   ROAU_loc_D6634
                move.w  2(a0),d0
                blt.s   ROAU_loc_D6634
                sub.w   $38(a1),d0
                cmpi.w  #$DF,d0
                bge.s   ROAU_loc_D6634
                ori.w   #2,$22(a1)
                rts
; ---------------------------------------------------------------------------

ROAU_loc_D6634:
                andi.w  #$FFFD,$22(a1)
                rts
; End of function ROAU_sub_D65B0

ROAU_AnimObj_UpdateFlags_ShouldRender:
                move.w  $22(a2),d0
                andi.w  #$FFFE,d0
                move.w  d0,d1
                andi.w  #2,d0
                lsr.w   #1,d0
                or.w    d0,d1
                move.w  d1,$22(a2)
                btst    #$A,d1
                beq.s   ROAU_loc_D6660
ROAU_sub_D656E: ; inline of AnimObj_UpdatePosition_InlineForA1:
                moveq   #0,d0
                move.b  6(a2),d0
                move.l  d0,d1
                movea.l #s_animated_game_object_array,a0
                asl.w   #6,d0
                adda.w  d0,a0
                btst    #7,$22(a0)
                beq.s   ROAU_loc_D6590
                ori.w   #$8000,$22(a2)
                bra.w   ROAU_loc_D6660
ROAU_loc_D6590:
                move.w  8(a0),d0
                add.w   $12(a2),d0
                move.w  d0,8(a2)
                move.w  $A(a0),d0
                add.w   $14(a2),d0
                move.w  d0,$A(a2)
                 ; END inline of AnimObj_UpdatePosition_InlineForA1:
ROAU_loc_D6660:                              ; CODE XREF: AnimObj_UpdateSprite+1E↑j
                movea.l $3A(a2),a0
                move.w  $A(a2),d0
                sub.w   a5,d0
                move.w  d0,2(a0)
                blt.s   ROAU_loc_D66A6
                sub.w   $38(a2),d0
                cmpi.w  #$DF,d0
                bge.s   ROAU_loc_D66A6
                move.w  8(a2),d1
                sub.w   a4,d1
                move.w  d1,(a0)
                move.w  $36(a2),d0
                lsr.w   #1,d0
                sub.w   d0,d1
                cmpi.w  #$140,d1
                bge.s   ROAU_loc_D66A6
                add.w   d0,d1
                add.w   d0,d1
                blt.s   ROAU_loc_D66A6
                ori.w   #2,$22(a2)
                rts
; ---------------------------------------------------------------------------

ROAU_loc_D66A6:                              ; CODE XREF: AnimObj_UpdateSprite+36↑j
                                        ; AnimObj_UpdateSprite+40↑j ...
                andi.w  #$FFFD,$22(a2)
                rts
; End of function AnimObj_UpdateSprite

s_camera_activation_bound_top = s_camera_activation_bound_top
s_camera_activation_bound_bottom = s_camera_activation_bound_bottom
s_camera_activation_bound_left = s_camera_activation_bound_left
s_camera_activation_bound_right = s_camera_activation_bound_right

ROAU_IsObjectInsideCameraActivationBorder:
                ; d4|d5 = CameraTop|CameraBottom
                ; d6|d7 = CameraLeft|CameraRight

                ; Top Camera Bounds
                move.l  8(a2),d1           ; Load position details: x_pos (upper word) y_pos (lower word) - Seems to be bottom of bbox
                cmp.w   d4,d1               ; if y_pos above screen top <= due to y-positive being downwards
                blt.s   ROAU_ReturnFalse

                move.l  $36(a2),d0          ; Load bbox details : bbox_width (upper word) bbox_height (lower word)

                ; Bottom Camera Bounds
                sub.w   d0,d1               ; bbox_height
                cmp.w   d5,d1
                bge.s   ROAU_ReturnFalse

                swap    d0                  ; swap to get bbox_width
                swap    d1                  ; swap to get x_pos

                lsr.w   #1,d0               ; x_pos is middle, so need half bbox_width
                sub.w   d0,d1               ; Get left side of bbox (subtract half the bbox width)

                ; Right Camera Bounds
                cmp.w   d7,d1               ; left side past the right bound => outside
                bgt.s   ROAU_ReturnFalse

                ; Left Camera Bounds
                add.w   d0,d1               ; move up 2 halves to get right-side of bbox
                add.w   d0,d1               ;
                cmp.w   d6,d1               ; right side before the left bound => outside
                bge.s   ROAU_ReturnTrue

ROAU_ReturnFalse:
                moveq   #0,d0               ; Set return to False
                rts


ROAU_ReturnTrue:
                moveq   #1,d0               ; Set return to True
                rts

RunOptimisedAnimationsUpdate:
                movem.l d2-d7/a1-a6,-(sp) ; Store registers

ROAU_Initialisation:
                move.w  (s_camera_y_pos).l,d0
                addi.w  #-$1A,d0
                move.w  d0,(s_camera_activation_bound_top).l
                move.w  (s_camera_y_pos).l,d0
                addi.w  #$112,d0
                move.w  d0,(s_camera_activation_bound_bottom).l
                move.w  (s_camera_x_pos).l,d0
                addi.w  #-$32,d0
                move.w  d0,(s_camera_activation_bound_left).l
                move.w  (s_camera_x_pos).l,d0
                addi.w  #$172,d0
                move.w  d0,(s_camera_activation_bound_right).l
                movea.l #s_animated_game_object_array,a2 ; #$FFAD24
                move.w  #$100,d2    ; animated object slots left to scan

                move.w (s_camera_activation_bound_top).l,d4
                move.w (s_camera_activation_bound_bottom).l,d5
                move.w (s_camera_activation_bound_left).l,d6
                move.w (s_camera_activation_bound_right).l,d7

                move.w (s_camera_x_pos).l,a4
                move.w (s_camera_y_pos).l,a5

; Find the next active slot. Bit 15 of the word at $24 (slot active) is the
; sign bit of the byte at $24. Eight slots are tested per pass, so an empty
; slot costs about 24 cycles; d2 = slots left after the one being processed.
ROAU_Scan:
                subq.w  #8,d2
                bmi.s   @fewer_than_8
                tst.b   $24(a2)
                bmi.s   @hit0
                tst.b   $64(a2)
                bmi.s   @hit1
                tst.b   $A4(a2)
                bmi.s   @hit2
                tst.b   $E4(a2)
                bmi.s   @hit3
                tst.b   $124(a2)
                bmi.s   @hit4
                tst.b   $164(a2)
                bmi.s   @hit5
                tst.b   $1A4(a2)
                bmi.s   @hit6
                tst.b   $1E4(a2)
                bmi.s   @hit7
                lea     $200(a2),a2
                bra.s   ROAU_Scan
@hit7:
                lea     $1C0(a2),a2
                bra.s   ROAU_LoopBegin
@hit6:
                lea     $180(a2),a2
                addq.w  #1,d2
                bra.s   ROAU_LoopBegin
@hit5:
                lea     $140(a2),a2
                addq.w  #2,d2
                bra.s   ROAU_LoopBegin
@hit4:
                lea     $100(a2),a2
                addq.w  #3,d2
                bra.s   ROAU_LoopBegin
@hit3:
                lea     $C0(a2),a2
                addq.w  #4,d2
                bra.s   ROAU_LoopBegin
@hit2:
                lea     $80(a2),a2
                addq.w  #5,d2
                bra.s   ROAU_LoopBegin
@hit1:
                lea     $40(a2),a2
                addq.w  #6,d2
                bra.s   ROAU_LoopBegin
@hit0:
                addq.w  #7,d2
                bra.s   ROAU_LoopBegin
@fewer_than_8:
                addq.w  #8,d2
@last:
                subq.w  #1,d2
                bmi.w   ROAU_ScanDone
                tst.b   $24(a2)
                bmi.s   ROAU_LoopBegin
                lea     $40(a2),a2
                bra.s   @last

ROAU_LoopBegin:                         ; a2 = active slot
                lea     $22(a2),a6
                movea.l $3A(a2),a3      ; game_sprite ptr
                tst.b   $2B(a2)
                beq.s   ROAU_loc_D57F6
                move.l  (a3),d3         ; cached screen xpos|ypos
                andi.w  #$FFF7,(a6)     ; (untimed objects clear it at ROAU_Untimed_Done)
                ; inline ROAU_IsObjectInsideCameraActivationBorder
                move.l  8(a2),d1                ; x|y (y = bottom of the bbox)
                cmp.w   d4,d1                   ; above the top bound?
                blt.s   @outside
                move.l  $36(a2),d0              ; width|height
                sub.w   d0,d1
                cmp.w   d5,d1                   ; below the bottom bound?
                bge.s   @outside
                swap    d0
                swap    d1
                lsr.w   #1,d0
                sub.w   d0,d1                   ; left side
                cmp.w   d7,d1                   ; past the right bound?
                bgt.s   @outside
                add.w   d0,d1
                add.w   d0,d1                   ; right side
                cmp.w   d6,d1                   ; before the left bound?
                bge.s   ROAU_loc_D57E2
@outside:
                move.w  (a6),d0
                btst.l  #$7,d0
                beq.s   ROAU_loc_D57EC

ROAU_loc_D57E2:
                bsr.w    ROAU_sub_D65B0

ROAU_loc_D57EC:
                ; AnimObj_UpdateTemporaries returns at once when none of flags
                ; $870 are set and the animation timer at $2A was not 0 (it only
                ; decrements it), so test that here and call it only otherwise
                move.w  (a6),d0
                andi.w  #$870,d0
                bne.s   @temps_call
                subq.b  #1,$2A(a2)
                bcc.s   ROAU_loc_D581A                  ; timer was not 0
                addq.b  #1,$2A(a2)                      ; it was 0: let the routine run
@temps_call:
                move.l  a2,-(sp)
                jsr     AnimObj_UpdateTemporaries
                nop
                addq.l  #4,sp
                bra.s   ROAU_loc_D581A
; ---------------------------------------------------------------------------

ROAU_loc_D57F6:
                ; Untimed object (most of them). Clearing bit 3 is deferred to
                ; ROAU_Untimed_Skip, where it is cleared together with bit 6:
                ; nothing in between reads it.
                cmpi.w  #$3FFF,8(a3)
                beq.s   ROAU_Untimed_Skip
                ; inline ROAU_IsObjectInsideCameraActivationBorder
                move.l  8(a2),d1                ; x|y (y = bottom of the bbox)
                cmp.w   d4,d1                   ; above the top bound?
                blt.s   ROAU_Untimed_Skip
                move.l  $36(a2),d0              ; width|height
                sub.w   d0,d1
                cmp.w   d5,d1                   ; below the bottom bound?
                bge.s   ROAU_Untimed_Skip
                swap    d0
                swap    d1
                lsr.w   #1,d0
                sub.w   d0,d1                   ; left side
                cmp.w   d7,d1                   ; past the right bound?
                bgt.s   ROAU_Untimed_Skip
                add.w   d0,d1
                add.w   d0,d1                   ; right side
                cmp.w   d6,d1                   ; before the left bound?
                blt.s   ROAU_Untimed_Skip
                move.l  (a3),d3         ; cached screen xpos|ypos
                bsr.w   ROAU_AnimObj_UpdateFlags_ShouldRender
                bra.s   ROAU_Untimed_Done

; Hidden or outside the camera border: nothing has written the game sprite
; in this pass, so its screen position is unchanged (the original's
; cmp.l (a3),d3 at ROAU_loc_D5834 is always equal here)
ROAU_Untimed_Skip:
                andi.w  #$FFB7,(a6)     ; bits 3 and 6, as at ROAU_Untimed_Done
                move.w  (a6),d0
                btst.l  #$7,d0
                bne.s   @call_ugs
                tst.w   d0
                bmi.w   ROAU_loc_D5878  ; $8000: reset
                bra.w   ROAU_loc_D5882
@call_ugs:
                move.l  (a3),d3         ; needed by the comparison after the call
                bra.s   ROAU_CallUpdateGameSprite

ROAU_Untimed_Done:
                andi.w  #$FFB7,(a6)     ; bit 3 (from ROAU_LoopBegin) and bit 6 (ROAU_loc_D581A)
                move.w  (a6),d0
                btst.l  #$7,d0
                bne.s   ROAU_CallUpdateGameSprite
                tst.w   d0
                bmi.w   ROAU_loc_D5878  ; $8000: reset
                cmp.l   (a3),d3
                beq.w   ROAU_loc_D5882  ; screen position unchanged
                bra.w   ROAU_loc_D5848

ROAU_loc_D581A:
                andi.w  #$FFBF,(a6)
                move.w  (a6),d0
                btst.l  #$7,d0
                beq.s   ROAU_loc_D5834
ROAU_CallUpdateGameSprite:
                move.l  a2,-(sp)
                jsr     AnimObj_UpdateGameSprite
                nop
                addq.l  #4,sp

ROAU_loc_D5834:
                move.w  (a6),d0
                btst.l  #$F,d0
                bne.s   ROAU_loc_D5878
                cmp.l   (a3),d3
                bne.s   ROAU_loc_D5848
                bra.s   ROAU_loc_D5882

ROAU_loc_D5848:
                move.w  (a6),d0
                btst.l  #$3,d0
                bne.s   ROAU_loc_D5882
                andi.w  #3,d0
                beq.s   ROAU_loc_D586E
                move.w  8(a3),d0
                move.l  d0,-(sp)
                move.l  a3,-(sp)
                jsr     GameSprite_Update
                addq.l  #8,sp
                bra.s   ROAU_loc_D5882
; ---------------------------------------------------------------------------

ROAU_loc_D586E:
                move.l  a3,-(sp)
                jsr     GameSprite_RefreshVDPSpriteData
                bra.s   ROAU_loc_D5880
; ---------------------------------------------------------------------------

ROAU_loc_D5878:
                move.l  a2,-(sp)
                jsr     AnimObj_Reset
                nop

ROAU_loc_D5880:
                addq.l  #4,sp

ROAU_loc_D5882:
                lea     $40(a2),a2  ; sizeof(AnimatedGameObj)
                bra.w   ROAU_Scan
ROAU_ScanDone:
                tst.b   (s_can_update_rings).l
                bne.s   ROAU_BranchException
                movem.l (sp)+,d2-d7/a1-a6        ; Restore registers
                jmp     ReturnFrom_RunOptimisedAnimationsUpdate
ROAU_BranchException:
                movem.l (sp)+,d2-d7/a1-a6        ; Restore registers
                jmp     loc_D589E
; End of function RunAnimatedObjectsUpdate

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

ROAU_RunUpdate_Rings:

var_24          = -$24
var_4           = -4

                link    a6,#-4
                movem.l d2-d7/a2-a5,-(sp)
                move.w  #$8F02,($C00004).l
                subq.b  #1,(s_ring_anim_frame_timer).l
                bne.s   @loc_FE7BA
                move.b  #4,(s_ring_anim_frame_timer).l
                addq.b  #1,(s_ring_anim_frame).l
                cmpi.b  #3,(s_ring_anim_frame).l
                bls.s   @loc_FE7BA
                clr.b   (s_ring_anim_frame).l

@loc_FE7BA:
                moveq   #0,d0
                move.b  (s_ring_anim_frame).l,d0
                movea.l #rom_ring_anim_frames,a0
                move.b  (a0,d0.l),d0
                andi.l  #$FF,d0
                add.w   d0,d0
                movea.l #s_ring_sprite_id_array,a0
                move.w  (a0,d0.w),d5
                moveq   #0,d0
                move.b  (s_ring_anim_frame).l,d0
                add.w   d0,d0
                movea.l #rom_ring_anim_xoffsets,a0
                move.w  (a0,d0.w),d3
                ; Camera activation bounds, packed: d6 = left|top, d7 = right|bottom
                move.w  (s_camera_activation_bound_left).l,d6
                swap    d6
                move.w  (s_camera_activation_bound_top).l,d6
                move.w  (s_camera_activation_bound_right).l,d7
                swap    d7
                move.w  (s_camera_activation_bound_bottom).l,d7
                movea.l #s_ring_obj_array,a2
                moveq   #0,d2
                move.b  (s_level_num_rings).l,d2
                subq.w  #1,d2
                bmi.w   @done
; ---------------------------------------------------------------------------

@loop:
                tst.b   6(a2)
                bne.w   @loc_FE942
                ; Test the bounds first: most rings are off screen, and those
                ; don't need the sprite pointer unless they still own a VDP sprite.
                move.l  2(a2),d0 ; Pack x-pos | y-pos together
                cmp.w   d6,d0                   ; top
                ble.w   @loc_FE926
                cmp.w   d7,d0                   ; bottom
                bge.w   @loc_FE926
                swap    d0 ; swap x-pos word for y-pos word
                move.l  d7,d1
                swap    d1
                cmp.w   d1,d0                   ; right
                bge.w   @loc_FE926
                move.l  d6,d1
                swap    d1
                cmp.w   d1,d0                   ; left
                ble.w   @loc_FE926
                moveq   #0,d0
                move.b  (a2),d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0                   ; * sizeof(GameSprite) ($2C)
                movea.l #s_active_sprite_array,a0
                lea     (a0,d0.w),a3
                lea     $E(a3),a5
                move.b  #1,1(a2)                ; ring may own a VDP sprite (byte 1 is otherwise unused)
                cmpi.b  #$FF,(a5)
                bne.s   @loc_FE86A
                jsr     GameSpriteList_DefragmentListQuestion
                move.b  d0,(a5)
@loc_FE86A:
                moveq   #0,d0
                move.b  (a5),d0
                lsl.w   #3,d0
                movea.l #s_loaded_vdp_sprites,a0
                lea     (a0,d0.w),a0
                move.l  a0,var_4(a6)
                move.w  2(a2),d0
                sub.w   (s_camera_x_pos).l,d0
                move.w  d0,(a3)
                move.w  4(a2),d0
                sub.w   (s_camera_y_pos).l,d0
                move.w  d0,2(a3)
                movea.l var_4(a6),a0
                move.b  #5,4(a0)
                tst.w   (s_alternating_sprite_buffer_index_question).l
                beq.s   @loc_FE8C8
                move.w  (s_sprite_buffer_B_size).l,d0
                addq.w  #1,(s_sprite_buffer_B_size).l
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                sub.w   d1,d0
                movea.l #s_sprite_buffer_B_unknown,a0
                bra.s   @loc_FE8E4
; ---------------------------------------------------------------------------

@loc_FE8C8:
                move.w  (s_sprite_buffer_A_size).l,d0
                addq.w  #1,(s_sprite_buffer_A_size).l
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                sub.w   d1,d0
                movea.l #s_sprite_buffer_A_unknown,a0

@loc_FE8E4:
                lea     (a0,d0.w),a0
                movea.l a0,a4
                moveq   #1,d0
                move.l  d0,(a4)
                moveq   #0,d0
                move.b  (a5),d0
                lsl.w   #3,d0
                addi.w  #-$800,d0
                move.w  d0,$C(a4)
                move.w  2(a3),d0
                addi.w  #$70,d0 ; 'p'
                move.w  d0,$E(a4)
                move.w  (a3),d0
                add.w   d3,d0
                addi.w  #$78,d0 ; 'x'
                move.w  d0,$14(a4)
                move.w  d5,$12(a4)
                movea.l var_4(a6),a0
                move.w  4(a3),2(a0)
                bra.w   @loc_FEA5E
; ---------------------------------------------------------------------------

@loc_FE926:
                tst.b   1(a2)                   ; no VDP sprite since it was last off screen?
                beq.w   @loc_FEA5E
                clr.b   1(a2)
                moveq   #0,d0
                move.b  (a2),d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0                   ; * sizeof(GameSprite) ($2C)
                movea.l #s_active_sprite_array,a0
                lea     $E(a0,d0.w),a5
                cmpi.b  #$FF,(a5)
                beq.w   @loc_FEA5E
                move.b  (a5),d0
                move.l  d0,-(sp)
                jsr     VDPSpriteArray_InitialiseEntry
                addq.l  #4,sp
                move.b  #$FF,(a5)
                bra.w   @loc_FEA5E
; ---------------------------------------------------------------------------

@loc_FE942:
                tst.b   7(a2)
                beq.w   @loc_FEA5E
                moveq   #0,d0
                move.b  (a2),d0
                move.l  d0,d1
                lsl.l   #2,d1
                add.l   d1,d0
                lsl.l   #3,d0
                add.l   d1,d0
                movea.l #s_active_sprite_array,a0
                adda.l  d0,a0
                movea.l a0,a3
                movea.l a3,a5
                moveq   #$E,d0
                adda.l  d0,a5
                moveq   #0,d0
                move.b  (a5),d0
                lsl.w   #3,d0
                movea.l #s_loaded_vdp_sprites,a0
                lea     (a0,d0.w),a0
                move.l  a0,var_4(a6)
                moveq   #0,d0
                move.b  7(a2),d0
                movea.l #rom_ring_collected_anim_frames,a0
                move.b  (a0,d0.w),d0
                andi.l  #$FF,d0
                add.w   d0,d0
                movea.l #$FF3CC0,a0
                move.w  (a0,d0.w),d4
                move.w  2(a2),d0
                sub.w   (s_camera_x_pos).l,d0
                move.w  d0,(a3)
                move.w  4(a2),d0
                sub.w   (s_camera_y_pos).l,d0
                move.w  d0,2(a3)
                movea.l var_4(a6),a0
                move.b  #5,4(a0)
                tst.w   (s_alternating_sprite_buffer_index_question).l
                beq.s   @loc_FE9E8
                move.w  (s_sprite_buffer_B_size).l,d0
                addq.w  #1,(s_sprite_buffer_B_size).l
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                sub.w   d1,d0
                movea.l #s_sprite_buffer_B_unknown,a0
                bra.s   @loc_FEA04
; ---------------------------------------------------------------------------

@loc_FE9E8:
                move.w  (s_sprite_buffer_A_size).l,d0
                addq.w  #1,(s_sprite_buffer_A_size).l
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                sub.w   d1,d0
                movea.l #s_sprite_buffer_A_unknown,a0

@loc_FEA04:
                lea     (a0,d0.w),a0
                movea.l a0,a4
                moveq   #1,d0
                move.l  d0,(a4)
                moveq   #0,d0
                move.b  (a5),d0
                lsl.w   #3,d0
                addi.w  #-$800,d0
                move.w  d0,$C(a4)
                move.w  2(a3),d0
                addi.w  #$70,d0 ; 'p'
                move.w  d0,$E(a4)
                move.w  (a3),d0
                add.w   d3,d0
                addi.w  #$78,d0 ; 'x'
                move.w  d0,$14(a4)
                move.w  d4,$12(a4)
                movea.l var_4(a6),a0
                move.w  4(a3),2(a0)
                subq.b  #1,7(a2)
                bne.s   @loc_FEA5E
                clr.b   (a2)
                move.b  (a5),d0
                move.l  d0,-(sp)
                jsr     VDPSpriteArray_InitialiseEntry
                addq.l  #4,sp
                clr.l   $A(a3)
                clr.b   7(a2)

@loc_FEA5E:
                addq.l  #8,a2
                dbf     d2,@loop
@done:
                movem.l (sp)+,d2-d7/a2-a5
                unlk    a6
                rts

GameSprite_UpdateVisible_Optimised:                              ; CODE XREF: LoadLevelTileData+9A↑p
                movem.l d2-d3/a2-a5,-(sp)
                moveq   #0,d2
                movea.l #s_animated_game_object_array,a2
                movea.l $24(a2),a3
                movea.l $3A(a2),a4
                movea.l $8(a4),a5

@loop:                         ; CODE XREF: GameSprite_UpdateVisible+4C↓j
                move.w  (a3),d3
                btst.l  #$F,d3
                beq.s   @loc_D5724
                btst.l  #$D,d3
                beq.s   @loc_D573A

@loc_D5724:                              ; CODE XREF: GameSprite_UpdateVisible+14↑j
                movea.l (a4),a0
                move.w  (a5),d0
                move.l  d0,-(sp)
                move.l  (a4),-(sp)
                jsr     GameSprite_Update
                addq.l  #8,sp

@loc_D573A:                              ; CODE XREF: GameSprite_UpdateVisible+1E↑j
                                        ; GameSprite_UpdateVisible+28↑j
                moveq   #$40,d0 ; '@'
                adda.l  d0,a2
                addq.l  #1,d2
                cmpi.l  #$100,d2 ; Animated obj iteration of some kind
                blt.s   @loop
                movem.l (sp)+,d2-d5/a2-a5
                jmp     GameSprite_UpdateVisible_Optimised_Return
; End of function GameSprite_Optimised_UpdateVisible
; End of function RunUpdate_Rings

CalculateCameraSectorIndicesOpt:
locals          = $8
bottom_right   = -$E
bottom_left    = -$10
top_right      = -$12
top_left       = -$14

                movem.l d5-d7,-(sp)

                movea.l #rom_level_data_camera_sector_data,a0   ; rom_level_data_camera_sector_data
                movea.l (a0,d0.w),a4    ; Current level camera sector data
                move.w  d4,d0           ; Camera Left
                ext.l   d0
                move.l  #$168,d1
                jsr     Math_Divide
                move.l  d0,d6           ; X-Sector index
                move.w  d2,d0           ; Camera Top
                ext.l   d0
                move.l  #$108,d1
                jsr     Math_Divide
                move.l  d0,d7           ; Y-Sector index
                add.l   d0,d0           ; *2 (2x) |
                add.l   d7,d0           ; +1 (3x) | Y-Sector * 6
                add.l   d0,d0           ; *2 (6x) |
                add.l   d6,d0           ; Add X-sector index offset (so (Y-sector * 6) + X-sector. Max width of level is 6 sectors.
                move.l  d0,d5
                clr.w   d0
                movea.l d5,a0
                move.b  (a4,a0.l),d0
                andi.l  #$FF,d0
                move.w  d0,top_left(a6)     ; camera_activation_sectors.top_left (left)

                addi.w  #$1,d5              ; +1 to sector to go from top-left to top-right
                movea.l d5,a0
                move.b  (a4,a0.l),d0
                andi.l  #$FF,d0
                move.w  d0,top_right(a6)    ; camera_activation_sectors.top_right (top)

                addi.w  #$5,d5              ; +5 to sector to go from top-right to bottom left (+6 is +1 Y sector. +5 is +1 Y sector and -1 X sector)
                movea.l d5,a0
                move.b  (a4,a0.l),d0
                andi.l  #$FF,d0
                move.w  d0,bottom_left(a6)   ; camera_activation_sectors.bottom_left (right)

                addi.w  #$1,d5              ; +1 to sector to go from bottom-left to bottom-right
                movea.l d5,a0
                move.b  (a4,a0.l),d0
                andi.l  #$FF,d0
                move.w  d0,bottom_right(a6)    ; camera_activation_sectors.y_max (bottom)

                movem.l (sp)+,d5-d7
                jmp     CalculateCameraSectorIndicesOpt_Return

; ---------------------------------------------------------------------------
; AnimObj_UpdateActivationStates replacement
;
; Same behaviour as the original C routine: find the camera activation
; sectors under the four corners of the (clamped) camera rectangle, clear the
; "activated" flag ($4000) on every object listed in them, then run the
; per-object update for each listed object that is dormant ($2000 set,
; $8000/$4000 clear). Differences are only in how it is computed:
; - 4 divs.w instead of 8 calls to Math_Divide
; - 16-bit index maths for the sector lists and s_game_object_array
; - the camera border test is inlined (it reads the bounds set by the
;   previous RunAnimatedObjectsUpdate, as the original does)
; ---------------------------------------------------------------------------

CAM_SECTOR_WIDTH        = $168          ; 360 px
CAM_SECTOR_HEIGHT       = $108          ; 264 px
CAM_SECTORS_PER_ROW     = 6
GAME_OBJ_SIZE           = $22           ; sizeof(GameObject)

AnimObj_UpdateActivationStates_Opt:
                movem.l d2-d7/a2-a6,-(sp)

                ; Camera rectangle, clamped as in the original
                move.w  (s_camera_y_pos).l,d2           ; top
                bpl.s   @top_ok
                clr.w   d2
@top_ok:
                move.w  (s_current_level_camera_max_y).l,d0
                addi.w  #$DF,d0
                move.w  (s_camera_y_pos).l,d3           ; bottom
                addi.w  #$DF,d3
                cmp.w   d0,d3
                ble.s   @bottom_ok
                move.w  d0,d3
@bottom_ok:
                move.w  (s_camera_x_pos).l,d4           ; left
                bpl.s   @left_ok
                clr.w   d4
@left_ok:
                move.w  (s_current_level_camera_max_x).l,d0
                addi.w  #$13F,d0
                move.w  (s_camera_x_pos).l,d5           ; right
                addi.w  #$13F,d5
                cmp.w   d0,d5
                ble.s   @right_ok
                move.w  d0,d5
@right_ok:
                ; Sector coordinates (signed division truncates towards zero, like
                ; Math_Divide). For 0-32767, x / 264 = (x * 993) >> 18 and
                ; x / 360 = (x * 11651) >> 22 exactly (checked for every value);
                ; negative values use divs. Only the low word is used afterwards.
                tst.w   d2
                bmi.s   @div_top
                mulu.w  #993,d2
                swap    d2
                lsr.w   #2,d2
                bra.s   @top_done
@div_top:
                ext.l   d2
                divs.w  #CAM_SECTOR_HEIGHT,d2
@top_done:
                tst.w   d3
                bmi.s   @div_bottom
                mulu.w  #993,d3
                swap    d3
                lsr.w   #2,d3
                bra.s   @bottom_done
@div_bottom:
                ext.l   d3
                divs.w  #CAM_SECTOR_HEIGHT,d3
@bottom_done:
                tst.w   d4
                bmi.s   @div_left
                mulu.w  #11651,d4
                swap    d4
                lsr.w   #6,d4
                bra.s   @left_done
@div_left:
                ext.l   d4
                divs.w  #CAM_SECTOR_WIDTH,d4
@left_done:
                tst.w   d5
                bmi.s   @div_right
                mulu.w  #11651,d5
                swap    d5
                lsr.w   #6,d5
                bra.s   @right_done
@div_right:
                ext.l   d5
                divs.w  #CAM_SECTOR_WIDTH,d5
@right_done:
                muls.w  #CAM_SECTORS_PER_ROW,d2         ; top row offset
                muls.w  #CAM_SECTORS_PER_ROW,d3         ; bottom row offset
                ext.l   d4
                ext.l   d5

                move.w  (s_current_level).l,d0
                lsl.w   #2,d0
                movea.l #rom_level_data_camera_sector_data,a0
                movea.l (a0,d0.w),a4                    ; a4 = sector map; list offsets index into it too

                ; d6-d7 = sector list offsets: TL|TR in d6, BL|BR in d7 (high|low word)
                moveq   #0,d0
                move.l  d2,d1
                add.l   d4,d1
                move.b  (a4,d1.l),d0                    ; top-left
                move.w  d0,d6
                swap    d6
                move.l  d2,d1
                add.l   d5,d1
                move.b  (a4,d1.l),d0                    ; top-right
                move.w  d0,d6
                move.l  d3,d1
                add.l   d4,d1
                move.b  (a4,d1.l),d0                    ; bottom-left
                move.w  d0,d7
                swap    d7
                move.l  d3,d1
                add.l   d5,d1
                move.b  (a4,d1.l),d0                    ; bottom-right
                move.w  d0,d7

                ; Build the list of sectors to visit on the stack, skipping the
                ; same repeats the original skips: TR if == TL; BL if == TR or TL;
                ; BR if == BL or TR.
                lea     -8(sp),sp
                movea.l sp,a0
                moveq   #0,d5                           ; number of sectors
                move.l  d6,d0
                swap    d0                              ; d0 = TL
                move.w  d0,(a0)+
                addq.w  #1,d5
                cmp.w   d6,d0                           ; TR == TL?
                beq.s   @skip_tr
                move.w  d6,(a0)+
                addq.w  #1,d5
@skip_tr:
                move.l  d7,d1
                swap    d1                              ; d1 = BL
                cmp.w   d6,d1                           ; BL == TR?
                beq.s   @skip_bl
                cmp.w   d0,d1                           ; BL == TL?
                beq.s   @skip_bl
                move.w  d1,(a0)+
                addq.w  #1,d5
@skip_bl:
                cmp.w   d1,d7                           ; BR == BL?
                beq.s   @skip_br
                cmp.w   d6,d7                           ; BR == TR?
                beq.s   @skip_br
                move.w  d7,(a0)+
                addq.w  #1,d5
@skip_br:
                movea.l #s_game_object_array,a5

                ; Pass 1: clear the activated flag on every listed object
                movea.l sp,a1
                move.w  d5,d4
                subq.w  #1,d4
@clear_sector:
                movea.w (a1)+,a0
                adda.l  a4,a0                           ; a0 = sector list: count, then object indices
                moveq   #0,d6
                move.b  (a0)+,d6
                subq.w  #1,d6
                bmi.s   @clear_next_sector
@clear_obj:
                moveq   #0,d0
                move.b  (a0)+,d0
                move.w  d0,d1
                lsl.w   #4,d0
                add.w   d1,d0
                add.w   d0,d0                           ; * GAME_OBJ_SIZE
                move.l  (a5,d0.w),d0                    ; GameObject.anim_obj_ptr
                beq.s   @clear_obj_next
                movea.l d0,a2
                andi.w  #$BFFF,$24(a2)
@clear_obj_next:
                dbf     d6,@clear_obj
@clear_next_sector:
                dbf     d4,@clear_sector

                ; Pass 2: activate and update the dormant objects.
                ; The callees are C routines that may clobber d0-d1/a0-a1, so
                ; the sector list pointer is kept in d5.
                move.w  d5,d7
                subq.w  #1,d7
                move.l  sp,d5
@act_sector:
                movea.l d5,a0
                movea.w (a0),a6
                addq.l  #2,d5
                adda.l  a4,a6
                moveq   #0,d6
                move.b  (a6)+,d6
                subq.w  #1,d6
                bmi.w   @act_next_sector
@act_obj:
                moveq   #0,d0
                move.b  (a6)+,d0
                move.w  d0,d1
                lsl.w   #4,d0
                add.w   d1,d0
                add.w   d0,d0                           ; * GAME_OBJ_SIZE
                move.l  (a5,d0.w),d0
                beq.w   @act_obj_next
                movea.l d0,a2
                move.w  $24(a2),d0
                move.w  d0,d1
                andi.w  #$C000,d1                       ; already active or activated this frame
                bne.w   @act_obj_next
                btst    #13,d0                          ; dormant object waiting for activation
                beq.w   @act_obj_next
                ori.w   #$4000,$24(a2)
                andi.w  #$FFF7,$22(a2)
                movea.l $3A(a2),a3                      ; game sprite
                move.l  (a3),d4                         ; cached screen x|y
                tst.b   $2B(a2)
                beq.s   @untimed
                ; inline @inside_camera
                move.w  $A(a2),d1
                cmp.w   (s_camera_activation_bound_top).l,d1
                blt.s   @not_inside_1
                sub.w   $38(a2),d1
                cmp.w   (s_camera_activation_bound_bottom).l,d1
                bge.s   @not_inside_1
                move.w  $36(a2),d0
                lsr.w   #1,d0
                move.w  8(a2),d1
                add.w   d0,d1
                cmp.w   (s_camera_activation_bound_left).l,d1
                blt.s   @not_inside_1
                sub.w   d0,d1
                sub.w   d0,d1
                cmp.w   (s_camera_activation_bound_right).l,d1
                ble.s   @update_pos
@not_inside_1:
                btst    #7,$23(a2)                      ; $22 & $80
                beq.s   @update_temps
@update_pos:
                move.l  a2,-(sp)
                jsr     AnimObj_UpdateFlagsAndPositions_2
                addq.l  #4,sp
@update_temps:
                move.w  $22(a2),d0                      ; early return of AnimObj_UpdateTemporaries,
                andi.w  #$870,d0                        ; tested here (see ROAU_loc_D57EC)
                bne.s   @temps_call
                subq.b  #1,$2A(a2)
                bcc.s   @after_update
                addq.b  #1,$2A(a2)
@temps_call:
                move.l  a2,-(sp)
                jsr     AnimObj_UpdateTemporaries
                addq.l  #4,sp
                bra.s   @after_update
@untimed:
                cmpi.w  #$3FFF,8(a3)
                beq.s   @after_update
                ; inline @inside_camera
                move.w  $A(a2),d1
                cmp.w   (s_camera_activation_bound_top).l,d1
                blt.s   @after_update
                sub.w   $38(a2),d1
                cmp.w   (s_camera_activation_bound_bottom).l,d1
                bge.s   @after_update
                move.w  $36(a2),d0
                lsr.w   #1,d0
                move.w  8(a2),d1
                add.w   d0,d1
                cmp.w   (s_camera_activation_bound_left).l,d1
                blt.s   @after_update
                sub.w   d0,d1
                sub.w   d0,d1
                cmp.w   (s_camera_activation_bound_right).l,d1
                bgt.s   @after_update
                move.l  a2,-(sp)
                jsr     AnimObj_UpdateSprite
                addq.l  #4,sp
@after_update:
                andi.w  #$FFBF,$22(a2)
                btst    #7,$23(a2)                      ; $22 & $80
                beq.s   @check_sprite
                move.l  a2,-(sp)
                jsr     AnimObj_UpdateGameSprite
                addq.l  #4,sp
@check_sprite:
                move.w  $22(a2),d0
                bmi.s   @reset                          ; $22 & $8000
                cmp.l   (a3),d4                         ; screen position unchanged?
                beq.s   @act_obj_next
                btst    #3,d0
                bne.s   @act_obj_next
                andi.w  #3,d0
                beq.s   @refresh
                moveq   #0,d0
                move.w  8(a3),d0
                move.l  d0,-(sp)
                move.l  a3,-(sp)
                jsr     GameSprite_Update
                addq.l  #8,sp
                bra.s   @act_obj_next
@refresh:
                move.l  a3,-(sp)
                jsr     GameSprite_RefreshVDPSpriteData
                addq.l  #4,sp
                bra.s   @act_obj_next
@reset:
                move.l  a2,-(sp)
                jsr     AnimObj_Reset
                addq.l  #4,sp
@act_obj_next:
                dbf     d6,@act_obj
@act_next_sector:
                dbf     d7,@act_sector

                lea     8(sp),sp
                movem.l (sp)+,d2-d7/a2-a6
                rts

; IsObjectInsideCameraActivationBorder for the object in a2.
; Returns d0 = 1 (Z clear) when inside, 0 (Z set) otherwise. Uses d0-d1.
@inside_camera:
                move.w  $A(a2),d1
                cmp.w   (s_camera_activation_bound_top).l,d1
                blt.s   @outside
                sub.w   $38(a2),d1
                cmp.w   (s_camera_activation_bound_bottom).l,d1
                bge.s   @outside
                move.w  $36(a2),d0
                lsr.w   #1,d0
                move.w  8(a2),d1
                add.w   d0,d1
                cmp.w   (s_camera_activation_bound_left).l,d1
                blt.s   @outside
                sub.w   d0,d1
                sub.w   d0,d1
                cmp.w   (s_camera_activation_bound_right).l,d1
                bgt.s   @outside
                moveq   #1,d0
                rts
@outside:
                moveq   #0,d0
                rts

; ---------------------------------------------------------------------------
; GameSprite_Update piece loop replacement
;
; Runs from loc_D7F82 inside GameSprite_Update (same stack frame), once the
; sprite's frame has a slot in the sprite frame pool. For every piece of the
; frame it culls the piece against the screen, allocates or frees its VDP
; sprite, and queues a sprite table write with the piece's screen position.
; This is the work repeated for every visible object whenever the camera
; scrolls. Same results as the original loop, with the piece record and
; per-piece values kept in registers and 16-bit maths. Returns to loc_D811E
; with d2 = pieces processed, as the original does.
; ---------------------------------------------------------------------------

; GameSprite_Update's frame variables
GSU_piece_ptr           = -4            ; var_4:  current piece record (x.w, y.w, h.b, w.b)
GSU_num_pieces          = -6            ; var_6
GSU_piece_y             = -8            ; var_8
GSU_buffer_size_ptr     = -$C           ; var_C/var_A: unused temporaries in the original loop
GSU_attributes          = -$E           ; var_E:  palette and flip bits
GSU_tile_index          = -$10          ; var_10
GSU_header              = $E            ; arg_6:  frame header, bit 15 = horizontal flip
SPRITE_CMD_SIZE         = $16

GameSprite_UpdatePieces_Opt:
                movea.l GSU_piece_ptr(a6),a3
                tst.w   (s_alternating_sprite_buffer_index_question).l
                beq.s   @buffer_a
                movea.l #s_sprite_buffer_B_unknown,a5
                move.l  #s_sprite_buffer_B_size,GSU_buffer_size_ptr(a6)
                bra.s   @start
@buffer_a:
                movea.l #s_sprite_buffer_A_unknown,a5
                move.l  #s_sprite_buffer_A_size,GSU_buffer_size_ptr(a6)
@start:
                clr.w   d2
                bra.w   @test

@piece:
                move.w  (a3)+,d3                        ; x offset
                move.w  (a3)+,GSU_piece_y(a6)           ; y offset
                move.b  (a3)+,d5                        ; height (px)
                ext.w   d5
                move.b  (a3)+,d6                        ; half width (px)
                ext.w   d6
                move.w  d6,d4
                add.w   d4,d4
                addq.w  #7,d4
                asr.w   #3,d4                           ; width in tiles
                move.w  d5,d7
                addq.w  #7,d7
                asr.w   #3,d7                           ; height in tiles
                tst.w   GSU_header(a6)
                bge.s   @no_flip
                neg.w   d3
                move.w  d4,d1
                lsl.w   #3,d1
                sub.w   d1,d3
@no_flip:
                lea     $E(a4,d2.w),a2                  ; this piece's VDP sprite slot
                tst.b   ($FF74E6).l                     ; culling disabled?
                bne.s   @on_screen
                move.w  (a4),d0
                add.w   d3,d0                           ; screen x
                cmpi.w  #$13F,d0
                bgt.w   @off_screen
                add.w   d6,d0
                add.w   d6,d0
                bmi.w   @off_screen
                move.w  2(a4),d0
                add.w   GSU_piece_y(a6),d0              ; screen y
                cmpi.w  #$DF,d0
                bgt.w   @off_screen
                add.w   d5,d0
                cmpi.w  #$18,d0
                ble.w   @off_screen
@on_screen:
                moveq   #0,d0
                move.b  (a2),d0
                cmpi.b  #$FF,d0
                bne.s   @have_slot
                jsr     GameSpriteList_DefragmentListQuestion
                move.b  d0,(a2)
                cmpi.b  #$FF,d0
                beq.w   @done                           ; out of VDP sprites
                andi.w  #$FF,d0
@have_slot:
                lsl.w   #3,d0
                movea.l #s_loaded_vdp_sprites,a1
                adda.w  d0,a1
                movea.l GSU_buffer_size_ptr(a6),a0
                move.w  (a0),d1
                addq.w  #1,(a0)
                mulu.w  #SPRITE_CMD_SIZE,d1
                lea     (a5,d1.w),a0                    ; queued sprite table write
                addi.w  #-$800,d0
                move.w  d0,$C(a0)                       ; VRAM address of the entry
                move.b  d4,d0
                lsl.b   #2,d0
                add.b   d7,d0
                subq.b  #5,d0
                move.b  d0,4(a1)                        ; sprite size
                moveq   #1,d0
                move.l  d0,(a0)
                move.w  2(a4),d0
                add.w   GSU_piece_y(a6),d0
                addi.w  #$80,d0
                move.w  d0,$E(a0)                       ; y
                move.w  4(a1),$10(a0)                   ; size and link
                move.w  GSU_tile_index(a6),d0
                add.w   GSU_attributes(a6),d0
                move.w  d0,$12(a0)                      ; tile and attributes
                move.w  (a4),d0
                add.w   d3,d0
                addi.w  #$80,d0
                move.w  d0,$14(a0)                      ; x
                move.w  4(a4),2(a1)
                bra.s   @next
@off_screen:
                moveq   #0,d0
                move.b  (a2),d0
                cmpi.b  #$FF,d0
                beq.s   @next
                move.l  d0,-(sp)
                jsr     VDPSpriteArray_InitialiseEntry  ; queues its own write, so the size is re-read each piece
                addq.l  #4,sp
                move.b  #$FF,(a2)
@next:
                move.w  d7,d0
                mulu.w  d4,d0
                add.w   d0,GSU_tile_index(a6)
                addq.w  #1,d2
@test:
                cmp.w   GSU_num_pieces(a6),d2
                blt.w   @piece
@done:
                ; Free the VDP sprites of slots past the last piece (new frame only),
                ; as the original loop at loc_D811E does
                tst.b   -$11(a6)                        ; var_11: same frame, slots kept
                bne.s   @keep
                moveq   #$13,d3
                sub.w   d2,d3                           ; slots left - 1
                bmi.s   @keep
                lea     $E(a4,d2.w),a2
@clear:
                cmpi.b  #$FF,(a2)+
                beq.s   @clear_next
                moveq   #0,d0
                move.b  -1(a2),d0
                move.l  d0,-(sp)
                jsr     VDPSpriteArray_InitialiseEntry
                addq.l  #4,sp
                move.b  #$FF,-1(a2)
@clear_next:
                dbf     d3,@clear
@keep:
                jmp     loc_D814C

; ---------------------------------------------------------------------------
; GameSprite_Update fast entry
;
; While the camera scrolls, almost every call is for a sprite whose
; animation frame is unchanged and already has its slot in the sprite frame
; pool: only the screen position changed. For that case this does the whole
; update here, in registers and without a stack frame: cull each piece,
; allocate or free its VDP sprite, and queue a sprite table write. Results
; are the same as the original. Any other call (new frame, no slot, refresh
; request, frame out of range) runs the original code unchanged.
;
; args: 4(sp) = GameSprite *, $A(sp) = frame header (bit 15 = h flip,
;       bit 14 = v flip, low 14 bits = frame)
; ---------------------------------------------------------------------------

GSF_header              = 0             ; locals on the stack
GSF_queue_base          = 2             ; long: start of this frame's sprite write queue
GSF_LOCALS              = 6

GameSprite_Update_Opt:
                movea.l 4(sp),a0
                move.l  $A(a0),d1                       ; frame asset
                beq.s   @return
                move.w  $A(sp),d0
                cmpi.w  #$3FFF,d0                       ; refresh request
                beq.s   @original
                andi.w  #$3FFF,d0
                cmpi.b  #$FF,$22(a0)                    ; no slot in the frame pool
                beq.s   @original
                move.w  8(a0),d1
                andi.w  #$3FFF,d1
                cmp.w   d1,d0                           ; different frame from last time
                bne.s   @original
                movea.l $A(a0),a1
                cmp.w   (a1),d0                         ; frame out of range: original returns
                bge.s   @original
                tst.b   ($FF74E6).l                     ; culling disabled: original
                bne.s   @original
                bra.s   @fast
@return:
                rts
@original:
                link    a6,#-$18
                movem.l d2-d7/a2-a5,-(sp)
                jmp     GameSprite_Update_Body

@fast:
                movem.l d2-d7/a2-a6,-(sp)
                lea     -GSF_LOCALS(sp),sp
                movea.l a0,a4                           ; a4 = GameSprite
                ; d0 = frame, a1 = frame asset
                move.w  4+GSF_LOCALS+4*11+6(sp),d1      ; header
                move.w  d1,GSF_header(sp)
                ; piece list offset: long table if asset flag bit 1, else word table
                andi.l  #$3FFF,d0
                btst    #1,3(a1)
                beq.s   @word_table
                add.l   d0,d0
                add.l   d0,d0
                move.l  4(a1,d0.l),d0
                bra.s   @have_offset
@word_table:
                add.l   d0,d0
                moveq   #0,d2
                move.w  4(a1,d0.l),d2
                move.l  d2,d0
@have_offset:
                lea     (a1,d0.l),a3                    ; frame: piece count, tile count, pieces
                move.w  (a3),d5                         ; d5 = pieces left
                addq.l  #4,a3                           ; a3 = first piece (x.w, y.w, h.b, w.b)
                ; palette and flip bits, as the original computes them
                move.w  6(a4),d0
                ror.w   #3,d0                           ; = lsl.w #13: bits 0-2 to 13-15
                andi.w  #$E000,d0
                move.w  d1,d2
                andi.w  #$8000,d2
                lsr.w   #4,d2
                add.w   d2,d0
                andi.w  #$4000,d1
                lsr.w   #2,d1
                add.w   d1,d0
                moveq   #0,d1
                move.b  $22(a4),d1
                lsl.w   #4,d1
                movea.l #s_vdp_sprite_pool,a0
                add.w   4(a0,d1.w),d0                   ; + first tile of the frame
                move.w  d0,d6                           ; d6 = tile and attributes of the piece
                ; sprite table write queue for this frame
                tst.w   (s_alternating_sprite_buffer_index_question).l
                beq.s   @buffer_a
                movea.l #s_sprite_buffer_B_unknown,a5
                movea.l #s_sprite_buffer_B_size,a6
                bra.s   @start
@buffer_a:
                movea.l #s_sprite_buffer_A_unknown,a5
                movea.l #s_sprite_buffer_A_size,a6
@start:
                move.l  a5,GSF_queue_base(sp)
                move.w  (a6),d1
                mulu.w  #SPRITE_CMD_SIZE,d1
                adda.w  d1,a5                           ; a5 = next queued write
                lea     $E(a4),a2                       ; a2 = this piece's VDP sprite slot
                tst.w   d5                              ; no pieces (or a negative count, which
                ble.w   @done                           ; the original loop also skips)
                bra.w   @test

@piece:
                move.b  5(a3),d1                        ; half width (px)
                ext.w   d1
                add.w   d1,d1                           ; d1 = width (px)
                move.w  d1,d4
                addq.w  #7,d4
                asr.w   #3,d4                           ; width in tiles
                move.b  4(a3),d0                        ; d0 = height (px)
                ext.w   d0
                move.w  d0,d7
                addq.w  #7,d7
                asr.w   #3,d7                           ; height in tiles
                move.w  (a3),d3                         ; x offset
                tst.w   GSF_header(sp)
                bge.s   @no_flip
                neg.w   d3
                move.w  d4,d2
                lsl.w   #3,d2
                sub.w   d2,d3
@no_flip:
                add.w   (a4),d3                         ; d3 = screen x
                move.w  2(a3),d2
                add.w   2(a4),d2                        ; d2 = screen y
                cmpi.w  #$13F,d3
                bgt.w   @off_screen
                add.w   d3,d1                           ; right edge
                bmi.w   @off_screen
                cmpi.w  #$DF,d2
                bgt.w   @off_screen
                add.w   d2,d0                           ; bottom edge
                cmpi.w  #$18,d0
                ble.w   @off_screen
@on_screen:
                moveq   #0,d0
                move.b  (a2),d0
                cmpi.b  #$FF,d0
                bne.s   @have_slot
                jsr     GameSpriteList_DefragmentListQuestion
                move.w  (a6),d1                         ; it may queue writes: find the end again
                mulu.w  #SPRITE_CMD_SIZE,d1
                movea.l GSF_queue_base(sp),a5
                adda.w  d1,a5
                move.b  d0,(a2)
                cmpi.b  #$FF,d0
                beq.w   @done                           ; out of VDP sprites
                andi.w  #$FF,d0
@have_slot:
                lsl.w   #3,d0
                movea.l #s_loaded_vdp_sprites,a1
                adda.w  d0,a1
                movea.l a5,a0                           ; queued sprite table write
                lea     SPRITE_CMD_SIZE(a5),a5
                addq.w  #1,(a6)
                addi.w  #-$800,d0
                move.w  d0,$C(a0)                       ; VRAM address of the entry
                move.b  d4,d0
                lsl.b   #2,d0
                add.b   d7,d0
                subq.b  #5,d0
                move.b  d0,4(a1)                        ; sprite size
                moveq   #1,d0
                move.l  d0,(a0)
                addi.w  #$80,d2
                move.w  d2,$E(a0)                       ; y
                move.w  4(a1),$10(a0)                   ; size and link
                move.w  d6,$12(a0)                      ; tile and attributes
                addi.w  #$80,d3
                move.w  d3,$14(a0)                      ; x
                move.w  4(a4),2(a1)
                bra.s   @next
@off_screen:
                moveq   #0,d0
                move.b  (a2),d0
                cmpi.b  #$FF,d0
                beq.s   @next
                move.l  d0,-(sp)
                jsr     VDPSpriteArray_InitialiseEntry  ; queues its own write
                addq.l  #4,sp
                move.w  (a6),d1                         ; find the end of the queue again
                mulu.w  #SPRITE_CMD_SIZE,d1
                movea.l GSF_queue_base(sp),a5
                adda.w  d1,a5
                move.b  #$FF,(a2)
@next:
                move.w  d7,d0
                mulu.w  d4,d0
                add.w   d0,d6
                addq.l  #6,a3
                addq.l  #1,a2
@test:
                dbf     d5,@piece
@done:
                move.w  GSF_header(sp),8(a4)            ; frame drawn
                lea     GSF_LOCALS(sp),sp
                movem.l (sp)+,d2-d7/a2-a6
                rts
                dcb.w   5,$FFFF                         ; padding: keeps the routines below at the
                                                        ; addresses existing save states expect

; ---------------------------------------------------------------------------
; Sprite priority sort (VDPPalette_UpdateAnimations_2 replacement)
;
; Collects the VDP sprites in use (s_loaded_vdp_sprites), sorts them by
; priority key, highest first, and rebuilds the sprite link chain in that
; order, starting from sprite 1. Same algorithm as the original, a Shell sort
; with the gaps 40, 13, 4, 1 read from ROM at $DF4, making the same
; comparisons, so sprites with equal keys keep exactly the same order. The
; difference is in the code: pointers instead of recomputed indices, and
; the gap and array limits kept in registers.
;
; Sort entries are 4 bytes: VDP sprite number (byte), unused, key (word).
; ---------------------------------------------------------------------------

SORT_GAPS               = $DF4          ; word gaps used by the original sort

VDPPalette_UpdateAnimations_2_Opt:
                movem.l d1-d6/a2-a4,-(sp)
                lea     -80*4(sp),sp
                movea.l sp,a4                           ; a4 = sort entries

                ; Collect the sprites in use, in sprite number order, four entries
                ; per pass (an unused entry costs about 20 cycles instead of 40)
                movea.l a4,a2
                movea.l #s_loaded_vdp_sprites,a3
                moveq   #0,d3                           ; sprite number of the first entry in this pass
                moveq   #80/4-1,d0
@collect:
                tst.b   0(a3)
                beq.s   @unused0
                move.b  d3,(a2)
                move.w  2(a3),2(a2)
                addq.l  #4,a2
@unused0:
                tst.b   8(a3)
                beq.s   @unused1
                move.b  d3,(a2)
                addq.b  #1,(a2)
                move.w  10(a3),2(a2)
                addq.l  #4,a2
@unused1:
                tst.b   16(a3)
                beq.s   @unused2
                move.b  d3,(a2)
                addq.b  #2,(a2)
                move.w  18(a3),2(a2)
                addq.l  #4,a2
@unused2:
                tst.b   24(a3)
                beq.s   @unused3
                move.b  d3,(a2)
                addq.b  #3,(a2)
                move.w  26(a3),2(a2)
                addq.l  #4,a2
@unused3:
                lea     4*8(a3),a3
                addq.b  #4,d3
                dbf     d0,@collect
                move.l  a2,d5
                sub.l   a4,d5
                lsr.w   #2,d5                           ; d5 = number of sprites
                cmpi.w  #1,d5
                ble.s   @link                           ; a2 = end of the entries

                ; Shell sort, highest key first
                movea.l #SORT_GAPS,a3
@gap:
                move.w  (a3)+,d4                        ; gap
                cmp.w   d5,d4
                bge.s   @next_gap
                move.w  d4,d0
                add.w   d0,d0
                add.w   d0,d0
                lea     (a4,d0.w),a0                    ; a0 = entry being inserted, from the first
                move.l  a0,d3                           ; d3 = first entry with a predecessor one gap back
                neg.w   d0                              ; d0 = -gap * 4
@insert:
                move.l  (a0),d1
                movea.l a0,a1                           ; a1 = where it goes
@shift:
                cmpa.l  d3,a1
                bcs.s   @place                          ; no entry one gap back
                cmp.w   2(a1,d0.w),d1                   ; move up only past strictly lower keys
                ble.s   @place
                move.l  (a1,d0.w),(a1)
                adda.w  d0,a1
                bra.s   @shift
@place:
                move.l  d1,(a1)
                addq.l  #4,a0
                cmpa.l  a2,a0
                bcs.s   @insert
@next_gap:
                cmpi.w  #1,d4
                bgt.s   @gap

                ; Link the sprites in sorted order after sprite 1
@link:
                movea.l #s_loaded_vdp_sprites+1,a0      ; +1 previous, +5 next (SAT link byte)
                moveq   #1,d2                           ; current tail
                moveq   #1,d4                           ; sprite before the tail
                moveq   #0,d6
                movea.l a4,a2
                move.w  d5,d3
                subq.w  #1,d3
                bmi.s   @tail
@link_sprite:
                move.w  d2,d0
                lsl.w   #3,d0
                move.b  (a2),d6
                move.b  d6,4(a0,d0.w)
                move.b  d4,(a0,d0.w)
                move.w  d2,d4
                move.w  d6,d2
                addq.l  #4,a2
                dbf     d3,@link_sprite
@tail:
                move.b  d2,($FF5684).l                  ; last sprite in the chain
                lsl.w   #3,d2
                clr.b   4(a0,d2.w)
                move.b  d4,(a0,d2.w)
                lea     80*4(sp),sp
                movem.l (sp)+,d1-d6/a2-a4
                rts

; ---------------------------------------------------------------------------
; VDP_CopyThenFlipSpriteBuffer: copy the 80 size/link words (every 8 bytes
; from $FFA8F8) into the sprite data buffer, unrolled: 16 cycles per word
; instead of about 42. d2 is not needed afterwards (it is reloaded).
; ---------------------------------------------------------------------------

VDP_CopySpriteLinks_Opt:
LINK_COPY_OFFSET        set 0
                rept    80
                move.w  LINK_COPY_OFFSET(a2),(a3)+
LINK_COPY_OFFSET        set LINK_COPY_OFFSET+8
                endr
                jmp     VDP_CopyThenFlipSpriteBuffer_CopyDone

; ---------------------------------------------------------------------------
; VDP_UpdateSpriteData: write the sprite size/link words that changed since
; the last frame (a3 = this frame's 80 words, cached at $FFAC78), unrolled
; with the VRAM write commands as constants. An unchanged word costs about
; 26 cycles instead of about 52; the VRAM writes are the same as before.
; ---------------------------------------------------------------------------

VDP_UpdateSpriteLinks_Opt:
                lea     ($C00004).l,a0
                lea     ($C00000).l,a1
                move.w  #$8F02,(a0)                     ; auto-increment 2, as the original leaves it (each write sets its own address)
                movea.l #$FFAC78,a4
SPRITE_LINK_VRAM        set $F802
                rept    80
                move.w  (a3)+,d1
                cmp.w   (a4)+,d1
                beq.s   *+2+12                          ; unchanged: skip the next three instructions
                move.l  #((SPRITE_LINK_VRAM&$3FFF)|$4000)<<16|(SPRITE_LINK_VRAM>>14),(a0)
                move.w  d1,(a1)
                move.w  d1,-2(a4)
SPRITE_LINK_VRAM        set SPRITE_LINK_VRAM+8
                endr
                jmp     VDP_UpdateSpriteData_LinksDone

; ---------------------------------------------------------------------------
; OSD_ProcessAnimationForMsg: character loop of the scrolling message
; (loc_DF170-loc_DF222). For each character, look up its glyph and width
; (1 or 2 columns), then write the glyph's three rows of tiles into the
; message tilemap for each column that is inside it. Same writes as the
; original, with the table bases and row strides held in registers and
; word arithmetic in place of long. d6, d7, a4 are free here: the
; function restores them on return.
;
; In: d2 = column, d3 = first tile of the font, d4 = message width in
;     tiles, a2 = tilemap row 0 at column d2, a5 = next character
; ---------------------------------------------------------------------------

OSD_ScrollMsgLoop_Opt:
                move.w  d4,d6
                add.w   d6,d6                           ; d6 = row 1 offset
                move.w  d6,d7
                add.w   d7,d7                           ; d7 = row 2 offset
                movea.l #word_7E45A,a1                  ; glyph index per character
                movea.l #dword_C1430,a0                 ; columns per character
                movea.l #unk_7DE1A,a4                   ; glyph tiles
                bra.s   @next
@char:
                ext.w   d5
                move.b  (a0,d5.w),d1
                add.w   d5,d5
                move.w  (a1,d5.w),d0
                ext.l   d0
                add.l   d0,d0
                lea     (a4,d0.l),a3                    ; rows at +0, +8, +$10
                subq.b  #1,d1
                beq.s   @column                         ; one column
                subq.b  #1,d1
                bne.s   @next                           ; no columns
                tst.w   d2                              ; two columns: first one
                blt.s   @skip_first
                cmp.w   d4,d2
                bge.s   @done
                move.w  (a3),d0
                add.w   d3,d0
                move.w  d0,(a2)
                move.w  8(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,d6.w)
                move.w  $10(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,d7.w)
@skip_first:
                addq.l  #2,a2
                addq.l  #2,a3
                addq.w  #1,d2
@column:
                tst.w   d2
                blt.s   @skip
                cmp.w   d4,d2
                bge.s   @done
                move.w  (a3),d0
                add.w   d3,d0
                move.w  d0,(a2)
                move.w  8(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,d6.w)
                move.w  $10(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,d7.w)
@skip:
                addq.l  #2,a2
                addq.w  #1,d2
@next:
                move.b  (a5)+,d5
                bne.s   @char
@done:
                jmp     loc_DF228

; ---------------------------------------------------------------------------
; RunFlippersUpdate fast path
;
; With none of the flipper buttons held (s_gamepad_input & $7070 = 0: the
; original masks are $3000/$6000 for pressing and $30/$60 for holding), the
; original loop can only do one thing per flipper: play the release
; animation (3) for a flipper in state 2. No press, so no sound. Do just
; that; otherwise run the original.
; ---------------------------------------------------------------------------

RunFlippersUpdate_Opt:
                move.w  (s_gamepad_input).l,d0
                andi.w  #$7070,d0
                bne.s   @original
                move.w  (s_current_level_number_of_flippers).l,d0
                ble.s   @return
                movem.l d2/a2,-(sp)
                move.w  d0,d2
                subq.w  #1,d2
                movea.l #s_flipper_instance_ptr_table,a2
@flipper:
                movea.l (a2),a0
                cmpi.b  #2,$2E(a0)
                bne.s   @next
                pea     (3).w
                move.l  a2,-(sp)
                jsr     Flippers_PlayAnimation
                addq.l  #8,sp
@next:
                lea     $A(a2),a2
                dbf     d2,@flipper
                movem.l (sp)+,d2/a2
@return:
                rts
@original:
                movem.l d2-d6/a2-a4,-(sp)
                clr.b   d6
                jmp     RunFlippersUpdate_Body

; ---------------------------------------------------------------------------
; RunPlayerCollision_Showdown: object loop and bounding box rejection
; (loc_EA3DA up to the type dispatch). For each game object in the ball's
; zone, skip it unless it has a collision box ($1C), is enabled (8) and its
; box overlaps the ball's box (var_E left, var_C top, var_A right, var_8
; bottom, from the start of the function). Same tests as the original, in
; word arithmetic. On a hit, jumps to the dispatch with the same registers:
; a2 = game object, a4 = collision box, a0 = (a2), d2/d5 = box x, d4/d3 = box y.
; ---------------------------------------------------------------------------

RunPlayerCollision_Showdown_Loop_Opt:
                move.w  d6,d0
                add.w   d0,d0
                movea.l #$FFF10C,a0                     ; zone object ids
                move.w  (a0,d0.w),d0
                move.w  d0,d1
                lsl.w   #4,d0
                add.w   d1,d0
                add.w   d0,d0                           ; * sizeof(GameObject) ($22)
                movea.l #s_game_object_array,a2
                adda.w  d0,a2
                movea.l $1C(a2),a4                      ; collision box
                move.l  a4,d0
                beq.s   @next
                tst.b   8(a2)
                beq.s   @next
                movea.l (a2),a0
                move.w  8(a0),d2
                move.w  d2,d5
                add.w   (a4),d2
                add.w   4(a4),d5
                move.w  $A(a0),d4
                move.w  d4,d3
                add.w   2(a4),d4
                add.w   6(a4),d3
                move.w  d2,d0                           ; max x > left
                cmp.w   d5,d0
                bgt.s   @max_x
                move.w  d5,d0
@max_x:
                cmp.w   -$E(a6),d0
                ble.s   @next
                move.w  d2,d0                           ; min x < right
                cmp.w   d5,d0
                blt.s   @min_x
                move.w  d5,d0
@min_x:
                cmp.w   -$A(a6),d0
                bge.s   @next
                move.w  d4,d0                           ; max y > top
                cmp.w   d3,d0
                bgt.s   @max_y
                move.w  d3,d0
@max_y:
                cmp.w   -$C(a6),d0
                ble.s   @next
                move.w  d4,d0                           ; min y < bottom
                cmp.w   d3,d0
                blt.s   @min_y
                move.w  d3,d0
@min_y:
                cmp.w   -8(a6),d0
                bge.s   @next
                jmp     RunPlayerCollision_Showdown_Dispatch
@next:
                addq.w  #1,d6
                cmp.w   d7,d6
                blt.w   RunPlayerCollision_Showdown_Loop_Opt
                jmp     RunPlayerCollision_Showdown_LoopDone

; ---------------------------------------------------------------------------
; RunUpdate_Rings replacement (supersedes ROAU_RunUpdate_Rings, which is
; left in place so the code after it keeps its address)
;
; Same results as the original. Per ring:
; - off screen (most rings): one collected test, the bounds test with all
;   four bounds in registers, and the "may own a VDP sprite" flag (byte 1)
; - on screen or collected: the sprite table write goes through a running
;   queue pointer (a4); the number of writes queued so far is kept in the
;   upper word of d2 and added to the queue size before any call that
;   queues writes of its own, and at the end
;
; d2 = rings left (low word) | writes not yet counted (high word)
; d3 = x offset of the ring animation frame, d5 = its tile
; d4 = left bound, a1 = right bound, d6 = top bound, d7 = bottom bound
; ---------------------------------------------------------------------------

RUR_SIZE_PTR            = -4            ; long: s_sprite_buffer_A/B_size
RUR_QUEUE_BASE          = -8            ; long: s_sprite_buffer_A/B_unknown

RunUpdate_Rings_Opt:
                link    a6,#-8
                movem.l d2-d7/a2-a5,-(sp)
                move.w  #$8F02,($C00004).l
                subq.b  #1,(s_ring_anim_frame_timer).l
                bne.s   @frame_ok
                move.b  #4,(s_ring_anim_frame_timer).l
                addq.b  #1,(s_ring_anim_frame).l
                cmpi.b  #3,(s_ring_anim_frame).l
                bls.s   @frame_ok
                clr.b   (s_ring_anim_frame).l
@frame_ok:
                moveq   #0,d0
                move.b  (s_ring_anim_frame).l,d0
                movea.l #rom_ring_anim_frames,a0
                moveq   #0,d1
                move.b  (a0,d0.w),d1
                add.w   d1,d1
                movea.l #s_ring_sprite_id_array,a0
                move.w  (a0,d1.w),d5                    ; d5 = tile of the frame
                add.w   d0,d0
                movea.l #rom_ring_anim_xoffsets,a0
                move.w  (a0,d0.w),d3                    ; d3 = x offset of the frame
                move.w  (s_camera_activation_bound_left).l,d4
                movea.w (s_camera_activation_bound_right).l,a1
                move.w  (s_camera_activation_bound_top).l,d6
                move.w  (s_camera_activation_bound_bottom).l,d7
                tst.w   (s_alternating_sprite_buffer_index_question).l
                beq.s   @buffer_a
                move.l  #s_sprite_buffer_B_size,RUR_SIZE_PTR(a6)
                move.l  #s_sprite_buffer_B_unknown,RUR_QUEUE_BASE(a6)
                bra.s   @buffer_set
@buffer_a:
                move.l  #s_sprite_buffer_A_size,RUR_SIZE_PTR(a6)
                move.l  #s_sprite_buffer_A_unknown,RUR_QUEUE_BASE(a6)
@buffer_set:
                bsr.w   @reload
                movea.l #s_ring_obj_array,a2
                moveq   #0,d2
                move.b  (s_level_num_rings).l,d2
                subq.w  #1,d2
                bmi.w   @done

@loop:
                tst.b   6(a2)                           ; collected?
                bne.w   @collected
                move.l  2(a2),d0                        ; x | y
                cmp.w   d6,d0
                ble.s   @off_screen
                cmp.w   d7,d0
                bge.s   @off_screen
                swap    d0
                cmp.w   a1,d0
                bge.s   @off_screen
                cmp.w   d4,d0
                bgt.s   @on_screen
@off_screen:
                tst.b   1(a2)                           ; no VDP sprite since it was last off screen?
                bne.w   @free
@next:
                addq.l  #8,a2
                dbf     d2,@loop
                bra.w   @done

@on_screen:
                moveq   #0,d0
                move.b  (a2),d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0                           ; * sizeof(GameSprite) ($2C)
                movea.l #s_active_sprite_array,a3
                adda.w  d0,a3
                lea     $E(a3),a5                       ; VDP sprite slot
                move.b  #1,1(a2)                        ; ring may own a VDP sprite
                cmpi.b  #$FF,(a5)
                bne.s   @have_slot
                bsr.w   @flush
                jsr     GameSpriteList_DefragmentListQuestion
                move.b  d0,(a5)
                bsr.w   @reload
@have_slot:
                moveq   #0,d0
                move.b  (a5),d0
                lsl.w   #3,d0
                movea.l #s_loaded_vdp_sprites,a0
                adda.w  d0,a0
                move.w  2(a2),d1
                sub.w   (s_camera_x_pos).l,d1
                move.w  d1,(a3)
                move.w  4(a2),d1
                sub.w   (s_camera_y_pos).l,d1
                move.w  d1,2(a3)
                move.b  #5,4(a0)                        ; 1x1 tiles
                moveq   #1,d1
                move.l  d1,(a4)                         ; sprite table write
                addi.w  #-$800,d0
                move.w  d0,$C(a4)
                move.w  2(a3),d0
                addi.w  #$70,d0
                move.w  d0,$E(a4)
                move.w  (a3),d0
                add.w   d3,d0
                addi.w  #$78,d0
                move.w  d0,$14(a4)
                move.w  d5,$12(a4)
                move.w  4(a3),2(a0)
                lea     SPRITE_CMD_SIZE(a4),a4
                addi.l  #$10000,d2
                bra.w   @next


@free:
                clr.b   1(a2)
                moveq   #0,d0
                move.b  (a2),d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #s_active_sprite_array,a0
                lea     $E(a0,d0.w),a5
                cmpi.b  #$FF,(a5)
                beq.w   @next
                bsr.w   @flush
                move.b  (a5),d0
                move.l  d0,-(sp)
                jsr     VDPSpriteArray_InitialiseEntry  ; queues its own write
                addq.l  #4,sp
                move.b  #$FF,(a5)
                bsr.w   @reload
                bra.w   @next

@collected:
                tst.b   7(a2)                           ; collect animation timer
                beq.w   @next
                moveq   #0,d0
                move.b  (a2),d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0
                movea.l #s_active_sprite_array,a3
                adda.w  d0,a3
                lea     $E(a3),a5
                moveq   #0,d1
                move.b  7(a2),d1
                movea.l #rom_ring_collected_anim_frames,a0
                move.b  (a0,d1.w),d1
                andi.w  #$FF,d1
                add.w   d1,d1
                movea.l #$FF3CC0,a0
                move.w  (a0,d1.w),d1                    ; tile of the collect frame
                moveq   #0,d0
                move.b  (a5),d0
                lsl.w   #3,d0
                movea.l #s_loaded_vdp_sprites,a0
                adda.w  d0,a0
                addi.w  #-$800,d0
                move.w  d0,$C(a4)
                move.w  2(a2),d0
                sub.w   (s_camera_x_pos).l,d0
                move.w  d0,(a3)
                move.w  4(a2),d0
                sub.w   (s_camera_y_pos).l,d0
                move.w  d0,2(a3)
                move.b  #5,4(a0)
                moveq   #1,d0
                move.l  d0,(a4)
                move.w  2(a3),d0
                addi.w  #$70,d0
                move.w  d0,$E(a4)
                move.w  (a3),d0
                add.w   d3,d0
                addi.w  #$78,d0
                move.w  d0,$14(a4)
                move.w  d1,$12(a4)
                move.w  4(a3),2(a0)
                lea     SPRITE_CMD_SIZE(a4),a4
                addi.l  #$10000,d2
                subq.b  #1,7(a2)
                bne.w   @next
                clr.b   (a2)
                bsr.w   @flush
                move.b  (a5),d0
                move.l  d0,-(sp)
                jsr     VDPSpriteArray_InitialiseEntry
                addq.l  #4,sp
                clr.l   $A(a3)
                clr.b   7(a2)
                bsr.w   @reload
                bra.w   @next

@done:
                bsr.w   @flush
                movem.l (sp)+,d2-d7/a2-a5
                unlk    a6
                rts

; Add the writes queued since the last flush to the queue size. Uses a0.
@flush:
                swap    d2
                tst.w   d2
                beq.s   @flushed
                movea.l RUR_SIZE_PTR(a6),a0
                add.w   d2,(a0)
                clr.w   d2
@flushed:
                swap    d2
                rts

; a4 = the end of the queue. Uses d0.
@reload:
                movea.l RUR_SIZE_PTR(a6),a4
                move.w  (a4),d0
                mulu.w  #SPRITE_CMD_SIZE,d0
                movea.l RUR_QUEUE_BASE(a6),a4
                adda.w  d0,a4
                rts

; ---------------------------------------------------------------------------
; VDP_UpdatePaletteData, command 2 (loc_D87EE): for each of the 4 palettes
; whose upload flag is set, clear the flag and send to CRAM each colour that
; differs from the copy last sent ($FFED24), updating the copy. Same CRAM
; writes in the same order as the original; the colours are compared in an
; unrolled loop and the CRAM write command is built inline instead of by
; SetCRAMWriteAddr. a0-a1/d0-d1 are saved by IRQ_VBlank, d2-d4/a2-a5 by
; VDP_UpdatePaletteData.
; ---------------------------------------------------------------------------

VDPPalette_UploadChanged_Opt:
                move.w  #$8F02,($C00004).l
                lea     ($C00004).l,a0
                lea     ($C00000).l,a1
                movea.l #s_palette_upload_flag,a4
                movea.l #s_palette_colour_data_array,a3 ; colours wanted
                movea.l #$FFED24,a5                     ; colours last sent to CRAM
                moveq   #0,d2                           ; palette * $20, in the command's address field
                moveq   #3,d3
@palette:
                tst.b   (a4)
                beq.w   @skip
                clr.b   (a4)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(0<<16),d1         ; CRAM write, colour 0
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(2<<16),d1         ; CRAM write, colour 1
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(4<<16),d1         ; CRAM write, colour 2
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(6<<16),d1         ; CRAM write, colour 3
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(8<<16),d1         ; CRAM write, colour 4
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(10<<16),d1         ; CRAM write, colour 5
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(12<<16),d1         ; CRAM write, colour 6
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(14<<16),d1         ; CRAM write, colour 7
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(16<<16),d1         ; CRAM write, colour 8
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(18<<16),d1         ; CRAM write, colour 9
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(20<<16),d1         ; CRAM write, colour 10
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(22<<16),d1         ; CRAM write, colour 11
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(24<<16),d1         ; CRAM write, colour 12
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(26<<16),d1         ; CRAM write, colour 13
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(28<<16),d1         ; CRAM write, colour 14
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                move.w  (a3)+,d0
                cmp.w   (a5)+,d0
                beq.s   *+2+16                          ; unchanged: skip the next five instructions
                move.l  #$C0000000+(30<<16),d1         ; CRAM write, colour 15
                add.l   d2,d1
                move.l  d1,(a0)
                move.w  d0,(a1)
                move.w  d0,-2(a5)
                bra.s   @next
@skip:
                lea     $20(a3),a3
                lea     $20(a5),a5
@next:
                addq.l  #1,a4
                addi.l  #$20<<16,d2
                dbf     d3,@palette
                jmp     loc_D8BA6

; ---------------------------------------------------------------------------
; VDP_UpdateSpriteData: queued sprite writes (loc_FEC1E-loc_FECC4), run in
; VBlank. Same VDP writes in the same order as the original:
;   type 1: SAT entry - y at $C(a2), then tile/attributes and x at +4
;   type 2: one word ($12) at $C(a2)
;   type 0: tile upload (VDP_SendSpriteData)
; The VDP ports are kept in a0/a1, type 1 is tested first, and the command
; for address+4 is the first command + $40000 (falling back to the full
; conversion if that would carry out of the address field).
; In: a2 = queue, d4 = number of entries. a0-a1/d0-d1 are saved by
; IRQ_VBlank, d2-d5/a2-a4 by VDP_UpdateSpriteData.
; ---------------------------------------------------------------------------

VDP_SpriteQueue_Opt:
                move.w  #$8F02,($C00004).l
                moveq   #$16,d2                         ; as the original leaves it
                subq.w  #1,d4
                bmi.w   @done
                lea     ($C00004).l,a0
                lea     ($C00000).l,a1
@entry:
                move.l  (a2),d0
                subq.l  #1,d0
                beq.s   @sat
                addq.l  #1,d0
                beq.w   @tiles
                subq.l  #2,d0
                beq.s   @word
@next:
                lea     $16(a2),a2
                dbf     d4,@entry
                bra.w   @done

@sat:
                move.w  $C(a2),d3
                moveq   #0,d0
                move.w  d3,d0
                lsl.l   #2,d0
                lsr.w   #2,d0
                ori.w   #$4000,d0
                swap    d0                              ; VRAM write command for d3
                move.l  d0,(a0)
                move.w  $E(a2),(a1)                     ; y
                addi.l  #$40000,d0                      ; command for d3 + 4
                bmi.s   @sat_carry
@sat_second:
                move.l  d0,(a0)
                move.w  $12(a2),(a1)                    ; tile and attributes
                move.w  $14(a2),(a1)                    ; x
                lea     $16(a2),a2
                dbf     d4,@entry
                bra.s   @done
@sat_carry:
                addq.w  #4,d3
                moveq   #0,d0
                move.w  d3,d0
                lsl.l   #2,d0
                lsr.w   #2,d0
                ori.w   #$4000,d0
                swap    d0
                bra.s   @sat_second

@word:
                moveq   #0,d0
                move.w  $C(a2),d0
                lsl.l   #2,d0
                lsr.w   #2,d0
                ori.w   #$4000,d0
                swap    d0
                move.l  d0,(a0)
                move.w  $12(a2),(a1)
                bra.s   @next

@tiles:
                move.l  8(a2),-(sp)
                move.l  4(a2),-(sp)
                move.w  $12(a2),d0                      ; d0 is 0 here, as in the original
                move.l  d0,-(sp)
                jsr     VDP_SendSpriteData
                lea     $C(sp),sp
                lea     ($C00004).l,a0
                lea     ($C00000).l,a1
                bra.w   @next

@done:
                jmp     loc_FECCA

; ---------------------------------------------------------------------------
; VDP_SendSpriteData: one full column of sprite tile data (loc_D8C94).
; Copies d3 rows of one long each, from (a1) with a stride of d0 bytes, to
; the VDP data port in a2: whole groups of 8 rows in an unrolled loop, then
; the rest one at a time. Same writes in the same order. A row count of 0
; runs the original loop (which then copies 65536 rows, as before). Uses
; only the registers the original loop uses (this runs in VBlank).
; In: d2 = d3 - 1, as set by the original before each column.
; ---------------------------------------------------------------------------

VDP_SendSpriteData_Column_Opt:
                move.w  d3,d2
                beq.s   @original
                lsr.w   #3,d2                           ; groups of 8 rows
                beq.s   @rest
                subq.w  #1,d2
@tile:
                rept    8
                move.l  (a1),(a2)
                adda.w  d0,a1
                endr
                dbf     d2,@tile
@rest:
                move.w  d3,d2
                andi.w  #7,d2                           ; rows left over
                beq.s   @done
                subq.w  #1,d2
@rest_row:
                move.l  (a1),(a2)
                adda.w  d0,a1
                dbf     d2,@rest_row
@done:
                jmp     loc_D8C9C
@original:
                move.w  d3,d2
                subq.w  #1,d2
@row:
                move.l  (a1),(a2)
                adda.w  d0,a1
                dbf     d2,@row
                jmp     loc_D8C9C

; ---------------------------------------------------------------------------
; VBlank updates, reordered (called from IRQ_VBlank)
;
; The sprite update (SAT writes and sprite tile uploads: dense VDP writes)
; now runs first, so it uses the vertical blank, where VDP writes are fast.
; The palette, plane tile (scrolling) and OSD updates follow in their
; original order. The plane tile update is CPU-heavy with one VDP write per
; tilemap entry, so it barely stalls if it runs on into active display.
;
; VDP_UpdateVisibleTileData only runs while bit 1 or 2 of
; s_level_data_load_status_flags is set, and VDP_UpdateSpriteData used to
; clear one of them at its end, so that clear now happens here after the
; plane tile update (VDP_UpdateSpriteData's own clear is disabled), with the
; same mask: $FFFD when 1 - s_alternating_sprite_buffer_index_question is 0,
; else $FFFB.
; d0-d1/a0-a1 are saved by IRQ_VBlank.
; ---------------------------------------------------------------------------

VBlank_RunUpdates_Opt:
                move.l  d2,-(sp)
                move.w  (s_level_data_load_status_flags).l,d2
                andi.w  #6,d2                           ; will VDP_UpdateSpriteData run?
                jsr     VDP_UpdateSpriteData
                jsr     VDP_UpdatePaletteData
                jsr     VDP_UpdateVisibleTileData
                tst.w   d2
                beq.s   @flags_done
                move.w  #$FFFD,d0
                moveq   #1,d1
                sub.w   (s_alternating_sprite_buffer_index_question).l,d1
                beq.s   @mask
                subq.w  #2,d0
@mask:
                and.w   d0,(s_level_data_load_status_flags).l
@flags_done:
                jsr     VDP_UpdateOSDTileData
                move.l  (sp)+,d2
                rts

; ---------------------------------------------------------------------------
; VDP_LoadTilesetToVRAM: the row loop (41 tilemap entries from 4x4 tile
; brushes). Same entries, in the same order, as the original loop at
; loc_D8DA6-loc_D8DF8, with the row start command written before the same
; entry (where the column wraps to 0). Instead of stepping and testing per
; entry, each brush's remaining entries are written as one chunk through an
; unrolled block (forward, or backward for a horizontally flipped brush),
; split where the row wraps, and the tileset offset is kept in a5.
; In (as set up by the original): a0 = layout, a1 = brushes, a2/a3 = VDP
; data/control, d0 = entry offset in the first brush, d1 = row offset in the
; brush, d2/d3 high words = row start command, d6 = start column.
; ---------------------------------------------------------------------------

VDP_TilesetRow_Opt:
                move.l  a5,-(sp)
                movea.w (s_current_level_tileset_ptr).l,a5
                moveq   #0,d7
                moveq   #41,d5                          ; entries left
                neg.w   d6
                andi.w  #$3F,d6                         ; entries before the column wraps to 0
@brush:
                move.w  (a0)+,d7
                move.w  d7,d4
                andi.w  #$1800,d4                       ; flip bits
                andi.w  #$7FF,d7
                move.w  d4,d3
                andi.w  #$800,d3                        ; horizontal flip
                beq.s   @no_hflip
                eori.w  #6,d0
@no_hflip:
                move.w  d1,d2
                btst    #12,d4                          ; vertical flip
                beq.s   @no_vflip
                eori.w  #$18,d2
@no_vflip:
                lsl.w   #5,d7
                movea.l d7,a4
                adda.l  a1,a4
                adda.w  d2,a4                           ; a4 = this row of the brush
                tst.w   d3
                bne.w   @hflip
                adda.w  d0,a4                           ; forward: entries at d0, d0+2 .. 6
                move.w  #8,d3                           ; (not moveq: d3 high word holds the command)
                sub.w   d0,d3
                lsr.w   #1,d3                           ; entries in this brush
@fwd_chunk:
                tst.w   d6
                bne.s   @fwd_nowrap
                swap    d2
                swap    d3
                move.w  d2,(a3)                         ; row start command (as the original at a wrap)
                move.w  d3,(a3)
                swap    d2
                swap    d3
                move.w  #$7FFF,d6                       ; no second wrap within one call
@fwd_nowrap:
                move.w  d3,d2                           ; this chunk: min(entries in brush, left, before wrap)
                cmp.w   d5,d2
                ble.s   @fwd_min_1
                move.w  d5,d2
@fwd_min_1:
                cmp.w   d6,d2
                ble.s   @fwd_min_2
                move.w  d6,d2
@fwd_min_2:
                sub.w   d2,d3
                sub.w   d2,d5
                sub.w   d2,d6
                add.w   d2,d2
                add.w   d2,d2
                add.w   d2,d2                           ; 8 bytes per entry
                neg.w   d2
                jmp     @fwd_end(pc,d2.w)
                move.w  (a4)+,d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  (a4)+,d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  (a4)+,d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  (a4)+,d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
@fwd_end:
                tst.w   d5
                beq.w   @done
                tst.w   d3
                bne.s   @fwd_chunk                      ; split at the wrap
                moveq   #0,d0
                bra.w   @brush
@hflip:
                lea     2(a4,d0.w),a4                   ; backward: entries at d0, d0-2 .. 0
                move.w  d0,d3
                lsr.w   #1,d3
                addq.w  #1,d3
@hf_chunk:
                tst.w   d6
                bne.s   @hf_nowrap
                swap    d2
                swap    d3
                move.w  d2,(a3)                         ; row start command (as the original at a wrap)
                move.w  d3,(a3)
                swap    d2
                swap    d3
                move.w  #$7FFF,d6                       ; no second wrap within one call
@hf_nowrap:
                move.w  d3,d2                           ; this chunk: min(entries in brush, left, before wrap)
                cmp.w   d5,d2
                ble.s   @hf_min_1
                move.w  d5,d2
@hf_min_1:
                cmp.w   d6,d2
                ble.s   @hf_min_2
                move.w  d6,d2
@hf_min_2:
                sub.w   d2,d3
                sub.w   d2,d5
                sub.w   d2,d6
                add.w   d2,d2
                add.w   d2,d2
                add.w   d2,d2
                neg.w   d2
                jmp     @hf_end(pc,d2.w)
                move.w  -(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  -(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  -(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  -(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
@hf_end:
                tst.w   d5
                beq.s   @done
                tst.w   d3
                bne.s   @hf_chunk
                moveq   #0,d0
                bra.w   @brush
@done:
                movea.l (sp)+,a5
                movem.l (sp)+,d2-d7/a2-a4
                rts

; ---------------------------------------------------------------------------
; VDP_LoadCurrentLevelBGTilesToDestinationPlane: the column loop (29
; tilemap entries, auto-increment $80). Same entries in the same order as
; the original loop at loc_D8EB0-loc_D8F08, with the column top command
; written before the same entry (where the row wraps to 0). Each brush's
; remaining entries go out as one chunk through an unrolled block (down,
; or up for a vertically flipped brush), split where the column wraps.
; In (as set up by the original): a0 = layout, a1 = brushes, a2/a3 = VDP
; data/control, d0 = layout stride (high word) | entry offset in the brush
; row (low word), d1 = row offset in the first brush, d2/d3 high words =
; column top command, d6 = start row.
; ---------------------------------------------------------------------------

VDP_PlaneColumn_Opt:
                move.l  a5,-(sp)
                movea.w (s_current_level_tileset_ptr).l,a5
                moveq   #0,d7
                moveq   #29,d5                          ; entries left
                neg.w   d6
                andi.w  #$1F,d6                         ; entries before the row wraps to 0
                bra.s   @load
@next_brush:
                clr.w   d1
                swap    d0
                adda.w  d0,a0                           ; next brush down the layout
                swap    d0
@load:
                move.w  (a0),d7
                move.w  d7,d4
                andi.w  #$1800,d4
                andi.w  #$7FF,d7
                move.w  d4,d3
                move.w  d0,d2
                btst    #11,d4                          ; horizontal flip
                beq.s   @no_hflip
                eori.w  #6,d2
@no_hflip:
                andi.w  #$1000,d3                       ; vertical flip
                beq.s   @no_vflip
                eori.w  #$18,d1
@no_vflip:
                lsl.w   #5,d7
                movea.l d7,a4
                adda.l  a1,a4
                adda.w  d2,a4
                adda.w  d1,a4                           ; a4 = first entry
                tst.w   d3
                bne.w   @vflip
                move.w  #$20,d3                         ; down (not moveq: d3 high word holds the command);: rows d1, d1+8 .. 24
                sub.w   d1,d3
                lsr.w   #3,d3                           ; entries in this brush
@dn_chunk:
                tst.w   d6
                bne.s   @dn_nowrap
                swap    d2
                swap    d3
                move.w  d2,(a3)                         ; row start command (as the original at a wrap)
                move.w  d3,(a3)
                swap    d2
                swap    d3
                move.w  #$7FFF,d6                       ; no second wrap within one call
@dn_nowrap:
                move.w  d3,d2                           ; this chunk: min(entries in brush, left, before wrap)
                cmp.w   d5,d2
                ble.s   @dn_min_1
                move.w  d5,d2
@dn_min_1:
                cmp.w   d6,d2
                ble.s   @dn_min_2
                move.w  d6,d2
@dn_min_2:
                sub.w   d2,d3
                sub.w   d2,d5
                sub.w   d2,d6
                ; slots 4-m..3 of the block read 0, 8 .. from a4, so start 4-m slots back
                move.w  d2,d7
                subq.w  #4,d7
                lsl.w   #3,d7
                adda.w  d7,a4                           ; a4 -= (4-m)*8
                move.w  d2,d7
                add.w   d2,d2
                lsl.w   #3,d7
                add.w   d7,d2                           ; 10 bytes per entry
                neg.w   d2
                jmp     @dn_end(pc,d2.w)
                move.w  0(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  8(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  $10(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  $18(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
@dn_end:
                lea     $20(a4),a4                      ; next entry
                tst.w   d5
                beq.w   @done
                tst.w   d3
                bne.w   @dn_chunk                       ; split at the wrap
                bra.w   @next_brush
@vflip:
                move.w  d1,d3                           ; up: rows d1, d1-8 .. 0
                lsr.w   #3,d3
                addq.w  #1,d3
@up_chunk:
                tst.w   d6
                bne.s   @up_nowrap
                swap    d2
                swap    d3
                move.w  d2,(a3)                         ; row start command (as the original at a wrap)
                move.w  d3,(a3)
                swap    d2
                swap    d3
                move.w  #$7FFF,d6                       ; no second wrap within one call
@up_nowrap:
                move.w  d3,d2                           ; this chunk: min(entries in brush, left, before wrap)
                cmp.w   d5,d2
                ble.s   @up_min_1
                move.w  d5,d2
@up_min_1:
                cmp.w   d6,d2
                ble.s   @up_min_2
                move.w  d6,d2
@up_min_2:
                sub.w   d2,d3
                sub.w   d2,d5
                sub.w   d2,d6
                move.w  d2,d7
                subq.w  #4,d7
                lsl.w   #3,d7
                suba.w  d7,a4                           ; a4 += (4-m)*8
                move.w  d2,d7
                add.w   d2,d2
                lsl.w   #3,d7
                add.w   d7,d2
                neg.w   d2
                jmp     @up_end(pc,d2.w)
                move.w  0(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  -8(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  -$10(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  -$18(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
@up_end:
                lea     -$20(a4),a4
                tst.w   d5
                beq.s   @done
                tst.w   d3
                bne.w   @up_chunk
                bra.w   @next_brush
@done:
                movea.l (sp)+,a5
                movem.l (sp)+,d2-d7/a2-a4
                rts

; ---------------------------------------------------------------------------
; Collision_RadialTest pre-check
;
; The original returns 0 (and writes nothing) when
; Math_CalculateVectorLength(ball - centre) - radius > 12. That length is
; never smaller than max(|dx|, |dy|): its correction term is at most 3/16
; of the term it corrects, with integer truncation too (checked over all
; dx, dy in -4096..4096). So when max(|dx|, |dy|) - radius > 12 the result
; is certainly 0 and is returned without the two divisions. Anything else,
; including a difference of $8000 (whose absolute value is not a positive
; word), runs the original.
; Args: 4(sp) = collision entry (x, y, radius words), 8(sp) = ball.
; ---------------------------------------------------------------------------

Collision_RadialTest_Opt:
                movea.l 4(sp),a0                        ; entry
                movea.l 8(sp),a1                        ; ball
                move.w  $26(a1),d0
                sub.w   (a0),d0                         ; dx
                bpl.s   @dx_pos
                neg.w   d0
                bmi.s   @original                       ; $8000
@dx_pos:
                move.w  $28(a1),d1
                sub.w   2(a0),d1                        ; dy
                bpl.s   @dy_pos
                neg.w   d1
                bmi.s   @original
@dy_pos:
                cmp.w   d1,d0
                bge.s   @max_x
                move.w  d1,d0
@max_x:
                ext.l   d0
                move.w  4(a0),d1
                ext.l   d1
                sub.l   d1,d0                           ; max - radius
                moveq   #$C,d1
                cmp.l   d0,d1
                blt.s   @miss
@original:
                link    a6,#-8
                movem.l a2-a3,-(sp)
                jmp     Collision_RadialTest_Body
@miss:
                moveq   #0,d0
                rts

; ---------------------------------------------------------------------------
; RunPlayerPinballPhysics: bounding box test of a line segment entry
; (loc_DC512) against the ball's box (var_E left, var_A right, var_C top,
; var_8 bottom), in word arithmetic. Same tests as the original.
; ---------------------------------------------------------------------------

PinballPhysics_LineBox_Opt:
                move.w  (a2),d0
                move.w  4(a2),d1
                cmp.w   d1,d0
                ble.s   @x_sorted
                exg     d0,d1
@x_sorted:                                              ; d0 = min x, d1 = max x
                cmp.w   -$E(a6),d1
                ble.s   @reject
                cmp.w   -$A(a6),d0
                bge.s   @reject
                move.w  2(a2),d0
                move.w  6(a2),d1
                cmp.w   d1,d0
                ble.s   @y_sorted
                exg     d0,d1
@y_sorted:
                cmp.w   -$C(a6),d1
                ble.s   @reject
                cmp.w   -8(a6),d0
                bge.s   @reject
                jmp     RunPlayerPinballPhysics_LineHit
@reject:
                jmp     loc_DC60E

; ---------------------------------------------------------------------------
; CustomRespawn_ResetObjects: called by Custom_RespawnPlayer in place of
; Player_Initialise. The original game reloads the whole level after a lost
; life; the custom respawn only re-initialises the player, so two things
; left over from the death are cleared here first:
; - The player's animated object, still playing the death animation:
;   Player_Initialise allocates a new one, so the old one stayed on screen.
; - Toxic Caves only: when the player drowns or is eaten, Rexxon (game
;   object type $24) sets byte $30 of its animated object and finishes its
;   sequence in state $FF, where its update skips its state machine for
;   good. It is put back in its waiting state, as a level reload would.
; Then runs Player_Initialise.
; ---------------------------------------------------------------------------

CustomRespawn_ResetObjects:
                move.w  (s_current_player_index).l,d0
                mulu.w  #$4C,d0                         ; sizeof(player data)
                movea.l #s_player_data_array,a0
                move.l  (a0,d0.l),d0                    ; player's animated object
                beq.s   @player_freed
                move.l  d0,-(sp)
                jsr     AnimObj_Reset
                addq.l  #4,sp
@player_freed:
                tst.w   (s_current_level).l             ; Toxic Caves?
                bne.s   @rexxon_done
                move.w  (s_level_num_game_objs_to_update).l,d1
                subq.w  #1,d1
                bmi.s   @rexxon_done
                movea.l #s_game_object_id_array,a1
@object:
                move.w  (a1)+,d0
                mulu.w  #$22,d0                         ; sizeof(GameObject)
                movea.l #s_game_object_array,a0
                adda.l  d0,a0
                cmpi.b  #$24,$E(a0)                     ; Rexxon?
                bne.s   @next
                clr.b   8(a0)                           ; state 0: waiting
                clr.w   $C(a0)                          ; state timer
                move.l  (a0),d0
                beq.s   @next
                movea.l d0,a0
                clr.b   $30(a0)                         ; player drowned (1) / eaten (2)
@next:
                dbf     d1,@object
@rexxon_done:
                jmp     Player_Initialise
