import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H323 : Rect 184 4 0 512 := rectOfBlock (by decide +kernel)
theorem H324 : Rect 188 4 0 512 := rectOfBlock (by decide +kernel)
theorem H333 : Rect 192 1 0 128 := rectOfBlock (by decide +kernel)
theorem H334 : Rect 192 1 128 128 := rectOfBlock (by decide +kernel)
theorem H336 : Rect 192 1 256 128 := rectOfBlock (by decide +kernel)
theorem H337 : Rect 192 1 384 128 := rectOfBlock (by decide +kernel)
end A251Phase
