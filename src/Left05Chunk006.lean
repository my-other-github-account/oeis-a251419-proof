import Left05Data
namespace WagonLeft.R05
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b0_32 : rect (rowOK C 5 0) 32 8 512=true := by decide +kernel
theorem b0_40 : rect (rowOK C 5 0) 40 7 512=true := by decide +kernel
theorem b1_0 : rect (rowOK C 5 1) 0 8 512=true := by decide +kernel
theorem b1_8 : rect (rowOK C 5 1) 8 8 512=true := by decide +kernel
theorem b1_16 : rect (rowOK C 5 1) 16 8 512=true := by decide +kernel
theorem b1_24 : rect (rowOK C 5 1) 24 8 512=true := by decide +kernel
end WagonLeft.R05
