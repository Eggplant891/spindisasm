; ---------------------------------------------------------------------------
; Align and pad.
; input: length to align to, value to use as padding (default is 0)
; ---------------------------------------------------------------------------

align:		macro length,value
	if (narg=1)
		dcb.b (\length-(*%\length))%\length,0
	else
		dcb.b (\length-(*%\length))%\length,\value
	endc
	endm
  
pad_to_nearest_mbit: macro
	dcb.b ($200000-($100000-*))-(*), $FF
	endm

; ---------------------------------------------------------------------------
; String declarations
; Always pads the string to multiples of 2
; ---------------------------------------------------------------------------
string_def: macro
	rept narg
	dc.b \1
	shift
	endr
	dc.b 0
	align 2,$FF
	endm

; ---------------------------------------------------------------------------
; feature_default FLAG: define FLAG as 0 (the original code) unless the root
; source (spinball_modified.asm) has already set it. Shared files in src/ start
; with one of these for each feature flag they test.
; ---------------------------------------------------------------------------
feature_default: macro
	if def(\1)=0
\1 = 0
	endc
	endm

; ---------------------------------------------------------------------------
; OSD message slots. The original queue has 3 slots of $48 bytes at
; s_OSD_msg_array; FEATURE_OSD_QUEUE_EXTENDED (the greetings) adds slots 3 and
; up in a second block at s_OSD_msg_array_ext, so the RAM after the first 3
; ($FF5684 on) keeps its owners.
; OSD_MSG_BASE areg: areg = the block holding the slot at byte offset d0
;   (index*$48); add d0 to it as before. Assembles to the original movea.l
;   when the feature is off.
; OSD_MSG_NEXT areg,dreg: after a loop steps areg by $48 and increments the
;   slot index dreg, move areg to the second block when it reaches slot 3.
; ---------------------------------------------------------------------------
OSD_MSG_BASE: macro
	if FEATURE_OSD_QUEUE_EXTENDED
	cmpi.w	#3*$48,d0
	bcs.s	@osdbase\@
	movea.l	#s_OSD_msg_array_ext-3*$48,\1
	bra.s	@osddone\@
@osdbase\@:
	movea.l	#s_OSD_msg_array,\1
@osddone\@:
	else
	movea.l	#s_OSD_msg_array,\1
	endc
	endm

OSD_MSG_NEXT: macro
	if FEATURE_OSD_QUEUE_EXTENDED
	cmpi.w	#3,\2
	bne.s	@osdnext\@
	movea.l	#s_OSD_msg_array_ext,\1
@osdnext\@:
	endc
	endm

; ---------------------------------------------------------------------------
; gems_offset label: a GEMS sequence bank offset, a little-endian word from
; rom_GEMS_Sequences to label (src/gems/sequences_*.asm)
; ---------------------------------------------------------------------------
gems_offset: macro
	dc.b	((\1)-rom_GEMS_Sequences)&$FF,((\1)-rom_GEMS_Sequences)>>8
	endm

; ---------------------------------------------------------------------------
; gems_tempo_usa value / gems_tempo_eu value: a GEMS tempo command ($68,
; BPM = value + 40) from that region's song bank. The EU build raised these
; songs' tempo by 6/5 for 50 Hz, so the tempo is scaled to the region built
; (REGION_EU_DATA): a USA song in an EU build plays 6/5 faster, an EU song in a
; USA build 5/6 slower, rounded to the nearest BPM. Each bank's own region gets
; its original value.
; ---------------------------------------------------------------------------
gems_tempo_usa: macro
	if REGION_EU_DATA
	dc.b	$68,(((\1)+40)*6+2)/5-40
	else
	dc.b	$68,\1
	endc
	endm

gems_tempo_eu: macro
	if REGION_EU_DATA
	dc.b	$68,\1
	else
	dc.b	$68,(((\1)+40)*5+3)/6-40
	endc
	endm
