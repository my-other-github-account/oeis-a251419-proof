import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H502 : Rect 316 4 0 512 := rectOfBlock (by decide +kernel)
theorem H511 : Rect 320 1 0 128 := rectOfBlock (by decide +kernel)
theorem H512 : Rect 320 1 128 128 := rectOfBlock (by decide +kernel)
theorem H514 : Rect 320 1 256 128 := rectOfBlock (by decide +kernel)
theorem H515 : Rect 320 1 384 128 := rectOfBlock (by decide +kernel)
theorem H516 : Rect 321 1 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
