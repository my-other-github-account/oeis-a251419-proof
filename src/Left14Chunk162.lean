import Left14Data
namespace WagonLeft.R14
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_512 : rect (rowOK C 14 4) 512 8 512=true := by decide +kernel
theorem b4_520 : rect (rowOK C 14 4) 520 8 512=true := by decide +kernel
theorem b4_528 : rect (rowOK C 14 4) 528 8 512=true := by decide +kernel
theorem b4_536 : rect (rowOK C 14 4) 536 8 512=true := by decide +kernel
theorem b4_544 : rect (rowOK C 14 4) 544 8 512=true := by decide +kernel
theorem b4_552 : rect (rowOK C 14 4) 552 8 512=true := by decide +kernel
end WagonLeft.R14
