import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_472 : rect (rowOK C 11 4) 472 8 512=true := by decide +kernel
theorem b4_480 : rect (rowOK C 11 4) 480 8 512=true := by decide +kernel
theorem b4_488 : rect (rowOK C 11 4) 488 8 512=true := by decide +kernel
theorem b4_496 : rect (rowOK C 11 4) 496 8 512=true := by decide +kernel
theorem b4_504 : rect (rowOK C 11 4) 504 8 512=true := by decide +kernel
theorem b4_512 : rect (rowOK C 11 4) 512 8 512=true := by decide +kernel
end WagonLeft.R11
