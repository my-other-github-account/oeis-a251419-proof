import Left03Data
namespace WagonLeft.R03
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_336 : rect (rowOK C 3 1) 336 8 512=true := by decide +kernel
theorem b1_344 : rect (rowOK C 3 1) 344 8 512=true := by decide +kernel
theorem b2_0 : rect (rowOK C 3 2) 0 8 512=true := by decide +kernel
theorem b2_8 : rect (rowOK C 3 2) 8 8 512=true := by decide +kernel
theorem b2_16 : rect (rowOK C 3 2) 16 8 512=true := by decide +kernel
theorem b2_24 : rect (rowOK C 3 2) 24 8 512=true := by decide +kernel
end WagonLeft.R03
