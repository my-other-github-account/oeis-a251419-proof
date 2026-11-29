import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_440 : rect (rowOK C 7 4) 440 8 512=true := by decide +kernel
theorem b4_448 : rect (rowOK C 7 4) 448 8 512=true := by decide +kernel
theorem b4_456 : rect (rowOK C 7 4) 456 8 512=true := by decide +kernel
theorem b4_464 : rect (rowOK C 7 4) 464 8 512=true := by decide +kernel
theorem b4_472 : rect (rowOK C 7 4) 472 8 512=true := by decide +kernel
theorem b4_480 : rect (rowOK C 7 4) 480 8 512=true := by decide +kernel
end WagonLeft.R07
