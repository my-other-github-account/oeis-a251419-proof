import Left05Data
namespace WagonLeft.R05
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_40 : rect (rowOK C 5 2) 40 8 512=true := by decide +kernel
theorem b2_48 : rect (rowOK C 5 2) 48 2 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 5 3) 0 8 512=true := by decide +kernel
theorem b3_8 : rect (rowOK C 5 3) 8 8 512=true := by decide +kernel
theorem b3_16 : rect (rowOK C 5 3) 16 8 512=true := by decide +kernel
theorem b3_24 : rect (rowOK C 5 3) 24 8 512=true := by decide +kernel
end WagonLeft.R05
