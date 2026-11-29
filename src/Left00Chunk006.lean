import Left00Data
namespace WagonLeft.R00
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b0_32 : rect (rowOK C 0 0) 32 8 512=true := by decide +kernel
theorem b0_40 : rect (rowOK C 0 0) 40 8 512=true := by decide +kernel
theorem b0_48 : rect (rowOK C 0 0) 48 8 512=true := by decide +kernel
theorem b0_56 : rect (rowOK C 0 0) 56 4 512=true := by decide +kernel
theorem b1_0 : rect (rowOK C 0 1) 0 8 512=true := by decide +kernel
theorem b1_8 : rect (rowOK C 0 1) 8 8 512=true := by decide +kernel
end WagonLeft.R00
