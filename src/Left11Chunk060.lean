import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_80 : rect (rowOK C 11 2) 80 8 512=true := by decide +kernel
theorem b2_88 : rect (rowOK C 11 2) 88 8 512=true := by decide +kernel
theorem b2_96 : rect (rowOK C 11 2) 96 8 512=true := by decide +kernel
theorem b2_104 : rect (rowOK C 11 2) 104 7 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 11 3) 0 8 512=true := by decide +kernel
theorem b3_8 : rect (rowOK C 11 3) 8 8 512=true := by decide +kernel
end WagonLeft.R11
