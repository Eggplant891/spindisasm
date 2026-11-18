; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

MainMenu_Run:                              ; CODE XREF: Frontend_MainLoop+16↑p

var_14          = -$14
var_8           = -8
var_4           = -4
arg_0           =  8

                link    a6,#-8
                movem.l d2-d3/a2,-(sp)
                movea.l #AnimSequence_Begin,a2
                move.l  (dword_FFAC0).l,var_4(a6)
                move.l  (dword_FFAC4).l,var_8(a6)
                pea     ($FFFFFFFF).w
                jsr     VDP_Mutex
                jsr     VBlankMutex_Lock
                jsr     VDP_InitialiseRegisters
                clr.l   -(sp)
                clr.l   -(sp)
                jsr     VDP_ConfigureModeRegister3
                pea     var_4(a6)
                jsr     LoadToVRAM_Unknown_1
                pea     var_8(a6)
                jsr     VDP_LoadToVRAM_Unknown1
                pea     (rom_main_menu_tileset).l
                jsr     LoadCompressedOrUncompressedTiles
                move.w  (word_9936E).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (word_9936C).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_99370).l,-(sp)
                jsr     LoadTileLayoutToPlaneB
                move.w  (word_99376).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.w  (word_99374).l,d0
                ext.l   d0
                move.l  d0,-(sp)
                move.l  (off_99378).l,-(sp)
                jsr     LoadTileLayoutToPlaneA
                lea     $30(sp),sp
                pea     (Pal_9BD38).l
                jsr     Sequencer_UploadPalleteToVDP     ; void Sequencer_UploadPalleteToVDP(short *palette);
                                        ; Loads a palette to the base of CRAM.
                                        ; palette[0] is the # of bytes; palette[1..palette[0]] is the actual palette.
                subq.l  #2,sp
                move.w  (rom_sprite_flags_none).l,-(sp)
                pea     ($1E0).w
                pea     (unk_C00).w
                pea     (unk_8E0).w
                pea     (off_9D0FA).l
                jsr     LoadSpriteTile
                lea     $18(sp),sp
                move.l  d0,d3
                jsr     VDP_TurnDisplayOn
                tst.l   arg_0(a6)
                bne.s   loc_F2F24
                pea     ($FFFFFFFF).w
                jsr     Sequencer_UnsetFlags_ReturnNewFlags
                pea     ($F0).w
                pea     (rom_anim_sequence_main_menu_entrance).l
                jsr     (a2)
                lea     $C(sp),sp
                move.l  d0,d2
                bra.s   loc_F2F2A
; ---------------------------------------------------------------------------

loc_F2F24:                              ; CODE XREF: MainMenu_Run+DE↑j
                move.l  #$80,d2

loc_F2F2A:                              ; CODE XREF: MainMenu_Run+FC↑j
                jsr     VBlankMutex_Lock
                tst.l   d2
                beq.s   loc_F2F5C
                pea     var_4(a6)
                jsr     LoadToVRAM_Unknown_1
                pea     var_8(a6)
                jsr     VDP_LoadToVRAM_Unknown1
                jsr     GEMS_StopAll
                clr.l   -(sp)
                pea     (rom_anim_sequence_main_menu_instant_entrance).l
                jsr     (a2)
                lea     $10(sp),sp

loc_F2F5C:                              ; CODE XREF: MainMenu_Run+10C↑j
                jsr     MainMenu_PaletteCyclingRoutine(pc)
                nop
                move.l  d0,d2
                jsr     GEMS_StopAll
                clr.l   -(sp)
                pea     (rom_anim_sequence_main_menu_exit).l
                jsr     (a2)
                move.l  d3,-(sp)
                jsr     Sequencer_UpdateVDPSpriteData
                jsr     VDP_TurnDisplayOff
                clr.l   -(sp)
                jsr     VDP_Mutex
                move.l  d2,d0
                movem.l var_14(a6),d2-d3/a2
                unlk    a6
                rts
; End of function MainMenu_Run


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

MainMenu_PaletteCyclingRoutine:                              ; CODE XREF: MainMenu_Run:loc_F2F5C↑p

