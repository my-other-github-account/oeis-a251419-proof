import WagonSmall
namespace WagonLP10
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p0 : Dead 10 9 (∅) (∅) := leaf 1 1 0x40000004004200200210211 (by decide +kernel)
end WagonLP10
