import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H121 : Rect 16 1 256 128 := rectOfBlock (by decide +kernel)
theorem H122 : Rect 16 1 384 128 := rectOfBlock (by decide +kernel)
theorem H123 : Rect 17 1 0 512 := rectOfBlock (by decide +kernel)
theorem H124 : Rect 18 2 0 512 := rectOfBlock (by decide +kernel)
theorem H127 : Rect 20 1 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
