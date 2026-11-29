import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H338 : Rect 193 1 0 512 := rectOfBlock (by decide +kernel)
theorem H339 : Rect 194 2 0 512 := rectOfBlock (by decide +kernel)
theorem H341 : Rect 196 2 0 512 := rectOfBlock (by decide +kernel)
theorem H342 : Rect 198 2 0 512 := rectOfBlock (by decide +kernel)
theorem H344 : Rect 200 4 0 512 := rectOfBlock (by decide +kernel)
theorem H345 : Rect 204 4 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
