import WagonSmall
namespace WagonLP09
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p0 : Dead 9 8 (∅) (∅) := leaf 7 3 0x400000000000208000325800100100309060221028004020329968b (by decide +kernel)
end WagonLP09
