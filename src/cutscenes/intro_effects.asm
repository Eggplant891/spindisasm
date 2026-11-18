; ---------------------------------------------------------------------------
; Intro cutscene effects (scroll deformation, Sega logo sparkles, effect objects) and their palette loaders
; Shared by spinball.asm and spinball_modified.asm.
; ---------------------------------------------------------------------------


; ---------------------------------------------------------------------------
Jump_GEMSFunctions:      dc.l GEMS_StartSong      ; DATA XREF: Sequencer_ExecuteCommand+398↑r
                dc.l GEMS_StopSong
                dc.l GEMS_StopAll

; =============== S U B R O U T I N E =======================================

; ------ BEGIN INTRO CUTSCENE CALLBACKS ---------

sub_F48FE:
                move.w  #1,($FFF8CE).l
                clr.w   ($FF60D4).l
                pea     (s_level_tile_working_data).l
                jsr     VDP_LoadToVRAM_Unknown2
                pea     ($FF60D8).l
                jsr     sub_F3FE6
                addq.w  #8,sp
                rts
; End of function sub_F48FE

; CRASHED HERE

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

sub_F4928:                              ; DATA XREF: ROM:0009A6F0↑o
                                        ; ROM:0009A724↑o

arg_0           =  8

                link    a6,#0
                movem.l d1-d2,-(sp)
                move.w  #$AF,d0
                lea     (s_level_tile_working_data).l,a0
                move.l  arg_0(a6),d1
                swap    d1
                addq.w  #1,d1

loc_F4942:                              ; CODE XREF: sub_F4928+1C↓j
                add.l   d1,(a0)+
                dbf     d0,loc_F4942
                moveq   #$30,d2 ; '0'

loc_F494A:                              ; CODE XREF: sub_F4928+3E↓j
                move.w  ($FFF8CE).l,d0
                mulu.w  d2,d0
                move.l  d0,d1
                add.w   d2,d1
                divu.w  #$30,d0 ; '0'
                divu.w  #$30,d1 ; '0'
                sub.w   d0,d1
                add.w   d1,(a0)+
                addq.w  #1,(a0)+
                subq.w  #1,d2
                bgt.s   loc_F494A
                addq.w  #1,($FFF8CE).l
                jsr     VBlankMutex_Lock
                pea     (s_level_tile_working_data).l
                jsr     LoadToVRAM_Unknown_1
                addq.w  #4,sp
                move.w  ($FF60D4).l,d1
                addi.w  #$50,d1 ; 'P'
                cmpi.w  #$D8,d1
                blt.s   loc_F49AA
                subi.w  #$D8,d1
                addq.w  #1,($FF60DA).l
                pea     ($FF60D8).l
                jsr     VDP_LoadToVRAM_Unknown1
                addq.w  #4,sp

loc_F49AA:                              ; CODE XREF: sub_F4928+68↑j
                move.w  d1,($FF60D4).l
                movem.l (sp)+,d1-d2
                unlk    a6
                rts
; End of function sub_F4928

; DID NOT CRASH ON TITLE SCREEN HERE
; SOFTLOCKED ON INTRO SEQUENCE

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

sub_F49B8:

var_18          = -$18
var_2           = -2
arg_0           =  8
arg_6           =  $E
arg_A           =  $12
arg_E           =  $16

                link    a6,#-4
                movem.l d2-d4/a2-a3,-(sp)
                move.l  arg_0(a6),d4
                movea.l #Util_RandomInRange,a3
                move.w  arg_6(a6),d0
                lsl.w   #4,d0
                move.w  d0,($FF0328).l
                move.w  arg_A(a6),d0
                lsl.w   #4,d0
                move.w  d0,($FF032A).l
                move.w  arg_E(a6),d0
                lsl.w   #4,d0
                move.w  d0,($FF032C).l
                move.w  (word_9BC18).l,var_2(a6)
                moveq   #1,d0
                cmp.l   d4,d0
                bne.s   loc_F4A0E
                andi.b  #$E7,var_2(a6)
                ori.b   #8,var_2(a6)
                bset    #7,var_2(a6)

loc_F4A0E:                              ; CODE XREF: sub_F49B8+42↑j
                moveq   #0,d3
                movea.l #$FF02C8,a2
                moveq   #0,d2

