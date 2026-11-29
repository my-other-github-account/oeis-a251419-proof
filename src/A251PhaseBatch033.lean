import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H430 : Rect 258 1 0 256 := rectOfBlock (by decide +kernel)
theorem H431 : Rect 258 1 256 256 := rectOfBlock (by decide +kernel)
theorem H433 : Rect 259 1 0 256 := rectOfBlock (by decide +kernel)
theorem H434 : Rect 259 1 256 256 := rectOfBlock (by decide +kernel)
theorem H438 : Rect 260 1 0 256 := rectOfBlock (by decide +kernel)
theorem H439 : Rect 260 1 256 256 := rectOfBlock (by decide +kernel)
end A251Phase
