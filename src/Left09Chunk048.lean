import Left09Data
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_288 : rect (rowOK C 9 1) 288 8 512=true := by decide +kernel
theorem b1_296 : rect (rowOK C 9 1) 296 8 512=true := by decide +kernel
theorem b1_304 : rect (rowOK C 9 1) 304 8 512=true := by decide +kernel
theorem b1_312 : rect (rowOK C 9 1) 312 8 512=true := by decide +kernel
theorem b1_320 : rect (rowOK C 9 1) 320 1 512=true := by decide +kernel
theorem b2_0 : rect (rowOK C 9 2) 0 8 512=true := by decide +kernel
end WagonLeft.R09
