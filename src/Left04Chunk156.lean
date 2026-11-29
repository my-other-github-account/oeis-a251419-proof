import Left04Data
namespace WagonLeft.R04
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_432 : rect (rowOK C 4 4) 432 8 512=true := by decide +kernel
theorem b4_440 : rect (rowOK C 4 4) 440 6 512=true := by decide +kernel
theorem b5_0 : rect (rowOK C 4 5) 0 8 512=true := by decide +kernel
theorem b5_8 : rect (rowOK C 4 5) 8 8 512=true := by decide +kernel
theorem b5_16 : rect (rowOK C 4 5) 16 8 512=true := by decide +kernel
theorem b5_24 : rect (rowOK C 4 5) 24 8 512=true := by decide +kernel
end WagonLeft.R04