loc_F4A18:                              ; CODE XREF: sub_F49B8+F4↓j
                pea     (3).w
                clr.l   -(sp)
                jsr     (a3)
                move.w  d0,2(a2)
                move.l  d2,d0
                moveq   #$C,d1
                jsr     Math_Divide
                move.w  d0,4(a2)
                subq.l  #2,sp
                move.w  var_2(a6),-(sp)
                move.w  ($FF032C).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     ($23).w
                clr.l   -(sp)
                jsr     (a3)
                addq.l  #8,sp
                ext.l   d0
                lsl.l   #4,d0
                move.w  ($FF032A).l,d1
                ext.l   d1
                add.l   d1,d0
                addi.l  #$140,d0
                move.l  d0,-(sp)
                pea     ($23).w
                clr.l   -(sp)
                jsr     (a3)
                addq.l  #8,sp
                ext.l   d0
                move.l  d4,d1
                jsr     Math_Multiply_u32
                lsl.l   #4,d0
                move.w  ($FF0328).l,d1
                ext.l   d1
                sub.l   d0,d1
                move.l  d1,-(sp)
                move.w  2(a2),d0
                lsl.w   #2,d0
                movea.l #rom_intro_sega_logo_sprites_question,a0
                move.l  (a0,d0.w),-(sp)
                jsr     LoadSpriteTile
                lea     $1C(sp),sp
                move.w  d0,(a2)
                moveq   #$F,d0
                add.l   d0,d2
                addq.l  #8,a2
                addq.l  #1,d3
                moveq   #$C,d0
                cmp.l   d3,d0
                bgt.w   loc_F4A18
                movem.l var_18(a6),d2-d4/a2-a3
                unlk    a6
                rts
; End of function sub_F49B8

; SOFTLOCKED on intro sequence here

; =============== S U B R O U T I N E =======================================
sub_F4ABA:                              ; CODE XREF: IntroCutscene_SegaLogo+C4↑p
                                        ; DATA XREF: ROM:0009B220↑o
                movem.l d2/a2,-(sp)
                moveq   #0,d2
                movea.l #$FF02C8,a2

loc_F4AC6:                              ; CODE XREF: sub_F4ABA+22↓j
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                addq.l  #4,sp
                addq.l  #8,a2
                addq.l  #1,d2
                moveq   #$C,d0
                cmp.l   d2,d0
                bgt.s   loc_F4AC6
                movem.l (sp)+,d2/a2
                rts

; End of function sub_F4ABA


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

Intro_unknown:

var_1C          = -$1C
var_2           = -2
arg_0           =  8
arg_4           =  $C

                link    a6,#-4
                movem.l d2-d4/a2-a4,-(sp)
                move.l  arg_4(a6),d2
                move.l  arg_0(a6),d4
                move.w  (word_9BC18).l,var_2(a6)
                moveq   #1,d0
                cmp.l   d4,d0
                bne.s   loc_F4B14
                andi.b  #$E7,var_2(a6)
                ori.b   #8,var_2(a6)
                bset    #7,var_2(a6)

loc_F4B14:                              ; CODE XREF: Intro_unknown+1C↑j
                move.w  d2,d0
                lsl.w   #4,d0
                add.w   d0,($FF0328).l
                moveq   #0,d3
                movea.l #$FF02C8,a2
                movea.l #off_9BC26,a4
                movea.l #word_9BC46,a3

loc_F4B32:                              ; CODE XREF: Intro_unknown+144↓j
                tst.w   2(a2)
                bge.w   loc_F4BBC
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                move.w  #3,2(a2)
                move.w  2(a3),4(a2)
                subq.l  #2,sp
                move.w  var_2(a6),-(sp)
                move.w  ($FF032C).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     ($23).w
                clr.l   -(sp)
                jsr     Util_RandomInRange
                addq.l  #8,sp
                ext.l   d0
                lsl.l   #4,d0
                move.w  ($FF032A).l,d1
                ext.l   d1
                add.l   d1,d0
                addi.l  #$140,d0
                move.l  d0,-(sp)
                pea     ($23).w
                clr.l   -(sp)
                jsr     Util_RandomInRange
                addq.l  #8,sp
                ext.l   d0
                move.l  d4,d1
                jsr     Math_Multiply_u32
                lsl.l   #4,d0
                move.w  ($FF0328).l,d1
                ext.l   d1
                sub.l   d0,d1
                move.l  d1,-(sp)
                move.l  (a4),-(sp)
                jsr     LoadSpriteTile
                lea     $18(sp),sp
                move.w  d0,(a2)
                bra.s   loc_F4C20
; ---------------------------------------------------------------------------

loc_F4BBC:                              ; CODE XREF: Intro_unknown+52↑j
                move.w  2(a2),d0
                lsl.w   #2,d0
                movea.l #word_9BC2A,a0
                move.l  (a0,d0.w),d2
                moveq   #$FFFFFFFF,d0
                cmp.l   d4,d0
                bne.s   loc_F4BD4
                neg.l   d2

loc_F4BD4:                              ; CODE XREF: Intro_unknown+EC↑j
                subq.l  #2,sp
                move.w  var_2(a6),-(sp)
                clr.l   -(sp)
                clr.l   -(sp)
                move.l  d2,d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                move.w  2(a2),d0
                lsl.w   #2,d0
                movea.l #rom_intro_sega_logo_sprites_question,a0
                move.l  (a0,d0.w),-(sp)
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                lea     $18(sp),sp
                subq.w  #1,4(a2)
                bpl.s   loc_F4C20
                subq.w  #1,2(a2)
                move.w  2(a2),d0
                lsl.w   #2,d0
                movea.l #dword_9BC3C,a0
                move.w  (a0,d0.w),4(a2)

