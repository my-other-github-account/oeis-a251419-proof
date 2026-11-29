import Left17Data
namespace WagonLeft.R17
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b0_80 : rect (rowOK C 17 0) 80 5 512=true := by decide +kernel
theorem b1_0 : rect (rowOK C 17 1) 0 8 512=true := by decide +kernel
theorem b1_8 : rect (rowOK C 17 1) 8 8 512=true := by decide +kernel
theorem b1_16 : rect (rowOK C 17 1) 16 8 512=true := by decide +kernel
theorem b1_24 : rect (rowOK C 17 1) 24 8 512=true := by decide +kernel
theorem b1_32 : rect (rowOK C 17 1) 32 8 512=true := by decide +kernel
end WagonLeft.R17
