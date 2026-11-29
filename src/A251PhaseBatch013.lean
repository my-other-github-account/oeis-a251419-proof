import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H151 : Rect 32 1 128 128 := rectOfBlock (by decide +kernel)
theorem H153 : Rect 32 1 256 128 := rectOfBlock (by decide +kernel)
theorem H154 : Rect 32 1 384 128 := rectOfBlock (by decide +kernel)
theorem H155 : Rect 33 1 0 512 := rectOfBlock (by decide +kernel)
theorem H156 : Rect 34 2 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
