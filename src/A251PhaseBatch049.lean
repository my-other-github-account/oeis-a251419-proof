import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H647 : Rect 448 1 128 128 := rectOfBlock (by decide +kernel)
theorem H649 : Rect 448 1 256 128 := rectOfBlock (by decide +kernel)
theorem H650 : Rect 448 1 384 128 := rectOfBlock (by decide +kernel)
theorem H651 : Rect 449 1 0 512 := rectOfBlock (by decide +kernel)
theorem H652 : Rect 450 2 0 512 := rectOfBlock (by decide +kernel)
theorem H654 : Rect 452 2 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
