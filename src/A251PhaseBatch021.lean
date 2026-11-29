import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H258 : Rect 128 1 64 64 := rectOfBlock (by decide +kernel)
theorem H260 : Rect 128 1 128 64 := rectOfBlock (by decide +kernel)
theorem H261 : Rect 128 1 192 64 := rectOfBlock (by decide +kernel)
theorem H264 : Rect 128 1 256 64 := rectOfBlock (by decide +kernel)
theorem H265 : Rect 128 1 320 64 := rectOfBlock (by decide +kernel)
theorem H267 : Rect 128 1 384 64 := rectOfBlock (by decide +kernel)
theorem H268 : Rect 128 1 448 64 := rectOfBlock (by decide +kernel)
theorem H270 : Rect 129 1 0 256 := rectOfBlock (by decide +kernel)
end A251Phase