loc_F4C20:                              ; CODE XREF: Intro_unknown+D6↑j
                                        ; Intro_unknown+124↑j
                addq.l  #8,a2
                addq.l  #1,d3
                moveq   #$C,d0
                cmp.l   d3,d0
                bgt.w   loc_F4B32
                movem.l var_1C(a6),d2-d4/a2-a4
                unlk    a6
                rts
; End of function Intro_unknown


; =============== S U B R O U T I N E =======================================
; SOFTLOCKED on intro sequence here

sub_F4C36:

arg_0           =  4
arg_4           =  8
arg_8           =  $C

                movem.l d2-d4/a2-a5,-(sp)
                move.l  $1C+arg_4(sp),d2
                move.l  $1C+arg_0(sp),d3
                move.l  $1C+arg_8(sp),d4
                movea.l #$FF02C8,a3
                movea.l #$FF032C,a4
                movea.l #$FF032A,a5
                move.w  d3,d0
                lsl.w   #4,d0
                move.w  d0,($FF0328).l
                move.w  d2,d0
                lsl.w   #4,d0
                move.w  d0,(a5)
                move.w  d4,d0
                lsl.w   #4,d0
                move.w  d0,(a4)
                clr.w   2(a3)
                move.w  #6,4(a3)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.w  (a4),d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (a5),d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF0328).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (rom_intro_sprite_array).l,-(sp)
                jsr     LoadSpriteTile
                lea     $14(sp),sp
                move.w  d0,($FF02C8).l
                moveq   #1,d3
                movea.l a3,a2
                addq.l  #8,a2
                moveq   #6,d2

loc_F4CB4:                              ; CODE XREF: sub_F4C36+C2↓j
                move.w  #5,2(a2)
                move.w  d2,4(a2)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.w  (a4),d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (a5),d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF0328).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     (rom_sprite_blank).l
                jsr     LoadSpriteTile
                lea     $14(sp),sp
                move.w  d0,(a2)
                addq.l  #6,d2
                addq.l  #8,a2
                addq.l  #1,d3
                moveq   #5,d0
                cmp.l   d3,d0
                bgt.s   loc_F4CB4
                movem.l (sp)+,d2-d4/a2-a5
                rts
; End of function sub_F4C36


; =============== S U B R O U T I N E =======================================


sub_F4D00:                              ; CODE XREF: IntroCutscene_Prologue+138↑p
                                        ; DATA XREF: ROM:0009ADA8↑o
                movem.l d2/a2,-(sp)
                moveq   #0,d2
                movea.l #$FF02C8,a2

loc_F4D0C:                              ; CODE XREF: sub_F4D00+22↓j
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                addq.l  #4,sp
                addq.l  #8,a2
                addq.l  #1,d2
                moveq   #5,d0
                cmp.l   d2,d0
                bgt.s   loc_F4D0C
                movem.l (sp)+,d2/a2
                rts
; End of function sub_F4D00


; =============== S U B R O U T I N E =======================================

sub_F4D2A:                              ; DATA XREF: ROM:0009AD34↑o

arg_0           =  4
arg_4           =  8

                movem.l d2-d3/a2,-(sp)
                move.l  $C+arg_0(sp),d2
                move.l  $C+arg_4(sp),d3
                move.w  d2,d0
                lsl.w   #4,d0
                add.w   d0,($FF0328).l
                move.w  d3,d0
                lsl.w   #4,d0
                add.w   d0,($FF032A).l
                moveq   #0,d2
                movea.l #$FF02C8,a2

loc_F4D52:                              ; CODE XREF: sub_F4D2A+CA↓j
                cmpi.w  #5,2(a2)
                ble.s   loc_F4DAA
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                clr.w   2(a2)
                move.w  #6,4(a2)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.w  ($FF032C).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF032A).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF0328).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (rom_intro_sprite_array).l,-(sp)
                jsr     LoadSpriteTile
                lea     $18(sp),sp
                move.w  d0,(a2)
                bra.s   loc_F4DEC
; ---------------------------------------------------------------------------

loc_F4DAA:                              ; CODE XREF: sub_F4D2A+2E↑j
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                clr.l   -(sp)
                pea     (off_10).w
                pea     (off_10).w
                move.w  2(a2),d0
                lsl.w   #2,d0
                movea.l #rom_intro_sprite_array,a0
                move.l  (a0,d0.w),-(sp)
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                lea     $18(sp),sp
                subq.w  #1,4(a2)
                bpl.s   loc_F4DEC
                addq.w  #1,2(a2)
                move.w  #6,4(a2)

loc_F4DEC:                              ; CODE XREF: sub_F4D2A+7E↑j
                                        ; sub_F4D2A+B6↑j
                addq.l  #8,a2
                addq.l  #1,d2
                moveq   #5,d0
                cmp.l   d2,d0
                bgt.w   loc_F4D52
                movem.l (sp)+,d2-d3/a2
                rts
