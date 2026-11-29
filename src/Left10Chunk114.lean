import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_344 : rect (rowOK C 10 3) 344 8 512=true := by decide +kernel
theorem b3_352 : rect (rowOK C 10 3) 352 8 512=true := by decide +kernel
theorem b3_360 : rect (rowOK C 10 3) 360 8 512=true := by decide +kernel
theorem b3_368 : rect (rowOK C 10 3) 368 6 512=true := by decide +kernel
theorem b4_0 : rect (rowOK C 10 4) 0 8 512=true := by decide +kernel
theorem b4_8 : rect (rowOK C 10 4) 8 8 512=true := by decide +kernel
end WagonLeft.R10
