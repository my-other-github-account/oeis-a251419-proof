import Left09Data
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_96 : rect (rowOK C 9 3) 96 8 512=true := by decide +kernel
theorem b3_104 : rect (rowOK C 9 3) 104 8 512=true := by decide +kernel
theorem b3_112 : rect (rowOK C 9 3) 112 8 512=true := by decide +kernel
theorem b3_120 : rect (rowOK C 9 3) 120 8 512=true := by decide +kernel
theorem b3_128 : rect (rowOK C 9 3) 128 8 512=true := by decide +kernel
theorem b3_136 : rect (rowOK C 9 3) 136 8 512=true := by decide +kernel
end WagonLeft.R09