; End of function sub_F4D2A


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

; SOFTLOCKED on intro sequence here (lasers started to appear)

sub_F4DFE:

var_20          = -$20
var_4           = -4
var_2           = -2
arg_2           =  $A
arg_6           =  $E
arg_8           =  $10

                link    a6,#-4
                movem.l d2-d4/a2-a5,-(sp)
                move.l  arg_8(a6),d4
                movea.l #$FF0336,a4
                movea.l #$FF0332,a5
                movea.l #s_level_tile_working_data,a2
                move.l  a2,-(sp)
                jsr     VDP_LoadToVRAM_Unknown2
                pea     var_4(a6)
                jsr     sub_F3FE6
                move.w  2(a2),d0
                add.w   arg_2(a6),d0
                lsl.w   #4,d0
                move.w  d0,($FF0330).l
                move.w  arg_6(a6),d0
                lsl.w   #4,d0
                move.w  d0,(a5)
                move.w  d4,($FF0334).l
                clr.w   ($FF032E).l
                clr.w   2(a4)
                move.w  #3,4(a4)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.l  d4,-(sp)
                move.w  (a5),d0
                ext.l   d0
                move.w  var_2(a6),d1
                ext.l   d1
                lsl.l   #4,d1
                sub.l   d1,d0
                move.l  d0,-(sp)
                move.w  ($FF0330).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_9BC62).l,-(sp)
                jsr     LoadSpriteTile
                move.w  d0,($FF0336).l
                pea     ($67).w
                jsr     GEMS_StartSong
                lea     $20(sp),sp
                moveq   #1,d3
                movea.l a4,a2
                addq.l  #8,a2
                lea     var_2(a6),a3
                moveq   #3,d2

loc_F4EAC:                              ; CODE XREF: sub_F4DFE+F6↓j
                move.w  #7,2(a2)
                move.w  d2,4(a2)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.l  d4,-(sp)
                move.w  (a5),d0
                ext.l   d0
                move.w  (a3),d1
                ext.l   d1
                lsl.l   #4,d1
                sub.l   d1,d0
                move.l  d0,-(sp)
                move.w  ($FF0330).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     (rom_sprite_blank).l
                jsr     LoadSpriteTile
                lea     $14(sp),sp
                move.w  d0,(a2)
                addq.l  #3,d2
                addq.l  #8,a2
                addq.l  #1,d3
                moveq   #4,d0
                cmp.l   d3,d0
                bgt.s   loc_F4EAC
                movem.l var_20(a6),d2-d4/a2-a5
                unlk    a6
                rts
; End of function sub_F4DFE


; =============== S U B R O U T I N E =======================================

; SOFTLOCKED here on intro movie

sub_F4F00:                              ; CODE XREF: IntroCutscene_Prologue+132↑p
                movem.l d2/a2,-(sp)
                moveq   #0,d2
                movea.l #$FF0336,a2

loc_F4F0C:                              ; CODE XREF: sub_F4F00+22↓j
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                addq.l  #4,sp
                addq.l  #8,a2
                addq.l  #1,d2
                moveq   #4,d0
                cmp.l   d2,d0
                bgt.s   loc_F4F0C
                movem.l (sp)+,d2/a2
                rts
; End of function sub_F4F00


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

sub_F4F2A:                              ; DATA XREF: ROM:0009A744↑o
                                        ; ROM:0009A768↑o

var_18          = -$18
var_4           = -4
var_2           = -2
arg_0           =  8

                link    a6,#-4
                movem.l d2-d3/a2-a4,-(sp)
                move.l  arg_0(a6),d2
                movea.l #$FF0334,a4
                pea     var_4(a6)
                jsr     sub_F3FE6
                addq.l  #4,sp
                move.w  d2,d0
                lsl.w   #4,d0
                add.w   d0,($FF0330).l
                addq.w  #1,($FF032E).l
                tst.l   d2
                bne.s   loc_F4F68
                move.w  (a4),d0
                ext.l   d0
                bge.s   loc_F4F64
                addq.l  #1,d0

loc_F4F64:                              ; CODE XREF: sub_F4F2A+36↑j
                asr.l   #1,d0
                move.w  d0,(a4)

loc_F4F68:                              ; CODE XREF: sub_F4F2A+30↑j
                moveq   #0,d2
                movea.l #$FF0336,a2
                lea     var_2(a6),a3

loc_F4F74:                              ; CODE XREF: sub_F4F2A+112↓j
                cmpi.w  #7,2(a2)
                ble.s   loc_F4FDA
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                clr.w   2(a2)
                move.w  #3,4(a2)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.w  (a4),d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF0332).l,d0
                ext.l   d0
                move.w  (a3),d1
                ext.l   d1
                lsl.l   #4,d1
                sub.l   d1,d0
                move.l  d0,-(sp)
                move.w  ($FF0330).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_9BC62).l,-(sp)
                jsr     LoadSpriteTile
                move.w  d0,(a2)
                pea     ($67).w
                jsr     GEMS_StartSong
                lea     $1C(sp),sp
                bra.s   loc_F5034
