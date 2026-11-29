import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H66 : Rect 3 1 128 128 := rectOfBlock (by decide +kernel)
theorem H68 : Rect 3 1 256 128 := rectOfBlock (by decide +kernel)
theorem H69 : Rect 3 1 384 128 := rectOfBlock (by decide +kernel)
theorem H74 : Rect 4 1 0 128 := rectOfBlock (by decide +kernel)
theorem H75 : Rect 4 1 128 128 := rectOfBlock (by decide +kernel)
theorem H77 : Rect 4 1 256 128 := rectOfBlock (by decide +kernel)
end A251Phase
