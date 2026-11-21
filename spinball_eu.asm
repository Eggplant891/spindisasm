; ---------------------------------------------------------------------------
; The Europe ROM (SHA-1 f61a568314133b60de82ac162b5b52473adc9e1c), from the
; USA source with three sets of switches (see doc/eu_vs_usa_differences.md):
; - REGION_EU_CODE: every change the EU recompile made to the C code (bug
;   fixes, tuning, and the code generation differences that came with them)
; - REGION_EU_DATA: the EU build's data (header, collision data, intro and
;   menu sequences, a text fix, and the padding to 1 MB); it works with either
;   build's code
; - REGION_EU_GEMS: the EU build's GEMS songs (src/gems/sequences_eu.asm); it
;   follows REGION_EU_DATA unless set here, and works with either build's code
; ---------------------------------------------------------------------------

REGION_EU_CODE  = 1
REGION_EU_DATA  = 1
                include "spinball.asm"
