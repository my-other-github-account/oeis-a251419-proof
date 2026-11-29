import Left05Data
namespace WagonLeft.R05
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_64 : rect (rowOK C 5 5) 64 8 512=true := by decide +kernel
theorem b5_72 : rect (rowOK C 5 5) 72 8 512=true := by decide +kernel
theorem b5_80 : rect (rowOK C 5 5) 80 8 512=true := by decide +kernel
theorem b5_88 : rect (rowOK C 5 5) 88 2 512=true := by decide +kernel
end WagonLeft.R05
