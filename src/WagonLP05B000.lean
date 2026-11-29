import WagonSmall
namespace WagonLP05
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p0 : Dead 5 2 (∅) (∅) := leaf 1 1 0x811 (by decide +kernel)
end WagonLP05
