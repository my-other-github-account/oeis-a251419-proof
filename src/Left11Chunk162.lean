import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_520 : rect (rowOK C 11 4) 520 8 512=true := by decide +kernel
theorem b4_528 : rect (rowOK C 11 4) 528 8 512=true := by decide +kernel
theorem b4_536 : rect (rowOK C 11 4) 536 2 512=true := by decide +kernel
theorem b5_0 : rect (rowOK C 11 5) 0 8 512=true := by decide +kernel
theorem b5_8 : rect (rowOK C 11 5) 8 8 512=true := by decide +kernel
theorem b5_16 : rect (rowOK C 11 5) 16 8 512=true := by decide +kernel
end WagonLeft.R11
