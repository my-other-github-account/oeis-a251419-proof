import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_352 : rect (rowOK C 10 4) 352 8 512=true := by decide +kernel
theorem b4_360 : rect (rowOK C 10 4) 360 8 512=true := by decide +kernel
theorem b4_368 : rect (rowOK C 10 4) 368 8 512=true := by decide +kernel
theorem b4_376 : rect (rowOK C 10 4) 376 8 512=true := by decide +kernel
theorem b4_384 : rect (rowOK C 10 4) 384 8 512=true := by decide +kernel
theorem b4_392 : rect (rowOK C 10 4) 392 8 512=true := by decide +kernel
end WagonLeft.R10
