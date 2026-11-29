import Left14Data
namespace WagonLeft.R14
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_96 : rect (rowOK C 14 2) 96 6 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 14 3) 0 8 512=true := by decide +kernel
theorem b3_8 : rect (rowOK C 14 3) 8 8 512=true := by decide +kernel
theorem b3_16 : rect (rowOK C 14 3) 16 8 512=true := by decide +kernel
theorem b3_24 : rect (rowOK C 14 3) 24 8 512=true := by decide +kernel
theorem b3_32 : rect (rowOK C 14 3) 32 8 512=true := by decide +kernel
end WagonLeft.R14
