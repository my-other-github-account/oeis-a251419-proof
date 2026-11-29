import Left01Data
namespace WagonLeft.R01
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_768 : rect (rowOK C 1 4) 768 8 512=true := by decide +kernel
theorem b5_0 : rect (rowOK C 1 5) 0 8 512=true := by decide +kernel
theorem b5_8 : rect (rowOK C 1 5) 8 8 512=true := by decide +kernel
theorem b5_16 : rect (rowOK C 1 5) 16 8 512=true := by decide +kernel
theorem b5_24 : rect (rowOK C 1 5) 24 8 512=true := by decide +kernel
theorem b5_32 : rect (rowOK C 1 5) 32 8 512=true := by decide +kernel
end WagonLeft.R01
