import WagonSmall
namespace WagonLP07
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p0 : Dead 7 5 (∅) (∅) := leaf 1 1 0x40001200049 (by decide +kernel)
end WagonLP07
