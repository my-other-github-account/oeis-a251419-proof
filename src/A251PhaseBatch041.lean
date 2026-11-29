import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H530 : Rect 338 2 0 512 := rectOfBlock (by decide +kernel)
theorem H531 : Rect 340 4 0 512 := rectOfBlock (by decide +kernel)
theorem H533 : Rect 344 4 0 512 := rectOfBlock (by decide +kernel)
theorem H534 : Rect 348 4 0 512 := rectOfBlock (by decide +kernel)
theorem H541 : Rect 352 1 0 256 := rectOfBlock (by decide +kernel)
theorem H542 : Rect 352 1 256 256 := rectOfBlock (by decide +kernel)
theorem H543 : Rect 353 1 0 512 := rectOfBlock (by decide +kernel)
theorem H544 : Rect 354 2 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
