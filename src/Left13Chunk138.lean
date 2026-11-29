import Left13Data
namespace WagonLeft.R13
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_296 : rect (rowOK C 13 4) 296 8 512=true := by decide +kernel
theorem b4_304 : rect (rowOK C 13 4) 304 8 512=true := by decide +kernel
theorem b4_312 : rect (rowOK C 13 4) 312 8 512=true := by decide +kernel
theorem b4_320 : rect (rowOK C 13 4) 320 8 512=true := by decide +kernel
theorem b4_328 : rect (rowOK C 13 4) 328 8 512=true := by decide +kernel
theorem b4_336 : rect (rowOK C 13 4) 336 8 512=true := by decide +kernel
end WagonLeft.R13
