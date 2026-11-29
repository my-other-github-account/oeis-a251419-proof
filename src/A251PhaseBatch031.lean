import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H401 : Rect 256 1 128 32 := rectOfBlock (by decide +kernel)
theorem H402 : Rect 256 1 160 32 := rectOfBlock (by decide +kernel)
theorem H404 : Rect 256 1 192 32 := rectOfBlock (by decide +kernel)
theorem H405 : Rect 256 1 224 32 := rectOfBlock (by decide +kernel)
theorem H409 : Rect 256 1 256 32 := rectOfBlock (by decide +kernel)
theorem H410 : Rect 256 1 288 32 := rectOfBlock (by decide +kernel)
theorem H412 : Rect 256 1 320 32 := rectOfBlock (by decide +kernel)
theorem H413 : Rect 256 1 352 32 := rectOfBlock (by decide +kernel)
theorem H416 : Rect 256 1 384 32 := rectOfBlock (by decide +kernel)
end A251Phase
