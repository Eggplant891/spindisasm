; ---------------------------------------------------------------------------
; spinball_modified optimisations added after the sprite DMA export, included
; at the very end of the ROM (after src/sprite_data/vdp_format/). New routines
; go here, after the ones already here, so that nothing earlier in the ROM
; moves: save states made in an earlier build then keep working, since the
; code addresses they hold (return addresses, the PC) stay valid.
; Each section is under its flag, as in src/opt/opt.asm.
; ---------------------------------------------------------------------------
                if OPT_OBJECT_OFFSETS|OPT_ANIM_SLOT_LIMIT
; ---------------------------------------------------------------------------
; Level_InitialiseGameObjects, then (OPT_ANIM_SLOT_LIMIT) the slot high-water
; mark is recomputed, and (OPT_OBJECT_OFFSETS) the game object update list
; (s_game_object_id_array) is converted from object numbers to byte offsets
; into s_game_object_array (number * sizeof(GameObject), $22), so the level
; update loops skip the multiply for every object, every update. The list is
; only written by the level init routines this calls, and only read by the
; level update loops and CustomRespawn_ResetObjects, all of which read
; offsets when this flag is set.
; ---------------------------------------------------------------------------

Level_InitialiseGameObjects_Opt:
                jsr     Level_InitialiseGameObjects
                if OPT_ANIM_SLOT_LIMIT
                bsr.w   AnimSlot_Recompute
                endc
                if OPT_OBJECT_OFFSETS
                move.w  (s_level_num_game_objs_to_update).l,d1
                subq.w  #1,d1
                bmi.s   @done
                movea.l #s_game_object_id_array,a0
@entry:
                move.w  (a0),d0
                mulu.w  #$22,d0
                move.w  d0,(a0)+
                dbf     d1,@entry
@done:
                endc
                rts
                endc

; ---------------------------------------------------------------------------
; Animated object slot high-water mark (OPT_ANIM_SLOT_LIMIT)
;
; The ROAU loop scans all 256 animated object slots, but a level only uses
; the lower ones. Every slot is handed out by GameSprite_GetMaskedSpriteIndex
; (first free slot from a start index), so its exit records the highest slot
; it has handed out in ANIM_SLOT_MAX, which only ever grows. At each level
; start it is recomputed from the slots in use (Level_InitialiseGameObjects_Opt),
; which also covers slots handed out before that and anything another mode
; left in the byte. During level gameplay (RunUpdate, which sets
; ANIM_SLOT_GAMEPLAY) the loop scans slots 0 to ANIM_SLOT_MAX only; every
; other caller (menus, credits, transitions) still scans all 256.
; Both bytes sit in the unused fourth word of s_ring_sprite_id_array (rings
; use three), which nothing else reads or writes.
; ---------------------------------------------------------------------------
                if OPT_ANIM_SLOT_LIMIT

ANIM_SLOT_MAX           = $FFEE7A       ; byte: highest slot handed out
ANIM_SLOT_GAMEPLAY      = $FFEE7B       ; byte: ANIM_SLOT_MAGIC while RunUpdate runs the loop
ANIM_SLOT_MAGIC         = $A5

GameSprite_GetMaskedSpriteIndex_Exit:
                tst.w   d0
                bmi.s   @done                           ; no free slot
                cmp.b   (ANIM_SLOT_MAX).l,d0
                bls.s   @done
                move.b  d0,(ANIM_SLOT_MAX).l
@done:
                movem.l (sp)+,d1-d2
                rts

RunAnimatedObjectsUpdate_Gameplay:
                move.b  #ANIM_SLOT_MAGIC,(ANIM_SLOT_GAMEPLAY).l
                jsr     RunAnimatedObjectsUpdate
                clr.b   (ANIM_SLOT_GAMEPLAY).l
                rts

; ROAU: a2 = first slot, d2 = number of slots to scan. A mark of 0 means it
; has not been set since the level started (a save state from a build
; without it): it is recomputed from the slots in use first. Keeps d0-d1/a0-a1.
ROAU_SetupSlotScan:
                movea.l #s_animated_game_object_array,a2
                move.w  #$100,d2
                cmpi.b  #ANIM_SLOT_MAGIC,(ANIM_SLOT_GAMEPLAY).l
                bne.s   @done
                tst.b   (ANIM_SLOT_MAX).l
                bne.s   @limit
                movem.l d0-d1/a0-a1,-(sp)
                bsr.s   AnimSlot_Recompute
                movem.l (sp)+,d0-d1/a0-a1
@limit:
                moveq   #0,d2
                move.b  (ANIM_SLOT_MAX).l,d2
                addq.w  #1,d2
@done:
                rts

; ANIM_SLOT_MAX = the highest slot that is allocated (its game sprite has a
; frame asset, as GameSprite_GetMaskedSpriteIndex tests) or whose animated
; object is active, activated or waiting for activation
AnimSlot_Recompute:
                movea.l #s_active_sprite_array+$FF*$2C,a0
                movea.l #s_animated_game_object_array+$FF*$40,a1
                move.w  #$FF,d0
@slot:
                tst.l   $A(a0)
                bne.s   @found
                move.w  $24(a1),d1
                andi.w  #$E000,d1
                bne.s   @found
                lea     -$2C(a0),a0
                lea     -$40(a1),a1
                dbf     d0,@slot
                moveq   #0,d0
@found:
                move.b  d0,(ANIM_SLOT_MAX).l
                rts
                endc

; ---------------------------------------------------------------------------
; AnimObj_UpdateActivationStates_Opt pass 2 (OPT_ACTIVATION), jumped to from
; src/opt/opt.asm with the same registers and stack. As before, with the
; camera bounds kept in registers instead of read from memory for every
; object, and the flag word at $22 kept in d0 from @after_update to
; @check_sprite.
; ---------------------------------------------------------------------------
                if OPT_ACTIVATION

AnimObj_UpdateActivationStates_Pass2:
                ; The callees are C routines that may clobber d0-d1/a0-a1, so
                ; the sector list pointer is kept in d5. The camera bounds are
                ; kept in d2 (top), d3 (bottom), a0 (left) and a1 (right); nothing
                ; here changes them, and a0/a1 are reloaded after every call.
                move.w  d5,d7
                subq.w  #1,d7
                move.l  sp,d5
                move.w  (s_camera_activation_bound_top).l,d2
                move.w  (s_camera_activation_bound_bottom).l,d3
                movea.w (s_camera_activation_bound_left).l,a0
                movea.w (s_camera_activation_bound_right).l,a1
@act_sector:
                movea.l d5,a6
                movea.w (a6),a6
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
                cmp.w   d2,d1                           ; top
                blt.s   @not_inside_1
                sub.w   $38(a2),d1
                cmp.w   d3,d1                           ; bottom
                bge.s   @not_inside_1
                move.w  $36(a2),d0
                lsr.w   #1,d0
                move.w  8(a2),d1
                add.w   d0,d1
                cmp.w   a0,d1                           ; left
                blt.s   @not_inside_1
                sub.w   d0,d1
                sub.w   d0,d1
                cmp.w   a1,d1                           ; right
                ble.s   @update_pos
@not_inside_1:
                btst    #7,$23(a2)                      ; $22 & $80
                beq.s   @update_temps
@update_pos:
                move.l  a2,-(sp)
                jsr     AnimObj_UpdateFlagsAndPositions_2
                addq.l  #4,sp
                movea.w (s_camera_activation_bound_left).l,a0
                movea.w (s_camera_activation_bound_right).l,a1
@update_temps:
                move.w  $22(a2),d0                      ; early return of AnimObj_UpdateTemporaries,
                andi.w  #$870,d0                        ; tested here (see ROAU_loc_D57EC)
                bne.s   @temps_call
                subq.b  #1,$2A(a2)
                bcc.s   @after_update
                addq.b  #1,$2A(a2)
@temps_call:
                move.l  a2,-(sp)
                if OPT_ANIM_ROUTINES
                jsr     AnimObj_UpdateTemporaries_Opt
                else
                jsr     AnimObj_UpdateTemporaries
                endc
                addq.l  #4,sp
                movea.w (s_camera_activation_bound_left).l,a0
                movea.w (s_camera_activation_bound_right).l,a1
                bra.s   @after_update
@untimed:
                cmpi.w  #$3FFF,8(a3)
                beq.s   @after_update
                ; inline @inside_camera
                move.w  $A(a2),d1
                cmp.w   d2,d1                           ; top
                blt.s   @after_update
                sub.w   $38(a2),d1
                cmp.w   d3,d1                           ; bottom
                bge.s   @after_update
                move.w  $36(a2),d0
                lsr.w   #1,d0
                move.w  8(a2),d1
                add.w   d0,d1
                cmp.w   a0,d1                           ; left
                blt.s   @after_update
                sub.w   d0,d1
                sub.w   d0,d1
                cmp.w   a1,d1                           ; right
                bgt.s   @after_update
                move.l  a2,-(sp)
                jsr     AnimObj_UpdateSprite
                addq.l  #4,sp
                movea.w (s_camera_activation_bound_left).l,a0
                movea.w (s_camera_activation_bound_right).l,a1
@after_update:
                move.w  $22(a2),d0
                andi.w  #$FFBF,d0
                move.w  d0,$22(a2)
                tst.b   d0                              ; $22 & $80
                bpl.s   @check_sprite_d0
                move.l  a2,-(sp)
                if OPT_ANIM_ROUTINES
                jsr     AnimObj_UpdateGameSprite_Opt
                else
                jsr     AnimObj_UpdateGameSprite
                endc
                addq.l  #4,sp
                movea.w (s_camera_activation_bound_left).l,a0
                movea.w (s_camera_activation_bound_right).l,a1
@check_sprite:
                move.w  $22(a2),d0
@check_sprite_d0:                                       ; d0 = $22(a2)
                tst.w   d0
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
                bra.s   @reload_bounds
@refresh:
                move.l  a3,-(sp)
                if OPT_ANIM_ROUTINES
                jsr     GameSprite_RefreshVDPSpriteData_Opt
                else
                jsr     GameSprite_RefreshVDPSpriteData
                endc
                addq.l  #4,sp
                bra.s   @reload_bounds
@reset:
                move.l  a2,-(sp)
                jsr     AnimObj_Reset
                addq.l  #4,sp
@reload_bounds:
                movea.w (s_camera_activation_bound_left).l,a0
                movea.w (s_camera_activation_bound_right).l,a1
@act_obj_next:
                dbf     d6,@act_obj
@act_next_sector:
                dbf     d7,@act_sector

                lea     8(sp),sp
                movem.l (sp)+,d2-d7/a2-a6
                rts
                endc

; ---------------------------------------------------------------------------
; Sprite priority sort, second version (OPT_SPRITE_SORT), jumped to from
; VDPPalette_UpdateAnimations_2_Opt. Same results and the same comparisons
; as the original Shell sort (gaps 40, 13, 4, 1 from $DF4), so sprites with
; equal keys keep exactly the same order. Differences from the first version:
; - the collection of the sprites in use is fully unrolled (constant offsets
;   and sprite numbers)
; - four sentinel entries with key $7FFF sit just before the array, so the
;   gap 4 and gap 1 passes stop on a key compare where the original stops at
;   the start of the array: the original stops either there or at a key that
;   is not lower, and a sentinel's key is never lower (keys are signed words)
; - the gap 1 pass shifts with a single move.l -(a1),4(a1)
; ---------------------------------------------------------------------------
                if OPT_SPRITE_SORT

VDPPalette_UpdateAnimations_2_Opt2:
                movem.l d1-d6/a2-a4,-(sp)
                lea     -(80+4)*4(sp),sp
                lea     4*4(sp),a4                      ; a4 = sort entries, after four sentinels
                move.l  #$7FFF,d0
                move.l  d0,-4(a4)
                move.l  d0,-8(a4)
                move.l  d0,-12(a4)
                move.l  d0,-16(a4)

                ; Collect the sprites in use, in sprite number order
                movea.l a4,a2
                movea.l #s_loaded_vdp_sprites,a3
SORT_COLLECT_N  set 0
                rept    80
                tst.b   SORT_COLLECT_N*8(a3)
                beq.s   *+2+12                          ; unused: skip the next three instructions
                move.b  #SORT_COLLECT_N,(a2)
                move.w  SORT_COLLECT_N*8+2(a3),2(a2)
                addq.l  #4,a2
SORT_COLLECT_N  set SORT_COLLECT_N+1
                endr
                move.l  a2,d5
                sub.l   a4,d5
                lsr.w   #2,d5                           ; d5 = number of sprites
                cmpi.w  #1,d5
                ble.w   @link                           ; a2 = end of the entries

                ; Shell sort, highest key first
                movea.l #SORT_GAPS,a3
@gap:
                move.w  (a3)+,d4                        ; gap
                cmp.w   d5,d4
                bge.s   @next_gap
                cmpi.w  #4,d4
                ble.s   @small_gap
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
                bra.s   @next_gap
@small_gap:                                             ; gap 4 or 1: the sentinels end the shifts
                cmpi.w  #1,d4
                beq.s   @gap1
                lea     4*4(a4),a0                      ; gap 4
@insert4:
                move.l  (a0),d1
                movea.l a0,a1
@shift4:
                cmp.w   -16+2(a1),d1
                ble.s   @place4
                move.l  -16(a1),(a1)
                lea     -16(a1),a1
                bra.s   @shift4
@place4:
                move.l  d1,(a1)
                addq.l  #4,a0
                cmpa.l  a2,a0
                bcs.s   @insert4
                bra.s   @next_gap
@gap1:
                lea     4(a4),a0
@insert1:
                move.l  (a0),d1
                movea.l a0,a1
@shift1:
                cmp.w   -4+2(a1),d1
                ble.s   @place1
                move.l  -(a1),4(a1)
                bra.s   @shift1
@place1:
                move.l  d1,(a1)
                addq.l  #4,a0
                cmpa.l  a2,a0
                bcs.s   @insert1
@next_gap:
                cmpi.w  #1,d4
                bgt.w   @gap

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
                lea     (80+4)*4(sp),sp
                movem.l (sp)+,d1-d6/a2-a4
                rts
                endc

; ---------------------------------------------------------------------------
; Animated object routines (OPT_ANIM_ROUTINES): AnimObj_UpdateTemporaries,
; AnimObj_UpdateGameSprite and AnimObj_UpdateStateMachine, entered by a jmp
; at the start of each original. Same results as the compiled originals:
; the flag word at $22 is kept in a register and tested with btst (reloaded
; after any call that can change it), the script word is read once, and the
; index arithmetic is done in words. Same calls with the same arguments, in
; the same order. Registers as in C: d0-d1/a0-a1 are not kept.
; ---------------------------------------------------------------------------
                if OPT_ANIM_ROUTINES

; d0.w = frame header for the object at 4(sp)
AnimObj_UpdateStateMachine_Opt:
                movem.l d2-d3/a2-a3,-(sp)
                movea.l $14(sp),a2
                btst    #3,$22(a2)                      ; $22 & $800
                beq.s   @script
                move.w  2(a2),d2
                bra.s   @have
@script:
                movea.l (a2),a0
                move.w  (a0),d3
                bmi.s   @command
                move.w  d3,d2
                bra.s   @have
@command:
                move.w  d3,d0
                andi.w  #$1F00,d0
                cmpi.w  #$D00,d0
                bne.s   @sprite_frame
                addq.l  #2,(a2)
                movea.l (a2),a0
                move.w  d3,d0
                andi.w  #$6000,d0
                cmpi.w  #$4000,d0
                bne.s   @table
                move.w  (a0),d2
                move.l  d3,-(sp)
                move.l  a2,-(sp)
                jsr     Animation_SetFrameSpriteIndex
                addq.l  #8,sp
                add.w   d0,d2
                bra.s   @have
@table:
                movea.l (a0),a3
                addq.l  #2,(a2)
                move.l  d3,-(sp)
                move.l  a2,-(sp)
                jsr     Animation_SetFrameSpriteIndex
                addq.l  #8,sp
                andi.l  #$FFFF,d0
                add.l   d0,d0
                adda.l  d0,a3
                move.w  (a3),d2
                bra.s   @have
@sprite_frame:
                moveq   #0,d0
                move.b  $3F(a2),d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0                           ; * sizeof(GameSprite) ($2C)
                movea.l #s_active_sprite_array+8,a0     ; its frame header
                move.w  (a0,d0.w),d2
@have:
                moveq   #0,d0
                move.w  d2,d0
                cmpi.w  #$3FFF,d2
                beq.s   @done
                move.w  $22(a2),d1
                eor.w   d2,d1
                btst    #14,d1                          ; flip bit differs from the object's?
                beq.s   @same
                andi.w  #$BFFF,d0
                ori.w   #$8000,d0
                bra.s   @done
@same:
                andi.w  #$3FFF,d0
@done:
                movem.l (sp)+,d2-d3/a2-a3
                rts

AnimObj_UpdateGameSprite_Opt:
                movem.l d2/a2-a3,-(sp)
                movea.l $10(sp),a2
                andi.w  #$FF7F,$22(a2)
                move.l  a2,-(sp)
                bsr.w   AnimObj_UpdateStateMachine_Opt
                addq.l  #4,sp
                move.w  d0,d2
                moveq   #0,d0
                move.b  $3F(a2),d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0                           ; * sizeof(GameSprite) ($2C)
                movea.l #s_active_sprite_array,a3
                adda.w  d0,a3
                move.w  $22(a2),d0
                andi.w  #3,d0
                beq.s   @refresh
                cmp.w   8(a3),d2
                beq.s   @done
                moveq   #0,d0
                move.w  d2,d0
                move.l  d0,-(sp)
                move.l  a3,-(sp)
                jsr     GameSprite_Update
                addq.l  #8,sp
                bra.s   @drawn
@refresh:
                move.l  a3,-(sp)
                if OPT_ANIM_ROUTINES
                jsr     GameSprite_RefreshVDPSpriteData_Opt
                else
                jsr     GameSprite_RefreshVDPSpriteData
                endc
                addq.l  #4,sp
                move.w  d2,8(a3)
@drawn:
                ori.w   #8,$22(a2)
@done:
                movem.l (sp)+,d2/a2-a3
                rts

AnimObj_UpdateTemporaries_Opt:
                movem.l d2/a2-a3,-(sp)
                movea.l $10(sp),a3
@top:
                move.w  $22(a3),d1
                move.w  d1,d0
                andi.w  #$870,d0
                beq.s   @timer
                btst    #11,d1
                beq.s   @no_wait
                jsr     WaitForIRQ
                move.w  $22(a3),d1
@no_wait:
                btst    #5,d1
                beq.s   @no_20
                btst    #1,d1
                beq.w   @done
@no_20:
                btst    #4,d1
                beq.s   @no_10
                movea.l (a3),a0
                move.w  (a0),d0
                move.l  d0,-(sp)
                move.l  a3,-(sp)
                jsr     Animation_SetFrameSpriteIndex
                addq.l  #8,sp
                tst.w   d0
                beq.w   @done
                andi.w  #$FFEF,$22(a3)
                move.w  $22(a3),d1
@no_10:
                btst    #6,d1
                beq.s   @timer
                move.w  $24(a3),d0
                move.w  (s_main_loop_tick).l,d1
                eor.w   d1,d0
                btst    #0,d0                           ; updates only on alternate ticks
                beq.w   @done
@timer:
                subq.b  #1,$2A(a3)
                bcc.w   @done                           ; it was not 0
                clr.w   $32(a3)
                clr.w   $34(a3)
                moveq   #0,d2
                bra.s   @step
@anim:
                clr.l   -(sp)
                move.l  a3,-(sp)
                jsr     AnimObj_UpdateAnimation_Opt
                addq.l  #8,sp
                move.l  d0,d2
                bne.s   @after
@step:
                addq.l  #2,(a3)
                movea.l (a3),a0
                tst.w   (a0)
                bmi.s   @anim
@after:
                moveq   #2,d0
                cmp.l   d2,d0
                beq.s   @done
                move.l  a3,-(sp)
                bsr.w   AnimObj_UpdateGameSprite_Opt
                addq.l  #4,sp
                move.b  $2B(a3),d0
                subq.b  #1,d0
                move.b  d0,$2A(a3)
                tst.b   7(a3)
                beq.s   @done
@chain:
                moveq   #0,d0
                move.b  7(a3),d0
                lsl.w   #6,d0
                movea.l #s_animated_game_object_array,a2
                adda.w  d0,a2
                tst.w   $22(a2)
                bpl.s   @wake
                andi.w  #$FFF7,$24(a2)
                move.b  7(a2),7(a3)
                tst.b   7(a2)
                beq.s   @done
                clr.b   7(a2)
                bra.s   @chain
@wake:
                ori.w   #8,$24(a2)
                clr.b   $2A(a2)
                movea.l a2,a3
                bra.w   @top
@done:
                movem.l (sp)+,d2/a2-a3
                rts
                endc

; ---------------------------------------------------------------------------
; AnimObj_UpdateAnimation (OPT_ANIM_ROUTINES), entered by a jmp at the start
; of the original, with AnimObj_DecodeCurrentAnimFrame done inline. It sets
; up the same registers and stack frame as the original (d3 = arg 2, a2 =
; object, a3/a4/a5 as the command handlers expect), writes the same globals
; (s_anim_command_type, s_anim_command_data, s_anim_frame_data_size,
; s_anim_current_processing) and then dispatches through the original jump
; table into the original command handlers, which end at its exit.
; ---------------------------------------------------------------------------
                if OPT_ANIM_ROUTINES

AnimObj_UpdateAnimation_Opt:
                movem.l d2-d4/a2-a5,-(sp)
                move.l  $24(sp),d3
                movea.l $20(sp),a2
                movea.l #s_anim_current_processing,a3
                movea.l #AnimObj_UpdateFlagsAndPositions_2,a4
                movea.l #IsObjectInsideCameraActivationBorder,a5
                movea.l (a2),a0
                move.w  (a0),d1                         ; command word
                move.w  d1,d0
                andi.w  #$1F00,d0
                lsr.w   #8,d0
                move.w  d0,(s_anim_command_type).l
                cmpi.w  #$D,d0
                bne.s   @decode
                moveq   #1,d0
                jmp     loc_D5DF2
@decode:                                                ; AnimObj_DecodeCurrentAnimFrame
                move.w  d1,d2
                andi.w  #$FF,d2
                move.w  d2,(s_anim_command_data).l
                move.w  d1,d4
                andi.w  #$6000,d4                       ; d4 = frame data size
                move.w  d4,(s_anim_frame_data_size).l
                cmpi.w  #$1F,d0
                bne.s   @not_1f
                move.w  d2,(s_anim_command_type).l
                addq.l  #2,(a2)
                movea.l (a2),a0
                move.w  (a0),d2
                move.w  d2,(s_anim_command_data).l
                tst.w   d4
                bne.s   @frame
                bra.w   @decoded
@not_1f:
                tst.w   d4
                bne.s   @frame
                cmpi.w  #$80,d2
                bcs.w   @decoded
                ori.w   #$FF00,d2
                bra.w   @decoded
@frame:
                move.l  d2,-(sp)                        ; (only its low word is read)
                move.l  a2,-(sp)
                jsr     Animation_SetFrameSpriteIndex
                addq.l  #8,sp
                move.w  d0,d2
                cmpi.w  #$2000,d4
                beq.w   @decoded
                addq.l  #2,(a2)
                movea.l (a2),a0
                move.l  (a0),d0
                andi.l  #$FFFFFFF,d0
                move.l  d0,(a3)
                movea.l (a2),a0
                addq.l  #2,(a2)
                move.w  (a0),d1
                cmpi.w  #$4000,d4
                beq.s   @decoded
                move.w  d1,d0
                andi.w  #$F000,d0
                beq.s   @byte_1
                cmpi.w  #$1000,d0
                beq.s   @byte_2
                cmpi.w  #$2000,d0
                beq.s   @byte_2_1
                cmpi.w  #$4000,d0
                beq.s   @word_2
                cmpi.w  #$5000,d0
                beq.s   @word_4
                cmpi.w  #$6000,d0
                beq.s   @word_4_2
@byte_1:
                moveq   #0,d0
                move.w  d2,d0
                bra.s   @byte
@byte_2:
                moveq   #0,d0
                move.w  d2,d0
                add.l   d0,d0
                bra.s   @byte
@byte_2_1:
                moveq   #0,d0
                move.w  d2,d0
                add.l   d0,d0
                addq.l  #1,d0
@byte:
                movea.l (a3),a0
                adda.l  d0,a0
                moveq   #0,d0
                move.b  (a0),d0
                cmpi.w  #$80,d0
                bcs.s   @byte_done
                ori.w   #$FF00,d0
@byte_done:
                move.w  d0,d2
                bra.s   @decoded
@word_2:
                moveq   #0,d0
                move.w  d2,d0
                add.l   d0,d0
                bra.s   @word
@word_4:
                moveq   #0,d0
                move.w  d2,d0
                lsl.l   #2,d0
                bra.s   @word
@word_4_2:
                moveq   #0,d0
                move.w  d2,d0
                lsl.l   #2,d0
                addq.l  #2,d0
@word:
                add.l   d0,(a3)
                movea.l (a3),a0
                move.w  (a0),d2
