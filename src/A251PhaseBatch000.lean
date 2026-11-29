import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H13 : Rect 0 1 0 32 := rectOfBlock (by decide +kernel)
theorem H14 : Rect 0 1 32 32 := rectOfBlock (by decide +kernel)
theorem H16 : Rect 0 1 64 32 := rectOfBlock (by decide +kernel)
theorem H17 : Rect 0 1 96 32 := rectOfBlock (by decide +kernel)
theorem H20 : Rect 0 1 128 32 := rectOfBlock (by decide +kernel)
end A251Phase
