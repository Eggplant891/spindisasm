; ---------------------------------------------------------------------------
; Sequencer script interpreter and its command handlers (see doc/sequencer_notes.txt)
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------



; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

AnimSequence_Begin:                              ; CODE XREF: IntroCutscene_SegaLogo+BA↑p
                                        ; Sequencer_PlayPrologueCutscene+A↑p ...

arg_0           =  8

                link    a6,#0
                move.l  a4,-(sp)
                movea.l arg_0(a6),a4
                bsr.s   Sequencer_ExecuteCommand
                movea.l (sp)+,a4
                unlk    a6
                rts
; End of function AnimSequence_Begin


; =============== S U B R O U T I N E =======================================


Sequencer_ExecuteCommand:                              ; CODE XREF: AnimSequence_Begin+A↑p
                                        ; Sequencer_ExecuteCommand+C8↓j ...

var_24          = -$24
var_22          = -$22
var_12          = -$12
var_10          = -$10
var_4           = -4

                move.l  $C(a6),-(sp)
                jsr     Sequencer_UnsetFlags
                addq.w  #4,sp
                or.w    d0,d0
                bne.s   Sequencer_UpdateAllVDPSprites
                moveq   #0,d0
                move.b  (a4)+,d0
                add.w   d0,d0
                add.w   d0,d0
                movea.l rom_sequencer_command_jump_table(pc,d0.w),a0
                jmp     (a0)
; ---------------------------------------------------------------------------

Sequencer_Command_End:                              ; DATA XREF: Sequencer_ExecuteCommand:rom_sequencer_command_jump_table↓o
                move.b  (a4)+,d0
                ext.w   d0
                ext.l   d0
                rts
; ---------------------------------------------------------------------------
; CRASHED HERE
Sequencer_UpdateAllVDPSprites:                              ; CODE XREF: Sequencer_ExecuteCommand+E↑j
                                        ; Sequencer_ExecuteCommand+268↓j ...
                move.l  d0,-(sp)
                moveq   #$4F,d1 ; 'O'
                lea     (s_sequencer_sprite_data_end).l,a4

loc_F457A:                              ; CODE XREF: Sequencer_ExecuteCommand+32↓j
                                        ; Sequencer_ExecuteCommand+48↓j
                move.b  (a4)+,d0
                dbne    d1,loc_F457A
                beq.s   loc_F4596
                clr.b   -1(a4)
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                addq.w  #4,sp
                moveq   #0,d0
                dbf     d1,loc_F457A

loc_F4596:                              ; CODE XREF: Sequencer_ExecuteCommand+36↑j
                move.l  (sp)+,d0
                rts
; ---------------------------------------------------------------------------
; ---------------------------------------------------------------------------
; Sequencer commands: one opcode byte, then its arguments (see
; doc/sequencer_notes.txt). Positions are words in 1/16 pixel (shifted left 4
; here). Sprites live in numbered slots (s_sequencer_sprite_data_end + slot).
; Depth orders the sprite link chain (sub_F407C): lower values come first.
;  0 End          byte: value returned to the caller
;  1 CreateSprite byte slot, word flags, word depth, y, x, long descriptor
;  2 CreateSpriteList   byte flags, long list, word depth, y, x
;  3 DeleteSprite byte slot
;  4 DeleteSpriteList   byte (unused), long list
;  5, 6 (no operation)
;  7 UpdateSprite byte slot, word flags, word depth, y, x, long descriptor
;  8 UpdateSpriteList   byte flags, long list, word depth, y, x
;  9 WaitFrames   byte frames
; 10 CallSequence byte (unused), long sequence
; 11 CallFunction byte argument count n, n longs (pushed in order), long function
; 12 Repeat       byte count, then the commands to repeat up to their End
; 13 ScrollPlane  byte scroll entry, byte horizontal add, byte vertical add
; 14 LoadPaletteLine    byte palette line, long 16 colours
; 15 PaletteGradient    byte, word, long (Sequencer_AnimatePaletteGradient_question)
; 16 LoadTileLayout     byte mode, then long record (word column, word row,
;                       long tile layout). Mode bits 0-6: 0 plane A, else plane
;                       B. Bit 7 set: word row, word column come first, inline,
;                       and replace the record's. $FF: nothing else follows.
; 17 CallGEMSFunction   byte function (0 start song, 1 stop song, 2 stop all), word song
; A sprite list is: byte first slot, byte count, then count x (long
; descriptor, word flags); the command's flags byte replaces the low byte of
; each entry's flags. A descriptor is 8 bytes: byte, byte (low nibble: VDP
; sprite size), word x, word y, word VDP tile and attributes.
; ---------------------------------------------------------------------------
rom_sequencer_command_jump_table:      dc.l Sequencer_Command_End          ; DATA XREF: Sequencer_ExecuteCommand+18↑r
                dc.l Sequencer_Command_CreateSprite
                dc.l Sequencer_Command_CreateSpriteList
                dc.l Sequencer_Command_DeleteSprite
                dc.l Sequencer_Command_DeleteSpriteList
                dc.l Sequencer_Command_Nop5
                dc.l Sequencer_Command_Nop6
                dc.l Sequencer_Command_UpdateSprite
                dc.l Sequencer_Command_UpdateSpriteList
                dc.l Sequencer_Command_WaitFrames
                dc.l Sequencer_Command_CallSequence
                dc.l Sequencer_Command_CallFunction
                dc.l Sequencer_Command_Repeat
                dc.l Sequencer_Command_ScrollPlane
                dc.l Sequencer_Command_LoadPaletteLine
                dc.l Sequencer_Command_PaletteGradient
                dc.l Sequencer_Command_LoadTileLayout
                dc.l Sequencer_Command_CallGEMSFunction
