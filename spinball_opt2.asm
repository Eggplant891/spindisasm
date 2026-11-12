; ---------------------------------------------------------------------------
; spinball_modified optimisations added after the sprite DMA export, included
; at the very end of the ROM (after src/sprite_data/vdp_format/). New routines
; go here, after the ones already here, so that nothing earlier in the ROM
; moves: save states made in an earlier build then keep working, since the
; code addresses they hold (return addresses, the PC) stay valid.
; Each section is under its flag, as in spinball_opt.asm.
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
; spinball_opt.asm with the same registers and stack. As before, with the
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
                jsr     AnimObj_UpdateTemporaries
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
                jsr     AnimObj_UpdateGameSprite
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
                jsr     GameSprite_RefreshVDPSpriteData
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
