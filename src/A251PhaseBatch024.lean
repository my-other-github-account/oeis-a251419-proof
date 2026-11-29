import A251PhaseBase
namespace A251Phase
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem H294 : Rect 145 1 0 512 := rectOfBlock (by decide +kernel)
theorem H295 : Rect 146 2 0 512 := rectOfBlock (by decide +kernel)
theorem H296 : Rect 148 4 0 512 := rectOfBlock (by decide +kernel)
theorem H298 : Rect 152 4 0 512 := rectOfBlock (by decide +kernel)
theorem H299 : Rect 156 4 0 512 := rectOfBlock (by decide +kernel)
theorem H306 : Rect 160 1 0 256 := rectOfBlock (by decide +kernel)
theorem H307 : Rect 160 1 256 256 := rectOfBlock (by decide +kernel)
theorem H308 : Rect 161 1 0 512 := rectOfBlock (by decide +kernel)
end A251Phase
