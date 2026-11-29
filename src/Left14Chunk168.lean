import Left14Data
namespace WagonLeft.R14
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_560 : rect (rowOK C 14 4) 560 8 512=true := by decide +kernel
theorem b4_568 : rect (rowOK C 14 4) 568 8 512=true := by decide +kernel
theorem b4_576 : rect (rowOK C 14 4) 576 8 512=true := by decide +kernel
theorem b4_584 : rect (rowOK C 14 4) 584 8 512=true := by decide +kernel
theorem b4_592 : rect (rowOK C 14 4) 592 8 512=true := by decide +kernel
theorem b4_600 : rect (rowOK C 14 4) 600 8 512=true := by decide +kernel
end WagonLeft.R14