; ---------------------------------------------------------------------------

loc_F4FDA:                              ; CODE XREF: sub_F4F2A+50↑j
                move.w  ($FF032E).l,d0
                ext.l   d0
                moveq   #$14,d1
                jsr     Math_Divide
                move.l  d0,d3
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                clr.l   -(sp)
                move.l  d3,d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                moveq   #7,d0
                sub.l   d3,d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                move.w  2(a2),d0
                lsl.w   #2,d0
                movea.l #off_9BC62,a0
                move.l  (a0,d0.w),-(sp)
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     LoadTile_RequestedFromMemoryQuestion
                lea     $18(sp),sp
                subq.w  #1,4(a2)
                bpl.s   loc_F5034
                addq.w  #1,2(a2)
                move.w  #3,4(a2)

loc_F5034:                              ; CODE XREF: sub_F4F2A+AE↑j
                                        ; sub_F4F2A+FE↑j
                addq.l  #8,a2
                addq.l  #1,d2
                moveq   #4,d0
                cmp.l   d2,d0
                bgt.w   loc_F4F74
                movem.l var_18(a6),d2-d3/a2-a4
                unlk    a6
                rts
; End of function sub_F4F2A


; =============== S U B R O U T I N E =======================================


sub_F504A:

arg_0           =  4
arg_4           =  8
arg_8           =  $C

                movem.l d2-d4/a2-a5,-(sp)
                move.l  $1C+arg_4(sp),d2
                move.l  $1C+arg_0(sp),d3
                move.l  $1C+arg_8(sp),d4
                movea.l #$FF02C8,a3
                movea.l #$FF032C,a4
                movea.l #$FF032A,a5
                move.w  d3,d0
                lsl.w   #4,d0
                move.w  d0,($FF0328).l
                move.w  d2,d0
                lsl.w   #4,d0
                move.w  d0,(a5)
                move.w  d4,d0
                lsl.w   #4,d0
                move.w  d0,(a4)
                clr.w   ($FF032E).l
                clr.w   2(a3)
                move.w  #3,4(a3)
                clr.w   6(a3)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.w  (a4),d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (a5),d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF0328).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     (byte_A19D4).l
                jsr     LoadSpriteTile
                lea     $14(sp),sp
                move.w  d0,($FF02C8).l
                moveq   #1,d3
                movea.l a3,a2
                addq.l  #8,a2
                moveq   #3,d2

loc_F50D2:                              ; CODE XREF: sub_F504A+D0↓j
                move.w  #$A,2(a2)
                move.w  d2,4(a2)
                clr.w   6(a2)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.w  (a4),d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (a5),d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF0328).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     (rom_sprite_blank).l
                jsr     LoadSpriteTile
                lea     $14(sp),sp
                move.w  d0,(a2)
                addq.l  #3,d2
                addq.l  #8,a2
                addq.l  #1,d3
                moveq   #7,d0
                cmp.l   d3,d0
                bge.s   loc_F50D2
                movem.l (sp)+,d2-d4/a2-a5
                rts
; End of function sub_F504A


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

IntroCutscene_UnknownLoadPaletteData_SubFunc:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_question+AC↓p
                                        ; IntroCutscene_UnknownLoadPaletteData_question+1D8↓p

var_1C          = -$1C
var_2           = -2
arg_0           =  8
arg_4           =  $C

                link    a6,#-4
                movem.l d2-d4/a2-a4,-(sp)
                move.l  arg_4(a6),d2
                move.l  arg_0(a6),d3
                movea.l #LoadTile_RequestedFromMemoryQuestion,a3
                movea.l #$FF02C8,a4
                move.w  (word_9BC18).l,var_2(a6)
                move.w  d3,d0
                lsl.w   #4,d0
                add.w   d0,($FF0328).l
                move.w  d2,d0
                lsl.w   #4,d0
                add.w   d0,($FF032A).l
                addq.w  #1,($FF032E).l
                addq.w  #1,($FF02CE).l
                move.w  ($FF02CE).l,d0
                ext.l   d0
                bge.s   loc_F5172
                addq.l  #3,d0

loc_F5172:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+4C↑j
                asr.l   #2,d0
                andi.l  #3,d0
                moveq   #3,d1
                cmp.l   d1,d0
                bhi.s   loc_F51EE
                add.l   d0,d0
                move.w  off_F518A(pc,d0.l),d0
                jmp     off_F518A(pc,d0.w)
; ---------------------------------------------------------------------------
off_F518A:      dc.w loc_F5192-*        ; DATA XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+60↑r
                                        ; IntroCutscene_UnknownLoadPaletteData_SubFunc:off_F518A↓o ...
                dc.w loc_F51C8-off_F518A
                dc.w loc_F51AE-off_F518A
                dc.w loc_F51BC-off_F518A
