; ===========================================================================
; Performance optimisations for spinball_modified.asm
;
; Replacement routines placed in the extended ROM area. The original code
; jumps here from patched call sites in spinball_modified.asm.
; ===========================================================================


SPRITE_CMD_SIZE         = $16                   ; size of a queued sprite table write (used by several sections)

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
                if OPT_ACTIVATION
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
                ; Now AnimObj_UpdateActivationStates_Pass2 (src/opt/opt_end.asm); this
                ; copy is no longer reached and is kept so nothing after it moves.
                jmp     AnimObj_UpdateActivationStates_Pass2 ; replaces move.w d5,d7 / subq.w #1,d7 / move.l sp,d5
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
                endc

                if OPT_GAMESPRITE_UPDATE
; ---------------------------------------------------------------------------

; GameSprite_Update's frame variables
GSU_piece_ptr           = -4            ; var_4:  current piece record (x.w, y.w, h.b, w.b)
GSU_num_pieces          = -6            ; var_6
GSU_piece_y             = -8            ; var_8
GSU_buffer_size_ptr     = -$C           ; var_C/var_A: unused temporaries in the original loop
GSU_attributes          = -$E           ; var_E:  palette and flip bits
GSU_tile_index          = -$10          ; var_10
GSU_header              = $E            ; arg_6:  frame header, bit 15 = horizontal flip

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
                if OPT_GSU_SLOT_CLEAR
                ; Most are free ($FF) already: test them a long at a time ($E(a4) is
                ; even) and look at single slots only in a long with one in use.
                ; The slots are still freed in order. d2-d4/a2 survive the calls.
                moveq   #20,d3
                sub.w   d2,d3                           ; slots left
                ble.s   @keep
                lea     $E(a4,d2.w),a2
                btst    #0,d2
                beq.s   @aligned
                bsr.s   @slot                           ; an odd first slot on its own
                subq.w  #1,d3
@aligned:
                move.w  d3,d4
                lsr.w   #2,d3                           ; longs
                bra.s   @long_test
@long:
                cmpi.l  #-1,(a2)+
                beq.s   @long_test
                subq.l  #4,a2
                bsr.s   @slot
                bsr.s   @slot
                bsr.s   @slot
                bsr.s   @slot
@long_test:
                dbf     d3,@long
                btst    #1,d4                           ; a word left
                beq.s   @keep
                cmpi.w  #-1,(a2)+
                beq.s   @keep
                subq.l  #2,a2
                bsr.s   @slot
                bsr.s   @slot
                bra.s   @keep
@slot:
                cmpi.b  #$FF,(a2)+
                beq.s   @slot_free
                moveq   #0,d0
                move.b  -1(a2),d0
                move.l  d0,-(sp)
                jsr     VDPSpriteArray_InitialiseEntry
                addq.l  #4,sp
                move.b  #$FF,-1(a2)
@slot_free:
                rts
                else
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
                endc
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
                movea.l d1,a1
                move.w  $A(sp),d0
                cmpi.w  #$3FFF,d0                       ; refresh request
                if OPT_GSU_HIDE_EXIT
                beq.s   @hide
                else
                beq.s   @original
                endc
                andi.w  #$3FFF,d0
                cmpi.b  #$FF,$22(a0)                    ; no slot in the frame pool
                beq.s   @original
                move.w  8(a0),d1
                andi.w  #$3FFF,d1
                cmp.w   d1,d0                           ; different frame from last time
                bne.s   @original
                cmp.w   (a1),d0                         ; frame out of range: original returns
                bge.s   @original
                tst.b   ($FF74E6).l                     ; culling disabled: original
                beq.s   @fast
@original:
                link    a6,#-$18
                movem.l d2-d7/a2-a5,-(sp)
                if OPT_GAMESPRITE_PROLOGUE
                jmp     GameSprite_Update_Prologue_Opt ; the same set-up in registers (src/opt/opt_end.asm)
                else
                jmp     GameSprite_Update_Body
                endc
@return:
                rts
                if OPT_GSU_HIDE_EXIT
