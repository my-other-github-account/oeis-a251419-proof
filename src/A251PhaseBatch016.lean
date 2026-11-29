import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H184 : Rect 56 1 0 512 := rectOfBlock (by decide +kernel)
theorem H185 : Rect 57 1 0 512 := rectOfBlock (by decide +kernel)
theorem H186 : Rect 58 2 0 512 := rectOfBlock (by decide +kernel)
theorem H188 : Rect 60 2 0 512 := rectOfBlock (by decide +kernel)
theorem H189 : Rect 62 2 0 512 := rectOfBlock (by decide +kernel)
theorem H198 : Rect 64 1 0 128 := rectOfBlock (by decide +kernel)
theorem H199 : Rect 64 1 128 128 := rectOfBlock (by decide +kernel)
end A251Phase
