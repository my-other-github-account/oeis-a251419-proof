import WagonSmall
namespace WagonLP08
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p0 : Dead 8 6 (∅) (∅) := leaf 4 2 0x20000002200410111085200008962 (by decide +kernel)
end WagonLP08