; ---------------------------------------------------------------------------

loc_F5192:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+98↓j
                                        ; DATA XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc:off_F518A↑o
                subq.l  #2,sp
                move.w  var_2(a6),-(sp)
                clr.l   -(sp)
                move.l  d2,d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                move.l  d3,d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                pea     (byte_A19D4).l
                bra.s   loc_F51E2
; ---------------------------------------------------------------------------

loc_F51AE:                              ; DATA XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+6C↑o
                andi.b  #$E7,var_2(a6)
                ori.b   #$10,var_2(a6)
                bra.s   loc_F5192
; ---------------------------------------------------------------------------

loc_F51BC:                              ; DATA XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+6E↑o
                andi.b  #$E7,var_2(a6)
                ori.b   #8,var_2(a6)

loc_F51C8:                              ; DATA XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+6A↑o
                subq.l  #2,sp
                move.w  var_2(a6),-(sp)
                clr.l   -(sp)
                move.l  d2,d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                move.l  d3,d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                pea     (byte_A19DC).l

loc_F51E2:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+8A↑j
                move.w  (a4),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     (a3)
                lea     $18(sp),sp

loc_F51EE:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+5C↑j
                moveq   #1,d4
                movea.l #$FF02D0,a2

loc_F51F6:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+1BC↓j
                cmpi.w  #$A,2(a2)
                ble.s   loc_F5260
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                clr.w   2(a2)
                move.w  #3,4(a2)
                move.w  ($FF032E).l,d0
                ext.l   d0
                moveq   #5,d1
                jsr     sub_FF9A2
                move.w  d0,6(a2)
                subq.l  #2,sp
                move.w  var_2(a6),-(sp)
                move.w  ($FF032C).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF032A).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF0328).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_9BC82).l,-(sp)
                jsr     LoadSpriteTile
                lea     $18(sp),sp
                move.w  d0,(a2)
                bra.s   loc_F52D6
; ---------------------------------------------------------------------------

loc_F5260:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+DA↑j
                move.w  6(a2),d0
                ext.l   d0
                moveq   #4,d1
                cmp.l   d1,d0
                bhi.s   loc_F5296
                add.l   d0,d0
                move.w  off_F5276(pc,d0.l),d0
                jmp     off_F5276(pc,d0.w)
; ---------------------------------------------------------------------------
off_F5276:      dc.w loc_F5280-*        ; DATA XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+14C↑r
                                        ; IntroCutscene_UnknownLoadPaletteData_SubFunc:off_F5276↓o ...
                dc.w loc_F5286-off_F5276
                dc.w loc_F528A-off_F5276
                dc.w loc_F528E-off_F5276
                dc.w loc_F5292-off_F5276
; ---------------------------------------------------------------------------

loc_F5280:                              ; DATA XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc:off_F5276↑o
                moveq   #0,d3

loc_F5282:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+166↓j
                                        ; IntroCutscene_UnknownLoadPaletteData_SubFunc+16A↓j
                moveq   #$FFFFFFFE,d2
                bra.s   loc_F5296
; ---------------------------------------------------------------------------

loc_F5286:                              ; DATA XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+156↑o
                moveq   #1,d3
                bra.s   loc_F5282
; ---------------------------------------------------------------------------

loc_F528A:                              ; DATA XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+158↑o
                moveq   #$FFFFFFFF,d3
                bra.s   loc_F5282
; ---------------------------------------------------------------------------

loc_F528E:                              ; DATA XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+15A↑o
                moveq   #1,d3
                bra.s   loc_F5294
; ---------------------------------------------------------------------------

loc_F5292:                              ; DATA XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+15C↑o
                moveq   #$FFFFFFFF,d3

loc_F5294:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+16E↑j
                moveq   #0,d2

loc_F5296:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+148↑j
                                        ; IntroCutscene_UnknownLoadPaletteData_SubFunc+162↑j
                subq.l  #2,sp
                move.w  var_2(a6),-(sp)
                clr.l   -(sp)
                move.l  d2,d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                move.l  d3,d0
                lsl.l   #4,d0
                move.l  d0,-(sp)
                move.w  2(a2),d0
                lsl.w   #2,d0
                movea.l #off_9BC82,a0
                move.l  (a0,d0.w),-(sp)
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     (a3)
                lea     $18(sp),sp
                subq.w  #1,4(a2)
                bpl.s   loc_F52D6
                addq.w  #1,2(a2)
                move.w  #3,4(a2)

loc_F52D6:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_SubFunc+13C↑j
                                        ; IntroCutscene_UnknownLoadPaletteData_SubFunc+1A8↑j
                addq.l  #8,a2
                addq.l  #1,d4
                moveq   #7,d0
                cmp.l   d4,d0
                bge.w   loc_F51F6
                movem.l var_1C(a6),d2-d4/a2-a4
                unlk    a6
                rts
; End of function IntroCutscene_UnknownLoadPaletteData_SubFunc