@decoded:                                               ; d2.w = decoded value, as the original's move.w d0,d2
                moveq   #0,d0
                move.w  (s_anim_command_type).l,d0
                moveq   #$26,d1
                cmp.w   d1,d0
                bhi.s   @unknown
                add.w   d0,d0
                lea     off_D5B94,a0
                move.w  (a0,d0.w),d0
                jmp     (a0,d0.w)
@unknown:
                jmp     loc_D5DEA
                endc

; ---------------------------------------------------------------------------
; GameSprite_RefreshVDPSpriteData and ROAU_sub_D65B0 (OPT_ANIM_ROUTINES),
; entered by a jmp at the start of each original.
; - GameSprite_RefreshVDPSpriteData_Opt unlinks the game sprite from its
;   sprite frame pool entry's list with the two link pointers in registers
;   (the original reloads them; if a sprite links to itself its writes do not
;   change the values it reloads, so the result is the same).
; - ROAU_sub_D65B0_Opt (only called from the ROAU loop, where a4/a5 hold the
;   camera x/y) reads the flag word once and the camera from a4/a5.
; ---------------------------------------------------------------------------
                if OPT_ANIM_ROUTINES

GameSprite_RefreshVDPSpriteData_Opt:
                move.l  a2,-(sp)
                movea.l 8(sp),a2
                moveq   #0,d0
                move.b  $22(a2),d0
                cmpi.b  #$FF,d0
                beq.s   @done
                lsl.w   #4,d0
                movea.l #s_vdp_sprite_pool,a1
                adda.w  d0,a1
                move.l  $28(a2),d0                      ; previous
                move.l  $24(a2),d1                      ; next
                beq.s   @no_next_link
                tst.l   d0
                beq.s   @next
                movea.l d0,a0
                move.l  d1,$24(a0)
@next:
                movea.l d1,a0
                move.l  d0,$28(a0)
                cmpa.l  $C(a1),a2
                bne.s   @unlinked
                move.l  d1,$C(a1)
                bra.s   @unlinked
@no_next_link:
                tst.l   d0
                beq.s   @alone
                movea.l d0,a0
                move.l  d1,$24(a0)
                bra.s   @unlinked
@alone:                                                 ; no previous or next sprite
                if OPT_FRAME_POOL_FIT
                jsr     FPC_RefreshFree                 ; the same, and keeps the first-fit cache right
                nop
                else
                tst.b   1(a1)
                bne.s   @unlinked
                clr.b   (a1)
                endc
@unlinked:
                move.b  #$FF,$22(a2)
@done:
                movea.l (sp)+,a2
                rts

ROAU_sub_D65B0_Opt:
                movea.l a2,a1
                move.w  $22(a1),d1                      ; flags
                btst    #10,d1                          ; $22 & $400: follows a parent
                beq.s   @screen
                moveq   #0,d0
                move.b  6(a1),d0
                lsl.w   #6,d0
                movea.l #s_animated_game_object_array,a0
                adda.w  d0,a0
                tst.b   $22(a0)                         ; parent $22 & $8000
                bpl.s   @follow
                ori.w   #$8000,d1
                move.w  d1,$22(a1)
                bra.s   @screen
@follow:
                move.w  8(a0),d0
                add.w   $12(a1),d0
                move.w  d0,8(a1)
                move.w  $A(a0),d0
                add.w   $14(a1),d0
                move.w  d0,$A(a1)
@screen:
                movea.l $3A(a1),a0
                move.w  $A(a1),d0
                add.w   $20(a1),d0
                sub.w   a5,d0                           ; camera y
                move.w  d0,2(a0)
                move.w  8(a1),d0
                sub.w   a4,d0                           ; camera x
                btst    #14,d1                          ; flipped (the original's btst #6,$22: bit 6 of the high byte)
                beq.s   @no_flip
                sub.w   $1E(a1),d0
                bra.s   @x
@no_flip:
                add.w   $1E(a1),d0
@x:
                move.w  d0,(a0)
                bclr    #0,d1                           ; bit 0 = bit 1
                btst    #1,d1
                beq.s   @bit0
                bset    #0,d1
@bit0:
                move.w  d1,$22(a1)
                move.w  $36(a1),d0
                lsr.w   #1,d0
                move.w  (a0),d1
                sub.w   d0,d1
                cmpi.w  #$140,d1
                bge.s   @off
                add.w   d0,d1
                add.w   d0,d1
                blt.s   @off
                move.w  2(a0),d0
                blt.s   @off
                sub.w   $38(a1),d0
                cmpi.w  #$DF,d0
                bge.s   @off
                ori.w   #2,$22(a1)
                rts
@off:
                andi.w  #$FFFD,$22(a1)
                rts
                endc

; ---------------------------------------------------------------------------
; VDP_UpdateOSDTileData (OPT_OSD_TILES), in VBlank, entered by a jmp at the
; start of the original. Same writes in the same order: the tilemap rows of
; the message buffer ($FF009C) to the plane, each row after its VRAM write
; command (SetVRAMWriteAddr, inlined: it only reads the address word). The
; first-line mode's six masked rows of 20 are unrolled, and the other mode's
; three rows of s_OSD_msg_width_in_tiles use a dbf loop with the data port in
; a register, instead of the original's counters compared with memory.
; ---------------------------------------------------------------------------
                if OPT_OSD_TILES

OSD_VRAM_ROW:   macro                                   ; VRAM write command for address d4
                moveq   #0,d0
                move.w  d4,d0
                lsl.l   #2,d0
                lsr.w   #2,d0
                ori.w   #$4000,d0
                swap    d0
                move.l  d0,(a0)
                endm

OSD_MASKED_ROW: macro                                   ; 20 words from a2, priority bit cleared
                rept    20
                move.w  (a2)+,d0
                andi.w  #$7FFF,d0
                move.w  d0,(a1)
                endr
                endm

VDP_UpdateOSDTileData_Opt:
                movem.l d2-d4/a2-a5,-(sp)
                move.w  (s_level_data_load_status_flags).l,d0
                andi.w  #8,d0
                beq.w   @done
                move.w  (s_OSD_first_line_mode).l,d3
                andi.w  #$FFF7,(s_level_data_load_status_flags).l
                pea     (2).w
                jsr     VDP_SetPaletteUploadRequestFlag
                addq.l  #4,sp
                tst.b   (s_OSD_should_update_tile_data_flag).l
                beq.w   @done
                clr.b   (s_OSD_should_update_tile_data_flag).l
                lea     ($C00004).l,a0
                lea     ($C00000).l,a1
                move.w  #$8F02,(a0)
                move.w  ($FFF212).l,d4                  ; VRAM address of the first row
                tst.w   d3
                beq.w   @plain
                ; first-line mode: rows of 20 from buffer words 0, 40, 80, then 20, 60, 100
                ; (the buffer holds rows of 40 words; the original adds $14 after each row)
                movea.l #$FF009C,a2
                OSD_VRAM_ROW
                OSD_MASKED_ROW
                lea     20*2(a2),a2
                addi.w  #$80,d4
                OSD_VRAM_ROW
                OSD_MASKED_ROW
                lea     20*2(a2),a2
                addi.w  #$80,d4
                OSD_VRAM_ROW
                OSD_MASKED_ROW
                move.w  ($FFF212).l,d4
                addi.w  #$180,d4
                movea.l #$FF009C+20*2,a2
                OSD_VRAM_ROW
                OSD_MASKED_ROW
                lea     20*2(a2),a2
                addi.w  #$80,d4
                OSD_VRAM_ROW
                OSD_MASKED_ROW
                lea     20*2(a2),a2
                addi.w  #$80,d4
                OSD_VRAM_ROW
                OSD_MASKED_ROW
                bra.s   @done
@plain:                                                 ; three rows of the message width
                movea.l #$FF009C,a2
                move.w  (s_OSD_msg_width_in_tiles).l,d2
                subq.w  #1,d2                           ; words per row - 1 (negative: none)
                moveq   #3-1,d3
@row:
                OSD_VRAM_ROW
                move.w  d2,d1
                bmi.s   @next_row
@word:
                move.w  (a2)+,(a1)
                dbf     d1,@word
@next_row:
                addi.w  #$80,d4
                dbf     d3,@row
@done:
                movem.l (sp)+,d2-d4/a2-a5
                rts
                endc

; ---------------------------------------------------------------------------
; OSD message redraw (OPT_OSD_REDRAW). Same buffer contents as before:
; - OSD_UpdateTilesInRAM_Fill (jumped to from inside OSD_UpdateTilesInRAM)
;   fills the three blank rows (a3, a2, a4 with tiles d3, d5, d4) two words
;   at a time, then one word for an odd width. A width of 0 or less runs the
;   original loop (loc_DE984) unchanged.
; - OSD_ScrollMsgLoop_Opt2 (jumped to from loc_DF222) draws the message's
;   characters: while the column is left of the message it skips whole
;   characters by their column count (no glyph lookup); from column 0 on it
;   draws without the lower bound test, which can no longer fail, and stops
;   at the message width as before.
; ---------------------------------------------------------------------------
                if OPT_OSD_REDRAW

OSD_UpdateTilesInRAM_Fill:
                move.w  (s_OSD_msg_width_in_tiles).l,d0
                bgt.s   @fill
                jmp     loc_DE984                       ; 0 or less: the original loop
@fill:
                move.w  d3,d1                           ; each tile in both halves of a long
                swap    d3
                move.w  d1,d3
                move.w  d5,d1
                swap    d5
                move.w  d1,d5
                move.w  d4,d1
                swap    d4
                move.w  d1,d4
                move.w  d0,d1
                lsr.w   #1,d1                           ; pairs of words
                beq.s   @odd
                subq.w  #1,d1
@pair:
                move.l  d3,(a3)+
                move.l  d5,(a2)+
                move.l  d4,(a4)+
                dbf     d1,@pair
@odd:
                btst    #0,d0
                beq.s   @done
                move.w  d3,(a3)+
                move.w  d5,(a2)+
                move.w  d4,(a4)+
@done:
                jmp     OSD_UpdateTilesInRAM_FillDone

; In: d2 = column, d3 = first tile of the font, d4 = message width in
;     tiles, a2 = tilemap row 0 at column d2, a5 = next character.
;     d6, d7, a4 are free (restored by OSD_ProcessAnimationForMsg).
OSD_SCROLL_COLUMN: macro                                ; glyph column a3 to tilemap column a2
                move.w  (a3),d0
                add.w   d3,d0
                move.w  d0,(a2)
                move.w  8(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,d6.w)
                move.w  $10(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,d7.w)
                endm

OSD_ScrollMsgLoop_Opt2:
                move.w  d4,d6
                add.w   d6,d6                           ; d6 = row 1 offset
                move.w  d6,d7
                add.w   d7,d7                           ; d7 = row 2 offset
                movea.l #word_7E45A,a1                  ; glyph index per character
                movea.l #dword_C1430,a0                 ; columns per character
                movea.l #unk_7DE1A,a4                   ; glyph tiles
@left:                                                  ; columns left of the message
                tst.w   d2
                bpl.s   @visible_next
                move.b  (a5)+,d5
                beq.w   @done
                ext.w   d5
                move.b  (a0,d5.w),d1
                cmpi.b  #1,d1
                beq.s   @left_1
                cmpi.b  #2,d1
                bne.s   @left                           ; no columns
                cmpi.w  #-1,d2
                beq.s   @left_partial
                addq.l  #4,a2                           ; both columns left of the message
                addq.w  #2,d2
                bra.s   @left
@left_1:
                addq.l  #2,a2
                addq.w  #1,d2
                bra.s   @left
@left_partial:                                          ; two columns at -1 and 0: draw the second
                add.w   d5,d5
                move.w  (a1,d5.w),d0
                ext.l   d0
                add.l   d0,d0
                lea     2(a4,d0.l),a3
                addq.l  #2,a2
                addq.w  #1,d2
                bra.s   @column
@visible_next:
                move.b  (a5)+,d5
                beq.s   @done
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
                bne.s   @visible_next                   ; no columns
                cmp.w   d4,d2                           ; two columns: first one
                bge.s   @done
                OSD_SCROLL_COLUMN
                addq.l  #2,a2
                addq.l  #2,a3
                addq.w  #1,d2
@column:
                cmp.w   d4,d2
                bge.s   @done
                OSD_SCROLL_COLUMN
                addq.l  #2,a2
                addq.w  #1,d2
                bra.s   @visible_next
@done:
                jmp     loc_DF228
                endc

; ---------------------------------------------------------------------------
; RunUpdate_Rings_Opt2 (OPT_RING_WRITES), entered by a jmp at the start of
; RunUpdate_Rings_Opt. The same, except that a visible ring that kept its VDP
; sprite does not queue its sprite table write when the write would be the
; same as last update's: same screen position (kept in its game sprite) and
; the animation frame did not advance. The VDP keeps sprite table entries,
; so VRAM is unchanged; only the write queue in RAM differs. A newly
; allocated VDP sprite is always written (a freed one has its tile cleared).
; ---------------------------------------------------------------------------
                if OPT_RING_WRITES

RunUpdate_Rings_Opt2:
                link    a6,#-8
                movem.l d2-d7/a2-a5,-(sp)
                move.w  #$8F02,($C00004).l
                moveq   #0,d5                           ; bit 16: the animation frame changed
                subq.b  #1,(s_ring_anim_frame_timer).l
                bne.s   @frame_ok
                bset    #16,d5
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
                bra.s   @write                          ; a new VDP sprite: always queue its write
@have_slot:
                ; The VDP keeps sprite table entries, so the write can be left out
                ; when the ring kept its VDP sprite and its screen position and
                ; the animation frame (tile, x offset) are unchanged
                move.w  2(a2),d1
                sub.w   (s_camera_x_pos).l,d1
                swap    d1
                move.w  4(a2),d1
                sub.w   (s_camera_y_pos).l,d1           ; d1 = screen x | y
                cmp.l   (a3),d1
                bne.s   @write
                btst    #16,d5
                bne.s   @write
                moveq   #0,d0                           ; unchanged: the same RAM writes, no queued write
                move.b  (a5),d0
                lsl.w   #3,d0
                movea.l #s_loaded_vdp_sprites,a0
                adda.w  d0,a0
                move.b  #5,4(a0)
                move.w  4(a3),2(a0)
                bra.w   @next
@write:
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
                endc

                if OPT_FRAME_POOL_WALK
; ---------------------------------------------------------------------------
; GameSprite_Update (loc_D7DDA), new frame: look the frame up in the sprite
; frame pool and, when it is not there, reserve its tiles, in one walk of the
; pool list instead of two (SpriteFrame_AllocateToPool, then
; SpriteFramePool_ReserveNumVDPSprites).
; The lookup returns the first used node, in list order, holding the frame.
; The reserve's first pass takes the first free node, in list order, big
; enough for the tiles (rounded up to 4) and splits off the rest. This walk
; records that node on the way, and only when the whole list has no match
; does it split it, with the same writes in the same order. If no free node
; is big enough, the original reserve runs (it coalesces and tries again).
; In: d5 = frame, d2 = tiles. Out: d3.b = node. d4-d7/a2-a5 are kept.
; ---------------------------------------------------------------------------

GameSprite_FindOrReserveFrame_Opt:
                movem.l d4/d6/a2-a3,-(sp)
                lea     (s_vdp_sprite_pool).l,a0
                move.w  d2,d4
                addq.w  #3,d4
                andi.w  #$FFFC,d4                       ; tiles rounded up to 4, as the reserve does
                moveq   #-1,d6                          ; $FF: end of the list
                movea.l a0,a1                           ; node 0 heads the list
                bra.s   @a_test

; No free node big enough found yet
@a_next:
                moveq   #0,d0
                move.b  2(a1),d0
                cmp.b   d6,d0
                beq.s   @no_fit
                lsl.w   #4,d0
                lea     (a0,d0.w),a1
@a_test:
                tst.b   (a1)
                bne.s   @a_used
                move.w  6(a1),d1
                sub.w   d4,d1
                bmi.s   @a_next
                movea.l a1,a2                           ; the node the reserve would take
                bra.s   @b_next
@a_used:
                cmp.l   8(a1),d5
                bne.s   @a_next
@found:
                move.l  a1,d0
                sub.l   a0,d0
                lsr.w   #4,d0
                move.b  d0,d3
                movem.l (sp)+,d4/d6/a2-a3
                jmp     GameSprite_Update_FrameInPool

; The free node is found: only look for the frame now
@b_next:
                moveq   #0,d0
                move.b  2(a1),d0
                cmp.b   d6,d0
                beq.s   @reserve
                lsl.w   #4,d0
                lea     (a0,d0.w),a1
                tst.b   (a1)
                beq.s   @b_next
                cmp.l   8(a1),d5
                bne.s   @b_next
                bra.s   @found

@no_fit:
                movem.l (sp)+,d4/d6/a2-a3
                jmp     loc_D7E2A                       ; the original reserve

; Take a2 as SpriteFramePool_ReserveNumVDPSprites does: split off what is
; left into a spare node, unless it fits exactly or there is no spare node
@reserve:
                move.w  6(a2),d1
                sub.w   d4,d1                           ; tiles left over
                beq.s   @take
                moveq   #0,d0
                move.b  (s_sprite_frame_pool_end).l,d0  ; first spare node
                cmp.b   d6,d0
                beq.s   @take
                lsl.w   #4,d0
                lea     (a0,d0.w),a3
                clr.b   (a3)
                move.b  2(a2),2(a3)
                move.b  (s_sprite_frame_pool_end).l,2(a2)
                move.b  3(a3),(s_sprite_frame_pool_end).l
                move.w  4(a2),d0
                add.w   d4,d0
                move.w  d0,4(a3)
                move.w  d1,6(a3)
                move.w  d4,6(a2)
@take:
                move.b  #1,(a2)
                clr.b   1(a2)
                move.l  a2,d0
                sub.l   a0,d0
                lsr.w   #4,d0
                move.b  d0,d3
                movem.l (sp)+,d4/d6/a2-a3
                jmp     GameSprite_Update_LoopEnd
                endc

                if OPT_PIECE_QUEUE
; ---------------------------------------------------------------------------
; GameSprite_Update, new frame (from GameSprite_Update_LoopEnd): queue the
; tile upload of every piece of the frame (the loop at loc_D7EF0), then go on
; to loc_D7F82. The same queue entries and the same queue size as the
; original. The queue position is worked out once, the per-piece maths is
; 16-bit (it gives the same low words), and with OPT_SPRITE_DMA the lookup
; of SpriteDMA_QueueTiles is done here, without saving registers per piece.
; The queue size is added once at the end, after the entries are written.
; Registers are left as loc_D7F82 needs them: it reloads everything.
; ---------------------------------------------------------------------------

GameSprite_QueuePieces_Opt:
                move.w  -6(a6),d2                       ; var_6: pieces
                ble.w   @done
                movea.l -4(a6),a2                       ; var_4: piece records (x.w, y.w, h.b, w.b)
                move.w  d2,d0
                ext.l   d0
                move.l  d0,d1
                add.l   d0,d0
                add.l   d1,d0
                add.l   d0,d0
                lea     (a2,d0.l),a5                    ; pixel data after the records
                move.w  -$10(a6),d3                     ; var_10: first VRAM tile
                tst.w   (s_alternating_sprite_buffer_index_question).l
                beq.s   @buffer_a
                movea.l #s_sprite_buffer_B_size,a1
                movea.l #s_sprite_buffer_B_unknown,a3
                bra.s   @have_buffer
@buffer_a:
                movea.l #s_sprite_buffer_A_size,a1
                movea.l #s_sprite_buffer_A_unknown,a3
@have_buffer:
                move.l  a1,-(sp)
                move.w  (a1),d0
                move.w  d0,d1
                add.w   d1,d1
                add.w   d1,d0
                lsl.w   #3,d0
                sub.w   d1,d0                           ; * 22
                lea     (a3,d0.w),a3                    ; first queue entry
                if OPT_SPRITE_DMA
                lea     VDPSprites_PageIndex,a0
                endc
                subq.w  #1,d2

@piece:
                move.b  4(a2),d5
                ext.w   d5                              ; height
                move.b  5(a2),d6
                ext.w   d6                              ; bytes per row
                move.w  d3,$12(a3)                      ; VRAM tile
                move.w  d6,d4
                add.w   d4,d4
                addq.w  #7,d4
                asr.w   #3,d4                           ; width in tiles
                move.w  d5,d7
                addq.w  #7,d7
                asr.w   #3,d7                           ; height in tiles
                mulu.w  d4,d7
                add.w   d7,d3                           ; the next piece's tile
                if OPT_SPRITE_DMA
                move.l  a5,d0
                lsr.l   #8,d0                           ; page
                cmpi.l  #VDPSprites_NumPages,d0
                bhs.s   @copy                           ; past the export (or in RAM)
                add.w   d0,d0
                moveq   #0,d1
                move.w  (a0,d0.w),d1                    ; first entry in the page
                move.w  2(a0,d0.w),d4
                sub.w   d1,d4                           ; entries in the page
                beq.s   @copy
                subq.w  #1,d4
                move.l  d1,d0
                add.l   d1,d1
                add.l   d0,d1
                add.l   d1,d1
                add.l   d1,d1                           ; * VDPSPRITE_ENTRY_SIZE (12)
                lea     VDPSprites_Lookup,a1
                adda.l  d1,a1
                move.w  4(a2),d0                        ; height, width
@scan:
                cmpa.l  (a1),a5
                bne.s   @scan_next
                cmp.w   4(a1),d0
                beq.s   @dma
@scan_next:
                lea     VDPSPRITE_ENTRY_SIZE(a1),a1
                dbf     d4,@scan
                endc
@copy:                                                  ; type 0: VDP_SendSpriteData copies it
                clr.l   (a3)
                move.l  a5,4(a3)
                lea     4(a2),a1
                move.l  a1,8(a3)
                if OPT_SPRITE_DMA
                bra.s   @queued
@dma:                                                   ; type 3: one DMA of the converted block
                moveq   #3,d0
                move.l  d0,(a3)
                move.l  8(a1),4(a3)
                move.w  6(a1),8(a3)
                endc
@queued:
                move.w  d5,d0
                mulu.w  d6,d0
                ext.l   d0
                adda.l  d0,a5                           ; the next piece's pixel data
                addq.l  #6,a2
                lea     22(a3),a3
                dbf     d2,@piece

                movea.l (sp)+,a1
                move.w  -6(a6),d0
                add.w   d0,(a1)                         ; the queue size, + 1 per piece
@done:
                jmp     loc_D7F82
                endc

                if OPT_LP_OBJECT_LOOP
; ---------------------------------------------------------------------------
; RunUpdate_LavaPowerhouse's object loop (src/levels/lava_powerhouse/update.asm)
; kept its index in a stack variable (var_2), stored, reloaded and compared
; with the object count in RAM for every object, then reloaded again to read
; the update list. Here a5 walks the update list and the loop ends at the
; list's end, worked out once and kept on the stack. Nothing else changes
; the count or the list during the loop (only the level init writes them),
; and no handler reads var_2. a5 is free in the loop except in the handler
; at loc_E2288, which keeps it with RunUpdate_LavaPowerhouse_E2288_Opt.
; ---------------------------------------------------------------------------

RunUpdate_LavaPowerhouse_LoopStart_Opt:
                clr.w   -2(a6)                          ; var_2, as the original
                lea     (s_game_object_id_array).l,a5
                move.w  (s_level_num_game_objs_to_update).l,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a5,d0.l),a0
                move.l  a0,-(sp)                        ; the end of the list

; From loc_E2F78, after each object
RunUpdate_LavaPowerhouse_Next_Opt:
                cmpa.l  (sp),a5
                bge.s   @done                           ; index >= count
                move.w  (a5)+,d0
                jmp     RunUpdate_LavaPowerhouse_HaveObject
@done:
                addq.l  #4,sp
                jmp     loc_E2F8A

; loc_E2288 with a5 kept
RunUpdate_LavaPowerhouse_E2288_Opt:
                move.l  a5,-(sp)
                movea.l #$FF8EE0,a5
                addq.w  #1,$C(a5)
                cmpi.w  #$C8,$C(a5)
                blt.s   @done
                clr.w   $C(a5)
                pea     (2).w
                pea     ($F).w
                move.l  (a5),-(sp)
                jsr     AnimObj_PlayAnimation
                pea     (2).w
                pea     ($F).w
                move.l  $22(a5),-(sp)
                jsr     AnimObj_PlayAnimation
                lea     $18(sp),sp
@done:
                movea.l (sp)+,a5
                jmp     loc_E22C4
                endc

                if OPT_LP_OBJECT_LOOP
; ---------------------------------------------------------------------------
; RunUpdate_LavaPowerhouse's object loop, second version: the list read and
; the end test are now in place in src/levels/lava_powerhouse/update.asm
; (no jumps here and back for every object), so this only sets the loop up.
; RunUpdate_LavaPowerhouse_LoopStart_Opt and _Next_Opt above are no longer
; used; they stay so that nothing after them moves.
; ---------------------------------------------------------------------------

RunUpdate_LavaPowerhouse_LoopStart_Opt2:
                clr.w   -2(a6)                          ; var_2, as the original
                lea     (s_game_object_id_array).l,a5
                move.w  (s_level_num_game_objs_to_update).l,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a5,d0.l),a0
                move.l  a0,-(sp)                        ; the end of the list
                jmp     loc_E2F78                       ; the end test
                endc

                if OPT_TM_OBJECT_LOOP
