import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H21 : Rect 0 1 160 32 := rectOfBlock (by decide +kernel)
theorem H23 : Rect 0 1 192 32 := rectOfBlock (by decide +kernel)
theorem H24 : Rect 0 1 224 32 := rectOfBlock (by decide +kernel)
theorem H28 : Rect 0 1 256 32 := rectOfBlock (by decide +kernel)
theorem H29 : Rect 0 1 288 32 := rectOfBlock (by decide +kernel)
end A251Phase
