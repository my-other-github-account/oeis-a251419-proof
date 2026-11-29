import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H440 : Rect 261 1 0 512 := rectOfBlock (by decide +kernel)
theorem H442 : Rect 262 1 0 512 := rectOfBlock (by decide +kernel)
theorem H443 : Rect 263 1 0 512 := rectOfBlock (by decide +kernel)
theorem H448 : Rect 264 1 0 256 := rectOfBlock (by decide +kernel)
theorem H449 : Rect 264 1 256 256 := rectOfBlock (by decide +kernel)
end A251Phase