; ---------------------------------------------------------------------------
; RunUpdate_TheMachine's object loop (src/levels/the_machine/update.asm): d3
; holds the address of the object's entry in the update list instead of its
; number, so the dispatch reads the entry directly. The loop ends at the
; list's end, worked out here and kept on the stack. d3 is only used by the
; loop, and only the level init writes the count and the list.
; ---------------------------------------------------------------------------

RunUpdate_TheMachine_LoopStart_Opt:
                move.w  (s_level_num_game_objs_to_update).l,d0
                ext.l   d0
                add.l   d0,d0
                move.l  #s_game_object_id_array,d3
                add.l   d3,d0
                move.l  d0,-(sp)                        ; the end of the list
                jmp     loc_EF44A                       ; the end test
                endc

                if OPT_TC_OBJECT_LOOP
; ---------------------------------------------------------------------------
; RunUpdate_ToxicCaves's object loop (src/levels/toxic_caves/update.asm): d4
; holds the address of the object's entry in the update list instead of its
; number, as in The Machine. The loop ends at the list's end, worked out here
; and kept on the stack (popped before the routine's movem).
; One handler (after AnimObj_CreateInstance with off_C0EBC) sets the loop
; index to frame_counter & 3, using it as an animation number too, so the
; loop goes on from that entry: RunUpdate_ToxicCaves_FrameIndex_Opt does the
; same with the pointer, and sets only the low byte of d0, as the original.
; ---------------------------------------------------------------------------

RunUpdate_ToxicCaves_LoopStart_Opt:
                move.w  (s_level_num_game_objs_to_update).l,d0
                ext.l   d0
                add.l   d0,d0
                move.l  #s_game_object_id_array,d4
                add.l   d4,d0
                move.l  d0,-(sp)                        ; the end of the list
                jmp     loc_DB224                       ; the end test

RunUpdate_ToxicCaves_FrameIndex_Opt:
                move.w  (s_frame_counter).l,d1
                andi.w  #3,d1
                move.b  d1,d0                           ; the animation number, as move.b d4,d0
                add.w   d1,d1
                ext.l   d1
                move.l  #s_game_object_id_array,d4
                add.l   d1,d4                           ; entry frame_counter & 3
                rts
                endc

                if OPT_RING_INDEX
; ---------------------------------------------------------------------------
; Ring band index (OPT_RING_INDEX). RunUpdate_Rings_Opt3 is RunUpdate_Rings_Opt2
; (OPT_RING_WRITES), entered by the same jmp, except that it runs a list of
; rings instead of the whole ring array: each entry is the low word of a
; ring's address, so reading the next ring costs what stepping through the
; array did. The full list holds every ring; the level is split into
; 128-pixel bands (64 with OPT_RING_SMALL_BANDS) by the camera's top activation bound, and a band's list
; holds, in ring order, the rings whose y is within RI_MARGIN of the range in
; which they can be on screen while the top bound is in the band (the bounds
; are 300 pixels apart).
; A ring outside the current band's list is off screen, and the original does
; nothing for it unless it owns a VDP sprite (freed when it goes off screen)
; or plays its collect animation (once collected, only the animation timer
; counts: the original keeps a collected ring's sprite flag but never looks
; at it again). So a band's list gives the same results as
; the full array as long as every ring that owns a sprite or is animating is
; in it ("active"): a ring only gets a sprite while on screen, and is only
; collected by the player, on screen, so a ring that becomes active is always
; in the list being run. When the band changes, the rings of the old band's
; list are checked: if none of the active ones are outside the new band's
; list, the new list is used at once (with RI_MARGIN = one band, rings that
; own a sprite never are, after a move to the next band); otherwise the full
; list is run, and the band lists are used again once no active ring is
; outside the band's list (RingIndex_AfterFull).
; The index lives in the decompression and cutscene scratch area, which no
; level uses (the bonus stage and cutscenes do). Rings are a fixed list per
; level, so it is built at the first ring update of a level, and again
; whenever the level or the number of rings differs from what it was built
; for (Ring_InitialiseGlobalData clears the rings and Ring_CreateInstance adds
; them).
; ---------------------------------------------------------------------------

RI_BASE                 = $FF68D4       ; to $FF74CB (3064 bytes)
RI_END                  = $FF7000       ; (ZONE_LIST and OBJ_LIST follow)
RI_MAGIC                = $52494E47     ; 'RING'
RI_LEVEL                = 4             ; word: s_current_level it was built for
RI_COUNT                = 6             ; byte: s_level_num_rings it was built for
RI_FLAGS                = 7             ; byte: bit 0 = the band lists did not fit
RI_LAST_BAND            = 8             ; word: band whose list holds every active ring, or -1
RI_NUM_BANDS            = $A            ; word
                if OPT_RING_SMALL_BANDS
RI_MAX_BANDS            = 112
                else
RI_MAX_BANDS            = 56
                endc
RI_OFFSETS              = $C            ; words: each band list's offset from RI_BASE, then the end
RI_FULL_LIST            = RI_OFFSETS+(RI_MAX_BANDS+1)*2 ; every ring, $51 words at most
RI_LISTS                = RI_FULL_LIST+$51*2
                if OPT_RING_SMALL_BANDS
RI_BAND_SHIFT           = 6             ; 64-pixel bands
RI_MARGIN               = 64
                else
RI_BAND_SHIFT           = 7             ; 128-pixel bands
RI_MARGIN               = 128
                endc
RI_BOUNDS_HEIGHT        = $12C          ; bottom activation bound - top bound
RUR_RIGHT               = -10           ; word: right activation bound
RUR_XOFF                = -10           ; word: the frame's x offset, in RUR_RIGHT's place (OPT_RING_BOUNDS)
RUR_FULL                = -12           ; byte: 1 = running the full list

; d0 = the band of the camera's top activation bound, or -1 (N set) when the
; band lists cannot be used. In: a0 = RI_BASE.
RingIndex_Band:
                btst    #0,RI_FLAGS(a0)
                bne.s   @none
                move.w  (s_camera_activation_bound_top).l,d0
                addi.w  #1<<RI_BAND_SHIFT,d0
                bmi.s   @none
                asr.w   #RI_BAND_SHIFT,d0
                cmp.w   RI_NUM_BANDS(a0),d0
                bhs.s   @none
                tst.w   d0
                rts
@none:
                moveq   #-1,d0
                rts

; d4/d5 = the y range (exclusive) of band d0's list. Uses d0.
RingIndex_BandRange:
                lsl.w   #RI_BAND_SHIFT,d0
                move.w  d0,d5
                addi.w  #-(1<<RI_BAND_SHIFT)-RI_MARGIN,d0
                move.w  d0,d4
                addi.w  #RI_BOUNDS_HEIGHT+RI_MARGIN,d5
                rts

; Pick the list for this update (building the index first if needed):
; a1 = the list, d2 = its length, RUR_FULL(a6) = 1 for the full list.
; Uses d0-d1/a0.
RingIndex_Select:
                lea     (RI_BASE).l,a0
                cmpi.l  #RI_MAGIC,(a0)
                bne.s   @build
                move.w  (s_current_level).l,d0
                cmp.w   RI_LEVEL(a0),d0
                bne.s   @build
                move.b  (s_level_num_rings).l,d0
                cmp.b   RI_COUNT(a0),d0
                beq.s   @built
@build:
                bsr.w   RingIndex_Build
@built:
                bsr.w   RingIndex_Band
                bmi.s   @full
                move.w  RI_LAST_BAND(a0),d1
                bmi.s   @full
                cmp.w   d1,d0
                beq.s   @band
                bsr.w   RingIndex_CanSwitch             ; from band d1 to band d0?
                bne.s   @full
                move.w  d0,RI_LAST_BAND(a0)
@band:
                clr.b   RUR_FULL(a6)
                add.w   d0,d0
                move.w  RI_OFFSETS(a0,d0.w),d1
                moveq   #0,d2
                move.w  RI_OFFSETS+2(a0,d0.w),d2
                sub.w   d1,d2
                lsr.w   #1,d2
                lea     (a0,d1.w),a1
                rts
@full:
                move.b  #1,RUR_FULL(a6)
                lea     RI_FULL_LIST(a0),a1
                moveq   #0,d2
                move.b  RI_COUNT(a0),d2
                rts

; Z set if no active ring of band d1's list is outside band d0's list.
; Keeps d0 and d2-d7/a0-a6.
RingIndex_CanSwitch:
                movem.l d0/d2-d5/a1-a2,-(sp)
                bsr.w   RingIndex_BandRange             ; d4/d5 = band d0's range
                add.w   d1,d1
                move.w  RI_OFFSETS(a0,d1.w),d0
                move.w  RI_OFFSETS+2(a0,d1.w),d2
                sub.w   d0,d2
                lsr.w   #1,d2
                lea     (a0,d0.w),a1
                bsr.w   RingIndex_FindActiveOutside
                movem.l (sp)+,d0/d2-d5/a1-a2
                rts

; Z clear if one of the d2 rings listed at a1 is active and outside the
; range d4-d5. Uses d1-d2/a1-a2.
RingIndex_FindActiveOutside:
                bra.s   @test
@ring:
                movea.w (a1)+,a2
                move.w  4(a2),d1
                cmp.w   d4,d1
                ble.s   @outside
                cmp.w   d5,d1
                blt.s   @test
@outside:
                tst.b   6(a2)
                bne.s   @collected
                tst.b   1(a2)
                bne.s   @found                          ; may own a VDP sprite
                bra.s   @test
@collected:                                             ; (its sprite flag no longer counts)
                tst.b   7(a2)
                bne.s   @found                          ; collect animation
@test:
                dbf     d2,@ring
                moveq   #0,d1                           ; Z set: none
                rts
@found:
                moveq   #1,d1                           ; Z clear
                rts

; After the full list: the band lists can be used from the next update if no
; active ring is outside the current band's list. Uses d0-d1/a0-a2.
RingIndex_AfterFull:
                movem.l d2/d4-d5,-(sp)
                lea     (RI_BASE).l,a0
                bsr.w   RingIndex_Band
                bmi.s   @no
                move.w  d0,d2
                bsr.w   RingIndex_BandRange
                move.w  d2,-(sp)
                lea     RI_FULL_LIST(a0),a1
                moveq   #0,d2
                move.b  RI_COUNT(a0),d2
                bsr.w   RingIndex_FindActiveOutside
                movea.w (sp)+,a2                        ; (movea keeps the flags)
                bne.s   @no
                move.w  a2,RI_LAST_BAND(a0)
                movem.l (sp)+,d2/d4-d5
                rts
@no:
                move.w  #-1,RI_LAST_BAND(a0)
                movem.l (sp)+,d2/d4-d5
                rts

; Build the index for the current level and rings. In: a0 = RI_BASE; keeps
; every register.
RingIndex_Build:
                if OPT_RING_BUILD
                jmp     RingIndex_Build2                ; one pass over the rings (later in this file)
                else
                movem.l d0-d7/a0-a3,-(sp)
                movea.l a0,a3
                endc
                move.l  #RI_MAGIC,(a3)
                move.w  (s_current_level).l,RI_LEVEL(a3)
                moveq   #0,d2
                move.b  (s_level_num_rings).l,d2
                move.b  d2,RI_COUNT(a3)
                clr.b   RI_FLAGS(a3)
                move.w  #-1,RI_LAST_BAND(a3)
                ; the full list
                lea     RI_FULL_LIST(a3),a1
                lea     (s_ring_obj_array).l,a0
                move.w  d2,d0
                bra.s   @full_test
@full_ring:
                move.w  a0,(a1)+
                addq.l  #8,a0
@full_test:
                dbf     d0,@full_ring
                ; the bands
                move.w  (s_current_level_camera_max_y).l,d7
                addi.w  #-$1A+(1<<RI_BAND_SHIFT),d7     ; the highest top bound, + one band
                bmi.s   @too_big
                asr.w   #RI_BAND_SHIFT,d7
                addq.w  #1,d7                           ; bands
                cmpi.w  #RI_MAX_BANDS,d7
                bhi.s   @too_big
                move.w  d7,RI_NUM_BANDS(a3)
                lea     RI_OFFSETS(a3),a1
                lea     RI_LISTS(a3),a2
                moveq   #0,d6                           ; band
@band:
                move.l  a2,d0
                sub.l   a3,d0
                move.w  d0,(a1)+
                move.w  d6,d0
                bsr.w   RingIndex_BandRange             ; d4/d5
                lea     (s_ring_obj_array).l,a0
                move.w  d2,d3
                bra.s   @ring_test
@ring:
                move.w  4(a0),d0
                cmp.w   d4,d0
                ble.s   @ring_next
                cmp.w   d5,d0
                bge.s   @ring_next
                cmpa.l  #RI_END,a2
                bhs.s   @too_big
                move.w  a0,(a2)+
@ring_next:
                addq.l  #8,a0
@ring_test:
                dbf     d3,@ring
                addq.w  #1,d6
                cmp.w   d7,d6
                blt.s   @band
                move.l  a2,d0
                sub.l   a3,d0
                move.w  d0,(a1)
                movem.l (sp)+,d0-d7/a0-a3
                rts
@too_big:
                bset    #0,RI_FLAGS(a3)                 ; the full list is still there
                movem.l (sp)+,d0-d7/a0-a3
                rts

RunUpdate_Rings_Opt3:
                link    a6,#-12
                movem.l d2-d7/a2-a5,-(sp)
                move.w  #$8F02,($C00004).l
                moveq   #0,d5                           ; bit 16: the animation frame changed
                subq.b  #1,(s_ring_anim_frame_timer).l
                bne.s   @frame_ok
                bset    #16,d5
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
                if OPT_RING_BOUNDS
                ; Each bound test is one unsigned compare: left < x < right is
                ; x - (left + 1) < right - left - 1, unsigned (the same for y). The
                ; frame's x offset moves to the frame, for the write paths.
                move.w  (a0,d0.w),RUR_XOFF(a6)          ; x offset of the frame
                move.w  (s_camera_activation_bound_left).l,d4
                move.w  (s_camera_activation_bound_right).l,d3
                sub.w   d4,d3
                subq.w  #1,d3                           ; d3 = right - left - 1
                addq.w  #1,d4                           ; d4 = left + 1
                move.w  (s_camera_activation_bound_top).l,d6
                move.w  (s_camera_activation_bound_bottom).l,d7
                sub.w   d6,d7
                subq.w  #1,d7                           ; d7 = bottom - top - 1
                addq.w  #1,d6                           ; d6 = top + 1
                else
                move.w  (a0,d0.w),d3                    ; d3 = x offset of the frame
                move.w  (s_camera_activation_bound_left).l,d4
                move.w  (s_camera_activation_bound_right).l,RUR_RIGHT(a6)
                move.w  (s_camera_activation_bound_top).l,d6
                move.w  (s_camera_activation_bound_bottom).l,d7
                endc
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
                bsr.w   RingIndex_Select                ; a1 = the list to run, d2 = its length
                subq.w  #1,d2
                bmi.w   @end

@loop:
                movea.w (a1)+,a2                        ; the next ring
                tst.b   6(a2)                           ; collected?
                bne.w   @collected
                if OPT_RING_BOUNDS
                move.w  2(a2),d0                        ; x first: most rings in a band's list are off to the side
                sub.w   d4,d0
                cmp.w   d3,d0
                bhs.s   @off_screen
                move.w  4(a2),d0
                sub.w   d6,d0
                cmp.w   d7,d0
                blo.s   @on_screen
                else
                move.l  2(a2),d0                        ; x | y
                cmp.w   d6,d0
                ble.s   @off_screen
                cmp.w   d7,d0
                bge.s   @off_screen
                swap    d0
                cmp.w   RUR_RIGHT(a6),d0
                bge.s   @off_screen
                cmp.w   d4,d0
                bgt.s   @on_screen
                endc
@off_screen:
                tst.b   1(a2)                           ; no VDP sprite since it was last off screen?
                bne.w   @free
@next:
                dbf     d2,@loop
@end:
                tst.b   RUR_FULL(a6)
                beq.w   @done
                bsr.w   RingIndex_AfterFull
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
                bra.s   @write                          ; a new VDP sprite: always queue its write
@have_slot:
                ; The VDP keeps sprite table entries, so the write can be left out
                ; when the ring kept its VDP sprite and its screen position and
                ; the animation frame (tile, x offset) are unchanged
                move.w  2(a2),d1
                sub.w   (s_camera_x_pos).l,d1
                swap    d1
                move.w  4(a2),d1
                sub.w   (s_camera_y_pos).l,d1           ; d1 = screen x | y
                cmp.l   (a3),d1
                bne.s   @write
                btst    #16,d5
                bne.s   @write
                moveq   #0,d0                           ; unchanged: the same RAM writes, no queued write
                move.b  (a5),d0
                lsl.w   #3,d0
                movea.l #s_loaded_vdp_sprites,a0
                adda.w  d0,a0
                move.b  #5,4(a0)
                move.w  4(a3),2(a0)
                bra.w   @next
@write:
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
                if OPT_RING_BOUNDS
                add.w   RUR_XOFF(a6),d0
                else
                add.w   d3,d0
                endc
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
                if OPT_RING_BOUNDS
                add.w   RUR_XOFF(a6),d0
                else
                add.w   d3,d0
                endc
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
                endc

                if OPT_FRAME_POOL_HASH
; ---------------------------------------------------------------------------
; Sprite frame pool hash table (OPT_FRAME_POOL_HASH). When GameSprite_Update
; shows a new frame, it looks for a used pool node holding it (only one can:
; a node gets its frame at GameSprite_Update_LoopEnd, only after the lookup
; found none) and, nearly always finding none, reserves tiles in the first
; free node big enough. GameSprite_FindOrReserveFrame_Opt walked the whole
; list for that. Here a hash table finds the node, and the walk only goes as
; far as the first free node big enough.
; The table has 256 byte entries, each a pool node number or $FF (empty),
; indexed by a hash of the frame address with up to FPH_PROBES slots probed
; in turn. An entry is only a hint: it counts when its node is used and holds
; the frame, so nodes freed (GameSprite_RefreshVDPSpriteData, the pool reset
; in VDP_LoadSprites) need no bookkeeping. A frame is recorded in the first
; slot of its probe sequence that is empty or whose entry is not live (live:
; its node is used and the slot is in the probe sequence of the node's frame),
; so a live entry is never overwritten and a lookup can stop at an empty slot.
; When no slot is free, the table is rebuilt from the pool; if that does not
; fit either, the single walk (GameSprite_FindOrReserveFrame_Opt) is used.
; The table is at $FFF900, in the RAM under the stack that no RAM audit run
; has touched (the deepest stack seen is at $FFFDBA), so it is kept in every
; game mode and needs no level checks.
; ---------------------------------------------------------------------------

FPH_TABLE               = $FFF900       ; 256 bytes
FPH_STATE               = $FFFA00       ; long: FPH_MAGIC when the table is complete
FPH_MAGIC               = $46504831     ; 'FPH1'
FPH_PROBES              = 8

; d0.w = the hash (0-255) of the frame address in d1. Uses d0-d1.
FPH_HASH        macro
                move.w  d1,d0
                lsr.w   #1,d0
                move.w  d0,d1
                lsr.w   #8,d1
                eor.w   d1,d0
                andi.w  #$FF,d0
                endm

GameSprite_FindOrReserveFrame_Opt2:
                cmpi.l  #FPH_MAGIC,(FPH_STATE).l
                beq.s   @lookup
                bsr.w   FPH_Rebuild
                cmpi.l  #FPH_MAGIC,(FPH_STATE).l
                bne.w   GameSprite_FindOrReserveFrame_Opt ; the table does not fit: the single walk
@lookup:
                movem.l d4/d6/a2-a3,-(sp)
                move.l  d5,d1
                FPH_HASH
                lea     (FPH_TABLE).l,a1
                lea     (s_vdp_sprite_pool).l,a0
                moveq   #FPH_PROBES-1,d6
@probe:
                moveq   #0,d1
                move.b  (a1,d0.w),d1
                cmpi.b  #$FF,d1
                beq.s   @not_found                      ; an empty slot ends the sequence
                lsl.w   #4,d1
                tst.b   (a0,d1.w)
                beq.s   @probe_next                     ; node not used
                cmp.l   8(a0,d1.w),d5
                beq.s   @found
@probe_next:
                addq.w  #1,d0
                andi.w  #$FF,d0
                dbf     d6,@probe
                bra.s   @not_found
@found:
                lsr.w   #4,d1
                move.b  d1,d3
                movem.l (sp)+,d4/d6/a2-a3
                jmp     GameSprite_Update_FrameInPool

; Not in the pool: the reserve's first pass takes the first free node, in
; list order, big enough for the tiles (rounded up to 4)
@not_found:
                move.w  d2,d4
                addq.w  #3,d4
                andi.w  #$FFFC,d4
                moveq   #-1,d6                          ; $FF: end of the list
                movea.l a0,a1                           ; node 0 heads the list
                bra.s   @fit_test
@fit_next:
                moveq   #0,d0
                move.b  2(a1),d0
                cmp.b   d6,d0
                beq.s   @no_fit
                lsl.w   #4,d0
                lea     (a0,d0.w),a1
@fit_test:
                tst.b   (a1)
                bne.s   @fit_next
                move.w  6(a1),d1
                sub.w   d4,d1
                bmi.s   @fit_next
                movea.l a1,a2
                ; split a2 as SpriteFramePool_ReserveNumVDPSprites does (d1 = tiles left)
                beq.s   @take
                moveq   #0,d0
                move.b  (s_sprite_frame_pool_end).l,d0  ; first spare node
                cmp.b   d6,d0
                beq.s   @take
                lsl.w   #4,d0
                lea     (a0,d0.w),a3
                clr.b   (a3)
                move.b  2(a2),2(a3)
                move.b  (s_sprite_frame_pool_end).l,2(a2)
                move.b  3(a3),(s_sprite_frame_pool_end).l
                move.w  4(a2),d0
                add.w   d4,d0
                move.w  d0,4(a3)
                move.w  d1,6(a3)
                move.w  d4,6(a2)
@take:
                move.b  #1,(a2)
                clr.b   1(a2)
                move.l  a2,d0
                sub.l   a0,d0
                lsr.w   #4,d0
                move.b  d0,d3
                movem.l (sp)+,d4/d6/a2-a3
                jmp     GameSprite_Update_LoopEnd
@no_fit:
                movem.l (sp)+,d4/d6/a2-a3
                jmp     loc_D7E2A                       ; the original reserve

; GameSprite_Update_LoopEnd: a2 = the node (number d3.b) that now shows frame
; d5 for GameSprite a4. Does the original's three moves, then records the
; frame. Keeps every register.
GameSprite_FrameAssigned_Opt:
                move.l  d5,8(a2)
                move.l  a4,$C(a2)
                move.w  4(a2),-$10(a6)                  ; var_10
                movem.l d0-d2/a0-a1,-(sp)
                cmpi.l  #FPH_MAGIC,(FPH_STATE).l
                bne.s   @done                           ; rebuilt (or left to the walk) at the next lookup
                moveq   #0,d2
                move.b  d3,d2
                move.l  d5,d1
                bsr.s   FPH_Insert
                beq.s   @done
                bsr.w   FPH_Rebuild                     ; no free slot
@done:
                movem.l (sp)+,d0-d2/a0-a1
                rts

; Record frame d1 at node d2 (0-254). Z set if done, clear if no slot was
; free. Uses d0-d1/a0-a1; keeps d2.
FPH_Insert:
                movem.l d3-d5,-(sp)
                move.l  d1,d5
                FPH_HASH
                move.w  d0,d4                           ; the base slot
                lea     (FPH_TABLE).l,a1
                lea     (s_vdp_sprite_pool).l,a0
                moveq   #FPH_PROBES-1,d3
@slot:
                moveq   #0,d1
                move.b  (a1,d0.w),d1
                cmpi.b  #$FF,d1
                beq.s   @store
                lsl.w   #4,d1
                tst.b   (a0,d1.w)
                beq.s   @store                          ; its node is free: not live
                move.w  d0,-(sp)
                move.l  8(a0,d1.w),d1
                FPH_HASH                                ; the node's frame's base slot
                move.w  (sp),d1
                sub.w   d0,d1
                andi.w  #$FF,d1
                move.w  (sp)+,d0
                cmpi.w  #FPH_PROBES,d1
                bhs.s   @store                          ; not in its probe sequence: not live
                addq.w  #1,d0
                andi.w  #$FF,d0
                dbf     d3,@slot
                movem.l (sp)+,d3-d5
                moveq   #1,d0                           ; Z clear: full
                rts
@store:
                move.b  d2,(a1,d0.w)
                movem.l (sp)+,d3-d5
                moveq   #0,d0                           ; Z set
                rts

; Empty the table and record every used node of the pool. FPH_STATE is set to
; FPH_MAGIC if they all fit, and cleared otherwise. Keeps every register.
FPH_Rebuild:
                movem.l d0-d3/a0-a2,-(sp)
                clr.l   (FPH_STATE).l
                lea     (FPH_TABLE).l,a1
                moveq   #-1,d0
                moveq   #256/4-1,d1
@clear:
                move.l  d0,(a1)+
                dbf     d1,@clear
                lea     (s_vdp_sprite_pool).l,a2
                moveq   #0,d2                           ; node 0 heads the list
@node:
                move.w  d2,d3
                lsl.w   #4,d3
                tst.b   (a2,d3.w)
                beq.s   @node_next
                move.l  8(a2,d3.w),d1
                beq.s   @node_next                      ; no frame (the ring nodes)
                bsr.w   FPH_Insert                      ; (keeps d2)
                bne.s   @full
@node_next:
                move.b  2(a2,d3.w),d2
                cmpi.b  #$FF,d2
                bne.s   @node
                move.l  #FPH_MAGIC,(FPH_STATE).l
@full:
                movem.l (sp)+,d0-d3/a0-a2
                rts
                endc


                if OPT_FRAME_POOL_FIT
; ---------------------------------------------------------------------------
; First-fit cache for the sprite frame pool (OPT_FRAME_POOL_FIT), used by
; GameSprite_FindOrReserveFrame_Opt3 (GameSprite_FindOrReserveFrame_Opt2 with
; the cache). The reserve takes the first free node, in list order, with at
; least the tiles needed (rounded up to 4); the front of the list is mostly
; small free pieces, so that walk was long. For each size up to FPC_SIZES*4
; tiles, FPC_TABLE holds a node (and its first tile) before which no free
; node has that many tiles: the walk for that size starts there, and moves it
; up to the node it takes. Pool nodes stay in VRAM order along the list, so a
; node that becomes free (freed by the sprite refresh, or the rest of a split)
; only moves the start of each size it holds back to itself when it is before
; that start. The cache is cleared when the original reserve runs (it can
; merge free nodes) and when VDP_LoadSprites resets the pool. Next to the hash
; table, under the stack.
; ---------------------------------------------------------------------------

FPC_VALID               = $FFFA04       ; byte: FPC_VALID_MARK when FPC_TABLE is right
FPC_VALID_MARK          = $A5
FPC_TABLE               = $FFFA08       ; FPC_SIZES entries (4, 8, ... tiles): word first tile, word node
FPC_SIZES               = 16

; SpriteFramePool_ReserveNumVDPSprites, after clearing the cache
FPC_ReserveEntry:
                clr.b   (FPC_VALID).l
                movem.l d2-d6/a2-a4,-(sp)
                move.l  $20+4(sp),d3
                jmp     SpriteFramePool_ReserveNumVDPSprites_Body

; VDP_LoadSprites, after clearing the cache
FPC_PoolResetEntry:
                clr.b   (FPC_VALID).l
                movem.l d2-d4/a2-a3,-(sp)
                movea.l #Util_ZeroMemory,a3
                jmp     VDP_LoadSprites_Body

; Every size starts at the head (node 0). In: a0 = the pool. Keeps every
; register.
FPC_Reset:
                movem.l d0-d1/a1,-(sp)
                lea     (FPC_TABLE).l,a1
                move.w  4(a0),d1
                swap    d1
                clr.w   d1                              ; first tile of node 0 | node 0
                moveq   #FPC_SIZES-1,d0
@entry:
                move.l  d1,(a1)+
                dbf     d0,@entry
                move.b  #FPC_VALID_MARK,(FPC_VALID).l
                movem.l (sp)+,d0-d1/a1
                rts

; The sprite refresh's free: node a1 is freed unless it is kept (1(a1)).
; Keeps every register.
FPC_RefreshFree:
                tst.b   1(a1)
                bne.s   @kept
                clr.b   (a1)
                move.l  a0,-(sp)
                movea.l a1,a0
                bsr.s   FPC_NoteFree
                movea.l (sp)+,a0
@kept:
                rts

; Node a0 has just become free: it is the new start of every size it holds
; whose start is after it. Keeps every register.
FPC_NoteFree:
                cmpi.b  #FPC_VALID_MARK,(FPC_VALID).l
                bne.s   @done
                movem.l d0-d2/a1,-(sp)
                move.w  6(a0),d0
                lsr.w   #2,d0                           ; sizes it holds
                beq.s   @out
                cmpi.w  #FPC_SIZES,d0
                bls.s   @count_ok
                moveq   #FPC_SIZES,d0
@count_ok:
                subq.w  #1,d0
                move.l  a0,d1
                subi.l  #s_vdp_sprite_pool,d1
                lsr.w   #4,d1                           ; its number
                move.w  4(a0),d2                        ; its first tile
                lea     (FPC_TABLE).l,a1
@size:
                cmp.w   (a1),d2
                bhs.s   @size_next                      ; not before the start
                move.w  d2,(a1)
                move.w  d1,2(a1)
@size_next:
                addq.l  #4,a1
                dbf     d0,@size
@out:
                movem.l (sp)+,d0-d2/a1
@done:
                rts

GameSprite_FindOrReserveFrame_Opt3:
                cmpi.l  #FPH_MAGIC,(FPH_STATE).l
                beq.s   @lookup
                bsr.w   FPH_Rebuild
                cmpi.l  #FPH_MAGIC,(FPH_STATE).l
                bne.w   @single_walk
@lookup:
                movem.l d4/d6/a2-a3,-(sp)
                move.l  d5,d1
                FPH_HASH
                lea     (FPH_TABLE).l,a1
                lea     (s_vdp_sprite_pool).l,a0
                moveq   #FPH_PROBES-1,d6
@probe:
                moveq   #0,d1
                move.b  (a1,d0.w),d1
                cmpi.b  #$FF,d1
                beq.s   @not_found                      ; an empty slot ends the sequence
                lsl.w   #4,d1
                tst.b   (a0,d1.w)
                beq.s   @probe_next                     ; node not used
                cmp.l   8(a0,d1.w),d5
                beq.s   @found
@probe_next:
                addq.w  #1,d0
                andi.w  #$FF,d0
                dbf     d6,@probe
                bra.s   @not_found
@found:
                lsr.w   #4,d1
                move.b  d1,d3
                movem.l (sp)+,d4/d6/a2-a3
                jmp     GameSprite_Update_FrameInPool

; Not in the pool: the reserve's first pass takes the first free node, in
; list order, big enough for the tiles (rounded up to 4)
@not_found:
                move.w  d2,d4
                addq.w  #3,d4
                andi.w  #$FFFC,d4
                moveq   #-1,d6                          ; $FF: end of the list
                movea.l a0,a1                           ; node 0 heads the list
                ; first-fit cache: start where no earlier free node holds this size
                suba.l  a3,a3
                move.w  d4,d0
                lsr.w   #2,d0
                subq.w  #1,d0
                cmpi.w  #FPC_SIZES,d0
                bhs.s   @fit_test                       ; a size the cache does not hold: from the head
                cmpi.b  #FPC_VALID_MARK,(FPC_VALID).l
                beq.s   @cache_valid
                bsr.w   FPC_Reset
@cache_valid:
                lea     (FPC_TABLE).l,a3
                add.w   d0,d0
                add.w   d0,d0
                adda.w  d0,a3                           ; this size's entry: first tile, node
                move.w  2(a3),d0
                lsl.w   #4,d0
                lea     (a0,d0.w),a1
                bra.s   @fit_test
@fit_next:
                moveq   #0,d0
                move.b  2(a1),d0
                cmp.b   d6,d0
                beq.w   @no_fit
                lsl.w   #4,d0
                lea     (a0,d0.w),a1
@fit_test:
                tst.b   (a1)
                bne.s   @fit_next
                move.w  6(a1),d1
                sub.w   d4,d1
                bmi.s   @fit_next
                movea.l a1,a2
                move.w  sr,-(sp)                        ; (the flags of sub.w d4,d1 are used below)
                cmpa.w  #0,a3
                beq.s   @cache_done
                move.w  4(a2),(a3)                      ; this size's walks start at a2 now
                move.l  a2,d0
                sub.l   a0,d0
                lsr.w   #4,d0
                move.w  d0,2(a3)
@cache_done:
                move.w  (sp)+,ccr
                ; split a2 as SpriteFramePool_ReserveNumVDPSprites does (d1 = tiles left)
                beq.s   @take
                moveq   #0,d0
                move.b  (s_sprite_frame_pool_end).l,d0  ; first spare node
                cmp.b   d6,d0
                beq.s   @take
                lsl.w   #4,d0
                lea     (a0,d0.w),a3
                clr.b   (a3)
                move.b  2(a2),2(a3)
                move.b  (s_sprite_frame_pool_end).l,2(a2)
                move.b  3(a3),(s_sprite_frame_pool_end).l
                move.w  4(a2),d0
                add.w   d4,d0
                move.w  d0,4(a3)
                move.w  d1,6(a3)
                move.w  d4,6(a2)
                exg     a0,a3
                bsr.w   FPC_NoteFree                    ; the rest is a new free node
                exg     a0,a3
@take:
                move.b  #1,(a2)
                clr.b   1(a2)
                move.l  a2,d0
                sub.l   a0,d0
                lsr.w   #4,d0
                move.b  d0,d3
                movem.l (sp)+,d4/d6/a2-a3
                jmp     GameSprite_Update_LoopEnd
@no_fit:
                movem.l (sp)+,d4/d6/a2-a3
                if OPT_FRAME_POOL_MERGE
                jmp     FPM_MergeReserve                ; the original reserve's merge and second walk
                else
                jmp     loc_D7E2A                       ; the original reserve
                endc
@single_walk:                                           ; (it does not keep the first-fit cache)
                clr.b   (FPC_VALID).l
                jmp     GameSprite_FindOrReserveFrame_Opt

; GameSprite_Update_LoopEnd: a2 = the node (number d3.b) that now shows frame
; d5 for GameSprite a4. Does the original's three moves, then records the
; frame. Keeps every register.
                endc

                if OPT_FRAME_POOL_MERGE
; ---------------------------------------------------------------------------
; The pool-full case of GameSprite_FindOrReserveFrame_Opt3 (OPT_FRAME_POOL_MERGE).
; No free node had the tiles, so the original reserve (loc_D7E2A,
; SpriteFramePool_ReserveNumVDPSprites) would walk the list once more and find
; nothing, merge every run of free nodes (each node after the first goes to
; the spare list), and walk again from the head to take the first free node
; that fits, splitting it with a spare node. This skips the first walk and
; merges in a single pass, noting the first free node that fits: a merged node
; is followed by a used one, so nothing later changes it. The split comes
; after all the merges, so it takes the same spare node. Same results.
; When nothing fits, the original's own fallback (free this sprite's node and
; try again) runs from GameSprite_Update_ReserveFailed with d3 = $FF.
; In: d2.w = tiles, a4 = GameSprite, a6 = GameSprite_Update's frame; keeps d2
; and d4-d7/a2-a5, sets d3.
; ---------------------------------------------------------------------------

FPM_MergeReserve:
                clr.b   (FPC_VALID).l                   ; as FPC_ReserveEntry: merging moves the free nodes
                movem.l d2/d4-d5/a2-a3,-(sp)
                addq.w  #3,d2
                andi.w  #$FFFC,d2                       ; tiles, rounded up to 4
                lea     (s_vdp_sprite_pool).l,a0
                moveq   #0,d5
                move.b  (s_sprite_frame_pool_end).l,d5  ; the spare list
                suba.l  a3,a3                           ; first free node that fits: none yet
                movea.l a0,a2                           ; node 0 heads the list
@node:
                tst.b   (a2)
                bne.s   @next                           ; used
@merge:
                moveq   #0,d0
                move.b  2(a2),d0
                cmpi.b  #$FF,d0
                beq.s   @merged                         ; the end of the list
                lsl.w   #4,d0
                lea     (a0,d0.w),a1
                tst.b   (a1)
                bne.s   @merged                         ; the next node is used
                move.w  6(a1),d0
                add.w   d0,6(a2)                        ; take its tiles
                move.b  d5,3(a1)                        ; it heads the spare list
                move.b  2(a2),d5
                move.b  d5,(s_sprite_frame_pool_end).l
                move.b  2(a1),2(a2)                     ; and leaves the list
                bra.s   @merge
@merged:
                cmpa.w  #0,a3
                bne.s   @next
                cmp.w   6(a2),d2
                bgt.s   @next                           ; too small
                movea.l a2,a3
@next:
                moveq   #0,d0
                move.b  2(a2),d0
                cmpi.b  #$FF,d0
                beq.s   @walked
                lsl.w   #4,d0
                lea     (a0,d0.w),a2
                bra.s   @node
@walked:
                move.l  a3,d0
                beq.s   @failed
                movea.l a3,a2
                move.w  6(a2),d1
                sub.w   d2,d1                           ; tiles left over
                beq.s   @take
                cmpi.b  #$FF,d5
                beq.s   @take                           ; no spare node to split with
                moveq   #0,d0
                move.b  d5,d0
                lsl.w   #4,d0
                lea     (a0,d0.w),a1                    ; the spare node gets the rest
                clr.b   (a1)
                move.b  2(a2),2(a1)
                move.b  d5,2(a2)
                move.b  3(a1),d5
                move.b  d5,(s_sprite_frame_pool_end).l
                move.w  4(a2),d0
                add.w   d2,d0
                move.w  d0,4(a1)
                move.w  d1,6(a1)
                move.w  d2,6(a2)
@take:
                move.b  #1,(a2)
                clr.b   1(a2)
                move.l  a2,d0
                sub.l   a0,d0
                lsr.w   #4,d0
                move.b  d0,d3
                movem.l (sp)+,d2/d4-d5/a2-a3
                jmp     GameSprite_Update_LoopEnd
@failed:
                move.b  #$FF,d3
                movem.l (sp)+,d2/d4-d5/a2-a3
                jmp     GameSprite_Update_ReserveFailed
                endc

                if OPT_GAMESPRITE_PROLOGUE
; ---------------------------------------------------------------------------
; GameSprite_Update, after GameSprite_Update_Opt found the call is not its
; fast case (and did the link and movem): the original set-up from
; GameSprite_Update_Body to loc_D7DDA / loc_D7F82, in registers. The same
; frame variables (var_4, var_6, var_E, var_10, var_11, var_16) and registers
; (a4, d2, d4, d5) are set; a refresh request ($3FFF) runs the original.
; ---------------------------------------------------------------------------

GameSprite_Update_Prologue_Opt:
                movea.l 8(a6),a4                        ; arg_0: the GameSprite
                move.l  $A(a4),d0                       ; frame asset
                beq.w   @exit
                move.w  $E(a6),d4                       ; arg_6: frame header
                cmpi.w  #$3FFF,d4
                beq.w   @original                       ; refresh request
                andi.w  #$3FFF,d4
                move.l  d0,-$16(a6)                     ; var_16
                movea.l d0,a0
                cmp.w   (a0),d4                         ; frame out of range
                bge.w   @exit
                ; var_E: palette (bits 13-15) and flip bits, as the original computes them
                move.w  6(a4),d1
                ror.w   #3,d1                           ; = lsl.w #13
                andi.w  #$E000,d1
                tst.b   $E(a6)
                bpl.s   @no_hflip
                addi.w  #$800,d1
@no_hflip:
                btst    #6,$E(a6)
                beq.s   @no_vflip
                addi.w  #$1000,d1
@no_vflip:
                move.w  d1,-$E(a6)                      ; var_E
                ; the frame's piece list: long offsets if bit 1 of the asset flags, else words
                moveq   #0,d1
                move.w  d4,d1
                btst    #1,3(a0)
                beq.s   @word_table
                add.l   d1,d1
                add.l   d1,d1
                move.l  4(a0,d1.l),d0
                bra.s   @have_offset
@word_table:
                add.l   d1,d1
                moveq   #0,d0
                move.w  4(a0,d1.l),d0
@have_offset:
                add.l   a0,d0
                movea.l d0,a1
                move.w  (a1)+,-6(a6)                    ; var_6: pieces
                move.w  (a1)+,d2                        ; tiles
                move.l  a1,-4(a6)                       ; var_4: the first piece
                moveq   #0,d5
                move.w  d4,d5
                add.l   a0,d5                           ; d5: frame address, as the original
                ; var_11: the same frame, and it still has a node
                move.w  8(a4),d0
                andi.w  #$3FFF,d0
                cmp.w   d4,d0
                bne.s   @new_frame
                cmpi.b  #$FF,$22(a4)
                beq.s   @new_frame
                move.b  #1,-$11(a6)
                moveq   #0,d0
                move.b  $22(a4),d0
                lsl.w   #4,d0
                movea.l #$FF4248,a0
                move.w  (a0,d0.w),-$10(a6)              ; var_10: its first tile
                jmp     loc_D7F82
@new_frame:
                clr.b   -$11(a6)
                moveq   #0,d0
                moveq   #0,d1
                move.w  d4,d1
                jmp     loc_D7DDA
@exit:
                jmp     loc_D8152
@original:
                jmp     GameSprite_Update_Body
                endc

                if OPT_ACTIVATION_TABLE
; ---------------------------------------------------------------------------
; AnimObj_UpdateActivationStates_Opt and its pass 2, with pass 1 reading
; object number * sizeof(GameObject) from ActivationObjOffsets instead of
; computing it (OPT_ACTIVATION_TABLE). Otherwise the same code.
; ---------------------------------------------------------------------------

ActivationObjOffsets:
ACT_N           set 0
                rept    256
                dc.w    ACT_N*GAME_OBJ_SIZE
ACT_N           set ACT_N+1
                endr

AnimObj_UpdateActivationStates_Opt2:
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
                lea     ActivationObjOffsets,a3         ; object number * GAME_OBJ_SIZE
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
                add.w   d0,d0
                move.w  (a3,d0.w),d0                    ; * GAME_OBJ_SIZE
                move.l  (a5,d0.w),d0                    ; GameObject.anim_obj_ptr
                beq.s   @clear_obj_next
                movea.l d0,a2
                andi.w  #$BFFF,$24(a2)
@clear_obj_next:
                dbf     d6,@clear_obj
@clear_next_sector:
                dbf     d4,@clear_sector

                ; Pass 2: activate and update the dormant objects.
                ; Now AnimObj_UpdateActivationStates_Pass2 (src/opt/opt_end.asm); this
                ; copy is no longer reached and is kept so nothing after it moves.
                ; pass 2 follows
AnimObj_UpdateActivationStates_Pass2b:
                ; The callees are C routines that may clobber d0-d1/a0-a1, so
                ; the sector list pointer is kept in d5. The camera bounds are
                ; kept in d2 (top), d3 (bottom), a0 (left) and a1 (right); nothing
                ; here changes them, and a0/a1 are reloaded after every call.
                move.w  d5,d7
                subq.w  #1,d7
                move.l  sp,d5
                move.w  (s_camera_activation_bound_top).l,d2
                move.w  (s_camera_activation_bound_bottom).l,d3
                movea.w (s_camera_activation_bound_left).l,a0
                movea.w (s_camera_activation_bound_right).l,a1
@act_sector:
                movea.l d5,a6
                movea.w (a6),a6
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
                cmp.w   d2,d1                           ; top
                blt.s   @not_inside_1
                sub.w   $38(a2),d1
                cmp.w   d3,d1                           ; bottom
                bge.s   @not_inside_1
                move.w  $36(a2),d0
                lsr.w   #1,d0
                move.w  8(a2),d1
                add.w   d0,d1
                cmp.w   a0,d1                           ; left
                blt.s   @not_inside_1
                sub.w   d0,d1
                sub.w   d0,d1
                cmp.w   a1,d1                           ; right
                ble.s   @update_pos
@not_inside_1:
                btst    #7,$23(a2)                      ; $22 & $80
                beq.s   @update_temps
@update_pos:
                move.l  a2,-(sp)
                jsr     AnimObj_UpdateFlagsAndPositions_2
                addq.l  #4,sp
                movea.w (s_camera_activation_bound_left).l,a0
                movea.w (s_camera_activation_bound_right).l,a1
@update_temps:
                move.w  $22(a2),d0                      ; early return of AnimObj_UpdateTemporaries,
                andi.w  #$870,d0                        ; tested here (see ROAU_loc_D57EC)
                bne.s   @temps_call
                subq.b  #1,$2A(a2)
                bcc.s   @after_update
                addq.b  #1,$2A(a2)
@temps_call:
                move.l  a2,-(sp)
                if OPT_ANIM_ROUTINES
                jsr     AnimObj_UpdateTemporaries_Opt
                else
                jsr     AnimObj_UpdateTemporaries
                endc
                addq.l  #4,sp
                movea.w (s_camera_activation_bound_left).l,a0
                movea.w (s_camera_activation_bound_right).l,a1
                bra.s   @after_update
@untimed:
                cmpi.w  #$3FFF,8(a3)
                beq.s   @after_update
                ; inline @inside_camera
                move.w  $A(a2),d1
                cmp.w   d2,d1                           ; top
                blt.s   @after_update
                sub.w   $38(a2),d1
                cmp.w   d3,d1                           ; bottom
                bge.s   @after_update
                move.w  $36(a2),d0
                lsr.w   #1,d0
                move.w  8(a2),d1
                add.w   d0,d1
                cmp.w   a0,d1                           ; left
                blt.s   @after_update
                sub.w   d0,d1
                sub.w   d0,d1
                cmp.w   a1,d1                           ; right
                bgt.s   @after_update
                move.l  a2,-(sp)
                jsr     AnimObj_UpdateSprite
                addq.l  #4,sp
                movea.w (s_camera_activation_bound_left).l,a0
                movea.w (s_camera_activation_bound_right).l,a1
@after_update:
                move.w  $22(a2),d0
                andi.w  #$FFBF,d0
                move.w  d0,$22(a2)
                tst.b   d0                              ; $22 & $80
                bpl.s   @check_sprite_d0
                move.l  a2,-(sp)
                if OPT_ANIM_ROUTINES
                jsr     AnimObj_UpdateGameSprite_Opt
                else
                jsr     AnimObj_UpdateGameSprite
                endc
                addq.l  #4,sp
                movea.w (s_camera_activation_bound_left).l,a0
                movea.w (s_camera_activation_bound_right).l,a1
@check_sprite:
                move.w  $22(a2),d0
@check_sprite_d0:                                       ; d0 = $22(a2)
                tst.w   d0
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
                bra.s   @reload_bounds
@refresh:
                move.l  a3,-(sp)
                if OPT_ANIM_ROUTINES
                jsr     GameSprite_RefreshVDPSpriteData_Opt
                else
                jsr     GameSprite_RefreshVDPSpriteData
                endc
                addq.l  #4,sp
                bra.s   @reload_bounds
@reset:
                move.l  a2,-(sp)
                jsr     AnimObj_Reset
                addq.l  #4,sp
@reload_bounds:
                movea.w (s_camera_activation_bound_left).l,a0
                movea.w (s_camera_activation_bound_right).l,a1
@act_obj_next:
                dbf     d6,@act_obj
@act_next_sector:
                dbf     d7,@act_sector

                lea     8(sp),sp
                movem.l (sp)+,d2-d7/a2-a6
                rts
                endc

                if OPT_OBJECT_ADDRESSES
; ---------------------------------------------------------------------------
; Game object addresses for the level loops (OPT_OBJECT_ADDRESSES). The update
; list (s_game_object_id_array) holds byte offsets into s_game_object_array
; (OPT_OBJECT_OFFSETS); its RAM has other variables after the entries, so it
; cannot hold longs. A copy with the objects' addresses is kept in the
; decompression and cutscene scratch area, after the ring index, so the
; Toxic Caves, Lava Powerhouse and The Machine loops read each object
; straight from it. It is built at every level start, after the update list,
; and the loops check its signature and rebuild it if it is missing (a save
; state from an earlier build, or after the bonus stage or a cutscene used
; the area). Only the level init routines write the update list.
; ---------------------------------------------------------------------------

OBJ_LIST_HEADER         = $FF7200       ; long OBJ_LIST_MAGIC, word level, word count
OBJ_LIST_MAGIC          = $4F424A4C     ; 'OBJL'
OBJ_LIST                = $FF7208       ; longs, up to $7B entries (to $FF73F4)

Level_InitialiseGameObjects_Opt2:
                bsr.w   Level_InitialiseGameObjects_Opt
                bra.s   ObjList_Build

; Make sure OBJ_LIST matches the update list. Keeps every register.
ObjList_Check:
                cmpi.l  #OBJ_LIST_MAGIC,(OBJ_LIST_HEADER).l
                bne.s   ObjList_Build
                move.l  d0,-(sp)
                move.w  (s_current_level).l,d0
                cmp.w   (OBJ_LIST_HEADER+4).l,d0
                bne.s   @rebuild
                move.w  (s_level_num_game_objs_to_update).l,d0
                cmp.w   (OBJ_LIST_HEADER+6).l,d0
                bne.s   @rebuild
                move.l  (sp)+,d0
                rts
@rebuild:
                move.l  (sp)+,d0
                ; falls through

; Build OBJ_LIST from the update list. Keeps every register.
ObjList_Build:
                movem.l d0-d1/a0-a1,-(sp)
                move.l  #OBJ_LIST_MAGIC,(OBJ_LIST_HEADER).l
                move.w  (s_current_level).l,(OBJ_LIST_HEADER+4).l
                move.w  (s_level_num_game_objs_to_update).l,d1
                move.w  d1,(OBJ_LIST_HEADER+6).l
                cmpi.w  #$7B,d1
                bls.s   @count_ok
                clr.l   (OBJ_LIST_HEADER).l             ; too many: never matches (the loops then rebuild
                moveq   #$7B,d1                         ; every update, with the first $7B; no level has
@count_ok:                                              ; more than 107)
                subq.w  #1,d1
                bmi.s   @done
                lea     (s_game_object_id_array).l,a0
                lea     (OBJ_LIST).l,a1
@entry:
                moveq   #0,d0
                move.w  (a0)+,d0
                addi.l  #s_game_object_array,d0
                move.l  d0,(a1)+
                dbf     d1,@entry
@done:
                movem.l (sp)+,d0-d1/a0-a1
                rts

; The level loops' set-up, over OBJ_LIST
RunUpdate_ToxicCaves_LoopStart_Opt2:
                bsr.w   ObjList_Check
                move.w  (s_level_num_game_objs_to_update).l,d0
                ext.l   d0
                add.l   d0,d0
                add.l   d0,d0
                move.l  #OBJ_LIST,d4
                add.l   d4,d0
                move.l  d0,-(sp)                        ; the end of the list
                jmp     loc_DB224                       ; the end test

RunUpdate_ToxicCaves_FrameIndex_Opt2:
                move.w  (s_frame_counter).l,d1
                andi.w  #3,d1
                move.b  d1,d0                           ; the animation number, as move.b d4,d0
                add.w   d1,d1
                add.w   d1,d1
                ext.l   d1
                move.l  #OBJ_LIST,d4
                add.l   d1,d4                           ; entry frame_counter & 3
                rts

RunUpdate_TheMachine_LoopStart_Opt2:
                bsr.w   ObjList_Check
                move.w  (s_level_num_game_objs_to_update).l,d0
                ext.l   d0
                add.l   d0,d0
                add.l   d0,d0
                move.l  #OBJ_LIST,d3
                add.l   d3,d0
                move.l  d0,-(sp)                        ; the end of the list
                jmp     loc_EF44A                       ; the end test

RunUpdate_LavaPowerhouse_LoopStart_Opt3:
                bsr.w   ObjList_Check
                clr.w   -2(a6)                          ; var_2, as the original
                lea     (OBJ_LIST).l,a5
                move.w  (s_level_num_game_objs_to_update).l,d0
                ext.l   d0
                add.l   d0,d0
                add.l   d0,d0
                lea     (a5,d0.l),a0
                move.l  a0,-(sp)                        ; the end of the list
                jmp     loc_E2F78                       ; the end test
                endc

                if OPT_SHOWDOWN_ZONE_LIST
; ---------------------------------------------------------------------------
; RunPlayerCollision_Showdown's object loop, second version
; (OPT_SHOWDOWN_ZONE_LIST). Showdown has no per-tile object collision table:
; the ball's zone is a range of the zone object list at $FFF10C (object
; numbers), and every object in it is tested. Here a copy of that list with
; byte offsets into s_game_object_array (ZONE_LIST, in the scratch area, after
; the ring index) saves the multiply, and the box's x range is tested before
; its y range is worked out. On a hit the registers are as before (a2 game
; object, a4 box, a0 = (a2), d2/d5 box x, d4/d3 box y). The zone list is only
; written by Showdown's level init ($FFF1E8 entries); the copy is rebuilt when
; its signature (level, count) differs.
; ---------------------------------------------------------------------------

