import Left13Data
namespace WagonLeft.R13
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_280 : rect (rowOK C 13 1) 280 8 512=true := by decide +kernel
theorem b1_288 : rect (rowOK C 13 1) 288 8 512=true := by decide +kernel
theorem b1_296 : rect (rowOK C 13 1) 296 8 512=true := by decide +kernel
theorem b1_304 : rect (rowOK C 13 1) 304 1 512=true := by decide +kernel
theorem b2_0 : rect (rowOK C 13 2) 0 8 512=true := by decide +kernel
theorem b2_8 : rect (rowOK C 13 2) 8 8 512=true := by decide +kernel
end WagonLeft.R13
