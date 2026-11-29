import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H578 : Rect 384 1 320 64 := rectOfBlock (by decide +kernel)
theorem H580 : Rect 384 1 384 64 := rectOfBlock (by decide +kernel)
theorem H581 : Rect 384 1 448 64 := rectOfBlock (by decide +kernel)
theorem H583 : Rect 385 1 0 256 := rectOfBlock (by decide +kernel)
theorem H584 : Rect 385 1 256 256 := rectOfBlock (by decide +kernel)
theorem H586 : Rect 386 1 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
