import Left16Data
namespace WagonLeft.R16
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_232 : rect (rowOK C 16 3) 232 8 512=true := by decide +kernel
theorem b3_240 : rect (rowOK C 16 3) 240 8 512=true := by decide +kernel
theorem b4_0 : rect (rowOK C 16 4) 0 8 512=true := by decide +kernel
theorem b4_8 : rect (rowOK C 16 4) 8 8 512=true := by decide +kernel
theorem b4_16 : rect (rowOK C 16 4) 16 8 512=true := by decide +kernel
theorem b4_24 : rect (rowOK C 16 4) 24 8 512=true := by decide +kernel
end WagonLeft.R16
