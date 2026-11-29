import Left00Data
namespace WagonLeft.R00
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_56 : rect (rowOK C 0 2) 56 8 512=true := by decide +kernel
theorem b2_64 : rect (rowOK C 0 2) 64 1 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 0 3) 0 8 512=true := by decide +kernel
theorem b3_8 : rect (rowOK C 0 3) 8 8 512=true := by decide +kernel
theorem b3_16 : rect (rowOK C 0 3) 16 8 512=true := by decide +kernel
theorem b3_24 : rect (rowOK C 0 3) 24 8 512=true := by decide +kernel
end WagonLeft.R00
