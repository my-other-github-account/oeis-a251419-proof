import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H174 : Rect 48 1 0 256 := rectOfBlock (by decide +kernel)
theorem H175 : Rect 48 1 256 256 := rectOfBlock (by decide +kernel)
theorem H176 : Rect 49 1 0 512 := rectOfBlock (by decide +kernel)
theorem H177 : Rect 50 2 0 512 := rectOfBlock (by decide +kernel)
theorem H179 : Rect 52 2 0 512 := rectOfBlock (by decide +kernel)
theorem H180 : Rect 54 2 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
