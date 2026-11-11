; ---------------------------------------------------------------------------
; Showdown: Showdown_BG_Tile_Layer_Parallax
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


Showdown_BG_Tile_Layer_Parallax:                              ; CODE XREF: VDP_UpdateVisibleTileData+66↓p
                                        ; VDP_UpdateVisibleTileData+21E↓p
                movea.l #s_current_level_camera_start_y,a0
                cmpi.w  #$5A0,(a0)
                blt.s   loc_D4F12
                move.w  (a0),d0
                addi.w  #-$200,d0
                bra.s   locret_D4F28
; ---------------------------------------------------------------------------

loc_D4F12:                              ; CODE XREF: Showdown_BG_Tile_Layer_Parallax+A↑j
                pea     ($2D).w
                pea     ($1D).w
                move.w  (a0),d0
                move.l  d0,-(sp)
                jsr     Math_CalculateParallaxOffsetForPos
                lea     $C(sp),sp

locret_D4F28:                           ; CODE XREF: Showdown_BG_Tile_Layer_Parallax+12↑j
                rts
; End of function Showdown_BG_Tile_Layer_Parallax
