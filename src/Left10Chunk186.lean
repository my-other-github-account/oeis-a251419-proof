import Left10Data
namespace WagonLeft.R10
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_544 : rect (rowOK C 10 4) 544 8 512=true := by decide +kernel
theorem b4_552 : rect (rowOK C 10 4) 552 8 512=true := by decide +kernel
theorem b4_560 : rect (rowOK C 10 4) 560 8 512=true := by decide +kernel
theorem b4_568 : rect (rowOK C 10 4) 568 8 512=true := by decide +kernel
theorem b4_576 : rect (rowOK C 10 4) 576 8 512=true := by decide +kernel
theorem b4_584 : rect (rowOK C 10 4) 584 8 512=true := by decide +kernel
end WagonLeft.R10