; A hide request ($3FFF) for a sprite with no frame pool node and no VDP
; sprites: the original's refresh and slot loop find nothing to free, and it
; only stores the header. Hidden objects ask again every update.
@hide:
                cmpi.b  #$FF,$22(a0)                    ; a frame pool node to free
                bne.s   @original
                moveq   #-1,d1
                cmp.l   $E(a0),d1                       ; the 20 VDP sprite slots, $E-$21
                bne.s   @original
                cmp.l   $12(a0),d1
                bne.s   @original
                cmp.l   $16(a0),d1
                bne.s   @original
                cmp.l   $1A(a0),d1
                bne.s   @original
                cmp.l   $1E(a0),d1
                bne.s   @original
                move.w  d0,8(a0)
                rts
                endc

@fast:
                if OPT_GSU_ONE_PIECE
                jmp     GameSprite_UpdateOnePiece_Opt   ; one piece, no slot change (src/opt/opt_end.asm)
                dc.w    $FFFF                           ; (the same size as the two lines it replaces)
                else
                movem.l d2-d7/a2-a6,-(sp)
                lea     -GSF_LOCALS(sp),sp
                endc
GameSprite_Update_Opt_FastBody:
                movea.l a0,a4                           ; a4 = GameSprite
                ; d0 = frame, a1 = frame asset
                move.w  4+GSF_LOCALS+4*11+6(sp),d1      ; header
                move.w  d1,GSF_header(sp)
                ; piece list offset: long table if asset flag bit 1, else word table
                ext.l   d0                              ; the frame is 0-$3FFF here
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
GameSprite_Update_Opt_HaveFrame:                        ; (OPT_GSU_ONE_PIECE comes in here)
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
                add.w   d1,d1
                adda.w  d1,a5                           ; + count * 2
                add.w   d1,d1
                adda.w  d1,a5                           ; + count * 4
                lsl.w   #2,d1
                adda.w  d1,a5                           ; + count * 16 (SPRITE_CMD_SIZE = 22)
                lea     $E(a4),a2                       ; a2 = this piece's VDP sprite slot
                movea.w (a4),a0                         ; a0 = sprite screen x (reloaded after calls)
                swap    d5
                move.w  GSF_header(sp),d5               ; high word of d5 = header: bit 31 = h flip
                swap    d5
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
                tst.l   d5                              ; header bit 15: h flip
                bpl.s   @no_flip
                neg.w   d3
                move.w  d4,d2
                lsl.w   #3,d2
                sub.w   d2,d3
@no_flip:
                add.w   a0,d3                           ; d3 = screen x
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
                movea.w (a4),a0                         ; the call may change a0
                move.w  (a6),d1                         ; it may queue writes: find the end again
                movea.l GSF_queue_base(sp),a5
                add.w   d1,d1
                adda.w  d1,a5                           ; + count * 2
                add.w   d1,d1
                adda.w  d1,a5                           ; + count * 4
                lsl.w   #2,d1
                adda.w  d1,a5                           ; + count * 16 (SPRITE_CMD_SIZE = 22)
                move.b  d0,(a2)
                cmpi.b  #$FF,d0
                beq.w   @done                           ; out of VDP sprites
                andi.w  #$FF,d0
@have_slot:
                lsl.w   #3,d0
                lea     (s_loaded_vdp_sprites|$FF000000).w,a1  ; short absolute ($FFA8F4)
                adda.w  d0,a1
                addq.w  #1,(a6)
                moveq   #1,d1
                move.l  d1,(a5)                         ; queued sprite table write (type 1)
                lea     $C(a5),a5
                addi.w  #-$800,d0
                move.w  d0,(a5)+                        ; $C: VRAM address of the entry
                move.b  d4,d0
                lsl.b   #2,d0
                add.b   d7,d0
                subq.b  #5,d0
                move.b  d0,4(a1)                        ; sprite size
                addi.w  #$80,d2
                move.w  d2,(a5)+                        ; $E: y
                move.w  4(a1),(a5)+                     ; $10: size and link
                move.w  d6,(a5)+                        ; $12: tile and attributes
                addi.w  #$80,d3
                move.w  d3,(a5)+                        ; $14: x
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
                movea.w (a4),a0                         ; the call may change a0
                move.w  (a6),d1                         ; find the end of the queue again
                movea.l GSF_queue_base(sp),a5
                add.w   d1,d1
                adda.w  d1,a5                           ; + count * 2
                add.w   d1,d1
                adda.w  d1,a5                           ; + count * 4
                lsl.w   #2,d1
                adda.w  d1,a5                           ; + count * 16 (SPRITE_CMD_SIZE = 22)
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
                endc

                if OPT_SPRITE_SORT
