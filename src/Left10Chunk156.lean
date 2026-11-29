import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_304 : rect (rowOK C 10 4) 304 8 512=true := by decide +kernel
theorem b4_312 : rect (rowOK C 10 4) 312 8 512=true := by decide +kernel
theorem b4_320 : rect (rowOK C 10 4) 320 8 512=true := by decide +kernel
theorem b4_328 : rect (rowOK C 10 4) 328 8 512=true := by decide +kernel
theorem b4_336 : rect (rowOK C 10 4) 336 8 512=true := by decide +kernel
theorem b4_344 : rect (rowOK C 10 4) 344 8 512=true := by decide +kernel
end WagonLeft.R10
