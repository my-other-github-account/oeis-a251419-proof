import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H271 : Rect 129 1 256 256 := rectOfBlock (by decide +kernel)
theorem H273 : Rect 130 1 0 512 := rectOfBlock (by decide +kernel)
theorem H274 : Rect 131 1 0 512 := rectOfBlock (by decide +kernel)
theorem H277 : Rect 132 1 0 512 := rectOfBlock (by decide +kernel)
theorem H278 : Rect 133 1 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
