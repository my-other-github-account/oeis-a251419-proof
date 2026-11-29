import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H376 : Rect 241 1 0 512 := rectOfBlock (by decide +kernel)
theorem H377 : Rect 242 2 0 512 := rectOfBlock (by decide +kernel)
theorem H378 : Rect 244 4 0 512 := rectOfBlock (by decide +kernel)
theorem H380 : Rect 248 4 0 512 := rectOfBlock (by decide +kernel)
theorem H381 : Rect 252 4 0 512 := rectOfBlock (by decide +kernel)
theorem H394 : Rect 256 1 0 32 := rectOfBlock (by decide +kernel)
theorem H395 : Rect 256 1 32 32 := rectOfBlock (by decide +kernel)
theorem H397 : Rect 256 1 64 32 := rectOfBlock (by decide +kernel)
theorem H398 : Rect 256 1 96 32 := rectOfBlock (by decide +kernel)
end A251Phase