; ---------------------------------------------------------------------------

Sequencer_Command_CreateSprite:                              ; DATA XREF: Sequencer_ExecuteCommand+54↑o
                move.b  (a4)+,d0
                lea     (s_sequencer_sprite_data_end).l,a0
                pea     (a0,d0.w)
                move.w  (a4)+,-(sp)
                move.w  (a4)+,d0
                asl.w   #4,d0
                move.l  d0,-(sp)
                move.w  (a4)+,d0
                asl.w   #4,d0
                move.l  d0,-(sp)
                move.w  (a4)+,d0
                asl.w   #4,d0
                move.l  d0,-(sp)
                move.l  (a4)+,-(sp)
                jsr     LoadSpriteTile
                lea     $12(sp),sp
                movea.l (sp)+,a0
                move.b  d0,(a0)
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------
; CRASHED HERE
Sequencer_Command_CreateSpriteList:                              ; DATA XREF: Sequencer_ExecuteCommand+58↑o
                movem.l d1-d2/a1,-(sp)
                move.b  (a4)+,d2
                movea.l (a4)+,a1
                move.b  (a1)+,d0
                lea     (s_sequencer_sprite_data_end).l,a0
                pea     (a0,d0.w)
                moveq   #0,d1
                move.b  (a1)+,d1
                movea.l (a1)+,a0
                move.w  (a1)+,d0
                move.b  d2,d0
                move.w  d0,-(sp)
                move.w  (a4)+,d0
                asl.w   #4,d0
                move.l  d0,-(sp)
                move.w  (a4)+,d0
                asl.w   #4,d0
                move.l  d0,-(sp)
                move.w  (a4)+,d0
                asl.w   #4,d0
                move.l  d0,-(sp)
                move.l  a0,-(sp)
                jsr     LoadSpriteTile
                movea.l $22+var_10(sp),a0
                move.b  d0,(a0)+
                subq.w  #2,d1
                bmi.s   loc_F4678

loc_F465A:                              ; CODE XREF: Sequencer_ExecuteCommand+12A↓j
                move.l  a0,$22+var_10(sp)
                move.l  (a1)+,(sp)
                move.w  (a1)+,d0
                move.b  d2,d0
                move.w  d0,$22+var_12(sp)
                jsr     LoadSpriteTile
                movea.l $22+var_10(sp),a0
                move.b  d0,(a0)+
                dbf     d1,loc_F465A

loc_F4678:                              ; CODE XREF: Sequencer_ExecuteCommand+10E↑j
                lea     $16(sp),sp
                movem.l (sp)+,d1-d2/a1
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_DeleteSprite:                              ; DATA XREF: Sequencer_ExecuteCommand+5C↑o
                move.b  (a4)+,d0
                lea     (s_sequencer_sprite_data_end).l,a0
                adda.w  d0,a0
                move.b  (a0),d0
                clr.b   (a0)
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                addq.w  #4,sp
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_DeleteSpriteList:                              ; DATA XREF: Sequencer_ExecuteCommand+60↑o
                movem.l d1/a1,-(sp)
                move.b  (a4)+,d0
                movea.l (a4)+,a1
                move.b  (a1)+,d0
                moveq   #0,d1
                move.b  (a1),d1
                lea     (s_sequencer_sprite_data_end).l,a1
                adda.w  d0,a1
                subq.w  #1,d1

