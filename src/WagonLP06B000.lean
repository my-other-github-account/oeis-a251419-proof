import WagonSmall
namespace WagonLP06
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p0 : Dead 6 4 (∅) (∅) := leaf 2 1 0x4014902d (by decide +kernel)
end WagonLP06
