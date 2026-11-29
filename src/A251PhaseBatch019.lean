import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H221 : Rect 92 4 0 512 := rectOfBlock (by decide +kernel)
theorem H228 : Rect 96 1 0 256 := rectOfBlock (by decide +kernel)
theorem H229 : Rect 96 1 256 256 := rectOfBlock (by decide +kernel)
theorem H230 : Rect 97 1 0 512 := rectOfBlock (by decide +kernel)
theorem H231 : Rect 98 2 0 512 := rectOfBlock (by decide +kernel)
theorem H232 : Rect 100 4 0 512 := rectOfBlock (by decide +kernel)
theorem H234 : Rect 104 4 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
