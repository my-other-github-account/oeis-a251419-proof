import WagonSmall
namespace WagonLP04
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p0 : Dead 4 2 (∅) (∅) := leaf 1 1 0x1009 (by decide +kernel)
end WagonLP04
