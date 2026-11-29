import Left14Data
namespace WagonLeft.R14
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_464 : rect (rowOK C 14 4) 464 8 512=true := by decide +kernel
theorem b4_472 : rect (rowOK C 14 4) 472 8 512=true := by decide +kernel
theorem b4_480 : rect (rowOK C 14 4) 480 8 512=true := by decide +kernel
theorem b4_488 : rect (rowOK C 14 4) 488 8 512=true := by decide +kernel
theorem b4_496 : rect (rowOK C 14 4) 496 8 512=true := by decide +kernel
theorem b4_504 : rect (rowOK C 14 4) 504 8 512=true := by decide +kernel
end WagonLeft.R14
