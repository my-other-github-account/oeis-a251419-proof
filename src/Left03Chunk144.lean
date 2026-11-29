import Left03Data
namespace WagonLeft.R03
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_360 : rect (rowOK C 3 4) 360 8 512=true := by decide +kernel
theorem b4_368 : rect (rowOK C 3 4) 368 7 512=true := by decide +kernel
theorem b5_0 : rect (rowOK C 3 5) 0 8 512=true := by decide +kernel
theorem b5_8 : rect (rowOK C 3 5) 8 8 512=true := by decide +kernel
theorem b5_16 : rect (rowOK C 3 5) 16 8 512=true := by decide +kernel
theorem b5_24 : rect (rowOK C 3 5) 24 8 512=true := by decide +kernel
end WagonLeft.R03