var_20          = -$20
var_4           = -4
var_2           = -2

                link    a6,#-4
                movem.l d2-d4/a2-a5,-(sp)
                movea.l #sub_F3148,a2
                movea.l #VDP_CRAMWriteOneTo,a3
                movea.l #VDP_CRAMWriteColours,a4
                lea     var_4(a6),a5
                clr.w   d2
                moveq   #1,d3
                moveq   #$E,d0
                andi.b  #$F0,var_2+1(a6)
                or.b    d0,var_2+1(a6)
                andi.l  #$F,d0
                lsl.l   #4,d0
                andi.b  #$F,var_2+1(a6)
                or.b    d0,var_2+1(a6)
                andi.l  #$FF,d0
                lsr.l   #4,d0
                andi.l  #$F,d0
                andi.b  #$F0,var_2(a6)
                or.b    d0,var_2(a6)
                andi.b  #$F0,(a5)
                ori.b   #8,(a5)
                moveq   #2,d0
                andi.b  #$F0,1(a5)
                or.b    d0,1(a5)
                andi.l  #$F,d0
                lsl.l   #4,d0
                andi.b  #$F,1(a5)
                or.b    d0,1(a5)
                subq.l  #2,sp
                move.w  var_2(a6),-(sp)
                pea     ($16).w
                jsr     (a3)
                subq.l  #2,sp
                move.w  var_4(a6),-(sp)
                pea     ($17).w
                jsr     (a3)
                lea     $10(sp),sp
                move.w  #$1EF,d4
                bra.w   loc_F311E
; ---------------------------------------------------------------------------

loc_F3038:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+19A↓j
                pea     ($F).w
                jsr     Sequencer_UnsetFlags
                addq.l  #4,sp
                subq.l  #1,d0
                moveq   #9,d1
                cmp.l   d1,d0
                bhi.s   loc_F30A0
                add.l   d0,d0
                move.w  off_F3056(pc,d0.l),d0
                jmp     off_F3056(pc,d0.w)
; ---------------------------------------------------------------------------
off_F3056:      dc.w loc_F306A-*        ; DATA XREF: MainMenu_PaletteCyclingRoutine+B8↑r
                                        ; MainMenu_PaletteCyclingRoutine:off_F3056↓o ...
                dc.w loc_F3084-off_F3056
                dc.w loc_F30A0-off_F3056
                dc.w loc_F306A-off_F3056
                dc.w loc_F306A-off_F3056
                dc.w loc_F30A0-off_F3056
                dc.w loc_F30A0-off_F3056
                dc.w loc_F3084-off_F3056
                dc.w loc_F30A0-off_F3056
                dc.w loc_F3084-off_F3056
; ---------------------------------------------------------------------------

loc_F306A:                              ; DATA XREF: MainMenu_PaletteCyclingRoutine:off_F3056↑o
                                        ; MainMenu_PaletteCyclingRoutine+C6↑o ...
                moveq   #1,d3
                move.w  d2,d0
                move.l  d0,-(sp)
                pea     ($16).w
                jsr     (a2)
                addq.l  #8,sp
                subq.l  #2,sp
                move.w  var_4(a6),-(sp)
                pea     ($17).w
                bra.s   loc_F309C
; ---------------------------------------------------------------------------

loc_F3084:                              ; DATA XREF: MainMenu_PaletteCyclingRoutine+C2↑o
                                        ; MainMenu_PaletteCyclingRoutine+CE↑o ...
                moveq   #2,d3
                move.w  d2,d0
                move.l  d0,-(sp)
                pea     ($17).w
                jsr     (a2)
                addq.l  #8,sp
                subq.l  #2,sp
                move.w  var_4(a6),-(sp)
                pea     ($16).w

loc_F309C:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+EC↑j
                jsr     (a3)
                addq.l  #8,sp

loc_F30A0:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+B4↑j
                                        ; DATA XREF: MainMenu_PaletteCyclingRoutine+C4↑o ...
                addq.w  #1,d2
                cmpi.w  #$48,d2 ; 'H'
                ble.s   loc_F30AA
                clr.w   d2

loc_F30AA:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+110↑j
                moveq   #1,d0
                cmp.l   d0,d3
                beq.s   loc_F30B8
                moveq   #2,d0
                cmp.l   d0,d3
                beq.s   loc_F30C2
                bra.s   loc_F30CE
; ---------------------------------------------------------------------------

