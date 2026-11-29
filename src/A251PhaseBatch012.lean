import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H137 : Rect 26 2 0 512 := rectOfBlock (by decide +kernel)
theorem H140 : Rect 28 1 0 512 := rectOfBlock (by decide +kernel)
theorem H141 : Rect 29 1 0 512 := rectOfBlock (by decide +kernel)
theorem H142 : Rect 30 2 0 512 := rectOfBlock (by decide +kernel)
theorem H150 : Rect 32 1 0 128 := rectOfBlock (by decide +kernel)
end A251Phase
