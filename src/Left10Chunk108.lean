import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_296 : rect (rowOK C 10 3) 296 8 512=true := by decide +kernel
theorem b3_304 : rect (rowOK C 10 3) 304 8 512=true := by decide +kernel
theorem b3_312 : rect (rowOK C 10 3) 312 8 512=true := by decide +kernel
theorem b3_320 : rect (rowOK C 10 3) 320 8 512=true := by decide +kernel
theorem b3_328 : rect (rowOK C 10 3) 328 8 512=true := by decide +kernel
theorem b3_336 : rect (rowOK C 10 3) 336 8 512=true := by decide +kernel
end WagonLeft.R10