ZONE_LIST_HEADER        = $FF7000       ; long ZONE_LIST_MAGIC, word level, word count
                if OPT_SHOWDOWN_COLUMN_GROUPS
ZONE_LIST_MAGIC         = $5A4F4E32     ; 'ZON2': lists built without column groups are rebuilt
                else
ZONE_LIST_MAGIC         = $5A4F4E45     ; 'ZONE'
                endc
ZONE_LIST               = $FF7008       ; words, up to ZONE_LIST_MAX (to $FF7100)
ZONE_LIST_MAX           = $7C
ZONE_LIST_END           = $FF7100
ZG_MIN_X                = 0             ; column group header (OPT_SHOWDOWN_COLUMN_GROUPS)
ZG_MAX_X                = 2
ZG_LAST                 = 4
ZG_FIRST                = 6
ZG_SIZE                 = 8

RunPlayerCollision_Showdown_Loop_Opt2:
                cmpi.l  #ZONE_LIST_MAGIC,(ZONE_LIST_HEADER).l
                bne.s   @build
                move.w  (s_current_level).l,d0
                cmp.w   (ZONE_LIST_HEADER+4).l,d0
                bne.s   @build
                move.w  ($FFF1E8).l,d0
                cmp.w   (ZONE_LIST_HEADER+6).l,d0
                beq.s   @built
