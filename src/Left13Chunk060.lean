import Left13Data
namespace WagonLeft.R13
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b2_64 : rect (rowOK C 13 2) 64 8 512=true := by decide +kernel
theorem b2_72 : rect (rowOK C 13 2) 72 8 512=true := by decide +kernel
theorem b2_80 : rect (rowOK C 13 2) 80 8 512=true := by decide +kernel
theorem b2_88 : rect (rowOK C 13 2) 88 8 512=true := by decide +kernel
theorem b2_96 : rect (rowOK C 13 2) 96 4 512=true := by decide +kernel
theorem b3_0 : rect (rowOK C 13 3) 0 8 512=true := by decide +kernel
end WagonLeft.R13
