import Left13Data
namespace WagonLeft.R13
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_440 : rect (rowOK C 13 4) 440 8 512=true := by decide +kernel
theorem b4_448 : rect (rowOK C 13 4) 448 8 512=true := by decide +kernel
theorem b4_456 : rect (rowOK C 13 4) 456 8 512=true := by decide +kernel
theorem b4_464 : rect (rowOK C 13 4) 464 2 512=true := by decide +kernel
theorem b5_0 : rect (rowOK C 13 5) 0 8 512=true := by decide +kernel
theorem b5_8 : rect (rowOK C 13 5) 8 8 512=true := by decide +kernel
end WagonLeft.R13
