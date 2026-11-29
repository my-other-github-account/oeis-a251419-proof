import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H128 : Rect 21 1 0 512 := rectOfBlock (by decide +kernel)
theorem H129 : Rect 22 2 0 512 := rectOfBlock (by decide +kernel)
theorem H134 : Rect 24 1 0 256 := rectOfBlock (by decide +kernel)
theorem H135 : Rect 24 1 256 256 := rectOfBlock (by decide +kernel)
theorem H136 : Rect 25 1 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
