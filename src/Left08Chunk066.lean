import Left08Data
namespace WagonLeft.R08
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_72 : rect (rowOK C 8 2) 72 8 512=true := by decide +kernel
theorem b2_80 : rect (rowOK C 8 2) 80 8 512=true := by decide +kernel
theorem b2_88 : rect (rowOK C 8 2) 88 8 512=true := by decide +kernel
theorem b2_96 : rect (rowOK C 8 2) 96 8 512=true := by decide +kernel
theorem b2_104 : rect (rowOK C 8 2) 104 8 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 8 3) 0 8 512=true := by decide +kernel
end WagonLeft.R08
