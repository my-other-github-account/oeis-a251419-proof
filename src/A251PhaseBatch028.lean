import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H350 : Rect 208 1 0 512 := rectOfBlock (by decide +kernel)
theorem H351 : Rect 209 1 0 512 := rectOfBlock (by decide +kernel)
theorem H352 : Rect 210 2 0 512 := rectOfBlock (by decide +kernel)
theorem H353 : Rect 212 4 0 512 := rectOfBlock (by decide +kernel)
theorem H355 : Rect 216 4 0 512 := rectOfBlock (by decide +kernel)
theorem H356 : Rect 220 4 0 512 := rectOfBlock (by decide +kernel)
theorem H363 : Rect 224 1 0 256 := rectOfBlock (by decide +kernel)
end A251Phase
