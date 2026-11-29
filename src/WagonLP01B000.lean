import WagonSmall
namespace WagonLP01
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p0 : Dead 1 0 (∅) (∅) := leaf 1 1 0x1 (by decide +kernel)
end WagonLP01
