import WagonSmall
namespace WagonLP11
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p0 : Dead 11 12 (∅) (insert (2, 4) (insert (3, 3) (insert (4, 3) (∅)))) := leaf 8 3 0x1400000000000000c30000032580000400400040d88000c000100022a6180592182c10800081812e16c5 (by decide +kernel)
theorem p1 : Dead 11 12 (insert (2, 4) (∅)) (insert (3, 3) (insert (4, 3) (∅))) := leaf 3 2 0x20000040000000015400101001004011910100040400401004245543 (by decide +kernel)
theorem p3 : Dead 11 12 (insert (3, 3) (∅)) (insert (4, 3) (∅)) := leaf 2 2 0x10000000001100010400000001144000010110001040400004114502 (by decide +kernel)
theorem p5 : Dead 11 12 (insert (4, 3) (∅)) (∅) := leaf 2 2 0x20000000000000005000101001004000000110441044100000114451 (by decide +kernel)
end WagonLP11
