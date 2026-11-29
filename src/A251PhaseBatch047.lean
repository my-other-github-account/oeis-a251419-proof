import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H612 : Rect 412 4 0 512 := rectOfBlock (by decide +kernel)
theorem H619 : Rect 416 1 0 256 := rectOfBlock (by decide +kernel)
theorem H620 : Rect 416 1 256 256 := rectOfBlock (by decide +kernel)
theorem H621 : Rect 417 1 0 512 := rectOfBlock (by decide +kernel)
theorem H622 : Rect 418 2 0 512 := rectOfBlock (by decide +kernel)
theorem H623 : Rect 420 4 0 512 := rectOfBlock (by decide +kernel)
theorem H625 : Rect 424 4 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