@build:
                bsr.w   ZoneList_Build
                cmpi.l  #ZONE_LIST_MAGIC,(ZONE_LIST_HEADER).l
                beq.s   @built
                jmp     RunPlayerCollision_Showdown_Loop_Opt ; too many entries: the first version
@built:
                lea     (ZONE_LIST).l,a1
@object:
                move.w  d6,d0
                add.w   d0,d0
                move.w  (a1,d0.w),d0                    ; byte offset of the object
                if OPT_SHOWDOWN_COLUMN_GROUPS
                bmi.s   @group                          ; a column group starts here
@have_offset:
                endc
                lea     (s_game_object_array).l,a2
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
                move.w  $A(a0),d4
                move.w  d4,d3
                add.w   2(a4),d4
                add.w   6(a4),d3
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
                blt.s   @object
                jmp     RunPlayerCollision_Showdown_LoopDone
                if OPT_SHOWDOWN_COLUMN_GROUPS
; d0 = $8000 + the group header's offset from ZONE_LIST. If the ball's x range
; misses the column, every object in it would fail the box's x test, so the
; loop goes on from the group's last entry. Otherwise its first object is
; tested as usual and the loop goes through the others one at a time.
@group:
                andi.w  #$7FFF,d0
                lea     (a1,d0.w),a0
                move.w  ZG_MIN_X(a0),d1
                cmp.w   -$A(a6),d1                      ; min x >= right
                bge.s   @group_skip
                move.w  ZG_MAX_X(a0),d1
                cmp.w   -$E(a6),d1                      ; max x <= left
                ble.s   @group_skip
                move.w  ZG_FIRST(a0),d0
                bra.w   @have_offset
@group_skip:
                move.w  ZG_LAST(a0),d6
                bra.s   @next
                endc

; Build ZONE_LIST from the zone list. Keeps every register.
ZoneList_Build:
                movem.l d0-d1/a0-a1,-(sp)
                clr.l   (ZONE_LIST_HEADER).l
                move.w  ($FFF1E8).l,d1
                cmpi.w  #ZONE_LIST_MAX,d1
                bhi.s   @done                           ; does not fit: left without a signature
                move.w  d1,(ZONE_LIST_HEADER+6).l
                move.w  (s_current_level).l,(ZONE_LIST_HEADER+4).l
                lea     ($FFF10C).l,a0
                lea     (ZONE_LIST).l,a1
                bra.s   @test
@entry:
                move.w  (a0)+,d0
                mulu.w  #$22,d0                         ; sizeof(GameObject)
                move.w  d0,(a1)+
@test:
                dbf     d1,@entry
                if OPT_SHOWDOWN_COLUMN_GROUPS
                bsr.s   ZoneList_BuildColumnGroups
                endc
                move.l  #ZONE_LIST_MAGIC,(ZONE_LIST_HEADER).l
@done:
                movem.l (sp)+,d0-d1/a0-a1
                rts

                if OPT_SHOWDOWN_COLUMN_GROUPS
; ---------------------------------------------------------------------------
; Column groups (OPT_SHOWDOWN_COLUMN_GROUPS). The centre bombs (types $0D and
; $0F, a plunger and its body) only move vertically, in four columns, and are
; consecutive in the zone list, column by column. Each run of two or more of
; them with the same x becomes a group: its first ZONE_LIST entry is replaced
; by $8000 + the offset of an 8-byte header after the list (as many as fit
; before $FF7100), holding the x range covering every box in the run, the
; index of its last entry and the first entry's own offset. Nothing writes
; these objects' collision box pointers or x positions after level init.
; a1 = the end of the ZONE_LIST entries. Keeps every register.
; ---------------------------------------------------------------------------

ZoneList_BuildColumnGroups:
                movem.l d0-d7/a0-a4,-(sp)
                movea.l a1,a3                           ; next free header
                lea     (ZONE_LIST).l,a1
                move.w  (ZONE_LIST_HEADER+6).l,d7       ; entries
                moveq   #0,d6                           ; index
@scan:
                cmp.w   d7,d6
                bge.s   @finish
                bsr.s   @column_x                       ; d0 = x, or carry set if not a bomb
                bcs.s   @scan_next
                move.w  d0,d5                           ; the run's x
                move.w  d6,d4                           ; first index
                move.w  d2,d1                           ; min x
                move.w  d3,a4                           ; max x
@extend:
                addq.w  #1,d6
                cmp.w   d7,d6
                bge.s   @run_end
                bsr.s   @column_x
                bcs.s   @run_end
                cmp.w   d5,d0
                bne.s   @run_end
                cmp.w   d1,d2
                bge.s   @min_ok
                move.w  d2,d1
@min_ok:
                cmp.w   a4,d3
                ble.s   @extend
                move.w  d3,a4
                bra.s   @extend
@run_end:                                               ; entries d4 .. d6-1
                move.w  d6,d0
                sub.w   d4,d0
                subq.w  #2,d0
                bmi.s   @scan                           ; one entry: not worth a group
                lea     ZG_SIZE(a3),a0
                cmpa.l  #ZONE_LIST_END,a0
                bhi.s   @finish                         ; no room for another header
                move.w  d1,ZG_MIN_X(a3)
                move.w  a4,ZG_MAX_X(a3)
                move.w  d6,d0
                subq.w  #1,d0
                move.w  d0,ZG_LAST(a3)
                move.w  d4,d0
                add.w   d0,d0
                move.w  (a1,d0.w),ZG_FIRST(a3)
                move.l  a3,d2
                sub.l   a1,d2
                ori.w   #$8000,d2
                move.w  d2,(a1,d0.w)
                movea.l a0,a3
                bra.s   @scan
@scan_next:
                addq.w  #1,d6
                bra.s   @scan
@finish:
                movem.l (sp)+,d0-d7/a0-a4
                rts

; Entry d6: if it is a bomb with a collision box, d0 = its x and d2/d3 = the
; min/max x of its box, carry clear; otherwise carry set. Uses a0/a2.
@column_x:
                move.w  d6,d0
                add.w   d0,d0
                move.w  (a1,d0.w),d0
                lea     (s_game_object_array).l,a2
                adda.w  d0,a2
                move.b  $E(a2),d0
                cmpi.b  #$D,d0
                beq.s   @bomb
                cmpi.b  #$F,d0
                bne.s   @not_bomb
@bomb:
                move.l  $1C(a2),d0
                beq.s   @not_bomb
                movea.l d0,a0                           ; box
                move.l  (a2),d0
                beq.s   @not_bomb
                movea.l d0,a2                           ; animated object
                move.w  8(a2),d0
                move.w  d0,d2
                move.w  d0,d3
                add.w   (a0),d2
                add.w   4(a0),d3
                cmp.w   d3,d2
                ble.s   @ordered
                exg     d2,d3
@ordered:
                andi.b  #$FE,ccr                        ; carry clear
                rts
@not_bomb:
                ori.b   #1,ccr
                rts
                endc
                endc

                if OPT_TM_COLLISION_LOOPS
; ---------------------------------------------------------------------------
; RunPlayerCollision_TheMachine object loops (OPT_TM_COLLISION_LOOPS), from
; the start of each loop up to the end of its bounding box test, jumped to
; from loc_F14F6 and loc_F1CE4. The same tests as the compiled code, in word
; arithmetic (its ext.l / cmp.l pairs compare sign-extended words), and the
; same registers on a hit: a3 = game object, a2 = collision box, d2/d5 = box
; x, d3/d4 = box y (low words only, as the original writes them), a0 as the
; original leaves it (loop 1: the game object; loop 2: (a3)). d0 and d1 are
; written by the code at both hit labels before it reads them. The y words
; are only loaded once the x tests pass: after a rejected object, nothing
; reads d2-d5 before writing them again (the next object, the next loop, or
; the register restore at the end of the function). Loop 1 also
; leaves the object number in d2's low word when an object has no box, and
; steps var_4 (-4(a6)), as the original does. The ball's box is var_14 (-$14)
; left, var_12 (-$12) top, var_10 (-$10) right, var_E (-$E) bottom.
; ---------------------------------------------------------------------------

; Loop 1: the objects of the ball's collision tile, from the list at var_4,
; d6 = index, d7 = count
RunPlayerCollision_TheMachine_Loop1_Opt:
                movea.l -4(a6),a0
                addq.l  #2,-4(a6)
                move.w  (a0),d2                         ; object number
                move.w  d2,d0
                move.w  d0,d1
                lsl.w   #4,d0
                add.w   d1,d0
                add.w   d0,d0                           ; * sizeof(GameObject) ($22)
                movea.l #s_game_object_array,a3
                adda.w  d0,a3
                movea.l $1C(a3),a2                      ; collision box
                move.l  a2,d0
                beq.s   @next
                move.w  $12(a3),d0                      ; x
                move.w  (a2),d2
                add.w   d0,d2
                move.w  4(a2),d5
                add.w   d0,d5
                cmp.w   d5,d2                           ; max x > left
                bgt.s   @max_x
                move.w  d5,d0
                bra.s   @max_x_test
@max_x:
                move.w  d2,d0
@max_x_test:
                cmp.w   -$14(a6),d0
                ble.s   @next
                move.w  d2,d0                           ; min x < right
                cmp.w   d5,d0
                blt.s   @min_x
                move.w  d5,d0
@min_x:
                cmp.w   -$10(a6),d0
                bge.s   @next
                move.w  $14(a3),d0                      ; y
                move.w  2(a2),d3
                add.w   d0,d3
                move.w  6(a2),d4
                add.w   d0,d4
                move.w  d3,d0                           ; max y > top
                cmp.w   d4,d0
                bgt.s   @max_y
                move.w  d4,d0
@max_y:
                cmp.w   -$12(a6),d0
                ble.s   @next
                move.w  d3,d0                           ; min y < bottom
                cmp.w   d4,d0
                blt.s   @min_y
                move.w  d4,d0
@min_y:
                cmp.w   -$E(a6),d0
                bge.s   @next
                movea.l a3,a0
                jmp     RunPlayerCollision_TheMachine_Hit1
@next:
                addq.w  #1,d6
                cmp.w   d7,d6
                blt.w   RunPlayerCollision_TheMachine_Loop1_Opt
                jmp     RunPlayerCollision_TheMachine_Loop1Done

; Loop 2: the objects listed at $FFF10C, d6 = index, ($FFF1E8) = count
RunPlayerCollision_TheMachine_Loop2_Opt:
                move.w  d6,d0
                add.w   d0,d0
                movea.l #$FFF10C,a0
                move.w  (a0,d0.w),d0
                move.w  d0,d1
                lsl.w   #4,d0
                add.w   d1,d0
                add.w   d0,d0                           ; * sizeof(GameObject) ($22)
                movea.l #s_game_object_array,a3
                adda.w  d0,a3
                movea.l $1C(a3),a2                      ; collision box
                move.l  a2,d0
                beq.s   @next
                tst.b   8(a3)                           ; enabled
                beq.s   @next
                movea.l (a3),a0
                move.w  8(a0),d0                        ; x
                move.w  (a2),d2
                add.w   d0,d2
                move.w  4(a2),d5
                add.w   d0,d5
                move.w  d2,d0                           ; max x > left
                cmp.w   d5,d0
                bgt.s   @max_x
                move.w  d5,d0
@max_x:
                cmp.w   -$14(a6),d0
                ble.s   @next
                move.w  d2,d0                           ; min x < right
                cmp.w   d5,d0
                blt.s   @min_x
                move.w  d5,d0
@min_x:
                cmp.w   -$10(a6),d0
                bge.s   @next
                move.w  $A(a0),d0                       ; y
                move.w  2(a2),d3
                add.w   d0,d3
                move.w  6(a2),d4
                add.w   d0,d4
                move.w  d3,d0                           ; max y > top
                cmp.w   d4,d0
                bgt.s   @max_y
                move.w  d4,d0
@max_y:
                cmp.w   -$12(a6),d0
                ble.s   @next
                move.w  d3,d0                           ; min y < bottom
                cmp.w   d4,d0
                blt.s   @min_y
                move.w  d4,d0
@min_y:
                cmp.w   -$E(a6),d0
                bge.s   @next
                jmp     RunPlayerCollision_TheMachine_Hit2
@next:
                addq.w  #1,d6
                cmp.w   ($FFF1E8).l,d6
                blt.w   RunPlayerCollision_TheMachine_Loop2_Opt
                jmp     loc_F2548
                endc

                if OPT_TC_COLLISION_LOOPS
; ---------------------------------------------------------------------------
; RunPlayerCollision_ToxicCaves object loops (OPT_TC_COLLISION_LOOPS), as
; for The Machine (OPT_TM_COLLISION_LOOPS) with this function's registers:
; a2 = game object, a3 = collision box, then the box corners and the ball's
; box, which the EU recompile (REGION_EU_CODE) keeps elsewhere:
;   USA: x0/x1 = d2/d4, y0/y1 = d3/d5; ball left/right/top/bottom at
;        var_10/var_C/var_E/var_A (-$10/-$C/-$E/-$A); loop 1 counts to var_4
;   EU:  x0/x1 = d2/d3, y0/y1 = d5/d4; ball box at -$E/-$A/-$C/-$8; loop 1
;        counts to d7
; Loop 1 reads the tile's object numbers with a5; loop 2 reads the list at
; $FFF10C. The hit code after Hit1/Hit2 reads these registers, so they must
; hold what the original loop leaves in them.
; ---------------------------------------------------------------------------

                if REGION_EU_CODE
TC_X0           equr    d2
TC_X1           equr    d3
TC_Y0           equr    d5
TC_Y1           equr    d4
TC_LEFT         equ     -$E
TC_RIGHT        equ     -$A
TC_TOP          equ     -$C
TC_BOTTOM       equ     -$8
                else
TC_X0           equr    d2
TC_X1           equr    d4
TC_Y0           equr    d3
TC_Y1           equr    d5
TC_LEFT         equ     -$10
TC_RIGHT        equ     -$C
TC_TOP          equ     -$E
TC_BOTTOM       equ     -$A
                endc

RunPlayerCollision_ToxicCaves_Loop1_Opt:
                move.w  (a5)+,d2                        ; object number
                move.w  d2,d0
                move.w  d0,d1
                lsl.w   #4,d0
                add.w   d1,d0
                add.w   d0,d0                           ; * sizeof(GameObject) ($22)
                movea.l #s_game_object_array,a2
                adda.w  d0,a2
                movea.l $1C(a2),a3                      ; collision box
                move.l  a3,d0
                beq.s   @next
                move.w  $12(a2),d0                        ; x
                move.w  (a3),TC_X0
                add.w   d0,TC_X0
                move.w  4(a3),TC_X1
                add.w   d0,TC_X1
                move.w  TC_X0,d0                        ; max x > left
                cmp.w   TC_X1,d0
                bgt.s   @max_x
                move.w  TC_X1,d0
@max_x:
                cmp.w   TC_LEFT(a6),d0
                ble.s   @next
                move.w  TC_X0,d0                        ; min x < right
                cmp.w   TC_X1,d0
                blt.s   @min_x
                move.w  TC_X1,d0
@min_x:
                cmp.w   TC_RIGHT(a6),d0
                bge.s   @next
                move.w  $14(a2),d0                       ; y
                move.w  2(a3),TC_Y0
                add.w   d0,TC_Y0
                move.w  6(a3),TC_Y1
                add.w   d0,TC_Y1
                move.w  TC_Y0,d0                        ; max y > top
                cmp.w   TC_Y1,d0
                bgt.s   @max_y
                move.w  TC_Y1,d0
@max_y:
                cmp.w   TC_TOP(a6),d0
                ble.s   @next
                move.w  TC_Y0,d0                        ; min y < bottom
                cmp.w   TC_Y1,d0
                blt.s   @min_y
                move.w  TC_Y1,d0
@min_y:
                cmp.w   TC_BOTTOM(a6),d0
                bge.s   @next
                movea.l a2,a0
                jmp     RunPlayerCollision_ToxicCaves_Hit1
@next:
                addq.w  #1,d6
                if REGION_EU_CODE
                cmp.w   d7,d6
                else
                cmp.w   -4(a6),d6
                endc
                blt.w   RunPlayerCollision_ToxicCaves_Loop1_Opt
                jmp     RunPlayerCollision_ToxicCaves_Loop1Done

RunPlayerCollision_ToxicCaves_Loop2_Opt:
                move.w  d6,d0
                add.w   d0,d0
                movea.l #$FFF10C,a0
                move.w  (a0,d0.w),d0
                move.w  d0,d1
                lsl.w   #4,d0
                add.w   d1,d0
                add.w   d0,d0                           ; * sizeof(GameObject) ($22)
                movea.l #s_game_object_array,a2
                adda.w  d0,a2
                movea.l $1C(a2),a3                      ; collision box
                move.l  a3,d0
                beq.s   @next
                tst.b   8(a2)                           ; enabled
                beq.s   @next
                movea.l (a2),a0
                move.w  8(a0),d0                        ; x
                move.w  (a3),TC_X0
                add.w   d0,TC_X0
                move.w  4(a3),TC_X1
                add.w   d0,TC_X1
                move.w  TC_X0,d0                        ; max x > left
                cmp.w   TC_X1,d0
                bgt.s   @max_x
                move.w  TC_X1,d0
@max_x:
                cmp.w   TC_LEFT(a6),d0
                ble.s   @next
                move.w  TC_X0,d0                        ; min x < right
                cmp.w   TC_X1,d0
                blt.s   @min_x
                move.w  TC_X1,d0
@min_x:
                cmp.w   TC_RIGHT(a6),d0
                bge.s   @next
                move.w  $A(a0),d0                       ; y
                move.w  2(a3),TC_Y0
                add.w   d0,TC_Y0
                move.w  6(a3),TC_Y1
                add.w   d0,TC_Y1
                move.w  TC_Y0,d0                        ; max y > top
                cmp.w   TC_Y1,d0
                bgt.s   @max_y
                move.w  TC_Y1,d0
@max_y:
                cmp.w   TC_TOP(a6),d0
                ble.s   @next
                move.w  TC_Y0,d0                        ; min y < bottom
                cmp.w   TC_Y1,d0
                blt.s   @min_y
                move.w  TC_Y1,d0
@min_y:
                cmp.w   TC_BOTTOM(a6),d0
                bge.s   @next
                jmp     RunPlayerCollision_ToxicCaves_Hit2
@next:
                addq.w  #1,d6
                cmp.w   ($FFF1E8).l,d6
                blt.w   RunPlayerCollision_ToxicCaves_Loop2_Opt
                jmp     RunPlayerCollision_ToxicCaves_Loop2Done
                endc

                if OPT_LP_COLLISION_LOOP
; ---------------------------------------------------------------------------
; RunPlayerCollision_LavaPowerhouse's tile object loop (OPT_LP_COLLISION_LOOP),
; as for The Machine (OPT_TM_COLLISION_LOOPS) with this function's registers:
; a2 = game object, a3 = collision box, d2/d3 = box x, d6/d5 = box y, d4 =
; index, d7 = count; the ball's box is var_12 (-$12) left, var_E (-$E)
; right, var_10 (-$10) top and var_C (-$C) bottom. (Its second loop makes a
; radial test, not a box test, and is left as it is.)
; ---------------------------------------------------------------------------

; Registers the EU recompile (REGION_EU_CODE) assigns differently in
; RunPlayerCollision_LavaPowerhouse (x0 = d2 and the count d7 are the same):
;   USA: x1 = d3, y0/y1 = d6/d5, index d4    EU: x1 = d6, y0/y1 = d5/d4, index d3
; The code after Hit1 and the radial test read these, so they must hold what
; the original loops leave in them.
                if REGION_EU_CODE
LP_X1           equr    d6
LP_Y0           equr    d5
LP_Y1           equr    d4
LP_INDEX        equr    d3
                else
LP_X1           equr    d3
LP_Y0           equr    d6
LP_Y1           equr    d5
LP_INDEX        equr    d4
                endc

RunPlayerCollision_LavaPowerhouse_Loop1_Opt:
                movea.l -4(a6),a0
                addq.l  #2,-4(a6)
                move.w  (a0),d2                         ; object number
                move.w  d2,d0
                move.w  d0,d1
                lsl.w   #4,d0
                add.w   d1,d0
                add.w   d0,d0                           ; * sizeof(GameObject) ($22)
                movea.l #s_game_object_array,a2
                adda.w  d0,a2
                movea.l $1C(a2),a3                      ; collision box
                move.l  a3,d0
                beq.s   @next
                move.w  $12(a2),d0                        ; x
                move.w  (a3),d2
                add.w   d0,d2
                move.w  4(a3),LP_X1
                add.w   d0,LP_X1
                move.w  d2,d0                           ; max x > left
                cmp.w   LP_X1,d0
                bgt.s   @max_x
                move.w  LP_X1,d0