; SOFTLOCKED at the final fadeout of the intro sequence

; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

IntroCutscene_UnknownLoadPaletteData_question:

var_7C          = -$7C
var_60          = -$60
var_40          = -$40
var_22          = -$22
var_20          = -$20
arg_0           =  8

                link    a6,#-$60
                movem.l d2-d4/a2-a5,-(sp)
                move.l  arg_0(a6),d4
                lea     var_60(a6),a5
                jsr     VBlankMutex_Lock
                pea     var_20(a6)
                pea     (off_10).w
                pea     (off_30).w
                jsr     VDP_CRAMReadColours
                pea     (7).w
                pea     var_60(a6)
                jsr     VDP_CRAMReadOneTo
                addq.l  #8,sp
                moveq   #1,d2
                move.w  d2,d0
                add.w   d0,d0
                lea     var_22(a6,d0.w),a0
                movea.l a0,a2
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a5,d0.l),a0
                movea.l a0,a3

loc_F533C:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_question+A6↓j
                movea.l a3,a1
                addq.l  #2,a3
                lea     var_60(a6),a0
                move.w  (a0)+,(a1)+
                move.b  1(a2),d0
                andi.b  #$F,d0
                addq.b  #1,d0
                andi.b  #$F,d0
                andi.b  #$F0,1(a2)
                or.b    d0,1(a2)
                move.b  1(a2),d0
                andi.b  #$F0,d0
                addi.b  #$10,d0
                andi.b  #$F0,d0
                andi.b  #$F,1(a2)
                or.b    d0,1(a2)
                move.b  (a2),d0
                andi.b  #$F,d0
                addq.b  #1,d0
                andi.b  #$F,d0
                andi.b  #$F0,(a2)
                or.b    d0,(a2)
                addq.l  #2,a2
                addq.w  #1,d2
                cmpi.w  #$10,d2
                blt.s   loc_F533C
                clr.l   -(sp)
                clr.l   -(sp)
                bsr.w   IntroCutscene_UnknownLoadPaletteData_SubFunc
                lea     $14(sp),sp
                moveq   #1,d3
                bra.w   loc_F54CE
; ---------------------------------------------------------------------------

loc_F53A6:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_question+1E8↓j
                clr.w   d2
                move.w  d2,d0
                add.w   d0,d0
                lea     var_20(a6,d0.w),a0
                movea.l a0,a2
                move.w  d2,d0
                ext.l   d0
                add.l   d0,d0
                lea     (a5,d0.l),a0
                movea.l a0,a3
                move.w  d2,d0
                add.w   d0,d0
                lea     var_40(a6,d0.w),a0
                movea.l a0,a4

loc_F53C8:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_question+1B8↓j
                move.b  1(a3),d0
                andi.l  #$F,d0
                move.b  1(a2),d1
                andi.l  #$F,d1
                sub.l   d1,d0
                move.w  d3,d1
                ext.l   d1
                jsr     Math_Multiply_u32
                move.l  d4,d1
                jsr     Math_Divide
                move.b  1(a2),d1
                andi.l  #$F,d1
                add.l   d1,d0
                andi.l  #$F,d0
                andi.b  #$F0,1(a4)
                or.b    d0,1(a4)
                moveq   #0,d0
                move.b  1(a3),d0
                lsr.l   #4,d0
                andi.l  #$F,d0
                moveq   #0,d1
                move.b  1(a2),d1
                lsr.l   #4,d1
                andi.l  #$F,d1
                sub.l   d1,d0
                move.w  d3,d1
                ext.l   d1
                jsr     Math_Multiply_u32
                move.l  d4,d1
                jsr     Math_Divide
                moveq   #0,d1
                move.b  1(a2),d1
                lsr.l   #4,d1
                andi.l  #$F,d1
                add.l   d1,d0
                andi.l  #$F,d0
                lsl.l   #4,d0
                andi.b  #$F,1(a4)
                or.b    d0,1(a4)
                move.b  (a3),d0
                andi.l  #$F,d0
                move.b  (a2),d1
                andi.l  #$F,d1
                sub.l   d1,d0
                move.w  d3,d1
                ext.l   d1
                jsr     Math_Multiply_u32
                move.l  d4,d1
                jsr     Math_Divide
                move.b  (a2),d1
                andi.l  #$F,d1
                add.l   d1,d0
                andi.l  #$F,d0
                andi.b  #$F0,(a4)
                or.b    d0,(a4)
                addq.l  #2,a4
                addq.l  #2,a3
                addq.l  #2,a2
                addq.w  #1,d2
                cmpi.w  #$10,d2
                blt.w   loc_F53C8
                jsr     VBlankMutex_Lock
                pea     var_40(a6)
                pea     (off_10).w
                pea     (off_30).w
                jsr     VDP_CRAMWriteColours
                clr.l   -(sp)
                clr.l   -(sp)
                bsr.w   IntroCutscene_UnknownLoadPaletteData_SubFunc
                lea     $14(sp),sp
                addq.w  #1,d3

