import Left12Data
namespace WagonLeft.R12
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_16 : rect (rowOK C 12 2) 16 8 512=true := by decide +kernel
theorem b2_24 : rect (rowOK C 12 2) 24 8 512=true := by decide +kernel
theorem b2_32 : rect (rowOK C 12 2) 32 4 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 12 3) 0 8 512=true := by decide +kernel
theorem b3_8 : rect (rowOK C 12 3) 8 8 512=true := by decide +kernel
theorem b3_16 : rect (rowOK C 12 3) 16 8 512=true := by decide +kernel
end WagonLeft.R12
