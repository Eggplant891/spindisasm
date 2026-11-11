; ---------------------------------------------------------------------------
; Bonus stage names, for a bonus stage selection feature in the options screen
; spinball_modified.asm only.
; ---------------------------------------------------------------------------

aBonusStageNames:
                dc.l aBonusMultiball
                dc.l aBonusTrappedAlive
                dc.l aBonusRoboSmile
                dc.l aBonusTheMarch

aBonusMultiball:
                dc.b '  BONUS   MULTIBALL    ',0
aBonusTrappedAlive:
                dc.b '  BONUS   TRAPPED ALIVE',0
aBonusRoboSmile:
                dc.b '  BONUS   ROBO SMILE   ',0
aBonusTheMarch:
                dc.b '  BONUS   THE MARCH    ',0
