; ---------------------------------------------------------------------------
; ROAU optimised updates: RunOptimisedAnimationsUpdate (the animated object
; loop) and its helpers. spinball_modified.asm only.
; ---------------------------------------------------------------------------

s_camera_x_pos = s_camera_x_pos ; $FF5754 + 2
s_camera_y_pos = s_camera_y_pos ; $FF55AA + 2

ROAU_sub_D65B0:
                if OPT_ANIM_ROUTINES
                jmp     ROAU_sub_D65B0_Opt  ; replaces movea.l a2,a1 / btst #2,$22(a1) (src/opt/opt_end.asm)
                dc.w    $FFFF
                else
                movea.l a2,a1
                btst    #2,$22(a1)
                endc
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
                if OPT_ANIM_SLOT_LIMIT
                jsr     ROAU_SetupSlotScan  ; a2 = slot 0, d2 = slots to scan (src/opt/opt_end.asm)
                nop                         ; keeps the code after this at the same addresses
                nop
                else
                movea.l #s_animated_game_object_array,a2 ; #$FFAD24
                move.w  #$100,d2    ; animated object slots left to scan
                endc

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
                tst.b   $2B(a2)
                beq.w   ROAU_loc_D57F6
                lea     $22(a2),a6
                movea.l $3A(a2),a3      ; game_sprite ptr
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
                bcc.w   ROAU_loc_D581A                  ; timer was not 0
                addq.b  #1,$2A(a2)                      ; it was 0: let the routine run
@temps_call:
                move.l  a2,-(sp)
                if OPT_ANIM_ROUTINES
                jsr     AnimObj_UpdateTemporaries_Opt
                else
                jsr     AnimObj_UpdateTemporaries
                endc
                nop
                addq.l  #4,sp
                bra.w   ROAU_loc_D581A
; ---------------------------------------------------------------------------

ROAU_loc_D57F6:
                ; Untimed object (most of them). Clearing bit 3 is deferred to
                ; ROAU_Untimed_Skip / ROAU_Untimed_Done, where it is cleared
                ; together with bit 6: nothing in between reads it.
                ; The camera border test runs before the hidden ($3FFF) test:
                ; neither has side effects and both lead to ROAU_Untimed_Skip,
                ; so the order does not matter, and an object outside the
                ; border (most of the idle ones) is skipped without loading a3.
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
                movea.l $3A(a2),a3              ; game_sprite ptr
                cmpi.w  #$3FFF,8(a3)
                beq.s   ROAU_Untimed_Skip
                lea     $22(a2),a6
                move.l  (a3),d3         ; cached screen xpos|ypos
                bsr.w   ROAU_AnimObj_UpdateFlags_ShouldRender
                bra.s   ROAU_Untimed_Done

; Hidden or outside the camera border: nothing has written the game sprite
; in this pass, so its screen position is unchanged (the original's
; cmp.l (a3),d3 at ROAU_loc_D5834 is always equal here). a3 and a6 are
; only loaded on the rare paths that use them.
ROAU_Untimed_Skip:
                move.w  $22(a2),d0
                andi.w  #$FFB7,d0       ; bits 3 and 6, as at ROAU_Untimed_Done
                move.w  d0,$22(a2)
                tst.b   d0
                bmi.s   @call_ugs       ; bit 7: update the game sprite
                tst.w   d0
                bmi.s   @reset          ; bit 15: reset
                lea     $40(a2),a2      ; sizeof(AnimatedGameObj)
                bra.w   ROAU_Scan
@call_ugs:
                lea     $22(a2),a6
                movea.l $3A(a2),a3
                move.l  (a3),d3         ; needed by the comparison after the call
                bra.s   ROAU_CallUpdateGameSprite
@reset:
                lea     $22(a2),a6
                movea.l $3A(a2),a3
                bra.w   ROAU_loc_D5878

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
                if OPT_ANIM_ROUTINES
                jsr     AnimObj_UpdateGameSprite_Opt
                else
                jsr     AnimObj_UpdateGameSprite
                endc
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
                if OPT_ANIM_ROUTINES
                jsr     GameSprite_RefreshVDPSpriteData_Opt
                else
                jsr     GameSprite_RefreshVDPSpriteData
                endc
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
