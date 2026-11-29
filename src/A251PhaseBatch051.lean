import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H669 : Rect 476 4 0 512 := rectOfBlock (by decide +kernel)
theorem H676 : Rect 480 1 0 256 := rectOfBlock (by decide +kernel)
theorem H677 : Rect 480 1 256 256 := rectOfBlock (by decide +kernel)
theorem H678 : Rect 481 1 0 512 := rectOfBlock (by decide +kernel)
theorem H679 : Rect 482 2 0 512 := rectOfBlock (by decide +kernel)
theorem H680 : Rect 484 4 0 512 := rectOfBlock (by decide +kernel)
theorem H682 : Rect 488 4 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
