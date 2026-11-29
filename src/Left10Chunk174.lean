import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_448 : rect (rowOK C 10 4) 448 8 512=true := by decide +kernel
theorem b4_456 : rect (rowOK C 10 4) 456 8 512=true := by decide +kernel
theorem b4_464 : rect (rowOK C 10 4) 464 8 512=true := by decide +kernel
theorem b4_472 : rect (rowOK C 10 4) 472 8 512=true := by decide +kernel
theorem b4_480 : rect (rowOK C 10 4) 480 8 512=true := by decide +kernel
theorem b4_488 : rect (rowOK C 10 4) 488 8 512=true := by decide +kernel
end WagonLeft.R10
