import Left08Data
namespace WagonLeft.R08
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b0_80 : rect (rowOK C 8 0) 80 8 512=true := by decide +kernel
theorem b0_88 : rect (rowOK C 8 0) 88 8 512=true := by decide +kernel
theorem b0_96 : rect (rowOK C 8 0) 96 8 512=true := by decide +kernel
theorem b0_104 : rect (rowOK C 8 0) 104 3 512=true := by decide +kernel
theorem b1_0 : rect (rowOK C 8 1) 0 8 512=true := by decide +kernel
theorem b1_8 : rect (rowOK C 8 1) 8 8 512=true := by decide +kernel
end WagonLeft.R08
