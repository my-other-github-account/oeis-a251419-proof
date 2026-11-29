import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H235 : Rect 108 4 0 512 := rectOfBlock (by decide +kernel)
theorem H240 : Rect 112 1 0 512 := rectOfBlock (by decide +kernel)
theorem H241 : Rect 113 1 0 512 := rectOfBlock (by decide +kernel)
theorem H242 : Rect 114 2 0 512 := rectOfBlock (by decide +kernel)
theorem H243 : Rect 116 4 0 512 := rectOfBlock (by decide +kernel)
theorem H245 : Rect 120 4 0 512 := rectOfBlock (by decide +kernel)
theorem H246 : Rect 124 4 0 512 := rectOfBlock (by decide +kernel)
theorem H257 : Rect 128 1 0 64 := rectOfBlock (by decide +kernel)
end A251Phase
