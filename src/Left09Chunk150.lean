import Left09Data
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_328 : rect (rowOK C 9 4) 328 8 512=true := by decide +kernel
theorem b4_336 : rect (rowOK C 9 4) 336 8 512=true := by decide +kernel
theorem b4_344 : rect (rowOK C 9 4) 344 8 512=true := by decide +kernel
theorem b4_352 : rect (rowOK C 9 4) 352 8 512=true := by decide +kernel
theorem b4_360 : rect (rowOK C 9 4) 360 8 512=true := by decide +kernel
theorem b4_368 : rect (rowOK C 9 4) 368 8 512=true := by decide +kernel
end WagonLeft.R09
