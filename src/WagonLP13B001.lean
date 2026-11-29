import WagonSmall
namespace WagonLP13
open WagonGeom WagonSmall Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem p10 : Dead 13 16 (insert (3, 4) (insert (6, 6) (∅))) (insert (6, 0) (∅)) := leaf 4 2 0x20000000000022000000800020000008880000020002208024000010408810608202000021128a2 (by decide +kernel)
theorem p12 : Dead 13 16 (insert (6, 0) (insert (6, 6) (∅))) (∅) := leaf 10 3 0x5000000000000000005140000005028000000000000000a0500000014500000000000000290c322004001200804012290100082010406120860906 (by decide +kernel)
end WagonLP13
