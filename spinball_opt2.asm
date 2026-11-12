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
