import Left00Data
namespace WagonLeft.R00
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_224 : rect (rowOK C 0 3) 224 3 512=true := by decide +kernel
theorem b4_0 : rect (rowOK C 0 4) 0 8 512=true := by decide +kernel
theorem b4_8 : rect (rowOK C 0 4) 8 8 512=true := by decide +kernel
theorem b4_16 : rect (rowOK C 0 4) 16 8 512=true := by decide +kernel
theorem b4_24 : rect (rowOK C 0 4) 24 8 512=true := by decide +kernel
theorem b4_32 : rect (rowOK C 0 4) 32 8 512=true := by decide +kernel
end WagonLeft.R00
