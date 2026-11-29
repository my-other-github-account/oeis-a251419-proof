import WagonSmall
namespace WagonLP03
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p0 : Dead 3 1 (∅) (∅) := leaf 2 1 0x45 (by decide +kernel)
end WagonLP03
