import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H476 : Rect 284 2 0 512 := rectOfBlock (by decide +kernel)
theorem H477 : Rect 286 2 0 512 := rectOfBlock (by decide +kernel)
theorem H484 : Rect 288 1 0 256 := rectOfBlock (by decide +kernel)
theorem H485 : Rect 288 1 256 256 := rectOfBlock (by decide +kernel)
theorem H486 : Rect 289 1 0 512 := rectOfBlock (by decide +kernel)
theorem H487 : Rect 290 2 0 512 := rectOfBlock (by decide +kernel)
theorem H488 : Rect 292 4 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
