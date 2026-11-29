import Left11Data
namespace WagonLeft.R11
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b3_64 : rect (rowOK C 11 3) 64 8 512=true := by decide +kernel
theorem b3_72 : rect (rowOK C 11 3) 72 8 512=true := by decide +kernel
theorem b3_80 : rect (rowOK C 11 3) 80 8 512=true := by decide +kernel
theorem b3_88 : rect (rowOK C 11 3) 88 8 512=true := by decide +kernel
theorem b3_96 : rect (rowOK C 11 3) 96 8 512=true := by decide +kernel
theorem b3_104 : rect (rowOK C 11 3) 104 8 512=true := by decide +kernel
end WagonLeft.R11
