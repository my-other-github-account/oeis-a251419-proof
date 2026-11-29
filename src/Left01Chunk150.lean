import Left01Data
namespace WagonLeft.R01
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_336 : rect (rowOK C 1 4) 336 8 512=true := by decide +kernel
theorem b4_344 : rect (rowOK C 1 4) 344 8 512=true := by decide +kernel
theorem b4_352 : rect (rowOK C 1 4) 352 8 512=true := by decide +kernel
theorem b4_360 : rect (rowOK C 1 4) 360 8 512=true := by decide +kernel
theorem b4_368 : rect (rowOK C 1 4) 368 8 512=true := by decide +kernel
theorem b4_376 : rect (rowOK C 1 4) 376 8 512=true := by decide +kernel
end WagonLeft.R01