@max_x:
                cmp.w   -$12(a6),d0
                ble.s   @next
                move.w  d2,d0                           ; min x < right
                cmp.w   LP_X1,d0
                blt.s   @min_x
                move.w  LP_X1,d0
@min_x:
                cmp.w   -$E(a6),d0
                bge.s   @next
                move.w  $14(a2),d0                       ; y
                move.w  2(a3),LP_Y0
                add.w   d0,LP_Y0
                move.w  6(a3),LP_Y1
                add.w   d0,LP_Y1
                move.w  LP_Y0,d0                        ; max y > top
                cmp.w   LP_Y1,d0
                bgt.s   @max_y
                move.w  LP_Y1,d0
@max_y:
                cmp.w   -$10(a6),d0
                ble.s   @next
                move.w  LP_Y0,d0                        ; min y < bottom
                cmp.w   LP_Y1,d0
                blt.s   @min_y
                move.w  LP_Y1,d0
@min_y:
                cmp.w   -$C(a6),d0
                bge.s   @next
                movea.l a2,a0
                jmp     RunPlayerCollision_LavaPowerhouse_Hit1
@next:
                addq.w  #1,LP_INDEX
                cmp.w   d7,LP_INDEX
                blt.w   RunPlayerCollision_LavaPowerhouse_Loop1_Opt
                jmp     RunPlayerCollision_LavaPowerhouse_Loop1Done
                endc

                if OPT_LP_RADIAL_LOOP
; ---------------------------------------------------------------------------
; RunPlayerCollision_LavaPowerhouse's second loop (OPT_LP_RADIAL_LOOP), over
; the objects listed at $FFF10C (a4 steps through the list, LP_INDEX = index),
; from the start of the loop up to its Collision_RadialTest call. The same
; tests and the same writes of the collision entry at $FF0288 (x, y,
; radius, and the word at $FF0290); then Collision_RadialTest_Opt's
; pre-check is made here: when max(|dx|, |dy|) - radius > 12 the call
; would certainly return 0 without writing anything (see
; Collision_RadialTest_Opt), and the original then goes on to the next
; object, so that is done without the call. Otherwise the original call
; and everything after it run (RunPlayerCollision_LavaPowerhouse_Radial),
; with a2 = game object, a3 = collision box, as there. After a miss, the
; original's d0 = 0 is not read before the next object or loc_E6032 writes
; it, nor are d1/a0/a1 (scratch registers in the caller).
; ---------------------------------------------------------------------------

RunPlayerCollision_LavaPowerhouse_Loop2_Opt:
                move.w  (a4)+,d0
                move.w  d0,d1
                lsl.w   #4,d0
                add.w   d1,d0
                add.w   d0,d0                           ; * sizeof(GameObject) ($22)
                movea.l #s_game_object_array,a2
                adda.w  d0,a2
                movea.l $1C(a2),a3                      ; collision box
                move.l  a3,d0
                beq.s   @next
                tst.b   8(a2)                           ; enabled
                beq.s   @next
                cmpi.b  #2,9(a2)
                bge.s   @next
                movea.l (a2),a0
                move.w  8(a0),d0
                add.w   (a3),d0
                move.w  d0,($FF0288).l                  ; x
                move.w  $A(a0),d1
                add.w   2(a3),d1
                move.w  d1,($FF028A).l                  ; y
                move.w  4(a3),($FF028C).l               ; radius
                move.w  8(a3),($FF0290).l
                neg.w   d0
                add.w   $26(a5),d0                      ; dx = ball x - x
                bpl.s   @dx_pos
                neg.w   d0
                bmi.s   @call                           ; $8000
@dx_pos:
                neg.w   d1
                add.w   $28(a5),d1                      ; dy = ball y - y
                bpl.s   @dy_pos
                neg.w   d1
                bmi.s   @call
@dy_pos:
                cmp.w   d1,d0
                bge.s   @max
                move.w  d1,d0
@max:
                ext.l   d0
                move.w  4(a3),d1
                ext.l   d1
                sub.l   d1,d0                           ; max - radius
                moveq   #$C,d1
                cmp.l   d0,d1
                blt.s   @next                           ; certainly a miss
@call:
                jmp     RunPlayerCollision_LavaPowerhouse_Radial
@next:
                addq.w  #1,LP_INDEX
                cmp.w   ($FFF1E8).l,LP_INDEX
                blt.w   RunPlayerCollision_LavaPowerhouse_Loop2_Opt
                jmp     loc_E6032
                endc

                if OPT_PHYSICS_SCAN
; ---------------------------------------------------------------------------
; RunPlayerPinballPhysics collision sector scan (OPT_PHYSICS_SCAN), jumped
; to from loc_DC480 for each entry (a2, 12 bytes each, d4 = index). The
; original's loop with PinballPhysics_LineBox_Opt in one routine: bit 15 of
; the word at 8 selects a radial entry (the original's andi.l #$FFFF8000 of
; the zero-extended word), which goes to the original's radial test with
; d0 = $8000 as it leaves it; a line segment entry gets the same box test as
; PinballPhysics_LineBox_Opt (with d0 cleared first, as the original's
; moveq leaves it) and goes to RunPlayerPinballPhysics_LineHit when the box
; overlaps the ball's. A rejected entry steps to the next one here; the
; original's d0 = $C from loc_DC60E is never read (the next entry and the
; code after the loop write d0 first). Each pass rereads the entry count, as
; the original does.
; ---------------------------------------------------------------------------

PinballPhysics_Scan_Opt:
                tst.w   8(a2)
                bmi.s   @radial
                moveq   #0,d0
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
                addq.w  #1,d4
                lea     $C(a2),a2
                cmp.w   (s_collision_sector_num_objs).l,d4
                blt.s   PinballPhysics_Scan_Opt
                jmp     RunPlayerPinballPhysics_ScanDone
@radial:
                move.l  #$8000,d0
                jmp     RunPlayerPinballPhysics_Radial
                endc

                if OPT_ROAU_NEXT_SLOT
; ---------------------------------------------------------------------------
; RunOptimisedAnimationsUpdate copy (OPT_ROAU_NEXT_SLOT), jumped to from
; RunAnimatedObjectsUpdate instead of the one in
; src/custom/roau_optimised_updates.asm. The same code, labels with _2,
; except where a slot is done: the copy tests the next slot first and goes
; straight to it when it is active (most active slots follow another one),
; instead of entering the eight-slot scan, which would find it with its
; first test. d2 keeps the same meaning: at ROAU_LoopBegin_2, the slots
; after the current one; at ROAU_Scan_2, the slots from a2 on. Its calls to
; ROAU_sub_D65B0 go straight to ROAU_sub_D65B0_Opt.
; ---------------------------------------------------------------------------

RunOptimisedAnimationsUpdate_2:
                movem.l d2-d7/a1-a6,-(sp) ; Store registers

ROAU_Initialisation_2:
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
ROAU_Scan_2:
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
                bra.s   ROAU_Scan_2
@hit7:
                lea     $1C0(a2),a2
                bra.s   ROAU_LoopBegin_2
@hit6:
                lea     $180(a2),a2
                addq.w  #1,d2
                bra.s   ROAU_LoopBegin_2
@hit5:
                lea     $140(a2),a2
                addq.w  #2,d2
                bra.s   ROAU_LoopBegin_2
@hit4:
                lea     $100(a2),a2
                addq.w  #3,d2
                bra.s   ROAU_LoopBegin_2
@hit3:
                lea     $C0(a2),a2
                addq.w  #4,d2
                bra.s   ROAU_LoopBegin_2
@hit2:
                lea     $80(a2),a2
                addq.w  #5,d2
                bra.s   ROAU_LoopBegin_2
@hit1:
                lea     $40(a2),a2
                addq.w  #6,d2
                bra.s   ROAU_LoopBegin_2
@hit0:
                addq.w  #7,d2
                bra.s   ROAU_LoopBegin_2
@fewer_than_8:
                addq.w  #8,d2
@last:
                subq.w  #1,d2
                bmi.w   ROAU_ScanDone_2
                tst.b   $24(a2)
                bmi.s   ROAU_LoopBegin_2
                lea     $40(a2),a2
                bra.s   @last

ROAU_LoopBegin_2:                         ; a2 = active slot
                tst.b   $2B(a2)
                beq.w   ROAU_loc_D57F6_2
                lea     $22(a2),a6
                movea.l $3A(a2),a3      ; game_sprite ptr
                move.l  (a3),d3         ; cached screen xpos|ypos
                andi.w  #$FFF7,(a6)     ; (untimed objects clear it at ROAU_Untimed_Done_2)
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
                bge.s   ROAU_loc_D57E2_2
@outside:
                move.w  (a6),d0
                btst.l  #$7,d0
                beq.s   ROAU_loc_D57EC_2

ROAU_loc_D57E2_2:
                if OPT_ANIM_ROUTINES
                jsr     ROAU_sub_D65B0_Opt
                else
                jsr     ROAU_sub_D65B0
                endc

ROAU_loc_D57EC_2:
                ; AnimObj_UpdateTemporaries returns at once when none of flags
                ; $870 are set and the animation timer at $2A was not 0 (it only
                ; decrements it), so test that here and call it only otherwise
                move.w  (a6),d0
                andi.w  #$870,d0
                bne.s   @temps_call
                subq.b  #1,$2A(a2)
                bcc.w   ROAU_loc_D581A_2                  ; timer was not 0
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
                bra.w   ROAU_loc_D581A_2
; ---------------------------------------------------------------------------

ROAU_loc_D57F6_2:
                ; Untimed object (most of them). Clearing bit 3 is deferred to
                ; ROAU_Untimed_Skip_2 / ROAU_Untimed_Done_2, where it is cleared
                ; together with bit 6: nothing in between reads it.
                ; The camera border test runs before the hidden ($3FFF) test:
                ; neither has side effects and both lead to ROAU_Untimed_Skip_2,
                ; so the order does not matter, and an object outside the
                ; border (most of the idle ones) is skipped without loading a3.
                ; inline ROAU_IsObjectInsideCameraActivationBorder
                move.l  8(a2),d1                ; x|y (y = bottom of the bbox)
                cmp.w   d4,d1                   ; above the top bound?
                blt.s   ROAU_Untimed_Skip_2
                move.l  $36(a2),d0              ; width|height
                sub.w   d0,d1
                cmp.w   d5,d1                   ; below the bottom bound?
                bge.s   ROAU_Untimed_Skip_2
                swap    d0
                swap    d1
                lsr.w   #1,d0
                sub.w   d0,d1                   ; left side
                cmp.w   d7,d1                   ; past the right bound?
                bgt.s   ROAU_Untimed_Skip_2
                add.w   d0,d1
                add.w   d0,d1                   ; right side
                cmp.w   d6,d1                   ; before the left bound?
                blt.s   ROAU_Untimed_Skip_2
                movea.l $3A(a2),a3              ; game_sprite ptr
                cmpi.w  #$3FFF,8(a3)
                beq.s   ROAU_Untimed_Skip_2
                lea     $22(a2),a6
                move.l  (a3),d3         ; cached screen xpos|ypos
                jsr     ROAU_AnimObj_UpdateFlags_ShouldRender
                bra.s   ROAU_Untimed_Done_2

; Hidden or outside the camera border: nothing has written the game sprite
; in this pass, so its screen position is unchanged (the original's
; cmp.l (a3),d3 at ROAU_loc_D5834_2 is always equal here). a3 and a6 are
; only loaded on the rare paths that use them.
ROAU_Untimed_Skip_2:
                move.w  $22(a2),d0
                if OPT_ROAU_IDLE_SKIP
                ; Most skipped objects are idle: bits 3 and 6 are already
                ; clear, so the write below would store the same word, and
                ; bits 7 and 15 are clear, so it goes to the next slot.
                ; One test covers all four. d0 is then 0 instead of the flag
                ; word, which is only read again after the scan ends (see
                ; @idle_done); everywhere else it is written first.
                andi.w  #$80C8,d0
                beq.s   @idle_next
                move.w  $22(a2),d0
                endc
                andi.w  #$FFB7,d0       ; bits 3 and 6, as at ROAU_Untimed_Done_2
                move.w  d0,$22(a2)
                tst.b   d0
                bmi.s   @call_ugs       ; bit 7: update the game sprite
                tst.w   d0
                bmi.s   @reset          ; bit 15: reset
                lea     $40(a2),a2      ; the next slot: active? (sizeof(AnimatedGameObj))
                subq.w  #1,d2
                bmi.w   ROAU_ScanDone_2
                tst.b   $24(a2)
                bmi.w   ROAU_LoopBegin_2
                lea     $40(a2),a2      ; no: scan from the one after it
                bra.w   ROAU_Scan_2
                if OPT_ROAU_IDLE_SKIP
@idle_next:
                lea     $40(a2),a2      ; the next slot: active?
                subq.w  #1,d2
                bmi.s   @idle_done
                tst.b   $24(a2)
                bmi.w   ROAU_LoopBegin_2
                lea     $40(a2),a2      ; no: scan from the one after it
                bra.w   ROAU_Scan_2
@idle_done:
                move.w  $22-$40(a2),d0  ; the flag word, as the original leaves it
                bra.w   ROAU_ScanDone_2
                endc
@call_ugs:
                lea     $22(a2),a6
                movea.l $3A(a2),a3
                move.l  (a3),d3         ; needed by the comparison after the call
                bra.s   ROAU_CallUpdateGameSprite_2
@reset:
                lea     $22(a2),a6
                movea.l $3A(a2),a3
                bra.w   ROAU_loc_D5878_2

ROAU_Untimed_Done_2:
                andi.w  #$FFB7,(a6)     ; bit 3 (from ROAU_LoopBegin_2) and bit 6 (ROAU_loc_D581A_2)
                move.w  (a6),d0
                btst.l  #$7,d0
                bne.s   ROAU_CallUpdateGameSprite_2
                tst.w   d0
                bmi.w   ROAU_loc_D5878_2  ; $8000: reset
                cmp.l   (a3),d3
                beq.w   ROAU_loc_D5882_2  ; screen position unchanged
                bra.w   ROAU_loc_D5848_2

ROAU_loc_D581A_2:
                andi.w  #$FFBF,(a6)
                move.w  (a6),d0
                btst.l  #$7,d0
                beq.s   ROAU_loc_D5834_2
ROAU_CallUpdateGameSprite_2:
                move.l  a2,-(sp)
                if OPT_ANIM_ROUTINES
                jsr     AnimObj_UpdateGameSprite_Opt
                else
                jsr     AnimObj_UpdateGameSprite
                endc
                nop
                addq.l  #4,sp

ROAU_loc_D5834_2:
                move.w  (a6),d0
                btst.l  #$F,d0
                bne.s   ROAU_loc_D5878_2
                cmp.l   (a3),d3
                bne.s   ROAU_loc_D5848_2
                bra.s   ROAU_loc_D5882_2

ROAU_loc_D5848_2:
                move.w  (a6),d0
                btst.l  #$3,d0
                bne.s   ROAU_loc_D5882_2
                andi.w  #3,d0
                beq.s   ROAU_loc_D586E_2
                move.w  8(a3),d0
                move.l  d0,-(sp)
                move.l  a3,-(sp)
                jsr     GameSprite_Update
                addq.l  #8,sp
                bra.s   ROAU_loc_D5882_2
; ---------------------------------------------------------------------------

ROAU_loc_D586E_2:
                move.l  a3,-(sp)
                if OPT_ANIM_ROUTINES
                jsr     GameSprite_RefreshVDPSpriteData_Opt
                else
                jsr     GameSprite_RefreshVDPSpriteData
                endc
                bra.s   ROAU_loc_D5880_2
; ---------------------------------------------------------------------------

ROAU_loc_D5878_2:
                move.l  a2,-(sp)
                jsr     AnimObj_Reset
                nop

ROAU_loc_D5880_2:
                addq.l  #4,sp

ROAU_loc_D5882_2:
                lea     $40(a2),a2      ; the next slot: active? (sizeof(AnimatedGameObj))
                subq.w  #1,d2
                bmi.w   ROAU_ScanDone_2
                tst.b   $24(a2)
                bmi.w   ROAU_LoopBegin_2
                lea     $40(a2),a2      ; no: scan from the one after it
                bra.w   ROAU_Scan_2
ROAU_ScanDone_2:
                tst.b   (s_can_update_rings).l
                bne.s   ROAU_BranchException_2
                movem.l (sp)+,d2-d7/a1-a6        ; Restore registers
                jmp     ReturnFrom_RunOptimisedAnimationsUpdate
ROAU_BranchException_2:
                movem.l (sp)+,d2-d7/a1-a6        ; Restore registers
                jmp     loc_D589E
                endc

                if OPT_OSD_REVEAL
; ---------------------------------------------------------------------------
; OSD_ProcessAnimationForMsg, reveal layout (msg type 5, OPT_OSD_REVEAL):
; the loop from loc_DF05C, jumped to from loc_DEEFC. d6 = character index,
; $42(a4) = how far the reveal has got, $44(a4) = its stage. The original
; makes its tests for every column, but within a character they only depend
; on d6 and $42(a4), which neither changes, and on the column d2:
; - d6 < $42: every column is drawn (rows 0-2), with no column range test
; - $42 < 0, or d6 > $42 + 2: nothing is drawn (the column advances)
; - otherwise (the two or three characters at the edge of the reveal): the
;   original tests for each column, in the same order, with the same writes
;   (tilemap and $44(a4)).
; Registers as in the original: d2 = column, d3 = first tile of the font,
; d4 = message width (long), a2 = tilemap row 0 at column d2, a3 = glyph
; column, a5 = next character, d5 = column within the character, d7 = its
; columns. a0/a1 hold the row 1 and row 2 offsets (d4 * 2, d4 * 4, longs, as
; the original computes them for each write). Everything is restored at
; loc_DF228.
; ---------------------------------------------------------------------------


OSD_RevealMsgLoop_Opt:
                clr.w   d6
                move.l  d4,d0
                add.l   d0,d0
                movea.l d0,a0                           ; row 1 offset
                add.l   d0,d0
                movea.l d0,a1                           ; row 2 offset
                bra.w   @next_char
@char:
                move.b  d5,d0
                ext.w   d0
                movea.l #dword_C1430,a3
                move.b  (a3,d0.w),d7
                ext.w   d7                              ; columns
                ext.l   d0
                add.l   d0,d0
                movea.l #word_7E45A,a3
                move.w  (a3,d0.l),d0
                ext.l   d0
                add.l   d0,d0
                movea.l #unk_7DE1A,a3
                adda.l  d0,a3                           ; glyph
                clr.w   d5
                cmp.w   d7,d5
                bge.w   @char_done                      ; no columns
                move.w  d6,d1
                sub.w   $42(a4),d1                      ; d6 - $42
                blt.s   @full
                tst.w   $42(a4)
                blt.s   @skip
                cmpi.w  #2,d1
                bls.s   @edge
@skip:                                                  ; nothing drawn
                add.w   d7,d2
                adda.w  d7,a2
                adda.w  d7,a2
                bra.w   @char_done
@full:                                                  ; already revealed: draw every column
                move.w  0(a3),d0
                add.w   d3,d0
                move.w  d0,(a2)
                move.w  8(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,a0.l)
                move.w  $10(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,a1.l)
                addq.l  #2,a2
                addq.l  #2,a3
                addq.w  #1,d2
                addq.w  #1,d5
                cmp.w   d7,d5
                blt.s   @full
                bra.w   @char_done
@edge:                                                  ; the original's tests (loc_DEF4A on)
                tst.w   d2
                blt.w   @edge_next
                move.w  d2,d0
                ext.l   d0
                cmp.l   d4,d0
                bge.w   @edge_next
                cmp.w   $42(a4),d6
                bne.s   @plus1
                cmpi.w  #1,$44(a4)
                bge.s   @at_row1
                cmpi.w  #1,$42(a4)
                blt.s   @at_row2
@at_row1:
                move.w  8(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,a0.l)
                cmpi.w  #2,$44(a4)
                bne.s   @at_row2
                move.w  0(a3),d0
                add.w   d3,d0
                move.w  d0,(a2)
@at_row2:
                move.w  $10(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,a1.l)
                cmpi.w  #1,$42(a4)
                blt.s   @plus1
                move.w  #2,$44(a4)
@plus1:
                move.w  d6,d0
                ext.l   d0
                move.w  $42(a4),d1
                ext.l   d1
                addq.l  #1,d1
                cmp.l   d1,d0
                bne.s   @plus2
                cmpi.w  #1,$44(a4)
                bge.s   @plus1_draw
                cmpi.w  #1,$42(a4)
                blt.s   @plus2
@plus1_draw:
                move.w  $10(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,a1.l)
                cmpi.w  #2,$44(a4)
                blt.s   @plus2
                move.w  8(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,a0.l)
@plus2:
                move.w  d6,d0
                ext.l   d0
                move.w  $42(a4),d1
                ext.l   d1
                addq.l  #2,d1
                cmp.l   d1,d0
                bne.s   @edge_next
                cmpi.w  #2,$44(a4)
                bge.s   @plus2_draw
                cmpi.w  #1,$42(a4)
                blt.s   @edge_next
@plus2_draw:
                move.w  $10(a3),d0
                add.w   d3,d0
                move.w  d0,(a2,a1.l)
@edge_next:
                addq.l  #2,a2
                addq.l  #2,a3
                addq.w  #1,d2
                addq.w  #1,d5
                cmp.w   d7,d5
                blt.w   @edge
@char_done:
                addq.w  #1,d6
@next_char:
                move.b  (a5)+,d5
                bne.w   @char
                jmp     loc_DF228
                endc

                if OPT_RING_BUILD
; ---------------------------------------------------------------------------
; RingIndex_Build, second version (OPT_RING_BUILD), jumped to from the first.
; The same index: the first version runs over every ring for every band
; (32 bands x 81 rings in The Machine with OPT_RING_SMALL_BANDS, about 150k
; cycles in one update). This one works out from each ring's y the bands
; whose range it is in, counts them, turns the counts into list offsets,
; and then writes each ring into its bands' lists, in ring order, so every
; list is the same as before. A band's range (RingIndex_BandRange) is
; b*S - S - M < y < b*S + H + M, so the ring is in bands
; floor((y - H - M) / S) + 1 to floor((y + S + M - 1) / S), clipped to
; 0..bands - 1. When the lists do not fit below RI_END, bit 0 of RI_FLAGS is
; set, as the first version does (which also leaves the lists unused).
; In: a0 = RI_BASE; keeps every register.
; ---------------------------------------------------------------------------

RingIndex_Build2:
                movem.l d0-d7/a0-a3,-(sp)
                movea.l a0,a3
                move.l  #RI_MAGIC,(a3)
                move.w  (s_current_level).l,RI_LEVEL(a3)
                moveq   #0,d2
                move.b  (s_level_num_rings).l,d2
                move.b  d2,RI_COUNT(a3)
                clr.b   RI_FLAGS(a3)
                move.w  #-1,RI_LAST_BAND(a3)
                ; the full list
                lea     RI_FULL_LIST(a3),a1
                lea     (s_ring_obj_array).l,a0
                move.w  d2,d0
                bra.s   @full_test
@full_ring:
                move.w  a0,(a1)+
                addq.l  #8,a0
@full_test:
                dbf     d0,@full_ring
                ; the bands
                move.w  (s_current_level_camera_max_y).l,d7
                addi.w  #-$1A+(1<<RI_BAND_SHIFT),d7     ; the highest top bound, + one band
                bmi.w   @too_big
                asr.w   #RI_BAND_SHIFT,d7
                addq.w  #1,d7                           ; bands
                cmpi.w  #RI_MAX_BANDS,d7
                bhi.w   @too_big
                move.w  d7,RI_NUM_BANDS(a3)
                lea     RI_OFFSETS(a3),a1               ; counts, then offsets: clear bands + 1 words
                move.w  d7,d0
@clear:
                clr.w   (a1)+
                dbf     d0,@clear
                ; count the rings in each band
                lea     (s_ring_obj_array).l,a0
                move.w  d2,d3
                bra.s   @count_test
@count_ring:
                bsr.w   @bands                          ; d4 = first band, d6 = bands - 1
                bmi.s   @count_next
                lea     RI_OFFSETS(a3),a1
                adda.w  d4,a1
                adda.w  d4,a1
@count_band:
                addq.w  #1,(a1)+
                dbf     d6,@count_band
@count_next:
                addq.l  #8,a0
