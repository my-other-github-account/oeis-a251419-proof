import WagonSmall
namespace WagonLP14
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p0 : Dead 14 18 (∅) (∅) := leaf 8 3 0x1400000000000000000030c000000064b0000000400400000206c40000020100800004100820001028221000080000010030d08130c064309060b0010000010286cc4a16c5 (by decide +kernel)
end WagonLP14
