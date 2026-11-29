import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H558 : Rect 376 4 0 512 := rectOfBlock (by decide +kernel)
theorem H559 : Rect 380 4 0 512 := rectOfBlock (by decide +kernel)
theorem H570 : Rect 384 1 0 64 := rectOfBlock (by decide +kernel)
theorem H571 : Rect 384 1 64 64 := rectOfBlock (by decide +kernel)
theorem H573 : Rect 384 1 128 64 := rectOfBlock (by decide +kernel)
theorem H574 : Rect 384 1 192 64 := rectOfBlock (by decide +kernel)
theorem H577 : Rect 384 1 256 64 := rectOfBlock (by decide +kernel)
end A251Phase
