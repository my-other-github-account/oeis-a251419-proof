import Left07Data
namespace WagonLeft.R07
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_536 : rect (rowOK C 7 4) 536 8 512=true := by decide +kernel
theorem b4_544 : rect (rowOK C 7 4) 544 8 512=true := by decide +kernel
theorem b4_552 : rect (rowOK C 7 4) 552 8 512=true := by decide +kernel
theorem b4_560 : rect (rowOK C 7 4) 560 8 512=true := by decide +kernel
theorem b4_568 : rect (rowOK C 7 4) 568 8 512=true := by decide +kernel
theorem b4_576 : rect (rowOK C 7 4) 576 8 512=true := by decide +kernel
end WagonLeft.R07
