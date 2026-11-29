import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H201 : Rect 64 1 256 128 := rectOfBlock (by decide +kernel)
theorem H202 : Rect 64 1 384 128 := rectOfBlock (by decide +kernel)
theorem H203 : Rect 65 1 0 512 := rectOfBlock (by decide +kernel)
theorem H204 : Rect 66 2 0 512 := rectOfBlock (by decide +kernel)
theorem H206 : Rect 68 2 0 512 := rectOfBlock (by decide +kernel)
theorem H207 : Rect 70 2 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
