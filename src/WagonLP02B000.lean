import WagonSmall
namespace WagonLP02
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p0 : Dead 2 0 (∅) (∅) := leaf 1 1 0x4 (by decide +kernel)
end WagonLP02