@count_test:
                dbf     d3,@count_ring
                ; counts to list offsets (each band's start, used as its write cursor)
                lea     RI_OFFSETS(a3),a1
                move.w  #RI_LISTS,d0
                move.w  d7,d6
                subq.w  #1,d6
@offset:
                move.w  (a1),d1
                move.w  d0,(a1)+
                add.w   d1,d0
                add.w   d1,d0
                dbf     d6,@offset
                cmpi.w  #RI_END-RI_BASE,d0
                bhi.s   @too_big                        ; the lists do not fit
                ; write the rings, in ring order
                lea     (s_ring_obj_array).l,a0
                move.w  d2,d3
                bra.s   @fill_test
@fill_ring:
                bsr.w   @bands
                bmi.s   @fill_next
                lea     RI_OFFSETS(a3),a1
                adda.w  d4,a1
                adda.w  d4,a1
@fill_band:
                move.w  (a1),d0
                move.w  a0,(a3,d0.w)
                addq.w  #2,(a1)+
                dbf     d6,@fill_band
@fill_next:
                addq.l  #8,a0
@fill_test:
                dbf     d3,@fill_ring
                ; the cursors now hold each band's end: shift them up one word
                ; for the starts, the last end becoming the end of the table
                lea     RI_OFFSETS(a3),a1
                adda.w  d7,a1
                adda.w  d7,a1                           ; a1 = the end word
                move.w  d7,d6
                subq.w  #1,d6
@shift:
                move.w  -(a1),2(a1)
                dbf     d6,@shift
                move.w  #RI_LISTS,(a1)
                movem.l (sp)+,d0-d7/a0-a3
                rts
@too_big:
                bset    #0,RI_FLAGS(a3)                 ; the full list is still there
                movem.l (sp)+,d0-d7/a0-a3
                rts

; d4 = the first band whose list holds the ring at a0, d6 = the number of
; them - 1 (N set when none). Uses d0/d5; d7 = bands.
@bands:
                move.w  4(a0),d4
                ext.l   d4
                move.l  d4,d5
                subi.l  #RI_BOUNDS_HEIGHT+RI_MARGIN,d4
                asr.l   #RI_BAND_SHIFT,d4
                addq.l  #1,d4                           ; first band
                bpl.s   @first_ok
                moveq   #0,d4
@first_ok:
                addi.l  #(1<<RI_BAND_SHIFT)+RI_MARGIN-1,d5
                asr.l   #RI_BAND_SHIFT,d5               ; last band
                move.w  d7,d0
                subq.w  #1,d0
                cmp.w   d0,d5
                ble.s   @last_ok
                move.w  d0,d5
@last_ok:
                move.w  d5,d6
                sub.w   d4,d6
                rts

                endc

                if OPT_SLOT_SEARCH
; ---------------------------------------------------------------------------
; GameSprite_GetMaskedSpriteIndex (OPT_SLOT_SEARCH), jumped to from its
; start: the first slot from the start index (4(sp)) up to $FF whose game
; sprite has no frame asset ($A), or -1. The same search, four slots per
; pass with fixed offsets. As the original leaves them: a0 = the start
; index's game sprite, a1 = the slot found (or the one at index $100), and
; it leaves through GameSprite_GetMaskedSpriteIndex_Exit (which records the
; highest slot handed out and restores d1-d2).
; ---------------------------------------------------------------------------

GameSprite_GetMaskedSpriteIndex_Opt:
                movem.l d1-d2,-(sp)
                move.l  $C(sp),d2
                move.w  d2,d0
                move.w  d0,d1
                lsl.w   #2,d1
                add.w   d1,d0
                lsl.w   #3,d0
                add.w   d1,d0                           ; * sizeof(GameSprite) ($2C)
                movea.l #s_active_sprite_array,a0
                lea     (a0,d0.w),a0
                movea.l a0,a1
                move.w  #$100,d1
                sub.w   d2,d1                           ; slots to search
                ble.s   @none
@four:
                subq.w  #4,d1
                bmi.s   @fewer
                tst.l   $A(a1)
                beq.s   @found
                tst.l   $2C+$A(a1)
                beq.s   @found1
                tst.l   $58+$A(a1)
                beq.s   @found2
                tst.l   $84+$A(a1)
                beq.s   @found3
                lea     $B0(a1),a1
                addq.w  #4,d2
                bra.s   @four
@found3:
                lea     $2C(a1),a1
                addq.w  #1,d2
@found2:
                lea     $2C(a1),a1
                addq.w  #1,d2
@found1:
                lea     $2C(a1),a1
                addq.w  #1,d2
@found:
                move.w  d2,d0
                jmp     GameSprite_GetMaskedSpriteIndex_Exit
@fewer:
                addq.w  #4,d1
                subq.w  #1,d1
@last:
                tst.l   $A(a1)
                beq.s   @found
                lea     $2C(a1),a1
                addq.w  #1,d2
                dbf     d1,@last
@none:
                moveq   #-1,d0
                jmp     GameSprite_GetMaskedSpriteIndex_Exit
                endc

                if OPT_RAND
; ---------------------------------------------------------------------------
; Util_rand (OPT_RAND), jumped to from its start. The original steps a
; 32-bit shift register 16 times: each step shifts the state left one bit
; and shifts in bit 30 xor bit 2. For a state s the 16 new bits (n0 first,
; ending at bit 15) are N = A ^ A>>3 ^ A>>6 ^ A>>9 ^ A>>12 ^ A>>15 with
; A = (s >> 15 & $FFFF) ^ ((s & 7) << 13) (bit 15 - k of A is bit 30 - k of
; s, and for the first three steps also bit 2 - k; later steps take bit 2
; from the bit shifted in three steps before), so the result is
; s << 16 | N, worked out here as B = A ^ A>>3, N = B ^ (B ^ B>>6) >> 6.
; Checked against the loop for 400,000 random states. As the original
; leaves them: d1 = the last step's d1 (that step is made from the state
; after 15 steps, with X = bit 17 of s as the 15th step leaves it), d2 with
; its high word clear (the loop counter's), a1 = $C00008 only when the seed
; was 0. d0 = the new state, also stored in s_rand_seed.
; ---------------------------------------------------------------------------

Util_rand_Opt:
                move.w  d2,-(sp)
                movea.l #s_rand_seed,a0
                move.l  (a0),d0
                bne.s   @have
                movea.l #$C00008,a1
                move.w  (a1),d0
                swap    d0
                move.w  (a1),d0
@have:                                                  ; d0 = s
                move.l  d0,d1
                add.l   d1,d1
                swap    d1                              ; bits 30-15 of s
                move.w  d0,d2
                andi.w  #7,d2
                ror.w   #3,d2                           ; bits 2-0 of s at 15-13
                eor.w   d2,d1                           ; A
                move.w  d1,d2
                lsr.w   #3,d2
                eor.w   d2,d1                           ; B = A ^ A>>3
                move.w  d1,d2
                lsr.w   #6,d2
                eor.w   d1,d2                           ; B ^ B>>6
                lsr.w   #6,d2
                eor.w   d2,d1                           ; N
                move.l  d0,d2
                swap    d2
                move.w  d1,d2                           ; d2 = s << 16 | N, the new state
                ; the last step's d1: from the state after 15 steps,
                ; s << 15 | N >> 1
                move.l  d2,d1
                swap    d0
                lsr.w   #1,d0                           ; X = bit 16 of s
                roxr.l  #1,d1                           ; the state after 15 steps
                lsr.w   #1,d0                           ; X = bit 17 of s (none of the next three change X)
                move.l  d1,d0
                rol.l   #4,d1
                eor.w   d0,d1
                roxr.w  #3,d1
                move.l  d2,d0
                move.l  d0,(a0)
                moveq   #0,d2                           ; the loop leaves d2 = $0000FFFF
                move.w  (sp)+,d2
                rts
                endc

                if OPT_TM_HANDLERS|OPT_TC_HANDLERS|OPT_LP_HANDLERS
; ---------------------------------------------------------------------------
; Level object handlers (OPT_TM_HANDLERS, OPT_TC_HANDLERS, OPT_LP_HANDLERS;
; not the same code as the original, and they rely on an object's type never
; changing during play). The Toxic Caves, Lava Powerhouse and The Machine
; loops read each object's type ($E) every update and look its handler up in
; the level's jump table. Types are written only by the level init routines
; (checked with a RAM watch over the three demos and save states, including
; The Machine's bumper state: no type byte is written during play), so the
; handlers are looked up once, when the object list is built, into a table
; of longs kept LVH_TABLE - OBJ_LIST bytes from each OBJ_LIST entry (the low
; word is the jump table entry, or the offset of the level's default label
; for a type outside the table), and each loop reads it with the entry's
; pointer. The table uses the space of Showdown's ZONE_LIST, which those
; levels never use (its signature sits where this one does, so neither can
; match the other). Like OBJ_LIST, the table has a signature with the level
; and object count it was built for (a level's objects and their types come
; from its init), and the loop set-ups rebuild it when that does not match
; OBJ_LIST's.
; ---------------------------------------------------------------------------

LVH_HEADER              = $FF7000       ; long LVH_MAGIC, word level, word count
LVH_MAGIC               = $4C564844     ; 'LVHD'
LVH_TABLE               = $FF7008       ; longs, one per OBJ_LIST entry ($7B at most, to $FF71F4)

; Per level: jump table, lowest type in it, entries - 1, default label
LVH_Levels:
                dc.l    off_D8F88                       ; Toxic Caves
                dc.w    0,$27
                dc.l    loc_DB222
                dc.l    off_E216A                       ; Lava Powerhouse
                dc.w    7,$14
                dc.l    loc_E2F78
                dc.l    off_EDE92                       ; The Machine
                dc.w    3,$1E
                dc.l    loc_EF448

; ObjList_Check, then make sure the handler table matches OBJ_LIST. Keeps
; every register.
LVH_Check:
                bsr.w   ObjList_Check
                cmpi.l  #LVH_MAGIC,(LVH_HEADER).l
                bne.s   LVH_Build
                move.l  d0,-(sp)
                move.l  (OBJ_LIST_HEADER+4).l,d0        ; level and count
                cmp.l   (LVH_HEADER+4).l,d0
                beq.s   @ok
                move.l  (sp)+,d0
                bra.s   LVH_Build
@ok:
                move.l  (sp)+,d0
                rts

; Look the handlers of OBJ_LIST's objects up. Keeps every register.
LVH_Build:
                movem.l d0-d4/a0-a3,-(sp)
                move.w  (OBJ_LIST_HEADER+4).l,d0        ; level
                cmpi.w  #2,d0
                bhi.s   @done                           ; not one of these levels
                mulu.w  #12,d0
                lea     LVH_Levels(pc,d0.w),a3
                movea.l (a3),a2                         ; jump table
                move.w  4(a3),d2                        ; lowest type
                move.w  6(a3),d3                        ; entries - 1
                move.l  8(a3),d4
                sub.l   a2,d4                           ; default label - jump table
                move.w  (OBJ_LIST_HEADER+6).l,d1
                cmpi.w  #$7B,d1
                bls.s   @count_ok
                moveq   #$7B,d1
@count_ok:
                lea     (OBJ_LIST).l,a0
                lea     (LVH_TABLE).l,a1
                bra.s   @test
@entry:
                movea.l (a0)+,a3
                moveq   #0,d0
                move.b  $E(a3),d0
                sub.w   d2,d0
                cmp.w   d3,d0
                bhi.s   @default
                add.w   d0,d0
                move.w  (a2,d0.w),d0
                ext.l   d0
                bra.s   @store
@default:
                move.l  d4,d0
@store:
                move.l  d0,(a1)+
@test:
                dbf     d1,@entry
                move.l  #LVH_MAGIC,(LVH_HEADER).l
                move.l  (OBJ_LIST_HEADER+4).l,(LVH_HEADER+4).l
@done:
                movem.l (sp)+,d0-d4/a0-a3
                rts

                if OPT_TM_HANDLERS
RunUpdate_TheMachine_LoopStart_Opt3:
                bsr.w   LVH_Check
                jmp     RunUpdate_TheMachine_LoopStart_Opt2+4 ; after its bsr.w ObjList_Check
                endc
                if OPT_TC_HANDLERS
RunUpdate_ToxicCaves_LoopStart_Opt3:
                bsr.w   LVH_Check
                jmp     RunUpdate_ToxicCaves_LoopStart_Opt2+4
                endc
                if OPT_LP_HANDLERS
RunUpdate_LavaPowerhouse_LoopStart_Opt4:
                bsr.w   LVH_Check
                jmp     RunUpdate_LavaPowerhouse_LoopStart_Opt3+4
                endc
                endc

                if OPT_SPRITE_MARK
; ---------------------------------------------------------------------------
; VDP sprite high-water mark (OPT_SPRITE_MARK). The sprite priority sort
; collects the sprites in use by testing all 80 entries of
; s_loaded_vdp_sprites (2.6k cycles in The Machine). VDP sprites are handed
; out only by GameSpriteList_DefragmentListQuestion, which pops a free list
; that VDP_LoadSprites builds in order (and frees push back onto it), so the
; numbers in use stay below the most ever in use at once. The allocator's
; exit records the highest number it has handed out (SPRITE_MARK, low byte),
; VDP_LoadSprites clears the mark, and the sort then collects only up to it.
; When the mark is not set (after VDP_LoadSprites, or a save state from an
; earlier build) the sort tests all 80 and sets it from the highest in use.
; The mark is only used during level gameplay (ANIM_SLOT_GAMEPLAY): the
; bonus stage uses the same RAM for other things.
; ---------------------------------------------------------------------------

SPRITE_MARK             = $FFFA48       ; word: $A5 when set, then the highest sprite in use or handed out
SPRITE_MARK_MAGIC       = $A5

; Sprite sort cache (OPT_SPRITE_SORT_CACHE): the entries the sort collected
; last time and their sorted order, for up to SSC_MAX sprites. Under the
; stack next to SPRITE_MARK, in the RAM no RAM audit run has touched; used
; only during level gameplay, as the mark is.
SSC_BASE                = $FFFA4C       ; long: SSC_MAGIC when valid, word: count, then the entries
SSC_MAGIC               = $53534331     ; 'SSC1'
SSC_MAX                 = 48
SSC_OUT                 = SSC_BASE+6+SSC_MAX*4 ; the sorted order (ends at $FFFBD2)

SpriteMark_AllocExit:
                cmpi.b  #$FF,d2
                beq.s   @done                           ; none free
                cmp.b   (SPRITE_MARK+1).l,d2
                bls.s   @done
                move.b  d2,(SPRITE_MARK+1).l
@done:
                move.b  d2,d0
                movem.l (sp)+,d2/a2
                rts

SpriteMark_Reset:
                move.b  #2,(s_current_vdp_sprite).l
                clr.w   (SPRITE_MARK).l
                jmp     VDP_LoadSprites_FreeListSet

; The sort, as VDPPalette_UpdateAnimations_2_Opt2 except for the collection:
; from the mark down to sprite 0, writing the entries backwards from the end
; of the array, so they are in sprite number order as before.
VDPPalette_UpdateAnimations_2_Opt3:
                movem.l d1-d6/a2-a4,-(sp)
                lea     -(80+4)*4(sp),sp
                lea     (80+4)*4(sp),a2                 ; the end of the entries
                movea.l #s_loaded_vdp_sprites,a3
                moveq   #0,d6                           ; 1: set the mark from what is found
                moveq   #79,d0
                cmpi.b  #ANIM_SLOT_MAGIC,(ANIM_SLOT_GAMEPLAY).l
                bne.s   @collect
                cmpi.b  #SPRITE_MARK_MAGIC,(SPRITE_MARK).l
                beq.s   @have_mark
                moveq   #1,d6
                bra.s   @collect
@have_mark:
                move.b  (SPRITE_MARK+1).l,d0
                cmpi.b  #79,d0
                bls.s   @collect
                moveq   #79,d0
@collect:                                               ; d0 = the highest sprite to test
                neg.w   d0
                addi.w  #79,d0
                mulu.w  #14,d0                          ; bytes per sprite below
                lea     @sprite79(pc),a0
                jmp     (a0,d0.w)
@sprite79:
                tst.b   632(a3)
                beq.s   *+2+8
                move.w  634(a3),-(a2)
                move.w  #20224,-(a2)
                tst.b   624(a3)
                beq.s   *+2+8
                move.w  626(a3),-(a2)
                move.w  #19968,-(a2)
                tst.b   616(a3)
                beq.s   *+2+8
                move.w  618(a3),-(a2)
                move.w  #19712,-(a2)
                tst.b   608(a3)
                beq.s   *+2+8
                move.w  610(a3),-(a2)
                move.w  #19456,-(a2)
                tst.b   600(a3)
                beq.s   *+2+8
                move.w  602(a3),-(a2)
                move.w  #19200,-(a2)
                tst.b   592(a3)
                beq.s   *+2+8
                move.w  594(a3),-(a2)
                move.w  #18944,-(a2)
                tst.b   584(a3)
                beq.s   *+2+8
                move.w  586(a3),-(a2)
                move.w  #18688,-(a2)
                tst.b   576(a3)
                beq.s   *+2+8
                move.w  578(a3),-(a2)
                move.w  #18432,-(a2)
                tst.b   568(a3)
                beq.s   *+2+8
                move.w  570(a3),-(a2)
                move.w  #18176,-(a2)
                tst.b   560(a3)
                beq.s   *+2+8
                move.w  562(a3),-(a2)
                move.w  #17920,-(a2)
                tst.b   552(a3)
                beq.s   *+2+8
                move.w  554(a3),-(a2)
                move.w  #17664,-(a2)
                tst.b   544(a3)
                beq.s   *+2+8
                move.w  546(a3),-(a2)
                move.w  #17408,-(a2)
                tst.b   536(a3)
                beq.s   *+2+8
                move.w  538(a3),-(a2)
                move.w  #17152,-(a2)
                tst.b   528(a3)
                beq.s   *+2+8
                move.w  530(a3),-(a2)
                move.w  #16896,-(a2)
                tst.b   520(a3)
                beq.s   *+2+8
                move.w  522(a3),-(a2)
                move.w  #16640,-(a2)
                tst.b   512(a3)
                beq.s   *+2+8
                move.w  514(a3),-(a2)
                move.w  #16384,-(a2)
                tst.b   504(a3)
                beq.s   *+2+8
                move.w  506(a3),-(a2)
                move.w  #16128,-(a2)
                tst.b   496(a3)
                beq.s   *+2+8
                move.w  498(a3),-(a2)
                move.w  #15872,-(a2)
                tst.b   488(a3)
                beq.s   *+2+8
                move.w  490(a3),-(a2)
                move.w  #15616,-(a2)
                tst.b   480(a3)
                beq.s   *+2+8
                move.w  482(a3),-(a2)
                move.w  #15360,-(a2)
                tst.b   472(a3)
                beq.s   *+2+8
                move.w  474(a3),-(a2)
                move.w  #15104,-(a2)
                tst.b   464(a3)
                beq.s   *+2+8
                move.w  466(a3),-(a2)
                move.w  #14848,-(a2)
                tst.b   456(a3)
                beq.s   *+2+8
                move.w  458(a3),-(a2)
                move.w  #14592,-(a2)
                tst.b   448(a3)
                beq.s   *+2+8
                move.w  450(a3),-(a2)
                move.w  #14336,-(a2)
                tst.b   440(a3)
                beq.s   *+2+8
                move.w  442(a3),-(a2)
                move.w  #14080,-(a2)
                tst.b   432(a3)
                beq.s   *+2+8
                move.w  434(a3),-(a2)
                move.w  #13824,-(a2)
                tst.b   424(a3)
                beq.s   *+2+8
                move.w  426(a3),-(a2)
                move.w  #13568,-(a2)
                tst.b   416(a3)
                beq.s   *+2+8
                move.w  418(a3),-(a2)
                move.w  #13312,-(a2)
                tst.b   408(a3)
                beq.s   *+2+8
                move.w  410(a3),-(a2)
                move.w  #13056,-(a2)
                tst.b   400(a3)
                beq.s   *+2+8
                move.w  402(a3),-(a2)
                move.w  #12800,-(a2)
                tst.b   392(a3)
                beq.s   *+2+8
                move.w  394(a3),-(a2)
                move.w  #12544,-(a2)
                tst.b   384(a3)
                beq.s   *+2+8
                move.w  386(a3),-(a2)
                move.w  #12288,-(a2)
                tst.b   376(a3)
                beq.s   *+2+8
                move.w  378(a3),-(a2)
                move.w  #12032,-(a2)
                tst.b   368(a3)
                beq.s   *+2+8
                move.w  370(a3),-(a2)
                move.w  #11776,-(a2)
                tst.b   360(a3)
                beq.s   *+2+8
                move.w  362(a3),-(a2)
                move.w  #11520,-(a2)
                tst.b   352(a3)
                beq.s   *+2+8
                move.w  354(a3),-(a2)
                move.w  #11264,-(a2)
                tst.b   344(a3)
                beq.s   *+2+8
                move.w  346(a3),-(a2)
                move.w  #11008,-(a2)
                tst.b   336(a3)
                beq.s   *+2+8
                move.w  338(a3),-(a2)
                move.w  #10752,-(a2)
                tst.b   328(a3)
                beq.s   *+2+8
                move.w  330(a3),-(a2)
                move.w  #10496,-(a2)
                tst.b   320(a3)
                beq.s   *+2+8
                move.w  322(a3),-(a2)
                move.w  #10240,-(a2)
                tst.b   312(a3)
                beq.s   *+2+8
                move.w  314(a3),-(a2)
                move.w  #9984,-(a2)
                tst.b   304(a3)
                beq.s   *+2+8
                move.w  306(a3),-(a2)
                move.w  #9728,-(a2)
                tst.b   296(a3)
                beq.s   *+2+8
                move.w  298(a3),-(a2)
                move.w  #9472,-(a2)
                tst.b   288(a3)
                beq.s   *+2+8
                move.w  290(a3),-(a2)
                move.w  #9216,-(a2)
                tst.b   280(a3)
                beq.s   *+2+8
                move.w  282(a3),-(a2)
                move.w  #8960,-(a2)
                tst.b   272(a3)
                beq.s   *+2+8
                move.w  274(a3),-(a2)
                move.w  #8704,-(a2)
                tst.b   264(a3)
                beq.s   *+2+8
                move.w  266(a3),-(a2)
                move.w  #8448,-(a2)
                tst.b   256(a3)
                beq.s   *+2+8
                move.w  258(a3),-(a2)
                move.w  #8192,-(a2)
                tst.b   248(a3)
                beq.s   *+2+8
                move.w  250(a3),-(a2)
                move.w  #7936,-(a2)
                tst.b   240(a3)
                beq.s   *+2+8
                move.w  242(a3),-(a2)
                move.w  #7680,-(a2)
                tst.b   232(a3)
                beq.s   *+2+8
                move.w  234(a3),-(a2)
                move.w  #7424,-(a2)
                tst.b   224(a3)
                beq.s   *+2+8
                move.w  226(a3),-(a2)
                move.w  #7168,-(a2)
                tst.b   216(a3)
                beq.s   *+2+8
                move.w  218(a3),-(a2)
                move.w  #6912,-(a2)
                tst.b   208(a3)
                beq.s   *+2+8
                move.w  210(a3),-(a2)
                move.w  #6656,-(a2)
                tst.b   200(a3)
                beq.s   *+2+8
                move.w  202(a3),-(a2)
                move.w  #6400,-(a2)
                tst.b   192(a3)
                beq.s   *+2+8
                move.w  194(a3),-(a2)
                move.w  #6144,-(a2)
                tst.b   184(a3)
                beq.s   *+2+8
                move.w  186(a3),-(a2)
                move.w  #5888,-(a2)
                tst.b   176(a3)
                beq.s   *+2+8
                move.w  178(a3),-(a2)
                move.w  #5632,-(a2)
                tst.b   168(a3)
                beq.s   *+2+8
                move.w  170(a3),-(a2)
                move.w  #5376,-(a2)
                tst.b   160(a3)
                beq.s   *+2+8
                move.w  162(a3),-(a2)
                move.w  #5120,-(a2)
                tst.b   152(a3)
                beq.s   *+2+8
                move.w  154(a3),-(a2)
                move.w  #4864,-(a2)
                tst.b   144(a3)
                beq.s   *+2+8
                move.w  146(a3),-(a2)
                move.w  #4608,-(a2)
                tst.b   136(a3)
                beq.s   *+2+8
                move.w  138(a3),-(a2)
                move.w  #4352,-(a2)
                tst.b   128(a3)
                beq.s   *+2+8
                move.w  130(a3),-(a2)
                move.w  #4096,-(a2)
                tst.b   120(a3)
                beq.s   *+2+8
                move.w  122(a3),-(a2)
                move.w  #3840,-(a2)
                tst.b   112(a3)
                beq.s   *+2+8
                move.w  114(a3),-(a2)
                move.w  #3584,-(a2)
                tst.b   104(a3)
                beq.s   *+2+8
                move.w  106(a3),-(a2)
                move.w  #3328,-(a2)
                tst.b   96(a3)
                beq.s   *+2+8
                move.w  98(a3),-(a2)
                move.w  #3072,-(a2)
                tst.b   88(a3)
                beq.s   *+2+8
                move.w  90(a3),-(a2)
                move.w  #2816,-(a2)
                tst.b   80(a3)
                beq.s   *+2+8
                move.w  82(a3),-(a2)
                move.w  #2560,-(a2)
                tst.b   72(a3)
                beq.s   *+2+8
                move.w  74(a3),-(a2)
                move.w  #2304,-(a2)
                tst.b   64(a3)
                beq.s   *+2+8
                move.w  66(a3),-(a2)
                move.w  #2048,-(a2)
                tst.b   56(a3)
                beq.s   *+2+8
                move.w  58(a3),-(a2)
                move.w  #1792,-(a2)
                tst.b   48(a3)
                beq.s   *+2+8
                move.w  50(a3),-(a2)
                move.w  #1536,-(a2)
                tst.b   40(a3)
                beq.s   *+2+8
                move.w  42(a3),-(a2)
                move.w  #1280,-(a2)
                tst.b   32(a3)
                beq.s   *+2+8
                move.w  34(a3),-(a2)
                move.w  #1024,-(a2)
                tst.b   24(a3)
                beq.s   *+2+8
                move.w  26(a3),-(a2)
                move.w  #768,-(a2)
                tst.b   16(a3)
                beq.s   *+2+8
                move.w  18(a3),-(a2)
                move.w  #512,-(a2)
                tst.b   8(a3)
                beq.s   *+2+8
                move.w  10(a3),-(a2)
                move.w  #256,-(a2)
                tst.b   (a3)
                beq.s   *+2+8
                move.w  2(a3),-(a2)
                move.w  #0,-(a2)
                lea     (80+4)*4(sp),a0                 ; the end of the entries
                movea.l a2,a4                           ; a4 = the first entry
                tst.b   d6
                beq.s   @mark_done
                moveq   #1,d0                           ; nothing above the chain head (sprite 1)
                cmpa.l  a0,a4
                beq.s   @mark_set
                move.b  -4(a0),d0                       ; the highest in use
                cmpi.b  #1,d0
                bhs.s   @mark_set
                moveq   #1,d0
@mark_set:
                move.b  #SPRITE_MARK_MAGIC,(SPRITE_MARK).l
                move.b  d0,(SPRITE_MARK+1).l
@mark_done:
                move.l  #$7FFF,d0                       ; four sentinels before the first entry
                move.l  d0,-4(a4)
                move.l  d0,-8(a4)
                move.l  d0,-12(a4)
                move.l  d0,-16(a4)
                movea.l a0,a2                           ; a2 = the end of the entries, as in _Opt2
                move.l  a2,d5
                sub.l   a4,d5
                lsr.w   #2,d5                           ; d5 = number of sprites
                cmpi.w  #1,d5
                ble.w   @link                           ; a2 = end of the entries
                if OPT_SPRITE_SORT_CACHE
                ; The sort's result depends only on the entries collected: when
                ; they are the same as last time, so is the sorted order.
                moveq   #0,d6                           ; 1: save the sorted order after the sort
                cmpi.w  #SSC_MAX,d5
                bhi.s   @sort
                cmpi.b  #ANIM_SLOT_MAGIC,(ANIM_SLOT_GAMEPLAY).l
                bne.s   @sort
                lea     (SSC_BASE).l,a1
                cmpi.l  #SSC_MAGIC,(a1)+
                bne.s   @miss
                cmp.w   (a1)+,d5
                bne.s   @miss
                movea.l a4,a0
                move.w  d5,d0
                subq.w  #1,d0
@cache_cmp:
                cmpm.l  (a0)+,(a1)+
                dbne    d0,@cache_cmp
                bne.s   @miss
                lea     (SSC_OUT).l,a1                  ; the same entries: last time's order
                movea.l a4,a0
                move.w  d5,d0
                subq.w  #1,d0
@cache_out:
                move.l  (a1)+,(a0)+
                dbf     d0,@cache_out
                bra.w   @link
@miss:
                lea     (SSC_BASE).l,a1
                clr.l   (a1)+                           ; not valid until the sorted order is saved
                move.w  d5,(a1)+
                movea.l a4,a0
                move.w  d5,d0
                subq.w  #1,d0
@cache_in:
                move.l  (a0)+,(a1)+
                dbf     d0,@cache_in
                moveq   #1,d6
@sort:
                endc

                ; Shell sort, highest key first
                movea.l #SORT_GAPS,a3
@gap:
                move.w  (a3)+,d4                        ; gap
                cmp.w   d5,d4
                bge.s   @next_gap
                cmpi.w  #4,d4
                ble.s   @small_gap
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
                bra.s   @next_gap
@small_gap:                                             ; gap 4 or 1: the sentinels end the shifts
                cmpi.w  #1,d4
                beq.s   @gap1
                lea     4*4(a4),a0                      ; gap 4
@insert4:
                move.l  (a0),d1
                movea.l a0,a1
@shift4:
                cmp.w   -16+2(a1),d1
                ble.s   @place4
                move.l  -16(a1),(a1)
                lea     -16(a1),a1
                bra.s   @shift4
@place4:
                move.l  d1,(a1)
                addq.l  #4,a0
                cmpa.l  a2,a0
                bcs.s   @insert4
                bra.s   @next_gap
@gap1:
                lea     4(a4),a0
@insert1:
                move.l  (a0),d1
                movea.l a0,a1
@shift1:
                cmp.w   -4+2(a1),d1
                ble.s   @place1
                move.l  -(a1),4(a1)
                bra.s   @shift1
@place1:
                move.l  d1,(a1)
                addq.l  #4,a0
                cmpa.l  a2,a0
                bcs.s   @insert1
@next_gap:
                cmpi.w  #1,d4
                bgt.w   @gap
                if OPT_SPRITE_SORT_CACHE
                tst.b   d6
                beq.s   @cache_saved
                lea     (SSC_OUT).l,a1
                movea.l a4,a0
                move.w  d5,d0
                subq.w  #1,d0
@cache_save:
                move.l  (a0)+,(a1)+
                dbf     d0,@cache_save
                move.l  #SSC_MAGIC,(SSC_BASE).l
@cache_saved:
                endc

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
                lea     (80+4)*4(sp),sp
                movem.l (sp)+,d1-d6/a2-a4
                rts
                endc

                if OPT_COLLISION_SEGMENT
; ---------------------------------------------------------------------------
; ResolveCollisionWithLineSegment (OPT_COLLISION_SEGMENT), entered by a jmp
; at its start. The same arithmetic in registers: the 16x16 products as
; muls.w (as Math_Multiply_s16 does), Math_FixedMul32x16 and
; Math_CalculateVectorLength as register copies of their code below, and the
; same Math_Multiply_u32 and Math_Divide calls (they take registers). The
; original passed every argument on the stack and copied the segment into
; its frame. Same return value (d0 = 0 no hit, 1 hit along the segment, 2 hit
; at an end), the same distance at (a4) and the same end point writes.
; args: segment (x1, y1, x2, y2 words), player data, distance (word) out
; ---------------------------------------------------------------------------

ResolveCollisionWithLineSegment_Opt:
                movem.l d2-d7/a2-a5,-(sp)
                movea.l 4+40(sp),a2                     ; segment
                movea.l 8+40(sp),a3                     ; player data
                movea.l 12+40(sp),a4                    ; distance out
                move.w  (a2),d5
                sub.w   4(a2),d5                        ; d5 = x1 - x2
                move.w  6(a2),d4
                sub.w   2(a2),d4                        ; d4 = y2 - y1
                ; moving towards the segment's front?
                move.w  d5,d0
                move.l  $22(a3),d1                      ; y velocity
                bsr.w   @fixmul
                move.l  d0,d6
                move.w  d4,d0
                move.l  $1E(a3),d1                      ; x velocity
                bsr.w   @fixmul
                add.l   d6,d0
                ble.w   @miss
                ; distance from the segment's line, at most 12
                move.w  d5,d0
                move.w  d4,d1
                bsr.w   @vlen
                move.w  d0,d7                           ; d7 = segment length
                move.w  (a2),d0
                muls.w  6(a2),d0                        ; x1 * y2
                move.w  2(a2),d1
                muls.w  4(a2),d1                        ; y1 * x2
                sub.l   d0,d1
                movea.l d1,a5                           ; a5 = y1 * x2 - x1 * y2
                move.w  $28(a3),d0
                muls.w  d5,d0
                move.w  $26(a3),d2
                muls.w  d4,d2
                add.l   d2,d0
                add.l   d1,d0
                moveq   #0,d1
                move.w  d7,d1
                jsr     Math_Divide
                tst.l   d0
                bpl.s   @dist_abs
                neg.l   d0
@dist_abs:
                cmpi.w  #$C,d0
                bgt.w   @miss
                ; the segment's ends relative to the player
                move.w  $26(a3),d0
                move.w  $28(a3),d1
                move.w  (a2),d2
                sub.w   d0,d2                           ; d2 = X1
                move.w  2(a2),d3
                sub.w   d1,d3                           ; d3 = Y1
                move.w  4(a2),d4
                sub.w   d0,d4                           ; d4 = X2
                move.w  6(a2),d5
                sub.w   d1,d5                           ; d5 = Y2
                move.w  d2,d0
                sub.w   d4,d0
                muls.w  d0,d0
                move.w  d5,d1
                sub.w   d3,d1
                muls.w  d1,d1
                add.l   d1,d0
                move.l  d0,d6                           ; d6 = length squared
                move.w  d4,d0
                muls.w  d3,d0                           ; X2 * Y1
                move.w  d2,d1
                muls.w  d5,d1                           ; X1 * Y2
                sub.l   d1,d0
                movea.l d0,a0                           ; a0 = X2 * Y1 - X1 * Y2
                ; the player's projection onto the line
                move.w  d3,d0
                ext.l   d0
                move.w  d5,d1
                ext.l   d1
                sub.l   d1,d0
                move.l  a0,d1
                jsr     Math_Multiply_u32
                move.l  d6,d1
                jsr     Math_Divide
                movea.w d0,a1                           ; a1 = projection x
                move.w  d4,d0
                ext.l   d0
                move.w  d2,d1
                ext.l   d1
                sub.l   d1,d0
                move.l  a0,d1
                jsr     Math_Multiply_u32
                move.l  d6,d1
                jsr     Math_Divide
                move.w  d0,d1                           ; d1 = projection y
                move.w  a1,d0                           ; d0 = projection x
                ; inside the segment's box?
                move.w  d2,d6
                cmp.w   d4,d6
                blt.s   @x_min
                move.w  d4,d6
@x_min:
                cmp.w   d0,d6
                bgt.s   @ends
                move.w  d2,d6
                cmp.w   d4,d6
                bgt.s   @x_max
                move.w  d4,d6
@x_max:
                cmp.w   d0,d6
                blt.s   @ends
                move.w  d3,d6
                cmp.w   d5,d6
                blt.s   @y_min
                move.w  d5,d6
@y_min:
                cmp.w   d1,d6
                bgt.s   @ends
                move.w  d3,d6
                cmp.w   d5,d6
                bgt.s   @y_max
                move.w  d5,d6
@y_max:
                cmp.w   d1,d6
                blt.s   @ends
                ; hit along the segment: distance from the line, at the rounded position
                move.l  $E(a3),d0
                addi.l  #$8000,d0
                swap    d0                              ; x, rounded
                move.l  $12(a3),d1
                addi.l  #$8000,d1
                swap    d1                              ; y, rounded
                move.w  (a2),d5
                sub.w   4(a2),d5
                move.w  6(a2),d4
                sub.w   2(a2),d4
                muls.w  d5,d1
                muls.w  d4,d0
                add.l   d1,d0
                add.l   a5,d0
                moveq   #0,d1
                move.w  d7,d1
                jsr     Math_Divide
                tst.l   d0
                bpl.s   @hit_abs
                neg.l   d0
@hit_abs:
                move.w  d0,(a4)
                moveq   #1,d0
                bra.s   @return
@ends:
                ; outside the box: the nearer end, if within 12 pixels ($90 = 12 squared)
                move.w  d3,d0
                muls.w  d0,d0
                move.w  d2,d1
                muls.w  d1,d1
                add.l   d1,d0
                move.l  d0,d6                           ; X1^2 + Y1^2
                move.w  d5,d0
                muls.w  d0,d0
                move.w  d4,d1
                muls.w  d1,d1
                add.l   d0,d1                           ; X2^2 + Y2^2
                cmpi.l  #$90,d6
                ble.s   @end_near
                cmpi.l  #$90,d1
                bgt.s   @miss
@end_near:
                cmp.l   d1,d6
                bge.s   @end2
                move.w  (a2),d3
                move.w  2(a2),d2
                bra.s   @end_have
@end2:
                move.w  4(a2),d3
                move.w  6(a2),d2
@end_have:
                move.l  $E(a3),d0
                addi.l  #$8000,d0
                swap    d0
                sub.w   d3,d0
                move.l  $12(a3),d1
                addi.l  #$8000,d1
                swap    d1
                sub.w   d2,d1
                bsr.s   @vlen
                move.w  d0,(a4)
                move.w  d3,($FF0368).l
                move.w  d2,($FF036A).l
                move.l  ($FF0368).l,($FF58C8).l
                moveq   #2,d0
                bra.s   @return
@miss:
                moveq   #0,d0
@return:
                movem.l (sp)+,d2-d7/a2-a5
                rts

; Math_CalculateVectorLength with d0.w, d1.w in, d0.w out; keeps d2
@vlen:
                tst.w   d0
                bpl.s   @vlen_x
                neg.w   d0
@vlen_x:
                tst.w   d1
                bpl.s   @vlen_y
                neg.w   d1
@vlen_y:
                cmp.w   d1,d0
                bge.s   @vlen_sorted
                exg     d0,d1
@vlen_sorted:
                tst.w   d1
                beq.s   @vlen_done
                move.w  d2,-(sp)
                move.w  d0,d2
                mulu.w  d1,d1
                divu.w  d0,d1
                lsr.w   #1,d1
                add.w   d1,d0
                bmi.s   @vlen_max
                mulu.w  d1,d1
                divu.w  d2,d1
                move.w  d1,d2
                add.w   d1,d1
                add.w   d2,d1
                lsr.w   #3,d1
                sub.w   d1,d0
                move.w  (sp)+,d2
@vlen_done:
                rts
@vlen_max:
                move.w  #$7FFF,d0
                move.w  (sp)+,d2
                rts

; Math_FixedMul32x16 with d0.w (the 16-bit factor) and d1.l in, d0.l out;
; uses d2, a0, a1 as the original does (it saved d2)
@fixmul:
                movea.w d0,a0
                ext.l   d0
                bpl.s   @fixmul_w
                neg.l   d0
@fixmul_w:
                movea.l d1,a1
                tst.l   d1
                bpl.s   @fixmul_l
                neg.l   d1
@fixmul_l:
                move.l  d1,d2
                mulu.w  d0,d1
                asl.l   #2,d1
                clr.w   d1
                swap    d1
                swap    d2
                mulu.w  d2,d0
                asl.l   #2,d0
                add.l   d1,d0
                move.w  a0,d1
                move.l  a1,d2
                swap    d2
                eor.w   d1,d2
                bpl.s   @fixmul_done
                neg.l   d0
@fixmul_done:
                rts
                endc

                if OPT_COLLISION_TEST
; ---------------------------------------------------------------------------
; PlayerCollisionTest from after its movem up to loc_DBE7C
; (OPT_COLLISION_TEST), jumped to with the original's frame. The ball is
; stepped back and forth along the wall's normal, halving the step whenever
; the test result changes, as before. Here the two steps (var_6, var_A) are
; kept in d4 and d3 instead of the frame, Math_abs and
; Player_UpdateSignedPosValues are worked out inline, and the steps are
; stored back in the frame at the end. Registers at PlayerCollisionTest_Tail
; as the original leaves them for the code there: a2 player, d5 mode, d6 the
; reflected angle (d2-d4 and d0 are written there before they are read).
; ---------------------------------------------------------------------------

PlayerCollisionTest_Opt:
                move.l  $10(a6),d5                      ; mode: 1 segment, 2 segment end, 3 radial
                movea.l 8(a6),a2                        ; player
                movea.l $C(a6),a3                       ; segment
                lea     -$A(a6),a5
                move.l  a3,8(a2)
                moveq   #2,d0
                cmp.l   d0,d5
                beq.s   @end_point
                moveq   #3,d0
                cmp.l   d0,d5
                beq.s   @radial
                move.w  6(a3),d4                        ; mode 1 (or any other)
                sub.w   2(a3),d4
                move.w  4(a3),d3
                sub.w   (a3),d3
                movea.l #ResolveCollisionWithLineSegment,a4
                bra.s   @have_normal
@end_point:
                move.w  ($FF58C8).l,d4
                sub.w   $26(a2),d4
                move.w  $28(a2),d3
                sub.w   ($FF58CA).l,d3
                movea.l #ResolveCollisionWithLineSegment,a4
                bra.s   @have_normal
@radial:
                move.w  (a3),d4
                sub.w   $26(a2),d4
                move.w  $28(a2),d3
                sub.w   2(a3),d3
                movea.l #Collision_RadialTest,a4
@have_normal:
                move.w  d3,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  d4,d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Collision_ReflectVector_question
                addq.l  #8,sp
                move.w  d0,d6
                moveq   #1,d2                           ; the last test result (byte)
                neg.w   d4
                swap    d4
                clr.w   d4                              ; d4 = var_6: -dy << 16
                swap    d3
                clr.w   d3                              ; d3 = var_A: dx << 16
                ; halve both until neither is over 2 pixels
@shrink:
                move.l  d4,d0
                bpl.s   @shrink_x
                neg.l   d0
@shrink_x:
                cmpi.l  #$20000,d0
                bhi.s   @halve
                move.l  d3,d0
                bpl.s   @shrink_y
                neg.l   d0
@shrink_y:
                cmpi.l  #$20000,d0
                bls.s   @loop
@halve:
                tst.l   d4
                bpl.s   @halve_x
                addq.l  #1,d4
@halve_x:
                asr.l   #1,d4
                tst.l   d3
                bpl.s   @halve_y
                addq.l  #1,d3
@halve_y:
                asr.l   #1,d3
                bra.s   @shrink
                ; step until the result stays clear with a step of at most 1 pixel
@loop:
                tst.b   d2
                bne.s   @nonzero
                move.l  d3,d0
                bpl.s   @sum_y
                neg.l   d0
@sum_y:
                move.l  d4,d1
                bpl.s   @sum_x
                neg.l   d1
@sum_x:
                add.l   d1,d0
                cmpi.l  #$10000,d0
                bls.s   @done
@nonzero:
                move.l  d4,d0
                or.l    d3,d0
                beq.s   @done
                add.l   d4,$16(a2)
                add.l   d3,$1A(a2)
                move.l  $16(a2),d0                      ; Player_UpdateSignedPosValues
                addi.l  #$8000,d0
                swap    d0
                move.w  d0,$26(a2)
                move.l  $1A(a2),d0
                addi.l  #$8000,d0
                swap    d0
                move.w  d0,$28(a2)
                pea     -2(a6)
                move.l  a2,-(sp)
                move.l  a3,-(sp)
                jsr     (a4)
                lea     $C(sp),sp
                tst.l   d0
                sne     d0
                neg.b   d0                              ; 1 on a hit, else 0
                cmp.b   d2,d0
                beq.s   @loop
                move.b  d0,d2                           ; the result changed: reverse and halve
                neg.l   d4
                bpl.s   @rev_x
                addq.l  #1,d4
@rev_x:
                asr.l   #1,d4
                neg.l   d3
                bpl.s   @rev_y
                addq.l  #1,d3
@rev_y:
                asr.l   #1,d3
                bra.s   @loop
@done:
                move.l  d4,-6(a6)                       ; var_6 and var_A, as the original leaves them
                move.l  d3,(a5)
                jmp     PlayerCollisionTest_Tail
                endc

                if OPT_GSU_ONE_PIECE
; ---------------------------------------------------------------------------
; GameSprite_Update fast path for a one-piece frame (OPT_GSU_ONE_PIECE),
; jumped to from GameSprite_Update_Opt@fast with a0 = GameSprite, a1 = frame
; asset, d0 = frame (0-$3FFF), the header in the argument at $A(sp). Most
; moving particles and projectiles are one piece. The piece count is found
; with the scratch registers only: frames of more than one piece go on to the
; fast path just after its own lookup (GameSprite_Update_Opt_HaveFrame). For
; one piece, the same work as the fast path's piece loop, with five
; registers saved instead of eleven and no locals. The cases that call out (a
; piece coming on screen with no VDP sprite, or going off screen with one) go
; back to the fast path from its start, before anything has been written.
; ---------------------------------------------------------------------------

GameSprite_UpdateOnePiece_Opt:
                ; piece list, as the fast path finds it
                move.w  d0,d1
                ext.l   d1
                btst    #1,3(a1)
                beq.s   @word_table
                add.l   d1,d1
                add.l   d1,d1
                move.l  4(a1,d1.l),d1
                bra.s   @have_offset
@word_table:
                add.l   d1,d1
                move.w  4(a1,d1.l),d1
                andi.l  #$FFFF,d1
@have_offset:
                lea     (a1,d1.l),a1                    ; frame: piece count, tile count, pieces
                cmpi.w  #1,(a1)
                beq.s   @one
                movem.l d2-d7/a2-a6,-(sp)               ; more than one: the fast path, after its lookup
                lea     -GSF_LOCALS(sp),sp
                movea.l a0,a4
                move.w  4+GSF_LOCALS+4*11+6(sp),d1      ; header
                move.w  d1,GSF_header(sp)
                movea.l a1,a3
                jmp     GameSprite_Update_Opt_HaveFrame
@one:
                movem.l d2-d4/a2-a3,-(sp)
                lea     4(a1),a2                        ; the piece: x.w, y.w, h.b, half w.b
                ; screen rectangle
                move.b  5(a2),d1
                ext.w   d1
                add.w   d1,d1                           ; d1 = width (px)
                move.w  d1,d4
                addq.w  #7,d4
                asr.w   #3,d4                           ; d4 = width in tiles
                move.w  (a2),d3                         ; x offset
                tst.b   20+$A(sp)                       ; header bit 15: h flip
                bpl.s   @no_flip
                neg.w   d3
                move.w  d4,d2
                lsl.w   #3,d2
                sub.w   d2,d3
@no_flip:
                add.w   (a0),d3                         ; d3 = screen x
                move.w  2(a2),d2
                add.w   2(a0),d2                        ; d2 = screen y
                moveq   #0,d0
                move.b  $E(a0),d0                       ; its VDP sprite
                cmpi.w  #$13F,d3
                bgt.w   @off_screen
                add.w   d3,d1                           ; right edge
                bmi.w   @off_screen
                cmpi.w  #$DF,d2
                bgt.w   @off_screen
                move.b  4(a2),d1
                ext.w   d1                              ; height (px)
                move.w  d1,a3
                add.w   d2,d1                           ; bottom edge
                cmpi.w  #$18,d1
                ble.w   @off_screen
                cmpi.b  #$FF,d0
                beq.w   @general                        ; needs a VDP sprite
                ; sprite size: width and height in tiles
                move.w  a3,d1
                addq.w  #7,d1
                asr.w   #3,d1
                lsl.b   #2,d4
                add.b   d1,d4
                subq.b  #5,d4                           ; d4 = size byte
                ; on screen with a VDP sprite: d6 of the fast path
                move.w  6(a0),d1
                ror.w   #3,d1
                andi.w  #$E000,d1
                move.w  20+$A(sp),a3                    ; header
                move.w  a3,d0
                andi.w  #$8000,d0
                lsr.w   #4,d0
                add.w   d0,d1
                move.w  a3,d0
                andi.w  #$4000,d0
                lsr.w   #2,d0
                add.w   d0,d1
                moveq   #0,d0
                move.b  $22(a0),d0
                lsl.w   #4,d0
                movea.l #s_vdp_sprite_pool,a1
                add.w   4(a1,d0.w),d1                   ; d1 = tile and attributes
                ; the sprite table write queue
                tst.w   (s_alternating_sprite_buffer_index_question).l
                beq.s   @buffer_a
                movea.l #s_sprite_buffer_B_unknown,a3
                movea.l #s_sprite_buffer_B_size,a1
                bra.s   @queue
@buffer_a:
                movea.l #s_sprite_buffer_A_unknown,a3
                movea.l #s_sprite_buffer_A_size,a1
@queue:
                move.w  (a1),d0
                addq.w  #1,(a1)
                add.w   d0,d0
                adda.w  d0,a3                           ; + count * 2
                add.w   d0,d0
                adda.w  d0,a3                           ; + count * 4
                lsl.w   #2,d0
                adda.w  d0,a3                           ; + count * 16 (SPRITE_CMD_SIZE = 22)
                moveq   #0,d0
                move.b  $E(a0),d0
                lsl.w   #3,d0
                lea     (s_loaded_vdp_sprites|$FF000000).w,a1
                adda.w  d0,a1
                move.l  #1,(a3)                         ; queued sprite table write (type 1)
                lea     $C(a3),a3
                addi.w  #-$800,d0
                move.w  d0,(a3)+                        ; $C: VRAM address of the entry
                move.b  d4,4(a1)
                addi.w  #$80,d2
                move.w  d2,(a3)+                        ; $E: y
                move.w  4(a1),(a3)+                     ; $10: size and link
                move.w  d1,(a3)+                        ; $12: tile and attributes
                addi.w  #$80,d3
                move.w  d3,(a3)+                        ; $14: x
                move.w  4(a0),2(a1)
                bra.s   @done
@off_screen:
                cmpi.b  #$FF,d0
                bne.s   @general                        ; its VDP sprite has to be freed
@done:
                move.w  20+$A(sp),8(a0)                 ; frame drawn
                movem.l (sp)+,d2-d4/a2-a3
                rts
@general:                                               ; the fast path, from its start
                movem.l (sp)+,d2-d4/a2-a3
                movea.l $A(a0),a1                       ; the frame asset and the frame, as @fast has them
                move.w  $A(sp),d0
                andi.w  #$3FFF,d0
                movem.l d2-d7/a2-a6,-(sp)
                lea     -GSF_LOCALS(sp),sp
                jmp     GameSprite_Update_Opt_FastBody
                endc
