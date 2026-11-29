import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H31 : Rect 0 1 320 32 := rectOfBlock (by decide +kernel)
theorem H32 : Rect 0 1 352 32 := rectOfBlock (by decide +kernel)
theorem H35 : Rect 0 1 384 32 := rectOfBlock (by decide +kernel)
theorem H36 : Rect 0 1 416 32 := rectOfBlock (by decide +kernel)
theorem H38 : Rect 0 1 448 32 := rectOfBlock (by decide +kernel)
end A251Phase
