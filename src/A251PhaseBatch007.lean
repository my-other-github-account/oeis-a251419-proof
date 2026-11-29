import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H88 : Rect 7 1 256 256 := rectOfBlock (by decide +kernel)
theorem H94 : Rect 8 1 0 128 := rectOfBlock (by decide +kernel)
theorem H95 : Rect 8 1 128 128 := rectOfBlock (by decide +kernel)
theorem H97 : Rect 8 1 256 128 := rectOfBlock (by decide +kernel)
theorem H98 : Rect 8 1 384 128 := rectOfBlock (by decide +kernel)
end A251Phase
