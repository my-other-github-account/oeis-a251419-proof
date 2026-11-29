import Left05Data
namespace WagonLeft.R05
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_128 : rect (rowOK C 5 3) 128 5 512=true := by decide +kernel
theorem b4_0 : rect (rowOK C 5 4) 0 8 512=true := by decide +kernel
theorem b4_8 : rect (rowOK C 5 4) 8 8 512=true := by decide +kernel
theorem b4_16 : rect (rowOK C 5 4) 16 8 512=true := by decide +kernel
theorem b4_24 : rect (rowOK C 5 4) 24 8 512=true := by decide +kernel
theorem b4_32 : rect (rowOK C 5 4) 32 8 512=true := by decide +kernel
end WagonLeft.R05