; ---------------------------------------------------------------------------

SORT_GAPS               = $DF4          ; word gaps used by the original sort

VDPPalette_UpdateAnimations_2_Opt:
                ; Now VDPPalette_UpdateAnimations_2_Opt2 (src/opt/opt_end.asm); the rest
                ; of this copy is no longer reached and is kept so nothing after it moves.
                if OPT_SPRITE_MARK
                jmp     VDPPalette_UpdateAnimations_2_Opt3 ; collects up to the sprite high-water mark (src/opt/opt_end.asm)
                else
                jmp     VDPPalette_UpdateAnimations_2_Opt2 ; replaces movem.l d1-d6/a2-a4,-(sp) / lea -80*4(sp),sp
                endc
                dc.w    $FFFF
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
                endc

                if OPT_SPRITE_LINKS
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
                endc

                if OPT_OSD_RENDER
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
                endc

                if OPT_FLIPPERS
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
                endc

                if OPT_SHOWDOWN_COLLISION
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
; RunUpdate_Rings replacement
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
                endc

                if OPT_RINGS
; ---------------------------------------------------------------------------

RUR_SIZE_PTR            = -4            ; long: s_sprite_buffer_A/B_size
RUR_QUEUE_BASE          = -8            ; long: s_sprite_buffer_A/B_unknown

RunUpdate_Rings_Opt:
                if OPT_RING_INDEX
                jmp     RunUpdate_Rings_Opt3    ; the same, with the ring band index (src/opt/opt_end.asm)
                dc.w    $FFFF
                elseif OPT_RING_WRITES
                jmp     RunUpdate_Rings_Opt2    ; replaces link a6,#-8 / movem.l d2-d7/a2-a5,-(sp) (src/opt/opt_end.asm)
                dc.w    $FFFF
                else
                link    a6,#-8
                movem.l d2-d7/a2-a5,-(sp)
                endc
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
                endc

                if OPT_PALETTE_UPLOAD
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
                endc

                if OPT_SPRITE_QUEUE
; ---------------------------------------------------------------------------

VDP_SpriteQueue_Opt:
                move.w  #$8F02,($C00004).l
                moveq   #$16,d2                         ; as the original leaves it
                if OPT_SPRITE_DMA
                suba.l  a4,a4                           ; no DMA started yet (a4 is free until loc_FECCA)
                endc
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
                if OPT_SPRITE_DMA
                subq.l  #1,d0
                beq.w   @dma
                endc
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
                if OPT_SPRITE_DMA
                bra.w   @done
                else
                bra.s   @done
                endc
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

                if OPT_SPRITE_DMA
; Type 3 (OPT_SPRITE_DMA): a sprite piece already in VDP tile order.
; 4(a2) = source, 8(a2) = length in words, $12(a2) = VRAM tile.
; A DMA source must not cross a 128KB boundary, so a block that does is
; sent in two parts. The first DMA of the VBlank tells the GEMS driver to
; stop reading samples from the ROM (GEMS_DmaStart); @done lets it resume.
@dma:
                move.l  a4,d0
                bne.s   @dma_ready
                jsr     GEMS_DmaStart
                movea.w #1,a4
@dma_ready:
                movem.l d2/d5,-(sp)
                move.l  4(a2),d1                        ; source
                moveq   #0,d3
                move.w  8(a2),d3                        ; length in words
                move.w  $12(a2),d5
                lsl.w   #5,d5                           ; VRAM address
                move.l  d1,d2
                andi.l  #$1FFFF,d2
                subi.l  #$20000,d2
                neg.l   d2
                lsr.l   #1,d2                           ; words before the next 128KB boundary
                cmp.l   d3,d2
                bhs.s   @dma_last
                sub.l   d2,d3                           ; words after it
                bsr.w   SpriteDMA_Send
                add.l   d2,d1
                add.l   d2,d1
                add.w   d2,d5
                add.w   d2,d5
@dma_last:
                move.l  d3,d2
                bsr.w   SpriteDMA_Send
                movem.l (sp)+,d2/d5
                bra.w   @next
                endc

