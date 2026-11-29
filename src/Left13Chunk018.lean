import Left13Data
namespace WagonLeft.R13
open WagonLeft WagonProfiles WagonBoundary
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b1_40 : rect (rowOK C 13 1) 40 8 512=true := by decide +kernel
theorem b1_48 : rect (rowOK C 13 1) 48 8 512=true := by decide +kernel
theorem b1_56 : rect (rowOK C 13 1) 56 8 512=true := by decide +kernel
theorem b1_64 : rect (rowOK C 13 1) 64 8 512=true := by decide +kernel
theorem b1_72 : rect (rowOK C 13 1) 72 8 512=true := by decide +kernel
theorem b1_80 : rect (rowOK C 13 1) 80 8 512=true := by decide +kernel
end WagonLeft.R13
