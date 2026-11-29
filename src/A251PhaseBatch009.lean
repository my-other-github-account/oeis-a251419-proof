import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H108 : Rect 13 1 0 512 := rectOfBlock (by decide +kernel)
theorem H110 : Rect 14 1 0 512 := rectOfBlock (by decide +kernel)
theorem H111 : Rect 15 1 0 512 := rectOfBlock (by decide +kernel)
theorem H118 : Rect 16 1 0 128 := rectOfBlock (by decide +kernel)
theorem H119 : Rect 16 1 128 128 := rectOfBlock (by decide +kernel)
end A251Phase
