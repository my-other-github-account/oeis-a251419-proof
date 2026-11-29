import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H78 : Rect 4 1 384 128 := rectOfBlock (by decide +kernel)
theorem H80 : Rect 5 1 0 256 := rectOfBlock (by decide +kernel)
theorem H81 : Rect 5 1 256 256 := rectOfBlock (by decide +kernel)
theorem H84 : Rect 6 1 0 256 := rectOfBlock (by decide +kernel)
theorem H85 : Rect 6 1 256 256 := rectOfBlock (by decide +kernel)
theorem H87 : Rect 7 1 0 256 := rectOfBlock (by decide +kernel)
end A251Phase
