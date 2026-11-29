import Left01Data
namespace WagonLeft.R01
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_336 : rect (rowOK C 1 1) 336 8 512=true := by decide +kernel
theorem b1_344 : rect (rowOK C 1 1) 344 8 512=true := by decide +kernel
theorem b1_352 : rect (rowOK C 1 1) 352 8 512=true := by decide +kernel
theorem b1_360 : rect (rowOK C 1 1) 360 8 512=true := by decide +kernel
theorem b1_368 : rect (rowOK C 1 1) 368 8 512=true := by decide +kernel
theorem b1_376 : rect (rowOK C 1 1) 376 8 512=true := by decide +kernel
end WagonLeft.R01