loc_F54CE:                              ; CODE XREF: IntroCutscene_UnknownLoadPaletteData_question+B6↑j
                move.w  d3,d0
                ext.l   d0
                cmp.l   d4,d0
                blt.w   loc_F53A6
                jsr     VBlankMutex_Lock
                move.l  a5,-(sp)
                pea     (off_10).w
                pea     (off_30).w
                jsr     VDP_CRAMWriteColours
                movem.l var_7C(a6),d2-d4/a2-a5
                unlk    a6
                rts
; End of function IntroCutscene_UnknownLoadPaletteData_question


; =============== S U B R O U T I N E =======================================

; NO SOFTLOCK during intro sequence

sub_F54F8:                              ; CODE XREF: IntroCutscene_Prologue+13E↑p
                movem.l d2/a2,-(sp)
                moveq   #0,d2
                movea.l #$FF02C8,a2

loc_F5504:                              ; CODE XREF: sub_F54F8+22↓j
                move.w  (a2),d0
                ext.l   d0
                move.l  d0,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                addq.l  #4,sp
                addq.l  #8,a2
                addq.l  #1,d2
                moveq   #7,d0
                cmp.l   d2,d0
                bge.s   loc_F5504
                movem.l (sp)+,d2/a2
                rts
; End of function sub_F54F8

; ----- END OF INTRO MOVIE

; =============== S U B R O U T I N E =======================================


IntroCutscene_MountMobius_Unknown:                              ; CODE XREF: Cutscene_RobotnikEscape+36↑p
                                        ; Cutscene_RobotnikFallsIntoMountMobius+3E↑p

arg_0           =  4
arg_4           =  8
arg_8           =  $C

                movem.l d2-d4/a2-a5,-(sp)
                move.l  $1C+arg_0(sp),d2
                move.l  $1C+arg_4(sp),d3
                move.l  $1C+arg_8(sp),d4
                movea.l #$FF02C8,a4
                movea.l #$FF032C,a5
                movea.l #$FF5CD4,a2
                movea.l #$FF60D4,a3
                move.w  d2,($FF0328).l
                move.w  d3,($FF032A).l
                move.w  d4,(a5)
                clr.w   ($FF0356).l
                move.w  #$20,($FF0358).l ; ' '
                movea.l a2,a0
                movea.l #dword_A13A8,a1
                moveq   #7,d0

loc_F5570:                              ; CODE XREF: IntroCutscene_MountMobius_Unknown+50↓j
                move.l  (a1)+,(a0)+
                dbf     d0,loc_F5570
                clr.w   2(a4)
                move.w  #6,4(a4)
                move.w  #$D000,6(a4)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.w  (a5),d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF032A).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF0328).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_9BCAE).l,-(sp)
                jsr     LoadSpriteTile
                lea     $14(sp),sp
                move.w  d0,($FF02C8).l
                moveq   #1,d2
                movea.l a4,a2
                addq.l  #8,a2
                moveq   #6,d3

loc_F55C6:                              ; CODE XREF: IntroCutscene_MountMobius_Unknown+EC↓j
                move.w  #5,2(a2)
                move.w  d3,4(a2)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.w  (a5),d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF032A).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  ($FF0328).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                pea     (rom_sprite_blank).l
                jsr     LoadSpriteTile
                lea     $14(sp),sp
                move.w  d0,(a2)
                addq.l  #6,d3
                addq.l  #8,a2
                addq.l  #1,d2
                moveq   #$C,d0
                cmp.l   d2,d0
                bgt.s   loc_F55C6
                moveq   #0,d2
                movea.l a3,a2

loc_F5614:                              ; CODE XREF: IntroCutscene_MountMobius_Unknown+15A↓j
                move.w  #2,2(a2)
                pea     (6).w
                clr.l   -(sp)
                jsr     Util_RandomInRange
                move.w  d0,4(a2)
                subq.l  #2,sp
                move.w  (word_9BC18).l,-(sp)
                move.w  (a5),d0
                ext.l   d0
                addi.l  #$20,d0 ; ' '
                move.l  d0,-(sp)
                pea     (dword_AA0).w
                pea     (off_64).w
                pea     ($FFFFFF9C).w
                jsr     Util_RandomInRange
                addq.l  #8,sp
                ext.l   d0
                lsl.l   #4,d0
                move.w  ($FF0328).l,d1
                ext.l   d1
                add.l   d1,d0
                move.l  d0,-(sp)
                pea     (rom_sprite_blank).l
                jsr     LoadSpriteTile
                lea     $1C(sp),sp
                move.w  d0,(a2)
                addq.l  #8,a2
                addq.l  #1,d2
                moveq   #$A,d0
                cmp.l   d2,d0
                bgt.s   loc_F5614
                movem.l (sp)+,d2-d4/a2-a5
                rts
; End of function IntroCutscene_MountMobius_Unknown


