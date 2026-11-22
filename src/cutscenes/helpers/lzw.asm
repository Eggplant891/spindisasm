; ---------------------------------------------------------------------------
; LZW decompression to VRAM
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------



; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

BonusStage_LoadLZWCompressedTiles:                   ; CODE XREF: RunUpdate_BonusStage+220↓p
                                        ; RunUpdate_BonusStage+23A↓p ...

arg_0           =  8
arg_4           =  $C

                link    a6,#0
                move.l  a0,-(sp)
                move.l  a1,-(sp)
                movea.l arg_0(a6),a0
                movea.l arg_4(a6),a1
                jsr     LoadLZWCompressedTiles(pc)
                movea.l (sp)+,a1
                movea.l (sp)+,a0
                unlk    a6
                rts
; End of function BonusStage_LoadLZWCompressedTiles


; =============== S U B R O U T I N E =======================================


; ---------------------------------------------------------------------------
; LZW decompression straight to VRAM (a0 = VRAM address, a1 = data). Codes
; are read least significant bit first, 9 bits wide to start with and growing
; to 11 (masks in rom_lzw_code_mask_table) as the dictionary fills. The width
; stops at 11 bits (d5 = 11): the table's fourth, 12-bit mask is never used,
; and the data can't be decoded with 12-bit codes. Code $100
; clears the dictionary, $101 ends the data and new entries start at $102.
; Each dictionary entry (4 bytes, in RAM at s_frontend_bg_tile_data_question)
; is a previous code and one byte; a string is pushed on the stack backwards
; and popped into the output. Called "Compressed2" in SonicSpintool.
; ---------------------------------------------------------------------------
LoadLZWCompressedTiles:                 ; CODE XREF: LoadCompressedOrUncompressedTiles+16↑p
                                        ; BonusStage_LoadLZWCompressedTiles+10↑p
                movem.l d2-d7/a2-a6,-(sp)
                moveq   #0,d2
                moveq   #0,d3
                move.w  #$102,d4
                moveq   #9,d5
                move.w  #$200,d6
                lea     (rom_lzw_code_mask_table).l,a2
                lea     (s_level_tile_working_data).l,a6
                lea     (s_frontend_bg_tile_data_question).l,a5
                move    #$2700,sr
                subq.w  #2,a0
                jsr     VDP_SetVRAMTargetOffset
                jsr     VDP_MainMenu_LoadUnknown_2    ; (assembly) VDP_MainMenu_LoadUnknown_2 (d0 a0 -> )
                                        ; Writes data of d0.w to VRAM address a0.w
                movea.l a1,a0
                subq.w  #2,sp
                movea.l sp,a1

loc_F5AB6:                              ; CODE XREF: LoadLZWCompressedTiles+AE↓j
                                        ; LoadLZWCompressedTiles+B6↓j ...
                move.l  d3,d1
                lsr.l   #3,d1
                move.b  1(a0,d1.w),d0
                lsl.w   #8,d0
                move.b  (a0,d1.w),d0
                swap    d0
                move.b  2(a0,d1.w),d0
                swap    d0
                move.l  d3,d1
                add.l   d5,d3
                andi.w  #7,d1
                lsr.l   d1,d0
                and.w   (a2),d0
                cmpi.w  #$101,d0
                beq.s   loc_F5B32
                cmpi.w  #$100,d0
                bne.s   loc_F5B3E
                move.w  #$102,d4
                moveq   #9,d5
                move.w  #$200,d6
                lea     (rom_lzw_code_mask_table).l,a2
                lea     (s_level_tile_working_data).l,a6
                move.l  d3,d1
                lsr.l   #3,d1
                move.b  1(a0,d1.w),d0
                lsl.w   #8,d0
                move.b  (a0,d1.w),d0
                swap    d0
                move.b  2(a0,d1.w),d0
                swap    d0
                move.l  d3,d1
                add.l   d5,d3
                andi.w  #7,d1
                lsr.l   d1,d0
                and.w   (a2),d0
                move.w  d0,d7
                movea.w d0,a3
                move.b  d0,(a1)+
                move.w  a1,d0
                btst    #0,d0
                bne.s   loc_F5AB6
                move.w  -(a1),($C00000).l
                bra.s   loc_F5AB6
; ---------------------------------------------------------------------------

loc_F5B32:                              ; CODE XREF: LoadLZWCompressedTiles+62↑j
                move    #$2500,sr
                addq.w  #2,sp
                movem.l (sp)+,d2-d7/a2-a6
                rts
; ---------------------------------------------------------------------------

loc_F5B3E:                              ; CODE XREF: LoadLZWCompressedTiles+68↑j
                movea.w d0,a4
                cmp.w   d4,d0
                blt.s   loc_F5B4C
                move.w  a3,d0
                move.b  d0,-(sp)
                move.w  d7,d0

loc_F5B4A:                              ; CODE XREF: LoadLZWCompressedTiles+E4↓j
                addq.w  #1,d2

loc_F5B4C:                              ; CODE XREF: LoadLZWCompressedTiles+C8↑j
                cmpi.w  #$FF,d0
                bls.s   loc_F5B60
                add.w   d0,d0
                add.w   d0,d0
                move.b  1(a5,d0.w),-(sp)
                move.w  2(a5,d0.w),d0
                bra.s   loc_F5B4A
; ---------------------------------------------------------------------------

loc_F5B60:                              ; CODE XREF: LoadLZWCompressedTiles+D6↑j
                movea.w d0,a3
                swap    d7
                move.w  d0,d7
                swap    d7
                move.b  d0,-(sp)

loc_F5B6A:                              ; CODE XREF: LoadLZWCompressedTiles:loc_F5B7A↓j
                move.b  (sp)+,(a1)+
                move.w  a1,d0
                btst    #0,d0
                bne.s   loc_F5B7A
                move.w  -(a1),($C00000).l

loc_F5B7A:                              ; CODE XREF: LoadLZWCompressedTiles+F8↑j
                dbf     d2,loc_F5B6A
                moveq   #0,d2
                move.l  d7,(a6)+
                addq.w  #1,d4
                move.w  a4,d7
                cmp.w   d6,d4
                blt.w   loc_F5AB6
                cmpi.w  #$B,d5
                beq.w   loc_F5AB6
                addq.w  #1,d5
                add.w   d6,d6
                addq.l  #2,a2
                bra.w   loc_F5AB6
; End of function LoadLZWCompressedTiles
