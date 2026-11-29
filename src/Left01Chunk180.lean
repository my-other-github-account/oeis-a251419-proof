import Left01Data
namespace WagonLeft.R01
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_576 : rect (rowOK C 1 4) 576 8 512=true := by decide +kernel
theorem b4_584 : rect (rowOK C 1 4) 584 8 512=true := by decide +kernel
theorem b4_592 : rect (rowOK C 1 4) 592 8 512=true := by decide +kernel
theorem b4_600 : rect (rowOK C 1 4) 600 8 512=true := by decide +kernel
theorem b4_608 : rect (rowOK C 1 4) 608 8 512=true := by decide +kernel
theorem b4_616 : rect (rowOK C 1 4) 616 8 512=true := by decide +kernel
end WagonLeft.R01
