import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_496 : rect (rowOK C 10 4) 496 8 512=true := by decide +kernel
theorem b4_504 : rect (rowOK C 10 4) 504 8 512=true := by decide +kernel
theorem b4_512 : rect (rowOK C 10 4) 512 8 512=true := by decide +kernel
theorem b4_520 : rect (rowOK C 10 4) 520 8 512=true := by decide +kernel
theorem b4_528 : rect (rowOK C 10 4) 528 8 512=true := by decide +kernel
theorem b4_536 : rect (rowOK C 10 4) 536 8 512=true := by decide +kernel
end WagonLeft.R10
