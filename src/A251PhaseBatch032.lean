import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H417 : Rect 256 1 416 32 := rectOfBlock (by decide +kernel)
theorem H419 : Rect 256 1 448 32 := rectOfBlock (by decide +kernel)
theorem H420 : Rect 256 1 480 32 := rectOfBlock (by decide +kernel)
theorem H423 : Rect 257 1 0 128 := rectOfBlock (by decide +kernel)
theorem H424 : Rect 257 1 128 128 := rectOfBlock (by decide +kernel)
theorem H426 : Rect 257 1 256 128 := rectOfBlock (by decide +kernel)
theorem H427 : Rect 257 1 384 128 := rectOfBlock (by decide +kernel)
end A251Phase
