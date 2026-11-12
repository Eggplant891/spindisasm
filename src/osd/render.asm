; OSD tileset upload and VDP rendering

                feature_default OPT_OSD_TILES

; =============== S U B R O U T I N E =======================================


VDP_UploadOSDTileset:                              ; CODE XREF: Application_StartLevelForCurrentPlayer+114↑p
                                        ; LoadLevelTileData+64↑p ...

arg_0           =  4
arg_4           =  8
arg_8           =  $C

                movem.l d2-d4/a2,-(sp)
                move.l  $10+arg_8(sp),d2
                move.l  $10+arg_0(sp),d3
                move.l  $10+arg_4(sp),d4
                movea.l #s_num_tiles_to_load,a2
                pea     (off_78).w
                pea     ($FF018C).l
                jsr     Util_ZeroMemory   ; void Util_ZeroMemory(void *addr, int n);
                                        ; Clears (sets to 0) n bytes of RAM starting at addr.
                move.w  d3,(s_OSD_msg_width_in_tiles).l
                move.w  d3,d0
                move.w  d0,d1
                add.w   d0,d0
                add.w   d1,d0
                move.w  d0,(s_OSD_msg_tile_y_as_index).l
                move.w  d4,($FFF212).l
                bsr.w   OSD_ClearMessageQueue
                tst.b   d2
                beq.s   loc_DF81E
                move.w  (s_current_level).l,d0
                ext.l   d0
                lsl.l   #2,d0
                movea.l #rom_level_data_FG_tileset_array,a1
                movea.l (a1,d0.l),a0
                move.w  (a0),d0
                move.w  (s_current_level).l,d1
                ext.l   d1
                lsl.l   #2,d1
                movea.l #rom_level_data_BG_tileset_array,a1
                movea.l (a1,d1.l),a0
                add.w   (a0),d0
                move.w  d0,(a2)
                bra.s   loc_DF830
; ---------------------------------------------------------------------------

loc_DF81E:                              ; CODE XREF: VDP_UploadOSDTileset+46↑j
                cmpi.b  #2,d2
                bne.s   loc_DF82C
                move.w  (rom_level_data_tileset_options_menu).l,(a2)
                bra.s   loc_DF830
; ---------------------------------------------------------------------------

loc_DF82C:                              ; CODE XREF: VDP_UploadOSDTileset+7C↑j
                move.w  #$575,(a2)

loc_DF830:                              ; CODE XREF: VDP_UploadOSDTileset+76↑j
                                        ; VDP_UploadOSDTileset+84↑j
                move.w  (a2),d0
                move.l  d0,-(sp)
                pea     (rom_OSD_tileset).l
                jsr     LoadSSCCompressedTiles
                pea     (off_20).w
                bsr.w   OSD_UpdateTilesInRAM
                lea     $14(sp),sp
                move.b  #1,(s_OSD_should_update_tile_data_flag).l
                movem.l (sp)+,d2-d4/a2
                rts
; End of function VDP_UploadOSDTileset


; =============== S U B R O U T I N E =======================================


OSD_RenderCurrentMsg:                              ; CODE XREF: OptionsMenu_Run+1B2↓p
                                        ; OptionsMenu_RenderText+2E↓p ...

arg_0           =  4
arg_4           =  8

                movem.l d2-d3,-(sp)
                move.l  8+arg_0(sp),d2
                move.l  8+arg_4(sp),d3
                pea     (off_78).w
                pea     ($FF018C).l
                jsr     Util_ZeroMemory   ; void Util_ZeroMemory(void *addr, int n);
                                        ; Clears (sets to 0) n bytes of RAM starting at addr.
                addq.l  #8,sp
                move.w  d2,(s_OSD_msg_width_in_tiles).l
                move.w  d2,d0
                move.w  d0,d1
                add.w   d0,d0
                add.w   d1,d0
                move.w  d0,(s_OSD_msg_tile_y_as_index).l
                move.w  d3,($FFF212).l
                bsr.w   OSD_ClearMessageQueue
                movem.l (sp)+,d2-d3
                rts
; End of function OSD_RenderCurrentMsg


; =============== S U B R O U T I N E =======================================


VDP_UpdateOSDTileData:                              ; CODE XREF: IRQ_VBlank+32↑p
                if OPT_OSD_TILES
                jmp     VDP_UpdateOSDTileData_Opt ; replaces movem.l d2-d4/a2-a5,-(sp) / movea.l #$FF009C,a3 (src/opt/opt_end.asm)
                dcb.w   2,$FFFF
                else
                movem.l d2-d4/a2-a5,-(sp)
                movea.l #$FF009C,a3
                endc
                movea.l #SetVRAMWriteAddr,a4
                movea.l #s_OSD_should_update_tile_data_flag,a5
                move.w  (s_level_data_load_status_flags).l,d0
                andi.w  #8,d0
                beq.w   loc_DFADA
                tst.w   (s_OSD_first_line_mode).l
                beq.w   loc_DFA2A
                andi.w  #$FFF7,(s_level_data_load_status_flags).l
                pea     (2).w
                jsr     VDP_SetPaletteUploadRequestFlag
                addq.l  #4,sp
                tst.b   (a5)
                beq.w   loc_DFADA
                clr.b   (a5)
                move.w  #$8F02,($C00004).l
                move.w  ($FFF212).l,d4
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     (a4)
                clr.w   d2
                clr.w   d3
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2
                bra.s   loc_DF91C
; ---------------------------------------------------------------------------

