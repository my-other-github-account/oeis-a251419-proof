import Left09Data
namespace WagonLeft.R09
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b4_760 : rect (rowOK C 9 4) 760 8 512=true := by decide +kernel
theorem b4_768 : rect (rowOK C 9 4) 768 8 512=true := by decide +kernel
theorem b4_776 : rect (rowOK C 9 4) 776 8 512=true := by decide +kernel
theorem b4_784 : rect (rowOK C 9 4) 784 8 512=true := by decide +kernel
theorem b4_792 : rect (rowOK C 9 4) 792 8 512=true := by decide +kernel
theorem b4_800 : rect (rowOK C 9 4) 800 8 512=true := by decide +kernel
end WagonLeft.R09
