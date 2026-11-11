; ---------------------------------------------------------------------------
; Align and pad
; input: length to align to, value to use as padding (default is 0)
; ---------------------------------------------------------------------------

align:	macro
	if (narg=1)
	dcb.b \1-(*%\1),0
	else
	dcb.b \1-(*%\1),\2
	endc
	endm
  
pad_to_nearest_mbit: macro
	dcb.b ($200000-($100000-*))-(*), $FF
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
