import Left09Data
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_568 : rect (rowOK C 9 4) 568 8 512=true := by decide +kernel
theorem b4_576 : rect (rowOK C 9 4) 576 8 512=true := by decide +kernel
theorem b4_584 : rect (rowOK C 9 4) 584 8 512=true := by decide +kernel
theorem b4_592 : rect (rowOK C 9 4) 592 8 512=true := by decide +kernel
theorem b4_600 : rect (rowOK C 9 4) 600 8 512=true := by decide +kernel
theorem b4_608 : rect (rowOK C 9 4) 608 8 512=true := by decide +kernel
end WagonLeft.R09
