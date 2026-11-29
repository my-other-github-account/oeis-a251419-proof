import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H53 : Rect 1 1 384 64 := rectOfBlock (by decide +kernel)
theorem H54 : Rect 1 1 448 64 := rectOfBlock (by decide +kernel)
theorem H58 : Rect 2 1 0 128 := rectOfBlock (by decide +kernel)
theorem H59 : Rect 2 1 128 128 := rectOfBlock (by decide +kernel)
theorem H61 : Rect 2 1 256 128 := rectOfBlock (by decide +kernel)
theorem H62 : Rect 2 1 384 128 := rectOfBlock (by decide +kernel)
theorem H65 : Rect 3 1 0 128 := rectOfBlock (by decide +kernel)
end A251Phase
