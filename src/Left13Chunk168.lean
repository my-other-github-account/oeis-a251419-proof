import Left13Data
namespace WagonLeft.R13
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b5_64 : rect (rowOK C 13 5) 64 8 512=true := by decide +kernel
theorem b5_72 : rect (rowOK C 13 5) 72 8 512=true := by decide +kernel
theorem b5_80 : rect (rowOK C 13 5) 80 8 512=true := by decide +kernel
theorem b5_88 : rect (rowOK C 13 5) 88 8 512=true := by decide +kernel
theorem b5_96 : rect (rowOK C 13 5) 96 8 512=true := by decide +kernel
theorem b5_104 : rect (rowOK C 13 5) 104 8 512=true := by decide +kernel
end WagonLeft.R13
