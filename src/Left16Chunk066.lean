import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_104 : rect (rowOK C 16 2) 104 4 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 16 3) 0 8 512=true := by decide +kernel
theorem b3_8 : rect (rowOK C 16 3) 8 8 512=true := by decide +kernel
theorem b3_16 : rect (rowOK C 16 3) 16 8 512=true := by decide +kernel
theorem b3_24 : rect (rowOK C 16 3) 24 8 512=true := by decide +kernel
theorem b3_32 : rect (rowOK C 16 3) 32 8 512=true := by decide +kernel
end WagonLeft.R16
