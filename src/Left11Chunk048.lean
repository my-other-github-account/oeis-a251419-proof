import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_288 : rect (rowOK C 11 1) 288 8 512=true := by decide +kernel
theorem b1_296 : rect (rowOK C 11 1) 296 8 512=true := by decide +kernel
theorem b2_0 : rect (rowOK C 11 2) 0 8 512=true := by decide +kernel
theorem b2_8 : rect (rowOK C 11 2) 8 8 512=true := by decide +kernel
theorem b2_16 : rect (rowOK C 11 2) 16 8 512=true := by decide +kernel
theorem b2_24 : rect (rowOK C 11 2) 24 8 512=true := by decide +kernel
end WagonLeft.R11
