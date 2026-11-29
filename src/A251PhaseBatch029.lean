import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H364 : Rect 224 1 256 256 := rectOfBlock (by decide +kernel)
theorem H365 : Rect 225 1 0 512 := rectOfBlock (by decide +kernel)
theorem H366 : Rect 226 2 0 512 := rectOfBlock (by decide +kernel)
theorem H367 : Rect 228 4 0 512 := rectOfBlock (by decide +kernel)
theorem H369 : Rect 232 4 0 512 := rectOfBlock (by decide +kernel)
theorem H370 : Rect 236 4 0 512 := rectOfBlock (by decide +kernel)
theorem H375 : Rect 240 1 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
