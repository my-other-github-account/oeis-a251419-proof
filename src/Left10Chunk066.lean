import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_96 : rect (rowOK C 10 2) 96 8 512=true := by decide +kernel
theorem b2_104 : rect (rowOK C 10 2) 104 8 512=true := by decide +kernel
theorem b2_112 : rect (rowOK C 10 2) 112 8 512=true := by decide +kernel
theorem b2_120 : rect (rowOK C 10 2) 120 8 512=true := by decide +kernel
theorem b2_128 : rect (rowOK C 10 2) 128 4 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 10 3) 0 8 512=true := by decide +kernel
end WagonLeft.R10
