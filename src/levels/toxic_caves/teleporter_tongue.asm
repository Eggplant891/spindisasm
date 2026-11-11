; ---------------------------------------------------------------------------
; Toxic Caves: AnimCallback_ToxicCavesTeleporterTongue
; Shared by spinball.asm and spinball_modified.asm. Code the hack changes is
; under its feature flag (set in spinball_modified.asm).
; ---------------------------------------------------------------------------

; =============== S U B R O U T I N E =======================================


AnimCallback_ToxicCavesTeleporterTongue:

arg_0           =  4

                movea.l arg_0(sp),a1
                moveq   #0,d0
                move.b  $30(a1),d0
                movea.l $3A(a1),a0
                move.w  d0,6(a0)
                move.b  d0,$28(a1)
                rts
; End of function AnimCallback_ToxicCavesTeleporterTongue
