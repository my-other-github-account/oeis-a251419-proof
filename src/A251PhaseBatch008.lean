import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H99 : Rect 9 1 0 512 := rectOfBlock (by decide +kernel)
theorem H101 : Rect 10 1 0 512 := rectOfBlock (by decide +kernel)
theorem H102 : Rect 11 1 0 512 := rectOfBlock (by decide +kernel)
theorem H106 : Rect 12 1 0 256 := rectOfBlock (by decide +kernel)
theorem H107 : Rect 12 1 256 256 := rectOfBlock (by decide +kernel)
end A251Phase