@done:
                if OPT_SPRITE_DMA
                move.l  a4,d0
                beq.s   @no_dma
                jsr     GEMS_DmaEnd
@no_dma:
                endc
                jmp     loc_FECCA

                if OPT_SPRITE_DMA
; ---------------------------------------------------------------------------
; One DMA from 68k memory to VRAM. In: d1 = source address, d2.w = length
; in words, d5.w = VRAM address, a0 = VDP control port. Auto-increment is
; already 2. The CPU is held until the transfer ends. The last command word
; is written from RAM (the stack), as the hardware needs for a DMA trigger.
; Uses d0; a1 is left pointing at the data port.
; ---------------------------------------------------------------------------

SpriteDMA_Send:
                move.w  #$9300,d0
                move.b  d2,d0
                move.w  d0,(a0)                         ; length, low byte
                move.w  d2,d0
                lsr.w   #8,d0
                ori.w   #$9400,d0
                move.w  d0,(a0)                         ; length, high byte
                move.l  d1,d0
                lsr.l   #1,d0
                movea.l d0,a1                           ; source / 2
                andi.w  #$FF,d0
                ori.w   #$9500,d0
                move.w  d0,(a0)
                move.l  a1,d0
                lsr.w   #8,d0
                ori.w   #$9600,d0
                move.w  d0,(a0)
                move.l  a1,d0
                swap    d0
                andi.w  #$7F,d0
                ori.w   #$9700,d0                       ; bit 7 clear: from 68k memory
                move.w  d0,(a0)
                moveq   #0,d0
                move.w  d5,d0
                lsl.l   #2,d0
                lsr.w   #2,d0
                ori.w   #$4000,d0
                swap    d0
                ori.w   #$80,d0                         ; VRAM write, DMA
                move.w  d0,-(sp)
                swap    d0
                move.w  d0,(a0)
                move.w  (sp)+,(a0)                      ; starts the DMA
                lea     ($C00000).l,a1
                rts

; ---------------------------------------------------------------------------
; GameSprite_Update: queue a sprite piece's tile upload (from loc_D7F50).
; If the piece is in the export (src/sprite_data/vdp_format/vdp_sprites.asm), queue a
; type 3 entry that sends its converted block by DMA; otherwise queue the
; original type 0 entry that VDP_SendSpriteData copies.
; In: a3 = queue entry, a5 = pixel data, a2 = piece record (height and
; width at 4(a2)), d3 = VRAM tile. d0 is free; everything else is kept.
; The lookup matches (pixel data address, height and width). The page
; index gives the entries whose address is in the same 256-byte page, so
; only those (usually one or two) are compared.
; ---------------------------------------------------------------------------

SpriteDMA_QueueTiles:
                move.w  d3,$12(a3)
                movem.l d1-d2/d4/a1,-(sp)
                move.l  a5,d0
                lsr.l   #8,d0                           ; page
                cmpi.l  #VDPSprites_NumPages,d0
                bhs.s   @miss                           ; past the export (or in RAM)
                add.w   d0,d0
                lea     VDPSprites_PageIndex,a1
                move.w  (a1,d0.w),d1                    ; first entry in the page
                move.w  2(a1,d0.w),d2
                sub.w   d1,d2                           ; entries in the page
                beq.s   @miss
                subq.w  #1,d2
                mulu.w  #VDPSPRITE_ENTRY_SIZE,d1
                lea     VDPSprites_Lookup,a1
                adda.l  d1,a1
                move.w  4(a2),d4                        ; height, width
@scan:
                cmpa.l  (a1),a5
                bne.s   @scan_next
                cmp.w   4(a1),d4
                beq.s   @found
@scan_next:
                lea     VDPSPRITE_ENTRY_SIZE(a1),a1
                dbf     d2,@scan
@miss:
                movem.l (sp)+,d1-d2/d4/a1
                clr.l   (a3)
                move.l  a5,4(a3)
                move.l  a2,d0
                addq.l  #4,d0
                move.l  d0,8(a3)
                jmp     GameSprite_QueueTiles_Return
@found:
                moveq   #3,d0
                move.l  d0,(a3)
                move.l  8(a1),4(a3)                     ; converted block
                move.w  6(a1),8(a3)                     ; length in words
                movem.l (sp)+,d1-d2/d4/a1
                jmp     GameSprite_QueueTiles_Return
                endc