loc_F30B8:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+118↑j
                move.w  d2,d0
                move.l  d0,-(sp)
                pea     ($16).w
                bra.s   loc_F30CA
; ---------------------------------------------------------------------------

loc_F30C2:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+11E↑j
                move.w  d2,d0
                move.l  d0,-(sp)
                pea     ($17).w

loc_F30CA:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+12A↑j
                jsr     (a2)
                addq.l  #8,sp

loc_F30CE:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+120↑j
                move.w  d2,d0
                ext.l   d0
                moveq   #6,d1
                jsr     Math_Divide
                moveq   #3,d1
                jsr     sub_FF9A2
                tst.l   d0
                beq.s   loc_F30F4
                moveq   #1,d1
                cmp.l   d1,d0
                beq.s   loc_F30FC
                moveq   #2,d1
                cmp.l   d1,d0
                beq.s   loc_F3104
                bra.s   loc_F3118
; ---------------------------------------------------------------------------

loc_F30F4:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+14E↑j
                pea     (off_9BD1A).l
                bra.s   loc_F310A
; ---------------------------------------------------------------------------

loc_F30FC:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+154↑j
                pea     (off_9BD24).l
                bra.s   loc_F310A
; ---------------------------------------------------------------------------

loc_F3104:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+15A↑j
                pea     (word_9BD2E).l

loc_F310A:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+164↑j
                                        ; MainMenu_PaletteCyclingRoutine+16C↑j
                pea     (5).w
                pea     ($11).w
                jsr     (a4)
                lea     $C(sp),sp

loc_F3118:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+15C↑j
                jsr     VBlankMutex_Lock

loc_F311E:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+9E↑j
                subq.w  #1,d4
                beq.s   loc_F3134
                pea     (off_80).w
                jsr     Sequencer_UnsetFlags
                addq.l  #4,sp
                tst.l   d0
                beq.w   loc_F3038

loc_F3134:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+18A↑j
                tst.w   d4
                beq.s   loc_F313C
                move.l  d3,d0
                bra.s   loc_F313E
; ---------------------------------------------------------------------------

loc_F313C:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+1A0↑j
                moveq   #0,d0

loc_F313E:                              ; CODE XREF: MainMenu_PaletteCyclingRoutine+1A4↑j
                movem.l var_20(a6),d2-d4/a2-a5
                unlk    a6
                rts
; End of function MainMenu_PaletteCyclingRoutine


; =============== S U B R O U T I N E =======================================

; Attributes: bp-based frame

sub_F3148:                              ; DATA XREF: MainMenu_PaletteCyclingRoutine+8↑o

var_2           = -2
arg_0           =  8
arg_6           =  $E

                link    a6,#-4
                lea     var_2(a6),a0
                moveq   #$20,d0 ; ' '
                andi.b  #$F,1(a0)
                or.b    d0,1(a0)
                andi.l  #$FF,d0
                lsr.l   #4,d0
                andi.l  #$F,d0
                andi.b  #$F0,1(a0)
                or.b    d0,1(a0)
                cmpi.w  #$24,arg_6(a6) ; '$'
                blt.s   loc_F31A4
                andi.b  #$F0,(a0)
                ori.b   #$E,(a0)
                moveq   #$A,d0
                andi.b  #$F0,1(a0)
                or.b    d0,1(a0)
                andi.l  #$F,d0
                lsl.l   #4,d0
                andi.b  #$F,1(a0)
                or.b    d0,1(a0)
                bra.s   loc_F31D6
; ---------------------------------------------------------------------------

loc_F31A4:                              ; CODE XREF: sub_F3148+32↑j
                moveq   #$E,d0
                andi.b  #$F0,1(a0)
                or.b    d0,1(a0)
                andi.l  #$F,d0
                lsl.l   #4,d0
                andi.b  #$F,1(a0)
                or.b    d0,1(a0)
                andi.l  #$FF,d0
                lsr.l   #4,d0
                andi.l  #$F,d0
                andi.b  #$F0,(a0)
                or.b    d0,(a0)

loc_F31D6:                              ; CODE XREF: sub_F3148+5A↑j
                subq.l  #2,sp
                move.w  var_2(a6),-(sp)
                move.l  arg_0(a6),-(sp)
                jsr     VDP_CRAMWriteOneTo
                unlk    a6
                rts
; End of function sub_F3148
