; ---------------------------------------------------------------------------
; OPT_DEMO_TIMING: the attract demo counts s_global_timer_countdown in update
; passes, not in VBlanks.
;
; The game runs its logic once per main loop pass but counts some timers in
; VBlanks: IRQ_VBlank decrements s_global_timer_countdown, which gates player
; logic such as walking acceleration (RunPlayerUpdate: tst.w (a5) / bgt, with a
; 15-VBlank repeat). The USA ROM lags, so 1-3 VBlanks pass during each demo
; pass, and the recorded demo inputs only replay correctly with those counts.
; With fewer lag frames the optimised build's timer ran out on later passes and
; the demo drifted. While the demo loop runs ($FF0006 = 2), IRQ_VBlank leaves
; the timer alone and each pass takes away the USA ROM's VBlank count for it
; (DemoTiming_Table, from tools/demo/demo_timing.py), so the demo depends only
; on update passes, at whatever speed the build runs.
; ---------------------------------------------------------------------------


; Called at the end of each MainMenu_PlayAttractDemo loop pass, after its update
; and before s_main_loop_tick counts it; trashes d0/d1/a0
DemoTiming_Pass:
                moveq   #1,d1                   ; past the table (not expected): one VBlank
                move.w  (s_main_loop_tick).l,d0
                cmpi.w  #DEMO_TIMING_PASSES,d0
                bcc.s   @apply
                lea     (DemoTiming_Table).l,a0
                move.b  (a0,d0.w),d1
@apply:
                sub.w   d1,(s_global_timer_countdown).l
                rts

                include "src/opt/demo_timing_table.asm"