loc_F46B8:                              ; CODE XREF: Sequencer_ExecuteCommand+17C↓j
                move.b  (a1),d0
                clr.b   (a1)+
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                addq.w  #4,sp
                dbf     d1,loc_F46B8
                movem.l (sp)+,d1/a1
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_Nop5:                              ; DATA XREF: Sequencer_ExecuteCommand+64↑o
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_Nop6:                              ; DATA XREF: Sequencer_ExecuteCommand+68↑o
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_UpdateSprite:                              ; DATA XREF: Sequencer_ExecuteCommand+6C↑o
                move.b  (a4)+,d0
                lea     (s_sequencer_sprite_data_end).l,a0
                pea     (a0,d0.w)
                move.w  (a4)+,-(sp)
                move.w  (a4)+,d0
                asl.w   #4,d0
                move.l  d0,-(sp)
                move.w  (a4)+,d0
                asl.w   #4,d0
                move.l  d0,-(sp)
                move.w  (a4)+,d0
                asl.w   #4,d0
                move.l  d0,-(sp)
                move.l  (a4)+,-(sp)
                moveq   #0,d0
                movea.l $16+var_4(sp),a0
                move.b  (a0),d0
                move.l  d0,-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                lea     $1A(sp),sp
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_UpdateSpriteList:                              ; DATA XREF: Sequencer_ExecuteCommand+70↑o
                movem.l d1-d2/a1,-(sp)
                move.b  (a4)+,d2
                movea.l (a4)+,a1
                move.b  (a1)+,d0
                lea     (s_sequencer_sprite_data_end).l,a0
                pea     (a0,d0.w)
                moveq   #0,d1
                move.b  (a1)+,d1
                movea.l (a1)+,a0
                move.w  (a1)+,d0
                move.b  d2,d0
                move.w  d0,-(sp)
                move.w  (a4)+,d0
                asl.w   #4,d0
                move.l  d0,-(sp)
                move.w  (a4)+,d0
                asl.w   #4,d0
                move.l  d0,-(sp)
                move.w  (a4)+,d0
                asl.w   #4,d0
                move.l  d0,-(sp)
                move.l  a0,-(sp)
                moveq   #0,d0
                movea.l $22+var_10(sp),a0
                move.b  (a0)+,d0
                move.l  a0,$22+var_10(sp)
                move.l  d0,-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                subq.w  #2,d1
                bmi.s   loc_F4782