; ---------------------------------------------------------------------------
; VDP_SendSpriteData: one full column of sprite tile data (loc_D8C94).
; Copies d3 rows of one long each, from (a1) with a stride of d0 bytes, to
; the VDP data port in a2: whole groups of 8 rows in an unrolled loop, then
; the rest one at a time. Same writes in the same order. A row count of 0
; runs the original loop (which then copies 65536 rows, as before). Uses
; only the registers the original loop uses (this runs in VBlank).
; In: d2 = d3 - 1, as set by the original before each column.
                endc

                if OPT_SPRITE_TILES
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
                endc

                if OPT_VBLANK_ORDER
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
                endc

                if OPT_PLANE_STREAMING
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
                if OPT_PLANE_FULL_BRUSH
                bra.w   @full_test
                else
                bra.w   @brush
                endc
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
                if OPT_PLANE_FULL_BRUSH
                beq.w   @done
                else
                beq.s   @done
                endc
                tst.w   d3
                bne.s   @hf_chunk
                moveq   #0,d0
                if OPT_PLANE_FULL_BRUSH
; A whole brush (d0 = 0) with at least four entries left and none of them
; at the wrap (OPT_PLANE_FULL_BRUSH): its four entries are written straight,
; with no chunk sizes. The same entries in the same order as @brush.
@full_test:
                cmpi.w  #4,d5
                blt.w   @brush
                cmpi.w  #4,d6
                blt.w   @brush
                move.w  (a0)+,d7
                move.w  d7,d4
                andi.w  #$1800,d4                       ; flip bits
                andi.w  #$7FF,d7
                move.w  d1,d2                           ; (low word only: the high word holds the command)
                btst    #12,d4                          ; vertical flip
                beq.s   @full_no_vflip
                eori.w  #$18,d2
@full_no_vflip:
                lsl.w   #5,d7
                movea.l d7,a4
                adda.l  a1,a4
                adda.w  d2,a4                           ; a4 = this row of the brush
                btst    #11,d4                          ; horizontal flip
                bne.s   @full_back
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
                bra.s   @full_next
@full_back:
                addq.l  #8,a4                           ; entries 6, 4, 2, 0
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
@full_next:
                subq.w  #4,d6
                subq.w  #4,d5
                bne.s   @full_test
                else
                bra.w   @brush
                endc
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
                if OPT_PLANE_FULL_BRUSH
                bra.w   @full_step
                else
                bra.w   @next_brush
                endc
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
                if OPT_PLANE_FULL_BRUSH
                beq.w   @done
                else
                beq.s   @done
                endc
                tst.w   d3
                bne.w   @up_chunk
                if OPT_PLANE_FULL_BRUSH
; The next brush down, whole (row offset 0), with at least four entries left
; and none of them at the wrap (OPT_PLANE_FULL_BRUSH): its four entries are
; written straight. The same entries in the same order as @next_brush.
@full_step:
                cmpi.w  #4,d5
                blt.w   @next_brush
                cmpi.w  #4,d6
                blt.w   @next_brush
                clr.w   d1
                swap    d0
                adda.w  d0,a0                           ; next brush down the layout
                swap    d0
                move.w  (a0),d7
                move.w  d7,d4
                andi.w  #$1800,d4
                andi.w  #$7FF,d7
                move.w  d0,d2                           ; (low word only: the high word holds the command)
                btst    #11,d4                          ; horizontal flip
                beq.s   @full_no_hflip
                eori.w  #6,d2
@full_no_hflip:
                lsl.w   #5,d7
                movea.l d7,a4
                adda.l  a1,a4
                adda.w  d2,a4                           ; a4 = the brush's top entry in this column
                btst    #12,d4                          ; vertical flip
                bne.s   @full_up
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
                bra.s   @full_next
@full_up:
                move.w  $18(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  $10(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  8(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
                move.w  0(a4),d7
                add.w   a5,d7
                eor.w   d4,d7
                move.w  d7,(a2)
@full_next:
                subq.w  #4,d6
                subq.w  #4,d5
                bne.w   @full_step
                else
                bra.w   @next_brush
                endc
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
                endc

                if OPT_BALL_COLLISION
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
                endc

