import Left04Data
namespace WagonLeft.R04
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_328 : rect (rowOK C 4 1) 328 7 512=true := by decide +kernel
theorem b2_0 : rect (rowOK C 4 2) 0 8 512=true := by decide +kernel
theorem b2_8 : rect (rowOK C 4 2) 8 8 512=true := by decide +kernel
theorem b2_16 : rect (rowOK C 4 2) 16 8 512=true := by decide +kernel
theorem b2_24 : rect (rowOK C 4 2) 24 8 512=true := by decide +kernel
theorem b2_32 : rect (rowOK C 4 2) 32 8 512=true := by decide +kernel
end WagonLeft.R04
