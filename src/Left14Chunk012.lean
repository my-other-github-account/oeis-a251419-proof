import Left14Data
namespace WagonLeft.R14
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_0 : rect (rowOK C 14 1) 0 8 512=true := by decide +kernel
theorem b1_8 : rect (rowOK C 14 1) 8 8 512=true := by decide +kernel
theorem b1_16 : rect (rowOK C 14 1) 16 8 512=true := by decide +kernel
theorem b1_24 : rect (rowOK C 14 1) 24 8 512=true := by decide +kernel
theorem b1_32 : rect (rowOK C 14 1) 32 8 512=true := by decide +kernel
theorem b1_40 : rect (rowOK C 14 1) 40 8 512=true := by decide +kernel
end WagonLeft.R14
