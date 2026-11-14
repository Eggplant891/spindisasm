; ---------------------------------------------------------------------------
; The USA ROM's data with the Europe build's code changes: every change the
; EU recompile made to the C code (bug fixes, tuning, and the code generation
; differences that came with them; see doc/eu_vs_usa_differences.md), under
; REGION_EU_CODE in spinball.asm and src/. The EU data changes (GEMS music,
; collision data, intro sequences, header) are not included.
; The switches were generated with tools/rom_compare/eu_code_switch.py.
; ---------------------------------------------------------------------------

REGION_EU_CODE  = 1
                include "spinball.asm"
