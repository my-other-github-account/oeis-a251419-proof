import Left09Data
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_104 : rect (rowOK C 9 2) 104 8 512=true := by decide +kernel
theorem b2_112 : rect (rowOK C 9 2) 112 8 512=true := by decide +kernel
theorem b2_120 : rect (rowOK C 9 2) 120 8 512=true := by decide +kernel
theorem b2_128 : rect (rowOK C 9 2) 128 8 512=true := by decide +kernel
theorem b2_136 : rect (rowOK C 9 2) 136 8 512=true := by decide +kernel
theorem b2_144 : rect (rowOK C 9 2) 144 5 512=true := by decide +kernel
end WagonLeft.R09