loc_DF90C:                              ; CODE XREF: VDP_UpdateOSDTileData+84↓j
                move.w  (a2)+,d0
                andi.w  #$7FFF,d0
                move.w  d0,($C00000).l
                addq.w  #1,d2
                addq.w  #1,d3

loc_DF91C:                              ; CODE XREF: VDP_UpdateOSDTileData+6E↑j
                cmpi.w  #$14,d2
                blt.s   loc_DF90C
                addi.w  #$14,d3
                addi.w  #$80,d4
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     (a4)
                clr.w   d2
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_DF93E:                              ; CODE XREF: VDP_UpdateOSDTileData+B6↓j
                move.w  (a2)+,d0
                andi.w  #$7FFF,d0
                move.w  d0,($C00000).l
                addq.w  #1,d2
                addq.w  #1,d3
                cmpi.w  #$14,d2
                blt.s   loc_DF93E
                addi.w  #$14,d3
                addi.w  #$80,d4
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     (a4)
                clr.w   d2
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_DF970:                              ; CODE XREF: VDP_UpdateOSDTileData+E8↓j
                move.w  (a2)+,d0
                andi.w  #$7FFF,d0
                move.w  d0,($C00000).l
                addq.w  #1,d2
                addq.w  #1,d3
                cmpi.w  #$14,d2
                blt.s   loc_DF970
                move.w  ($FFF212).l,d4
                addi.w  #$180,d4
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     (a4)
                clr.w   d2
                moveq   #$14,d3
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2
                bra.s   loc_DF9B8
; ---------------------------------------------------------------------------

loc_DF9A8:                              ; CODE XREF: VDP_UpdateOSDTileData+120↓j
                move.w  (a2)+,d0
                andi.w  #$7FFF,d0
                move.w  d0,($C00000).l
                addq.w  #1,d2
                addq.w  #1,d3

loc_DF9B8:                              ; CODE XREF: VDP_UpdateOSDTileData+10A↑j
                cmpi.w  #$14,d2
                blt.s   loc_DF9A8
                addi.w  #$14,d3
                addi.w  #$80,d4
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     (a4)
                clr.w   d2
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_DF9DA:                              ; CODE XREF: VDP_UpdateOSDTileData+152↓j
                move.w  (a2)+,d0
                andi.w  #$7FFF,d0
                move.w  d0,($C00000).l
                addq.w  #1,d2
                addq.w  #1,d3
                cmpi.w  #$14,d2
                blt.s   loc_DF9DA
                addi.w  #$14,d3
                addi.w  #$80,d4
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     (a4)
                lea     $18(sp),sp
                clr.w   d2
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2

loc_DFA10:                              ; CODE XREF: VDP_UpdateOSDTileData+188↓j
                move.w  (a2)+,d0
                andi.w  #$7FFF,d0
                move.w  d0,($C00000).l
                addq.w  #1,d2
                addq.w  #1,d3
                cmpi.w  #$14,d2
                blt.s   loc_DFA10
                bra.w   loc_DFADA
; ---------------------------------------------------------------------------

loc_DFA2A:                              ; CODE XREF: VDP_UpdateOSDTileData+2A↑j
                andi.w  #$FFF7,(s_level_data_load_status_flags).l
                pea     (2).w
                jsr     VDP_SetPaletteUploadRequestFlag
                addq.l  #4,sp
                tst.b   (a5)
                beq.w   loc_DFADA
                clr.b   (a5)
                move.w  #$8F02,($C00004).l
                move.w  ($FFF212).l,d4
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     (a4)
                clr.w   d2
                clr.w   d3
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2
                bra.s   loc_DFA76
; ---------------------------------------------------------------------------

loc_DFA6C:                              ; CODE XREF: VDP_UpdateOSDTileData+1E0↓j
                move.w  (a2)+,($C00000).l
                addq.w  #1,d2
                addq.w  #1,d3

loc_DFA76:                              ; CODE XREF: VDP_UpdateOSDTileData+1CE↑j
                cmp.w   (s_OSD_msg_width_in_tiles).l,d2
                blt.s   loc_DFA6C
                addi.w  #$80,d4
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     (a4)
                clr.w   d2
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2
                bra.s   loc_DFAA2
; ---------------------------------------------------------------------------

loc_DFA98:                              ; CODE XREF: VDP_UpdateOSDTileData+20C↓j
                move.w  (a2)+,($C00000).l
                addq.w  #1,d2
                addq.w  #1,d3

loc_DFAA2:                              ; CODE XREF: VDP_UpdateOSDTileData+1FA↑j
                cmp.w   (s_OSD_msg_width_in_tiles).l,d2
                blt.s   loc_DFA98
                addi.w  #$80,d4
                move.w  d4,d0
                move.l  d0,-(sp)
                jsr     (a4)
                lea     $C(sp),sp
                clr.w   d2
                move.w  d3,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a3,d0.l),a0
                movea.l a0,a2
                bra.s   loc_DFAD2
; ---------------------------------------------------------------------------

loc_DFAC8:                              ; CODE XREF: VDP_UpdateOSDTileData+23C↓j
                move.w  (a2)+,($C00000).l
                addq.w  #1,d2
                addq.w  #1,d3

loc_DFAD2:                              ; CODE XREF: VDP_UpdateOSDTileData+22A↑j
                cmp.w   (s_OSD_msg_width_in_tiles).l,d2
                blt.s   loc_DFAC8

loc_DFADA:                              ; CODE XREF: VDP_UpdateOSDTileData+20↑j
                                        ; VDP_UpdateOSDTileData+44↑j ...
                movem.l (sp)+,d2-d4/a2-a5
                rts
; End of function VDP_UpdateOSDTileData
