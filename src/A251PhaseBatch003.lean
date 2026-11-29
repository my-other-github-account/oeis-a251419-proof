import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H39 : Rect 0 1 480 32 := rectOfBlock (by decide +kernel)
theorem H43 : Rect 1 1 0 64 := rectOfBlock (by decide +kernel)
theorem H44 : Rect 1 1 64 64 := rectOfBlock (by decide +kernel)
theorem H46 : Rect 1 1 128 64 := rectOfBlock (by decide +kernel)
theorem H47 : Rect 1 1 192 64 := rectOfBlock (by decide +kernel)
theorem H50 : Rect 1 1 256 64 := rectOfBlock (by decide +kernel)
theorem H51 : Rect 1 1 320 64 := rectOfBlock (by decide +kernel)
end A251Phase
