import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H209 : Rect 72 4 0 512 := rectOfBlock (by decide +kernel)
theorem H210 : Rect 76 4 0 512 := rectOfBlock (by decide +kernel)
theorem H215 : Rect 80 1 0 512 := rectOfBlock (by decide +kernel)
theorem H216 : Rect 81 1 0 512 := rectOfBlock (by decide +kernel)
theorem H217 : Rect 82 2 0 512 := rectOfBlock (by decide +kernel)
theorem H218 : Rect 84 4 0 512 := rectOfBlock (by decide +kernel)
theorem H220 : Rect 88 4 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