loc_F4760:                              ; CODE XREF: Sequencer_ExecuteCommand+234↓j
                movea.l $26+var_10(sp),a0
                move.b  (a0)+,3(sp)
                move.l  a0,$26+var_10(sp)
                move.l  (a1)+,$26+var_22(sp)
                move.w  (a1)+,d0
                move.b  d2,d0
                move.w  d0,$26+var_12(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                dbf     d1,loc_F4760

loc_F4782:                              ; CODE XREF: Sequencer_ExecuteCommand+214↑j
                lea     $1A(sp),sp
                movem.l (sp)+,d1-d2/a1
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_WaitFrames:                              ; DATA XREF: Sequencer_ExecuteCommand+74↑o
                move.w  d1,-(sp)
                moveq   #0,d1
                move.b  (a4)+,d1
                subq.w  #1,d1

loc_F4796:                              ; CODE XREF: Sequencer_ExecuteCommand+260↓j
                jsr     VBlankMutex_Lock
                move.l  $C(a6),-(sp)
                jsr     Sequencer_UnsetFlags
                addq.w  #4,sp
                or.w    d0,d0
                dbne    d1,loc_F4796
                move.w  (sp)+,d1
                or.w    d0,d0
                bne.w   Sequencer_UpdateAllVDPSprites
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_CallSequence:                              ; DATA XREF: Sequencer_ExecuteCommand+78↑o
                move.b  (a4)+,d0
                move.l  $C(a6),-(sp)
                move.l  (a4)+,-(sp)
                jsr     AnimSequence_Begin(pc)
                addq.w  #8,sp
                or.w    d0,d0
                beq.w   Sequencer_ExecuteCommand
                jmp     Sequencer_UpdateAllVDPSprites(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_CallFunction:                              ; DATA XREF: Sequencer_ExecuteCommand+7C↑o
                move.w  d7,-(sp)
                move.b  (a4)+,d0
                move.w  d0,d7
                subq.w  #1,d0
                bmi.s   loc_F47E2

loc_F47DC:                              ; CODE XREF: Sequencer_ExecuteCommand+294↓j
                move.l  (a4)+,-(sp)
                dbf     d0,loc_F47DC

loc_F47E2:                              ; CODE XREF: Sequencer_ExecuteCommand+290↑j
                movea.l (a4)+,a0
                jsr     (a0)
                add.w   d7,d7
                add.w   d7,d7
                adda.w  d7,sp
                move.w  (sp)+,d7
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_Repeat:                              ; DATA XREF: Sequencer_ExecuteCommand+80↑o
                movem.l d1/a3,-(sp)
                moveq   #0,d1
                move.b  (a4)+,d1
                subq.w  #1,d1
                movea.l a4,a3

loc_F47FE:                              ; CODE XREF: Sequencer_ExecuteCommand+2C0↓j
                move.w  d1,-(sp)
                movea.l a3,a4
                bsr.w   Sequencer_ExecuteCommand
                move.w  (sp)+,d1
                or.w    d0,d0
                dbne    d1,loc_F47FE
                movem.l (sp)+,d1/a3
                bne.s   Sequencer_UpdateAllVDPSprites_2
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_UpdateAllVDPSprites_2:                              ; CODE XREF: Sequencer_ExecuteCommand+2C8↑j
                jmp     Sequencer_UpdateAllVDPSprites(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_ScrollPlane:                              ; DATA XREF: Sequencer_ExecuteCommand+84↑o
                move.b  (a4)+,d0
                movea.w #$FC00,a0
                adda.w  d0,a0
                jsr     VDP_SetVRAMTargetOffset
                move.b  (a4)+,d1
                ext.w   d1
                add.w   d1,d0
                jsr     VDP_MainMenu_LoadUnknown_2    ; (assembly) VDP_MainMenu_LoadUnknown_2 (d0 a0 -> )
                                        ; Writes data of d0.w to VRAM address a0.w
                suba.w  #$FC00,a0
                jsr     VSRAMRead
                move.b  (a4)+,d1
                ext.w   d1
                add.w   d1,d0
                jsr     VSRAMWriteOne   ; (assembly) VSRAMWriteOne (d0 a0 -> )
                                        ; Writes data of d0.w to VSRAM address a0.w
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_LoadPaletteLine:                              ; DATA XREF: Sequencer_ExecuteCommand+88↑o
                move.b  (a4)+,d0
                move.l  (a4)+,-(sp)
                move.l  #$10,-(sp)
                lsl.w   #4,d0
                move.l  d0,-(sp)
                jsr     VDP_CRAMWriteColours
                lea     $C(sp),sp
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_PaletteGradient:                              ; DATA XREF: Sequencer_ExecuteCommand+8C↑o
                move.l  d1,-(sp)
                move.b  (a4)+,d0
                moveq   #0,d1
                move.w  (a4)+,d1
                move.l  d1,-(sp)
                move.l  (a4)+,-(sp)
                move.l  d0,-(sp)
                jsr     Sequencer_AnimatePaletteGradient_question
                lea     $C(sp),sp
                move.l  (sp)+,d1
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_LoadTileLayout:                              ; DATA XREF: Sequencer_ExecuteCommand+90↑o
                move.l  d1,-(sp)
                moveq   #0,d1
                move.b  (a4)+,d0
                bmi.s   loc_F48A4
                movea.l (a4)+,a0
                move.w  2(a0),d1
                move.l  d1,-(sp)
                move.w  (a0),d1
                move.l  d1,-(sp)
                move.l  4(a0),-(sp)
                bra.s   loc_F48B8
; ---------------------------------------------------------------------------

loc_F48A4:                              ; CODE XREF: Sequencer_ExecuteCommand+346↑j
                cmpi.b  #$FF,d0
                beq.s   Sequencer_PopStackAndExecuteCommand
                move.w  (a4)+,d1
                move.l  d1,-(sp)
                move.w  (a4)+,d1
                move.l  d1,-(sp)
                movea.l (a4)+,a0
                move.l  4(a0),-(sp)

loc_F48B8:                              ; CODE XREF: Sequencer_ExecuteCommand+358↑j
                andi.b  #$7F,d0
                bne.s   loc_F48C6
                jsr     LoadTileLayoutToPlaneA
                bra.s   loc_F48CC
; ---------------------------------------------------------------------------

loc_F48C6:                              ; CODE XREF: Sequencer_ExecuteCommand+372↑j
                jsr     LoadTileLayoutToPlaneB

loc_F48CC:                              ; CODE XREF: Sequencer_ExecuteCommand+37A↑j
                lea     $C(sp),sp
                move.l  (sp)+,d1
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_PopStackAndExecuteCommand:                              ; CODE XREF: Sequencer_ExecuteCommand+35E↑j
                move.l  (sp)+,d1
                jmp     Sequencer_ExecuteCommand(pc)
; ---------------------------------------------------------------------------

Sequencer_Command_CallGEMSFunction:                              ; DATA XREF: Sequencer_ExecuteCommand+94↑o
                move.b  (a4)+,d0
                add.w   d0,d0
                add.w   d0,d0
                movea.l Jump_GEMSFunctions(pc,d0.w),a0
                move.w  (a4)+,d0
                move.l  d0,-(sp)
                jsr     (a0)
                addq.w  #4,sp
                jmp     Sequencer_ExecuteCommand(pc)
; End of function Sequencer_ExecuteCommand
